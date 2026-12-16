/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7b6b0f5ae53538bb.gsc
**********************************************/

#using script_148f412c569f3293;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_34b50456e3922412;
#using script_636bd827a012af12;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\mp_agent;

#namespace namespace_9165d05c7f748253;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_1019e664bcf6fdf6", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_ARIES_NM_BARGE";
  activity_common::registeractivitytype("OB_ARIES_NM_BARGE", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_ARIES_NM_BARGE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_ARIES_NM_BARGE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_ARIES_NM_BARGE", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_ARIES_NM_BARGE");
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

function player_setup(player) {}

function function_d9aa246a2cd18b18() {}

function function_74558de0340b871() {
  activity_instance = self;
  level.var_bd2748e149a8024b = self;
  level.var_d94a8b418a9c1345 = self;
  level.var_a84a0b127c7aae01 = "OB_ARIES_NM_BARGE";
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level._effect["enemy_vfx"] = loadfxasset("vfx_sat_wc_ai_cradle_spawn_burst_med_01");
  var_16130d7f9fdbedc2 = getscriptablearray("weakpoint_vine_3", "script_noteworthy")[0];
  level thread function_2c0c2f0f672423bf(3, var_16130d7f9fdbedc2);
  var_945a82797e279bfd = getEnt("mars_body", "targetname");

  if(isDefined(var_945a82797e279bfd)) {
    var_945a82797e279bfd delete();
  }

  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("struct_nm_medkit_barge", "flag_nm_barge_complete", 1);
  struct = utility::getStruct("struct_barge_defend_drop_2", "targetname");
  namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(struct.origin, "super_mega_jump", "super_grappling_hook", #"tactical");
  namespace_f2edc2f859db17b9::function_1f2648b3b22d9816();
  var_39e71488b26648ed = ["encounter_nm_barge_activity_1", "encounter_nm_barge_activity_2"];
  var_2bc08dcf2d804c1b = ["barge_cap_point_1", "barge_cap_point_2", "barge_cap_point_3"];
  function_a25acb62ddab20e2("nm_minion_cradle", 1);
  level.var_6300fea966601734 = [7, 10, 12, 15];
  var_a1b9d8e711879acc = [undefined, undefined];
  level.var_ef60075745b69ef9 = 20;
  namespace_f2edc2f859db17b9::function_3c06bea68f7652a6("struct_capture_br_circle", var_2bc08dcf2d804c1b, var_39e71488b26648ed, var_a1b9d8e711879acc, undefined, %"hash_53ff00c32fc521e1");
  level.var_ef60075745b69ef9 = undefined;
  function_a25acb62ddab20e2("nm_minion_cradle", 0);
  namespace_f2edc2f859db17b9::function_84459efff01fab5f();
  utility::add_fx("disciple_trail_vfx", "vfx_sat_wc_vgo_crr_boss_attack_mouth_projectile_trail");
  level.var_6ac65a56e9e60396 = "OB_ARIES_NM_CHURCH";
  var_745a6a1a2321cac8 = [];
  var_745a6a1a2321cac8[var_745a6a1a2321cac8.size] = "sat_spawner_zombie_disciple_skoll_ob";
  level utility::flag_set("flag_disciple_circle");
  namespace_f2edc2f859db17b9::function_d8646b4354e0e12a("struct_nm_barge_boss", "nm_barge_boss_struct", 1500, var_745a6a1a2321cac8, 1, "encounter_nm_barge_miniboss", undefined, undefined, %"hash_53ff01c32fc52394");
  level utility::flag_clear("flag_disciple_circle");
  var_c4f24b21d84eefdf = getEntArray("nm_barge_cover", "targetname");

  if(isDefined(var_c4f24b21d84eefdf)) {
    utility::array_delete(var_c4f24b21d84eefdf);
  }

  level.var_6ac65a56e9e60396 = undefined;
  level utility::flag_set("flag_nm_barge_complete");
  namespace_f2edc2f859db17b9::function_bb4673659d2de98f("OB_ARIES_NM_BOSS");
  level.var_6ac65a56e9e60396 = "OB_ARIES_NM_BOSS";
  level thread namespace_f2edc2f859db17b9::function_5dd43e7cb0682d57("struct_nm_barge_boss", "OB_ARIES_NM_BOSS");
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_2c0c2f0f672423bf(index, var_16130d7f9fdbedc2) {
  var_16130d7f9fdbedc2 setscriptablepartstate("base", "dead");
  var_16130d7f9fdbedc2 hide();
  var_4447097a75e6472c = getEnt("e_jungle_root_collision_" + index, #targetname);
  var_56cf84db448aa3ad = getscriptablearray("vine_claw_" + index, #script_noteworthy);
  var_1f65c97a73de5883 = [];
  var_1f65c97a73de5883[var_1f65c97a73de5883.size] = var_4447097a75e6472c;

  while(true) {
    if(isDefined(var_4447097a75e6472c.target)) {
      var_4447097a75e6472c = getEnt(var_4447097a75e6472c.target, "targetname");
      var_1f65c97a73de5883[var_1f65c97a73de5883.size] = var_4447097a75e6472c;
    } else {
      break;
    }

    waitframe();
  }

  for(i = 0; i < var_1f65c97a73de5883.size; i++) {
    var_1f65c97a73de5883[i] delete();
    waitframe();
  }

  foreach(var_514041e713ec83b5 in var_56cf84db448aa3ad) {
    var_514041e713ec83b5 setscriptablepartstate("base", "dead");
  }
}

function function_56e9168d9778cd40() {
  level utility::flag_wait("flag_defend_event_done_1");
  level.var_25d482efa82424c7 = [];

  switch (level.players.size) {
    case 1:
      heavy_ai_spawn_pos_01 = utility::getStruct("heavy_ai_spawn_pos_01", "targetname");
      level.var_25d482efa82424c7[0] = heavy_ai_spawn_pos_01;
      break;
    case 2:
      heavy_ai_spawn_pos_01 = utility::getStruct("heavy_ai_spawn_pos_01", "targetname");
      level.var_25d482efa82424c7[0] = heavy_ai_spawn_pos_01;
      break;
    case 3:
      heavy_ai_spawn_pos_01 = utility::getStruct("heavy_ai_spawn_pos_01", "targetname");
      heavy_ai_spawn_pos_02 = utility::getStruct("heavy_ai_spawn_pos_02", "targetname");
      heavy_ai_spawn_pos_03 = utility::getStruct("heavy_ai_spawn_pos_03", "targetname");
      level.var_25d482efa82424c7[0] = heavy_ai_spawn_pos_01;
      level.var_25d482efa82424c7[1] = heavy_ai_spawn_pos_02;
      level.var_25d482efa82424c7[2] = heavy_ai_spawn_pos_03;
      break;
    case 4:
      heavy_ai_spawn_pos_01 = utility::getStruct("heavy_ai_spawn_pos_01", "targetname");
      heavy_ai_spawn_pos_02 = utility::getStruct("heavy_ai_spawn_pos_02", "targetname");
      heavy_ai_spawn_pos_03 = utility::getStruct("heavy_ai_spawn_pos_03", "targetname");
      level.var_25d482efa82424c7[0] = heavy_ai_spawn_pos_01;
      level.var_25d482efa82424c7[1] = heavy_ai_spawn_pos_02;
      level.var_25d482efa82424c7[2] = heavy_ai_spawn_pos_03;
      break;
  }

  foreach(spawn_point in level.var_25d482efa82424c7) {
    boss = mp_agent::spawnnewagentaitype("sat_ob_enemy_cradle_hvt_jugg_minigun", spawn_point.origin, spawn_point.angles, "team_hundred_ninety");
    thread namespace_f2edc2f859db17b9::function_b53ea05f5728ec9a(undefined, "flag_defend_done", boss, undefined);
  }
}