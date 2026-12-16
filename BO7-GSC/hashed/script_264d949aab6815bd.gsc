/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_264d949aab6815bd.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_636bd827a012af12;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_937f7263647a223f;

function private autoexec __init__system__() {
  system::register(#"hash_a3d16c31b501a50", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_ARIES_RIVER_INTRO";
  activity_common::registeractivitytype("OB_ARIES_RIVER_INTRO", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_ARIES_RIVER_INTRO", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_ARIES_RIVER_INTRO", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_ARIES_RIVER_INTRO", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_ARIES_RIVER_INTRO");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_c4277dae1d62f836();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance function_9c9ce336354ad59f();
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
    activity_instance thread function_2ff957d91463c8bd(player);
  }
}

function function_c4277dae1d62f836() {
  activity_instance = self;
}

function function_9c9ce336354ad59f() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  ob_story_mission_utils::function_6314f03dfe2adbc5();
}

function function_2ff957d91463c8bd(player) {
  activity_instance = self;
}