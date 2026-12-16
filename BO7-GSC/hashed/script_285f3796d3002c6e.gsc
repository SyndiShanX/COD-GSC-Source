/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_285f3796d3002c6e.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;

#namespace namespace_75a2c267f2605366;

function private autoexec __init__system__() {
  system::register(#"hash_7db7b6e0e3424449", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_CAPRICORN_MISSION_LAUNCH", &activity_type_init);
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("REV_OB_CAPRICORN_MISSION_LAUNCH", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("REV_OB_CAPRICORN_MISSION_LAUNCH", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("REV_OB_CAPRICORN_MISSION_LAUNCH", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("REV_OB_CAPRICORN_MISSION_LAUNCH", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "REV_OB_CAPRICORN_MISSION_LAUNCH");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left_activity, "REV_OB_CAPRICORN_MISSION_LAUNCH");
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  wait 1;

  iprintlnbold("<dev string:x24>");

  wait 3;
  activity_instance_common::endactivity(activity_instance, 1);
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_cb3c402b71a62d43() {
  return (0, 0, 0);
}

function function_470b4f0cecef4cf4() {
  var_983974fc347bb3cb = spawnStruct();
  var_983974fc347bb3cb.origin = (0, 0, 0);
  var_983974fc347bb3cb.angles = (0, 0, 0);
}

function player_joined_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
}

function player_left_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
}