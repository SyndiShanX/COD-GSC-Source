/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4365d8e2df6111a6.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_3256648b54dbcce4;
#using script_636bd827a012af12;
#using script_cdd5dd8acedd45f;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\hud_util;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_455aa64cf8ac5ee8;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_ac0437aae9f166bb", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_ARIES_NIGHTMARE_INTRO";
  activity_common::registeractivitytype("OB_ARIES_NIGHTMARE_INTRO", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_ARIES_NIGHTMARE_INTRO", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_ARIES_NIGHTMARE_INTRO", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_ARIES_NIGHTMARE_INTRO", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_ARIES_NIGHTMARE_INTRO");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_506d7bb1b9b3ef9();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance function_cf818178f2f7f27a();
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
    activity_instance thread function_6ff7a39623779990(player);
  }
}

function function_92a18d0f692a346b() {
  ob_story_mission_utils::function_31f2c265b77aa2c1(2);
  ob_story_mission_utils::function_689502f655e7322f("OB_ARIES_NIGHTMARE_INTRO");
}

function function_7b253d2a921e4cbd() {}

function function_506d7bb1b9b3ef9() {
  activity_instance = self;
}

function function_cf818178f2f7f27a() {
  activity_instance = self;
  structs = ob_story_mission_utils::function_d1036f8fc4599286("OB_ARIES_NIGHTMARE_CORRIDOR");
  utility::flag_set("flag_aries_nightmare_intro_start");
  level thread coop::function_dd1f5272db910886("aries_nightmare", {
    #Initiator: level.var_855d7f7cba4d73e3, #timeout: 100, #flag: "flag_aries_nightmare_intro_complete", #structs: structs
  });
  level thread namespace_828503b7950aaa5d::function_3d7162d72da84e14();
  utility::flag_wait("flag_aries_nightmare_intro_complete");

  foreach(player in level.players) {
    player thread hud_util::fade_out(0, "black");
    player thread hud_util::fade_in(1.5, "black");
  }

  showcinematicletterboxing();
  wait 2;
  hidecinematicletterboxing(1.5, 0);
  namespace_abece581d00acbd4::function_e6f9ca6684759ebe("p2_spawn_closet", "p2_fake_floor", "ob_sat_items_enemy_zombie_aries_spawn_closet");
}

function function_6ff7a39623779990(player) {
  activity_instance = self;

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    player ob_story_mission_utils::function_2383fc8bfc3074d2();
    player ob_story_mission_utils::function_288fdad79fa2a11();
  }
}