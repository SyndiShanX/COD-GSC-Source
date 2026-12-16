/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\status_effects\effect_burn.gsc
*********************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\status_effects\status_effects;
#using scripts\common\throttle;
#using scripts\common\utility;

#namespace effect_burn;

function burn(durations, damage, var_cf730378ec6521c2, attacker, unique_id, var_7c6031633ffb5dfe, inflictor, var_749345f344f55b77, var_c48a6eb5dc332b68 = 0, weaponobj, var_524b2ed803d31b06 = 0, var_cfbaff0d3c40cb59 = 1, var_c81e17a67ccff5e5 = 0, var_44cbc86307493398 = 1, var_4dcec8d502e17e00 = 0) {
  if(!isPlayer(self) && isai(self) && !self.aisettings.var_652102b804cce911) {
    return 0;
  }

  if(status_effects::function_98e705c3c729bbbc("burn") && var_c48a6eb5dc332b68) {
    if(isDefined(unique_id)) {
      foreach(var_c6321cb8cd32b6a0 in self.status_effects["burn"]) {
        if(var_c6321cb8cd32b6a0.unique_id == unique_id) {
          if(var_c81e17a67ccff5e5) {
            status_effects::function_a541569a5cf7126b("burn", unique_id, durations);
          }

          return;
        }
      }
    }
  }

  if(unique_id && var_c81e17a67ccff5e5 && status_effects::function_fa35fc2723e956eb("burn", unique_id)) {
    status_effects::function_a541569a5cf7126b("burn", unique_id, durations);
    return;
  }

  var_8a1c02309faa4a0b = 0;

  if(status_effects::function_98e705c3c729bbbc("burn")) {
    var_8a1c02309faa4a0b = 1;
  }

  var_465e7c1867fba54d = status_effects::function_93edde8d0fe48bb6("burn", durations, unique_id, &function_4944e88aa5aab05a, &function_be4261333fc6b61d, var_749345f344f55b77);
  var_465e7c1867fba54d.var_7c6031633ffb5dfe = var_7c6031633ffb5dfe;
  var_465e7c1867fba54d.damage = damage;
  var_465e7c1867fba54d.var_cf730378ec6521c2 = var_cf730378ec6521c2;
  var_465e7c1867fba54d.attacker = attacker;
  var_465e7c1867fba54d.inflictor = inflictor;
  var_465e7c1867fba54d.var_cdcbf96fc2d0074b = gettime();
  var_465e7c1867fba54d.var_8a1c02309faa4a0b = var_8a1c02309faa4a0b;
  var_465e7c1867fba54d.weaponobj = weaponobj;
  var_465e7c1867fba54d.var_524b2ed803d31b06 = var_524b2ed803d31b06;
  var_465e7c1867fba54d.var_cfbaff0d3c40cb59 = var_cfbaff0d3c40cb59;
  var_465e7c1867fba54d.var_44cbc86307493398 = var_44cbc86307493398;
  var_465e7c1867fba54d.var_4dcec8d502e17e00 = var_4dcec8d502e17e00;

  if(isDefined(var_465e7c1867fba54d.inflictor) && isDefined(var_465e7c1867fba54d.inflictor.weapon_name) && (issubstr(var_465e7c1867fba54d.inflictor.weapon_name, "dark_aether") || var_465e7c1867fba54d.inflictor.weapon_name == "sat_molotov_zm_purple")) {
    var_465e7c1867fba54d.var_7dddc60e0205506b = "_purple";
  }

  if(isDefined(weaponobj) && isDefined(weaponobj.basename) && issubstr(weaponobj.basename, "dark_flare")) {
    var_465e7c1867fba54d.var_7dddc60e0205506b = "_shadow";
  }

  if(var_749345f344f55b77 == "purple_fire") {
    var_465e7c1867fba54d.var_7dddc60e0205506b = "_purple";
    var_749345f344f55b77 = "fire";
    var_465e7c1867fba54d.var_749345f344f55b77 = "fire";
  }

  if(var_7c6031633ffb5dfe == "_locust_ww") {
    var_465e7c1867fba54d.var_7dddc60e0205506b = "_locust_ww";
  }

  if(var_7c6031633ffb5dfe == "_locust_ww_pap") {
    var_465e7c1867fba54d.var_7dddc60e0205506b = "_locust_ww_pap";
  }

  if(isPlayer(attacker) && var_749345f344f55b77 == "fire" && unique_id != "dragonsbreath") {
    if(!isDefined(unique_id) || !status_effects::function_fa35fc2723e956eb("burn", unique_id)) {
      attacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"ignited");
    }
  }

  return status_effects::function_3747671c47b03216(var_465e7c1867fba54d);
}

function private function_4944e88aa5aab05a(var_33fdfc6a4e62e0b3) {
  if(var_33fdfc6a4e62e0b3.damage > 0) {
    thread function_ec15f39fbdc983de(var_33fdfc6a4e62e0b3);
  }

  if(var_33fdfc6a4e62e0b3.var_8a1c02309faa4a0b) {
    waitframe();
  }

  if(isalive(self) && isDefined(var_33fdfc6a4e62e0b3)) {
    if(var_33fdfc6a4e62e0b3.var_7c6031633ffb5dfe == "_nburst") {
      if(isPlayer(var_33fdfc6a4e62e0b3.attacker)) {
        if(var_33fdfc6a4e62e0b3.attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"napalmburst_damage_boost")) {
          function_4da60ee03c8e537d("napalm_burned", "napalm_burned_thermite", var_33fdfc6a4e62e0b3);
        } else {
          function_4da60ee03c8e537d("napalm_burned", "napalm_burned", var_33fdfc6a4e62e0b3);
        }
      } else {
        function_4da60ee03c8e537d("napalm_burned", "napalm_burned", var_33fdfc6a4e62e0b3);
      }

      return;
    }

    if(var_33fdfc6a4e62e0b3.var_7c6031633ffb5dfe == "_wraith") {
      function_4da60ee03c8e537d("wraith_burned", "wraith_burned", var_33fdfc6a4e62e0b3);
      return;
    }

    if(var_33fdfc6a4e62e0b3.var_749345f344f55b77 == "poison") {
      function_4da60ee03c8e537d("poisoned", "poisoned", var_33fdfc6a4e62e0b3);
      return;
    }

    var_7dddc60e0205506b = var_33fdfc6a4e62e0b3.var_7dddc60e0205506b ?? "";
    function_4da60ee03c8e537d("burned" + var_7dddc60e0205506b, "burned", var_33fdfc6a4e62e0b3);
  }
}

function private function_be4261333fc6b61d(var_33fdfc6a4e62e0b3) {
  if(var_33fdfc6a4e62e0b3.var_721a3ba8345b9108 == "burn") {
    if(var_33fdfc6a4e62e0b3.var_7c6031633ffb5dfe == "_nburst") {
      function_7b689077b56855ae("napalm_burned", "napalm_burned", var_33fdfc6a4e62e0b3);
      return;
    }

    if(var_33fdfc6a4e62e0b3.var_7c6031633ffb5dfe == "_wraith") {
      function_7b689077b56855ae("wraith_burned", "wraith_burned", var_33fdfc6a4e62e0b3);
      return;
    }

    if(var_33fdfc6a4e62e0b3.var_749345f344f55b77 == "poison") {
      function_7b689077b56855ae("poisoned", "poisoned", var_33fdfc6a4e62e0b3);
      return;
    }

    function_7b689077b56855ae("burned", "burned", var_33fdfc6a4e62e0b3);
  }
}

function private function_4da60ee03c8e537d(flag, message, var_33fdfc6a4e62e0b3) {
  utility::ent_flag_set(flag);
  callback::callback(message, var_33fdfc6a4e62e0b3);

  if(self.type != "zombie") {
    function_502bd688762aba27(message, var_33fdfc6a4e62e0b3);
  }
}

function private function_7b689077b56855ae(flag, message, var_33fdfc6a4e62e0b3) {
  utility::ent_flag_clear(flag);
  callback::callback(message + "_end", var_33fdfc6a4e62e0b3);

  if(self.type != "zombie") {
    function_209d36940dfdfbe8(message, var_33fdfc6a4e62e0b3);
  }
}

function private function_502bd688762aba27(message, var_33fdfc6a4e62e0b3) {
  if(!isalive(self)) {
    return;
  }

  utility::function_32b24db3127bff40(message, message + "_on");

  if(isDefined(self._blackboard) && var_33fdfc6a4e62e0b3.var_44cbc86307493398) {
    self._blackboard.isburning = 1;
    self.var_553ae45c1a5786fb = gettime();
  }

  if(!(isDefined(var_33fdfc6a4e62e0b3.attacker) && isDefined(var_33fdfc6a4e62e0b3.attacker.origin))) {
    self.burningdirection = "right";
    return;
  }

  origin = var_33fdfc6a4e62e0b3.attacker.origin;
  right = anglestoright(self.angles);
  var_41b92667211d327f = vectorNormalize(origin - self.origin);

  if(vectordot(right, var_41b92667211d327f) > 0) {
    self.burningdirection = "right";
    return;
  }

  self.burningdirection = "left";
}

function private function_209d36940dfdfbe8(message, var_33fdfc6a4e62e0b3) {
  victim = self;

  if(!isagent(victim)) {
    return;
  }

  level ai::remove_blackboard_isburning(victim);

  if(isDefined(victim) && isDefined(victim._blackboard)) {
    victim.burningdirection = undefined;
  }

  victim utility::function_32b24db3127bff40(message, message + "_off");
}

function private function_ec15f39fbdc983de(effect) {
  self notify(#"hash_c006e975199786ca");
  self endon(#"hash_c006e975199786ca");
  self endon(#"death");
  waitframe();

  while(self.status_effects["burn"].size > 0) {
    damage_amount = 0;
    var_53572c9cefffc09c = 1;
    var_1b3eb30b79d38a4d = undefined;
    inflictor = var_1b3eb30b79d38a4d;

    foreach(var_465e7c1867fba54d in self.status_effects["burn"]) {
      now = gettime();

      if(now < var_465e7c1867fba54d.end_time && now >= var_465e7c1867fba54d.var_cdcbf96fc2d0074b && var_465e7c1867fba54d.damage > 0) {
        var_465e7c1867fba54d.var_e45a1340b3decd = 1;
        var_465e7c1867fba54d.var_cdcbf96fc2d0074b += utility::function_4b74c15943231980(var_465e7c1867fba54d.var_cf730378ec6521c2);
        damage_amount += var_465e7c1867fba54d.damage;

        if(self.health - damage_amount < 1 && isDefined(effect.var_7c6031633ffb5dfe) && isai(self)) {
          self.var_e797f68de73ece4e = effect.var_7c6031633ffb5dfe;
        }

        if(isent(var_465e7c1867fba54d.attacker)) {
          var_1b3eb30b79d38a4d = var_465e7c1867fba54d.attacker;
        }

        if(isDefined(var_465e7c1867fba54d.inflictor)) {
          inflictor = var_465e7c1867fba54d.inflictor;
        }

        self.var_553ae45c1a5786fb = gettime();
      }
    }

    if(self.status_effects["burn"].size > 1) {
      foreach(var_465e7c1867fba54d in self.status_effects["burn"]) {
        if(!var_465e7c1867fba54d.var_e45a1340b3decd) {
          var_53572c9cefffc09c = 0;
          break;
        }
      }
    }

    if(var_53572c9cefffc09c) {
      idflags = 536870912;

      foreach(var_465e7c1867fba54d in self.status_effects["burn"]) {
        var_465e7c1867fba54d.var_e45a1340b3decd = undefined;

        if(var_465e7c1867fba54d.var_cfbaff0d3c40cb59) {
          idflags |= 65536;
        }

        if(var_465e7c1867fba54d.var_524b2ed803d31b06 && isai(self)) {
          idflags |= 1073741824;
        }

        if(var_465e7c1867fba54d.var_4dcec8d502e17e00) {
          idflags |= 137438953472;
        }
      }

      var_1ebfa6f735082ffd = effect.var_749345f344f55b77 == "poison" ? "MOD_ELEMENTAL_TOXIC" : "MOD_ELEMENTAL_FIRE";
      self.var_183f4d5d5cc70f29 = 1;
      self dodamage(damage_amount, self.origin, var_1b3eb30b79d38a4d, inflictor, var_1ebfa6f735082ffd, effect.weaponobj ?? "<explicitweaponnone>", "none", undefined, idflags);
      self.var_183f4d5d5cc70f29 = undefined;
    }

    throttle::throttle_wait_in_queue(function_e695fbd9dce20053(), self);
  }
}

function private function_e695fbd9dce20053() {
  if(!isDefined(level.var_2f7d90248d3dffc3)) {
    level.var_2f7d90248d3dffc3 = throttle::throttle_initialize("status_effect_burn", 2);
  }

  return level.var_2f7d90248d3dffc3;
}