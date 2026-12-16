/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2fe36cef4a68513b.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2304453c69e996e2;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using scripts\mp\ob\systems\ob_music.gsc;
#using scripts\mp\common\equipment\at_mine.gsc;
#using script_3ab6e780a7cbd499;
#using script_507e5fcbce6623c2;
#using script_5a7f5653d552ce86;
#using script_5c67a8e3564266df;
#using script_5fc1b76d5342bc8c;
#using script_60cd1c57e94be8d7;
#using script_61b40095fd0502f0;
#using scripts\mp\ob\ob_soldier_util.gsc;
#using scripts\mp\ob\ob_interactions_util.gsc;
#using scripts\common\spatial_zone_container.gsc;
#using script_74840acabe6780a2;
#using script_78c71390bb3043df;
#using script_96d3ed6f46e10f4;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\data_tracker;
#using scripts\common\script;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\objidpoolmanager;

#namespace namespace_fd1d3a3e2eac3b2f;

function private autoexec __init__system__() {
  system::register(#"hash_40685ca32cc0fca0", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_SUPPLY_CHAIN", &function_e69fc33a1dfea849);
}

function function_e69fc33a1dfea849() {
  activity_common::function_944074f3079c1d4e("REV_OB_SUPPLY_CHAIN", 0, &function_3ebd756f6615ebe7);
  activity_common::function_944074f3079c1d4e("REV_OB_SUPPLY_CHAIN", 1, &function_34fc18999e0b7b7f);
  activity_common::function_944074f3079c1d4e("REV_OB_SUPPLY_CHAIN", 2, &function_ae1ce3cfb9e280b6);
  activity_common::function_944074f3079c1d4e("REV_OB_SUPPLY_CHAIN", 3, &function_b1066ed1d24d6de4);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_89e276c66baa38c6, "REV_OB_SUPPLY_CHAIN");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_1d332f6e4da69851, "REV_OB_SUPPLY_CHAIN");
  activity_common::function_2dd4f07fa5c3e911("PlayerAbandon", &function_3f84e2b00da23f5b, "REV_OB_SUPPLY_CHAIN");
  scriptable::scriptable_addusedcallbackbypart("supply_chain_computer_station_usable", &function_a5e5a8e5e605833);

  if(!isDefined(level._effect["supply_chain_cargo_destruction"])) {
    level._effect["supply_chain_cargo_destruction"] = loadfxasset("vfx_t10_levels_sp_sandbox_sbx_scud_intro_explo_03");
  }
}

function function_3ebd756f6615ebe7() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.location = activity_instance_common::function_776ee11e7acc64a5(self);
  self.difficulty_region = region_difficulty_manager::function_e95a73996d4d3229(self.location);
  namespace_b451b5202140ccde::function_3b7d5e996ba0c975(namespace_4a69edc3725e741::function_e55fda458ce2c4cc(self), self.playerparticipants);
  difficultyint = region_difficulty_manager::function_f9fbb630598afdc7(self.location).difficultyint;
  data_tracker::adddataint("region_difficulty_override", difficultyint);
  self.var_11169ae0af2b5d18 = utility::getStruct(self.varianttag, "script_noteworthy");
  var_62a2668a166ca2a2 = self.var_11169ae0af2b5d18 utility::get_linked_structs();
  self.var_d7547f8a080a1548 = [];

  foreach(struct in var_62a2668a166ca2a2) {
    self.var_d7547f8a080a1548[struct.script_noteworthy] = struct;
  }

  assert(isDefined(self.var_d7547f8a080a1548["<dev string:x24>"]) && isDefined(self.var_d7547f8a080a1548["<dev string:x37>"]) && isDefined(self.var_d7547f8a080a1548["<dev string:x50>"]) && isDefined(self.var_d7547f8a080a1548["<dev string:x61>"]), self.varianttag + "<dev string:x71>");
  level namespace_bb51c84aaaa8188f::function_96d2da3192b28f8f(self, self.var_11169ae0af2b5d18, [self]);
  self.traps = spawnStruct();
  self.traps.mines = [];
  self.var_5e9326419ff2265f = namespace_20068dc888f24d36::function_d12ca4c58fe5faf0();
  activity_instance_common::function_46135a69bddfec2c(self);
}

function function_34fc18999e0b7b7f() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  self.var_cd71ac5be94ac8fe = 1;
  var_d1045b0193da5e31 = getdvarint(@ "hash_dd5f25b513e21edc", 0);

  if(var_d1045b0193da5e31 > 0) {
    self.var_cd71ac5be94ac8fe = var_d1045b0193da5e31 + 1;
  }

  namespace_20068dc888f24d36::function_894ac80e038636c5("wcpvesupplychainbrief");
  function_723b3b8160e69334();
  function_8a69f715f24b6a10();
  function_a18f16006520c501();
  result = function_5c9f7b402271e33d();

  if(result == 1) {
    function_8be40c42fa370f61();
    return;
  }

  function_c6a252886c8fb921();
}

function function_ae1ce3cfb9e280b6(activity_succeeded) {
  function_93352491f2b7ff15();
}

function function_b1066ed1d24d6de4() {
  namespace_b5d6686c7416637::function_3604220db3a0a0cf(self.var_da9112fb5199f4a2);
  namespace_20068dc888f24d36::function_efed3b94b1f93a();
  namespace_20068dc888f24d36::function_1467dab20b2d22();

  foreach(mine in self.traps.mines) {
    if(isDefined(mine)) {
      mine thread at_mine::at_mine_destroy();
    }
  }

  if(isDefined(self.terminal)) {
    self.terminal freescriptable();
  }

  foreach(var_48f10adf3afedead in self.var_31026d7ca0ad6e7c) {
    var_48f10adf3afedead freescriptable();
  }

  namespace_7a6b22dc0342d0a6::function_776b6ee239e293bd();
  level spatial_zone_container::function_a16a7e6ae5875495(self, "music_awareness_zone");
  function_93352491f2b7ff15();
}

function function_89e276c66baa38c6(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
}

function function_1d332f6e4da69851(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
}

function private function_3f84e2b00da23f5b(var_8fb6571535ac1544) {
  namespace_20068dc888f24d36::function_894ac80e038636c5("wcpvesupplychainabandon", var_8fb6571535ac1544.playerlist);

  if(self.var_2a47db6ce749f4a9) {
    self notify(#"takeoff_at_once");
  }
}

function function_6d237992440699de(var_73f4f05f29c6770a) {
  if(var_73f4f05f29c6770a == "wcpvesupplychainsuccess_voss" || var_73f4f05f29c6770a == "wcpvesupplychainfail_voss") {
    return ["wcpvesupplychainclapback", "wcpvesupplychainlastword_voss"];
  }
}

function function_723b3b8160e69334() {
  if(self.var_cd71ac5be94ac8fe > 1) {
    return;
  }

  namespace_b451b5202140ccde::function_724ff866fa7fb742("REV_OB_SUPPLY_CHAIN");
  [var_39cde2081e544d6a] = self.var_d7547f8a080a1548["infiltrate_hideout"] utility::get_linked_structs();
  self.var_99b47cf515042728 = var_39cde2081e544d6a;
  function_7142fc2dbd374a64("Ambient_AI_Exclusion_Zone" + "_" + "infiltrate_hideout");
  var_7ac5ac9453c8bfaa = namespace_76de21d55cf80789::function_92b671064b0b1ce2(self.var_d7547f8a080a1548["infiltrate_hideout"].target, 1, 0, 1, 2);
  namespace_76de21d55cf80789::function_52d1342183200a8f(var_7ac5ac9453c8bfaa, &function_dc0276647f6b773b, {
    #var_854094cc06bc4662: var_39cde2081e544d6a.origin, #activityinstance: self
  });
  var_6e11ac31390a6fad = utility::drop_to_ground(var_39cde2081e544d6a.origin, 32, -1000);
  origin = namespace_20068dc888f24d36::function_fd8fc0e0d2300792(var_39cde2081e544d6a.origin);
  angles = namespace_20068dc888f24d36::function_fd8fc0e0d2300792(var_39cde2081e544d6a.angles);
  self.terminal = spawnscriptable("sat_ob_supply_chain_computer_station", origin, angles);
  self.terminal interaction::function_316e9b54139e4683(&function_ca23e17ef100653b);
  self.terminal.activity_instance = self;
  self.var_729afa2d8c5f3410 = getnoentvolumearray(var_39cde2081e544d6a.target, #targetname)[0];
  assert(self.var_729afa2d8c5f3410, "<dev string:xa6>" + self.varianttag + "<dev string:xbd>");

  if(self.var_729afa2d8c5f3410) {
    thread function_6eba4207fe74970d();
  }

  var_78c1e8905a4f4b67 = namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_supply_chain", 0, 1);
  objidpoolmanager::update_objective_position(var_78c1e8905a4f4b67, var_6e11ac31390a6fad + (0, 0, 50));
  objidpoolmanager::function_b525bee82d7796da(var_78c1e8905a4f4b67, &"sat_ob_activities/objective_terminal_supply_chain");
  self waittill(#"hash_83784f210afe107d");
  namespace_d7fa4530141146a5::function_501e44ea1cb9219d(var_78c1e8905a4f4b67);
  level spatial_zone_container::function_a16a7e6ae5875495(self, "music_awareness_zone");
  function_4f53155a9ea8f9e0("Ambient_AI_Exclusion_Zone" + "_" + "infiltrate_hideout");
  namespace_76de21d55cf80789::function_1010ba035d94f9f1(var_7ac5ac9453c8bfaa);
}

function function_a5e5a8e5e605833(instance, part, state, player, bautouse, usestring) {
  instance thread function_8d714f453793a10c(player);
}

function private function_8d714f453793a10c(player) {
  if(self.var_1674515c4a4c0655.size) {
    return;
  }

  self.activity_instance namespace_20068dc888f24d36::function_894ac80e038636c5("wcpvesupplychainterminal", [player]);
  var_fab006cdb4f6e516 = namespace_31d08dfe4cd950ba::function_c7b5806740384a61("earpiece_press_sat_ob", player, 5, self, 1, 1, 1, -1, "ClinkInteractions");

  if(!player || !self) {
    return;
  }

  if(var_fab006cdb4f6e516) {
    self.activity_instance namespace_20068dc888f24d36::function_894ac80e038636c5("wepvesupplychaintermsuc");
    self.activity_instance notify(#"hash_83784f210afe107d");
    utility::callsharedfunc(#"gametype", #"hash_6e7ad51030328c8e");
    self setscriptablepartstate(#"supply_chain_computer_station_usable", #"unusable");
  }
}

function function_ca23e17ef100653b(usable, player) {
  if(usable.var_1674515c4a4c0655.size) {
    if(arraycontains(usable.var_1674515c4a4c0655, player)) {
      return {
        #string: &"", #type: "HINT_NOICON"};
    } else {
      return {
        #string: &"sat_ob_activities/interaction_hacking_in_progress", #type: "HINT_NOBUTTON"};
    }

    return;
  }

  return {
    #string: &"sat_ob_activities/activity_supply_chain_terminal", #type: "HINT_NOICON"};
}

function private function_6eba4207fe74970d() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"hash_83784f210afe107d");

  while(true) {
    self.var_729afa2d8c5f3410 waittill(#"trigger", ent);

    if(!isPlayer(ent) || !arraycontains(self.playerparticipants, ent)) {
      continue;
    }

    namespace_b451b5202140ccde::function_33c02efd4a127b9e(1, self.playerparticipants);
    break;
  }
}

function function_8a69f715f24b6a10() {
  if(self.var_cd71ac5be94ac8fe > 2) {
    return;
  }

  namespace_b451b5202140ccde::function_33c02efd4a127b9e(2, self.playerparticipants);
  namespace_b451b5202140ccde::setprogress(0, 3, self.playerparticipants);
  var_a59c8b582531cb36 = self.var_d7547f8a080a1548["sabotage_charge_stations"] utility::get_linked_structs();
  var_edbfa01a396eb04c = [];

  foreach(struct in var_a59c8b582531cb36) {
    if(struct.script_noteworthy == "charge_station") {
      var_edbfa01a396eb04c[var_edbfa01a396eb04c.size] = struct;
      continue;
    }

    if(struct.script_noteworthy == "mine") {
      mine = namespace_b5d6686c7416637::function_9e645c16d9c070a7(struct.origin, undefined, self.var_5e9326419ff2265f, undefined, struct.angles, 1);

      if(getdvarint(@ "hash_d670f137f06e577f", 0)) {
        namespace_10644456bd81b45c::function_4d956586279ad989(mine);
      }

      self.traps.mines[self.traps.mines.size] = mine;
      continue;
    }

    if(struct.script_noteworthy == "sentry") {
      struct.var_39d44780b528c773 = 1;
      struct.var_b9ac62a4e325b4be = #"killstreak";
      namespace_20068dc888f24d36::function_dc1df167aa3886ac(struct, undefined, self.var_5e9326419ff2265f, 0, 1);
      continue;
    }

    assertmsg("<dev string:xe7>");
  }

  assert(var_edbfa01a396eb04c.size == 3, "<dev string:x10f>");
  thread function_dd4de73deebdb5c6();
  self.var_52a983c22f284851 = 0;
  self.var_31026d7ca0ad6e7c = [];
  self.var_20da2aff20ec5c5e = [];

  foreach(struct in var_edbfa01a396eb04c) {
    var_bd3dc139b2001bb2 = self.var_d7547f8a080a1548["sabotage_charge_stations"].target + "_" + struct.script_label;
    charge_station = function_9744e5b087b8d28b(struct);
    var_440eeacdcd2314c7 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_bd3dc139b2001bb2, 1, 0, 1, 2);
    namespace_76de21d55cf80789::function_52d1342183200a8f(var_440eeacdcd2314c7, &function_dc0276647f6b773b, {
      #var_b01d3606a5b05592: charge_station, #var_854094cc06bc4662: struct.origin, #activityinstance: self
    });
    charge_station.encounter = var_440eeacdcd2314c7;
    self.var_31026d7ca0ad6e7c[self.var_31026d7ca0ad6e7c.size] = charge_station;
    level spatial_zone_container::function_847140d2863dfbf8(self, "music_awareness_zone", struct.origin, 2500, 1);
  }

  while(self.var_52a983c22f284851 < self.var_31026d7ca0ad6e7c.size) {
    wait 0.2;
  }

  level spatial_zone_container::function_a16a7e6ae5875495(self, "music_awareness_zone");
  namespace_b451b5202140ccde::setprogress(0, 0, self.playerparticipants);
}

function function_dd4de73deebdb5c6() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(isDefined(self.varianttag)) {
    var_edd0cb6e9ee724e9 = "cover_" + self.varianttag;
    self.var_da9112fb5199f4a2 = namespace_b5d6686c7416637::function_a315cc5d1dee425a(var_edd0cb6e9ee724e9);
    waitframe();
    namespace_20068dc888f24d36::function_32cfd42b1e17145d(var_edd0cb6e9ee724e9);
  }
}

function function_9744e5b087b8d28b(spawn_struct) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  origin = namespace_20068dc888f24d36::function_fd8fc0e0d2300792(spawn_struct.origin);
  angles = namespace_20068dc888f24d36::function_fd8fc0e0d2300792(spawn_struct.angles);
  charge_station = spawnscriptable("sat_ob_destroy_supply_scriptable", origin, angles);
  charge_station.activity_instance = self;
  charge_station childthread function_3822dc195077011a();
  charge_station setscriptablepartstate(#"audio_loop", #"on");
  charge_station.script_label = spawn_struct.script_label;
  charge_station.objidnum = namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_supply_chain", 0, 1);
  objidpoolmanager::update_objective_position(charge_station.objidnum, charge_station.origin + (0, 0, 50));
  objidpoolmanager::function_b525bee82d7796da(charge_station.objidnum, &"sat_ob_activities/objective_charging_station");
  assert(isDefined(charge_station.script_label), "<dev string:x159>");
  function_7142fc2dbd374a64("Ambient_AI_Exclusion_Zone" + "_" + "sabotage_charge_stations" + "_" + charge_station.script_label);
  return charge_station;
}

function function_3822dc195077011a() {
  self waittill(#"bomb_planted", var_36ffb15abee4b430);
  thread namespace_5cee5ac23dd803c2::function_eef769dbcdf00aaf(30);
  wait 30;
  self.activity_instance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.objidnum);
  namespace_5cee5ac23dd803c2::function_ea52fec09fd4fa32();
  self.activity_instance.var_52a983c22f284851 += 1;

  if(self.activity_instance.var_52a983c22f284851 == 1) {
    self.activity_instance namespace_20068dc888f24d36::function_894ac80e038636c5("wcpvesupplychainsite1");
  } else if(self.activity_instance.var_52a983c22f284851 == 2) {
    self.activity_instance namespace_20068dc888f24d36::function_894ac80e038636c5("wcpvesupplychainsite2");
  } else {
    self.activity_instance namespace_20068dc888f24d36::function_894ac80e038636c5("wcpvesupplychainsite3");
  }

  self.activity_instance function_4f53155a9ea8f9e0("Ambient_AI_Exclusion_Zone" + "_" + "sabotage_charge_stations" + "_" + self.script_label);
  self.activity_instance namespace_b451b5202140ccde::setprogress(self.activity_instance.var_52a983c22f284851, undefined, self.activity_instance.playerparticipants);
  self.activity_instance namespace_76de21d55cf80789::function_1010ba035d94f9f1(self.encounter);
}

function function_a18f16006520c501() {
  if(self.var_cd71ac5be94ac8fe > 3) {
    return;
  }

  namespace_b451b5202140ccde::function_33c02efd4a127b9e(3, self.playerparticipants);
  [self.var_9572e421eb67f07b] = self.var_d7547f8a080a1548["intercept_convoy"] utility::get_linked_structs();
  var_1e30bca235274b80 = namespace_9085ae059032a84f::function_326a5e04c9b438f5("REV_OB_CONTRACT_PRECIOUS_CARGO");
  var_44b893d08d8b817d = undefined;

  foreach(def in var_1e30bca235274b80) {
    var_44b893d08d8b817d = namespace_9085ae059032a84f::function_9129cd8075c85c09(def);
  }

  self.var_c4ba58fd936d79f1 = utility::getStruct(self.var_d7547f8a080a1548["intercept_convoy"].target, "targetname");

  if(!isDefined(self.var_c4ba58fd936d79f1)) {
    iprintlnbold("<dev string:x1b2>");
    self.var_24bfbee1af3220e3 = getvehiclenode(self.var_d7547f8a080a1548["<dev string:x50>"].target, #targetname);
  }

  function_9df2513291e8edaf(var_44b893d08d8b817d);
  function_32e4645f7082b907();
}

function function_9df2513291e8edaf(var_c47cd6f0de74ae6) {
  self.var_a0646ea679e6a7ef = [];
  self.var_4f13b854ede001b3 = [];
  self.var_8dddd9255c93bd16 = [];
  namespace_7a6b22dc0342d0a6::function_f74d37856555967a(var_c47cd6f0de74ae6);

  iprintln("<dev string:x20a>" + self.varianttag);

  self.var_d5ed03421f78dd64 = 0;
  self.var_f904fd9fe7b07a23 = 0;
  self.var_4b022c263b60c3d2 = [];
  self.var_89beb560ea6582d0 = self.defaultspeed;
  namespace_fc551ddb42d30e0b::function_9cdbb19f45afeec3();
}

function function_32e4645f7082b907() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.numagents = 0;
  namespace_7a6b22dc0342d0a6::function_c0bbe0e9b39fcbe3(%"hash_57f6490ec6b67f13");
  thread namespace_7a6b22dc0342d0a6::function_4e6fda26f9b30aa2(self.playerparticipants[0], 1, "sat_ob_objectivemarker_supply_chain", 120);
  thread namespace_7a6b22dc0342d0a6::function_bad6a34103e1a7af();
  thread namespace_7a6b22dc0342d0a6::function_a682390f15e4bf1c();
  thread namespace_7a6b22dc0342d0a6::function_e2761ea797e3ee0d();

  if(getdvarint(@ "hash_3a2d4f17dd9ba711", 1)) {
    utility::delaythreadendon(5, ["activity_ended", "instance_destroyed"], &function_c540f4f71d6dcc79);
  }

  if(self.targetvehicle) {
    self.targetvehicle thread function_e8c15b23ed251ede();
    self.var_99b47cf515042728 = self.targetvehicle;
    level spatial_zone_container::function_847140d2863dfbf8(self, "music_awareness_zone", self.targetvehicle.origin, 2000, 1);
    thread function_adb2b3ed44a5d0a4(self.targetvehicle);
    self.targetvehicle utility::waittill_any("death", "reached_dynamic_path_end", "leavepath_unload", "reached_vtol_spawn_point");
    namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.targetvehicle.var_ebc1fba7906655b0);
    return;
  }

  assertmsg("<dev string:x22a>" + self.varianttag);
}

function private function_e8c15b23ed251ede() {
  self waittill(#"death");
  explosionpos = self.origin + (0, 0, 62) + anglesToForward(self.angles) * -84;

  if(!self.dontspawnhusk) {
    function_b6ecf3a37639ccb4(explosionpos);
  }
}

function private function_c540f4f71d6dcc79() {
  foreach(vehicle in self.var_a0646ea679e6a7ef) {
    if(!vehicle vehicle::is_husk()) {
      vehicle physics_registerforcollisioncallback();
    }

    vehicle thread namespace_fc551ddb42d30e0b::function_4b9cb0a28bb6273f();
    vehicle thread namespace_fc551ddb42d30e0b::function_9ce1eb1748c8b4fa();
  }

  utility::waittill_any("activity_ended", "instance_destroyed");

  if(self.var_a0646ea679e6a7ef) {
    foreach(vehicle in self.var_a0646ea679e6a7ef) {
      if(!vehicle vehicle::is_husk()) {
        vehicle notify(#"hash_1902fa36c8689f67");
        vehicle physics_unregisterforcollisioncallback();
      }
    }
  }
}

function function_8713f21ed2d268ee() {
  payload = self.payload;
  self waittill(#"death");

  if(payload) {
    if(self.dontspawnhusk) {
      payload delete();
      return;
    }

    explosionpos = payload.origin;
    payload delete();
    function_b6ecf3a37639ccb4(explosionpos);
  }
}

function function_b6ecf3a37639ccb4(origin) {
  explosioneffect = spawnfx(level._effect["supply_chain_cargo_destruction"], origin);
  triggerfx(explosioneffect);
  thread utility::play_sound_in_space("mp_dmz_cargo_destroyed", origin);
  explosioneffect thread utility::function_439f7faeb95d2028(10);
}

function function_ee5e94892bd146bd() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  wait 1;

  if(!isDefined(self.targetvehicle)) {
    return;
  }

  payload = namespace_10644456bd81b45c::function_3d53a3c4bd631ec3("script_model", self.targetvehicle.origin + (0, 0, 62) + anglesToForward(self.targetvehicle.angles) * -84);
  payload.angles = self.targetvehicle.angles;
  payload setModel("sat_decor_medical_crate_02");
  payload linkTo(self.targetvehicle);
  self.targetvehicle.payload = payload;
  self.targetvehicle thread function_8713f21ed2d268ee();
}

function function_adb2b3ed44a5d0a4(vehicle) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  vehicle endon(#"death");
  vehicle endon(#"reached_dynamic_path_end");
  vehicle endon(#"leavepath_unload");

  if(isDefined(self.var_9572e421eb67f07b)) {
    var_265f14d1f4367b5e = squared(self.var_9572e421eb67f07b.radius);

    while(distancesquared(vehicle.origin, self.var_9572e421eb67f07b.origin) > var_265f14d1f4367b5e) {
      wait 1;
    }
  }

  vehicle notify(#"reached_vtol_spawn_point");
}

function private function_99e7cf90c59368fe(currenthealth, maxhealth) {
  percentagecomplete = currenthealth / maxhealth * 100;
  var_4168e1b0a662402e = clamp(percentagecomplete, 0, 100);
  var_4168e1b0a662402e = int(var_4168e1b0a662402e);
  namespace_b451b5202140ccde::function_572260f3b30f1e52(1, var_4168e1b0a662402e, 100, self.playerparticipants);
}

function private function_163811d78ee0d513() {
  start_health = self.var_2a47db6ce749f4a9.starthealth;
  function_99e7cf90c59368fe(start_health, start_health);

  while(true) {
    msg = self.var_2a47db6ce749f4a9 utility::waittill_any_return("damage", "death", "explode", "crashing");
    function_99e7cf90c59368fe(self.var_2a47db6ce749f4a9.health, start_health);

    if(msg != "damage") {
      return;
    }
  }
}

function function_5c9f7b402271e33d() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_4579ef33ec3c1c98 = self.var_d7547f8a080a1548["neutralize_vtol"] utility::get_linked_structs();
  var_6911acff3aa58355 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(self.var_d7547f8a080a1548["neutralize_vtol"].target, 1, 0, 1, 2);
  namespace_76de21d55cf80789::function_52d1342183200a8f(var_6911acff3aa58355, &function_dc0276647f6b773b, {
    #activityinstance: self
  });

  foreach(struct in var_4579ef33ec3c1c98) {
    if(struct.script_noteworthy == "vtol_landing_path") {
      self.var_21a3dcb3ef607a81 = struct;
      continue;
    }

    if(struct.script_noteworthy == "vtol_takeoff_path") {
      self.var_8b14b26330a89c8c = struct;
      continue;
    }

    if(struct.script_noteworthy == "mine") {
      mine = namespace_b5d6686c7416637::function_9e645c16d9c070a7(struct.origin, undefined, self.var_5e9326419ff2265f, undefined, struct.angles, 1);
      namespace_10644456bd81b45c::function_4d956586279ad989(mine);
      self.traps.mines[self.traps.mines.size] = mine;
      continue;
    }

    if(struct.script_noteworthy == "sentry") {
      struct.var_39d44780b528c773 = 1;
      struct.var_b9ac62a4e325b4be = #"killstreak";
      namespace_20068dc888f24d36::function_dc1df167aa3886ac(struct, undefined, self.var_5e9326419ff2265f, 0, 1);
      continue;
    }

    assertmsg("<dev string:x252>");
  }

  function_7142fc2dbd374a64("Ambient_AI_Exclusion_Zone" + "_" + "neutralize_vtol");
  thread function_1d076574d9a42ad5(self.var_21a3dcb3ef607a81);
  wait 1;
  namespace_20068dc888f24d36::function_894ac80e038636c5("wcpvesupplychainconvoy");
  namespace_b451b5202140ccde::function_33c02efd4a127b9e(4, self.playerparticipants);

  if(isDefined(self.var_2a47db6ce749f4a9)) {
    childthread function_163811d78ee0d513();
    self.var_18f997e5b118f1cf = namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_supply_chain", 0, 1);
    objidpoolmanager::update_objective_onentity(self.var_18f997e5b118f1cf, self.var_2a47db6ce749f4a9);
    objidpoolmanager::update_objective_setzoffset(self.var_18f997e5b118f1cf, 120);
    objidpoolmanager::function_b525bee82d7796da(self.var_18f997e5b118f1cf, &"sat_ob_activities/objective_guild_vtol");
    self.var_99b47cf515042728 = self.var_2a47db6ce749f4a9;
    var_c7dfead81d6aae52 = utility::waittill_any_ents_return_no_endon_death(self.var_2a47db6ce749f4a9, "explode", self, "heli_escaped");
    function_4f53155a9ea8f9e0("Ambient_AI_Exclusion_Zone" + "_" + "neutralize_vtol");

    if(var_c7dfead81d6aae52 == "explode") {
      return 1;
    } else {
      return 0;
    }

    return;
  }

  level spatial_zone_container::function_a16a7e6ae5875495(self, "music_awareness_zone");
  script::demoforcesre("SUPPLY_CHAIN ERROR, VTOL SPAWN FAILED! Location:" + self.varianttag);
  return 1;
}

function function_1d076574d9a42ad5(var_2699e457a6e04c37) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  namespace_ce85cc21d0b1c0d8::function_fb53b392296c145c();
  self.var_27472d560718a142 = 1;
  self.var_b9c46960e2711e67 = 4000000;
  self.var_75490d36516029ee = 30;
  self.var_18910046ae5f697 = var_2699e457a6e04c37;
  self.var_2a47db6ce749f4a9 = undefined;
  self.var_5b3a4570324587cd = undefined;
  self.var_f783b83a4994c799 = undefined;
  self.var_60b447a299da4eca = undefined;
  self.var_223e3733b267b175 = [];
  self.var_98a4a9cc1110cb97 = [];
  self.start_location = var_2699e457a6e04c37;
  namespace_ce85cc21d0b1c0d8::function_b87502f500f8c6e1(undefined, undefined, 1);
  self.var_2a47db6ce749f4a9.starthealth = self.var_2a47db6ce749f4a9.health;
  thread function_f451f6fa4bb79c26();
}

function function_f451f6fa4bb79c26() {
  activity_instance_common::function_c3911b0306ab7c81(self, "Active", "Cleanup");
  thread function_392c728b2cdf88db();
  var_c4832567842b95eb = function_a9c0480cf265a8a1();

  if(var_c4832567842b95eb) {
    function_58454e0bcf3df1a9();
  }

  if(self.var_2a47db6ce749f4a9 && isalive(self.var_2a47db6ce749f4a9)) {
    self.var_2a47db6ce749f4a9 waittill(#"death");
  }

  activity_instance_common::function_32302285cf865c56(self, "Active", "Cleanup");
}

function function_58454e0bcf3df1a9() {
  self.var_2a47db6ce749f4a9 endon(#"death");
  self.start_location = self.var_8b14b26330a89c8c;
  message = utility::waittill_any_return("combat", "takeoff_at_once");

  if(message != "takeoff_at_once") {
    utility::waittill_any_timeout(self.var_75490d36516029ee, "takeoff_at_once");
    namespace_20068dc888f24d36::function_894ac80e038636c5("wcavtolwarning");
    namespace_ce85cc21d0b1c0d8::function_95401236ea7e4f70();
    wait 10;
  }

  namespace_ce85cc21d0b1c0d8::function_e016f8e40b55e835();
}

function function_a9c0480cf265a8a1() {
  self.var_2a47db6ce749f4a9 endon(#"death");
  self.var_2a47db6ce749f4a9.speed = level.var_4211d1e162e82fb2;
  var_bc5f9f01158ea6f7 = utility::getStruct(self.start_location.target, "targetname");
  thread function_ba263dfc5e64c098();
  self.var_2a47db6ce749f4a9 namespace_28acf6540b1bc740::function_5960ece031d4d1de(var_bc5f9f01158ea6f7, 0);

  if(self.var_8105cc6d8921bb5a) {
    return false;
  }

  self.var_2a47db6ce749f4a9.var_6d87b261bc3cb6d9 = 1;
  self.var_2a47db6ce749f4a9 namespace_28acf6540b1bc740::function_b92f0b19a435f196(self.var_2a47db6ce749f4a9.next_target);

  if(self.var_8105cc6d8921bb5a) {
    return false;
  }

  self notify(#"hash_eab800e9b8ab91f9");
  self.var_2a47db6ce749f4a9.var_6d87b261bc3cb6d9 = 0;
  return true;
}

function function_392c728b2cdf88db() {
  self.var_2a47db6ce749f4a9 endon(#"death");
  self endon(#"hash_eab800e9b8ab91f9");
  self waittill(#"takeoff_at_once");
  self.var_8105cc6d8921bb5a = 1;
  namespace_20068dc888f24d36::function_894ac80e038636c5("wcavtolwarning");
  self.start_location = self.var_8b14b26330a89c8c;
  namespace_ce85cc21d0b1c0d8::function_e016f8e40b55e835();
}

function function_ba263dfc5e64c098() {
  self.var_2a47db6ce749f4a9 endon(#"death");
  var_a817bdcdf488eda8 = self.var_8b14b26330a89c8c.origin;
  var_31ca9453c209d706 = 0;

  while(!self.var_8105cc6d8921bb5a) {
    if(var_31ca9453c209d706 == 0) {
      var_86f5b5248226c16b = distance2dsquared(self.var_2a47db6ce749f4a9.origin, var_a817bdcdf488eda8);

      if(var_86f5b5248226c16b <= 6250000) {
        self.var_2a47db6ce749f4a9 setscriptablepartstate("engine", "on_main", 0);
        self.var_2a47db6ce749f4a9 setscriptablepartstate("flaps", "on", 1);
        var_31ca9453c209d706++;
      }
    } else if(var_31ca9453c209d706 == 1) {
      if(abs(var_a817bdcdf488eda8[2] - self.var_2a47db6ce749f4a9.origin[2]) <= 1200) {
        self.var_2a47db6ce749f4a9 setscriptablepartstate("landing_gear", "down", 1);
        var_31ca9453c209d706++;
      }
    } else {
      self waittill(#"hash_eab800e9b8ab91f9");
      wait 1;
      self.var_2a47db6ce749f4a9 setscriptablepartstate("engine", "off", 0);
      self.var_2a47db6ce749f4a9 setrotorsactive(0);
      self.var_2a47db6ce749f4a9 setscriptablepartstate("flaps", "off", 1);
      wait 5;
      break;
    }

    wait 0.2;
  }
}

function function_8be40c42fa370f61() {
  namespace_20068dc888f24d36::function_894ac80e038636c5("wcpvesupplychainsuccess");
  activity_instance_common::endactivity(self, 1);
}

function function_c6a252886c8fb921() {
  namespace_20068dc888f24d36::function_894ac80e038636c5("wcpvesupplychainfail");
  activity_instance_common::endactivity(self, 0);
}

function function_dc0276647f6b773b(requestid, userdata, agent, data) {
  agent endon(#"death");
  activity_instance = userdata.activityinstance;
  var_4f8de5edeb340849 = userdata.var_b01d3606a5b05592;

  if(agent.subclass == "dawg") {
    namespace_20068dc888f24d36::function_e71ebb740229bec2(agent);

    if(userdata.var_854094cc06bc4662) {
      agent dawg::function_be8f466b087210a0(userdata.var_854094cc06bc4662);
    } else {
      agent dawg::function_be8f466b087210a0(agent.origin);
    }
  }

  if(data.waveindex == 0 && isDefined(var_4f8de5edeb340849) && !var_4f8de5edeb340849.var_1c3e67311b5a2cb7) {
    if(data.spawnfilter == #"guild_bot_charging_pad" || data.spawnfilter == #"hash_68062e0e1e375253" || data.spawnfilter == #"dawg_charging_pad") {
      activity_instance thread namespace_5cee5ac23dd803c2::function_8e231efbddecc102(agent);
      activity_instance thread namespace_5cee5ac23dd803c2::function_1815c73148aa764d(agent, var_4f8de5edeb340849);
    }
  }
}

function function_93352491f2b7ff15() {
  if(!isDefined(self.var_8d655d3458bacaba)) {
    return;
  }

  foreach(zone in self.var_8d655d3458bacaba) {
    function_71799ce2c69ce5a9(zone, 10);
  }

  self.var_8d655d3458bacaba = undefined;
}

function function_7142fc2dbd374a64(name) {
  if(!isDefined(self.var_8d655d3458bacaba)) {
    self.var_8d655d3458bacaba = [];
  }

  var_fbb881170c887fa5 = spatial_zone_container::function_f7fc3e6c249a8256(self, name);

  if(!isDefined(var_fbb881170c887fa5[0])) {
    println("<dev string:x27a>" + name + "<dev string:x283>");
    return;
  }

  function_1c4c7ef874191be2(name, var_fbb881170c887fa5[0].origin, var_fbb881170c887fa5[0].radius, 0);
  self.var_8d655d3458bacaba[self.var_8d655d3458bacaba.size] = name;
}

function function_4f53155a9ea8f9e0(name) {
  if(arraycontains(self.var_8d655d3458bacaba, name)) {
    function_71799ce2c69ce5a9(name, 10);
    self.var_8d655d3458bacaba = arrayremove(self.var_8d655d3458bacaba, name);
  }
}