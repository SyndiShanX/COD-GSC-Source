/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_12d8132da66cbb07.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_3d4b3584d0660f20;
#using script_66878054d141dbc0;
#using script_b6e1b91bd537d5b;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\hud_util;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_aeaed18fa4c7051f;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_be394275a8418214", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LEO_JUNGLE_ESCAPE";
  activity_common::registeractivitytype("OB_LEO_JUNGLE_ESCAPE", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LEO_JUNGLE_ESCAPE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LEO_JUNGLE_ESCAPE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LEO_JUNGLE_ESCAPE", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_LEO_JUNGLE_ESCAPE");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_1a0a54e3cd607948();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  level.request_ids = [];
  activity_instance thread function_255bca63e63cf781();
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
    activity_instance thread player_setup(player);
  }
}

function function_7b253d2a921e4cbd() {}

function player_setup(player) {
  activity_instance = self;
}

function function_1a0a54e3cd607948() {
  level thread namespace_4fae4dbdcfe7db94::function_46c7dd890b4e2bbb();
  level thread namespace_4fae4dbdcfe7db94::function_3c8a17513e90ef86();
}

function function_255bca63e63cf781() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(!level utility::flag("flag_jungle_mansion_defend_end_vo_complete")) {
    wait 1;
  }

  thread namespace_9ecaa3f24c4e395f::function_1d1ed620cc2b6a30();
  level utility::flag_wait("flag_jungle_escape_end_vo_complete");
  wait 3;
  thread function_1a716e982a5c8a00();
  level utility::flag_wait("jungle_escape_complete");
  coop::function_806fae511d5f0af8("sat_wc_mission1");
  activity_instance_common::endactivity(self, 1);

  iprintlnbold("<dev string:x24>");
}

function function_1a716e982a5c8a00() {
  thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("light", 2);

  foreach(player in level.players) {
    player thread hud_util::fade_out(0.75, "black");
  }

  wait 1;
  level utility::flag_set("jungle_escape_complete");
}