/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_118187ef506ab67c.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_21f6168ac622f17e;
#using script_636bd827a012af12;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_dfd32b0b4c09c64d;

function private autoexec __init__system__() {
  system::register(#"hash_c6a4b086d4f1d818", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_GEMINI_CABIN_INTRO";
  activity_common::registeractivitytype("OB_GEMINI_CABIN_INTRO", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_CABIN_INTRO", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_CABIN_INTRO", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_CABIN_INTRO", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_GEMINI_CABIN_INTRO");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_c86cc409f6e8f4ad();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance function_bebc9a20829c2d86();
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
    activity_instance thread function_ec3fa19d0892c9ec(player);
  }
}

function function_c86cc409f6e8f4ad() {
  activity_instance = self;
  level utility::flag_set("flag_tunnels_pit_complete");
  namespace_3e6626bdf8d0fbba::function_34a3d0cff5de2d7d();
  namespace_3e6626bdf8d0fbba::function_dfcbf5f9b3b2e6a0();
}

function function_bebc9a20829c2d86() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  structs = ob_story_mission_utils::function_d1036f8fc4599286("OB_GEMINI_CABIN_WILDERNESS");
  level coop::function_dd1f5272db910886("sat_gemini_control_room", {
    #var_cd36d07b9fd39207: 1, #Initiator: level.var_855d7f7cba4d73e3, #timeout: 50, #structs: structs
  });
  activity_instance utility::flag_set("OB_GEMINI_CABIN_INTRO_COMPLETE");
}

function function_ec3fa19d0892c9ec(player) {
  activity_instance = self;

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {}
}