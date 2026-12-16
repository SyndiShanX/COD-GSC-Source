/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_566a61b853aadf08.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_636bd827a012af12;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_9d9702cdfa2bc07c;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_f746c4e917de3d31", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LIBRA_APPROACH";
  activity_common::registeractivitytype("OB_LIBRA_APPROACH", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_APPROACH", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_APPROACH", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_APPROACH", 3, &function_d4acef179eb9f9b2);
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance setup();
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
  ob_story_mission_utils::function_689502f655e7322f("OB_LIBRA_APPROACH");
}

function function_7b253d2a921e4cbd() {}

function setup() {
  activity_instance = self;
  activity_instance function_92a18d0f692a346b();
}

function main() {
  options = spawnStruct();
  options.structs = ob_story_mission_utils::function_d1036f8fc4599286("OB_LIBRA_APPROACH");
  options.timeout = 104;
  options.countdown = 0;
  options.var_f30dcea9829795ca = 1;
  coop::function_dd1f5272db910886("sat_libra_offshore_approach", options);
  utility::flag_set("flat_sat_libra_offshore_approach_done");
}