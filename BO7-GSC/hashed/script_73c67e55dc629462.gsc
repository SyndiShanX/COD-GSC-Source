/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_73c67e55dc629462.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_202e04c9289e7ba8;
#using script_636bd827a012af12;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_878cc9ab403e8c33;

function private autoexec __init__system__() {
  system::register(#"hash_923b8ace207c857c", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_CAPRICORN_BOAT";
  activity_common::registeractivitytype("OB_CAPRICORN_BOAT", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_CAPRICORN_BOAT", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_CAPRICORN_BOAT", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_CAPRICORN_BOAT", 3, &function_d4acef179eb9f9b2);
  activity_common::function_944074f3079c1d4e("OB_CAPRICORN_BOAT", 9, &activity_cleanup);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_CAPRICORN_BOAT");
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

function activity_cleanup() {}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance main();
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");

  if(level.Capricorn.boats) {
    foreach(player in level.players) {
      level thread function_8c486bcd41c2aab7(player);
    }
  }
}

function player_joined_activity(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;

  foreach(player in player_list) {
    activity_instance thread player_setup(player);
  }
}

function start() {
  activity_instance = self;
  namespace_94dcf7afcbce50b9::function_aa6018fc7bc95be6();
  namespace_94dcf7afcbce50b9::function_6000b34e76e11764();
}

function main() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_BOAT");

  foreach(player in level.players) {
    player thread namespace_94dcf7afcbce50b9::function_14ef622671fda1d7();
  }

  var_7b5a1c7376d02626 = utility::getStruct("OB_CAPRICORN_HIJACK_OBJECTIVE", "targetname");
  var_d1f71302821e4d58 = activity_instance ob_story_mission_utils::function_b9cb179f9577f32a(var_7b5a1c7376d02626.origin, 0);
  level utility::flag_wait("OB_CAPRICORN_REACHED_HIJACK");
  activity_instance ob_story_mission_utils::function_356faab252b1720a(var_d1f71302821e4d58);
}

function private player_setup(player) {
  activity_instance = self;
  utility::callsharedfunc(#"gametype", #"hash_b64530c1428fda8", player);
  player thread namespace_94dcf7afcbce50b9::function_ac60bfbecdb7332a();
}

function private function_8c486bcd41c2aab7(player) {
  player endon(#"disconnect");
  var_7b5a1c7376d02626 = utility::getStruct("OB_CAPRICORN_HIJACK_OBJECTIVE", "targetname");
  var_b02273968e3fffda = 4000000;

  while(true) {
    if(isalive(player) && distancesquared(player.origin, var_7b5a1c7376d02626.origin) < var_b02273968e3fffda) {
      player val::set("capricorn_boat", "vehicle_use", 0);
      break;
    }

    waitframe();
  }
}