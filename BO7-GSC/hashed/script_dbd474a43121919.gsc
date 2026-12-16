/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_dbd474a43121919.gsc
*********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_21f6168ac622f17e;
#using script_2399696a9d953451;
#using script_3baaedef64f29ab7;
#using script_4a3480d2e0833b9b;
#using script_4c1e16e1162d066f;
#using script_5fc1b76d5342bc8c;
#using script_5fe72c07c7c7fc91;
#using script_636bd827a012af12;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_1185e9e39181c7d8;

function private autoexec __init__system__() {
  system::register(#"hash_eb5ca2d9c5a01c65", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_GEMINI_CABIN_MEMORYCAPTURE";
  activity_common::registeractivitytype("OB_GEMINI_CABIN_MEMORYCAPTURE", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_CABIN_MEMORYCAPTURE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_CABIN_MEMORYCAPTURE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_CABIN_MEMORYCAPTURE", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_GEMINI_CABIN_MEMORYCAPTURE");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_6f2575ebffa74dc0();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance function_742f2363c0c951d9();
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
    activity_instance thread function_1eef6db70539e5b7(player);
  }
}

function function_4455d07f6ba2dde() {}

function function_6f2575ebffa74dc0() {
  activity_instance = self;
  activity_instance thread namespace_60d9b3cbf41663fe::function_b4dbb2fd9f18d56f();
  activity_instance thread namespace_60d9b3cbf41663fe::function_21c9e40d5c20c5da();
  namespace_3e6626bdf8d0fbba::function_34a3d0cff5de2d7d();
  namespace_3e6626bdf8d0fbba::function_dfcbf5f9b3b2e6a0();
  level namespace_111eb8cee3707891::function_86ebf122bc776db5(1);
  level.var_e07082c4f4aa4a97 = namespace_111eb8cee3707891::function_47e86714392d46b4("cabin_center_struct", 2450, 1);
  activity_instance thread namespace_3e6626bdf8d0fbba::function_fe0b04783865b1e7(level.var_e07082c4f4aa4a97);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_cabin_pickups_equipment_wilderness", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1, undefined, 0.5, 1);
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_cabin_pickups_weapon_wilderness", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1);

  if(!level.is_squad_size_small) {
    activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_cabin_pickups_equipment_wilderness_large", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1, undefined, 0.5, 1);
    activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_cabin_pickups_weapon_wilderness_large", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1);
  }

  a_structs = utility::getStructArray("gemini_p2_adz_safety_teleport", "targetname");

  foreach(player in level.players) {
    player thread namespace_3e6626bdf8d0fbba::function_7da3d7491a75f0a8(a_structs);
  }
}

function function_742f2363c0c951d9() {
  activity_instance = self;
  level.activity_instance = activity_instance;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");

  if(isDefined(level.var_d7bd10f7059628ad)) {
    level.var_d7bd10f7059628ad = undefined;
  }

  level.var_d53163b0ef2a4488 = 1;
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_cabin_pickups_equipment_initialmcz", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1, undefined, 0.5, 1);
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_cabin_pickups_weapon_initialmcz", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1, undefined, 0.5, 1);

  if(!level.is_squad_size_small) {
    activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_cabin_pickups_equipment_initialmcz_large", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1, undefined, 0.5, 1);
    activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_cabin_pickups_weapon_initialmcz_large", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1, undefined, 0.5, 1);
  }

  activity_instance childthread namespace_e4f4a2557fbf8285::function_5bb64bf965c57cc8();
  activity_instance namespace_b451b5202140ccde::function_bb923ce693c606f9(%"hash_24217f6a5756791f", level.players);
  activity_instance namespace_261e6593c1f614bf::function_759924b87215156b(1, 1, level.players);
  activity_instance namespace_261e6593c1f614bf::function_d84701041f6f95c2(1, 100, 100, level.players);
  level utility::flag_wait("flag_cabin_memorycapture_memories_appear");
  level thread namespace_111eb8cee3707891::function_f94c18166de9f51d(level.var_e07082c4f4aa4a97.var_e57a27720b8d6564, undefined, 2450, 10);
  var_5f907fe80049458a = level.exclusionzones[level.var_e07082c4f4aa4a97.var_e0dd4b03666cb7e8];
  var_5f907fe80049458a thread exclusion_zones::function_a1a887e23f767ba0((4900, 4900, 0), 10);
  activity_instance thread function_5fb81ce79a5788c2();
  level.var_34656df8ca05fc73 = activity_instance namespace_3e6626bdf8d0fbba::function_620d391188c1c4df("mcz_woods", "OB_GEMINI_CABIN_MEMORYCAPTURE_COMPLETE", undefined, undefined, 0, undefined, undefined, "ring_dock", 2);
  level.var_72db4c7435f864e9 = activity_instance namespace_3e6626bdf8d0fbba::function_620d391188c1c4df("mcz_basement", "OB_GEMINI_CABIN_MEMORYCAPTURE_COMPLETE", undefined, undefined, 0, undefined, undefined, "ring_standard", 1);
  level.var_c126d17aaaff6464 = activity_instance namespace_3e6626bdf8d0fbba::function_620d391188c1c4df("mcz_cliffs", "OB_GEMINI_CABIN_MEMORYCAPTURE_COMPLETE", undefined, undefined, 0, undefined, undefined, "ring_large", 3);
  activity_instance thread namespace_3e6626bdf8d0fbba::function_a9376b156b863dd4("trig_cabin_basement_vermin_vent", "OB_GEMINI_CABIN_MEMORYCAPTURE_COMPLETE");
  activity_instance childthread function_d2f035a4f66f99fc();
  activity_instance utility::flag_wait("OB_GEMINI_CABIN_MEMORYCAPTURE_COMPLETE");
  var_399a0f97e8cb8e0b = utility::getStruct("cabin_center_struct", "targetname");
  activity_instance thread namespace_3e6626bdf8d0fbba::function_b95c324c7b2d9f63(var_399a0f97e8cb8e0b.origin, 8000, 0.1);
}

function function_1eef6db70539e5b7(player) {
  activity_instance = self;

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {}
}

function function_b41c23892d9c5d7e() {}

function function_5fb81ce79a5788c2() {
  activity_instance = self;
  activity_instance.var_ef530193c27d0ea8 = [];
  activity_instance.var_68982e4ddedd7153 = ai_spawn_director::function_80502e55e6a8229a("mcz_wide_floodfill");
  function_ef57f478f96b050c(activity_instance.var_68982e4ddedd7153, 1);
  ai_spawn_director::function_71b3c575c1426546(activity_instance.var_68982e4ddedd7153, &function_bab57c63461b7800, activity_instance);
  ai_spawn_director::function_c99d360d62c49a9c(activity_instance.var_68982e4ddedd7153, &function_6f70b8b329f5d227, activity_instance);
  ai_spawn_director::function_53289c032f506bb1(activity_instance.var_68982e4ddedd7153, &function_7214306eaf8dcbdc, activity_instance);

  if(level.is_squad_size_small) {
    activity_instance.var_881c17c854c8f86c = 1;
  } else {
    activity_instance.var_881c17c854c8f86c = 2;
  }

  activity_instance childthread function_5828bbe529bf1c3b();
  activity_instance childthread function_41bc15b5319670ea();

  while(!utility::flag("OB_GEMINI_CABIN_MEMORYCAPTURE_COMPLETE")) {
    function_bbd192652d1a9e18(activity_instance.var_68982e4ddedd7153, activity_instance.var_881c17c854c8f86c);
    activity_instance waittill(#"hash_ec100d0d4d35130e");
    activity_instance.var_881c17c854c8f86c++;
  }
}

function private function_6f70b8b329f5d227(requestid, userdata) {
  if(userdata.var_6f70b8b329f5d227) {
    return 1;
  }

  return 0;
}

function private function_7214306eaf8dcbdc(requestid, userdata) {
  if(utility::flag("OB_GEMINI_CABIN_MEMORYCAPTURE_COMPLETE")) {
    return 1;
  }

  return 0;
}

function private function_bab57c63461b7800(requestid, userdata, agent, data) {
  agent endon(#"death");
  userdata.var_6f70b8b329f5d227 = 0;
  var_399a0f97e8cb8e0b = utility::getStruct("cabin_center_struct", "targetname");
  agent function_fa32376aaa88a7a2(var_399a0f97e8cb8e0b.origin, 5280);
  agent namespace_3e6626bdf8d0fbba::ai_nerf();
  userdata.var_ef530193c27d0ea8[userdata.var_ef530193c27d0ea8.size] = agent;
}

function private function_5828bbe529bf1c3b() {
  activity_instance = self;
  activity_instance endon(#"OB_GEMINI_CABIN_MEMORYCAPTURE_COMPLETE");
  var_de55b6cbfa36bda1 = 20;

  while(!utility::flag("OB_GEMINI_CABIN_MEMORYCAPTURE_COMPLETE")) {
    activity_instance.var_ef530193c27d0ea8 = utility::array_removedead_or_dying(activity_instance.var_ef530193c27d0ea8);

    if(activity_instance.var_45c517f01a6fa02e || activity_instance.var_ef530193c27d0ea8.size == activity_instance.var_881c17c854c8f86c) {
      activity_instance.var_6f70b8b329f5d227 = 0;
    } else {
      activity_instance.var_6f70b8b329f5d227 = 1;
    }

    wait var_de55b6cbfa36bda1;
  }
}

function function_41bc15b5319670ea() {
  activity_instance = self;
  activity_instance endon(#"OB_GEMINI_CABIN_MEMORYCAPTURE_COMPLETE");

  while(!utility::flag("OB_GEMINI_CABIN_MEMORYCAPTURE_COMPLETE")) {
    msg = activity_instance utility::waittill_notify_or_timeout_return("capture_zone_checkpoint_reached", 30);

    if(msg == "capture_zone_checkpoint_reached") {
      activity_instance.var_45c517f01a6fa02e = 1;
    } else {
      activity_instance.var_45c517f01a6fa02e = 0;
    }

    wait 1;
  }
}

function function_d17e65506d4163c9() {}

function private function_d2f035a4f66f99fc() {
  activity_instance = self;
  var_1ff36b0d1133bbc7 = utility::getStruct("mcz_woods", "targetname");
  var_1fc83513a0a14d98 = utility::getStruct("mcz_cliffs", "targetname");
  var_8ede66909da5d282 = utility::getStruct("mcz_basement", "targetname");
  var_784ebb9258ea25 = getscriptablearray("mcz_cliffs_interact", #targetname)[0];
  var_fbd4b1eb648428e0 = getscriptablearray("mcz_woods_interact", #targetname)[0];
  var_cb015663c4fa8607 = getscriptablearray("mcz_basement_interact", #targetname)[0];
  activity_instance childthread function_386a08358d790754(var_1ff36b0d1133bbc7, var_fbd4b1eb648428e0, "OB_GEMINI_MCZ_CHECKPOINT_WOODS_START");
  activity_instance childthread function_386a08358d790754(var_1fc83513a0a14d98, var_784ebb9258ea25, "OB_GEMINI_MCZ_CHECKPOINT_CLIFFS_START");
  activity_instance childthread function_386a08358d790754(var_8ede66909da5d282, var_cb015663c4fa8607, "OB_GEMINI_MCZ_CHECKPOINT_BASEMENT_START");
  activity_instance childthread function_4c5131498cb1bbd5();
  var_9fbef9660c19a43c = % "hash_59fff7468f58b9e6";
  options = spawnStruct();
  options.step = 0;
  options.var_cf684f09b6c37c3a = 3;
  options.var_e866adf65a6cef87 = 100;
  options.var_e881b77a7f891d0a = ["OB_GEMINI_MCZ_CHECKPOINT_BASEMENT_COMPLETE", "OB_GEMINI_MCZ_CHECKPOINT_WOODS_COMPLETE", "OB_GEMINI_MCZ_CHECKPOINT_CLIFFS_COMPLETE"];
  var_47be020e8b491307 = [level.var_72db4c7435f864e9, level.var_34656df8ca05fc73, level.var_c126d17aaaff6464];
  activity_instance thread namespace_3e6626bdf8d0fbba::function_44166e34e7081b17(var_47be020e8b491307, var_9fbef9660c19a43c, level.players, options, "OB_GEMINI_CABIN_MEMORYCAPTURE_COMPLETE");
}

function private function_386a08358d790754(var_d83e0b993c2a332a, var_9e472a4bc3193fdb, var_25f402cd3aa64c2e) {
  activity_instance = self;

  if(!var_d83e0b993c2a332a || !var_9e472a4bc3193fdb || !var_25f402cd3aa64c2e || var_d83e0b993c2a332a.complete) {
    return;
  }

  var_8acf37bb8e644fd0 = ob_story_mission_utils::function_ab06e28322870f4(var_d83e0b993c2a332a.origin, 550);
  function_5ae5649ceb802a7a(var_d83e0b993c2a332a);
  ob_story_mission_utils::function_352aa3aab98a0618(var_8acf37bb8e644fd0);
  obj_id = namespace_3e6626bdf8d0fbba::function_7a621dc87829fa67(var_9e472a4bc3193fdb, 32);
  level utility::flag_wait(var_25f402cd3aa64c2e);
  ob_story_mission_utils::function_356faab252b1720a(obj_id);
}

function private function_5ae5649ceb802a7a(var_d83e0b993c2a332a) {
  activity_instance = self;

  if(var_d83e0b993c2a332a.targetname != "mcz_basement") {
    activity_instance endon(#"hash_5968acee2850a4fb");
  }

  if(var_d83e0b993c2a332a.targetname == "mcz_basement") {
    var_7f71f1b3869ea2e2 = getEnt("mcz_basement_trigger", #targetname);

    if(var_7f71f1b3869ea2e2) {
      var_7f71f1b3869ea2e2 waittill(#"trigger", player);
      activity_instance notify(#"hash_8fce0749c03e4365", player);
      level utility::flag_set("flag_cabin_memorycapture_basement_found");
      return;
    }
  }

  while(true) {
    var_cd7f18d1b9492223 = function_6a293b884c444a20(level.players, var_d83e0b993c2a332a.origin, var_d83e0b993c2a332a.radius);

    if(var_cd7f18d1b9492223.size > 0) {
      activity_instance notify(#"hash_8fce0749c03e4365", var_cd7f18d1b9492223[0]);
      break;
    }

    waitframe();
  }
}

function private function_4c5131498cb1bbd5() {
  activity_instance = self;

  while(activity_instance.var_30371edbcd339720 <= 1) {
    waitframe();
  }

  activity_instance notify(#"hash_5968acee2850a4fb");
  wait 60;

  if(!utility::flag("flag_cabin_memorycapture_basement_found")) {
    activity_instance childthread namespace_e4f4a2557fbf8285::function_51732a1c6b668a11();
    structs = utility::getStructArray("cabin_basement_entrance", "targetname");

    if(!structs) {
      return;
    }

    activity_instance.var_2328f78fe5470846 = [];

    foreach(struct in structs) {
      obj_id = namespace_3e6626bdf8d0fbba::function_70fecc661764c00a(struct, undefined, undefined, undefined, undefined, "active");
      activity_instance.var_2328f78fe5470846[activity_instance.var_2328f78fe5470846.size] = obj_id;
    }

    utility::flag_wait("flag_cabin_memorycapture_basement_found");

    foreach(obj_id in activity_instance.var_2328f78fe5470846) {
      ob_story_mission_utils::function_356faab252b1720a(obj_id);
    }
  }
}