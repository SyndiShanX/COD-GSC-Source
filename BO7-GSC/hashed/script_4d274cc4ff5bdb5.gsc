/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4d274cc4ff5bdb5.gsc
*********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_21f6168ac622f17e;
#using script_260830c4068c44eb;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using scripts\common\ai\aitypes\shared\zombie\zombie_wander.gsc;
#using script_4f9ce8d249a99f4a;
#using script_5fc1b76d5342bc8c;
#using script_5fe72c07c7c7fc91;
#using script_636bd827a012af12;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\common\equipment\decoy_grenade.gsc;
#using script_d63697598f8e713;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\armor;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_82ef26b728b2fd29;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_3556b3b99366a3b", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_GEMINI_TUNNELS_PRISON";
  activity_common::registeractivitytype("OB_GEMINI_TUNNELS_PRISON", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_TUNNELS_PRISON", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_TUNNELS_PRISON", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_TUNNELS_PRISON", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_GEMINI_TUNNELS_PRISON");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_6ccae5321ba3547e();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance function_9c7357adc4f97da7();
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
    activity_instance thread function_40fce97638d79c65(player);
  }
}

function function_7b253d2a921e4cbd() {}

function function_6ccae5321ba3547e() {
  ob_story_mission_utils::function_6314f03dfe2adbc5();
  level thread namespace_3e6626bdf8d0fbba::function_f9055beb163c061a();
  level thread ob_story_mission_utils::function_c74ebb143a777f9a();
  level thread namespace_3e6626bdf8d0fbba::function_85abe3355f8a3cce();
  setomnvar("ui_hide_player_icons", 1);
}

function function_d071030e47c8fc54() {
  if(level utility::flag("flag_tunnels_prison_init")) {
    return;
  }

  level thread namespace_3e6626bdf8d0fbba::function_85abe3355f8a3cce();
  function_8172c74beae5912c();
  level thread namespace_3e6626bdf8d0fbba::function_2882012987ca932d();
  level utility::flag_set("flag_tunnels_prison_init");
}

function function_40fce97638d79c65(player) {
  activity_instance = self;
  player sethidenameplate(1);
  player thread function_5abcb33daadc2e59(activity_instance);

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    player thread namespace_3e6626bdf8d0fbba::function_22bc129d80ed2fc7(2);
    player thread namespace_3e6626bdf8d0fbba::function_96a0e2a80ed29132("flag_tunnels_pit_complete");
    wait 0.1;
    player armor::function_b359444c252374fc(0);
    player thread namespace_3e6626bdf8d0fbba::function_87124b79a77abfe2("flag_tunnels_prison_complete");
    player thread function_e4f46cd7e6fd5f6d();

    player thread function_4a30bf2095cfad52();
  }
}

function function_9c7357adc4f97da7() {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level thread function_d071030e47c8fc54();
  waitframe();

  activity_instance thread namespace_3e6626bdf8d0fbba::function_d6c199899ef5b468("<dev string:x24>", "<dev string:x3d>", "<dev string:x5a>");

  waitframe();
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_tunnels_prison_weapon", undefined, 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_tunnels_prison_equipment", undefined, 1);
  level thread function_cf5097243a97cde9("tunnels_prison_radio_hilo_office", "flag_tunnels_anteroom_doors_locked");
  level thread function_cf5097243a97cde9("tunnels_prison_radio_cellblock_office", "flag_tunnels_anteroom_doors_locked");
  level thread function_5b3bf3653946497f("tunnels_prison_shower_valve_cellblock", "flag_tunnels_anteroom_doors_locked");

  if(!isDefined(level.var_87039cca8c9b5715) || !isDefined(level.var_f5a8deca21f506fe)) {
    level.var_87039cca8c9b5715 = [];
    level.var_f5a8deca21f506fe = [];
  }

  activity_instance thread function_f47948610c3415cf("trig_tunnels_prison_yel_spawn", "yel");
  activity_instance thread function_f47948610c3415cf("trig_tunnels_prison_grn_spawn", "grn");
  waitframe();
  activity_instance thread function_562a4768f1e3a697();
  activity_instance childthread namespace_e4f4a2557fbf8285::function_44f91cd311bcd45e();
  activity_instance thread function_771375e4f6523cca();
  activity_instance thread function_e70824f60677942b();
  level thread function_e48beaf2f9486f1a();
  thread namespace_3e6626bdf8d0fbba::function_bad374b9f21345b("e_tunnels_prison_stairwell_office_gate", "flag_tunnels_prison_stairwell_office_gate_open", "flag_tunnels_prison_stairwell_office_gate_interact", "flag_tunnels_anteroom_doors_locked");
  level utility::flag_wait_any("flag_trig_tunnels_prison_monitors_grn", "flag_trig_tunnels_prison_monitors_yel");
  level utility::flag_set("flag_tunnels_prison_monitors");
  level namespace_3e6626bdf8d0fbba::function_401a0ddccdf00715("tunnels_prison_screen_bunkhouse_grn");
  activity_instance thread function_81c7523742e60858("enc_vol_tunnels_prison_hilo_zombie_grn", "zombie_low", "flag_trig_tunnels_prison_monitors_grn", "flag_tunnels_prison_cellblock_b_begin", "flag_trig_tunnels_prison_cellblock_b_midpoint_grn", "flag_tunnels_prison_cellblock_c_begin");
  waitframe();
  activity_instance thread function_81c7523742e60858("enc_vol_tunnels_prison_hilo_zombie_yel", "zombie_high", "flag_trig_tunnels_prison_monitors_yel", "flag_tunnels_prison_cellblock_b_begin", "flag_trig_tunnels_prison_cellblock_b_midpoint_yel", "flag_tunnels_prison_cellblock_c_begin");
  activity_instance thread function_72a58d3cf57fa0d4("scene_tunnels_prison_hilo_headbang_zmb", "flag_tunnels_prison_cellblock_a_complete");
  activity_instance thread namespace_3e6626bdf8d0fbba::function_b2e3b9ccdce5ec87("scene_tunnels_prison_hilo_zmb", undefined, undefined, undefined, "flag_tunnels_prison_cellblock_a_complete");
  activity_instance thread function_f3b17a55a6f2c8d4();
  activity_instance thread function_c7c2f582a308c1a();
  activity_instance thread function_c6dbb7f7f516badd();
  level utility::flag_wait("flag_tunnels_prison_cellblock_a_begin");
  activity_instance thread function_81c7523742e60858("enc_vol_tunnels_prison_cellblock_a_zombie_yel", "zombie_low", "flag_trig_tunnels_prison_cellblock_a_begin_yel", "flag_tunnels_prison_cellblock_c_midpoint", "flag_trig_tunnels_prison_cellblock_c_complete_yel", "flag_tunnels_prison_transition_begin");
  waitframe();
  activity_instance thread function_81c7523742e60858("enc_vol_tunnels_prison_cellblock_a_zombie_grn", "zombie_high", "flag_trig_tunnels_prison_cellblock_a_begin_grn", "flag_tunnels_prison_cellblock_c_midpoint", "flag_trig_tunnels_prison_cellblock_c_complete_grn", "flag_tunnels_prison_transition_begin");
  activity_instance thread namespace_3e6626bdf8d0fbba::function_bad374b9f21345b("e_tunnels_prison_cellblock_armory_gate", "flag_tunnels_prison_cellblock_armory_gate_open", "flag_tunnels_prison_cellblock_armory_gate_interact", "flag_tunnels_anteroom_doors_locked");
  activity_instance thread function_1c69072ac9eeed84();
  level utility::flag_wait("flag_tunnels_prison_cellblock_b_begin");
  activity_instance thread function_d60046f76eb96ef3();
  activity_instance thread function_81c7523742e60858("enc_vol_tunnels_prison_cellblock_b_zombie_yel", "zombie_low", "flag_trig_tunnels_prison_cellblock_b_begin_yel", "flag_tunnels_prison_transition_begin", "flag_trig_tunnels_prison_transition_midpoint_yel", "flag_tunnels_prison_transition_complete");
  waitframe();
  activity_instance thread function_81c7523742e60858("enc_vol_tunnels_prison_cellblock_b_zombie_grn", "zombie_high", "flag_trig_tunnels_prison_cellblock_b_begin_grn", "flag_tunnels_prison_transition_begin", "flag_trig_tunnels_prison_transition_midpoint_grn", "flag_tunnels_prison_transition_complete");
  activity_instance thread function_6e60e6f0f96fd65b();
  level utility::flag_wait("flag_tunnels_prison_cellblock_c_begin");
  activity_instance thread function_81c7523742e60858("enc_vol_tunnels_prison_cellblock_c_zombie_yel", "zombie_low", "flag_trig_tunnels_prison_cellblock_c_begin_yel", "flag_tunnels_prison_transition_midpoint", "flag_trig_tunnels_prison_transition_complete_yel", "flag_tunnels_anteroom_doors_locked");
  waitframe();
  activity_instance thread function_81c7523742e60858("enc_vol_tunnels_prison_cellblock_c_zombie_grn", "zombie_high", "flag_trig_tunnels_prison_cellblock_c_begin_grn", "flag_tunnels_prison_transition_midpoint", "flag_trig_tunnels_prison_transition_complete_grn", "flag_tunnels_anteroom_doors_locked");
  activity_instance thread function_cd9b5758610e2ebb();
  level utility::flag_wait("flag_tunnels_prison_transition_midpoint");
  activity_instance thread namespace_3e6626bdf8d0fbba::function_b04c2801b2760aff("s_tunnels_anteroom_mason_ghost_01", "flag_tunnels_anteroom_complete");
  level utility::flag_wait("flag_tunnels_prison_transition_complete");
  activity_instance thread function_d66dea4b9ec8cda9();
  level utility::flag_set("flag_tunnels_prison_complete");
  activity_instance namespace_3e6626bdf8d0fbba::function_97b700689f1e4cbd();
}

function function_70f1d65a8bdb0e0b() {}

function function_f3b17a55a6f2c8d4() {
  level endon(#"game_ended");
  activity_instance = self;
  var_704f37bf85217934 = utility::getStructArray("scene_tunnels_prison_hilo_zmb", "targetname");
  level utility::flag_wait("flag_tunnels_prison_hilo_complete");

  if(var_704f37bf85217934.size > 0) {
    foreach(s_scene in var_704f37bf85217934) {
      if(s_scene.script_scenescriptbundle == "sat_cin_ob_gemini_zombie_multi_eating_corpse" || s_scene.script_scenescriptbundle == "sat_cin_ob_gemini_zombie_banging_head_01") {
        activity_instance thread function_93518c50c38d68f7(s_scene);
        var_704f37bf85217934 = arrayremove(var_704f37bf85217934, s_scene);
      }
    }
  }

  level utility::flag_wait("flag_tunnels_prison_cellblock_a_begin");

  if(var_704f37bf85217934.size > 0) {
    foreach(s_scene in var_704f37bf85217934) {
      activity_instance thread function_93518c50c38d68f7(s_scene);
    }
  }
}

function private function_93518c50c38d68f7(s_scene) {
  level endon(#"game_ended");

  if(level.is_squad_size_small && level.players.size == 1) {
    s_scene notify(#"hash_aa02ab980add9ec4");
    return;
  }

  fov = cos(45);

  while(!utility::flag("flag_tunnels_anteroom_doors_locked")) {
    a_players = getplayersinradius(s_scene.origin, 512);

    if(a_players.size == 0) {
      var_c2216b35269f71e = namespace_3e6626bdf8d0fbba::within_fov_of_players(s_scene.origin, fov);

      if(!var_c2216b35269f71e) {
        break;
      }
    }

    wait 1;
  }

  s_scene notify(#"hash_aa02ab980add9ec4");
}

function function_c7c2f582a308c1a() {
  level endon(#"game_ended");
  activity_instance = self;
  level utility::flag_wait_any("flag_trig_tunnels_prison_hilo_begin_grn", "flag_trig_tunnels_prison_hilo_begin_yel");
  level utility::flag_set("flag_tunnels_prison_hilo_begin");
  level utility::flag_wait_any("flag_trig_tunnels_prison_hilo_midpoint_grn", "flag_trig_tunnels_prison_hilo_midpoint_yel");
  level utility::flag_set("flag_tunnels_prison_hilo_midpoint");
  level utility::flag_wait_any("flag_trig_tunnels_prison_hilo_complete_grn", "flag_trig_tunnels_prison_hilo_complete_yel");
  level utility::flag_set("flag_tunnels_prison_hilo_complete");
}

function function_c6dbb7f7f516badd() {
  level endon(#"game_ended");
  activity_instance = self;
  level utility::flag_wait_any("flag_trig_tunnels_prison_cellblock_a_begin_grn", "flag_trig_tunnels_prison_cellblock_a_begin_yel");
  level utility::flag_set("flag_tunnels_prison_cellblock_a_begin");
  level utility::flag_wait_any("flag_trig_tunnels_prison_cellblock_a_midpoint_grn", "flag_trig_tunnels_prison_cellblock_a_midpoint_yel");
  level utility::flag_set("flag_tunnels_prison_cellblock_a_midpoint");
  level utility::flag_wait_any("flag_trig_tunnels_prison_cellblock_a_complete_grn", "flag_trig_tunnels_prison_cellblock_a_complete_yel");
  level utility::flag_set("flag_tunnels_prison_cellblock_a_complete");
}

function function_1c69072ac9eeed84() {
  level endon(#"game_ended");
  activity_instance = self;
  level utility::flag_wait_any("flag_trig_tunnels_prison_cellblock_b_begin_grn", "flag_trig_tunnels_prison_cellblock_b_begin_yel");
  level utility::flag_set("flag_tunnels_prison_cellblock_b_begin");
  level utility::flag_wait_any("flag_trig_tunnels_prison_cellblock_b_midpoint_grn", "flag_trig_tunnels_prison_cellblock_b_midpoint_yel");
  level utility::flag_set("flag_tunnels_prison_cellblock_b_midpoint");
  level utility::flag_wait_any("flag_trig_tunnels_prison_cellblock_b_complete_grn", "flag_trig_tunnels_prison_cellblock_b_complete_yel");
  level utility::flag_set("flag_tunnels_prison_cellblock_b_complete");
}

function function_6e60e6f0f96fd65b() {
  level endon(#"game_ended");
  activity_instance = self;
  level utility::flag_wait_any("flag_trig_tunnels_prison_cellblock_c_begin_grn", "flag_trig_tunnels_prison_cellblock_c_begin_yel");
  level utility::flag_set("flag_tunnels_prison_cellblock_c_begin");
  level utility::flag_wait_any("flag_trig_tunnels_prison_cellblock_c_midpoint_grn", "flag_trig_tunnels_prison_cellblock_c_midpoint_yel");
  level utility::flag_set("flag_tunnels_prison_cellblock_c_midpoint");
  level utility::flag_wait_any("flag_trig_tunnels_prison_cellblock_c_complete_grn", "flag_trig_tunnels_prison_cellblock_c_complete_yel");
  level utility::flag_set("flag_tunnels_prison_cellblock_c_complete");
}

function function_cd9b5758610e2ebb() {
  level endon(#"game_ended");
  activity_instance = self;
  level utility::flag_wait_any("flag_trig_tunnels_prison_transition_begin_grn", "flag_trig_tunnels_prison_transition_begin_yel");
  level utility::flag_set("flag_tunnels_prison_transition_begin");
  level utility::flag_wait_any("flag_trig_tunnels_prison_transition_midpoint_grn", "flag_trig_tunnels_prison_transition_midpoint_yel");
  level utility::flag_set("flag_tunnels_prison_transition_midpoint");
  level utility::flag_wait_any("flag_trig_tunnels_prison_transition_complete_grn", "flag_trig_tunnels_prison_transition_complete_yel");
  level utility::flag_set("flag_tunnels_prison_transition_complete");
}

function function_f47948610c3415cf(trig_targetname, var_f4123474f7922401) {
  level endon(#"game_ended", #"flag_tunnels_prison_complete");
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");

  if(level utility::flag("flag_tunnels_prison_complete")) {
    return;
  }

  var_626cc4f7c4470e4e = getEntArray(trig_targetname, #targetname);
  var_e8a7038c985f5b9b = getnoentvolumearray(trig_targetname, #targetname);
  var_5cba3aa7cba1a93c = arraycombine(var_626cc4f7c4470e4e, var_e8a7038c985f5b9b);

  if(var_5cba3aa7cba1a93c.size == 0) {
    return;
  }

  var_f8178163be04ed2 = spawnStruct();
  trig = var_5cba3aa7cba1a93c[0];
  trig childthread namespace_3e6626bdf8d0fbba::function_86f26ea0ba29b10(var_f8178163be04ed2);

  while(true) {
    var_f8178163be04ed2 waittill(#"hash_c6eae80684a9ed2b", player);

    if(isDefined(player)) {
      if(!player utility::ent_flag_exist("flag_trig_tunnels_solitary_" + var_f4123474f7922401 + "_spawn")) {
        player utility::ent_flag_set("flag_trig_tunnels_solitary_" + var_f4123474f7922401 + "_spawn");
      }

      if(var_f4123474f7922401 == "yel") {
        level.var_87039cca8c9b5715 = arraycombineunique(level.var_87039cca8c9b5715, [player]);
      } else {
        level.var_f5a8deca21f506fe = arraycombineunique(level.var_f5a8deca21f506fe, [player]);
      }
    }

    waitframe();
  }
}

function function_72a58d3cf57fa0d4(struct_targetname, var_b60496d5b429ae0f) {
  level endon(#"game_ended");
  activity_instance = self;
  var_704f37bf85217934 = utility::getStructArray(struct_targetname, "targetname");

  if(var_704f37bf85217934.size == 0) {
    return;
  }

  foreach(s_scene in var_704f37bf85217934) {
    s_scene thread scene::play();
    s_scene thread namespace_3e6626bdf8d0fbba::function_1f3f685c332568e2("Prop 1");

    if(isDefined(var_b60496d5b429ae0f)) {
      s_scene thread namespace_3e6626bdf8d0fbba::function_d4c8d9645e7b9d92(var_b60496d5b429ae0f);
    }

    waitframe();
  }
}

function function_562a4768f1e3a697() {
  level endon(#"game_ended");
  activity_instance = self;

  if(level utility::flag("flag_tunnels_prison_hallway_screen_setup")) {
    return;
  }

  level utility::flag_set("flag_tunnels_prison_hallway_screen_setup");
  level namespace_3e6626bdf8d0fbba::function_401a0ddccdf00715("tunnels_prison_screen_01_yel");
  level namespace_3e6626bdf8d0fbba::function_401a0ddccdf00715("tunnels_prison_screen_01_grn");
  waitframe();
  activity_instance thread namespace_3e6626bdf8d0fbba::function_216caa29c9603d8e("trig_tunnels_prison_screen_01_yel", "sat_gemini_monitor_alex_1", "bink1", 0, "tunnels_prison_screen_01_yel", "flag_tunnels_prison_screen_01_yel_start", "flag_tunnels_prison_screen_01_yel_end", "flag_tunnels_prison_screen_01_yel_stop", "OB_GEMINI_TUNNELS_PRISON", "OB_GEMINI_TUNNELS_PRISON_TWISTED_RETURN");
  activity_instance thread namespace_3e6626bdf8d0fbba::function_216caa29c9603d8e("trig_tunnels_prison_screen_01_grn", "sat_gemini_monitor_alex_1", "bink1", 0, "tunnels_prison_screen_01_grn", "flag_tunnels_prison_screen_01_grn_start", "flag_tunnels_prison_screen_01_grn_end", "flag_tunnels_prison_screen_01_grn_stop", "OB_GEMINI_TUNNELS_PRISON", "OB_GEMINI_TUNNELS_PRISON_TWISTED_RETURN");
}

function function_d60046f76eb96ef3() {
  level endon(#"game_ended");
  activity_instance = self;
  level namespace_3e6626bdf8d0fbba::function_401a0ddccdf00715("tunnels_prison_screen_cafeteria_yel_01");
  level namespace_3e6626bdf8d0fbba::function_401a0ddccdf00715("tunnels_prison_screen_cafeteria_yel_02");
  level namespace_3e6626bdf8d0fbba::function_401a0ddccdf00715("tunnels_prison_screen_cafeteria_yel_03");
  level namespace_3e6626bdf8d0fbba::function_401a0ddccdf00715("tunnels_prison_screen_cafeteria_grn_01");
  level namespace_3e6626bdf8d0fbba::function_401a0ddccdf00715("tunnels_prison_screen_cafeteria_grn_02");
  waitframe();
  activity_instance thread namespace_3e6626bdf8d0fbba::function_60475284edbb43a8(7.5, "sat_gemini_monitor_alex_1", "bink1", 0, "tunnels_prison_screen_cafeteria_yel_01", "flag_tunnels_prison_cellblock_b_alex_taunt_yel", "OB_GEMINI_TUNNELS_PRISON", "OB_GEMINI_TUNNELS_PRISON_TWISTED_ORDERS");
  activity_instance thread namespace_3e6626bdf8d0fbba::function_60475284edbb43a8(7.5, "sat_gemini_monitor_alex_1", "bink1", 0, "tunnels_prison_screen_cafeteria_grn_01", "flag_tunnels_prison_cellblock_b_alex_taunt_grn", "OB_GEMINI_TUNNELS_PRISON", "OB_GEMINI_TUNNELS_PRISON_TWISTED_ORDERS");
  level namespace_3e6626bdf8d0fbba::function_401a0ddccdf00715("tunnels_prison_screen_cafeteria_yel_02");
  level namespace_3e6626bdf8d0fbba::function_401a0ddccdf00715("tunnels_prison_screen_cafeteria_grn_02");
  waitframe();
  activity_instance thread namespace_3e6626bdf8d0fbba::function_60475284edbb43a8(6, "sat_gemini_monitor_alex_1", "bink1", 0, "tunnels_prison_screen_cafeteria_yel_03", "flag_trig_tunnels_prison_cellblock_c_alex_taunt_yel", "OB_GEMINI_TUNNELS_PRISON", "OB_GEMINI_TUNNELS_PRISON_TWISTED_ACCEPT", "flag_trig_tunnels_prison_transition_midpoint_yel");
  activity_instance thread namespace_3e6626bdf8d0fbba::function_60475284edbb43a8(6, "sat_gemini_monitor_alex_1", "bink1", 0, "tunnels_prison_screen_cafeteria_grn_02", "flag_trig_tunnels_prison_cellblock_c_alex_taunt_grn", "OB_GEMINI_TUNNELS_PRISON", "OB_GEMINI_TUNNELS_PRISON_TWISTED_ACCEPT", "flag_trig_tunnels_prison_transition_midpoint_grn");
}

function function_e70824f60677942b() {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");
  a_doors = namespace_3e6626bdf8d0fbba::function_eaeca15280e0ec7e("door_tunnels_prison_bathroom");

  if(a_doors.size == 0) {
    return;
  }

  var_f7555be24ed5dc3b = randomintrange(1, 3);
  var_d0e88dd3cfdf7389 = randomintrange(0, 2);
  a_doors = arrayrandomize(a_doors);

  for(i = 0; i < a_doors.size; i++) {
    door = a_doors[i];

    if(var_f7555be24ed5dc3b > 0 && utility::cointoss()) {
      var_1d34ce6c14d44921 = door.origin + anglestoleft(door.angles) * 64;
      door namespace_3e6626bdf8d0fbba::function_c961de572d334f4a("away", utility::cointoss(), var_1d34ce6c14d44921);
      var_f7555be24ed5dc3b -= 1;
    } else if(door.script_noteworthy != "door_always_unlocked" && var_d0e88dd3cfdf7389 > 0 && utility::cointoss()) {
      door namespace_3e6626bdf8d0fbba::function_9dbbbdb290e452b8();
      var_d0e88dd3cfdf7389 -= 1;
    }

    waitframe();
  }
}

function function_1e4f6480f034a4c3() {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");
  a_doors = namespace_3e6626bdf8d0fbba::function_eaeca15280e0ec7e("security_door_cellblock_exit");
  var_227b6976122d0b6f = namespace_3e6626bdf8d0fbba::function_eaeca15280e0ec7e("security_door_cellblock_trans_02");
  a_doors = arraycombineunique(a_doors, var_227b6976122d0b6f);
  utility::array_thread(a_doors, &function_cc6d4878bd57fc39, var_227b6976122d0b6f);
  level utility::flag_wait("flag_tunnels_prison_complete");
  var_2c96e1d642c52563 = getnoentvolumearray("trig_tunnels_prison_player_check", #script_noteworthy);

  while(true) {
    var_fb1aa1bedd227974 = namespace_3e6626bdf8d0fbba::function_e28ab256acac0688(var_2c96e1d642c52563, 0);

    if(!var_fb1aa1bedd227974) {
      break;
    }

    wait 1;
  }

  level utility::flag_set("flag_tunnels_prison_cellblock_close_doors");
}

function private function_cc6d4878bd57fc39(var_227b6976122d0b6f) {
  if(!arraycontains(var_227b6976122d0b6f, self)) {
    var_e5219d2ee296bbb0 = utility::getStruct(self.target, "targetname");

    if(isDefined(var_e5219d2ee296bbb0)) {
      self scriptabledooropen("away", var_e5219d2ee296bbb0.origin);
    } else {
      self scriptabledooropen();
    }

    wait 10;
    self scriptabledoorfreeze();
  }

  level utility::flag_wait("flag_tunnels_prison_cellblock_close_doors");

  if(!self scriptabledoorisclosed()) {
    self scriptabledoorclose();
    waitframe();

    while(true) {
      if(self scriptabledoorisclosed()) {
        break;
      }

      waitframe();
    }
  }

  waitframe();
  self function_c418bbc62bf5558e();
  waitframe();
  self scriptabledoorfreeze();
}

function function_e48beaf2f9486f1a() {
  level endon(#"game_ended");
  level endon(#"flag_tunnels_anteroom_complete");
  var_37cd24e5ea069a9 = getnoentvolumearray("trig_tunnels_anteroom_entrance", #targetname)[0];

  if(!var_37cd24e5ea069a9) {
    return;
  }

  var_37cd24e5ea069a9 waittill(#"trigger", player);
  level thread namespace_e4f4a2557fbf8285::function_1eee999d337c6282();

  if(level.players.size < 2) {
    level.var_d552cd536f03e258 = [player];
    level utility::flag_set("flag_tunnels_anteroom_regroup_complete");
    return;
  }

  struct = spawnStruct();
  struct.var_5d1ee9c337aef6d7 = 0;

  if(!isDefined(level.var_d552cd536f03e258)) {
    level.var_d552cd536f03e258 = [];
  }

  foreach(player in level.players) {
    player thread function_47153559f5f68a49(struct);
  }

  while(struct.var_5d1ee9c337aef6d7 < level.players.size) {
    if(level utility::flag("flag_tunnels_anteroom_doors_locked")) {
      break;
    }

    wait 0.5;
  }

  level utility::flag_set("flag_tunnels_anteroom_regroup_complete");
}

function function_47153559f5f68a49(struct) {
  level endon(#"flag_tunnels_anteroom_regroup_complete");
  level endon(#"game_ended");
  player = self;
  player utility::ent_flag_wait("flag_ent_tunnels_anteroom_player_entered");
  waitframe();

  iprintln("<dev string:x74>");

  level.var_d552cd536f03e258[level.var_d552cd536f03e258.size] = player;
  struct.var_5d1ee9c337aef6d7++;
}

function function_771375e4f6523cca() {
  level endon(#"game_ended");
  var_cb93bceb2124e020 = getEntArray("e_anteroom_entrance_door_clip", #targetname);

  if(var_cb93bceb2124e020.size == 0) {
    return;
  }

  foreach(var_aa51443487c71c68 in var_cb93bceb2124e020) {
    var_aa51443487c71c68 disconnectPaths();
  }

  level utility::flag_wait("flag_tunnels_prison_complete");

  foreach(var_aa51443487c71c68 in var_cb93bceb2124e020) {
    var_aa51443487c71c68 connectpaths();
    var_aa51443487c71c68 delete();
  }
}

function function_1a28d8af09bb6df1() {}

function function_5abcb33daadc2e59(activity_instance) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  activity_instance namespace_b451b5202140ccde::function_dac15947c2d451e9([self]);
  waitframe();
  activity_instance namespace_b451b5202140ccde::function_d3aa02fc5d62637d("OB_GEMINI_TUNNELS_PRISON", [self]);
  var_a898478499777af5 = getnoentvolumearray("trig_tunnels_solitary_checkpoint_yel_complete", #targetname)[0];
  var_173d89842ed12ade = getnoentvolumearray("trig_tunnels_solitary_checkpoint_grn_complete", #targetname)[0];
  var_f4123474f7922401 = undefined;

  while(!isDefined(var_f4123474f7922401)) {
    if(self istouching(var_a898478499777af5)) {
      var_f4123474f7922401 = "yel";
      break;
    } else if(self istouching(var_173d89842ed12ade)) {
      var_f4123474f7922401 = "grn";
      break;
    }

    wait 1;
  }

  activity_instance thread namespace_e4f4a2557fbf8285::function_aca588d4a2bd2096(self, var_f4123474f7922401);
  thread namespace_3e6626bdf8d0fbba::function_a91d3ea2a794cb12("s_obj_start_tunnels_prison_" + var_f4123474f7922401);
}

function function_4a30bf2095cfad52() {
  level endon(#"game_ended", #"flag_tunnels_prison_complete");
  self endon(#"death_or_disconnect");

  while(true) {
    self waittill(#"damage", amount, attacker, direction_vec, point, type, modelname, tagname, partname, dflags, objweapon);
    bcansee = undefined;

    if(isai(attacker)) {
      bcansee = attacker cansee(self);
    }

    waitframe();
  }
}

function function_e4f46cd7e6fd5f6d() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(isDefined(self.var_c7b6c9bfdbf8d9fc)) {
    return;
  }

  function_7b857ee9d18ef1ce();
  waitframe();
  thread namespace_3e6626bdf8d0fbba::function_11b08751350445fe(1, "flag_tunnels_prison_complete", 1);
}

function function_7b857ee9d18ef1ce() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  var_a898478499777af5 = getnoentvolumearray("trig_tunnels_solitary_checkpoint_yel_complete", #targetname)[0];
  var_173d89842ed12ade = getnoentvolumearray("trig_tunnels_solitary_checkpoint_grn_complete", #targetname)[0];
  var_f2168bf22c442eaa = undefined;
  var_a5a359f36ba73139 = undefined;

  while(true) {
    if(self istouching(var_a898478499777af5)) {
      var_f2168bf22c442eaa = 1;
      break;
    } else if(self istouching(var_173d89842ed12ade)) {
      var_a5a359f36ba73139 = 1;
      break;
    }

    wait 1;
  }

  var_550963bbb003c756 = (0, 0, 0);

  if(var_f2168bf22c442eaa) {
    if(getdvarint(@ "hash_ccecb2781660d0fc") == 1) {
      var_550963bbb003c756 = (0, 0, 4);
    } else {
      var_550963bbb003c756 = (0, 0, 8);
    }
  } else if(var_a5a359f36ba73139) {
    if(getdvarint(@ "hash_ccecb2781660d0fc") == 1) {
      var_550963bbb003c756 = (0, 0, -4);
    } else {
      var_550963bbb003c756 = (0, 0, -8);
    }
  }

  self.var_550963bbb003c756 = var_550963bbb003c756;
}

function function_8004c8cb39c40cc2() {}

function function_81c7523742e60858(var_557bc1830d7ef7dd, var_6dd50fdf7e6eab3f, var_4ad12ecfe26cf8de, var_6a2d2bec39e8e336, var_a07db60add7439f7, var_36c70b124108dfa3) {
  activity_instance = self;
  request_id = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_557bc1830d7ef7dd, 0, 1, 1, 2);
  var_9573911a6f37ae5d = spawnStruct();
  var_9573911a6f37ae5d.var_557bc1830d7ef7dd = var_557bc1830d7ef7dd;
  var_9573911a6f37ae5d.var_36c70b124108dfa3 = var_36c70b124108dfa3;
  var_9573911a6f37ae5d.var_d53946789954d80d = var_4ad12ecfe26cf8de;
  var_9573911a6f37ae5d.var_6851b792b9766c5 = var_6a2d2bec39e8e336;
  activity_instance namespace_76de21d55cf80789::function_52d1342183200a8f(request_id, &function_9dbb32d321d0aa42, var_9573911a6f37ae5d);
  activity_instance namespace_76de21d55cf80789::function_16b0131751c4fb39(request_id, &function_831665a9e5810aa6, var_9573911a6f37ae5d);

  if(level.is_squad_size_small && level.players.size == 1) {
    maxcount = 35;
  } else {
    maxcount = 30;
  }

  aicount = getaicount();

  if(aicount > maxcount) {
    iprintln("<dev string:x8d>" + var_557bc1830d7ef7dd);

    var_6dd50fdf7e6eab3f += "_alt";
  }

  function_1a9d724a960fa19d(request_id, var_6dd50fdf7e6eab3f, 1);
  activity_instance namespace_76de21d55cf80789::function_48582991402cac50(request_id, 1);

  if(activity_instance.var_9c4a0b2cae577c1b) {
    activity_instance.var_9c4a0b2cae577c1b[request_id].cleanuptype = 2;
  }

  activity_instance thread function_fb1ddf192b13f37c(var_557bc1830d7ef7dd, request_id, var_6a2d2bec39e8e336, var_a07db60add7439f7, var_36c70b124108dfa3);
  waitframe();
  zombie = activity_instance function_8a765248cd71da02(request_id, var_9573911a6f37ae5d, var_557bc1830d7ef7dd, var_a07db60add7439f7, var_36c70b124108dfa3);

  if(level utility::flag(var_36c70b124108dfa3) || level utility::flag("flag_tunnels_prison_complete")) {
    return;
  }

  if(isDefined(zombie) && isPlayer(zombie.enemy)) {
    var_85b0d10f17539494 = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_557bc1830d7ef7dd + "_beehive", 0, 1, 1, 2);

    if(!isDefined(var_85b0d10f17539494)) {
      return;
    }

    var_9573911a6f37ae5d.player = zombie.enemy;
    activity_instance namespace_76de21d55cf80789::function_52d1342183200a8f(var_85b0d10f17539494, &function_9dbb32d321d0aa42, var_9573911a6f37ae5d);
    function_1a9d724a960fa19d(var_85b0d10f17539494, var_6dd50fdf7e6eab3f + "_beehive", 1);
    activity_instance namespace_76de21d55cf80789::function_48582991402cac50(var_85b0d10f17539494, 1);

    if(activity_instance.var_9c4a0b2cae577c1b) {
      activity_instance.var_9c4a0b2cae577c1b[var_85b0d10f17539494].cleanuptype = 2;
    }

    activity_instance thread function_fb1ddf192b13f37c(var_557bc1830d7ef7dd, var_85b0d10f17539494, var_6a2d2bec39e8e336, var_a07db60add7439f7, var_36c70b124108dfa3, 1);
  }
}

function function_8a765248cd71da02(request_id, var_9573911a6f37ae5d, var_557bc1830d7ef7dd, var_a07db60add7439f7, var_36c70b124108dfa3) {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(var_a07db60add7439f7, var_36c70b124108dfa3, #"game_ended");

  while(true) {
    var_8201a0fe6bdfb03 = function_9b649316adcccbaa(request_id);

    if(!isDefined(var_8201a0fe6bdfb03.ai) || var_8201a0fe6bdfb03.ai.size == 0) {
      wait 1;
      continue;
    }

    var_9573911a6f37ae5d waittill(#"zombie_stealth_combat", zombie);

    if(!isPlayer(zombie.enemy)) {
      wait 1;
      continue;
    }

    if(level.is_squad_size_small && level.players.size == 1) {
      maxcount = 35;
    } else if(!level.is_squad_size_small || level.players.size > 2) {
      maxcount = 25;
    } else {
      maxcount = 30;
    }

    aicount = getaicount();

    if(aicount > maxcount) {
      wait 1;
      continue;
    }

    iprintln("<dev string:xa0>" + var_557bc1830d7ef7dd);

    return zombie;
  }
}

function function_fb1ddf192b13f37c(var_557bc1830d7ef7dd, request_id, var_6a2d2bec39e8e336, var_a07db60add7439f7, var_36c70b124108dfa3, var_12865c91af07ce09 = 0) {
  activity_instance = self;
  msg = level utility::flag_wait_any_return(var_6a2d2bec39e8e336, var_a07db60add7439f7, var_36c70b124108dfa3);

  while(true) {
    if(var_12865c91af07ce09) {
      if(utility::flag(var_36c70b124108dfa3) || level.is_squad_size_small && level.players.size == 1) {
        maxcount = 25;
      } else {
        maxcount = 30;
      }
    } else if(utility::flag(var_36c70b124108dfa3) && level.is_squad_size_small && level.players.size == 1) {
      maxcount = 30;
    } else {
      maxcount = 35;
    }

    aicount = getaicount();

    if(aicount > maxcount || utility::flag("flag_tunnels_anteroom_doors_locked")) {
      break;
    }

    wait 1;
  }

  waitframe();

  if(isDefined(self.var_9c4a0b2cae577c1b[request_id])) {
    if(var_12865c91af07ce09) {
      iprintln("<dev string:xb8>" + var_557bc1830d7ef7dd + "<dev string:xcf>");
    } else {
      iprintln("<dev string:xb8>" + var_557bc1830d7ef7dd);
    }

    if(utility::flag(var_36c70b124108dfa3)) {
      namespace_76de21d55cf80789::function_46dadc3aca2ffac0(request_id, 1);
      return;
    }

    namespace_3e6626bdf8d0fbba::function_6af54a95c8fea484(request_id);
  }
}

function function_831665a9e5810aa6(request_id, user_data, var_62a6b384c0358219) {
  var_9573911a6f37ae5d = user_data;
  var_d53946789954d80d = var_9573911a6f37ae5d.var_d53946789954d80d;
  var_6851b792b9766c5 = var_9573911a6f37ae5d.var_6851b792b9766c5;

  if(level.is_squad_size_small && level.players.size == 1) {
    maxcount = 35;
  } else {
    maxcount = 30;
  }

  aicount = getaicount();

  if(aicount > maxcount) {
    return false;
  }

  if(level utility::flag(var_d53946789954d80d) && !level utility::flag(var_6851b792b9766c5)) {
    iprintln("<dev string:xd8>" + var_9573911a6f37ae5d.var_557bc1830d7ef7dd);

    return true;
  }

  return false;
}

function function_8172c74beae5912c() {
  function_dcc61aa9f2384af0(400);
  stealthsettimetolosetargetatlkp(6000);
  stealthsettimetolosetargetnotatlkp(3000);
  setstealthdetectrange("hidden", "shadow_crouch", 0.65);
  setstealthdetectrange("hidden", "shadow_prone", 0.35);
  setstealthdetectrange("hidden", "shadow_stand", 0.85);
  setstealthdetectrange("spotted", "shadow", 0.75);
  level.var_5a646ea8e8b153df = getEntArray("trig_tunnels_prison_blind_zombie", #script_noteworthy);
}

function function_12d3e6293a73c2b(grenade) {
  grenade endon(#"death");
  thread decoy_grenade::used(grenade);
  grenade waittill(#"hash_c860830af05fa677");
  grenade.attractor = zombie_attractor_manager::add_attractor(grenade, 1, grenade.tableinfo.bundle.var_ca694ff612181976, 0, undefined, &function_a92d75a1117625fc, 0, undefined, 1);
  grenade thread function_7de4ee6d3709aa7f();
}

function function_7de4ee6d3709aa7f() {
  self waittill(#"death");

  if(isDefined(self.attractor)) {
    zombie_attractor_manager::remove_attractor(self.attractor);
  }
}

function function_a92d75a1117625fc(attractor, ai) {
  if(!isalive(ai) || !isDefined(attractor)) {
    return false;
  }

  if(ai utility::ent_flag("scene_active")) {
    return false;
  }

  if(isDefined(level.var_5a646ea8e8b153df)) {
    var_2f17175b25d497ef = namespace_3e6626bdf8d0fbba::function_45725eed211aafdf(attractor.source.origin);

    if(isDefined(var_2f17175b25d497ef) && !ispointinvolume(ai.origin, var_2f17175b25d497ef)) {
      return false;
    }
  }

  return ai.aicategory == "normal";
}

function function_d66dea4b9ec8cda9() {
  level utility::flag_wait("flag_tunnels_anteroom_doors_locked");

  foreach(trig in level.var_5a646ea8e8b153df) {
    trig delete();
  }

  waitframe();
  level.var_5a646ea8e8b153df = undefined;
}

function function_9dbb32d321d0aa42(request_id, data, agent, ai_data) {
  agent endon(#"death");
  agent zombie_utils::function_dfae6a5bd222c586(&namespace_3e6626bdf8d0fbba::function_6fd9eb6c8ad80bbc);
  flag_endon = "flag_tunnels_anteroom_doors_locked";

  if(isDefined(agent.directorspawndata.spawnfilter) && (agent.directorspawndata.spawnfilter == #"hash_8be5dc0eea1aebee" || agent.directorspawndata.spawnfilter == #"hash_19ff48567b9d9a90")) {
    agent childthread function_73334fc6fd12a7ea(data);
  }

  agent childthread namespace_3e6626bdf8d0fbba::function_6bcecbb730bbec68();

  if(isDefined(agent.directorspawndata) && agent.directorspawndata.script_noteworthy == "zombie_no_wander") {
    agent namespace_a50d654301397324::function_19c231bdb6f3a83a();

    if(getdvarint(@ "hash_56492ba9f5ce57c4", 0)) {
      level thread utility::function_95445a6684f51c52("<dev string:xeb>", agent.origin + (0, 0, 80), (0.5, 0.5, 0.5), 0.5, 1, 30);
    }
  } else if(isDefined(agent.directorspawndata) && isDefined(agent.directorspawndata.target)) {
    agent thread function_6df5eabfd00b4143(flag_endon);
  } else {
    agent thread function_343fa2cbff9d3fe9(flag_endon);
  }

  agent thread function_8aaef09338c99320();
  agent thread function_e836e21f366679fe(data, flag_endon);

  if(isstruct(data) && isDefined(data.player)) {
    agent function_fa32376aaa88a7a2(data.player.origin, 512);
    agent zombie_utils::function_943c4490a2b966c8(data.player);
  }

  level utility::flag_wait(flag_endon);
  agent notify(#"hash_c284a0154a1399b2");
}

function private function_73334fc6fd12a7ea(data) {
  if(isDefined(data.var_6851b792b9766c5)) {
    var_36c70b124108dfa3 = data.var_6851b792b9766c5;
  } else {
    assert(isDefined(data.var_36c70b124108dfa3) && isDefined("<dev string:xfc>"));
    var_36c70b124108dfa3 = data.var_36c70b124108dfa3;
  }

  while(true) {
    if(utility::flag(var_36c70b124108dfa3)) {
      if(level.is_squad_size_small && level.players.size == 1) {
        maxcount = 20;
      } else if(!level.is_squad_size_small || level.players.size > 2) {
        maxcount = 30;
      } else {
        maxcount = 25;
      }
    } else if(!level.is_squad_size_small || level.players.size > 2) {
      maxcount = 35;
    } else {
      maxcount = 30;
    }

    aicount = getaicount();

    if(aicount > maxcount || utility::flag("flag_tunnels_anteroom_doors_locked")) {
      break;
    }

    wait 1;
  }

  thread namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(512, 1024);
}

function private function_8aaef09338c99320() {
  utility::flag_wait("stealth_enabled");
  self thread[[level.stealth.fninitenemygame]]();
}

function private function_e836e21f366679fe(data, flag_endon) {
  self endon(#"death", #"hash_723d11d2b5cc9543");

  if(level utility::flag(flag_endon)) {
    return;
  }

  utility::ent_flag_wait("ai_init_complete");
  utility::ent_flag_init("zombie_stealth_combat");
  val::set("zombie_blind", "toggle_eye_glow", 0);
  self enabletraversals(0);
  var_a313f69c47737869 = self.stealth_bsmstate;
  waitframe();

  while(!level utility::flag(flag_endon)) {
    if(!isDefined(self.stealth)) {
      wait 0.5;
      continue;
    }

    if(self.stealth_bsmstate != var_a313f69c47737869) {
      if(self.stealth_bsmstate == 3) {
        var_77d36e81a6f92b70 = "sprint";

        if(self.subclass == "zombie_base_armored_heavy") {
          var_77d36e81a6f92b70 = "run";
        }

        val::set("zombie_blind", "toggle_eye_glow", 1);
        self enabletraversals(1);

        if(isDefined(data)) {
          thread function_be46390ba870947(data, flag_endon);
        }

        zombie_utils::function_a8ce00e0448cb6f0(var_77d36e81a6f92b70, "blind_zombie_speed", 25);
        utility::ent_flag_set("zombie_stealth_combat");
      } else if(self.stealth_bsmstate == 1 || self.stealth_bsmstate == 2) {
        if(self.stealth_bsmstate == 2) {
          var_77d36e81a6f92b70 = "run";
        } else {
          var_77d36e81a6f92b70 = "walk";
        }

        val::set("zombie_blind", "toggle_eye_glow", 1);
        zombie_utils::function_a8ce00e0448cb6f0(var_77d36e81a6f92b70, "blind_zombie_speed", 25);
        utility::ent_flag_clear("zombie_stealth_combat");
      } else {
        val::set("zombie_blind", "toggle_eye_glow", 0);
        self enabletraversals(0);
        zombie_utils::function_a8ce00e0448cb6f0("walk", "blind_zombie_speed", 25);
        utility::ent_flag_clear("zombie_stealth_combat");
      }

      var_a313f69c47737869 = self.stealth_bsmstate;
    }

    wait 0.1;
  }

  while(self.stealth_bsmstate == 3 || isDefined(self.enemy)) {
    wait 0.1;
  }

  self setsightstate("idle");
  enemy::bt_set_stealth_state("idle");
  zombie_utils::function_a8ce00e0448cb6f0("walk", "blind_zombie_speed", 25);
  utility::ent_flag_clear("zombie_stealth_combat");

  if(isDefined(self.var_7f6c9dbe5a8d22ea)) {
    self._blackboard.var_b213ded5043dfa2b = self.var_7f6c9dbe5a8d22ea;
  }

  if(isDefined(self.var_480f2c7fa3bfd7aa) && self._blackboard.var_8d11b98561e1eb81 != self.var_480f2c7fa3bfd7aa) {
    self._blackboard.var_8d11b98561e1eb81 = self.var_480f2c7fa3bfd7aa;
  }

  if(isDefined(self.var_4832367fa3e63560) && self._blackboard.var_8d34ab856208146f != self.var_4832367fa3e63560) {
    self._blackboard.var_8d34ab856208146f = self.var_4832367fa3e63560;
  }
}

function private function_be46390ba870947(data, flag_endon) {
  level endon(flag_endon, #"game_ended");
  self endon(#"death");
  wait 3;

  if(utility::ent_flag("zombie_stealth_combat")) {
    data notify(#"zombie_stealth_combat", self);
  }
}

function private function_2159e4a05e0981b7(flag_endon, var_16638b753b1ada7b = 400, var_242a6668faa1e80a = 64) {
  level endon(#"game_ended");
  self endon(#"death");

  if(level utility::flag(flag_endon)) {
    return;
  }

  sight = 0;
  visible = 0;
  combat = 0;
  var_584547698236b56d = undefined;
  rate = 0.05;
  self.var_16638b753b1ada7b = var_16638b753b1ada7b;
  self.var_3022c4a1f1710667 = squared(var_16638b753b1ada7b * 0.5);
  self.var_a4fe867439faaa81 = squared(var_16638b753b1ada7b * 0.2);
  self.var_242a6668faa1e80a = var_242a6668faa1e80a;
  self.dummyevent = spawnStruct();
  self.dummyevent.player_target = undefined;
  self.var_975bd7b8433ae94e = undefined;

  while(!level utility::flag(flag_endon)) {
    if(self.stealth_bsmstate == 3) {
      wait 0.5;
      continue;
    }

    if(isDefined(self.target_attractor) && self.target_attractor != self.var_5095658bc483453f) {
      visible = 0;
      combat = 0;
      var_584547698236b56d = undefined;
    } else {
      function_6d3badf4e7793fed();
    }

    if(isDefined(self.dummyevent.player_target)) {
      if(self.var_975bd7b8433ae94e != self.dummyevent.player_target) {
        self.var_975bd7b8433ae94e = self.dummyevent.player_target;
      }

      sight += rate * level.framedurationseconds;
      visible = 1;
      self.dummyevent.origin = self.dummyevent.player_target.origin;
      self.dummyevent.investigate_point = self.dummyevent.player_target.origin;
      self.dummyevent.investigate_pos = self.dummyevent.player_target.origin;

      if(self.dummyevent.severity == "combat") {
        self.dummyevent.type = "combat";
        self.dummyevent.typeorig = "attack";
        waitframe();
        utility::function_227c1c2c6c7ebd6a("combat");
      } else {
        self.dummyevent.type = "investigate";
        self.dummyevent.typeorig = "found_corpse";
        enemy::bt_event_investigate(self.dummyevent);
      }

      if(getdvarint(@ "hash_56492ba9f5ce57c4", 0)) {
        iprintlnbold("<dev string:x12e>" + self.dummyevent.player_target.origin + "<dev string:x154>");
      }
    } else {
      visible = 0;
      combat = 0;

      if(sight > 0) {
        sight -= rate * level.framedurationseconds * 2;
      }
    }

    sight = clamp(sight, 0, 1);

    if(isDefined(self.var_ba2f408260f240f1)) {
      if(sight > 0.9 || self.dummyevent.severity == "combat") {
        combat = 1;
      } else {
        combat = 0;
      }

      var_584547698236b56d = self.dummyevent.player_target;

      if(isDefined(self.var_975bd7b8433ae94e) && !isDefined(var_584547698236b56d)) {
        var_584547698236b56d = self.var_975bd7b8433ae94e;
        self.var_975bd7b8433ae94e = undefined;
      }

      if(isDefined(var_584547698236b56d)) {
        self setthreatsight(var_584547698236b56d, sight);
      }
    }

    wait 0.5;
  }
}

function private function_6d3badf4e7793fed() {
  level endon(#"game_ended");
  self endon(#"death");
  self.dummyevent.player_target = undefined;
  var_6545857bdf196919 = ob_story_mission_utils::function_5d03384bb6625b2e();
  var_147f36b70a2f8293 = sortbydistancecullbyradius(var_6545857bdf196919, self.origin, self.var_16638b753b1ada7b);

  if(var_147f36b70a2f8293.size > 0) {
    for(i = 0; i < var_147f36b70a2f8293.size; i++) {
      self.dummyevent.severity = undefined;
      player = var_147f36b70a2f8293[i];

      if(abs(player.origin[2] - self.origin[2]) > self.var_242a6668faa1e80a) {
        continue;
      }

      if(isDefined(self.var_2f17175b25d497ef) && !ispointinvolume(player.origin, self.var_2f17175b25d497ef)) {
        continue;
      }

      if(player::isinlaststand(player)) {
        continue;
      }

      if(player utility::ent_flag("stealth_in_shadow")) {
        continue;
      }

      if(player issprinting() || player issprintsliding()) {
        self.dummyevent.player_target = player;
        self.dummyevent.severity = "combat";
        return;
      }

      var_94ce8fc1d478af79 = function_ce9b7f1894a38b32(player);
      var_9c9f604f49279920 = 0;
      var_76514223f693a0f1 = 0;

      if(isDefined(var_94ce8fc1d478af79)) {
        var_203df2b369c5f89a = anglesToForward(self.angles);
        var_4c76890afa57375c = vectorNormalize(player.origin - self.origin);

        if(vectordot(var_203df2b369c5f89a, var_4c76890afa57375c) < 0) {
          var_76514223f693a0f1 = 1;
        }

        var_955a679f57c867b3 = distance2dsquared(self.origin, player.origin);

        if(var_76514223f693a0f1) {
          var_955a679f57c867b3 *= 10;
        }

        if(length(self getvelocity()) < 25) {
          var_955a679f57c867b3 *= 2;
        }

        if(var_955a679f57c867b3 < self.var_a4fe867439faaa81) {
          if(player getstance() == "stand") {
            self.dummyevent.severity = "combat";
          }

          var_9c9f604f49279920 = 1;
        } else if(var_955a679f57c867b3 < self.var_3022c4a1f1710667 && player getstance() == "stand") {
          var_9c9f604f49279920 = 1;
        }
      }

      if(var_9c9f604f49279920 && isDefined(var_94ce8fc1d478af79)) {
        self.dummyevent.player_target = player;
        return;
      }
    }
  }
}

function private function_ce9b7f1894a38b32(player, latency = 0) {
  if(!isalive(self)) {
    return;
  }

  self endon(#"death");
  player endon(#"death");
  currenttime = gettime();

  if(isDefined(self.var_5b4f4fca2e865007) && isDefined(self.var_2d57e68db77b2456) && self.var_2d57e68db77b2456 + latency >= currenttime) {
    assert(isDefined(self.var_5b4f4fca2e865007));
    return self.var_5b4f4fca2e865007;
  }

  self.var_2d57e68db77b2456 = currenttime;
  self.var_5b4f4fca2e865007 = undefined;

  if(sighttracepassed(player getEye(), self getapproxeyepos(), 1, player, self)) {
    self.var_5b4f4fca2e865007 = player;
  }

  return self.var_5b4f4fca2e865007;
}

function function_6df5eabfd00b4143(flag_endon, var_eb3279596daa22b3 = 1) {
  level endon(#"game_ended");
  self endon(#"death");

  if(level utility::flag(flag_endon)) {
    return;
  }

  waitframe();
  self.var_7f6c9dbe5a8d22ea = self._blackboard.var_b213ded5043dfa2b;
  self.var_4832367fa3e63560 = self._blackboard.var_8d34ab856208146f;
  self.var_480f2c7fa3bfd7aa = self._blackboard.var_8d11b98561e1eb81;
  var_73367b9925e48d1c = utility::getStruct(self.directorspawndata.target, "targetname");
  self.var_5095658bc483453f = undefined;

  if(isDefined(var_eb3279596daa22b3)) {
    var_3947c2568655af05 = spawnStruct();
    var_3947c2568655af05.origin = self._blackboard.var_b213ded5043dfa2b;
  }

  player_team = namespace_3e6626bdf8d0fbba::function_29dfb8ef412360e0();

  while(!level utility::flag(flag_endon)) {
    if(self.stealth_bsmstate != 0) {
      wait 1;
      continue;
    }

    if(isDefined(self.target_attractor) && self.target_attractor != self.var_5095658bc483453f) {
      wait 1;
      continue;
    }

    if(var_eb3279596daa22b3) {
      var_3947c2568655af05.origin = var_73367b9925e48d1c.origin;
      self.var_5095658bc483453f = zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_3947c2568655af05, 0, undefined, undefined, undefined, undefined, undefined, player_team);
    }

    self._blackboard.var_b213ded5043dfa2b = var_73367b9925e48d1c.origin;

    if(isDefined(var_73367b9925e48d1c.radius)) {
      self._blackboard.var_8d11b98561e1eb81 = var_73367b9925e48d1c.radius * 0.5;
      self._blackboard.var_8d34ab856208146f = var_73367b9925e48d1c.radius;
    }

    waitframe();
    function_b6da68bdee9f8f75(flag_endon);
    zombie_attractor_manager::function_dcfb4c31f1d97cd2(var_3947c2568655af05);
    n_delay = undefined;

    if(isDefined(var_73367b9925e48d1c.script_delay) || isDefined(var_73367b9925e48d1c.script_delay_min) || isDefined(var_73367b9925e48d1c.script_delay_max)) {
      if(isDefined(var_73367b9925e48d1c.script_delay)) {
        n_delay = var_73367b9925e48d1c.script_delay;
      } else if(isDefined(var_73367b9925e48d1c.script_delay_max)) {
        if(isDefined(var_73367b9925e48d1c.script_delay_min)) {
          n_delay = randomfloatrange(var_73367b9925e48d1c.script_delay_min, var_73367b9925e48d1c.script_delay_max);
        } else {
          n_delay = randomfloat(var_73367b9925e48d1c.script_delay_max);
        }
      }
    }

    function_c8209a7100fbd71b(flag_endon, n_delay);

    if(isDefined(var_73367b9925e48d1c.target)) {
      var_73367b9925e48d1c = utility::getStruct(var_73367b9925e48d1c.target, "targetname");
    } else {
      level utility::flag_wait(flag_endon);
      break;
    }

    wait 1;
  }

  wait 1;

  if(var_eb3279596daa22b3) {
    zombie_attractor_manager::function_dcfb4c31f1d97cd2(var_3947c2568655af05);
  }

  self._blackboard.var_b213ded5043dfa2b = self.var_7f6c9dbe5a8d22ea;
  self._blackboard.var_8d34ab856208146f = self.var_4832367fa3e63560;
  self._blackboard.var_8d11b98561e1eb81 = self.var_480f2c7fa3bfd7aa;
}

function function_b6da68bdee9f8f75(flag_endon, n_timeout = 30) {
  level endon(#"game_ended");
  self endon(#"death");

  if(level utility::flag(flag_endon)) {
    return;
  }

  waitframe();
  n_radius = self._blackboard.var_8d11b98561e1eb81;
  var_7ae605d773736268 = squared(n_radius);
  var_a1c7944ed22a605b = self._blackboard.var_b213ded5043dfa2b;
  start_time = gettime();

  while(!level utility::flag(flag_endon)) {
    if(self.stealth_bsmstate != 0) {
      start_time = gettime();
      wait 1;
      break;
    }

    if(isDefined(self.target_attractor) && self.target_attractor != self.var_5095658bc483453f) {
      start_time = gettime();
      wait 1;
      break;
    }

    if(distance2dsquared(self.origin, var_a1c7944ed22a605b) <= var_7ae605d773736268) {
      if(getdvarint(@ "hash_56492ba9f5ce57c4", 0)) {
        level thread utility::function_95445a6684f51c52("<dev string:x159>", self.origin + (0, 0, 120), (0.5, 0.5, 0.5), 0.5, 1, 3);
      }

      break;
    }

    if(gettime() - start_time > utility::function_4b74c15943231980(n_timeout)) {
      if(getdvarint(@ "hash_56492ba9f5ce57c4", 0)) {
        level thread utility::function_95445a6684f51c52("<dev string:x171>", self.origin + (0, 0, 120), (0.5, 0.5, 0.5), 0.5, 1, 3);
      }

      break;
    }

    if(getdvarint(@ "hash_56492ba9f5ce57c4", 0)) {
      level thread utility::function_95445a6684f51c52("<dev string:x189>", self.origin + (0, 0, 80), (0.5, 0.5, 0.5), 0.5, 0.5, 1);
      level thread utility::draw_line_for_time(self.origin, var_a1c7944ed22a605b, 0, 0, 0, 1);
      level thread utility::draw_circle(var_a1c7944ed22a605b, n_radius, (0, 0, 0), 1, 0, 60);
    }

    wait 1;
  }
}

function function_c8209a7100fbd71b(flag_endon, n_delay) {
  level endon(#"game_ended");
  self endon(#"death");

  if(level utility::flag(flag_endon)) {
    return;
  }

  waitframe();
  start_time = gettime();

  while(!level utility::flag(flag_endon)) {
    if(self.stealth_bsmstate != 0) {
      start_time = gettime();
      wait 1;
      continue;
    }

    if(isDefined(self.target_attractor) && self.target_attractor != self.var_5095658bc483453f) {
      start_time = gettime();
      wait 1;
      continue;
    }

    if(isDefined(n_delay)) {
      if(gettime() - start_time > utility::function_4b74c15943231980(n_delay)) {
        break;
      }
    }

    if(getdvarint(@ "hash_56492ba9f5ce57c4", 0)) {
      level thread utility::function_95445a6684f51c52("<dev string:x1a8>", self.origin + (0, 0, 80), (0.5, 0.5, 0.5), 0.5, 0.5, 1);
    }

    wait 1;
  }
}

function function_343fa2cbff9d3fe9(flag_endon) {
  level endon(#"game_ended");
  self endon(#"death");

  if(level utility::flag(flag_endon)) {
    return;
  }

  waitframe();
  self.var_7f6c9dbe5a8d22ea = self._blackboard.var_b213ded5043dfa2b;
  self.var_4832367fa3e63560 = self._blackboard.var_8d34ab856208146f;
  self.var_480f2c7fa3bfd7aa = self._blackboard.var_8d11b98561e1eb81;
  self.var_78d1e7b45c97771f = 0;

  if(utility::cointoss()) {
    self.var_78d1e7b45c97771f = 1;
  }

  while(!level utility::flag(flag_endon)) {
    if(self.stealth_bsmstate != 0) {
      wait 1;
      continue;
    }

    if(isDefined(self.target_attractor) && self.target_attractor != self.var_5095658bc483453f) {
      wait 1;
      continue;
    }

    if(self.var_78d1e7b45c97771f) {
      self._blackboard.var_b213ded5043dfa2b = self.var_7f6c9dbe5a8d22ea;
    }

    var_2f7b2a68faac28db = getplayersinradius(self.origin, 384);

    if(var_2f7b2a68faac28db.size > 0) {
      var_6e5093e5651fdf1d = self.origin[2];

      foreach(player in var_2f7b2a68faac28db) {
        player_z = player.origin[2];

        if(abs(player_z - var_6e5093e5651fdf1d) > 64) {
          var_2f7b2a68faac28db = arrayremove(var_2f7b2a68faac28db, player);
        }
      }
    }

    if(var_2f7b2a68faac28db.size == 0) {
      wait 1;
      continue;
    }

    var_1454decc673539de = var_2f7b2a68faac28db[0];
    var_a4bee390da0c51ca = !self.var_78d1e7b45c97771f;

    if(isbot(var_1454decc673539de)) {
      var_a4bee390da0c51ca = 1;
    } else if(var_a4bee390da0c51ca == 1) {
      if(isDefined(var_1454decc673539de.var_c00cf995c303f2f5) && gettime() - var_1454decc673539de.var_c00cf995c303f2f5 < 10000) {
        var_a4bee390da0c51ca = 0;
      } else {
        var_a4bee390da0c51ca = utility::cointoss();
      }
    }

    if(var_a4bee390da0c51ca) {
      var_ae2a686c7f0b68bb = vectortoangles(self.origin - var_1454decc673539de.origin);
      var_a5d80d6d34fb7171 = self.origin + anglesToForward(var_ae2a686c7f0b68bb) * randomfloatrange(64, 192);
      var_8f8fbf4967ff3d37 = self getclosestreachablepointonnavmesh(var_a5d80d6d34fb7171);

      if(isDefined(var_8f8fbf4967ff3d37)) {
        if(self._blackboard.var_8d11b98561e1eb81 == self.var_480f2c7fa3bfd7aa && self._blackboard.var_8d34ab856208146f == self.var_4832367fa3e63560) {
          self._blackboard.var_8d11b98561e1eb81 *= 0.5;
          self._blackboard.var_8d34ab856208146f *= 0.5;
        }

        self._blackboard.var_b213ded5043dfa2b = var_8f8fbf4967ff3d37;
        self.var_78d1e7b45c97771f = 1;
        var_1454decc673539de.var_c00cf995c303f2f5 = gettime();
        n_delay = randomfloatrange(1, 9);

        if(getdvarint(@ "hash_56492ba9f5ce57c4", 0)) {
          level thread utility::function_95445a6684f51c52("<dev string:x1c0>", self.origin + (0, 0, 80), (0.5, 0.5, 0.5), 0.5, 0.5, n_delay);
          level thread utility::draw_line_for_time(self.origin, var_8f8fbf4967ff3d37, 0, 0, 0, n_delay);
        }

        wait n_delay;
      } else {
        self.var_78d1e7b45c97771f = 0;
      }
    } else {
      self.var_78d1e7b45c97771f = 0;
    }

    wait randomfloatrange(5, 15);

    if(self._blackboard.var_8d11b98561e1eb81 != self.var_480f2c7fa3bfd7aa || self._blackboard.var_8d34ab856208146f != self.var_4832367fa3e63560) {
      self._blackboard.var_8d11b98561e1eb81 = self.var_480f2c7fa3bfd7aa;
      self._blackboard.var_8d34ab856208146f = self.var_4832367fa3e63560;
    }
  }

  wait 1;
  self._blackboard.var_b213ded5043dfa2b = self.var_7f6c9dbe5a8d22ea;
  self._blackboard.var_8d34ab856208146f = self.var_4832367fa3e63560;
  self._blackboard.var_8d11b98561e1eb81 = self.var_480f2c7fa3bfd7aa;
}

function function_bd292ef3e322678b() {}

function function_cf5097243a97cde9(var_a759d1c9d0c68414, var_b60496d5b429ae0f) {
  level endon(#"game_ended");

  if(level utility::flag("flag_" + var_a759d1c9d0c68414)) {
    return;
  }

  level utility::flag_set("flag_" + var_a759d1c9d0c68414);

  if(isDefined(var_b60496d5b429ae0f)) {
    if(level utility::flag(var_b60496d5b429ae0f)) {
      return;
    }
  }

  var_2a687b2248231e04 = namespace_3e6626bdf8d0fbba::get_scriptable(var_a759d1c9d0c68414);
  var_2a687b2248231e04.radio_on = 0;
  var_cda500c03124e0b1 = utility::getStruct(var_2a687b2248231e04.target, "targetname");
  var_7fca846984049a1f = utility::spawn_script_origin(var_cda500c03124e0b1.origin, (0, 0, 0));
  var_7fca846984049a1f.s_attractor = var_cda500c03124e0b1;
  var_7fca846984049a1f.interact = var_2a687b2248231e04;
  var_2a687b2248231e04.var_7fca846984049a1f = var_7fca846984049a1f;
  var_f0bfc1860de41256 = undefined;

  if(isDefined(var_b60496d5b429ae0f)) {
    var_2a687b2248231e04.var_b60496d5b429ae0f = var_b60496d5b429ae0f;
  }

  if(isDefined(var_2a687b2248231e04.script_linkto)) {
    var_f0bfc1860de41256 = var_2a687b2248231e04 utility::function_e1bb0bf82dab729e()[0];

    if(isDefined(var_f0bfc1860de41256)) {
      var_f0bfc1860de41256 thread function_6ffc12f1d17cb27c(var_7fca846984049a1f);
    }
  }

  waitframe();
  var_7fca846984049a1f function_4531f831ada1a95(0, 0);
  interaction::function_2558ae94964fd952(var_2a687b2248231e04, &function_61c3debda4f1736b);

  if(isDefined(var_b60496d5b429ae0f)) {
    level utility::flag_wait(var_b60496d5b429ae0f);
    var_7fca846984049a1f function_4531f831ada1a95(0, 0);
    waitframe();
    var_2a687b2248231e04.var_d8e3b07237845727 = [];
    var_2a687b2248231e04.var_ac8ffcf4a10f3e6d = [];
    var_2a687b2248231e04.var_9718e0be9c5d54dd = [];
    level.interacts = arrayremove(level.interacts, var_2a687b2248231e04);
    var_7fca846984049a1f notify(#"hash_545789bc5375e93d");
    waitframe();
    var_7fca846984049a1f delete();
  }
}

function private function_6ffc12f1d17cb27c(var_7fca846984049a1f) {
  self endon(#"death");
  var_7fca846984049a1f endon(#"death");
  level endon(#"game_ended");

  while(true) {
    utility::function_7c10ea82c1e305b8("base", "light_off");
    var_7fca846984049a1f waittill(#"hash_4d062f13286ecc66");
    utility::function_7c10ea82c1e305b8("base", "light_on");
    var_7fca846984049a1f waittill(#"hash_50692d8db45bbd48");
  }
}

function private function_61c3debda4f1736b(player) {
  thread function_d47b70b2804eeedb();
}

function private function_d47b70b2804eeedb() {
  if(!self.radio_on) {
    utility::function_7c10ea82c1e305b8("base", "radio_turning_on");
    self notify(#"radio_on");
    wait 1;

    if(isDefined(self.script_flag_set)) {
      level utility::flag_set(self.script_flag_set);
    }

    waitframe();
    self.var_7fca846984049a1f function_4531f831ada1a95(1);
    self.radio_on = 1;
    thread function_952df823dceb598c();

    iprintlnbold("<dev string:x1d6>" + self.targetname);

    return;
  }

  utility::function_7c10ea82c1e305b8("base", "radio_turning_off");
  self notify(#"radio_off");
  wait 1;

  if(isDefined(self.script_flag_set)) {
    level utility::flag_clear(self.script_flag_set);
  }

  waitframe();
  self.var_7fca846984049a1f function_4531f831ada1a95(0);
  self.radio_on = 0;

  iprintlnbold("<dev string:x1ed>" + self.targetname);
}

function private function_952df823dceb598c() {
  self endon(#"death", #"radio_off");
  self waittill(#"hash_bb5aec48baa340a5");

  if(!isDefined(self) || !self.radio_on) {
    return;
  }

  utility::function_7c10ea82c1e305b8("base", "radio_turning_off");

  if(isDefined(self.script_flag_set)) {
    level utility::flag_clear(self.script_flag_set);
  }

  waitframe();
  self.var_7fca846984049a1f function_4531f831ada1a95(0);
  self.radio_on = 0;

  iprintlnbold("<dev string:x205>" + self.targetname);
}

function private function_4531f831ada1a95(var_762f5d19a53f7c0, var_92a44d3167f273a9 = 800, var_5a9b96e9891bfe34) {
  self endon(#"death", #"hash_545789bc5375e93d");

  if(isDefined(self.s_attractor.radius)) {
    var_92a44d3167f273a9 = self.s_attractor.radius;
  }

  if(!isDefined(var_5a9b96e9891bfe34)) {
    var_7d16a604460f8255 = &function_739452571c202832;
  }

  if(var_762f5d19a53f7c0) {
    player_team = namespace_3e6626bdf8d0fbba::function_29dfb8ef412360e0();
    self.zombie_attractor = zombie_attractor_manager::add_attractor(self.s_attractor, 3, var_92a44d3167f273a9, undefined, undefined, var_7d16a604460f8255, undefined, player_team, 1);
    var_fc48cc6608c8d82c = utility::getStructArray(self.s_attractor.target, "targetname");
    var_fc48cc6608c8d82c = arrayrandomize(var_fc48cc6608c8d82c);
    zombie_attractor_manager::function_a46b4b348405aec3(self.zombie_attractor, var_fc48cc6608c8d82c);
    zombie_attractor_manager::function_ea904f9d6d3b3609(self.zombie_attractor, 9000);
    childthread function_856bd859adb412e7();
    wait 0.1;
    self notify(#"hash_4d062f13286ecc66");
    self.var_711e3c9a288e87ff = 1;
    return;
  }

  self.var_711e3c9a288e87ff = 0;
  wait 0.1;

  if(isDefined(self.zombie_attractor)) {
    zombie_attractor_manager::remove_attractor(self.zombie_attractor);
  }

  if(isDefined(self.var_4256497f1e664197)) {
    self.var_4256497f1e664197 stopsounds();
    self.var_4256497f1e664197 playSound("mus_diegetic_prison_pa_stop_ccap");
    self.var_4256497f1e664197 utility::delaycall(0.5, &delete);
  }

  self notify(#"hash_50692d8db45bbd48");
}

function private function_856bd859adb412e7() {
  self endon(#"hash_50692d8db45bbd48");

  if(!isDefined(self.var_4256497f1e664197)) {
    self.var_4256497f1e664197 = spawn("script_origin", self.s_attractor.origin);
    waitframe();
    self.var_4256497f1e664197 stopsounds();
  }

  self.var_4256497f1e664197 playSound("mus_diegetic_prison_pa", undefined, self.var_4256497f1e664197);
  var_92777c38b4ad0d31 = lookupsoundlength("mus_diegetic_prison_pa");
  wait utility::function_6f5d2e1f1ff70482(var_92777c38b4ad0d31);
  self.var_4256497f1e664197 playSound("mus_diegetic_prison_pa_stop_ccap");
  self notify(#"hash_bb5aec48baa340a5");
  self.interact notify(#"hash_bb5aec48baa340a5");
}

function private function_739452571c202832(attractor, zombie) {
  if(!isalive(zombie) || !isDefined(attractor)) {
    return false;
  }

  if(zombie utility::ent_flag("scene_active")) {
    return false;
  }

  if(zombie.stealth_bsmstate == 3) {
    return false;
  }

  var_2f17175b25d497ef = undefined;

  if(isDefined(level.var_5a646ea8e8b153df)) {
    var_2f17175b25d497ef = namespace_3e6626bdf8d0fbba::function_45725eed211aafdf(attractor.source.origin);

    if(isDefined(var_2f17175b25d497ef) && !ispointinvolume(zombie.origin, var_2f17175b25d497ef)) {
      return false;
    }
  }

  return true;
}

function function_3cb447f505c14bff() {}

function function_5b3bf3653946497f(var_a759d1c9d0c68414, var_b60496d5b429ae0f) {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");

  if(level utility::flag("flag_" + var_a759d1c9d0c68414)) {
    return;
  }

  level utility::flag_set("flag_" + var_a759d1c9d0c68414);

  if(isDefined(var_b60496d5b429ae0f)) {
    if(level utility::flag(var_b60496d5b429ae0f)) {
      return;
    }
  }

  var_e4193c75a00541a4 = namespace_3e6626bdf8d0fbba::get_scriptable(var_a759d1c9d0c68414);
  var_e4193c75a00541a4.var_f5946bfb452a4b28 = 0;
  var_10edfd0e93fbe1c5 = utility::getStruct(var_e4193c75a00541a4.target, "targetname");
  var_6d969104d66ee8b = utility::spawn_script_origin(var_10edfd0e93fbe1c5.origin, (0, 0, 0));
  var_6d969104d66ee8b.s_attractor = var_10edfd0e93fbe1c5;
  var_6d969104d66ee8b.var_e9dc59d1eef93915 = var_e4193c75a00541a4 function_5a2ff6736970b952();
  var_6d969104d66ee8b.interact = var_e4193c75a00541a4;
  var_e4193c75a00541a4.var_6d969104d66ee8b = var_6d969104d66ee8b;
  waitframe();
  var_6d969104d66ee8b function_63c4099068ed5da5(0, 0);
  interact = interaction::function_2558ae94964fd952(var_e4193c75a00541a4, &function_89c45ed7ea9581a5);

  if(isDefined(var_b60496d5b429ae0f)) {
    level utility::flag_wait(var_b60496d5b429ae0f);
    var_6d969104d66ee8b function_63c4099068ed5da5(0, 0);
    waitframe();
    var_e4193c75a00541a4.var_d8e3b07237845727 = [];
    var_e4193c75a00541a4.var_ac8ffcf4a10f3e6d = [];
    var_e4193c75a00541a4.var_9718e0be9c5d54dd = [];
    level.interacts = arrayremove(level.interacts, var_e4193c75a00541a4);
    var_6d969104d66ee8b thread function_9d7874e719633313();
  }
}

function private function_9d7874e719633313() {
  self endon(#"death");
  self.var_711e3c9a288e87ff = 0;
  wait 0.1;

  if(isDefined(self.var_e9dc59d1eef93915)) {
    foreach(shower in self.var_e9dc59d1eef93915) {
      shower utility::function_7c10ea82c1e305b8("base", "stop_use");
    }
  }

  if(isDefined(self.zombie_attractor)) {
    zombie_attractor_manager::remove_attractor(self.zombie_attractor);
  }

  self notify(#"hash_d7066aa7b7a401e0");
  self notify(#"hash_545789bc5375e93d");
  waitframe();
  self delete();
}

function private function_5a2ff6736970b952() {
  scriptables = namespace_3e6626bdf8d0fbba::function_eaeca15280e0ec7e(self.script_noteworthy);
  return scriptables;
}

function private function_89c45ed7ea9581a5(player) {
  thread function_fbbcf81be568795();
}

function private function_fbbcf81be568795() {
  if(!self.var_f5946bfb452a4b28) {
    utility::function_7c10ea82c1e305b8("base", "opening");
    self notify(#"hash_7a9e0ad738f67405");
    wait 1;

    if(isDefined(self.script_flag_set)) {
      level utility::flag_set(self.script_flag_set);
    }

    waitframe();
    self.var_6d969104d66ee8b function_63c4099068ed5da5(1);
    self.var_f5946bfb452a4b28 = 1;
    thread function_b861e60377c4c1c3();

    iprintlnbold("<dev string:x228>" + self.targetname);

    return;
  }

  utility::function_7c10ea82c1e305b8("base", "closing");
  self notify(#"shower_off");
  wait 1;

  if(isDefined(self.script_flag_set)) {
    level utility::flag_clear(self.script_flag_set);
  }

  waitframe();
  self.var_6d969104d66ee8b function_63c4099068ed5da5(0);
  self.var_f5946bfb452a4b28 = 0;

  iprintlnbold("<dev string:x240>" + self.targetname);
}

function private function_b861e60377c4c1c3() {
  self endon(#"death", #"shower_off");
  wait 60;

  if(!isDefined(self) || !self.var_f5946bfb452a4b28) {
    return;
  }

  utility::function_7c10ea82c1e305b8("base", "closing");

  if(isDefined(self.script_flag_set)) {
    level utility::flag_clear(self.script_flag_set);
  }

  waitframe();
  self.var_6d969104d66ee8b function_63c4099068ed5da5(0);
  self.var_f5946bfb452a4b28 = 0;

  iprintlnbold("<dev string:x259>" + self.targetname);
}

function private function_63c4099068ed5da5(var_762f5d19a53f7c0, var_92a44d3167f273a9 = 1200, var_5a9b96e9891bfe34) {
  if(!isDefined(self)) {
    return;
  }

  self endon(#"death", #"hash_545789bc5375e93d");

  if(isDefined(self.s_attractor.radius)) {
    var_92a44d3167f273a9 = self.s_attractor.radius;
  }

  if(!isDefined(var_5a9b96e9891bfe34)) {
    var_7d16a604460f8255 = &function_5646ba5fd88204a2;
  }

  if(var_762f5d19a53f7c0) {
    if(isDefined(self.var_e9dc59d1eef93915)) {
      foreach(shower in self.var_e9dc59d1eef93915) {
        shower utility::function_7c10ea82c1e305b8("base", "in_use");
      }
    }

    player_team = namespace_3e6626bdf8d0fbba::function_29dfb8ef412360e0();
    self.zombie_attractor = zombie_attractor_manager::add_attractor(self.s_attractor, 3, var_92a44d3167f273a9, undefined, undefined, var_7d16a604460f8255, undefined, player_team, 1);
    var_fc48cc6608c8d82c = utility::getStructArray(self.s_attractor.target, "targetname");
    var_fc48cc6608c8d82c = arrayrandomize(var_fc48cc6608c8d82c);
    zombie_attractor_manager::function_a46b4b348405aec3(self.zombie_attractor, var_fc48cc6608c8d82c);
    zombie_attractor_manager::function_ea904f9d6d3b3609(self.zombie_attractor, 9000);
    wait 0.1;
    self notify(#"hash_326f1c799e24545e");
    self.var_711e3c9a288e87ff = 1;
    return;
  }

  self.var_711e3c9a288e87ff = 0;
  wait 0.1;

  if(isDefined(self.var_e9dc59d1eef93915)) {
    foreach(shower in self.var_e9dc59d1eef93915) {
      shower utility::function_7c10ea82c1e305b8("base", "stop_use");
    }
  }

  if(isDefined(self.zombie_attractor)) {
    zombie_attractor_manager::remove_attractor(self.zombie_attractor);
  }

  self notify(#"hash_d7066aa7b7a401e0");
}

function private function_5646ba5fd88204a2(attractor, zombie) {
  if(!isalive(zombie) || !isDefined(attractor)) {
    return false;
  }

  if(zombie utility::ent_flag("scene_active")) {
    return false;
  }

  if(zombie.stealth_bsmstate == 3) {
    return false;
  }

  var_2f17175b25d497ef = undefined;

  if(isDefined(level.var_5a646ea8e8b153df)) {
    var_2f17175b25d497ef = namespace_3e6626bdf8d0fbba::function_45725eed211aafdf(attractor.source.origin);

    if(isDefined(var_2f17175b25d497ef) && !ispointinvolume(zombie.origin, var_2f17175b25d497ef)) {
      return false;
    }
  }

  return true;
}