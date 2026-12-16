/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3148c59b219b1945.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_3edd59d0d3fc3262;
#using script_48ec1199d1f8943d;
#using script_5fc1b76d5342bc8c;
#using script_636bd827a012af12;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\hud_util;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_58df2241022d3a6d;

function private autoexec __init__system__() {
  system::register(#"hash_f810dcc5b3452a48", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_ARIES_BOSS_OUTRO";
  activity_common::registeractivitytype("OB_ARIES_BOSS_OUTRO", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_ARIES_BOSS_OUTRO", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_ARIES_BOSS_OUTRO", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_ARIES_BOSS_OUTRO", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_ARIES_BOSS_OUTRO");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_a3f77fecd579b4f8();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  namespace_299913de46d0a77::mark_complete(level.players, #"aries_complete");
  namespace_b451b5202140ccde::completed(level.players);
  activity_instance function_28aadbb38098c6d1();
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
    activity_instance thread function_4a8db32e63d9dc0f(player);
  }
}

function function_a3f77fecd579b4f8() {
  activity_instance = self;
}

function function_28aadbb38098c6d1() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level childthread function_dd4c9c5dbe38e2f0(activity_instance);
  level utility::flag_set("flag_aries_boss_outro_start");
  ob_story_mission_utils::function_c74ebb143a777f9a();
  namespace_d11629872d017c15::function_3252c2960956652c();

  if(ob::nightmare()) {
    ob_story_mission_utils::function_f20a9fe6c594f5b3(0);

    foreach(player in level.players) {
      player thread hud_util::fade_in(0.5, "black");
      player utility::callsharedfunc(#"hash_561b73e89e879cb7", #"hash_3fa3c8cca94e4308", "aries");
    }

    level utility::flag_set("flag_aries_reward");
    origin = (-18453, 23433, 2200);
    angles = (0, 90, 0);
    ob_story_mission_utils::function_e1f7ae6f70c4b0c1(origin, angles, undefined, "OB_ARIES_BOSS_PHASETHREE");
  }

  level utility::flag_set("flag_aries_boss_outro_end");
}

function function_4a8db32e63d9dc0f(player) {
  activity_instance = self;
}

function function_dd4c9c5dbe38e2f0(activity_instance) {
  var_7e7dc3f64e33360a = utility::getStructArray("mars_phasethree_respawn_override", "targetname");

  if(isDefined(var_7e7dc3f64e33360a)) {
    ob_story_mission_utils::function_951c981f223e8243(var_7e7dc3f64e33360a);
  }
}