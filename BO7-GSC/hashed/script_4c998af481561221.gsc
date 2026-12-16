/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4c998af481561221.gsc
**********************************************/

#using script_148f412c569f3293;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_34b50456e3922412;
#using script_49e4a4c208f44b76;
#using script_636bd827a012af12;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\chyron;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\mp_agent;

#namespace namespace_52c8ff3eed7be1af;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_4e341988578dcc14", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_ARIES_NM_JUNGLE";
  activity_common::registeractivitytype("OB_ARIES_NM_JUNGLE", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_ARIES_NM_JUNGLE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_ARIES_NM_JUNGLE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_ARIES_NM_JUNGLE", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_ARIES_NM_JUNGLE");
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
  level.var_a84a0b127c7aae01 = "OB_ARIES_NM_JUNGLE";
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  utility::add_fx("spawn_smoke", "vfx_sat_levels_mp_odysseus_cradle_base_lrg");
  level._effect["enemy_vfx"] = loadfxasset("vfx_sat_wc_ai_cradle_spawn_burst_med_01");
  chyron::function_d41002779543c80e(undefined, 0.01, 0.01);
  thread namespace_f2edc2f859db17b9::function_fa12be8cccf8e03();
  struct = utility::getStruct("struct_nm_ability_crate_jungle", "targetname");
  namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(struct.origin, "super_portal_summon", "super_black_hat", #"tactical");
  struct = utility::getStruct("struct_nm_ability_crate_gorge", "targetname");

  if(struct) {
    namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(struct.origin, "super_annihilator", "super_war_machine", #"default");
  }

  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("struct_nm_medkit_jungle", "flag_nm_jungle_complete", 1);
  var_be03be141abf5452 = utility::getStruct("struct_jungle_br_circle_3", "targetname");
  circle = namespace_f2edc2f859db17b9::function_21689e5c8bddd87c(var_be03be141abf5452.origin, 1200);
  namespace_f2edc2f859db17b9::function_1f2648b3b22d9816(undefined, "nm_overlord_glich_start");
  namespace_f2edc2f859db17b9::function_ba12ecf1c780ade7();
  level utility::flag_set("flag_remote_robot_event");
  level.var_6300fea966601734 = [12, 16, 20, 24];
  level.var_193d16d74af520ea = 0.5;
  level.var_3e32ff3121dd8dbf = level.players.size * 20 * 3;
  namespace_f2edc2f859db17b9::function_42e91f7f01c13c97("nm_jungle_boss_struct", undefined, "encounter_nm_jungle_activity", %"hash_7f68feaa2bf2247b");
  namespace_f2edc2f859db17b9::function_84459efff01fab5f();
  var_745a6a1a2321cac8 = [];
  var_745a6a1a2321cac8[var_745a6a1a2321cac8.size] = "sat_dawg_ob_nm";
  var_745a6a1a2321cac8[var_745a6a1a2321cac8.size] = "sat_dawg_ob_nm";
  var_745a6a1a2321cac8[var_745a6a1a2321cac8.size] = "sat_dawg_ob_nm";
  var_745a6a1a2321cac8[var_745a6a1a2321cac8.size] = "sat_dawg_ob_nm";
  level.var_6300fea966601734 = [8, 10, 12, 16];
  level.var_193d16d74af520ea = 2;
  level utility::flag_set("flag_dawg_shield");
  level utility::delaycall(5, &utility::flag_set, "flag_disable_rhino_crates");
  function_5441ab9ea4a96617("struct_jungle_br_circle", "nm_jungle_boss_struct", 750, var_745a6a1a2321cac8, undefined, "encounter_nm_jungle_miniboss", 0, 1, %"hash_53feffc32fc5202e");
  level.var_6300fea966601734 = undefined;
  level utility::flag_clear("flag_dawg_shield");
  level utility::flag_set("aries_big_dawg_killed");
  level utility::flag_set("flag_disable_rhino_crates");
  level thread namespace_f2edc2f859db17b9::function_a692124aa18ee7e1();
  level utility::flag_clear("flag_remote_robot_event");
  level utility::flag_set("flag_nm_jungle_complete");
  namespace_f2edc2f859db17b9::function_bb4673659d2de98f("OB_ARIES_NM_BARGE");
  level thread namespace_f2edc2f859db17b9::function_5dd43e7cb0682d57("struct_jungle_br_circle", "OB_ARIES_NM_BARGE");

  if(isDefined(circle)) {
    circle delete();
  }

  level.var_7970c2d7c1911118 = undefined;
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_5441ab9ea4a96617(var_fcb964ac6f23a112, var_e04c0425c57a325, radius = 1500, var_5e77624b2a04adb5 = "sat_spawner_zombie_mimic_ob", var_12f46ccabd8d331d = undefined, var_b17f6dae1a6fddcc, var_eb045fef9bcda4b8 = 0, var_1cd67039bb7e233d = 1, var_fe1f2d43c5caacde) {
  namespace_f2edc2f859db17b9::function_dedbe8ae66600dd7("nm_overlord_boss_start", "nm_miniboss_start");
  var_fcb964ac6f23a112 = utility::getStruct(var_fcb964ac6f23a112, "targetname");
  var_e04c0425c57a325 = utility::getStructArray(var_e04c0425c57a325, "targetname");
  var_e04c0425c57a325 = arrayrandomize(var_e04c0425c57a325);
  level utility::flag_clear("nightmare_encouter_done");
  obj = var_fe1f2d43c5caacde ?? % "hash_58ceb76ce380e3be";
  ob_story_mission_utils::function_689502f655e7322f(obj);
  var_3cfb25919f56dcd1 = namespace_f2edc2f859db17b9::function_3fc7f1f10018b737(360);
  ob_story_mission_utils::function_52b66f28b690b7cd(var_3cfb25919f56dcd1);
  level thread namespace_f2edc2f859db17b9::function_87419a1eee31a836(var_3cfb25919f56dcd1);
  waitframe();
  var_a688b480c07f60ae = 1;

  if(level.players.size > 2) {
    var_a688b480c07f60ae = 2;
  }

  level.var_6e647fb3a5766b09 = var_a688b480c07f60ae;
  level.var_ff552d2355510bb7 = 0;
  ob_story_mission_utils::function_315d79883d962ba7(level.var_ff552d2355510bb7, level.var_6e647fb3a5766b09);
  level thread function_a2667269ff468c75(var_e04c0425c57a325[0]);
  wait 2;

  if(isDefined(var_12f46ccabd8d331d)) {
    var_631693a2a75f9966 = 20;
    start_radius = 6000;
    circle = namespace_f2edc2f859db17b9::function_21689e5c8bddd87c(var_fcb964ac6f23a112.origin, start_radius);
    circle brcirclemoveTo(var_fcb964ac6f23a112.origin[0], var_fcb964ac6f23a112.origin[1], radius, var_631693a2a75f9966);
    level thread namespace_f2edc2f859db17b9::function_1ba5643bacfcc530(circle, var_fcb964ac6f23a112.origin, var_fcb964ac6f23a112.origin, start_radius, radius, var_631693a2a75f9966);
    obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(var_fcb964ac6f23a112.origin, 24);
    wait var_631693a2a75f9966;
    ob_story_mission_utils::function_db37c902cddcf209(obj_id);
  }

  level.var_8dc544962712d2ff = [];

  for(i = 0; i < var_a688b480c07f60ae; i++) {
    if(isarray(var_5e77624b2a04adb5)) {
      enemy_type = var_5e77624b2a04adb5[i];
    } else {
      enemy_type = var_5e77624b2a04adb5;
    }

    if(issubstr(enemy_type, "zom")) {
      team = "team_two_hundred";
    } else {
      team = "team_hundred_ninety";
    }

    spawn_pos = getclosestpointonnavmesh(var_e04c0425c57a325[i].origin);
    playFX(level._effect["enemy_vfx"], spawn_pos + (0, 0, 32));
    level.var_8dc544962712d2ff[i] = mp_agent::spawnnewagentaitype(enemy_type, spawn_pos, var_e04c0425c57a325[i].angles, team);
    level.var_8dc544962712d2ff[i] thread namespace_f2edc2f859db17b9::function_634b2e50345a3762(enemy_type, self);
    level.var_8dc544962712d2ff[i].var_be5ccf6d16f6b59e = 1;

    if(!var_eb045fef9bcda4b8) {
      thread namespace_f2edc2f859db17b9::function_71a629495c527f04(level.var_8dc544962712d2ff[i]);
    }

    waitframe();
  }

  level utility::flag_set("nightmare_encouter_active");

  if(var_1cd67039bb7e233d) {
    thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a(var_b17f6dae1a6fddcc, "nightmare_encouter_done");
  }

  while(level.var_8dc544962712d2ff.size) {
    level.var_8dc544962712d2ff = utility::array_removedead_or_dying(level.var_8dc544962712d2ff);
    wait 0.5;
  }

  level notify(#"hash_64413f8853d99e37");
  level notify(#"hash_aefc5c470125baf8");
  level utility::flag_clear("nightmare_encouter_active");
  level utility::flag_set("nightmare_encouter_done");
  level notify(#"stop_circle");

  if(isDefined(circle)) {
    if(isDefined(circle.mapcircle)) {
      circle game_utility::questcircle_delete();
    }

    circle delete();
  }

  self.var_9be376218db54aba = undefined;
  namespace_f2edc2f859db17b9::function_8ceb8d68eef92e5c("nm_overlord_boss_dead");
}

function function_a2667269ff468c75(struct) {
  offset = (0, 0, 0);
  tag = utility::function_1808878d1c511ce8(struct.origin + offset, struct.angles);
  playFXOnTag(level._effect["spawn_smoke"], tag, "tag_origin");
  wait 5;
  stopFXOnTag(level._effect["spawn_smoke"], tag, "tag_origin");
  tag delete();
}