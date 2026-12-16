/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6485a077ba2bd020.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_26449e17ccb5e71b;
#using script_27f04264fa1bb0cd;
#using script_31ee2a173f3499b7;
#using script_404639602411b94b;
#using script_407972ed40797fe5;
#using script_5151aa1c43d055dc;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_tracking;

#namespace namespace_4e282cd6c250c6ed;

function private autoexec __init__system__() {
  system::register(#"hash_2fdea2968fbb50fc", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"helicopter", #"use", &usehelicopter);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"helicopter", #"canautouse", &function_c2243f35e77648b2);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"helicopter", #"hash_1f119304435ec399", &function_f0017c9827c6c80e);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"helicopter", #"canspawn", &function_2e2835fa3b5c2a9e);
  utility::registersharedfunc(%"hash_1cc68ca83a7fc620", #"exitstart", &function_f673263c798b41ca);
}

function function_f0017c9827c6c80e(item, params) {
  if(!params.var_2f70725e88f5ad77) {
    level.ztron.var_6f73e640811b9d47 = gettime();
    level.ztron.var_562e7a4129b9daae = "helicopter";
  }
}

function function_2e2835fa3b5c2a9e(params) {
  if(isDefined(level.ztron.var_6f73e640811b9d47)) {
    if(params.var_2f70725e88f5ad77) {
      return true;
    }

    time = gettime();
    return (time - level.ztron.var_6f73e640811b9d47 > 300000);
  }

  return true;
}

function function_c2243f35e77648b2(params) {
  return !isDefined(self.ztron.vehicle) && !isDefined(self.ztron.var_3a0e59b5edb3607a) && !self.inlaststand && !self getcamerathirdperson() && !level utility::flag("ztron_cutscene");
}

function function_f673263c798b41ca(vehicle, seatid, newseatid, player, data, specialexit) {
  startpos = vehicle.origin + (0, 0, 100);
  endpos = vehicle.origin + (0, 0, -100);
  var_7b9ae2047be4c11d = trace::create_contents(0, 1, 0, 0, 1, 0, 1);
  groundresult = physics_raycast(startpos, endpos, var_7b9ae2047be4c11d, undefined, 0, "physicsquery_closest");
  origin = groundresult[0]["position"] ?? vehicle.origin;
  navpoint = player namespace_52aba2f352ef9408::function_4693a81423b56106(origin);

  if(isDefined(navpoint)) {
    data.exitposition = navpoint;
  }
}

function function_e0ca7c537d7b1c36(owner) {
  self notify(#"hash_17a60ce6f17ff2bf");
  self endon(#"hash_17a60ce6f17ff2bf");
  self endon(#"death");
  owner waittill(#"disconnect");

  if(isDefined(self.attractor)) {
    zombie_attractor_manager::remove_attractor(self.attractor);
  }

  self delete();
}

function private usehelicopter(params) {
  level endon(#"ztron_game_is_over");
  owner = params.player;
  owner endon(#"disconnect");

  if(!isDefined(owner) || isDefined(owner.ztron.vehicle) || owner.ztron.var_3a0e59b5edb3607a) {
    return;
  }

  if(!isDefined(owner.ztron)) {
    owner.ztron = spawnStruct();
  }

  helicopter = owner function_740b8302665cfa7b();

  if(!isDefined(helicopter)) {
    return;
  }

  owner.ztron.vehicle = helicopter;
  helicopter thread function_e0ca7c537d7b1c36(owner);

  if(owner.ztron.var_2588c7465d7536b2 & 128) {
    helicopter.attractor = zombie_attractor_manager::add_attractor(helicopter, 7, undefined, undefined, undefined, &function_a7e6e33936b79f9f, 0, undefined, 1);
  }

  owner.ztron.var_3a0e59b5edb3607a = 1;
  owner namespace_5dacfe5e65973b06::function_cfec1a67cabe8e3e(1);
  itemdata = namespace_bf36a39c10a995db::function_998f2b10462afbf4(params.bundle);
  duration = itemdata.duration ?? 30;

  if(owner.ztron.var_2588c7465d7536b2 & 2097152) {
    duration *= 1.25;
  }

  duration = owner namespace_5dacfe5e65973b06::function_10777122eee28fa8(duration);
  owner thread function_45a06682d213862a(helicopter);
  owner thread function_883e16bfa85e0e1d(duration);
  owner thread function_700541b3ad1ae991();
  owner thread function_e7af8c49bffdb1b6();
  owner playrumblelooponentity("damage_light");
  owner namespace_a9612201fa22447e::function_787d89891b886acf("VEH_EXIT_HINT");
}

function private function_a7e6e33936b79f9f(attractor, zombie) {
  if(zombie.var_e85287a13ff33eba) {
    return 0;
  }

  if(zombie.subclass == "zombie_hellhound") {
    return 0;
  }

  if(zombie.var_840153567385cc6b) {
    return 0;
  }

  if(zombie.aicategory == "normal" || zombie.aicategory == "special" || zombie.aicategory == "elite") {
    if(zombie.team != attractor.source.team) {
      return 1;
    } else {
      return 0;
    }

    return;
  }

  return 0;
}

function private function_e7af8c49bffdb1b6() {
  self endon(#"disconnect");
  self endon(#"helicopter_destroyed");
  level endon(#"ztron_game_is_over");
  helicopter = self.ztron.vehicle;

  while(isDefined(helicopter)) {
    turretforward = anglesToForward((0, helicopter.angles[1], 0));
    besttarget = undefined;
    var_2b61811e5dee492 = namespace_50e888b3bf11cfc3::function_4963ef31446ec8d9(self.ztron.var_a46fa357ac82e4a);

    if(var_2b61811e5dee492) {
      var_7fdb3d6b269c1829 = getentitiesinradiusfrompartitiongrid(self.origin, 1000, level.var_64b7737168df26be, [self]);
      currentdistance = 0;

      foreach(ent in var_7fdb3d6b269c1829) {
        var_ae44a84aa084971e = ent.origin - helicopter.origin;
        var_c527272f7a17e566 = vectordot(turretforward, vectorNormalize((var_ae44a84aa084971e[0], var_ae44a84aa084971e[1], 0)));

        if(var_c527272f7a17e566 > cos(10)) {
          var_e1cf3347562db68 = distancesquared(ent.origin, helicopter.origin);

          if(!isDefined(besttarget) || var_e1cf3347562db68 < currentdistance) {
            besttarget = ent;
            currentdistance = var_e1cf3347562db68;
          }
        }
      }
    }

    if(besttarget) {
      var_c453e4e801d0deb2 = function_decb653c5689e4ca(besttarget.model);
      helicopter setturrettargetEnt(besttarget, (0, 0, var_c453e4e801d0deb2[2]));
      helicopter.besttarget = besttarget;
    } else {
      helicopter clearturrettarget();
    }

    wait 0.05;
  }
}

function private function_740b8302665cfa7b() {
  vehiclespawndata = spawnStruct();
  vehiclespawndata.origin = self.origin + (0, 0, 85);
  vehiclespawndata.angles = self.angles;
  vehiclespawndata.script_modelname = "xcomp_ztron_sat_mini_heli_light_attack";
  vehiclespawndata.var_305ce2bb6ec0993d = self.ztron.color;
  faildata = spawnStruct();
  helicopter = vehicle::spawn("veh_ztron_mil_us_heli_medium", vehiclespawndata);

  if(!isDefined(helicopter)) {
    namespace_9b1aa3bb57fcf203::debugmsg(" ztron spawnZtronHelicopter failed for player:" + self.name + " reason:" + faildata.fail, 1);
    return;
  }

  helicopter.team = self.team;
  helicopter.owner = self;
  helicopter.var_9ba75406da00630d = 1;
  helicopter.var_849fcb3eb42036fa = 1;
  helicopter.var_f4cb64a84a917d5b = 1;
  helicopter.var_835720ad72ea8a37 = 0;
  helicopter.var_826c7bc2c0346845 = 1;
  helicopter.godmode = 1;
  level thread vehicle_occupancy::enter(helicopter, "driver", self, undefined, 1);
  namespace_c67400d02dd6cfd9::function_37facbabb748eff2();
  helicopter makeunusable();
  helicopter.maxhealth = 9999999;
  helicopter.health = 9999999;
  return helicopter;
}

function private firemissile(player, weapon, var_9a89c6c5cc974ca3) {
  pitch = randomfloatrange(4, 7);
  angles = (pitch, self.angles[1], 0);

  if(isDefined(player)) {
    if(player.ztron.var_a4c2f70bbc713f98) {
      viewangles = player getplayerangles();
      angles = (viewangles[0], self.angles[1], 0);
    }
  }

  forward = anglesToForward(angles);
  right = anglestoright(angles);
  offset = forward * -40 + (0, 0, -10);

  if(var_9a89c6c5cc974ca3) {
    offset += right * 20;
  } else {
    offset -= right * 20;
  }

  start = self.origin + offset;
  end = start + forward * 1000;

  if(self.besttarget) {
    end = self.besttarget.origin;
    self.besttarget = undefined;
  }

  assert(!isnullweapon(weapon), "<dev string:x24>");
  projectile = magicbullet(weapon, start, end, self);
  projectile.owner = player;
}

function private function_45a06682d213862a(helicopter) {
  self endon(#"disconnect");
  self endon(#"helicopter_destroyed");
  level endon(#"ztron_game_is_over");
  weapon = helicopter getturretweapon(1);
  var_9a89c6c5cc974ca3 = 1;

  while(isDefined(helicopter)) {
    if(!helicopter function_7cc4e445cca9566f(0)) {
      helicopter firemissile(self, weapon, var_9a89c6c5cc974ca3);
      var_9a89c6c5cc974ca3 = !var_9a89c6c5cc974ca3;
    }

    wait weapon.firetime;
  }
}

function function_883e16bfa85e0e1d(time) {
  self endon(#"disconnect");
  self endon(#"helicopter_destroyed");
  level endon(#"ztron_game_is_over");

  while(!namespace_bf36a39c10a995db::function_4b0636e7b2fc461f()) {
    waitframe();
  }

  wait time;
  function_ed8af7a8979c4e87();
}

function function_700541b3ad1ae991() {
  self endon(#"disconnect");
  self endon(#"helicopter_destroyed");
  level endon(#"ztron_game_is_over");
  utility::waittill_any("ztron_player_dump_vehicle", "ztron_exit_taken", "ztron_teleporter_taken");
  function_ed8af7a8979c4e87();
}

function private function_ed8af7a8979c4e87(var_dabccb62ac932d6d = 1) {
  helicopter = self.ztron.vehicle;
  self endon(#"disconnect");
  namespace_5dacfe5e65973b06::function_cfec1a67cabe8e3e(0, 1);
  val::set("ztron_vehicle_block", "fire", 0);

  if(var_dabccb62ac932d6d && isDefined(helicopter)) {
    vehicle_occupancy::exit(helicopter, "driver", self, undefined, 1);
  }

  self.ignoreme = 0;
  self.ztron.vehicle = undefined;
  self.ztron.var_fe6f1fc8ee223cf0 = undefined;
  self.ztron.var_538334d0040b7d5f = gettime();
  self.ztron.var_b228cef2930a663a = self.ztron.var_538334d0040b7d5f + 1000;
  namespace_c67400d02dd6cfd9::function_ca94aec68892d78f();
  thread namespace_5dacfe5e65973b06::function_985a085be4ea0ba4(1);

  if(isDefined(helicopter)) {
    if(isDefined(helicopter.attractor)) {
      zombie_attractor_manager::remove_attractor(helicopter.attractor);
    }

    vehicle_tracking::delete_vehicle(helicopter);
  }

  self stoprumble("damage_light");
  thread namespace_c67400d02dd6cfd9::function_9886753b3100ebd0();
  self notify(#"helicopter_destroyed");
}