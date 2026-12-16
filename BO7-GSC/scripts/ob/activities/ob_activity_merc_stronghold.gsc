/*****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\ob\activities\ob_activity_merc_stronghold.gsc
*****************************************************************/

#using script_1284b3cfbb3c5dff;
#using scripts\mp\tripwire.gsc;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using script_41b44f1eb238e6ff;
#using script_53c2c322b3861114;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\ob\jailbreak_machine.gsc;
#using script_60cd1c57e94be8d7;
#using scripts\ob\systems\region_difficulty_manager.gsc;
#using scripts\common\spatial_zone_container.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\equipment\at_mine;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\debug;
#using scripts\mp\utility\squad_utility;
#using scripts\ob\activities\ob_activity_definition_utils;
#using scripts\ob\activities\ob_activity_vo_utility;
#using scripts\ob\ob_interactions_util;
#using scripts\ob\ob_soldier_util;
#using scripts\ob\systems\ob_humans;
#using scripts\ob\systems\ob_locksandkeys;
#using scripts\ob\systems\ob_music;

#namespace ob_activity_merc_stronghold;

function private autoexec __init__system__() {
  system::register(#"ob_activity_merc_stronghold", #"activity_common", &function_74e7ba836873b011, undefined);
}

function private function_74e7ba836873b011() {
  activity_common::registeractivitytype("REV_OB_MERC_STRONGHOLD", &function_5fc334c23337cf11);
}

function function_5fc334c23337cf11() {
  activity_common::function_944074f3079c1d4e("REV_OB_MERC_STRONGHOLD", 0, &function_967d2398999f8e58);
  activity_common::function_944074f3079c1d4e("REV_OB_MERC_STRONGHOLD", 1, &function_a71783b87326e6d8);
  activity_common::function_944074f3079c1d4e("REV_OB_MERC_STRONGHOLD", 2, &function_cd6be31f3c6370d4);
  activity_common::function_944074f3079c1d4e("REV_OB_MERC_STRONGHOLD", 3, &function_67ffd405d04b427);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_7730c783c0e4be5c, "REV_OB_MERC_STRONGHOLD");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left_activity, "REV_OB_MERC_STRONGHOLD");

  level thread function_19ad3d93d3481d87();

  utility::registersharedfunc("ob_merc_stronghold_door", #"hack", &function_ec00319d5c9ab121);
  utility::registersharedfunc("ob_merc_stronghold_door", #"start_hacking", &function_b0b67ab23297e563);
  utility::registersharedfunc("ob_merc_stronghold_rollup_door", #"hack", &function_dc125b66ee3ec220);
  utility::registersharedfunc("ob_merc_stronghold_rollup_door", #"start_hacking", &function_b0b67ab23297e563);
  scriptable::scriptable_addusedcallbackbypart("stronghold_door_usable", &function_88fdcfb08bee8d5a);

  if(!level.var_3b56f00a3f54ab26) {
    level.var_3b56f00a3f54ab26 = throttle::throttle_initialize("ob_stronghold_lockdoor", 2);
  }

  level.var_82d9194bfc9e8cc8 = throttle::throttle_initialize("ob_stronghold_cache", 1);
  level.var_8dfdf14a89a205d2 = throttle::throttle_initialize("ob_stronghold_tripwire", 1);
}

function function_967d2398999f8e58() {
  if(!isDefined(self)) {
    println("<dev string:x24>");
    return;
  }

  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_91c91f4a631c481d = namespace_9085ae059032a84f::function_837a0c8626c9b419();
  self.var_8a5f3e13cb58e019 = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_f05e28d7af814fdd = utility::getStruct(self.varianttag + "_main", "targetname");
  level namespace_bb51c84aaaa8188f::function_ef5b9bf8dee0f26d(self);

  if(!isDefined(self.var_f05e28d7af814fdd)) {
    println("<dev string:xcd>" + self.varianttag + "<dev string:xe7>");
    return;
  }

  if(!isDefined(self.var_f05e28d7af814fdd.target)) {
    println("<dev string:xcd>" + self.varianttag + "<dev string:x173>");
    return;
  }

  var_b88cff45f0beffdb = utility::getStructArray(self.var_f05e28d7af814fdd.target, "targetname");

  if(!isDefined(var_b88cff45f0beffdb) || var_b88cff45f0beffdb.size == 0) {
    println("<dev string:xcd>" + self.varianttag + "<dev string:x209>");
    return;
  }

  self.var_c0c940b175bdf3ca = function_47c86977a18df38b(var_b88cff45f0beffdb, self.var_f05e28d7af814fdd.origin);
  [self.var_e30504b949ebb78c] = strtok(self.var_c0c940b175bdf3ca.target, "_");

  if(!isDefined(self.var_c0c940b175bdf3ca)) {
    println("<dev string:xcd>" + self.varianttag + "<dev string:x295>");
    return;
  }

  self.var_c0c940b175bdf3ca.activityinstance = self;
  self.var_eb51a66245793b10 = 1;

  if(isDefined(self.var_c0c940b175bdf3ca.script_noteworthy)) {
    self.var_eb51a66245793b10 = int(self.var_c0c940b175bdf3ca.script_noteworthy);
  }

  self.var_632325932a5077b5 = istrue(self.var_8a5f3e13cb58e019.var_78511fa2912ca753);
  scriptables = getentitylessscriptablearray(self.var_c0c940b175bdf3ca.target, #targetname, self.var_c0c940b175bdf3ca.origin, 1500);
  var_c8544e23864cebad = arraycombine(utility::getStructArray(self.var_c0c940b175bdf3ca.target, "targetname"), scriptables, getnoentvolumearray(self.var_c0c940b175bdf3ca.target, #targetname));
  self.var_7cf06c4932e531f3 = [];
  self.var_b65091063dffc8f1 = [];
  self.var_d4c224d9c5d1d32f = [];
  self.var_e7783debfa42fb13 = [];
  self.tripwires = [];
  self.var_bcfbd1c448f5edb = [];
  self.alarm_lights = [];
  self.var_e448bc81c2426cf9 = [];

  foreach(struct in var_c8544e23864cebad) {
    if(!isDefined(struct.script_noteworthy)) {
      continue;
    }

    switch (struct.script_noteworthy) {
      case #"hash_2a78ee15440a7a06":
        struct.var_34b4ebb3144ed460 = 1;
        self.var_b65091063dffc8f1[self.var_b65091063dffc8f1.size] = struct;
        break;
      case #"hash_106df5d1729e996":
        self.var_b65091063dffc8f1[self.var_b65091063dffc8f1.size] = struct;
        break;
      case #"hash_c7833a7b1cbbcbb8":
        self.var_e7783debfa42fb13[self.var_e7783debfa42fb13.size] = struct;
        break;
      case #"hash_c4b0e76a67e9b991":
        self.var_d4c224d9c5d1d32f[self.var_d4c224d9c5d1d32f.size] = struct;
        break;
    }
  }

  function_42a927ae2958f129();
  function_1f8e81b283e9e63f();
  self.var_546e4eb5269dbafa = region_difficulty_manager::function_e95a73996d4d3229(self.var_c0c940b175bdf3ca.origin);

  switch (self.var_546e4eb5269dbafa) {
    case #"hash_7bb2cd766703d463":
      self.var_81a842a0f0160221 = self.var_8a5f3e13cb58e019.var_8041690962eab948 ?? 3;
      self.var_91b88f0479a488a8 = self.var_8a5f3e13cb58e019.var_8041690962eab948 ?? 2;
      self.var_181a2f0b268dfa04 = self.var_8a5f3e13cb58e019.var_9345ad01ff97d48a ?? 2;
      break;
    case #"hash_5343b465e56ec9a4":
    case #"hash_651f76c0ad6741ec":
    case #"hash_af83e47edfa8900a":
    case #"hash_c0250ffc2e87f2ff":
      self.var_81a842a0f0160221 = self.var_8a5f3e13cb58e019.var_8041690962eab948 ?? 2;
      self.var_91b88f0479a488a8 = self.var_8a5f3e13cb58e019.var_8041690962eab948 ?? 3;
      self.var_181a2f0b268dfa04 = self.var_8a5f3e13cb58e019.var_c110e9f74ad1ea0f ?? 3;
      break;
    default:
      println("<dev string:xcd>" + self.varianttag + "<dev string:x315>");
      activity_instance_common::function_9aeeabe50fc9cc3e(self);
      return;
  }

  condition = 1;
  function_d4761a98b77c7e41(scriptables);
  thread function_2e79134b3a37cd6c();
  thread function_1ce0da2b2375428f();
  function_63fba4dca5ce837b();
  function_b1bc49b12e2f7dee();
  waitframe();
  namespace_20068dc888f24d36::function_32cfd42b1e17145d();
  function_d0081dbcec2b9ec();
  function_bd51947eb0af8588();
  namespace_e81a4357e5094976::function_3844a29027b73897();

  if(getdvarint(@ "hash_63bbdbbd9de47265", 0) == 1) {
    activity_participation::function_a45fd1c5cc774007(self);
  } else {
    activity_participation::function_5e5913e13bf9cb28(self);
  }

  function_a38c516bfe0723e2(self);
  childthread function_f3812f02bde609c0();
  self waittill(#"hash_538b9e78ccfb0ce5");
  activity_instance_common::function_46135a69bddfec2c(self);
}

function function_a71783b87326e6d8() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
}

function function_cd6be31f3c6370d4() {
  function_7f914a6a81114341();
  function_704265ecc605c1b9();

  foreach(light in self.alarm_lights) {
    light setscriptablepartstate("base", "alert_off");
  }

  self endon(#"instance_destroyed");
  namespace_bb51c84aaaa8188f::function_3d5e3c9ec30e3784(self);
}

function function_67ffd405d04b427() {
  thread function_c47ea7f87bafb4bd();
  function_f3bad1593fdca0a3();

  foreach(light in self.alarm_lights) {
    light setscriptablepartstate("base", "off");
  }

  function_b9ce0c1555fad68e(self);
}

function function_c47ea7f87bafb4bd() {
  level endon(#"game_ended");

  if(!activity_instance_common::function_6bb0be4a3940d6e3(self)) {
    foreach(jailbreak in self.var_80e527364072ebd) {
      jailbreak setscriptablepartstate(#"body", #"invisible");
    }
  }

  if(isDefined(self.var_592890cbcd7cfad1) && self.var_592890cbcd7cfad1.size > 0) {
    thread namespace_b5d6686c7416637::function_3604220db3a0a0cf(self.var_592890cbcd7cfad1);
  }

  namespace_20068dc888f24d36::function_efed3b94b1f93a();

  foreach(mine in self.traps.mines) {
    if(isDefined(mine)) {
      mine thread at_mine::at_mine_destroy();
    }
  }

  namespace_20068dc888f24d36::function_1467dab20b2d22();
  function_7f914a6a81114341();
  function_bc312ba9323eb095();

  foreach(vehicle in self.var_e448bc81c2426cf9) {
    vehicle thread namespace_20068dc888f24d36::function_16f13e7feb0abb24(3000);
  }

  foreach(cache in self.var_e5e82c4b5a99dd86) {
    cache freescriptable();
  }
}

function function_3c3908a467d4e7b4() {
  self.var_67b5d852093df0d1 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(self.varianttag + "_reinforcement", 1, 0, 1, 2);

  if(isDefined(self.var_67b5d852093df0d1)) {
    thread function_d797b035ad18ae66(self.var_67b5d852093df0d1);
    ai_spawn_director::function_71b3c575c1426546(self.var_67b5d852093df0d1, &function_985b8413c3d747c6, self);
    ai_spawn_director::function_baa5d26d8804d5da(self.var_67b5d852093df0d1, &function_e8aecaa6a426631a, self);
    namespace_76de21d55cf80789::function_edecd8fd32cc3ec5(self.var_67b5d852093df0d1, &function_189d7c1c744a68b4, self);
    thread function_4f3033ce84d54c49();
  }
}

function function_d797b035ad18ae66(var_671b55344bb0546d) {
  self notify("24c84880dfebb261");
  self endon("24c84880dfebb261");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_21fd0d8034ab1cca = getvehiclenode(self.varianttag + "_GROUND", #targetname);
  assert(isDefined(var_21fd0d8034ab1cca));
  var_9f042ff152592eee = "ai_encounter_despawning_" + var_671b55344bb0546d;

  if(isDefined(var_21fd0d8034ab1cca)) {
    while(true) {
      var_d5b0753e962b6e4 = getplayersinradius(var_21fd0d8034ab1cca.origin, 2000);

      if(var_d5b0753e962b6e4.size > 5 || namespace_20068dc888f24d36::function_e710f3efecb65567(var_d5b0753e962b6e4, var_21fd0d8034ab1cca.origin, 500) || namespace_20068dc888f24d36::function_2ffc785b6076484e(var_d5b0753e962b6e4, var_21fd0d8034ab1cca.origin)) {
        function_1a9d724a960fa19d(var_671b55344bb0546d, "parachute_allowed", 1);
      } else {
        function_1a9d724a960fa19d(var_671b55344bb0546d, "ground_vehicle_allowed", 1);
      }

      level waittill(var_9f042ff152592eee);
      function_1a9d724a960fa19d(var_671b55344bb0546d, "ground_vehicle_allowed", 0);
      function_1a9d724a960fa19d(var_671b55344bb0546d, "parachute_allowed", 0);
      self waittill(#"hash_f8a623598b1d3f00");
    }

    return;
  }

  function_1a9d724a960fa19d(var_671b55344bb0546d, "parachute_allowed", 1);
}

function function_189d7c1c744a68b4(requestid, userdata, spawnedvehicle) {
  activityinstance = userdata;

  if(!spawnedvehicle vehicle::function_145b99b7f993513b()) {
    return;
  }

  activityinstance.var_e448bc81c2426cf9[activityinstance.var_e448bc81c2426cf9.size] = spawnedvehicle;
  namespace_fc551ddb42d30e0b::function_1b365c78e86f6916(spawnedvehicle);
}

function function_4f3033ce84d54c49() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_9f042ff152592eee = "ai_encounter_despawning_" + (self.var_67b5d852093df0d1 ?? "");

  while(true) {
    level utility::waittill_any(var_9f042ff152592eee);

    foreach(vehicle in self.var_e448bc81c2426cf9) {
      vehicle thread namespace_20068dc888f24d36::function_16f13e7feb0abb24(3000);
      self.var_e448bc81c2426cf9 = arrayremove(self.var_e448bc81c2426cf9, vehicle);
    }

    self.var_e448bc81c2426cf9 = [];
  }
}

function function_d4761a98b77c7e41(scriptables) {
  if(!isDefined(level.var_c0402a9389a09e35)) {
    tripwire::init();
    level.tripwireweaponname = "t10_frag_grenade_zm";

    if(isDefined(level.var_d2a069e71fe9643b)) {
      [[level.var_d2a069e71fe9643b]]();
    }
  }

  self.scriptables = scriptables;

  foreach(scriptable in self.scriptables) {
    if(isDefined(scriptable.classname) && issubstr(scriptable.classname, "nest")) {
      continue;
    }

    if(isDefined(scriptable.classname) && issubstr(scriptable.classname, "scriptable_blocker")) {
      scriptable setscriptablepartstate("state", "visible");
    }

    if(isDefined(scriptable.classname) && issubstr(scriptable.classname, "scriptable_ob_toggleable")) {
      scriptable setscriptablepartstate("state", "visible");
    }

    if(isDefined(scriptable.classname) && issubstr(scriptable.classname, "tripwire")) {
      self.tripwires[self.tripwires.size] = scriptable;
    }

    if(isDefined(scriptable.classname) && issubstr(scriptable.classname, "lights")) {
      self.alarm_lights[self.alarm_lights.size] = scriptable;
    }
  }
}

function function_2e79134b3a37cd6c() {
  self.tripwires = utility::array_randomize(self.tripwires);

  if(!isDefined(self.var_181a2f0b268dfa04)) {
    self.var_181a2f0b268dfa04 = self.tripwires.size;
  }

  if(self.var_181a2f0b268dfa04 > self.tripwires.size) {
    self.var_181a2f0b268dfa04 = self.tripwires.size;
  }

  for(i = 0; i < self.var_181a2f0b268dfa04; i++) {
    tripwire = self.tripwires[i];
    throttle::throttle_wait_in_queue(level.var_8dfdf14a89a205d2, {
      #tripwire: tripwire
    });
    targets = getentitylessscriptablearray(tripwire.target, #targetname, tripwire.origin, 500);
    [[level.var_c0402a9389a09e35]](self.tripwires[i], "team_hundred_ninety", targets);
    self.tripwires[i].activityinstance = self;
    self.tripwires[i].var_b4c81558b4af6d74 = self.var_8a5f3e13cb58e019.tripwiregrenadeweapon ?? undefined;
  }
}

function function_bc312ba9323eb095() {
  foreach(tripwire in self.tripwires) {
    [[level.var_4e09347566c3e902]](tripwire);
  }
}

function function_42a927ae2958f129() {
  self.var_373c0aef06315396 = [];
  self.var_ecb45d4457411c0e = [];
  zone = spatial_zone_container::function_f7fc3e6c249a8256(self, "Proximity_Join_Zone");
  searchradius = min(1500, spatial_zone_container::function_231d9e91d8ef7b5f(zone[0]));
  var_d6fe3e5fb2099dd5 = getentitylessscriptablearray(undefined, undefined, self.var_f05e28d7af814fdd.origin, searchradius, "door");
  var_83059731529c7c51 = getentitylessscriptablearray(undefined, undefined, self.var_f05e28d7af814fdd.origin, searchradius, "arcwire_transmitter");

  if(getdvarint(@ "hash_9c3d7b7ac76a359c", 0) == 1) {
    thread debug::drawsphere(self.var_f05e28d7af814fdd.origin, searchradius, 900, (0, 1, 1));

    foreach(var_3bed73a94539a899 in var_d6fe3e5fb2099dd5) {
      thread debug::drawsphere(var_3bed73a94539a899.origin, 1, 900, (1, 1, 1));
    }
  }

  foreach(var_25cb8d020dc582ca in self.var_d4c224d9c5d1d32f) {
    if(getdvarint(@ "hash_9c3d7b7ac76a359c", 0) == 1) {
      thread debug::drawsphere(var_25cb8d020dc582ca.origin, 5, 900, (0.25, 0, 0.5));
    }

    var_a4daa5daa3aeac21 = namespace_2745d12b842cc671::function_3387024fc85970f7(var_25cb8d020dc582ca.origin, undefined, undefined, var_83059731529c7c51);

    foreach(button in var_a4daa5daa3aeac21) {
      button setscriptablepartstate(#"arcwire_transmitter", #"disabled");
      button setscriptablepartstate(#"health_listener", #"hash_ce5b853548d298f3");
      function_cf23ce3cfcc67467(button);
      self.var_ecb45d4457411c0e[self.var_ecb45d4457411c0e.size] = button;
    }
  }

  foreach(var_a40b5ebaaffd1dea in self.var_b65091063dffc8f1) {
    if(getdvarint(@ "hash_9c3d7b7ac76a359c", 0) == 1) {
      thread debug::drawsphere(var_a40b5ebaaffd1dea.origin, 5, 900, (0.25, 0, 0.5));
    }

    var_15ba1f80a768dd9e = [];
    var_15ba1f80a768dd9e = namespace_2745d12b842cc671::function_f4d67875159a0119(var_a40b5ebaaffd1dea, var_15ba1f80a768dd9e, "human_stronghold", istrue(var_a40b5ebaaffd1dea.var_34b4ebb3144ed460), 1, var_d6fe3e5fb2099dd5, 150);

    foreach(door in var_15ba1f80a768dd9e) {
      if(arraycontains(self.var_373c0aef06315396, door)) {
        continue;
      }

      thread function_2e3b0a5bee6342a4(door, var_a40b5ebaaffd1dea);
      self.var_373c0aef06315396[self.var_373c0aef06315396.size] = door;
    }
  }

  var_d6fe3e5fb2099dd5 = undefined;
  var_83059731529c7c51 = undefined;
}

function private function_1f8e81b283e9e63f() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    var_ef7b357a0e27cc46 = 1;

    foreach(door in self.var_373c0aef06315396) {
      if(!door scriptabledoorisclosed()) {
        var_ef7b357a0e27cc46 = 0;
        break;
      }
    }

    if(var_ef7b357a0e27cc46) {
      break;
    }

    waitframe();
  }
}

function private function_88fdcfb08bee8d5a(instance, part, state, player, bautouse, usestring) {
  instance thread function_faf578848c15052f(player);
}

function private function_faf578848c15052f(player) {
  if(self.var_1674515c4a4c0655.size) {
    return;
  }

  var_34f18fbefe774688 = self.var_34f18fbefe774688;

  if(var_34f18fbefe774688.var_4d3b2e3debe8bf88) {
    return;
  }

  if(!isDefined(var_34f18fbefe774688.var_2098fbe1a4d68048)) {
    var_34f18fbefe774688.var_2098fbe1a4d68048 = [];
  }

  var_34f18fbefe774688.var_2098fbe1a4d68048[var_34f18fbefe774688.var_2098fbe1a4d68048.size] = player;
  var_fab006cdb4f6e516 = ob_interactions_util::function_c7b5806740384a61("earpiece_press_sat_ob", player, 5, self, 1, 1, 1, -1, "ClinkInteractions");

  if(!player || !self) {
    return;
  }

  var_34f18fbefe774688.var_2098fbe1a4d68048 = arrayremove(var_34f18fbefe774688.var_2098fbe1a4d68048, player);

  if(var_fab006cdb4f6e516) {
    var_34f18fbefe774688 thread function_50b935a10b933b7b();
  }
}

function private function_cf23ce3cfcc67467(button) {
  button.var_34f18fbefe774688 = self;
  button.var_cebadb03a69247f8 = &function_8c9565ec41e5814e;
  var_303335a17af3a027 = button.origin + rotatevector((0, -10, 5), button.angles);
  node = button function_3c4d2faf4c43b79(var_303335a17af3a027, button.angles - (0, 90, 0), "ob_merc_stronghold_rollup_door");
  node.button = button;
  node.var_34f18fbefe774688 = self;
  var_b3d36ee554d1661b = getentitylessscriptablearray(button.target, #targetname);

  foreach(door in var_b3d36ee554d1661b) {
    if(door getscriptablepartstate(#"hash_85593196cd0b40a6") == #"set") {
      door setscriptablepartstate(#"hash_85593196cd0b40a6", #"reset");
    }
  }
}

function private function_2e3b0a5bee6342a4(door, var_a40b5ebaaffd1dea) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  throttle::throttle_wait_in_queue(level.var_3b56f00a3f54ab26, var_a40b5ebaaffd1dea);

  while(!door scriptabledoorisclosed()) {
    door scriptabledoorclose();
    waitframe();
  }

  var_379606ccf80af9c8 = 200;
  var_373542293c8085a9 = vehicle_getarrayinradius(door.origin, var_379606ccf80af9c8);

  foreach(e_ent in var_373542293c8085a9) {
    e_ent.dontspawnhusk = 1;
    thread vehicle::death(e_ent);
  }

  door function_c418bbc62bf5558e(1);
  door function_7653c765b6c7b815();

  if(!var_a40b5ebaaffd1dea.var_34b4ebb3144ed460 || door.doubledoor && !issubstr(door.classname, "saloon")) {
    return;
  }

  door.var_34f18fbefe774688 = self;
  door.var_de79f5d2971427a8 = &function_8c9565ec41e5814e;
  var_35963c626d7dc21 = rotatevector((4, 0, 0), var_a40b5ebaaffd1dea.angles);
  var_f360911dcd28bf63 = door.origin + rotatevector((45, 0, 35), door.angles) + var_35963c626d7dc21;
  node = door function_3c4d2faf4c43b79(var_f360911dcd28bf63, var_a40b5ebaaffd1dea.angles, "ob_merc_stronghold_door");
  node.var_34f18fbefe774688 = self;
  node.door = door;
}

function private function_3c4d2faf4c43b79(position, angles, var_c2c4b3e0dd0351e5) {
  var_5cfbb5823efb4e08 = spawnscriptable(%"sat_ob_stronghold_door_lock", position, angles);
  var_5cfbb5823efb4e08 interaction::function_316e9b54139e4683(&function_2422418112b60331);
  var_5cfbb5823efb4e08.var_34f18fbefe774688 = self.var_34f18fbefe774688;
  self.var_34f18fbefe774688.var_7cf06c4932e531f3[self.var_34f18fbefe774688.var_7cf06c4932e531f3.size] = var_5cfbb5823efb4e08;

  if(getdvarint(@ "hash_9c3d7b7ac76a359c", 0)) {
    var_e0d3072fe21bed24 = var_5cfbb5823efb4e08.origin + anglesToForward(var_5cfbb5823efb4e08.angles) * 20;
    thread debug::drawsphere(var_5cfbb5823efb4e08.origin, 1, 1000, (0, 1, 0));
    thread debug::drawline(var_5cfbb5823efb4e08.origin, var_e0d3072fe21bed24, 1000, (1, 0, 0));
  }

  if(getdvarint(@ "hash_9d42c309d434a9c7", 1)) {
    utility::callsharedfunc(#"gametype", #"hash_cbc683d4d23144e5", var_c2c4b3e0dd0351e5);
  }

  return var_5cfbb5823efb4e08;
}

function function_2422418112b60331(usable, player) {
  if(usable.var_34f18fbefe774688.var_4d3b2e3debe8bf88) {
    return {
      #string: &"sat_ob_activities/interaction_hacking_in_progress", #type: "HINT_NOBUTTON"};
  }

  if(usable.var_1674515c4a4c0655.size) {
    if(arraycontains(usable.var_1674515c4a4c0655, player)) {
      return {
        #string: &"", #type: "HINT_NOICON"};
    } else {
      return {
        #string: &"sat_ob_activities/interaction_hacking_in_progress", #type: "HINT_NOBUTTON"};
    }
  }

  return {
    #string: &"sat_ob_activities/activity_merc_stronghold_unlock_door", #type: "HINT_NOICON"};
}

function function_f84d0e8ff9558884(player) {
  return false;
}

function function_b0b67ab23297e563(params) {
  player = params.hacker;
  black_hat_data = params.black_hat_data;
  assert(isDefined(player) && isDefined(black_hat_data));
  player endon(#"death_or_disconnect");

  while(black_hat_data.state == "hacking") {
    wait 0.2;
  }

  if(isDefined(black_hat_data.var_aa778d21f7d75252)) {
    black_hat_data.var_aa778d21f7d75252 = 0;
  }
}

function function_dc125b66ee3ec220(var_e47a9edb8bd5d971, attacker) {
  var_34f18fbefe774688 = self.var_34f18fbefe774688;
  var_34f18fbefe774688 thread function_50b935a10b933b7b();
}

function function_ec00319d5c9ab121(var_e47a9edb8bd5d971, attacker) {
  var_34f18fbefe774688 = self.var_34f18fbefe774688;
  var_34f18fbefe774688 thread function_50b935a10b933b7b();
}

function function_8c9565ec41e5814e(instance, player) {
  level endon(#"game_ended");
  var_34f18fbefe774688 = instance.var_34f18fbefe774688;
  var_34f18fbefe774688 thread function_50b935a10b933b7b();
}

function private function_50b935a10b933b7b() {
  level endon(#"game_ended");

  if(!isDefined(self.var_4d3b2e3debe8bf88)) {
    self.var_4d3b2e3debe8bf88 = 1;
    function_9c7c043e084f6944();
    self notify(#"hash_538b9e78ccfb0ce5");
    thread function_c89920436582b41(spatial_zone_container::function_84f653d797112085(self, "Awareness_Zone"));
  }
}

function private function_f3bad1593fdca0a3() {
  foreach(button in self.var_ecb45d4457411c0e) {
    namespace_2745d12b842cc671::function_bfec62fe69e3f84b(button);
    button utility::callsharedfunc(#"gametype", #"hash_6e7ad51030328c8e");
  }

  foreach(var_c489902621efa11e in self.var_373c0aef06315396) {
    var_c489902621efa11e function_578c8264a51e84e1();
    var_c489902621efa11e function_e203bba36cfb19d0();
    var_c489902621efa11e utility::callsharedfunc(#"gametype", #"hash_6e7ad51030328c8e");
  }

  foreach(node in self.var_7cf06c4932e531f3) {
    node freescriptable();
  }

  self.var_373c0aef06315396 = [];
  self.var_7cf06c4932e531f3 = [];

  if(self.var_2098fbe1a4d68048) {
    self.var_2098fbe1a4d68048 = function_5713d46873b29625(self.var_2098fbe1a4d68048);

    foreach(player in self.var_2098fbe1a4d68048) {
      player notify(#"cancel");
    }

    self.var_2098fbe1a4d68048 = undefined;
  }
}

function function_1ce0da2b2375428f() {
  var_2bc121d32889e296 = self.var_c0c940b175bdf3ca.origin;
  var_77382c8c6a04b121 = 1000;
  var_3c7d849d73cca8ad = spatial_zone_container::function_f7fc3e6c249a8256(self, "Awareness_Zone");

  if(var_3c7d849d73cca8ad.size) {
    var_2bc121d32889e296 = var_3c7d849d73cca8ad[0].origin;
    var_77382c8c6a04b121 = var_3c7d849d73cca8ad[0].radius;
  }

  var_aff8e20a07b39ad9 = ["sat_ob_loot_cache", "sat_ob_loot_cache_legendary"];
  var_5e02eede71d84e06 = getlootscriptablearrayinradius(var_aff8e20a07b39ad9, undefined, var_2bc121d32889e296, var_77382c8c6a04b121);
  var_4c9c209c689a41a2 = [];
  var_b7b37f00ebb7fb39 = [];

  foreach(cache in var_5e02eede71d84e06) {
    if(cache.type == "sat_ob_loot_cache") {
      var_4c9c209c689a41a2[var_4c9c209c689a41a2.size] = cache;
      continue;
    }

    if(cache.type == "sat_ob_loot_cache_legendary") {
      var_b7b37f00ebb7fb39[var_b7b37f00ebb7fb39.size] = cache;
      continue;
    }

    assert(0, "<dev string:x37a>" + cache.type + "<dev string:x3a5>");
  }

  var_9b9ffb71a540caa2 = var_4c9c209c689a41a2.size;
  var_5ff55d9d375229a3 = var_b7b37f00ebb7fb39.size;
  self.var_e7783debfa42fb13 = utility::array_randomize(self.var_e7783debfa42fb13);
  self.var_e5e82c4b5a99dd86 = [];

  foreach(spawnpoint in self.var_e7783debfa42fb13) {
    var_630b42febcceab4a = 0;

    foreach(cache in var_5e02eede71d84e06) {
      if(distancesquared(cache.origin, spawnpoint.origin) < 5625) {
        var_630b42febcceab4a = 1;
        break;
      }
    }

    if(!var_630b42febcceab4a) {
      throttle::throttle_wait_in_queue(level.var_82d9194bfc9e8cc8, spawnpoint);
      origin = namespace_20068dc888f24d36::function_fd8fc0e0d2300792(spawnpoint.origin);

      if(var_9b9ffb71a540caa2 < self.var_81a842a0f0160221) {
        cache = common_cache::function_9bc018c1b8aad720(#"hash_31848ee41c7d520d", origin, spawnpoint.angles);
        cache setscriptablepartstate("body", "closed_usable");
        self.var_e5e82c4b5a99dd86[self.var_e5e82c4b5a99dd86.size] = cache;
        var_9b9ffb71a540caa2 += 1;
        continue;
      }

      if(var_5ff55d9d375229a3 < self.var_91b88f0479a488a8) {
        cache = common_cache::function_9bc018c1b8aad720(#"hash_c1d0ea6db3f38ac5", origin, spawnpoint.angles);
        cache setscriptablepartstate("body", "closed_usable");
        self.var_e5e82c4b5a99dd86[self.var_e5e82c4b5a99dd86.size] = cache;
        var_5ff55d9d375229a3 += 1;
        continue;
      }

      break;
    }
  }
}

function function_63fba4dca5ce837b() {
  var_7d61048eb831bd93 = "e_cover_" + self.var_f05e28d7af814fdd.target;
  self.var_592890cbcd7cfad1 = namespace_b5d6686c7416637::function_a315cc5d1dee425a(var_7d61048eb831bd93);
}

function function_dc0ab1e3655d34d3() {
  self endon(#"activity_ended");

  if(self.var_546e4eb5269dbafa == "difficulty_easy") {
    return;
  }

  spawnchance = getdvarfloat(@ "hash_915df6618ac2897d", 0.5);

  if(randomfloat(1) > spawnchance) {
    return;
  }

  wait 0.5;
  var_1fdebe2635c554a0 = utility::array_removedead_or_dying(self.var_bcfbd1c448f5edb);

  if(var_1fdebe2635c554a0.size == 0) {
    return;
  }

  var_3bb1a893fe03c219 = var_1fdebe2635c554a0[0];

  if(isDefined(self.var_3a3ae97e166608d1)) {
    spawnpoint = self.var_3a3ae97e166608d1.origin;
    spawnangles = self.var_3a3ae97e166608d1.angles;
  } else {
    spawnpoint = var_3bb1a893fe03c219 getorigin();
    spawnangles = var_3bb1a893fe03c219 getplayerangles();
  }

  namespace_20068dc888f24d36::function_ded5fcf7673a2ae6(var_3bb1a893fe03c219, spawnpoint, spawnangles);
}

function function_bd51947eb0af8588() {
  self endon(#"activity_ended");
  var_78602da7e89948da = utility::getStruct(self.varianttag + "_Exterior_encounter", "targetname");
  var_1e6822b67fd63000 = utility::getStructArray(var_78602da7e89948da.target, "targetname");
  var_b3689c19f1208748 = [];

  foreach(struct in var_1e6822b67fd63000) {
    if(struct.script_label == "vehicle") {
      var_b3689c19f1208748[var_b3689c19f1208748.size] = struct;
    }
  }

  if(var_b3689c19f1208748.size > 0) {
    if(var_b3689c19f1208748.size > 1) {
      var_6b00940759c5fb05 = int(min(var_b3689c19f1208748.size, 1));
      var_ba84e478a8db9213 = int(min(var_b3689c19f1208748.size, 3));

      if(var_ba84e478a8db9213 > var_6b00940759c5fb05) {
        var_a3ac6fb908f611b0 = randomintrange(var_6b00940759c5fb05, var_ba84e478a8db9213);
      } else {
        var_a3ac6fb908f611b0 = var_6b00940759c5fb05;
      }

      var_49b1d4c03abc1262 = utility::array_randomize(var_b3689c19f1208748);
      var_5e04ae23afbe9c4f = utility::array_slice(var_49b1d4c03abc1262, 0, var_a3ac6fb908f611b0);
    } else {
      var_5e04ae23afbe9c4f = var_b3689c19f1208748;
    }

    namespace_20068dc888f24d36::function_4ad66bfa02812252("veh_sat_medium_truck_ob", var_5e04ae23afbe9c4f, 3000);
  }
}

function function_d0081dbcec2b9ec() {
  if(!getdvarint(@ "hash_636734c956278c03", 1)) {
    return;
  }

  request_id = namespace_76de21d55cf80789::function_92b671064b0b1ce2(self.varianttag + "_Exterior_encounter", 1, 1, 1, 2);

  if(request_id) {
    namespace_76de21d55cf80789::function_52d1342183200a8f(request_id, &function_91a352fddcb84c74, self);
    function_1a9d724a960fa19d(request_id, self.var_546e4eb5269dbafa, 1);
  }

  var_78602da7e89948da = utility::getStruct(self.varianttag + "_Exterior_encounter", "targetname");
  self.traps = spawnStruct();
  self.traps.mines = [];
  var_b564d06c6abe9c09 = namespace_20068dc888f24d36::function_d12ca4c58fe5faf0();
  var_1e6822b67fd63000 = utility::getStructArray(var_78602da7e89948da.target, "targetname");

  foreach(struct in var_1e6822b67fd63000) {
    if(struct.script_noteworthy == "mine") {
      mine = namespace_b5d6686c7416637::function_9e645c16d9c070a7(struct.origin, undefined, var_b564d06c6abe9c09, undefined, struct.angles, 1);

      if(getdvarint(@ "hash_d670f137f06e577f", 0)) {
        namespace_10644456bd81b45c::function_4d956586279ad989(mine);
      }

      self.traps.mines[self.traps.mines.size] = mine;
      continue;
    }

    if(struct.script_noteworthy == "sentry_turret") {
      if(self.var_546e4eb5269dbafa != "difficulty_easy") {
        struct.var_39d44780b528c773 = 1;
        struct.var_b9ac62a4e325b4be = #"killstreak";
        namespace_20068dc888f24d36::function_dc1df167aa3886ac(struct, undefined, var_b564d06c6abe9c09, 0, 1);
      }

      continue;
    }

    if(struct.script_noteworthy == "killstreak_support") {
      self.var_3a3ae97e166608d1 = struct;
    }
  }
}

function function_91a352fddcb84c74(requestid, activity_instance, agent, data) {
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"hash_538b9e78ccfb0ce5");
  level endon("ai_encounter_despawning_" + requestid);

  if(!isDefined(activity_instance.var_c6e0d99655ab8afd)) {
    activity_instance.var_c6e0d99655ab8afd = [];
  }

  activity_instance.var_c6e0d99655ab8afd[activity_instance.var_c6e0d99655ab8afd.size] = agent;
  activity_instance thread activity_participation::function_d041ee0ec570299d(agent);
  agent waittill(#"death", attacker);
  activity_instance.var_c6e0d99655ab8afd = arrayremove(activity_instance.var_c6e0d99655ab8afd, agent);
  wait 0.5;

  if(activity_instance.var_c6e0d99655ab8afd.size == 0) {
    activity_instance namespace_20068dc888f24d36::function_894ac80e038636c5("wcastrongholdextclear");
  }
}

function function_9c7c043e084f6944() {
  self.encounter = namespace_76de21d55cf80789::function_92b671064b0b1ce2(self.var_c0c940b175bdf3ca.target, 1, 0, 1, 2);

  if(isDefined(self.encounter)) {
    function_1a9d724a960fa19d(self.encounter, self.var_546e4eb5269dbafa, 1);
    namespace_76de21d55cf80789::function_52d1342183200a8f(self.encounter, &function_106401fdb9c0c782, self);
    namespace_76de21d55cf80789::function_16b0131751c4fb39(self.encounter, &function_cb3902349dfee80d, self);
    namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(self.encounter, &function_5da02861c00734c9, self);
    ai_spawn_director::function_c4cace40604d2bf9(self.encounter, &function_b95414105344b9b3, self);
  }

  var_41f9287c4987add7 = function_9b649316adcccbaa(self.encounter);

  if(isDefined(var_41f9287c4987add7)) {
    self.var_baf209ff7a0a9961 = var_41f9287c4987add7.origin;
    self.encounterradius = var_41f9287c4987add7.radius;
  }

  thread function_3d80f56f833101e0();
}

function function_b95414105344b9b3(encounterid, activityinstance) {
  if(self == activityinstance.var_913684fd9b606dd8) {
    activityinstance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(activityinstance.var_a1e462ff5f205346);
    activityinstance.var_913684fd9b606dd8 = undefined;
    activityinstance.var_a1e462ff5f205346 = undefined;
  }
}

function function_106401fdb9c0c782(encounterid, activityinstance, agent, data) {
  level endon(#"game_ended");
  agent endon(#"death");
  agent.activityinstance = activityinstance;
  activityinstance thread activity_participation::function_d041ee0ec570299d(agent);

  if(data.spawnfilter == #"stronghold_master") {
    agent.var_e94a0381e288005e = #"hash_ed0b8c8b04802071";
    activityinstance.var_913684fd9b606dd8 = agent;
    activityinstance.var_a1e462ff5f205346 = activityinstance namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_merc_stronghold_boss_marker", 0, 1);
    objidpoolmanager::update_objective_onentity(activityinstance.var_a1e462ff5f205346, agent);
    activityinstance notify(#"hash_f8a623598b1d3f00");

    agent thread function_244e8a04db292379();
  } else {
    activityinstance.var_bcfbd1c448f5edb[activityinstance.var_bcfbd1c448f5edb.size] = agent;
  }

  agent.disabledropfromcombat = 1;

  if(agent.stealth) {
    agent utility::ent_flag_wait("stealth_enabled");
    agent setstealthstate("combat");
    agent function_d5806f1ef80bfbca(agent, activityinstance);
  }
}

function function_5da02861c00734c9(requestid, activityinstance, data) {
  activityinstance function_f3bad1593fdca0a3();

  if(!isDefined(activityinstance.var_913684fd9b606dd8)) {
    assertmsg("<dev string:x3d3>");
    activity_instance_common::endactivity(activityinstance, 1);
    return;
  }

  activityinstance thread function_df5c418ef57ef55();
  activityinstance thread function_dc0ab1e3655d34d3();
}

function function_3d80f56f833101e0() {
  activityinstance = self;
  self endon(#"instance_destroyed");
  self endon(#"activity_ended");
  activityinstance childthread function_a96d4fb48edfbc56();
  timer = 30;

  while(timer > 0) {
    timer--;

    iprintlnbold("<dev string:x437>" + timer);

    wait 1;
  }

  player_list = spatial_zone_container::function_84f653d797112085(self, "Awareness_Zone");
  activityinstance thread function_3c3908a467d4e7b4();
  activityinstance function_7f914a6a81114341();
}

function function_7f914a6a81114341() {
  foreach(tripwire in self.tripwires) {
    if(!isDefined(tripwire.navobstacleid)) {
      continue;
    }

    destroynavobstacle(tripwire.navobstacleid);
    tripwire.navobstacleid = undefined;
  }
}

function function_b1bc49b12e2f7dee() {
  self.var_eac35ee769381bbf = getdvarint(@ "hash_92bf38652682366d", self.var_8a5f3e13cb58e019.var_f6f0720852b5d829);
  self.var_6c66996d52be50e7 = getdvarint(@ "hash_6a9106695daf1985", self.var_8a5f3e13cb58e019.var_451f4da67d212af1);
  self.var_80e527364072ebd = [];
  scriptable_array = getentitylessscriptablearray(self.varianttag, #target, self.var_c0c940b175bdf3ca.origin, 1500);

  foreach(scriptable in scriptable_array) {
    if(scriptable.script_noteworthy == "jbm_scriptable") {
      if(!scriptable.var_e094be5b695e90a8) {
        scriptable jailbreak_machine::init(1, 1, 0);
        scriptable.var_e094be5b695e90a8 = 1;
      }

      scriptable jailbreak_machine::function_9bef10b0b2479548(0);
      scriptable setscriptablepartstate(#"hash_31bb2b7c53d2d7bc", #"off");
      scriptable.interact.var_9c7d8a932434abba = [];
      scriptable notify(#"hash_9f628ba9d1f05dc2");
      self.var_80e527364072ebd[self.var_80e527364072ebd.size] = scriptable;
    }
  }
}

function function_704265ecc605c1b9() {
  foreach(scriptable in self.var_80e527364072ebd) {
    if(scriptable.script_noteworthy == "jbm_scriptable") {
      var_987b997a8663695b = undefined;

      if(self.var_6c66996d52be50e7) {
        var_987b997a8663695b = self.playerparticipants;
      }

      scriptable jailbreak_machine::function_9bef10b0b2479548(1, var_987b997a8663695b);

      foreach(player in self.playerparticipants) {
        pingindex = player calloutmarkerping::function_920a63c06abdefe8(scriptable.index);
        player calloutmarkerping_hide(pingindex);
        player calloutmarkerping_show(pingindex, player);
        player thread calloutmarkerping::function_3c501da3379eca0a(player, pingindex, undefined, ["jbm_used"], 120);
      }
    }
  }

  if(self.var_eac35ee769381bbf) {
    level thread function_d57b9a22bd9e512c(self.var_80e527364072ebd, self.var_eac35ee769381bbf);
  }
}

function private function_d57b9a22bd9e512c(var_e6c0b10501019f8a, duration) {
  level endon(#"game_ended");

  foreach(jailbreak in var_e6c0b10501019f8a) {
    jailbreak endon(#"hash_9f628ba9d1f05dc2");
  }

  wait duration;

  foreach(jailbreak in var_e6c0b10501019f8a) {
    jailbreak calloutmarkerping::function_608710c894185549();
    jailbreak jailbreak_machine::function_9bef10b0b2479548(0);
    jailbreak setscriptablepartstate(#"hash_31bb2b7c53d2d7bc", #"off");
    jailbreak.isexpired = 1;
  }
}

function function_a96d4fb48edfbc56() {
  foreach(light in self.alarm_lights) {
    light setscriptablepartstate("base", "alert_on");
  }

  var_5624da5e9a14afa4 = "sat_ob_activity_stronghold_alarm";
  var_c33ffa1351d6e13d = spatial_zone_container::function_f7fc3e6c249a8256(self, "Awareness_Zone")[0].origin;
  var_dbd8bcbee8d0feea = (var_c33ffa1351d6e13d[0], var_c33ffa1351d6e13d[1], var_c33ffa1351d6e13d[2] + 200);
  var_4a7e50a07112c158 = max(level.framedurationseconds, lookupsoundlength(var_5624da5e9a14afa4) / 1000);

  while(true) {
    playsoundatpos(var_dbd8bcbee8d0feea, var_5624da5e9a14afa4);
    wait var_4a7e50a07112c158;
  }
}

function function_df5c418ef57ef55() {
  self notify("c50aef8517316e2a");
  self endon("c50aef8517316e2a");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  level endon("ai_encounter_despawning_" + self.encounter);
  self.var_913684fd9b606dd8 waittill(#"death");
  namespace_9085ae059032a84f::updateprogress(1, self);
  namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.var_a1e462ff5f205346);
  thread namespace_20068dc888f24d36::function_894ac80e038636c5("wcastrongholdsuccess", undefined, undefined, undefined, undefined, &function_ba05a4c0a190cd3f);
  activity_instance_common::endactivity(self, 1);
}

function function_ba05a4c0a190cd3f(var_73f4f05f29c6770a) {
  if(var_73f4f05f29c6770a == "wcastrongholdsuccess_kagan" || var_73f4f05f29c6770a == "wcastrongholdsuccess_razor") {
    return ["wcastrongholdclapback", "wcastrongholdlastword"];
  }
}

function function_cb3902349dfee80d(encounterid, activityinstance, var_4d498360d411d687) {
  return false;
}

function private function_4e5ea6ccea6a8d98(activityinstance) {
  agent = self;

  if(!(isDefined(agent.script_stealthgroup) && isDefined(level.stealth.combat_volumes[agent.script_stealthgroup]))) {
    defend_radius = 500;
    reinforcementposition = activityinstance.var_f05e28d7af814fdd.origin;
    reinforcementposition = getclosestpointonnavmesh(reinforcementposition);
    agent.goalheight = 80;
    agent setgoalpos(reinforcementposition, defend_radius);

    if(getdvarint(@ "hash_230f5449e5459051", 0) == 1) {
      level thread debug::drawline(activityinstance.var_f05e28d7af814fdd.origin, reinforcementposition, 9999, game["<dev string:x451>"]["<dev string:x458>"]);
      level thread debug::drawsphere(reinforcementposition, 24, 9999, game["<dev string:x451>"]["<dev string:x458>"]);
    }
  }
}

function function_985b8413c3d747c6(encounterid, activityinstance, agent, data) {
  level endon(#"game_ended");
  agent endon(#"death");
  agent.qsetgoalpos = 1;
  agent.disabledropfromcombat = 1;
  agent utility::ent_flag_wait("stealth_enabled");
  agent setstealthstate("combat");
  agent function_4e5ea6ccea6a8d98(activityinstance);
}

function function_d5806f1ef80bfbca(agent, activityinstance) {
  if(!isDefined(agent) || !agent.isactive) {
    return;
  }

  var_9aab6cb900f228ec = 120;
  var_4e878d7d0d490a4d = activityinstance.var_baf209ff7a0a9961;
  var_c586c93e1fc6087a = activityinstance.encounterradius + var_9aab6cb900f228ec;

  if(isDefined(var_4e878d7d0d490a4d) && isDefined(var_c586c93e1fc6087a)) {
    if(getdvarint(@ "hash_230f5449e5459051", 0) == 1) {
      level thread debug::drawline(var_4e878d7d0d490a4d, agent.origin, 9999, game["<dev string:x451>"]["<dev string:x458>"]);
      level thread debug::drawsphere(var_4e878d7d0d490a4d, var_c586c93e1fc6087a, 9999, game["<dev string:x451>"]["<dev string:x458>"]);
    }

    agent function_fa32376aaa88a7a2(var_4e878d7d0d490a4d, var_c586c93e1fc6087a);
  }
}

function function_e8aecaa6a426631a(encounterid, activityinstance, agent) {
  level endon(#"game_ended");
  agent endon(#"death");
  agent namespace_20068dc888f24d36::function_311417deee5b4c1c();

  if(!activityinstance.var_7b084f2dfa516e52) {
    activityinstance thread function_f3bad1593fdca0a3();
    activityinstance.var_7b084f2dfa516e52 = 1;
  }

  waitframe();
  agent function_4e5ea6ccea6a8d98(activityinstance);

  while(true) {
    var_789f2fcd3a715af = 45;
    utility::waittill_notify_or_timeout("goal", var_789f2fcd3a715af);

    if(self iswithinscriptgoalRadius()) {
      break;
    }
  }

  agent.var_a2591b7b6a16fd5d = 0;
  function_d5806f1ef80bfbca(agent, activityinstance);
}

function player_left_activity(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;

  if(isDefined(activity_instance) && activity_instance.state != "Ended") {
    namespace_20068dc888f24d36::function_894ac80e038636c5("wcastrongholdfail", player_list);
  }
}

function function_7730c783c0e4be5c(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;
  ob_activity_definition_utils::function_f23bdcfc447427ae(player_list, 0, 1);
}

function function_f3812f02bde609c0() {
  var_5b68481ec2061f69 = spatial_zone_container::function_f7fc3e6c249a8256(self, "Awareness_Zone")[0];
  origin = spatial_zone_container::function_2676e037929f0833(var_5b68481ec2061f69);
  radius = spatial_zone_container::function_231d9e91d8ef7b5f(var_5b68481ec2061f69);

  while(true) {
    wait 0.2;
    player_list = function_d63fe6a4c08ba6f5(origin, radius, 2000, 0, self.var_56ae48f9eceb8b3a);

    foreach(player in player_list) {
      function_b388898e2d274453(player);
    }
  }
}

function private function_c89920436582b41(players) {
  namespace_6280c51a6036a58a::function_718254d8560b5513(self, "<dev string:x45e>");

  if(!isarray(players) || players.size == 0) {
    return;
  }

  foreach(player in players) {
    params = spawnStruct();
    params.player = player;
    callback::callback("on_unlock_merc_stronghold", params);
  }

  namespace_20068dc888f24d36::function_894ac80e038636c5("wcastrongholdbrsuccess", players);
}

function private function_a38c516bfe0723e2(activityinstance) {
  instid = activity_instance_common::getinstanceid(activityinstance);
  activitytype = activity_instance_common::getactivitytype(activityinstance);

  if(activitytype == "REV_OB_MERC_STRONGHOLD") {
    assert(!isDefined(level.activities.var_436c3e7dc285647c[instid]));
    level.activities.var_436c3e7dc285647c[instid] = activityinstance;
  }
}

function private function_b9ce0c1555fad68e(activityinstance) {
  uniqueid = activity_instance_common::getinstanceid(activityinstance);
  activitytype = activity_instance_common::getactivitytype(activityinstance);

  if(activitytype == "REV_OB_MERC_STRONGHOLD") {
    level.activities.var_436c3e7dc285647c[uniqueid] = undefined;
  }
}

function private function_b388898e2d274453(player) {
  assert(isDefined(player));

  namespace_6280c51a6036a58a::function_5224f34d2833fe25(player, self, "<dev string:x47f>");

  if(!isDefined(self.var_56ae48f9eceb8b3a)) {
    self.var_56ae48f9eceb8b3a = [];
  }

  if(!arraycontains(self.var_56ae48f9eceb8b3a, player)) {
    namespace_20068dc888f24d36::function_894ac80e038636c5("wcastrongholdbrief", [player]);
    self.var_56ae48f9eceb8b3a[self.var_56ae48f9eceb8b3a.size] = player;
  }
}

function private function_381c7f71a93d8baa(players, scriptableref) {
  namespace_6280c51a6036a58a::function_718254d8560b5513(self, "<dev string:x49b>");

  if(!isarray(players) || players.size == 0 || !isDefined(scriptableref)) {
    return;
  }

  var_edf094f6f941163a = "activity_merc_stronghold_success_generic";

  if(issubstr(scriptableref, "allforone")) {
    var_edf094f6f941163a = "activity_merc_stronghold_success_all_for_one";
  } else if(issubstr(scriptableref, "chemist")) {
    var_edf094f6f941163a = "activity_merc_stronghold_success_chemist";
  } else if(issubstr(scriptableref, "maestro")) {
    var_edf094f6f941163a = "activity_merc_stronghold_success_maestro";
  } else if(issubstr(scriptableref, "rainmaker")) {
    var_edf094f6f941163a = "activity_merc_stronghold_success_rainmaker";
  }

  if(isDefined(var_edf094f6f941163a)) {
    var_296b3965dee9889 = [];

    foreach(player in players) {
      if(!isDefined(player) || arraycontains(var_296b3965dee9889, player)) {
        continue;
      }

      var_b5d893a66963d916 = (namespace_e81a4357e5094976::function_ccd6521401b8950c(player, 17078) || getdvarint(@ "hash_7b8b09c504a0c9a0", 0)) && var_edf094f6f941163a == "activity_merc_stronghold_success_all_for_one";

      if(var_b5d893a66963d916) {
        params = spawnStruct();
        params.player = player;
        params.warlord = "allforone";
        callback::callback("merc_warlord_success", params);
        squadmembers = player squad_utility::getsquadmembers(player.team, 1);

        foreach(squadmember in squadmembers) {
          var_296b3965dee9889[var_296b3965dee9889.size] = squadmember;
        }
      }
    }

    foreach(player in players) {
      if(!isDefined(player) || arraycontains(var_296b3965dee9889, player)) {
        namespace_6280c51a6036a58a::function_5224f34d2833fe25(player, self, "<dev string:x4b9>");

        continue;
      }

      namespace_6280c51a6036a58a::function_b43e56660c5cfc1f(player);
      namespace_6280c51a6036a58a::function_5224f34d2833fe25(player, self, "<dev string:x4ef>" + var_edf094f6f941163a + "<dev string:x50f>");

      var_df05bfe0d860f4b1 = namespace_e81a4357e5094976::function_203aabe755cf54aa(player);
      thread namespace_e81a4357e5094976::function_6caa1743696a5163(var_df05bfe0d860f4b1, var_edf094f6f941163a, [player]);
    }

    return;
  }

  namespace_6280c51a6036a58a::function_718254d8560b5513(self, "<dev string:x511>");
}

function function_fc9aa2d5ea87af51(variant_tag) {
  if(isDefined(variant_tag)) {
    namespace_20068dc888f24d36::function_fe0fd74238abb635("REV_OB_SUPPLY_DROP", variant_tag);
  }
}

function private function_19ad3d93d3481d87() {
  wait 5;
  devgui::function_9082edeb5db93280("<dev string:x548>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x586>", "<dev string:x59f>", &function_aaae5e466ac3be83);
  devgui::function_77df7fe7dd273e10();
}

function function_aaae5e466ac3be83() {
  foreach(player in level.players) {
    spawnoptions = common_item::function_65c7b093a7001815(player.origin);
    item = common_item::function_325e28c0fb65c36a("<dev string:x5d0>", 1, spawnoptions);
  }
}

function function_244e8a04db292379() {
  level endon(#"game_ended");
  self endon(#"death");
  setDvar(@ "hash_c907a978a4c8a2f8", 0);

  while(true) {
    wait 0.2;

    if(getdvarint(@ "hash_c907a978a4c8a2f8", 0)) {
      setDvar(@ "hash_c907a978a4c8a2f8", 0);
      self kill();
    }
  }
}

# /