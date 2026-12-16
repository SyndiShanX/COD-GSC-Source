/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6ea21b1569e5c662.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_636bd827a012af12;
#using script_6cb474d53fa1382c;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_ffe59e3292ddd682;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_dc8dc30b621a69fb", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LIBRA_IGC_BOSS_INTRO";
  activity_common::registeractivitytype("OB_LIBRA_IGC_BOSS_INTRO", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_IGC_BOSS_INTRO", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_IGC_BOSS_INTRO", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_IGC_BOSS_INTRO", 3, &function_d4acef179eb9f9b2);
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance start();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  activity_instance main();
  activity_instance_common::endactivity(self, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_92a18d0f692a346b() {
  ob_story_mission_utils::function_689502f655e7322f("OB_LIBRA_IGC_BOSS_INTRO");
}

function function_7b253d2a921e4cbd() {}

function start() {}

function main() {
  activity_instance = self;
  activity_instance function_92a18d0f692a346b();
  level thread namespace_e9f211e55bd34cf6::function_96910d9608e728ce("armory_to_processing_door_trigger", #script_noteworthy, 1);
  thread namespace_e9f211e55bd34cf6::function_cabd5f53e8d27f19(["hoist_interact_scene_a", "hoist_interact_scene_b"]);
  level utility::flag_wait("story_mission_party_check_complete");
  options = spawnStruct();
  options.structs = ob_story_mission_utils::function_d1036f8fc4599286("OB_LIBRA_BOSS_1");
  options.timeout = 95;
  options.var_cf3cd026b466658c = "flag_boss_intro_regroup_countdown_finished";
  options.countdown = -1;
  utility::flag_set("flag_igc_boss_intro_start");
  coop::function_dd1f5272db910886("sat_libra_boss_intro", options);
  utility::flag_set("flag_igc_boss_intro_done");
}