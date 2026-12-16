/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\zm_vehicle_ai_interact.gsc
****************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_vehicle_attack.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_code;
#using scripts\common\vehicle_occupancy;

#namespace namespace_741e2a2d2074a946;

function init() {
  utility::registersharedfunc(#"vehicle", #"initaiavoidance", &function_6d483d42fedcbe7b);
  callback::add(#"vehicle_create", &function_aa360316b412bffd);
  level.modeallowmeleevehicledamage = &function_1094c201a1ae9be3;
  level.var_89d63d4bd76e252 = throttle::throttle_initialize("zm_vehicle_attractor_update", 1);
}

function private function_1094c201a1ae9be3(data) {
  return true;
}

function private function_6c92769d6d2c3200() {
  self endon(#"death");

  while(true) {
    var_517492a28fb2a312 = utility::charactersnear(self.origin, self.zombie_attractor.var_4ed16f63a0d8c094);
    nearby_players = [];
    var_279caeaf4bfadb0c = [];

    foreach(character in var_517492a28fb2a312) {
      if(isPlayer(character)) {
        nearby_players[nearby_players.size] = character;
        continue;
      }

      var_279caeaf4bfadb0c[var_279caeaf4bfadb0c.size] = character;
    }

    function_f6fd9116eab57de4(nearby_players);
    function_83ee25b7e5d51623(var_279caeaf4bfadb0c);
    throttle::throttle_wait_in_queue(level.var_89d63d4bd76e252, self);
  }
}

function private function_f6fd9116eab57de4(nearby_players) {
  var_ff5512be143c60bf = 0;
  var_95cedd0ef96afa11 = arraycopy(vehicle_occupancy::get_all_occupants(self));

  if(var_95cedd0ef96afa11.size > 0) {
    var_ff5512be143c60bf = 1;
  } else {
    var_95cedd0ef96afa11 = [];
  }

  foreach(player in nearby_players) {
    if(!isalive(player) || player::isinlaststand(player)) {
      continue;
    }

    if(vehicle_occupancy::function_dbf7952d671b64c(player, self)) {
      var_ff5512be143c60bf = 1;
      var_95cedd0ef96afa11[var_95cedd0ef96afa11.size] = player;
    }
  }

  if(var_ff5512be143c60bf) {
    thread function_ab17bd17ae847197(var_95cedd0ef96afa11);
    return;
  }

  self notify(#"remove_global_attractor");
}

function private function_83ee25b7e5d51623(var_279caeaf4bfadb0c) {
  var_a6c1358d56d14cc2 = self.zombie_attractor.local;
  var_a6c1358d56d14cc2.var_4db6508626d2bc6b = function_46f9072493651dc9(var_a6c1358d56d14cc2.var_4db6508626d2bc6b);

  foreach(agent in var_279caeaf4bfadb0c) {
    if(!isalive(agent) || !isDefined(agent.team) || agent.team != zm_utility::function_bd2c15d9f0354e97()) {
      continue;
    }

    if(getdvarint(@ "hash_68e4237d7c1e2747", 1) > 0 && agent.enablemelee) {
      agent._blackboard.var_af89f4337e753eb4 = 1;
    }

    if(!arraycontains(var_a6c1358d56d14cc2.var_4db6508626d2bc6b, agent)) {
      var_a6c1358d56d14cc2.var_4db6508626d2bc6b[var_a6c1358d56d14cc2.var_4db6508626d2bc6b.size] = agent;
      thread function_a1752406f97ea6b7(agent);
    }
  }
}

function private function_aa360316b412bffd(params) {
  vehicle = params.vehicle;

  if(!isalive(vehicle) || vehicle vehicle::is_husk()) {
    return;
  }

  var_ac0659f4ea51290e = vehicle getboundshalfsize();
  var_4ed16f63a0d8c094 = max(var_ac0659f4ea51290e[0], var_ac0659f4ea51290e[1]) + 32;
  vehicle.zombie_attractor = spawnStruct();
  vehicle.zombie_attractor.var_4ed16f63a0d8c094 = var_4ed16f63a0d8c094;
  vehicle.zombie_attractor.global = {
    #var_112369a470e1652: []
  };
  vehicle.zombie_attractor.local = {
    #var_4db6508626d2bc6b: []
  };
  vehicle thread function_6c92769d6d2c3200();

  vehicle thread function_c3d6d16904ae79c6();
}

function private function_891dca9941885be(vehicle, scalar = 1) {
  var_74fb34ab3942d3f = vehicle getboundshalfsize() * scalar;
  return math::function_1243a6cc6a030f2a(self.origin, vehicle getcentroid(), var_74fb34ab3942d3f, vehicle.angles);
}

function private function_e7f08cdbb4efb282(attractor, zombie) {
  goal_location = zombie function_891dca9941885be(attractor.source);

  if(getdvarint(@ "hash_bbaa0de578f233b", 0)) {
    debugstar(goal_location, (0, 0, 1), int(1 / level.framedurationseconds));
  }

  return goal_location;
}

function private function_dc06c02d02fdb1d3(attractor, zombie) {
  goal_location = zombie function_891dca9941885be(attractor.source, 0.75);
  return goal_location;
}

function private function_3f09c9df87900dee(attractor, zombie) {
  if(!zombie.enablemelee) {
    return false;
  }

  var_f792509d72a84f58 = zombie.enemy;

  if(zombie namespace_20f61628c2a5aebc::function_3a07de37e5aef6f0() && isDefined(var_f792509d72a84f58) && var_f792509d72a84f58 vehicle::is_in_vehicle()) {
    return false;
  }

  vehicle = attractor.source;
  var_fb35d9af7b4d367e = vehicle.zombie_attractor.global;

  if(var_fb35d9af7b4d367e.instance === attractor) {
    if(!isDefined(var_f792509d72a84f58)) {
      return false;
    }

    if(!arraycontains(var_fb35d9af7b4d367e.var_112369a470e1652, var_f792509d72a84f58)) {
      return false;
    }
  }

  if(isDefined(var_f792509d72a84f58) && distancesquared(zombie.origin, var_f792509d72a84f58.origin) < 4096) {
    return false;
  }

  if(zombie getgroundentity() === vehicle) {
    return false;
  }

  if(vehicle utility::function_9f2c41c1dcc8c94("single", "vehicle_unusable")) {
    return false;
  }

  closest_point = zombie function_891dca9941885be(vehicle);
  reachable_point = zombie getclosestreachablepointonnavmesh(closest_point);

  if(distancesquared(closest_point, reachable_point) > 1024) {
    return false;
  }

  var_c4cfb43deb242d83 = getaiarrayinradius(reachable_point, 32);
  var_c4cfb43deb242d83 = arrayremove(var_c4cfb43deb242d83, zombie);

  if(var_c4cfb43deb242d83.size > 0) {
    return false;
  }

  return true;
}

function private function_ab17bd17ae847197(var_112369a470e1652) {
  var_fb35d9af7b4d367e = self.zombie_attractor.global;

  if(isDefined(var_fb35d9af7b4d367e.instance)) {
    return;
  }

  zombie_attractor = level zombie_attractor_manager::add_attractor(self, 0, 1000, 1, &function_e7f08cdbb4efb282, &function_3f09c9df87900dee, undefined, undefined, undefined, &function_dc06c02d02fdb1d3);
  var_fb35d9af7b4d367e.instance = zombie_attractor;
  var_fb35d9af7b4d367e.var_112369a470e1652 = var_112369a470e1652;
  utility::waittill_any("death", "remove_global_attractor");

  if(isDefined(zombie_attractor)) {
    level zombie_attractor_manager::remove_attractor(zombie_attractor);
  }

  var_fb35d9af7b4d367e.instance = undefined;
  var_fb35d9af7b4d367e.var_112369a470e1652 = [];
}

function private function_a1752406f97ea6b7(zombie) {
  zombie endon(#"death");
  var_2fc80591e347ff51 = 0;
  var_9fd480193cdd2ad6 = squared(self.zombie_attractor.var_4ed16f63a0d8c094);

  while(isDefined(self) && distancesquared(zombie.origin, self.origin) <= var_9fd480193cdd2ad6) {
    if(zombie codemoverequested() && lengthsquared(zombie.velocity) >= 400) {
      var_ad66de543062a7fe = zombie.origin;
      wait 1;

      if(distancesquared(zombie.origin, var_ad66de543062a7fe) <= 100) {
        var_2fc80591e347ff51++;

        if(isDefined(self) && var_2fc80591e347ff51 >= 2) {
          if(getdvarint(@ "hash_bbaa0de578f233b", 0)) {
            debugstar(zombie.origin, (1, 1, 0), int(4 / level.framedurationseconds), "<dev string:x24>" + zombie getentitynumber() + "<dev string:x27>");
          }

          zombie function_f906645b42ecb2f7(self, 4);
        } else {
          continue;
        }
      }

      var_2fc80591e347ff51 = 0;
      continue;
    }

    var_2fc80591e347ff51 = 0;
    wait 0.1;
  }

  if(isDefined(self) && isDefined(self.zombie_attractor) && isDefined(zombie)) {
    self.zombie_attractor.local.var_4db6508626d2bc6b = arrayremove(self.zombie_attractor.local.var_4db6508626d2bc6b, zombie);
  }
}

function private function_f906645b42ecb2f7(vehicle, time) {
  if(isDefined(self.var_1a77411b13ca7345)) {
    return;
  }

  var_1a77411b13ca7345 = zombie_attractor_manager::function_7eb1aaa8bc7cc15(vehicle, 0, vehicle.zombie_attractor.var_4ed16f63a0d8c094, 1, &function_e7f08cdbb4efb282, &function_3f09c9df87900dee, undefined, undefined, undefined, &function_dc06c02d02fdb1d3);
  self.var_1a77411b13ca7345 = var_1a77411b13ca7345;
  vehicle utility::waittill_notify_or_timeout("death", time);

  if(isDefined(self) && isDefined(var_1a77411b13ca7345)) {
    zombie_attractor_manager::function_dcfb4c31f1d97cd2(var_1a77411b13ca7345);
    self.var_1a77411b13ca7345 = undefined;
  }
}

function private function_661a2de9ed067b71() {
  self waittill(#"death");

  if(isDefined(self.navobstacleid)) {
    destroynavobstacle(self.navobstacleid);
    self.navobstacleid = undefined;
  }

  self.var_5ffed513f7372301 = undefined;
}

function private function_6d483d42fedcbe7b() {
  self endon(#"death");

  if(self.var_5ffed513f7372301) {
    return;
  }

  self.var_5ffed513f7372301 = 1;
  thread function_661a2de9ed067b71();

  while(true) {
    self.navobstacleid = createnavbadplacebyent(self, 14.9);

    for(var_4205fc59322fea8d = self.origin; vehicle_code::vehicle_is_stopped(1); var_4205fc59322fea8d = self.origin) {
      wait 0.5;

      if(lengthsquared(self.origin - var_4205fc59322fea8d) > 56.25) {
        self.navobstacleid = function_793ef7e253521eac(self, 14.9);
      }
    }

    if(isDefined(self.navobstacleid)) {
      destroynavobstacle(self.navobstacleid);
      self.navobstacleid = undefined;
    }

    while(!vehicle_code::vehicle_is_stopped(1)) {
      wait 0.1;
    }
  }
}

function private function_c3d6d16904ae79c6() {
  self endon(#"death");
  var_fb35d9af7b4d367e = self.zombie_attractor.global;

  while(true) {
    if(getdvarint(@ "hash_bbaa0de578f233b", 0)) {
      sphere(self.origin, self.zombie_attractor.var_4ed16f63a0d8c094, (1, 1, 1), 1);

      if(isDefined(var_fb35d9af7b4d367e.instance)) {
        sphere(self.origin, 1000, (1, 0, 0), 1);
        debugstar(self.origin, (1, 0, 0), 1, var_fb35d9af7b4d367e.var_112369a470e1652.size);
      }
    }

    waitframe();
  }
}

# /