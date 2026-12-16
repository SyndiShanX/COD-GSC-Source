/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_176a23bf33ecb7df.gsc
**********************************************/

#using script_4f9ce8d249a99f4a;
#using script_70843a09189799b6;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\weapon;

#namespace chaff_debuff;

function function_3ba1a20f5cea982() {
  if(utility::issharedfuncdefined(#"chaff", #"init")) {
    [[utility::getsharedfunc(#"chaff", #"init")]]();
  }
}

function function_97b81cce56e58a2b(data, time) {
  if(level.gameended) {
    return;
  }

  if(!isDefined(time) || time <= 0) {
    time = 8;
  }

  function_9c5a197251fae8e9(data);
  function_3cfc15c8035560c6(data, time);

  if(isDefined(data.victim)) {
    data.victim remove_chaff();
  }
}

function function_caf3a923c2bb98d5(data) {
  chaffcount = data.victim function_4ae66efe2d06fde4();

  if(chaffcount <= 1 || data.victim.isdestroyed) {
    data.victim clear_chaff();
    return;
  }

  data.victim remove_chaff();
}

function function_18822524b5dbcf8() {
  level utility::waittill_any("game_ended", "round_end_finished", "start_game_ended");
}

function function_3cfc15c8035560c6(data, time) {
  data.victim endon(#"death_or_disconnect");
  level endon(#"game_ended");
  data.victim utility::waittill_any_timeout(time, "chaff_cleared", "death", "player_killed_no_faux_death");
}

function function_9c5a197251fae8e9(data) {
  assert(isDefined(data), "<dev string:x24>");
  assert(isDefined(data.attacker), "<dev string:x47>");
  assert(isDefined(data.victim), "<dev string:x75>");

  if(isDefined(self.perks["specialty_chaff_immunity"])) {
    return;
  }

  assert(isDefined(data.objweapon), "<dev string:xa1>");
  assert(isweapon(data.objweapon), "<dev string:xd0>");

  if(!isDefined(data.damage)) {
    data.damage = 1;
  }

  if(!isDefined(data.meansofdeath)) {
    data.meansofdeath = "MOD_EXPLOSIVE";
  }

  if(!isDefined(data.point)) {
    data.point = (0, 0, 0);
  }

  if(!isDefined(data.direction_vec)) {
    data.direction_vec = (0, 0, 0);
  }

  if(!isDefined(data.modelname)) {
    data.modelname = 0;
  }

  if(!isDefined(data.partname)) {
    data.partname = "";
  }

  if(!isDefined(data.tagname)) {
    data.tagname = 0;
  }

  if(!isDefined(data.damageflags)) {
    data.damageflags = 0;
  }

  if(!isDefined(data.hitloc)) {
    data.hitloc = "none";
  }

  if(!isDefined(data.timeoffset)) {
    data.timeoffset = 0;
  }

  if(!isDefined(data.victim.chaffcount)) {
    data.victim.chaffcount = 0;
  }

  data.victim.chaffcount++;

  if(data.victim.chaffcount == 1) {
    if(isPlayer(data.victim)) {
      data.victim thread function_622251f36e4c8a3(data);
    }

    var_b8a96ee9743d4077 = function_a23ffb8cbea19ede(data.victim);

    if(var_b8a96ee9743d4077) {
      data.victim thread[[var_b8a96ee9743d4077]](data);
    }

    data.victim notify(#"hash_3e03a37aa1e7bc3f", data);
  }

  if(isDefined(data.victim.var_65a9d2532604aa9f)) {
    data.victim thread[[data.victim.var_65a9d2532604aa9f]](data);
  }

  data.victim notify(#"hash_6264cdab425f8e47", data);
}

function remove_chaff() {
  if(!isDefined(self.chaffcount)) {
    return;
  }

  self.chaffcount--;

  if(isDefined(self.var_be9a70e97adc8313)) {
    self thread[[self.var_be9a70e97adc8313]]();
  }

  self notify(#"hash_bb3f6dd180e5f66a");

  if(self.chaffcount == 0) {
    clear_chaff(0);
  }
}

function clear_chaff(fromdeath) {
  if(isDefined(self.chaffcount)) {
    self.chaffcount = undefined;
    var_e4459d2be1040ffe = function_27df2dbd89b86d69(self);

    if(isPlayer(self)) {
      thread function_acaf3520ed93d35d(istrue(fromdeath));
    } else if(var_e4459d2be1040ffe) {
      self thread[[var_e4459d2be1040ffe]](istrue(fromdeath));
    }

    self notify(#"chaff_cleared");
  }
}

function allow_chaff(status) {
  if(isPlayer(self)) {
    function_800a0e4879a23d5b(status);
    return;
  }

  if(!isDefined(self.var_5a5cdf232c6a1cd7)) {
    self.var_5a5cdf232c6a1cd7 = 0;
  }

  if(status) {
    assert(self.var_5a5cdf232c6a1cd7 > 0, "<dev string:x105>");
    self.var_5a5cdf232c6a1cd7--;
    return;
  }

  self.var_5a5cdf232c6a1cd7++;
}

function function_d67429e07ae8dc90() {
  if(isPlayer(self)) {
    return function_dce5c6eabfa6745e();
  } else if(self.exploding) {
    return 0;
  } else if(self.var_5a5cdf232c6a1cd7) {
    return 0;
  }

  return 1;
}

function function_50aa2466c12eaf62() {
  return self.chaffcount > 0;
}

function function_dfeb1073938ef1() {
  if(isDefined(self.chaffcount)) {
    return self.chaffcount;
  }

  return 0;
}

function function_3860212a5ec36b56(applycallback) {
  self.var_65a9d2532604aa9f = applycallback;
}

function function_4118b0299dc40ea(startcallback) {
  self.var_b8a96ee9743d4077 = startcallback;
}

function function_a23ffb8cbea19ede(entity) {
  var_7237854e3be197ca = entity.var_b8a96ee9743d4077;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(entity && entity vehicle::is_vehicle() && !entity vehicle::is_husk()) {
    return &namespace_7482da0ef97c9b6::function_75dc5d074b2b2b43;
  }
}

function function_324dd42a2703bc25(clearcallback) {
  self.var_e4459d2be1040ffe = clearcallback;
}

function function_27df2dbd89b86d69(entity) {
  var_7237854e3be197ca = entity.var_e4459d2be1040ffe;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(entity && entity vehicle::is_vehicle() && !entity vehicle::is_husk()) {
    return &namespace_7482da0ef97c9b6::function_c0b7001382e8c258;
  }
}

function function_b170924043785a46(ent) {
  data = function_5c425065e86e629e();
  id = ent getentitynumber();
  data.ents[id] = ent;
  return id;
}

function play_scramble(scramblelevel, isjammer) {
  if(isjammer) {
    function_23339a8a84d1fbd5(scramblelevel);
    return;
  }

  function_f966e23bd8f1adb5(scramblelevel);
}

function stop_scramble(scramblelevel, isjammer) {
  if(isjammer) {
    function_5fe901df82a4dc8b(scramblelevel);
    return;
  }

  function_c1fa63136ba5a433(scramblelevel);
}

function function_67d03d9afb12016d(scramblelevel, var_fddfd3341b09e1e9) {
  if(var_fddfd3341b09e1e9) {
    return (isDefined(self.var_91b62dd5b67835ca) && isDefined(self.var_91b62dd5b67835ca[scramblelevel]));
  }

  return isDefined(self.var_18888c92cdefaa14) && isDefined(self.var_18888c92cdefaa14[scramblelevel]);
}

function function_f966e23bd8f1adb5(scramblelevel) {
  if(scramblelevel == 0) {
    return;
  }

  if(!isDefined(self.var_18888c92cdefaa14)) {
    self.var_18888c92cdefaa14 = [];
  }

  var_cdf1652d61c7ff64 = self.var_18888c92cdefaa14[scramblelevel];

  if(!isDefined(var_cdf1652d61c7ff64)) {
    var_cdf1652d61c7ff64 = 0;
  }

  self.var_18888c92cdefaa14[scramblelevel] = var_cdf1652d61c7ff64 + 1;
  function_f6e3d402f84650af();
}

function function_c1fa63136ba5a433(scramblelevel) {
  if(scramblelevel == 0) {
    return;
  }

  assert(isDefined(self.var_18888c92cdefaa14), "<dev string:x13e>");
  assert(isDefined(self.var_18888c92cdefaa14[scramblelevel]), "<dev string:x169>");
  self.var_18888c92cdefaa14[scramblelevel] -= 1;

  if(self.var_18888c92cdefaa14[scramblelevel] == 0) {
    self.var_18888c92cdefaa14[scramblelevel] = undefined;
  }

  function_f6e3d402f84650af();
}

function function_53ec3c1f49e7c8d0() {
  self.var_18888c92cdefaa14 = [];
  function_f6e3d402f84650af();
  self notify(#"hash_74e1c7169ac9c873");
}

function private function_f6e3d402f84650af() {
  highestlevel = 0;

  foreach(scramblelevel, _ in self.var_18888c92cdefaa14) {
    if(scramblelevel > highestlevel) {
      highestlevel = scramblelevel;
    }
  }

  self setclientomnvar("ui_scrambler_strength", highestlevel);
}

function private function_30ddcad19b4f39d7() {
  highestlevel = 0;

  foreach(scramblelevel, _ in self.var_91b62dd5b67835ca) {
    if(scramblelevel > highestlevel) {
      highestlevel = scramblelevel;
    }
  }

  self setclientomnvar("ui_jammer_strength", highestlevel);
}

function function_23339a8a84d1fbd5(scramblelevel) {
  if(scramblelevel == 0) {
    return;
  }

  if(!isDefined(self.var_91b62dd5b67835ca)) {
    self.var_91b62dd5b67835ca = [];
  }

  var_718caaba1a64a76b = self.var_91b62dd5b67835ca[scramblelevel];

  if(!isDefined(var_718caaba1a64a76b)) {
    var_718caaba1a64a76b = 0;
  }

  self.var_91b62dd5b67835ca[scramblelevel] = var_718caaba1a64a76b + 1;
  function_30ddcad19b4f39d7();
}

function function_5fe901df82a4dc8b(scramblelevel) {
  if(scramblelevel == 0) {
    return;
  }

  assert(isDefined(self.var_91b62dd5b67835ca), "<dev string:x19f>");
  assert(isDefined(self.var_91b62dd5b67835ca[scramblelevel]), "<dev string:x1d1>");
  self.var_91b62dd5b67835ca[scramblelevel] -= 1;

  if(self.var_91b62dd5b67835ca[scramblelevel] == 0) {
    self.var_91b62dd5b67835ca[scramblelevel] = undefined;
  }

  function_30ddcad19b4f39d7();
}

function play_scramble_for_player_until_cleared(player, scramblelevel) {
  player function_f966e23bd8f1adb5(scramblelevel);
  utility::waittill_any("chaff_cleared", "death");

  if(isDefined(player)) {
    player function_c1fa63136ba5a433(scramblelevel);
  }
}

function function_2eb2a0b9290e24a7(player, scramblelevel) {
  player function_f966e23bd8f1adb5(scramblelevel);
  utility::waittill_any("dronegun_chaff_cleared", "death");

  if(isDefined(player)) {
    player function_c1fa63136ba5a433(scramblelevel);
  }
}

function private function_800a0e4879a23d5b(status) {
  if(utility::issharedfuncdefined(#"chaff", #"hash_7bf11ba4cff7a09")) {
    self[[utility::getsharedfunc(#"chaff", #"hash_7bf11ba4cff7a09")]](status);
  }
}

function private function_4ae66efe2d06fde4() {
  if(!isDefined(self.chaffcount)) {
    return 0;
  }

  return self.chaffcount;
}

function private function_dce5c6eabfa6745e() {
  if(!player::isreallyalive()) {
    return false;
  }

  if(utility::issharedfuncdefined(#"chaff", #"hash_4dc715b76d91c97d")) {
    return ![[utility::getsharedfunc(#"chaff", #"hash_4dc715b76d91c97d")]]();
  }

  return true;
}

function private function_622251f36e4c8a3(data, disablehud, var_24a10e3655301a95) {
  if(utility::issharedfuncdefined(#"chaff", #"hash_5bde5614f7ca9fec")) {
    self[[utility::getsharedfunc(#"chaff", #"hash_5bde5614f7ca9fec")]](data);
  }

  function_f966e23bd8f1adb5(5);
}

function private function_acaf3520ed93d35d(fromdeath) {
  function_c1fa63136ba5a433(5);
}

function private function_d04ba15c82ac5ce6() {
  data = spawnStruct();
  level.chaff = data;
  level.chaff.ents = [];
}

function private function_5c425065e86e629e() {
  if(!isDefined(level.chaff)) {
    function_d04ba15c82ac5ce6();
  }

  return level.chaff;
}

function function_f4f5b9aab9518089(entity, applycallback, startcallback, clearcallback) {
  if(isDefined(applycallback)) {
    entity function_3860212a5ec36b56(applycallback);
  }

  if(isDefined(startcallback)) {
    entity function_4118b0299dc40ea(startcallback);
  }

  if(isDefined(clearcallback)) {
    entity function_324dd42a2703bc25(clearcallback);
  }

  if(!isDefined(level.var_96c895c9edc11143)) {
    level.var_96c895c9edc11143 = [];
  }

  if(isDefined(entity)) {
    level.var_96c895c9edc11143[entity getentitynumber()] = entity;
  }
}

function function_3ee1ef344899b04e(entity) {
  if(!isDefined(level.var_96c895c9edc11143)) {
    return;
  }

  if(!isDefined(entity)) {
    return;
  }

  entitynumber = entity getentitynumber();

  if(!isDefined(level.var_96c895c9edc11143[entitynumber])) {
    return;
  }

  level.var_96c895c9edc11143[entitynumber] = undefined;
}

function private function_191009a5ce4d4f80(ents, optionalorigin, var_1f592e6215a3dc4d) {
  if(isDefined(optionalorigin)) {
    if(distancesquared(self.origin, optionalorigin) > var_1f592e6215a3dc4d) {
      return false;
    }
  }

  if(arraycontains(ents, self)) {
    return false;
  }

  return true;
}

function function_ef6ab3f5d7d1c843(optionalorigin, optionalradius) {
  data = function_5c425065e86e629e();
  radiussquared = undefined;

  if(isDefined(optionalradius)) {
    radiussquared = optionalradius * optionalradius;
  }

  ents = [];

  foreach(ent in data.ents) {
    if(isDefined(ent) && ent function_d67429e07ae8dc90() && ent function_191009a5ce4d4f80(ents, optionalorigin, radiussquared)) {
      ents[ents.size] = ent;
    }
  }

  var_67c907dcd9d8feab = weapon::function_3aafcaf7ff6dea9e();

  foreach(mine in var_67c907dcd9d8feab) {
    if(isDefined(mine) && mine function_d67429e07ae8dc90() && mine function_191009a5ce4d4f80(ents, optionalorigin, radiussquared)) {
      ents[ents.size] = mine;
    }
  }

  turrets = getEntArray("misc_turret", #classname);

  foreach(turret in turrets) {
    if(isDefined(turret) && turret function_d67429e07ae8dc90() && turret function_191009a5ce4d4f80(ents, optionalorigin, radiussquared)) {
      ents[ents.size] = turret;
    }
  }

  if(isDefined(level.activekillstreaks)) {
    foreach(streak in level.activekillstreaks) {
      if(isDefined(streak) && streak function_d67429e07ae8dc90() && streak function_191009a5ce4d4f80(ents, optionalorigin, radiussquared)) {
        ents[ents.size] = streak;
      }
    }
  }

  if(isDefined(level.vehicle)) {
    foreach(vehicles in level.vehicle.instances) {
      foreach(vehicle in vehicles) {
        if(isDefined(vehicle) && vehicle function_d67429e07ae8dc90() && vehicle function_191009a5ce4d4f80(ents, optionalorigin, radiussquared)) {
          ents[ents.size] = vehicle;
        }
      }
    }
  }

  if(isDefined(level.var_96c895c9edc11143)) {
    foreach(equipment in level.var_96c895c9edc11143) {
      if(isDefined(equipment) && equipment function_d67429e07ae8dc90() && equipment function_191009a5ce4d4f80(ents, optionalorigin, radiussquared)) {
        ents[ents.size] = equipment;
      }
    }
  }

  if(isDefined(level.var_47db1c47e5f5c1e3)) {
    foreach(drone in level.var_47db1c47e5f5c1e3) {
      if(isDefined(drone) && !drone.isdestroyed && drone function_191009a5ce4d4f80(ents, optionalorigin, radiussquared)) {
        ents[ents.size] = drone;
      }
    }
  }

  if(isDefined(level.holdprop) && level.holdprop.canchaff) {
    foreach(stronghold in level.var_df22daa69acc2d5.chosenfortresses) {
      if(isDefined(stronghold.task) && isDefined(stronghold.task.holdpoint) && stronghold.task.holdpoint.trigger function_191009a5ce4d4f80(ents, optionalorigin, radiussquared)) {
        ents[ents.size] = stronghold.task.holdpoint.trigger;
      }
    }
  }

  foreach(player in level.players) {
    if(!isPlayer(player) && player function_d67429e07ae8dc90() && player function_191009a5ce4d4f80(ents, optionalorigin, radiussquared)) {
      ents[ents.size] = player;
    }
  }

  if(isDefined(level.var_8c8182fac41f5110)) {
    foreach(extraent in level.var_8c8182fac41f5110) {
      if(extraent function_191009a5ce4d4f80(ents, optionalorigin, radiussquared)) {
        ents[ents.size] = extraent;
      }
    }
  }

  return ents;
}