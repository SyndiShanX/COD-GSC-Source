/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2aa4ba3c6860c9.gsc
********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_21f6168ac622f17e;
#using script_2399696a9d953451;
#using script_3baaedef64f29ab7;
#using script_4a3480d2e0833b9b;
#using script_4c1e16e1162d066f;
#using script_5fe72c07c7c7fc91;
#using script_636bd827a012af12;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_59d718ab43872b7e;

function private autoexec __init__system__() {
  system::register(#"hash_6c74db23a4e7e375", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_GEMINI_CABIN_INITIALMEMORY";
  activity_common::registeractivitytype("OB_GEMINI_CABIN_INITIALMEMORY", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_CABIN_INITIALMEMORY", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_CABIN_INITIALMEMORY", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_CABIN_INITIALMEMORY", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_GEMINI_CABIN_INITIALMEMORY");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_ed98234ea7f93524();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance function_2332c371194c4935();
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function player_joined_activity(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;

  foreach(player in player_list) {
    activity_instance thread function_b076604e359e2c03(player);
  }
}

function function_ed98234ea7f93524() {
  activity_instance = self;
  namespace_3e6626bdf8d0fbba::function_34a3d0cff5de2d7d();
  namespace_3e6626bdf8d0fbba::function_dfcbf5f9b3b2e6a0();
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_cabin_pickups_equipment_wilderness", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1, undefined, 0.5, 1);
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_cabin_pickups_weapon_wilderness", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1);

  if(!level.is_squad_size_small) {
    activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_cabin_pickups_equipment_wilderness_large", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1, undefined, 0.5, 1);
    activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_cabin_pickups_weapon_wilderness_large", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1);
  }

  activity_instance thread namespace_60d9b3cbf41663fe::function_b4dbb2fd9f18d56f();
  activity_instance thread namespace_60d9b3cbf41663fe::function_ec29754525c1de62();
}

function function_2332c371194c4935() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level.var_d53163b0ef2a4488 = 1;
  var_9e472a4bc3193fdb = getscriptablearray("mcz_initial_interact", #targetname)[0];
  var_9e472a4bc3193fdb setscriptablepartstate("base", "disabled");
  activity_instance function_64d4548f43edbd35(0);
  activity_instance childthread namespace_e4f4a2557fbf8285::function_5a4e8e2e85c844bc();
  activity_instance childthread function_a650589bbe2a2ba0();
  level utility::flag_wait("flag_cabin_initialmemory_memory_appear");
  level.var_d7bd10f7059628ad = activity_instance namespace_3e6626bdf8d0fbba::function_620d391188c1c4df("mcz_initial", "OB_GEMINI_CABIN_INITIALMEMORY_COMPLETE", 20, 2, undefined, 1, 1, "ring_quarter");
  level namespace_111eb8cee3707891::function_86ebf122bc776db5(1);
  level.var_e07082c4f4aa4a97 = namespace_111eb8cee3707891::function_47e86714392d46b4("cabin_center_struct", 2000, 1);
  level thread namespace_111eb8cee3707891::function_f94c18166de9f51d(level.var_e07082c4f4aa4a97.var_e57a27720b8d6564, undefined, 675, 30);
  var_5f907fe80049458a = level.exclusionzones[level.var_e07082c4f4aa4a97.var_e0dd4b03666cb7e8];
  var_5f907fe80049458a thread exclusion_zones::function_a1a887e23f767ba0((1350, 1350, 0), 30);
  activity_instance thread namespace_3e6626bdf8d0fbba::function_fe0b04783865b1e7(level.var_e07082c4f4aa4a97);
  a_structs = utility::getStructArray("gemini_p2_adz_safety_teleport", "targetname");

  foreach(player in level.players) {
    player thread namespace_3e6626bdf8d0fbba::function_7da3d7491a75f0a8(a_structs);
  }

  level utility::flag_wait("OB_GEMINI_MCZ_CHECKPOINT_INITIAL_START");
  activity_instance function_64d4548f43edbd35(1);
  activity_instance utility::flag_wait("OB_GEMINI_CABIN_INITIALMEMORY_COMPLETE");
}

function function_b076604e359e2c03(player) {
  activity_instance = self;

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {}

  activity_instance thread function_577f01f432ad8b39(player);
}

function function_64d4548f43edbd35(b_show) {
  activity_instance = self;
  var_275779d02f0f2a9f = function_92805cf2b0baa4ca(["light_fireplace_001", "light_fireplace_002"], #targetname);

  if(var_275779d02f0f2a9f.size <= 0) {
    iprintlnbold("<dev string:x24>");

    return;
  }

  foreach(var_ce63bd4b7c90196 in var_275779d02f0f2a9f) {
    if(b_show) {
      var_ce63bd4b7c90196 setlightintensity(1);
      continue;
    }

    var_ce63bd4b7c90196 setlightintensity(0);
  }
}

function private function_a650589bbe2a2ba0() {
  activity_instance = self;
  ob_story_mission_utils::function_689502f655e7322f("OB_GEMINI_CABIN_WILDERNESS_APPROACH");
  namespace_261e6593c1f614bf::function_759924b87215156b(1, 1, level.players);
  activity_instance.obj_id = namespace_3e6626bdf8d0fbba::function_70fecc661764c00a("s_barrage_mason_interact", undefined, 32, "targetname", "sat_ob_objectivemarker_storymissionmain");
  level utility::flag_wait("flag_cabin_initialmemory_memory_appear");
  ob_story_mission_utils::function_356faab252b1720a(activity_instance.obj_id);
  waitframe();
  ob_story_mission_utils::function_689502f655e7322f("OB_GEMINI_CABIN_INITIALMEMORY_INTERACT");
  namespace_261e6593c1f614bf::function_759924b87215156b(0, 1, level.players);
  var_9e472a4bc3193fdb = getscriptablearray("mcz_initial_interact", #targetname)[0];

  if(!var_9e472a4bc3193fdb) {
    return;
  }

  activity_instance.obj_id = namespace_3e6626bdf8d0fbba::function_7a621dc87829fa67(var_9e472a4bc3193fdb, 32);
  level utility::flag_wait("flag_cabin_initialmemory_activated");
  namespace_261e6593c1f614bf::function_759924b87215156b(1, 1, level.players);
  level utility::flag_wait("OB_GEMINI_MCZ_CHECKPOINT_INITIAL_START");
  ob_story_mission_utils::function_356faab252b1720a(activity_instance.obj_id);
  namespace_261e6593c1f614bf::function_759924b87215156b(0, 0, level.players);
  waitframe();
  var_9fbef9660c19a43c = % "hash_24217f6a5756791f";
  options = spawnStruct();
  options.step = 0;
  options.var_cf684f09b6c37c3a = 1;
  options.var_e866adf65a6cef87 = 100;
  options.var_e881b77a7f891d0a = ["OB_GEMINI_CABIN_INITIALMEMORY_COMPLETE"];
  activity_instance thread namespace_3e6626bdf8d0fbba::function_44166e34e7081b17([level.var_d7bd10f7059628ad], var_9fbef9660c19a43c, level.players, options);
}

function private function_577f01f432ad8b39(player) {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level utility::flag_wait("flag_cabin_initialmemory_activated");
  wait 5;
  player utility::callsharedfunc(#"hint", #"add_simple", "hint_defend_circles", &"sat_ob/hint_defend_circles", 10);
}