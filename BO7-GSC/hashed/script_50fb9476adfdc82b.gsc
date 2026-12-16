/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_50fb9476adfdc82b.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\ob\ob_dialogue_util.gsc;
#using scripts\common\utility;

#namespace namespace_a445344683b95f2d;

function function_ad4ff05b329205f() {}

function function_f6bafdf6a70fee60() {
  waitframe();

  if(!isDefined(level.var_112980e7bcbd84a8)) {
    level.var_112980e7bcbd84a8 = spawnStruct();
    level.var_112980e7bcbd84a8.team = "allies";
    level.var_112980e7bcbd84a8.name = "David Mason";
  }

  if(!isDefined(level.var_5364334a8c80a0a)) {
    level.var_5364334a8c80a0a = spawnStruct();
    level.var_5364334a8c80a0a.team = "allies";
    level.var_5364334a8c80a0a.name = "50-50";
  }

  if(!isDefined(level.var_28f41edca2460f1c)) {
    level.var_28f41edca2460f1c = spawnStruct();
    level.var_28f41edca2460f1c.team = "allies";
    level.var_28f41edca2460f1c.name = "Harper";
  }

  if(!isDefined(level.var_ddfcd87f8abde66f)) {
    level.var_ddfcd87f8abde66f = spawnStruct();
    level.var_ddfcd87f8abde66f.team = "axis";
    level.var_ddfcd87f8abde66f.name = "Harper";
  }

  if(!isDefined(level.SAMUELS)) {
    level.SAMUELS = spawnStruct();
    level.SAMUELS.team = "allies";
    level.SAMUELS.name = "Samuels";
  }
}

function function_45eef806df21f9b7() {}

function function_7982e0a1bc72d2ed() {}

function function_1f6c509486d76288() {
  level thread function_ec5e0cb61c90b6be("flag_intro_igc_done", "conv_la_freeway_intro_01");
  level thread function_a9384b4fa795193a("flag_play_civs_fleeing_vo", "flag_spawn_bo2_hover_jet");
  level thread function_27ffcc2318635693("flag_spawn_memory_jump_01", "event_la_freeway_rift_callout");
}

function function_a9384b4fa795193a(var_927fc724a8c320af, var_5ef721c0a6115cda) {
  level utility::flag_wait(var_927fc724a8c320af);
  level thread function_ec5e0cb61c90b6be(undefined, "conv_la_freeway_echos");

  if(level utility::flag(var_5ef721c0a6115cda)) {
    return;
  }

  if(level utility::flag(var_5ef721c0a6115cda)) {
    return;
  }

  if(level utility::flag(var_5ef721c0a6115cda)) {
    return;
  }
}

function function_b2379f5001cd6ba1() {
  function_ec5e0cb61c90b6be(undefined, "conv_la_freeway_sorry");
  level thread function_ec5e0cb61c90b6be("flag_spawn_hill_enemies", "conv_la_freeway_inverted_intro");
  level thread function_27ffcc2318635693("flag_initial_ambush_fallback", "event_combat_callout_01");
  level thread function_ec5e0cb61c90b6be("flag_sandwich_fallback", "conv_la_freeway_encourage");
  level thread function_27ffcc2318635693("flag_player_at_inverted_ambush", "event_combat_callout_02");
  level thread function_27ffcc2318635693("flag_sandwich_flippers", "event_combat_callout_04");
}

function function_93593d5e3c494229() {
  function_27ffcc2318635693(undefined, "event_la_freeway_no_sense");
  level thread function_27ffcc2318635693(undefined, "event_la_freeway_keep_moving");
  level thread function_27ffcc2318635693("flag_mid_freeway_fallback", "event_la_freeway_keep_it_up");
  level thread function_27ffcc2318635693("flag_player_inverted_ambush_mid", "event_combat_callout_07");
  level thread function_27ffcc2318635693("flag_end_canyon_reinforcement_vo", "event_combat_callout_06");
  level thread function_27ffcc2318635693("flag_reinforce_objective_vo", "event_la_freeway_getdrone_mole");
  level thread function_27ffcc2318635693("flag_start_canyon_flippers", "event_combat_callout_08");
  level thread function_3828f1a31c305612();
}

function function_3828f1a31c305612() {
  level thread function_27ffcc2318635693("flag_parkour_top", "event_la_freeway_frogger_intro");
  level thread function_27ffcc2318635693("flag_parkour_start", "event_la_freeway_climbing", "flag_event_la_freeway_climbing_done");
  level thread function_27ffcc2318635693("flag_event_la_freeway_climbing_done", "event_la_freeway_get_topside", "flag_event_la_freeway_get_topside_done");
  level thread function_ec5e0cb61c90b6be("flag_event_la_freeway_get_topside_done", "conv_la_freeway_parkour", "flag_conv_la_freeway_parkour_done");
  level thread function_27ffcc2318635693("flag_parkour_vo_climb", "event_la_freeway_use_to_climb");
  level thread function_803094ed9d48c850();
}

function function_803094ed9d48c850() {
  level thread function_27ffcc2318635693("flag_frogger_la_traffic", "event_la_freeway_typical_traffic");
  level thread function_27ffcc2318635693("flag_frogger_move_quick", "event_la_freeway_gottamovequick", "frogger_move_quick_vo_done");
}

function function_4032f83a9368c150() {
  level thread function_27ffcc2318635693("flag_toDrone_wave3", "event_la_freeway_dawgs", undefined, 3);
  level thread function_27ffcc2318635693("flag_play_drone_crashed_vo", "event_la_freeway_drone_crash", "flag_play_drone_crashed_vo_done");
  level thread function_27ffcc2318635693("flag_crashed_drone_start_hack_obj", "event_la_freeway_hack_callout_00", "flag_crashed_drone_start_hack_obj_done");
  level thread function_27ffcc2318635693("flag_crashed_drone_start_hack_obj_done", "event_la_freeway_guild_drone", "flag_start_drone_nags");
  level thread function_27ffcc2318635693("flag_toDrone_wave3", "event_combat_callout_05");
  level thread function_27ffcc2318635693("flag_toDrone_wave2_vo", "event_la_freeway_more");
  level thread function_27ffcc2318635693("flag_toDrone_wave3_vo", "event_la_freeway_acquire");
  level thread function_27ffcc2318635693("drone_defend_wave_1_vo", "event_la_freeway_tangos", "flag_defend_wave_01_vo_done");
  level thread function_27ffcc2318635693("flag_defend_wave_01_vo_done", "event_la_freeway_hack_progress");
  level thread function_27ffcc2318635693("drone_defend_wave_2_vo", "event_combat_callout_09");
  level thread function_27ffcc2318635693("flag_play_heavy_ai_vo", "event_la_freeway_heavy");
  level thread function_27ffcc2318635693("play_single_titan_dead_vo", "event_la_freeway_single_titan_down", "play_all_clear_vo");
  level thread function_27ffcc2318635693("all_drone_juggers_dead", "event_la_freeway_both_titans_down", "play_all_clear_vo");
  level thread function_27ffcc2318635693("play_all_clear_vo", "event_la_freeway_all_clear_samuels", "flag_all_clear_line_done");
  level thread function_27ffcc2318635693("flag_all_clear_line_done", "event_la_freeway_we_got_them_samuels", "all_clear_vo_done");
}

function function_8357fc97bfb0c022() {}

function function_8d45fc2fb5f863eb() {
  level endon(#"game_ended");
  level function_b17861dc00d97571();
}

function function_b17861dc00d97571() {
  level endon(#"game_ended");
  level.var_112980e7bcbd84a8 thread namespace_a44ea015d13493::function_64e611d5b3db9f2e("Now where the fuck are we?");
  wait 3;
  level.var_5364334a8c80a0a thread namespace_a44ea015d13493::function_64e611d5b3db9f2e("DNI link by the looks of it, some sort of safe mode?");
  wait 3;
  level.var_28f41edca2460f1c thread namespace_a44ea015d13493::function_64e611d5b3db9f2e("More like void mode");
  wait 3;
  level.var_28f41edca2460f1c thread namespace_a44ea015d13493::function_64e611d5b3db9f2e("At least the drone decided to tag along");
  wait 3;
  level.var_5364334a8c80a0a thread namespace_a44ea015d13493::function_64e611d5b3db9f2e("This reminds me so much of Japan, my first failed OP");
  wait 3;
  level.var_28f41edca2460f1c thread namespace_a44ea015d13493::function_64e611d5b3db9f2e("It doesn't have to be like that");
  wait 3;
  level.var_5364334a8c80a0a thread namespace_a44ea015d13493::function_64e611d5b3db9f2e("I can't help it.Mason, I fear so much of this has happened before");
}

function function_10035a419d2bdc90() {}

function function_959cd51445082fb8() {
  level endon(#"game_ended");
  level thread function_27ffcc2318635693(undefined, "event_japan_toolatetostop", undefined, 1);
  level thread function_27ffcc2318635693("flag_japan_intro_1", "event_japan_press_on");
  level thread function_27ffcc2318635693("flag_japan_inside", "event_japan_get_out");
  level thread function_27ffcc2318635693("flag_warehouse_scene_done", "event_japan_intro_listen", "flag_alley_combat_vo");
  level thread function_27ffcc2318635693("flag_alley_combat_vo", "event_combat_callout_03", undefined, 3);
  level thread function_ec5e0cb61c90b6be("flag_japan_puzzle_start", "conv_japan_pre_puzzle_echo");
  level thread function_58a9505163d50a8a();
  level thread function_27ffcc2318635693("flag_japan_echo_assembled", "event_japan_puzzle_done");
}

function function_58a9505163d50a8a() {
  level endon(#"game_ended");
  level utility::flag_wait("flag_japan_echo_1");
  function_ec5e0cb61c90b6be(undefined, "conv_japan_puzzle_pre");

  switch (level.var_2155ebacae0e41bb) {
    case 5900:
      function_27ffcc2318635693(undefined, "event_japan_puzzle_01_01");
      break;
    case 3600:
      function_27ffcc2318635693(undefined, "event_japan_puzzle_02_01");
      break;
    case 7400:
      function_27ffcc2318635693(undefined, "event_japan_puzzle_03_01");
      break;
    case 4200:
      function_27ffcc2318635693(undefined, "event_japan_puzzle_04_01");
      break;
    case 8300:
      function_27ffcc2318635693(undefined, "event_japan_puzzle_05_01");
      break;
    default:
      break;
  }

  if(level utility::flag("flag_japan_echo_assembled")) {
    return;
  }

  function_ec5e0cb61c90b6be(undefined, "conv_japan_puzzle_hunt");
  wait 5;

  if(level utility::flag("flag_japan_echo_assembled")) {
    return;
  }

  function_27ffcc2318635693(undefined, "event_japan_50_jumbled");

  if(level utility::flag("flag_japan_echo_assembled")) {
    return;
  }

  wait 5;

  switch (level.var_2155ebacae0e41bb) {
    case 5900:
      level thread function_f16db5ee89b4371d("flag_japan_echo_assembled", ["event_japan_puzzle_01_02", "event_japan_puzzle_01_03"]);
      break;
    case 3600:
      level thread function_f16db5ee89b4371d("flag_japan_echo_assembled", ["event_japan_puzzle_02_02", "event_japan_puzzle_02_03"]);
      break;
    case 7400:
      level thread function_f16db5ee89b4371d("flag_japan_echo_assembled", ["event_japan_puzzle_03_02", "event_japan_puzzle_03_03"]);
      break;
    case 4200:
      level thread function_f16db5ee89b4371d("flag_japan_echo_assembled", ["event_japan_puzzle_04_02", "event_japan_puzzle_04_03"]);
      break;
    case 8300:
      level thread function_f16db5ee89b4371d("flag_japan_echo_assembled", ["event_japan_puzzle_05_02", "event_japan_puzzle_05_03"]);
      break;
    default:
      break;
  }
}

function function_dacd191256516a47() {
  level endon(#"game_ended");

  if(level.players.size > 2) {
    level thread function_27ffcc2318635693("flag_garden_enemies_spawned_4", "event_japan_juggerbot_2");
  } else {
    level thread function_27ffcc2318635693("flag_garden_enemies_spawned_4", "event_japan_juggerbot_1");
  }

  level thread function_6ffb31246f8ada37();
  level thread function_6927b9661688a30d();
}

function function_6ffb31246f8ada37() {
  level function_ec5e0cb61c90b6be("flag_garden_combat_start", "conv_japan_post_puzzle");
  struct = utility::getStruct("struct_obj_waypoint_japan_fight", "targetname");
  playsoundatpos(struct.origin, "dx_wc_irgo_vroj_five_ohgod");
  wait 1;
  level thread function_ec5e0cb61c90b6be(undefined, "conv_japan_post_puzzle_end", "flag_start_garden_countdown");
}

function function_6927b9661688a30d() {
  level utility::flag_wait("flag_japan_tanks_defeated");

  if(level utility::flag("flag_virgo_japan_fight_done")) {
    return;
  }

  function_ec5e0cb61c90b6be(undefined, "conv_japan_resolution_01");

  if(level utility::flag("flag_virgo_japan_fight_done")) {
    return;
  }

  function_ec5e0cb61c90b6be(undefined, "conv_japan_resolution_02");
}

function function_d9b71014391c5c18() {
  level utility::flag_wait("flag_japan_at_safehouse");
}

function function_f0c4f54dd26d41df() {}

function function_3e53993386fff9d8() {
  level endon(#"game_ended");
  level function_e1c55832380a22f4();
}

function function_e1c55832380a22f4() {
  level endon(#"game_ended");
  level.var_112980e7bcbd84a8 thread namespace_a44ea015d13493::function_64e611d5b3db9f2e("See, Fifty, we made it back here");
  wait 3;
  level.var_5364334a8c80a0a thread namespace_a44ea015d13493::function_64e611d5b3db9f2e("Ah, yes, void sweet void");
  wait 3;
  level.var_5364334a8c80a0a thread namespace_a44ea015d13493::function_64e611d5b3db9f2e("Um, what is that?");
  wait 3;
  level.var_28f41edca2460f1c thread namespace_a44ea015d13493::function_64e611d5b3db9f2e("USS Obama console?What is it doing here?");
  wait 3;
  level.var_ddfcd87f8abde66f thread namespace_a44ea015d13493::function_64e611d5b3db9f2e("Don't touch it!");
}

function function_379937598201b27a() {}

function function_62378c0819bf51db() {
  level endon(#"game_ended");
  level thread function_ec5e0cb61c90b6be("flag_start_boss_fight", "conv_carrier_stage_01");
  level thread function_ec5e0cb61c90b6be("flag_start_boss_fight_2", "conv_carrier_stage_02", undefined, 6);
  level thread function_ec5e0cb61c90b6be("flag_start_boss_fight_3", "conv_carrier_stage_03", undefined, 6);
  level thread function_27ffcc2318635693("flag_spawn_encounter_1", "event_carrier_harper_down_1");
  level thread function_27ffcc2318635693("flag_spawn_encounter_2", "event_carrier_harper_down_2");
  level thread function_27ffcc2318635693("flag_spawn_encounter_1", "event_carrier_enemy_callout_01", undefined, 6);
  level thread function_27ffcc2318635693("flag_spawn_encounter_2", "event_carrier_enemy_callout_02", undefined, 6);
  level thread function_27ffcc2318635693("flag_start_harper_gas_ring", "event_carrier_gas_callout_01");
}

function function_ae0ea9b1fbab45d2() {
  if(!isDefined(level.var_72ae08645ad0c1ef)) {
    function_ae2b55bb25396004();
  }

  if(!isDefined(level.var_71784a99e9a7418a)) {
    level.var_71784a99e9a7418a = 0;
  } else {
    level.var_71784a99e9a7418a++;
  }

  var_6303841d1b7930bc = level.var_71784a99e9a7418a % level.var_72ae08645ad0c1ef.size;
  level thread function_27ffcc2318635693(undefined, level.var_72ae08645ad0c1ef[var_6303841d1b7930bc]);
}

function function_e0b9e67ee5cf3eb6() {
  if(!isDefined(level.var_f243716fcccb2c10)) {
    function_ae2b55bb25396004();
  }

  if(!isDefined(level.var_3f2b216a0ce64a4b)) {
    level.var_3f2b216a0ce64a4b = 0;
  } else {
    level.var_3f2b216a0ce64a4b++;
  }

  var_6303841d1b7930bc = level.var_3f2b216a0ce64a4b % level.var_f243716fcccb2c10.size;
  level thread function_27ffcc2318635693(undefined, level.var_f243716fcccb2c10[var_6303841d1b7930bc]);
}

function function_41c202a0e44c503() {
  if(!isDefined(level.var_d0526a5e71178daf)) {
    function_ae2b55bb25396004();
  }

  if(!isDefined(level.var_45fc783c16f9ab4a)) {
    level.var_45fc783c16f9ab4a = 0;
  } else {
    level.var_45fc783c16f9ab4a++;
  }

  var_6303841d1b7930bc = level.var_45fc783c16f9ab4a % level.var_d0526a5e71178daf.size;
  level thread function_27ffcc2318635693(undefined, level.var_d0526a5e71178daf[var_6303841d1b7930bc]);
}

function function_24bf2574be98a7dc() {
  if(!isDefined(level.var_30ee23a30b46c2ee)) {
    function_ae2b55bb25396004();
  }

  if(!isDefined(level.var_3e382dbe83093969)) {
    level.var_3e382dbe83093969 = 0;
  } else {
    level.var_3e382dbe83093969++;
  }

  var_6303841d1b7930bc = level.var_3e382dbe83093969 % level.var_30ee23a30b46c2ee.size;
  level thread function_27ffcc2318635693(undefined, level.var_30ee23a30b46c2ee[var_6303841d1b7930bc]);
}

function function_8fc7604fee5f9b45(count) {
  if(!isDefined(level.var_8fc7604fee5f9b45)) {
    function_ae2b55bb25396004();
  }

  index = count % level.var_8fc7604fee5f9b45.size;
  level thread function_27ffcc2318635693(undefined, level.var_8fc7604fee5f9b45[index]);
}

function function_ae2b55bb25396004() {
  level.var_d0526a5e71178daf = [];
  level.var_d0526a5e71178daf[level.var_d0526a5e71178daf.size] = "event_carrier_yell_callout_01";
  level.var_d0526a5e71178daf[level.var_d0526a5e71178daf.size] = "event_carrier_yell_callout_02";
  level.var_d0526a5e71178daf[level.var_d0526a5e71178daf.size] = "event_carrier_yell_callout_03";
  level.var_d0526a5e71178daf[level.var_d0526a5e71178daf.size] = "event_carrier_yell_callout_04";
  level.var_d0526a5e71178daf[level.var_d0526a5e71178daf.size] = "event_carrier_yell_callout_05";
  level.var_d0526a5e71178daf[level.var_d0526a5e71178daf.size] = "event_carrier_yell_callout_06";
  level.var_72ae08645ad0c1ef = [];
  level.var_72ae08645ad0c1ef[level.var_72ae08645ad0c1ef.size] = "event_carrier_killstreak_callout_01";
  level.var_72ae08645ad0c1ef[level.var_72ae08645ad0c1ef.size] = "event_carrier_killstreak_callout_02";
  level.var_72ae08645ad0c1ef[level.var_72ae08645ad0c1ef.size] = "event_carrier_killstreak_callout_03";
  level.var_72ae08645ad0c1ef[level.var_72ae08645ad0c1ef.size] = "event_carrier_killstreak_callout_04";
  level.var_72ae08645ad0c1ef[level.var_72ae08645ad0c1ef.size] = "event_carrier_killstreak_callout_05";
  level.var_72ae08645ad0c1ef[level.var_72ae08645ad0c1ef.size] = "event_carrier_killstreak_callout_06";
  level.var_30ee23a30b46c2ee = [];
  level.var_30ee23a30b46c2ee[level.var_30ee23a30b46c2ee.size] = "event_carrier_slam_callout_01";
  level.var_30ee23a30b46c2ee[level.var_30ee23a30b46c2ee.size] = "event_carrier_slam_callout_02";
  level.var_30ee23a30b46c2ee[level.var_30ee23a30b46c2ee.size] = "event_carrier_slam_callout_03";
  level.var_30ee23a30b46c2ee[level.var_30ee23a30b46c2ee.size] = "event_carrier_slam_callout_04";
  level.var_30ee23a30b46c2ee[level.var_30ee23a30b46c2ee.size] = "event_carrier_slam_callout_05";
  level.var_30ee23a30b46c2ee[level.var_30ee23a30b46c2ee.size] = "event_carrier_slam_callout_06";
  level.var_f243716fcccb2c10 = [];
  level.var_f243716fcccb2c10[level.var_f243716fcccb2c10.size] = "event_carrier_gas_callout_01";
  level.var_f243716fcccb2c10[level.var_f243716fcccb2c10.size] = "event_carrier_gas_callout_02";
  level.var_f243716fcccb2c10[level.var_f243716fcccb2c10.size] = "event_carrier_gas_callout_03";
  level.var_f243716fcccb2c10[level.var_f243716fcccb2c10.size] = "event_carrier_gas_callout_04";
  level.var_f243716fcccb2c10[level.var_f243716fcccb2c10.size] = "event_carrier_gas_callout_05";
}

function function_fbd3cba5676d4a00(delay, alias) {
  level endon(#"game_ended");
  level endon(#"hash_4c3ae759ed22e567");

  if(isDefined(delay)) {
    wait delay;
  }

  if(isarray(alias)) {
    alias = utility::array_random(alias);
  }

  level thread function_27ffcc2318635693(undefined, alias);
}

function function_967331a8ba62048f(delay) {
  if(isDefined(delay)) {
    wait delay;
  }

  level thread function_27ffcc2318635693(undefined, "event_la_freeway_br_circle_2");
}

function function_967330a8ba62025c(delay) {
  if(isDefined(delay)) {
    wait delay;
  }

  level thread function_27ffcc2318635693(undefined, "event_la_freeway_br_circle_3");
}

function function_27ffcc2318635693(flag_name, alias, var_567f01a05a5aabc5, delay) {
  level endon(#"game_ended");

  if(isDefined(flag_name)) {
    level utility::flag_wait(flag_name);
  }

  if(isarray(alias)) {
    alias = utility::array_random(alias);
  }

  if(isDefined(delay)) {
    wait delay;
  }

  if(isDefined(alias)) {
    overlord::function_be2d6dc71f97faa6(alias);
  }

  if(isDefined(var_567f01a05a5aabc5)) {
    level utility::flag_set(var_567f01a05a5aabc5);
  }
}

function function_ec5e0cb61c90b6be(flag_name, alias, var_567f01a05a5aabc5, delay) {
  level endon(#"game_ended");

  if(isDefined(flag_name)) {
    level utility::flag_wait(flag_name);
  }

  if(isDefined(delay)) {
    wait delay;
  }

  if(isDefined(alias)) {
    overlord::playconversation(alias);
  }

  if(isDefined(var_567f01a05a5aabc5)) {
    level utility::flag_set(var_567f01a05a5aabc5);
  }
}

function function_f16db5ee89b4371d(var_fb271790770b79a9, var_60145a13ac4a9b00, var_9ac2a9920107bedc = 30, var_301dec880c0f9e02 = 20) {
  level endon(#"game_ended");

  if(level utility::flag("flag_japan_echo_assembled")) {
    return;
  }

  function_27ffcc2318635693(undefined, var_60145a13ac4a9b00[0]);

  if(level utility::flag("flag_japan_echo_assembled")) {
    return;
  }

  function_27ffcc2318635693(undefined, var_60145a13ac4a9b00[1]);

  if(level utility::flag("flag_japan_echo_assembled")) {
    return;
  }

  i = 0;

  while(!level utility::flag(var_fb271790770b79a9)) {
    wait randomfloatrange(var_301dec880c0f9e02 + i, var_9ac2a9920107bedc + i);

    if(!level utility::flag(var_fb271790770b79a9)) {
      function_27ffcc2318635693(undefined, var_60145a13ac4a9b00[i % var_60145a13ac4a9b00.size]);
      i += 1;
    }
  }
}

function function_3b5c92445b52357e() {
  overlord::function_e155a19c69aed191(level.players);
}