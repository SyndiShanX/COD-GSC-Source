/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\ob\systems\ob_analytics.gsc
**************************************************/

#using script_14d76aa023628152;
#using script_16ea1b94f0f381b3;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using scripts\mp\ob\points.gsc;
#using scripts\common\activity_nexus\activity_player_common.gsc;
#using script_353e34c229ca1589;
#using scripts\mp\currency.gsc;
#using script_3edd59d0d3fc3262;
#using scripts\mp\pack_a_punch.gsc;
#using scripts\mp\ob\systems\ob_exfil.gsc;
#using script_5b34ba0cf5f2a07;
#using scripts\mp\telemetry_coop.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\telemetry;
#using scripts\common\telemetry_utils;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\weapon;
#using scripts\mp\loot\common_item;
#using scripts\mp\rank;
#using scripts\mp\vehicles\damage;

#namespace namespace_9f8cf08ab6a1554c;

function function_3bb25673ef6bac7f() {
  level callback::add(#"on_ai_killed", &on_ai_killed);
  callback::add(#"player_spawned", &on_player_spawned);
  callback::add("on_pmc_mission_completed", &function_47029385d52b30b8);
  callback::add(#"hash_8a9074faaf7b732f", &function_b0f8cce4da821455);
  callback::add("lootcache_looted", &function_7f1c01552efc241d);
  callback::add("encampment_key_looted", &function_2bec3d1d08d4abee);
  callback::add("stronghold_key_looted", &function_1157c3fa05ff30de);
  callback::add("warlord_damaged", &function_ec2bde103c031643);
  callback::add("warlord_killed", &function_6053bf74eb640575);
  telemetry_utils::function_5995f9c2ef729dbd("callback_on_player_disconnect", &on_player_disconnect);
  telemetry_utils::function_5995f9c2ef729dbd("callback_server_exit_level", &function_f8ac77476d140859);
  telemetry_utils::function_5995f9c2ef729dbd("callback_ob_on_exfil", &function_6b978478e66b1b5a);
  callback::add("register_activities", &function_74957fa2c36123b6);
  callback::add(#"player_vehicle_enter", &function_f808de2fdc91f57b);
  callback::add(#"player_vehicle_exit", &function_e60d687c42c1256f);
  callback::add("on_vehicle_tire_repaired", &function_685618ab640d1e37);
  callback::add("on_vehicle_refueled", &on_vehicle_refueled);
  callback::add("on_vehicle_spawned", &on_vehicle_spawned);
  callback::add("on_ob_infil_complete", &on_ob_infil_complete);
}

function on_vehicle_spawned(sparams) {
  waitframe();
  vehicle = sparams.vehicle;

  if(!isDefined(vehicle vehicle::get_ref())) {
    return;
  }

  damage::function_9fa090b5ca027c76(vehicle vehicle::get_ref(), &function_ceb640ebad3688a9);
}

function function_ceb640ebad3688a9(data) {
  if(!isDefined(data)) {
    return;
  }

  regiondifficulty = "difficulty_easy";

  if(isfunction(level.var_bb131187d6741752)) {
    regiondifficulty = [[level.var_bb131187d6741752]](self.origin);
  }

  if(isPlayer(data.attacker)) {
    data.attacker dlog_recordplayerevent("dlog_event_ob_player_vehicle_interact", ["enter", 0, "exit", 0, "refuel", 0, "repair_tire", 0, "destroyed", 1, "name", self.vehiclename, "threat_level", regiondifficulty, "vehicle_x", self.origin[0], "vehicle_y", self.origin[1], "vehicle_z", self.origin[2]]);
  }
}

function function_f808de2fdc91f57b(params) {
  if(isent(params.vehicle) && isPlayer(self)) {
    regiondifficulty = "difficulty_easy";

    if(isfunction(level.var_bb131187d6741752)) {
      regiondifficulty = [[level.var_bb131187d6741752]](params.vehicle.origin);
    }

    self dlog_recordplayerevent("dlog_event_ob_player_vehicle_interact", ["enter", 1, "exit", 0, "refuel", 0, "repair_tire", 0, "destroyed", 0, "name", params.vehicle.vehiclename, "threat_level", regiondifficulty, "vehicle_x", params.vehicle.origin[0], "vehicle_y", params.vehicle.origin[1], "vehicle_z", params.vehicle.origin[2]]);
  }
}

function function_e60d687c42c1256f(params) {
  if(isent(params.vehicle) && isPlayer(self)) {
    regiondifficulty = "difficulty_easy";

    if(isfunction(level.var_bb131187d6741752)) {
      regiondifficulty = [[level.var_bb131187d6741752]](params.vehicle.origin);
    }

    if(isent(params.vehicle)) {
      self dlog_recordplayerevent("dlog_event_ob_player_vehicle_interact", ["enter", 0, "exit", 1, "refuel", 0, "repair_tire", 0, "destroyed", 0, "name", params.vehicle.vehiclename, "threat_level", regiondifficulty, "vehicle_x", params.vehicle.origin[0], "vehicle_y", params.vehicle.origin[1], "vehicle_z", params.vehicle.origin[2]]);
    }
  }
}

function function_685618ab640d1e37(params) {
  if(isent(params.vehicle) && isPlayer(self)) {
    regiondifficulty = "difficulty_easy";

    if(isfunction(level.var_bb131187d6741752)) {
      regiondifficulty = [[level.var_bb131187d6741752]](params.vehicle.origin);
    }

    self dlog_recordplayerevent("dlog_event_ob_player_vehicle_interact", ["enter", 0, "exit", 0, "refuel", 0, "repair_tire", 1, "destroyed", 0, "name", params.vehicle.vehiclename, "threat_level", regiondifficulty, "vehicle_x", params.vehicle.origin[0], "vehicle_y", params.vehicle.origin[1], "vehicle_z", params.vehicle.origin[2]]);
  }
}

function on_vehicle_refueled(params) {
  if(isent(params.vehicle) && isPlayer(params.player)) {
    regiondifficulty = "difficulty_easy";

    if(isfunction(level.var_bb131187d6741752)) {
      regiondifficulty = [[level.var_bb131187d6741752]](params.vehicle.origin);
    }

    params.player dlog_recordplayerevent("dlog_event_ob_player_vehicle_interact", ["enter", 0, "exit", 0, "refuel", 1, "repair_tire", 0, "destroyed", 0, "name", params.vehicle.vehiclename, "threat_level", regiondifficulty, "vehicle_x", params.vehicle.origin[0], "vehicle_y", params.vehicle.origin[1], "vehicle_z", params.vehicle.origin[2]]);
  }
}

function function_74957fa2c36123b6(params) {
  if(isDefined(level.activities)) {
    activity_common::function_2dd4f07fa5c3e911("PlayerAbandon", &namespace_ca8fd3ab54564038::function_48061001a97cc2f8);
    activity_common::function_2dd4f07fa5c3e911("ActivitySuccess", &namespace_ca8fd3ab54564038::function_ad2ea3c3e115a045);
    activity_common::function_2dd4f07fa5c3e911("ActivityFailure", &namespace_ca8fd3ab54564038::function_e29020afdbb7965f);
    activity_common::function_2dd4f07fa5c3e911("ActivityBegin", &namespace_ca8fd3ab54564038::function_f72dd7a28ebcbf83);
    activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &namespace_ca8fd3ab54564038::function_4b55ce0113456ec6);
  }
}

function on_player_spawned(params) {
  self endon(#"disconnect");

  while(!isDefined(self.pers["telemetry"])) {
    waitframe();
  }

  if(!isDefined(self.pers["telemetry"].var_f36fb1bbac403cae)) {
    self.pers["telemetry"].var_f36fb1bbac403cae = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_a7113fe8f267c0a6)) {
    self.pers["telemetry"].var_a7113fe8f267c0a6 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_761a58b42d8b17d5)) {
    self.pers["telemetry"].var_761a58b42d8b17d5 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_d160c1387c10c0af)) {
    self.pers["telemetry"].var_d160c1387c10c0af = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_8ef4a59c737c8beb)) {
    self.pers["telemetry"].var_8ef4a59c737c8beb = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_e330e53f1ae81017)) {
    self.pers["telemetry"].var_e330e53f1ae81017 = 0;
  }

  if(!isDefined(self.pers["telemetry"].critical_kills)) {
    self.pers["telemetry"].critical_kills = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_86e5fdcc8f76752a)) {
    self.pers["telemetry"].var_86e5fdcc8f76752a = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_44fe11883dc706)) {
    self.pers["telemetry"].var_44fe11883dc706 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_cbb8f15ecbeee4cb)) {
    self.pers["telemetry"].var_cbb8f15ecbeee4cb = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_7cbb64503951305d)) {
    self.pers["telemetry"].var_7cbb64503951305d = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_eebd3c094459f57e)) {
    self.pers["telemetry"].var_eebd3c094459f57e = 0;
  }

  if(!isDefined(self.pers["telemetry"].essence_spent)) {
    self.pers["telemetry"].essence_spent = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_f9f42be45113ef84)) {
    self.pers["telemetry"].var_f9f42be45113ef84 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_b08a6e002fd52352)) {
    self.pers["telemetry"].var_b08a6e002fd52352 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_274edd52ab89463b)) {
    self.pers["telemetry"].var_274edd52ab89463b = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_eaa2879e4e84605b)) {
    self.pers["telemetry"].var_eaa2879e4e84605b = 0;
  }

  if(!isDefined(self.pers["telemetry"].match_time_elapsed)) {
    self.pers["telemetry"].match_time_elapsed = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_bae626e3a314740)) {
    self.pers["telemetry"].var_bae626e3a314740 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_1fe781c3a9eed293)) {
    self.pers["telemetry"].var_1fe781c3a9eed293 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_4cffa3d84550a529)) {
    self.pers["telemetry"].var_4cffa3d84550a529 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_2335a21e69863d59)) {
    self.pers["telemetry"].var_2335a21e69863d59 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_d770ad7e40ffc218)) {
    self.pers["telemetry"].var_d770ad7e40ffc218 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_11d2df011486110d)) {
    self.pers["telemetry"].var_11d2df011486110d = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_5281dd3a0c6b8188)) {
    self.pers["telemetry"].var_5281dd3a0c6b8188 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_d5543300e746ff08)) {
    self.pers["telemetry"].var_d5543300e746ff08 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_6b27b0d42b7df764)) {
    self.pers["telemetry"].var_6b27b0d42b7df764 = [];
  }

  if(!isDefined(self.pers["telemetry"].var_1cca4ac764de07aa)) {
    self.pers["telemetry"].var_1cca4ac764de07aa = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_999d6698a8e4ee10)) {
    self.pers["telemetry"].var_999d6698a8e4ee10 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_8ba4b538d579cc18)) {
    self.pers["telemetry"].var_8ba4b538d579cc18 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_eefda9d57707cf1)) {
    self.pers["telemetry"].var_eefda9d57707cf1 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_324d7d5019b9c6c3)) {
    self.pers["telemetry"].var_324d7d5019b9c6c3 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_a82ae1f8b50eaa7b)) {
    self.pers["telemetry"].var_a82ae1f8b50eaa7b = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_91143b72fbb9c814)) {
    self.pers["telemetry"].var_91143b72fbb9c814 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_964e4be691a055f7)) {
    self.pers["telemetry"].var_964e4be691a055f7 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_2f161359fb24a26a)) {
    self.pers["telemetry"].var_2f161359fb24a26a = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_d184de178ba69ae1)) {
    self.pers["telemetry"].var_d184de178ba69ae1 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_54739ae8627e379)) {
    self.pers["telemetry"].var_54739ae8627e379 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_6f280cf9443b73ce)) {
    self.pers["telemetry"].var_6f280cf9443b73ce = [];
  }

  if(!isDefined(self.pers["telemetry"].var_8f2b4a67c5b1be32)) {
    self.pers["telemetry"].var_8f2b4a67c5b1be32 = [];
  }

  if(!isDefined(self.pers["telemetry"].contracts_completed)) {
    self.pers["telemetry"].contracts_completed = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_88e10d3cc488f214)) {
    self.pers["telemetry"].var_88e10d3cc488f214 = 0;
  }

  if(!isDefined(self.pers["telemetry"].activities_completed)) {
    self.pers["telemetry"].activities_completed = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_154ccc7fb4e6d47a)) {
    self.pers["telemetry"].var_154ccc7fb4e6d47a = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_a3ef261d278ed203)) {
    self.pers["telemetry"].var_a3ef261d278ed203 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_d16e0f0b250e48b)) {
    self.pers["telemetry"].var_d16e0f0b250e48b = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_43de1208d8988c26)) {
    self.pers["telemetry"].var_43de1208d8988c26 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_ac40685bec6e96d7)) {
    self.pers["telemetry"].var_ac40685bec6e96d7 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_fb942c0a262dcdf0)) {
    self.pers["telemetry"].var_fb942c0a262dcdf0 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_97df315dd9fee0e9)) {
    self.pers["telemetry"].var_97df315dd9fee0e9 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_fdf5e1f9296bdf6d)) {
    self.pers["telemetry"].var_fdf5e1f9296bdf6d = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_f8468861cd4d23b8)) {
    self.pers["telemetry"].var_f8468861cd4d23b8 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_e978f8118191fe6a)) {
    self.pers["telemetry"].var_e978f8118191fe6a = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_be758ffe65211831)) {
    self.pers["telemetry"].var_be758ffe65211831 = 0;
  }

  if(!isDefined(self.pers["telemetry"].eliminations)) {
    self.pers["telemetry"].eliminations = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_33ee29ad0a6e1b2d)) {
    self.pers["telemetry"].var_33ee29ad0a6e1b2d = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_20493845b7cc4a40)) {
    self.pers["telemetry"].var_20493845b7cc4a40 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_5307e3cf16a5bdad)) {
    self.pers["telemetry"].var_5307e3cf16a5bdad = 0;
  }

  if(!isDefined(self.pers["telemetry"].contracts_completed)) {
    self.pers["telemetry"].contracts_completed = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_88e10d3cc488f214)) {
    self.pers["telemetry"].var_88e10d3cc488f214 = 0;
  }

  if(!isDefined(self.pers["telemetry"].activities_completed)) {
    self.pers["telemetry"].activities_completed = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_154ccc7fb4e6d47a)) {
    self.pers["telemetry"].var_154ccc7fb4e6d47a = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_c2225c1506b504f0)) {
    self.pers["telemetry"].var_c2225c1506b504f0 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_71230fde1cb2cadd)) {
    self.pers["telemetry"].var_71230fde1cb2cadd = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_4b94a5f78a1af15c)) {
    self.pers["telemetry"].var_4b94a5f78a1af15c = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_37f0effd5b074179)) {
    self.pers["telemetry"].var_37f0effd5b074179 = 0;
  }

  if(!isDefined(self.pers["telemetry"].var_1ce4b4cdb26ab236)) {
    self.pers["telemetry"].var_1ce4b4cdb26ab236 = 0;
  }

  if(utility::ent_flag("ob_analytics_player_callbacks")) {
    return;
  }

  utility::ent_flag_set("ob_analytics_player_callbacks");
  callback::add("currency_add", &function_95091275685ffd3f);
  callback::add("currency_sub", &function_98d0f076264cd766);
  callback::add("currency_set", &function_99180276269bc16c);
  callback::add(#"player_item_pickup", &on_item_pickup);
  callback::add(#"hash_1384af1e0796f01c", &function_5f7514b664ba0082);
  callback::add(#"player_laststand", &on_player_laststand);
  callback::add(#"player_death", &on_player_death);
  callback::add("zm_perk_purchased", &function_7f5716af327d3cf6);
}

function on_player_laststand(params) {
  if(isPlayer(self)) {
    if(isDefined(self.attacker.subclass)) {
      self.pers["telemetry"].var_8f2b4a67c5b1be32[self.pers["telemetry"].var_8f2b4a67c5b1be32.size] = self.attacker.subclass;
    }

    self.lastattacker = self.attacker;
    telemetry_coop::player_death_event("was_knocked");
  }
}

function function_5f7514b664ba0082(params) {
  if(isPlayer(self) && isDefined(self.attacker)) {
    if(isDefined(self.attacker.subclass)) {
      self.pers["telemetry"].var_6f280cf9443b73ce[self.pers["telemetry"].var_6f280cf9443b73ce.size] = self.attacker.subclass;
    }
  }
}

function on_player_disconnect(data) {
  function_d8c6545e9f54b587(data);
}

function function_f8ac77476d140859(data) {
  foreach(player in level.players) {
    data = spawnStruct();
    data.player = player;
    function_d8c6545e9f54b587(data);
  }
}

function function_a56f8c4a7b8a2259(amount) {
  regiondifficulty = "difficulty_easy";

  if(isfunction(level.var_bb131187d6741752)) {
    regiondifficulty = [[level.var_bb131187d6741752]](self.origin);
  }

  switch (regiondifficulty) {
    case #"hash_7bb2cd766703d463":
    case #"hash_a1e09f51896088fb":
      self.pers["telemetry"].var_bae626e3a314740 = self.pers["telemetry"].var_bae626e3a314740 + amount;
      break;
    case #"hash_af83e47edfa8900a":
      self.pers["telemetry"].var_1fe781c3a9eed293 = self.pers["telemetry"].var_1fe781c3a9eed293 + amount;
      break;
    case #"hash_5343b465e56ec9a4":
      self.pers["telemetry"].var_4cffa3d84550a529 = self.pers["telemetry"].var_4cffa3d84550a529 + amount;
      break;
    case #"hash_651f76c0ad6741ec":
      self.pers["telemetry"].var_2335a21e69863d59 = self.pers["telemetry"].var_2335a21e69863d59 + amount;
      break;
  }
}

function function_95091275685ffd3f(sparams) {
  self.pers["telemetry"].var_eebd3c094459f57e = self.pers["telemetry"].var_eebd3c094459f57e + sparams.amount;
  function_a56f8c4a7b8a2259(sparams.amount);

  if(isDefined(sparams.reason)) {
    if(sparams.reason == #"cache") {
      self.pers["telemetry"].var_f9f42be45113ef84 = self.pers["telemetry"].var_f9f42be45113ef84 + sparams.amount;
      return;
    }

    if(sparams.reason == #"sold") {
      self.pers["telemetry"].var_1cca4ac764de07aa = self.pers["telemetry"].var_1cca4ac764de07aa + sparams.amount;
      return;
    }

    if(sparams.reason == #"infil_essence") {
      self.pers["telemetry"].var_be758ffe65211831 = sparams.amount;
    }
  }
}

function function_98d0f076264cd766(sparams) {
  self.pers["telemetry"].essence_spent = self.pers["telemetry"].essence_spent + sparams.amount;
  str_type = "unknown";
  var_5436f678895d81b2 = "unknown";

  if(isDefined(sparams.reason)) {
    if(sparams.reason == #"magicbox") {
      self.pers["telemetry"].var_5281dd3a0c6b8188 = self.pers["telemetry"].var_5281dd3a0c6b8188 + sparams.amount;
      str_type = "magicbox";
    } else if(sparams.reason == #"packapunch") {
      self.pers["telemetry"].var_11d2df011486110d = self.pers["telemetry"].var_11d2df011486110d + sparams.amount;
      str_type = "packapunch";
    } else if(sparams.reason == #"perk") {
      self.pers["telemetry"].var_d5543300e746ff08 = self.pers["telemetry"].var_d5543300e746ff08 + sparams.amount;
      str_type = "perk";
      var_5436f678895d81b2 = sparams.info ?? "unknown";
    } else if(sparams.reason == #"wallbuy") {
      self.pers["telemetry"].var_d770ad7e40ffc218 = self.pers["telemetry"].var_d770ad7e40ffc218 + sparams.amount;
      str_type = "wallbuy";
      var_5436f678895d81b2 = sparams.info ?? "unknown";
    } else if(sparams.reason == #"buystation") {
      self.pers["telemetry"].var_999d6698a8e4ee10 = self.pers["telemetry"].var_999d6698a8e4ee10 + sparams.amount;
      str_type = "buystation";
      var_5436f678895d81b2 = sparams.info ?? "unknown";
    } else if(sparams.reason == #"zip_door") {
      str_type = "zip_door";
    }
  }

  regiondifficulty = "difficulty_easy";

  if(isfunction(level.var_bb131187d6741752)) {
    regiondifficulty = [[level.var_bb131187d6741752]](self.origin);
  }

  self dlog_recordplayerevent("dlog_event_ob_player_purchase", ["pos_x", self.origin[0], "pos_y", self.origin[1], "pos_z", self.origin[2], "difficulty", regiondifficulty, "essence_spent", sparams.amount, "type_purchased", str_type, "info_purchased", var_5436f678895d81b2]);
}

function function_99180276269bc16c(sparams) {
  if(sparams.originalamount < sparams.amount) {
    var_a56396fb3ad926b6 = sparams.amount - sparams.originalamount;
    self.pers["telemetry"].var_eebd3c094459f57e = self.pers["telemetry"].var_eebd3c094459f57e + var_a56396fb3ad926b6;

    if(sparams.reason == #"kill") {
      self.pers["telemetry"].var_274edd52ab89463b = self.pers["telemetry"].var_274edd52ab89463b + var_a56396fb3ad926b6;
    }

    if(sparams.reason == #"activity_reward") {
      self.pers["telemetry"].var_eaa2879e4e84605b = self.pers["telemetry"].var_eaa2879e4e84605b + var_a56396fb3ad926b6;
    }

    function_a56f8c4a7b8a2259(var_a56396fb3ad926b6);
  }
}

function on_item_pickup(sparams) {
  if(isDefined(sparams.item) && isDefined(sparams.itembundle)) {
    if(common_item::function_16e8c106491eeaca(sparams.itembundle) == "currency") {
      self.pers["telemetry"].var_b08a6e002fd52352 = self.pers["telemetry"].var_b08a6e002fd52352 + sparams.item.count;
    }
  }
}

function function_d8c6545e9f54b587(data) {
  player = data.player;

  if(!isDefined(player.pers["telemetry"].var_38e5ef1f0057f455)) {
    if(!telemetry_utils::is_valid_client(player)) {
      return;
    }

    if(player.var_5a792f9fdacf9283 && !level.gameended) {
      return;
    }

    player.pers["telemetry"].match_time_elapsed = int(game_utility_mp::getsecondspassed());
    var_8338cacd5176ae75 = player currency::get_currency_amount(#"essence");
    player.pers["telemetry"].var_38e5ef1f0057f455 = 1;
  }
}

function on_ai_killed(params) {
  if(self.var_b6fba264632f0984 == "despawn") {
    return;
  }

  if(!isDefined(params.eattacker)) {
    return;
  }

  vehicle_kill = 0;
  attacker = params.eattacker;

  if(params.eattacker vehicle::is_vehicle()) {
    attacker = params.eattacker getvehicleowner();
    vehicle_kill = 1;
  } else if(params.einflictor vehicle::is_vehicle()) {
    attacker = params.einflictor getvehicleowner();
    vehicle_kill = 1;
  } else if(isPlayer(params.eattacker.owner)) {
    attacker = params.eattacker.owner;
  } else if(isPlayer(params.einflictor.owner)) {
    attacker = params.einflictor.owner;
  }

  if(params.einflictor.streakname == "rcxd") {
    vehicle_kill = 0;
  }

  if(isPlayer(attacker)) {
    player = attacker;

    if(!telemetry_utils::is_valid_client(player)) {
      return;
    }

    if(!isDefined(self.last_dmg_struct)) {
      return;
    }

    num_hits = self.last_dmg_struct.num_hits;
    sweapon = self.last_dmg_struct.sweapon;
    aicategory = self.aicategory;
    kiastring = self.kiastring;
    biscritical = self.last_dmg_struct.biscritical;
    unittype = self.unittype;
    type = self.type;
    subclass = self.subclass;

    if(!isDefined(aicategory) && kiastring == #"warlord_kia") {
      aicategory = "boss";
    }

    if(num_hits == 1) {
      player.pers["telemetry"].var_7cbb64503951305d++;
    }

    if(vehicle_kill) {
      kiastring = points::function_47dc9b24caa6ae1f(kiastring, "_vehicle");
    }

    if(isDefined(sweapon) && !isnullweapon(sweapon)) {
      if(!isDefined(level.ob_ai_killed_telemetry_throttle)) {
        level.ob_ai_killed_telemetry_throttle = throttle::throttle_initialize("ob_ai_killed_telemetry_throttle", 1, level.framedurationseconds);
      }

      ai_killed_event = spawnStruct();
      throttle::throttle_wait_in_queue(level.ob_ai_killed_telemetry_throttle, ai_killed_event);

      if(!telemetry_utils::is_valid_client(player)) {
        return;
      }

      weaponname = weapon::getweaponrootname(sweapon);
      fullweaponname = getcompleteweaponname(sweapon);
      variantindex = getweaponvariantindex(sweapon);
      var_b7e70d66e17c3998 = {
        #weaponobj: sweapon, #var_9a1c789422e802e2: [], #variantid: variantindex, #fullweaponname: fullweaponname, #weaponname: weaponname
      };

      if(isDefined(aicategory)) {
        statname = undefined;

        if(aicategory == "normal") {
          player.pers["telemetry"].var_e330e53f1ae81017++;
          statname = "weapon_normal_zombie_kills";
        } else if(aicategory == "special") {
          player.pers["telemetry"].var_8ef4a59c737c8beb++;
          statname = "weapon_special_zombie_kills";
        } else if(aicategory == "elite" || aicategory == "hvt") {
          player.pers["telemetry"].var_d160c1387c10c0af++;
          statname = "weapon_elite_zombie_kills";
        } else if(aicategory == "boss" || kiastring == #"deathworm_kia" || kiastring == #"warlord_kia") {
          player.pers["telemetry"].var_761a58b42d8b17d5++;
          player.pers["telemetry"].var_43de1208d8988c26 = player.pers["telemetry"].var_43de1208d8988c26 + (rank::getscoreinfoxp(kiastring) ?? 0);
          statname = "weapon_boss_zombie_kills";
        }

        telemetry::function_6367d060fde50007(var_b7e70d66e17c3998, statname, 1);
      }

      if(player pack_a_punch::get_pap_level(sweapon) > 0) {
        player.pers["telemetry"].var_86e5fdcc8f76752a++;
        telemetry::function_6367d060fde50007(var_b7e70d66e17c3998, "weapon_pack_a_punch_kills", 1);
      }

      if(biscritical) {
        player.pers["telemetry"].critical_kills++;
        telemetry::function_6367d060fde50007(var_b7e70d66e17c3998, "weapon_critical_kills", 1);
      }

      if(unittype == "soldier") {
        player.pers["telemetry"].var_a7113fe8f267c0a6++;
        player.pers["telemetry"].var_d16e0f0b250e48b = player.pers["telemetry"].var_d16e0f0b250e48b + (rank::getscoreinfoxp(kiastring) ?? 0);
        telemetry::function_6367d060fde50007(var_b7e70d66e17c3998, "weapon_soldier_kills", 1);
      } else if(type == "zombie") {
        player.pers["telemetry"].var_f36fb1bbac403cae++;
        player.pers["telemetry"].var_a3ef261d278ed203 = player.pers["telemetry"].var_a3ef261d278ed203 + (rank::getscoreinfoxp(kiastring) ?? 0);
      }

      statname = "weapon_white_rarity_kills";
      var_d1ad847a3b590336 = player namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(sweapon);

      if(isDefined(var_d1ad847a3b590336)) {
        switch (var_d1ad847a3b590336) {
          case 0:
            statname = "weapon_white_rarity_kills";
            break;
          case 1:
            statname = "weapon_green_rarity_kills";
            break;
          case 2:
            statname = "weapon_blue_rarity_kills";
            break;
          case 3:
            statname = "weapon_purple_rarity_kills";
            break;
          case 4:
            statname = "weapon_orange_rarity_kills";
            break;
        }
      }

      telemetry::function_6367d060fde50007(var_b7e70d66e17c3998, statname, 1);
      player telemetry_utils::function_af2d366f9522f76f("callback_update_weapon_stats", var_b7e70d66e17c3998);
    }
  }
}

function on_ob_infil_complete(params) {
  players = level.players;

  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    [var_3bd74208532ff4af, var_91335465cea304c0, var_42cf513a77bb356] = player namespace_3a2a361a08f89b78::function_67cac34230978c9e();
    var_8de44035c62f2f4f = region_difficulty_manager::function_e95a73996d4d3229(player.origin);
    var_80332670868723c3 = [];
    var_80332670868723c3 = player namespace_3a2a361a08f89b78::function_96b13be3ded29bab(var_80332670868723c3);
    player dlog_recordplayerevent("dlog_event_ob_player_infil_complete", ["player_x", player.origin[0], "player_y", player.origin[1], "player_z", player.origin[2], "backpack_items", var_3bd74208532ff4af, "loadout_items", var_80332670868723c3, "acquisition_items", var_91335465cea304c0, "schematic_items", var_42cf513a77bb356]);
    waitframe();
  }
}

function function_6b978478e66b1b5a(data) {}

function function_47029385d52b30b8(params) {
  if(isPlayer(params.player)) {}
}

function on_player_death(params) {
  if(isPlayer(self)) {
    telemetry_coop::player_death_event("was_killed");
  }

  squadmembers = squad_utility::getsquadmembers();

  foreach(player in squadmembers) {
    if(isalive(player)) {
      return;
    }
  }

  function_79a6c334ba3a4e85();
}

function function_79a6c334ba3a4e85() {
  activitystruct = namespace_e55955ff7520be97::function_ef912bdece1bc4ef(self);

  if(isDefined(activitystruct.focusedactivityid)) {
    var_129646c41fa9ce9d = activity_common::getactivityinstance(activitystruct.focusedactivityid);
    activity_type = var_129646c41fa9ce9d.type;
  }

  dlog_recordevent("dlog_event_ob_team_eliminated", ["team", self.team, "survival_time", gettime() - level.starttime, "activity_type", activity_type ?? "none", "was_rift_run", self.var_d8a83c24562daab]);
}

function function_b0f8cce4da821455(params) {
  if(isPlayer(params.reviver)) {
    params.reviver.pers["telemetry"].var_cbb8f15ecbeee4cb++;
  }

  if(isPlayer(self)) {
    telemetry_coop::player_death_event("was_revived");
  }
}

function function_7f1c01552efc241d(params) {
  if(isPlayer(self)) {
    self.pers["telemetry"].var_44fe11883dc706++;
  }

  if(isDefined(params) && isDefined(params.cacheinstance) && isDefined(params.items)) {
    regiondifficulty = "difficulty_easy";

    if(isfunction(level.var_bb131187d6741752)) {
      regiondifficulty = [[level.var_bb131187d6741752]](params.cacheinstance.origin);
    }

    var_2f92f97a929f9923 = [];

    foreach(item in params.items) {
      if(isDefined(item.lootid)) {
        var_2f92f97a929f9923[var_2f92f97a929f9923.size] = item.lootid;
      }
    }
  }
}

function function_2bec3d1d08d4abee(params) {
  if(isPlayer(self)) {
    self.pers["telemetry"].var_97df315dd9fee0e9++;
  }

  if(isDefined(params.cacheinstance)) {
    dlog_recordevent("dlog_event_ob_human_faction_squad_get_encampment_key", ["key_cache_location_x", params.cacheinstance.origin[0], "key_cache_location_y", params.cacheinstance.origin[0], "key_cache_location_z", params.cacheinstance.origin[0], "merc_camp_name", params.merc_camp_name]);
  }
}

function function_1157c3fa05ff30de(params) {
  if(isPlayer(self)) {
    self.pers["telemetry"].var_fdf5e1f9296bdf6d++;
  }

  if(isDefined(params.cacheinstance)) {
    dlog_recordevent("dlog_event_ob_human_faction_squad_get_stronghold_key", ["key_cache_location_x", params.cacheinstance.origin[0], "key_cache_location_y", params.cacheinstance.origin[0], "key_cache_location_z", params.cacheinstance.origin[0], "stronghold_name", params.stronghold_name]);
  }
}

function function_ec2bde103c031643(params) {
  if(isPlayer(self)) {
    self.pers["telemetry"].var_f8468861cd4d23b8++;
  }

  if(isDefined(params.cacheinstance)) {
    dlog_recordevent("dlog_event_ob_human_faction_squad_damage_warlord", ["warlord_name", params.warlord_name]);
  }
}

function function_6053bf74eb640575(params) {
  if(isPlayer(self)) {
    self.pers["telemetry"].var_e978f8118191fe6a++;
  }

  if(isDefined(params)) {
    dlog_recordevent("dlog_event_ob_human_faction_warlord_kill", ["warlord_name", params.warlord_name]);
    dlog_recordevent("dlog_event_ob_human_faction_warlord_death_means", ["warlord_means", params.var_2380c465797d16b, "warlord_name", params.warlord_name]);
    timedifference = params.var_699a5f72457db4b2 - params.var_5f0360fc5b1bf60d;
    dlog_recordevent("dlog_event_ob_human_faction_time_to_death", ["warlord_name", params.warlord_name, "stronghold_open_time", params.var_5f0360fc5b1bf60d, "warlord_death_time", params.var_699a5f72457db4b2, "time_difference", timedifference]);
  }
}

function function_fb1cea4931f5d970(player, points, xp) {
  player dlog_recordplayerevent("dlog_event_ob_player_activity_award", ["activity_instance", self.varianttag, "power_tier_xp", points, "base_rank_xp", xp]);
}

function function_83b221bbc39fca8(player, index) {
  var_380798684b2af534 = level.var_a964e9285c1f8206[index];
  var_3aab9f12f9af0b47 = var_380798684b2af534.var_95187d00e551cc6;
  var_2add5bc8c21cc410 = namespace_299913de46d0a77::function_d4e03884b38da3d8(player);
  clientnum = player getplayerclientnum();
  function_1a4bcaf4087cf6f2(clientnum, var_2add5bc8c21cc410 ?? "" + var_380798684b2af534.var_e8e160f906eac2e8);
  player.var_b077deb7114b14f9 = gettime();
  is_using_vcon = player function_837cf56ce8e59b00();
  player dlog_recordplayerevent("dlog_event_ob_player_story_mission_begin", ["mission", var_3aab9f12f9af0b47 ?? "" + index, "session_squad_id", player.sessionsquadid, "is_using_vcon", is_using_vcon]);
}

function function_e543b14a44184994(player, index) {
  var_380798684b2af534 = level.var_a964e9285c1f8206[index];
  var_3aab9f12f9af0b47 = var_380798684b2af534.var_95187d00e551cc6;
  player dlog_recordplayerevent("dlog_event_ob_player_story_mission_completed", ["mission", var_3aab9f12f9af0b47 ?? "" + index, "participate_time", gettime() - (player.var_b077deb7114b14f9 ?? player.connecttime), "player_x", player.origin[0], "player_y", player.origin[1], "player_z", player.origin[2], "session_squad_id", player.sessionsquadid]);
}

function function_7f5716af327d3cf6(sparams) {
  if(isDefined(sparams.perkref)) {
    self.pers["telemetry"].var_6b27b0d42b7df764[self.pers["telemetry"].var_6b27b0d42b7df764.size] = sparams.perkref;
  }
}