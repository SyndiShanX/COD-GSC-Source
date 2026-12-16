/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_30547304a4b28bd6.gsc
**********************************************/

#using script_148f412c569f3293;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_34b50456e3922412;
#using script_3d4b3584d0660f20;
#using script_636bd827a012af12;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\chyron;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_8ed5a37380e6f012;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_f5f6f85e5b0c7961", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LEO_NM_ATRIUM";
  activity_common::registeractivitytype("OB_LEO_NM_ATRIUM", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LEO_NM_ATRIUM", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LEO_NM_ATRIUM", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LEO_NM_ATRIUM", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_LEO_NM_ATRIUM");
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

function function_d9aa246a2cd18b18() {
  level thread namespace_4fae4dbdcfe7db94::function_46c7dd890b4e2bbb();
  level thread namespace_4fae4dbdcfe7db94::function_3c8a17513e90ef86();
  utility::exploder("leo_nic_rocks_falling");
}

function function_74558de0340b871() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  chyron::function_d41002779543c80e(undefined, 0.01, 0.01);
  level.var_bd2748e149a8024b = self;
  level.var_d94a8b418a9c1345 = self;
  level.var_a84a0b127c7aae01 = "OB_LEO_NM_ATRIUM";
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("struct_nm_atrium_item", "flag_nm_atrium_complete", 1);
  level._effect["enemy_vfx"] = loadfxasset("vfx_sat_wc_ai_cradle_spawn_burst_med_01");
  thread namespace_4fae4dbdcfe7db94::function_d2eaefb295692571();
  struct = utility::getStruct("nightmare_atrium_struct_1", "targetname");
  namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(struct.origin, "super_shadow_break", "super_bubble_shield", #"default");
  level thread ob_story_mission_utils::function_e6799e9a19df2365("struct_nm_cache_atrium");
  namespace_f2edc2f859db17b9::function_1f2648b3b22d9816(undefined, "nm_overlord_glich_start");
  function_a25acb62ddab20e2("nm_minion_guild", 1);
  level.var_193d16d74af520ea = 2.5;
  var_a1b9d8e711879acc = [undefined, "sat_ob_enemy_cradle_specialist_shielded", "sat_ob_enemy_cradle_hvt_jugg_minigun"];
  level utility::flag_set("flag_multi_capture_event");
  namespace_f2edc2f859db17b9::function_a98422f368e1c2c("nightmare_atrium_boss_struct", "nm_encounter_atrium_activity", 0, var_a1b9d8e711879acc, %"hash_3a0430199de874bd");
  level utility::flag_clear("flag_multi_capture_event");
  function_a25acb62ddab20e2("nm_minion_guild", 0);
  level.var_193d16d74af520ea = undefined;
  winners = [];

  foreach(player in level.players) {
    if(!player.var_84b04a32e5935354) {
      winners[winners.size] = player;
    }
  }

  if(winners.size) {
    level callback::callback(#"hash_7a66622c4c71c97e", {
      #players: winners
    });
  }

  namespace_f2edc2f859db17b9::function_84459efff01fab5f();
  var_745a6a1a2321cac8 = [];
  var_745a6a1a2321cac8[var_745a6a1a2321cac8.size] = "sat_spawner_zombie_mimic_hvt_ob";
  var_745a6a1a2321cac8[var_745a6a1a2321cac8.size] = "sat_spawner_zombie_mangler_hvt_ob";
  var_745a6a1a2321cac8[var_745a6a1a2321cac8.size] = "sat_spawner_zombie_ghoul_ob_elite";
  var_745a6a1a2321cac8[var_745a6a1a2321cac8.size] = "sat_spawner_zombie_mimic_hvt_ob";
  namespace_f2edc2f859db17b9::function_7610ada426867407("nightmare_atrium_struct_1", "nightmare_atrium_boss_struct", 750, var_745a6a1a2321cac8, undefined, "nm_encounter_atrium_miniboss", undefined, undefined, %"hash_3a042d199de86fa4");
  namespace_f2edc2f859db17b9::nightmare_teleport("OB_LEO_NM_MACGUFFIN");
  level thread namespace_f2edc2f859db17b9::function_5dd43e7cb0682d57("nightmare_atrium_boss_struct", "OB_LEO_NM_MACGUFFIN");
  level utility::flag_set("flag_nm_atrium_complete");
  activity_instance_common::endactivity(activity_instance, 1);
}