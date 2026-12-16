/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_75a83d3be24140ff.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using script_44403a3c00963171;
#using script_53c2c322b3861114;
#using script_60cd1c57e94be8d7;
#using scripts\ob\systems\region_difficulty_manager.gsc;
#using scripts\common\spatial_zone_container.gsc;
#using script_7edf952f8921aa6b;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\aitypes\stealth;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\script;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\weapon;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\damagefeedback;
#using scripts\mp\loot\common_item;
#using scripts\mp\mp_agent_damage;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\debug;
#using scripts\mp\utility\squad_utility;
#using scripts\ob\activities\ob_activity_definition_utils;
#using scripts\ob\ob_interactions_util;
#using scripts\ob\ob_soldier_util;
#using scripts\ob\points;
#using scripts\ob\systems\ob_activity_manager;
#using scripts\ob\systems\ob_locksandkeys;

#namespace namespace_8d5c1bb442ec5269;

function private autoexec __init__system__() {
  system::register(#"hash_b72bc2f42adabd0c", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_QUARANTINE_ZONE", &function_bc65776d7c87cc0b);
}

function function_bc65776d7c87cc0b() {
  activity_common::function_944074f3079c1d4e("REV_OB_QUARANTINE_ZONE", 0, &function_7bf4070b06c69f95);
  activity_common::function_944074f3079c1d4e("REV_OB_QUARANTINE_ZONE", 1, &function_cd3e47eb9bff351d);
  activity_common::function_944074f3079c1d4e("REV_OB_QUARANTINE_ZONE", 2, &function_74e4deda6be7f574);
  activity_common::function_944074f3079c1d4e("REV_OB_QUARANTINE_ZONE", 3, &function_693fb70f2fe6b5d2);
  activity_common::function_944074f3079c1d4e("REV_OB_QUARANTINE_ZONE", 5, &function_fec785b14862caa0);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_a219ef7a66cf1d63, "REV_OB_QUARANTINE_ZONE");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_a95d5a34e530ac93, "REV_OB_QUARANTINE_ZONE");

  if(!isDefined(level.var_1ca65390816f8361)) {
    scriptable::scriptable_adddamagedcallback(&function_771b56e9e2b0af77);
    level.var_1ca65390816f8361 = 1;
  }

  utility::registersharedfunc("ob_quarantine_zone_door", #"hack", &function_ec00319d5c9ab121);
  utility::registersharedfunc("ob_quarantine_zone_door", #"start_hacking", &function_b0b67ab23297e563);
  utility::registersharedfunc("ob_quarantine_zone_rollup_door", #"hack", &function_ec00319d5c9ab121);
  utility::registersharedfunc("ob_quarantine_zone_rollup_door", #"start_hacking", &function_b0b67ab23297e563);
  scriptable::scriptable_addusedcallbackbypart("quarantine_zone_door_usable", &function_88fdcfb08bee8d5a);
  scriptable::scriptable_addusedcallbackbypart("quarantine_zone_safe", &function_c8a9b246d60d8c7);

  if(!level.var_3b56f00a3f54ab26) {
    level.var_3b56f00a3f54ab26 = throttle::throttle_initialize("ob_stronghold_lockdoor", 2);
  }
}

function function_7bf4070b06c69f95() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activityvariantdefinition = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_91c91f4a631c481d = activityvariantdefinition;
  self.var_c4ba58fd936d79f1 = utility::getStruct(self.varianttag + "_main", "targetname");

  if(!isDefined(self.var_c4ba58fd936d79f1)) {
    activity_instance_common::function_9aeeabe50fc9cc3e(self);
  }

  self.difficulty_region = region_difficulty_manager::function_e95a73996d4d3229(self.var_c4ba58fd936d79f1.origin);

  switch (self.difficulty_region) {
    case #"hash_c0250ffc2e87f2ff":
      self.var_2ecaecd2562f45e = 7000;
      self.var_329b0498ff9b81ec = 12;
      self.var_414531652cd3271 = 20;
      self.safeitemspawnlist = self.var_91c91f4a631c481d.var_3e11a75535d2643f.safeitemspawnlist;
      self.var_3de5a2fc47d78f2 = self.var_91c91f4a631c481d.var_3e11a75535d2643f.var_3de5a2fc47d78f2;
      break;
    case #"hash_651f76c0ad6741ec":
      self.var_2ecaecd2562f45e = 7000;
      self.var_329b0498ff9b81ec = 12;
      self.var_414531652cd3271 = 18;
      self.safeitemspawnlist = self.var_91c91f4a631c481d.var_3e11a75535d2643f.safeitemspawnlist;
      self.var_3de5a2fc47d78f2 = self.var_91c91f4a631c481d.var_3e11a75535d2643f.var_3de5a2fc47d78f2;
      break;
    case #"hash_5343b465e56ec9a4":
      self.var_2ecaecd2562f45e = 5125;
      self.var_329b0498ff9b81ec = 10;
      self.var_414531652cd3271 = 16;
      self.safeitemspawnlist = self.var_91c91f4a631c481d.var_3e11a45535d25da6.safeitemspawnlist;
      self.var_3de5a2fc47d78f2 = self.var_91c91f4a631c481d.var_3e11a45535d25da6.var_3de5a2fc47d78f2;
      break;
    case #"hash_af83e47edfa8900a":
      self.var_2ecaecd2562f45e = 3300;
      self.var_329b0498ff9b81ec = 8;
      self.var_414531652cd3271 = 14;
      self.safeitemspawnlist = self.var_91c91f4a631c481d.var_3e11a55535d25fd9.safeitemspawnlist;
      self.var_3de5a2fc47d78f2 = self.var_91c91f4a631c481d.var_3e11a55535d25fd9.var_3de5a2fc47d78f2;
      break;
    case #"hash_7bb2cd766703d463":
    default:
      self.var_2ecaecd2562f45e = 2000;
      self.var_329b0498ff9b81ec = 6;
      self.var_414531652cd3271 = 12;
      self.safeitemspawnlist = self.var_91c91f4a631c481d.var_3e11a25535d25940.safeitemspawnlist;
      self.var_3de5a2fc47d78f2 = self.var_91c91f4a631c481d.var_3e11a25535d25940.var_3de5a2fc47d78f2;
      break;
  }

  self.var_c2127c21995e9409 = self.var_2ecaecd2562f45e;
  self.var_5efb395e6b88cee8 = self.var_2ecaecd2562f45e * 0.666667;
  self.var_400228510f338a3a = self.var_2ecaecd2562f45e * 0.333333;
  self.started = 0;
  self.var_58f16cb9744ac1d5 = 0;
  self.var_106349cce4eabb6a = self.var_414531652cd3271 - 4;
  self.var_a1dcfcad82310fb3 = [];
  ob_activity_definition_utils::function_f23bdcfc447427ae(undefined, 0, self.var_106349cce4eabb6a);
  function_dd5bacebef0ca71a();
  function_4eaf33bb7bc2c149();
  function_228b0875339d6aa8();
  var_386bb960de9c1578 = activity_instance_common::function_a45920af4495e9f(self);

  if(!var_386bb960de9c1578.var_d9274cd4b9b9a361) {
    thread function_ac1c7cee65a832fb();
  }

  if(!var_386bb960de9c1578.var_2fd8956d4905e73) {
    thread function_1b37a09d2b8790b6();
  } else {
    self.var_8f7abc0926c79e4d = 1;
  }

  function_74bbe85e39e66206();
  spatial_zone_container::function_11cd1f1428a0af78(0, &function_4a81af1f88d93532);
  childthread function_f3812f02bde609c0();
  activity_instance_common::function_46135a69bddfec2c(self);
}

function function_74bbe85e39e66206() {
  var_741530dab3658dfb = utility::function_b7f3d374aa10aa51("Qzone_terminal_for_Heist", "script_noteworthy", self.var_c4ba58fd936d79f1.origin, 2000);

  if(var_741530dab3658dfb.size > 0) {
    index = randomintrange(0, var_741530dab3658dfb.size);
    var_39cde2081e544d6a = var_741530dab3658dfb[index];
    terminal = spawnscriptable("sat_ob_heist_sky_control", namespace_20068dc888f24d36::function_fd8fc0e0d2300792(var_39cde2081e544d6a.origin), namespace_20068dc888f24d36::function_fd8fc0e0d2300792(var_39cde2081e544d6a.angles));
    terminal setscriptablepartstate(#"heist_computer_station_usable", #"unusable");
    self.terminal = terminal;
    terminal.var_82a83a347e616b17 = self;
    return;
  }

  assert(1, "<dev string:x24>" + self.origin + "<dev string:x64>" + self.varianttag);
}

function function_ac1c7cee65a832fb() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_330ab7d8c61d5307 = namespace_f072bc6489450c19::function_ed1dae3a9cce08d2(self.varianttag);

  if(var_330ab7d8c61d5307) {
    foreach(var_99c2b0d0a40bdfae in var_330ab7d8c61d5307) {
      if(var_99c2b0d0a40bdfae.type == "REV_OB_SUPPLY_DROP") {
        self.var_c9876a8e7895a3a = namespace_d6b7e33ec877018f::function_8785c42f910562e("REV_OB_SUPPLY_DROP", var_99c2b0d0a40bdfae.name);
        return;
      }

      throttle::throttle_wait_in_queue(level.var_35c0880def11b2c0, self);
    }
  }
}

function function_338e9eba72105ea9() {
  var_90660cf38103b643 = getnoentvolumearray("entrance_" + self.varianttag, #targetname);

  foreach(var_43aedf856cd54ff5 in var_90660cf38103b643) {
    var_43aedf856cd54ff5 thread function_f853f6c9eea45023(self);
  }
}

function function_f853f6c9eea45023(instance) {
  instance endon(#"activity_ended");
  instance endon(#"instance_destroyed");
  instance endon(#"nest_cleared");

  if(!isDefined(instance.var_20afc4c93c03df7f)) {
    instance.var_20afc4c93c03df7f = [];
  }

  while(true) {
    self waittill(#"trigger", ent);

    if(!isPlayer(ent) && !ent vehicle::is_vehicle()) {
      continue;
    }

    players = [];

    if(ent vehicle::is_vehicle()) {
      occupants = vehicle_occupancy::function_b6077e40739ebc4b(ent);

      foreach(occupant in occupants) {
        if(isPlayer(occupant)) {
          players[players.size] = occupant;
        }
      }
    } else {
      players[players.size] = ent;
    }

    if(players.size == 0) {
      continue;
    }

    activity_participation::function_fb0ec90aaf6d4c61(instance, players, "PlayerJoinedProximity");

    foreach(player in players) {
      if(!arraycontains(instance.var_20afc4c93c03df7f, player)) {
        instance.var_20afc4c93c03df7f = arraycombineunique(instance.var_20afc4c93c03df7f, [player]);
        var_6f4bb5f194cdcf92 = activity_participation::function_e8eabd79cc49540e(player, ["REV_OB_HEIST"]);

        if(var_6f4bb5f194cdcf92.size) {
          instanceid = getarraykey(var_6f4bb5f194cdcf92, 0);
          var_a5bbee3063f06f70 = level.activities.instances[instanceid];

          if(var_a5bbee3063f06f70.terminal.origin) {
            if(distance2dsquared(instance.var_441d26d05f86b224, var_a5bbee3063f06f70.terminal.origin) <= 4000000) {
              var_a5bbee3063f06f70 namespace_20068dc888f24d36::function_894ac80e038636c5("wcpveheisthack", [player]);
            }
          }

          continue;
        }

        instance namespace_20068dc888f24d36::function_894ac80e038636c5("wcaquastrongholdspore", [player]);
      }
    }
  }
}

function function_dd5bacebef0ca71a() {
  all_structs = utility::getStructArray(self.var_c4ba58fd936d79f1.targetname, "target");
  self.var_a6d723b1cf7bbca8 = [];
  self.var_b65091063dffc8f1 = [];
  self.var_d4c224d9c5d1d32f = [];

  foreach(struct in all_structs) {
    if(struct.targetname == "s_cyst_spawn") {
      self.var_a6d723b1cf7bbca8[self.var_a6d723b1cf7bbca8.size] = struct;
    } else if(struct.script_noteworthy == "s_safe_spawn") {
      self.safe_spawn = struct;
    }

    switch (struct.script_noteworthy) {
      case #"hash_2a78ee15440a7a06":
        struct.var_34b4ebb3144ed460 = 1;
        self.var_b65091063dffc8f1[self.var_b65091063dffc8f1.size] = struct;
        break;
      case #"hash_c4b0e76a67e9b991":
        self.var_d4c224d9c5d1d32f[self.var_d4c224d9c5d1d32f.size] = struct;
        break;
    }
  }

  if(isDefined(self.var_c4ba58fd936d79f1.var_5bf3f724a0920d67)) {
    var_b88cff45f0beffdb = utility::getStructArray(self.var_c4ba58fd936d79f1.var_5bf3f724a0920d67, "targetname");
    self.var_c0c940b175bdf3ca = function_47c86977a18df38b(var_b88cff45f0beffdb, self.var_c4ba58fd936d79f1.origin, 1000);
  }
}

function function_4eaf33bb7bc2c149() {
  if(isDefined(self.safe_spawn)) {
    spawnorigin = namespace_20068dc888f24d36::function_fd8fc0e0d2300792(self.safe_spawn.origin);
    spawnangles = namespace_20068dc888f24d36::function_fd8fc0e0d2300792(self.safe_spawn.angles);
    self.safe = spawnscriptable(%"quarantine_zone_safe", spawnorigin, spawnangles);
    self.safe.safeitemspawnlist = self.safeitemspawnlist;
    self.safe.var_3de5a2fc47d78f2 = self.var_3de5a2fc47d78f2;
    self.safe.var_16130d7f9fdbedc2 = spawnscriptable(%"sat_ob_quarantine_zone_safe_vine", spawnorigin, spawnangles);
    self.safe.var_16130d7f9fdbedc2 setscriptablepartstate(#"state", #"hash_3b37bc2d1f6f95ab");
    self.safe.var_16130d7f9fdbedc2 interaction::function_303bcca6287d3d71(&function_640a42cb2fe59258);
    self.safe.var_16130d7f9fdbedc2 interaction::function_316e9b54139e4683(&function_78b6ccd88510f3e6);
    return;
  }

  assertmsg("<dev string:x69>");
}

function function_c8a9b246d60d8c7(instance, part, state, player, bautouse, usestring) {
  if(instance getscriptablepartstate(#"quarantine_zone_safe", 0, 1) != #"hash_95098cd072ba4d26") {
    return;
  }

  instance setscriptablepartstate(#"quarantine_zone_safe", #"opening");
  instance calloutmarkerping::function_608710c894185549();
  level thread function_ec8d1bbb1a1e91da(instance.origin, instance.safeitemspawnlist, instance.var_3de5a2fc47d78f2);

  if(instance.var_16130d7f9fdbedc2 && instance.var_16130d7f9fdbedc2 getscriptablepartstate(#"state", 0, 1) != #"dead") {
    instance.var_16130d7f9fdbedc2 setscriptablepartstate(#"state", #"dead");
  }

  if(instance.var_f7baef7efdb86ae9) {
    instance.var_f7baef7efdb86ae9 delete();
  }
}

function function_ec8d1bbb1a1e91da(origin, var_99bf86a75313e376, var_136f63e03dcf9eb1) {
  waitframe();
  spawnoptions = common_item::function_65c7b093a7001815(origin + (0, 0, 70));
  items = common_item::function_38cde6a6acb68ea6(var_99bf86a75313e376, var_136f63e03dcf9eb1, spawnoptions);
}

function function_78b6ccd88510f3e6(usable, player) {
  return {
    #string: &"jup_ob_objectives/aether_nest_cache_locked", #type: "HINT_NOBUTTON"};
}

function function_640a42cb2fe59258(scriptable, player) {
  return false;
}

function function_228b0875339d6aa8() {
  self.var_f13640703a255fe4 = function_99d7cbd66a1e53e4(self.var_a6d723b1cf7bbca8, self.var_414531652cd3271);
  self.cysts = [];
  self.var_cb5d5d4281b46515 = [];
  self.scriptable = spawnscriptable(%"sat_ob_quarantine_zone_activity_scriptable", self.var_c4ba58fd936d79f1.origin);

  foreach(s_cyst in self.var_f13640703a255fe4) {
    s_cyst.var_e27a194b79c45c14 = int(self.var_2ecaecd2562f45e / self.var_f13640703a255fe4.size);
  }
}

function function_99d7cbd66a1e53e4(var_9a96fa274354e104, var_8412f95215fbbd9b) {
  buckets = [];
  var_9a1678f7ef97fff9 = [];

  foreach(struct in var_9a96fa274354e104) {
    if(isDefined(struct.script_noteworthy)) {
      if(!isDefined(buckets[struct.script_noteworthy])) {
        buckets[struct.script_noteworthy] = [];
        var_9a1678f7ef97fff9[var_9a1678f7ef97fff9.size] = struct.script_noteworthy;
      }

      buckets[struct.script_noteworthy][buckets[struct.script_noteworthy].size] = struct;
    }
  }

  if(var_9a1678f7ef97fff9.size > 0) {
    var_9a1678f7ef97fff9 = utility::array_randomize(var_9a1678f7ef97fff9);
    var_1ae876dd9d5fb5b6 = [];
    i = 0;
    var_6a675f9417c99269 = min(var_8412f95215fbbd9b, var_9a96fa274354e104.size);

    while(var_1ae876dd9d5fb5b6.size < var_6a675f9417c99269) {
      var_2a88723414227592 = i % var_9a1678f7ef97fff9.size;

      if(buckets[var_9a1678f7ef97fff9[var_2a88723414227592]].size > 0) {
        var_a4f4dea85619f7a8 = utility::array_random(buckets[var_9a1678f7ef97fff9[var_2a88723414227592]]);
        buckets[var_9a1678f7ef97fff9[var_2a88723414227592]] = arrayremove(buckets[var_9a1678f7ef97fff9[var_2a88723414227592]], var_a4f4dea85619f7a8);
        var_1ae876dd9d5fb5b6[var_1ae876dd9d5fb5b6.size] = var_a4f4dea85619f7a8;
      }

      i += 1;
    }

    return var_1ae876dd9d5fb5b6;
  }

  return utility::array_slice(utility::array_randomize(var_9a96fa274354e104), 0, var_8412f95215fbbd9b);
}

function function_771b56e9e2b0af77(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != "sat_ob_quarantine_zone_flower_scriptable" || instance.destroyed) {
    return;
  }

  var_4b86d93f7f57c529 = instance;

  if(isDefined(var_4b86d93f7f57c529.spawner)) {
    var_4b86d93f7f57c529.spawner notify(#"start_spawn");
  }

  if(weapon::iswonderweapon(objweapon)) {
    idamage = function_dadb12e90fff3806(idamage);
  }

  if(isDefined(var_4b86d93f7f57c529.health)) {
    var_4b86d93f7f57c529.health -= idamage;

    if(isPlayer(eattacker)) {
      var_4b86d93f7f57c529.var_5e68ee58ee2d303 = arraycombineunique(var_4b86d93f7f57c529.var_5e68ee58ee2d303, [eattacker]);

      if(mp_agent_damage::function_e7d118eb7b017fa4()) {
        mp_agent_damage::function_eb8ba16055d6da7c(eattacker, var_4b86d93f7f57c529.var_6ae174d782d4ae, "none", smeansofdeath, objweapon, int(idamage), undefined, 0, undefined, 0, 0);
      }

      eattacker damagefeedback::updatehitmarker("standard", var_4b86d93f7f57c529.health <= 0, 0, 0, undefined);

      if(!arraycontains(var_4b86d93f7f57c529.activity_instance.playerparticipants, eattacker)) {
        activity_participation::function_bc67362dace4370c(var_4b86d93f7f57c529.activity_instance, eattacker);
      }

      if(!eattacker.var_4bf11a8d9e26cab7 && !arraycontains(var_4b86d93f7f57c529.activity_instance.var_a1dcfcad82310fb3, eattacker)) {
        eattacker thread function_caaed276ac2c061c(var_4b86d93f7f57c529.activity_instance);
      }
    }

    var_4b86d93f7f57c529.activity_instance.var_1d0b08fe550caf30 = eattacker;

    if(!var_4b86d93f7f57c529.activity_instance.started) {
      var_4b86d93f7f57c529.activity_instance notify(#"hash_b648820de9965f23");
    }

    var_4b86d93f7f57c529.activity_instance function_6aa09da8e2df2dd7(idamage);

    if(var_4b86d93f7f57c529.health <= 0) {
      eattacker points::function_8f8d3922cb0eaa5b(#"ob_aethernest_cyst_destroyed");
      var_4b86d93f7f57c529 thread function_3c16757649be7f50(eattacker);
      params = spawnStruct();
      params.player = eattacker;
      params.cyst = var_4b86d93f7f57c529;
      eattacker callback::callback("aethernest_cyst_destroyed", params);
      return;
    }

    var_4b86d93f7f57c529 utility::function_32b24db3127bff40("body", "damaged");
  }
}

function function_caaed276ac2c061c(activity_instance) {
  self endon(#"disconnect");
  self.var_4bf11a8d9e26cab7 = 1;
  var_7f6ca64fc1562981 = utility::array_random(["_david", "_samuels", "_harper", "_fiftyfifty"]);
  activity_instance namespace_20068dc888f24d36::function_894ac80e038636c5("wcaquastrongholdhalluc", [self], [var_7f6ca64fc1562981]);
  var_610b92887cb33cc9 = activity_instance namespace_20068dc888f24d36::function_665586d27729aa6c("wcaquastrongholdhalluc" + var_7f6ca64fc1562981);
  wait var_610b92887cb33cc9 ?? 3;
  self.var_4bf11a8d9e26cab7 = undefined;
  activity_instance.var_a1dcfcad82310fb3[activity_instance.var_a1dcfcad82310fb3.size] = self;
}

function private function_dadb12e90fff3806(idamage) {
  return int(max(idamage, 500));
}

function private function_3c16757649be7f50(attacker) {
  self endon(#"death");
  var_4b86d93f7f57c529 = self;
  activity_instance = var_4b86d93f7f57c529.activity_instance;
  var_4b86d93f7f57c529.destroyed = 1;
  var_4b86d93f7f57c529 setscriptablepartstate("health", "ignore_damage");
  var_4b86d93f7f57c529 setscriptablepartstate("body", "bursted");
  var_4b86d93f7f57c529 setscriptablepartstate("usable", "off");
  activity_instance.cysts = arrayremove(activity_instance.cysts, var_4b86d93f7f57c529);
  activity_instance.var_58f16cb9744ac1d5++;
  namespace_9085ae059032a84f::updateprogress(activity_instance.var_58f16cb9744ac1d5, activity_instance);
  activity_instance thread function_58a9b552bf6adb6c(attacker);

  if(!activity_instance.var_67c8e83824bb5ebb) {
    if(activity_instance.var_106349cce4eabb6a - activity_instance.var_58f16cb9744ac1d5 <= 3) {
      activity_instance.var_67c8e83824bb5ebb = 1;

      foreach(cyst in activity_instance.cysts) {
        cyst setscriptablepartstate(#"outline", #"on");
      }
    }
  }

  if(activity_instance.var_58f16cb9744ac1d5 >= activity_instance.var_106349cce4eabb6a) {
    activity_instance notify(#"nest_cleared");
  }
}

function function_58a9b552bf6adb6c(attacker) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(!activity_instance.var_832a01b4068ce719 && arraycontains(self.var_a1dcfcad82310fb3, attacker)) {
    activity_instance namespace_20068dc888f24d36::function_894ac80e038636c5("wcaquashflowerelim", [attacker]);
    activity_instance.var_832a01b4068ce719 = 1;
    wait 2;
    activity_instance.var_832a01b4068ce719 = 0;
  }
}

function function_f3812f02bde609c0() {
  var_5b68481ec2061f69 = spatial_zone_container::function_f7fc3e6c249a8256(self, "Awareness_Zone")[0];
  origin = spatial_zone_container::function_2676e037929f0833(var_5b68481ec2061f69);
  radius = spatial_zone_container::function_231d9e91d8ef7b5f(var_5b68481ec2061f69);
  var_56ae48f9eceb8b3a = [];

  while(true) {
    wait 0.2;
    player_list = function_d63fe6a4c08ba6f5(origin, radius, 2000, 0, var_56ae48f9eceb8b3a);

    foreach(player in player_list) {
      namespace_20068dc888f24d36::function_894ac80e038636c5("wcaquastrongholdbrief", [player], undefined, undefined);
      var_56ae48f9eceb8b3a[var_56ae48f9eceb8b3a.size] = player;
    }
  }
}

function function_4a81af1f88d93532(var_54c779cf281bb58d) {
  if(activity_instance_common::getactivitytype(self) != "REV_OB_QUARANTINE_ZONE") {
    return;
  }

  player = var_54c779cf281bb58d.player;

  if(!isDefined(self.players_nearby)) {
    self.players_nearby = [];
  }

  if(!isDefined(self.var_70e9ace0eb08368b)) {
    self.var_70e9ace0eb08368b = [];
  }

  var_fb90f1115003df74 = self.players_nearby;
  self.players_nearby = [[var_54c779cf281bb58d.var_de8af980c94ffa6b]](var_54c779cf281bb58d);

  if(self.players_nearby.size > var_fb90f1115003df74.size && var_fb90f1115003df74.size == 0) {
    if(!arraycontains(self.var_70e9ace0eb08368b, player)) {
      haskey = 1;

      if(haskey) {
        squad = player squad_utility::getsquadmembers();

        if(squad.size == 0) {
          squad = [player];
        }

        foreach(squadmate in squad) {
          squadmate callback::callback("on_approach_zm_stronghold");
          self.var_70e9ace0eb08368b[self.var_70e9ace0eb08368b.size] = squadmate;
        }
      }
    }

    foreach(s_cyst in self.var_f13640703a255fe4) {
      cyst = spawnscriptable(%"sat_ob_quarantine_zone_flower_scriptable", s_cyst.origin, s_cyst.angles);
      cyst.s_cyst = s_cyst;
      cyst.health = s_cyst.var_e27a194b79c45c14;

      if(s_cyst.var_e27a194b79c45c14 > 0) {
        cyst.var_6ae174d782d4ae = cyst;
        cyst.var_6ae174d782d4ae.var_d62ad5bfd64ba592 = "tag_origin";
        cyst.activity_instance = self;

        if(isDefined(s_cyst.spawner)) {
          cyst.spawner = s_cyst.spawner;
        }

        self.cysts[self.cysts.size] = cyst;
        cyst setscriptablepartstate(#"usable", #"off");

        if(self.var_67c8e83824bb5ebb) {
          cyst setscriptablepartstate(#"outline", #"on");
        }
      } else {
        cyst setscriptablepartstate(#"health", #"ignore_damage");
        cyst setscriptablepartstate(#"body", #"bursted");
      }

      if(!isDefined(level.ob.cysts)) {
        level.ob.cysts = [];
      }

      level.ob.cysts[level.ob.cysts.size] = cyst;
      self.var_cb5d5d4281b46515[self.var_cb5d5d4281b46515.size] = cyst;

      if(getbuildversion() != "SHIP") {
        cyst thread function_b54867ea1a5c5a69();
      }
    }

    return;
  }

  if(self.players_nearby.size == 0) {
    foreach(cyst in self.var_cb5d5d4281b46515) {
      if(isDefined(cyst) && isDefined(cyst.s_cyst) && isDefined(cyst.health)) {
        if(isDefined(level.ob.cysts) && arraycontains(level.ob.cysts, cyst)) {
          level.ob.cysts = arrayremove(level.ob.cysts, cyst);
        }

        cyst.s_cyst.var_e27a194b79c45c14 = cyst.health;
        cyst freescriptable();
      }
    }

    self.var_cb5d5d4281b46515 = [];
    self.cysts = [];
  }
}

function function_cd3e47eb9bff351d() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self waittill(#"hash_b648820de9965f23");

  thread function_10cd4e060325f113();

  self.scriptable setscriptablepartstate(#"hash_7c2f32774e933766", #"hash_910abe97eb1d2291");
  self.started = 1;
  thread namespace_76de21d55cf80789::function_ef590f5a067bcaf5();
  thread function_cd55c62b739c2f01();
  self waittill(#"nest_cleared");

  foreach(cyst in self.cysts) {
    cyst setscriptablepartstate(#"health", #"ignore_damage");
    cyst setscriptablepartstate(#"body", #"bursted");
    cyst.health = 0;
  }

  self.scriptable setscriptablepartstate(#"hash_7c2f32774e933766", #"nest_cleared");
  wait 3;
  function_ebef81106cdde6c7();
  namespace_9085ae059032a84f::function_a0a94881bc380bbf(1, self);
  namespace_9085ae059032a84f::updateprogress(0, activity_instance, 1);
  self waittill(#"boss_killed");
  namespace_9085ae059032a84f::updateprogress(1, activity_instance);
  thread namespace_20068dc888f24d36::function_894ac80e038636c5("wcaquashsuccess", undefined, undefined, 5);
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_6aa09da8e2df2dd7(damage) {
  var_ab8007f32d8a3abe = function_b22734d243473367();
  var_b44147cf877e9402 = var_ab8007f32d8a3abe + damage;

  if(var_b44147cf877e9402 >= self.var_5efb395e6b88cee8 && var_ab8007f32d8a3abe <= self.var_5efb395e6b88cee8) {
    self notify(#"hash_6640d50b329a360c");
    return;
  }

  if(var_b44147cf877e9402 >= self.var_400228510f338a3a && var_ab8007f32d8a3abe <= self.var_400228510f338a3a) {
    self notify(#"second_threshold_reached");
  }
}

function function_b22734d243473367() {
  var_ab8007f32d8a3abe = 0;

  foreach(cyst in self.cysts) {
    var_ab8007f32d8a3abe += cyst.health;
  }

  self.var_c2127c21995e9409 = var_ab8007f32d8a3abe;
  return var_ab8007f32d8a3abe;
}

function function_cd55c62b739c2f01() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(!self.var_8f7abc0926c79e4d) {
    self waittill(#"hash_f658bd16e039f908");
  }

  function_27840f66d812c853(%"hash_6465600f633b25f", undefined, self.difficulty_region, 1);
  self waittill(#"hash_6640d50b329a360c");
  thread function_d2efe82ab3bc027e("second_threshold_reached", "wave_1", 22);
  self.scriptable setscriptablepartstate(#"hash_7c2f32774e933766", #"hash_9348ac3df3b254bf");
  earthquake(0.35, 1.7, self.var_c4ba58fd936d79f1.origin, 500);
  playrumbleonposition("grenade_rumble", self.var_c4ba58fd936d79f1.origin);
  self waittill(#"second_threshold_reached");
  thread function_d2efe82ab3bc027e("nest_cleared", "wave_2", 30);
  self.scriptable setscriptablepartstate(#"hash_7c2f32774e933766", #"hash_9348ad3df3b25672");
  earthquake(0.47, 1.7, self.var_c4ba58fd936d79f1.origin, 500);
  playrumbleonposition("grenade_rumble", self.var_c4ba58fd936d79f1.origin);
}

function function_d2efe82ab3bc027e(var_c68d7cba8f866275, var_d956f4bd38541770, wait_time) {
  if(isDefined(var_c68d7cba8f866275)) {
    self endon(var_c68d7cba8f866275);
  }

  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(isDefined(var_d956f4bd38541770)) {
    function_27840f66d812c853(%"hash_71939978fadf23b6", var_d956f4bd38541770, self.difficulty_region);
  } else {
    function_27840f66d812c853(%"hash_71939978fadf23b6");
  }

  wait wait_time;
  function_27840f66d812c853(%"hash_6465600f633b25f", undefined, self.difficulty_region, 1);
}

function function_27840f66d812c853(bundle, var_b173416a9b8b9cd, var_bbb3c3d3da789bf4, var_bd0350f46c5cad9f, var_fac5e9c58543195b = 0) {
  var_b7e6d2d89bfacd6 = 500;
  centerpoint = self.var_c4ba58fd936d79f1.origin;
  self.encounterid = namespace_76de21d55cf80789::function_eb8506829193f5eb(bundle, centerpoint, var_b7e6d2d89bfacd6, 1, 1, 1, var_fac5e9c58543195b);

  if(isDefined(self.encounterid)) {
    if(isDefined(var_b173416a9b8b9cd)) {
      function_1a9d724a960fa19d(self.encounterid, var_b173416a9b8b9cd, 1);
    }

    if(isDefined(var_bbb3c3d3da789bf4)) {
      function_1a9d724a960fa19d(self.encounterid, var_bbb3c3d3da789bf4, 1);
    }

    if(isDefined(var_bd0350f46c5cad9f)) {
      if(var_bd0350f46c5cad9f) {
        function_bbd192652d1a9e18(self.encounterid, self.var_329b0498ff9b81ec);
      }
    }
  }
}

function function_ebef81106cdde6c7() {
  centerpoint = self.var_c4ba58fd936d79f1.origin;
  namespace_20068dc888f24d36::function_894ac80e038636c5("wcaquashboss");
  var_ddf5ede6bfb1544b = namespace_20068dc888f24d36::function_665586d27729aa6c("wcaquashboss_karma");
  var_ddf5f3e6bfb1617d = namespace_20068dc888f24d36::function_665586d27729aa6c("wcaquashboss_marshall");
  var_610b92887cb33cc9 = max(var_ddf5ede6bfb1544b, var_ddf5f3e6bfb1617d);
  earthquake(0.6, var_610b92887cb33cc9, centerpoint, 800);
  playrumbleonposition("grenade_rumble", centerpoint);
  wait var_610b92887cb33cc9 ?? 3;
  self.var_7052dab2d836159f = namespace_76de21d55cf80789::function_eb8506829193f5eb(%"hash_73a09805a927ef39", centerpoint, 800, 1, 1, 1, 0);
  function_64ac8c4e752f4dca(self.var_7052dab2d836159f, 0);

  if(isDefined(self.var_7052dab2d836159f)) {
    namespace_76de21d55cf80789::function_52d1342183200a8f(self.var_7052dab2d836159f, &function_6e9cdf5387044342, self);
  }
}

function function_6e9cdf5387044342(requestid, userdata, agent, data) {
  activityinstance = userdata;

  if(isalive(agent) && isDefined(activityinstance) && activityinstance.state == "Active") {
    agent.activityinstance = activityinstance;
    agent.var_789b7a49ee864fec = activityinstance namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_quarantine_zone_amalgam_marker", 0, 1);
    objidpoolmanager::update_objective_onentity(agent.var_789b7a49ee864fec, agent);
    agent callback::add(#"on_ai_killed", &function_c0b44f36c7e722f8);
    agent callback::add(#"hash_b73376de6ebeff76", &function_43e02d05c99430a5);
    agent callback::add("on_zombie_ai_damaged", &function_9f2748036cf6a8b7);
    activityinstance activity_participation::function_d041ee0ec570299d(agent);
    var_bbb77a48b1891bcf = agent.activityinstance.var_c4ba58fd936d79f1.origin;

    if(function_fe7d2c562a2d1df0(agent.origin, agent.activityinstance)) {
      var_bbb77a48b1891bcf = agent.origin;
    } else {
      script::demoforcesre("[Quarantine Zone] boss not spawned in combat area!" + agent.origin);

      debugstar(agent.origin, (1, 0, 0), 10000, "<dev string:xb4>", 1);
    }

    agent.activityinstance.var_f682d7000102d449 = var_bbb77a48b1891bcf;
    agent thread function_a0f481767e65be1a(var_bbb77a48b1891bcf);
    agent thread function_1ca87e107d0fbe03();
    return;
  }

  assertmsg("<dev string:xc3>");
  activityinstance notify(#"boss_killed");
}

function function_43e02d05c99430a5(params) {
  var_4ef3e5a8f21ba755 = params.ai;

  if(isDefined(var_4ef3e5a8f21ba755) && isDefined(self.var_789b7a49ee864fec) && isDefined(self.activityinstance)) {
    var_4ef3e5a8f21ba755.var_789b7a49ee864fec = self.var_789b7a49ee864fec;
    var_4ef3e5a8f21ba755.activityinstance = self.activityinstance;
    objidpoolmanager::update_objective_onentity(self.var_789b7a49ee864fec, var_4ef3e5a8f21ba755);
    var_4ef3e5a8f21ba755 callback::add(#"on_ai_killed", &function_c0b44f36c7e722f8);
    var_4ef3e5a8f21ba755 callback::add(#"hash_b73376de6ebeff76", &function_43e02d05c99430a5);
    self.var_789b7a49ee864fec = undefined;
    callback::remove(#"on_ai_killed", &function_c0b44f36c7e722f8);
    var_4ef3e5a8f21ba755 thread function_a0f481767e65be1a(var_4ef3e5a8f21ba755.activityinstance.var_f682d7000102d449);
    var_4ef3e5a8f21ba755 thread function_1ca87e107d0fbe03();
  }
}

function function_c0b44f36c7e722f8(params) {
  if(isDefined(self.activityinstance) && self.activityinstance.state == "Active") {
    self.activityinstance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.var_789b7a49ee864fec);
    self.activityinstance notify(#"boss_killed");
  }
}

function function_9f2748036cf6a8b7(dmg_struct) {
  if(dmg_struct.idamage > self.health) {
    if(!isexplosivedamagemod(dmg_struct.smeansofdeath) && !utility::isimpactdamage(dmg_struct.smeansofdeath)) {
      self.var_1b16c4669615e38b = 2.9 + level.framedurationseconds;
    }
  }
}

function function_1ca87e107d0fbe03() {
  agent = self;
  agent endon(#"death");
  activityinstance = agent.activityinstance;
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  var_2dbfcc579fc9df09 = 2;
  var_2d9cbe579fa37887 = 4;

  while(true) {
    wait randomfloatrange(var_2dbfcc579fc9df09, var_2d9cbe579fa37887);

    if(agent.favoriteenemy && !agent.favoriteenemy function_ed934318ce183827(activityinstance) || agent.enemy && !agent.enemy function_ed934318ce183827(activityinstance)) {
      players = utility::array_randomize(level.players);

      foreach(player in players) {
        if(player function_ed934318ce183827(activityinstance) && player != agent.favoriteenemy) {
          agent zombie_utils::function_943c4490a2b966c8(player);
          break;
        }
      }
    }
  }
}

function function_a0f481767e65be1a(var_bbb77a48b1891bcf) {
  agent = self;
  agent endon(#"death");
  activityinstance = agent.activityinstance;
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");

  while(true) {
    wait 10;

    if(!agent function_ed934318ce183827(activityinstance)) {
      agent.stealth_enabled = 0;
      agent.var_d20abf01030c60a2 = 1;
      agent.ignoreall = 1;
      agent clearenemy();
      agent clearbtgoal(0);
      agent clearbtgoal(1);
      agent clearbtgoal(3);
      agent zombie_utils::function_a8ce00e0448cb6f0("walk", "oob", 1000);
      wait randomfloatrange(1, 2);
      agent setbtgoalpos(0, var_bbb77a48b1891bcf);
      agent setbtgoalpos(1, var_bbb77a48b1891bcf);
      agent setbtgoalRadius(0, 128);
      agent setbtgoalRadius(1, 128);
      goalreached = 0;
      agent zombie_utils::function_a8ce00e0448cb6f0("sprint", "oob", 1000);
      bad_path = 0;

      while(true) {
        msg = agent utility::waittill_any_timeout(1, "goal", "bad_path", "goal_reached", "bt_goal");

        if(msg != "timeout") {
          if(msg == "bad_path") {
            script::demoforcesre("[quarantine zone] boss is in bad path to defend goal. current:" + agent.origin + " goal:" + var_bbb77a48b1891bcf);

            debugstar(agent.origin, (1, 0, 0), 10000, "<dev string:x10e>", 1);
            debugstar(var_bbb77a48b1891bcf, (1, 0, 0), 10000, "<dev string:x11c>", 1);

            bad_path = 1;
          }

          goalreached = 1;
        }

        if(goalreached || distance(agent.origin, var_bbb77a48b1891bcf) <= 128) {
          break;
        }
      }

      agent clearbtgoal(0);
      agent clearbtgoal(1);
      agent clearbtgoal(3);
      agent.ignoreall = 0;
      agent.var_d20abf01030c60a2 = 0;
      agent.stealth_enabled = 1;
      agent stealth::scrsetstealthstate("idle");
      agent zombie_utils::function_a8ce00e0448cb6f0(undefined, "oob", 1000);

      if(!bad_path) {
        agent setbtgoalstationary(4);

        while(true) {
          msg = agent utility::waittill_any_timeout(level.framedurationseconds, "damage");

          if(msg == "damage" || function_8d74d198e34d95d2(activityinstance)) {
            agent clearbtgoal(4);
            break;
          }
        }
      }
    }
  }
}

function function_8d74d198e34d95d2(activityinstance) {
  foreach(player in activityinstance.playerparticipants) {
    if(player function_ed934318ce183827(activityinstance)) {
      return true;
    }
  }

  return false;
}

function function_fe7d2c562a2d1df0(point, activityinstance) {
  combat_volumes = getnoentvolumearray("combat_volume_" + activityinstance.varianttag, #targetname);

  if(combat_volumes.size == 0) {
    return true;
  }

  foreach(volume in combat_volumes) {
    if(ispointinvolume(point, volume, 1)) {
      return true;
    }
  }

  return false;
}

function function_ed934318ce183827(activityinstance) {
  return function_fe7d2c562a2d1df0(self.origin, activityinstance);
}

function function_44ec91ea48500936(obj) {
  if(isDefined(obj)) {
    obj delete();
  }
}

function function_fec785b14862caa0(relevantinfostruct) {
  var_983974fc347bb3cb = spawnStruct();
  var_983974fc347bb3cb.origin = self.var_c4ba58fd936d79f1.origin;
  var_983974fc347bb3cb.angles = self.var_c4ba58fd936d79f1.angles;
}

function function_a219ef7a66cf1d63(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
  rewardamount = ob_activity_definition_utils::function_e55fda458ce2c4cc(self);
  namespace_9085ae059032a84f::function_37c078e2f8ea7dc(rewardamount, self, {
    #players: player_list
  });
}

function function_a95d5a34e530ac93(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  foreach(player in player_list) {
    if(isPlayer(player)) {
      if(isDefined(self) && self.state != "Ended") {
        var_43fd9e1584ec6fde = self.var_b91228339d5bfc5c[player.guid];

        if(isDefined(var_43fd9e1584ec6fde)) {
          switch (var_43fd9e1584ec6fde) {
            case #"hash_eb2f7cb990e8046c":
              vo = "wcaquashfail";
              break;
            case #"hash_a48f1af0624d2e8a":
              vo = "wcaquastrongfailcradle";
              break;
            default:
              break;
          }

          namespace_20068dc888f24d36::function_894ac80e038636c5(vo, [player], [var_43fd9e1584ec6fde]);
        }
      }

      player notify(#"hash_87dffbad58833d8c");
    }
  }
}

function function_74e4deda6be7f574() {
  self endon(#"instance_destroyed");
  thread namespace_76de21d55cf80789::function_ef590f5a067bcaf5();

  if(isDefined(self.var_c9876a8e7895a3a)) {
    self.var_c9876a8e7895a3a notify(#"child_activity_begin");
  }

  foreach(cyst in self.cysts) {
    if(cyst.health > 0) {
      cyst setscriptablepartstate(#"health", #"ignore_damage");
      cyst setscriptablepartstate(#"body", #"bursted");
      cyst.health = 0;
    }
  }

  activity_succeeded = activity_instance_common::function_6bb0be4a3940d6e3(self);

  if(self.safe && activity_succeeded) {
    self.safe setscriptablepartstate(#"quarantine_zone_safe", #"hash_95098cd072ba4d26");

    foreach(player in self.playerparticipants) {
      player calloutmarkerping::function_920a63c06abdefe8(self.safe.index);
    }

    if(self.safe.var_16130d7f9fdbedc2) {
      self.safe.var_f7baef7efdb86ae9 = spawn("noent_volume_trigger_radius", self.safe.var_16130d7f9fdbedc2.origin, 0, 240, 60);
      self.safe.var_f7baef7efdb86ae9 thread function_91c4281b11212b5c(self.safe);
    }
  }

  if(isDefined(self.scriptable)) {
    self.scriptable freescriptable();
  }

  if(isDefined(self.var_a2bed8e497f66fe5)) {
    foreach(Gas in self.var_a2bed8e497f66fe5) {
      Gas setscriptablepartstate(#"state", #"hidden");
    }
  }

  if(isDefined(self.var_1b94794135ef7044)) {
    foreach(vfx in self.var_1b94794135ef7044) {
      function_44ec91ea48500936(vfx);
    }
  }

  if(isDefined(self.var_592890cbcd7cfad1) && self.var_592890cbcd7cfad1.size > 0) {
    namespace_b5d6686c7416637::function_3604220db3a0a0cf(self.var_592890cbcd7cfad1);
  }

  namespace_20068dc888f24d36::function_efed3b94b1f93a();
}

function function_693fb70f2fe6b5d2() {
  self endon(#"instance_destroyed");
  thread namespace_76de21d55cf80789::function_ef590f5a067bcaf5();

  if(isDefined(self.var_82209d06b3fad29d)) {
    foreach(prop in self.var_82209d06b3fad29d) {
      prop setscriptablepartstate(#"state", #"hidden");
    }
  }

  if(isDefined(self.safe)) {
    self.safe freescriptable();

    if(self.safe.var_16130d7f9fdbedc2) {
      self.safe.var_16130d7f9fdbedc2 freescriptable();
    }

    if(self.safe.var_f7baef7efdb86ae9) {
      self.safe.var_f7baef7efdb86ae9 delete();
    }
  }

  if(isDefined(self.var_1b94794135ef7044)) {
    foreach(vfx in self.var_1b94794135ef7044) {
      function_44ec91ea48500936(vfx);
    }
  }

  if(isDefined(self.var_cb5d5d4281b46515)) {
    foreach(cyst in self.var_cb5d5d4281b46515) {
      cyst freescriptable();
    }
  }

  if(isDefined(self.scriptable)) {
    self.scriptable freescriptable();
  }

  if(self.terminal) {
    self.terminal freescriptable();
  }

  if(isDefined(self.var_592890cbcd7cfad1) && self.var_592890cbcd7cfad1.size > 0) {
    namespace_b5d6686c7416637::function_3604220db3a0a0cf(self.var_592890cbcd7cfad1);
  }

  namespace_20068dc888f24d36::function_efed3b94b1f93a();
  function_cb5cb93af7d3e251();
}

function function_ec00319d5c9ab121(var_e47a9edb8bd5d971, attacker) {
  var_8651cefa8649d993 = self.var_8651cefa8649d993;
  var_8651cefa8649d993 function_cb5cb93af7d3e251();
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

function private function_88fdcfb08bee8d5a(instance, part, state, player, bautouse, usestring) {
  instance thread function_faf578848c15052f(player);
}

function private function_faf578848c15052f(player) {
  if(self.var_1674515c4a4c0655.size) {
    return;
  }

  var_8651cefa8649d993 = self.var_8651cefa8649d993;

  if(!isDefined(var_8651cefa8649d993.var_2098fbe1a4d68048)) {
    var_8651cefa8649d993.var_2098fbe1a4d68048 = [];
  }

  var_8651cefa8649d993.var_2098fbe1a4d68048[var_8651cefa8649d993.var_2098fbe1a4d68048.size] = player;
  var_fab006cdb4f6e516 = ob_interactions_util::function_c7b5806740384a61("earpiece_press_sat_ob", player, 5, self, 1, 1, 1, -1, "ClinkInteractions");

  if(!player || !self) {
    return;
  }

  var_8651cefa8649d993.var_2098fbe1a4d68048 = arrayremove(var_8651cefa8649d993.var_2098fbe1a4d68048, player);

  if(var_fab006cdb4f6e516) {
    if(isDefined(self.door)) {
      namespace_2745d12b842cc671::function_b26544f8905e3a11(self.door);
      self.door function_e203bba36cfb19d0();
    } else if(isDefined(self.button)) {
      namespace_2745d12b842cc671::function_bfec62fe69e3f84b(self.button);
    }

    var_8651cefa8649d993 function_338e9eba72105ea9();
    var_8651cefa8649d993 function_cb5cb93af7d3e251();
  }
}

function private function_1b37a09d2b8790b6() {
  self.var_8f7abc0926c79e4d = 0;
  self.var_373c0aef06315396 = [];
  self.var_2b895fcbec1b5882 = [];
  self.var_7cf06c4932e531f3 = [];
  zone = spatial_zone_container::function_f7fc3e6c249a8256(self, "OB_Spacer_Spatial_Zone");
  searchradius = min(1500, spatial_zone_container::function_231d9e91d8ef7b5f(zone[0]));
  var_d6fe3e5fb2099dd5 = getentitylessscriptablearray(undefined, undefined, self.var_c4ba58fd936d79f1.origin, searchradius, "door");
  var_83059731529c7c51 = getentitylessscriptablearray(undefined, undefined, self.var_c4ba58fd936d79f1.origin, searchradius, "arcwire_transmitter");

  foreach(button in var_83059731529c7c51) {
    button setscriptablepartstate(#"health_listener", #"hash_ce5b853548d298f3");
  }

  if(getdvarint(@ "hash_9c3d7b7ac76a359c", 0) == 1) {
    thread debug::drawsphere(self.var_c4ba58fd936d79f1.origin, searchradius, 900, (0, 1, 1));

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

      if(arraycontains(self.var_2b895fcbec1b5882, button)) {
        continue;
      }

      self.var_2b895fcbec1b5882[self.var_2b895fcbec1b5882.size] = button;
      thread function_148788d1442a0fcf(button);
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

function private function_2e3b0a5bee6342a4(door, var_a40b5ebaaffd1dea) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  throttle::throttle_wait_in_queue(level.var_3b56f00a3f54ab26, var_a40b5ebaaffd1dea);
  var_379606ccf80af9c8 = 200;
  var_373542293c8085a9 = vehicle_getarrayinradius(door.origin, var_379606ccf80af9c8);

  foreach(e_ent in var_373542293c8085a9) {
    e_ent.dontspawnhusk = 1;
    thread vehicle::death(e_ent);
  }

  while(!door scriptabledoorisclosed()) {
    door scriptabledoorclose();
    waitframe();
  }

  door function_c418bbc62bf5558e(1);
  door function_7653c765b6c7b815();

  if(!var_a40b5ebaaffd1dea.var_34b4ebb3144ed460 || door.doubledoor && !issubstr(door.classname, "saloon")) {
    return;
  }

  door.var_8651cefa8649d993 = self;
  door.var_de79f5d2971427a8 = &function_32952c8d86664b71;
  var_35963c626d7dc21 = rotatevector((4, 0, 0), var_a40b5ebaaffd1dea.angles);
  var_f360911dcd28bf63 = door.origin + rotatevector((45, 0, 35), door.angles) + var_35963c626d7dc21;
  node = door function_3c4d2faf4c43b79(var_f360911dcd28bf63, var_a40b5ebaaffd1dea.angles, "ob_quarantine_zone_door");
  node.var_8651cefa8649d993 = self;
  node.door = door;
}

function private function_148788d1442a0fcf(button) {
  button.var_8651cefa8649d993 = self;
  button.var_cebadb03a69247f8 = &function_32952c8d86664b71;
  var_303335a17af3a027 = button.origin + rotatevector((0, -10, 5), button.angles);
  node = button function_3c4d2faf4c43b79(var_303335a17af3a027, button.angles - (0, 90, 0), "ob_quarantine_zone_rollup_door");
  node.button = button;
  node.var_8651cefa8649d993 = self;
  var_b3d36ee554d1661b = getentitylessscriptablearray(button.target, #targetname, button.origin, 1500);

  foreach(door in var_b3d36ee554d1661b) {
    if(door getscriptablepartstate(#"hash_85593196cd0b40a6") == #"set") {
      door function_f73543c997ed7c9();
    }
  }
}

function private function_f73543c997ed7c9() {
  var_379606ccf80af9c8 = 200;
  var_373542293c8085a9 = vehicle_getarrayinradius(self.var_2a8e42ed430f1185.origin, var_379606ccf80af9c8);

  foreach(e_ent in var_373542293c8085a9) {
    if(e_ent istouching(self.var_2a8e42ed430f1185)) {
      e_ent.dontspawnhusk = 1;
      thread vehicle::death(e_ent);
    }
  }

  waitframe();
  self setscriptablepartstate(#"hash_85593196cd0b40a6", #"reset");
}

function private function_3c4d2faf4c43b79(position, angles, var_c2c4b3e0dd0351e5) {
  var_5cfbb5823efb4e08 = spawnscriptable(%"sat_ob_quarantine_zone_door_lock", position, angles);
  var_5cfbb5823efb4e08 interaction::function_316e9b54139e4683(&function_2422418112b60331);
  var_5cfbb5823efb4e08.var_8651cefa8649d993 = self.var_8651cefa8649d993;
  self.var_8651cefa8649d993.var_7cf06c4932e531f3[self.var_8651cefa8649d993.var_7cf06c4932e531f3.size] = var_5cfbb5823efb4e08;

  if(getdvarint(@ "hash_9c3d7b7ac76a359c", 0)) {
    var_e0d3072fe21bed24 = var_5cfbb5823efb4e08.origin + anglesToForward(var_5cfbb5823efb4e08.angles) * 20;
    thread debug::drawsphere(var_5cfbb5823efb4e08.origin, 1, 1000, (0, 1, 0));
    thread debug::drawline(var_5cfbb5823efb4e08.origin, var_e0d3072fe21bed24, 1000, (1, 0, 0));
  }

  if(getdvarint(@ "hash_33769dd721bb42ea", 1)) {
    utility::callsharedfunc(#"gametype", #"hash_cbc683d4d23144e5", var_c2c4b3e0dd0351e5);
  }

  return var_5cfbb5823efb4e08;
}

function function_2422418112b60331(usable, player) {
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
    #string: &"sat_ob_activities/activity_quarantine_zone_unlock_door", #type: "HINT_NOICON"};
}

function function_32952c8d86664b71(instance, player) {
  var_8651cefa8649d993 = instance.var_8651cefa8649d993;
  var_8651cefa8649d993 function_cb5cb93af7d3e251();
}

function private function_cb5cb93af7d3e251() {
  if(self.var_8f7abc0926c79e4d) {
    return;
  }

  foreach(button in self.var_2b895fcbec1b5882) {
    namespace_2745d12b842cc671::function_bfec62fe69e3f84b(button);
    button utility::callsharedfunc(#"gametype", #"hash_6e7ad51030328c8e");
  }

  foreach(door in self.var_373c0aef06315396) {
    door function_578c8264a51e84e1();
    door function_e203bba36cfb19d0();
    door utility::callsharedfunc(#"gametype", #"hash_6e7ad51030328c8e");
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

  self.var_8f7abc0926c79e4d = 1;
  self notify(#"hash_f658bd16e039f908");
  function_27840f66d812c853(%"hash_749d4967eeb07fd5", undefined, self.difficulty_region, 1, 2);
}

function function_91c4281b11212b5c(safe) {
  self endon(#"death");
  var_16130d7f9fdbedc2 = safe.var_16130d7f9fdbedc2;

  while(true) {
    self waittill(#"trigger", ent);

    if(!isPlayer(ent)) {
      continue;
    }

    if(var_16130d7f9fdbedc2) {
      var_16130d7f9fdbedc2 setscriptablepartstate(#"state", #"dead");
      break;
    }
  }

  self delete();
}

function function_b54867ea1a5c5a69() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    if(!isDefined(self)) {
      return;
    }

    if(getdvarint(@ "hash_3114c84b5ad2054a", 0)) {
      if(self getscriptablepartstate("body") != "destroyed") {
        sphere(self.origin, 32, (1, 1, 0), 0, int(1 / (level.framedurationseconds ?? 0.48)));

        self setscriptablepartstate(#"debug", #"on");
      } else {
        self setscriptablepartstate(#"debug", #"off");
      }
    } else {
      self setscriptablepartstate(#"debug", #"off");
    }

    wait 1;
  }
}

function function_10cd4e060325f113() {
  level endon(#"game_ended");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    if(getdvarint(@ "hash_463bed063ec18848", 0)) {
      setDvar(@ "hash_463bed063ec18848", 0);
      function_ebef81106cdde6c7();
    }

    wait 1;
  }
}

# /