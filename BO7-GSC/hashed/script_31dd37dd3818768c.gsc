/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_31dd37dd3818768c.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_3256648b54dbcce4;
#using script_636bd827a012af12;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_aries\mp_sat_ob_aries_audio;

#namespace namespace_464b5b4f8dc43ed8;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_c20edded6755ae51", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_ARIES_BOSS_INTRO";
  activity_common::registeractivitytype("OB_ARIES_BOSS_INTRO", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_ARIES_BOSS_INTRO", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_ARIES_BOSS_INTRO", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_ARIES_BOSS_INTRO", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_ARIES_BOSS_INTRO");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_7bbea8bbc47099f9();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance function_2512c852c1402b7a();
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
    activity_instance thread function_203a6c8fd44cf290(player);
  }
}

function function_7b253d2a921e4cbd() {}

function function_7bbea8bbc47099f9() {
  activity_instance = self;
  level thread namespace_828503b7950aaa5d::function_bbd9c28acb804ec6();
}

function function_2512c852c1402b7a() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_mars_arena_weapon", undefined, 1, undefined, undefined, undefined, undefined, 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_mars_arena_equipment", undefined, 1, undefined, undefined, undefined, undefined, 1);
  activity_instance thread ob_story_mission_utils::function_fa27c4afc0f886da("s_mars_armor_plates", undefined, 1);
  structs = ob_story_mission_utils::function_d1036f8fc4599286("OB_ARIES_BOSS_PHASEONE");
  level utility::flag_set("flag_aries_boss_intro_start");
  thread namespace_f5fc7cc26a37fd25::function_4c710b4033251aae();
  level coop::function_dd1f5272db910886("sat_aries_boss_intro", {
    #Initiator: level.var_855d7f7cba4d73e3, #timeout: 68, #structs: structs
  });
  level utility::flag_set("flag_aries_boss_intro_end");
  namespace_828503b7950aaa5d::function_b3ab20bd2445b581(activity_instance, 1);
  activity_instance thread namespace_828503b7950aaa5d::function_1b7a841bdb83fe4f("vfx_maze_transition_waterfall", "trig_waterfalls_p3");
  showcinematicletterboxing();
  wait 2;
  hidecinematicletterboxing(1.5, 0);
}

function function_203a6c8fd44cf290(player) {
  activity_instance = self;

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    player ob_story_mission_utils::function_2383fc8bfc3074d2();
    player ob_story_mission_utils::function_288fdad79fa2a11();
    player ob_gametype_story_mission::function_bdbb24f577154fa7("sat_wingsuit_ob_sm_reduced_mag_fov", 0);
  }
}