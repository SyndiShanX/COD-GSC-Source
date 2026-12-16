/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_645d8ec9686043ed.gsc
**********************************************/

#using scripts\common\active_env\utility;
#using scripts\common\vehicle;
#using scripts\mp\damage;

#namespace roll_up_door;

function function_4ddd17c34732d8b7() {
  level.var_bbf68f2be46430bd = ["ground_drone_unit", "veh_ground_drone_unit", "veh_ground_drone_unit_ob", "super_drone_launcher", "veh_ground_drone_unit_ob_capricorn", "veh_drone_launcher_bomb", "veh_drone_launcher_bomb_mp", "veh_drone_launcher_bomb_ob_capricorn"];

  if(!isDefined(self.target)) {
    return;
  }

  self.var_6332ff0696aef6e = &function_d8cd11c793dfca45;
  self.var_e516158d7664e8fc = &function_cf8ae0e341338092;
  var_2e7acd8784d10d0a = getnoentvolumearray(self.target, #targetname);

  if(var_2e7acd8784d10d0a.size == 0) {
    return;
  }

  foreach(var_7c8434f34acba029 in var_2e7acd8784d10d0a) {
    switch (var_7c8434f34acba029.script_noteworthy) {
      case #"hash_5189556aab7779fb":
        utility::function_9fc28d50a2652cd7(var_7c8434f34acba029);
        self.var_2a8e42ed430f1185 = var_7c8434f34acba029;
        break;
      case #"hash_25e3470529d6c02c":
        self.var_1a782f7366b409b2 = var_7c8434f34acba029;
        break;
      case #"hash_7bdab6b68c88eb97":
        self.var_e958f5af05f687d1 = var_7c8434f34acba029;
        break;
      default:
        break;
    }
  }

  if(isDefined(self.var_e958f5af05f687d1)) {
    thread function_ee411bff297583bb();
  }

  var_f88b9bb292113944 = self getscriptablepartstate("door");
  var_aec451a0a7e4b490 = 0;

  if(var_f88b9bb292113944 == "closed door") {
    var_aec451a0a7e4b490 = 1;
  }
}

function function_cf8ae0e341338092(e_user) {
  var_26d93423a6e37631 = self getscriptablepartstate("door");
  self.var_2a8e42ed430f1185 thread utility::function_5ca354a4734a1bd8();

  if(var_26d93423a6e37631 == "opened") {
    thread function_e517de4d913ae9b0(1);
    self.var_1a782f7366b409b2 thread function_a48236bebed2a1bd(e_user, 1, 1);

    if(isDefined(level.var_79cd625e66d1e20f)) {
      playsoundatpos(self.origin, level.var_79cd625e66d1e20f);
    }
  } else if(isDefined(level.var_e0fb0ef2dae60915)) {
    playsoundatpos(self.origin, level.var_e0fb0ef2dae60915);
  }

  self waittill(#"standby");
  self.var_2a8e42ed430f1185 thread utility::function_9074f7fdf422f8e5();
  self.var_1a782f7366b409b2 notify(#"stop_monitoring");

  if(isDefined(level.var_5d158751bd852b61)) {
    playsoundatpos(self.origin, level.var_5d158751bd852b61);
  }
}

function function_d8cd11c793dfca45() {
  var_26d93423a6e37631 = self getscriptablepartstate("door");

  if(var_26d93423a6e37631 != "opened") {
    return false;
  }

  var_373542293c8085a9 = getentarrayinradius(undefined, undefined, self.var_2a8e42ed430f1185.origin, 200);

  foreach(e_ent in var_373542293c8085a9) {
    if(e_ent.code_classname == "script_vehicle" && e_ent istouching(self.var_2a8e42ed430f1185)) {
      return true;
    }

    if(isbot(e_ent) || isscriptedai(e_ent)) {
      if(e_ent istouching(self.var_e958f5af05f687d1)) {
        return true;
      }
    }
  }

  return false;
}

function private function_e517de4d913ae9b0(delay) {
  level endon(#"game_ended");
  self.var_2a8e42ed430f1185 endon(#"hash_316019751c651d01");
  wait delay;

  while(true) {
    var_373542293c8085a9 = getentarrayinradius("script_vehicle", #code_classname, self.var_2a8e42ed430f1185.origin, 200);

    foreach(e_ent in var_373542293c8085a9) {
      if(e_ent istouching(self.var_2a8e42ed430f1185)) {
        e_ent vehicle::explode(undefined, 1);
      }
    }

    waitframe();
  }
}

function private function_a48236bebed2a1bd(e_user, n_delay, var_5cb4f8bc8ebba77 = undefined) {
  level endon(#"game_ended");
  self endon(#"stop_monitoring");
  wait n_delay;

  while(true) {
    self waittill(#"trigger", e_ent);

    if(isPlayer(e_ent) && ispointinvolume(e_ent.origin, self, 1) && e_ent isonground()) {
      e_player = e_ent;
      e_attacker = e_user;

      if(!isDefined(e_attacker) || e_player.team == e_attacker.team) {
        e_attacker = e_player;
      }

      e_player.nocorpse = var_5cb4f8bc8ebba77;
      damage::addattacker(e_player, e_attacker, undefined, nullweapon(), 0, undefined, undefined, "default", undefined, "MOD_CRUSH");
      e_player kill(self.origin, e_attacker, self, "MOD_CRUSH");
    }
  }
}

function private function_ee411bff297583bb() {
  level endon(#"game_ended");

  while(true) {
    self.var_e958f5af05f687d1 waittill(#"trigger", e_ent);

    if(isbot(e_ent) || isscriptedai(e_ent)) {
      function_17dea0194c4f1719(e_ent);
      continue;
    }

    if(e_ent.classname == "script_vehicle") {
      if(function_1f1b25b5a195f1fe(e_ent)) {
        function_17dea0194c4f1719(e_ent);
      }
    }
  }
}

function private function_1f1b25b5a195f1fe(e_ent) {
  if(e_ent.vehiclename && arraycontains(level.var_bbf68f2be46430bd, e_ent.vehiclename)) {
    return true;
  } else if(e_ent.streakname && arraycontains(level.var_bbf68f2be46430bd, e_ent.streakname)) {
    return true;
  } else if(e_ent.streakref && arraycontains(level.var_bbf68f2be46430bd, e_ent.streakref)) {
    return true;
  } else if(e_ent.superref && arraycontains(level.var_bbf68f2be46430bd, e_ent.superref)) {
    return true;
  }

  return false;
}

function private function_17dea0194c4f1719(var_83b9de892b2ef898) {
  var_26d93423a6e37631 = self getscriptablepartstate("door");

  if(var_26d93423a6e37631 != "closed") {
    return;
  }

  var_c4c19cd0e72fe598 = getentitylessscriptablearray(self.targetname, #target);

  if(var_c4c19cd0e72fe598[0] getscriptablehaspart("arcwire_transmitter")) {
    if(var_c4c19cd0e72fe598[0] getscriptablepartstate("arcwire_transmitter") == "locked") {
      return;
    }

    self notify(#"activate", var_c4c19cd0e72fe598[0], var_83b9de892b2ef898);
  }
}