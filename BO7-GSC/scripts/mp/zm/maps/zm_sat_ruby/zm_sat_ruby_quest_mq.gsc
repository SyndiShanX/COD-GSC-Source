/*******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_quest_mq.gsc
*******************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\overlord.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\player_banter.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\systems\zm_interaction.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_telescope.gsc;
#using scripts\mp\zm\systems\zm_fasttravel.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_galileo.gsc;
#using scripts\mp\zm\systems\zm_fasttravel_core.gsc;
#using scripts\mp\interaction.gsc;
#using script_2bf5529af94c9a0;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby.gsc;
#using scripts\mp\zm\systems\zm_keypad.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using script_515fd7416398bedb;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\common\field_upgrades\field_upgrades_aether_shroud.gsc;
#using scripts\mp\anim_scene.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_boss_fight.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\common\ai\aitypes\zombie_galileo\zombie_galileo;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\hud_util;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\gametypes\common;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\playerlogic;
#using scripts\mp\weapons;

#namespace namespace_43a44122837a58c7;

function private autoexec __init__system__() {
  system::register(#"ruby_mq", #"zm_quest", &function_7cf8dacb278a2665, &function_b6be002ded91274c);
}

function private function_7cf8dacb278a2665() {
  level utility::flag_wait("zm_quest_initialized");
  level.ruby_mq = zm_quest::get_quest(#"ruby_mq");
  level thread function_edfb277847aaeb25();
  level thread function_df184ba7ba3683c();
  level thread function_3494f420f302cd10();
  level thread function_37b1be0dcede9301();
  level thread function_228aa73041447bd4();

  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0)) {
    return;
  }

  zm_quest::register_quest_step(#"ruby_mq", #"hash_23376b7af434326e", &setup_step_1, &function_61e5b348e99af311);
  zm_quest::register_quest_step(#"ruby_mq", #"hash_8ec59469a0e07d14", &setup_step_2, &function_61e5b048e99aec78);
  zm_quest::register_quest_step(#"ruby_mq", #"find_bonesaw", &setup_step_3, &function_61e5b148e99aeeab);
  zm_quest::register_quest_step(#"ruby_mq", #"extract_brain", &function_7edad63abae50975, &function_61e5b648e99af9aa);
  zm_quest::register_quest_step(#"ruby_mq", #"reanimate_brain", &function_7edad53abae50742, &function_61e5b748e99afbdd);
  zm_quest::register_quest_step(#"ruby_mq", #"hash_35b90be15aed204e", &function_7edad43abae5050f, &function_61e5b448e99af544);
  zm_quest::register_quest_step(#"ruby_mq", #"hash_ef72ef5bed29052b", &function_7edad33abae502dc, &function_61e5b548e99af777);
  zm_quest::register_quest_step(#"ruby_mq", #"hash_746419595d7efc54", &function_7edada3abae51241, &function_61e5aa48e99adf46);
  zm_quest::register_quest_step(#"ruby_mq", #"orrery_puzzle", &function_7edad93abae5100e, &function_61e5ab48e99ae179);
  zm_quest::register_quest_step(#"ruby_mq", #"orrery_defend", &function_e0386a29059b33f2, &function_e71c6a59bfc4b193);
  zm_quest::register_quest_step(#"ruby_mq", #"hash_41487e30c43486f1", &function_e0386b29059b3625, &function_e71c6959bfc4af60);
  zm_quest::register_quest_step(#"ruby_mq", #"hash_c5288a7bdc3b7e15", &function_e0386829059b2f8c, &function_e71c6c59bfc4b5f9);
  zm_quest::register_quest_step(#"ruby_mq", #"hash_2ed297979aec57f8", &function_e0386929059b31bf, &function_e71c6b59bfc4b3c6);
  zm_quest::register_quest_step(#"ruby_mq", #"boss_fight", &function_e0386629059b2b26, &function_e71c6e59bfc4ba5f);
}

function private function_b6be002ded91274c() {
  level utility::flag_wait("zm_sat_ruby_quest_mq_cs_completed");

  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0)) {
    return;
  }

  level._effect["ruby_mq_voss_portal"] = loadfxasset("vfx_sat_ruby_portal_teleport_player");
  level._effect["ruby_mq_cryo_idle_cushion"] = loadfxasset("vfx_sat_ruby_cyro_chamber_cushion_idle");
  level._effect["ruby_mq_cryo_alarm"] = loadfxasset("vfx_sat_ruby_alarms");
  level._effect["ruby_mq_defense_impact"] = loadfxasset("vfx_t10_levels_zm_quartz_machine_amp_impact_spark");
  level._effect["zombie_impact"] = loadfxasset("vfx_t10_levels_zm_quartz_machine_amp_impact");
  level._effect["zombie_impact_blood"] = loadfxasset("vfx_t10_levels_zm_quartz_machine_amp_impact_blood");
  level._effect["trap_electric_player"] = loadfxasset("vfx_jup_ob_gameplay_zm_screen_elec_shock_bot");
  level val::group_register("RUBY_MQ_PATH_TO_PORTAL", ["usability", "weapon_switch", "supers", "gesture", "killstreaks", "offhand_weapons", "offhand_primary_weapons", "offhand_secondary_weapons", "allow_movement", "allow_jump", "crouch", "prone", "damage", "fire", "show_hud", "melee"]);
  function_186493ff4d104600();
  level thread function_926c496c26c16590();
  level utility::flag_wait("zm_init_done");
  zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("begin_round_logic");
  level callback::add("quest_item_used", &function_a1d5954d9e5b5897);
  level thread function_a2659010f07f1350();
  level utility::flag_wait("ruby_papq_complete");
  level thread zm_quest::start_quest(#"ruby_mq");
  level thread function_e1e847e37480c26b();

  level thread function_7eca719af35fe798();
  level thread function_ccd91fbec1ac9f7b();

  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_925f09e985c09d73", &function_46bf415b00c9ab42);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_bfab04860b91bcdb", &function_724fc089fa08dcb5);
}

function function_926c496c26c16590() {
  utility::flag_wait("scriptables_ready");
  level thread function_765684a8aa075fd3();
  level thread function_95b3dcc781d26eea();
  level thread function_e10e743e0b592a72();
  level thread function_bed036e333891c3d();
  level thread function_6855a6c2563b91bb();
  level thread function_c86be96257788044();
  level thread function_b49a740d914713bf();
  level thread function_f7e73055f9c00ad();
  level thread spawn_portal();
  level thread function_5d1a6be1bc01f78e();
  level thread function_316a13b47ea4eb9f();
  level thread function_b338595b35061a4a();
  level thread function_7ef4b87ff4e2fc4c();
  level thread function_a95f98e6e4f3541a();
  level thread function_49a1dfc2b068c429();
  level thread function_2047d26f7cbc6f8c();
  level thread function_48516040df55382a();
  level thread function_1d5c60addc0d67c6();
  level thread function_fc097748e2aee289();
  level thread function_27f5a5e1c5f3c46b();
  level.ruby_mq.var_79392d363e812265 = 0;
}

function private function_e1e847e37480c26b() {
  level utility::flag_wait_all("wwq_oscar_gone", "ruby_wwq_complete");
  waitframe();

  if(!utility::flag("ruby_mq_key_picked")) {
    thread zm_quest::update_guidance(undefined, #"hash_7364a14bf3558dcf", #"oscar_return");
  }
}

function function_4ef47d3c5c627fb6() {
  if(!utility::flag("ruby_wwq_complete") || utility::flag("ruby_boss_fight_complete") || !zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  if(!utility::flag("mq_directed_platform_clue_heard")) {
    thread zm_quest::update_guidance([[level.ruby_mq.galileo, 110]], #"hash_7364a14bf3558dcf", #"eavesdrop");
  } else if(!utility::flag("ruby_mq_platform_moved")) {
    thread zm_quest::update_guidance([[level.ruby_mq.var_2e41366b0a208cd4]], #"hash_7364a14bf3558dcf", #"oscar_code");
  } else if(!utility::flag("ruby_mq_key_picked")) {
    thread zm_quest::update_guidance([[level.ruby_mq.var_4ac3037bff9477de]], #"hash_7364a14bf3558dcf", #"key");
  } else if(!utility::flag("ruby_mq_freezer_opened")) {
    thread zm_quest::update_guidance([[level.ruby_mq.var_fd56d0abd2fa142b]], #"hash_7364a14bf3558dcf", #"cryo");
  } else if(!utility::flag("ruby_mq_saw_picked")) {
    thread zm_quest::update_guidance([[level.ruby_mq.var_43b148aed42d8de5.origin + (7, 0, 0)]], #"hash_7364a14bf3558dcf", #"saw");
  } else if(!utility::flag("ruby_mq_brain_picked")) {
    thread zm_quest::update_guidance([[level.ruby_mq.var_42e47e06dd0d14e3]], #"hash_7364a14bf3558dcf", #"hash_d7915ddc92c60e30");
  } else if(!utility::flag("ruby_mq_brain_machine")) {
    thread zm_quest::update_guidance([[level.ruby_mq.var_3f0220d6402db113]], #"hash_7364a14bf3558dcf", #"brain_carry");
  } else if(utility::flag("ruby_mq_machine_cooldown")) {
    thread zm_quest::update_guidance(undefined, #"hash_7364a14bf3558dcf", #"cooldown_perf");
  } else if(!utility::flag("ruby_mq_s2_defend_success")) {
    thread zm_quest::update_guidance([[level.ruby_mq.var_3f0220d6402db113]], #"hash_7364a14bf3558dcf", #"perf_activate");
  } else if(!utility::flag("ruby_mq_perfusion_orrey_placed") && !utility::flag("ruby_mq_s3_portal_initiated")) {
    thread zm_quest::update_guidance([[level.ruby_mq.var_3f0220d6402db113], [level.ruby_mq.var_54f3c94c69fc1696]], #"hash_7364a14bf3558dcf", #"perf_carry");
  } else if(!utility::flag("ruby_mq_s3_portal_initiated")) {
    thread zm_quest::update_guidance([[level.ruby_mq.var_54f3c94c69fc1696]], #"hash_7364a14bf3558dcf", #"perf_connect");
  } else if(utility::flag("ruby_mq_bookpuzzle_cooldown")) {
    thread zm_quest::update_guidance(undefined, #"hash_7364a14bf3558dcf", #"hash_e6c3b7a7290d271c");
  } else if(!utility::flag("ruby_mq_directed_green_bust_active")) {
    thread zm_quest::update_guidance([[utility::getStruct("step3_statue_puzzle_marker", "targetname")], [level.ruby_mq.var_41b3fabaac6f2d46, 30]], #"hash_7364a14bf3558dcf", #"bust_green");
  } else if(!utility::flag("ruby_mq_directed_red_bust_active")) {
    thread zm_quest::update_guidance([[utility::getStruct("step3_statue_puzzle_marker", "targetname")], [level.ruby_mq.var_5f3072b81b818132, 30]], #"hash_7364a14bf3558dcf", #"bust_red");
  } else if(!utility::flag("ruby_mq_directed_blue_bust_active")) {
    thread zm_quest::update_guidance([[utility::getStruct("step3_statue_puzzle_marker", "targetname")], [level.ruby_mq.var_7ada84406efe743b, 30]], #"hash_7364a14bf3558dcf", #"bust_blue");
  } else if(!utility::flag("ruby_mq_book_puzzle_complete")) {
    thread zm_quest::update_guidance([[utility::getStruct("step3_planet", "targetname")]], #"hash_7364a14bf3558dcf", #"neptune_get");
  } else if(!utility::flag("ruby_mq_neptune_orrey_placed")) {
    thread zm_quest::update_guidance([[utility::getStruct("step3_orrey_neptune_orrery", "targetname"), 0]], #"hash_7364a14bf3558dcf", #"neptune_place");
  } else if(!utility::flag("ruby_mq_orrey_all_planets_set")) {
    var_f671fa00bf786ab = utility::getStructArray("step3_orrey_clue_paper", "targetname");
    thread zm_quest::update_guidance([[var_f671fa00bf786ab[0]], [var_f671fa00bf786ab[1]], [var_f671fa00bf786ab[2]], [utility::getStruct("step3_portal_dmg_point", "targetname"), 0, 400]], #"hash_7364a14bf3558dcf", #"align");
  } else if(!utility::flag("ruby_mq_s3_mars_coord_entered")) {
    thread zm_quest::update_guidance([[level.ruby_mq.var_82ac132c49b70d19, 70], [utility::getStruct("telescope_interact", "targetname")]], #"hash_7364a14bf3558dcf", #"coords");
  } else if(utility::flag("ruby_mq_orrey_defend_cooldown")) {
    thread zm_quest::update_guidance(undefined, #"hash_7364a14bf3558dcf", #"cooldown_portal");
  } else if(!utility::flag("ruby_mq_s3_orrery_defend_success")) {
    thread zm_quest::update_guidance([[level.ruby_mq.var_54f3c94c69fc1696]], #"hash_7364a14bf3558dcf", #"portal");
  } else if(!utility::flag("ruby_mq_voss_mars_start_picked") && !utility::flag("ruby_mq_perfusion_placed_mars") && !utility::flag("ruby_mq_power_generator_initiated")) {
    thread zm_quest::update_guidance([[level.ruby_mq.var_b7a2a512051b1684.origin + (10, -5, 0)]], #"hash_7364a14bf3558dcf", #"thurston_get");
  } else if(!utility::flag("ruby_mq_power_generator_initiated") && !utility::flag("ruby_mq_perfusion_placed_mars")) {
    thread zm_quest::update_guidance([[level.ruby_mq.var_3150bc6e12cf8a52]], #"hash_7364a14bf3558dcf", #"aegis");
  } else if(utility::flag("ruby_mq_alien_cooldown")) {
    thread zm_quest::update_guidance(undefined, #"hash_7364a14bf3558dcf", #"cooldown_mars");
  } else if(!utility::flag("ruby_mq_power_generator_initiated")) {
    thread zm_quest::update_guidance([[level.ruby_mq.var_3150bc6e12cf8a52]], #"hash_7364a14bf3558dcf", #"hash_9830611b886af409", 1);
  } else if(!utility::flag("ruby_mq_perfusion_placed_mars") && utility::flag("ruby_mq_bells_reset") && !utility::flag("ruby_mq_alien_spawned")) {
    thread zm_quest::update_guidance([[level.ruby_mq.var_3150bc6e12cf8a52]], #"hash_7364a14bf3558dcf", #"aegis_final", 1);
  } else if(!utility::flag("ruby_mq_alien_arena_center_first")) {
    for(i = 0; i < level.ruby_mq.var_b4cb2bcb2f245420.size; i++) {
      if(level.ruby_mq.var_b4cb2bcb2f245420[i].var_9afd5f7d9ef8a788 == 0) {
        var_7c9a3c21d4f97eb9 = i;
        break;
      }
    }

    thread zm_quest::update_guidance([[level.ruby_mq.var_b4cb2bcb2f245420[var_7c9a3c21d4f97eb9], 200]], #"hash_7364a14bf3558dcf", #"lure");
  } else if(!utility::flag("ruby_mq_alien_artifact_picked")) {
    thread zm_quest::update_guidance([[level.ruby_mq.var_6e70958170ad902f]], #"hash_7364a14bf3558dcf", #"eye_get");
  } else if(!utility::flag("ruby_mq_artifact_mars_placed")) {
    thread zm_quest::update_guidance([[utility::getStruct("step4_alien_mars_interact", "targetname")]], #"hash_7364a14bf3558dcf", #"eye_install", 1);
  } else if(!utility::flag("ruby_mq_all_5_melody_pillars_on")) {
    thread zm_quest::update_guidance([[utility::getStruct("step4_squadron_revolve_1", "targetname"), 60], [utility::getStruct("step4_squadron_revolve_2", "targetname"), 60], [utility::getStruct("step4_squadron_revolve_3", "targetname"), 60], [utility::getStruct("step4_squadron_revolve_4", "targetname"), 60], [utility::getStruct("step4_squadron_revolve_5", "targetname"), 60]], #"hash_7364a14bf3558dcf", #"columns_shoot");
  } else if(!utility::flag("ruby_mq_melody_obtained")) {
    level.var_18cae6c63b0f0662 = 0;

    if(!level callback::exists("pristmatic_activated", &function_7310c25b5eb26f2e)) {
      level callback::add("pristmatic_activated", &function_7310c25b5eb26f2e);
    }

    thread zm_quest::update_guidance([[level.var_856336239246832c, 30]], #"hash_7364a14bf3558dcf", #"hash_3c5211fe15952b9c");
  } else if(utility::flag("ruby_mq_melody_cooldown")) {
    thread zm_quest::update_guidance(undefined, #"hash_7364a14bf3558dcf", #"cooldown_mars");
  } else if(!utility::flag("ruby_mq_s4_code_1") && !utility::flag("ruby_mq_complete")) {
    thread zm_quest::update_guidance([[utility::getStruct("step4_pillar_" + level.ruby_mq.var_16120e7bf8d769e9[0], "targetname"), 90]], #"hash_7364a14bf3558dcf", #"columns_activate");
  } else if(!utility::flag("ruby_mq_s4_code_2") && !utility::flag("ruby_mq_complete")) {
    thread zm_quest::update_guidance([[utility::getStruct("step4_pillar_" + level.ruby_mq.var_16120e7bf8d769e9[1], "targetname"), 90]], #"hash_7364a14bf3558dcf", #"columns_activate");
  } else if(!utility::flag("ruby_mq_s4_code_3") && !utility::flag("ruby_mq_complete")) {
    thread zm_quest::update_guidance([[utility::getStruct("step4_pillar_" + level.ruby_mq.var_16120e7bf8d769e9[2], "targetname"), 90]], #"hash_7364a14bf3558dcf", #"columns_activate");
  } else if(!utility::flag("ruby_mq_s4_code_4") && !utility::flag("ruby_mq_complete")) {
    thread zm_quest::update_guidance([[utility::getStruct("step4_pillar_" + level.ruby_mq.var_16120e7bf8d769e9[3], "targetname"), 90]], #"hash_7364a14bf3558dcf", #"columns_activate");
  } else if(!utility::flag("ruby_mq_s4_code_5") && !utility::flag("ruby_mq_complete")) {
    thread zm_quest::update_guidance([[utility::getStruct("step4_pillar_" + level.ruby_mq.var_16120e7bf8d769e9[4], "targetname"), 90]], #"hash_7364a14bf3558dcf", #"columns_activate");
  } else {
    thread zm_quest::update_guidance([[level.ruby_mq.var_3150bc6e12cf8a52]], #"hash_7364a14bf3558dcf", #"aegis_final", 1);
  }

  foreach(player in level.players) {
    zm_sat_ruby::function_1b3de6ab79deb1b7(player);
  }
}

function private function_369d7d279c382380() {}

function setup_step_1(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    return;
  }

  level thread function_93466d327616a655();
  level thread function_58e79d1fab3e5d99();
  level utility::flag_wait("ruby_mq_key_picked");
}

function function_61e5b348e99af311(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_wait("ruby_wwq_complete");
    zm_quest::function_b57dfe9625966b0b(#"hash_cb4790170e1aa821", 0, #"key", 1);
    level utility::flag_set("ruby_mq_key_picked");
    level utility::flag_set("ruby_mq_platform_moved");
    level utility::flag_set("ruby_mq_platform_value_set");
    level utility::flag_set("mq_directed_platform_clue_heard");
    level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_1", "num_1");
    level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_2", "num_1");
    level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_3", "num_5");
    level thread function_2053966bb309008c();

    if(isDefined(level.ruby_mq.var_2e41366b0a208cd4)) {
      level.ruby_mq.var_2e41366b0a208cd4 delete();
    }

    if(isDefined(level.ruby_mq.var_2e41366b0a208cd4)) {
      level.ruby_mq.var_2e41366b0a208cd4 delete();
    }
  }
}

function function_2053966bb309008c() {
  level endon(#"game_ended");
  wait 4;
  var_a6e5905583be59d = getEnt("step1_lifting_platform", #targetname);
  var_a6e5905583be59d setscriptablepartstate("audio", "platform_sound");
  var_9a9b4db57cc54afc = utility::getStruct("step1_cultist", "targetname");
  corpse = spawn("script_model", var_9a9b4db57cc54afc.origin);
  corpse.angles = var_9a9b4db57cc54afc.angles;
  corpse setModel("c_sat_zmb_zombie_male_robed_corpse_2");
  corpse linkTo(var_a6e5905583be59d, "j_platform");
  waitframe();
  var_a6e5905583be59d setscriptablepartstate("anim", "move");
  var_a6e5905583be59d setscriptablepartstate("vfx_spark", "on_spark");
  var_a6e5905583be59d setscriptablepartstate("vfx_dust", "on_dust");
  var_f30461788a646c18 = getEnt("step1_platform_floor", #targetname);
  var_f30461788a646c18 show();
  var_f30461788a646c18 disconnectPaths();
  var_f30461788a646c18 solid();
  var_5ea327fe7def231f = 4;
  var_4f8415de8a0aa650 = -10;
  level thread function_f689386ad72e05f9(var_5ea327fe7def231f, var_4f8415de8a0aa650, var_f30461788a646c18);
}

function private function_765684a8aa075fd3() {
  level utility::flag_wait("ruby_papq_complete");
  var_4ddd6ff19e99c598 = utility::getStruct("step1_perismatic", "targetname");
  var_a0f5eec3e0cd41f1 = interaction::register_interact(var_4ddd6ff19e99c598.origin, 70, &function_6e9beef2a326956f);
  var_a0f5eec3e0cd41f1 sethintonobstruction("show");
  var_a0f5eec3e0cd41f1 interaction::function_316e9b54139e4683(&function_e2baec18ddddc67);
  level.ruby_mq.var_c3c27fb4496f171 = 0;
  var_16120e7bf8d769e9 = [1, 2, 3, 4, 5];
  level.ruby_mq.var_16120e7bf8d769e9 = arrayrandomize(var_16120e7bf8d769e9);
  level.ruby_mq.var_fe854866e33fb015 = randomintrange(1, 6);
}

function private function_6e9beef2a326956f(player) {
  if(!level.ruby_mq.var_c3c27fb4496f171) {
    level callback::callback("pristmatic_activated");
    var_4ddd6ff19e99c598 = utility::getStruct("step1_perismatic", "targetname");
    level.ruby_mq.var_c3c27fb4496f171 = 1;
    level.var_856336239246832c setscriptablepartstate("anim", "play");
    basestring = "evt_mq_organ_note_0";

    foreach(num in level.ruby_mq.var_16120e7bf8d769e9) {
      newstring = basestring + num;
      playsoundatpos(var_4ddd6ff19e99c598.origin, newstring);

      if(num != level.ruby_mq.var_fe854866e33fb015) {
        var_2b367e3cf5618392 = function_983308f0dc753564(num);
        level.var_856336239246832c setscriptablepartstate("symbols", var_2b367e3cf5618392);
      } else {
        level.var_856336239246832c setscriptablepartstate("symbols", "idle");
      }

      wait 2;
    }

    level.var_856336239246832c setscriptablepartstate("anim", "off");
    level.var_856336239246832c setscriptablepartstate("symbols", "idle");
    level.ruby_mq.var_c3c27fb4496f171 = 0;
  }
}

function private function_e2baec18ddddc67(interact, player) {
  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/play", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_7310c25b5eb26f2e(params) {
  level utility::flag_set("ruby_mq_melody_obtained");

  if(level callback::exists("pristmatic_activated", &function_7310c25b5eb26f2e)) {
    level callback::remove("pristmatic_activated", &function_7310c25b5eb26f2e);
  }

  level.var_18cae6c63b0f0662 = 1;
  function_4ef47d3c5c627fb6();
}

function private function_983308f0dc753564(num) {
  switch (num) {
    case 1:
      return "num_1";
    case 2:
      return "num_2";
    case 3:
      return "num_3";
    case 4:
      return "num_4";
    case 5:
      return "num_5";
  }
}

function private function_95b3dcc781d26eea() {
  utility::flag_wait("scriptables_ready");
  var_25bedf55ab1eb0e9 = utility::getStruct("step1_nixie_tube", "targetname");
  level.ruby_mq.var_dfb9dbe8c8a67a1b = spawnscriptable(%"sat_zm_ruby_mq_nixie_tube", var_25bedf55ab1eb0e9.origin, var_25bedf55ab1eb0e9.angles);
  level.ruby_mq.var_dfb9dbe8c8a67a1b utility::function_7c10ea82c1e305b8("nixie_fx", "off");
  level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_1", "off");
  level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_2", "off");
  level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_3", "off");
}

function private function_58e79d1fab3e5d99() {
  var_52a46ab10c5fde2b = utility::getStruct("step1_dial_1", "targetname");
  level.mdl_dial = utility::spawn_model(%"sat_zm_nixie_tube_scaledisc", var_52a46ab10c5fde2b.origin, var_52a46ab10c5fde2b.angles);
  level.ruby_mq.var_2e41366b0a208cd4 = interaction::register_interact(level.mdl_dial.origin, 100, &function_c3262343613ae7c1);
  level.ruby_mq.var_2e41366b0a208cd4 sethintonobstruction("show");
  level.ruby_mq.var_2e41366b0a208cd4 interaction::function_316e9b54139e4683(&function_d4d54d1fa4a77268);
  level.ruby_mq.var_905dbcc8715a0e63 = 0;
  level.mdl_dial.var_8cb721201d46b96c = 0;
  level.ruby_mq.var_dfb9dbe8c8a67a1b utility::function_7c10ea82c1e305b8("nixie_fx", "on");
  level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_1", "num_0");
  level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_2", "num_0");
  level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_3", "num_0");
  level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("all_off", "all_off");
  ui::lui_registercallback("ui_safe_selected_index_change", &function_3fbf42db4249f42b);
  level.ruby_mq.var_2013c24a1c93b1d1 = 0;
}

function private function_c3262343613ae7c1(player) {
  if(level utility::flag("ruby_mq_nixie_cooldown")) {
    return;
  }

  if(self.var_e763e623b92b45f || isDefined(level.var_720ac4c9a80008bc)) {
    return;
  }

  level.var_720ac4c9a80008bc = player;
  self.var_e763e623b92b45f = 1;
  player callback::add(#"player_death", &function_63a08d18662fc8e7, self);
  level utility::flag_set("ruby_mq_dial_in_use");
  player function_814e28ebc00f977d();
  player val::set("ruby_mq", "allow_movement", 0);
  player val::set("ruby_mq", "crouch", 0);
  player val::set("ruby_mq", "prone", 0);
  player val::set("ruby_mq", "melee", 0);
  player val::set("ruby_mq", "offhand_primary_weapons", 0);
  player val::set("ruby_mq", "offhand_secondary_weapons", 0);
  player val::set("ruby_mq", "damage", 0);
  player val::set("ruby_mq", "killstreaks", 0);
  player val::set("ruby_mq", "ignoreme", 1);
  player val::set("ruby_mq", "show_hud", 0);
  player val::set("ruby_mq", "freezecontrols", 1);
  player val::set("ruby_mq", "ads", 0);
  player val::set("ruby_mq", "weapon_switch", 0);
  player val::set("ruby_mq", "action_slot_weapon", 0);
  player val::set("ruby_mq", "armor", 0);
  player val::set("ruby_mq", "supers", 0);
  player zm_quest::disable_specific_player_bgb(1);
  player setclientomnvar("ui_safe_max_number", 9);
  player setclientomnvar("ui_safe_combination", level.ruby_mq.var_51d24fa4b956b91a);
  player thread function_e4cf99f2772f4642();
  player thread function_41a166a2a648a0fb();
  player thread function_3a33de05cee7f8d8(self);
  player thread timeout_watcher(self);
  player thread laststand_watcher(self);
  player thread disconnect_watcher(self);
  player notifyonplayercommand("lock_combo", "+movedown");
  player notifyonplayercommand("lock_combo", "+stance");
  player notifyonplayercommand("rotate_left", "+smoke");
  player notifyonplayercommand("rotate_left_done", "-smoke");
  player notifyonplayercommand("rotate_right", "+frag");
  player notifyonplayercommand("rotate_right_done", "-frag");
  self.var_e763e623b92b45f = 1;
}

function private function_63a08d18662fc8e7(params, var_6f6d0820627a70f9) {
  self setclientomnvar("ui_safe_combination", -1);
  var_6f6d0820627a70f9.var_e763e623b92b45f = 0;
  level.var_720ac4c9a80008bc = undefined;
  utility::flag_clear("ruby_mq_dial_in_use");
  callback::remove(#"player_death", &function_63a08d18662fc8e7, var_6f6d0820627a70f9);
  level notify(#"hash_dafa5f729d2ed4fc");
}

function private function_814e28ebc00f977d() {
  if(!self hasweapon(level.defaultfist)) {
    inventory_utility::_giveweapon(level.defaultfist);
    self.var_992931d94b8d49ce = 1;
  }

  self.var_a0a6e62362222ecf = self getcurrentweapon();

  if(self getcurrentweapon() != level.defaultfist) {
    self switchtoweapon(level.defaultfist);
  }
}

function private function_b252f2d3fe074e9e() {
  if(self.var_992931d94b8d49ce) {
    inventory_utility::_takeweapon(level.defaultfist);
  }

  self.var_992931d94b8d49ce = undefined;

  if(isDefined(self.var_a0a6e62362222ecf) && self hasweapon(self.var_a0a6e62362222ecf)) {
    if(self.var_a0a6e62362222ecf != level.defaultfist) {
      self switchtoweapon(self.var_a0a6e62362222ecf);
    }
  } else if(val::get("weapon")) {
    inventory_utility::forcevalidweapon();
  }

  self.var_a0a6e62362222ecf = undefined;
}

function private function_e4cf99f2772f4642() {
  level endon(#"game_ended");
  level endon(#"hash_dafa5f729d2ed4fc");

  if(self != level.var_720ac4c9a80008bc) {
    return;
  }

  s_destination = utility::getStruct("step1_player_stand_pos", "targetname");
  var_39ba2d0e5e19e1da = utility::spawn_model("tag_origin", self.origin, self.angles);
  self playerlinktodelta(var_39ba2d0e5e19e1da, "tag_origin", 0, 0, 0, 0, 0);
  self.var_6e0e447abb442d13 = var_39ba2d0e5e19e1da;
  var_39ba2d0e5e19e1da rotateTo(s_destination.angles, 0.1);
  wait 0.1;
  var_39ba2d0e5e19e1da moveTo(s_destination.origin, 0.1);
}

function private function_3a33de05cee7f8d8(interact) {
  level endon(#"game_ended");
  level endon(#"hash_dafa5f729d2ed4fc");
  self endon(#"death");
  self endon(#"disconnect");
  interact endon(#"deleted");
  interact endon(#"death");

  if(level utility::flag("ruby_mq_platform_moved")) {
    return;
  }

  if(self != level.var_720ac4c9a80008bc) {
    return;
  }

  self setclientomnvar("ui_safe_combination", level.ruby_mq.var_51d24fa4b956b91a);

  while(true) {
    self waittill(#"luinotifyserver", message, value);

    if(message == "ui_safe_combination_input") {
      if(value == 0) {
        self playsoundtoplayer("evt_mq_safe_unlock_success", self);
        function_b12ba4cb375d2cf8();
        level thread function_6785a51faf3edca7();
        level thread function_4d49ec62a27c6515(self);
        interact thread function_4ebea3e8f82f1165();
      } else if(value == 1) {
        iprintlnbold("<dev string:x24>");

        self playsoundtoplayer("evt_mq_safe_wrong_code", self);
        function_b12ba4cb375d2cf8();
        level.ruby_mq.var_905dbcc8715a0e63++;
        level.ruby_mq.var_2013c24a1c93b1d1 = 0;
        level.mdl_dial.var_8cb721201d46b96c = 0;
        level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_1", "num_0");
        level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_2", "num_0");
        level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_3", "num_0");

        if(level.ruby_mq.var_905dbcc8715a0e63 >= 2) {
          level utility::flag_set("ruby_mq_nixie_cooldown");
          level.ruby_mq.var_333576f0495ad212 = zm_round_logic::function_c00961f92fc28240() + 1;
          level callback::add("on_round_start", &function_9f0ceeb4bc5b0d3c);
          level.ruby_mq.var_dfb9dbe8c8a67a1b utility::function_7c10ea82c1e305b8("nixie_fx", "cooldown");
          level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_1", "off");
          level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_2", "off");
          level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_3", "off");

          if(!level utility::flag("vo_nixie_failed")) {
            var_aae24157ce145e00 = 1;
          }

          zm_quest::function_5b5c737326035ea(1);
        }
      } else if(value == 2) {
        iprintlnbold("<dev string:x34>");

        self playsoundtoplayer("evt_mq_safe_wrong_code", self);
        function_b12ba4cb375d2cf8();
        level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_1", "num_0");
        level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_2", "num_0");
        level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_3", "num_0");
        level.ruby_mq.var_2013c24a1c93b1d1 = 0;
        level.mdl_dial.var_8cb721201d46b96c = 0;
        level.ruby_mq.var_905dbcc8715a0e63++;

        if(level.ruby_mq.var_905dbcc8715a0e63 >= 2) {
          level utility::flag_set("ruby_mq_nixie_cooldown");
          level.ruby_mq.var_333576f0495ad212 = zm_round_logic::function_c00961f92fc28240() + 1;
          level callback::add("on_round_start", &function_9f0ceeb4bc5b0d3c);
          level.ruby_mq.var_dfb9dbe8c8a67a1b utility::function_7c10ea82c1e305b8("nixie_fx", "cooldown");
          level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_1", "off");
          level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_2", "off");
          level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_3", "off");
          zm_quest::function_5b5c737326035ea(1);
        }
      }

      if(isDefined(self)) {
        interact exit_unlock_mode(self, var_aae24157ce145e00);
      }
    }
  }
}

function private function_4d49ec62a27c6515(player) {
  var_db75d3de862ce072 = player_banter::function_3b5ae9db63bad39(#"hash_75480351c8bad742");

  if(var_db75d3de862ce072 == 1) {
    return;
  }

  player thread zm_vo::function_8c1a12974bd11f01(#"hash_75480351c8bad742", #"bc_flavor_player_positive");
}

function private function_b12ba4cb375d2cf8() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"disconnect");
  s_des = utility::getStruct("step1_player_step_back_pos", "targetname");
  self.var_6e0e447abb442d13 rotateTo(s_des.angles, 0.1);
  self.var_6e0e447abb442d13 moveTo(s_des.origin, 0.1);
  self.var_6e0e447abb442d13 waittill(#"movedone");
}

function private function_4ebea3e8f82f1165() {
  level endon(#"game_ended");
  wait 0.2;
  self delete();
}

function exit_unlock_mode(player, var_aae24157ce145e00) {
  level endon(#"game_ended");
  level endon(#"hash_dafa5f729d2ed4fc");

  if(isDefined(player)) {
    player endon(#"death");
    player endon(#"disconnect");
  }

  self endon(#"deleted");
  self endon(#"death");

  if(isDefined(player)) {
    level thread function_e797e6db98e83110(player);
  }

  level.var_720ac4c9a80008bc = undefined;

  if(isDefined(self)) {
    self.var_e763e623b92b45f = 0;
  }

  if(isDefined(player)) {
    player setclientomnvar("ui_safe_combination", -1);
    player val::reset("ruby_mq", "allow_movement");
    player val::reset("ruby_mq", "crouch");
    player val::reset("ruby_mq", "prone");
    player val::reset("ruby_mq", "melee");
    player val::reset("ruby_mq", "offhand_primary_weapons");
    player val::reset("ruby_mq", "offhand_secondary_weapons");
    player val::reset("ruby_mq", "damage");
    player val::reset("ruby_mq", "show_hud");
    player val::reset("ruby_mq", "freezecontrols");
    player val::reset("ruby_mq", "ads");
    player val::reset("ruby_mq", "weapon_switch");
    player val::reset("ruby_mq", "action_slot_weapon");
    player val::reset("ruby_mq", "armor");
    player val::reset("ruby_mq", "supers");
    player zm_quest::disable_specific_player_bgb(0);
    player function_b252f2d3fe074e9e();
    player thread function_979693a26bab228();

    if(isDefined(player.var_fe00a2404ce26ba)) {
      player.var_fe00a2404ce26ba delete();
    }

    if(isDefined(player.var_f84f64efdacb6ad3)) {
      player.var_f84f64efdacb6ad3 destroy();
    }

    if(isDefined(player.var_795151d34683e1e5)) {
      player.var_795151d34683e1e5 destroy();
    }

    if(isDefined(player.var_79514dd34683d919)) {
      player.var_79514dd34683d919 destroy();
    }

    player unlink();

    if(isDefined(player.var_6e0e447abb442d13)) {
      player.var_6e0e447abb442d13 delete();
    }

    player setstance("stand");
    player notifyonplayercommandremove("lock_combo", "+movedown");
    player notifyonplayercommandremove("lock_combo", "+stance");
    player callback::remove(#"player_death", &function_63a08d18662fc8e7, self);

    if(var_aae24157ce145e00) {
      player thread function_a0724c1168ef16de();
    }
  }

  utility::flag_clear("ruby_mq_dial_in_use");
  level notify(#"hash_dafa5f729d2ed4fc");
}

function function_a0724c1168ef16de() {
  var_db75d3de862ce072 = battlechatter_mp::trysaylocalsound(self, #"bc_flavor_player_negative");

  if(var_db75d3de862ce072) {
    level utility::flag_set("vo_nixie_failed");
  }
}

function private function_e797e6db98e83110(player) {
  level endon(#"game_ended");
  wait 1;
  player val::reset("ruby_mq", "killstreaks");
}

function private timeout_watcher(interact) {
  level endon(#"game_ended");
  level endon(#"hash_dafa5f729d2ed4fc");
  self endon(#"death");
  self endon(#"disconnect");
  interact endon(#"deleted");
  interact endon(#"death");
  wait 120;
  function_b12ba4cb375d2cf8();
  interact exit_unlock_mode(self);
}

function private function_979693a26bab228() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  wait 5;

  if(isalive(self)) {
    val::reset("ruby_mq", "ignoreme");
  }
}

function private laststand_watcher(interact) {
  level endon(#"game_ended");
  level endon(#"hash_dafa5f729d2ed4fc");
  self endon(#"death");
  self endon(#"disconnect");
  interact endon(#"deleted");
  interact endon(#"death");

  while(!self.inlaststand) {
    waitframe();
  }

  interact exit_unlock_mode(self);
}

function private disconnect_watcher(interact) {
  level endon(#"game_ended");
  level endon(#"hash_dafa5f729d2ed4fc");
  self waittill(#"disconnect");
  level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_1", "num_0");
  level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_2", "num_0");
  level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_3", "num_0");
  level.ruby_mq.var_2013c24a1c93b1d1 = 0;
  level.mdl_dial.var_8cb721201d46b96c = 0;
  interact exit_unlock_mode();
}

function private function_41a166a2a648a0fb() {
  level endon(#"game_ended");
  level endon(#"hash_dafa5f729d2ed4fc");
  self endon(#"death");
  self endon(#"disconnect");

  while(true) {
    self waittill(#"luinotifyserver", message, value);

    if(message == "ui_safe_dial_rotate") {
      if(value == 1) {
        var_2fa2cc5f097dbff6 = 1;
        function_85858fd9760f836e(var_2fa2cc5f097dbff6);
        continue;
      }

      if(value == 0) {
        var_2fa2cc5f097dbff6 = 0;
        function_85858fd9760f836e(var_2fa2cc5f097dbff6);
      }
    }
  }
}

function private function_85858fd9760f836e(var_3bebcac616237e4a) {
  if(var_3bebcac616237e4a) {
    level.mdl_dial.var_8cb721201d46b96c++;

    if(level.mdl_dial.var_8cb721201d46b96c > 9) {
      level.mdl_dial.var_8cb721201d46b96c = 0;
    }

    var_2b367e3cf5618392 = function_382261028c4cd8f7(level.mdl_dial.var_8cb721201d46b96c);
    level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate(level.ruby_mq.var_417b40fdadb33b68, var_2b367e3cf5618392);

    iprintlnbold(level.mdl_dial.var_8cb721201d46b96c);

    level.mdl_dial rotateroll(6, 0.01, 0, 0);
    utility::play_sound_in_space("evt_zm_safe_dial_turn", level.mdl_dial.origin);
    return;
  }

  level.mdl_dial.var_8cb721201d46b96c--;

  if(level.mdl_dial.var_8cb721201d46b96c < 0) {
    level.mdl_dial.var_8cb721201d46b96c = 9;
  }

  var_2b367e3cf5618392 = function_382261028c4cd8f7(level.mdl_dial.var_8cb721201d46b96c);
  level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate(level.ruby_mq.var_417b40fdadb33b68, var_2b367e3cf5618392);

  iprintlnbold(level.mdl_dial.var_8cb721201d46b96c);

  level.mdl_dial rotateroll(-6, 0.01, 0, 0);
  utility::play_sound_in_space("evt_zm_safe_dial_turn", level.mdl_dial.origin);
}

function private function_3fbf42db4249f42b(params) {
  if(level.ruby_mq.var_2013c24a1c93b1d1 > 3) {
    level.ruby_mq.var_2013c24a1c93b1d1 = 0;
  }

  level.ruby_mq.var_2013c24a1c93b1d1++;

  if(level.ruby_mq.var_2013c24a1c93b1d1 == 1) {
    level.ruby_mq.var_417b40fdadb33b68 = "tube_1";
    return;
  }

  if(level.ruby_mq.var_2013c24a1c93b1d1 == 2) {
    level.ruby_mq.var_417b40fdadb33b68 = "tube_2";
    return;
  }

  if(level.ruby_mq.var_2013c24a1c93b1d1 == 3) {
    level.ruby_mq.var_417b40fdadb33b68 = "tube_3";
  }
}

function private function_382261028c4cd8f7(num) {
  if(num > 9) {
    return "num_0";
  }

  switch (num) {
    case 0:
      return "num_0";
    case 1:
      return "num_1";
    case 2:
      return "num_2";
    case 3:
      return "num_3";
    case 4:
      return "num_4";
    case 5:
      return "num_5";
    case 6:
      return "num_6";
    case 7:
      return "num_7";
    case 8:
      return "num_8";
    case 9:
      return "num_9";
  }
}

function private function_6785a51faf3edca7() {
  level utility::flag_set("ruby_mq_platform_moved");
  var_a6e5905583be59d = getEnt("step1_lifting_platform", #targetname);
  var_a6e5905583be59d setscriptablepartstate("audio", "platform_sound");
  earthquake(0.2, 4, level.mdl_dial.origin, 600);
  playrumbleonposition("artillery_rumble_light", level.mdl_dial.origin);
  var_9a9b4db57cc54afc = utility::getStruct("step1_cultist", "targetname");
  var_34304ed136650354 = utility::getStruct("step1_cryo_key", "targetname");
  corpse = spawn("script_model", var_9a9b4db57cc54afc.origin);
  corpse.angles = var_9a9b4db57cc54afc.angles;
  corpse setModel("c_sat_zmb_zombie_male_robed_corpse_2");
  level.ruby_mq.var_4ac3037bff9477de = utility::spawn_model(%"sat_zm_victorian_era_key", var_34304ed136650354.origin, var_34304ed136650354.angles);
  corpse linkTo(var_a6e5905583be59d, "j_platform");
  level.ruby_mq.var_4ac3037bff9477de linkTo(var_a6e5905583be59d, "j_platform");
  var_a6e5905583be59d setscriptablepartstate("anim", "move");
  var_a6e5905583be59d setscriptablepartstate("vfx_spark", "on_spark");
  var_a6e5905583be59d setscriptablepartstate("vfx_dust", "on_dust");
  var_f30461788a646c18 = getEnt("step1_platform_floor", #targetname);
  var_f30461788a646c18 show();
  var_f30461788a646c18 disconnectPaths();
  var_f30461788a646c18 solid();
  level.ruby_mq.var_f9b2039db2b04b3b show();
  level.ruby_mq.var_f9b2039db2b04b3b connectpaths();
  level.ruby_mq.var_f9b2039db2b04b3b solid();
  var_5ea327fe7def231f = 4;
  var_4f8415de8a0aa650 = -10;
  level thread function_f689386ad72e05f9(var_5ea327fe7def231f, var_4f8415de8a0aa650, var_f30461788a646c18);
  var_da51ece89a922a26 = utility::getStruct("step1_cultist_moved", "targetname");
  var_35d81fea94f71ee = utility::getStruct("step1_cryo_key_moved", "targetname");
  level utility::flag_set("mq_directed_platform_clue_heard");
  function_4ef47d3c5c627fb6();
  wait 4.5;
  var_b02bce41a2cb8fa9 = interaction::register_interact(var_35d81fea94f71ee.origin, 80, &function_aa430094477e857e);
  var_b02bce41a2cb8fa9 sethintonobstruction("show");
  var_b02bce41a2cb8fa9 interaction::function_316e9b54139e4683(&function_58d87b3b2e916ba2);
}

function private function_aa430094477e857e(player) {
  if(isDefined(level.ruby_mq.var_4ac3037bff9477de)) {
    zm_quest::function_b57dfe9625966b0b(#"hash_cb4790170e1aa821", 0, #"key", 1);
    player playsoundtoplayer("evt_mq_cryo_chamber_key_pickup", player);
    zm_quest::function_55fa563df88a2834(#"hash_cb4790170e1aa821", #"key", 1, player);
    level thread battlechatter_mp::trysaylocalsound(player, #"bc_flavor_player_positive");
    waitframe();
    level.ruby_mq.var_4ac3037bff9477de delete();
    level utility::flag_set("ruby_mq_key_picked");
  }
}

function private function_58d87b3b2e916ba2(interact, player) {
  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled && isDefined(level.ruby_mq.var_4ac3037bff9477de)) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/pick_up", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_df184ba7ba3683c() {
  level utility::flag_wait("zm_init_done");
  level utility::flag_wait("begin_round_logic");
  level.ruby_mq.var_f9b2039db2b04b3b = getEnt("step1_platform_floor_ai", #targetname);

  if(!isDefined(level.ruby_mq.var_f9b2039db2b04b3b)) {
    return;
  }

  level.ruby_mq.var_f9b2039db2b04b3b disconnectPaths();
  level.ruby_mq.var_f9b2039db2b04b3b notsolid();
  level.ruby_mq.var_f9b2039db2b04b3b hide();
}

function private function_f689386ad72e05f9(var_5ea327fe7def231f, var_4f8415de8a0aa650, var_f30461788a646c18) {
  var_eda48cd0300b3466 = utility::getStruct("step1_platform_navlink_bottom", "targetname");
  var_edf023a4ef3e3e8 = utility::getStruct("step1_platform_navlink_top", "targetname");
  createnavlink("platform_link", var_eda48cd0300b3466.origin, var_edf023a4ef3e3e8.origin);
}

function private function_d4d54d1fa4a77268(interact, player) {
  if(isDefined(player) && isDefined(interact)) {
    if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled && !level utility::flag("ruby_mq_nixie_cooldown")) {
      return {
        #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/enter_code", #type: "HINT_BUTTON"};
    }

    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
  }
}

function private function_93466d327616a655() {
  level.ruby_mq.var_483e904399b9c1eb = [];
  var_bd4df498ae4a4222 = 1;
  var_e7e745ad7491bd18 = 9;
  var_b5de3921cfb29638 = [];

  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_b5de3921cfb29638[0] = 5;
    var_b5de3921cfb29638[1] = 2;
    var_b5de3921cfb29638[2] = 7;
  } else {
    while(var_b5de3921cfb29638.size < 3) {
      code = randomintrange(var_bd4df498ae4a4222, var_e7e745ad7491bd18);

      if(!arraycontains(var_b5de3921cfb29638, code)) {
        var_b5de3921cfb29638[var_b5de3921cfb29638.size] = code;
      }
    }
  }

  level.ruby_mq.var_483e904399b9c1eb[0] = var_b5de3921cfb29638[0];
  level.ruby_mq.var_483e904399b9c1eb[1] = var_b5de3921cfb29638[1];
  level.ruby_mq.var_483e904399b9c1eb[2] = var_b5de3921cfb29638[2];
  level.ruby_mq.var_51d24fa4b956b91a = var_b5de3921cfb29638[0] * 10000 + var_b5de3921cfb29638[1] * 100 + var_b5de3921cfb29638[2];
  level utility::flag_wait_all("wwq_step_2_complete", "wwq_step_3_complete", "wwq_step_7_complete");
  level utility::flag_set("ruby_mq_platform_value_set");
}

function private function_9f0ceeb4bc5b0d3c(params) {
  level callback::remove("on_round_start", &function_9f0ceeb4bc5b0d3c);
  level.ruby_mq.var_333576f0495ad212 = undefined;
  level.ruby_mq.var_905dbcc8715a0e63 = 0;
  level.ruby_mq.var_2013c24a1c93b1d1 = 0;
  level utility::flag_clear("ruby_mq_nixie_cooldown");
  level.ruby_mq.var_dfb9dbe8c8a67a1b utility::function_7c10ea82c1e305b8("nixie_fx", "on");
  level utility::flag_clear("vo_nixie_failed");
  level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_1", "num_0");
  level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_2", "num_0");
  level.ruby_mq.var_dfb9dbe8c8a67a1b setscriptablepartstate("tube_3", "num_0");
  function_4ef47d3c5c627fb6();
}

function private function_342cdabe509851b3() {
  var_d0cbe111f90228a4 = utility::getStruct("step1_note", "targetname");
  var_9dc2f65f3cc09aa = utility::spawn_model(%"t10_int_signage_harrow_note_02", var_d0cbe111f90228a4.origin, var_d0cbe111f90228a4.angles);
  interact = interaction::register_interact(var_9dc2f65f3cc09aa, 64, &function_9688219aa346a71a);
  interact interaction::function_316e9b54139e4683(&function_b2a22863a01c9120);
  interact.noteid = 2;
}

function private function_9688219aa346a71a(player) {
  self disableplayeruse(player);
  thread function_d2ff91002c7769b2(player);
  thread function_316f23bb0b9c5a83(player);
  player setclientomnvar("ui_immovable_note", self.noteid);
  player utility::delaycall(level.framedurationseconds, &setclientomnvar, "ui_immovable_note", 0);
  player playsoundtoplayer("evt_mq_pickup_document", player);
}

function private function_b2a22863a01c9120(interact, player) {
  return {
    #var_26bbd300351fde34: 0, #string: &"hash_53e619339ff74a44", #type: "HINT_BUTTON"};
}

function private function_d2ff91002c7769b2(player) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"entitydeleted");
  player endon(#"death_or_disconnect");
  player endon(#"note_closed");

  for(;;) {
    player waittill(#"luinotifyserver", message, value);

    if(message == "exit_immovable_note") {
      self enableplayeruse(player);
      player notify(#"note_closed");
    }
  }
}

function private function_316f23bb0b9c5a83(player) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  player endon(#"note_closed");
  position = self.origin;

  for(;;) {
    if(!isDefined(self) || distance(position, player.origin) >= 125) {
      player setclientomnvar("ui_immovable_note", -1);
      return;
    }

    wait 0.1;
  }
}

function function_e10e743e0b592a72() {
  level endon(#"game_ended");
  var_70615c3e1f8e428e = getEnt("mq_tic_dmg", #targetname);
  var_70615c3e1f8e428e.var_ad83c8bbd818abbc = 0;
  var_70615c3e1f8e428e.var_3cd5bea2a8d3e74 = 0;

  while(true) {
    foreach(player in level.players) {
      if(player istouching(var_70615c3e1f8e428e)) {
        var_70615c3e1f8e428e.var_3cd5bea2a8d3e74++;

        if(var_70615c3e1f8e428e.var_3cd5bea2a8d3e74 >= 100) {
          player dodamage(20, player.origin, var_70615c3e1f8e428e, var_70615c3e1f8e428e, "MOD_UNKNOWN", undefined, "none", undefined, 65536);
          player thread function_6a059e76eb0d6cce();

          if(var_70615c3e1f8e428e.var_ad83c8bbd818abbc == 0) {
            var_70615c3e1f8e428e.var_ad83c8bbd818abbc = 1;
            var_70615c3e1f8e428e thread function_4dbfbaebb5e1838f();
          }
        }
      }
    }

    wait 1;
  }
}

function function_4dbfbaebb5e1838f() {
  level endon(#"game_ended");
  wait 300;
  self.var_ad83c8bbd818abbc = 0;
  self.var_3cd5bea2a8d3e74 = 0;
}

function function_6a059e76eb0d6cce() {
  self notify(#"hash_d50233f22bd4d61e");
  self endon(#"hash_d50233f22bd4d61e");
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!self.var_b4d756413b7103ef) {
    playfxontagforclients(level._effect["trap_electric_player"], self, "j_head", self);
    self playsoundtoplayer(#"evt_deadwire_player", self);
    self.var_3a5e1f7e06d260d0 = self playLoopSound(#"hash_f2c677e2a71c39dd");
    self.var_b4d756413b7103ef = 1;
  }

  val::set("electric_trap", "move_speed_scale", 0.5);
  wait 1;
  val::reset("electric_trap", "move_speed_scale");
  stopfxontagforclients(level._effect["trap_electric_player"], self, "j_head", self);
  self stoploopsound(self.var_3a5e1f7e06d260d0);
  self.var_b4d756413b7103ef = undefined;
}

function private function_dc9f04fbfe1af13f() {}

function setup_step_2(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait("ruby_mq_key_picked");
  function_fd5c35b30ce538b6();
  function_4ef47d3c5c627fb6();
  level utility::flag_wait("ruby_mq_freezer_opened");
}

function function_61e5b048e99aec78(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("ruby_mq_freezer_opened");
    var_df818c20a22c211a = getEnt("step2_cryo_chamber", #targetname);
    waitframe();
    playFXOnTag(utility::getfx("ruby_mq_cryo_idle_cushion"), var_df818c20a22c211a, "tag_cushion");
    var_df818c20a22c211a scene::play(undefined, undefined, "sat_zm_scene_cryochamber_open");
    level.ruby_mq.var_18349d8b70ac1dbd = 10;

    if(isDefined(level.ruby_mq.var_fd56d0abd2fa142b)) {
      level.ruby_mq.var_fd56d0abd2fa142b delete();
    }
  }
}

function private function_bed036e333891c3d() {
  var_df818c20a22c211a = getEnt("step2_cryo_chamber", #targetname);
  var_df818c20a22c211a scene::play(undefined, undefined, "sat_zm_scene_cryochamber_init");
}

function private function_fd5c35b30ce538b6() {
  var_e2859152839c2229 = utility::getStruct("freezer_interact", "targetname");
  level.ruby_mq.var_fd56d0abd2fa142b = interaction::register_interact(var_e2859152839c2229.origin, 100, &function_c66f0a9a2c1197cd);
  level.ruby_mq.var_fd56d0abd2fa142b sethintonobstruction("show");
  level.ruby_mq.var_fd56d0abd2fa142b interaction::function_316e9b54139e4683(&function_e8d8ee84cf858bec);
}

function private function_c66f0a9a2c1197cd(player) {
  if(level utility::flag("mq_cryo_open_interact")) {
    return;
  }

  level utility::flag_set("mq_cryo_open_interact");
  var_df818c20a22c211a = getEnt("step2_cryo_chamber", #targetname);
  level thread function_5e5f4c5ed6d7a14e(player);
  waitframe();
  playFXOnTag(utility::getfx("ruby_mq_cryo_idle_cushion"), var_df818c20a22c211a, "tag_cushion");
  var_df818c20a22c211a scene::play(undefined, undefined, "sat_zm_scene_cryochamber_open");

  if(isDefined(level.ruby_mq.var_fd56d0abd2fa142b)) {
    level.ruby_mq.var_fd56d0abd2fa142b delete();
  }
}

function private start_alarm() {
  var_f328c0d815f9b15 = utility::getStruct("step2_cryo_chamber_alarm", "targetname");
  var_1df59c7105a45136 = spawnscriptable(%"sat_zm_ruby_mq_cryo_chamber_alarm", var_f328c0d815f9b15.origin);
  waitframe();
  var_1df59c7105a45136 setscriptablepartstate("fx", "on");
  wait 10;
  var_1df59c7105a45136 setscriptablepartstate("fx", "off");
}

function private function_5e5f4c5ed6d7a14e(player) {
  wait 3;
  level function_dc9529f78a62b7e3();
  level thread function_acaae95cef758a8f(player);
  level thread function_5bb75c348b67d2d9();
  level utility::flag_set("ruby_mq_freezer_opened");
}

function private function_e8d8ee84cf858bec(interact, player) {
  if(isDefined(player) && isDefined(interact)) {
    if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled && !level utility::flag("mq_cryo_open_interact")) {
      return {
        #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/fridge_button", #type: "HINT_BUTTON"};
    }

    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
  }
}

function private function_acaae95cef758a8f(player) {
  wait 2.2;
  zm_quest::function_8934bb2a9028bdc5();
  level.ruby_mq.galileo dialogue::say("dx_zm_rumn_2rtb_gali_rm2ga", undefined, undefined, undefined, 1);
  zm_quest::function_8934bb2a9028bdc5();

  if(isDefined(player)) {
    player thread zm_vo::function_8c1a12974bd11f01(#"hash_72caf11be8f33d3f", #"hash_5212ed7ec42f115a");
  }
}

function private function_5bb75c348b67d2d9() {
  zombie_type = function_b3988325430ce242("zombie_base");
  zone_spawners = zone_spawner::function_20c574a6ba7cc5c6("zone_orrery_close_to_mainhall", zombie_type);
  var_de48a45b1c40e0e4 = utility::array_random(zone_spawners);
  round_number = zm_round_logic::function_c00961f92fc28240();
  waitframe();
  spawn_count = function_549be6116eaf9f5c();

  for(i = 0; i < spawn_count; i++) {
    level function_913540204bbab4ed(zombie_type, var_de48a45b1c40e0e4, round_number);
    wait 0.75;
  }
}

function private function_913540204bbab4ed(zombie_type, spawner, var_c431b33916b5c427) {
  zombie = agent_manager::spawn_agent(zombie_type, spawner.origin, spawner.angles, "team_two_hundred");

  if(isDefined(zombie)) {
    zombie utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
    zombie.no_powerups = 1;
    zombie zombie_utils::function_b9f07a39b299f9d6(var_c431b33916b5c427);
    zombie.var_772c1d46c61305f8 = 1;
    zombie.var_825b17c932865df = 1;
    zombie.var_15598d8e493afe88 = 1;
    zombie.ignore_enemy_count = 1;
    zombie.var_1dee334bf7b8a2d9 = 1;
    zombie.var_5a9c952260ab1cf = 1;
    zombie.var_f7fb30c6fe83c8e3 = 1;
    zombie.kiastring = #"zombie_kia_mission_kill";
    zombie thread agent_spawner::function_ce10e453e7f7bb8e(spawner);
    zombie zombie_utils::function_a8ce00e0448cb6f0(level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && ("sprint" == "super_sprint" || "sprint" == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && "sprint" == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && "sprint" == "sprint" ? "run" : "sprint", "default", 6);
  }
}

function private function_549be6116eaf9f5c() {
  switch (level.players.size) {
    case 1:
      return 10;
    case 2:
      return 15;
    case 3:
      return 20;
    case 4:
      return 25;
  }
}

function private function_dc9529f78a62b7e3() {
  var_dd917b9a14410575 = utility::getStruct("step2_oscar_teleport", "targetname");

  if(isalive(level.ruby_mq.galileo)) {
    level.ruby_mq.galileo zombie_galileo::function_84919f8f8db67077(var_dd917b9a14410575.origin);
    return;
  }

  galileo = namespace_1e78a1f1fee5e56b::function_d5d6e1b510003db0();
  wait 1;
  level.ruby_mq.galileo zombie_galileo::function_84919f8f8db67077(var_dd917b9a14410575.origin);
}

function private function_a8117ceec47bbba5() {}

function setup_step_3(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  function_4ef47d3c5c627fb6();
  level utility::flag_wait("ruby_mq_saw_picked");
}

function function_61e5b148e99aeeab(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    zm_quest::function_b57dfe9625966b0b(#"hash_cb4790170e1aa821", 0, #"saw", 1);
    level utility::flag_set("ruby_mq_saw_picked");
  }
}

function private function_6855a6c2563b91bb() {
  level.ruby_mq endon(#"game_ended");
  var_d6fde0495440204d = utility::getStruct("step2_bonesaw", "targetname");
  level.ruby_mq.var_43b148aed42d8de5 = utility::spawn_model(%"c_t10_gear_uk_bone_saw_01", var_d6fde0495440204d.origin, var_d6fde0495440204d.angles);
}

function private function_1e0cafd4219b71d9() {
  var_d6fde0495440204d = utility::getStruct("step2_bonesaw", "targetname");
  var_68fb856b54eae424 = interaction::register_interact(var_d6fde0495440204d.origin, 80, &function_68fb856b54eae424);
  var_68fb856b54eae424 sethintonobstruction("show");
  var_68fb856b54eae424 interaction::function_316e9b54139e4683(&function_ddf745602d832804);
}

function private function_c86be96257788044() {
  self notify(#"hash_1f1f2b97c96c6072");
  self endon(#"hash_1f1f2b97c96c6072");

  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0)) {
    return;
  }

  level endon(#"game_ended");
  var_b96133cbd8410dd2 = getEnt("step2_bonesaw_damage", #targetname);
  var_8658a405fe1333d6 = getglassarray("mq_bonesaw_damage_check");

  while(true) {
    if(isDefined(var_8658a405fe1333d6)) {
      foreach(glass in var_8658a405fe1333d6) {
        if(isglassdestroyed(glass)) {
          level function_1e0cafd4219b71d9();
          return;
        }
      }
    }

    wait 0.5;
  }
}

function private function_68fb856b54eae424(player) {
  if(isDefined(level.ruby_mq.var_43b148aed42d8de5)) {
    zm_quest::function_b57dfe9625966b0b(#"hash_cb4790170e1aa821", 0, #"saw", 1);
    zm_quest::function_55fa563df88a2834(#"hash_cb4790170e1aa821", #"saw", 1, player);
    player playsoundtoplayer("uin_zm_common_pickup_item_mechanical", player);
    player thread zm_vo::function_8c1a12974bd11f01(#"hash_60c0c921405fbbf0", #"bc_flavor_player_positive");
    level.ruby_mq.var_43b148aed42d8de5 delete();
    level utility::flag_set("ruby_mq_saw_picked");
  }
}

function private function_ddf745602d832804(interact, player) {
  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled && isDefined(level.ruby_mq.var_43b148aed42d8de5)) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/pick_up", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_26e05def32bddb81() {}

function function_7edad63abae50975(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait("ruby_mq_saw_picked");
  level function_769028cd0772a();
  function_4ef47d3c5c627fb6();
  level utility::flag_wait("ruby_mq_brain_picked");
}

function function_61e5b648e99af9aa(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    zm_quest::function_b57dfe9625966b0b(#"hash_4484054831f14f3e", 0, #"brain", 1);
    level utility::flag_set("ruby_mq_brain_picked");
    waitframe();
    level thread function_16efe14abcfdb7b2();

    if(isDefined(level.ruby_mq.var_42e47e06dd0d14e3)) {
      level.ruby_mq.var_42e47e06dd0d14e3 delete();
    }
  }
}

function private function_769028cd0772a() {
  var_9df06e29265cac5 = utility::getStruct("voss_interact", "targetname");
  level.ruby_mq.var_42e47e06dd0d14e3 = interaction::register_interact(var_9df06e29265cac5.origin, 58, &function_ee0a808922b5f8ef);
  level.ruby_mq.var_42e47e06dd0d14e3 sethintonobstruction("show");
  level.ruby_mq.var_42e47e06dd0d14e3 interaction::function_316e9b54139e4683(&function_f1dd53f94adc7334);
}

function private function_ee0a808922b5f8ef(player) {
  if(level utility::flag("mq_surgery_interact")) {
    return;
  }

  level utility::flag_set("mq_surgery_interact");
  params = {
    #var_c606ae2ef145f67e: &"zm_sat_ruby/mq_operating", #use_object: player, #hold_time: 4.15, #var_d7c6a535c5ff30e1: #"ruby_mq"};
  result = player function_f52bebc90e098e11(params);

  if(result) {
    wait 2.75;

    iprintlnbold("<dev string:x4a>");

    zm_quest::function_b57dfe9625966b0b(#"hash_4484054831f14f3e", 0, #"brain", 1);
    zm_quest::function_55fa563df88a2834(#"hash_4484054831f14f3e", #"brain", 1, player);
    level utility::flag_set("ruby_mq_brain_picked");
    player thread zm_vo::function_8c1a12974bd11f01(#"hash_be2d89c13fc4d53b", #"bc_flavor_player_positive");
    level thread function_16efe14abcfdb7b2();
    level.ruby_mq.var_42e47e06dd0d14e3 delete();
    return;
  }

  level utility::flag_clear("mq_surgery_interact");
}

function private function_16efe14abcfdb7b2() {
  var_df818c20a22c211a = getEnt("step2_cryo_chamber", #targetname);
  stopFXOnTag(utility::getfx("ruby_mq_cryo_idle_cushion"), var_df818c20a22c211a, "tag_cushion");
  var_df818c20a22c211a scene::play(undefined, undefined, "sat_zm_scene_cryochamber_end");
}

function private function_f1dd53f94adc7334(interact, player) {
  if(isDefined(player) && isDefined(interact)) {
    if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled) {
      return {
        #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/mq_operate", #type: "HINT_BUTTON"};
    }

    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
  }
}

function private function_f52bebc90e098e11(params) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  s_scene = utility::getStruct("step2_cryochamber_anim", "targetname");
  thread function_eb3a5a6c3f4f3ba6(params, s_scene);
  zm_interaction::function_307c21197e0798d4(params.var_c606ae2ef145f67e);
  result = zm_interaction::function_df340931f1a0fe6e(params.hold_time, params.use_object, params.radius, params.var_ab427d3665ee48f7, params.var_53e80457bcd11c41);

  if(isDefined(self.var_a0de55e36be21b7a)) {
    zm_interaction::function_7c7ed762cd4d0333();
  }

  if(result) {
    self setscriptablepartstate("sndCrafting", "success", 0);
    assert(isDefined(params.var_d7c6a535c5ff30e1));
  } else if(result == 0) {
    self setscriptablepartstate("sndCrafting", "fail", 0);
    thread function_b94186b3fb991490(params, s_scene);
  } else {
    self setscriptablepartstate("sndCrafting", "fail", 0);
    assert(isDefined(params.var_d7c6a535c5ff30e1));
  }

  return istrue(result);
}

function private function_eb3a5a6c3f4f3ba6(params, s_scene) {
  assert(isDefined(params.var_d7c6a535c5ff30e1));
  s_scene scene::play(self);
}

function private function_b94186b3fb991490(params, s_scene) {
  assert(isDefined(params.var_d7c6a535c5ff30e1));
  s_scene scene::stop();
}

function private function_de7d2c55cb4ba874(reason, allow_movement) {
  val::set(reason, "allow_movement", istrue(allow_movement));
  val::set(reason, "killstreaks", 0);
  val::set(reason, "melee", 0);
  val::set(reason, "armor", 0);
  val::set(reason, "usability", 0);
  disable_specific_player_bgb(1);
}

function private function_76d6e55d7697a2a4(reason) {
  self.is_crafting = 0;
  val::reset_all(reason);
  disable_specific_player_bgb(0);
}

function private disable_specific_player_bgb(var_94d1ab5da995e573) {
  if(var_94d1ab5da995e573) {
    val::set("disable_specific_player_bgb", "allow_scripted_bgb_use", 0);
    return;
  }

  val::reset_all("disable_specific_player_bgb");
}

function private function_46665dc33c8919a4() {}

function function_7edad53abae50742(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait("ruby_mq_brain_picked");
  function_4ef47d3c5c627fb6();
  level utility::flag_wait("ruby_mq_s2_defend_success");
}

function function_61e5b748e99afbdd(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("ruby_mq_s2_defend_success");
    level utility::flag_set("ruby_mq_brain_machine");
    level.ruby_mq.var_3f0220d6402db113 setscriptablepartstate("idle", "on");
    level.ruby_mq.var_3f0220d6402db113 setscriptablepartstate("monkey", "off");

    if(isDefined(level.ruby_mq.var_3f0220d6402db113.var_72fb77270d3421d9)) {
      level.ruby_mq.var_3f0220d6402db113.var_72fb77270d3421d9 delete();
    }

    var_1b06acd3f8bad6e1 = utility::getStruct("step2_brain_inside_machine", "targetname");
    level.ruby_mq.var_4da413b0a4ba22ba = utility::spawn_model(%"c_sat_zmb_global_brain", var_1b06acd3f8bad6e1.origin, var_1b06acd3f8bad6e1.angles);
    level.ruby_mq.var_4da413b0a4ba22ba linkTo(level.ruby_mq.var_3f0220d6402db113, "tag_origin");
  }

  level thread zm_quest::function_ad7936cf139a7fd7(14);
}

function private function_b49a740d914713bf(var_c56eee1a5e677d8b) {
  level.ruby_mq.var_62f90f25442a3708 = utility::getStruct("step2_brain_machine", "targetname");

  if(isDefined(var_c56eee1a5e677d8b)) {
    spawn_pos = var_c56eee1a5e677d8b;
    spawn_angles = (0, 0, 0);
  } else {
    spawn_pos = level.ruby_mq.var_62f90f25442a3708.origin;
    spawn_angles = level.ruby_mq.var_62f90f25442a3708.angles;
  }

  level.ruby_mq.var_3f0220d6402db113 = utility::spawn_model(%"sat_zm_perfusion_machine_container_fxanim", spawn_pos, spawn_angles);
  level.ruby_mq.var_3f0220d6402db113 solid();
  level.ruby_mq.var_3f0220d6402db113.hit = 0;
  level.ruby_mq.var_3f0220d6402db113 setscriptablepartstate("idle", "off");

  if(!isDefined(level.ruby_mq.var_bf091468cdda7a99)) {
    level.ruby_mq.var_3f0220d6402db113 setscriptablepartstate("monkey", "on");
  } else if(level.ruby_mq.var_bf091468cdda7a99 == 1) {
    level.ruby_mq.var_3f0220d6402db113 setscriptablepartstate("idle", "on");
    var_1b06acd3f8bad6e1 = utility::getStruct("step2_brain_inside_machine", "targetname");
    level.ruby_mq.var_4da413b0a4ba22ba = utility::spawn_model(%"c_sat_zmb_global_brain", var_1b06acd3f8bad6e1.origin, var_1b06acd3f8bad6e1.angles);
    level.ruby_mq.var_4da413b0a4ba22ba linkTo(level.ruby_mq.var_3f0220d6402db113, "tag_origin");
    level.ruby_mq.var_bf091468cdda7a99 = undefined;
  }

  if(!level utility::flag("ruby_mq_brain_machine")) {
    level thread function_f95f69c007a61338(1);
  }

  level utility::flag_wait("ruby_papq_complete");

  if(!isDefined(level.ruby_mq.var_5d0364d2c8899e4a)) {
    level.ruby_mq.var_5d0364d2c8899e4a = interaction::register_interact(spawn_pos, 100, &function_f6065265cea2400e);
    level.ruby_mq.var_5d0364d2c8899e4a sethintonobstruction("show");
    level.ruby_mq.var_5d0364d2c8899e4a interaction::function_316e9b54139e4683(&function_f0250408f6751ed2);
  }

  if(isDefined(var_c56eee1a5e677d8b)) {
    level.ruby_mq.var_3f0220d6402db113.var_47c09bb57187c58a = interaction::register_interact(spawn_pos, 100, &function_7b27c9f3421f5d10);
    level.ruby_mq.var_3f0220d6402db113.var_47c09bb57187c58a sethintonobstruction("show");
    level.ruby_mq.var_3f0220d6402db113.var_47c09bb57187c58a interaction::function_316e9b54139e4683(&function_f0250408f6751ed2);
    spawn_pos = level.ruby_mq.var_3f0220d6402db113 gettagorigin("tag_container_brain");
    spawn_angles = level.ruby_mq.var_3f0220d6402db113 gettagangles("tag_container_brain") + (0, 90, 0);
    level.ruby_mq.var_3f0220d6402db113.var_4da413b0a4ba22ba = utility::spawn_model(%"c_sat_zmb_global_brain", spawn_pos, spawn_angles);
    level.ruby_mq.var_3f0220d6402db113.var_4da413b0a4ba22ba linkTo(level.ruby_mq.var_3f0220d6402db113, "tag_container_brain");
    level.ruby_mq.var_3f0220d6402db113 setscriptablepartstate("monkey", "off");
    level.ruby_mq.var_3f0220d6402db113 setscriptablepartstate("idle", "on");
  }
}

function private function_f95f69c007a61338(var_629a399effb837fc) {
  level endon(#"game_ended");
  level endon(#"hash_a968fb6fb6633f28");
  var_e23a4f4a5d37c0f1 = utility::getStruct("step2_monkey_brain", "targetname");

  if(var_629a399effb837fc) {
    spawn_pos = level.ruby_mq.var_3f0220d6402db113.origin + var_e23a4f4a5d37c0f1.origin - level.ruby_mq.var_62f90f25442a3708.origin;
    spawn_angles = level.ruby_mq.var_3f0220d6402db113.angles + var_e23a4f4a5d37c0f1.angles - level.ruby_mq.var_62f90f25442a3708.angles;
  } else {
    spawn_pos = var_e23a4f4a5d37c0f1.origin;
    spawn_angles = var_e23a4f4a5d37c0f1.angles;
  }

  level.ruby_mq.var_3f0220d6402db113.var_72fb77270d3421d9 = utility::spawn_model(%"sat_zm_monkey_brain_fxanim", spawn_pos, spawn_angles);
  level.ruby_mq.var_3f0220d6402db113.var_72fb77270d3421d9 linkTo(level.ruby_mq.var_3f0220d6402db113, "tag_origin");
  level utility::flag_wait("ruby_mq_brain_machine");

  if(isDefined(level.ruby_mq.var_3f0220d6402db113.var_72fb77270d3421d9)) {
    level.ruby_mq.var_3f0220d6402db113.var_72fb77270d3421d9 delete();
  }

  var_4b459039c26d3834 = utility::getStruct("step2_monkey_brain_dropped", "targetname");
  payload = calcscriptablepayloadgravityarc(var_e23a4f4a5d37c0f1.origin, var_4b459039c26d3834.origin);
  var_38a5f91518db34f2 = spawnscriptable(%"sat_zm_ruby_monkey_brain", var_4b459039c26d3834.origin + (0, 0, 13), var_4b459039c26d3834.angles, undefined, payload);
  var_38a5f91518db34f2 setscriptablepartstate("monkey_brain", "dropped");
  level callback::callback(#"hash_91ec125653fdd485", {
    #scriptable: var_38a5f91518db34f2
  });
}

function private function_f6065265cea2400e(player) {
  if(level utility::flag("ruby_mq_s2_defend_success")) {
    if(level utility::flag_exist("mq_perfusion_dropped") && level utility::flag("mq_perfusion_dropped")) {
      return;
    }

    if(!utility::flag("ruby_mq_perfusion_picked")) {
      if(isDefined(level.ruby_mq.var_3f0220d6402db113)) {
        level.ruby_mq.var_3f0220d6402db113 delete();
      }

      if(isDefined(level.ruby_mq.var_4da413b0a4ba22ba)) {
        level.ruby_mq.var_4da413b0a4ba22ba delete();
      }

      if(isDefined(level.ruby_mq.var_3f0220d6402db113.var_4da413b0a4ba22ba)) {
        level.ruby_mq.var_3f0220d6402db113.var_4da413b0a4ba22ba delete();
      }

      level utility::flag_set("ruby_mq_perfusion_picked");
      player utility::ent_flag_set("ruby_mq_player_with_perfusion");
      player function_60216db791d079fa();
      player thread function_97457287a16a3f9a();

      foreach(var_80f4c46f63fc0e0e in level.players) {
        var_80f4c46f63fc0e0e utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_ruby_artifact_3");
      }

      player playsoundtoplayer("evt_mq_perfusion_machine_pickup", player);
      level thread function_10807eb837ffac0e();

      if(!player utility::ent_flag("ruby_mq_slower")) {
        var_e58d7a4f046100e2 = -0.25;
        player weapons::addextramovespeed("ruby_mq", var_e58d7a4f046100e2);

        if(!player common::function_8ff835bf23198a0("ruby_mq")) {
          player common::function_ac4bf3256b2545e3("ruby_mq", var_e58d7a4f046100e2);
        }

        player weapons::updatemovespeedscale();
        var_a7363c4b6db881c = ["sprint", "remote_killstreaks", "crouch", "prone"];
        player.var_ff2e0673e13ac2ee = 1;
        player val::set_array("carrying_perfusion_machine", var_a7363c4b6db881c, 0);
        player utility::ent_flag_set("ruby_mq_slower");
      }
    } else if(player utility::ent_flag("ruby_mq_player_with_perfusion")) {
      player utility::ent_flag_clear("ruby_mq_player_with_perfusion");
      level utility::flag_clear("ruby_mq_perfusion_picked");
      player notify(#"hash_a32b32af9724c297");
      level notify(#"hash_cecfc276d70f737");
      player function_ea846a83d774cd42();
      level.ruby_mq.var_3f0220d6402db113 = utility::spawn_model(%"sat_zm_perfusion_machine_container_fxanim", level.ruby_mq.var_62f90f25442a3708.origin, level.ruby_mq.var_62f90f25442a3708.angles);
      level.ruby_mq.var_3f0220d6402db113 solid();
      var_1b06acd3f8bad6e1 = utility::getStruct("step2_brain_inside_machine", "targetname");
      level.ruby_mq.var_3f0220d6402db113.var_4da413b0a4ba22ba = utility::spawn_model(%"c_sat_zmb_global_brain", var_1b06acd3f8bad6e1.origin, var_1b06acd3f8bad6e1.angles);
      level.ruby_mq.var_3f0220d6402db113.var_4da413b0a4ba22ba linkTo(level.ruby_mq.var_3f0220d6402db113, "tag_container_brain");
      level.ruby_mq.var_3f0220d6402db113 setscriptablepartstate("idle", "on");
      player playsoundtoplayer("evt_mq_perfusion_machine_place", player);

      if(player utility::ent_flag("ruby_mq_slower")) {
        player weapons::removeextramovespeed("ruby_mq");

        if(player common::function_8ff835bf23198a0("ruby_mq")) {
          player common::function_d85a92c557ea5a52("ruby_mq");
        }

        player weapons::updatemovespeedscale();
        player.var_ff2e0673e13ac2ee = 0;
        player val::reset_all("carrying_perfusion_machine");
        player utility::ent_flag_clear("ruby_mq_slower");
      }
    }

    return;
  }

  if(level utility::flag("ruby_mq_brain_picked") &!level utility::flag("ruby_mq_brain_machine")) {
    iprintlnbold("<dev string:x59>");

    player playsoundtoplayer("evt_mq_place_brain_perfusion_machine", player);
    var_1b06acd3f8bad6e1 = utility::getStruct("step2_brain_inside_machine", "targetname");
    level.ruby_mq.var_4da413b0a4ba22ba = utility::spawn_model(%"c_sat_zmb_global_brain", var_1b06acd3f8bad6e1.origin, var_1b06acd3f8bad6e1.angles);
    level.ruby_mq.var_4da413b0a4ba22ba linkTo(level.ruby_mq.var_3f0220d6402db113, "tag_origin");
    player thread zm_vo::function_8c1a12974bd11f01(#"hash_91265852a1b20f61", #"bc_flavor_player_positive");
    level utility::flag_set("ruby_mq_brain_machine");
    level.ruby_mq.var_3f0220d6402db113 setscriptablepartstate("monkey", "off");
    function_4ef47d3c5c627fb6();
    wait 0.25;
    level.ruby_mq.var_3f0220d6402db113 setscriptablepartstate("transition", "on");
    return;
  }

  if(level utility::flag("ruby_mq_reboot_triggered") || level utility::flag("ruby_mq_machine_cooldown")) {
    return;
  }

  if(level utility::flag("ruby_mq_brain_machine")) {
    level.ruby_mq.var_3f0220d6402db113 setscriptablepartstate("transition", "off");
    level.ruby_mq.var_3f0220d6402db113 setscriptablepartstate("cooldown", "off");
    level.ruby_mq.var_3f0220d6402db113 setscriptablepartstate("reactivate", "off");
    level.ruby_mq.var_3f0220d6402db113 setscriptablepartstate("battle", "on");
    level thread function_a434e6d69dd21dab();
    level.ruby_mq.var_3f0220d6402db113 function_7ba1fd130e34931a();
    level utility::flag_set("ruby_mq_reboot_triggered");
    return;
  }

  if(!level utility::flag("ruby_mq_brain_picked") && !level utility::flag("ruby_mq_brain_machine") && !level utility::flag("ruby_mq_reboot_triggered")) {
    playsoundatpos(self.origin, "evt_mq_perfusion_machine_monkey_noise");

    iprintlnbold("<dev string:x66>");
  }
}

function function_10807eb837ffac0e() {
  level endon(#"hash_a968fb6fb6633f28");
  level endon(#"hash_c1924f7845d07e24");
  level endon(#"hash_cecfc276d70f737");
  level endon(#"game_ended");

  while(true) {
    level thread zm_quest::function_d5ef98341fd6a057([#"hash_4fba03b08dc772d1"]);
    wait 25;
  }
}

function private function_7b27c9f3421f5d10(player) {
  if(!utility::flag("ruby_mq_perfusion_picked")) {
    if(isDefined(level.ruby_mq.var_3f0220d6402db113)) {
      level.ruby_mq.var_3f0220d6402db113 delete();
    }

    if(isDefined(level.ruby_mq.var_4da413b0a4ba22ba)) {
      level.ruby_mq.var_4da413b0a4ba22ba delete();
    }

    if(isDefined(level.ruby_mq.var_3f0220d6402db113.var_4da413b0a4ba22ba)) {
      level.ruby_mq.var_3f0220d6402db113.var_4da413b0a4ba22ba delete();
    }

    if(isDefined(level.ruby_mq.var_3f0220d6402db113.var_72fb77270d3421d9)) {
      level.ruby_mq.var_3f0220d6402db113.var_72fb77270d3421d9 delete();
    }

    level utility::flag_set("ruby_mq_perfusion_picked");
    player utility::ent_flag_set("ruby_mq_player_with_perfusion");
    player function_60216db791d079fa();
    player thread function_97457287a16a3f9a();
    player playsoundtoplayer("evt_mq_perfusion_machine_pickup", player);
    level thread function_10807eb837ffac0e();

    if(!player utility::ent_flag("ruby_mq_slower")) {
      var_e58d7a4f046100e2 = -0.25;
      player weapons::addextramovespeed("ruby_mq", var_e58d7a4f046100e2);

      if(!player common::function_8ff835bf23198a0("ruby_mq")) {
        player common::function_ac4bf3256b2545e3("ruby_mq", var_e58d7a4f046100e2);
      }

      player weapons::updatemovespeedscale();
      var_a7363c4b6db881c = ["sprint", "remote_killstreaks", "crouch", "prone"];
      player.var_ff2e0673e13ac2ee = 1;
      player val::set_array("carrying_perfusion_machine", var_a7363c4b6db881c, 0);
      player utility::ent_flag_set("ruby_mq_slower");
    }

    level utility::flag_clear("mq_perfusion_dropped");
    self delete();
  }
}

function private function_97457287a16a3f9a() {
  level endon(#"game_ended");
  self endon(#"hash_a32b32af9724c297");
  message = utility::waittill_any_return("disconnect", "last_stand_enter");
  level thread function_280cae64a53cfd51(self.last_valid_position);
  function_aed034ce6da0370(message != "last_stand_enter");
}

function private function_280cae64a53cfd51(var_5d911459431eafb7) {
  level notify(#"hash_a968fb6fb6633f28");

  if(level utility::flag("ruby_mq_s3_orrery_defend_success")) {
    level thread function_20d823d5aa69a9a0(var_5d911459431eafb7);
    return;
  }

  level utility::flag_clear("ruby_mq_perfusion_picked");
  level utility::flag_set("mq_perfusion_dropped");
  level thread function_b49a740d914713bf(var_5d911459431eafb7);
  level thread function_ede697b0f5be81e2();
}

function private function_aed034ce6da0370(var_aa2ad5a7b6ab107b) {
  self endon(#"disconnect");
  function_ea846a83d774cd42();

  if(var_aa2ad5a7b6ab107b) {
    return;
  }

  utility::ent_flag_clear("ruby_mq_player_with_perfusion");

  if(utility::ent_flag("ruby_mq_slower")) {
    weapons::removeextramovespeed("ruby_mq");

    if(common::function_8ff835bf23198a0("ruby_mq")) {
      common::function_d85a92c557ea5a52("ruby_mq");
    }

    weapons::updatemovespeedscale();
    self.var_ff2e0673e13ac2ee = 0;
    val::reset_all("carrying_perfusion_machine");
    utility::ent_flag_clear("ruby_mq_slower");
  }
}

function private function_ede697b0f5be81e2() {
  level endon(#"game_ended");
  level endon(#"ruby_mq_perfusion_picked");
  wait 120;
  function_9167f50c33f85f50();
}

function private function_9167f50c33f85f50() {
  if(isDefined(level.ruby_mq.var_3f0220d6402db113.var_72fb77270d3421d9)) {
    level.ruby_mq.var_3f0220d6402db113.var_72fb77270d3421d9 unlink();
    level.ruby_mq.var_3f0220d6402db113.var_72fb77270d3421d9 delete();
  }

  if(isDefined(level.ruby_mq.var_3f0220d6402db113)) {
    level.ruby_mq.var_3f0220d6402db113 delete();
  }

  if(isDefined(level.ruby_mq.var_4da413b0a4ba22ba)) {
    level.ruby_mq.var_4da413b0a4ba22ba delete();
  }

  if(isDefined(level.ruby_mq.var_3f0220d6402db113.var_4da413b0a4ba22ba)) {
    level.ruby_mq.var_3f0220d6402db113.var_4da413b0a4ba22ba delete();
  }

  if(isDefined(level.ruby_mq.var_3f0220d6402db113.var_47c09bb57187c58a)) {
    level.ruby_mq.var_3f0220d6402db113.var_47c09bb57187c58a delete();
  }

  level.ruby_mq.var_bf091468cdda7a99 = 1;
  level utility::flag_clear("mq_perfusion_dropped");
  level thread function_b49a740d914713bf();
}

function function_f0250408f6751ed2(interact, player) {
  if(isDefined(player) && isDefined(interact) && zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled && level utility::flag("ruby_mq_brain_picked")) {
    if(!level utility::flag("ruby_mq_brain_machine")) {
      return {
        #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/mq_perfusion_2", #type: "HINT_BUTTON"};
    } else if(!level utility::flag("ruby_mq_s2_defend_success") && !level utility::flag("ruby_mq_machine_cooldown") && !level utility::flag("ruby_mq_reboot_triggered")) {
      return {
        #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/mq_perfusion_1", #type: "HINT_BUTTON"};
    } else if(level utility::flag("ruby_mq_s2_defend_success") && !level utility::flag("ruby_mq_perfusion_orrey_placed") && !level utility::flag("ruby_mq_perfusion_picked")) {
      return {
        #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/pick_up", #type: "HINT_BUTTON"};
    } else {
      return {
        #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
    }

    return;
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
}

function private function_a434e6d69dd21dab() {
  level endon(#"game_ended");
  level.ruby_mq endon(#"hash_6d74da07411313bb");
  level.ruby_mq endon(#"ruby_mq_s2_defend_success");
  zombie_type = function_b3988325430ce242("zombie_base");
  level thread function_9b0f850f2de0b073();
  round_number = zm_round_logic::function_c00961f92fc28240();
  level.ruby_mq.var_1e43d10315af6ff7 = [];

  while(true) {
    zone_spawners = zone_spawner::function_20c574a6ba7cc5c6(["zone_planetarium_hallway_02", "zone_planetarium_hallway_01", "zone_planetarium_hallway_03"], zombie_type);
    var_de48a45b1c40e0e4 = utility::array_random(zone_spawners);
    n_spawn_count = function_9d87b3589fb38c12();
    var_3074e369eda51ebc = function_3b302af0c257bcab();

    for(i = 0; i < n_spawn_count; i++) {
      level function_2d2a8c4344b3b16c(zombie_type, var_de48a45b1c40e0e4, round_number);
      wait 0.5;
    }

    if(isDefined(var_3074e369eda51ebc)) {
      wait var_3074e369eda51ebc;
      continue;
    }

    wait 1.25;
  }
}

function private function_2d2a8c4344b3b16c(zombie_type, spawner, var_c431b33916b5c427) {
  zombie = agent_manager::spawn_agent(zombie_type, spawner.origin, spawner.angles, "team_two_hundred");

  if(isDefined(zombie)) {
    zombie utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
    zombie.no_powerups = 1;
    zombie zombie_utils::function_b9f07a39b299f9d6(var_c431b33916b5c427);
    zombie.var_772c1d46c61305f8 = 1;
    zombie.var_825b17c932865df = 1;
    zombie.var_15598d8e493afe88 = 1;
    zombie.ignore_enemy_count = 1;
    zombie.var_1dee334bf7b8a2d9 = 1;
    zombie.var_5a9c952260ab1cf = 1;
    zombie.var_f7fb30c6fe83c8e3 = 1;
    zombie.kiastring = #"zombie_kia_mission_kill";
    zombie val::set("holdout_enemy", "ignore_cleanup", 1);
    zombie thread agent_spawner::function_ce10e453e7f7bb8e(spawner);
    zombie zombie_utils::function_a8ce00e0448cb6f0(level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && ("sprint" == "super_sprint" || "sprint" == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && "sprint" == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && "sprint" == "sprint" ? "run" : "sprint", "default", 6);
  }

  level.ruby_mq.var_1e43d10315af6ff7[level.ruby_mq.var_1e43d10315af6ff7.size] = zombie;
}

function private function_3b302af0c257bcab() {
  switch (level.players.size) {
    case 1:
      return 1.25;
    case 2:
      return 1.25;
    case 3:
      return 1.25;
    case 4:
      return 1.25;
  }
}

function private function_9d87b3589fb38c12() {
  switch (level.players.size) {
    case 1:
      return 1;
    case 2:
      return 2;
    case 3:
      return 3;
    case 4:
      return 4;
  }
}

function private function_9b0f850f2de0b073() {
  level utility::flag_wait_any("ruby_mq_machine_cooldown", "ruby_mq_s2_defend_success");

  foreach(zombie in level.ruby_mq.var_1e43d10315af6ff7) {
    if(isalive(zombie)) {
      zombie thread function_5bbd540197e3fd();
    }
  }

  level.ruby_mq.var_1e43d10315af6ff7 = undefined;
}

function private function_7ba1fd130e34931a() {
  level.ruby_mq.var_52f0cf341b599d3d = level.ruby_mq.var_3f0220d6402db113;
  level.ruby_mq.var_52f0cf341b599d3d setCanDamage(1);
  level.ruby_mq.var_52f0cf341b599d3d.health = 10000;
  level.ruby_mq.var_52f0cf341b599d3d.progress = 50;
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"ruby_defend");
  level.ruby_mq.var_52f0cf341b599d3d thread function_1610924da0c08a0b();
  level.ruby_mq.var_52f0cf341b599d3d.attractor = zombie_attractor_manager::add_attractor(level.ruby_mq.var_52f0cf341b599d3d, 1, 800, 1, undefined, &function_b1f3e4f1a6700993);
  level.ruby_mq.var_52f0cf341b599d3d.attractor.var_75ee63dc1e96674d = [];
  level.ruby_mq.var_52f0cf341b599d3d.attractor.var_75ee63dc1e96674d = utility::getStructArray("step2_attractor_struct", "targetname");
  zombie_attractor_manager::function_a46b4b348405aec3(level.ruby_mq.var_52f0cf341b599d3d.attractor, level.ruby_mq.var_52f0cf341b599d3d.attractor.var_75ee63dc1e96674d);
  zombie_attractor_manager::function_4c34b0f066a9d9fe(level.ruby_mq.var_52f0cf341b599d3d.attractor, 360);
  level.ruby_mq.var_52f0cf341b599d3d thread function_9f258b6dfe9f7ab();
}

function private function_1610924da0c08a0b() {
  self notify(#"hash_7b614754895fe6fb");
  self endon(#"hash_7b614754895fe6fb");
  level.ruby_mq endon(#"game_ended");
  level.ruby_mq endon(#"hash_6d74da07411313bb");
  self waittill(#"damage", damage, eattacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

  if(!isPlayer(eattacker)) {
    var_e31a308c85034efa = utility::getStructArray("step2_attractor_vfx", "targetname");
    playsoundatpos(origin, "dst_mq_perfusion_machine_impact_zombie");

    foreach(slot in level.ruby_mq.var_52f0cf341b599d3d.attractor.var_75ee63dc1e96674d) {
      if(eattacker == slot.var_80be1da0fa595ce1 && slot.script_noteworthy) {
        foreach(var_4e150d63f7211cdc in var_e31a308c85034efa) {
          if(slot.script_noteworthy == var_4e150d63f7211cdc.script_noteworthy) {
            playFX(utility::getfx("ruby_mq_defense_impact"), var_4e150d63f7211cdc.origin);
          }
        }
      }
    }

    if(isDefined(level.ruby_mq.var_3f0220d6402db113.hit)) {
      level.ruby_mq.var_3f0220d6402db113.hit += 3;
    }

    self.progress = 50 - level.ruby_mq.var_3f0220d6402db113.hit;

    if(self.progress <= 0) {
      self.progress = 0;
      zm_quest::function_9f49b2a045ece8ae(self.progress, 1, #"ruby_mq", #"reanimate_brain");
    } else {
      zm_quest::function_9f49b2a045ece8ae(self.progress, 1, #"ruby_mq", #"reanimate_brain");
    }

    if(self.progress <= 0) {
      thread utility::stop_loop_sound_on_entity("evt_mq_perfusion_machine_activate_lp");
      level thread defend_failed();
      level.ruby_mq notify(#"hash_6d74da07411313bb");
    }
  }

  thread function_1610924da0c08a0b();
}

function private function_9f258b6dfe9f7ab() {
  level endon(#"game_ended");
  level.ruby_mq endon(#"hash_6d74da07411313bb");
  var_4e8147706c9c5031 = 65000;
  zm_quest::function_fba942a1cfd85f5d(1, 1, #"ruby_mq", #"reanimate_brain");
  zm_quest::function_fb3af5600f6a9441(1, 1, #"ruby_mq", #"reanimate_brain");
  zm_quest::function_9f49b2a045ece8ae(50, 1, #"ruby_mq", #"reanimate_brain");
  playsoundatpos(self.origin, "evt_mq_perfusion_machine_activate");
  thread utility::play_loop_sound_on_entity("evt_mq_perfusion_machine_activate_lp");
  var_d19ffa05935919ac = gettime();

  while(true) {
    var_7a41d658bacdab68 = gettime() - var_d19ffa05935919ac;
    n_time_left = var_4e8147706c9c5031 - var_7a41d658bacdab68;
    zm_quest::function_612a9ad0db22c29c(n_time_left, 1, #"ruby_mq", #"reanimate_brain");

    if(n_time_left <= 0) {
      if(self.progress >= 0) {
        level utility::flag_set("ruby_mq_s2_defend_success");
        level thread function_4f865041f2bd0632();
        playsoundatpos(self.origin, "evt_mq_perfusion_machine_deactivate");
        thread utility::stop_loop_sound_on_entity("evt_mq_perfusion_machine_activate_lp");
        level.ruby_mq notify(#"ruby_mq_s2_defend_success");
        return;
      }

      playsoundatpos(self.origin, "evt_mq_perfusion_machine_deactivate");
      thread utility::stop_loop_sound_on_entity("evt_mq_perfusion_machine_activate_lp");
      level thread defend_failed();
      self.progress = 0;
      level.ruby_mq notify(#"hash_6d74da07411313bb");
      return;
    }

    waitframe();
  }
}

function private function_e27bc0c71d742ae8() {
  level endon(#"game_ended");
  wait 2.75;
  chance = randomintrange(1, 3);

  if(chance == 1) {
    level zm_quest::function_d5ef98341fd6a057([#"hash_920eeec3865f537f"]);
  } else {
    level zm_quest::function_d5ef98341fd6a057([#"hash_74215c35b2399856"]);
  }

  zm_quest::function_8934bb2a9028bdc5();
  wait 0.4;
  var_1b45146ab4e364bc = utility::getStruct("step2_brain_machine", "targetname");
  a_players = getplayersinradius(var_1b45146ab4e364bc.origin, 800);

  if(a_players.size > 0) {
    player = utility::array_random(a_players);
    player thread zm_vo::function_8c1a12974bd11f01(#"hash_5bc188f33d800bd6", #"bc_flavor_player_positive");
  }
}

function private function_e975922ff88b4e9c() {
  wait 2;
  level thread zm_quest::function_d5ef98341fd6a057([#"hash_15a7edc6b64c840f"]);
}

function private defend_failed() {
  wait 0.5;
  level musicbank_utility::function_4f253fd35ec68cbc(level.players, #"ruby_defend");
  level thread function_e975922ff88b4e9c();
  level.ruby_mq.var_3f0220d6402db113 setscriptablepartstate("battle", "off");
  level.ruby_mq.var_3f0220d6402db113 setscriptablepartstate("cooldown", "on");
  level zm_quest::function_fb3af5600f6a9441(3, 1, #"ruby_mq", #"reanimate_brain");
  level thread remove_attractor();
  level.ruby_mq.var_52f0cf341b599d3d = undefined;

  if(isDefined(level.ruby_mq.var_3f0220d6402db113.hit)) {
    level.ruby_mq.var_3f0220d6402db113.hit = 0;
  }

  level utility::flag_clear("ruby_mq_reboot_triggered");
  level utility::flag_set("ruby_mq_machine_cooldown");
  level.ruby_mq.var_201d925df4519b59 = zm_round_logic::function_c00961f92fc28240() + 1;
  level callback::add("on_round_start", &function_c4426cb9d6a92724);
  wait 2;
  function_4ef47d3c5c627fb6();
}

function private function_4f865041f2bd0632() {
  level musicbank_utility::function_4f253fd35ec68cbc(level.players, #"ruby_defend");
  level.ruby_mq.var_3f0220d6402db113 setscriptablepartstate("transition", "off");
  level.ruby_mq.var_3f0220d6402db113 setscriptablepartstate("cooldown", "off");
  level.ruby_mq.var_3f0220d6402db113 setscriptablepartstate("reactivate", "off");
  level.ruby_mq.var_3f0220d6402db113 setscriptablepartstate("battle", "off");
  level.ruby_mq.var_3f0220d6402db113 setscriptablepartstate("stable", "on");
  level zm_quest::function_fb3af5600f6a9441(4, 1, #"ruby_mq", #"reanimate_brain");
  level thread remove_attractor();
  level thread function_e27bc0c71d742ae8();

  foreach(player in level.players) {
    player thread function_c473ef2ca3032767(0.5, 1);
  }

  level thread zm_quest::function_97dffdc4f7e787fe(undefined, undefined, undefined, undefined, 1, 1, 1, undefined, 1, undefined, 1);
}

function private function_c4426cb9d6a92724(params) {
  if(isDefined(level.ruby_mq.var_3f0220d6402db113)) {
    level.ruby_mq.var_3f0220d6402db113 setscriptablepartstate("transition", "off");
    level.ruby_mq.var_3f0220d6402db113 setscriptablepartstate("cooldown", "off");
    level.ruby_mq.var_3f0220d6402db113 setscriptablepartstate("reactivate", "on");
  }

  level callback::remove("on_round_start", &function_c4426cb9d6a92724);
  level.ruby_mq.var_201d925df4519b59 = undefined;
  level utility::flag_clear("ruby_mq_machine_cooldown");
  function_4ef47d3c5c627fb6();
}

function private remove_attractor() {
  zombie_attractor_manager::remove_attractor(level.ruby_mq.var_52f0cf341b599d3d.attractor);
}

function private function_b1f3e4f1a6700993(attractor, zombie) {
  if(!isalive(zombie) || !isDefined(attractor)) {
    return false;
  }

  if(zombie.basearchetype == "zombie_galileo") {
    return false;
  }

  if(zombie.basearchetype == "zombie_vermin" || zombie.basearchetype == "zombie_parasite") {
    return false;
  }

  if(zombie.team != level.var_ece703e3d116381c) {
    return false;
  }

  return true;
}

function private function_d3b8fe0d5fc7058c() {}

function function_7edad43abae5050f(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level thread function_16beff906a0b5dba();
    return;
  }

  level utility::flag_wait("ruby_mq_s2_defend_success");
  function_4ef47d3c5c627fb6();
  level utility::flag_wait("ruby_mq_s3_portal_initiated");
}

function function_61e5b448e99af544(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("ruby_mq_s3_portal_initiated");
    level.ruby_mq.var_54f3c94c69fc1696 = utility::getStruct("step3_perfusion_orrery_interact", "targetname");
    level.ruby_mq.var_2f58b2bc7556d331 = utility::spawn_model(%"sat_zm_perfusion_machine_container_fxanim", level.ruby_mq.var_54f3c94c69fc1696.origin, level.ruby_mq.var_54f3c94c69fc1696.angles);
    level.ruby_mq.var_2f58b2bc7556d331 solid();
    level.ruby_mq.var_82968f365563f93c utility::function_7c10ea82c1e305b8("machine_states", "initiated");
    level.ruby_mq.var_82968f365563f93c setscriptablepartstate("initialize", "on");
    level.ruby_mq.var_2f58b2bc7556d331.var_4da413b0a4ba22ba = utility::spawn_model(%"c_sat_zmb_global_brain", level.ruby_mq.var_2f58b2bc7556d331.origin + (0, 0, 11), level.ruby_mq.var_2f58b2bc7556d331.angles + (0, 90, 0));
    level.ruby_mq.var_2f58b2bc7556d331.var_4da413b0a4ba22ba linkTo(level.ruby_mq.var_2f58b2bc7556d331, "tag_container_brain");
    level.ruby_mq.var_2f58b2bc7556d331 setscriptablepartstate("idle", "on");

    if(isDefined(level.ruby_mq.var_31ab07dce74045f5)) {
      level.ruby_mq.var_31ab07dce74045f5 delete();
    }

    var_90ce8e39ebce35ee = utility::getStruct("step3_perfusion_connect_on", "targetname");
    var_1ffc36adaa2633fc = utility::spawn_model("sat_zm_perfusion_machine_wire_01", var_90ce8e39ebce35ee.origin, var_90ce8e39ebce35ee.angles);
    level.ruby_mq.var_82968f365563f93c setscriptablepartstate("anim", "on");

    if(isDefined(level.ruby_mq.var_3f0220d6402db113)) {
      level.ruby_mq.var_3f0220d6402db113 delete();
    }

    if(isDefined(level.ruby_mq.var_4da413b0a4ba22ba)) {
      level.ruby_mq.var_4da413b0a4ba22ba delete();
    }
  }
}

function private function_f7e73055f9c00ad() {
  level endon(#"game_ended");
  level utility::flag_wait("ruby_mq_perfusion_picked");
  level.ruby_mq.var_54f3c94c69fc1696 = utility::getStruct("step3_perfusion_orrery_interact", "targetname");
  var_1a3f0ccb0ab8659b = interaction::register_interact(level.ruby_mq.var_54f3c94c69fc1696.origin, 100, &function_302bc927d30cc285);
  var_1a3f0ccb0ab8659b sethintonobstruction("show");
  var_1a3f0ccb0ab8659b interaction::function_316e9b54139e4683(&function_fe98c5597b7e1acc);
  function_4ef47d3c5c627fb6();
  level utility::flag_wait("ruby_mq_s3_portal_initiated");
  var_1a3f0ccb0ab8659b delete();
}

function private function_302bc927d30cc285(player) {
  if(utility::flag("ruby_mq_perfusion_picked") && player utility::ent_flag("ruby_mq_player_with_perfusion")) {
    player utility::ent_flag_clear("ruby_mq_player_with_perfusion");
    player playsoundtoplayer("evt_mq_perfusion_machine_place", player);

    iprintlnbold("<dev string:x73>");

    player function_ea846a83d774cd42();
    level.ruby_mq.var_2f58b2bc7556d331 = utility::spawn_model(%"sat_zm_perfusion_machine_container_fxanim", level.ruby_mq.var_54f3c94c69fc1696.origin, level.ruby_mq.var_54f3c94c69fc1696.angles);
    level.ruby_mq.var_2f58b2bc7556d331 solid();
    level.ruby_mq.var_2f58b2bc7556d331.var_4da413b0a4ba22ba = utility::spawn_model(%"c_sat_zmb_global_brain", level.ruby_mq.var_2f58b2bc7556d331.origin + (0, 0, 11), level.ruby_mq.var_2f58b2bc7556d331.angles + (0, 90, 0));
    level.ruby_mq.var_2f58b2bc7556d331.var_4da413b0a4ba22ba linkTo(level.ruby_mq.var_2f58b2bc7556d331);
    level.ruby_mq.var_2f58b2bc7556d331 setscriptablepartstate("idle", "on");

    if(player utility::ent_flag("ruby_mq_slower")) {
      player weapons::removeextramovespeed("ruby_mq");

      if(player common::function_8ff835bf23198a0("ruby_mq")) {
        player common::function_d85a92c557ea5a52("ruby_mq");
      }

      player weapons::updatemovespeedscale();
      player.var_ff2e0673e13ac2ee = 0;
      player val::reset_all("carrying_perfusion_machine");
      player utility::ent_flag_clear("ruby_mq_slower");
    }

    if(isDefined(level.ruby_mq.var_5d0364d2c8899e4a)) {
      level.ruby_mq.var_5d0364d2c8899e4a delete();
    }

    level notify(#"hash_c1924f7845d07e24");
    player notify(#"hash_a32b32af9724c297");
    waitframe();
    level utility::flag_set("ruby_mq_perfusion_orrey_placed");
  } else if(utility::flag("ruby_mq_perfusion_orrey_placed")) {
    if(level utility::flag("mq_orrery_connect_interact")) {
      return;
    }

    level utility::flag_set("mq_orrery_connect_interact");
    params = {
      #var_c606ae2ef145f67e: &"zm_sat_ruby/mq_connect_perfusion", #use_object: self, #hold_time: 3, #var_d7c6a535c5ff30e1: #"ruby_mq"};
    result = player zm_quest::function_e4eb2d1c1bd8fc4e(params);

    if(result) {
      level.ruby_mq.var_31ab07dce74045f5 delete();
      var_90ce8e39ebce35ee = utility::getStruct("step3_perfusion_connect_on", "targetname");
      var_1ffc36adaa2633fc = utility::spawn_model("sat_zm_perfusion_machine_wire_01", var_90ce8e39ebce35ee.origin, var_90ce8e39ebce35ee.angles);

      iprintlnbold("<dev string:x8f>");

      earthquake(0.4, 4, level.ruby_mq.var_54f3c94c69fc1696.origin, 600);
      playrumbleonposition("artillery_rumble_light", level.ruby_mq.var_54f3c94c69fc1696.origin);
      level thread function_2c9d148aeb5ddb97(player);
      level.ruby_mq.var_82968f365563f93c setscriptablepartstate("initialize", "on");
      level.ruby_mq.var_82968f365563f93c utility::function_7c10ea82c1e305b8("machine_states", "initiated");
      level.ruby_mq.var_82968f365563f93c setscriptablepartstate("anim", "on");
      level thread function_16beff906a0b5dba();
      level utility::flag_set("ruby_mq_s3_portal_initiated");
    } else {
      level utility::flag_clear("mq_orrery_connect_interact");
    }
  }

  function_4ef47d3c5c627fb6();
}

function private function_fe98c5597b7e1acc(interact, player) {
  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled) {
    if(utility::flag("ruby_mq_perfusion_picked") && player utility::ent_flag("ruby_mq_player_with_perfusion")) {
      return {
        #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/mq_perfusion_place", #type: "HINT_BUTTON"};
    } else if(level utility::flag("ruby_mq_perfusion_orrey_placed") && !level utility::flag("mq_orrery_connect_interact")) {
      return {
        #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/mar_perfusion_gen", #type: "HINT_BUTTON"};
    } else {
      return {
        #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
    }

    return;
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
}

function private function_2c9d148aeb5ddb97(player) {
  level endon(#"game_ended");
  wait 1.7;
  var_db75d3de862ce072 = player_banter::function_3b5ae9db63bad39(#"hash_7a78e7064f7d016c");

  if(var_db75d3de862ce072 == 1) {} else if(isDefined(player)) {
    player thread zm_vo::function_8c1a12974bd11f01(#"hash_7a78e7064f7d016c", #"bc_flavor_player_positive");
  }

  zm_quest::function_8934bb2a9028bdc5();
  wait 0.5;
  level thread zm_quest::function_d5ef98341fd6a057([#"hash_6fd3a11daa4c3ac0"]);
}

function private function_78696992017e00fc() {}

function function_7edad33abae502dc(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait("ruby_mq_s3_portal_initiated");
}

function function_61e5b548e99af777(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    if(isDefined(zm_quest::function_73720cdf21c3cfd7(#"ruby_mq", #"hash_c3a27c5fb1fde99e")) && zm_quest::function_73720cdf21c3cfd7(#"ruby_mq", #"hash_c3a27c5fb1fde99e") == 1) {
      level utility::flag_set("ruby_mq_s3_mars_coord_entered");
      level.ruby_mq.var_82ac132c49b70d19 = getEnt("step3_coord_machine", #targetname);
      level.ruby_mq.var_82ac132c49b70d19 setscriptablepartstate("anim", "open");
      level.ruby_mq.var_82ac132c49b70d19 setscriptablepartstate("state", "ready");
    }
  }
}

function private function_5d1a6be1bc01f78e() {
  level endon(#"game_ended");
  level.ruby_mq.var_82ac132c49b70d19 = getEnt("step3_coord_machine", #targetname);
  level.ruby_mq.var_82ac132c49b70d19 setscriptablepartstate("anim", "close");

  while(!isDefined(level.ruby_mq.var_55ce2a4dfd91323b)) {
    waitframe();
  }

  level utility::flag_wait("ruby_mq_s3_portal_initiated");

  if(isDefined(zm_quest::function_73720cdf21c3cfd7(#"ruby_mq", #"hash_c3a27c5fb1fde99e")) && zm_quest::function_73720cdf21c3cfd7(#"ruby_mq", #"hash_c3a27c5fb1fde99e") == 1) {
    return;
  }

  level.ruby_mq.var_82ac132c49b70d19 setscriptablepartstate("anim", "open");
  level.ruby_mq.var_82ac132c49b70d19 setscriptablepartstate("state", "active");
  wait 2;
  level thread namespace_2b226a8794930a38::function_c4ebca8f7435b099("step3_coordinate_interact", level.ruby_mq.var_55ce2a4dfd91323b, &function_bf8e6bbc40392650, &function_198ca1e884bbf074, &function_3848847f43766265);
  level thread function_e449c38f993220f6();
  level.ruby_mq.var_7134a3b1526c7505 = 0;
}

function private function_bf8e6bbc40392650(keypad) {
  iprintlnbold("<dev string:xa0>");

  level.ruby_mq.var_82ac132c49b70d19 setscriptablepartstate("state", "ready");
  level utility::flag_set("ruby_mq_s3_mars_coord_entered");
  zm_quest::function_4eefe6de31f5ddab(#"ruby_mq", #"hash_c3a27c5fb1fde99e", 1);
  function_4ef47d3c5c627fb6();
  wait 0.85;
  level thread zm_quest::function_d5ef98341fd6a057([#"hash_81d15ff5a92b7eba"]);
}

function private function_198ca1e884bbf074(player) {
  iprintlnbold("<dev string:xad>");

  level.ruby_mq.var_7134a3b1526c7505++;

  if(level.ruby_mq.var_7134a3b1526c7505 >= 3) {
    level utility::flag_set("ruby_mq_coord_cooldown");
    level.ruby_mq.var_82ac132c49b70d19 setscriptablepartstate("state", "cooldown");
    level.ruby_mq.var_30dd31289e47e3c6 = zm_round_logic::function_c00961f92fc28240() + 1;
    level callback::add("on_round_start", &function_dcd4356f4d2905b8);
    level.ruby_mq.var_d92d5c684ca0d32d.var_94d1ab5da995e573 = 1;

    if(utility::flag("ruby_mq_orrey_all_planets_set")) {
      zm_quest::function_5b5c737326035ea(0);
    }
  }
}

function private function_3848847f43766265(player) {
  iprintlnbold("<dev string:xbc>");

  level.ruby_mq.var_7134a3b1526c7505++;

  if(level.ruby_mq.var_7134a3b1526c7505 >= 3) {
    level utility::flag_set("ruby_mq_coord_cooldown");
    level.ruby_mq.var_82ac132c49b70d19 setscriptablepartstate("state", "cooldown");
    level.ruby_mq.var_30dd31289e47e3c6 = zm_round_logic::function_c00961f92fc28240() + 1;
    level callback::add("on_round_start", &function_dcd4356f4d2905b8);
    level.ruby_mq.var_d92d5c684ca0d32d.var_94d1ab5da995e573 = 1;

    if(utility::flag("ruby_mq_orrey_all_planets_set")) {
      zm_quest::function_5b5c737326035ea(0);
    }
  }
}

function private function_e449c38f993220f6() {
  level endon(#"game_ended");
  keypadloc = utility::getStruct("step3_coordinate_interact", "targetname");

  while(!isDefined(keypadloc.keypad)) {
    waitframe();
  }

  utility::flag_wait("scriptables_ready");
  level.ruby_mq.var_d92d5c684ca0d32d = keypadloc.keypad;
}

function private function_dcd4356f4d2905b8(params) {
  level callback::remove("on_round_start", &function_dcd4356f4d2905b8);
  level.ruby_mq.var_d92d5c684ca0d32d setscriptablepartstate(level.ruby_mq.var_d92d5c684ca0d32d function_84ad2f70189ee7c3(), "on");
  level.ruby_mq.var_d92d5c684ca0d32d.var_94d1ab5da995e573 = undefined;
  level.ruby_mq.var_30dd31289e47e3c6 = undefined;
  level.ruby_mq.var_7134a3b1526c7505 = 0;
  level.ruby_mq.var_82ac132c49b70d19 setscriptablepartstate("state", "active");
  level utility::flag_clear("ruby_mq_coord_cooldown");
  function_4ef47d3c5c627fb6();
}

function private function_316a13b47ea4eb9f() {
  level endon(#"game_ended");
  level.ruby_mq.var_6a8c11b354fab0ba = utility::spawn_model("sat_zm_pipe_organ_regurgirator_mars");
  waitframe();
  level.ruby_mq.var_6a8c11b354fab0ba.info = "mars";
  level utility::flag_wait("wwq_step_1_complete");

  if(isDefined(level.ruby_mq.var_6a8c11b354fab0ba)) {
    var_d8902cff670f9b11 = namespace_d5b50a63442b1dde::function_b095db21aed570fe(level.ruby_mq.var_6a8c11b354fab0ba, 0);
    level.ruby_mq.var_6a8c11b354fab0ba.Dec = int(var_d8902cff670f9b11.var_7067db76cedf314a);
    level.ruby_mq.var_6a8c11b354fab0ba.var_3776c366a2a6296d = int(var_d8902cff670f9b11.var_5ce1d2fbee77fb09);
    level.ruby_mq.var_55ce2a4dfd91323b = [var_d8902cff670f9b11.var_7067db76cedf314a[0], var_d8902cff670f9b11.var_7067db76cedf314a[1], var_d8902cff670f9b11.var_5ce1d2fbee77fb09[0], var_d8902cff670f9b11.var_5ce1d2fbee77fb09[1]];
    level callback::add("telescope_target_acquired", &function_c5802a4a9a0b8b19);
  }
}

function private function_c5802a4a9a0b8b19(params) {
  if(params.ent == level.ruby_mq.var_6a8c11b354fab0ba) {
    iprintlnbold("<dev string:xd1>");

    level.var_dfedda3c993ff77e = 1;
  }
}

function private function_54977df56627615c() {}

function function_7edada3abae51241(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  function_4ef47d3c5c627fb6();
  level utility::flag_wait("ruby_mq_s3_portal_initiated");
}

function function_61e5aa48e99adf46(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    if(isDefined(zm_quest::function_73720cdf21c3cfd7(#"ruby_mq", #"hash_c5240164b6bf9b37")) && zm_quest::function_73720cdf21c3cfd7(#"ruby_mq", #"hash_c5240164b6bf9b37") == 1) {
      level utility::flag_set("ruby_mq_neptune_orrey_placed");
      zm_quest::function_b57dfe9625966b0b(#"hash_cb4790170e1aa821", 0, #"planet", 1);
      level utility::flag_set("ruby_mq_book_puzzle_solved");
      level utility::flag_set("ruby_mq_book_puzzle_complete");
      var_9f977639601d957 = utility::getStruct("step3_orrey_neptune_orrery", "targetname");
      level.ruby_mq.var_ca2e88320264e8c = utility::spawn_model("sat_zm_armillary_sphere_neptune", var_9f977639601d957.origin, var_9f977639601d957.angles);
      level.ruby_mq.var_ca2e88320264e8c linkTo(level.ruby_mq.var_f038e1dbd59362bb);
      level.ruby_mq.var_ca2e88320264e8c solid();
      level.ruby_mq.var_ca2e88320264e8c setCanDamage(1);
      level.ruby_mq.var_ca2e88320264e8c.health = 999999;
      level.ruby_mq.var_ca2e88320264e8c.var_3908cf964caa93fe = "";
      level.ruby_mq.var_ca2e88320264e8c.var_3908cf964caa93fe = level.ruby_mq.var_c3b8c0b85d909338[2];
      level.ruby_mq.var_ca2e88320264e8c.var_523062e55c1e21c7 = "Neptune";
      level.ruby_mq.var_ca2e88320264e8c thread function_a0fc16f9aeacf0f5();
      level thread function_e45c03420d69ee9f();

      iprintlnbold("<dev string:xde>");

      level utility::flag_set("ruby_mq_directed_green_bust_active");
      level utility::flag_set("ruby_mq_directed_red_bust_active");
      level utility::flag_set("ruby_mq_directed_blue_bust_active");
      waitframe();

      if(!utility::flag("ruby_mq_s3_orrery_defend_success")) {
        level thread function_3afdc6d3ab068d49();
      }
    }
  }
}

function private function_b338595b35061a4a() {
  level endon(#"game_ended");
  level thread function_163801d7335284d6();
  level.ruby_mq.var_ffee0f8ab24454d2 = 0;
  level.ruby_mq.var_83cab92a659b007f = [];
  level.ruby_mq.var_66db8b257ee8badb = [];
  level.ruby_mq.var_58f99d55462c51ce = [];
  var_28e29a1b6319d775 = utility::getStructArray("step3_book_blue", "targetname");
  var_42fa6767d56981fa = utility::getStructArray("step3_book_red", "targetname");
  var_a633b98b0aa4816a = utility::getStructArray("step3_book_green", "targetname");

  foreach(var_e69cdf73de21fdbd in var_28e29a1b6319d775) {
    var_c98d428100fb4b03 = utility::spawn_model(var_e69cdf73de21fdbd.script_noteworthy, var_e69cdf73de21fdbd.origin, var_e69cdf73de21fdbd.angles);
    var_c98d428100fb4b03.interact = zm_quest::function_91f9590e98d57ff6(var_e69cdf73de21fdbd.origin, &function_3fdec03c2e21207b, &function_2b45cbe6ae436edd, "extrasmallnohint");
    var_c98d428100fb4b03.interact.noteid = function_74eb926b536dd582(var_e69cdf73de21fdbd);
  }

  foreach(var_e69cdf73de21fdbd in var_42fa6767d56981fa) {
    var_c98d428100fb4b03 = utility::spawn_model(var_e69cdf73de21fdbd.script_noteworthy, var_e69cdf73de21fdbd.origin, var_e69cdf73de21fdbd.angles);
    var_c98d428100fb4b03.interact = zm_quest::function_91f9590e98d57ff6(var_e69cdf73de21fdbd.origin, &function_3fdec03c2e21207b, &function_2b45cbe6ae436edd, "extrasmallnohint");
    var_c98d428100fb4b03.interact.noteid = function_74eb926b536dd582(var_e69cdf73de21fdbd);
  }

  foreach(var_e69cdf73de21fdbd in var_a633b98b0aa4816a) {
    var_c98d428100fb4b03 = utility::spawn_model(var_e69cdf73de21fdbd.script_noteworthy, var_e69cdf73de21fdbd.origin, var_e69cdf73de21fdbd.angles);
    var_c98d428100fb4b03.interact = zm_quest::function_91f9590e98d57ff6(var_e69cdf73de21fdbd.origin, &function_3fdec03c2e21207b, &function_2b45cbe6ae436edd, "extrasmallnohint");
    var_c98d428100fb4b03.interact.noteid = function_74eb926b536dd582(var_e69cdf73de21fdbd);
  }

  var_846c4ef5cdd0e955 = utility::getStruct("step3_statue_blue", "targetname");
  var_3f4a05720e03380c = utility::getStruct("step3_statue_green", "targetname");
  var_9fa7c2825dda9730 = utility::getStruct("step3_statue_red", "targetname");
  level.ruby_mq.var_7ada84406efe743b = utility::spawn_model("t10_decor_statuette_05", var_846c4ef5cdd0e955.origin, var_846c4ef5cdd0e955.angles);
  level.ruby_mq.var_41b3fabaac6f2d46 = utility::spawn_model("t10_decor_statuette_06", var_3f4a05720e03380c.origin, var_3f4a05720e03380c.angles);
  level.ruby_mq.var_5f3072b81b818132 = utility::spawn_model("t10_decor_statuette_06", var_9fa7c2825dda9730.origin, var_9fa7c2825dda9730.angles);
  level utility::flag_wait("ruby_mq_s3_portal_initiated");
  level thread function_66b60d2ba3f1c8d();
}

function private function_74eb926b536dd582(parent_struct) {
  switch (parent_struct.script_noteworthy) {
    case #"hash_63d7cb97b4907ca0":
      return 9;
    case #"hash_63d7d997b49092aa":
      return 11;
    case #"hash_63d7da97b490943d":
      return 10;
    case #"hash_63d7ce97b4908159":
      return 6;
    case #"hash_63d7cc97b4907e33":
      return 8;
    case #"hash_63d7cd97b4907fc6":
      return 7;
    case #"hash_63d7d097b490847f":
      return 4;
    case #"hash_63d7d197b4908612":
      return 3;
    case #"hash_63d7cf97b49082ec":
      return 5;
  }
}

function private function_2b45cbe6ae436edd(interact, player) {
  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_3fdec03c2e21207b(player) {
  self disableplayeruse(player);
  thread function_d2ff91002c7769b2(player);
  thread function_316f23bb0b9c5a83(player);
  player setclientomnvar("ui_immovable_note", self.noteid);
  player utility::delaycall(level.framedurationseconds, &setclientomnvar, "ui_immovable_note", 0);
  player playsoundtoplayer("evt_mq_pickup_document", player);
}

function private function_66b60d2ba3f1c8d() {
  level.ruby_mq.var_7ada84406efe743b.identity = "blue";
  level.ruby_mq.var_7ada84406efe743b.interact = interaction::register_interact(level.ruby_mq.var_7ada84406efe743b.origin, 45, &function_a8f3e73b18ef35ba);
  level.ruby_mq.var_7ada84406efe743b.interact.statue = level.ruby_mq.var_7ada84406efe743b;
  level.ruby_mq.var_7ada84406efe743b.interact.var_653f17b61476daa1 = 0;
  level.ruby_mq.var_7ada84406efe743b.interact sethintonobstruction("show");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level.ruby_mq.var_7ada84406efe743b.interact interaction::function_316e9b54139e4683(&function_110169614ac1c1da);
  } else {
    level.ruby_mq.var_7ada84406efe743b.interact interaction::function_316e9b54139e4683(&function_ea3a214d18c7b843);
  }

  level.ruby_mq.var_41b3fabaac6f2d46.identity = "green";
  level.ruby_mq.var_41b3fabaac6f2d46.interact = interaction::register_interact(level.ruby_mq.var_41b3fabaac6f2d46, 45, &function_a8f3e73b18ef35ba);
  level.ruby_mq.var_41b3fabaac6f2d46.interact.statue = level.ruby_mq.var_41b3fabaac6f2d46;
  level.ruby_mq.var_41b3fabaac6f2d46.interact.var_653f17b61476daa1 = 0;
  level.ruby_mq.var_41b3fabaac6f2d46.interact sethintonobstruction("show");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level.ruby_mq.var_41b3fabaac6f2d46.interact interaction::function_316e9b54139e4683(&function_279e49ed93914017);
  } else {
    level.ruby_mq.var_41b3fabaac6f2d46.interact interaction::function_316e9b54139e4683(&function_ea3a214d18c7b843);
  }

  level.ruby_mq.var_5f3072b81b818132.identity = "red";
  level.ruby_mq.var_5f3072b81b818132.interact = interaction::register_interact(level.ruby_mq.var_5f3072b81b818132, 45, &function_a8f3e73b18ef35ba);
  level.ruby_mq.var_5f3072b81b818132.interact.statue = level.ruby_mq.var_5f3072b81b818132;
  level.ruby_mq.var_5f3072b81b818132.interact.var_653f17b61476daa1 = 0;
  level.ruby_mq.var_5f3072b81b818132.interact sethintonobstruction("show");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level.ruby_mq.var_5f3072b81b818132.interact interaction::function_316e9b54139e4683(&function_dc4c934ec5ecc9c7);
    return;
  }

  level.ruby_mq.var_5f3072b81b818132.interact interaction::function_316e9b54139e4683(&function_ea3a214d18c7b843);
}

function private function_163801d7335284d6() {
  if(zm_quest::function_b0a5181ebe7bb905()) {
    level.ruby_mq.var_bf36b8b778fbad39 = 2;
    level.ruby_mq.var_cda233a53fa2c3e9 = 2;
    level.ruby_mq.var_23e333dbd46bed1e = 2;
  } else {
    level.ruby_mq.var_bf36b8b778fbad39 = randomintrange(1, 3);
    level.ruby_mq.var_cda233a53fa2c3e9 = randomintrange(1, 3);
    level.ruby_mq.var_23e333dbd46bed1e = randomintrange(1, 3);
  }

  level.ruby_mq.var_1db71d790e2f4e9e = 0;
  level.ruby_mq.var_ec289a3fb6bc1ce = 0;
  level.ruby_mq.var_517e00e3f02e6641 = 0;
}

function private function_7ef4b87ff4e2fc4c() {
  level endon(#"game_ended");
  level utility::flag_wait("ruby_mq_s3_portal_initiated");
  var_c99975c669824c17 = ["green_1", "green_2", "green_3"];
  var_c99975c669824c17 = arrayrandomize(var_c99975c669824c17);
  var_9249589cdcea5587 = ["red_1", "red_2", "red_3"];
  var_9249589cdcea5587 = arrayrandomize(var_9249589cdcea5587);
  var_f17043406501e5e0 = ["blue_1", "blue_2", "blue_3"];
  var_f17043406501e5e0 = arrayrandomize(var_f17043406501e5e0);

  while(true) {
    level.ruby_mq.var_82968f365563f93c utility::function_7c10ea82c1e305b8("clue_states", "list");
    wait 4;

    for(i = 0; i < level.ruby_mq.var_bf36b8b778fbad39; i++) {
      level.ruby_mq.var_82968f365563f93c utility::function_7c10ea82c1e305b8("clue_states", var_c99975c669824c17[i]);
      wait 1.75;
    }

    for(i = 0; i < level.ruby_mq.var_cda233a53fa2c3e9; i++) {
      level.ruby_mq.var_82968f365563f93c utility::function_7c10ea82c1e305b8("clue_states", var_9249589cdcea5587[i]);
      wait 1.75;
    }

    for(i = 0; i < level.ruby_mq.var_23e333dbd46bed1e; i++) {
      level.ruby_mq.var_82968f365563f93c utility::function_7c10ea82c1e305b8("clue_states", var_f17043406501e5e0[i]);
      wait 1.75;
    }

    waitframe();
  }
}

function private function_a8f3e73b18ef35ba(player) {
  if(level utility::flag("ruby_mq_bookpuzzle_cooldown")) {
    return;
  }

  if(self.statue utility::ent_flag("moving")) {
    return;
  }

  if(isDefined(zm_quest::function_73720cdf21c3cfd7(#"ruby_mq", #"hash_c5240164b6bf9b37")) && zm_quest::function_73720cdf21c3cfd7(#"ruby_mq", #"hash_c5240164b6bf9b37") == 1) {
    return;
  }

  if(self.var_653f17b61476daa1 >= 2) {
    return;
  }

  if(level.ruby_mq.var_ffee0f8ab24454d2 == 0) {
    level thread function_47ec2a5000e620ae();
    level.ruby_mq.var_ffee0f8ab24454d2 = 1;
  }

  if(self.var_653f17b61476daa1 != 2) {
    self.statue utility::ent_flag_set("moving");
    self.statue thread function_336546f418f14ee6();
    self.var_653f17b61476daa1++;
    self.statue playsoundonmovingent("evt_mq_library_statue_rotate");
  }

  level thread function_b55bf7f238a6c419(self.statue, player);

  if(self.var_653f17b61476daa1 >= 2) {
    if(self.statue.identity == "green") {
      level utility::flag_set("ruby_mq_directed_green_bust_active");
    }

    if(self.statue.identity == "red") {
      level utility::flag_set("ruby_mq_directed_red_bust_active");
    }

    if(self.statue.identity == "blue") {
      level utility::flag_set("ruby_mq_directed_blue_bust_active");
    }

    function_4ef47d3c5c627fb6();
  }
}

function private function_ea3a214d18c7b843(interact, player) {
  if(level utility::flag("ruby_mq_bookpuzzle_cooldown") || level utility::flag("ruby_mq_book_puzzle_solved")) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/book_push", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
}

function private function_279e49ed93914017(interact, player) {
  if(level utility::flag("ruby_mq_bookpuzzle_cooldown") || level utility::flag("ruby_mq_book_puzzle_solved")) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby_post/mq_bust_interact_green", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
}

function private function_dc4c934ec5ecc9c7(interact, player) {
  if(level utility::flag("ruby_mq_bookpuzzle_cooldown") || level utility::flag("ruby_mq_book_puzzle_solved")) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby_post/mq_bust_interact_red", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
}

function private function_110169614ac1c1da(interact, player) {
  if(level utility::flag("ruby_mq_bookpuzzle_cooldown") || level utility::flag("ruby_mq_book_puzzle_solved")) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby_post/mq_bust_interact_blue", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
}

function private function_b55bf7f238a6c419(statue, player) {
  level endon(#"game_ended");
  level.ruby_mq.var_73758fc7f527d6a6 = player;

  if(statue.identity == "green") {
    level.ruby_mq.var_1db71d790e2f4e9e++;
  } else if(statue.identity == "red") {
    level.ruby_mq.var_ec289a3fb6bc1ce++;
  } else if(statue.identity == "blue") {
    level.ruby_mq.var_517e00e3f02e6641++;
  }

  if(level.ruby_mq.var_1db71d790e2f4e9e == level.ruby_mq.var_bf36b8b778fbad39 && level.ruby_mq.var_ec289a3fb6bc1ce == level.ruby_mq.var_cda233a53fa2c3e9 && level.ruby_mq.var_517e00e3f02e6641 == level.ruby_mq.var_23e333dbd46bed1e) {
    iprintlnbold("<dev string:xfa>");

    level notify(#"hash_9730db7dca1d1709");

    if(isDefined(level.ruby_mq.var_3e14ae27fec7bd8c)) {
      level.ruby_mq.var_3e14ae27fec7bd8c hide();
    }

    level utility::flag_set("ruby_mq_book_puzzle_solved");
    function_4ef47d3c5c627fb6();
    var_ae7251844f371dd9 = utility::getStruct("step3_planet", "targetname");
    var_dca2aaae10dbc706 = utility::spawn_model("sat_zm_armillary_sphere_neptune", var_ae7251844f371dd9.origin, var_ae7251844f371dd9.angles);
    playsoundatpos(var_ae7251844f371dd9.origin, "evt_mq_secret_chamber_open");
    earthquake(0.3, 3, statue.origin, 1000);
    playrumbleonposition("artillery_rumble_light", statue.origin);
    interact = interaction::register_interact(var_ae7251844f371dd9.origin, 120, &function_183f4dfdec78a10a);
    interact sethintonobstruction("show");
    interact interaction::function_316e9b54139e4683(&function_e9298fc7fc5f2b4b);
    level thread function_ae169992de6a2a3d();
    level callback::add(#"player_connect", &function_7136422a42f38ae5);
    level thread function_bacd799179fdce4c(player);
    level utility::flag_wait("ruby_mq_book_puzzle_complete");

    if(isDefined(interact)) {
      interact delete();
    }

    if(isDefined(var_dca2aaae10dbc706)) {
      var_dca2aaae10dbc706 delete();
    }
  }
}

function function_7136422a42f38ae5(params) {
  level endon(#"game_ended");
  self waittill(#"spawned_player");
  self.var_923a577cbb254b44 = 0;

  if(self usinggamepad()) {
    self notifyonplayercommand("interacted", "+usereload");
    return;
  }

  self notifyonplayercommand("interacted", "+activate");
}

function private function_bacd799179fdce4c(player) {
  level endon(#"game_ended");
  wait 1;
  level battlechatter_mp::trysaylocalsound(player, #"bc_flavor_player_positive");
}

function private function_bef158157e9f6218() {
  level endon(#"game_ended");
  wait 1;
  level battlechatter_mp::trysaylocalsound(level.ruby_mq.var_73758fc7f527d6a6, #"bc_flavor_player_negative");
}

function private function_ae169992de6a2a3d() {
  level endon(#"game_ended");
  level endon(#"hash_9e22929bf232ff54");
  var_8c2c7df2774237b5 = getEnt("step3_ladder_interact_check", #targetname);

  foreach(player in level.players) {
    player.var_923a577cbb254b44 = 0;

    if(player usinggamepad()) {
      player notifyonplayercommand("interacted", "+usereload");
      continue;
    }

    player notifyonplayercommand("interacted", "+activate");
  }

  while(true) {
    foreach(player in level.players) {
      if(player istouching(var_8c2c7df2774237b5)) {
        if(player.var_923a577cbb254b44 == 0) {
          player.var_923a577cbb254b44 = 1;
          player thread function_108e9a3781984aee();
        }

        continue;
      }

      player.var_923a577cbb254b44 = 0;
    }

    if(level utility::flag("ruby_mq_book_puzzle_complete")) {
      foreach(player in level.players) {
        player.var_923a577cbb254b44 = undefined;
      }

      return;
    }

    waitframe();
  }
}

function private function_108e9a3781984aee() {
  level endon(#"game_ended");
  level endon(#"hash_9e22929bf232ff54");

  while(true) {
    if(self.var_923a577cbb254b44 == 0) {
      return;
    }

    self waittill(#"interacted");

    if(self.var_923a577cbb254b44 == 0) {
      return;
    }

    zm_quest::function_b57dfe9625966b0b(#"hash_cb4790170e1aa821", 0, #"planet", 1);
    zm_quest::function_55fa563df88a2834(#"hash_cb4790170e1aa821", #"planet", 1, self);
    self playsoundtoplayer("uin_zm_common_pickup_item", self);
    thread zm_vo::function_8c1a12974bd11f01(#"hash_779719980b7209ba", #"bc_flavor_player_positive");
    level utility::flag_set("ruby_mq_book_puzzle_complete");
    level callback::remove(#"player_connect", &function_7136422a42f38ae5);

    iprintlnbold("<dev string:x10a>");

    function_4ef47d3c5c627fb6();
    level notify(#"hash_9e22929bf232ff54");
    return;
  }
}

function private function_3494f420f302cd10() {
  level.ruby_mq.Ladder = getEnt("attic_ladder", #targetname);
  level.ruby_mq.var_79a97dd99492282f = getEntArray("ladder_model", #targetname);
  level.ruby_mq.var_3e14ae27fec7bd8c = getEnt("ruby_mq_attic_hatch", #targetname);

  if(isDefined(level.ruby_mq.var_79a97dd99492282f) && isDefined(level.ruby_mq.Ladder) && isDefined(level.ruby_mq.var_3e14ae27fec7bd8c)) {
    foreach(Ladder in level.ruby_mq.var_79a97dd99492282f) {
      Ladder show();
    }

    level.ruby_mq.Ladder show();
    level.ruby_mq.var_3e14ae27fec7bd8c show();
    level.ruby_mq.Ladder solid();
    level.ruby_mq.Ladder disconnectPaths();
  }
}

function private function_183f4dfdec78a10a(player) {
  zm_quest::function_b57dfe9625966b0b(#"hash_cb4790170e1aa821", 0, #"planet", 1);
  zm_quest::function_55fa563df88a2834(#"hash_cb4790170e1aa821", #"planet", 1, player);
  player playsoundtoplayer("uin_zm_common_pickup_item", player);
  player thread zm_vo::function_8c1a12974bd11f01(#"hash_779719980b7209ba", #"bc_flavor_player_positive");
  level utility::flag_set("ruby_mq_book_puzzle_complete");
  self delete();
}

function private function_e9298fc7fc5f2b4b(interact, player) {
  if(zm_quest::function_b0a5181ebe7bb905()) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/pick_up", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_336546f418f14ee6() {
  level endon(#"game_ended");
  self rotateby((0, 20, 0), 0.8);
  self waittill(#"rotatedone");
  utility::ent_flag_clear("moving");
}

function private function_e8f2059a882553d4(var_a3adac353a533631) {
  level endon(#"game_ended");
  self rotateby((0, var_a3adac353a533631 * -1, 0), 0.7);
  self playsoundonmovingent("evt_mq_library_statue_rotate");
  self waittill(#"rotatedone");
}

function private function_47ec2a5000e620ae() {
  level endon(#"hash_9730db7dca1d1709");
  level endon(#"game_ended");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_f9073b9a68fe2fe = 99999;
  } else {
    var_f9073b9a68fe2fe = 18;
  }

  for(i = 1; i < var_f9073b9a68fe2fe; i++) {
    iprintlnbold(i);

    wait 1;
  }

  level thread function_5db4f101d38b5b78();
}

function private function_5db4f101d38b5b78() {
  level.ruby_mq.var_1db71d790e2f4e9e = 0;
  level.ruby_mq.var_ec289a3fb6bc1ce = 0;
  level.ruby_mq.var_517e00e3f02e6641 = 0;

  if(level.ruby_mq.var_7ada84406efe743b.interact.var_653f17b61476daa1 > 0) {
    rotate_angle = level.ruby_mq.var_7ada84406efe743b.interact.var_653f17b61476daa1 * 20;
    level.ruby_mq.var_7ada84406efe743b thread function_e8f2059a882553d4(rotate_angle);
  }

  if(level.ruby_mq.var_5f3072b81b818132.interact.var_653f17b61476daa1 > 0) {
    rotate_angle = level.ruby_mq.var_5f3072b81b818132.interact.var_653f17b61476daa1 * 20;
    level.ruby_mq.var_5f3072b81b818132 thread function_e8f2059a882553d4(rotate_angle);
  }

  if(level.ruby_mq.var_41b3fabaac6f2d46.interact.var_653f17b61476daa1 > 0) {
    rotate_angle = level.ruby_mq.var_41b3fabaac6f2d46.interact.var_653f17b61476daa1 * 20;
    level.ruby_mq.var_41b3fabaac6f2d46 thread function_e8f2059a882553d4(rotate_angle);
  }

  level.ruby_mq.var_7ada84406efe743b.interact.var_653f17b61476daa1 = 0;
  level.ruby_mq.var_41b3fabaac6f2d46.interact.var_653f17b61476daa1 = 0;
  level.ruby_mq.var_5f3072b81b818132.interact.var_653f17b61476daa1 = 0;
  level.ruby_mq.var_ffee0f8ab24454d2 = 0;
  level.ruby_mq.var_73758fc7f527d6a6 = undefined;
  level thread function_bef158157e9f6218();
  level utility::flag_set("ruby_mq_bookpuzzle_cooldown");
  level.ruby_mq.var_d2db6b972a2d813c = zm_round_logic::function_c00961f92fc28240() + 1;
  level callback::add("on_round_start", &function_d63979e776966a8);
  function_4ef47d3c5c627fb6();
}

function private function_d63979e776966a8(params) {
  level callback::remove("on_round_start", &function_d63979e776966a8);
  level.ruby_mq.var_d2db6b972a2d813c = undefined;
  level utility::flag_clear("ruby_mq_bookpuzzle_cooldown");
  function_4ef47d3c5c627fb6();
}

function private function_e1fd91a18a68411d() {
  level endon(#"game_ended");
  level utility::flag_wait("ruby_mq_book_puzzle_complete");
  var_b4a8edcc01776440 = utility::getStruct("step3_neptune_orrey_interact", "targetname");
  var_8111856e6038a8e9 = interaction::register_interact(var_b4a8edcc01776440.origin, 100, &function_76d1d21732851a43);
  var_8111856e6038a8e9 sethintonobstruction("show");
  var_8111856e6038a8e9 interaction::function_316e9b54139e4683(&function_cb3903ab2110d8d6);
  level utility::flag_wait("ruby_mq_neptune_orrey_placed");
  var_8111856e6038a8e9 delete();
}

function private function_76d1d21732851a43(player) {
  level endon(#"game_ended");

  if(level utility::flag("ruby_mq_book_puzzle_complete") && !utility::flag("mq_neptune_interact")) {
    level utility::flag_set("mq_neptune_interact");
    player playsoundtoplayer("evt_mq_neptune_placed_orrey", player);
    var_9f977639601d957 = utility::getStruct("step3_orrey_neptune_orrery", "targetname");
    level.ruby_mq.var_ca2e88320264e8c = utility::spawn_model("sat_zm_armillary_sphere_neptune", var_9f977639601d957.origin, var_9f977639601d957.angles);
    level.ruby_mq.var_ca2e88320264e8c linkTo(level.ruby_mq.var_f038e1dbd59362bb);
    level.ruby_mq.var_ca2e88320264e8c solid();
    level.ruby_mq.var_ca2e88320264e8c setCanDamage(1);
    level.ruby_mq.var_ca2e88320264e8c.health = 999999;
    level.ruby_mq.var_ca2e88320264e8c.var_3908cf964caa93fe = "";
    level.ruby_mq.var_ca2e88320264e8c.var_3908cf964caa93fe = level.ruby_mq.var_c3b8c0b85d909338[2];
    level.ruby_mq.var_ca2e88320264e8c.var_523062e55c1e21c7 = "Neptune";
    level thread function_331de2327e60b394(player);

    iprintlnbold("<dev string:xde>");

    wait 1;
    level thread function_3afdc6d3ab068d49();
    waitframe();
    level utility::flag_set("ruby_mq_neptune_orrey_placed");
    zm_quest::function_4eefe6de31f5ddab(#"ruby_mq", #"hash_c5240164b6bf9b37", 1);
    function_4ef47d3c5c627fb6();
  }
}

function private function_cb3903ab2110d8d6(interact, player) {
  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled && !isDefined(level.ruby_mq.var_ca2e88320264e8c)) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/mq_neptune_pedastal", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_331de2327e60b394(player) {
  level endon(#"game_ended");
  wait 0.5;
  var_db75d3de862ce072 = player_banter::function_3b5ae9db63bad39(#"hash_881304a4b433041e");

  if(var_db75d3de862ce072 == 1) {
    return;
  }

  if(isDefined(player)) {
    player thread zm_vo::function_8c1a12974bd11f01(#"hash_881304a4b433041e", #"bc_flavor_player_positive");
  }
}

function private function_3f328a1fea04aa6() {}

function function_7edad93abae5100e(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait("ruby_mq_s3_portal_initiated");
  level thread function_e1fd91a18a68411d();
  function_4ef47d3c5c627fb6();
}

function function_61e5ab48e99ae179(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    if(isDefined(zm_quest::function_73720cdf21c3cfd7(#"ruby_mq", #"hash_60d547e22f4daf81")) && zm_quest::function_73720cdf21c3cfd7(#"ruby_mq", #"hash_60d547e22f4daf81") == 1) {
      level utility::flag_set("ruby_mq_orrey_all_planets_set");
    }

    level thread function_e1fd91a18a68411d();
  }
}

function private function_a95f98e6e4f3541a() {
  var_908228be755e9ea8 = utility::getStructArray("step3_orrey_clue_paper", "targetname");
  var_e09a72bba31978c5 = utility::getStructArray("step3_orrey_clue_alpha_1", "targetname");
  var_e09a6fbba319722c = utility::getStructArray("step3_orrey_clue_alpha_2", "targetname");
  var_908228be755e9ea8 = arrayrandomize(var_908228be755e9ea8);

  foreach(struct in var_908228be755e9ea8) {
    foreach(var_24d4e5eb0ddb2eb7 in var_e09a72bba31978c5) {
      if(struct.script_noteworthy == var_24d4e5eb0ddb2eb7.script_noteworthy) {
        struct.var_49c325d9d5110c08 = var_24d4e5eb0ddb2eb7;
      }
    }

    foreach(var_24d4e6eb0ddb30ea in var_e09a6fbba319722c) {
      if(struct.script_noteworthy == var_24d4e6eb0ddb30ea.script_noteworthy) {
        struct.var_49c328d9d51112a1 = var_24d4e6eb0ddb30ea;
      }
    }
  }

  level.ruby_mq.var_56086119a3943bd8 = [];
  level.ruby_mq.var_c3b8c0b85d909338 = ["NE", "NW", "SE", "SW"];
  level.ruby_mq.var_c3b8c0b85d909338 = arrayrandomize(level.ruby_mq.var_c3b8c0b85d909338);
  var_9705bc81e8bd828c = level.ruby_mq.var_c3b8c0b85d909338[0];
  var_e660046e6d90f776 = level.ruby_mq.var_c3b8c0b85d909338[1];
  var_4b30febd2cc1570 = level.ruby_mq.var_c3b8c0b85d909338[2];
  var_a8896eedcdf19ebe = utility::spawn_model("sat_zm_note_planet_sketches_mars_01", var_908228be755e9ea8[0].origin, var_908228be755e9ea8[0].angles);
  var_14097c1f3e0d2c6d = function_16c8ec8bf9eafbeb(var_9705bc81e8bd828c);
  function_48dd78d393a36e6b(var_908228be755e9ea8[0], var_14097c1f3e0d2c6d);
  var_f0ae506eb524ae9c = utility::spawn_model("sat_zm_note_planet_sketches_saturn_01", var_908228be755e9ea8[1].origin, var_908228be755e9ea8[1].angles);
  var_3982bb698ed4070f = function_16c8ec8bf9eafbeb(var_e660046e6d90f776);
  function_48dd78d393a36e6b(var_908228be755e9ea8[1], var_3982bb698ed4070f);
  var_240bc64483694b9a = utility::spawn_model("sat_zm_note_planet_sketches_neptune_01", var_908228be755e9ea8[2].origin, var_908228be755e9ea8[2].angles);
  var_cae14e9376618779 = function_16c8ec8bf9eafbeb(var_4b30febd2cc1570);
  function_48dd78d393a36e6b(var_908228be755e9ea8[2], var_cae14e9376618779);
}

function private function_48dd78d393a36e6b(loc, var_3d3dcc197c296e33) {
  basestring = "sat_zm_note_planet_alphabet_";
  newstring = basestring + var_3d3dcc197c296e33[0];
  var_82fefc823a4c77a6 = utility::spawn_model(newstring, loc.var_49c325d9d5110c08.origin, loc.var_49c325d9d5110c08.angles);
  newstring = basestring + var_3d3dcc197c296e33[1];
  var_82fefc823a4c77a6 = utility::spawn_model(newstring, loc.var_49c328d9d51112a1.origin, loc.var_49c328d9d51112a1.angles);
}

function private function_16c8ec8bf9eafbeb(direction) {
  switch (direction) {
    case #"hash_fa92edf6bdb724dc":
      return ["north", "east"];
    case #"hash_fa92dff6bdb70ed2":
      return ["north", "west"];
    case #"hash_fab591f6bdd26a85":
      return ["south", "east"];
    case #"hash_fab59ff6bdd2808f":
      return ["south", "west"];
  }
}

function private function_49a1dfc2b068c429() {
  var_73a97a0894b41e16 = utility::getStruct("step3_orrey_earth_arm", "targetname");
  var_78a2f02d84ff2111 = utility::getStruct("step3_orrey_jupiter_arm", "targetname");
  var_d652199a7071500d = utility::getStruct("step3_orrey_mercury_arm", "targetname");
  var_524e8fc365408252 = utility::getStruct("step3_orrey_uranus_arm", "targetname");
  var_a5e9f0f0550ff885 = utility::getStruct("step3_orrey_venus_arm", "targetname");
  level.ruby_mq.var_1b408287bd9abd2c = utility::spawn_model("sat_zm_armillary_sphere_earth_arm", var_73a97a0894b41e16.origin, var_73a97a0894b41e16.angles);
  level.ruby_mq.var_ca6b9abf1eb24463 = utility::spawn_model("sat_zm_armillary_sphere_jupiter_arm", var_78a2f02d84ff2111.origin, var_78a2f02d84ff2111.angles);
  level.ruby_mq.var_98a48f5ca9a7f9cb = utility::spawn_model("sat_zm_armillary_sphere_mercury_arm", var_d652199a7071500d.origin, var_d652199a7071500d.angles);
  level.ruby_mq.var_d59e209e01d3b084 = utility::spawn_model("sat_zm_armillary_sphere_uranus_arm", var_524e8fc365408252.origin, var_524e8fc365408252.angles);
  level.ruby_mq.var_515b15d5da6e6c1b = utility::spawn_model("sat_zm_armillary_sphere_venus_arm", var_a5e9f0f0550ff885.origin, var_a5e9f0f0550ff885.angles);
  var_caf89de59df467ae = utility::getStruct("step3_orrey_earth_orrery", "targetname");
  var_e592f3091924c2cf = utility::getStruct("step3_orrey_jupiter_orrery", "targetname");
  var_e49b23e40b72ab6b = utility::getStruct("step3_orrey_mercury_orrery", "targetname");
  var_66668115217033fa = utility::getStruct("step3_orrey_uranus_orrery", "targetname");
  var_e1e241fe161416a3 = utility::getStruct("step3_orrey_venus_orrery", "targetname");
  var_d8107433e72363fa = utility::spawn_model("sat_zm_armillary_sphere_earth", var_caf89de59df467ae.origin, var_caf89de59df467ae.angles);
  var_6c31c8b3b066b1e3 = utility::spawn_model("sat_zm_armillary_sphere_jupiter", var_e592f3091924c2cf.origin, var_e592f3091924c2cf.angles);
  var_e38f3002fe3713eb = utility::spawn_model("sat_zm_armillary_sphere_mercury", var_e49b23e40b72ab6b.origin, var_e49b23e40b72ab6b.angles);
  var_dbf18f27bcf76f32 = utility::spawn_model("sat_zm_armillary_sphere_uranus", var_66668115217033fa.origin, var_66668115217033fa.angles);
  var_a07d25b05dc8803b = utility::spawn_model("sat_zm_armillary_sphere_venus", var_e1e241fe161416a3.origin, var_e1e241fe161416a3.angles);
  var_d8107433e72363fa linkTo(level.ruby_mq.var_1b408287bd9abd2c);
  var_6c31c8b3b066b1e3 linkTo(level.ruby_mq.var_ca6b9abf1eb24463);
  var_e38f3002fe3713eb linkTo(level.ruby_mq.var_98a48f5ca9a7f9cb);
  var_dbf18f27bcf76f32 linkTo(level.ruby_mq.var_d59e209e01d3b084);
  var_a07d25b05dc8803b linkTo(level.ruby_mq.var_515b15d5da6e6c1b);
  var_39d7203d8ee40699 = utility::getStruct("step3_orrey_neptune_arm", "targetname");
  var_4ded2d4c68a2a511 = utility::getStruct("step3_orrey_mars_arm", "targetname");
  var_8309997e3e027c3f = utility::getStruct("step3_orrey_saturn_arm", "targetname");
  var_48120fefd38beecf = utility::getStruct("step3_orrey_mars_orrery", "targetname");
  var_cfc8230383700ab9 = utility::getStruct("step3_orrey_saturn_orrery", "targetname");
  level.ruby_mq.var_f038e1dbd59362bb = utility::spawn_model("sat_zm_armillary_sphere_neptune_arm", var_39d7203d8ee40699.origin, var_39d7203d8ee40699.angles);
  level.ruby_mq.var_e69964c573e29481 = utility::spawn_model("sat_zm_armillary_sphere_saturn_arm", var_8309997e3e027c3f.origin, var_8309997e3e027c3f.angles);
  level.ruby_mq.var_c0ef494be860cf7 = utility::spawn_model("sat_zm_armillary_sphere_mars_arm", var_4ded2d4c68a2a511.origin, var_4ded2d4c68a2a511.angles);
  level.ruby_mq.var_cd10956a745e14c1 = utility::spawn_model("sat_zm_armillary_sphere_saturn", var_cfc8230383700ab9.origin, var_cfc8230383700ab9.angles);
  level.ruby_mq.var_c747b3ab78dc86e7 = utility::spawn_model("sat_zm_armillary_sphere_mars", var_48120fefd38beecf.origin, var_48120fefd38beecf.angles);
  level.ruby_mq.var_cd10956a745e14c1 linkTo(level.ruby_mq.var_e69964c573e29481);
  level.ruby_mq.var_c747b3ab78dc86e7 linkTo(level.ruby_mq.var_c0ef494be860cf7);
}

function private function_4555ce932526ef5f() {
  level.ruby_mq.var_c747b3ab78dc86e7 solid();
  level.ruby_mq.var_c747b3ab78dc86e7 setCanDamage(1);
  level.ruby_mq.var_c747b3ab78dc86e7.health = 999999;
  level.ruby_mq.var_c747b3ab78dc86e7.var_3908cf964caa93fe = "";
  level.ruby_mq.var_c747b3ab78dc86e7.var_523062e55c1e21c7 = "Mars";
  level.ruby_mq.var_c747b3ab78dc86e7 thread function_a0fc16f9aeacf0f5();
  level.ruby_mq.var_cd10956a745e14c1 solid();
  level.ruby_mq.var_cd10956a745e14c1 setCanDamage(1);
  level.ruby_mq.var_cd10956a745e14c1.health = 999999;
  level.ruby_mq.var_cd10956a745e14c1.var_3908cf964caa93fe = "";
  level.ruby_mq.var_cd10956a745e14c1.var_523062e55c1e21c7 = "Saturn";
  level.ruby_mq.var_cd10956a745e14c1 thread function_a0fc16f9aeacf0f5();
  level thread function_17255bd81237627f();
  level thread function_b402ba126f781f13();
  level thread function_803f2ed04cad8111();
  level.ruby_mq.var_ca2e88320264e8c thread function_a0fc16f9aeacf0f5();
  level thread function_e45c03420d69ee9f();
}

function private function_3afdc6d3ab068d49() {
  level endon(#"game_ended");

  if(isDefined(zm_quest::function_73720cdf21c3cfd7(#"ruby_mq", #"hash_28ff14d33eab4a66")) && zm_quest::function_73720cdf21c3cfd7(#"ruby_mq", #"hash_28ff14d33eab4a66") == 1) {} else {
    level thread function_564c4f699246b12d();
  }

  var_39d7203d8ee40699 = utility::getStruct("step3_orrey_neptune_arm_finalpos", "targetname");
  var_4ded2d4c68a2a511 = utility::getStruct("step3_orrey_mars_arm_finalpos", "targetname");
  var_8309997e3e027c3f = utility::getStruct("step3_orrey_saturn_arm_finalpos", "targetname");
  level.ruby_mq.var_f038e1dbd59362bb playsoundonmovingent("evt_mq_orrery_reset");
  level.ruby_mq.var_f038e1dbd59362bb rotateTo(var_39d7203d8ee40699.angles, 6, 1, 3.5);
  level.ruby_mq.var_c0ef494be860cf7 rotateTo(var_4ded2d4c68a2a511.angles, 6, 1, 3);
  level.ruby_mq.var_e69964c573e29481 rotateTo(var_8309997e3e027c3f.angles, 5, 1, 3.5);
  level.ruby_mq.var_f038e1dbd59362bb waittill(#"rotatedone");

  if(isDefined(zm_quest::function_73720cdf21c3cfd7(#"ruby_mq", #"hash_28ff14d33eab4a66")) && zm_quest::function_73720cdf21c3cfd7(#"ruby_mq", #"hash_28ff14d33eab4a66") == 1) {
    return;
  }

  level thread function_4555ce932526ef5f();
}

function private function_564c4f699246b12d() {
  level endon(#"game_ended");
  wait 1;
  zm_quest::function_8934bb2a9028bdc5();
  level thread zm_quest::function_d5ef98341fd6a057([#"hash_ab5756c0cd8e9db6"]);
}

function private function_e45c03420d69ee9f() {
  level endon(#"game_ended");
  level endon(#"hash_4ac23c0f5bfc5ba8");

  while(true) {
    level.ruby_mq.var_ca2e88320264e8c waittill(#"damage", idamage, eattacker, vhitdir, var_8bc0ee7f93665fd1, smeansofdeath, modelname, tagname, partname, idflags, objweapon);

    if(isPlayer(eattacker)) {
      if(isDefined(level.ruby_mq.var_ca2e88320264e8c)) {
        level.ruby_mq.var_ca2e88320264e8c playsoundonmovingent("evt_mq_planet_impact_hit");
        player = eattacker;
        var_eb11c439111328b9 = 25;

        if(objweapon.classname == "sniper" || objweapon.basename == "sat_ww_raygunmark2_mp" || objweapon.basename == "sat_ww_raygun_mp" || smeansofdeath == "MOD_EXPLOSIVE_BULLET" || smeansofdeath == "MOD_PROJECTILE" || smeansofdeath == "MOD_PROJECTILE_SPLASH" || smeansofdeath == "MOD_EXPLOSIVE") {
          var_eb11c439111328b9 = 50;
        } else {
          var_eb11c439111328b9 = 25;
        }

        var_7cccc23e008520b5 = anglesToForward(level.ruby_mq.var_ca2e88320264e8c.angles);
        var_9d0c2cc3d2a2e43f = level.ruby_mq.var_ca2e88320264e8c.origin - player.origin;
        dot = vectordot(var_7cccc23e008520b5, var_9d0c2cc3d2a2e43f);

        if(dot < 0) {
          level.ruby_mq.var_f038e1dbd59362bb rotateby((0, var_eb11c439111328b9, 0), 2, 0.25, 1.75);
        } else {
          level.ruby_mq.var_f038e1dbd59362bb rotateby((0, var_eb11c439111328b9 * -1, 0), 2, 0.25, 1.75);
        }

        level.ruby_mq.var_f038e1dbd59362bb waittill(#"rotatedone");
        level.ruby_mq.var_ca2e88320264e8c thread function_a0fc16f9aeacf0f5();
      }
    }
  }
}

function private function_b402ba126f781f13() {
  level endon(#"game_ended");
  level endon(#"hash_4ac23c0f5bfc5ba8");

  while(true) {
    level.ruby_mq.var_c747b3ab78dc86e7 waittill(#"damage", idamage, eattacker, vhitdir, var_8bc0ee7f93665fd1, smeansofdeath, modelname, tagname, partname, idflags, objweapon);

    if(isPlayer(eattacker)) {
      if(isDefined(level.ruby_mq.var_c0ef494be860cf7)) {
        level.ruby_mq.var_c747b3ab78dc86e7 playsoundonmovingent("evt_mq_planet_impact_hit");
        player = eattacker;
        var_eb11c439111328b9 = 25;

        if(objweapon.classname == "sniper" || objweapon.basename == "sat_ww_raygunmark2_mp" || objweapon.basename == "sat_ww_raygun_mp" || smeansofdeath == "MOD_EXPLOSIVE_BULLET" || smeansofdeath == "MOD_PROJECTILE" || smeansofdeath == "MOD_PROJECTILE_SPLASH" || smeansofdeath == "MOD_EXPLOSIVE") {
          var_eb11c439111328b9 = 50;
        } else {
          var_eb11c439111328b9 = 25;
        }

        var_e21cf52b4a086279 = anglesToForward(level.ruby_mq.var_c747b3ab78dc86e7.angles);
        var_b4df8a9f4c42718b = level.ruby_mq.var_c747b3ab78dc86e7.origin - player.origin;
        dot = vectordot(var_e21cf52b4a086279, var_b4df8a9f4c42718b);

        if(dot < 0) {
          level.ruby_mq.var_c0ef494be860cf7 rotateby((0, var_eb11c439111328b9, 0), 1.5, 0.25, 1.25);
        } else {
          level.ruby_mq.var_c0ef494be860cf7 rotateby((0, var_eb11c439111328b9 * -1, 0), 1.5, 0.25, 1.25);
        }

        level.ruby_mq.var_c0ef494be860cf7 waittill(#"rotatedone");
        level.ruby_mq.var_c747b3ab78dc86e7 thread function_a0fc16f9aeacf0f5();
      }
    }
  }
}

function private function_803f2ed04cad8111() {
  level endon(#"game_ended");
  level endon(#"hash_4ac23c0f5bfc5ba8");

  while(true) {
    level.ruby_mq.var_cd10956a745e14c1 waittill(#"damage", idamage, eattacker, vhitdir, var_8bc0ee7f93665fd1, smeansofdeath, modelname, tagname, partname, idflags, objweapon);

    if(isPlayer(eattacker)) {
      if(isDefined(level.ruby_mq.var_e69964c573e29481)) {
        level.ruby_mq.var_e69964c573e29481 playsoundonmovingent("evt_mq_planet_impact_hit");
        player = eattacker;
        var_eb11c439111328b9 = 25;

        if(objweapon.classname == "sniper" || objweapon.basename == "sat_ww_raygunmark2_mp" || objweapon.basename == "sat_ww_raygun_mp" || smeansofdeath == "MOD_EXPLOSIVE_BULLET" || smeansofdeath == "MOD_PROJECTILE" || smeansofdeath == "MOD_PROJECTILE_SPLASH" || smeansofdeath == "MOD_EXPLOSIVE") {
          var_eb11c439111328b9 = 50;
        } else {
          var_eb11c439111328b9 = 25;
        }

        var_2a57210b321485b7 = anglesToForward(level.ruby_mq.var_cd10956a745e14c1.angles);
        var_ca4e63fe81fef625 = level.ruby_mq.var_cd10956a745e14c1.origin - player.origin;
        dot = vectordot(var_2a57210b321485b7, var_ca4e63fe81fef625);

        if(dot > 0) {
          level.ruby_mq.var_e69964c573e29481 rotateby((0, var_eb11c439111328b9, 0), 2, 0.25, 1.75);
        } else {
          level.ruby_mq.var_e69964c573e29481 rotateby((0, var_eb11c439111328b9 * -1, 0), 2, 0.25, 1.75);
        }

        level.ruby_mq.var_e69964c573e29481 waittill(#"rotatedone");
        level.ruby_mq.var_cd10956a745e14c1 thread function_a0fc16f9aeacf0f5();
      }
    }
  }
}

function private function_17255bd81237627f() {
  level.ruby_mq.var_4617374d4672076e = getEnt("step3_northeast", "targetname");
  level.ruby_mq.var_4617254d4671dfd8 = getEnt("step3_northwest", "targetname");
  level.ruby_mq.var_466b254d46ceb6cd = getEnt("step3_southwest", "targetname");
  level.ruby_mq.var_466b134d46ce8f37 = getEnt("step3_southeast", "targetname");
  level.ruby_mq.var_c747b3ab78dc86e7.var_3908cf964caa93fe = level.ruby_mq.var_c3b8c0b85d909338[0];
  level.ruby_mq.var_cd10956a745e14c1.var_3908cf964caa93fe = level.ruby_mq.var_c3b8c0b85d909338[1];
}

function private function_a0fc16f9aeacf0f5() {
  if(self.var_3908cf964caa93fe == "NE" && isDefined(level.ruby_mq.var_4617374d4672076e)) {
    if(self istouching(level.ruby_mq.var_4617374d4672076e)) {
      thread function_2943550d93a64120();
    } else if(!self istouching(level.ruby_mq.var_4617374d4672076e)) {
      thread function_d91598c056527f79();
    }
  }

  if(self.var_3908cf964caa93fe == "NW" && isDefined(level.ruby_mq.var_4617254d4671dfd8)) {
    if(self istouching(level.ruby_mq.var_4617254d4671dfd8)) {
      thread function_2943550d93a64120();
    } else if(!self istouching(level.ruby_mq.var_4617254d4671dfd8)) {
      thread function_d91598c056527f79();
    }
  }

  if(self.var_3908cf964caa93fe == "SE" && isDefined(level.ruby_mq.var_466b134d46ce8f37)) {
    if(self istouching(level.ruby_mq.var_466b134d46ce8f37)) {
      thread function_2943550d93a64120();
    } else if(!self istouching(level.ruby_mq.var_466b134d46ce8f37)) {
      thread function_d91598c056527f79();
    }
  }

  if(self.var_3908cf964caa93fe == "SW" && isDefined(level.ruby_mq.var_466b254d46ceb6cd)) {
    if(self istouching(level.ruby_mq.var_466b254d46ceb6cd)) {
      thread function_2943550d93a64120();
      return;
    }

    if(!self istouching(level.ruby_mq.var_466b254d46ceb6cd)) {
      thread function_d91598c056527f79();
    }
  }
}

function private function_2943550d93a64120() {
  iprintlnbold("<dev string:x11c>");

  if(!level utility::flag("ruby_mq_orrey_neptune_set") && self.var_523062e55c1e21c7 == "Neptune") {
    level utility::flag_set("ruby_mq_orrey_neptune_set");
  }

  if(!level utility::flag("ruby_mq_orrey_mars_set") && self.var_523062e55c1e21c7 == "Mars") {
    level utility::flag_set("ruby_mq_orrey_mars_set");
  }

  if(!level utility::flag("ruby_mq_orrey_saturn_set") && self.var_523062e55c1e21c7 == "Saturn") {
    level utility::flag_set("ruby_mq_orrey_saturn_set");
  }

  if(level utility::flag("ruby_mq_orrey_saturn_set") && level utility::flag("ruby_mq_orrey_mars_set") && level utility::flag("ruby_mq_orrey_neptune_set")) {
    if(!level utility::flag("ruby_mq_orrey_all_planets_set")) {
      level utility::flag_set("ruby_mq_orrey_all_planets_set");
      zm_quest::function_4eefe6de31f5ddab(#"ruby_mq", #"hash_60d547e22f4daf81", 1);
      function_4ef47d3c5c627fb6();
    }
  }
}

function private function_d91598c056527f79() {
  if(level utility::flag("ruby_mq_orrey_neptune_set") && self.var_523062e55c1e21c7 == "Neptune") {
    level utility::flag_clear("ruby_mq_orrey_neptune_set");

    iprintlnbold("<dev string:x131>");
  }

  if(level utility::flag("ruby_mq_orrey_mars_set") && self.var_523062e55c1e21c7 == "Mars") {
    level utility::flag_clear("ruby_mq_orrey_mars_set");

    iprintlnbold("<dev string:x131>");
  }

  if(level utility::flag("ruby_mq_orrey_saturn_set") && self.var_523062e55c1e21c7 == "Saturn") {
    level utility::flag_clear("ruby_mq_orrey_saturn_set");

    iprintlnbold("<dev string:x131>");
  }

  if(level utility::flag("ruby_mq_orrey_saturn_set") && level utility::flag("ruby_mq_orrey_mars_set") && level utility::flag("ruby_mq_orrey_neptune_set")) {
    level utility::flag_set("ruby_mq_orrey_all_planets_set");
    zm_quest::function_4eefe6de31f5ddab(#"ruby_mq", #"hash_60d547e22f4daf81", 1);
  } else if(isDefined(level utility::flag("ruby_mq_orrey_all_planets_set"))) {
    level utility::flag_clear("ruby_mq_orrey_all_planets_set");
    zm_quest::function_4eefe6de31f5ddab(#"ruby_mq", #"hash_60d547e22f4daf81", 0);
  }

  function_4ef47d3c5c627fb6();
}

function private function_321b2d609c9e6819(dist) {
  level.ruby_mq endon(#"hash_c2e89c89daea2436");
  level endon(#"game_ended");

  while(true) {
    self rotateby((0, dist, 0), 0.1);
    waitframe();
  }
}

function private function_7f1ea76bb9c3cb3b() {}

function function_e0386a29059b33f2(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  function_4ef47d3c5c627fb6();
  level utility::flag_wait("ruby_mq_s3_orrery_defend_success");
}

function function_e71c6a59bfc4b193(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("ruby_mq_s3_mars_coord_entered");
    level utility::flag_set("ruby_mq_neptune_orrey_placed");
    level utility::flag_set("ruby_mq_orrey_all_planets_set");
    level utility::flag_set("ruby_mq_s3_orrery_defend_success");
    level utility::flag_set("open_mars_portal");
    level utility::flag_set("tp_players_complete");
    level utility::flag_set("enable_mars_zones");
    level utility::flag_set("ruby_mq_book_puzzle_solved");
    level utility::flag_set("ruby_mq_book_puzzle_complete");
    level utility::flag_set("ruby_mq_directed_green_bust_active");
    level utility::flag_set("ruby_mq_directed_red_bust_active");
    level utility::flag_set("ruby_mq_directed_blue_bust_active");
    level thread function_9b19e51267e4afd4();
    level thread function_34adbf3e121b79a1();
    level.ruby_mq.var_82968f365563f93c utility::function_7c10ea82c1e305b8("machine_states", "ready");
    level.ruby_mq.var_82968f365563f93c setscriptablepartstate("complete", "on");
    activateworldevent("we_lgt_teleporter_orrery");
    level.ruby_mq.var_9309ede5ccf543a5 utility::function_7c10ea82c1e305b8("idle", "idle");

    if(isDefined(level.ruby_mq.var_2f58b2bc7556d331)) {
      level.ruby_mq.var_2f58b2bc7556d331.var_4da413b0a4ba22ba delete();
      level.ruby_mq.var_2f58b2bc7556d331 delete();
    }

    level.ruby_mq.var_d1e5e0a4699080e6 utility::function_7c10ea82c1e305b8("energy", "fade");
    waitframe();
    level.ruby_mq.var_d1e5e0a4699080e6 utility::function_7c10ea82c1e305b8("energy", "off");

    if(level callback::exists("zm_sat_exfil_vote_initiated", &function_f89470cf5c74f425)) {
      level callback::remove("zm_sat_exfil_vote_initiated", &function_f89470cf5c74f425);
    }
  }

  level thread zm_quest::function_ad7936cf139a7fd7(15);
  level.var_18cae6c63b0f0662 = 1;
}

function function_9b19e51267e4afd4() {
  level endon(#"game_ended");
  level.var_eafbf349af925860 solid();
  level.var_eafbf349af925860 connectpaths();
  level.var_eafbf349af925860 linkTo(level.ruby_mq.var_f8432b841b23ab57);
  level.ruby_mq.var_9309ede5ccf543a5 utility::function_7c10ea82c1e305b8("fail", "off");
  level.ruby_mq.var_f8432b841b23ab57.var_6d1f4eea7a61cb99 utility::function_7c10ea82c1e305b8("fail", "off");
  level.ruby_mq.var_f8432b841b23ab57 moveTo(level.ruby_mq.var_f8432b841b23ab57.origin + (0, 0, 195), 3.5, 0.25, 0.25);
  wait 0.5;
  level.ruby_mq.var_9309ede5ccf543a5 utility::function_7c10ea82c1e305b8("buildup", "buildup");
  wait 3.1;
  level.ruby_mq.var_9309ede5ccf543a5 utility::function_7c10ea82c1e305b8("buildup", "off");
}

function spawn_portal() {
  s_portal = utility::getStruct("step3_portal_base", "targetname");
  var_f9c8ecb2071774f9 = utility::getStruct("step3_portal_cap", "targetname");
  var_82f1e1d05dc7c1ef = utility::getStruct("step3_portal_dmg_point", "targetname");
  level.ruby_mq.var_9309ede5ccf543a5 = spawnscriptable(%"sat_zm_ruby_mq_portal", s_portal.origin, s_portal.angles);
  level.ruby_mq.var_d1e5e0a4699080e6 = spawnscriptable(%"sat_zm_ruby_mq_portal_energy", var_82f1e1d05dc7c1ef.origin, var_82f1e1d05dc7c1ef.angles);
  level.ruby_mq.var_f8432b841b23ab57 = utility::spawn_model(%"sat_zm_teleporter_cap", var_f9c8ecb2071774f9.origin, var_f9c8ecb2071774f9.angles);
  level.ruby_mq.var_f8432b841b23ab57.var_6d1f4eea7a61cb99 = spawnscriptable(%"sat_zm_ruby_mq_portal_top", var_f9c8ecb2071774f9.origin, var_f9c8ecb2071774f9.angles);
  level.ruby_mq.var_f8432b841b23ab57.var_6d1f4eea7a61cb99 utility::scriptable_setparententity(level.ruby_mq.var_f8432b841b23ab57);
  level.ruby_mq.var_f8432b841b23ab57.var_8e30e0b90b9b9caa = level.ruby_mq.var_f8432b841b23ab57.origin;
}

function function_4adf1ae09b36f207() {
  level endon(#"game_ended");
  level.var_eafbf349af925860 solid();
  level.var_eafbf349af925860 connectpaths();
  level.var_eafbf349af925860 linkTo(level.ruby_mq.var_f8432b841b23ab57);
  level.ruby_mq.var_9309ede5ccf543a5 utility::function_7c10ea82c1e305b8("fail", "off");
  level.ruby_mq.var_f8432b841b23ab57.var_6d1f4eea7a61cb99 utility::function_7c10ea82c1e305b8("fail", "off");
  level.ruby_mq.var_f8432b841b23ab57 moveTo(level.ruby_mq.var_f8432b841b23ab57.origin + (0, 0, 195), 3.5, 0.25, 0.25);
  wait 0.5;
  level.ruby_mq.var_9309ede5ccf543a5 utility::function_7c10ea82c1e305b8("buildup", "buildup");
  wait 3.1;
  level.ruby_mq.var_9309ede5ccf543a5 utility::function_7c10ea82c1e305b8("buildup", "off");
  level.ruby_mq.var_f8432b841b23ab57.var_6d1f4eea7a61cb99 setscriptablepartstate("formation", "on");
  level.ruby_mq.var_d1e5e0a4699080e6 utility::function_7c10ea82c1e305b8("energy", "on");
}

function function_78ffb6035d984ce2() {
  level endon(#"game_ended");
  playsoundatpos(level.ruby_mq.var_f8432b841b23ab57.origin, "evt_mq_portal_despawn");
  level.ruby_mq.var_d1e5e0a4699080e6 utility::function_7c10ea82c1e305b8("energy", "fade");
  level.ruby_mq.var_f8432b841b23ab57.var_6d1f4eea7a61cb99 setscriptablepartstate("formation", "off");
  level.ruby_mq.var_9309ede5ccf543a5 utility::function_7c10ea82c1e305b8("buildup", "buildup");
  level.ruby_mq.var_f8432b841b23ab57 moveTo(level.ruby_mq.var_f8432b841b23ab57.var_8e30e0b90b9b9caa, 2.5, 0.25, 0.25);
  level.ruby_mq.var_f8432b841b23ab57 waittill(#"movedone");
  level.ruby_mq.var_9309ede5ccf543a5 utility::function_7c10ea82c1e305b8("buildup", "off");
  level.ruby_mq.var_9309ede5ccf543a5 utility::function_7c10ea82c1e305b8("fail", "on");
  level.ruby_mq.var_f8432b841b23ab57.var_6d1f4eea7a61cb99 setscriptablepartstate("fail", "on");
  level.var_eafbf349af925860 notsolid();
  level.var_eafbf349af925860 connectpaths();
}

function function_34adbf3e121b79a1() {
  level.ruby_mq endon(#"hash_c2e89c89daea2436");
  level endon(#"game_ended");

  while(true) {
    level.ruby_mq.var_f8432b841b23ab57 rotateby((0, 3, 0), 0.1);
    waitframe();
  }
}

function private function_edfb277847aaeb25() {
  level endon(#"game_ended");
  level utility::flag_wait("zm_init_done");
  level utility::flag_wait("begin_round_logic");
  level.ruby_mq.var_a86e452329d24960 = getEntArray("step3_lockdown_collision", #targetname);

  if(!isDefined(level.ruby_mq.var_a86e452329d24960)) {
    return;
  }

  foreach(col in level.ruby_mq.var_a86e452329d24960) {
    col connectpaths();
    col notsolid();
  }
}

function private function_2047d26f7cbc6f8c() {
  level endon(#"game_ended");
  var_e6463a9524897ae4 = utility::getStruct("step3_portal_computer", "targetname");
  level.ruby_mq.var_82968f365563f93c = spawnscriptable(%"sat_zm_ruby_mq_portal_machine", var_e6463a9524897ae4.origin, var_e6463a9524897ae4.angles);
  level.ruby_mq.var_82968f365563f93c utility::function_7c10ea82c1e305b8("model", "on");
  level.ruby_mq.var_82968f365563f93c utility::function_7c10ea82c1e305b8("machine_states", "off");
  var_4455616196599590 = utility::getStruct("step3_perfusion_connect_off", "targetname");
  level.ruby_mq.var_31ab07dce74045f5 = utility::spawn_model("sat_zm_perfusion_machine_wire_01_unconnect", var_4455616196599590.origin, var_4455616196599590.angles);
  level utility::flag_wait("ruby_mq_s3_portal_initiated");
  level thread function_e1ebea7d6fa64883(var_e6463a9524897ae4);
}

function private function_e1ebea7d6fa64883(var_e6463a9524897ae4) {
  level endon(#"game_ended");
  var_7f9862f72d648496 = interaction::register_interact(var_e6463a9524897ae4.origin, 100, &function_a510318eae101433);
  var_7f9862f72d648496 sethintonobstruction("show");
  var_7f9862f72d648496 interaction::function_316e9b54139e4683(&function_aae081b7692adbf8);
  level.ruby_mq.var_e36e6d8a8474d939 = 0;
  level.ruby_mq.var_13b373d6d3c7341e = 0;
  level.ruby_mq.var_97df3eb3ff3348d8 = [];
  level._effect["mars_spl_zombie"] = loadfxasset("vfx_t10_gameplay_zm_ai_zmb_elec_tornado");
  level.ruby_mq.var_7aa904e1275e0970 = getEnt("step3_portal_dmg_watcher", "targetname");
  level utility::flag_wait("ruby_mq_s3_orrery_defend_success");
  var_7f9862f72d648496 delete();
}

function private function_a510318eae101433(player) {
  if(level utility::flag("ruby_mq_orrey_neptune_set") && level utility::flag("ruby_mq_orrey_mars_set") && level utility::flag("ruby_mq_orrey_saturn_set") && level utility::flag("ruby_mq_s3_mars_coord_entered") && !level utility::flag("ruby_mq_portal_rebooting") && !level utility::flag("ruby_mq_orrey_defend_cooldown")) {
    level notify(#"hash_4ac23c0f5bfc5ba8");
    level utility::flag_set("ruby_mq_orrey_puzzle_complete");
  }

  if(level utility::flag("ruby_mq_orrey_puzzle_complete") && !level utility::flag("ruby_mq_portal_rebooting") && !level utility::flag("ruby_mq_orrey_defend_cooldown")) {
    iprintlnbold("<dev string:x147>");

    level.ruby_mq.var_82968f365563f93c utility::function_7c10ea82c1e305b8("initialize", "off");
    level.ruby_mq.var_82968f365563f93c utility::function_7c10ea82c1e305b8("rebooting", "on");
    level.ruby_mq.var_82968f365563f93c utility::function_7c10ea82c1e305b8("machine_states", "reboot");
    level thread function_89480629f6cd9bad(player);
    level utility::flag_set("ruby_mq_portal_rebooting");
    return;
  }

  iprintlnbold("<dev string:x158>");
}

function private function_aae081b7692adbf8(interact, player) {
  if(level utility::flag("ruby_mq_s3_mars_coord_entered") && level utility::flag("ruby_mq_orrey_neptune_set") && level utility::flag("ruby_mq_orrey_mars_set") && level utility::flag("ruby_mq_orrey_saturn_set") && !level utility::flag("ruby_mq_portal_rebooting") && !level utility::flag("ruby_mq_orrey_defend_cooldown")) {
    if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled) {
      return {
        #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/mq_portal_pc_interact", #type: "HINT_BUTTON"};
    } else {
      return {
        #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
    }

    return;
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_89480629f6cd9bad(player) {
  level endon(#"game_ended");

  if(level callback::exists("zm_sat_exfil_vote_initiated", &function_f89470cf5c74f425)) {
    level callback::remove("zm_sat_exfil_vote_initiated", &function_f89470cf5c74f425);
  }

  zm_quest::function_317ab028e5aff982();
  level thread function_8878884517e2c350();
  level utility::flag_set("mq_vo_galileo_lockdown");
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"ruby_defend");
  namespace_91592ddbb252e85a::function_2a49f9fa9277a208(["zone_orrery_lower", "zone_orrery_upper_floor", "zone_orrery"]);
  level thread zm_round_spawning::function_b1aacaee86092345(1, "ruby_mq_orrery_defend");
  level thread function_4adf1ae09b36f207();
  level thread function_34adbf3e121b79a1();
  level thread function_afcee9af059b60a3();
  level function_2db0ec9aa92531e1(player);
  wait 5.85;
  level function_dd13ffa0a804b8b4();
  level thread function_d31090a65bf9849c(player);
  level thread function_3fa86b57111d7c08();
  level thread function_10bca5f2d3c53a12();
  level thread function_5b667d94d94e2d7();
  wait 5;
  level.ruby_mq.var_a1dbdfa1e6ea7979 = [];
  level thread function_8119eff373ab31cd();
  level thread function_fb7cfde8288de93e();
}

function private function_afcee9af059b60a3() {
  level.ruby_mq.var_98a48f5ca9a7f9cb thread function_321b2d609c9e6819(7);
  level.ruby_mq.var_515b15d5da6e6c1b thread function_321b2d609c9e6819(6);
  level.ruby_mq.var_1b408287bd9abd2c thread function_321b2d609c9e6819(5);
  level.ruby_mq.var_c0ef494be860cf7 thread function_321b2d609c9e6819(4);
  level.ruby_mq.var_ca6b9abf1eb24463 thread function_321b2d609c9e6819(3);
  level.ruby_mq.var_e69964c573e29481 thread function_321b2d609c9e6819(3);
  level.ruby_mq.var_d59e209e01d3b084 thread function_321b2d609c9e6819(2);
  level.ruby_mq.var_f038e1dbd59362bb thread function_321b2d609c9e6819(1);
}

function private function_2db0ec9aa92531e1(player) {
  level endon(#"game_ended");

  foreach(player in level.players) {
    if(player isvehicleactive()) {
      data = {
        #exittype: "INVOLUNTARY", #allowairexit: 1
      };
      seatid = vehicle_occupancy::function_338f50d73ebf6fe4(level.wonder_veh, player);
      level thread vehicle_occupancy::exit(level.wonder_veh, seatid, player, data, 1);
      wait 1;
    }
  }

  if(level utility::flag("sq_echoes_activated")) {
    level callback::callback("end_echoes_sq");
  }

  var_7830b5773cba15df = player;
  var_8ba2cacb573da594 = arrayremove(level.players, var_7830b5773cba15df);
  var_2b43aa5f72b09914 = utility::getStructArray("step3_player_orrery_spawn", "targetname");

  foreach(player in var_8ba2cacb573da594) {
    if(isalive(player)) {
      var_fbab8280f2867388 = zone_manager::function_90e5c3e2272b0130(player.origin);

      if(isDefined(var_fbab8280f2867388) && (var_fbab8280f2867388.zone_name == "zone_orrery" || var_fbab8280f2867388.zone_name == "zone_orrery_upper_floor_active" || var_fbab8280f2867388.zone_name == "zone_orrery_upper_floor" || var_fbab8280f2867388.zone_name == "zone_orrery_close_to_courtyard" || var_fbab8280f2867388.zone_name == "zone_orrery_lower")) {
        var_8ba2cacb573da594 = arrayremove(var_8ba2cacb573da594, player);
      }
    }
  }

  for(i = 0; i < var_8ba2cacb573da594.size; i++) {
    var_2b43aa5f72b09914[i].target = "step3_player_orrery_spawn";
    level thread zm_fasttravel::function_cbb08198e7c84adf(var_2b43aa5f72b09914[i], var_8ba2cacb573da594[i]);
  }
}

function private function_dd13ffa0a804b8b4() {
  level endon(#"game_ended");
  var_ccae87e45bbb1279 = utility::getStructArray("step3_oscar_teleport", "targetname");
  var_dd917b9a14410575 = utility::array_random(var_ccae87e45bbb1279);

  if(isalive(level.ruby_mq.galileo)) {
    level.ruby_mq.galileo zombie_galileo::function_84919f8f8db67077(var_dd917b9a14410575.origin);
  } else {
    galileo = namespace_1e78a1f1fee5e56b::function_d5d6e1b510003db0();
    wait 1;
    level.ruby_mq.galileo zombie_galileo::function_84919f8f8db67077(var_dd917b9a14410575.origin);
  }

  wait 3;

  if(level.ruby_mq.galileo) {
    level.ruby_mq.galileo zombie_galileo::toggle_enraged(1);
  }
}

function private function_d31090a65bf9849c(player) {
  level endon(#"game_ended");

  if(isalive(level.ruby_mq.galileo) && isalive(player)) {
    var_fce217b6c9bf2ede = zombie_attractor_manager::add_attractor(player, 1, 800, 1, undefined);
  }

  wait 3;

  if(isDefined(var_fce217b6c9bf2ede) && isalive(level.ruby_mq.galileo)) {
    zombie_attractor_manager::remove_attractor(var_fce217b6c9bf2ede);
  }
}

function private function_3fa86b57111d7c08() {
  level.ruby_mq endon(#"hash_c2e89c89daea2436");
  level.ruby_mq endon(#"ruby_mq_s3_orrery_defend_success");
  zombie_type = function_b3988325430ce242("zombie_base");
  round_number = zm_round_logic::function_c00961f92fc28240();
  level thread function_bb00f314b8b02574();
  level.ruby_mq.var_7a2fbb0b704f234 = [];

  while(true) {
    zone_spawners = zone_spawner::function_20c574a6ba7cc5c6(["zone_orrery", "zone_orrery_upper_floor_active", "zone_orrery_upper_floor", "zone_orrery_close_to_courtyard", "zone_orrery_lower"], zombie_type);
    var_de48a45b1c40e0e4 = utility::array_random(zone_spawners);
    n_spawn_count = function_b34fa5c9fc817c03();
    var_3074e369eda51ebc = function_baf73fb4dd36629c();

    for(i = 0; i < n_spawn_count; i++) {
      level function_3ad48ee3c47dfe08(zombie_type, var_de48a45b1c40e0e4, round_number);
      wait 0.5;
    }

    if(isDefined(var_3074e369eda51ebc)) {
      wait var_3074e369eda51ebc;
      continue;
    }

    wait 1.25;
  }
}

function private function_3ad48ee3c47dfe08(zombie_type, spawner, var_c431b33916b5c427) {
  zombie = agent_manager::spawn_agent(zombie_type, spawner.origin, spawner.angles, "team_two_hundred");

  if(isDefined(zombie)) {
    zombie utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
    zombie.no_powerups = 1;
    zombie zombie_utils::function_b9f07a39b299f9d6(var_c431b33916b5c427);
    zombie.var_772c1d46c61305f8 = 1;
    zombie.var_825b17c932865df = 1;
    zombie.var_15598d8e493afe88 = 1;
    zombie.ignore_enemy_count = 1;
    zombie.var_1dee334bf7b8a2d9 = 1;
    zombie.var_5a9c952260ab1cf = 1;
    zombie.var_f7fb30c6fe83c8e3 = 1;
    zombie.kiastring = #"zombie_kia_mission_kill";
    zombie thread agent_spawner::function_ce10e453e7f7bb8e(spawner);
    zombie zombie_utils::function_a8ce00e0448cb6f0(level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && ("sprint" == "super_sprint" || "sprint" == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && "sprint" == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && "sprint" == "sprint" ? "run" : "sprint", "default", 6);
  }

  level.ruby_mq.var_7a2fbb0b704f234[level.ruby_mq.var_7a2fbb0b704f234.size] = zombie;
}

function private function_baf73fb4dd36629c() {
  switch (level.players.size) {
    case 1:
      return 4;
    case 2:
      return 3;
    case 3:
      return 1.5;
    case 4:
      return 1.5;
  }
}

function private function_b34fa5c9fc817c03() {
  switch (level.players.size) {
    case 1:
      return 1;
    case 2:
      return 2;
    case 3:
      return 3;
    case 4:
      return 3;
  }
}

function private function_bb00f314b8b02574() {
  level endon(#"game_ended");
  level utility::flag_wait_any("ruby_mq_orrey_defend_cooldown", "ruby_mq_s3_orrery_defend_success");

  foreach(zombie in level.ruby_mq.var_7a2fbb0b704f234) {
    if(isalive(zombie)) {
      zombie thread function_5bbd540197e3fd();
    }
  }

  level.ruby_mq.var_7a2fbb0b704f234 = undefined;
}

function private function_10bca5f2d3c53a12() {
  self notify(#"hash_94891b607b1c7df7");
  self endon(#"hash_94891b607b1c7df7");
  level.ruby_mq endon(#"game_ended");
  level.ruby_mq endon(#"hash_c2e89c89daea2436");
  level.ruby_mq endon(#"ruby_mq_s3_orrery_defend_success");

  while(true) {
    wait 1;
    level.ruby_mq.var_13b373d6d3c7341e++;

    if(level.ruby_mq.var_13b373d6d3c7341e == 80) {
      level thread function_52b3de8c0443fef8();
      level utility::flag_set("ruby_mq_s3_orrery_defend_success");
      level.ruby_mq notify(#"ruby_mq_s3_orrery_defend_success");
    }

    zm_quest::function_9f49b2a045ece8ae(level.ruby_mq.var_13b373d6d3c7341e, 1, #"ruby_mq", #"orrery_defend");
  }
}

function private function_5b667d94d94e2d7() {
  level endon(#"game_ended");
  level.ruby_mq endon(#"hash_c2e89c89daea2436");
  level.ruby_mq endon(#"ruby_mq_s3_orrery_defend_success");
  var_4e8147706c9c5031 = 120000;
  zm_quest::function_fba942a1cfd85f5d(1, 1, #"ruby_mq", #"orrery_defend");
  zm_quest::function_fb3af5600f6a9441(1, 1, #"ruby_mq", #"orrery_defend");
  zm_quest::function_9f49b2a045ece8ae(0, 1, #"ruby_mq", #"orrery_defend");
  var_d19ffa05935919ac = gettime();

  while(true) {
    var_7a41d658bacdab68 = gettime() - var_d19ffa05935919ac;
    n_time_left = var_4e8147706c9c5031 - var_7a41d658bacdab68;
    zm_quest::function_612a9ad0db22c29c(n_time_left, 1, #"ruby_mq", #"orrery_defend");

    if(n_time_left <= 0) {
      if(level.ruby_mq.var_13b373d6d3c7341e == 80) {
        level thread function_52b3de8c0443fef8();
        level utility::flag_set("ruby_mq_s3_orrery_defend_success");
        level utility::flag_set("open_mars_portal");
        waitframe();
        return;
      }

      level thread function_4205c88c19a8040c();
      waitframe();
      level.ruby_mq notify(#"hash_c2e89c89daea2436");
      return;
    }

    waitframe();
  }
}

function private function_16beff906a0b5dba() {
  level endon(#"game_ended");
  level.ruby_mq endon(#"ruby_mq_s3_orrery_defend_success");

  while(true) {
    if(level utility::flag("tp_players_complete")) {
      return;
    }

    if(level utility::flag("ruby_mq_orrey_neptune_set") && level utility::flag("ruby_mq_orrey_mars_set") && level utility::flag("ruby_mq_orrey_saturn_set") && level utility::flag("ruby_mq_s3_mars_coord_entered") && !level utility::flag("ruby_mq_orrey_defend_cooldown")) {
      if(!level callback::exists("zm_sat_exfil_vote_initiated", &function_f89470cf5c74f425)) {
        level callback::add("zm_sat_exfil_vote_initiated", &function_f89470cf5c74f425);
        return;
      }
    }

    wait 0.1;
  }
}

function private function_f89470cf5c74f425(params) {
  level utility::flag_set("ruby_mq_orrey_defend_cooldown");
  level.ruby_mq.var_67253e31ec12284a = zm_round_logic::function_c00961f92fc28240() + 1;

  if(!level callback::exists("on_round_start", &function_476eac46b139558)) {
    level callback::add("on_round_start", &function_476eac46b139558);
  }

  level.ruby_mq.var_82968f365563f93c setscriptablepartstate("rebooting", "off");
  level.ruby_mq.var_82968f365563f93c setscriptablepartstate("cooldown", "on");
  level.ruby_mq.var_82968f365563f93c utility::function_7c10ea82c1e305b8("machine_states", "cooldown");
}

function private function_4205c88c19a8040c() {
  level endon(#"game_ended");
  wait 1.5;
  level.ruby_mq.var_13b373d6d3c7341e = 0;
  level utility::flag_clear("ruby_mq_portal_rebooting");
  level utility::flag_clear("mq_vo_galileo_lockdown");
  level utility::flag_set("ruby_mq_orrey_defend_cooldown");
  level.ruby_mq.var_67253e31ec12284a = zm_round_logic::function_c00961f92fc28240() + 1;
  level callback::add("on_round_start", &function_476eac46b139558);
  level zm_quest::function_fb3af5600f6a9441(3, 1, #"ruby_mq", #"orrery_defend");
  level musicbank_utility::function_4f253fd35ec68cbc(level.players, #"ruby_defend");
  level.ruby_mq.var_82968f365563f93c setscriptablepartstate("rebooting", "off");
  level.ruby_mq.var_82968f365563f93c setscriptablepartstate("cooldown", "on");
  level.ruby_mq.var_82968f365563f93c utility::function_7c10ea82c1e305b8("machine_states", "cooldown");

  iprintlnbold("<dev string:x16f>");

  level thread function_78ffb6035d984ce2();
  level thread function_d937f21e8aea787();

  if(isalive(level.ruby_mq.galileo)) {
    level.ruby_mq.galileo zombie_galileo::toggle_enraged(0);
  }

  level thread zm_round_spawning::function_b1aacaee86092345(0, "ruby_mq_orrery_defend");
  level thread function_431945df18b2a9f9();

  if(!level callback::exists("zm_sat_exfil_vote_initiated", &function_f89470cf5c74f425)) {
    level callback::add("zm_sat_exfil_vote_initiated", &function_f89470cf5c74f425);
  }

  wait 2;
  function_4ef47d3c5c627fb6();
}

function function_431945df18b2a9f9() {
  level endon(#"game_ended");
  wait 2.5;
  level battlechatter_mp::trysaylocalsound(level.players[0], #"bc_flavor_player_negative");
}

function private function_52b3de8c0443fef8() {
  level endon(#"game_ended");
  level musicbank_utility::function_4f253fd35ec68cbc(level.players, #"ruby_defend");
  level utility::flag_clear("mq_vo_galileo_lockdown");
  level zm_quest::function_fb3af5600f6a9441(4, 1, #"ruby_mq", #"orrery_defend");
  level.ruby_mq.var_82968f365563f93c utility::function_7c10ea82c1e305b8("machine_states", "cooldown");
  var_a5b8c8851bdbc5d6 = utility::getStruct("step3_perfusion_orrery_interact", "targetname");
  level.ruby_mq.var_82968f365563f93c utility::function_7c10ea82c1e305b8("machine_states", "ready");
  earthquake(0.5, 7, var_a5b8c8851bdbc5d6.origin, 1000);
  playrumbleonposition("artillery_rumble_light", var_a5b8c8851bdbc5d6.origin);

  for(i = 0; i < level.players.size; i++) {
    level.players[i] val::set(#"ruby_mq", "round_spawning_ignore_player", 1);
  }

  level thread function_e9c3fdbbb8df9b1b();

  iprintlnbold("<dev string:x17d>");

  level thread function_9448d8a7ec94c1b7();
  level.ruby_mq.var_f8432b841b23ab57.var_6d1f4eea7a61cb99 setscriptablepartstate("intensify", "on");
  wait 1;
  level.ruby_mq.var_d1e5e0a4699080e6 utility::function_7c10ea82c1e305b8("grow", "on");
  earthquake(0.2, 8, var_a5b8c8851bdbc5d6.origin, 1000);
  playrumbleonposition("artillery_rumble_light", var_a5b8c8851bdbc5d6.origin);
  wait 4;
  var_c64a90ed71a1016b = utility::getStruct("step3_portal_dmg_point", "targetname");
  zombies = getaiarrayinradius(var_c64a90ed71a1016b.origin, 800);

  if(isDefined(zombies)) {
    foreach(zombie in zombies) {
      zombie thread function_5bbd540197e3fd();
    }
  }

  if(isalive(level.ruby_mq.galileo)) {
    level.ruby_mq.galileo zombie_galileo::toggle_enraged(0);
    level.ruby_mq.galileo zombie_stun::stun_ai(100);
  }

  wait 0.4;

  if(isalive(level.ruby_mq.galileo)) {
    level.ruby_mq.galileo kill();
  }

  level.ruby_mq.var_d1e5e0a4699080e6 utility::function_7c10ea82c1e305b8("grow", "off");
  level.ruby_mq.var_d1e5e0a4699080e6 utility::function_7c10ea82c1e305b8("blast", "on");
  earthquake(0.8, 1.5, var_a5b8c8851bdbc5d6.origin, 1000);
  playrumbleonposition("artillery_rumble_light", var_a5b8c8851bdbc5d6.origin);
  wait 5.2;
  function_e0fb713d80fae962(level.ruby_mq.var_d1e5e0a4699080e6);
  level.ruby_mq.var_d1e5e0a4699080e6 utility::function_7c10ea82c1e305b8("shrink", "on");
  earthquake(0.2, 7, var_a5b8c8851bdbc5d6.origin, 1000);
  wait 1;
  level.ruby_mq.var_d1e5e0a4699080e6 utility::function_7c10ea82c1e305b8("blast", "off");
  wait 1.5;
  playrumbleonposition("artillery_rumble_light", var_a5b8c8851bdbc5d6.origin);
  level thread function_c4f62b1b67032f3d();
  level thread function_d937f21e8aea787();
  zm_quest::function_d7216beb89a22329();

  if(isDefined(level.ruby_mq.var_2f58b2bc7556d331)) {
    level.ruby_mq.var_2f58b2bc7556d331.var_4da413b0a4ba22ba delete();
    level.ruby_mq.var_2f58b2bc7556d331 delete();
  }

  level utility::flag_set("tp_players_complete");
  wait 1.5;
  activateworldevent("we_lgt_teleporter_orrery");
  level.ruby_mq.var_d1e5e0a4699080e6 utility::function_7c10ea82c1e305b8("energy", "fade");
  level.ruby_mq.var_d1e5e0a4699080e6 utility::function_7c10ea82c1e305b8("energy", "off");
  level.ruby_mq.var_82968f365563f93c setscriptablepartstate("rebooting", "off");
  level.ruby_mq.var_82968f365563f93c setscriptablepartstate("complete", "on");
  level.ruby_mq.var_d1e5e0a4699080e6 utility::function_7c10ea82c1e305b8("shrink", "off");
  level.ruby_mq.var_f8432b841b23ab57.var_6d1f4eea7a61cb99 setscriptablepartstate("intensify", "off");
  level.ruby_mq.var_9309ede5ccf543a5 utility::function_7c10ea82c1e305b8("idle", "idle");
  namespace_91592ddbb252e85a::function_bcfc2c555363a3b5();
  level utility::flag_set("enable_mars_zones");
  zm_quest::function_4eefe6de31f5ddab(#"ruby_mq", #"hash_60d547e22f4daf81", 1);
  zm_quest::function_4eefe6de31f5ddab(#"ruby_mq", #"hash_28ff14d33eab4a66", 1);
  level thread zm_round_spawning::function_b1aacaee86092345(0, "ruby_mq_orrery_defend");
}

function private function_e9c3fdbbb8df9b1b() {
  level endon(#"game_ended");
  level endon(#"hash_683517d0011a12cd");
  wait 300;

  foreach(player in level.players) {
    player val::reset(#"ruby_mq", "round_spawning_ignore_player");
  }
}

function private function_9448d8a7ec94c1b7() {
  level endon(#"game_ended");
  wait 8.75;
  level thread zm_quest::function_d5ef98341fd6a057([#"hash_9d8e5223ce3ad25c"]);
}

function private function_e0fb713d80fae962(var_94b8c9a0d2534939) {
  level endon(#"game_ended");
  zm_quest::function_d7216beb89a22329();
  utility::callsharedfunc(#"mutant_injection", #"hash_fb0506fe08879737", 1);
  zm_fasttravel::function_8649f9a98d2d9ce3();

  foreach(player in level.players) {
    if(player && isalive(player)) {
      player childthread function_3a7076f5c015e04b(var_94b8c9a0d2534939);
    }
  }
}

function private function_3a7076f5c015e04b(var_94b8c9a0d2534939) {
  self endon(#"death_or_disconnect");

  if(utility::ent_flag("field_upgrade_in_use")) {
    namespace_990f4bbf2f40eb8a::function_63c791098b816b7();
  }

  utility::ent_flag_set("interrupt_dark_flare");
  val::group_set("RUBY_MQ_PATH_TO_PORTAL", 0);
  self canceloffhands();
  self releaseoffhand();
  self stopanimscriptsceneevent();
  self stopgestureviewmodel();

  if(self isviewmodelanimplaying()) {
    self stopviewmodelanim();
  }

  waitframe();
  utility::ent_flag_set("fly_to_portal");
  self.var_a0a7c59ebb4a786 = utility::spawn_tag_origin(self.origin, self getplayerangles());
  childthread inventory_utility::givegunlessweapon();

  while(inventory_utility::isanymonitoredweaponswitchinprogress()) {
    waitframe();
  }

  pbgpostfxbundlestart(self, "sat_zm_warp_buildup");
  actor = anim_scene::anim_scene_create_actor(self, "player", 1, 0);
  actor.angles = self.angles;
  create_player_rig(actor);
  childthread function_bb989d2829a59d38(actor);
  self playrumblelooponentity("low_highfreq");
  childthread function_7b50295d939afab2(var_94b8c9a0d2534939, 2.75);
  utility::function_adae3a467e19ce3("fly_to_portal");
  val::group_reset("RUBY_MQ_PATH_TO_PORTAL");
  thread inventory_utility::takegunlessweapon();
  self stoprumble("low_highfreq");
  utility::ent_flag_clear("interrupt_dark_flare");
  waitframe();
  pbgpostfxbundlekill(self, "sat_zm_warp_buildup");
  self unlink(1);

  if(self.var_a0a7c59ebb4a786) {
    self.var_a0a7c59ebb4a786 delete();
    self.var_a0a7c59ebb4a786 = undefined;
  }
}

function private function_7b50295d939afab2(var_94b8c9a0d2534939, var_9cbbf01ccc87f55f) {
  self endon(#"teleporting");

  if(!isvector(var_94b8c9a0d2534939.origin)) {
    return;
  }

  var_bd05d7d9e27b5654 = gettime();
  t = 0;
  start_pos = self.origin;
  var_82691593f4d096e0 = var_94b8c9a0d2534939.origin - (0, 0, 30);
  var_932d61b99cf3af2e = var_9cbbf01ccc87f55f * 0.55;

  do {
    var_82691593f4d096e0 = function_8c636abfd16dedd5(var_82691593f4d096e0);
    var_a7a07fd68c40069f = utility::function_6f5d2e1f1ff70482(gettime() - var_bd05d7d9e27b5654);

    if(t <= var_932d61b99cf3af2e) {
      t = var_a7a07fd68c40069f / var_9cbbf01ccc87f55f;
      op1 = pow(1 - t, 2);
      op2 = 2 * (1 - t) * t;
      op3 = pow(t, 2);
      var_2fb471fdf223d6f2 = vectorNormalize(var_82691593f4d096e0 - start_pos);
      var_bc4e9b5be352ce87 = (start_pos + var_82691593f4d096e0) / 2;
      control_point = var_bc4e9b5be352ce87 - var_2fb471fdf223d6f2 * 100;
      xdest = op1 * start_pos[0] + op2 * control_point[0] + op3 * var_82691593f4d096e0[0];
      ydest = op1 * start_pos[1] + op2 * control_point[1] + op3 * var_82691593f4d096e0[1];
      zdest = op1 * start_pos[2] + op2 * control_point[2] + op3 * var_82691593f4d096e0[2];
      var_3ae8592280b43fb6 = (xdest, ydest, zdest);
      self.var_a0a7c59ebb4a786 moveTo(var_3ae8592280b43fb6, t + 0.01);
      self.var_a0a7c59ebb4a786 rotateTo(vectortoangles(vectorNormalize(var_82691593f4d096e0 - self.var_a0a7c59ebb4a786.origin)), var_9cbbf01ccc87f55f);
    }

    waitframe();
  }
  while(self.var_a0a7c59ebb4a786 && var_a7a07fd68c40069f < var_932d61b99cf3af2e);

  var_349629e35e235ebc = var_9cbbf01ccc87f55f - var_932d61b99cf3af2e;
  var_82691593f4d096e0 = function_8c636abfd16dedd5(var_82691593f4d096e0);

  if(self.var_a0a7c59ebb4a786) {
    self.var_a0a7c59ebb4a786 moveTo(var_82691593f4d096e0, var_349629e35e235ebc);
  }
}

function private function_8c636abfd16dedd5(target_pos) {
  var_f06c3d8143b76949 = self getEye();
  var_18bc098aaf840da = (self.origin + var_f06c3d8143b76949) * 0.5;
  var_12a8850b4c16ae87 = self.origin;
  var_744e4ec50195204e = trace::ray_trace(var_f06c3d8143b76949, target_pos, self);
  var_b1b329b0dd64aae9 = trace::ray_trace(var_18bc098aaf840da, target_pos, self);
  var_137ac6def89d6214 = trace::ray_trace(var_12a8850b4c16ae87, target_pos, self);
  trace = var_744e4ec50195204e;

  if(var_b1b329b0dd64aae9["fraction"] < trace["fraction"]) {
    trace = var_b1b329b0dd64aae9;
  }

  if(var_137ac6def89d6214["fraction"] < trace["fraction"]) {
    trace = var_137ac6def89d6214;
  }

  if(trace["fraction"] < 1) {
    var_2f1c4019deb946b6 = trace["position"] + trace["normal"] * -4;
    return var_2f1c4019deb946b6;
  }

  return target_pos;
}

#using_animtree("zm_t10_ruby_scriptables");

function create_player_rig(actor) {
  if(!utility::ent_flag_exist("animating")) {
    utility::ent_flag_init("animating");
  }

  utility::ent_flag_set("animating");
  actor.player_rig = spawn("script_arms", self.origin, 0, 0, self);
  actor.player_rig.animname = actor.animname;
  actor.player_rig useanimtree(#animtree);
  actor.player_rig.entity = self;
  actor.player_rig.updatedversion = 1;
  var_505d6af32dcb35f8 = self getplayerangles();
  self setplayerangles((0, var_505d6af32dcb35f8[1], var_505d6af32dcb35f8[2]));
  actor.player_rig.angles = self getplayerangles();
  self.var_a0a7c59ebb4a786.angles = self getplayerangles();
  self setstance(actor.entity.anim_scene_stance_override ?? "stand");
  self playerlinktoabsolute(actor.player_rig, "tag_player");
  actor.player_rig linkTo(self.var_a0a7c59ebb4a786);
  actor.player_rig hide();
  thread function_630203ad8b2c6680(actor);
}

function private function_630203ad8b2c6680(actor) {
  self endon(#"death_or_disconnect");

  while(true) {
    if(actor.player_rig) {
      if(self getcamerathirdperson()) {
        actor.player_rig hide();
      } else {
        actor.player_rig showonlytoplayer(self);
      }
    } else {
      return;
    }

    waitframe();
  }
}

function private function_bb989d2829a59d38(actor) {
  self endon(#"death_or_disconnect");
  self.var_a0a7c59ebb4a786 thread anim_scene::anim_scene_loop([actor], "player_sucked_in", 0, 0, undefined);
  utility::function_adae3a467e19ce3("fly_to_portal");
  self.var_a0a7c59ebb4a786 anim_scene::anim_scene_stop();
  self stopanimscriptsceneevent();
  utility::ent_flag_clear("animating");
  val::reset_all("anim_scene");
  actor.player_rig delete();
  actor.player_rig = undefined;
}

function private function_186493ff4d104600() {
  level.scr_animtree["player"] = #animtree;
  level.scr_anim["player"]["player_sucked_in"][0] = % sat_mp_strafe_fast_jump_air_8;
  level.scr_eventanim["player"]["player_sucked_in"][0] = % "sat_mp_strafe_fast_jump_air_8";
}

function private function_c4f62b1b67032f3d() {
  var_2b43aa5f72b09914 = utility::getStructArray("step4_player_mars_spawn", "targetname");

  for(i = 0; i < level.players.size; i++) {
    level.players[i] playsoundtoplayer("evt_mq_portal_teleport", level.players[i]);
    var_2b43aa5f72b09914[i].target = "step4_player_mars_spawn";
    level thread zm_fasttravel::function_cbb08198e7c84adf(var_2b43aa5f72b09914[i], level.players[i]);
    level.players[i] thread utility::ent_flag_clear_delayed("fly_to_portal", 0.5);
  }
}

function function_a2659010f07f1350() {
  a_doors = getEntArray("mq_defend_event_door", "targetname");

  foreach(door in a_doors) {
    door.var_65eb18e0b657e598 = door.angles;
    door.var_c469cbb9729b47aa = utility::getStruct(door.target, "targetname").angles;
    door rotateTo(door.var_c469cbb9729b47aa, 0.5);
  }
}

function private function_8878884517e2c350() {
  var_16b281c22a50eef4 = getEntArray("doorbuy_door_orrery_to_telescope", "targetname");
  var_f80858e5c1855150 = getEntArray("doorbuy_door_orrery_to_yard", "targetname");
  var_7cb2bc0432650d9f = getEntArray("mq_defend_event_door", "targetname");
  level.var_5bc1b3a11e395b27 = arraycombine(var_16b281c22a50eef4, var_f80858e5c1855150, var_7cb2bc0432650d9f);

  foreach(door in level.var_5bc1b3a11e395b27) {
    door rotateTo(door.var_65eb18e0b657e598, 0.5);
  }

  foreach(col in level.ruby_mq.var_a86e452329d24960) {
    col disconnectPaths();
    col solid();
  }
}

function private function_d937f21e8aea787() {
  if(isDefined(level.var_5bc1b3a11e395b27)) {
    foreach(door in level.var_5bc1b3a11e395b27) {
      door rotateTo(door.var_c469cbb9729b47aa, 0.5);
    }
  }

  foreach(col in level.ruby_mq.var_a86e452329d24960) {
    col connectpaths();
    col notsolid();
  }
}

function private function_8119eff373ab31cd() {
  level endon(#"game_ended");
  level.ruby_mq endon(#"hash_c2e89c89daea2436");
  level.ruby_mq endon(#"ruby_mq_s3_orrery_defend_success");

  while(true) {
    level thread function_3e2591523879e95f();
    wait 6.5;
  }
}

function private function_3e2591523879e95f() {
  if(isalive(level.ruby_mq.galileo)) {
    var_ddf17f01750c5a57 = function_651d2666516c73ed();
    var_4e257c099de6f14f = level.ruby_mq.galileo zombie_galileo::function_bb2b5a94137c6792(var_ddf17f01750c5a57);

    foreach(var_42a2335045b2731b in var_4e257c099de6f14f) {
      level.ruby_mq.var_a1dbdfa1e6ea7979[level.ruby_mq.var_a1dbdfa1e6ea7979.size] = var_42a2335045b2731b;
      var_42a2335045b2731b solid();
      var_42a2335045b2731b setCanDamage(1);
      var_42a2335045b2731b.health = 30;
      var_42a2335045b2731b.bisalive = 1;
      var_42a2335045b2731b thread function_e84de51987581857();
      var_42a2335045b2731b thread function_e35e5f5419ef2af2();
      var_42a2335045b2731b thread function_33b592a92ca30e7e();
    }
  }
}

function private function_fb7cfde8288de93e() {
  level endon(#"game_ended");
  level utility::flag_wait_any("ruby_mq_s3_orrery_defend_success", "ruby_mq_orrey_defend_cooldown");

  if(isDefined(level.ruby_mq.var_a1dbdfa1e6ea7979)) {
    foreach(drone in level.ruby_mq.var_a1dbdfa1e6ea7979) {
      if(isDefined(drone) && drone.bisalive == 1) {
        drone.var_7eeca3426600cbba.var_8a93c8d541818cdf setscriptablepartstate("visual", "hidden");
        drone.bisalive = 0;
        drone.var_7eeca3426600cbba.var_c1ea66943e19c4ed setscriptablepartstate("death", "death");
        drone.var_7eeca3426600cbba.var_c1ea66943e19c4ed setscriptablepartstate("movement_audio", "off");
        drone delete();
      }
    }

    level.ruby_mq.var_a1dbdfa1e6ea7979 = undefined;
  }
}

function private function_651d2666516c73ed() {
  switch (level.players.size) {
    case 1:
      return 1;
    case 2:
      return 2;
    case 3:
      return 2;
    case 4:
      return 2;
  }
}

function private function_e35e5f5419ef2af2() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"damage", idamage, eattacker, vhitdir, var_8bc0ee7f93665fd1, smeansofdeath, modelname, tagname, partname, idflags, objweapon);

    if(isPlayer(eattacker)) {
      if(isDefined(self) && self.health <= 0) {
        self playsoundonmovingent("evt_mq_oscar_drone_hit_impact");
        self.bisalive = 0;
        self.var_7eeca3426600cbba.var_8a93c8d541818cdf setscriptablepartstate("visual", "hidden");
        self.var_7eeca3426600cbba.var_c1ea66943e19c4ed setscriptablepartstate("death", "death");
        self.var_7eeca3426600cbba.var_c1ea66943e19c4ed setscriptablepartstate("movement_audio", "off");
        self delete();
        return;
      }
    }
  }
}

function private function_7168156cdc157381() {
  v_org = self.origin;
  v_dest = level.ruby_mq.var_26f9be8ffc5446c8.origin;
  var_92b21ca8efb6aef2 = distance2dsquared(v_dest, v_org);
  self.var_7eeca3426600cbba = utility::spawn_model("tag_origin", v_org);
  self.var_7eeca3426600cbba.var_8a93c8d541818cdf = spawnscriptable(%"ruby_mq_lockdown_galileo_drone_trail", self.var_7eeca3426600cbba.origin);
  self.var_7eeca3426600cbba.var_c1ea66943e19c4ed = spawnscriptable(%"ruby_mq_lockdown_galileo_drone", self.var_7eeca3426600cbba.origin);
  waitframe();

  if(isDefined(self.var_7eeca3426600cbba.var_8a93c8d541818cdf)) {
    self.var_7eeca3426600cbba.var_8a93c8d541818cdf utility::scriptable_setparententity(self.var_7eeca3426600cbba);
    self.var_7eeca3426600cbba.var_8a93c8d541818cdf setscriptablepartstate("visual", "energy_trail");
  }

  self.var_7eeca3426600cbba.var_c1ea66943e19c4ed utility::scriptable_setparententity(self.var_7eeca3426600cbba);
  self.var_7eeca3426600cbba.var_c1ea66943e19c4ed setscriptablepartstate("base", "base_on");
  self.var_7eeca3426600cbba.var_c1ea66943e19c4ed setscriptablepartstate("movement_audio", "on");
  thread function_bf918af364079cfe(self.var_7eeca3426600cbba.var_8a93c8d541818cdf);
  self.var_7eeca3426600cbba moveTo(v_dest, 5);
  self.var_7eeca3426600cbba waittill(#"movedone");

  if(isDefined(self.var_7eeca3426600cbba.var_8a93c8d541818cdf)) {
    self.var_7eeca3426600cbba.var_8a93c8d541818cdf setscriptablepartstate("impact", "collect");
    self.var_7eeca3426600cbba.var_8a93c8d541818cdf freescriptable();
  }
}

function private function_bf918af364079cfe(var_c6e0ee11f7cddc2d) {
  level.ruby_mq endon(#"hash_c2e89c89daea2436");
  level.ruby_mq endon(#"ruby_mq_s3_orrery_defend_success");

  while(true) {
    if(!isDefined(self) && isDefined(var_c6e0ee11f7cddc2d)) {
      var_c6e0ee11f7cddc2d setscriptablepartstate("visual", "hidden");
      var_c6e0ee11f7cddc2d freescriptable();
    }

    wait 0.5;
  }
}

function private function_e84de51987581857() {
  level.ruby_mq.var_26f9be8ffc5446c8 = utility::getStruct("step3_portal_dmg_point", "targetname");

  if(isDefined(self)) {
    thread function_7168156cdc157381();
    self moveTo(level.ruby_mq.var_26f9be8ffc5446c8.origin, 5);
    self waittill(#"movedone");

    if(isDefined(self)) {
      self.bisalive = 0;
      self.var_7eeca3426600cbba.var_8a93c8d541818cdf setscriptablepartstate("visual", "hidden");
      self.var_7eeca3426600cbba.var_c1ea66943e19c4ed setscriptablepartstate("death", "death");
      self.var_7eeca3426600cbba.var_c1ea66943e19c4ed setscriptablepartstate("movement_audio", "off");
      level.ruby_mq.var_d1e5e0a4699080e6 utility::function_7c10ea82c1e305b8("impact", "on");
      self delete();
    }
  }
}

function private function_33b592a92ca30e7e() {
  level endon(#"game_ended");

  while(true) {
    if(isDefined(self) && self istouching(level.ruby_mq.var_7aa904e1275e0970)) {
      level.ruby_mq.var_13b373d6d3c7341e -= 8;

      if(level.ruby_mq.var_13b373d6d3c7341e <= 0) {
        level.ruby_mq.var_13b373d6d3c7341e = 0;
        zm_quest::function_9f49b2a045ece8ae(level.ruby_mq.var_13b373d6d3c7341e, 1, #"ruby_mq", #"orrery_defend");
      } else {
        zm_quest::function_9f49b2a045ece8ae(level.ruby_mq.var_13b373d6d3c7341e, 1, #"ruby_mq", #"orrery_defend");
      }

      iprintlnbold("<dev string:x19b>");

      wait 2.5;
    }

    waitframe();
  }
}

function private function_476eac46b139558(params) {
  level.ruby_mq.var_82968f365563f93c setscriptablepartstate("initialize", "on");
  level.ruby_mq.var_82968f365563f93c utility::function_7c10ea82c1e305b8("machine_states", "initiated");
  level.ruby_mq.var_67253e31ec12284a = undefined;
  level utility::flag_clear("ruby_mq_orrey_defend_cooldown");
  level callback::remove("on_round_start", &function_476eac46b139558);
  function_4ef47d3c5c627fb6();
}

function private function_df5b4a6dfc8eeab2() {}

function function_e0386b29059b3625(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    var_96c44786820fcb47 = utility::getStruct("step4_perfusion_mars_falling", "targetname");
    playFX(utility::getfx("ruby_mq_voss_portal"), var_96c44786820fcb47.origin);
    playsoundatpos(var_96c44786820fcb47.origin, "evt_mq_perfusion_machine_spawn_mars");
    wait 0.7;
    level.ruby_mq.var_105692e0b71dccca = utility::getStruct("step4_perfusion_mars_starting", "targetname");
    level.ruby_mq.var_b7a2a512051b1684 = utility::spawn_model(%"sat_zm_perfusion_machine_container_fxanim", var_96c44786820fcb47.origin + (0, 0, 90), var_96c44786820fcb47.angles);
    level.ruby_mq.var_b7a2a512051b1684.var_4da413b0a4ba22ba = utility::spawn_model(%"c_sat_zmb_global_brain", level.ruby_mq.var_b7a2a512051b1684.origin + (11, -6, -1.75), level.ruby_mq.var_b7a2a512051b1684.angles + (3, 247, -98));
    level.ruby_mq.var_b7a2a512051b1684.var_4da413b0a4ba22ba linkTo(level.ruby_mq.var_b7a2a512051b1684);
    level.ruby_mq.var_b7a2a512051b1684 setscriptablepartstate("idle", "on");
    level.ruby_mq.var_b7a2a512051b1684 moveTo(level.ruby_mq.var_105692e0b71dccca.origin, 4, 0.05, 0.75);
    level.ruby_mq.var_b7a2a512051b1684 waittill(#"movedone");
    var_6cc7d814e583cd9b = interaction::register_interact(level.ruby_mq.var_105692e0b71dccca.origin, 100, &function_c1ad93b183bbbecd);
    var_6cc7d814e583cd9b sethintonobstruction("show");
    var_6cc7d814e583cd9b interaction::function_316e9b54139e4683(&function_da18b8382b9d5723);
    var_6cc7d814e583cd9b thread function_58a6ac7ea4079719();
    return;
  }

  level thread function_a59f13398a50fd4d();
  level thread function_467460bb82e84f23();
  level utility::flag_wait("ruby_mq_s3_orrery_defend_success");
  level utility::flag_wait("ruby_mq_perfusion_placed_mars");
}

function function_e71c6959bfc4af60(b_skipped, var_97787b06ac7d7c0f) {
  level thread zm_sat_ruby::function_620114dd2340ecc4();

  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("ruby_mq_perfusion_placed_mars");
    level utility::flag_set("open_mars_to_observatory_portal");
    level utility::flag_set("open_mars_portal");
    level utility::flag_set("ruby_mq_bells_reset");

    if(isDefined(level.ruby_mq.var_b7a2a512051b1684)) {
      level.ruby_mq.var_b7a2a512051b1684.var_4da413b0a4ba22ba delete();
      level.ruby_mq.var_b7a2a512051b1684 delete();
    }

    level thread function_467460bb82e84f23();
    level.ruby_mq.var_6bcff70ff5ad2a57 = utility::spawn_model(%"sat_zm_perfusion_machine_container_fxanim", level.ruby_mq.var_3150bc6e12cf8a52.origin, level.ruby_mq.var_3150bc6e12cf8a52.angles);
    level.ruby_mq.var_6bcff70ff5ad2a57 solid();
    level.ruby_mq.var_6bcff70ff5ad2a57.var_4da413b0a4ba22ba = utility::spawn_model(%"c_sat_zmb_global_brain", level.ruby_mq.var_6bcff70ff5ad2a57.origin + (0, 0, 11), level.ruby_mq.var_6bcff70ff5ad2a57.angles + (0, 90, 0));
    level.ruby_mq.var_6bcff70ff5ad2a57.var_4da413b0a4ba22ba linkTo(level.ruby_mq.var_6bcff70ff5ad2a57);
    level.ruby_mq.var_6bcff70ff5ad2a57 setscriptablepartstate("idle", "on");
  }
}

function private function_58a6ac7ea4079719() {
  level endon(#"game_ended");
  level utility::flag_wait("ruby_mq_perfusion_placed_mars");
  self delete();
}

function private function_48516040df55382a() {
  var_4455616196599590 = utility::getStruct("step4_perfusion_connect_off", "targetname");
  level.ruby_mq.var_199cdbe1095db27a = utility::spawn_model("sat_zm_perfusion_machine_wire_02_unconnect", var_4455616196599590.origin, var_4455616196599590.angles);
}

function private function_a59f13398a50fd4d() {
  level endon(#"game_ended");
  level utility::flag_wait("ruby_mq_s3_orrery_defend_success");
  level utility::flag_wait("tp_players_complete");
  level thread function_4fffa5a2693892d3();
  wait 12;
  var_96c44786820fcb47 = utility::getStruct("step4_perfusion_mars_falling", "targetname");
  playFX(utility::getfx("ruby_mq_voss_portal"), var_96c44786820fcb47.origin);
  playsoundatpos(var_96c44786820fcb47.origin, "evt_mq_perfusion_machine_spawn_mars");
  wait 0.7;
  level.ruby_mq.var_105692e0b71dccca = utility::getStruct("step4_perfusion_mars_starting", "targetname");
  level.ruby_mq.var_b7a2a512051b1684 = utility::spawn_model(%"sat_zm_perfusion_machine_container_fxanim", var_96c44786820fcb47.origin + (0, 0, 90), var_96c44786820fcb47.angles);
  level.ruby_mq.var_b7a2a512051b1684.var_4da413b0a4ba22ba = utility::spawn_model(%"c_sat_zmb_global_brain", level.ruby_mq.var_b7a2a512051b1684.origin + (11, -6, -1.75), level.ruby_mq.var_b7a2a512051b1684.angles + (3, 247, -98));
  level.ruby_mq.var_b7a2a512051b1684.var_4da413b0a4ba22ba linkTo(level.ruby_mq.var_b7a2a512051b1684);
  level.ruby_mq.var_b7a2a512051b1684 setscriptablepartstate("idle", "on");
  waitframe();
  level thread function_b1207fade679f4e3();
  level.ruby_mq.var_b7a2a512051b1684 moveTo(level.ruby_mq.var_105692e0b71dccca.origin, 4, 0.05, 0.75);
  level.ruby_mq.var_b7a2a512051b1684 waittill(#"movedone");
  var_6cc7d814e583cd9b = interaction::register_interact(level.ruby_mq.var_105692e0b71dccca.origin, 100, &function_c1ad93b183bbbecd);
  var_6cc7d814e583cd9b sethintonobstruction("show");
  var_6cc7d814e583cd9b interaction::function_316e9b54139e4683(&function_da18b8382b9d5723);
  function_4ef47d3c5c627fb6();
  level utility::flag_wait("ruby_mq_perfusion_placed_mars");
  var_6cc7d814e583cd9b delete();
}

function function_20d823d5aa69a9a0(spawn_position) {
  level utility::flag_set("ruby_mq_step_11_perfusion_machine_dropped");
  level.ruby_mq.var_b7a2a512051b1684 = utility::spawn_model(%"sat_zm_perfusion_machine_container_fxanim", spawn_position);
  level.ruby_mq.var_b7a2a512051b1684 setscriptablepartstate("idle", "on");
  spawn_pos = level.ruby_mq.var_b7a2a512051b1684 gettagorigin("tag_container_brain");
  spawn_angles = level.ruby_mq.var_b7a2a512051b1684 gettagangles("tag_container_brain") + (0, 90, 0);
  level.ruby_mq.var_b7a2a512051b1684.var_4da413b0a4ba22ba = utility::spawn_model(%"c_sat_zmb_global_brain", spawn_pos, spawn_angles);
  level.ruby_mq.var_b7a2a512051b1684.var_4da413b0a4ba22ba linkTo(level.ruby_mq.var_b7a2a512051b1684, "tag_container_brain");
  level utility::flag_clear("ruby_mq_voss_mars_start_picked");

  foreach(player in level.players) {
    if(player utility::ent_flag("ruby_mq_voss_mars_start_picked")) {
      player utility::ent_flag_clear("ruby_mq_voss_mars_start_picked");
    }
  }

  level.ruby_mq.var_b7a2a512051b1684.interact = interaction::register_interact(spawn_position + (0, 0, 10), 100, &function_1ed964f40e44b170);
  level.ruby_mq.var_b7a2a512051b1684.interact sethintonobstruction("show");
  level.ruby_mq.var_b7a2a512051b1684.interact interaction::function_316e9b54139e4683(&function_773abb17a029beba);
  level thread function_51f8ab8fdd978654();
}

function function_51f8ab8fdd978654() {
  level endon(#"ruby_mq_voss_mars_start_picked");
  level endon(#"game_ended");
  wait 120;

  if(isDefined(level.ruby_mq.var_b7a2a512051b1684.var_4da413b0a4ba22ba)) {
    level.ruby_mq.var_b7a2a512051b1684.var_4da413b0a4ba22ba unlink();
    level.ruby_mq.var_b7a2a512051b1684.var_4da413b0a4ba22ba delete();
  }

  if(isDefined(level.ruby_mq.var_b7a2a512051b1684.interact)) {
    level.ruby_mq.var_b7a2a512051b1684.interact delete();
  }

  if(isDefined(level.ruby_mq.var_b7a2a512051b1684)) {
    level.ruby_mq.var_b7a2a512051b1684 delete();
  }

  var_96c44786820fcb47 = utility::getStruct("step4_perfusion_mars_falling", "targetname");
  playFX(utility::getfx("ruby_mq_voss_portal"), var_96c44786820fcb47.origin);
  playsoundatpos(var_96c44786820fcb47.origin, "evt_mq_perfusion_machine_spawn_mars");
  wait 0.7;
  level.ruby_mq.var_105692e0b71dccca = utility::getStruct("step4_perfusion_mars_starting", "targetname");
  level.ruby_mq.var_b7a2a512051b1684 = utility::spawn_model(%"sat_zm_perfusion_machine_container_fxanim", var_96c44786820fcb47.origin + (0, 0, 90), var_96c44786820fcb47.angles);
  level.ruby_mq.var_b7a2a512051b1684 setscriptablepartstate("idle", "on");
  level.ruby_mq.var_b7a2a512051b1684.var_4da413b0a4ba22ba = utility::spawn_model(%"c_sat_zmb_global_brain", level.ruby_mq.var_b7a2a512051b1684.origin + (11, -6, -1.75), level.ruby_mq.var_b7a2a512051b1684.angles + (3, 247, -98));
  level.ruby_mq.var_b7a2a512051b1684.var_4da413b0a4ba22ba linkTo(level.ruby_mq.var_b7a2a512051b1684);
  level.ruby_mq.var_b7a2a512051b1684 moveTo(level.ruby_mq.var_105692e0b71dccca.origin, 4, 0.05, 0.75);
  level.ruby_mq.var_b7a2a512051b1684 waittill(#"movedone");
  level.ruby_mq.var_b7a2a512051b1684 solid();
  level utility::flag_clear("ruby_mq_step_11_perfusion_machine_dropped");
}

function private function_4fffa5a2693892d3() {
  level endon(#"game_ended");
  wait 6.5;

  foreach(player in level.players) {
    if(player zm_vo::function_c8eac744bb525580()) {
      player thread zm_vo::function_8c1a12974bd11f01(#"hash_8f1417e304f5a2fa", #"bc_flavor_player_positive");
      return;
    }
  }

  if(isDefined(level.players[0])) {
    level.players[0] thread zm_vo::function_8c1a12974bd11f01(#"hash_8f1417e304f5a2fa", #"bc_flavor_player_positive");
  }
}

function private function_b1207fade679f4e3() {
  level endon(#"game_ended");
  wait 0.3;
  level thread zm_quest::function_d5ef98341fd6a057([#"hash_c8948247415eacf0"]);
}

function private function_c1ad93b183bbbecd(player) {
  if(level utility::flag("ruby_mq_step_11_perfusion_machine_dropped")) {
    return;
  }

  if(level utility::flag("ruby_mq_voss_mars_start_picked") && player utility::ent_flag("ruby_mq_voss_mars_start_picked")) {
    player utility::ent_flag_clear("ruby_mq_voss_mars_start_picked");
    level utility::flag_clear("ruby_mq_voss_mars_start_picked");
    player playsoundtoplayer("evt_mq_perfusion_machine_pickup", player);
    player notify(#"hash_a32b32af9724c297");

    iprintlnbold("<dev string:x1ae>");

    player function_ea846a83d774cd42();
    level.ruby_mq.var_b7a2a512051b1684 = utility::spawn_model(%"sat_zm_perfusion_machine_container_fxanim", level.ruby_mq.var_105692e0b71dccca.origin, level.ruby_mq.var_105692e0b71dccca.angles);
    level.ruby_mq.var_b7a2a512051b1684 solid();
    spawn_pos = level.ruby_mq.var_b7a2a512051b1684 gettagorigin("tag_container_brain");
    spawn_angles = level.ruby_mq.var_b7a2a512051b1684 gettagangles("tag_container_brain") + (0, 90, 0);
    level.ruby_mq.var_b7a2a512051b1684.var_4da413b0a4ba22ba = utility::spawn_model(%"c_sat_zmb_global_brain", spawn_pos, spawn_angles);
    level.ruby_mq.var_b7a2a512051b1684.var_4da413b0a4ba22ba linkTo(level.ruby_mq.var_b7a2a512051b1684);
    level.ruby_mq.var_b7a2a512051b1684 setscriptablepartstate("idle", "on");

    if(player utility::ent_flag("ruby_mq_slower")) {
      player weapons::removeextramovespeed("ruby_mq");

      if(player common::function_8ff835bf23198a0("ruby_mq")) {
        player common::function_d85a92c557ea5a52("ruby_mq");
      }

      player weapons::updatemovespeedscale();
      player.var_ff2e0673e13ac2ee = 0;
      player val::reset_all("carrying_perfusion_machine");
      player utility::ent_flag_clear("ruby_mq_slower");
    }

    return;
  }

  if(!level utility::flag("ruby_mq_voss_mars_start_picked") && !player utility::ent_flag("ruby_mq_voss_mars_start_picked")) {
    iprintlnbold("<dev string:x1d0>");

    player playsoundtoplayer("evt_mq_perfusion_machine_pickup", player);
    player function_60216db791d079fa();
    level.ruby_mq.var_b7a2a512051b1684.var_4da413b0a4ba22ba delete();
    level.ruby_mq.var_b7a2a512051b1684 delete();
    level utility::flag_set("ruby_mq_voss_mars_start_picked");
    player utility::ent_flag_set("ruby_mq_voss_mars_start_picked");
    player thread function_97457287a16a3f9a();
    level thread function_ca26a1e4f862f4cf();
    function_4ef47d3c5c627fb6();

    if(!player utility::ent_flag("ruby_mq_slower")) {
      var_e58d7a4f046100e2 = -0.25;
      player weapons::addextramovespeed("ruby_mq", var_e58d7a4f046100e2);

      if(!player common::function_8ff835bf23198a0("ruby_mq")) {
        player common::function_ac4bf3256b2545e3("ruby_mq", var_e58d7a4f046100e2);
      }

      player weapons::updatemovespeedscale();
      var_a7363c4b6db881c = ["sprint", "remote_killstreaks", "crouch", "prone"];
      player.var_ff2e0673e13ac2ee = 1;
      player val::set_array("carrying_perfusion_machine", var_a7363c4b6db881c, 0);
      player utility::ent_flag_set("ruby_mq_slower");
    }
  }
}

function function_1ed964f40e44b170(player) {
  iprintlnbold("<dev string:x1d0>");

  player playsoundtoplayer("evt_mq_perfusion_machine_pickup", player);
  player function_60216db791d079fa();
  level.ruby_mq.var_b7a2a512051b1684.var_4da413b0a4ba22ba delete();
  level.ruby_mq.var_b7a2a512051b1684 delete();
  level utility::flag_set("ruby_mq_voss_mars_start_picked");
  player utility::ent_flag_set("ruby_mq_voss_mars_start_picked");
  level utility::flag_clear("ruby_mq_step_11_perfusion_machine_dropped");
  player thread function_97457287a16a3f9a();

  if(!player utility::ent_flag("ruby_mq_slower")) {
    var_e58d7a4f046100e2 = -0.25;
    player weapons::addextramovespeed("ruby_mq", var_e58d7a4f046100e2);

    if(!player common::function_8ff835bf23198a0("ruby_mq")) {
      player common::function_ac4bf3256b2545e3("ruby_mq", var_e58d7a4f046100e2);
    }

    player weapons::updatemovespeedscale();
    var_a7363c4b6db881c = ["sprint", "remote_killstreaks", "crouch", "prone"];
    player.var_ff2e0673e13ac2ee = 1;
    player val::set_array("carrying_perfusion_machine", var_a7363c4b6db881c, 0);
    player utility::ent_flag_set("ruby_mq_slower");
  }

  self delete();
}

function private function_ca26a1e4f862f4cf() {
  level endon(#"game_ended");
  wait 1;
  level thread zm_quest::function_d5ef98341fd6a057([#"hash_dd6b688cacb8a8b7"]);
}

function function_773abb17a029beba(interact, player) {
  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
}

function private function_da18b8382b9d5723(interact, player) {
  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled && !utility::flag("ruby_mq_voss_mars_start_picked")) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/pick_up", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
}

function private function_467460bb82e84f23() {
  level endon(#"game_ended");
  level utility::flag_wait("ruby_mq_s3_orrery_defend_success");
  level.ruby_mq.var_3150bc6e12cf8a52 = utility::getStruct("step4_perfusion_mars_interact", "targetname");
  level.ruby_mq.var_f9b32aca0736677e = interaction::register_interact(level.ruby_mq.var_3150bc6e12cf8a52.origin, 100, &function_3d333ee1c5303c3b);
  level.ruby_mq.var_f9b32aca0736677e sethintonobstruction("show");
  level.ruby_mq.var_f9b32aca0736677e interaction::function_316e9b54139e4683(&function_cc09b21168c6d1a2);
}

function private function_3d333ee1c5303c3b(player) {
  if(utility::flag("ruby_mq_voss_mars_start_picked") && player utility::ent_flag("ruby_mq_voss_mars_start_picked")) {
    player utility::ent_flag_clear("ruby_mq_voss_mars_start_picked");
    level utility::flag_clear("ruby_mq_voss_mars_start_picked");
    player playsoundtoplayer("evt_mq_perfusion_machine_place", player);

    iprintlnbold("<dev string:x1ef>");

    level thread function_e14505e8a1836b19();
    player notify(#"hash_a32b32af9724c297");
    player function_ea846a83d774cd42();
    level.ruby_mq.var_6bcff70ff5ad2a57 = utility::spawn_model(%"sat_zm_perfusion_machine_container_fxanim", level.ruby_mq.var_3150bc6e12cf8a52.origin, level.ruby_mq.var_3150bc6e12cf8a52.angles);
    level.ruby_mq.var_6bcff70ff5ad2a57 solid();
    level.ruby_mq.var_6bcff70ff5ad2a57.var_4da413b0a4ba22ba = utility::spawn_model(%"c_sat_zmb_global_brain", level.ruby_mq.var_6bcff70ff5ad2a57.origin + (0, 0, 11), level.ruby_mq.var_6bcff70ff5ad2a57.angles + (0, 90, 0));
    level.ruby_mq.var_6bcff70ff5ad2a57.var_4da413b0a4ba22ba linkTo(level.ruby_mq.var_6bcff70ff5ad2a57);
    level.ruby_mq.var_6bcff70ff5ad2a57 setscriptablepartstate("idle", "on");

    if(player utility::ent_flag("ruby_mq_slower")) {
      player weapons::removeextramovespeed("ruby_mq");

      if(player common::function_8ff835bf23198a0("ruby_mq")) {
        player common::function_d85a92c557ea5a52("ruby_mq");
      }

      player weapons::updatemovespeedscale();
      player.var_ff2e0673e13ac2ee = 0;
      player val::reset_all("carrying_perfusion_machine");
      player utility::ent_flag_clear("ruby_mq_slower");
    }

    waitframe();
    level utility::flag_set("ruby_mq_perfusion_placed_mars");
    return;
  }

  if(utility::flag("ruby_mq_perfusion_placed_mars")) {
    if(level utility::flag("mq_mars_connect_interact")) {
      return;
    }

    level utility::flag_set("mq_mars_connect_interact");
    params = {
      #var_c606ae2ef145f67e: &"zm_sat_ruby/mq_connect_perfusion", #use_object: self, #hold_time: 3, #var_d7c6a535c5ff30e1: #"ruby_mq"};
    result = player zm_quest::function_e4eb2d1c1bd8fc4e(params);

    if(result) {
      if(isDefined(level.ruby_mq.var_199cdbe1095db27a)) {
        level.ruby_mq.var_199cdbe1095db27a delete();
      }

      var_90ce8e39ebce35ee = utility::getStruct("step4_perfusion_connect_on", "targetname");
      var_1ffc36adaa2633fc = utility::spawn_model("sat_zm_perfusion_machine_wire_02", var_90ce8e39ebce35ee.origin, var_90ce8e39ebce35ee.angles);
      level utility::flag_set("ruby_mq_alien_spawned");

      iprintlnbold("<dev string:x206>");

      var_21a4d0c3cdc24f54 = getEnt("ruby_boss_uranus_panel_script_model", #targetname);
      var_21a4d0c3cdc24f54 utility::function_7c10ea82c1e305b8("material", "on");
      var_49526565ac23598e = getEnt("mq_console_wall_01", "script_noteworthy");
      var_49526465ac23575b = getEnt("mq_console_wall_02", "script_noteworthy");
      var_49526565ac23598e utility::function_7c10ea82c1e305b8("material", "on");
      var_49526465ac23575b utility::function_7c10ea82c1e305b8("material", "on");
      earthquake(0.4, 4, level.ruby_mq.var_3150bc6e12cf8a52.origin, 600);
      playrumbleonposition("artillery_rumble_light", level.ruby_mq.var_3150bc6e12cf8a52.origin);
      level utility::flag_set("ruby_mq_power_generator_initiated");
      level utility::flag_set("open_mars_to_observatory_portal");
      level utility::flag_set("open_mars_portal");
      activateworldevent("we_lgt_teleporter_mars");
      zm_quest::function_317ab028e5aff982();

      foreach(player in level.players) {
        player val::reset(#"ruby_mq", "round_spawning_ignore_player");
      }

      level notify(#"hash_683517d0011a12cd");
      zm_quest::function_d04a18ed4295a8cd();
      level function_c7ad3f2629230a2b();
      level thread function_9edeba7468fdc724();
      level thread function_31ac37ff2a1007b3();
      function_4ef47d3c5c627fb6();
      level utility::flag_clear("ruby_mq_perfusion_placed_mars");
    } else {
      level utility::flag_clear("mq_mars_connect_interact");
    }

    return;
  }

  if(level utility::flag("ruby_mq_bells_reset") && !level utility::flag("ruby_mq_alien_cooldown")) {
    if(!utility::flag("ruby_mq_alien_spawned")) {
      level thread function_b2c650c59435e868();
      level thread function_9edeba7468fdc724();
      level thread function_31ac37ff2a1007b3();
      playsoundatpos(level.ruby_mq.var_6bcff70ff5ad2a57.origin, "evt_mq_luring_echos");
      level utility::flag_clear("ruby_mq_bells_reset");
      function_4ef47d3c5c627fb6();
    }
  }
}

function private function_e14505e8a1836b19() {
  level endon(#"game_ended");
  wait 1;
  level thread zm_quest::function_d5ef98341fd6a057([#"hash_b044e44085cc9c98"]);
}

function private function_c7ad3f2629230a2b() {
  level endon(#"game_ended");
  wait 1.5;
  level thread zm_quest::function_d5ef98341fd6a057([#"hash_d063cf7bc513080a"]);
  wait 5;
  playsoundatpos(level.ruby_mq.var_6bcff70ff5ad2a57.origin, "evt_mq_luring_echos");
}

function private function_b2c650c59435e868() {
  level endon(#"game_ended");
  wait 1;
  playsoundatpos(level.ruby_mq.var_6bcff70ff5ad2a57.origin, "evt_mq_luring_echos");
}

function private function_cc09b21168c6d1a2(interact, player) {
  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled) {
    if(player utility::ent_flag("ruby_mq_voss_mars_start_picked")) {
      return {
        #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/mq_perfusion_place", #type: "HINT_BUTTON"};
    } else if(utility::flag("ruby_mq_perfusion_placed_mars") && !utility::flag("ruby_mq_power_generator_initiated")) {
      return {
        #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/mar_perfusion_gen", #type: "HINT_BUTTON"};
    } else if(utility::flag("ruby_mq_bells_reset") && !level utility::flag("ruby_mq_alien_cooldown") && !level utility::flag("ruby_mq_alien_spawned")) {
      return {
        #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/mars_sound_attractor", #type: "HINT_BUTTON"};
    } else {
      return {
        #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
    }

    return;
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
}

function private function_31ac37ff2a1007b3() {
  level endon(#"hash_6833fd39a983beab");
  level endon(#"game_ended");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_f9073b9a68fe2fe = 180;
  } else {
    var_f9073b9a68fe2fe = 35;
  }

  for(i = 1; i < var_f9073b9a68fe2fe; i++) {
    iprintlnbold(i);

    wait 1;
  }

  level notify(#"hash_8c1af33546f81ce5");
  level thread function_69b489d0092bfd32();
}

function private function_d57d1aa930d780f1() {
  level endon(#"hash_6833fd39a983beab");
  level endon(#"hash_8c1af33546f81ce5");
  level endon(#"game_ended");
  wait 11;
  level thread function_6c852297f4171eb6();

  while(true) {
    if(level.ruby_mq.var_6e70958170ad902f) {
      playsoundatpos(level.ruby_mq.var_6e70958170ad902f.origin, "evt_mq_alien_artifact_calling");
    }

    wait 3;
  }
}

function private function_69b489d0092bfd32() {
  level endon(#"game_ended");

  if(isDefined(level.ruby_mq.var_6e70958170ad902f)) {
    level.ruby_mq.var_6e70958170ad902f moveTo(level.ruby_mq.var_37905f60a75abf14.origin, 2);
    level.ruby_mq.var_6e70958170ad902f waittill(#"movedone");
    level.ruby_mq.var_6e70958170ad902f moveTo(level.ruby_mq.var_2187c23bbdf26a10.origin, 1);
    level.ruby_mq.var_6e70958170ad902f waittill(#"movedone");

    if(isDefined(level.ruby_mq.var_6e70958170ad902f)) {
      level.ruby_mq.var_6e70958170ad902f delete();
    }
  }

  level utility::flag_clear("ruby_mq_alien_arena_center_first");
  level utility::flag_clear("ruby_mq_alien_spawned");
  level utility::flag_set("ruby_mq_bells_reset");

  if(!level utility::flag("ruby_mq_alien_cooldown")) {
    level utility::flag_set("ruby_mq_alien_cooldown");
    level.ruby_mq.var_fdec718b4523c728 = zm_round_logic::function_c00961f92fc28240() + 1;
    level callback::add("on_round_start", &function_158b7372d20535db);
  }

  function_4ef47d3c5c627fb6();
}

function private function_158b7372d20535db(params) {
  level callback::remove("on_round_start", &function_158b7372d20535db);
  level.ruby_mq.var_fdec718b4523c728 = undefined;
  level utility::flag_clear("ruby_mq_alien_spawned");
  level utility::flag_clear("ruby_mq_alien_cooldown");
  function_4ef47d3c5c627fb6();
}

function private function_7a46234f4ff1f26() {}

function function_e0386829059b2f8c(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait("ruby_mq_perfusion_placed_mars");
  function_4ef47d3c5c627fb6();
  level utility::flag_wait("ruby_mq_alien_artifact_picked");
}

function function_e71c6c59bfc4b5f9(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    zm_quest::function_b57dfe9625966b0b(#"ruby_mq_artifact", 0, #"alien", 1);
    level utility::flag_set("ruby_mq_alien_artifact_picked");
    level utility::flag_set("ruby_mq_power_generator_initiated");
    level utility::flag_set("ruby_mq_alien_arena_center_first");

    if(isDefined(level.ruby_mq.var_f9b32aca0736677e)) {
      level.ruby_mq.var_f9b32aca0736677e delete();
    }

    if(isDefined(level.ruby_mq.var_199cdbe1095db27a)) {
      level.ruby_mq.var_199cdbe1095db27a delete();
    }

    var_90ce8e39ebce35ee = utility::getStruct("step4_perfusion_connect_on", "targetname");
    var_1ffc36adaa2633fc = utility::spawn_model("sat_zm_perfusion_machine_wire_02", var_90ce8e39ebce35ee.origin, var_90ce8e39ebce35ee.angles);
  }
}

function private function_fc097748e2aee289() {
  var_918537836b81ee66 = ["step4_bell_1", "step4_bell_2", "step4_bell_3", "step4_bell_4", "step4_bell_5"];
  var_ae832503748ee77c = ["step4_echo_pillar_1", "step4_echo_pillar_2", "step4_echo_pillar_3", "step4_echo_pillar_4"];
  level.ruby_mq.var_b4cb2bcb2f245420 = [];

  for(i = 0; i < var_918537836b81ee66.size; i++) {
    var_77c29874488dbdc1 = utility::getStruct(var_918537836b81ee66[i], "targetname");
    level.ruby_mq.var_b4cb2bcb2f245420[i] = utility::spawn_model("sat_zm_echo_cymbal_top", var_77c29874488dbdc1.origin, var_77c29874488dbdc1.angles);
    level.ruby_mq.var_b4cb2bcb2f245420[i] solid();
    level.ruby_mq.var_b4cb2bcb2f245420[i] setCanDamage(1);
    level.ruby_mq.var_b4cb2bcb2f245420[i].health = 999999;
    level.ruby_mq.var_b4cb2bcb2f245420[i].id = i + 1;
    level.ruby_mq.var_b4cb2bcb2f245420[i].var_9afd5f7d9ef8a788 = 0;
    level.ruby_mq.var_b4cb2bcb2f245420[i] thread function_e7709f40b9455fbb();
  }

  for(i = 0; i < var_ae832503748ee77c.size; i++) {
    var_fe3d40e2aa954ccc = utility::getStruct(var_ae832503748ee77c[i], "targetname");
    var_9d2dc72b073074be = utility::spawn_model("sat_zm_echo_cymbal", var_fe3d40e2aa954ccc.origin, var_fe3d40e2aa954ccc.angles);
  }
}

function private function_e7709f40b9455fbb() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"damage", idamage, eattacker, vhitdir, var_8bc0ee7f93665fd1, smeansofdeath, modelname);

    if(isPlayer(eattacker) && isDefined(level.ruby_mq.var_6e70958170ad902f) && !level utility::flag("ruby_mq_alien_fly_back")) {
      iprintlnbold("<dev string:x228>");

      if(self.id == 1 && level.ruby_mq.var_b4cb2bcb2f245420[0].var_9afd5f7d9ef8a788 == 0 && !level.ruby_mq.var_6e70958170ad902f utility::ent_flag("ruby_mq_alien_moving")) {
        level.ruby_mq.var_6e70958170ad902f utility::ent_flag_set("ruby_mq_alien_moving");
        level thread function_3085e3ca384e1d16();
        level.ruby_mq.var_b4cb2bcb2f245420[0].var_9afd5f7d9ef8a788 = 1;
        level.ruby_mq.var_b4cb2bcb2f245420[0] setscriptablepartstate("fx", "on");
        playsoundatpos(level.ruby_mq.var_b4cb2bcb2f245420[0].origin, "evt_mq_pillar_cymbal_hit_01");
        level notify(#"hash_6833fd39a983beab");
        level.ruby_mq.var_6e70958170ad902f moveTo(level.ruby_mq.var_fd6674d131081fb1.origin, 2);
        level.ruby_mq.var_6e70958170ad902f waittill(#"movedone");

        if(isDefined(level.ruby_mq.var_6e70958170ad902f)) {
          level.ruby_mq.var_6e70958170ad902f utility::ent_flag_clear("ruby_mq_alien_moving");
        }
      } else if(self.id == 2 && level.ruby_mq.var_b4cb2bcb2f245420[0].var_9afd5f7d9ef8a788 == 1 && level.ruby_mq.var_b4cb2bcb2f245420[1].var_9afd5f7d9ef8a788 == 0 && !level.ruby_mq.var_6e70958170ad902f utility::ent_flag("ruby_mq_alien_moving")) {
        level.ruby_mq.var_6e70958170ad902f utility::ent_flag_set("ruby_mq_alien_moving");
        level.ruby_mq.var_b4cb2bcb2f245420[1].var_9afd5f7d9ef8a788 = 1;
        level.ruby_mq.var_b4cb2bcb2f245420[1] setscriptablepartstate("fx", "on");
        playsoundatpos(level.ruby_mq.var_b4cb2bcb2f245420[1].origin, "evt_mq_pillar_cymbal_hit_02");
        level.ruby_mq.var_6e70958170ad902f moveTo(level.ruby_mq.var_fd6671d131081918.origin, 2);
        level.ruby_mq.var_6e70958170ad902f waittill(#"movedone");

        if(isDefined(level.ruby_mq.var_6e70958170ad902f)) {
          level.ruby_mq.var_6e70958170ad902f utility::ent_flag_clear("ruby_mq_alien_moving");
        }
      } else if(self.id == 3 && level.ruby_mq.var_b4cb2bcb2f245420[1].var_9afd5f7d9ef8a788 == 1 && level.ruby_mq.var_b4cb2bcb2f245420[2].var_9afd5f7d9ef8a788 == 0 && !level.ruby_mq.var_6e70958170ad902f utility::ent_flag("ruby_mq_alien_moving")) {
        level.ruby_mq.var_6e70958170ad902f utility::ent_flag_set("ruby_mq_alien_moving");
        level.ruby_mq.var_b4cb2bcb2f245420[2].var_9afd5f7d9ef8a788 = 1;
        level.ruby_mq.var_b4cb2bcb2f245420[2] setscriptablepartstate("fx", "on");
        playsoundatpos(level.ruby_mq.var_b4cb2bcb2f245420[2].origin, "evt_mq_pillar_cymbal_hit_03");
        level.ruby_mq.var_6e70958170ad902f moveTo(level.ruby_mq.var_fd6672d131081b4b.origin, 2);
        level.ruby_mq.var_6e70958170ad902f waittill(#"movedone");

        if(isDefined(level.ruby_mq.var_6e70958170ad902f)) {
          level.ruby_mq.var_6e70958170ad902f utility::ent_flag_clear("ruby_mq_alien_moving");
        }
      } else if(self.id == 4 && level.ruby_mq.var_b4cb2bcb2f245420[2].var_9afd5f7d9ef8a788 == 1 && level.ruby_mq.var_b4cb2bcb2f245420[3].var_9afd5f7d9ef8a788 == 0 && !level.ruby_mq.var_6e70958170ad902f utility::ent_flag("ruby_mq_alien_moving")) {
        level.ruby_mq.var_6e70958170ad902f utility::ent_flag_set("ruby_mq_alien_moving");
        level.ruby_mq.var_b4cb2bcb2f245420[3].var_9afd5f7d9ef8a788 = 1;
        level.ruby_mq.var_b4cb2bcb2f245420[3] setscriptablepartstate("fx", "on");
        playsoundatpos(level.ruby_mq.var_b4cb2bcb2f245420[3].origin, "evt_mq_pillar_cymbal_hit_04");
        level.ruby_mq.var_6e70958170ad902f moveTo(level.ruby_mq.var_fd6677d13108264a.origin, 2);
        level.ruby_mq.var_6e70958170ad902f waittill(#"movedone");

        if(isDefined(level.ruby_mq.var_6e70958170ad902f)) {
          level.ruby_mq.var_6e70958170ad902f utility::ent_flag_clear("ruby_mq_alien_moving");
        }
      } else if(self.id == 5 && level.ruby_mq.var_b4cb2bcb2f245420[3].var_9afd5f7d9ef8a788 == 1 && !level.ruby_mq.var_6e70958170ad902f utility::ent_flag("ruby_mq_alien_moving")) {
        level.ruby_mq.var_b4cb2bcb2f245420[4] setscriptablepartstate("fx", "on");
        playsoundatpos(level.ruby_mq.var_b4cb2bcb2f245420[3].origin, "evt_mq_pillar_cymbal_hit_05");
        level thread function_fecc528c16803226();

        if(!level utility::flag("ruby_mq_alien_arena_center_first")) {
          level thread function_b8a1f3af75493083();
          level utility::flag_set("ruby_mq_alien_arena_center_first");
          level notify(#"hash_f6202fdf7d15be7b");
        }

        level thread function_ec501de9bc6cae19();
      }

      function_4ef47d3c5c627fb6();
    }

    wait 0.5;
  }
}

function private function_3085e3ca384e1d16() {
  level endon(#"hash_f6202fdf7d15be7b");
  level endon(#"game_ended");
  level endon(#"hash_93b1001a149e3e0b");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_f9073b9a68fe2fe = 180;
  } else {
    var_f9073b9a68fe2fe = 25;
  }

  for(i = 1; i < var_f9073b9a68fe2fe; i++) {
    iprintlnbold(i);

    wait 1;
  }

  level thread function_b27073b321f0f108();
}

function private function_ec501de9bc6cae19() {
  self notify(#"hash_81c0783fac3e616d");
  self endon(#"hash_81c0783fac3e616d");
  level endon(#"game_ended");
  level endon(#"hash_accc0b0deb112b10");
  level endon(#"hash_93b1001a149e3e0b");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_f9073b9a68fe2fe = 180;
  } else {
    var_f9073b9a68fe2fe = 30;
  }

  for(i = 1; i < var_f9073b9a68fe2fe; i++) {
    iprintlnbold(i);

    wait 1;
  }

  level thread function_b27073b321f0f108();
}

function private function_fecc528c16803226() {
  level endon(#"game_ended");
  level.ruby_mq.var_b4cb2bcb2f245420[4] thread utility::stop_loop_sound_on_entity("evt_mq_pillar_cymbal_hit_sing_lp");
  wait 0.2;
  level.ruby_mq.var_b4cb2bcb2f245420[4] thread utility::play_loop_sound_on_entity("evt_mq_pillar_cymbal_hit_sing_lp");
}

function private function_b27073b321f0f108() {
  level endon(#"game_ended");
  level.ruby_mq.var_b4cb2bcb2f245420[4] thread utility::stop_loop_sound_on_entity("evt_mq_pillar_cymbal_hit_sing_lp");
  level utility::flag_set("ruby_mq_alien_fly_back");

  if(level.ruby_mq.var_6e70958170ad902f utility::ent_flag("ruby_mq_alien_moving")) {
    level.ruby_mq.var_6e70958170ad902f utility::ent_flag_clear("ruby_mq_alien_moving");
  }

  level notify(#"ruby_mq_bells_reset");

  for(i = 0; i < level.ruby_mq.var_b4cb2bcb2f245420.size; i++) {
    level.ruby_mq.var_b4cb2bcb2f245420[i].var_9afd5f7d9ef8a788 = 0;
  }

  if(!level utility::flag("ruby_mq_alien_cooldown")) {
    level utility::flag_set("ruby_mq_alien_cooldown");
    level.ruby_mq.var_fdec718b4523c728 = zm_round_logic::function_c00961f92fc28240() + 1;
    level callback::add("on_round_start", &function_158b7372d20535db);
  }

  level battlechatter_mp::trysaylocalsound(level.players[0], #"bc_flavor_player_negative");
  function_4ef47d3c5c627fb6();

  if(isDefined(level.ruby_mq.var_6e70958170ad902f)) {
    wait 0.5;

    if(isDefined(level.ruby_mq.var_6e70958170ad902f)) {
      level.ruby_mq.var_6e70958170ad902f.var_8a93c8d541818cdf setscriptablepartstate("vanish", "on");
    }

    if(isDefined(level.ruby_mq.var_6e70958170ad902f)) {
      level.ruby_mq.var_6e70958170ad902f moveTo(level.ruby_mq.var_37905f60a75abf14.origin, 8);
      level.ruby_mq.var_6e70958170ad902f waittill(#"movedone");
    }

    if(isDefined(level.ruby_mq.var_6e70958170ad902f)) {
      level.ruby_mq.var_6e70958170ad902f moveTo(level.ruby_mq.var_2187c23bbdf26a10.origin, 2);
      level.ruby_mq.var_6e70958170ad902f waittill(#"movedone");
    }

    if(isDefined(level.ruby_mq.var_6e70958170ad902f)) {
      level.ruby_mq.var_6e70958170ad902f delete();
    }
  }

  level utility::flag_clear("ruby_mq_alien_arena_center_first");
  level utility::flag_set("ruby_mq_bells_reset");
  level utility::flag_clear("ruby_mq_alien_fly_back");
}

function private function_1d5c60addc0d67c6() {
  level.ruby_mq.var_2187c23bbdf26a10 = utility::getStruct("step4_alien_mars_s1_1", "targetname");
  level.ruby_mq.var_37905f60a75abf14 = utility::getStruct("step4_alien_mars_s1_2", "targetname");
  level.ruby_mq.var_8b283e1987128e44 = utility::getStruct("step4_alien_mars_s1_3", "targetname");
  level.ruby_mq.var_fd6674d131081fb1 = utility::getStruct("step4_alien_bell_1", "targetname");
  level.ruby_mq.var_fd6671d131081918 = utility::getStruct("step4_alien_bell_2", "targetname");
  level.ruby_mq.var_fd6672d131081b4b = utility::getStruct("step4_alien_bell_3", "targetname");
  level.ruby_mq.var_fd6677d13108264a = utility::getStruct("step4_alien_bell_4", "targetname");
  level.ruby_mq.var_95dbd2dfae17fd3f = utility::getStructArray("step4_alien_energy", "targetname");
}

function private function_9edeba7468fdc724() {
  level.ruby_mq.var_6e70958170ad902f = utility::spawn_model("sat_zm_alien_artifact_fxanim", level.ruby_mq.var_2187c23bbdf26a10.origin, level.ruby_mq.var_2187c23bbdf26a10.angles);
  level.ruby_mq.var_6e70958170ad902f setscriptablepartstate("anim", "fly");
  level.ruby_mq.var_6e70958170ad902f setscriptablepartstate("audio", "play_sound");
  level.ruby_mq.var_6e70958170ad902f.var_8a93c8d541818cdf = spawnscriptable(%"sat_zm_ruby_alien_artifact_fx", level.ruby_mq.var_2187c23bbdf26a10.origin, level.ruby_mq.var_2187c23bbdf26a10.angles);
  waitframe();
  level.ruby_mq.var_6e70958170ad902f.var_8a93c8d541818cdf utility::scriptable_setparententity(level.ruby_mq.var_6e70958170ad902f);
  level.ruby_mq.var_6e70958170ad902f.var_8a93c8d541818cdf setscriptablepartstate("trail", "on");
  level utility::flag_set("ruby_mq_alien_spawned");
  level thread function_9be1c9db9ab6d9d7(level.ruby_mq.var_6e70958170ad902f);
  level thread function_77f3ea68bc22c89b();
}

function private function_6c852297f4171eb6() {
  level endon(#"game_ended");
  wait 0.5;

  foreach(player in level.players) {
    if(player zm_vo::function_c8eac744bb525580()) {
      if(!level utility::flag("vo_alien_spotted")) {
        level utility::flag_set("vo_alien_spotted");
        player thread zm_vo::function_8c1a12974bd11f01(#"hash_c8dcb38ac98662fb", #"hash_5212ed7ec42f115a");
        return;
      }
    }
  }

  if(!level utility::flag("vo_alien_spotted")) {
    level utility::flag_set("vo_alien_spotted");

    if(isDefined(level.players[0])) {
      level.players[0] thread zm_vo::function_8c1a12974bd11f01(#"hash_c8dcb38ac98662fb", #"hash_5212ed7ec42f115a");
      return;
    }
  }
}

function private function_77f3ea68bc22c89b() {
  level endon(#"game_ended");
  self endon(#"death");
  level endon(#"hash_f6202fdf7d15be7b");
  level endon(#"ruby_mq_bells_reset");
  level endon(#"hash_93b1001a149e3e0b");
  level endon(#"hash_accc0b0deb112b10");

  while(true) {
    foreach(player in level.players) {
      if(player playerads() == 1) {
        var_4bdae59d5f679b9f = anglesToForward(player getplayerangles());
        var_a6d90bf6452f4038 = vectorNormalize(level.ruby_mq.var_6e70958170ad902f.origin - player.origin);
        dot = vectordot(var_4bdae59d5f679b9f, var_a6d90bf6452f4038);

        if(dot < 0.99) {
          continue;
        }

        dist_sq = distancesquared(level.ruby_mq.var_6e70958170ad902f.origin, player.origin);

        if(dist_sq > 225000000) {
          iprintlnbold("<dev string:x235>");

          continue;
        }

        trace = player function_1f5417d7decdf545();

        if(trace["entity"] == level.ruby_mq.var_6e70958170ad902f) {
          if(trace["entity"] == level.ruby_mq.var_6e70958170ad902f) {
            iprintlnbold("<dev string:x243>");

            wait 0.75;

            if(!level utility::flag("vo_alien_spotted_voss")) {
              level utility::flag_set("vo_alien_spotted_voss");
              level thread zm_quest::function_d5ef98341fd6a057([#"hash_29a15b1945deeb11"]);
              return;
            }
          }
        }
      }
    }

    waitframe();
  }
}

function private function_1f5417d7decdf545(collisioncontents, getsurfacetype, ignoreclutter, allowscriptables) {
  assert(isPlayer(self));
  return trace::ray_trace(self getEye(), self getEye() + anglesToForward(self getplayerangles()) * 25000);
}

function private function_9be1c9db9ab6d9d7(alien) {
  level endon(#"game_ended");
  level utility::flag_wait("ruby_mq_power_generator_initiated");

  if(isDefined(alien)) {
    alien moveTo(level.ruby_mq.var_37905f60a75abf14.origin, 3);
    alien waittill(#"movedone");
  }

  if(isDefined(alien)) {
    alien moveTo(level.ruby_mq.var_8b283e1987128e44.origin, 3);
    alien waittill(#"movedone");
  }

  alien solid();
  alien setCanDamage(1);
  alien.health = 999999;
  alien thread function_17ca220ee81736a();
  level thread function_d57d1aa930d780f1();
  alien thread function_e6c4a9de24e18320();
}

function private function_17ca220ee81736a() {
  level endon(#"game_ended");
  self endon(#"death");
  level endon(#"hash_f6202fdf7d15be7b");
  level endon(#"stop_bobbing");
  level endon(#"hash_accc0b0deb112b10");
  n_offset = 20;

  while(true) {
    self movez(n_offset, 2.2, 0.7, 0.7);
    self waittill(#"movedone");
    self movez(n_offset * -1, 2.2, 0.7, 0.7);
    self waittill(#"movedone");
  }
}

function private function_e6c4a9de24e18320() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"damage", idamage, eattacker, vhitdir, var_8bc0ee7f93665fd1, smeansofdeath, modelname);

    if(isPlayer(eattacker)) {
      level notify(#"hash_93b1001a149e3e0b");
      level.ruby_mq.var_6e70958170ad902f.var_8a93c8d541818cdf setscriptablepartstate("hit", "on");
      level thread function_b27073b321f0f108();
      return;
    }

    wait 0.5;
  }
}

function private function_b8a1f3af75493083() {
  level endon(#"game_ended");
  var_5d82508f0ddc9531 = utility::getStruct("step4_alien_mars_s2_1", "targetname");
  level.ruby_mq.var_9b8e95d140450bab = utility::spawn_model("tag_origin", var_5d82508f0ddc9531.origin, var_5d82508f0ddc9531.angles);
  level.ruby_mq.var_6e70958170ad902f utility::ent_flag_set("ruby_mq_alien_moving");
  level.ruby_mq.var_6e70958170ad902f moveTo(level.ruby_mq.var_9b8e95d140450bab.origin, 5);
  level.ruby_mq.var_6e70958170ad902f waittill(#"movedone");
  level.ruby_mq.var_6e70958170ad902f utility::ent_flag_clear("ruby_mq_alien_moving");
  level thread function_65e9169784718c41();
  level thread function_c05b25974f00ec80();
}

function private function_65e9169784718c41() {
  level endon(#"game_ended");
  wait 2;
  level thread zm_quest::function_d5ef98341fd6a057([#"hash_604c035ba8fb6d24"]);
}

function private function_c05b25974f00ec80() {
  level endon(#"game_ended");
  level endon(#"ruby_mq_bells_reset");
  level endon(#"hash_93b1001a149e3e0b");
  level endon(#"hash_accc0b0deb112b10");
  var_1c772b6c5cc34857 = utility::getStructArray("step4_alien_path_higher", "targetname");
  var_3a12fd24a3788d49 = utility::getStructArray("step4_alien_path_lower", "targetname");

  while(true) {
    if(var_3a12fd24a3788d49.size == 0) {
      var_3a12fd24a3788d49 = utility::getStructArray("step4_alien_path_lower", "targetname");
    }

    if(var_1c772b6c5cc34857.size == 0) {
      var_1c772b6c5cc34857 = utility::getStructArray("step4_alien_path_higher", "targetname");
    }

    var_305cdc7e87a179a0 = randomintrange(1, 4);

    for(i = 0; i < var_305cdc7e87a179a0; i++) {
      var_2bb4ff0406088342 = utility::array_random(var_1c772b6c5cc34857);
      arrayremove(var_1c772b6c5cc34857, var_2bb4ff0406088342);
      level.ruby_mq.var_6e70958170ad902f moveTo(var_2bb4ff0406088342.origin, 3);
      level.ruby_mq.var_6e70958170ad902f waittill(#"movedone");
      var_a9512b7fc71a99a9 = randomintrange(2, 3);
      wait var_a9512b7fc71a99a9;
      level notify(#"stop_bobbing");
    }

    var_4efe1a4f9eab297a = randomintrange(1, 4);

    for(i = 0; i < var_4efe1a4f9eab297a; i++) {
      level thread vo_alien_moved_lower();
      var_f0831a2258f7c240 = utility::array_random(var_3a12fd24a3788d49);
      arrayremove(var_3a12fd24a3788d49, var_f0831a2258f7c240);
      level.ruby_mq.var_6e70958170ad902f moveTo(var_f0831a2258f7c240.origin, 3);
      level.ruby_mq.var_6e70958170ad902f waittill(#"movedone");
      var_5ff50fc9b638dca7 = interaction::register_interact(var_f0831a2258f7c240.origin, 70, &function_c713d7d100821d6f);
      var_5ff50fc9b638dca7 sethintonobstruction("show");
      var_5ff50fc9b638dca7 setusefov(360);
      var_5ff50fc9b638dca7 interaction::function_316e9b54139e4683(&function_52d69340e147c769);
      level.ruby_mq.var_6e70958170ad902f thread function_17ca220ee81736a();
      var_a9512b7fc71a99a9 = randomintrange(3, 5);
      wait var_a9512b7fc71a99a9;

      if(isDefined(var_5ff50fc9b638dca7)) {
        var_5ff50fc9b638dca7 delete();
      }

      level notify(#"stop_bobbing");
    }
  }
}

function private vo_alien_moved_lower() {
  level endon(#"game_ended");

  if(!level utility::flag("vo_alien_moved_lower")) {
    level utility::flag_set("vo_alien_moved_lower");
    wait 2;
    level thread zm_quest::function_d5ef98341fd6a057([#"hash_2d1f69d54671f1cf"]);
  }
}

function private function_c713d7d100821d6f(player) {
  level endon(#"game_ended");
  zm_quest::function_b57dfe9625966b0b(#"ruby_mq_artifact", 0, #"alien", 1);
  zm_quest::function_55fa563df88a2834(#"ruby_mq_artifact", #"alien", 1, player);

  foreach(var_80f4c46f63fc0e0e in level.players) {
    var_80f4c46f63fc0e0e utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_ruby_artifact_4");
  }

  level thread function_50986e952176e3d4(player);

  if(isDefined(level.ruby_mq.var_6e70958170ad902f)) {
    level.ruby_mq.var_6e70958170ad902f delete();
  }

  level utility::flag_set("ruby_mq_alien_artifact_picked");
  level notify(#"hash_accc0b0deb112b10");

  foreach(player in level.players) {
    player thread function_c473ef2ca3032767(0.5, 1);
  }

  level thread zm_quest::function_97dffdc4f7e787fe(undefined, undefined, undefined, undefined, 1, 1, 0, undefined, 1, undefined, 1);
  wait 2;
  level.ruby_mq.var_b4cb2bcb2f245420[4] thread utility::stop_loop_sound_on_entity("evt_mq_pillar_cymbal_hit_sing_lp");

  if(isDefined(self)) {
    self delete();
  }
}

function private function_52d69340e147c769(interact, player) {
  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/mq_grab_alien", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_50986e952176e3d4(player) {
  level endon(#"game_ended");
  wait 1.7;
  player thread zm_vo::function_8c1a12974bd11f01(#"hash_63fcc64b923fec3b", #"bc_flavor_player_positive");
}

function private function_5eba6bc11abcfd7b() {}

function function_e0386929059b31bf(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    if(isDefined(level.ruby_mq.var_f9b32aca0736677e)) {
      level.ruby_mq.var_f9b32aca0736677e delete();
    }

    return;
  }

  level utility::flag_wait("ruby_mq_alien_artifact_picked");
  level thread function_4196b1104087cbb3();
  level.ruby_mq.var_7755638ed8800403 = 0;
  function_4ef47d3c5c627fb6();
  level utility::flag_wait("ruby_mq_complete");
}

function function_e71c6b59bfc4b3c6(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("ruby_mq_complete");
    level utility::flag_set("ruby_mq_artifact_mars_placed");
    level utility::flag_set("ruby_mq_all_5_melody_pillars_on");
    level utility::flag_set("ruby_mq_melody_obtained");
    level.ruby_mq.var_ffebe7a1a6ab9c8e = utility::getStruct("step4_alien_mars_interact", "targetname");
    var_b2ad9eb0e7f452b4 = utility::spawn_model("sat_zm_alien_artifact_fxanim", level.ruby_mq.var_ffebe7a1a6ab9c8e.origin, level.ruby_mq.var_ffebe7a1a6ab9c8e.angles);
    var_b2ad9eb0e7f452b4 setscriptablepartstate("anim", "idle");
    level thread function_4196b1104087cbb3();
    var_c6bdd200880b4bfd = ["step4_trigger_num_1", "step4_trigger_num_2", "step4_trigger_num_3", "step4_trigger_num_4", "step4_trigger_num_5"];
    var_3d0f6c333a30aa51 = ["step4_pillar_num_1", "step4_pillar_num_2", "step4_pillar_num_3", "step4_pillar_num_4", "step4_pillar_num_5"];
    var_dc0ffb582ecb84cf = ["step4_pillar_1", "step4_pillar_2", "step4_pillar_3", "step4_pillar_4", "step4_pillar_5"];
    level.ruby_mq.var_e2f32ef1fd6fc6d3 = [];
    level.ruby_mq.var_a978b7b0ed838c91 = [];
    level.ruby_mq.var_9b8a918ab0c5e115 = 0;

    for(i = 0; i < var_c6bdd200880b4bfd.size; i++) {
      level.ruby_mq.var_e2f32ef1fd6fc6d3[i] = getEnt(var_c6bdd200880b4bfd[i], #targetname);
      level.ruby_mq.var_e2f32ef1fd6fc6d3[i].id = i + 1;
      level.ruby_mq.var_e2f32ef1fd6fc6d3[i].structname = var_3d0f6c333a30aa51[i];
      level.ruby_mq.var_e2f32ef1fd6fc6d3[i].b_hit = 0;
      level.ruby_mq.var_e2f32ef1fd6fc6d3[i].var_4950659180be944b = 0;
      var_fe3d40e2aa954ccc = utility::getStruct(var_dc0ffb582ecb84cf[i], "targetname");
      level.ruby_mq.var_e2f32ef1fd6fc6d3[i].var_863fcbee4224ee90 = spawnscriptable(%"sat_zm_ruby_mars_pillar_fx", var_fe3d40e2aa954ccc.origin);
    }

    foreach(var_e1f63a86aaf6372b in level.ruby_mq.var_16120e7bf8d769e9) {
      for(i = 0; i < level.ruby_mq.var_e2f32ef1fd6fc6d3.size; i++) {
        if(var_e1f63a86aaf6372b == level.ruby_mq.var_e2f32ef1fd6fc6d3[i].id) {
          level.ruby_mq.var_e2f32ef1fd6fc6d3[i].num = var_e1f63a86aaf6372b;
        }
      }
    }

    waitframe();

    foreach(trigger in level.ruby_mq.var_e2f32ef1fd6fc6d3) {
      foreach(code in level.ruby_mq.var_16120e7bf8d769e9) {
        if(code == trigger.num) {
          var_13078c63cb77a6f4 = function_ae314d9ae98068be(trigger.id);
          trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8(var_13078c63cb77a6f4, "on");
        }

        waitframe();
      }
    }
  }

  function_4ef47d3c5c627fb6();
}

function private function_27f5a5e1c5f3c46b() {
  level.ruby_mq.var_ffebe7a1a6ab9c8e = utility::getStruct("step4_alien_mars_interact", "targetname");
  var_4ca5dcd0e7a17657 = interaction::register_interact(level.ruby_mq.var_ffebe7a1a6ab9c8e.origin, 100, &function_a2b4abff20b0db58);
  var_4ca5dcd0e7a17657 sethintonobstruction("show");
  var_4ca5dcd0e7a17657 interaction::function_316e9b54139e4683(&function_52d5667e57c2e739);
}

function private function_a2b4abff20b0db58(player) {
  level endon(#"game_ended");

  if(level utility::flag("ruby_mq_alien_artifact_picked") && !level utility::flag("ruby_mq_artifact_mars_placed")) {
    playsoundatpos(level.ruby_mq.var_ffebe7a1a6ab9c8e.origin, "evt_mq_alien_artifact_place");
    level utility::flag_set("ruby_mq_artifact_mars_placed");
    var_b2ad9eb0e7f452b4 = utility::spawn_model("sat_zm_alien_artifact_fxanim", level.ruby_mq.var_ffebe7a1a6ab9c8e.origin, level.ruby_mq.var_ffebe7a1a6ab9c8e.angles);
    var_b2ad9eb0e7f452b4 setscriptablepartstate("anim", "idle");
    level.ruby_mq.var_b8ae8849bb629810 = spawnscriptable(%"sat_zm_ruby_alien_artifact_fx", var_b2ad9eb0e7f452b4.origin);
    level.ruby_mq.var_b8ae8849bb629810 utility::scriptable_setparententity(var_b2ad9eb0e7f452b4);
    level.ruby_mq.var_b8ae8849bb629810 setscriptablepartstate("correct", "off");
    level thread function_7799f8f7d4cf9727(player);
    level thread function_5dee3087a7caaee1();
    var_476009a8dd59837d = ["step4_antenna_1", "step4_antenna_2", "step4_antenna_3", "step4_antenna_4", "step4_antenna_5"];
    var_9e040abc8b4e26b2 = ["step4_squadron_revolve_1", "step4_squadron_revolve_2", "step4_squadron_revolve_3", "step4_squadron_revolve_4", "step4_squadron_revolve_5"];
    var_3d0f6c333a30aa51 = ["step4_pillar_num_1", "step4_pillar_num_2", "step4_pillar_num_3", "step4_pillar_num_4", "step4_pillar_num_5"];
    level.ruby_mq.var_30ed590254b805a6 = [];
    level.ruby_mq.var_350eb2da74a0a693 = [];
    level.ruby_mq.var_6cbbfed678923fa7 = [];
    level.ruby_mq.var_8980d01adba9486a = [];
    level.ruby_mq.var_1b0bf2e4e133b453 = 0;
    level.ruby_mq.var_34cbe4af43131b7c = getEnt("step4_power_machine", "targetname");

    for(i = 0; i < var_476009a8dd59837d.size; i++) {
      var_c3bc50e7ccd9052b = utility::getStruct(var_476009a8dd59837d[i], "targetname");
      var_24ede2f63a0e4759 = utility::spawn_model("sat_zm_antenna_pillars_antenna", var_c3bc50e7ccd9052b.origin, var_c3bc50e7ccd9052b.angles);
      var_24ede2f63a0e4759.id = i + 1;
      var_24ede2f63a0e4759 thread function_47aebe50cce96969();
      level.ruby_mq.var_30ed590254b805a6[level.ruby_mq.var_30ed590254b805a6.size] = var_24ede2f63a0e4759;
      var_a294cde4048898a1 = utility::getStruct(var_9e040abc8b4e26b2[i], "targetname");
      var_b6161742cf676687 = utility::spawn_model("tag_origin", var_a294cde4048898a1.origin, var_a294cde4048898a1.angles);
      var_b6161742cf676687.id = i + 1;
      var_b6161742cf676687.structname = var_3d0f6c333a30aa51[i];
      var_b6161742cf676687.b_hit = 0;
      var_b6161742cf676687.trigger = level.ruby_mq.var_e2f32ef1fd6fc6d3[i];
      level.ruby_mq.var_6cbbfed678923fa7[level.ruby_mq.var_6cbbfed678923fa7.size] = var_b6161742cf676687;

      if(utility::issharedfuncdefined(#"ww_ruby", #"hash_eacf089357dac29a")) {
        utility::callsharedfunc(#"ww_ruby", #"hash_eacf089357dac29a", {
          #obj: var_b6161742cf676687
        });
      }

      waitframe();
      var_b6161742cf676687 callback::add("ww_ruby_revolve_start", &function_c63e4ed464d10bc1);
    }

    function_4ef47d3c5c627fb6();
    wait 1.25;
    playsoundatpos(level.ruby_mq.var_ffebe7a1a6ab9c8e.origin, "evt_mq_power_machine_on_fail");
  }
}

function private function_47aebe50cce96969() {
  self moveTo(self.origin + (0, 0, 67), 2);
}

function private function_c63e4ed464d10bc1(params) {
  if(!self.b_hit) {
    zm_quest::function_5b5c737326035ea(self.id - 1);
    level thread function_8d944316fe5f8013();

    iprintlnbold("<dev string:x25a>");

    self.b_hit = 1;
    basestring = "sign_alphabet_letter_02_";
    newstring = basestring + self.id;
    var_e46a1f99443af098 = utility::getStruct(self.structname, "targetname");
    self.trigger function_42a2e6c03a754d34(var_e46a1f99443af098);
    basestring = "evt_mq_pillar_symbol_0";
    newstring = basestring + self.trigger.num;
    playsoundatpos(self.origin, newstring);
    basestring = "step4_mdl_pillar_";
    newstring = basestring + self.id;
    var_9d2dc72b073074be = getEnt(newstring, "targetname");
    var_70234c4d51bdaab8 = function_13fc8c3423c65324(self.id);
    var_7a4f1802e5ef3cd = "blue::";
    var_805e6e3dd2f790c8 = var_7a4f1802e5ef3cd + var_70234c4d51bdaab8;
    var_9d2dc72b073074be setModel(var_805e6e3dd2f790c8);

    foreach(var_bc006453d24e4625 in level.ruby_mq.var_30ed590254b805a6) {
      if(var_bc006453d24e4625.id == self.id) {
        var_bc006453d24e4625 thread function_9de8a61e80ea421d();
      }
    }

    return;
  }
}

function function_13fc8c3423c65324(id) {
  switch (id) {
    case 1:
      return "sat_zm_antenna_pillars_03";
    case 2:
      return "sat_zm_antenna_pillars_04";
    case 3:
      return "sat_zm_antenna_pillars_05";
    case 4:
      return "sat_zm_antenna_pillars_02";
    case 5:
      return "sat_zm_antenna_pillars_01";
  }
}

function private function_7799f8f7d4cf9727(player) {
  level endon(#"game_ended");
  wait 1.7;
  player thread zm_vo::function_8c1a12974bd11f01(#"hash_4aed47cef363f81c", #"bc_flavor_player_positive");
  zm_quest::function_8934bb2a9028bdc5();
  wait 1;
  level thread zm_quest::function_d5ef98341fd6a057([#"hash_a58e4b04020d82a4"]);
}

function private function_52d5667e57c2e739(interact, player) {
  if(level utility::flag("ruby_mq_alien_artifact_picked") && !level utility::flag("ruby_mq_artifact_mars_placed")) {
    if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled) {
      return {
        #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/mq_artifact", #type: "HINT_BUTTON"};
    } else {
      return {
        #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
    }
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_5dee3087a7caaee1() {
  level callback::add("mars_pillar_symbol_pressed", &function_5edf685aad4261b5);
  var_c6bdd200880b4bfd = ["step4_trigger_num_1", "step4_trigger_num_2", "step4_trigger_num_3", "step4_trigger_num_4", "step4_trigger_num_5"];
  var_3d0f6c333a30aa51 = ["step4_pillar_num_1", "step4_pillar_num_2", "step4_pillar_num_3", "step4_pillar_num_4", "step4_pillar_num_5"];
  var_dc0ffb582ecb84cf = ["step4_pillar_1", "step4_pillar_2", "step4_pillar_3", "step4_pillar_4", "step4_pillar_5"];
  level.ruby_mq.var_e2f32ef1fd6fc6d3 = [];
  level.ruby_mq.var_a978b7b0ed838c91 = [];
  level.ruby_mq.var_9b8a918ab0c5e115 = 0;

  for(i = 0; i < var_c6bdd200880b4bfd.size; i++) {
    level.ruby_mq.var_e2f32ef1fd6fc6d3[i] = getEnt(var_c6bdd200880b4bfd[i], #targetname);
    level.ruby_mq.var_e2f32ef1fd6fc6d3[i].id = i + 1;
    level.ruby_mq.var_e2f32ef1fd6fc6d3[i].structname = var_3d0f6c333a30aa51[i];
    level.ruby_mq.var_e2f32ef1fd6fc6d3[i].b_hit = 0;
    level.ruby_mq.var_e2f32ef1fd6fc6d3[i].var_4950659180be944b = 0;
    var_fe3d40e2aa954ccc = utility::getStruct(var_dc0ffb582ecb84cf[i], "targetname");
    level.ruby_mq.var_e2f32ef1fd6fc6d3[i].var_863fcbee4224ee90 = spawnscriptable(%"sat_zm_ruby_mars_pillar_fx", var_fe3d40e2aa954ccc.origin);
  }

  foreach(var_e1f63a86aaf6372b in level.ruby_mq.var_16120e7bf8d769e9) {
    for(i = 0; i < level.ruby_mq.var_e2f32ef1fd6fc6d3.size; i++) {
      if(var_e1f63a86aaf6372b == level.ruby_mq.var_e2f32ef1fd6fc6d3[i].id) {
        level.ruby_mq.var_e2f32ef1fd6fc6d3[i].num = var_e1f63a86aaf6372b;
      }
    }
  }

  foreach(trigger in level.ruby_mq.var_e2f32ef1fd6fc6d3) {
    trigger thread function_d3084fb3c7466ba4();
  }
}

function private function_d3084fb3c7466ba4() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"damage", damage, eattacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(!self.b_hit && objweapon.basename == "sat_ww_ruby_zm") {
      self.b_hit = 1;
      return;
    } else if(!self.var_4950659180be944b) {
      foreach(var_bc006453d24e4625 in level.ruby_mq.var_30ed590254b805a6) {
        if(var_bc006453d24e4625.id == self.id) {
          self.var_4950659180be944b = 1;
          arrayremove(level.ruby_mq.var_30ed590254b805a6, var_bc006453d24e4625);
          level.ruby_mq.var_350eb2da74a0a693[level.ruby_mq.var_350eb2da74a0a693.size] = var_bc006453d24e4625.id;

          if(utility::issharedfuncdefined(#"ww_ruby", #"hash_2bb2c25b0c628369")) {
            utility::callsharedfunc(#"ww_ruby", #"hash_2bb2c25b0c628369", {
              #obj: var_bc006453d24e4625
            });
          }

          var_bc006453d24e4625 moveTo(var_bc006453d24e4625.origin + (0, 0, -67), 0.75);
          var_bc006453d24e4625 waittill(#"movedone");
          level battlechatter_mp::trysaylocalsound(eattacker, #"bc_flavor_player_negative");
          var_bc006453d24e4625 delete();

          if(level.ruby_mq.var_1b0bf2e4e133b453 == 0) {
            level.ruby_mq.var_1b0bf2e4e133b453 = 1;
            level.ruby_mq.var_23a3e12d4d943174 = zm_round_logic::function_c00961f92fc28240() + 1;
            level callback::add("on_round_start", &function_9f85066776623746);
          }
        }
      }

      foreach(var_1d4e5571e4c963c7 in level.ruby_mq.var_6cbbfed678923fa7) {
        if(var_1d4e5571e4c963c7.id == self.id) {
          arrayremove(level.ruby_mq.var_6cbbfed678923fa7, var_1d4e5571e4c963c7);
          level.ruby_mq.var_8980d01adba9486a[level.ruby_mq.var_8980d01adba9486a.size] = var_1d4e5571e4c963c7.id;

          if(utility::issharedfuncdefined(#"ww_ruby", #"hash_2bb2c25b0c628369")) {
            utility::callsharedfunc(#"ww_ruby", #"hash_2bb2c25b0c628369", {
              #obj: var_1d4e5571e4c963c7
            });
          }

          var_1d4e5571e4c963c7 callback::remove("ww_ruby_revolve_start", &function_c63e4ed464d10bc1);
          var_1d4e5571e4c963c7 delete();
        }
      }
    }

    wait 1;
  }
}

function private function_8d944316fe5f8013() {
  level.ruby_mq.var_79392d363e812265++;

  if(level.ruby_mq.var_79392d363e812265 == 5) {
    level utility::flag_set("ruby_mq_all_5_melody_pillars_on");
    level.ruby_mq.var_34cbe4af43131b7c setscriptablepartstate("anim", "on");
    function_4ef47d3c5c627fb6();
  }
}

function private function_9de8a61e80ea421d() {
  level endon(#"game_ended");

  while(true) {
    if(isDefined(self)) {
      self rotateby((0, 12, 0), 0.1);
    } else {
      return;
    }

    wait 0.1;
  }
}

function private function_9f85066776623746(params) {
  level endon(#"game_ended");

  foreach(trigger in level.ruby_mq.var_e2f32ef1fd6fc6d3) {
    if(trigger.var_4950659180be944b == 1) {
      trigger.var_4950659180be944b = 0;
    }
  }

  foreach(id in level.ruby_mq.var_350eb2da74a0a693) {
    basestring = "step4_antenna_";
    newstring = basestring + id;
    var_c3bc50e7ccd9052b = utility::getStruct(newstring, "targetname");
    var_24ede2f63a0e4759 = utility::spawn_model("sat_zm_antenna_pillars_antenna", var_c3bc50e7ccd9052b.origin, var_c3bc50e7ccd9052b.angles);
    var_24ede2f63a0e4759.id = id;
    var_24ede2f63a0e4759 moveTo(var_24ede2f63a0e4759.origin + (0, 0, 67), 2);
    var_24ede2f63a0e4759 waittill(#"movedone");
    level.ruby_mq.var_30ed590254b805a6[level.ruby_mq.var_30ed590254b805a6.size] = var_24ede2f63a0e4759;
  }

  foreach(id in level.ruby_mq.var_8980d01adba9486a) {
    basestring = "step4_squadron_revolve_";
    newstring = basestring + id;
    var_28c2a13a2f193542 = "step4_pillar_num_";
    var_b8d8a3baec9a6b0d = var_28c2a13a2f193542 + id;
    var_a294cde4048898a1 = utility::getStruct(newstring, "targetname");
    var_b6161742cf676687 = utility::spawn_model("tag_origin", var_a294cde4048898a1.origin, var_a294cde4048898a1.angles);
    var_b6161742cf676687.id = id;
    var_b6161742cf676687.structname = var_b8d8a3baec9a6b0d;
    var_b6161742cf676687.b_hit = 0;

    foreach(trigger in level.ruby_mq.var_e2f32ef1fd6fc6d3) {
      if(var_b6161742cf676687.id == trigger.id) {
        var_b6161742cf676687.trigger = trigger;
      }
    }

    level.ruby_mq.var_6cbbfed678923fa7[level.ruby_mq.var_6cbbfed678923fa7.size] = var_b6161742cf676687;

    if(utility::issharedfuncdefined(#"ww_ruby", #"hash_eacf089357dac29a")) {
      utility::callsharedfunc(#"ww_ruby", #"hash_eacf089357dac29a", {
        #obj: var_b6161742cf676687
      });
    }

    waitframe();
    var_b6161742cf676687 callback::add("ww_ruby_revolve_start", &function_c63e4ed464d10bc1);
  }

  level callback::remove("on_round_start", &function_9f85066776623746);
  level.ruby_mq.var_8980d01adba9486a = undefined;
  level.ruby_mq.var_8980d01adba9486a = [];
  level.ruby_mq.var_350eb2da74a0a693 = undefined;
  level.ruby_mq.var_350eb2da74a0a693 = [];
  level.ruby_mq.var_23a3e12d4d943174 = undefined;
  level.ruby_mq.var_1b0bf2e4e133b453 = 0;
}

function private function_42a2e6c03a754d34(var_e46a1f99443af098) {
  self.interact = interaction::register_interact(var_e46a1f99443af098.origin, 100, &function_8fa6dfc8b5d9d551);
  self.interact sethintonobstruction("show");
  self.interact.var_58935c39e5c5fea9 = 0;
  self.interact interaction::function_316e9b54139e4683(&function_eaa4915ed463427);
  self.interact.trigger = self;
}

function private function_8fa6dfc8b5d9d551(player) {
  if(!utility::flag("ruby_mq_all_5_melody_pillars_on")) {
    return;
  }

  if(level utility::flag("ruby_mq_melody_cooldown") || level utility::flag("ruby_mq_complete") || self.var_58935c39e5c5fea9 == 1) {
    return;
  }

  params = spawnStruct();
  params.trigger = self.trigger;
  params.player = player;
  callback::callback("mars_pillar_symbol_pressed", params);
}

function private function_eaa4915ed463427(interact, player) {
  if(level utility::flag("ruby_mq_melody_cooldown") || level utility::flag("ruby_mq_complete") || !level utility::flag("ruby_mq_all_5_melody_pillars_on") || interact.var_58935c39e5c5fea9 == 1) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/mq_mars_symbol", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_986ee2b250185de5(var_5e2221840c5be55d) {
  foreach(player in level.players) {
    if(player zm_vo::function_c8eac744bb525580() && !level utility::flag("vo_melody_puzzle_first_interact")) {
      player thread zm_vo::function_8c1a12974bd11f01(#"hash_6859ec17426048fa", #"hash_5212ed7ec42f115a");
      level utility::flag_set("vo_melody_puzzle_first_interact");
      return;
    }
  }

  if(!level utility::flag("vo_melody_puzzle_first_interact")) {
    var_5e2221840c5be55d thread zm_vo::function_8c1a12974bd11f01(#"hash_6859ec17426048fa", #"hash_5212ed7ec42f115a");
    level utility::flag_set("vo_melody_puzzle_first_interact");
  }
}

function private function_5edf685aad4261b5(params) {
  level thread function_986ee2b250185de5(params.player);

  if(level.ruby_mq.var_16120e7bf8d769e9[0] == params.trigger.num && !utility::flag("ruby_mq_s4_code_1")) {
    level utility::flag_set("ruby_mq_s4_code_1");
    var_13078c63cb77a6f4 = function_ae314d9ae98068be(params.trigger.id);
    params.trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8(var_13078c63cb77a6f4, "on");

    if(level.ruby_mq.var_7755638ed8800403 == 0) {
      level thread function_6fb582373f167489();
      level.ruby_mq.var_7755638ed8800403 = 1;
    }

    params.trigger.interact.var_58935c39e5c5fea9 = 1;
    level thread function_3d8856cd1a497d8f();
  } else if(level.ruby_mq.var_16120e7bf8d769e9[1] == params.trigger.num && utility::flag("ruby_mq_s4_code_1")) {
    level utility::flag_set("ruby_mq_s4_code_2");
    var_13078c63cb77a6f4 = function_ae314d9ae98068be(params.trigger.id);
    params.trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8(var_13078c63cb77a6f4, "on");
    params.trigger.interact.var_58935c39e5c5fea9 = 1;
    level thread function_3d8856cd1a497d8f();
  } else if(level.ruby_mq.var_16120e7bf8d769e9[2] == params.trigger.num && utility::flag("ruby_mq_s4_code_2")) {
    level utility::flag_set("ruby_mq_s4_code_3");
    var_13078c63cb77a6f4 = function_ae314d9ae98068be(params.trigger.id);
    params.trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8(var_13078c63cb77a6f4, "on");
    params.trigger.interact.var_58935c39e5c5fea9 = 1;
    level thread function_3d8856cd1a497d8f();
  } else if(level.ruby_mq.var_16120e7bf8d769e9[3] == params.trigger.num && utility::flag("ruby_mq_s4_code_3")) {
    level utility::flag_set("ruby_mq_s4_code_4");
    var_13078c63cb77a6f4 = function_ae314d9ae98068be(params.trigger.id);
    params.trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8(var_13078c63cb77a6f4, "on");
    params.trigger.interact.var_58935c39e5c5fea9 = 1;
    level thread function_3d8856cd1a497d8f();
  } else if(level.ruby_mq.var_16120e7bf8d769e9[4] == params.trigger.num && utility::flag("ruby_mq_s4_code_4")) {
    level utility::flag_set("ruby_mq_s4_code_5");
    var_13078c63cb77a6f4 = function_ae314d9ae98068be(params.trigger.id);
    params.trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8(var_13078c63cb77a6f4, "on");
    params.trigger.interact.var_58935c39e5c5fea9 = 1;
    level thread function_3d8856cd1a497d8f();

    iprintlnbold("<dev string:x269>");

    level utility::flag_set("ruby_mq_melody_obtained");

    foreach(player in level.players) {
      player thread function_c473ef2ca3032767(0.5, 1);
    }

    level thread zm_quest::function_97dffdc4f7e787fe(undefined, undefined, undefined, undefined, 1, 1, 1, undefined, 1, undefined, 1);
    level utility::flag_set("ruby_mq_complete");
    level notify(#"hash_26dde81d56f8ec5e");

    foreach(player in level.players) {
      player playsoundtoplayer("evt_success_stinger", player);
    }

    level thread function_7ac592ac172d3bb();
  } else {
    iprintlnbold("<dev string:x280>");

    level thread function_b665a7cd2ddc82cf(params.trigger.id, params.trigger.var_863fcbee4224ee90);
    level thread function_fa3ef6894a5badfa();
    level.ruby_mq.var_9b8a918ab0c5e115++;
    level thread function_b8c9587385a4859a();
  }

  function_4ef47d3c5c627fb6();
}

function private function_ae314d9ae98068be(num) {
  switch (num) {
    case 1:
      return "trigger_1";
    case 2:
      return "trigger_2";
    case 3:
      return "trigger_3";
    case 4:
      return "trigger_4";
    case 5:
      return "trigger_5";
  }
}

function private function_7ac592ac172d3bb() {
  level endon(#"game_ended");
  playsoundatpos(level.ruby_mq.var_ffebe7a1a6ab9c8e.origin, "evt_mq_alien_artifact_calling");
  wait 1.5;
  playsoundatpos(level.ruby_mq.var_ffebe7a1a6ab9c8e.origin, "evt_mq_alien_artifact_calling");
  wait 1.75;
  level thread zm_quest::function_d5ef98341fd6a057([#"hash_d0a26c46bd0bb74e"]);
}

function private function_3d8856cd1a497d8f() {
  level endon(#"game_ended");
  level.ruby_mq.var_34cbe4af43131b7c setscriptablepartstate("correct", "on");
  level.ruby_mq.var_b8ae8849bb629810 setscriptablepartstate("correct", "on");
  wait 3;
  level.ruby_mq.var_34cbe4af43131b7c setscriptablepartstate("correct", "off");
  level.ruby_mq.var_b8ae8849bb629810 setscriptablepartstate("correct", "off");
}

function private function_b665a7cd2ddc82cf(var_5bc112cc6d075b7e, scriptable) {
  level endon(#"game_ended");
  var_13078c63cb77a6f4 = function_ae314d9ae98068be(var_5bc112cc6d075b7e);
  scriptable utility::function_7c10ea82c1e305b8(var_13078c63cb77a6f4, "fail");
  wait 1.75;
  scriptable utility::function_7c10ea82c1e305b8(var_13078c63cb77a6f4, "off");
}

function private function_fa3ef6894a5badfa() {
  level endon(#"game_ended");
  level.ruby_mq.var_34cbe4af43131b7c setscriptablepartstate("wrong", "on");
  level.ruby_mq.var_b8ae8849bb629810 setscriptablepartstate("wrong", "on");
  playsoundatpos(level.ruby_mq.var_ffebe7a1a6ab9c8e.origin, "evt_mq_alien_artifact_calling");
  wait 3;
  level.ruby_mq.var_34cbe4af43131b7c setscriptablepartstate("wrong", "off");
  level.ruby_mq.var_b8ae8849bb629810 setscriptablepartstate("wrong", "off");
}

function private function_b8c9587385a4859a() {
  if(level.ruby_mq.var_9b8a918ab0c5e115 == 3 || level utility::flag("ruby_mq_melody_timer_out")) {
    foreach(player in level.players) {
      player playsoundtoplayer("evt_fail_stinger", player);
    }

    foreach(trigger in level.ruby_mq.var_e2f32ef1fd6fc6d3) {
      if(isDefined(trigger.interact)) {
        trigger.interact.var_58935c39e5c5fea9 = 0;
      }

      if(isDefined(trigger.var_863fcbee4224ee90)) {
        trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8("trigger_1", "off");
        trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8("trigger_2", "off");
        trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8("trigger_3", "off");
        trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8("trigger_4", "off");
        trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8("trigger_5", "off");
      }
    }

    for(i = 1; i < 6; i++) {
      basestring = "step4_mdl_pillar_";
      newstring = basestring + i;
      var_9d2dc72b073074be = getEnt(newstring, "targetname");
      var_70234c4d51bdaab8 = function_13fc8c3423c65324(i);
      var_7a4f1802e5ef3cd = "red::";
      var_805e6e3dd2f790c8 = var_7a4f1802e5ef3cd + var_70234c4d51bdaab8;
      var_9d2dc72b073074be setModel(var_805e6e3dd2f790c8);
    }

    level notify(#"hash_5ecabe5e7e2dce1e");
    level utility::flag_clear("ruby_mq_s4_code_1");
    level utility::flag_clear("ruby_mq_s4_code_2");
    level utility::flag_clear("ruby_mq_s4_code_3");
    level utility::flag_clear("ruby_mq_s4_code_4");
    level utility::flag_clear("ruby_mq_s4_code_5");
    level thread function_ec61711ee7fd267c();
    level utility::flag_set("ruby_mq_melody_cooldown");
    level.ruby_mq.var_37d1dcd68690da69 = zm_round_logic::function_c00961f92fc28240() + 1;
    level callback::add("on_round_start", &function_955c3ed3a5527a0b);
    function_4ef47d3c5c627fb6();
  }
}

function private function_ec61711ee7fd267c() {
  level endon(#"game_ended");

  if(!level utility::flag("vo_melody_puzzle_failed")) {
    level utility::flag_set("vo_melody_puzzle_failed");
    wait 2;
    level thread zm_quest::function_d5ef98341fd6a057([#"hash_ddf888ae44a7da6e"]);
  }
}

function private function_955c3ed3a5527a0b(params) {
  level callback::remove("on_round_start", &function_955c3ed3a5527a0b);
  level.ruby_mq.var_37d1dcd68690da69 = undefined;
  level.ruby_mq.var_9b8a918ab0c5e115 = 0;
  level.ruby_mq.var_7755638ed8800403 = 0;
  level utility::flag_clear("ruby_mq_melody_cooldown");
  level utility::flag_clear("ruby_mq_melody_timer_out");
  function_4ef47d3c5c627fb6();

  for(i = 1; i < 6; i++) {
    basestring = "step4_mdl_pillar_";
    newstring = basestring + i;
    var_9d2dc72b073074be = getEnt(newstring, "targetname");
    var_70234c4d51bdaab8 = function_13fc8c3423c65324(i);
    var_7a4f1802e5ef3cd = "blue::";
    var_805e6e3dd2f790c8 = var_7a4f1802e5ef3cd + var_70234c4d51bdaab8;
    var_9d2dc72b073074be setModel(var_805e6e3dd2f790c8);
  }
}

function private function_6fb582373f167489() {
  level endon(#"game_ended");
  level endon(#"hash_5ecabe5e7e2dce1e");
  level endon(#"hash_26dde81d56f8ec5e");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_f9073b9a68fe2fe = 180;
  } else {
    var_f9073b9a68fe2fe = 35;
  }

  for(i = 1; i < var_f9073b9a68fe2fe; i++) {
    iprintlnbold(i);

    wait 1;
  }

  iprintlnbold("<dev string:x28f>");

  level utility::flag_set("ruby_mq_melody_timer_out");
  level thread function_b8c9587385a4859a();
}

function private function_4196b1104087cbb3() {
  level endon(#"game_ended");
  level utility::flag_wait("ruby_mq_complete");

  if(isDefined(level.ruby_mq.var_f9b32aca0736677e)) {
    level.ruby_mq.var_f9b32aca0736677e delete();
  }

  var_3150bc6e12cf8a52 = utility::getStruct("step4_perfusion_mars_boss_interact", "targetname");
  var_f9b32aca0736677e = interaction::register_interact(var_3150bc6e12cf8a52.origin, 100, &function_c2b48cc6b98a7287);
  var_f9b32aca0736677e sethintonobstruction("show");
  var_f9b32aca0736677e interaction::function_316e9b54139e4683(&function_617e124737236bd1);
  level utility::flag_wait("ruby_boss_triggered");
  var_f9b32aca0736677e delete();
}

function private function_c2b48cc6b98a7287(player) {
  iprintlnbold("<dev string:x2b6>");

  if(level utility::flag("start_final_step_vote")) {
    return;
  }

  level utility::flag_set("start_final_step_vote");
  var_3faf858e79cd17bb = spawnStruct();
  var_3faf858e79cd17bb.var_13b821efe9485acc = &"hash_368ffead421750f5";
  var_3faf858e79cd17bb.description = &"zm_hud/start_final_encounter";
  b_passed = zm_quest::vote_think(player, var_3faf858e79cd17bb);

  if(!b_passed) {
    level utility::flag_clear("start_final_step_vote");
    return;
  }

  level utility::flag_clear("start_final_step_vote");

  if(b_passed) {
    level val::set("boss_fight", "task_logic_activate", 0);
    level thread zm_quest::function_97dffdc4f7e787fe(undefined, undefined, undefined, undefined, 1, 1, 1, undefined, 1, undefined, 1);
    function_b42f4f75b6ab69c8();
    level thread function_f70da83ed33d813e(player);
    level thread namespace_8e068254785149ca::start_boss_fight();

    iprintlnbold("<dev string:x2cb>");

    level thread function_2eb6d04a5117eb1c();
    level utility::flag_set("ruby_boss_triggered");
    zm_quest::function_317ab028e5aff982();
  }
}

function private function_b42f4f75b6ab69c8() {
  if(level utility::flag("sq_echoes_activated")) {
    level callback::callback("end_echoes_sq");
  }

  var_2b43aa5f72b09914 = utility::getStructArray("boss_mars_spawn", "targetname");

  for(i = 0; i < level.players.size; i++) {
    if(level.players[i].origin[1] > var_2b43aa5f72b09914[0].origin[1]) {
      level.players[i] playsoundtoplayer("evt_mq_portal_teleport", level.players[i]);
      var_2b43aa5f72b09914[i].target = "boss_mars_spawn";
      level thread zm_fasttravel::function_cbb08198e7c84adf(var_2b43aa5f72b09914[i], level.players[i]);
    }
  }
}

function private function_2eb6d04a5117eb1c() {
  level endon(#"game_ended");
  var_21a4d0c3cdc24f54 = getEnt("ruby_boss_uranus_panel_script_model", #targetname);
  var_646c703284cdb287 = utility::getStruct("step4_perfusion_mars_interact", "targetname");
  var_ffebe7a1a6ab9c8e = utility::getStruct("step4_alien_mars_interact", "targetname");
  level.ruby_mq.var_34cbe4af43131b7c = getEnt("step4_power_machine", "targetname");
  level.ruby_mq.var_b8ae8849bb629810 = spawnscriptable(%"sat_zm_ruby_alien_artifact_fx", var_ffebe7a1a6ab9c8e.origin);
  waitframe();
  var_21a4d0c3cdc24f54 setscriptablepartstate("anim", "off");
  var_21a4d0c3cdc24f54 setscriptablepartstate("gravity", "off");
  waitframe();
  var_21a4d0c3cdc24f54 setscriptablepartstate("gravity", "off");
  var_21a4d0c3cdc24f54 setscriptablepartstate("anim", "closed");
  playsoundatpos(var_646c703284cdb287.origin + (0, 0, 50), "evt_low_grav_off");
  wait 1.5;
  level.ruby_mq.var_34cbe4af43131b7c setscriptablepartstate("correct", "on");
  level.ruby_mq.var_b8ae8849bb629810 setscriptablepartstate("correct", "on");
  playsoundatpos(var_ffebe7a1a6ab9c8e.origin, "evt_mq_alien_artifact_calling");
  playsoundatpos(var_646c703284cdb287.origin + (0, 0, 50), "evt_low_grav_start");
  var_21a4d0c3cdc24f54 setscriptablepartstate("gravity", "on");
  var_21a4d0c3cdc24f54 setscriptablepartstate("anim", "open");
  wait 2.5;

  for(i = 0; i < 3; i++) {
    level.ruby_mq.var_34cbe4af43131b7c setscriptablepartstate("correct", "off");
    level.ruby_mq.var_b8ae8849bb629810 setscriptablepartstate("correct", "off");
    var_21a4d0c3cdc24f54 setscriptablepartstate("gravity", "off");
    var_21a4d0c3cdc24f54 setscriptablepartstate("anim", "closed");
    playsoundatpos(var_646c703284cdb287.origin + (0, 0, 50), "evt_low_grav_off");
    wait 2;
    level.ruby_mq.var_34cbe4af43131b7c setscriptablepartstate("correct", "on");
    level.ruby_mq.var_b8ae8849bb629810 setscriptablepartstate("correct", "on");
    playsoundatpos(var_ffebe7a1a6ab9c8e.origin, "evt_mq_alien_artifact_calling");
    playsoundatpos(var_646c703284cdb287.origin + (0, 0, 50), "evt_low_grav_start");
    var_21a4d0c3cdc24f54 setscriptablepartstate("gravity", "on");
    var_21a4d0c3cdc24f54 setscriptablepartstate("anim", "open");
    wait 3;
  }
}

function private function_617e124737236bd1(interact, player) {
  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/mars_sound_attractor", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_f70da83ed33d813e(player) {
  level endon(#"game_ended");
  level thread function_3ea91f55380c20ef(player);
  wait 17;
  level thread zm_quest::function_d5ef98341fd6a057([#"hash_68cef5c02edec246"]);
  wait 9.5;
  level thread zm_quest::function_d5ef98341fd6a057([#"hash_4fcf3ac8e691d618"]);
}

function private function_3ea91f55380c20ef(var_5e2221840c5be55d) {
  var_db75d3de862ce072 = player_banter::function_3b5ae9db63bad39(#"hash_4d7b3929af593f3b");

  if(var_db75d3de862ce072 == 1) {
    return;
  }

  var_5e2221840c5be55d thread zm_vo::function_8c1a12974bd11f01(#"hash_4d7b3929af593f3b", #"hash_5212ed7ec42f115a");
}

function function_cc977b5a019a1486() {
  self notify(#"hash_27ee568127a76ac3");
  self endon(#"hash_27ee568127a76ac3");
  level endon(#"game_ended");
  utility::flag_wait("ruby_boss_fight_complete");
  zm_quest::function_4eefe6de31f5ddab(#"ruby_mq", #"boss_fight_complete", 1);
  function_72adf9bde86f7364();
}

function function_c02b6e874043212c() {
  self endon(#"disconnect");
  self.var_14955bc056bab547 = 1;
  thread playerlogic::spawnclient();
  self waittill(#"spawned_player");
  thread hud_util::fade_out(0, "white");
}

function function_72adf9bde86f7364(var_4e210348ebf1c353 = 0) {
  level endon(#"game_ended");
  overlord::function_f2fedd3be0be82ef();

  foreach(player in level.players) {
    var_ebf4faca4250b916 = 0;

    if(!isalive(player) || player.sessionstate == "spectator") {
      player thread function_c02b6e874043212c();
      var_ebf4faca4250b916 = 1;
    } else if(player.inlaststand) {
      player thread laststand::exit("last_stand_self_revive");
    }

    player setclienttriggeraudiozone("zm_sat_firefly_igc");
    player val::set("outro_igc_scene", "killstreaks", 0);
    player val::set("outro_igc_scene", "damage", 0);
    player val::set("outro_igc_scene", "freezecontrols", 1);
    player val::set("outro_igc_scene", "allow_movement", 0);
    player val::set("outro_igc_scene", "ignoreme", 1);
    player val::set("outro_igc_scene", "ignore_afk", 1);

    if(!var_ebf4faca4250b916) {
      player thread hud_util::fade_out(0.3, "white");
    }
  }

  level.ruby_mq.var_62f90f25442a3708 thread scene::pre_stream(undefined, undefined, 2.5, "sat_cin_zm_ruby_outro");
  wait 2;
  level thread function_6432916c8c77934();

  foreach(var_91f501ac73041ea4 in level.var_6c83d1b7ba6fafa5.var_ea07e36d8fd28578) {
    var_91f501ac73041ea4.var_38ab0335efaa5fa5.var_a3338cc37b82b7b3 setscriptablepartstate("base", "hidden");
    var_91f501ac73041ea4.var_38ab0335efaa5fa5.var_a3338cc37b82b7b3 setscriptablepartstate("light", "hidden");
  }

  startnoninteractivesequence();
  level thread zm_quest::function_2850bf8c7015dc92(["zone_temple_center", "zone_temple_right", "zone_temple_displays", "zone_temple_left"]);
  removeallcorpses();

  if(isDefined(level.ruby_mq.var_62f90f25442a3708)) {
    level musicbank_utility::function_5aca66c390aa347d(level.players, #"ruby_outro");
    level.ruby_mq.var_62f90f25442a3708 scene::play(undefined, undefined, "sat_cin_zm_ruby_outro");
  }

  teleport_pos = utility::getStruct("post_quest_teleports", "targetname");

  foreach(player in level.players) {
    player val::reset_all("outro_igc_scene");
    player function_e19ccf4da1a61ba7(teleport_pos.origin);
    player clearclienttriggeraudiozone();
  }

  level musicbank_utility::function_4f253fd35ec68cbc(level.players, #"ruby_outro");
  stopcinematicforall(1, 1);

  foreach(var_91f501ac73041ea4 in level.var_6c83d1b7ba6fafa5.var_ea07e36d8fd28578) {
    var_91f501ac73041ea4.var_38ab0335efaa5fa5.var_a3338cc37b82b7b3 setscriptablepartstate("base", "static");
    var_91f501ac73041ea4.var_38ab0335efaa5fa5.var_a3338cc37b82b7b3 setscriptablepartstate("light", "base");
  }

  if(!var_4e210348ebf1c353) {
    utility::array_thread(level.players, &val::set, "final_vote", "ignoreme", 1);
    var_f8e901bebcdb4c05 = zm_quest::function_3477750f338de598(teleport_pos, &"zm_sat_firefly/mission_complete_exfil", undefined, 0);
    utility::array_thread(level.players, &val::reset, "final_vote", "ignoreme");
  }

  if(!var_f8e901bebcdb4c05) {
    foreach(player in level.players) {
      player function_eceef703be8d89c3(teleport_pos.origin);
    }

    level thread function_78f9d6116fa25d95(teleport_pos);
  }

  level val::reset("boss_fight", "task_logic_activate");

  if(!level val::get("task_logic_activate")) {
    level val::set("task_mq", "task_logic_activate");
  }

  function_4d2cf7ef166227();
  level utility::flag_set("outro_igc_completed");
}

function function_6432916c8c77934() {
  level endon(#"game_ended");
  wait 0.5;

  foreach(player in level.players) {
    player thread hud_util::fade_in(0.3, "white");
  }
}

function function_78f9d6116fa25d95(teleport_pos) {
  level endon(#"game_ended");
  wait 1;
  level thread zm_quest::function_2e003fa13e881f92(teleport_pos);
  namespace_152f7b00a4d40a84::function_298f7e021b71004("portal_temple_b", 0, 0);
  level thread zm_sat_ruby::function_620114dd2340ecc4();
  wait 33;
  zm_round_spawning::function_b1aacaee86092345(0, "ruby_boss_fight_pause_spawning");
  level utility::flag_set("rbz_allow_exfil");
}

function private function_b7b20c0e462a1de() {}

function function_e0386629059b2b26(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("ruby_boss_fight_complete");
    level utility::flag_set("ruby_boss_triggered");

    if(isDefined(level.ruby_mq.var_e2f32ef1fd6fc6d3)) {
      foreach(trigger in level.ruby_mq.var_e2f32ef1fd6fc6d3) {
        if(isDefined(trigger.var_863fcbee4224ee90)) {
          trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8("trigger_1", "off");
          trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8("trigger_2", "off");
          trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8("trigger_3", "off");
          trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8("trigger_4", "off");
          trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8("trigger_5", "off");
        }
      }
    }

    return;
  }

  level utility::flag_wait("ruby_mq_complete");
  level utility::flag_wait("ruby_boss_fight_complete");
}

function function_e71c6e59bfc4ba5f(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    if(isDefined(zm_quest::function_73720cdf21c3cfd7(#"ruby_mq", #"boss_fight_complete")) && zm_quest::function_73720cdf21c3cfd7(#"ruby_mq", #"boss_fight_complete") == 1) {
      level utility::flag_set("ruby_boss_triggered");
      level val::reset("boss_fight", "task_logic_activate");

      if(!level val::get("task_logic_activate")) {
        level val::set("task_mq", "task_logic_activate");
      }

      if(isDefined(level.ruby_mq.var_e2f32ef1fd6fc6d3)) {
        foreach(trigger in level.ruby_mq.var_e2f32ef1fd6fc6d3) {
          if(isDefined(trigger.var_863fcbee4224ee90)) {
            trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8("trigger_1", "off");
            trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8("trigger_2", "off");
            trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8("trigger_3", "off");
            trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8("trigger_4", "off");
            trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8("trigger_5", "off");
          }
        }
      }
    }
  }
}

function private function_1e30a2f3096d5879(item, spawn_pos) {
  waitframe();
  spawnoptions = common_item::function_65c7b093a7001815(spawn_pos);
  spawnoptions.var_fd47e835523b473f = 1;
  spawnoptions.critical = 1;
  common_item::items_spawnitemfromscriptable(item, 1, spawnoptions);
}

function function_a1d5954d9e5b5897(params) {
  switch (params.bundle.ref) {
    case #"hash_86138a366d14c0eb":
      zm_quest::function_b57dfe9625966b0b(#"hash_cb4790170e1aa821", 0, #"key", 1);
      zm_quest::function_55fa563df88a2834(#"hash_cb4790170e1aa821", #"key", 1, params.player);
      params.player playsoundtoplayer("evt_mq_cryo_chamber_key_pickup", params.player);
      level utility::flag_set("ruby_mq_key_picked");
      break;
    case #"hash_bb6a1e17157b70ff":
      zm_quest::function_b57dfe9625966b0b(#"hash_4484054831f14f3e", 0, #"brain", 1);
      zm_quest::function_55fa563df88a2834(#"hash_4484054831f14f3e", #"brain", 1, params.player);
      params.player playsoundtoplayer("evt_mq_brain_pickup", params.player);
      level utility::flag_set("ruby_mq_brain_picked");
      break;
    case #"hash_1eaaca223dbe9a6a":
      zm_quest::function_b57dfe9625966b0b(#"hash_cb4790170e1aa821", 0, #"saw", 1);
      zm_quest::function_55fa563df88a2834(#"hash_cb4790170e1aa821", #"saw", 1, params.player);
      params.player playsoundtoplayer("uin_zm_common_pickup_item_mechanical", params.player);
      level utility::flag_set("ruby_mq_saw_picked");
      break;
    case #"hash_cb03460369f2e80b":
      zm_quest::function_b57dfe9625966b0b(#"ruby_mq_artifact", 0, #"alien", 1);
      zm_quest::function_55fa563df88a2834(#"ruby_mq_artifact", #"alien", 1, params.player);
      params.player playsoundtoplayer("uin_zm_common_pickup_item", params.player);
      level utility::flag_set("ruby_mq_alien_artifact_picked");
      break;
    case #"hash_2d87bba53901704f":
      zm_quest::function_b57dfe9625966b0b(#"hash_cb4790170e1aa821", 0, #"planet", 1);
      zm_quest::function_55fa563df88a2834(#"hash_cb4790170e1aa821", #"planet", 1, params.player);
      params.player playsoundtoplayer("uin_zm_common_pickup_item", params.player);
      level utility::flag_set("ruby_mq_book_puzzle_complete");
      break;
  }
}

function private function_c473ef2ca3032767(fade_out_time, fade_in_time, var_280fc6a5f41ac78 = "white") {
  self playsoundtoplayer("evt_mq_white_out", self);
  hud_util::fade_out(fade_out_time, var_280fc6a5f41ac78);
  hud_util::fade_in(fade_in_time, var_280fc6a5f41ac78);
}

function private function_60216db791d079fa() {
  self.var_84582b9c08c6c9a3 = utility::spawn_model(%"sat_zm_perfusion_machine_container_fxanim", (0, 0, 0));
  self.var_84582b9c08c6c9a3.var_4da413b0a4ba22ba = utility::spawn_model(%"c_sat_zmb_global_brain", self.var_84582b9c08c6c9a3.origin + (0, 0, 11), self.var_84582b9c08c6c9a3.angles + (0, 90, 0));
  self.var_84582b9c08c6c9a3.var_4da413b0a4ba22ba linkTo(self.var_84582b9c08c6c9a3);
  waitframe();
  self.var_84582b9c08c6c9a3 setscriptablepartstate("stable", "on");
  self.var_84582b9c08c6c9a3 notsolid();
  self.var_84582b9c08c6c9a3 linkTo(self, "j_spine4", (-14, 13, 10), (1, 95, 120));
}

function private function_ea846a83d774cd42() {
  if(isDefined(self.var_84582b9c08c6c9a3)) {
    self.var_84582b9c08c6c9a3 unlink();
    self.var_84582b9c08c6c9a3.var_4da413b0a4ba22ba delete();
    self.var_84582b9c08c6c9a3 delete();
  }
}

function private function_5bbd540197e3fd() {
  if(self.magic_bullet_shield || val::get("damageshield")) {
    return;
  }

  self endon(#"death");
  wait randomfloatrange(1, 1.25);
  self.nuked = 1;
  self.no_powerups = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.full_gib = 1;
  self.var_65522105f3bdca37 = 1;
  zombie_stun::stun_ai(100);
  impact_fx = utility::getfx("zombie_impact");
  var_b0a812f37b404b6e = utility::getfx("zombie_impact_blood");

  if(isDefined(impact_fx) && isDefined(var_b0a812f37b404b6e)) {
    if(self tagexists("j_spine4")) {
      self.var_6cd99d11f4ac6027 = playFXOnTag(impact_fx, self, "j_spine4");
    }

    wait randomfloatrange(0.5, 1);

    if(isalive(self) && self tagexists("j_spine4")) {
      self.var_6cd99d11f4ac6027 = stopFXOnTag(impact_fx, self, "j_spine4");
      self.var_8b88f4ee09048bdd = playFXOnTag(var_b0a812f37b404b6e, self, "j_spine4");
    }
  }

  wait 0.25;

  if(isalive(self)) {
    self kill();
  }
}

function function_7eca719af35fe798() {
  devgui::function_9082edeb5db93280("<dev string:x2f2>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x30a>", "<dev string:x315>", &function_e8bad880d30f5966);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x320>", "<dev string:x32a>", &function_741764d29e732c1d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x334>", "<dev string:x347>", &function_6616dd1d6568dea9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x353>", "<dev string:x353>", &function_6a26a6e28133aae4);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x367>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x383>", "<dev string:x392>", &function_2237271c68053f80);
  devgui::function_77df7fe7dd273e10();
}

function function_e8bad880d30f5966() {
  iprintlnbold("<dev string:x3a1>" + level.ruby_mq.var_483e904399b9c1eb[0] + "<dev string:x3ae>" + level.ruby_mq.var_483e904399b9c1eb[1] + "<dev string:x3ae>" + level.ruby_mq.var_483e904399b9c1eb[2]);
}

function function_741764d29e732c1d() {
  iprintlnbold("<dev string:x3b0>" + level.ruby_mq.var_cda233a53fa2c3e9 + "<dev string:x3ae>" + level.ruby_mq.var_bf36b8b778fbad39 + "<dev string:x3ae>" + level.ruby_mq.var_23e333dbd46bed1e);
}

function function_6616dd1d6568dea9(player) {
  iprintlnbold(level.ruby_mq.var_16120e7bf8d769e9[0] + "<dev string:x3bb>" + level.ruby_mq.var_16120e7bf8d769e9[1] + "<dev string:x3bb>" + level.ruby_mq.var_16120e7bf8d769e9[2] + "<dev string:x3bb>" + level.ruby_mq.var_16120e7bf8d769e9[3] + "<dev string:x3bb>" + level.ruby_mq.var_16120e7bf8d769e9[4]);
}

function function_6a26a6e28133aae4(player) {
  level utility::flag_set("<dev string:x3bc>");
  level utility::flag_set("<dev string:x3d6>");
  level utility::flag_set("<dev string:x3ed>");
  level utility::flag_set("<dev string:x406>");
  level utility::flag_set("<dev string:x424>");
}

function function_ccd91fbec1ac9f7b() {
  while(true) {
    zone_name = zone_manager::function_90e5c3e2272b0130(level.players[0].origin);
    wait 1;
  }
}

function function_2237271c68053f80(params) {
  wait 1;
  function_72adf9bde86f7364();
}

function function_46bf415b00c9ab42(params) {
  level utility::flag_set("open_mars_portal");
  level utility::flag_set("open_mars_to_observatory_portal");
  level utility::flag_set("enable_mars_zones");
}

function function_724fc089fa08dcb5(params) {
  level utility::flag_set("wwq_step_2_complete");
  level utility::flag_set("wwq_step_3_complete");
  level utility::flag_set("wwq_step_7_complete");
}

function function_228aa73041447bd4() {
  if(getdvarint(@ "hash_ec516ae9c461b3b2", 0)) {
    level utility::flag_wait("ruby_papq_complete");
    level utility::flag_set("open_mars_portal");
    level utility::flag_set("open_mars_to_observatory_portal");
    level utility::flag_set("enable_mars_zones");
    return;
  }
}

function private function_37b1be0dcede9301() {
  level endon(#"game_ended");
  level utility::flag_wait("open_sesame");
  wait 3;
  level utility::flag_set("open_mars_portal");
  level utility::flag_set("open_mars_to_observatory_portal");
  level utility::flag_set("enable_mars_zones");
  waitframe();

  if(!utility::flag("ruby_boss_fight_start")) {
    level thread zm_sat_ruby::function_620114dd2340ecc4();
    return;
  }

  namespace_152f7b00a4d40a84::function_298f7e021b71004("portal_temple_b", 1, 1);
}

function function_c2c09816ceccdead() {
  while(true) {
    var_caf249d2988be89f = level.players[0] getlocalgravity();

    if(var_caf249d2988be89f < 800 && level utility::flag("l_g_active")) {
      iprintlnbold("<dev string:x442>");
    }

    waitframe();
  }
}