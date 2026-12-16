/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_743d6d0ac8395ae6.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_636bd827a012af12;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_f87c33e0e013f75f;

function private autoexec __init__system__() {
  system::register(#"hash_62e1aec6a7593a4a", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_GEMINI_TUNNELS_INTRO";
  activity_common::registeractivitytype("OB_GEMINI_TUNNELS_INTRO", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_TUNNELS_INTRO", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_TUNNELS_INTRO", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_TUNNELS_INTRO", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_GEMINI_TUNNELS_INTRO");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_38567d3d47554c83();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance function_ea1b3be11136a394();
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
    activity_instance thread function_ddc2a6dd8c8ebfba(player);
  }
}

function function_38567d3d47554c83() {
  activity_instance = self;
}

function function_ea1b3be11136a394() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  ob_story_mission_utils::function_6314f03dfe2adbc5();
}

function function_ddc2a6dd8c8ebfba(player) {
  activity_instance = self;
}