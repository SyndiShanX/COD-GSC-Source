/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1c773332d0fc8e7e.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_33603468db56cdce;
#using script_3edd59d0d3fc3262;
#using script_50fb9476adfdc82b;
#using script_636bd827a012af12;
#using script_cea808c219d9690;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\chyron;
#using scripts\common\hints;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_virgo\mp_sat_ob_virgo_audio;

#namespace namespace_5eb68bf3d7c068d3;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_aee47a8563febd08", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_VIRGO_FREEWAY_INTRO";
  activity_common::registeractivitytype("OB_VIRGO_FREEWAY_INTRO", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_FREEWAY_INTRO", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_FREEWAY_INTRO", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_FREEWAY_INTRO", 3, &function_d4acef179eb9f9b2);
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_3d80b05a24d3d95();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance thread function_938439868523f1ce();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_7b253d2a921e4cbd() {}

function function_3d80b05a24d3d95() {}

function function_938439868523f1ce() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  activity_instance = self;
  bm_cradle_portal_clip_01 = getEnt("bm_cradle_portal_clip_01", "targetname");
  bm_cradle_portal_clip_01 hide();
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_weapon_la_intro", undefined, 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_equip_la_intro", undefined, 1);
  level thread namespace_61df759ff4848e08::function_4ec71c3da6905745();
  activity_instance namespace_61df759ff4848e08::function_92a18d0f692a346b("OB_VIRGO_FREEWAY_INTRO");
  level.var_7b7cec9f6144798d = "int_memory_jump_01";
  activity_instance thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "int_memory_jump_01", undefined, "obj_waypoint_freeway_intro_done", undefined, undefined, undefined, undefined, 0);
  level thread utility::exploder("fx_freeway_intro");
  level thread namespace_a445344683b95f2d::function_1f6c509486d76288();
  activity_instance thread function_21882b4d08a9280f();
  level utility::flag_wait("flag_virgo_freeway_intro_done");
  activity_instance namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d(level.var_7b7cec9f6144798d);

  foreach(player in level.players) {
    player playRumbleOnEntity("heavy_1s");
  }

  level thread namespace_61df759ff4848e08::function_fdd5b4c27ba17b79("medium");
  level thread utility::kill_exploder("fx_freeway_intro");
  namespace_299913de46d0a77::mark_complete(level.players, #"virgo_launch");
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_21882b4d08a9280f() {
  activity_instance = self;

  if(getdvarint(@ "hash_e9ddfc4a4eeb6eb2", 0)) {
    scene_struct = utility::getStruct("<dev string:x24>", "<dev string:x38>");

    if(isDefined(scene_struct)) {
      scene_struct thread scene::pre_stream([level.players[0]], undefined, -1);
      wait 5;
      scene_struct scene::play([level.players[0]]);
    }
  }

  if(getdvarint(@ "hash_13c49d347969cc35", 0)) {
    var_124f5bb3fc36fc15 = utility::getStruct("<dev string:x43>", "<dev string:x38>");

    if(isDefined(var_124f5bb3fc36fc15)) {
      var_124f5bb3fc36fc15 thread namespace_61df759ff4848e08::function_29164af2d4d89658();
      var_124f5bb3fc36fc15 thread scene::pre_stream([level.players[0]], undefined, -1);
      wait 5;
      var_124f5bb3fc36fc15 scene::play([level.players[0]]);
    }
  }

  level utility::flag_set("flag_intro_igc_done");
  chyron::function_d41002779543c80e();
  level thread function_3355f9bd48ae9ff4();
  level thread function_6424a88156901f02();
  level thread function_460eae228b3813f3();
  level thread function_fdc40965ffe7e8f2();
  level utility::flag_wait("flag_spawn_bo2_hover_jet");
  assets = [];
  distances = [];
  assets[assets.size] = "sat_wc_cradle_warp_01_vfx";
  distances[distances.size] = 128;
  assets[assets.size] = "sat_wc_cradle_warp_02_vfx";
  distances[distances.size] = 128;
  assets[assets.size] = "sat_wc_cradle_warp_02a_vfx";
  distances[distances.size] = 128;
  assets[assets.size] = "sat_wc_cradle_warp_02b_vfx";
  distances[distances.size] = 128;
  assets[assets.size] = "sat_wc_cradle_warp_02c_vfx";
  distances[distances.size] = 128;
  assets[assets.size] = "sat_wc_cradle_warp_03_vfx";
  distances[distances.size] = 128;

  foreach(player in level.players) {
    player thread utility::player_prestream_assets("virgo_freeway_intro", "model", assets, distances, -1);
  }

  scene_samuels_intro_echo = utility::getStruct("scene_samuels_intro_echo", "targetname");
  scene_samuels_intro_echo thread namespace_61df759ff4848e08::function_29164af2d4d89658();
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_spawn_memory_jump_01", "flag_spawn_memory_jump_01");
  level utility::flag_wait("flag_spawn_memory_jump_01");
  level utility::flag_set("intro_samuels_pres_vo");
  level thread function_2e0b21a528532f51();
  scene_samuels_intro_echo thread scene::play(undefined, "Echo");
  var_6dcd6d1e9b245b9d = scene_samuels_intro_echo scene::function_b3c7b792a7a154fa(0);
  level thread namespace_61df759ff4848e08::function_f8c90a6db244c560(scene_samuels_intro_echo, "Echo_Samuels");
  wait var_6dcd6d1e9b245b9d;
  level thread function_3ab6bc1e8d597385();
  level namespace_61df759ff4848e08::function_764ab44db9a7fa96(activity_instance, "OB_VIRGO_FREEWAY_INVERTED", "int_memory_jump_01", "flag_virgo_memory_jump_01_done", "flag_intro_to_inverted_bink_done", 0, 256);
  level utility::flag_set("flag_virgo_freeway_intro_done");
  level thread namespace_61df759ff4848e08::function_fdd5b4c27ba17b79("medium");

  foreach(player in level.players) {
    player utility::function_3097ce0f6896559b("virgo_freeway_intro");
  }
}

function function_18b492b7db113b16() {
  level utility::flag_wait("flag_spawn_bo2_civs_flee");
  var_41f26042f7f9a6ae = &"sat_ob_story_missions/virgo_flicker_hint";

  foreach(player in level.players) {
    player thread hints::function_877f39954b831832("teleport_hint", var_41f26042f7f9a6ae, 4);
  }
}

function function_3ab6bc1e8d597385() {
  level utility::flag_wait("int_memory_jump_01");

  foreach(player in level.players) {
    player playRumbleOnEntity("heavy_3s");
  }
}

function function_2e0b21a528532f51() {
  wait 2;
  bm_cradle_portal_clip_01 = getEnt("bm_cradle_portal_clip_01", "targetname");
  bm_cradle_portal_clip_01 show();
  activateworldevent("lgt_portal_1");
  level utility::exploder("fx_warp_01");
  bm_cradle_portal_clip_01 namespace_2e934bd8682aa640::function_3c3f27e9fc553deb("flag_intro_to_inverted_bink_done");
  wait 1.8;

  foreach(player in level.players) {
    player playRumbleOnEntity("damage_heavy");
  }

  level thread namespace_61df759ff4848e08::function_fdd5b4c27ba17b79("light");
}

function function_fdc40965ffe7e8f2() {
  scene_intro_bo2_truck_jump = utility::getStruct("scene_intro_bo2_truck_jump", "targetname");
  scene_intro_bo2_truck_jump thread namespace_61df759ff4848e08::function_29164af2d4d89658();
  scene_intro_bo2_truck_jump thread scene::play(undefined, "loop");
  level utility::flag_wait("flag_spawn_bo2_hover_jet");
  scene_intro_bo2_truck_jump thread scene::play(undefined, "enter");
}

function function_460eae228b3813f3() {
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_spawn_bo2_hover_jet", "flag_spawn_bo2_hover_jet");
  level utility::flag_wait("flag_spawn_bo2_hover_jet");

  foreach(player in level.players) {
    player playRumbleOnEntity("damage_heavy");
  }

  level thread namespace_61df759ff4848e08::function_fdd5b4c27ba17b79("light");
  scene_intro_bo2_jet_hover = utility::getStruct("scene_intro_bo2_jet_hover", "targetname");
  scene_intro_bo2_jet_hover thread namespace_61df759ff4848e08::function_29164af2d4d89658();
  scene_intro_bo2_jet_hover thread namespace_2e934bd8682aa640::function_45d0930e6846da7e("hover_jet");
  scene_intro_bo2_jet_hover scene::play();
  level utility::flag_set("flag_hover_jet_scene_complete");
}

function function_3355f9bd48ae9ff4() {
  scene_intro_bo2_crashsite_crawl = utility::getStruct("scene_intro_bo2_crashsite_crawl", "targetname");
  scene_intro_bo2_crashsite_crawl thread scene::play(undefined, "Init");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_spawn_bo2_civs_flee_01", "flag_spawn_bo2_civs_flee_01");
  level utility::flag_wait("flag_spawn_bo2_civs_flee_01");
  overlord::function_e155a19c69aed191(level.players);
  level utility::flag_set("flag_play_civs_fleeing_vo");
  scene_intro_bo2_civs_flee = utility::getStruct("scene_intro_bo2_civs_flee", "targetname");
  scene_intro_bo2_civs_flee thread scene::play(undefined, "Location1");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_spawn_bo2_crawlout", "flag_spawn_bo2_crawlout");
  level utility::flag_wait("flag_spawn_bo2_crawlout");
  scene_intro_bo2_crashsite_crawl thread namespace_61df759ff4848e08::function_29164af2d4d89658();
  scene_intro_bo2_crashsite_crawl scene::play();
  level utility::flag_set("flag_crawl_out_complete");
}

function function_6424a88156901f02() {
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_spawn_bo2_civs_flee", "flag_spawn_bo2_civs_flee");
  level utility::flag_wait("flag_spawn_bo2_civs_flee");
  scene_intro_bo2_civs_flee = utility::getStruct("scene_intro_bo2_civs_flee", "targetname");
  scene_intro_bo2_civs_flee thread scene::play(undefined, "Location2");
}