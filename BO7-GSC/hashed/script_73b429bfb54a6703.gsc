/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_73b429bfb54a6703.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_34b50456e3922412;
#using script_3d4b3584d0660f20;
#using script_636bd827a012af12;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_9684e9a7784c6c8f;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_792f4d336b9977ac", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LEO_NM_REWARD";
  activity_common::registeractivitytype("OB_LEO_NM_REWARD", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LEO_NM_REWARD", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LEO_NM_REWARD", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LEO_NM_REWARD", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_LEO_NM_REWARD");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_d9aa246a2cd18b18();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  level.request_ids = [];

  if(!ob::nightmare()) {
    activity_instance waittill(#"_never_");
  }

  activity_instance thread function_74558de0340b871();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function player_joined_activity(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;

  foreach(player in player_list) {
    activity_instance thread player_setup(player);
  }
}

function function_7b253d2a921e4cbd() {}

function player_setup(player) {}

function function_d9aa246a2cd18b18() {
  level thread namespace_4fae4dbdcfe7db94::function_46c7dd890b4e2bbb();
  level thread namespace_4fae4dbdcfe7db94::function_3c8a17513e90ef86();
  utility::exploder("leo_nic_rocks_falling");
}

function function_74558de0340b871() {
  activity_instance = self;
  level.var_bd2748e149a8024b = self;
  level.var_d94a8b418a9c1345 = self;
  level.var_a84a0b127c7aae01 = "OB_LEO_NM_REWARD";
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  namespace_f2edc2f859db17b9::function_eb13df91776f9391("nm_reward_conv");
  var_ca3a7a105001d5de = 1;

  foreach(player in level.players) {
    player utility::callsharedfunc(#"hash_561b73e89e879cb7", #"hash_3fa3c8cca94e4308", "leo");

    if(player.pers["nm_crash_shield_used"]) {
      var_ca3a7a105001d5de = 0;
    }
  }

  if(var_ca3a7a105001d5de) {
    level callback::callback(#"hash_dfd54cbf054317d7", {
      #players: level.players
    });
  }

  struct = utility::getStruct("nightmare_boss_spawn_1", "targetname");
  ob_story_mission_utils::function_e1f7ae6f70c4b0c1(struct.origin, struct.angles, undefined, undefined, 1);
  level thread namespace_f2edc2f859db17b9::function_b2df4178a4626376();
  activity_instance_common::endactivity(activity_instance, 1);
}