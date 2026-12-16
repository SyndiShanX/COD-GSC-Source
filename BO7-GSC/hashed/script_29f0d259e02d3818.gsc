/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_29f0d259e02d3818.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_21f6168ac622f17e;
#using script_636bd827a012af12;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_c04868e220711309;

function private autoexec __init__system__() {
  system::register(#"hash_ec7e3768d4fa4eba", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_GEMINI_PRISON_INTRO";
  activity_common::registeractivitytype("OB_GEMINI_PRISON_INTRO", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_PRISON_INTRO", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_PRISON_INTRO", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_PRISON_INTRO", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_GEMINI_PRISON_INTRO");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_ba10287ede524abb();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance function_d7d4e87e67e20cc();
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
    activity_instance thread function_87be430275eeaf52(player);
  }
}

function function_87be430275eeaf52(player) {
  activity_instance = self;

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {}

  player thread namespace_3e6626bdf8d0fbba::function_5e0ec074b46e6e09("flag_prison_underground_weapon_up");
  player setstance("stand", 1, 1);
}

function function_ba10287ede524abb() {
  activity_instance = self;
  namespace_3e6626bdf8d0fbba::function_34a3d0cff5de2d7d();
  namespace_3e6626bdf8d0fbba::function_dfcbf5f9b3b2e6a0();
}

function function_d7d4e87e67e20cc() {
  activity_instance = self;
  structs = ob_story_mission_utils::function_d1036f8fc4599286("OB_GEMINI_PRISON_INTRO");
  level thread coop::function_dd1f5272db910886("sat_gemini_cabin_exit", {
    #var_f30dcea9829795ca: 1, #var_a012c884853e8bb6: "gemini_squadBeginCinematic", #countdown: 0, #timeout: 75, #flag: "flag_gemini_cabin_exit_igc_complete", #structs: structs
  });
  level utility::flag_wait_any("gemini_squadBeginCinematic", "flag_gemini_cabin_exit_igc_complete");

  foreach(player in level.players) {
    player notify(#"notify_prison_intro_cinematic_starting");
  }

  level utility::flag_wait("flag_gemini_cabin_exit_igc_complete");
  level.var_daa8e6704828e14f = 0;
  activity_instance utility::flag_set("flag_prison_intro_complete");
}