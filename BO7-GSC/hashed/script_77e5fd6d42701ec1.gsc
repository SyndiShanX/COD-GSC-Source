/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_77e5fd6d42701ec1.gsc
**********************************************/

#using script_16555c1140262e45;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using script_3256648b54dbcce4;
#using script_331ef457bc246ab7;
#using script_636bd827a012af12;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_431f49c04df538e7;

function private autoexec __init__system__() {
  system::register(#"hash_9e901d9e62750254", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_ARIES_RIVER_WATERFALL";
  activity_common::registeractivitytype("OB_ARIES_RIVER_WATERFALL", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_ARIES_RIVER_WATERFALL", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_ARIES_RIVER_WATERFALL", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_ARIES_RIVER_WATERFALL", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_ARIES_RIVER_WATERFALL");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_2a9a4022504f1d6();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance function_68654dbcf35f95bf();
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
    activity_instance thread function_1d7a45d4985d499d(player);
  }
}

function function_2a9a4022504f1d6() {
  activity_instance = self;
  ob_story_mission_utils::function_6314f03dfe2adbc5();
  namespace_828503b7950aaa5d::function_ff8302797d7d1756();
  level function_872f467682ac59a0();
  activity_instance thread function_e9dab9bdf043397d(1);
  level utility::flag_set("river_jungle_vtol_liftoff_scene");
  level utility::flag_set("flag_trg_encounter_1_area_entered");
  level utility::flag_set("flag_waterfall_vo_entered");
  level utility::flag_set("flag_jungle_trg_grapple_first_cliffs");
  activity_instance thread function_66e2b6b02ac05427();
  level thread namespace_7d9329bd579b518e::function_3c47ce81d1dde6e9();
}

function function_68654dbcf35f95bf() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  waitframe();

  foreach(player in level.players) {
    player notify(#"hash_c280c79b99811a3e");
    var_e0251b944869414e = player namespace_828503b7950aaa5d::function_862a02480e506c14();

    if(isDefined(var_e0251b944869414e)) {
      player takeweapon(var_e0251b944869414e);
    }

    player thread function_6edec2ede14e1e0c();
  }

  level.var_5fe1c01595a2e32b = ["ent_flag_jungle_clear_wp_1"];
  level callback::add(#"player_spawned", &namespace_828503b7950aaa5d::function_d77f848569c2ad76);
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_river_waterfall_weapon", "flag_river_trail_ambush", 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_river_waterfall_equipment", "flag_river_trail_ambush", 1);
  activity_instance thread ob_story_mission_utils::function_e6799e9a19df2365("s_river_waterfall_cache", %"hash_43f0ed9b2eb8b832", 2);
  activity_instance thread function_bd9587f20bea4e98();
  level utility::flag_wait("flag_end_objective_secure_area_1_jungle");
}

function function_1d7a45d4985d499d(player) {
  activity_instance = self;

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    player ob_story_mission_utils::function_2383fc8bfc3074d2();
    player ob_story_mission_utils::function_288fdad79fa2a11();
  }

  activity_instance thread function_3f9675ef4278bd68(player);
}

function function_6edec2ede14e1e0c() {
  level utility::flag_wait("flag_waterfall_vo_entered");
  function_fde859de4858f491([self], "hint_war_machine", &"sat_ob/hint_use_war_machine_gamepad", &"sat_ob/hint_use_war_machine_kbm", 3);
}

function function_fde859de4858f491(players, var_df5b90e716ef83a7 = "hint_wingsuit_deploy", var_f6265b75eb751fe1 = &"sat_ob/bigmap_avalon", var_d0f27fc78fd36d9a, delay = 0) {
  wait delay;

  foreach(player in players) {
    if(var_d0f27fc78fd36d9a && !player usinggamepad()) {
      player utility::callsharedfunc(#"hint", #"add_simple", var_df5b90e716ef83a7, var_d0f27fc78fd36d9a, 10);
      continue;
    }

    player utility::callsharedfunc(#"hint", #"add_simple", var_df5b90e716ef83a7, var_f6265b75eb751fe1, 10);
  }
}

function function_872f467682ac59a0() {
  namespace_828503b7950aaa5d::function_619b5a0410cf1a0a("e_river_trail_vtol", "hide");
}

function function_e9dab9bdf043397d(b_immediate = 0) {
  activity_instance = self;

  if(!b_immediate) {
    tr_jungle_river_vtol_1_takeoff = getEnt("tr_jungle_river_vtol_1_takeoff", #targetname);
  }

  activity_instance thread ob_story_mission_utils::function_273dfd9583646854("river_waterfall_vtol", tr_jungle_river_vtol_1_takeoff, 1, undefined, 40, 400, 0, undefined, undefined, 1, undefined, undefined, undefined, 1);

  if(!b_immediate) {
    tr_jungle_river_vtol_1_takeoff waittill(#"trigger");
  }

  var_fbed8b44dc606192 = utility::getStruct("river_waterfall_vtol", "targetname");
  level thread function_2aa74b92f2a937d6(var_fbed8b44dc606192);
  level utility::flag_set("river_jungle_vtol_liftoff_scene");

  if(isDefined(tr_jungle_river_vtol_1_takeoff)) {
    tr_jungle_river_vtol_1_takeoff delete();
  }
}

function function_2aa74b92f2a937d6(var_88a8324df1d7ba47) {
  level._effect["vtol_dustoff"] = loadfxasset("vfx_iw9_vehicle_script_shared_heli_dust_lrg_high_water");
  var_ca8462a79ec71358 = spawnfx(level._effect["vtol_dustoff"], var_88a8324df1d7ba47.origin - (0, 0, 50));
  triggerfx(var_ca8462a79ec71358);
  wait 3;
  var_ca8462a79ec71358 delete();
}

function function_780e02a04ec694e6() {}

function function_66e2b6b02ac05427() {
  activity_instance = self;
  level utility::flag_wait("flag_jungle_trg_grapple_first_cliffs");
  level utility::flag_set("flag_jungle_encounter_1_start");
  level.var_1346376b067787f6 = [];
  level.var_56333b2e456d9f = [];
  activity_instance thread function_150508c98920c50e();
  activity_instance thread function_d8f094b94440cb90();
  activity_instance thread function_7d08126421c83e36();

  while(level.var_1346376b067787f6.size <= 2) {
    wait 0.5;
  }

  activity_instance thread function_29a28b0931f86d9a(6, 3);
  function_9f88990869b4976e();
}

function function_150508c98920c50e() {
  activity_instance = self;
  var_92bb3dca33e3f5a1 = "enc_jungle_dawg_soldiers";
  var_458d3fd67675b73c = ai_spawn_director::function_80502e55e6a8229a(var_92bb3dca33e3f5a1);
  function_ef57f478f96b050c(var_458d3fd67675b73c, 1);
  function_64ac8c4e752f4dca(var_458d3fd67675b73c, 0);
  ai_spawn_director::add_callback("OnSpawned", var_458d3fd67675b73c, &function_34a4923ed053df29);
  level utility::flag_wait("flag_river_minefield_progress_01");
  function_64ac8c4e752f4dca(var_458d3fd67675b73c, 1);
  level utility::flag_wait("player_catchup_river_barge_complete");
  ai_spawn_director::function_c0dbeea93ba5e2fe(var_458d3fd67675b73c, 0, 0);
}

function function_34a4923ed053df29(requestid, activity_instance, agent, data) {
  activity_instance = self;
  agent endon(#"death");

  if(!isDefined(level.var_1346376b067787f6)) {
    level.var_1346376b067787f6 = [];
  }

  level.var_1346376b067787f6 = arraycombineunique(level.var_1346376b067787f6, [agent]);

  if(!isDefined(level.var_56333b2e456d9f)) {
    level.var_56333b2e456d9f = [];
  }

  if(!(agent.agent_type == "actor_sat_ob_enemy_basic_grunt_sniper" || agent.agent_type == "actor_sat_ob_enemy_basic_grunt_sniper") && level.var_56333b2e456d9f.size <= 6) {
    level.var_56333b2e456d9f = arraycombineunique(level.var_56333b2e456d9f, [agent]);
  }

  level utility::flag_wait("flag_jungle_clearing_ground_enemies_fallback");
  var_f6c65a642af1ec59 = "vol_river_jungle_enemies_fallback";
  var_9d1b59f46addc91e = getnoentvolumearray(var_f6c65a642af1ec59, #targetname);
  agent setgoalpos(agent.origin, 16);
  agent setgoalvolumeauto(var_9d1b59f46addc91e[0]);
}

function function_9f88990869b4976e() {
  level endon(#"flag_jungle_clearing_ridge_enemies_spawn");
  level endon(#"flag_jungle_clearing_ground_enemies_fallback");
  var_5fa3ddfe2eb628fa = level utility::flag_wait_any_return("flag_waterfall_corridor_entered_left", "flag_waterfall_corridor_entered_right");

  if(var_5fa3ddfe2eb628fa == "flag_waterfall_corridor_entered_left") {
    var_346fffd51590e9c = getnoentvolumearray("vol_river_jungle_enemies_left_entrance", #targetname);
  } else {
    var_346fffd51590e9c = getnoentvolumearray("vol_river_jungle_enemies_right_entrance", #targetname);
  }

  var_52c6d4342a625264 = var_346fffd51590e9c[0];

  foreach(enemy in level.var_56333b2e456d9f) {
    if(isalive(enemy)) {
      enemy setgoalpos(enemy.origin);
      enemy setgoalvolumeauto(var_52c6d4342a625264);
    }
  }

  level utility::flag_wait("flag_trg_encounter_1_area_entered");
  [var_c1194293dad22d06] = getnoentvolumearray("vol_river_jungle_enemies_main", #targetname);

  foreach(enemy in level.var_56333b2e456d9f) {
    if(isalive(enemy)) {
      enemy setgoalpos(enemy.origin);
      enemy setgoalvolumeauto(var_c1194293dad22d06);
    }
  }
}

function function_d8f094b94440cb90() {
  level utility::flag_wait("flag_jungle_clearing_ground_enemies_fallback");
  activity_instance = self;
  var_92bb3dca33e3f5a1 = "enc_jungle_dawg";
  var_458d3fd67675b73c = ai_spawn_director::function_80502e55e6a8229a(var_92bb3dca33e3f5a1);
  function_ef57f478f96b050c(var_458d3fd67675b73c, 1);
  function_64ac8c4e752f4dca(var_458d3fd67675b73c, 0);
  ai_spawn_director::add_callback("OnSpawned", var_458d3fd67675b73c, &function_83aed2def88c8db8);
  level utility::flag_wait("flag_river_minefield_progress_01");
  function_64ac8c4e752f4dca(var_458d3fd67675b73c, 1);
  ai_spawn_director::function_c0dbeea93ba5e2fe(var_458d3fd67675b73c, 0, 0);
}

function function_83aed2def88c8db8(requestid, activity_instance, agent, data) {
  activity_instance = self;
  agent endon(#"death");

  if(!isDefined(level.var_1346376b067787f6)) {
    level.var_1346376b067787f6 = [];
  }

  level.var_1346376b067787f6 = arraycombineunique(level.var_1346376b067787f6, [agent]);
  agent dawg_turret::function_a75141665eb9c25d(agent);
  wait 1;
  var_be09b63d47712825 = getnoentvolumearray("vol_river_jungle_enemies_main", #targetname);
  agent setgoalvolumeauto(var_be09b63d47712825[0]);
}

function function_7d08126421c83e36() {
  activity_instance = self;
  level utility::flag_wait("flag_jungle_clearing_ridge_enemies_spawn");
  var_92bb3dca33e3f5a1 = "enc_jungle_dawg_soldiers_ridge";
  var_458d3fd67675b73c = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_92bb3dca33e3f5a1, 1, 1, 1, 2);
  function_ef57f478f96b050c(var_458d3fd67675b73c, 1);
  function_64ac8c4e752f4dca(var_458d3fd67675b73c, 0);
  activity_instance namespace_76de21d55cf80789::function_52d1342183200a8f(var_458d3fd67675b73c, &function_dc2e6efc01171671, activity_instance);
  level utility::flag_wait("flag_river_minefield_progress_01");
  function_64ac8c4e752f4dca(var_458d3fd67675b73c, 1);
  ai_spawn_director::function_c0dbeea93ba5e2fe(var_458d3fd67675b73c, 0, 0);
}

function function_dc2e6efc01171671(requestid, activity_instance, agent, data) {
  level.var_1346376b067787f6 = arraycombineunique(level.var_1346376b067787f6, [agent]);
}

function function_29a28b0931f86d9a(var_89a1e7515dbb3de6, var_1c8dd9d6e651dccd) {
  level endon(#"flag_river_minefield_progress_01");

  while(level.var_1346376b067787f6.size > var_89a1e7515dbb3de6) {
    level.var_1346376b067787f6 = utility::array_removedead_or_dying(level.var_1346376b067787f6, 1);
    wait 0.5;
  }

  level utility::flag_set("flag_jungle_clearing_dawgs_spawn");

  while(level.var_1346376b067787f6.size > var_1c8dd9d6e651dccd) {
    level.var_1346376b067787f6 = utility::array_removedead_or_dying(level.var_1346376b067787f6, 1);
    wait 0.5;
  }

  level utility::flag_set("flag_jungle_clearing_ridge_enemies_spawn");
  level utility::flag_set("flag_jungle_clearing_ground_enemies_fallback");

  while(level.var_1346376b067787f6.size > 0) {
    level.var_1346376b067787f6 = utility::array_removedead_or_dying(level.var_1346376b067787f6, 1);
    wait 0.5;
  }

  level utility::flag_set("flg_jungle_clearing_soldiers_killed");

  foreach(player in level.players) {
    player utility::ent_flag_set("flg_jungle_clearing_soldiers_killed");
  }

  if(isDefined(level.var_1346376b067787f6)) {
    level.var_1346376b067787f6 = undefined;
  }
}

function function_7cd81705b5b3efb7() {}

function function_bd9587f20bea4e98() {
  activity_instance = self;
  level utility::flag_set("dawg_objective_start");
  ob_story_mission_utils::function_689502f655e7322f("ob_aries_fight_through_jungle");
  level utility::flag_wait_any("flg_jungle_clearing_soldiers_killed", "flag_end_objective_secure_area_1_jungle");
  ob_story_mission_utils::function_df17069800bcd43();
  activity_instance thread ob_story_mission_utils::function_689502f655e7322f("ob_aries_look_for_woods_jungle");
  level utility::flag_wait("flag_end_objective_secure_area_1_jungle");
  ob_story_mission_utils::function_df17069800bcd43();
}

function function_3f9675ef4278bd68(player) {
  activity_instance = self;
  player endon(#"ent_flag_end_objective_secure_area_1_jungle", #"death_or_disconnect");
  msg = player utility::function_e2baa5896d5756cc(["flg_jungle_clearing_soldiers_killed", "ent_flag_end_objective_secure_area_1_jungle"]);

  if(msg == "flg_jungle_clearing_soldiers_killed") {
    var_ca3c5845910b0b5d = utility::getStruct("s_jungle_river_arena_obj_wp_2", "targetname");
    activity_instance thread namespace_828503b7950aaa5d::function_e6895f5efd1feb56(player, var_ca3c5845910b0b5d.origin, undefined, "sat_ob_objectivemarker_storymissionmain", player, "ent_flag_end_objective_secure_area_1_jungle", undefined, 2500);
  }
}