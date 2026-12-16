/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_452cf28d9ce754dc.gsc
**********************************************/

#using script_16d8789bae43669e;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_3256648b54dbcce4;
#using script_331ef457bc246ab7;
#using script_636bd827a012af12;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_aries\mp_sat_ob_aries_audio;
#using scripts\mp\objidpoolmanager;

#namespace namespace_7e7fab28a20f0d4a;

function private autoexec __init__system__() {
  system::register(#"hash_1846716f4835ae21", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_ARIES_NIGHTMARE_CRASHSITE";
  activity_common::registeractivitytype("OB_ARIES_NIGHTMARE_CRASHSITE", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_ARIES_NIGHTMARE_CRASHSITE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_ARIES_NIGHTMARE_CRASHSITE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_ARIES_NIGHTMARE_CRASHSITE", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_ARIES_NIGHTMARE_CRASHSITE");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_8c03d0ea81c292a3();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance function_1998df23778b9a34();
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
    activity_instance thread function_c1eb561db46d6f9a(player);
  }
}

function function_8c03d0ea81c292a3() {
  activity_instance = self;
  level thread namespace_828503b7950aaa5d::function_bbd9c28acb804ec6();
}

function function_1998df23778b9a34() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("str_crashsite_weapon");
  activity_instance thread ob_story_mission_utils::function_e6799e9a19df2365("str_crashsite_weapon_cache_a", %"hash_43f0ed9b2eb8b832", 2);
  activity_instance thread ob_story_mission_utils::function_e6799e9a19df2365("str_crashsite_weapon_cache_b", %"hash_43f0ed9b2eb8b832", 2);
  activity_instance thread ob_story_mission_utils::function_e6799e9a19df2365("str_crashsite_weapon_cache_c", %"hash_43f0ed9b2eb8b832", 2);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("str_equipment_crashsite", undefined, 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("str_crashsite_lethal", "flag_aries_nightmare_crashsite_complete", 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("str_crashsite_tactical", "flag_aries_nightmare_crashsite_complete", 1);
  var_595a85cd142faf17 = getEnt("sbm_crashsite_backtrack_collision", #targetname);
  var_595a85cd142faf17 notsolid();
  activity_instance thread function_65f5f7164d453d4b();
  activity_instance thread namespace_828503b7950aaa5d::function_f8c9d6d233d0859b("trig_bp_damage_crashsite_a", "flag_aries_nightmare_tower_complete");
  activity_instance thread namespace_828503b7950aaa5d::function_f8c9d6d233d0859b("trig_bp_damage_crashsite_b", "flag_aries_nightmare_tower_complete");
  activity_instance thread namespace_828503b7950aaa5d::function_f8c9d6d233d0859b("trig_bp_damage_crashsite_c", "flag_aries_nightmare_tower_complete");
  level thread namespace_7d9329bd579b518e::function_c3bb957cf92cb470();
  activity_instance thread namespace_1f3f9eb1e9681da5::function_9dbeaf9ca833864(activity_instance, "player_catchup_tower_crashsite", "flag_aries_nightmare_crashsite_catchup_complete", 3);
  utility::flag_wait("flag_aries_nightmare_crashsite_catchup_complete");
  activity_instance thread function_1cd624651247cd7e("flag_aries_nightmare_crashsite_complete");
  var_595a85cd142faf17 solid();
  activity_instance thread function_5faaf807fde3a8a4();
  utility::flag_wait("flag_aries_crashsite_player_rush_50");
  utility::flag_wait("flag_aries_crashsite_player_rush_100");
  s_nmr_woods_prefight_interact_ref = utility::getStruct("s_nmr_woods_prefight_interact_ref", "targetname");
  interact = interaction::register_interact(s_nmr_woods_prefight_interact_ref.origin, 64, &function_ae172aeb33bc94c9, &"sat_ob_story_missions_aries/interact_woods_prefight", undefined, undefined, undefined, "HINT_BUTTON");
  interact setuseholdduration("duration_medium");
  interact waittill(#"trigger", player);
  interact delete();
  level.var_855d7f7cba4d73e3 = player;
  utility::flag_set("flag_aries_nightmare_crashsite_complete");
}

function function_c1eb561db46d6f9a(player) {
  activity_instance = self;

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    player ob_story_mission_utils::function_2383fc8bfc3074d2();
    player ob_story_mission_utils::function_288fdad79fa2a11();
  }
}

function function_844ebe51b76e8d10() {}

function function_1cd624651247cd7e(cleanup_flag) {
  var_50df729348a66213 = [];
  var_efcdd51e22f65eef = getEnt("sm_ct_fake_wall_a_p4", #targetname);
  var_50df729348a66213[var_50df729348a66213.size] = var_efcdd51e22f65eef;
  var_efcdd01e22f653f0 = getEnt("sm_ct_fake_wall_a_p1", #targetname);
  var_50df729348a66213[var_50df729348a66213.size] = var_efcdd01e22f653f0;
  var_efcdd41e22f65cbc = getEnt("sm_ct_fake_wall_a_p5", #targetname);
  var_50df729348a66213[var_50df729348a66213.size] = var_efcdd41e22f65cbc;
  var_efcdd31e22f65a89 = getEnt("sm_ct_fake_wall_a_p2", #targetname);
  var_50df729348a66213[var_50df729348a66213.size] = var_efcdd31e22f65a89;
  var_efcdd71e22f66355 = getEnt("sm_ct_fake_wall_a_p6", #targetname);
  var_50df729348a66213[var_50df729348a66213.size] = var_efcdd71e22f66355;
  var_efcdd21e22f65856 = getEnt("sm_ct_fake_wall_a_p3", #targetname);
  var_50df729348a66213[var_50df729348a66213.size] = var_efcdd21e22f65856;
  level thread namespace_f5fc7cc26a37fd25::function_29eb5c1d2739622a();
  namespace_828503b7950aaa5d::function_2ad4d6454b67c8a8(var_50df729348a66213, 0.5);
  utility::flag_wait(cleanup_flag);

  foreach(ent in var_50df729348a66213) {
    ent delete();
  }

  var_50df729348a66213 = undefined;
}

function function_ae172aeb33bc94c9(player) {}

function function_b07a6dcc2a3adaec() {}

function function_5faaf807fde3a8a4() {
  level endon(#"level_end");
  var_f0bfa7ab1171ab3 = getnoentvolumearray("trig_crashsite_progress_50", #targetname);

  if(isDefined(var_f0bfa7ab1171ab3[0])) {
    var_f0bfa7ab1171ab3[0] waittill(#"trigger", player);
  } else {
    wait 10;
  }

  utility::flag_set("flag_aries_crashsite_player_rush_50");
  var_687c8ad3a05bcb85 = getnoentvolumearray("trig_crashsite_progress_100", #targetname);

  if(isDefined(var_687c8ad3a05bcb85[0])) {
    var_687c8ad3a05bcb85[0] waittill(#"trigger", player);
  } else {
    wait 10;
  }

  utility::flag_set("flag_aries_crashsite_player_rush_100");
}

function function_fa5c65e046ce02e2() {}

function function_65f5f7164d453d4b() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"OB_ARIES_NIGHTMARE_RIVER");
  activity_instance thread ob_story_mission_utils::function_689502f655e7322f("ob_aries_defeat_enemies_nightmare");
  var_f316e30df648f9ad = utility::getStruct("str_wp_final_container", "targetname");
  obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(var_f316e30df648f9ad.origin, 250);
  utility::flag_wait("flag_aries_crashsite_player_rush_50");
  obj_id = objidpoolmanager::update_objective_position(obj_id, var_f316e30df648f9ad.origin);
  level utility::flag_wait("flag_trg_final_woods_container_approached");
  ob_story_mission_utils::function_df17069800bcd43();
  ob_story_mission_utils::function_356faab252b1720a(obj_id);
}