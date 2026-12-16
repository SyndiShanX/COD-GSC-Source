/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4c4330bad5b7fb6e.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;

#namespace namespace_c12ffbbe1095ddec;

function private autoexec __init__system__() {
  system::register(#"hash_58deb69f76e1f9ad", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_CONTRACT_BOMBPLANT", &activity_type_init);
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_CONTRACT_BOMBPLANT", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_CONTRACT_BOMBPLANT", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_CONTRACT_BOMBPLANT", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BR_CONTRACT_BOMBPLANT", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "BR_CONTRACT_BOMBPLANT");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left_activity, "BR_CONTRACT_BOMBPLANT");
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

function player_joined_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
}

function player_left_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
}