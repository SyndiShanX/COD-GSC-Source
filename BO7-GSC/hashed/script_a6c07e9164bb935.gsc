/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_a6c07e9164bb935.gsc
*********************************************/

#using script_148f412c569f3293;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_34b50456e3922412;
#using script_3d4b3584d0660f20;
#using script_636bd827a012af12;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_cb3cb24a70826771;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_88cd515e7238ad3e", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LEO_NM_JUNGLE";
  activity_common::registeractivitytype("OB_LEO_NM_JUNGLE", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LEO_NM_JUNGLE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LEO_NM_JUNGLE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LEO_NM_JUNGLE", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_LEO_NM_JUNGLE");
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
  if(isDefined(level.var_165dbdc05ddd1253)) {
    player thread ob_story_mission_utils::function_16e0adef86e5d052("zombie_phobos_healthbar", level.var_165dbdc05ddd1253);
  }
}

function function_d9aa246a2cd18b18() {
  level thread namespace_4fae4dbdcfe7db94::function_46c7dd890b4e2bbb();
  level thread namespace_4fae4dbdcfe7db94::function_3c8a17513e90ef86();
  utility::exploder("leo_nic_rocks_falling");
}

function function_74558de0340b871() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level._effect["enemy_vfx"] = loadfxasset("vfx_sat_wc_ai_cradle_spawn_burst_med_01");
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("struct_nm_nicaragua_item", "flag_nm_jungle_complete", 1);
  level.var_bd2748e149a8024b = self;
  level.var_d94a8b418a9c1345 = self;
  level.var_a84a0b127c7aae01 = "OB_LEO_NM_JUNGLE";
  level.var_6ac65a56e9e60396 = "OB_LEO_NM_JUNGLE";
  struct = utility::getStruct("nm_circle_start", "targetname");
  namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(struct.origin, "super_annihilator", "super_war_machine", #"default");
  level thread ob_story_mission_utils::function_e6799e9a19df2365("struct_nm_cache_jungle");
  namespace_f2edc2f859db17b9::function_1f2648b3b22d9816();
  var_939510aadf063eb4 = ["nm_circle_wave_0", "nm_circle_wave_1", "nm_circle_wave_2", "nm_circle_wave_3"];
  var_39e71488b26648ed = ["nm_encounter_nicaragua_activity_00", "nm_encounter_nicaragua_activity_01", "nm_encounter_nicaragua_activity_02", "nm_encounter_nicaragua_activity_03"];
  var_4a3fc3b6173da92f = [5, 10, 10, 8];
  level.var_6300fea966601734 = [10, 14, 18, 22];
  function_a25acb62ddab20e2("nm_minion_guild", 1);
  level.var_3e32ff3121dd8dbf = 20 + level.players.size * 20;
  level.var_193d16d74af520ea = 2;
  namespace_f2edc2f859db17b9::function_44bcd5233c8a155d("nm_circle_start", var_939510aadf063eb4, var_39e71488b26648ed, var_4a3fc3b6173da92f, 512, 0, %"hash_3a042c199de86df1");
  function_a25acb62ddab20e2("nm_minion_guild", 0);
  namespace_f2edc2f859db17b9::function_84459efff01fab5f();
  level.var_6300fea966601734 = undefined;
  namespace_f2edc2f859db17b9::function_bad3def5cf63c2b9("struct_zrex_circle_static", "nightmare_nicaragua_boss_struct", 1000, "sat_spawner_zombie_phobos_ob", 1, "team_two_hundred", 1);
  wait 5;
  level callback::callback(#"hash_4764e49d7d893055", {
    #players: level.players
  });
  activity_instance_common::endactivity(activity_instance, 1);
}