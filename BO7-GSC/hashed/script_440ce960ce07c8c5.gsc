/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_440ce960ce07c8c5.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_3d4b3584d0660f20;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\coop;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_leo\mp_sat_ob_leo_audio;

#namespace namespace_4891183a38168ea3;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_c53d4af0fcdc0fae", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LEO_FACILITY_TO_JUNGLE";
  activity_common::registeractivitytype("OB_LEO_FACILITY_TO_JUNGLE", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_TO_JUNGLE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_TO_JUNGLE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_TO_JUNGLE", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_LEO_FACILITY_TO_JUNGLE");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_2ec5890d894d8a94();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  activity_instance thread function_2e46fd7395de145();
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

function function_2ec5890d894d8a94() {
  namespace_4fae4dbdcfe7db94::unlock_door("atrium_to_nic_door");
  thread namespace_4fae4dbdcfe7db94::function_5bc972408ebad07a();
  thread namespace_4fae4dbdcfe7db94::function_81942b7272d9ec15();
  hwconfiguratoraddasset(%"hw_sat_ob_fogheightmapfade_1");
}

function function_2e46fd7395de145() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(!level utility::flag("facility_escape_2_complete")) {
    struct = utility::getStruct("facility_to_jungle_door_interact");
    prompt = gameobjects::createhintobject(struct.origin, "HINT_BUTTON", undefined, &"mp_dmz_locks/unlock_door");
    prompt waittill(#"trigger", player);
    prompt delete();
  }

  structs = ob_story_mission_utils::function_d1036f8fc4599286("OB_LEO_JUNGLE_INTRO");
  var_cc349b458e65d865 = utility::getStruct("facility_to_jungle_door_interact");
  level thread coop::function_dd1f5272db910886("sat_leo_igc_trans_nic", {
    #Initiator: var_cc349b458e65d865, #timeout: 77, #flag: "flag_leo_transition_igc_done", #var_cf3cd026b466658c: "flag_leo_transition_igc_start", #structs: structs
  });
  level utility::flag_wait("flag_leo_transition_igc_start");
  level notify(#"hash_e9f85cf1a2dc8e0d");

  foreach(player in level.players) {
    player thread namespace_ffc8435b0f244783::function_92b919d7fcfede0f();
  }

  utility::stop_exploder("facility_cradle_volumes");
  level utility::flag_wait("flag_leo_transition_igc_done");
  thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("light", 3);
  hwconfiguratorremoveasset(%"hw_sat_ob_fogheightmapfade_1");
  level utility::flag_set("facility_to_jungle_complete");
  activity_instance_common::endactivity(activity_instance, 1);
}