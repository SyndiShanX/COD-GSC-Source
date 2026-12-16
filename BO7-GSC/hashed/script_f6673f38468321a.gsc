/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_f6673f38468321a.gsc
*********************************************/

#using script_16d8789bae43669e;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using script_3256648b54dbcce4;
#using script_331ef457bc246ab7;
#using script_48ec1199d1f8943d;
#using script_636bd827a012af12;
#using script_cdd5dd8acedd45f;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\lighting;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_aries\mp_sat_ob_aries_audio;

#namespace namespace_43cbc26a7f4b4e3a;

function private autoexec __init__system__() {
  system::register(#"hash_e2e26ebe14d39c3f", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_ARIES_NIGHTMARE_CONTAINERTOWER";
  activity_common::registeractivitytype("OB_ARIES_NIGHTMARE_CONTAINERTOWER", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_ARIES_NIGHTMARE_CONTAINERTOWER", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_ARIES_NIGHTMARE_CONTAINERTOWER", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_ARIES_NIGHTMARE_CONTAINERTOWER", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_ARIES_NIGHTMARE_CONTAINERTOWER");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_fabc42fdf8deb9c7();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance function_3c7b3f6c067765b0();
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
    activity_instance thread function_1c7fb9f356c06bd6(player);
  }
}

function function_fabc42fdf8deb9c7() {
  activity_instance = self;
  namespace_abece581d00acbd4::function_e6f9ca6684759ebe("p2_spawn_closet", "p2_fake_floor", "ob_sat_items_enemy_zombie_aries_spawn_closet");
  level thread namespace_828503b7950aaa5d::function_bbd9c28acb804ec6();
  activity_instance thread function_d1ced418a6768db5();
  level.var_821f8d6f0a129792 = [];

  foreach(player in level.players) {
    if(!arraycontains(level.var_821f8d6f0a129792, player)) {
      level.var_821f8d6f0a129792[level.var_821f8d6f0a129792.size] = player;
    }
  }
}

function function_3c7b3f6c067765b0() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  utility::add_fx("memory_gun_active", "vfx_sat_mp_ob_ari_cradle_memory_gun_1");
  utility::add_fx("memory_transition", "vfx_sat_mp_ob_gem_memory_cradle_dissipate_1");
  utility::add_fx("memory_gun_char_spine", "vfx_sat_mp_ob_ari_cradle_memory_joint_1");
  utility::add_fx("memory_gun_char_knee_ri", "vfx_sat_mp_ob_ari_cradle_memory_joint_2");
  utility::add_fx("memory_gun_char_ankle_le", "vfx_sat_mp_ob_ari_cradle_memory_joint_3");
  utility::add_fx("memory_gun_char_wrist_le", "vfx_sat_mp_ob_ari_cradle_memory_joint_4");
  activity_instance thread namespace_828503b7950aaa5d::function_b5f50d95927b5363();
  level thread ob_story_mission_utils::function_fe3c20270b6e910a("smb_tower_platform_model");

  if(!isDefined(level.var_8a09e86f6cea0eed)) {
    level.var_8a09e86f6cea0eed = getEnt("sbm_player_coll_transition", #targetname);
    level.var_8a09e86f6cea0eed connectpaths();
    level.var_8a09e86f6cea0eed notsolid();
  }

  level thread namespace_828503b7950aaa5d::function_4f28f01bdd215b23();
  var_39e69aa017f0ec48 = 10;
  activity_instance thread namespace_828503b7950aaa5d::function_1b7a841bdb83fe4f("vfx_tower_waterfall_lvl0_a1", "trig_bp_vfx_damage_tower_lvl0_a1", "flg_nmr_woods_memory_2_starting", "flag_aries_nightmare_tower_water_level_3", var_39e69aa017f0ec48 + 2, "flag_nm_audio_waterfalls_start");
  activity_instance thread namespace_828503b7950aaa5d::function_1b7a841bdb83fe4f("vfx_tower_waterfall_lvl0_a2", "trig_bp_vfx_damage_tower_lvl0_a2", "flg_nmr_woods_memory_2_starting", "flag_aries_nightmare_tower_water_level_3", var_39e69aa017f0ec48 + 6);
  activity_instance thread namespace_828503b7950aaa5d::function_1b7a841bdb83fe4f("vfx_tower_waterfall_lvl1_a1", "trig_bp_vfx_damage_tower_lvl1_a1", "flg_nmr_woods_memory_2_starting", "flag_aries_nightmare_tower_water_level_3", var_39e69aa017f0ec48 + 4.5);
  activity_instance thread namespace_828503b7950aaa5d::function_1b7a841bdb83fe4f("vfx_tower_waterfall_lvl1_a2", "trig_bp_vfx_damage_tower_lvl1_a2", "flg_nmr_woods_memory_2_starting", "flag_aries_nightmare_tower_water_level_3", var_39e69aa017f0ec48 + 3.5);
  activity_instance thread namespace_828503b7950aaa5d::function_1b7a841bdb83fe4f("vfx_tower_waterfall_lvl1_a3", "trig_bp_vfx_damage_tower_lvl1_a3", "flg_nmr_woods_memory_2_starting", "flag_aries_nightmare_tower_water_level_3", var_39e69aa017f0ec48 + 5.5);
  activity_instance thread namespace_828503b7950aaa5d::function_1b7a841bdb83fe4f("vfx_tower_waterfall_lvl3_a1", "trig_bp_vfx_damage_tower_lvl3_a1", "flg_nmr_woods_memory_2_starting", "flag_aries_nightmare_tower_water_level_3", var_39e69aa017f0ec48 + 6.5);
  activity_instance thread function_e9586c3b3ea9b300();
  level thread namespace_7d9329bd579b518e::function_e47d4dd40b082759();
  activity_instance thread function_adbdedfa3816a46e();
  level thread namespace_d11629872d017c15::function_cfa6e8177c92faf7();
  level thread namespace_d11629872d017c15::function_1479808cb43ea3ff();
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_nmr_tower_weapon", "flag_aries_nightmare_tower_complete", 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("str_equipment_tower", "flag_aries_nightmare_tower_complete", 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("str_tower_lethal", "flag_aries_nightmare_tower_complete", 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("str_tower_tactical", "flag_aries_nightmare_tower_complete", 1);
  wait 0.5;
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("str_elevator_lethal", "flag_aries_nightmare_tower_complete", 1);
  var_6a151ff2f1995a72 = getnoentvolumearray("trig_maze_final_trasition", #targetname);
  var_6a151ff2f1995a72[0] waittill(#"trigger", player);
  utility::flag_set("flag_aries_nightmare_maze_tower_transition");
  var_23de8cf636e5a177 = getnoentvolumearray("trig_containertower_entered", #targetname);
  var_23de8cf636e5a177[0] waittill(#"trigger", player);
  level utility::flag_set("flag_aries_nightmare_tower_entered");
  s_nmr_woods_memory_2_interact_ref = utility::getStruct("s_nmr_woods_memory_2_interact_ref", "targetname");
  e_nmr_woods_memory_2_interact_obj = getEnt("e_nmr_woods_memory_2_interact_obj", #targetname);
  interact_struct = interaction::register_interact(s_nmr_woods_memory_2_interact_ref.origin, 64, &function_a5bdd091e741619c, &"sat_ob_story_missions_aries/reveal_woods_memory_obj", undefined, undefined, undefined, "HINT_BUTTON");
  utility::flag_wait("flg_nmr_woods_memory_2_starting");
  activity_instance thread function_1e74f4a653a389e();

  if(level.players.size > 1) {
    activity_instance thread namespace_1f3f9eb1e9681da5::function_9dbeaf9ca833864(activity_instance, "player_catchup_nm_maze_tower", "flag_aries_nightmare_tower_catchup_complete", 3);
    wait 3;
  } else {
    utility::flag_set("flag_aries_nightmare_tower_catchup_complete");
  }

  activity_instance thread function_6db88e9571f4e393();
  level.var_8a09e86f6cea0eed disconnectPaths();
  level.var_8a09e86f6cea0eed solid();
  activity_instance thread function_1cd624651247cd7e("flag_aries_nightmare_crashsite_complete");
  utility::flag_wait_any("flag_nm_tower_woods_memory_02_narration_complete", "flag_aries_nightmare_narr_tower_a_skipped");
  var_83fc12cf46a41ebf = getnoentvolumearray("trig_tower_oob", #script_noteworthy);

  foreach(trigger in var_83fc12cf46a41ebf) {
    trigger delete();
  }

  var_83fc12cf46a41ebf = undefined;
  var_faf2cd50cd20cbcc = getEnt("sbm_tower_level0_nograpple", #targetname);
  var_faf2cd50cd20cbcc delete();
  activity_instance thread function_2bbc0040e189a606();
  utility::flag_wait("flag_aries_nightmare_tower_catchup_complete");
  activity_instance thread function_53005a9a86fae60e();
  activity_instance thread function_2759e14487a3c3f7();
  activity_instance utility::flag_set("flag_aries_nightmare_tower_water_raise_start");
  var_7e7dc3f64e33360a = utility::getStructArray("nightmare_containertower_override_respawn_lvl1", "targetname");

  if(isDefined(var_7e7dc3f64e33360a)) {
    ob_story_mission_utils::function_951c981f223e8243(var_7e7dc3f64e33360a);
  } else {
    var_7e7dc3f64e33360a = utility::getStructArray("nightmare_containertower_override_respawn", "targetname");
    ob_story_mission_utils::function_951c981f223e8243(var_7e7dc3f64e33360a);
  }

  utility::flag_wait("flag_aries_nightmare_tower_barge_0_start");
  activity_instance thread function_eaf0fa7e7143545d();
  utility::flag_wait_any("flag_aries_nightmare_tower_water_level_edge_encounter_1_start", "flag_aries_nightmare_tower_barge_0_stop");
  var_7e7dc3f64e33360a = utility::getStructArray("nightmare_containertower_override_respawn_lvl2", "targetname");

  if(isDefined(var_7e7dc3f64e33360a)) {
    ob_story_mission_utils::function_951c981f223e8243(var_7e7dc3f64e33360a);
  } else {
    var_7e7dc3f64e33360a = utility::getStructArray("nightmare_containertower_override_respawn", "targetname");
    ob_story_mission_utils::function_951c981f223e8243(var_7e7dc3f64e33360a);
  }

  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("str_nmr_tower_weapon_random_lvl1", "flag_aries_nightmare_tower_water_raise_complete", 1, undefined, undefined, 1, 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("str_equipment_tower_selfrev_random_lvl1", "flag_aries_nightmare_tower_water_raise_complete", 1, undefined, undefined, 1, 1);
  var_b14e3448120fa5d8 = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2("vol_tower_enc_lvl1", 1, 1, 1, 1);
  namespace_76de21d55cf80789::function_52d1342183200a8f(var_b14e3448120fa5d8, &function_f407a5bd0a7de3be);
  activity_instance thread namespace_828503b7950aaa5d::function_5fe7855a7d331cc2(activity_instance);
  activity_instance thread function_960b52fec1a0ceee();
  utility::flag_wait("flag_aries_nightmare_tower_level_2_spawncloset_start");
  activity_instance thread namespace_828503b7950aaa5d::function_5fe7855a7d331cc2(activity_instance);
  activity_instance thread function_960b51fec1a0ccbb();
  utility::flag_wait("flag_aries_nightmare_tower_water_level_edge_encounter_2_start");
  var_7e7dc3f64e33360a = utility::getStructArray("nightmare_containertower_override_respawn_lvl3", "targetname");

  if(isDefined(var_7e7dc3f64e33360a)) {
    ob_story_mission_utils::function_951c981f223e8243(var_7e7dc3f64e33360a);
  } else {
    var_7e7dc3f64e33360a = utility::getStructArray("nightmare_containertower_override_respawn", "targetname");
    ob_story_mission_utils::function_951c981f223e8243(var_7e7dc3f64e33360a);
  }

  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("str_nmr_tower_weapon_random_lvl2", "flag_aries_nightmare_tower_water_raise_complete", 1, undefined, undefined, 1, 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("str_equipment_tower_selfrev_random_lvl2", "flag_aries_nightmare_tower_water_raise_complete", 1, undefined, undefined, 1, 1);
  var_b14e3748120fac71 = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2("vol_tower_enc_lvl2", 1, 1, 1, 1);
  namespace_76de21d55cf80789::function_52d1342183200a8f(var_b14e3748120fac71, &function_f407a5bd0a7de3be);
  utility::flag_wait("flag_aries_nightmare_tower_level_3_spawncloset_start");
  activity_instance thread namespace_828503b7950aaa5d::function_5fe7855a7d331cc2(activity_instance);
  activity_instance thread function_960b50fec1a0ca88();
  utility::flag_wait("flag_aries_nightmare_tower_water_level_edge_encounter_3_start");
  var_7e7dc3f64e33360a = utility::getStructArray("nightmare_containertower_override_respawn", "targetname");

  if(isDefined(var_7e7dc3f64e33360a)) {
    ob_story_mission_utils::function_951c981f223e8243(var_7e7dc3f64e33360a);
  }

  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("str_nmr_tower_weapon_random_lvl3", "flag_aries_nightmare_tower_water_raise_complete", 1, undefined, undefined, 1, 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("str_equipment_tower_selfrev_random_lvl3", "flag_aries_nightmare_tower_water_raise_complete", 1, undefined, undefined, 1, 1);
  utility::flag_wait("flag_nm_tower_boss_encounter_vines_init");
  level.var_8a09e86f6cea0eed delete();
  utility::flag_wait("flag_aries_nightmare_tower_water_raise_complete");
  utility::flag_set("flag_nm_tower_boss_encounter_init");
  utility::flag_wait("flag_nm_tower_weakpoints_set_a_complete");
  var_3146391227b15477 = getscriptablearray("scr_vines_tower", #script_noteworthy);

  foreach(door in var_3146391227b15477) {
    door setscriptablepartstate("base", "dead");
  }

  var_e76757e35bd1f5fa = getEntArray("sm_tower_exit", #targetname);
  var_44821b41fb157cd7 = getEnt("smb_tower_exit_clip", #targetname);
  var_e76757e35bd1f5fa[var_e76757e35bd1f5fa.size] = var_44821b41fb157cd7;

  foreach(blocker in var_e76757e35bd1f5fa) {
    blocker delete();
  }

  foreach(player in level.players) {
    player earthquakeforplayer(0.3, 0.5, player.origin, 256);
    player playrumbleonpositionforclient("artillery_rumble_light", player.origin);
  }

  var_db545fb9cd256e61 = getnoentvolumearray("trig_containertower_completed", #targetname);
  var_db545fb9cd256e61[0] waittill(#"trigger", player);
  ob_story_mission_utils::function_951c981f223e8243();
  utility::flag_set("flag_aries_nightmare_tower_complete");
}

function function_1e74f4a653a389e() {
  activity_instance = self;
  wait 10;
  var_9fb960f9a14c7f0f = utility::getStruct("s_memory_trauma_02_woods_sniper", "targetname");

  if(isDefined(var_9fb960f9a14c7f0f)) {
    var_5b21050c7fd2a3ad = ["s_memory_trauma_02_woods_sniper", "s_memory_trauma_02_alex_mason"];
    var_9fb960f9a14c7f0f thread namespace_828503b7950aaa5d::function_3f8753d47ffa5842(var_5b21050c7fd2a3ad, 1.4);
    level thread namespace_f5fc7cc26a37fd25::function_650914567ca4936f();
  }
}

function function_cf7f116f0f2684b() {
  wait 2;
  killfxontag(level._effect["memory_gun_active"], self, "tag_origin");
  playFXOnTag(level._effect["memory_transition"], self, "tag_origin");
}

function function_21436135c7924004() {
  var_52e7a45bab517f32 = getnoentvolumearray("trig_containertower_lvl1", #targetname);
  var_52e7a45bab517f32[0] waittill(#"trigger", player);
  utility::flag_set("FLAG_START_LEVEL1_ENCOUNTER");
  utility::flag_set("flag_aries_nightmare_narr_tower_a_skipped");
  utility::flag_set("flg_nmr_woods_memory_2_starting");
}

function function_1c7fb9f356c06bd6(player) {
  activity_instance = self;
  player thread namespace_f5fc7cc26a37fd25::function_6b17b966d7327acd();
  player thread function_b1183f0e4bada096();

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    player ob_story_mission_utils::function_2383fc8bfc3074d2();
    player ob_story_mission_utils::function_288fdad79fa2a11();
  }
}

function function_bb1447edaf07271b() {}

function function_f407a5bd0a7de3be(requestid, activity_instance, agent, data) {
  agent function_fa32376aaa88a7a2(agent.origin, 5000);
  agent namespace_828503b7950aaa5d::function_fe0a54195e81bbc6();

  if(agent.basearchetype == "zombie_parasite") {
    if(level.playercount > 2 || !level.is_squad_size_small) {
      agent function_786bb6aa1b76c7ee("spit_max_target_count", 3);
      agent.var_fe9bb2f0c2468d9a = 5;
      agent.var_95fe29c1ef1d5ac0 = 8;
    } else {
      agent function_786bb6aa1b76c7ee("spit_max_target_count", 3);
      agent.var_fe9bb2f0c2468d9a = 5;
      agent.var_95fe29c1ef1d5ac0 = 8;
    }
  }

  if(agent.basearchetype == "zombie_vermin") {
    if(level.playercount > 2 || !level.is_squad_size_small) {
      agent function_786bb6aa1b76c7ee("spit_max_target_count", 3);
      agent.var_fe9bb2f0c2468d9a = 5;
      agent.var_95fe29c1ef1d5ac0 = 8;
      return;
    }

    agent function_786bb6aa1b76c7ee("spit_max_target_count", 3);
    agent.var_fe9bb2f0c2468d9a = 5;
    agent.var_95fe29c1ef1d5ac0 = 8;
  }
}

function function_183815da4673dfd6(requestid, activity_instance, agent, data) {
  return true;
}

function function_b45aca6f80a6bb30(requestid, userdata) {
  utility::flag_wait("flag_aries_nightmare_tower_water_level_edge_encounter_1_start");
  return true;
}

function function_3d5ed7acc2e8dcd5(requestid, userdata) {
  utility::flag_wait("flag_aries_nightmare_tower_barge_1_stop");
  return true;
}

function function_ee2a0cbb58eebe54(requestid, userdata) {
  utility::flag_wait("flag_aries_nightmare_tower_water_level_2");
  return true;
}

function function_5ab9de126f4a8323() {
  level endon(#"game_ended");
  level endon(#"flag_aries_nightmare_tower_complete");
  utility::flag_wait("flag_aries_nightmare_tower_water_traversal_2to1_disable");
  var_b2f8e5c576d3e25f = getnodearray("traversal_lvl2_down", "script_noteworthy");

  foreach(traversal in var_b2f8e5c576d3e25f) {
    destroynavlink(traversal);
  }

  utility::flag_wait("flag_aries_nightmare_tower_water_traversal_3to2_disable");
  var_b2f8e5c576d3e25f = getnodearray("traversal_lvl3_down", "script_noteworthy");

  foreach(traversal in var_b2f8e5c576d3e25f) {
    destroynavlink(traversal);
  }
}

function function_6db88e9571f4e393() {
  if(!isDefined(str_team)) {
    str_team = "team_hundred_ninety";
  }

  s_nmr_woods_memory_2_interact_ref = utility::getStruct("s_nmr_woods_memory_2_interact_ref", "targetname");
  a_ai = getaiarray();

  if(a_ai.size > 0) {
    foreach(ai in a_ai) {
      if(distance2d(ai.origin, s_nmr_woods_memory_2_interact_ref.origin) < 1500) {
        a_ai = arrayremove(a_ai, ai);
        continue;
      }

      if(isalive(ai)) {
        ai.diequietly = 1;
        ai.var_a13bed1ac47e1b2c = 1;
        ai kill();
      }
    }
  }
}

function function_c4c628d7d5d211a4() {}

function function_eaf0fa7e7143545d() {
  thread function_c5442d49630fc045("vol_tower_enc_barge_intro", "sm_barge_spawnpoint", "flag_aries_nightmare_tower_barge_0_stop");
  utility::flag_wait("flag_aries_nightmare_tower_barge_1_start");
  thread function_c5442d49630fc045("vol_tower_enc_barge_a", "sm_barge_spawnpoint", "flag_aries_nightmare_tower_barge_1_stop");
}

function function_b5c6cf5a7661161a(requestid, userdata, agent, data) {
  data.animscripted_alias = "no_anim";
  agent function_fa32376aaa88a7a2(agent.origin, 5000);
}

function function_c5442d49630fc045(var_19d2c3f6e932ed15, var_b0b87874c88ab210, var_e5970667017bc7f) {
  var_62806687ec4f8244 = getEntArray(var_b0b87874c88ab210, #targetname);
  encounter = ai_spawn_director::function_80502e55e6a8229a(var_19d2c3f6e932ed15);
  ai_spawn_director::function_c99d360d62c49a9c(encounter, &function_183815da4673dfd6);
  ai_spawn_director::function_71b3c575c1426546(encounter, &function_b5c6cf5a7661161a);

  switch (var_19d2c3f6e932ed15) {
    case #"hash_3548bc6bd9ea284":
      ai_spawn_director::function_53289c032f506bb1(encounter, &function_b45aca6f80a6bb30);
      break;
    case #"hash_6ab1f14b46916741":
      ai_spawn_director::function_53289c032f506bb1(encounter, &function_3d5ed7acc2e8dcd5);
      break;
    case #"hash_6ab1ee4b46916288":
      ai_spawn_director::function_53289c032f506bb1(encounter, &function_ee2a0cbb58eebe54);
      break;
  }

  i = 0;

  while(!utility::flag(var_e5970667017bc7f)) {
    if(i >= var_62806687ec4f8244.size) {
      i = 0;
      function_c505198907e0d306(encounter, var_62806687ec4f8244[i], 1);
      function_ef57f478f96b050c(encounter, 1);
    } else {
      function_c505198907e0d306(encounter, var_62806687ec4f8244[i], 1);
      function_ef57f478f96b050c(encounter, 1);
      i++;
    }

    wait 1;
  }

  function_ef57f478f96b050c(encounter, 0);
}

function function_960b52fec1a0ceee() {
  var_b7b38e9d639c11a2 = getEnt("spawn_closet_tower_lvl1_A", #targetname);
  var_b7b38d9d639c0f6f = getEnt("spawn_closet_tower_lvl1_B", #targetname);
  var_b7b38c9d639c0d3c = getEnt("spawn_closet_tower_lvl1_C", #targetname);
  var_b7b38b9d639c0b09 = getEnt("spawn_closet_tower_lvl1_D", #targetname);
  var_b7b38a9d639c08d6 = getEnt("spawn_closet_tower_lvl1_E", #targetname);
  var_b7b3899d639c06a3 = getEnt("spawn_closet_tower_lvl1_F", #targetname);
  waitframe();

  if(level.playercount > 2 || !level.is_squad_size_small) {
    iprintlnbold("<dev string:x24>");

    var_b7b38d9d639c0f6f thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_tower_lvl1_b_enc", "ai_encounter:aries_p2_spawn_closet_encounter_cradle_guild", "grunt", 4);
    utility::flag_wait_or_timeout("flag_shutdown_spawn_closet_tower_lvl1_a_enc", 2);
    var_b7b38c9d639c0d3c thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_tower_lvl1_c_enc", "ai_encounter:aries_p2_spawn_closet_encounter_cradle_guild", "grunt", 4);
    utility::flag_wait_or_timeout("flag_shutdown_spawn_closet_tower_lvl1_c_enc", 2);
    var_b7b3899d639c06a3 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_tower_lvl1_f_enc", "ai_encounter:aries_p2_spawn_closet_encounter_cradle_guild", "grunt", 4);
    namespace_828503b7950aaa5d::function_33c5d646b9cd4113(8, "flag_aries_nightmare_tower_level_1_base_combat_complete", "flag_aries_nightmare_tower_water_level_1");
    return;
  }

  iprintlnbold("<dev string:x4f>");

  var_b7b38c9d639c0d3c thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_tower_lvl1_c_enc", "ai_encounter:aries_p2_spawn_closet_encounter_cradle_guild", "grunt", 2);
  utility::flag_wait_or_timeout("flag_shutdown_spawn_closet_tower_lvl1_c_enc", 3);
  var_b7b3899d639c06a3 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_tower_lvl1_f_enc", "ai_encounter:aries_p2_spawn_closet_encounter_cradle_guild", "grunt", 2);
}

function function_960b51fec1a0ccbb() {
  var_b7b38e9d639c11a2 = getEnt("spawn_closet_tower_lvl2_A", #targetname);
  var_b7b38d9d639c0f6f = getEnt("spawn_closet_tower_lvl2_B", #targetname);
  var_b7b38c9d639c0d3c = getEnt("spawn_closet_tower_lvl2_C", #targetname);
  waitframe();

  if(level.playercount > 2 || !level.is_squad_size_small) {
    iprintlnbold("<dev string:x7a>");

    var_b7b38e9d639c11a2 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_tower_lvl2_a_enc", "ai_encounter:aries_p2_spawn_closet_encounter_cradle_guild", "grunt_long", 2, 20);
    wait 1;
    namespace_828503b7950aaa5d::function_33c5d646b9cd4113(5, "flag_aries_nightmare_tower_level_2_base_combat_complete", "flag_aries_nightmare_tower_water_level_2");
    utility::flag_wait_or_timeout("flag_aries_nightmare_tower_level_2_base_combat_complete", 6);
    var_b7b38c9d639c0d3c thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_tower_lvl2_c_enc", "ai_encounter:aries_p2_spawn_closet_encounter_cradle_guild", "grunt", 4, 20);
    return;
  }

  iprintlnbold("<dev string:xa5>");

  var_b7b38e9d639c11a2 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_tower_lvl2_a_enc", "ai_encounter:aries_p2_spawn_closet_encounter_cradle_guild", "grunt_long", 2, 20);
  wait 3;
  namespace_828503b7950aaa5d::function_33c5d646b9cd4113(5, "flag_aries_nightmare_tower_level_2_base_combat_complete", "flag_aries_nightmare_tower_water_level_2");
  utility::flag_wait_or_timeout("flag_aries_nightmare_tower_level_2_base_combat_complete", 8);
  var_b7b38c9d639c0d3c thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_tower_lvl2_c_enc", "ai_encounter:aries_p2_spawn_closet_encounter_cradle_guild", "grunt", 2, 20);
}

function function_960b50fec1a0ca88() {
  var_b7b38e9d639c11a2 = getEnt("spawn_closet_tower_lvl3_A", #targetname);
  var_b7b38d9d639c0f6f = getEnt("spawn_closet_tower_lvl3_B", #targetname);
  var_b7b38c9d639c0d3c = getEnt("spawn_closet_tower_lvl3_C", #targetname);
  waitframe();

  if(level.playercount > 2 || !level.is_squad_size_small) {
    iprintlnbold("<dev string:xd0>");

    var_b7b38e9d639c11a2 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_tower_lvl3_a_enc", "ai_encounter:aries_p2_spawn_closet_encounter_cradle_guild", "grunt", 4, 20);
    utility::flag_wait_or_timeout("flag_shutdown_spawn_closet_tower_lvl3_a_enc", 2);
    var_b7b38d9d639c0f6f thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_tower_lvl3_b_enc", "ai_encounter:aries_p2_spawn_closet_encounter_cradle_guild", "grunt_lmg", 2, 20);
    wait 2;
    var_b7b38c9d639c0d3c thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_tower_lvl3_c_enc", "ai_encounter:aries_p2_spawn_closet_encounter_cradle_guild", "grunt", 4, 20);
    return;
  }

  iprintlnbold("<dev string:xfb>");

  var_b7b38e9d639c11a2 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_tower_lvl3_a_enc", "ai_encounter:aries_p2_spawn_closet_encounter_cradle_guild", "grunt_lmg", 2, 20);
  utility::flag_wait_or_timeout("flag_shutdown_spawn_closet_tower_lvl3_a_enc", 4);
  var_b7b38d9d639c0f6f thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_tower_lvl3_b_enc", "ai_encounter:aries_p2_spawn_closet_encounter_cradle_guild", "grunt", 2, 20);
  wait 4;
  var_b7b38c9d639c0d3c thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_tower_lvl3_c_enc", "ai_encounter:aries_p2_spawn_closet_encounter_cradle_guild", "grunt", 2, 20);
}

function function_475f62dfeb52a4f9() {}

function function_ea3193262930d72c() {
  var_40be060335ef6caf = getEnt("smb_containertower_door_blocker", #targetname);

  if(!isDefined(var_40be060335ef6caf)) {
    iprintlnbold("<dev string:x126>");

    return;
  }

  waitframe();
  var_40be060335ef6caf hide();
  var_8fa77ea8b904984 = getnoentvolumearray("trig_containertower_water_sequence", #targetname);
  var_8fa77ea8b904984[0] waittill(#"trigger", player);
  var_40be060335ef6caf show();
}

function function_1cd624651247cd7e(cleanup_flag) {
  var_50df729348a66213 = [];
  var_efcdd01e22f653f0 = getEnt("sm_tower_intro_transition_b_l3", #targetname);
  var_50df729348a66213[var_50df729348a66213.size] = var_efcdd01e22f653f0;
  var_efcdd31e22f65a89 = getEnt("sm_tower_intro_transition_b_r2", #targetname);
  var_50df729348a66213[var_50df729348a66213.size] = var_efcdd31e22f65a89;
  var_efcdd21e22f65856 = getEnt("sm_tower_intro_transition_b_l2", #targetname);
  var_50df729348a66213[var_50df729348a66213.size] = var_efcdd21e22f65856;
  var_efcdd51e22f65eef = getEnt("sm_tower_intro_transition_b_r1", #targetname);
  var_50df729348a66213[var_50df729348a66213.size] = var_efcdd51e22f65eef;
  var_efcdd41e22f65cbc = getEnt("sm_tower_intro_transition_b_l1", #targetname);
  var_50df729348a66213[var_50df729348a66213.size] = var_efcdd41e22f65cbc;
  var_efcdd71e22f66355 = getEnt("sm_tower_intro_transition_b_r3", #targetname);
  var_50df729348a66213[var_50df729348a66213.size] = var_efcdd71e22f66355;
  level thread namespace_f5fc7cc26a37fd25::function_344308701ab3439b();
  namespace_828503b7950aaa5d::function_2ad4d6454b67c8a8(var_50df729348a66213);
  utility::flag_wait(cleanup_flag);

  foreach(ent in var_50df729348a66213) {
    ent delete();
  }

  var_50df729348a66213 = undefined;
}

function function_e19429f0d3b1ed36() {}

function function_ccb4220bf1f66b10(var_d337d8bcdaf1b971) {
  while(!utility::flag("flag_nm_tower_boss_encounter_vines_init")) {
    if(level.var_9b6e290592df9e25 > var_d337d8bcdaf1b971) {
      iprintlnbold("<dev string:x15c>");

      utility::flag_set("flag_nm_tower_boss_encounter_vines_init");
    }

    wait 0.5;
  }
}

function function_2bbc0040e189a606() {
  activity_instance = self;
  activity_instance thread namespace_828503b7950aaa5d::function_d092342c9ead418d("scr_nmr_tower_weakpoint_a_1", "flag_aries_nightmare_tower_water_level_90", "weak_point_tower_vine_long_a", undefined, undefined, "flag_nm_tower_weakpoint_a_1_destroyed", "flag_nm_tower_weakpoint_vine_a_1_complete", 0);
  activity_instance thread namespace_828503b7950aaa5d::function_d092342c9ead418d("scr_nmr_tower_weakpoint_a_2", "flag_aries_nightmare_tower_water_level_90", "weak_point_tower_vine_short_a", undefined, undefined, "flag_nm_tower_weakpoint_a_2_destroyed", "flag_nm_tower_weakpoint_vine_a_2_complete", 0);
  activity_instance thread namespace_828503b7950aaa5d::function_d092342c9ead418d("scr_nmr_tower_weakpoint_a_3", "flag_aries_nightmare_tower_water_level_90", "weak_point_tower_vine_short_b", undefined, undefined, "flag_nm_tower_weakpoint_a_3_destroyed", "flag_nm_tower_weakpoint_vine_a_3_complete", 0);
  activity_instance thread namespace_828503b7950aaa5d::function_d092342c9ead418d("scr_nmr_tower_weakpoint_a_4", "flag_aries_nightmare_tower_water_level_90", "weak_point_tower_vine_long_b", undefined, undefined, "flag_nm_tower_weakpoint_a_4_destroyed", "flag_nm_tower_weakpoint_vine_a_4_complete", 0);
  activity_instance thread function_cf4273a0207d0faa("flag_nm_tower_weakpoint_a_2_destroyed", "towerWeakPointLight_001");
  activity_instance thread function_cf4273a0207d0faa("flag_nm_tower_weakpoint_a_1_destroyed", "towerWeakPointLight_002");
  activity_instance thread function_cf4273a0207d0faa("flag_nm_tower_weakpoint_a_4_destroyed", "towerWeakPointLight_003");
  activity_instance thread function_cf4273a0207d0faa("flag_nm_tower_weakpoint_a_3_destroyed", "towerWeakPointLight_004");
  utility::flag_wait_all("flag_nm_tower_weakpoint_vine_a_1_complete", "flag_nm_tower_weakpoint_vine_a_2_complete", "flag_nm_tower_weakpoint_vine_a_3_complete", "flag_nm_tower_weakpoint_vine_a_4_complete");
  utility::flag_set("flag_nm_tower_weakpoints_set_a_complete");
}

function function_50df6813fa2eded1() {}

function function_a5bdd091e741619c(player) {
  self makeunusable();
  utility::flag_set("flg_nmr_woods_memory_2_starting");
  player thread function_703fb0379225bbc5(player);

  iprintlnbold("<dev string:x172>");

  utility::flag_set("flg_nmr_woods_memory_2_complete");
}

function function_703fb0379225bbc5(player) {
  player playrumbleonpositionforclient("viewmodel_large", player.origin);
}

function function_43b34d6285bc114e() {}

function function_adbdedfa3816a46e() {
  activity_instance = self;
  activity_instance endon(#"flag_aries_nightmare_crashsite_complete");
  var_8a433f3735c6cb2c = getEntArray("sm_barge_spawnpoint", #targetname);
  var_301166e291628db3 = getEnt("sm_barge_spawnpoint_roof", #targetname);

  foreach(ent in var_8a433f3735c6cb2c) {
    ent hide();
  }

  var_301166e291628db3 hide();
  var_3c6e4a0c8a5d936e = getEnt("smb_tower_platform_model", #targetname);
  var_eef1bd3441bcf245 = getEnt("smb_tower_platform_collision", #targetname);
  trig_on_barge = getEnt("trig_on_barge", #targetname);
  var_493278b774cfe542 = utility::getStruct("str_tower_elevator_target_boss_encounter", "targetname");
  utility::function_68d5b3e37629956a(var_3c6e4a0c8a5d936e);
  var_eef1bd3441bcf245 enablelinkTo();

  foreach(ent in var_8a433f3735c6cb2c) {
    ent enablelinkTo();
  }

  if(isDefined(trig_on_barge)) {
    trig_on_barge enablelinkTo();
  }

  wait 0.5;
  var_eef1bd3441bcf245 linkTo(var_3c6e4a0c8a5d936e);

  foreach(ent in var_8a433f3735c6cb2c) {
    ent linkTo(var_3c6e4a0c8a5d936e);
  }

  if(isDefined(trig_on_barge)) {
    trig_on_barge linkTo(var_3c6e4a0c8a5d936e);
  } else {
    iprintlnbold("<dev string:x18e>");
  }

  utility::flag_wait("flag_aries_nightmare_tower_water_raise_start");
  level thread function_1440518a2ad104db(var_3c6e4a0c8a5d936e);
  level thread namespace_f5fc7cc26a37fd25::function_29eb8215bdbb044d(var_3c6e4a0c8a5d936e);

  foreach(player in level.players) {
    player earthquakeforplayer(0.5, 1, player.origin, 256);
    player playrumbleonpositionforclient("artillery_rumble_heavy", player.origin);
  }

  var_3c6e4a0c8a5d936e moveTo(var_493278b774cfe542.origin, 140, 0.1, 0.1);
  var_3c6e4a0c8a5d936e rotateTo((0, 272, 0), 100, 0.1, 0.1);
  level.var_9b6e290592df9e25 = 0;
  maxoffset = 3650;
  var_51f8199c5ea550b9 = 25;
  ticktime = 0.05;

  while(level.var_9b6e290592df9e25 <= maxoffset) {
    if(!utility::flag("flag_aries_nightmare_crashsite_complete")) {
      level.var_9b6e290592df9e25 += var_51f8199c5ea550b9 * ticktime;
      function_f3a6772c8b060a41(level.var_9b6e290592df9e25);

      if(!utility::flag("flag_aries_nightmare_tower_complete")) {
        iprintln("<dev string:x1e0>" + level.var_9b6e290592df9e25);
      }
    }

    wait ticktime;
  }

  utility::flag_set("flag_aries_nightmare_tower_water_raise_complete");
}

function function_b1183f0e4bada096() {
  self endon(#"disconnect");
  utility::flag_wait("flag_aries_nightmare_tower_water_raise_start");
  trig_on_barge = getEnt("trig_on_barge", #targetname);
  thread namespace_828503b7950aaa5d::function_a53b5b62cdb1a2c6(trig_on_barge, "flag_nm_tower_boss_encounter_vines_init", 0.8);
}

function function_2759e14487a3c3f7() {
  level endon(#"flag_aries_nightmare_crashsite_complete");

  while(!utility::flag("flag_aries_nightmare_tower_water_raise_complete")) {
    if(level.var_9b6e290592df9e25 > 250 && !utility::flag("flag_local_barge_enc_0_pre_warn")) {
      iprintlnbold("<dev string:x1f7>");

      foreach(player in level.players) {
        player thread namespace_f5fc7cc26a37fd25::function_f6cbf058f9afe425();
        player thread function_abdaee24f5ee315d();
      }

      utility::flag_set("flag_local_barge_enc_0_pre_warn");
    } else if(level.var_9b6e290592df9e25 > 300 && !utility::flag("flag_aries_nightmare_tower_barge_0_start")) {
      iprintlnbold("<dev string:x214>");

      utility::flag_set("flag_aries_nightmare_tower_barge_0_start");
    } else if(level.var_9b6e290592df9e25 > 700 && !utility::flag("flag_aries_nightmare_tower_barge_0_stop")) {
      iprintlnbold("<dev string:x22f>");

      utility::flag_set("flag_aries_nightmare_tower_barge_0_stop");
    } else if(level.var_9b6e290592df9e25 > 925 && !utility::flag("flag_aries_nightmare_tower_water_level_edge_encounter_1_start")) {
      iprintlnbold("<dev string:x24a>");

      utility::flag_set("flag_aries_nightmare_tower_water_level_edge_encounter_1_start");
    } else if(level.var_9b6e290592df9e25 > 1100 && !utility::flag("flag_aries_nightmare_tower_water_level_1")) {
      iprintlnbold("<dev string:x267>");

      utility::flag_set("flag_aries_nightmare_tower_water_level_1");
    } else if(level.var_9b6e290592df9e25 >= 1600 && !utility::flag("flag_aries_nightmare_tower_level_2_spawncloset_start")) {
      iprintlnbold("<dev string:x27e>");

      utility::flag_set("flag_aries_nightmare_tower_level_2_spawncloset_start");
    } else if(level.var_9b6e290592df9e25 >= 1700 && !utility::flag("flag_aries_nightmare_tower_water_level_2")) {
      iprintlnbold("<dev string:x2a5>");

      utility::flag_set("flag_aries_nightmare_tower_water_level_2");
    } else if(level.var_9b6e290592df9e25 >= 1725 && !utility::flag("flag_aries_nightmare_tower_water_level_edge_encounter_2_start")) {
      iprintlnbold("<dev string:x2bc>");

      utility::flag_set("flag_aries_nightmare_tower_water_level_edge_encounter_2_start");
    } else if(level.var_9b6e290592df9e25 > 1850 && !utility::flag("flag_local_barge_enc_1_pre_warn")) {
      iprintlnbold("<dev string:x2df>");

      utility::flag_set("flag_local_barge_enc_1_pre_warn");
    } else if(level.var_9b6e290592df9e25 >= 2400 && !utility::flag("flag_aries_nightmare_tower_level_3_spawncloset_start")) {
      iprintlnbold("<dev string:x2fc>");

      utility::flag_set("flag_aries_nightmare_tower_level_3_spawncloset_start");
    } else if(level.var_9b6e290592df9e25 > 2500 && !utility::flag("flag_aries_nightmare_tower_water_level_3")) {
      iprintlnbold("<dev string:x323>");

      utility::flag_set("flag_aries_nightmare_tower_water_level_3");
    } else if(level.var_9b6e290592df9e25 > 2600 && !utility::flag("flag_aries_nightmare_tower_water_level_edge_encounter_3_start")) {
      iprintlnbold("<dev string:x33a>");

      utility::flag_set("flag_aries_nightmare_tower_water_level_edge_encounter_3_start");
    } else if(level.var_9b6e290592df9e25 > 2950 && !utility::flag("flag_local_barge_enc_final_pre_warn")) {
      iprintlnbold("<dev string:x359>");

      foreach(player in level.players) {
        player thread function_abdaee24f5ee315d();
        player thread namespace_f5fc7cc26a37fd25::function_6da7cb25be5201da();
      }

      utility::flag_set("flag_local_barge_enc_final_pre_warn");
    } else if(level.var_9b6e290592df9e25 >= 3000 && !utility::flag("flag_aries_nightmare_tower_barge_1_start")) {
      iprintlnbold("<dev string:x37d>");

      utility::flag_set("flag_aries_nightmare_tower_barge_1_start");
    } else if(level.var_9b6e290592df9e25 > 3350 && !utility::flag("flag_aries_nightmare_tower_barge_1_stop")) {
      iprintlnbold("<dev string:x398>");

      utility::flag_set("flag_aries_nightmare_tower_barge_1_stop");
    } else if(level.var_9b6e290592df9e25 > 3400 && !utility::flag("flag_aries_nightmare_tower_water_level_90")) {
      iprintlnbold("<dev string:x3b1>");

      utility::flag_set("flag_aries_nightmare_tower_water_level_90");
    } else if(level.var_9b6e290592df9e25 > 3500 && !utility::flag("flag_nm_tower_boss_encounter_vines_init")) {
      iprintlnbold("<dev string:x3b1>");

      utility::flag_set("flag_nm_tower_boss_encounter_vines_init");
    }

    wait 1;
  }
}

function function_1440518a2ad104db(var_710ca6e88772b224) {
  level endon(#"flag_aries_nightmare_tower_complete");

  while(true) {
    if(!isDefined(str_team)) {
      str_team = "team_hundred_ninety";
    }

    a_ai = getaiarrayinradius(var_710ca6e88772b224.origin, 1500, str_team);

    if(a_ai.size > 0) {
      foreach(ai in a_ai) {
        if(isalive(ai)) {
          if(ai.origin[2] < var_710ca6e88772b224.origin[2] - 80) {
            ai.diequietly = 1;
            ai.var_a13bed1ac47e1b2c = 1;
            ai kill();
          }
        }
      }

      if(utility::flag("flag_aries_nightmare_tower_complete")) {
        break;
      }
    }

    wait 1;
  }
}

function function_53005a9a86fae60e() {
  utility::flag_wait("flag_aries_nightmare_crashsite_complete");
  function_f3a6772c8b060a41(-5000);
  minoffset = 0;
  var_51f8199c5ea550b9 = 20;
  ticktime = 0.01;
  offset = level.var_9b6e290592df9e25;

  while(offset <= minoffset) {
    if(!utility::flag("flag_aries_nightmare_crashsite_complete")) {
      level.var_9b6e290592df9e25 += var_51f8199c5ea550b9 * ticktime;
      function_f3a6772c8b060a41(level.var_9b6e290592df9e25);

      iprintln("<dev string:x1e0>" + level.var_9b6e290592df9e25);
    }

    wait ticktime;
  }
}

function function_caf9a886db202b() {}

function function_e9586c3b3ea9b300() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  var_3417a887b1ebc348 = getnoentvolumearray("t_nmr_containertower_memory_objective", #targetname);
  var_3417a887b1ebc348[0] waittill(#"trigger");
  wait 0.5;
  activity_instance thread ob_story_mission_utils::function_689502f655e7322f("ob_aries_reveal_woods_memory");
  s_nmr_woods_memory_2_interact_ref = utility::getStruct("s_nmr_woods_memory_2_interact_ref", "targetname");
  thread function_a4be8d6f52267915(s_nmr_woods_memory_2_interact_ref);
  utility::flag_wait("flg_nmr_woods_memory_2_complete");
  ob_story_mission_utils::function_df17069800bcd43();
  activity_instance thread function_2c911d126eaa3735();
}

function function_a4be8d6f52267915(var_6f130253b814e28) {
  var_8ec10611cdf1a599 = [];

  foreach(player in level.var_821f8d6f0a129792) {
    if(!arraycontains(var_8ec10611cdf1a599, player)) {
      var_8ec10611cdf1a599[var_8ec10611cdf1a599.size] = player;
      player thread function_b3fc04f734aa6113(var_6f130253b814e28);
    }
  }

  var_879893c3755f65c5 = getnoentvolumearray("t_nmr_containertower_memory_objective", #targetname);

  while(!utility::flag("flg_nmr_woods_memory_2_complete")) {
    var_879893c3755f65c5[0] waittill(#"trigger", triggerer);

    if(isPlayer(triggerer) && !arraycontains(var_8ec10611cdf1a599, triggerer)) {
      var_8ec10611cdf1a599[var_8ec10611cdf1a599.size] = triggerer;
      triggerer thread function_b3fc04f734aa6113(var_6f130253b814e28);
    }

    level notify(#"hash_b4b148e1238aeaaa");
  }
}

function function_b3fc04f734aa6113(var_6f130253b814e28) {
  obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(var_6f130253b814e28.origin, 24, [self]);
  utility::flag_wait("flg_nmr_woods_memory_2_complete");
  ob_story_mission_utils::function_356faab252b1720a(obj_id);
}

function function_2c911d126eaa3735() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  wait 5;
  level endon(#"OB_ARIES_NIGHTMARE_CRASHSITE");
  level utility::flag_wait("flag_nm_tower_woods_memory_02_narration_complete");
  activity_instance thread ob_story_mission_utils::function_689502f655e7322f("ob_aries_grapple_hook_maze");
  level utility::flag_wait("flag_aries_nightmare_tower_water_level_90");
  ob_story_mission_utils::function_df17069800bcd43();
  activity_instance thread ob_story_mission_utils::function_689502f655e7322f("ob_aries_destroy_flowers_defeat_enemies");
  level utility::flag_wait("flag_aries_nightmare_tower_water_raise_complete");
  activity_instance thread function_afe5ba5b1eafbef7();
  activity_instance thread function_514ca68e52ad1577();
  level utility::flag_wait("flag_trg_containertower_exit_obj");
  ob_story_mission_utils::function_df17069800bcd43();
}

function function_afe5ba5b1eafbef7() {
  self endon(#"flag_nm_tower_weakpoints_set_a_complete");
  self endon(#"flag_trg_containertower_exit_obj");
  wait 20;

  if(utility::flag("flag_nm_tower_weakpoint_a_1_destroyed")) {} else {
    var_cd09aff18337bc25 = utility::getStruct("str_tower_weakpoint_a_1", "targetname");
    obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(var_cd09aff18337bc25.origin);
    utility::flag_wait("flag_nm_tower_weakpoint_a_1_destroyed");
    ob_story_mission_utils::function_356faab252b1720a(obj_id);
    wait 10;
  }

  if(utility::flag("flag_nm_tower_weakpoint_a_4_destroyed")) {} else {
    var_cd09aff18337bc25 = utility::getStruct("str_tower_weakpoint_a_4", "targetname");
    obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(var_cd09aff18337bc25.origin);
    utility::flag_wait("flag_nm_tower_weakpoint_a_4_destroyed");
    ob_story_mission_utils::function_356faab252b1720a(obj_id);
    wait 10;
  }

  if(utility::flag("flag_nm_tower_weakpoint_a_2_destroyed")) {} else {
    var_cd09aff18337bc25 = utility::getStruct("str_tower_weakpoint_a_2", "targetname");
    obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(var_cd09aff18337bc25.origin);
    utility::flag_wait("flag_nm_tower_weakpoint_a_2_destroyed");
    ob_story_mission_utils::function_356faab252b1720a(obj_id);
    wait 10;
  }

  if(utility::flag("flag_nm_tower_weakpoint_a_3_destroyed")) {
    return;
  }

  var_cd09aff18337bc25 = utility::getStruct("str_tower_weakpoint_a_3", "targetname");
  obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(var_cd09aff18337bc25.origin);
  utility::flag_wait("flag_nm_tower_weakpoint_a_3_destroyed");
  ob_story_mission_utils::function_356faab252b1720a(obj_id);
}

function function_cf4273a0207d0faa(var_46f1327fcd04fb1e, var_11bd986c325f5ecd) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"flag_nm_tower_weakpoints_set_a_complete");
  utility::flag_wait(var_46f1327fcd04fb1e);
  e_light = getEnt(var_11bd986c325f5ecd, #targetname);

  if(isDefined(e_light)) {
    lighting::lerp_spot_intensity(var_11bd986c325f5ecd, 0, 0);
    e_light.var_f96ed7e5ac8a96d4 = 0;
    e_light.script_intensity = 0;
    e_light.script_intensity2 = 0;
  }
}

function function_514ca68e52ad1577() {
  self endon(#"flag_aries_nightmare_tower_complete");
  utility::flag_wait("flag_nm_tower_weakpoints_set_a_complete");
  wait 10;

  if(!utility::flag("flag_trg_containertower_exit_obj")) {
    var_972c4cbb03f0cdbb = utility::getStruct("struct_container_tower_exit_waypoint", "targetname");
    obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(var_972c4cbb03f0cdbb.origin);
    utility::flag_wait("flag_trg_containertower_exit_obj");
    ob_story_mission_utils::function_356faab252b1720a(obj_id);
  }
}

function function_b618744feb35d17e() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance thread ob_story_mission_utils::function_689502f655e7322f("ob_aries_reveal_woods_memory");
  var_71498d35c1280e28 = utility::getStruct("struct_memory_waypoint_2", "targetname");

  if(isDefined(var_71498d35c1280e28)) {
    obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(var_71498d35c1280e28.origin);
  } else {
    var_71498d35c1280e28 = utility::getStruct("str_memory_interact_crashsite", "script_noteworthy");
    obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(var_71498d35c1280e28.origin, 48);
  }

  level utility::flag_wait("flag_aries_nightmare_narr_tower_b_started");
  ob_story_mission_utils::function_356faab252b1720a(obj_id);
  ob_story_mission_utils::function_df17069800bcd43();
}

function function_abdaee24f5ee315d() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  trig_on_barge = getEnt("trig_on_barge", #targetname);
  wait 0.3;

  if(self istouching(trig_on_barge)) {
    earthquake(0.4, 1.75, self.origin, 256);
    playrumbleonposition("artillery_rumble_light", self.origin);
  }
}

function function_4ffa1d14a0e4f53d() {}

function function_d1ced418a6768db5() {
  activity_instance = self;
  activity_instance thread ob_story_mission_utils::function_e6799e9a19df2365("str_tower_weapon_cache_a", %"hash_43f0ec9b2eb8b67f", 2);
  activity_instance thread ob_story_mission_utils::function_e6799e9a19df2365("str_tower_weapon_cache_b", %"hash_43f0ee9b2eb8b9e5", 2);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("str_maze_lethal", "flag_aries_nightmare_tower_catchup_complete", 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("str_maze_tactical", "flag_aries_nightmare_tower_catchup_complete", 1);
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("str_maze_weapon", "flag_aries_nightmare_tower_catchup_complete", 1);
  wait 2;
  activity_instance thread namespace_828503b7950aaa5d::function_1b7a841bdb83fe4f("vfx_maze_transition_waterfall", "trig_bp_vfx_damage_tower_lvl0_a2", undefined, "flag_aries_nightmare_tower_catchup_complete");
}