/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_411a06a4123d346.gsc
*********************************************/

#using script_148f412c569f3293;
#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2399696a9d953451;
#using script_2ac9beb1e2a3768f;
#using script_34b50456e3922412;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\mp_agent;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\supers;

#namespace namespace_f6592da7cc080d6f;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_d65c6c5a18adf450", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_GEMINI_NM_2";
  activity_common::registeractivitytype("OB_GEMINI_NM_2", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_NM_2", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_NM_2", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_NM_2", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_GEMINI_NM_2");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_d9aa246a2cd18b18();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  level.request_ids = [];

  if(!ob::nightmare()) {
    activity_instance waittill(#"_never_");
  }

  activity_instance thread function_74558de0340b871();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function player_joined_activity(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;

  foreach(player in player_list) {
    activity_instance thread player_setup(player);
  }
}

function function_7b253d2a921e4cbd() {}

function player_setup(player) {
  if(isDefined(level.var_3f03988b3b665431)) {
    player thread ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_nm_oscar", level.var_3f03988b3b665431);
  }
}

function function_d9aa246a2cd18b18() {}

function function_74558de0340b871() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.var_bd2748e149a8024b = self;
  level.var_d94a8b418a9c1345 = self;
  level.var_a84a0b127c7aae01 = "OB_GEMINI_NM_2";
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("struct_nm_medkit_surface", "flag_nm_surface_complete", 1);
  level._effect["enemy_vfx"] = loadfxasset("vfx_sat_wc_ai_cradle_spawn_burst_med_01");
  level._effect["sag_boss_sniper_laser"] = loadfxasset("vfx_sat_ob_sag_prya_red_laser_beam");
  level._effect["sag_boss_sniper_trail"] = loadfxasset("vfx_sat_ob_sag_prya_tracer_largebolt_w");
  level._effect["sag_boss_sniper_glint"] = loadfxasset("vfx_sat_sag_boss_sniper_glint");
  level._effect["laser_spawn_vfx"] = loadfxasset("vfx_sat_levels_wc_cradle_site_laser");
  level._effect["generator_beam"] = loadfxasset("vfx_sat_saw_avalon_cradle_warp_portal_sky_beam");
  level._effect["generator_death"] = loadfxasset("vfx_sat_levels_wc_cradle_site_clean_blast");
  struct = utility::getStruct("struct_gemini_nm_surface", "targetname");
  namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(struct.origin, "super_shadow_break", "super_bubble_shield", #"default");
  level thread function_32933cab1973cfac();
  level thread function_408429116b648423();
  utility::add_fx("spawn_smoke", "vfx_sat_mp_ob_gem_cradle_tornado_rot_1");
  namespace_f2edc2f859db17b9::function_1f2648b3b22d9816(undefined, "nm_overlord_glich_start");
  function_c2b923b6006ba6b0();
  namespace_f2edc2f859db17b9::function_84459efff01fab5f();
  level utility::flag_set("flag_tower_defense_done");
  function_4f7da061c4acfc33();
  namespace_f2edc2f859db17b9::nightmare_teleport("OB_GEMINI_NM_3");
  level thread namespace_f2edc2f859db17b9::function_5dd43e7cb0682d57("struct_gemini_nm_surface_br", "OB_GEMINI_NM_3");
  level utility::flag_set("flag_nm_surface_complete");
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_88ad102ec71cd48e() {
  start_radius = 4096;
  radius = 800;
  close_time = 5;
  struct = utility::getStruct("struct_gemini_nm_surface_br", "targetname");
  var_17c94bd4556610bb = struct.origin;
  circle = namespace_f2edc2f859db17b9::function_21689e5c8bddd87c(var_17c94bd4556610bb, start_radius);
  circle brcirclemoveTo(var_17c94bd4556610bb[0], var_17c94bd4556610bb[1], radius, close_time);
  level thread namespace_f2edc2f859db17b9::function_1ba5643bacfcc530(circle, var_17c94bd4556610bb, var_17c94bd4556610bb, start_radius, radius, close_time);
  level utility::flag_wait("flag_tower_defense_done");
  circle endon(#"hash_13f6e13328c0a077");
  waitframe();
  start_radius = 800;
  radius = 1000;
  close_time = 5;
  circle brcirclemoveTo(var_17c94bd4556610bb[0], var_17c94bd4556610bb[1], radius, close_time);
  level thread namespace_f2edc2f859db17b9::function_1ba5643bacfcc530(circle, var_17c94bd4556610bb, var_17c94bd4556610bb, start_radius, radius, close_time);
  level utility::flag_wait("oscar_phase_01");

  if(isDefined(level.var_3f03988b3b665431)) {
    start_radius = 1000;
    radius = 800;
    close_time = 5;
    circle brcirclemoveTo(var_17c94bd4556610bb[0], var_17c94bd4556610bb[1], radius, close_time);
    level thread namespace_f2edc2f859db17b9::function_1ba5643bacfcc530(circle, var_17c94bd4556610bb, var_17c94bd4556610bb, start_radius, radius, close_time);
    level utility::flag_wait_any("flag_sniper_boss_done", "flag_oscar_boss_done");
  }

  level utility::flag_wait("oscar_phase_02");

  if(isDefined(level.var_3f03988b3b665431)) {
    start_radius = 800;
    radius = 500;
    close_time = 5;
    circle brcirclemoveTo(var_17c94bd4556610bb[0], var_17c94bd4556610bb[1], radius, close_time);
    level thread namespace_f2edc2f859db17b9::function_1ba5643bacfcc530(circle, var_17c94bd4556610bb, var_17c94bd4556610bb, start_radius, radius, close_time);
    level utility::flag_wait_any("flag_sniper_boss_done", "flag_oscar_boss_done");
  }

  level notify(#"stop_circle");

  if(isDefined(circle)) {
    if(isDefined(circle.mapcircle)) {
      circle game_utility::questcircle_delete();
    }

    circle delete();
  }
}

function function_408429116b648423() {
  level thread function_45eea0d98eda2f5b();
  level thread function_dbdfa4ab004f4b67();
}

function function_dbdfa4ab004f4b67() {
  level utility::flag_wait("flag_defense_goal_destroyed_2");

  if(!level utility::flag("flag_tower_defense_done")) {
    struct = utility::getStruct("struct_nm_defend_goal_attractor_2", "targetname");
    var_fde6448cc9f761c7 = mp_agent::spawnnewagentaitype("sat_spawner_zombie_mimic_hvt_ob", struct.origin, (0, 0, 0), "team_two_hundred");
    var_fde6448cc9f761c7 thread namespace_f2edc2f859db17b9::function_e86240e66825cb9("flag_tower_defense_done");
  }
}

function function_45eea0d98eda2f5b() {
  level utility::flag_wait("flag_defense_goal_destroyed");

  if(!level utility::flag("flag_tower_defense_done")) {
    struct = utility::getStruct("struct_nm_defend_goal_attractor", "targetname");
    var_fde6448cc9f761c7 = mp_agent::spawnnewagentaitype("sat_spawner_zombie_mimic_hvt_ob", struct.origin, (0, 0, 0), "team_two_hundred");
    var_fde6448cc9f761c7 thread namespace_f2edc2f859db17b9::function_e86240e66825cb9("flag_tower_defense_done");
  }
}

function function_c2b923b6006ba6b0() {
  level utility::flag_set("flag_tower_defense");
  level.var_6300fea966601734 = [12, 16, 20, 24];
  level.var_193d16d74af520ea = 0.5;
  level.var_3e32ff3121dd8dbf = level.players.size * 72;
  namespace_f2edc2f859db17b9::function_dedbe8ae66600dd7("nm_overlord_br_start", "nm_wave_threat_start");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_21b2ae1c009d406e");
  level utility::flag_set("flag_killcount_event");
  function_a25acb62ddab20e2("nm_minion_zombie", 1);
  var_3cfb25919f56dcd1 = 600;
  ob_story_mission_utils::function_52b66f28b690b7cd(var_3cfb25919f56dcd1);
  level thread namespace_f2edc2f859db17b9::function_87419a1eee31a836(var_3cfb25919f56dcd1);
  level.var_bf854f45c48b4f6f = 0;
  level thread function_88ad102ec71cd48e();
  wait 5;

  if(level.var_3e32ff3121dd8dbf <= 100) {
    level.var_d94a8b418a9c1345 ob_story_mission_utils::function_315d79883d962ba7(level.var_bf854f45c48b4f6f, level.var_3e32ff3121dd8dbf);
  } else {
    fraction = level.var_bf854f45c48b4f6f / level.var_3e32ff3121dd8dbf;
    percent = int(fraction * 100);
    level.var_d94a8b418a9c1345 ob_story_mission_utils::function_315d79883d962ba7(percent, 100);
  }

  thread function_7f67b328bb3a2b60();

  while(level.var_bf854f45c48b4f6f < level.var_3e32ff3121dd8dbf) {
    waitframe();
  }

  level utility::flag_set("flag_stop_beam");
  level utility::flag_clear("flag_killcount_event");
  level utility::flag_set("flag_tower_defense_done");
  level utility::flag_clear("flag_tower_defense");
  level notify(#"hash_aefc5c470125baf8");
  waitframe();
  wait 3;
  namespace_f2edc2f859db17b9::function_8ceb8d68eef92e5c(undefined, "nm_wave_threat_end");
  function_a25acb62ddab20e2("nm_minion_zombie", 0);
}

function function_7f67b328bb3a2b60() {
  level endon(#"hash_aefc5c470125baf8");
  level thread namespace_f2edc2f859db17b9::function_b6d3a782679229ae("struct_nm_surface_spawn_1", "flag_stop_wave_1");
  level thread function_69fd7cd14ea350cf("struct_nm_surface_spawn_1", "flag_stop_wave_1");
  level thread namespace_f2edc2f859db17b9::function_b6d3a782679229ae("struct_nm_surface_spawn_1", "flag_stop_wave_1", "laser_spawn_vfx");
  thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("encounter_gemini_nm_surface_activity", "flag_stop_wave_1");

  while(level.var_bf854f45c48b4f6f < level.var_3e32ff3121dd8dbf * 0.25) {
    waitframe();
  }

  level utility::flag_set("flag_stop_wave_1");
  level notify(#"hash_f8318a5d48451de5");
  namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_wave_threat_start");
  wait 3;
  level thread namespace_f2edc2f859db17b9::function_b6d3a782679229ae("struct_nm_surface_spawn_2", "flag_stop_wave_2");
  level thread function_69fd7cd14ea350cf("struct_nm_surface_spawn_2", "flag_stop_wave_2");
  level thread namespace_f2edc2f859db17b9::function_b6d3a782679229ae("struct_nm_surface_spawn_2", "flag_stop_wave_2", "laser_spawn_vfx");
  thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("encounter_gemini_nm_surface_activity_2", "flag_stop_wave_2");
  struct = utility::getStruct("struct_nm_surface_spawn_2", "targetname");
  var_fde6448cc9f761c7 = mp_agent::spawnnewagentaitype("sat_spawner_zombie_mangler_ob", struct.origin, struct.angles, "team_two_hundred");
  var_fde6448cc9f761c7 thread namespace_f2edc2f859db17b9::function_e86240e66825cb9("flag_tower_defense_done");

  while(level.var_bf854f45c48b4f6f < level.var_3e32ff3121dd8dbf * 0.5) {
    waitframe();
  }

  level utility::flag_set("flag_stop_wave_2");
  level thread namespace_f2edc2f859db17b9::function_b6d3a782679229ae("struct_nm_surface_spawn_3", "flag_stop_wave_3");
  level thread function_69fd7cd14ea350cf("struct_nm_surface_spawn_3", "flag_stop_wave_3");
  level thread namespace_f2edc2f859db17b9::function_b6d3a782679229ae("struct_nm_surface_spawn_3", "flag_stop_wave_3", "laser_spawn_vfx");
  level notify(#"hash_f8318a5d48451de5");
  namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_wave_threat_start");
  wait 3;
  thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("encounter_gemini_nm_surface_activity_3", "flag_stop_wave_3");

  while(level.var_bf854f45c48b4f6f < level.var_3e32ff3121dd8dbf * 0.75) {
    waitframe();
  }

  level utility::flag_set("flag_stop_wave_3");
  level thread namespace_f2edc2f859db17b9::function_b6d3a782679229ae("struct_nm_surface_spawn_4a", "flag_tower_defense_done");
  level thread function_69fd7cd14ea350cf("struct_nm_surface_spawn_4a", "flag_tower_defense_done");
  level thread namespace_f2edc2f859db17b9::function_b6d3a782679229ae("struct_nm_surface_spawn_4a", "flag_tower_defense_done", "laser_spawn_vfx");
  level thread namespace_f2edc2f859db17b9::function_b6d3a782679229ae("struct_nm_surface_spawn_4b", "flag_tower_defense_done");
  level thread function_69fd7cd14ea350cf("struct_nm_surface_spawn_4b", "flag_tower_defense_done");
  level thread namespace_f2edc2f859db17b9::function_b6d3a782679229ae("struct_nm_surface_spawn_4b", "flag_tower_defense_done", "laser_spawn_vfx");
  level notify(#"hash_f8318a5d48451de5");
  namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_wave_threat_start");
  wait 3;
  thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("encounter_gemini_nm_surface_activity_4", "flag_tower_defense_done");
  struct = utility::getStruct("struct_nm_surface_spawn_4a", "targetname");
  var_fde6448cc9f761c7 = mp_agent::spawnnewagentaitype("sat_spawner_zombie_mangler_ob", struct.origin, struct.angles, "team_two_hundred");
  var_fde6448cc9f761c7 thread namespace_f2edc2f859db17b9::function_e86240e66825cb9("flag_tower_defense_done");
}

function function_69fd7cd14ea350cf(var_dc6a4b4b351da087, var_5ef721c0a6115cda) {
  var_ad0e9d3a09d4bfb7 = utility::getStruct(var_dc6a4b4b351da087, "targetname");

  if(!isDefined(var_ad0e9d3a09d4bfb7)) {
    return;
  }

  loop_sound = snd::play("evt_gemini_spawn_beam_lp", var_ad0e9d3a09d4bfb7.origin + (0, 0, 100));
  level utility::flag_wait(var_5ef721c0a6115cda);
  snd::stop(loop_sound);
}

function function_dd0ca23209211df7(var_3d951ffb93d4309a, z_offset = 128) {
  snd::play("evt_nm_defend_canister_transition", var_3d951ffb93d4309a + (0, 0, z_offset));
}

function function_e13d49e1c3ca50e9(ent, z_offset = 128, delay = 0) {
  if(delay > 0) {
    wait delay;
  }

  if(!isDefined(ent)) {
    return;
  }

  snd::play("evt_nm_defend_canister_transition", ent.origin + (0, 0, z_offset));
}

function function_32933cab1973cfac() {
  move_time = 10;
  var_522a0d096cf619db = getEnt("struct_nm_defend_goal_model", "targetname");
  var_522a0e096cf61c0e = getEnt("struct_nm_defend_goal_model_2", "targetname");

  if(isDefined(var_522a0d096cf619db)) {
    level thread function_e13d49e1c3ca50e9(var_522a0d096cf619db, 128, 8);
  }

  if(isDefined(var_522a0e096cf61c0e)) {
    level thread function_e13d49e1c3ca50e9(var_522a0e096cf61c0e, 128, 8);
  }

  var_b8c57a4a7aa22e4c = getEntArray("nm_defend_goal", "script_noteworthy");

  foreach(piece in var_b8c57a4a7aa22e4c) {
    if(issubstr(piece.targetname, "clip")) {
      piece.origin += (0, 0, 1024);
      continue;
    }

    piece movez(1024, move_time);
  }

  waitframe();

  foreach(piece in var_b8c57a4a7aa22e4c) {
    if(issubstr(piece.targetname, "clip")) {
      piece disconnectPaths();
    }
  }

  var_b8c57a4a7aa22e4c = getEntArray("nm_defend_goal_2", "script_noteworthy");

  foreach(piece in var_b8c57a4a7aa22e4c) {
    if(issubstr(piece.targetname, "clip")) {
      piece.origin += (0, 0, 1024);
      continue;
    }

    piece movez(1024, move_time);
  }

  waitframe();

  foreach(piece in var_b8c57a4a7aa22e4c) {
    if(issubstr(piece.targetname, "clip")) {
      piece disconnectPaths();
    }
  }

  wait move_time;
  level thread function_403b979712702f40("goal_1", 1);
  level thread function_403b979712702f40("goal_2", 2);
}

function function_403b979712702f40(goal, var_520c9934b18378df) {
  if(goal == "goal_1") {
    var_e5fb6af771945433 = "struct_nm_defend_goal";
    var_146b85126df38821 = "struct_nm_defend_goal_attackpoint";
    var_ad19ffcfa2642b0 = "struct_nm_defend_goal_attractor";
    model_name = "struct_nm_defend_goal_model";
    var_cdb665c03b873a33 = "flag_defense_goal_destroyed";
    var_b062002063ae19e6 = "nm_defend_goal";
  } else {
    var_e5fb6af771945433 = "struct_nm_defend_goal_2";
    var_146b85126df38821 = "struct_nm_defend_goal_attackpoint_2";
    var_ad19ffcfa2642b0 = "struct_nm_defend_goal_attractor_2";
    model_name = "struct_nm_defend_goal_model_2";
    var_cdb665c03b873a33 = "flag_defense_goal_destroyed_2";
    var_b062002063ae19e6 = "nm_defend_goal_2";
  }

  goal_struct = utility::getStruct(var_e5fb6af771945433, "targetname");
  var_c81e88e3869679e1 = utility::getStructArray(var_146b85126df38821, "targetname");
  attractor = utility::getStruct(var_ad19ffcfa2642b0, "targetname");
  goal_struct.model = getEnt(model_name, "targetname");
  goal_struct.model hudoutlineenable("outline_nodepth_cyan");
  goal_struct.model setCanDamage(1);
  goal_struct.model.health = 60000;

  if(level.players.size == 1) {
    goal_struct.model.health = 80000;
  }

  player_team = level.players[0].team;
  goal_struct.attractor = zombie_attractor_manager::add_attractor(attractor, 2, 15000, 1, undefined, &function_c3feb48178878d07, undefined, player_team);
  zombie_attractor_manager::function_a46b4b348405aec3(goal_struct.attractor, var_c81e88e3869679e1);
  zombie_attractor_manager::function_e8b05e26d8b2ede(goal_struct.attractor, goal_struct.model);
  goal_struct childthread function_72a328ee4b48a09f(goal_struct.attractor, var_c81e88e3869679e1, 0, var_cdb665c03b873a33, var_b062002063ae19e6, var_520c9934b18378df);
  level utility::flag_wait_any(var_cdb665c03b873a33, "flag_tower_defense_done");
  level notify(var_cdb665c03b873a33);
  zombie_attractor_manager::remove_attractor(attractor);

  if(isDefined(goal_struct.model)) {
    goal_struct.model hudoutlinedisable();
  }

  objidpoolmanager::objective_show_progress(goal_struct.var_8b62fd58e8d7b214, 0);
  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_db37c902cddcf209(goal_struct.var_8b62fd58e8d7b214);

  if(level utility::flag("flag_tower_defense_done") && isDefined(goal_struct.model)) {
    goal_struct.model hudoutlinedisable();
    function_dd0ca23209211df7(goal_struct.model.origin, 128);
    goal_struct.model movez(-1024, 10);
    wait 5;
    var_b8c57a4a7aa22e4c = getEntArray(var_b062002063ae19e6, "script_noteworthy");

    foreach(piece in var_b8c57a4a7aa22e4c) {
      if(issubstr(piece.targetname, "clip")) {
        piece connectpaths();
        waitframe();
        piece delete();
      }
    }

    return;
  }

  if(isDefined(goal_struct.model)) {
    goal_struct.model delete();
  }

  var_b8c57a4a7aa22e4c = getEntArray(var_b062002063ae19e6, "script_noteworthy");

  foreach(piece in var_b8c57a4a7aa22e4c) {
    if(issubstr(piece.targetname, "clip")) {
      piece connectpaths();
      waitframe();
      piece delete();
    }
  }
}

function function_c3feb48178878d07(attractor, zombie) {
  low_classname = tolower(zombie.classname);

  if(!issubstr(low_classname, "zombie_base")) {
    return 0;
  }

  if(level utility::flag("flag_tower_defense_done")) {
    return 0;
  }

  if(isDefined(level.players)) {
    player = function_47c86977a18df38b(level.players, zombie.origin, 3500);
    var_acfc650bbc746415 = 100;

    if(isDefined(player) && distance2dsquared(zombie.origin, player.origin) + var_acfc650bbc746415 < distance2dsquared(zombie.origin, attractor.source.origin)) {
      return 0;
    }
  }

  if(isDefined(zombie.var_bd22ba6c600a23a3)) {
    return 0;
  }

  if(isalive(zombie) && isDefined(attractor)) {
    return 1;
  }
}

function function_72a328ee4b48a09f(attractor, var_c81e88e3869679e1, var_6af945c8e95c7e11, var_cdb665c03b873a33, var_b062002063ae19e6, var_520c9934b18378df) {
  self.model endon(#"destroyed");
  level endon(var_cdb665c03b873a33);
  max_health = self.model.health;
  self.var_8b62fd58e8d7b214 = level.var_d94a8b418a9c1345 ob_story_mission_utils::function_b9cb179f9577f32a(self.model.origin, 160, undefined, "sat_ob_objectivemarker_location");
  objidpoolmanager::objective_show_progress(self.var_8b62fd58e8d7b214, 1);
  objidpoolmanager::objective_set_progress(self.var_8b62fd58e8d7b214, 1);
  level.var_d94a8b418a9c1345 namespace_261e6593c1f614bf::function_d84701041f6f95c2(var_520c9934b18378df, 100, 100);

  while(true) {
    self.model waittill(#"damage", amount, attacker, direction, point, damage_type, modelname, tagname, partname, idflags, objweapon);

    if(isPlayer(attacker)) {
      continue;
    }

    self.model.health -= amount;

    if(self.model.health <= 0) {
      break;
    }

    ratio = self.model.health / max_health;
    percent = clamp(ratio * 100, 0, 100);
    level.var_d94a8b418a9c1345 namespace_261e6593c1f614bf::function_d84701041f6f95c2(var_520c9934b18378df, int(percent), 100);
    objidpoolmanager::objective_set_progress(self.var_8b62fd58e8d7b214, ratio);

    iprintln("<dev string:x24>" + string(self.model.health));

    self.model notify(#"hash_98a30199d21a9b0b");
  }

  level.var_d94a8b418a9c1345 namespace_261e6593c1f614bf::function_d84701041f6f95c2(var_520c9934b18378df, 0, 100);
  self.var_9080ef8ca0ff19ef = 1;
  playFX(level._effect["generator_death"], self.model.origin);
  level utility::flag_set("flag_stop_beam");
  level utility::flag_set(var_cdb665c03b873a33);
}

function function_cb6dbc1d33ee48fa() {
  self show();

  if(!isDefined(self.var_740415965a2eb2ba)) {
    self.var_740415965a2eb2ba = utility::function_1808878d1c511ce8(self.origin, self.angles);
    self.var_740415965a2eb2ba linkTo(self);
  }

  if(isDefined(self.var_3cc0f79e91e77927)) {
    snd::stop(self.var_3cc0f79e91e77927, 0.1);
    self.var_3cc0f79e91e77927 = undefined;
  }

  self.var_3cc0f79e91e77927 = snd::play("evt_nm_ufo_lp", level.var_e9826a04dfff266a);
  s_ufo_spawn_in = utility::getStruct("s_ufo_spawn_in", "targetname");
  self moveTo(s_ufo_spawn_in.origin, 2);
  self waittill(#"movedone");
  s_ufo_spawn_low = utility::getStruct("s_ufo_spawn_low", "targetname");
  self moveTo(s_ufo_spawn_low.origin, 1);
  self waittill(#"movedone");
  thread function_eea0ce21e1489174();
  wait 2;
  level utility::flag_set("flag_oscar_spawn_start");
  level utility::flag_wait("flag_oscar_spawn_done");
  s_ufo_spawn_exit = utility::getStruct("s_ufo_spawn_exit", "targetname");
  self moveTo(s_ufo_spawn_exit.origin, 1);
  self waittill(#"movedone");

  if(isDefined(self.var_3cc0f79e91e77927)) {
    snd::stop(self.var_3cc0f79e91e77927, 0.15);
    self.var_3cc0f79e91e77927 = undefined;
  }

  self stopsounds();
  self hide();
}

function function_eea0ce21e1489174() {
  var_8bccb506331c9fb7 = undefined;
  var_eaada132213b266d = undefined;
  playFXOnTag(level._effect["generator_beam"], level.var_e9826a04dfff266a, "tag_origin");
  snd::play("evt_nm_ufo_blue_beam_start", level.var_e9826a04dfff266a);
  var_1a50139d1253293f = level.var_e9826a04dfff266a.origin;
  var_c6531ff1dcfd79aa = physicstrace(var_1a50139d1253293f, var_1a50139d1253293f + (0, 0, -2500));
  var_45ee8847de0206c3 = var_c6531ff1dcfd79aa + (0, 0, 24);
  var_eaada132213b266d = utility::function_1808878d1c511ce8(var_45ee8847de0206c3);
  snd::play("evt_nm_ufo_blue_beam_start", var_eaada132213b266d);
  var_8bccb506331c9fb7 = snd::play("evt_nm_ufo_blue_beam_lp", var_eaada132213b266d);
  level utility::flag_wait("flag_oscar_spawn_done");
  stopFXOnTag(level._effect["generator_beam"], level.var_e9826a04dfff266a, "tag_origin");

  if(isDefined(var_8bccb506331c9fb7)) {
    snd::stop(var_8bccb506331c9fb7, 0.1);
  }

  if(isDefined(var_eaada132213b266d)) {
    var_eaada132213b266d stopsounds();
    var_eaada132213b266d delete();
  }
}

function function_e084c690ff5aeaf() {
  var_676f6b7890b418cf = self;
  var_bf1316595b384341 = var_676f6b7890b418cf.health;
  var_46d1b44fc5e4eb7b = 5;
  level.var_abbebdb114e4f57f = 1;

  while(isalive(var_676f6b7890b418cf)) {
    var_676f6b7890b418cf waittill(#"damage");

    while(level.var_abbebdb114e4f57f < var_46d1b44fc5e4eb7b + 1) {
      var_1b427daee5caa57c = var_bf1316595b384341 - var_bf1316595b384341 / var_46d1b44fc5e4eb7b * level.var_abbebdb114e4f57f;

      while(var_676f6b7890b418cf.health > var_1b427daee5caa57c) {
        waitframe();
      }

      var_676f6b7890b418cf notify(#"hash_6cd38ca88a606a31");
      level.var_abbebdb114e4f57f++;
    }
  }
}

function function_f5237780dd76c517() {
  level.var_3f03988b3b665431 endon(#"death");
  level thread function_5009c4789c0cec7e();
  max_health = level.var_3f03988b3b665431.maxhealth;
  thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("encounter_gemini_nm_surface_boss", "oscar_phase_01");

  while(level.var_3f03988b3b665431.health > max_health * 0.66) {
    waitframe();
  }

  level utility::flag_set("oscar_phase_01");
  thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("encounter_gemini_nm_surface_boss_2", "oscar_phase_02");

  while(level.var_3f03988b3b665431.health > max_health * 0.33) {
    waitframe();
  }

  level utility::flag_set("oscar_phase_02");
  thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("encounter_gemini_nm_surface_boss_3", "flag_oscar_boss_done");
}

function function_5009c4789c0cec7e() {
  level.var_3f03988b3b665431 endon(#"death");
  max_health = level.var_3f03988b3b665431.maxhealth;
  level thread function_43d1d75cc52622cf(0.9);
  level thread function_43d1d75cc52622cf(0.8);
  level thread function_43d1d75cc52622cf(0.7);
  level thread function_43d1d75cc52622cf(0.6);
  level thread function_43d1d75cc52622cf(0.5);
  level thread function_43d1d75cc52622cf(0.4);
  level thread function_43d1d75cc52622cf(0.3);
  level thread function_43d1d75cc52622cf(0.2);
  level thread function_43d1d75cc52622cf(0.1);
}

function function_43d1d75cc52622cf(value) {
  level.var_3f03988b3b665431 endon(#"death");
  max_health = level.var_3f03988b3b665431.maxhealth;

  while(level.var_3f03988b3b665431.health > max_health * value) {
    waitframe();
  }

  level thread namespace_f2edc2f859db17b9::function_3b33d641fd3a8730(level.var_3f03988b3b665431);
}

function function_93b119c7db94b888() {
  m_oscar_ufo = getEnt("m_oscar_ufo", "targetname");
  m_oscar_ufo notify(#"hash_8ca490ff1d96b5c8");
  function_f75032908020663e(m_oscar_ufo);
  function_c2345841dbc9163b(m_oscar_ufo);
  struct_nm_ufo_attack_start = utility::getStruct("struct_nm_ufo_attack_start", "targetname");
  s_ufo_spawn_exit = utility::getStruct("s_ufo_spawn_exit", "targetname");
  var_e52843286f269826 = utility::getStructArray("struct_nm_ufo_attack_pos", "targetname");
  m_oscar_ufo function_282e7e6d7e2ae3fa(struct_nm_ufo_attack_start, var_e52843286f269826, s_ufo_spawn_exit);
}

function function_93b11cc7db94bf21() {
  m_oscar_ufo = getEnt("m_oscar_ufo", "targetname");
  m_oscar_ufo show();
  struct_nm_ufo_attack_start = utility::getStruct("struct_nm_ufo_attack_start", "targetname");
  s_ufo_spawn_exit = utility::getStruct("s_ufo_spawn_exit", "targetname");
  var_e52843286f269826 = utility::getStructArray("struct_nm_ufo_attack_pos", "targetname");
  s_ufo_spawn_low = utility::getStruct("s_ufo_spawn_low", "targetname");
  m_oscar_ufo moveTo(s_ufo_spawn_low.origin, 0.5);
  m_oscar_ufo waittill(#"movedone");
  playFXOnTag(level._effect["laser_spawn_vfx"], level.var_e9826a04dfff266a, "tag_origin");
  playFXOnTag(level._effect["spawn_smoke"], level.var_e9826a04dfff266a, "tag_origin");
  m_oscar_ufo thread function_cee63f409b6d6b51();
  level utility::flag_wait("flag_oscar_boss_done");
  stopFXOnTag(level._effect["laser_spawn_vfx"], level.var_e9826a04dfff266a, "tag_origin");
  stopFXOnTag(level._effect["spawn_smoke"], level.var_e9826a04dfff266a, "tag_origin");
  s_ufo_spawn_exit = utility::getStruct("s_ufo_spawn_exit", "targetname");
  m_oscar_ufo moveTo(s_ufo_spawn_exit.origin, 1);
  m_oscar_ufo waittill(#"movedone");
  m_oscar_ufo stopsounds();
  m_oscar_ufo delete();
}

function function_4f7da061c4acfc33() {
  m_oscar_ufo = getEnt("m_oscar_ufo", "targetname");
  struct_nm_oscar_beam_vfx = utility::getStruct("struct_nm_oscar_beam_vfx", "targetname");
  level.var_e9826a04dfff266a = utility::function_1808878d1c511ce8(struct_nm_oscar_beam_vfx.origin, struct_nm_oscar_beam_vfx.angles);
  level.var_e9826a04dfff266a linkTo(m_oscar_ufo);
  struct_nm_ufo_rocket_pods = utility::getStructArray("struct_nm_ufo_rocket_pods", "targetname");
  level.var_945112bc416d81df = [];

  foreach(var_a6c9cba31eda5656 in struct_nm_ufo_rocket_pods) {
    var_3ce452c1f4db236a = utility::function_1808878d1c511ce8(var_a6c9cba31eda5656.origin, var_a6c9cba31eda5656.angles);
    var_3ce452c1f4db236a linkTo(m_oscar_ufo);
    level.var_945112bc416d81df[level.var_945112bc416d81df.size] = var_3ce452c1f4db236a;
  }

  m_oscar_ufo thread function_685ff04ddf67bd8f();
  level utility::flag_wait("flag_oscar_spawn_start");
  var_ad30c944bbd232d7 = 1.5;
  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", var_ad30c944bbd232d7, undefined, level.players, undefined, undefined, 1);
  struct = utility::getStruct("struct_nm_oscar_spawn", "targetname");
  var_50f07c225d6f9cfc = utility::function_1808878d1c511ce8(struct.origin, struct.angles);
  level.var_3f03988b3b665431 = mp_agent::spawnnewagentaitype("sat_spawner_zombie_galileo_hvt_ob_nm", struct.origin, struct.angles, "team_two_hundred");
  level.var_3f03988b3b665431.ignoreall = 1;
  level.var_3f03988b3b665431.ignoreme = 1;
  level.var_3f03988b3b665431 setCanDamage(0);
  level.var_3f03988b3b665431 linkTo(var_50f07c225d6f9cfc);
  var_a0d105d8554af46c = utility::getStruct("s_ufo_spawn_beam", "targetname");
  n_speed = 1.2;
  var_50f07c225d6f9cfc moveTo(var_a0d105d8554af46c.origin, n_speed);
  var_50f07c225d6f9cfc waittill(#"movedone");
  level.var_3f03988b3b665431 unlink();
  var_50f07c225d6f9cfc delete();
  level.var_3f03988b3b665431 enabletraversals(0);
  level.var_3f03988b3b665431.ignoreall = 0;
  level.var_3f03988b3b665431.ignoreme = 0;
  level.var_3f03988b3b665431 setCanDamage(1);
  level.var_d94a8b418a9c1345.var_9be376218db54aba = "sat_ob_objectivemarker_nm_big_boss";
  level.var_d94a8b418a9c1345 thread namespace_f2edc2f859db17b9::function_71a629495c527f04(level.var_3f03988b3b665431);
  namespace_f2edc2f859db17b9::function_dedbe8ae66600dd7("nm_overlord_boss_start", "nm_miniboss_start");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_21b2b11c009d4587");
  ob_story_mission_utils::function_52b66f28b690b7cd(360);
  level thread namespace_f2edc2f859db17b9::function_87419a1eee31a836(360);
  level.var_6300fea966601734 = [6, 12, 18, 24];
  level.var_193d16d74af520ea = 1.5;
  level.var_3f03988b3b665431 function_2b73c207a1510b38(0.4);
  level.var_3f03988b3b665431 thread namespace_f2edc2f859db17b9::function_b83d12f9d8a34899(level.var_3f03988b3b665431.health, level.var_3f03988b3b665431.maxhealth, "ob_boss_nm_oscar");
  level utility::flag_set("flag_oscar_spawn_done");
  function_a25acb62ddab20e2("nm_minion_zombie", 1);
  thread function_f5237780dd76c517();
  level.var_3f03988b3b665431 waittill(#"death");
  function_a25acb62ddab20e2("nm_minion_zombie", 0);
  level utility::flag_set("oscar_phase_02");
  level utility::flag_set("flag_oscar_boss_done");
  level notify(#"hash_aefc5c470125baf8");
  wait 3;
  namespace_f2edc2f859db17b9::function_8ceb8d68eef92e5c("nm_overlord_boss_dead", "nm_miniboss_defeated");
}

function function_685ff04ddf67bd8f() {
  s_ufo_spawn_low = utility::getStruct("s_ufo_spawn_low", "targetname");
  self moveTo(s_ufo_spawn_low.origin, 1);
  self waittill(#"movedone");
  thread function_eea0ce21e1489174();
  wait 2;
  level utility::flag_set("flag_oscar_spawn_start");
}

function function_cee63f409b6d6b51() {
  level.var_3f03988b3b665431 endon(#"death");

  while(true) {
    for(i = 0; i < level.players.size; i++) {
      if(isalive(level.players[i]) && !function_33bf11a82b6db5f1(level.players[i])) {
        function_fd9564152eca84c1(level.players[i]);
      }
    }

    wait 3;
  }
}

function function_fd9564152eca84c1(player, var_bbf0fa162edd3ce6 = 4) {
  self endon(#"death");

  for(i = 0; i < var_bbf0fa162edd3ce6; i++) {
    start = level.var_e9826a04dfff266a.origin + (0, 600, 0);
    end = self.origin;
    childthread function_e095a87a96301902(start, end, player);
    wait randomfloatrange(0.5, 0.75);
  }
}

function function_e095a87a96301902(start, end, player) {
  if(isalive(player) && !function_33bf11a82b6db5f1(player)) {
    missile = magicbullet("sat_la_ztron_fireball_virgo_nm", start, end, level.var_3f03988b3b665431);
    missile endon(#"death");
    wait randomfloatrange(0.5, 0.75);

    if(isalive(player) && !function_33bf11a82b6db5f1(player)) {
      missile missile_settargetpos(player.origin);
    }
  }
}

function function_33bf11a82b6db5f1(player) {
  return player supers_mp::getcurrentsuperref() == "super_active_camo" && supers_mp::issuperinuse();
}

function function_2b73c207a1510b38(scalar) {
  if(isDefined(self)) {
    var_e160610e2a0a8062 = self.health;
    new_health = var_e160610e2a0a8062 * level.players.size * scalar;
    new_health = int(new_health);
    mp_agent::set_agent_health(new_health);
  }
}

function function_282e7e6d7e2ae3fa(start_struct, var_66ac51655007d64f, exit_struct) {
  self endon(#"hash_8ca490ff1d96b5c8");
  function_b82615428ce16544(self);
  self show();

  if(!isDefined(self.var_740415965a2eb2ba)) {
    self.var_740415965a2eb2ba = utility::function_1808878d1c511ce8(self.origin, self.angles);
    self.var_740415965a2eb2ba linkTo(self);
  }

  if(isDefined(self.var_3cc0f79e91e77927)) {
    snd::stop(self.var_3cc0f79e91e77927, 0.1);
    self.var_3cc0f79e91e77927 = undefined;
  }

  self.var_3cc0f79e91e77927 = snd::play("evt_nm_ufo_lp", level.var_e9826a04dfff266a);
  s_ufo_spawn_in = utility::getStruct("s_ufo_spawn_in", "targetname");
  self moveTo(s_ufo_spawn_in.origin, 2);
  self waittill(#"movedone");
  level utility::flag_clear("ufo_laser_stop");
  wait 0.5;
  namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_incoming_strike");
  thread function_5b1064885ad02abf();
  waitframe();
  self notify(#"hash_33ebfc75fad65141");
  wait 3;
  thread function_c3017d8414bdf65d(var_66ac51655007d64f, exit_struct);
  level waittill(#"hash_7e2f8063fb81122d");
  s_ufo_spawn_exit = utility::getStruct("s_ufo_spawn_exit", "targetname");
  self moveTo(s_ufo_spawn_exit.origin, 1);
  self waittill(#"movedone");
  function_c2345841dbc9163b(self);

  if(isDefined(self.var_3cc0f79e91e77927)) {
    snd::stop(self.var_3cc0f79e91e77927, 0.15);
    self.var_3cc0f79e91e77927 = undefined;
  }

  self stopsounds();
  self hide();
}

function function_28ed0fcd4ac3e40e(ufo) {
  if(!isDefined(ufo)) {
    return;
  }

  ufo notify(#"hash_d5084aed53ce0a20");
  function_b82615428ce16544(ufo);
  snd::play("evt_nm_ufo_blue_beam_start", level.var_e9826a04dfff266a);
  var_1a50139d1253293f = level.var_e9826a04dfff266a.origin;
  var_c6531ff1dcfd79aa = physicstrace(var_1a50139d1253293f, var_1a50139d1253293f + (0, 0, -2500));
  var_45ee8847de0206c3 = var_c6531ff1dcfd79aa + (0, 0, 24);
  ufo.var_ba0da72cc20e3f75 = utility::function_1808878d1c511ce8(var_45ee8847de0206c3);
  snd::play("evt_nm_ufo_blue_beam_start", ufo.var_ba0da72cc20e3f75);
  ufo.var_264b310903334b7f = snd::play("evt_nm_ufo_blue_beam_lp", ufo.var_ba0da72cc20e3f75);
  ufo thread function_d3fdf93bcd31a8d7();
}

function function_d3fdf93bcd31a8d7() {
  self endon(#"hash_6e277aa456708b79");
  self endon(#"hash_d5084aed53ce0a20");
  self endon(#"hash_8ca490ff1d96b5c8");

  while(isDefined(self.var_ba0da72cc20e3f75)) {
    var_1a50139d1253293f = level.var_e9826a04dfff266a.origin;
    var_c6531ff1dcfd79aa = physicstrace(var_1a50139d1253293f, var_1a50139d1253293f + (0, 0, -2500));
    self.var_ba0da72cc20e3f75.origin = var_c6531ff1dcfd79aa + (0, 0, 24);
    wait 0.05;
  }
}

function function_38782fc92ff4ef16(ufo) {
  playFXOnTag(level._effect["generator_beam"], level.var_e9826a04dfff266a, "tag_origin");
  function_28ed0fcd4ac3e40e(ufo);
}

function function_b82615428ce16544(ufo) {
  if(!isDefined(ufo)) {
    return;
  }

  ufo notify(#"hash_6e277aa456708b79");

  if(isDefined(ufo.var_264b310903334b7f)) {
    snd::stop(ufo.var_264b310903334b7f, 0.1);
    ufo.var_264b310903334b7f = undefined;
  }

  if(isDefined(ufo.var_ba0da72cc20e3f75)) {
    ufo.var_ba0da72cc20e3f75 stopsounds();
    ufo.var_ba0da72cc20e3f75 delete();
    ufo.var_ba0da72cc20e3f75 = undefined;
  }
}

function function_f75032908020663e(ufo) {
  stopFXOnTag(level._effect["generator_beam"], level.var_e9826a04dfff266a, "tag_origin");
  function_b82615428ce16544(ufo);
}

function function_c3017d8414bdf65d(var_66ac51655007d64f, exit_struct) {
  self endon(#"hash_8ca490ff1d96b5c8");
  var_ddd7afada251c991 = 0;
  var_513c0acf8371245a = 8;
  var_b93a03605a117bc2 = -1;
  var_b8b9a70ecf5bd657 = 500;

  while(var_ddd7afada251c991 < var_513c0acf8371245a) {
    var_be8a6d4adb82e7a = -1;
    var_5a59e4113644766b = 0;

    while(var_5a59e4113644766b < 20) {
      candidate = randomint(var_66ac51655007d64f.size);

      if(candidate == var_b93a03605a117bc2) {
        var_5a59e4113644766b++;
        continue;
      }

      dist = distance(self.origin, var_66ac51655007d64f[candidate].origin);

      if(dist < var_b8b9a70ecf5bd657) {
        var_5a59e4113644766b++;
        continue;
      }

      var_be8a6d4adb82e7a = candidate;
      break;
    }

    if(var_be8a6d4adb82e7a == -1) {
      var_be8a6d4adb82e7a = randomint(var_66ac51655007d64f.size);
    }

    var_b93a03605a117bc2 = var_be8a6d4adb82e7a;
    var_5990ce3727e634d1 = var_66ac51655007d64f[var_be8a6d4adb82e7a];
    self moveTo(var_5990ce3727e634d1.origin, 0.75);
    self waittill(#"movedone");
    self notify(#"hash_33ebfc75fad65141");
    wait 3;
    var_ddd7afada251c991++;
  }

  level utility::flag_set("ufo_laser_stop");
  level notify(#"hash_7e2f8063fb81122d");
}

function function_c2345841dbc9163b(ufo) {
  if(!isDefined(ufo)) {
    return;
  }

  if(isDefined(ufo.var_203f30309ea7bd4e)) {
    snd::stop(ufo.var_203f30309ea7bd4e, 0.1);
    ufo.var_203f30309ea7bd4e = undefined;
  }

  if(isDefined(ufo.var_aaeae32366513bb3)) {
    snd::stop(ufo.var_aaeae32366513bb3, 0.1);
    ufo.var_aaeae32366513bb3 = undefined;
  }

  if(isDefined(ufo.var_73d6352faeb5830e)) {
    ufo.var_73d6352faeb5830e stopsounds();
    ufo.var_73d6352faeb5830e delete();
    ufo.var_73d6352faeb5830e = undefined;
  }

  if(isDefined(ufo.var_20a878fd253749f)) {
    ufo.var_20a878fd253749f stopsounds();
    ufo.var_20a878fd253749f delete();
    ufo.var_20a878fd253749f = undefined;
  }

  if(isDefined(ufo.var_64ac4123362dd865)) {
    ufo.var_64ac4123362dd865 delete();
    ufo.var_64ac4123362dd865 = undefined;
  }
}

function function_5b1064885ad02abf() {
  level utility::flag_set("flag_ufo_phase_active");
  self endon(#"hash_8ca490ff1d96b5c8");
  function_c2345841dbc9163b(self);
  level utility::flag_clear("ufo_laser_stop");
  var_e9c3c1dfaddba7a6 = level.var_e9826a04dfff266a.origin;
  var_6eabb06e400ea963 = physicstrace(var_e9c3c1dfaddba7a6, var_e9c3c1dfaddba7a6 + (0, 0, -1300));
  var_d9a758a09e091af1 = (var_e9c3c1dfaddba7a6[0] + (var_6eabb06e400ea963[0] - var_e9c3c1dfaddba7a6[0]) * 0.85, var_e9c3c1dfaddba7a6[1] + (var_6eabb06e400ea963[1] - var_e9c3c1dfaddba7a6[1]) * 0.85, var_e9c3c1dfaddba7a6[2] + (var_6eabb06e400ea963[2] - var_e9c3c1dfaddba7a6[2]) * 0.85 + 24);
  var_cf752b6118bc67df = var_6eabb06e400ea963 + (0, 0, 24);
  beam = spawn("script_model", var_e9c3c1dfaddba7a6);
  var_42768da3e0724269 = utility::function_1808878d1c511ce8(var_cf752b6118bc67df);
  var_5b140caae38fe09c = utility::function_1808878d1c511ce8(var_d9a758a09e091af1);
  self.var_64ac4123362dd865 = beam;
  self.var_20a878fd253749f = var_42768da3e0724269;
  self.var_73d6352faeb5830e = var_5b140caae38fe09c;
  playFXOnTag(level._effect["laser_spawn_vfx"], level.var_e9826a04dfff266a, "tag_origin");
  snd::play("evt_nm_ufo_laser_start", var_cf752b6118bc67df);
  var_d72792867bb49fd4 = snd::play("evt_nm_ufo_laser_impact_lp", var_42768da3e0724269);
  var_2c88e81e1181a5dd = snd::play("evt_nm_ufo_laser_path_lp", var_5b140caae38fe09c);
  self.var_203f30309ea7bd4e = var_d72792867bb49fd4;
  self.var_aaeae32366513bb3 = var_2c88e81e1181a5dd;
  thread function_c024dc1aa910f2c9();

  while(!level utility::flag("ufo_laser_stop")) {
    var_e9c3c1dfaddba7a6 = level.var_e9826a04dfff266a.origin;
    var_6eabb06e400ea963 = physicstrace(var_e9c3c1dfaddba7a6, var_e9c3c1dfaddba7a6 + (0, 0, -2000));
    var_d9a758a09e091af1 = (var_e9c3c1dfaddba7a6[0] + (var_6eabb06e400ea963[0] - var_e9c3c1dfaddba7a6[0]) * 0.85, var_e9c3c1dfaddba7a6[1] + (var_6eabb06e400ea963[1] - var_e9c3c1dfaddba7a6[1]) * 0.85, var_e9c3c1dfaddba7a6[2] + (var_6eabb06e400ea963[2] - var_e9c3c1dfaddba7a6[2]) * 0.85 + 24);
    var_cf752b6118bc67df = var_6eabb06e400ea963 + (0, 0, 24);
    beam.origin = var_e9c3c1dfaddba7a6;
    var_42768da3e0724269.origin = var_cf752b6118bc67df;
    var_5b140caae38fe09c.origin = var_d9a758a09e091af1;
    wait 0.05;
  }

  self notify(#"hash_828471d2bca1dd71");
  function_c2345841dbc9163b(self);
  level utility::flag_clear("flag_ufo_phase_active");
}

function function_c024dc1aa910f2c9() {
  self endon(#"hash_828471d2bca1dd71");
  self endon(#"hash_8ca490ff1d96b5c8");

  while(!level utility::flag("ufo_laser_stop")) {
    self waittill(#"hash_33ebfc75fad65141");

    if(!isDefined(level.var_945112bc416d81df)) {
      continue;
    }

    var_4db4e7ff27839e54 = level.var_e9826a04dfff266a.origin;

    if(level.var_945112bc416d81df.size > 0) {
      var_4db4e7ff27839e54 = level.var_945112bc416d81df[0].origin;
    }

    snd::play("evt_ufo_rocket_launch", var_4db4e7ff27839e54);

    foreach(var_a6c9cba31eda5656 in level.var_945112bc416d81df) {
      v_start = var_a6c9cba31eda5656.origin;
      v_end = physicstrace(v_start, v_start + (0, 0, -2500));
      missile = magicbullet("sat_la_ztron_fireball_virgo_nm", v_start, v_end);

      if(isDefined(missile)) {
        missile thread function_ae2ca362cc90dad6();
        continue;
      }

      snd::play("evt_ufo_rocket_explode", v_end);
    }

    wait 3;
  }

  level utility::flag_clear("flag_ufo_phase_active");
}

function function_ae2ca362cc90dad6() {
  self waittill(#"death", attacker, cause, objweapon, meansofdeath);

  if(isDefined(self)) {
    snd::play("evt_ufo_rocket_explode", self.origin);
  }
}

function function_b022c3951ac239b1() {
  self endon(#"delete");

  while(self.var_a54b77f7c1adbf3e) {
    for(i = 0; i < level.players.size; i++) {
      player = level.players[i];

      if(!isPlayer(player) || !isalive(player)) {
        continue;
      }

      if(player istouching(self)) {
        player dodamage(50, player.origin, player, undefined, "MOD_FIRE");
        player playRumbleOnEntity("damage_heavy");

        if(!player utility::ent_flag("nm_ufo_laser_damage_sfx_cd")) {
          player playsoundtoplayer("evt_nm_ufo_laser_damage", player);
          player utility::ent_flag_set("nm_ufo_laser_damage_sfx_cd");
          player thread utility::ent_flag_clear_delayed("nm_ufo_laser_damage_sfx_cd", 0.5);
        }
      }
    }

    wait 0.5;
  }
}

function function_3de572eb95820230() {
  level.var_d6597fe0dae6ab36 = utility::getStructArray("surface_nm_sniper_perch", "targetname");
  level.var_57bb3cd853745536 = utility::getStructArray("struct_gemini_nm_surface_boss", "targetname");
  namespace_f2edc2f859db17b9::function_dedbe8ae66600dd7("nm_overlord_boss_start", "nm_miniboss_start");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_21b2b11c009d4587");
  var_3cfb25919f56dcd1 = namespace_f2edc2f859db17b9::function_3fc7f1f10018b737(240);
  ob_story_mission_utils::function_52b66f28b690b7cd(var_3cfb25919f56dcd1);
  level thread namespace_f2edc2f859db17b9::function_87419a1eee31a836(var_3cfb25919f56dcd1);
  level.var_6300fea966601734 = [6, 12, 18, 24];
  level.var_193d16d74af520ea = 1.5;
  boss = mp_agent::spawnnewagentaitype("sat_sag_boss_sniper_nm", level.var_57bb3cd853745536[0].origin, level.var_57bb3cd853745536[0].angles, "team_two_hundred");
  boss thread function_d8f840271a3df733();
  function_a25acb62ddab20e2("nm_minion_zombie", 1);
  thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("encounter_gemini_nm_surface_boss", "flag_sniper_boss_done");
  boss waittill(#"death");
  level utility::flag_set("flag_sniper_boss_done");
  level notify(#"hash_aefc5c470125baf8");
  wait 3;
  namespace_f2edc2f859db17b9::function_8ceb8d68eef92e5c("nm_overlord_boss_dead", "nm_miniboss_defeated");
  function_a25acb62ddab20e2("nm_minion_zombie", 0);
}

function function_d8f840271a3df733() {
  boss = self;
  health = 1 + level.players.size * 0.25;
  boss namespace_f2edc2f859db17b9::function_d2101c607d6cab99(health);
  boss.anchor = spawn("script_model", boss.origin);
  boss.anchor setModel("tag_origin");
  boss thread utility::delete_on_death(boss.anchor);
  boss.var_dbb90860cdf0a03f = spawn("script_model", boss getmuzzlepos());
  boss.var_dbb90860cdf0a03f setModel("tag_laser");
  boss.var_dbb90860cdf0a03f setmoverlaserweapon(boss.weapon);
  boss.var_dbb90860cdf0a03f setotherent(boss);
  boss thread function_7fea582263ba4d3e();
  level.var_d94a8b418a9c1345 thread namespace_f2edc2f859db17b9::function_71a629495c527f04(boss);
}

function function_7fea582263ba4d3e() {
  self endon(#"death");
  var_7309620d495b6017 = self.maxhealth;
  thread function_83c9734d86ffe12();

  while(self.health > var_7309620d495b6017 * 0.75) {
    waitframe();
  }

  thread function_83c9734d86ffe12();

  while(self.health > var_7309620d495b6017 * 0.5) {
    waitframe();
  }

  thread function_83c9734d86ffe12();

  while(self.health > var_7309620d495b6017 * 0.25) {
    waitframe();
  }

  thread function_83c9734d86ffe12();
}

function function_a5bed8590d0a1b6() {
  boss = self;
  weapon = weapon::buildweapon("sat_pi_timir_mp");
  boss.weapon = weapon;
  boss giveweapon(weapon);
  boss setspawnweapon(weapon);
  boss.primaryweapon = weapon;
  boss.cannotmelee = 0;
  boss.disablebulletwhizbyreaction = 1;
  boss.var_410b2aed39fa6f40 = 1;
  boss.disabledodge = 0;
  boss.aggressivemode = 1;
  boss.var_63f1ffef1eafa4e4 = 0;
  boss.allowlongdeath = 0;
  boss.agentdamagefeedback = 1;
  boss.var_85723cc4de5b8147 = int(4000);
  boss.paincooldown = int(5000);
  boss.allowpain = 0;
  boss.var_a3c852607ea89f1c = 1;
  boss.maxsightdistsqrd = squared(512);
  boss setsightconfigtemplateoverride("default_extremerange");
  boss.dontevershoot = 1;
  boss.meleechargedist = 1024;
  boss.meleetryhard = 1;
  level.var_57bb3cd853745536 = arrayrandomize(level.var_57bb3cd853745536);
  spot = level.var_57bb3cd853745536[0];
  thread function_a50e0cc6a0549880(self, spot.origin, spot.angles);
  wait 0.1;
  boss notify(#"hash_8badeffa9766b47d");
  boss unlink();
}

function function_83c9734d86ffe12() {
  boss = self;
  weapon = weapon::buildweapon("sat_sn_caspian_blank_ob_boss_mp");
  boss.weapon = weapon;
  boss giveweapon(weapon);
  boss setspawnweapon(weapon);
  boss.primaryweapon = weapon;
  boss.cannotmelee = 1;
  boss.disablebulletwhizbyreaction = 1;
  boss.var_410b2aed39fa6f40 = 0;
  boss.disabledodge = 1;
  boss.aggressivemode = 0;
  boss.var_63f1ffef1eafa4e4 = 1;
  boss.allowlongdeath = 0;
  boss.agentdamagefeedback = 1;
  boss.var_85723cc4de5b8147 = int(4000);
  boss.paincooldown = int(5000);
  boss.meleechargedist = 16;
  boss.meleetryhard = 0;
  boss.dontevershoot = 0;
  boss.allowpain = 0;
  boss.var_a3c852607ea89f1c = 1;
  boss.maxsightdistsqrd = squared(8000);
  boss setsightconfigtemplateoverride("default_extremerange");
  boss notify(#"hash_522352b21578fe");
  boss thread function_3c64174fbe0df1ac();

  iprintln("<dev string:x33>");

  level thread function_37eb60dc3edfaeca();
  level thread namespace_f2edc2f859db17b9::function_e68ea7f6b97ccd83(boss);
  spot = utility::array_random(level.var_d6597fe0dae6ab36);
  level thread function_a50e0cc6a0549880(boss, spot.origin, spot.angles);

  if(level.players.size > 2) {
    a_structs = utility::getStructArray("struct_gemini_nm_surface_boss", "targetname");
    struct = utility::array_random(a_structs);
    Mimic = mp_agent::spawnnewagentaitype("sat_spawner_zombie_mangler_hvt_ob", struct.origin, struct.angles, "team_two_hundred");
    Mimic thread namespace_f2edc2f859db17b9::function_e86240e66825cb9("flag_sniper_boss_done");
  }
}

function function_37eb60dc3edfaeca() {
  foreach(player in level.players) {
    grenade = magicgrenademanual("sat_smoke_grenade_ob", player.origin + (0, 0, 96), (0, 0, 0), 0.05);
  }
}

function function_3c64174fbe0df1ac() {
  var_469a4c6b75d9c6cd = self;
  var_469a4c6b75d9c6cd endon(#"death");
  var_469a4c6b75d9c6cd endon(#"hash_1466dc16c6fac9d9");
  var_469a4c6b75d9c6cd endon(#"hash_522352b21578fe");
  var_469a4c6b75d9c6cd function_2ef9eb3349906d00(15000);
  var_64bb57aa2d6e8b35 = level.players;

  while(true) {
    var_d0c8db398d642ebc = 256000000;
    childthread function_3eb62e98e67b7168(var_469a4c6b75d9c6cd, var_64bb57aa2d6e8b35, 0, -1, var_d0c8db398d642ebc);
    var_469a4c6b75d9c6cd waittill(#"target_found", target_player, var_abbe13756ecd0b92);

    if(target_player) {
      var_a84bf2f015aa45b6 = chargeshot(var_469a4c6b75d9c6cd, target_player, var_64bb57aa2d6e8b35, 0);

      if(var_a84bf2f015aa45b6 == 0) {
        level function_8b051bbcd7ef3883(var_469a4c6b75d9c6cd, target_player, var_64bb57aa2d6e8b35);
      }

      if(target_player) {
        target_player notify(#"remove_outline");
      }

      wait 2;
    }

    waitframe();
  }
}

function function_3eb62e98e67b7168(var_469a4c6b75d9c6cd, var_64bb57aa2d6e8b35, var_426e58ed5fef146f, max_time, var_75954ceb198e0261) {
  target_player = undefined;
  var_8aea375fd8690cd3 = max_time;
  var_51628f8644ec32b9 = var_8aea375fd8690cd3 != -1;

  while(!target_player) {
    waitframe();
    potentialtargets = [];
    var_235328cb02ae6960 = [];
    var_abbe13756ecd0b92 = 1;

    foreach(player in level.players) {
      if(player::isreallyalive(player) && !player::isinlaststand(player)) {
        var_abbe13756ecd0b92 = 0;
        var_f307f9184406ea15 = trace::ray_trace_passed(var_469a4c6b75d9c6cd getEye(), player getEye(), [var_469a4c6b75d9c6cd, player]);
        var_82fc813f395da0e9 = distance2dsquared(player.origin, var_469a4c6b75d9c6cd.origin);

        if((var_469a4c6b75d9c6cd cansee(player) || var_f307f9184406ea15) && var_82fc813f395da0e9 <= var_75954ceb198e0261) {
          potentialtargets[potentialtargets.size] = player;
        }
      }
    }

    if(var_51628f8644ec32b9) {
      var_8aea375fd8690cd3 -= level.framedurationseconds;

      iprintln("<dev string:x45>" + var_8aea375fd8690cd3);
    }

    if(var_235328cb02ae6960.size) {
      target_player = utility::array_random(var_235328cb02ae6960);
    } else if(potentialtargets.size) {
      target_player = utility::array_random(potentialtargets);
    }

    if(var_51628f8644ec32b9 && var_8aea375fd8690cd3 <= 0) {
      break;
    }

    if(target_player || var_abbe13756ecd0b92) {
      break;
    }
  }

  var_469a4c6b75d9c6cd notify(#"target_found", target_player, var_abbe13756ecd0b92);
}

function chargeshot(var_469a4c6b75d9c6cd, target_player, var_64bb57aa2d6e8b35, var_426e58ed5fef146f) {
  var_469a4c6b75d9c6cd endon(#"death");
  var_a84bf2f015aa45b6 = 0;
  var_469a4c6b75d9c6cd.favoriteenemy = target_player;
  var_469a4c6b75d9c6cd.shootpos = target_player getEye();
  var_1bff30f286863bc8 = 1.5 + 1.5 * var_469a4c6b75d9c6cd.health / var_469a4c6b75d9c6cd.maxhealth;

  if(var_469a4c6b75d9c6cd.var_61448bc4bce6b00e) {
    while(var_469a4c6b75d9c6cd.var_61448bc4bce6b00e) {
      waitframe();
    }

    wait 0.1;
  }

  if(!target_player || !target_player isconnected()) {
    var_a84bf2f015aa45b6 = 4;
  } else {
    var_469a4c6b75d9c6cd function_9a0c3e295b99df0b(1);

    while(true) {
      var_1bff30f286863bc8 -= level.framedurationseconds;
      var_469a4c6b75d9c6cd setaimangles(vectortoangles(var_469a4c6b75d9c6cd getmuzzlepos() - target_player getEye()));

      if(var_1bff30f286863bc8 <= 0) {
        break;
      }

      foreach(player in level.players) {
        var_c3722bfbc8e96eec = 422500;

        if(player.vehicle && distancesquared(player.vehicle.origin, var_469a4c6b75d9c6cd.origin) <= var_c3722bfbc8e96eec) {
          var_a84bf2f015aa45b6 = 2;
          break;
        }

        if(distancesquared(player.origin, var_469a4c6b75d9c6cd.origin) <= var_c3722bfbc8e96eec) {
          var_a84bf2f015aa45b6 = 2;
          break;
        }
      }

      if(var_469a4c6b75d9c6cd.var_640cf49080ccb07e) {
        var_a84bf2f015aa45b6 = 1;
        var_469a4c6b75d9c6cd.var_640cf49080ccb07e = 0;
      }

      if(var_a84bf2f015aa45b6 != 0) {
        break;
      }

      iprintln("<dev string:x63>" + var_1bff30f286863bc8);

      waitframe();

      if(!target_player || !target_player isconnected() || !player::isreallyalive(target_player) || player::isinlaststand(target_player)) {
        var_a84bf2f015aa45b6 = 4;
        break;
      }
    }

    if(target_player && target_player isconnected()) {
      target_player notify(#"remove_outline");
    }

    var_469a4c6b75d9c6cd function_9a0c3e295b99df0b(0);
  }

  return var_a84bf2f015aa45b6;
}

function function_8b051bbcd7ef3883(var_469a4c6b75d9c6cd, target_player, var_64bb57aa2d6e8b35) {
  var_469a4c6b75d9c6cd.accuracy = 1;
  var_469a4c6b75d9c6cd setaimangles(vectortoangles(var_469a4c6b75d9c6cd getEye() - target_player getEye()));
  var_f307f9184406ea15 = trace::ray_trace_passed(var_469a4c6b75d9c6cd getEye(), target_player getEye(), [var_469a4c6b75d9c6cd, target_player]);

  if(var_469a4c6b75d9c6cd cansee(target_player) && var_f307f9184406ea15) {
    var_469a4c6b75d9c6cd shoot(1, target_player);
    var_469a4c6b75d9c6cd notify(#"hash_9d0a676ebdfd58b4");

    iprintlnbold("<dev string:x7f>");

    var_469a4c6b75d9c6cd.accuracy = 1;
    var_f093a4b11d98e45a = 0.75;
    var_6972fe32e211091f = 1;
    damage = target_player.armorhealth * var_6972fe32e211091f + target_player.maxhealth * var_f093a4b11d98e45a;

    if(!target_player dodamage(damage, var_469a4c6b75d9c6cd.origin, var_469a4c6b75d9c6cd, undefined, "MOD_RIFLE_BULLET", var_469a4c6b75d9c6cd.weapon, undefined, undefined, 65536)) {
      iprintlnbold("<dev string:x8f>");
    }
  }

  wait 1;
}

function function_9a0c3e295b99df0b(state) {
  if(state) {
    if(self.var_33a076b5f41d32c8) {
      return;
    }

    if(self.var_dbb90860cdf0a03f) {
      self.var_dbb90860cdf0a03f laseron();
      self.var_dbb90860cdf0a03f laserforceon();
    }

    playFXOnTag(level._effect["sag_boss_sniper_glint"], self, "tag_eye");
    self.var_33a076b5f41d32c8 = 1;
    return;
  }

  if(!self.var_33a076b5f41d32c8) {
    return;
  }

  if(self.var_dbb90860cdf0a03f) {
    self.var_dbb90860cdf0a03f laseroff();
    self.var_dbb90860cdf0a03f laserforceoff();
  }

  stopFXOnTag(level._effect["sag_boss_sniper_glint"], self, "tag_eye");
  self.var_33a076b5f41d32c8 = 0;
}

function function_a50e0cc6a0549880(var_469a4c6b75d9c6cd, origin, angles) {
  var_469a4c6b75d9c6cd.var_f3055f8314397ec0 = undefined;
  magicgrenademanual("sat_smoke_grenade_ob", var_469a4c6b75d9c6cd.origin + (0, 0, 96), (0, 0, 0), 0.05);
  magicgrenademanual("sat_smoke_grenade_ob", origin + (0, 0, 96), (0, 0, 0), 0.05);
  var_469a4c6b75d9c6cd notify(#"hash_8badeffa9766b47d");
  var_469a4c6b75d9c6cd motionwarpcancel();
  var_469a4c6b75d9c6cd unlink();
  var_469a4c6b75d9c6cd.anchor.angles = (0, 0, 0);
  var_469a4c6b75d9c6cd.anchor.origin = origin;
  var_469a4c6b75d9c6cd forceteleport(origin, (0, 0, 0), 100000);
  var_469a4c6b75d9c6cd linkTo(var_469a4c6b75d9c6cd.anchor, "tag_origin", (0, 0, 0), (0, 0, 0));
  var_469a4c6b75d9c6cd thread function_fa91de401dfce56c();
}

function function_fa91de401dfce56c() {
  self endon(#"death");
  self endon(#"hash_8badeffa9766b47d");

  while(true) {
    if(getdvarint(@ "hash_fc36b99843768ae3", 0) > 0) {
      self.anchor utility::draw_ent_axis();
    }

    if(!isDefined(self.favoriteenemy)) {
      waitframe();
      continue;
    }

    desireddir = vectortoangles(self.favoriteenemy getEye() - self getmuzzlepos());
    var_ccd3db96af16979f = getdvarint(@ "hash_f4e89618a6e34e44", 10);
    self.anchor.angles = (0, desireddir[1] + var_ccd3db96af16979f, 0);
    waitframe();
  }
}