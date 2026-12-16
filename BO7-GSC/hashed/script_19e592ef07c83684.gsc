/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_19e592ef07c83684.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_33603468db56cdce;
#using scripts\mp\agents\agent_utils.gsc;
#using script_50fb9476adfdc82b;
#using script_636bd827a012af12;
#using script_72c560c01b74f3db;
#using script_cea808c219d9690;
#using scripts\anim\dialogue;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_virgo\mp_sat_ob_virgo_audio;

#namespace namespace_3d679384f387ce89;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_1f65b407ca8df042", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_VIRGO_FREEWAY_CRASHSITE";
  activity_common::registeractivitytype("OB_VIRGO_FREEWAY_CRASHSITE", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_FREEWAY_CRASHSITE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_FREEWAY_CRASHSITE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_FREEWAY_CRASHSITE", 3, &function_d4acef179eb9f9b2);
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_2a179a6ac4c2c307();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance function_620029e8189afdf0();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_7b253d2a921e4cbd() {}

function function_2a179a6ac4c2c307() {
  level utility::exploder("fx_freeway_crashsite_bc");
  level thread namespace_61df759ff4848e08::function_4ec71c3da6905745();
}

function function_a9ec46ea302a22b7() {
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_start_drone_crash", "flag_start_drone_crash");
  level utility::flag_wait("flag_spawn_crash_path_guild");
  level thread function_4cd53c437f174fc();
  scene_crashpath_drone_intro = utility::getStruct("scene_crashpath_drone_intro", "targetname");
  scene_crashpath_drone_intro scene::play();

  foreach(player in level.players) {
    player playRumbleOnEntity("heavy_3s");
  }

  level utility::flag_set("flag_play_drone_crashed_vo");
}

function function_4cd53c437f174fc() {
  wait 0.25;

  foreach(player in level.players) {
    player earthquakeforplayer(0.2, 0.5, player.origin, 200);
    player playRumbleOnEntity("heavy_1s");
  }
}

function function_620029e8189afdf0() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  level thread utility::kill_exploder("fx_warp_02");
  level thread namespace_61df759ff4848e08::function_a3d301fb23f69fa2();
  level thread ob_story_mission_utils::function_e6799e9a19df2365("struct_cache_drone");
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_weapon_la_drone", undefined, 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_equip_la_drone", undefined, 1);
  level thread namespace_a445344683b95f2d::function_4032f83a9368c150();
  namespace_61df759ff4848e08::function_92a18d0f692a346b("OB_VIRGO_FREEWAY_CRASHSITE");
  level.var_7b7cec9f6144798d = "main_drone_interact";
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, level.var_7b7cec9f6144798d, undefined, "obj_waypoint_freeway_crashsite_done", undefined, undefined, undefined, undefined, 0);
  level thread utility::exploder("fx_freeway_crashsite");
  level thread function_a9ec46ea302a22b7();
  level.var_7725eff553b27408 = [];
  level.var_b10f88da15525763 = [];
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_spawn_initial_crashsite_guild", "flag_spawn_crash_path_guild");
  level utility::flag_wait("flag_spawn_crash_path_guild");
  scene_drone_hack = utility::getStruct("scene_drone_hack", "targetname");
  scene_drone_hack thread scene::play(undefined, "Pre-Hack");
  scene_drone_hack scene::function_26e9262444e640fb(level, "drone_hack_rumble", "Types_Prop", 1);
  level thread namespace_2e934bd8682aa640::function_b871b7a802609553();
  var_529832f5e60a046f = utility::getStruct("main_drone_interact", "targetname");
  level utility::flag_set("flag_player_at_crashsite_start");
  utility::flag_wait("flag_toDrone_wave1");
  toDrone_wave1 = ai_spawn_director::array_spawn_targetname("toDrone_wave1");

  foreach(var_115026f4978d19a2 in toDrone_wave1) {
    var_115026f4978d19a2 thread function_bd35554bdafcb929();
  }

  if(level.players.size >= 3) {
    toDrone_wave1_3p = ai_spawn_director::array_spawn_targetname("toDrone_wave1_3p");
    toDrone_wave1 = arraycombine(toDrone_wave1, toDrone_wave1_3p);
  }

  level thread namespace_2e934bd8682aa640::function_ba83f72ce4264ff();
  utility::array_thread(toDrone_wave1, &function_642b6f3c9d00728);
  level thread namespace_61df759ff4848e08::function_2463b23bc69b1a0a(toDrone_wave1, toDrone_wave1.size - 1, "flag_toDrone_wave2");
  utility::flag_wait("flag_toDrone_wave2");
  level thread namespace_61df759ff4848e08::function_ac9de8895f3e4a23(toDrone_wave1, "vol_toDrone_wave3");
  toDrone_wave2 = ai_spawn_director::array_spawn_targetname("toDrone_wave2");

  foreach(var_cd6f7fd2a7d58dbb in toDrone_wave2) {
    var_cd6f7fd2a7d58dbb thread function_319e15b842d1aa45();
  }

  level thread function_4bdedb101a84d6b8();

  if(level.players.size >= 3) {
    toDrone_wave2_3p = ai_spawn_director::array_spawn_targetname("toDrone_wave2_3p");
    toDrone_wave2 = arraycombine(toDrone_wave2, toDrone_wave2_3p);
  }

  utility::array_thread(toDrone_wave2, &function_642b6f3c9d00728);
  level thread namespace_61df759ff4848e08::function_2463b23bc69b1a0a(toDrone_wave2, toDrone_wave2.size - 1, "flag_toDrone_wave3");
  utility::flag_wait("flag_toDrone_wave3");
  level thread namespace_61df759ff4848e08::function_ac9de8895f3e4a23(toDrone_wave2, "vol_toDrone_wave3");
  toDrone_wave3 = ai_spawn_director::array_spawn_targetname("toDrone_wave3");

  foreach(var_30ce45563db2b1ec in toDrone_wave3) {
    var_30ce45563db2b1ec thread function_d9537be98eeb8c7a();
  }

  if(level.players.size >= 3) {
    toDrone_wave3_3p = ai_spawn_director::array_spawn_targetname("toDrone_wave3_3p");
    toDrone_wave3 = arraycombine(toDrone_wave3, toDrone_wave3_3p);
  }

  utility::array_thread(toDrone_wave3, &function_642b6f3c9d00728);
  var_eb17974548a5180a = getnoentvolumearray("dronesite_push_vol", "targetname");
  var_782eb5a9d2f9dc0d = utility::getStruct("br_circle_position_02", "targetname");
  var_52c799374b31b30b = namespace_61df759ff4848e08::function_6c5b094da231fb60("dawg_crashsite_back");
  var_52c799374b31b30b thread function_642b6f3c9d00728();
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_player_at_crashsite", "flag_player_at_crashsite");
  level utility::flag_wait("flag_player_at_crashsite");
  level utility::flag_set("flag_crashed_drone_start_hack_obj");
  level thread function_93792815fcb7f1e4();
  thread namespace_61df759ff4848e08::function_c344e89174400419("main_drone_interact", "flag_crashed_drone_interacted", "flag_drone_hack_done", &"sat_ob_story_missions/interact_disable", scene_drone_hack, "Hack");
  level utility::flag_wait("flag_drone_hack_done");
  namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d(level.var_7b7cec9f6144798d);
  activity_instance_common::endactivity(self, 1);
}

function function_93792815fcb7f1e4() {
  level endon(#"flag_crashed_drone_interacted");
  level utility::flag_wait("flag_start_drone_nags");
  wait 8;
  overlord::function_be2d6dc71f97faa6("event_la_freeway_hack_callout_01");
  wait 8;
  overlord::function_be2d6dc71f97faa6("event_la_freeway_hack_callout_02");
}

function function_bd35554bdafcb929() {
  agent = self;
  agent endon(#"death");

  while(true) {
    if(!utility::flag("flag_dont_reach_drone_vo_played") && utility::flag("flag_play_drone_crashed_vo_done")) {
      level utility::flag_set("flag_dont_reach_drone_vo_played");
      agent dialogue::say("dx_wc_irgo_vlaf_guia_dontletthemreachthed");
    }

    wait 0.05;
  }
}

function function_319e15b842d1aa45() {
  agent = self;
  agent endon(#"death");

  if(!utility::flag("flag_keep_away_drone_vo_played")) {
    level utility::flag_set("flag_keep_away_drone_vo_played");
    agent dialogue::say("dx_wc_irgo_vlaf_guie_pushthembackkeepthem");
  }
}

function function_d9537be98eeb8c7a() {
  agent = self;
  agent endon(#"death");

  if(!utility::flag("flag_protect_drone_vo_played")) {
    level utility::flag_set("flag_protect_drone_vo_played");
    agent dialogue::say("dx_wc_irgo_vlaf_guif_protectthedroneatall");
  }
}

function function_9c956930422320d3() {
  level utility::flag_wait("flag_toDrone_wave2_l");
  level.toDrone_wave2_l = ai_spawn_director::array_spawn_targetname("toDrone_wave2_l");
}

function function_9c958730422362cd() {
  level utility::flag_wait("flag_toDrone_wave2_r");
  level.toDrone_wave2_r = ai_spawn_director::array_spawn_targetname("toDrone_wave2_r");
}

function function_4bdedb101a84d6b8() {
  utility::flag_wait_any("flag_toDrone_wave2_l", "flag_toDrone_wave2_r");
  scene_broken_freeway_jets = utility::getStruct("scene_broken_freeway_jets", "targetname");
  scene_broken_freeway_jets thread namespace_61df759ff4848e08::function_29164af2d4d89658();
  scene_broken_freeway_jets thread scene::play();
}

function function_642b6f3c9d00728() {
  if(level.players.size >= 3) {
    level utility::flag_wait("all_drone_juggers_dead");
  } else {
    level utility::flag_wait("jugger_01_dead");
  }

  wait 1.5;
  wait randomfloatrange(0.1, 0.3);

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}