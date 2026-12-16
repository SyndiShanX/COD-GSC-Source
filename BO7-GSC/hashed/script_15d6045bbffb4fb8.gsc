/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_15d6045bbffb4fb8.gsc
**********************************************/

#using script_148f412c569f3293;
#using script_169d47bdecd29782;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using script_6cb474d53fa1382c;
#using script_72c560c01b74f3db;
#using script_74256c1eb0dd700f;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_audio;
#using scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_lighting;

#namespace namespace_e6c82038bc91b78c;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_37e1d4c072c035c9", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LIBRA_AMBUSH";
  activity_common::registeractivitytype("OB_LIBRA_AMBUSH", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_AMBUSH", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_AMBUSH", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_AMBUSH", 3, &function_d4acef179eb9f9b2);
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance start();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  activity_instance function_1277c31ae65bc2();
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_92a18d0f692a346b() {
  ob_story_mission_utils::function_689502f655e7322f("OB_LIBRA_AMBUSH");
}

function function_7b253d2a921e4cbd() {}

function start() {
  function_92a18d0f692a346b();
}

function function_1277c31ae65bc2() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  ob_story_mission_utils::function_689502f655e7322f("OB_LIBRA_AMBUSH");
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_weapon_libra_ambush", "flag_igc_boss_intro_done", 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_equip_ambush", "flag_igc_boss_intro_done", 1);
  var_ddf418d05908b2d6 = utility::getStruct("ability_struct_ambush", "targetname");

  if(isDefined(var_ddf418d05908b2d6)) {
    thread namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_ddf418d05908b2d6.origin, "super_war_machine", "super_annihilator", #"default");
  }

  level thread function_f623e63eb7c1489d();
  level thread namespace_7a2ce45e3dff299a::function_7ba8f081958256f6(["flag_activate_ambush_gas"], "flag_ambush_done", 256, 20, 10);
  thread function_c85ce640ddf98f27();
  level thread function_17012dff79f2479c();
  level thread function_b5079beb2ab9776d();
  level thread namespace_bb2bd5f5af696f59::function_5e3b8b82f97f3a65();
  level thread namespace_bb2bd5f5af696f59::function_c4892096ff98f902();
  level thread namespace_bb2bd5f5af696f59::function_c4891f96ff98f6cf();
  level thread namespace_bb2bd5f5af696f59::function_7751b33eb4a69e7f();
  level thread function_b4b896a9b278c392();
  level thread namespace_bb2bd5f5af696f59::function_979eeafe3c920c52();
  level thread function_5cc8aaec3b6ecb42();
  level utility::flag_wait("flag_ambush_intro");
  ob_story_mission_utils::function_689502f655e7322f("ob_libra_ambush_trap");
  level thread namespace_e9f211e55bd34cf6::function_7e4765db24e0ee73("on", "ambush_ff_01", #targetname);
  level thread function_68d3a5ccef9674da();
  thread function_4a834134126561d8();
  level utility::flag_wait("flag_ambush_done");
  enemies = getaiarray("team_hundred_ninety", "team_hundred_ninety_nine");

  if(isDefined(enemies)) {
    enemies = utility::array_removedead_or_dying(enemies);
    level thread namespace_56c17948148b183f::ai_delete_when_out_of_sight(enemies, 500);
  }
}

function function_c85ce640ddf98f27() {
  answers_door_interact = utility::getStruct("answers_door_interact", "script_noteworthy");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "answers_door_interact_waypoint", undefined, "answers_door_interact_waypoint_done", undefined, undefined, 0, 0, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46("flag_answers_exit_door_opened", "answers_door_interact_waypoint");
  trigger = getEnt("answers_exit_door", "script_noteworthy");

  if(isDefined(trigger)) {
    thread namespace_e9f211e55bd34cf6::function_411d679f67a63457(trigger, answers_door_interact);
    trigger waittill(#"door_opened");
  }

  level utility::flag_set("flag_answers_exit_door_opened");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "ambush_start_waypoint_org", undefined, "ambush_start_waypoint_org_waypoint_done", undefined, undefined, 1);
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46("flag_ambush_intro", "ambush_start_waypoint_org");
  thread function_1c2abf7574a71deb();
  level utility::flag_wait("flag_ambush_new_exit");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "ambush_exit_access_waypoint_org", undefined, "ambush_exit_accessible_01_waypoint_org_waypoint_done", undefined, undefined, 0);
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46("flag_ambush_exit_accessible", "ambush_exit_access_waypoint_org", undefined, "end_ambush_exit_access_waypoint_org_canceler");
  level utility::flag_wait("flag_ambush_exit_accessible");
  level utility::flag_set("flag_ambush_done");
}

function function_1c2abf7574a71deb() {
  level utility::flag_wait("ff_intro_vo_done");

  if(!level utility::flag("flag_ambush_first_ff_disabled")) {
    thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "ambush_start_ff_powersupply_waypoint_org", undefined, "ambush_start_ff_powersupply_org_waypoint_done", undefined, undefined, 1);
    level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46("flag_ambush_first_ff_disabled", "ambush_start_ff_powersupply_waypoint_org");
  }
}

function function_68d3a5ccef9674da() {
  wait 1;
  level thread namespace_bb2bd5f5af696f59::function_21fdf872c3bfa9e2();
}

function private function_260a0478f4090d53() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  function_92a18d0f692a346b();
}

function function_4a834134126561d8() {
  ai_spawn_director::array_spawn_function_noteworthy("ambush_guild_bot", &function_904c24901a2374ff);
  level thread function_d6c78602e5007962();
  level thread function_d6c78502e500772f();
  level thread function_e985ee28dcbd4975();
  level thread function_b205b631bba2afdc();
  level thread ambush_wave_3();
  level thread ambush_wave_central();
  level thread ambush_wave_central_end();
  level thread ambush_wave_4();
}

function function_d6c78602e5007962() {
  level utility::flag_wait("flag_ambush_first_ff_disabled");
  ambush_enemies_wave_1 = ai_spawn_director::array_spawn_targetname("ambush_enemies_wave_1");

  if(level.is_squad_size_small == 0) {
    ambush_enemies_wave_1_large = ai_spawn_director::array_spawn_targetname("ambush_enemies_wave_1_large");
    ambush_enemies_wave_1 = arraycombine(ambush_enemies_wave_1, ambush_enemies_wave_1_large);
  }

  level thread namespace_bb2bd5f5af696f59::function_8b4647d975bdef5a();
  level thread namespace_bb2bd5f5af696f59::function_409cd93c5cda7a63();
}

function function_d6c78502e500772f() {
  level endon(#"flag_ambush_done");
  level utility::flag_wait("flag_ambush_wave_2");
  ambush_enemies_wave_2 = ai_spawn_director::array_spawn_targetname("ambush_enemies_wave_2");

  if(level.is_squad_size_small == 0) {
    ambush_enemies_wave_2_large = ai_spawn_director::array_spawn_targetname("ambush_enemies_wave_2_large");
    ambush_enemies_wave_2 = arraycombine(ambush_enemies_wave_2, ambush_enemies_wave_2_large);
  }

  level.audio.var_25e584ceb1945db6["ambush_wave2"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["ambush_wave2"] thread namespace_275c1ca75ab16d5::function_a005f32d57da9939(ambush_enemies_wave_2, "ambush_wave2", "dxx_libra_mech_bot_combat", 3, 8, 3, undefined, 800);
}

function function_e985ee28dcbd4975() {
  level endon(#"flag_ambush_done");
  level endon(#"flag_ambush_wave_3");
  level utility::flag_wait("flag_ambush_wave_2_end");
  ambush_enemies_wave_2_end = ai_spawn_director::array_spawn_targetname("ambush_enemies_wave_2_end");

  if(level.is_squad_size_small == 0) {
    ambush_enemies_wave_2_end_large = ai_spawn_director::array_spawn_targetname("ambush_enemies_wave_2_end_large");
    ambush_enemies_wave_2_end = arraycombine(ambush_enemies_wave_2_end, ambush_enemies_wave_2_end_large);
  }

  level.audio.var_25e584ceb1945db6["ambush_wave2_end"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["ambush_wave2_end"] thread namespace_275c1ca75ab16d5::function_a005f32d57da9939(ambush_enemies_wave_2_end, "ambush_wave2_end", "dxx_libra_mech_bot_combat", 3, 8, 3, undefined, 800);
}

function ambush_wave_central() {
  level endon(#"flag_ambush_done");
  level endon(#"flag_ambush_wave_4");
  level utility::flag_wait("flag_ambush_wave_central");
  ambush_enemies_wave_central = ai_spawn_director::array_spawn_targetname("ambush_enemies_wave_central");

  if(level.is_squad_size_small == 0) {}

  level.audio.var_25e584ceb1945db6["ambush_wave_central"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["ambush_wave_central"] thread namespace_275c1ca75ab16d5::function_a005f32d57da9939(ambush_enemies_wave_central, "ambush_wave_central", "dxx_libra_cradled_soldier_combat", 3, 8, 3);
}

function ambush_wave_central_end() {
  level endon(#"flag_ambush_done");
  level endon(#"flag_ambush_wave_4");
  level utility::flag_wait("flag_ambush_wave_central_end");
  ambush_enemies_wave_central_end = ai_spawn_director::array_spawn_targetname("ambush_enemies_wave_central_end");

  if(level.is_squad_size_small == 0) {}

  level.audio.var_25e584ceb1945db6["ambush_wave_central_end"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["ambush_wave_central_end"] thread namespace_275c1ca75ab16d5::function_a005f32d57da9939(ambush_enemies_wave_central_end, "ambush_wave_central_end", "dxx_libra_cradled_soldier_combat", 3, 8, 3);
}

function function_b205b631bba2afdc() {
  level utility::flag_wait_any("flag_ambush_wave_2_end", "flag_ambush_wave_central_end");
  level utility::flag_set("flag_enable_ambush_wave_3");
}

function ambush_wave_3() {
  level endon(#"flag_ambush_done");
  level endon(#"flag_ambush_wave_4");
  level utility::flag_wait("flag_ambush_wave_3");
  ambush_enemies_wave_3 = ai_spawn_director::array_spawn_targetname("ambush_enemies_wave_3");

  if(level.is_squad_size_small == 0) {
    ambush_enemies_wave_3_large = ai_spawn_director::array_spawn_targetname("ambush_enemies_wave_3_large");
    ambush_enemies_wave_3 = arraycombine(ambush_enemies_wave_3, ambush_enemies_wave_3_large);
  }

  level.audio.var_25e584ceb1945db6["ambush_wave_3"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["ambush_wave_3"] thread namespace_275c1ca75ab16d5::function_a005f32d57da9939(ambush_enemies_wave_3, "ambush_wave_3", "dxx_libra_cradled_soldier_combat", 3, 8, 3);
}

function ambush_wave_4() {
  level endon(#"flag_ambush_done");
  level utility::flag_wait("flag_ambush_wave_4");
  ambush_enemies_wave_4 = ai_spawn_director::array_spawn_targetname("ambush_enemies_wave_4");

  if(level.is_squad_size_small == 0) {}

  level.audio.var_25e584ceb1945db6["ambush_wave_4"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["ambush_wave_4"] thread namespace_275c1ca75ab16d5::function_a005f32d57da9939(ambush_enemies_wave_4, "ambush_wave_4", "dxx_libra_mech_bot_combat", 3, 8, 3);
}

function function_904c24901a2374ff() {
  agent = self;

  if(isDefined(agent) && issubstr(agent.classname, "guild_bot")) {
    agent namespace_e9f211e55bd34cf6::function_90c440460dba0ba2(0);
  }
}

function function_f623e63eb7c1489d() {
  namespace_e9f211e55bd34cf6::function_7e4765db24e0ee73("off", "ambush_ff_01", #targetname);
}

function function_b5079beb2ab9776d() {
  level thread namespace_e9f211e55bd34cf6::function_32b80bf22f39a811("utility_fan", "roll", 2, "start_processing", %"electronics_fan_box_lg_01_blade");
}

function function_b4b896a9b278c392() {
  if(!isDefined(level.var_c0ee7b6e1e1f71c6)) {
    level.var_c0ee7b6e1e1f71c6 = [];
  }

  level.var_c0ee7b6e1e1f71c6["ambush_bots"] = [];
  namespace_e9f211e55bd34cf6::function_c8c6f25fb6f7f1d4("ambush_guild_bot_ground_spawner_group_01a", "flag_ambush_first_ff_disabled", 1, "flag_all_ambush_scene_guild_bots_dead", "ambush_bots");
  namespace_e9f211e55bd34cf6::function_c8c6f25fb6f7f1d4("ambush_guild_bot_ground_spawner_group_02a", "flag_ambush_wave_2", 1, "flag_all_ambush_scene_guild_bots_dead", "ambush_bots");

  if(level.players.size > 2) {
    namespace_e9f211e55bd34cf6::function_c8c6f25fb6f7f1d4("ambush_guild_bot_ground_spawner_group_01b", "flag_ambush_first_ff_disabled", 2, "flag_all_ambush_scene_guild_bots_dead", "ambush_bots");
  }
}

function function_17012dff79f2479c() {
  level utility::flag_wait("flag_activate_ambush_gas");
  utility::exploder("libra_ambush_cradle_entry_spray");
  thread namespace_275c1ca75ab16d5::function_f0fb8f47b756762f();
  playsoundatpos((3855, -5148, 1181), "evt_ambush_cradle_gas_start");
  wait 3;
  utility::exploder("libra_ambush_cradle_entry");
  wait 2;
  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("medium", undefined, undefined, undefined, undefined, undefined, 1);
  wait 8;
  utility::stop_exploder("libra_ambush_cradle_entry_spray");
  level utility::flag_wait("start_processing");
  utility::stop_exploder("libra_ambush_cradle_entry");
}

function function_5cc8aaec3b6ecb42() {
  ambush_final_ff_bad_place_volume = getEnt("ambush_final_ff_bad_place_volume", "targetname");

  if(ambush_final_ff_bad_place_volume) {
    var_5cc8aaec3b6ecb42 = createnavbadplacebyent(ambush_final_ff_bad_place_volume, "omega");
  }

  level utility::flag_wait("start_processing");
  destroynavobstacle(var_5cc8aaec3b6ecb42);
}