/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_71c447f5c8d0b399.gsc
**********************************************/

#using script_148f412c569f3293;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_34b50456e3922412;
#using script_636bd827a012af12;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_e3bfba1cb9257753;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_7103e9efe014b2fc", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_ARIES_NM_BOSS";
  activity_common::registeractivitytype("OB_ARIES_NM_BOSS", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_ARIES_NM_BOSS", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_ARIES_NM_BOSS", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_ARIES_NM_BOSS", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_ARIES_NM_BOSS");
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

function function_d9aa246a2cd18b18() {}

function function_74558de0340b871() {
  activity_instance = self;
  level.var_bd2748e149a8024b = self;
  level.var_d94a8b418a9c1345 = self;
  level.var_a84a0b127c7aae01 = "OB_ARIES_NM_BOSS";
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level._effect["enemy_vfx"] = loadfxasset("vfx_sat_wc_ai_cradle_spawn_burst_med_01");
  var_945a82797e279bfd = getEnt("mars_body", "targetname");

  if(isDefined(var_945a82797e279bfd)) {
    var_945a82797e279bfd delete();
  }

  struct = utility::getStruct("struct_nm_ability_crate_boss", "targetname");
  namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(struct.origin, "super_mega_jump", "super_grappling_hook", #"tactical");
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("struct_nm_medkit_boss", "flag_nm_boss_complete", 1);
  struct = utility::getStruct("aries_boss_circle_struct", "targetname");
  trigger = spawn("trigger_radius", struct.origin - (0, 0, 512), 0, 512, 1024);
  trigger disconnectPaths();
  function_88c7845b1fd904ab();
  namespace_f2edc2f859db17b9::function_1f2648b3b22d9816();
  level thread function_ebc246b764a4c755();
  var_2cf57dd23e22b764 = ["struct_shard_deposit_1", "struct_shard_deposit_2"];
  function_a25acb62ddab20e2("nm_minion_cradle", 1);
  namespace_f2edc2f859db17b9::function_332a6bdf2c77969f(var_2cf57dd23e22b764, "encounter_nm_boss_activity", 0, %"hash_53ff02c32fc52547");
  function_a25acb62ddab20e2("nm_minion_cradle", 0);
  level thread function_5a4ba1b3aee07b41();
  namespace_f2edc2f859db17b9::function_84459efff01fab5f();
  level thread function_72009d85142f2235();
  level thread function_c3105584a8fbf366();
  namespace_f2edc2f859db17b9::function_bad3def5cf63c2b9("aries_boss_circle_struct", "nightmare_aries_razor_boss_struct", 2000, "sat_ob_enemy_rozar_boss", 1, "team_hundred_ninety", 0);
  level utility::flag_set("flag_nm_boss_complete");
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_88c7845b1fd904ab() {
  aries_boss_ai_clips = getEntArray("aries_boss_ai_clips", "targetname");

  if(isDefined(aries_boss_ai_clips)) {
    utility::array_delete(aries_boss_ai_clips);
  }
}

function function_ebc246b764a4c755() {
  move_time = 5;
  clips = getEntArray("nm_scripted_container_brush", "targetname");

  foreach(piece in clips) {
    piece movez(512, move_time, 0.5);
  }

  models = getEntArray("nm_scripted_container_model", "targetname");

  foreach(part in models) {
    part movez(512, move_time, 0.5);
  }

  wait move_time;

  foreach(piece in clips) {
    piece disconnectPaths();
  }
}

function function_5a4ba1b3aee07b41() {
  clips = getEntArray("nm_scripted_container_brush", "targetname");

  foreach(piece in clips) {
    piece delete();
  }

  models = getEntArray("nm_scripted_container_model", "targetname");

  for(i = 0; i < models.size; i++) {
    playFX(level._effect["enemy_vfx"], models[i].origin);
    models[i] delete();
  }
}

function function_72009d85142f2235() {
  scene_struct = utility::getStruct("razor_scene_struct", "targetname");

  if(isDefined(scene_struct)) {
    laser_tag = utility::function_1808878d1c511ce8((0, 0, 0), (0, 0, 0));
    laser_tag.angles = scene_struct.angles + (0, 90, 0);
    laser_tag.origin = scene_struct.origin;
    utility::add_fx("laser_spawn_vfx", "vfx_sat_levels_wc_cradle_site_laser");
    utility::add_fx("blast_vfx", "vfx_sat_levels_wc_cradle_site_clean_blast");
    utility::add_fx("smoke_portal", "vfx_sat_levels_mp_odysseus_cradle_smoke_portal");
    waitframe();
    var_8572982e37f6c36 = playFXOnTag(level._effect["smoke_portal"], laser_tag, "tag_origin");
    wait 18;
    var_266e77e984cde083 = playFXOnTag(level._effect["blast_vfx"], laser_tag, "tag_origin");
    var_73ba4a5d351f5560 = playFXOnTag(level._effect["laser_spawn_vfx"], laser_tag, "tag_origin");
    playrumbleonposition("heavy_3s", laser_tag.origin);
    level utility::flag_wait("razor_scene_start");
    wait 1.5;
    stopFXOnTag(level._effect["laser_spawn_vfx"], laser_tag, "tag_origin");
    level utility::flag_wait("razor_scene_end");
    stopFXOnTag(level._effect["smoke_portal"], laser_tag, "tag_origin");
    laser_tag delete();
  }
}

function function_c3105584a8fbf366() {
  level utility::flag_wait("nightmare_encouter_active");
  wait 1;

  if(isDefined(level.RAZOR)) {
    foreach(player in level.players) {
      player.var_237aa371dbe99155 = 1;
    }
  }
}