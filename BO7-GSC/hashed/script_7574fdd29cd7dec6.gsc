/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7574fdd29cd7dec6.gsc
**********************************************/

#using scripts\mp\zm\zm_utility.gsc;
#using script_451a85c4240fcc59;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_4f9ce8d249a99f4a;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\objidpoolmanager;

#namespace namespace_294e47607279758a;

function private autoexec __init__system__() {
  system::register(#"hash_3a87f6a9a790b38f", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"lawn_mower", #"create", &function_eacf7bb0b7dce520);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"lawn_mower", #"hash_8cebbcca8d2f6a77", &function_aa2c40dd696362b1);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_lawn_mower_lp", "evt_ztron_traps_lawnmower_lp", 1);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_lawn_mower_on", "evt_ztron_traps_lawnmower_start");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_lawn_mower_off", "evt_ztron_traps_lawnmower_stop");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_lawn_mower_rotate", "evt_ztron_traps_lawnmower_rotate");
}

function function_aa2c40dd696362b1() {
  var_20eee2a5921c6537 = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("lawn_mower");

  foreach(hazard in var_20eee2a5921c6537) {
    function_eacf7bb0b7dce520(hazard);
  }
}

function function_748a05ca5065be6(var_3300b8109b346a8) {
  for(var_e996efa7b58c55d6 = var_3300b8109b346a8; !isDefined(var_e996efa7b58c55d6.var_88163dd40ed18fac); var_e996efa7b58c55d6 = next_node) {
    if(!isDefined(var_e996efa7b58c55d6.target)) {
      break;
    }

    next_node = utility::getStruct(var_e996efa7b58c55d6.target, "targetname");

    if(!isDefined(next_node)) {
      break;
    }

    var_e996efa7b58c55d6.var_88163dd40ed18fac = next_node;
  }
}

function function_eacf7bb0b7dce520(trap, page) {
  function_748a05ca5065be6(trap);
  function_6c1605fd939afaa8(trap);
}

function private function_6c1605fd939afaa8(var_3300b8109b346a8) {
  if(isDefined(var_3300b8109b346a8.var_433b0194464a5e86)) {
    return;
  }

  speed = 80;
  model_name = "equipment_lawnmower_01";
  var_1e667d3d3da60d92 = (0, 90, 0);
  trigger_size = (41, 25, 30);

  if(isDefined(var_3300b8109b346a8.script_parameters)) {
    args = strtok(var_3300b8109b346a8.script_parameters, ";");

    if(args.size >= 1) {
      speed = float(args[0]);
    }

    if(args.size >= 2) {
      model_name = args[1];
    }

    if(args.size >= 3) {
      trigger_size = function_906b71901ebbd19(args[2]);
    }

    if(args.size >= 4) {
      var_1e667d3d3da60d92 = function_906b71901ebbd19(args[3]);
    }
  }

  var_c62c0a54ce45a6e = var_3300b8109b346a8;
  var_c7ea6d807b5f5b59 = vectortoangles(var_c62c0a54ce45a6e.var_88163dd40ed18fac.origin - var_c62c0a54ce45a6e.origin);
  var_3300b8109b346a8.var_433b0194464a5e86 = utility::spawn_model(model_name, var_3300b8109b346a8.origin, var_c7ea6d807b5f5b59);

  if(isDefined(var_3300b8109b346a8.var_433b0194464a5e86)) {
    mover = spawn("script_model", var_3300b8109b346a8.origin);
    mover.angles = var_c7ea6d807b5f5b59;
    mover.script_noteworthy = "hazard_mower";
    mover setModel("tag_origin");
    var_3300b8109b346a8.var_433b0194464a5e86 linkTo(mover, "tag_origin", (0, 0, 0), var_1e667d3d3da60d92);
    trigger = spawn("trigger_box", (0, 0, 0), 0, trigger_size, trigger_size + (1, 1, 1));

    if(!isDefined(trigger)) {
      var_3300b8109b346a8.var_433b0194464a5e86 delete();
      return;
    }

    trigger.owner = mover;
    trigger enablelinkTo();
    trigger.angles = var_c7ea6d807b5f5b59;
    trigger.origin = var_3300b8109b346a8.origin;
    trigger.owner = var_3300b8109b346a8.var_433b0194464a5e86;
    var_3300b8109b346a8.trigger = trigger;
    var_3300b8109b346a8.var_433b0194464a5e86.trigger = trigger;
    trigger linkTo(mover, "tag_origin");
    var_3300b8109b346a8.var_433b0194464a5e86.mover = mover;
    trigger thread function_d8c405106e331887();
    var_3300b8109b346a8.var_433b0194464a5e86.mover function_6ae004ca2f6fdaca();
    var_3300b8109b346a8.var_433b0194464a5e86.mover thread function_3d2cb55c078cae40(var_c62c0a54ce45a6e, speed, trigger);
    var_3300b8109b346a8.var_433b0194464a5e86.mover thread function_983b9d28ad5fab80();
    var_3300b8109b346a8.var_433b0194464a5e86 thread function_8c8adbd1b4b7578b();
  }
}

function private function_d8c405106e331887() {
  self endon(#"death");

  thread function_7e0838d6457f971e(self);

  while(true) {
    self waittill(#"trigger", ent);

    if(function_d60ffeed22d339f6(ent)) {
      continue;
    }

    if(isPlayer(ent)) {
      ent dodamage(abs(ent.health) + 100, ent.origin, self, self);
      ent playRumbleOnEntity("damage_light");
      continue;
    }

    if(ent namespace_716664f8e46a5c3f::iszombie()) {
      ent thread namespace_52aba2f352ef9408::function_afa1f6a404783c8a((0, 0, 220), 18000);
    }
  }
}

function function_d60ffeed22d339f6(ent) {
  if(!self.var_d12598e91b6083d) {
    return true;
  }

  if(!isDefined(ent)) {
    return true;
  }

  if(ent.var_3729e99427f12e73 || ent.ztron.boss || player::isinlaststand(ent)) {
    return true;
  }

  if(!isalive(ent)) {
    return true;
  }

  if(!isDefined(ent.var_aa63d0150ee15274)) {
    ent.var_aa63d0150ee15274 = 0;
  }

  time = gettime();

  if(ent.var_aa63d0150ee15274 > gettime()) {
    return true;
  }

  ent.var_aa63d0150ee15274 = time + 250;
  return false;
}

function function_6ae004ca2f6fdaca() {
  self.objective = objidpoolmanager::createobjective("hud_icon_minimap_player_enemy_ai", zm_utility::function_bd2c15d9f0354e97(), undefined, 1, 1);
  objidpoolmanager::function_9d4895ed38151e46(self.objective, 1);
}

function function_4811e78db44c94bf(target, speed, trigger, var_4e8d6a50d83d5156) {
  self endon(#"death");
  dist = distance2d(self.origin, target.origin);
  new_angles = vectortoangles(target.origin - self.origin);
  rotate_time = absangleclamp180(new_angles[1] - self.angles[1]) / 400;

  if(rotate_time > 0) {
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_lawn_mower_rotate", undefined, self);
    self rotateTo(new_angles, rotate_time);
    self waittill(#"rotatedone");
  }

  move_time = dist / speed;
  trigger.var_d12598e91b6083d = 1;
  self notify(#"start_mowing");

  if(var_4e8d6a50d83d5156 > 0) {
    wait var_4e8d6a50d83d5156;
  }

  self moveTo(target.origin, move_time, 0.5, 0.5);
  self waittill(#"movedone");
  trigger.var_d12598e91b6083d = 0;
  self notify(#"stop_mowing");
}

function function_3d2cb55c078cae40(var_c62c0a54ce45a6e, speed, trigger, var_4e8d6a50d83d5156 = 0) {
  self endon(#"death");

  thread function_6a263aa153f0e590(var_c62c0a54ce45a6e);

  target = undefined;

  while(true) {
    var_76e31abfd8b93b64 = randomint(10);

    while(var_76e31abfd8b93b64) {
      if(!isDefined(target)) {
        target = var_c62c0a54ce45a6e;
      }

      dist = distance2d(self.origin, target.origin);

      if(dist >= 50) {
        function_4811e78db44c94bf(target, speed, trigger, var_4e8d6a50d83d5156);
        wait 1;
        var_76e31abfd8b93b64--;
      } else {
        waitframe();
      }

      target = target.var_88163dd40ed18fac;
    }

    wait randomintrange(3, 5);
  }
}

function private function_983b9d28ad5fab80() {
  self endon(#"death");
  var_9c0f2d2c2c511544 = utility::getfx("ztron_hazard_lawn_mower_debris");

  while(true) {
    msg = utility::waittill_any_return("start_mowing", "stop_mowing");

    if(msg == "stop_mowing") {
      stopFXOnTag(var_9c0f2d2c2c511544, self, "tag_origin");
      namespace_c6844df2197438db::function_7f6675ec960961b3(self);
      namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_lawn_mower_off", undefined, self);
      continue;
    }

    if(msg == "start_mowing") {
      playFXOnTag(var_9c0f2d2c2c511544, self, "tag_origin");
      namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_lawn_mower_on", undefined, self);
      namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_lawn_mower_lp", undefined, self);
    }
  }
}

function function_8c8adbd1b4b7578b() {
  self notify(#"hash_e10ee191537ab52e");
  self endon(#"hash_e10ee191537ab52e");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647(1);
  self waittill(#"destroy_hazard");
  stopFXOnTag(utility::getfx("ztron_hazard_lawn_mower_debris"), self, "tag_origin");
  wait 0.5;

  if(isDefined(self.trigger)) {
    self.trigger delete();
    self.trigger = undefined;
  }

  if(isDefined(self.mover.objective)) {
    objidpoolmanager::returnobjectiveid(self.mover.objective);
    self.mover.objective = undefined;
  }

  if(isDefined(self.mover)) {
    namespace_c6844df2197438db::function_7f6675ec960961b3(self.mover);
    self.mover delete();
    self.mover = undefined;
  }

  if(isDefined(self)) {
    self delete();
  }
}

function private function_906b71901ebbd19(str) {
  output = undefined;
  values = strtok(str, ",");

  if(values.size == 3) {
    output = (float(values[0]), float(values[1]), float(values[2]));
  }

  return output;
}

function function_6a263aa153f0e590(path) {
  self endon(#"death");
  path_start = path;

  while(true) {
    is_enabled = getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1;

    if(is_enabled) {
      var_1bae88947993af0c = path_start;

      while(true) {
        var_46c270567b3df314 = var_1bae88947993af0c.var_88163dd40ed18fac;

        if(!isDefined(var_46c270567b3df314)) {
          var_46c270567b3df314 = path_start;
        }

        line(var_1bae88947993af0c.origin, var_46c270567b3df314.origin, (0, 1, 0), 1);
        var_1bae88947993af0c = var_46c270567b3df314;

        if(var_1bae88947993af0c == path_start) {
          break;
        }
      }
    }

    waitframe();
  }
}

function function_7e0838d6457f971e(trigger) {
  trigger endon(#"death");

  while(true) {
    if(!isDefined(trigger)) {
      return;
    }

    is_enabled = getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1;

    if(is_enabled) {
      drawtrigger(trigger, (1, 0, 0), 0);
    }

    waitframe();
  }
}

# /