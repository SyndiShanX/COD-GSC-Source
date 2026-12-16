/**************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_script_mq.gsc
**************************************************************************/

#using scripts\mp\zm\systems\zm_livingworld.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\overlord.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\zm_exfil.gsc;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly.gsc;
#using scripts\mp\zm\systems\zm_laststand.gsc;
#using scripts\mp\player_banter.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\common\status_effects\effect_stun.gsc;
#using scripts\mp\zm\systems\zm_fasttravel.gsc;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\common\equipment\mini_sentry.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using script_30a611dc97bb45c;
#using scripts\mp\common\perks\zombie\perk_w_mod.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_script_garage.gsc;
#using script_49e4a4c208f44b76;
#using script_4c1c79908638037;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using script_515fd7416398bedb;
#using script_5440ce5a82ec5485;
#using scripts\mp\zm\systems\zm_music.gsc;
#using script_5560f3066718e34c;
#using script_56e2519a4d33f9a2;
#using script_61b40095fd0502f0;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_boss_fight.gsc;
#using scripts\mp\common\equipment\smart_seeker.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using script_6549c4611bbb9960;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_71028291285363d;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using script_ac28d65e8605696;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\powerups;
#using scripts\common\scene;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\damagefeedback;
#using scripts\mp\equipment;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\playerlogic;
#using scripts\mp\supers;

#namespace namespace_c01227ee606ca6fb;

function private autoexec __init__system__() {
  system::register(#"firefly_mq", undefined, undefined, &init);
}

function init() {
  if(!getdvarint(@ "hash_e0113e7c411a68da", 0)) {
    return;
  }

  level utility::flag_wait("zm_quest_initialized");
  level utility::flag_wait("scriptables_ready");
  level.var_43b55da90a0f5550 = 0;
  level._effect["wonder_tme_cascade"] = loadfxasset("vfx_sat_levels_zm_firefly_vehicle_tme");
  level._effect["wonder_tme_impact"] = loadfxasset("vfx_sat_zm_firefly_mq_tme_impact_energy_flow");
  level._effect[#"hash_b8932e3c4250d7a"] = loadfxasset("vfx_sat_firefly_mq_soul_charge_spawn");
  level._effect[#"hash_4f67e5238ad506d1"] = loadfxasset("vfx_sat_firefly_mq_soul_charge_trail");
  level._effect[#"hash_670794fda5257d71"] = loadfxasset("vfx_sat_firefly_mq_soul_charge_impact");
  level._effect[#"hash_db0d31f13e310e89"] = loadfxasset("vfx_sat_firefly_mq_step4_energy_ball_hit_zmb_amb_red");
  level._effect[#"hash_d996e9d98fc2f639"] = loadfxasset("vfx_sat_firefly_mq_step4_energy_ball_hit_zmb_amb_yellow");
  level._effect[#"hash_3007ebff4fd3bba5"] = loadfxasset("vfx_sat_firefly_mq_step4_energy_ball_hit_zmb_amb_purple");
  level._effect[#"hash_2010770aae6fae9a"] = loadfxasset("vfx_sat_firefly_mq_clock_tower_amb");
  level._effect[#"hash_938297d9ecb16935"] = loadfxasset("vfx_sat_firefly_mq_film_canister_spawn");
  level._effect[#"hash_154e1aa00e44fe74"] = loadfxasset("vfx_sat_firefly_mq_clock_tower_minute_hand");
  level._effect[#"hash_701a58b956f014c9"] = loadfxasset("vfx_sat_firefly_mq_clock_tower_hour_hand");
  level._effect[#"hash_3cf6252e4e7f807a"] = loadfxasset("vfx_sat_firefly_mq_step4_energy_ball_purple");
  level._effect[#"hash_b4c9af50ccec2eb2"] = loadfxasset("vfx_sat_firefly_mq_step4_energy_ball_red");
  level._effect[#"hash_32a4f52caee98d22"] = loadfxasset("vfx_sat_firefly_mq_step4_energy_ball_yellow");
  level._effect[#"body_splash"] = loadfxasset("vfx_sat_zm_barn_corpse_blood_splash_ch");
  level.var_2b5fa68e6a533218 = zm_quest::get_quest(#"firefly_mq");
  level.var_cb3e9b3259348f7b = zm_quest::get_quest(#"sat_zm_quest_firefly_ui");
  level.var_cef21da19561e27d = zm_quest::function_4616ff5bc47ea2f7(#"hash_1e69a942eb882c54");
  level function_d8c0e7a66df3b01e();
  level callback::add(#"on_ai_killed", &function_c75abda0166d9fb6);
  utility::registersharedfunc(#"hash_1322a125c1cb9b27", #"hash_78226dc4738cf984", &function_482c4b414e61ac0d);
  level callback::add("quest_item_used", &quest_item_used);
  scene::add_scene_func("sat_cin_zm_fly_mid", &function_1fe986547a94d74b, "callback_play");
  scene::add_scene_func("sat_cin_zm_fly_mid", &function_3000fc7fba7d2d2f, "callback_skipped");
  scene::add_scene_func("sat_cin_zm_fly_outro", &function_4e3e29730a919174, "callback_play");
  scene::add_scene_func("sat_cin_zm_fly_outro", &function_f9d1c4fa910f3012, "callback_skipped");
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_57b9473a38039ff0", &function_e887612c6448b280);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"play_end_igc", &function_75a4dbd4ca1223b1);
  level.var_e3e77e288de4ad9f = [];
  level.var_2b5fa68e6a533218.var_473817d69f1e570b = [];
  level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c = [];
  zm_quest::function_3c363613c60958f5("progressing_mq_special_event");
  zm_quest::function_3c363613c60958f5("start_final_step_vote");
  level utility::flag_wait("quest_guidance_default_on_checked");
  function_54aa93a060ca40a5();

  level thread function_ec607680b6966673();

  function_4538a76986ae6c9e();
  function_a12788a5d7bb54d8();
  function_b66668310185c9c();
}

function function_d8c0e7a66df3b01e() {
  zm_quest::register_quest_step(#"firefly_mq", #"hash_538a8384c86ac974", &function_a7944b7f87d6d2b8, &function_6999dfe49997ad28);
  zm_quest::register_quest_step(#"firefly_mq", #"grow_mushrooms", &function_611701ff48bce945, &function_38c5a5db073c99d8);
  zm_quest::register_quest_step(#"firefly_mq", #"hash_538a8684c86ace8d", &function_e3bbab30079a9c0b, &function_e9b208fb729bcece);
  zm_quest::register_quest_step(#"firefly_mq", #"hash_538a8584c86accda", &function_8294526642e47679, &function_df0d2d9e8ad4a4f9);
  zm_quest::register_quest_step(#"firefly_mq", #"hash_538a8084c86ac45b", &function_f531f02eec7c626e, &function_15a54295086017eb);
  zm_quest::register_quest_step(#"firefly_mq", #"hash_538a7f84c86ac2a8", &function_f3ed7fa3e4e243d1, &function_51ea888de28a4948);
  zm_quest::register_quest_step(#"firefly_mq", #"hash_538a8284c86ac7c1", &function_ae7ba66326772aaa, &function_45ce1e1d07c06e1f);
  zm_quest::register_quest_step(#"firefly_mq", #"hash_8e15f8805ec569f2", &function_c7c069efc1f15608, &function_932ca4a4bc798151);
  zm_quest::register_quest_step(#"firefly_mq", #"serum_trial", &function_c423ec878b8fcdd1, &function_8729cd74aece80ce);
  zm_quest::register_quest_step(#"firefly_mq", #"hash_ff159ae12616b58", &function_1f4dc49f3eab262d, &function_d13abee79adac4cc);
  zm_quest::register_quest_step(#"firefly_mq", #"hash_ff15cae12617071", &function_3209fcf4f31c5af8, &function_6a6f60c6ec15b281);
  zm_quest::register_quest_step(#"firefly_mq", #"hash_ff15bae12616ebe", &function_f198d05300e33fdb, &function_bc14ca2f37907a9e);
  zm_quest::register_quest_step(#"firefly_mq", #"hash_6862143d688fc459", &function_c8bd0c6defb6468c, &function_7701206bc1c2001d);
  zm_quest::register_quest_step(#"firefly_mq", #"complete_rituals", &function_f12a2834e9a39d84, &function_5a4b27c47e64ccf5);
  zm_quest::register_quest_step(#"firefly_mq", #"hash_dbc50456c0a63765", &function_201d089e46387d58, &function_f7b69f547a581ee1);
  zm_quest::register_quest_step(#"firefly_mq", #"hash_4c25b1fbd9b6e496", &function_c5932954de2b5cf7, &function_dd99a71e4a101282);
  zm_quest::register_quest_step(#"firefly_mq", #"hash_42ce0ef6b3f2cf17", undefined, &function_7a1543589492469e);
  zm_quest::register_quest_step(#"firefly_mq", #"shoot_antennas", &function_35b389162ffda45c, &function_485887b4007e47ad);
  zm_quest::register_quest_step(#"firefly_mq", #"hash_2af4ef56ae3ec77a", &function_90af5b0ee9979fb1, &function_195835814d3f5928);
  zm_quest::register_quest_step(#"firefly_mq", #"hash_fdfd900907cdfa82", &function_7e06de1d80274bbc, &function_fe26faf9757d7b0d);
  zm_quest::register_quest_step(#"firefly_mq", #"tme_collection", &function_438526e248ab792b, &function_7d29f5d1076dc5ee);
  zm_quest::register_quest_step(#"firefly_mq", #"quest_complete", &function_9b874a2c1e46bd64, &function_52789a30ccc7b2d5);
}

function private function_4538a76986ae6c9e() {
  zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"firefly_mq");
  level utility::flag_wait("firefly_ww_quest_items_inited");
  level utility::delaythread(2, &function_51f12524c830dd09);
}

function private function_54aa93a060ca40a5() {
  level endon(#"game_ended");
  level._effect["jump_scare"] = loadfxasset("vfx_sat_levels_zm_firefly_jump_scare_camera");
  level val::group_register("fmq_last_step", ["vehicle_use", "vehicle_lean_out", "vehicle_seat_switch", "vehicle_exit", "allow_scripted_bgb_use", "gesture", "killstreaks", "allow_movement", "show_hud", "ignoreme", "damage"]);
  [level.var_2b5fa68e6a533218.var_7e8a0b7c5c8ea5e2] = getnoentvolumearray("fh_trigger", #targetname);
  [level.var_2b5fa68e6a533218.var_c6206675aa212976] = getnoentvolumearray("exit_trigger", #targetname);
  level.var_2b5fa68e6a533218.var_392c3ce0059fd032 = utility::getStruct("h_m", "targetname");
  level.var_2b5fa68e6a533218.var_42b98df9b7f552d = utility::getStruct("m_j", "targetname");
  level.var_2b5fa68e6a533218.chem_beaker = getentitylessscriptablearray("sn_cf", "script_noteworthy")[0];
  var_b709ae6422bb0468 = level zm_sat_firefly::function_24006873400b7a8() ? "ping" : "off";
  level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("ping", var_b709ae6422bb0468);
  level.var_2b5fa68e6a533218.var_6447e86964d14cdb = utility::getStruct("c_v", "targetname");
  level.var_acfa3592f44bedf1 = utility::getStruct("fog_org", "targetname");
  level.var_9288b7dada2eea8f = spawnscriptable(%"sat_zm_firefly_mq_serum_smoke", level.var_acfa3592f44bedf1.origin, level.var_acfa3592f44bedf1.angles);
  level.var_2b5fa68e6a533218.var_70587ddb9164abee = utility::getStruct("s_mm", "targetname");
  level.var_2b5fa68e6a533218.var_e956823444b5d959 = utility::getStruct("s_i_p", "targetname");
  level.var_2b5fa68e6a533218.var_e956823444b5d959.var_7182ce63690734f7 = 1;
  level.var_2b5fa68e6a533218.var_96459405e9c48efe = utility::getStruct("s_i_b", "targetname");
  level.var_2b5fa68e6a533218.var_96459405e9c48efe.var_7182ce63690734f7 = 2;
  level.var_2b5fa68e6a533218.var_c4295853d4e96d62 = utility::getStruct("s_i_s", "targetname");
  level.var_2b5fa68e6a533218.var_c4295853d4e96d62.var_7182ce63690734f7 = 3;
  level.var_2b5fa68e6a533218.var_edf8c0a089c490a = utility::getStruct("s_i_m", "targetname");
  level.var_2b5fa68e6a533218.var_edf8c0a089c490a.var_7182ce63690734f7 = 4;
  level.var_2b5fa68e6a533218.var_c71b94d062f0f1c5 = utility::getStruct("s_i_e", "targetname");
  level.var_2b5fa68e6a533218.var_c71b94d062f0f1c5.var_7182ce63690734f7 = 5;
  level.var_2b5fa68e6a533218.var_773fef53052846e = utility::getStruct("s_i_t", "targetname");
  level.var_2b5fa68e6a533218.var_773fef53052846e.var_7182ce63690734f7 = 6;

  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    var_49b7463c492b97e6 = utility::getStructArray("dop_s", "targetname");
    level.var_e0e8d3ab378dbd31 = [];

    foreach(index, struct in var_49b7463c492b97e6) {
      level.var_2a087706ef762745[index] = spawnscriptable("zm_sat_quest_firefly_mq_skulls", struct.origin, struct.angles);
      level.var_e0e8d3ab378dbd31[level.var_e0e8d3ab378dbd31.size] = level.var_2a087706ef762745[index];
    }

    level scriptable::scriptable_adddamagedcallback(&function_23aa9887be1881d2);
    level.var_a68cf60101f6a416 = [];
  }

  level.var_8154c2dac95df4a4 = [level.var_2b5fa68e6a533218.var_e956823444b5d959, level.var_2b5fa68e6a533218.var_96459405e9c48efe, level.var_2b5fa68e6a533218.var_c4295853d4e96d62, level.var_2b5fa68e6a533218.var_edf8c0a089c490a, level.var_2b5fa68e6a533218.var_c71b94d062f0f1c5, level.var_2b5fa68e6a533218.var_773fef53052846e];
  level.var_2b5fa68e6a533218.var_c2f7dd8f78271a53 = spawnscriptable(%"zm_sat_firefly_bench_ingredients", level.var_2b5fa68e6a533218.var_edf8c0a089c490a.origin, level.var_2b5fa68e6a533218.var_edf8c0a089c490a.angles);
  level.var_2b5fa68e6a533218.var_e86add5779f1c9a7 = spawnscriptable(%"zm_sat_firefly_bench_ingredients", level.var_2b5fa68e6a533218.var_773fef53052846e.origin, level.var_2b5fa68e6a533218.var_773fef53052846e.angles);
  level.var_2b5fa68e6a533218.var_d237f33508ae28a0 = spawnscriptable(%"zm_sat_firefly_bench_ingredients", level.var_2b5fa68e6a533218.var_c71b94d062f0f1c5.origin, level.var_2b5fa68e6a533218.var_c71b94d062f0f1c5.angles);
  level.var_2b5fa68e6a533218.var_a168dcd3281dfa3 = spawnscriptable(%"zm_sat_firefly_bench_ingredients", level.var_2b5fa68e6a533218.var_c4295853d4e96d62.origin, level.var_2b5fa68e6a533218.var_c4295853d4e96d62.angles);
  level.var_2b5fa68e6a533218.var_213ecf0609a7a87b = spawnscriptable(%"zm_sat_firefly_bench_ingredients", level.var_2b5fa68e6a533218.var_96459405e9c48efe.origin, level.var_2b5fa68e6a533218.var_96459405e9c48efe.angles);
  level.var_2b5fa68e6a533218.var_dbe4e393f3780b94 = spawnscriptable(%"zm_sat_firefly_bench_ingredients", level.var_2b5fa68e6a533218.var_e956823444b5d959.origin, level.var_2b5fa68e6a533218.var_e956823444b5d959.angles);
  level.var_2b5fa68e6a533218.var_91224a5f16bb3ae3 = utility::getStruct("f_he", "targetname");
  level.var_209ed49971299121 = utility::getStruct("e_b", "targetname");
  level.var_2b5fa68e6a533218.Semi = getentitylessscriptablearray("s_sc", "script_noteworthy")[0];
  level.var_2b5fa68e6a533218.Semi setscriptablepartstate("anim", "closed");
  level.var_f25520bfa643862b = utility::getStruct("rm_r", "targetname");
  level.var_a3bc59cde59aca90 = utility::getStruct("exit_ch_1", "targetname");
  level.var_a3bc5ccde59ad129 = utility::getStruct("exit_ch_2", "targetname");
  level.var_78e35765e675008 = utility::getStruct("exit_c_1", "targetname");
  level.var_78e38765e6756a1 = utility::getStruct("exit_c_2", "targetname");
  level.var_2b5fa68e6a533218.var_9569ed39e1646d45 = utility::spawn_model(%"c_sat_zmb_corpse_vandorn_skull_fxanim", level.var_2b5fa68e6a533218.var_91224a5f16bb3ae3.origin, level.var_2b5fa68e6a533218.var_91224a5f16bb3ae3.angles);
  level.var_b906ace19dc3790e = utility::getStruct("s_bd", "targetname");
  var_8aa69631160c0389 = utility::getStruct("table_center_farm", "targetname");
  level.var_2b5fa68e6a533218.var_898dc8ebeafff41c = var_8aa69631160c0389.origin;
  level.var_2b5fa68e6a533218.var_813b6deca0effcd2 = var_8aa69631160c0389.angles;
  level.var_2b5fa68e6a533218.var_77bb8e15d0471db0 = utility::getStruct("s_rt_loc_1", "targetname");
  level.var_2b5fa68e6a533218.var_77bb9115d0472449 = utility::getStruct("s_rt_loc_2", "targetname");
  level.var_2b5fa68e6a533218.var_77bb9015d0472216 = utility::getStruct("s_rt_loc_3", "targetname");
  level.var_2b5fa68e6a533218.var_77bb9315d04728af = utility::getStruct("s_rt_loc_4", "targetname");
  level.var_2b5fa68e6a533218.var_de842018558c1466 = utility::getStruct("s_rt_r_loc_1", "targetname");
  level.var_2b5fa68e6a533218.var_de841f18558c1233 = utility::getStruct("s_rt_r_loc_2", "targetname");
  level.var_2b5fa68e6a533218.var_de841e18558c1000 = utility::getStruct("s_rt_r_loc_3", "targetname");
  level.var_2b5fa68e6a533218.var_de842518558c1f65 = utility::getStruct("s_rt_r_loc_4", "targetname");
  level.var_2b5fa68e6a533218.var_8ea62fe2d1fa6b96 = utility::getStruct("fc_12_s", "targetname");
  level.var_2b5fa68e6a533218.var_8ea62fe2d1fa6b96.sbl = spawnscriptable("sat_zm_firefly_mq_farm_numerals", level.var_2b5fa68e6a533218.var_8ea62fe2d1fa6b96.origin, level.var_2b5fa68e6a533218.var_8ea62fe2d1fa6b96.angles);
  level.var_2b5fa68e6a533218.var_87fb79466d80bdb8 = utility::getStruct("fc_9_s", "targetname");
  level.var_2b5fa68e6a533218.var_87fb79466d80bdb8.sbl = spawnscriptable("sat_zm_firefly_mq_farm_numerals", level.var_2b5fa68e6a533218.var_87fb79466d80bdb8.origin, level.var_2b5fa68e6a533218.var_87fb79466d80bdb8.angles);
  level.var_2b5fa68e6a533218.var_87fb79466d80bdb8.sbl setscriptablepartstate("time", "nine");
  level.var_2b5fa68e6a533218.var_87fb73466d80b086 = utility::getStruct("fc_3_s", "targetname");
  level.var_2b5fa68e6a533218.var_87fb73466d80b086.sbl = spawnscriptable("sat_zm_firefly_mq_farm_numerals", level.var_2b5fa68e6a533218.var_87fb73466d80b086.origin, level.var_2b5fa68e6a533218.var_87fb73466d80b086.angles);
  level.var_2b5fa68e6a533218.var_87fb73466d80b086.sbl setscriptablepartstate("time", "three");
  level.var_2b5fa68e6a533218.var_53f5aa5e19ca282e = utility::getStruct("mq_rm_trucker", "script_noteworthy");
  level.var_2b5fa68e6a533218.var_282fdcfedaebd2c8 = utility::getStruct("mq_rm_mechanic", "script_noteworthy");
  level.var_2b5fa68e6a533218.var_a35c0e09a86a04ec = utility::getStruct("mq_rm_waitress", "script_noteworthy");
  level.var_2b5fa68e6a533218.var_a35c0e09a86a04ec callback::add("sat_cin_zm_living_world_slumped_over_firefly_waitress_idle", &function_e7d384d24c7e626b);
  level.var_2b5fa68e6a533218.var_a35c0e09a86a04ec callback::add("sat_cin_zm_living_world_slumped_over_firefly_waitress_post_play", &function_e7d384d24c7e626b, level._effect[#"hash_3007ebff4fd3bba5"]);
  level.var_2b5fa68e6a533218.var_282fdcfedaebd2c8 callback::add("sat_cin_zm_living_world_slumped_over_firefly_mechanic_idle", &function_e7d384d24c7e626b);
  level.var_2b5fa68e6a533218.var_282fdcfedaebd2c8 callback::add("sat_cin_zm_living_world_slumped_over_firefly_mechanic_post_play", &function_e7d384d24c7e626b, level._effect[#"hash_d996e9d98fc2f639"]);
  level.var_2b5fa68e6a533218.var_53f5aa5e19ca282e callback::add("sat_cin_zm_living_world_slumped_over_firefly_trucker_idle", &function_e7d384d24c7e626b);
  level.var_2b5fa68e6a533218.var_53f5aa5e19ca282e callback::add("sat_cin_zm_living_world_slumped_over_firefly_trucker_post_play", &function_e7d384d24c7e626b, level._effect[#"hash_db0d31f13e310e89"]);
  [level.var_2b5fa68e6a533218.var_fe4f943399f6d844] = getnoentvolumearray("fmq_p_trigger", #targetname);
  var_55cde62fd4d69429 = utility::getStruct("lf_p", "targetname");
  var_6094ff75331c5265 = utility::getStruct("fmq_p", "targetname");
  var_6094ff75331c5265.sbl = spawnscriptable(%"sat_zm_firefly_mq_projections_reactive", var_6094ff75331c5265.origin, var_6094ff75331c5265.angles);
  var_6094ff75331c5265.var_b195750bd60da34 = arrayrandomize([1, 2, 3, 4]);
  level.var_2b5fa68e6a533218.var_6094ff75331c5265 = var_6094ff75331c5265;
  var_1d4bf0e83d76a347 = getentitylessscriptablearray("fmq_pr", #targetname);
  level.var_2b5fa68e6a533218.var_1d4bf0e83d76a347 = [];

  for(var_fd9fb3d3af9b3f91 = 0; var_fd9fb3d3af9b3f91 < level.var_2b5fa68e6a533218.var_6094ff75331c5265.var_b195750bd60da34.size; var_fd9fb3d3af9b3f91++) {
    for(var_90d8b1e817301bff = 0; var_90d8b1e817301bff < var_1d4bf0e83d76a347.size; var_90d8b1e817301bff++) {
      var_ae09d76a4daa0b7a = var_1d4bf0e83d76a347[var_90d8b1e817301bff];

      if(int(var_ae09d76a4daa0b7a.script_noteworthy) != level.var_2b5fa68e6a533218.var_6094ff75331c5265.var_b195750bd60da34[var_fd9fb3d3af9b3f91]) {
        continue;
      }

      var_ae09d76a4daa0b7a.sbl = var_ae09d76a4daa0b7a;

      if(int(var_ae09d76a4daa0b7a.script_noteworthy) == 1) {
        var_ae09d76a4daa0b7a.trig = getnoentvolumearray("fmq_reel1_trigger", #targetname)[0];
      }

      level.var_2b5fa68e6a533218.var_1d4bf0e83d76a347[level.var_2b5fa68e6a533218.var_1d4bf0e83d76a347.size] = var_ae09d76a4daa0b7a;
      break;
    }
  }

  level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c = utility::getStruct("tag_align_europa_retrievable", "targetname");
  level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c thread scene::play(undefined, "open", "sat_cin_zm_death_whistle_box");
  var_f5faf167b9b3cb0c = level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c scene::get_entity("Prop 2");
  var_f5faf167b9b3cb0c hide();
  level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c.var_249bac45f5f72d5 = var_f5faf167b9b3cb0c.origin;
  level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c.var_a9bfdc3a96f3557 = var_f5faf167b9b3cb0c.angles;
  waitframe();
  level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c thread scene::play(undefined, "closed");
  level.var_2b5fa68e6a533218.var_7e11f868ba59df86 = utility::getStruct("fmq_e_t", "targetname");
  level.var_2b5fa68e6a533218.var_7e11f868ba59df86.interact = zm_quest::function_91f9590e98d57ff6(level.var_2b5fa68e6a533218.var_7e11f868ba59df86.origin + (0, 0, 45), &function_7c5fcba23816ef10, &function_d3af3153b0d7e164);
  level.var_2b5fa68e6a533218.var_7e11f868ba59df86.interact.myParent = level.var_2b5fa68e6a533218.var_7e11f868ba59df86;
  level scriptable::scriptable_addnotifycallback("tme_collected", &function_9532d621d831bd5b);
  var_7e01db039fe66e7c = utility::getStruct("fmq_v_s_finale", "targetname");
  level.var_2b5fa68e6a533218.var_d5e159ea1469e1e2 = [];
  var_ee484bd597126a11 = var_7e01db039fe66e7c;

  for(;;) {
    if(!var_ee484bd597126a11.target) {
      break;
    }

    var_ee484bd597126a11 = utility::getStruct(var_ee484bd597126a11.target, "targetname");
    level.var_2b5fa68e6a533218.var_d5e159ea1469e1e2[level.var_2b5fa68e6a533218.var_d5e159ea1469e1e2.size] = var_ee484bd597126a11;
  }

  level.var_2b5fa68e6a533218.var_489ba27b520e61fc = spawnscriptable(%"zm_sat_firefly_mq_mirror", level.var_2b5fa68e6a533218.var_70587ddb9164abee.origin, level.var_2b5fa68e6a533218.var_70587ddb9164abee.angles);
  level.var_2b5fa68e6a533218.var_c4f892389a0752c7 = spawnscriptable(%"zm_sat_firefly_mq_jar", level.var_2b5fa68e6a533218.var_42b98df9b7f552d.origin, level.var_2b5fa68e6a533218.var_42b98df9b7f552d.angles);
  var_5f8544a986c94dfa = level zm_sat_firefly::function_24006873400b7a8() ? "jar_ping" : "jar";
  level.var_2b5fa68e6a533218.var_c4f892389a0752c7 setscriptablepartstate("model", var_5f8544a986c94dfa);
  level.var_2b5fa68e6a533218.var_ac8c764a517cefc3 = spawnscriptable(%"zm_sat_firefly_mushroom_growing", level.var_2b5fa68e6a533218.var_392c3ce0059fd032.origin, level.var_2b5fa68e6a533218.var_392c3ce0059fd032.angles);
  level.var_2b5fa68e6a533218.var_489ba27b520e61fc setscriptablepartstate("model", "unbroken");
  level.var_2b5fa68e6a533218.var_489ba27b520e61fc setscriptablepartstate("vfx", "unaffected");
  level.var_2b5fa68e6a533218.var_8274c2ac910347cb = spawnscriptable(%"zm_sat_firefly_mq_register", level.var_f25520bfa643862b.origin, level.var_f25520bfa643862b.angles);
  level.var_2b5fa68e6a533218.var_8274c2ac910347cb setscriptablepartstate("exit_register_model", "closed");
  level.var_2b5fa68e6a533218.var_5d5899262859bd9 = utility::spawn_model(%"sat_zm_cash_register", level.var_f25520bfa643862b.origin, level.var_f25520bfa643862b.angles);
  var_c54b6f5cfd8f4c46 = level zm_sat_firefly::function_24006873400b7a8() ? "ping" : "off";
  level.var_2b5fa68e6a533218.var_38e00b8a244cfd9e = spawnscriptable(%"zm_sat_firefly_mq_clock", level.var_78e35765e675008.origin, level.var_78e35765e675008.angles);
  level.var_2b5fa68e6a533218.var_38e00b8a244cfd9e setscriptablepartstate("model", "on");
  level.var_2b5fa68e6a533218.var_38e00b8a244cfd9e setscriptablepartstate("ping", var_c54b6f5cfd8f4c46);
  level.var_2b5fa68e6a533218.var_38e00a8a244cfb6b = spawnscriptable(%"zm_sat_firefly_mq_clock", level.var_78e38765e6756a1.origin, level.var_78e38765e6756a1.angles);
  level.var_2b5fa68e6a533218.var_38e00a8a244cfb6b setscriptablepartstate("model", "on");
  level.var_2b5fa68e6a533218.var_38e00a8a244cfb6b setscriptablepartstate("ping", var_c54b6f5cfd8f4c46);
  level.var_b80a9a092fddfcaa = spawnscriptable(%"sat_zm_firefly_mq_projector_mdl", var_55cde62fd4d69429.origin, var_55cde62fd4d69429.angles);
  var_8b4efa586e69595 = level zm_sat_firefly::function_24006873400b7a8() ? "ping" : "off";
  level.var_b80a9a092fddfcaa setscriptablepartstate("ping", var_8b4efa586e69595);
  level.var_2b5fa68e6a533218.var_ef34f022f6878042 = [];
  var_8e3e5959f27a4edf = utility::getStructArray("m_a_q", "targetname");

  foreach(index, struct in var_8e3e5959f27a4edf) {
    var_bc006453d24e4625 = spawnscriptable(%"zm_sat_firefly_mq_at", struct.origin, struct.angles);
    var_46a927aabd533f7c = level zm_sat_firefly::function_24006873400b7a8() ? "default_ping" : "default";
    var_bc006453d24e4625 setscriptablepartstate("body", var_46a927aabd533f7c);
    var_bc006453d24e4625.var_7939d68e42f921ad = getEnt("ant_clip_" + struct.script_noteworthy, #targetname);
    level.var_2b5fa68e6a533218.var_ef34f022f6878042[int(struct.script_noteworthy)] = var_bc006453d24e4625;
    var_bc006453d24e4625.var_a90f130e22ae58a1 = int(struct.script_noteworthy);
  }

  var_b80bd72ecfdb3628 = utility::getStruct("grom_r", "targetname");
  level.var_2b5fa68e6a533218.var_c2c3b59126cc5902 = spawnscriptable(%"zm_sat_firefly_mq_ro", var_b80bd72ecfdb3628.origin, var_b80bd72ecfdb3628.angles);
  var_d28056ee9abb94a4 = utility::getStruct("ro_cl_le", "targetname");
  level.var_2b5fa68e6a533218.var_6d8315922e18d6ea = spawnscriptable(%"zm_sat_firefly_mq_clamp_left", var_d28056ee9abb94a4.origin, var_d28056ee9abb94a4.angles);
  var_74f040991e7f2ff1 = utility::getStruct("ro_cl_ri", "targetname");
  level.var_2b5fa68e6a533218.var_495811384d1534d7 = spawnscriptable(%"zm_sat_firefly_mq_clamp_right", var_74f040991e7f2ff1.origin, var_74f040991e7f2ff1.angles);
  var_4d2c976ed9934707 = level zm_sat_firefly::function_24006873400b7a8() ? "ping" : "off";
  level.var_2b5fa68e6a533218.var_3df89a9ad0d870d9 = [];
  var_dc7eaad691c8d97f = utility::getStructArray("rob_mon_y", "targetname");

  foreach(struct in var_dc7eaad691c8d97f) {
    var_ed4aba8efa3eef90 = int(struct.script_noteworthy);
    level.var_2b5fa68e6a533218.var_3df89a9ad0d870d9[var_ed4aba8efa3eef90] = spawnscriptable(%"zm_sat_firefly_mq_rob_mon", struct.origin, struct.angles);
    level.var_2b5fa68e6a533218.var_3df89a9ad0d870d9[var_ed4aba8efa3eef90] setscriptablepartstate("ping", var_4d2c976ed9934707);
  }

  level.var_2b5fa68e6a533218.var_bbf63f26705e4e9 = [];
  level.var_2b5fa68e6a533218.var_3a88947d03fceef9 = [];
  var_dc66fc52956ffab3 = utility::getStructArray("rob_mon", "targetname");

  foreach(struct in var_dc66fc52956ffab3) {
    var_81ab6a37bde3dbbf = int(struct.script_noteworthy);
    level.var_2b5fa68e6a533218.var_bbf63f26705e4e9[var_81ab6a37bde3dbbf] = spawnscriptable(%"zm_sat_firefly_mq_rob_mon", struct.origin, struct.angles);
    level.var_2b5fa68e6a533218.var_bbf63f26705e4e9[var_81ab6a37bde3dbbf] setscriptablepartstate("ping", var_4d2c976ed9934707);
    temp = utility::spawn_model(%"sat_zm_possible_code_monitor_fxanim", struct.origin, struct.angles);
    waitframe();
    level.var_2b5fa68e6a533218.var_3a88947d03fceef9[var_81ab6a37bde3dbbf] = spawnscriptable(%"zm_sat_firefly_mq_rob_circle", temp gettagorigin("tag_button"), temp gettagangles("tag_button"));
    temp delete();
  }

  level.var_848b75f3ddd1cdd2 = utility::spawn_model(%"sat_zm_decor_clock_pointer_minute", level.var_a3bc59cde59aca90.origin, level.var_a3bc59cde59aca90.angles);
  level.var_848b74f3ddd1cb9f = utility::spawn_model(%"sat_zm_decor_clock_pointer_minute", level.var_a3bc5ccde59ad129.origin, level.var_a3bc5ccde59ad129.angles);
  level.var_2b5fa68e6a533218.var_2f5fbc9f524084d1 = getEnt("lt_c", #targetname);

  if(isDefined(level.var_2b5fa68e6a533218.var_2f5fbc9f524084d1)) {
    level.var_2b5fa68e6a533218.var_2f5fbc9f524084d1 connectpaths();
    level.var_2b5fa68e6a533218.var_2f5fbc9f524084d1 notsolid();
  }

  level.var_2b5fa68e6a533218.var_b98c927f4155408e = getEnt("eb_c", #targetname);

  if(isDefined(level.var_2b5fa68e6a533218.var_b98c927f4155408e)) {
    level.var_2b5fa68e6a533218.var_b98c927f4155408e connectpaths();
    level.var_2b5fa68e6a533218.var_b98c927f4155408e notsolid();
  }

  level thread function_5d29179388ed50ca();
  level thread function_352a34fb85a0e198();
  level.var_ef68d72fd1cd3c26 = [];
  function_8b5d0774f62a7ac6();
  level utility::flag_set("mq_asset_setup_complete");
}

function private function_5d29179388ed50ca() {
  level utility::flag_wait("begin_round_logic");

  foreach(perk_machine in level.var_2ad433898c7f6057) {
    if(perk_machine.script_noteworthy == "specialty_w_mod") {
      level.var_2b5fa68e6a533218.perk_machine = perk_machine;
      break;
    }
  }
}

function private function_18683c611198a2c8(var_4a3eaa444cd7e553 = (0, 0, 0), var_5291154396e7ffcd = (0, 0, 0)) {
  var_2e45e938bae052b6 = utility::spawn_model("tag_origin", var_4a3eaa444cd7e553, var_5291154396e7ffcd);
  self.var_c62d300b95955020 = spawnscriptable(%"sat_zm_firefly_mq_veh_tme", var_2e45e938bae052b6.origin, var_2e45e938bae052b6.angles);
  self.var_c62d300b95955020 utility::scriptable_setparententity(var_2e45e938bae052b6);
}

function private function_3c32fca6ecb44c2f(var_8582cc5f29b6732c) {
  if(level utility::flag("MQ_STEP_1_SUBPART_M1")) {
    level thread function_bdad6e9285b3fc1d();
  }
}

function private quest_item_used(params) {
  itembundle = params.bundle;
  item = params.scriptable;
  player = params.player;

  switch (item.type) {
    case #"hash_409f080e29389020":
      item thread function_f87bc8cc60b9a111(player);
      level.var_ef68d72fd1cd3c26[level.var_ef68d72fd1cd3c26.size] = item;
      break;
    case #"hash_3b498bd7bb196bc3":
      item thread function_b68825dab16677a(player);
      level.var_ef68d72fd1cd3c26[level.var_ef68d72fd1cd3c26.size] = item;
      break;
    case #"hash_3681311644776d55":
      item thread function_7a65c9f84c8b398e(player);
      level.var_ef68d72fd1cd3c26[level.var_ef68d72fd1cd3c26.size] = item;
      break;
    case #"hash_fd89a35b8def1910":
      item thread function_5851d5b6d04b2099(player);
      level.var_ef68d72fd1cd3c26[level.var_ef68d72fd1cd3c26.size] = item;
      break;
    case #"hash_fc31bd1cbe985a1":
      item thread function_32389e6e5a3bfe0d(player);
      level.var_ef68d72fd1cd3c26[level.var_ef68d72fd1cd3c26.size] = item;
      break;
    case #"hash_5e02d08425ff347c":
      item thread function_232bed5e748ff73d(player);
      level.var_ef68d72fd1cd3c26[level.var_ef68d72fd1cd3c26.size] = item;
      break;
    case #"hash_9cdbafae6cb53df3":
      level thread function_68498104ae35531c(player);
      break;
    case #"hash_9cdbb0ae6cb53f86":
      level thread function_c29a993db8cb8975(player);
      break;
    case #"hash_9cdbb1ae6cb54119":
      level thread function_1dbbcfc24a1187ca(player);
      break;
    case #"hash_f94751773b0aa5e6":
      item thread function_a7c97c1f5482a147(player);
      break;
    case #"hash_f94750773b0aa453":
      item thread function_834050021a3b54a2(player);
      break;
    case #"hash_f9474f773b0aa2c0":
      item thread function_cd839ef2d57e8d2d(player);
      break;
    case #"hash_f94756773b0aadc5":
      item thread function_41350fde921f6048(player);
      break;
  }

  if(level.var_ef68d72fd1cd3c26.size == 6 && !level utility::flag("ind_vo_played")) {
    player zm_vo::function_8c1a12974bd11f01(#"final_ingredient", #"bc_flavor_player_positive");
    level utility::flag_set("ind_vo_played");
  }
}

function private function_a12788a5d7bb54d8() {
  level.var_2b5fa68e6a533218.var_5ef116be1856a34d = level zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_19e785b39d5592be") ?? 0;
  var_7386f5f865ecc209 = utility::getStruct("f_c", "targetname");
  var_70ec78c095abffd5 = utility::getStructArray("fc_trigger", "targetname");

  if(level.var_2b5fa68e6a533218.var_5ef116be1856a34d > 0) {
    for(i = 0; i < 3; i++) {
      var_8e993e07ed6d5545 = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_5ef116be1856a34d, i + 1);

      if(var_8e993e07ed6d5545) {
        switch (i) {
          case 0:
            level.var_9c518ff94c15f3cc = utility::getStruct("12_ct", "script_noteworthy");
            var_b2c7f9a41666ddc1 = spawnscriptable(%"sat_zm_firefly_mq_farm_clock", var_7386f5f865ecc209.origin, var_7386f5f865ecc209.angles);
            var_b2c7f9a41666ddc1 setscriptablepartstate("time", "twelve");
            level.var_1a21ca402bc88876 = (0, 17, 0);
            return;
          case 1:
            level.var_9c518ff94c15f3cc = utility::getStruct("3_ct", "script_noteworthy");
            var_b2c7f9a41666ddc1 = spawnscriptable(%"sat_zm_firefly_mq_farm_clock", var_7386f5f865ecc209.origin, var_7386f5f865ecc209.angles);
            var_b2c7f9a41666ddc1 setscriptablepartstate("time", "three");
            level.var_1a21ca402bc88876 = (0, 6, 0);
            return;
          case 2:
            level.var_9c518ff94c15f3cc = utility::getStruct("9_ct", "script_noteworthy");
            var_b2c7f9a41666ddc1 = spawnscriptable(%"sat_zm_firefly_mq_farm_clock", var_7386f5f865ecc209.origin, var_7386f5f865ecc209.angles);
            var_b2c7f9a41666ddc1 setscriptablepartstate("time", "nine");
            level.var_1a21ca402bc88876 = (0, -6, 0);
            return;
        }
      }
    }
  }

  var_70ec78c095abffd5 = arrayrandomize(var_70ec78c095abffd5);
  level.var_9c518ff94c15f3cc = var_70ec78c095abffd5[0];

  switch (level.var_9c518ff94c15f3cc.script_noteworthy) {
    case #"hash_642ff52d85f7f2d0":
      var_b2c7f9a41666ddc1 = spawnscriptable(%"sat_zm_firefly_mq_farm_clock", var_7386f5f865ecc209.origin, var_7386f5f865ecc209.angles);
      var_b2c7f9a41666ddc1 setscriptablepartstate("time", "twelve");
      level.var_1a21ca402bc88876 = (0, 17, 0);
      level.var_2b5fa68e6a533218.var_5ef116be1856a34d = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_5ef116be1856a34d, 1);
      level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_19e785b39d5592be", level.var_2b5fa68e6a533218.var_5ef116be1856a34d);
      break;
    case #"hash_4922b803af5a0308":
      var_b2c7f9a41666ddc1 = spawnscriptable(%"sat_zm_firefly_mq_farm_clock", var_7386f5f865ecc209.origin, var_7386f5f865ecc209.angles);
      var_b2c7f9a41666ddc1 setscriptablepartstate("time", "three");
      level.var_1a21ca402bc88876 = (0, 6, 0);
      level.var_2b5fa68e6a533218.var_5ef116be1856a34d = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_5ef116be1856a34d, 2);
      level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_19e785b39d5592be", level.var_2b5fa68e6a533218.var_5ef116be1856a34d);
      break;
    case #"hash_dfec6c27fd386926":
      var_b2c7f9a41666ddc1 = spawnscriptable(%"sat_zm_firefly_mq_farm_clock", var_7386f5f865ecc209.origin, var_7386f5f865ecc209.angles);
      var_b2c7f9a41666ddc1 setscriptablepartstate("time", "nine");
      level.var_1a21ca402bc88876 = (0, -6, 0);
      level.var_2b5fa68e6a533218.var_5ef116be1856a34d = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_5ef116be1856a34d, 3);
      level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_19e785b39d5592be", level.var_2b5fa68e6a533218.var_5ef116be1856a34d);
      break;
    default:
      break;
  }

  var_f7f935936eee5ddc = level zm_sat_firefly::function_24006873400b7a8() ? "ping" : "off";
  var_b2c7f9a41666ddc1 setscriptablepartstate("ping", var_f7f935936eee5ddc);
  level.var_2b5fa68e6a533218.var_675e96bb33ae0cef = var_b2c7f9a41666ddc1;
}

function function_8b5d0774f62a7ac6() {
  level utility::flag_wait("begin_round_logic");
  var_7eb77b97d86294e3 = utility::getStruct("g_molotov", "targetname");
  molotov = zm_quest::function_ad467a9e3a104c8e(var_7eb77b97d86294e3.origin, var_7eb77b97d86294e3.angles, %"hash_395dd6d9cc76432b");
}

function private function_e3bbab30079a9c0b(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("MQ_STEP_1_SUBPART_R1");
    level utility::flag_set("MQ_STEP_1_SUBPART_R2");

    if(level zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_85406ac6c81c5f3c") == 1) {
      level utility::flag_set("p_added_serum");
      level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("chem_react", "p_added");
      level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("chem_beaker", "white");
      level thread function_991aa7091b8e1fae();
      level thread function_ca68bd64abad6fc3();
      return;
    }
  }

  level.var_2b5fa68e6a533218.var_5739bb2668a4635 = getEnt("m_t", "targetname");

  if(level zm_sat_firefly::function_24006873400b7a8()) {
    if(!callback::exists("w_mod_spawned", &function_246a92a331765064)) {
      level callback::add("w_mod_spawned", &function_246a92a331765064);
    }

    if(!callback::exists("w_mod_despawned", &function_4b26dc1b16b75664)) {
      level callback::add("w_mod_despawned", &function_4b26dc1b16b75664);
    }

    level.var_b94c15fba41166a1 = 0;
  }

  level.var_5210abf80e6182b = [];

  if(isDefined(level.var_2b5fa68e6a533218.var_5739bb2668a4635)) {
    level.var_2b5fa68e6a533218.var_5739bb2668a4635 thread function_809c851f00d3bdf7(self);
  }

  level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1 = level zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_abf3c5ed8d599e99") ?? 0;

  if(zm_save::function_1dda3554974a999e()) {
    level.var_5feaf722f7b2d02b = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 12);
    level.var_c71a914f0cc7982f = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 13);

    if(level.var_5feaf722f7b2d02b) {
      level utility::flag_set("MQ_STEP_1_SUBPART_R1");
      level.var_43b55da90a0f5550 = 1;
      level.var_2b5fa68e6a533218.var_489ba27b520e61fc setscriptablepartstate("vfx", "glass_appear");
      level.var_2b5fa68e6a533218.var_489ba27b520e61fc setscriptablepartstate("model", "unbroken");
      level scriptable::scriptable_adddamagedcallback(&function_dcd8454d34464e43);
      wait 2;

      if(isDefined(level.var_2b5fa68e6a533218.var_5739bb2668a4635)) {
        level.var_2b5fa68e6a533218.var_5739bb2668a4635 delete();
      }
    }

    if(level.var_c71a914f0cc7982f) {
      level utility::flag_set("MQ_STEP_1_SUBPART_R2");
      level.var_2b5fa68e6a533218.var_489ba27b520e61fc setscriptablepartstate("model", "dead");
      level.var_2b5fa68e6a533218.var_489ba27b520e61fc setscriptablepartstate("vfx", "off");
      level.var_2b5fa68e6a533218.powder = zm_quest::function_ad467a9e3a104c8e(level.var_2b5fa68e6a533218.var_70587ddb9164abee.origin + (10, 40, 0), level.var_2b5fa68e6a533218.var_70587ddb9164abee.angles, %"hash_47e5b4fef1665c");
      level.var_2b5fa68e6a533218.powder.disable_dragged = 1;
      level utility::delaythread(2, &function_51f12524c830dd09);
      level scriptable::function_dc174fecebb79952(&function_dcd8454d34464e43);
    }
  }

  level utility::flag_wait("p_lab_spawned");
}

function private function_809c851f00d3bdf7(instance) {
  self endon(#"death");

  while(true) {
    self waittill(#"trigger", ent);
    is_player = isPlayer(ent);

    if(is_player) {
      player = ent;

      if(!isalive(player)) {
        continue;
      } else if(!arraycontains(level.var_5210abf80e6182b, player)) {
        level.var_5210abf80e6182b[level.var_5210abf80e6182b.size] = player;
        player thread function_a1a5f3be894d50bf(self);
      }
    }

    waitframe();
  }
}

function private function_a1a5f3be894d50bf(trigger) {
  self endon(#"death");

  while(true) {
    if(self istouching(trigger) && !level utility::flag("MQ_STEP_1_SUBPART_R1")) {
      self dodamage(1, self.origin, self, undefined, "MOD_TRIGGER_HURT");
      wait 1;
    } else {
      level.var_5210abf80e6182b = arrayremove(level.var_5210abf80e6182b, self);
      return;
    }

    waitframe();
  }
}

function function_246a92a331765064(params) {
  player = params.owner;
  wisp = params.wisp;
  player.var_a293fec2ec1a0fc0 = 1;
  level.var_b94c15fba41166a1++;
  level thread function_51f12524c830dd09();
}

function function_4b26dc1b16b75664(params) {
  player = params.owner;

  if(isPlayer(player)) {
    player.var_a293fec2ec1a0fc0 = 0;
    level.var_b94c15fba41166a1--;
  }

  foreach(player in level.players) {
    if(player.var_a293fec2ec1a0fc0) {
      return;
    }
  }

  level thread function_51f12524c830dd09();
}

function private function_b66668310185c9c() {
  level endon(#"game_ended");

  if(!level utility::flag("MQ_STEP_1_SUBPART_R1")) {
    var_ed92d3edd3eded9 = utility::getStruct("s_mm", "targetname");
    var_ed92d3edd3eded9.origin += (0, 10, 40);
    level.var_2b5fa68e6a533218.var_de27e0e0dbcc45d1 = 0;

    while(var_ed92d3edd3eded9) {
      players = getplayersinradius(var_ed92d3edd3eded9.origin, 400);

      foreach(player in players) {
        if(isPlayer(player)) {
          if(player.var_4fd5ac47a9bd8c18) {
            player.var_4302849bdb60a0ea = 1;
          }
        }
      }

      var_de27e0e0dbcc45d1 = 0;

      foreach(player in level.players) {
        if(isPlayer(player)) {
          if(player zombie_perks::has_perk("specialty_w_mod")) {
            var_de27e0e0dbcc45d1 = 1;
          }
        }
      }

      if(level zm_sat_firefly::function_24006873400b7a8() && level.var_2b5fa68e6a533218.var_de27e0e0dbcc45d1 != var_de27e0e0dbcc45d1) {
        level.var_2b5fa68e6a533218.var_de27e0e0dbcc45d1 = var_de27e0e0dbcc45d1;
        level thread function_51f12524c830dd09();
      }

      level.var_2b5fa68e6a533218.var_de27e0e0dbcc45d1 = var_de27e0e0dbcc45d1;

      if(level utility::flag("doorbuy_sunken_shops_bought")) {
        foreach(player in level.players) {
          if(isPlayer(player)) {
            if(player.var_4302849bdb60a0ea && level.var_43b55da90a0f5550 == 0) {
              player utility::callsharedfunc(#"w_mod", #"hash_f5a9afab08f0dcea", var_ed92d3edd3eded9);
              level.var_43b55da90a0f5550 = 1;
              function_6a9305a34d1e9512(player, var_ed92d3edd3eded9);
            }
          }
        }
      }

      wait 1;
    }
  }
}

function private function_6a9305a34d1e9512(player, var_ed92d3edd3eded9) {
  if(isDefined(player.var_4fd5ac47a9bd8c18)) {
    player.var_4fd5ac47a9bd8c18.var_21c148796dcc185f = 0;
    playsoundatpos(level.var_2b5fa68e6a533218.var_489ba27b520e61fc.origin, "evt_mq_stp1_mirror_reform_leadup");
    wait 2;
    playsoundatpos(level.var_2b5fa68e6a533218.var_489ba27b520e61fc.origin, "evt_mq_stp1_mirror_reform");
    level.var_2b5fa68e6a533218.var_489ba27b520e61fc setscriptablepartstate("vfx", "wisp_spawn");

    if(player.var_4fd5ac47a9bd8c18) {
      player.var_4fd5ac47a9bd8c18 namespace_3b70075e85173edb::function_4445ffadece93a9(player);
    }

    level.var_2b5fa68e6a533218.var_489ba27b520e61fc setscriptablepartstate("vfx", "glass_appear");
    level.var_2b5fa68e6a533218.var_489ba27b520e61fc setscriptablepartstate("model", "unbroken");
    level utility::flag_set("MQ_STEP_1_SUBPART_R1");
    level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1 = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 12);
    level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_abf3c5ed8d599e99", level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1);
    level thread function_51f12524c830dd09();
    level scriptable::scriptable_adddamagedcallback(&function_dcd8454d34464e43);
    wait 2;

    if(isDefined(level.var_2b5fa68e6a533218.var_5739bb2668a4635)) {
      level.var_2b5fa68e6a533218.var_5739bb2668a4635 delete();
    }

    level callback::remove("w_mod_spawned", &function_246a92a331765064);
    level callback::remove("w_mod_despawned", &function_4b26dc1b16b75664);
  }
}

function private function_dcd8454d34464e43(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != "zm_sat_firefly_mq_mirror") {
    return;
  }

  if(instance.type == "zm_sat_firefly_mq_mirror") {
    if(isPlayer(eattacker) && objweapon.basename == "sat_ww_firefly_zm") {
      if(isDefined(level.var_2b5fa68e6a533218.var_489ba27b520e61fc) && !level utility::flag("MQ_STEP_1_SUBPART_R2")) {
        player = eattacker;
        level utility::flag_set("MQ_STEP_1_SUBPART_R2");
        level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1 = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 13);
        level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_abf3c5ed8d599e99", level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1);
        level.var_2b5fa68e6a533218.var_489ba27b520e61fc setscriptablepartstate("vfx", "broken");
        player zm_vo::function_8c1a12974bd11f01(#"break_mirror", #"bc_flavor_player_positive");
        wait 1;
        level.var_2b5fa68e6a533218.powder = common_item::function_47324f290423b2d1(%"hash_47e5b4fef1665c", level.var_2b5fa68e6a533218.var_489ba27b520e61fc.origin + (0, 40, 35), level.var_2b5fa68e6a533218.var_489ba27b520e61fc.origin + (10, 40, 0), undefined, 1);
        level.var_2b5fa68e6a533218.powder.disable_dragged = 1;
        level thread function_51f12524c830dd09();
        wait 2;
        level.var_2b5fa68e6a533218.var_489ba27b520e61fc setscriptablepartstate("model", "dead");
        level.var_2b5fa68e6a533218.var_489ba27b520e61fc setscriptablepartstate("vfx", "off");
        level scriptable::function_dc174fecebb79952(&function_dcd8454d34464e43);
      }
    }
  }
}

function private function_e9b208fb729bcece(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("p_lab_spawned");
    level utility::flag_set("MQ_STEP_1_SUBPART_R1");
    level.var_2b5fa68e6a533218.var_489ba27b520e61fc setscriptablepartstate("model", "dead");
    level.var_2b5fa68e6a533218.var_489ba27b520e61fc setscriptablepartstate("vfx", "broken");

    if(isDefined(level.var_2b5fa68e6a533218.var_5739bb2668a4635)) {
      level.var_2b5fa68e6a533218.var_5739bb2668a4635 delete();
    }

    level scriptable::function_dc174fecebb79952(&function_dcd8454d34464e43);
    function_b68825dab16677a();
    return;
  }

  level utility::flag_wait("p_lab_spawned");
}

function function_f531f02eec7c626e(b_skipped, var_97787b06ac7d7c0f) {
  level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1 = level zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_abf3c5ed8d599e99") ?? 0;

  if(b_skipped || var_97787b06ac7d7c0f) {
    var_faa76a5a1bdc91de = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 7);

    if(var_faa76a5a1bdc91de) {
      level.var_2b5fa68e6a533218.var_425d4d4a8c2c48f0 = spawnscriptable(%"zm_sat_firefly_bench_ingredients", level.var_2b5fa68e6a533218.var_c4295853d4e96d62.origin, level.var_2b5fa68e6a533218.var_c4295853d4e96d62.angles);
      level.var_2b5fa68e6a533218.var_425d4d4a8c2c48f0 setscriptablepartstate("ingredients", "shell");
      level.var_2b5fa68e6a533218.var_425d4d4a8c2c48f0.code = "1";
      zm_quest::function_b57dfe9625966b0b(#"hash_aec8edec60b47bca", 0, #"ingredient_s", 1);
      level utility::flag_set("s_lab_spawned");
      level thread function_edfe1e42d13cda3d(level.var_2b5fa68e6a533218.var_425d4d4a8c2c48f0.code);
    }

    utility::registersharedfunc(#"hash_1322a125c1cb9b27", #"hash_78226dc4738cf984", undefined);
    level utility::flag_set("s_complete");
    return;
  }

  if(zm_save::function_1dda3554974a999e()) {
    level thread function_f15611e6c4001511();
  }

  utility::registersharedfunc(#"hash_1322a125c1cb9b27", #"hash_78226dc4738cf984", &function_482c4b414e61ac0d);
  level utility::flag_wait("s_complete");
}

function private function_f15611e6c4001511() {
  level endon(#"game_ended");
  step = zm_quest::function_878e500f7d327f32(#"firefly_mq", #"hash_538a8084c86ac45b");
  step endon(#"hash_2c4eefaf7e2b24b6");
  level utility::flag_wait("mq_asset_setup_complete");
  level utility::flag_wait("zm_barnacle_init_complete");

  if(level.var_bb5b506ca2aa7e9c > 8) {
    level utility::registersharedfunc(#"hash_1322a125c1cb9b27", #"hash_78226dc4738cf984", undefined);
    function_5851d5b6d04b2099();
    level.var_ef68d72fd1cd3c26[level.var_ef68d72fd1cd3c26.size] = level.var_2b5fa68e6a533218.var_6bccffed9c89dc93;
    return;
  }
}

function function_482c4b414e61ac0d() {
  if(!level callback::exists("spawn_barnacle_grown_loot", &function_a48f3721a2791fb0)) {
    level callback::add("spawn_barnacle_grown_loot", &function_a48f3721a2791fb0);
  }

  return [%"hash_35f23685b7adb6dd"];
}

function private function_a48f3721a2791fb0(sparams) {
  waitframe();

  if(!sparams.itemsspawned || sparams.itemsspawned.size < 1) {
    return;
  }

  var_6bccffed9c89dc93 = undefined;

  foreach(item in sparams.itemsspawned) {
    if(isarray(item) || item.type != "zmloot_quest_firefly_shell") {
      continue;
    }

    var_6bccffed9c89dc93 = item;
    var_6bccffed9c89dc93 thread function_25684080cbb71219("shell_cleanup");
    break;
  }

  if(!var_6bccffed9c89dc93) {
    return;
  }

  level.var_2b5fa68e6a533218.var_6bccffed9c89dc93 = var_6bccffed9c89dc93;
  level utility::delaythread(2, &function_51f12524c830dd09);
  level.var_2b5fa68e6a533218.var_6bccffed9c89dc93 waittill(#"death");

  if(level.var_2b5fa68e6a533218.var_6bccffed9c89dc93.pickedup) {
    level utility::registersharedfunc(#"hash_1322a125c1cb9b27", #"hash_78226dc4738cf984", undefined);
    return;
  } else if(level.var_bb5b506ca2aa7e9c > 8) {
    level utility::registersharedfunc(#"hash_1322a125c1cb9b27", #"hash_78226dc4738cf984", undefined);
    function_5851d5b6d04b2099();
    level.var_ef68d72fd1cd3c26[level.var_ef68d72fd1cd3c26.size] = level.var_2b5fa68e6a533218.var_6bccffed9c89dc93;
    return;
  }

  level.var_2b5fa68e6a533218.var_6bccffed9c89dc93 = undefined;
  level thread function_51f12524c830dd09();
}

function private function_15a54295086017eb(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    utility::registersharedfunc(#"hash_1322a125c1cb9b27", #"hash_78226dc4738cf984", undefined);
    level utility::flag_set("s_complete");
    return;
  }

  level utility::flag_wait("s_complete");
}

function private function_8294526642e47679(b_skipped, var_97787b06ac7d7c0f) {
  var_3159739d579ec536 = utility::getStruct("bb_hang", "targetname");
  var_1b565afee073cfef = utility::spawn_model(%"sat_zm_firefly_farm_barn_body_hanging_01_c_fxsim", var_3159739d579ec536.origin, var_3159739d579ec536.angles);
  var_1b565afee073cfef scriptmodelplayanim("sat_zm_firefly_farm_barn_body_hanging_01_c_fxsim", undefined, 0);
  var_1b565afee073cfef playLoopSound(#"hash_4e5badfc2af392d4");
  level.var_b7eb11317e933e5c = utility::spawn_model("c_sat_zmb_corpse_charred_male_foot", var_3159739d579ec536.origin, var_3159739d579ec536.origin);
  level.var_b7eb11317e933e5c linkTo(var_1b565afee073cfef, "tag_foot_ri", (0, 0, 0), (0, 0, 0));
  wait 1;
  level.var_b7eb11317e933e5c thread function_9ad9b48fd01dac47(var_1b565afee073cfef);

  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("b_complete");
    return;
  }

  level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1 = level zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_abf3c5ed8d599e99") ?? 0;
  var_c4f55e4e18970cdd = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 14);

  if(zm_save::function_1dda3554974a999e()) {
    if(var_c4f55e4e18970cdd) {
      if(level.var_b7eb11317e933e5c) {
        level.var_b7eb11317e933e5c delete();
      }

      spawnoptions = common_item::function_bc5ff2958b71a708(level.var_b906ace19dc3790e.origin, level.var_b906ace19dc3790e.angles);
      spawnoptions.var_fd47e835523b473f = 1;
      spawnoptions.critical = 1;
      level.var_2b5fa68e6a533218.bone = common_item::function_61c2c0251e742ffd(%"hash_2d7a2814706e5570", undefined, spawnoptions);
      return;
    }
  }

  level utility::flag_wait("b_complete");
}

function private function_9ad9b48fd01dac47(var_1b565afee073cfef) {
  val::set("burn_body", "damage", 1);
  self.health = 9999;

  while(true) {
    self waittill(#"damage", idamage, eattacker, vdir, vpoint, smeansofdeath, smodelname, stagname, spartname, idflags, objweapon, origin, angles, normal, einflictor, eventid);

    if(isPlayer(eattacker) && einflictor.weapon_name == "sat_combataxe_zm" && !level utility::flag("MQ_STEP_1_SUBPART_L1")) {
      player = eattacker;
      var_12a316f708bef936 = utility::getStruct("s_bd_t", "targetname");
      var_785acaa0fd74c8f = utility::getStruct("s_bd_m", "targetname");
      self unlink();
      playFXOnTag(level._effect[#"body_splash"], var_1b565afee073cfef, "tag_foot_ri");
      utility::function_8001268940441423(var_12a316f708bef936.origin, level.var_b906ace19dc3790e.origin, var_785acaa0fd74c8f.origin, 0.75, undefined, 1);
      self delete();
      level.var_d99850134e514e88 = spawnscriptable("sat_zm_firefly_foot", level.var_b906ace19dc3790e.origin, level.var_b906ace19dc3790e.angles);
      player zm_vo::function_8c1a12974bd11f01(#"break_leg", #"bc_flavor_player_positive");
      level scriptable::scriptable_adddamagedcallback(&function_5ac4691f98a1e240);
      level utility::flag_set("MQ_STEP_1_SUBPART_L1");
      level thread function_51f12524c830dd09();
      waitframe();
      break;
    }
  }
}

function private function_5ac4691f98a1e240(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != "sat_zm_firefly_foot") {
    return;
  }

  if(isPlayer(eattacker) && einflictor.weapon_name == "sat_molotov_zm") {
    scriptable::function_dc174fecebb79952(&function_5ac4691f98a1e240);
    level.var_d99850134e514e88 setscriptablepartstate("material", "burned");
    wait 2;

    if(level.var_d99850134e514e88) {
      level.var_d99850134e514e88 freescriptable();
      spawnoptions = common_item::function_bc5ff2958b71a708(level.var_b906ace19dc3790e.origin, level.var_b906ace19dc3790e.angles);
      spawnoptions.var_fd47e835523b473f = 1;
      spawnoptions.critical = 1;
      level.var_2b5fa68e6a533218.bone = common_item::function_61c2c0251e742ffd(%"hash_2d7a2814706e5570", undefined, spawnoptions);
      level.var_2b5fa68e6a533218.bone.disable_dragged = 1;
      level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1 = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 14);
      level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_abf3c5ed8d599e99", level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1);
      level thread function_51f12524c830dd09();
    }
  }
}

function private function_df0d2d9e8ad4a4f9(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1 = level zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_abf3c5ed8d599e99") ?? 0;
    var_fbc1b4a61cafbb5a = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 8);

    if(var_fbc1b4a61cafbb5a) {
      level.var_2b5fa68e6a533218.var_86bee65d262cdf28 = spawnscriptable(%"zm_sat_firefly_bench_ingredients", level.var_2b5fa68e6a533218.var_96459405e9c48efe.origin, level.var_2b5fa68e6a533218.var_96459405e9c48efe.angles);
      level.var_2b5fa68e6a533218.var_86bee65d262cdf28 setscriptablepartstate("ingredients", "bones");
      level.var_2b5fa68e6a533218.var_86bee65d262cdf28.code = "5";
      zm_quest::function_b57dfe9625966b0b(#"hash_aec8edec60b47bca", 0, #"ingredient_b", 1);

      if(level.var_b7eb11317e933e5c) {
        level.var_b7eb11317e933e5c delete();
      }

      level utility::flag_set("b_lab_spawned");
      level thread function_edfe1e42d13cda3d(level.var_2b5fa68e6a533218.var_86bee65d262cdf28.code);
    }

    level utility::flag_set("b_complete");
    return;
  }

  level utility::flag_wait("b_complete");
}

function private function_a7944b7f87d6d2b8(b_skipped, var_97787b06ac7d7c0f) {
  level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1 = level zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_abf3c5ed8d599e99") ?? 0;
  level.var_6f090c5433aae4e7 = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 1);

  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("MQ_STEP_1_SUBPART_M2");
    return;
  }

  level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1 = level zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_abf3c5ed8d599e99") ?? 0;

  if(zm_save::function_1dda3554974a999e()) {
    level.var_6f090c5433aae4e7 = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 1);

    if(level.var_6f090c5433aae4e7) {
      zm_quest::function_b57dfe9625966b0b(#"hash_aec8edec60b47bca", 0, #"ingredient_m", 1);
      waitframe();

      if(isDefined(level.var_2b5fa68e6a533218.var_c4f892389a0752c7)) {
        level.var_2b5fa68e6a533218.var_c4f892389a0752c7 freescriptable();
      }

      level utility::flag_set("MQ_STEP_1_SUBPART_M2");
      return;
    }
  }

  level.var_2b5fa68e6a533218.var_c867e8cb15921f6b = zm_quest::function_91f9590e98d57ff6(level.var_2b5fa68e6a533218.var_c4f892389a0752c7.origin, &function_7e5b5dc76a584e29, undefined, "extrasmallnohint");
  level utility::flag_wait("MQ_STEP_1_SUBPART_M2");
}

function private function_7e5b5dc76a584e29(player) {
  level utility::flag_set("MQ_STEP_1_SUBPART_M2");
  playsoundatpos(level.var_2b5fa68e6a533218.var_c4f892389a0752c7.origin, #"hash_d22b44905f8d08d1");
  level thread battlechatter_mp::trysaylocalsound(player, #"bc_flavor_player_positive");
  zm_quest::function_b57dfe9625966b0b(#"hash_aec8edec60b47bca", 0, #"ingredient_m", 1);
  zm_quest::function_55fa563df88a2834(#"hash_aec8edec60b47bca", #"ingredient_m", 1, player);
  level.var_2b5fa68e6a533218.var_c4f892389a0752c7 setscriptablepartstate("model", "invisible");
  level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1 = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 1);
  level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_abf3c5ed8d599e99", level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1);
  level.var_2b5fa68e6a533218.var_c867e8cb15921f6b freescriptable();
  level thread function_51f12524c830dd09();
}

function private function_6999dfe49997ad28(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    if(level.var_6f090c5433aae4e7) {
      zm_quest::function_b57dfe9625966b0b(#"hash_aec8edec60b47bca", 0, #"ingredient_m", 1);

      if(isDefined(level.var_2b5fa68e6a533218.var_c4f892389a0752c7)) {
        level.var_2b5fa68e6a533218.var_c4f892389a0752c7 freescriptable();
      }
    }

    if(level.var_2b5fa68e6a533218.var_c867e8cb15921f6b) {
      level.var_2b5fa68e6a533218.var_c867e8cb15921f6b freescriptable();
    }

    level utility::flag_set("MQ_STEP_1_SUBPART_M2");
    return;
  }

  level utility::flag_wait("MQ_STEP_1_SUBPART_M2");
}

function private function_611701ff48bce945(b_skipped, var_97787b06ac7d7c0f) {
  level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1 = level zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_abf3c5ed8d599e99") ?? 0;

  if(b_skipped || var_97787b06ac7d7c0f) {
    if(b_skipped && !var_97787b06ac7d7c0f) {
      level thread function_cde7c93464ef1421();
      return;
    }

    var_eb3c89d2e3a8ee55 = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 6);

    if(var_eb3c89d2e3a8ee55) {
      level.var_2b5fa68e6a533218.var_62f952030e71a060 = spawnscriptable(%"zm_sat_firefly_bench_ingredients", level.var_2b5fa68e6a533218.var_edf8c0a089c490a.origin, level.var_2b5fa68e6a533218.var_edf8c0a089c490a.angles);
      level.var_2b5fa68e6a533218.var_62f952030e71a060 setscriptablepartstate("ingredients", "mushroom");
      level.var_2b5fa68e6a533218.var_62f952030e71a060.code = "2";
      zm_quest::function_b57dfe9625966b0b(#"hash_aec8edec60b47bca", 0, #"ingredient_m", 2);
      level utility::flag_set("m_lab_spawned");
      level utility::flag_set("m_complete");

      if(isDefined(level.var_2b5fa68e6a533218.var_ac8c764a517cefc3)) {
        level.var_2b5fa68e6a533218.var_ac8c764a517cefc3 setscriptablepartstate("growth", "off");
      }

      level thread function_edfe1e42d13cda3d(level.var_2b5fa68e6a533218.var_62f952030e71a060.code);
      level callback::remove("on_round_end", &function_3c32fca6ecb44c2f);
      return;
    }
  }

  if(zm_save::function_1dda3554974a999e()) {
    level utility::flag_set("MQ_STEP_1_SUBPART_M2");
    var_d577d39b6c7214e = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 2);
    var_eb353c6f4c824014 = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 3);
    var_8808a6f62158962 = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 4);
    var_f780406f54b52c33 = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 5);

    if(var_f780406f54b52c33) {
      if(isDefined(level.var_2b5fa68e6a533218.var_ac8c764a517cefc3)) {
        level utility::flag_set("MQ_STEP_1_SUBPART_M1");
        level.var_2b5fa68e6a533218.var_ac8c764a517cefc3 setscriptablepartstate("vfx", "g_interval_lrg");
        level.var_2b5fa68e6a533218.var_ac8c764a517cefc3 setscriptablepartstate("growth", "stage_3");
        item_bundle = getscriptbundle(%"hash_40ddc97d7537866b");
        spawnoptions = common_item::function_bc5ff2958b71a708(level.var_2b5fa68e6a533218.var_392c3ce0059fd032.origin + (0, 0, -2));
        spawnoptions.var_fd47e835523b473f = 1;
        spawnoptions.critical = 1;
        level.var_2b5fa68e6a533218.var_884e07cccf460ea = common_item::function_61c2c0251e742ffd(item_bundle, undefined, spawnoptions);
        level.var_2b5fa68e6a533218.var_884e07cccf460ea.disable_dragged = 1;
        level utility::flag_set("m_ready");
        level thread function_51f12524c830dd09();
        level callback::remove("on_round_end", &function_3c32fca6ecb44c2f);

        if(isDefined(level.var_2b5fa68e6a533218.var_ac8c764a517cefc3)) {
          level.var_2b5fa68e6a533218.var_ac8c764a517cefc3 freescriptable();
        }
      }

      level utility::flag_set("m_complete");
      return;
    }

    if(var_8808a6f62158962) {
      if(isDefined(level.var_2b5fa68e6a533218.var_ac8c764a517cefc3)) {
        level utility::flag_set("MQ_STEP_1_SUBPART_M1");
        level.var_2b5fa68e6a533218.var_ac8c764a517cefc3 setscriptablepartstate("vfx", "g_interval_med");
        level.var_2b5fa68e6a533218.var_ac8c764a517cefc3 setscriptablepartstate("growth", "stage_2");
        level.var_d92be17b01ea9eab = 2;
        level callback::add("on_round_end", &function_3c32fca6ecb44c2f);
      }

      return;
    }

    if(var_eb353c6f4c824014) {
      if(isDefined(level.var_2b5fa68e6a533218.var_ac8c764a517cefc3)) {
        level utility::flag_set("MQ_STEP_1_SUBPART_M1");
        level.var_2b5fa68e6a533218.var_ac8c764a517cefc3 setscriptablepartstate("vfx", "g_interval_sml");
        level.var_2b5fa68e6a533218.var_ac8c764a517cefc3 setscriptablepartstate("growth", "stage_1");
        level.var_d92be17b01ea9eab = 1;
        level callback::add("on_round_end", &function_3c32fca6ecb44c2f);
      }

      return;
    }

    if(var_d577d39b6c7214e) {
      if(isDefined(level.var_2b5fa68e6a533218.var_ac8c764a517cefc3)) {
        level utility::flag_set("MQ_STEP_1_SUBPART_M1");
        level.var_2b5fa68e6a533218.var_ac8c764a517cefc3 setscriptablepartstate("vfx", "g_interval_sml");
        level.var_2b5fa68e6a533218.var_ac8c764a517cefc3 setscriptablepartstate("growth", "stage_0");
        level.var_d92be17b01ea9eab = 0;
        level callback::add("on_round_end", &function_3c32fca6ecb44c2f);
      }

      return;
    }
  }

  if(level utility::flag("MQ_STEP_1_SUBPART_M2")) {
    level.var_2b5fa68e6a533218.var_392c3ce0059fd032.interaction = spawnscriptable(%"zm_sat_firefly_h_interact", level.var_2b5fa68e6a533218.var_392c3ce0059fd032.origin, level.var_2b5fa68e6a533218.var_392c3ce0059fd032.angles);
    level.var_2b5fa68e6a533218.var_392c3ce0059fd032.interaction setscriptablepartstate("h_g_interact", "on_hidden");
    level.var_2b5fa68e6a533218.var_392c3ce0059fd032.interaction scriptable::scriptable_addusedcallbackbypart("h_g_interact", &function_8490d425f1f906e6);
  }

  level utility::flag_wait("m_complete");
}

function private function_8490d425f1f906e6(instance, part, state, user, bautouse, usestring) {
  level.var_2b5fa68e6a533218.var_392c3ce0059fd032.interaction setscriptablepartstate("h_g_interact", "off");
  level utility::flag_set("MQ_STEP_1_SUBPART_M1");

  if(level.var_2b5fa68e6a533218.var_ac8c764a517cefc3) {
    level.var_2b5fa68e6a533218.var_ac8c764a517cefc3 setscriptablepartstate("vfx", "g_interval_sml");
    level.var_2b5fa68e6a533218.var_ac8c764a517cefc3 setscriptablepartstate("growth", "stage_0");
  }

  level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1 = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 2);
  level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_abf3c5ed8d599e99", level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1);
  level.var_d92be17b01ea9eab = 0;
  level thread battlechatter_mp::trysaylocalsound(user, #"bc_flavor_player_positive");
  level thread function_51f12524c830dd09();
  level callback::add("on_round_end", &function_3c32fca6ecb44c2f);
}

function private function_bdad6e9285b3fc1d() {
  level endon(#"game_ended");
  level.var_d92be17b01ea9eab++;

  if(isDefined(level.var_2b5fa68e6a533218.var_ac8c764a517cefc3)) {
    if(level.var_d92be17b01ea9eab == 1) {
      level.var_2b5fa68e6a533218.var_ac8c764a517cefc3 setscriptablepartstate("vfx", "g_interval_sml");
      level.var_2b5fa68e6a533218.var_ac8c764a517cefc3 setscriptablepartstate("growth", "stage_1");
      level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1 = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 3);
      level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_abf3c5ed8d599e99", level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1);
      return;
    }

    if(level.var_d92be17b01ea9eab == 2) {
      level.var_2b5fa68e6a533218.var_ac8c764a517cefc3 setscriptablepartstate("vfx", "g_interval_med");
      level.var_2b5fa68e6a533218.var_ac8c764a517cefc3 setscriptablepartstate("growth", "stage_2");
      level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1 = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 4);
      level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_abf3c5ed8d599e99", level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1);
      return;
    }

    if(level.var_d92be17b01ea9eab == 3) {
      level.var_2b5fa68e6a533218.var_ac8c764a517cefc3 setscriptablepartstate("vfx", "g_interval_lrg");
      level.var_2b5fa68e6a533218.var_ac8c764a517cefc3 setscriptablepartstate("growth", "stage_3");
      level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1 = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 5);
      level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_abf3c5ed8d599e99", level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1);
      item_bundle = getscriptbundle(%"hash_40ddc97d7537866b");
      spawnoptions = common_item::function_bc5ff2958b71a708(level.var_2b5fa68e6a533218.var_392c3ce0059fd032.origin + (0, 0, -2));
      spawnoptions.var_fd47e835523b473f = 1;
      spawnoptions.critical = 1;
      spawnoptions.disable_dragged = 1;
      level.var_2b5fa68e6a533218.var_884e07cccf460ea = common_item::function_61c2c0251e742ffd(item_bundle, undefined, spawnoptions);
      level utility::flag_set("m_ready");
      level thread function_51f12524c830dd09();
      level callback::remove("on_round_end", &function_3c32fca6ecb44c2f);

      if(isDefined(level.var_2b5fa68e6a533218.var_ac8c764a517cefc3)) {
        level.var_2b5fa68e6a533218.var_ac8c764a517cefc3 freescriptable();
      }

      return;
    }

    return;
  }
}

function private function_38c5a5db073c99d8(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("m_complete");
  level callback::remove("on_round_end", &function_3c32fca6ecb44c2f);
}

function function_f3ed7fa3e4e243d1(b_skipped, var_97787b06ac7d7c0f) {
  level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1 = level zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_abf3c5ed8d599e99") ?? 0;

  if(b_skipped || var_97787b06ac7d7c0f) {
    var_60ef160550b23a4d = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 9);

    if(var_60ef160550b23a4d) {
      level.var_2b5fa68e6a533218.var_a1df8a765a8702b7 = spawnscriptable(%"zm_sat_firefly_bench_ingredients", level.var_2b5fa68e6a533218.var_c71b94d062f0f1c5.origin, level.var_2b5fa68e6a533218.var_c71b94d062f0f1c5.angles);
      level.var_2b5fa68e6a533218.var_a1df8a765a8702b7 setscriptablepartstate("ingredients", "eyes");
      level.var_2b5fa68e6a533218.var_a1df8a765a8702b7.code = "4";
      zm_quest::function_b57dfe9625966b0b(#"hash_aec8edec60b47bca", 0, #"ingredient_e", 1);
      level utility::flag_set("e_lab_spawned");
      level thread function_edfe1e42d13cda3d(level.var_2b5fa68e6a533218.var_a1df8a765a8702b7.code);
    }

    level utility::flag_set("e_complete");
    return;
  }

  level utility::flag_wait("e_complete");
}

function function_ae7ba66326772aaa(b_skipped, var_97787b06ac7d7c0f) {
  level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1 = level zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_abf3c5ed8d599e99") ?? 0;

  if(b_skipped || var_97787b06ac7d7c0f) {
    var_dab3126eff2a74ea = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 10);
    var_23aa9887be1881d2 = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 11);

    if(var_dab3126eff2a74ea) {
      level.var_2b5fa68e6a533218.var_c0461254d29cd23c = spawnscriptable(%"zm_sat_firefly_bench_ingredients", level.var_2b5fa68e6a533218.var_773fef53052846e.origin, level.var_2b5fa68e6a533218.var_773fef53052846e.angles);
      level.var_2b5fa68e6a533218.var_c0461254d29cd23c setscriptablepartstate("ingredients", "tentacle");
      level.var_2b5fa68e6a533218.var_c0461254d29cd23c.code = "3";
      zm_quest::function_b57dfe9625966b0b(#"hash_aec8edec60b47bca", 0, #"ingredient_t", 1);
      level scriptable::function_dc174fecebb79952(&function_23aa9887be1881d2);
      level utility::flag_set("t_lab_spawned");
      level thread function_edfe1e42d13cda3d(level.var_2b5fa68e6a533218.var_c0461254d29cd23c.code);
    }

    if(var_23aa9887be1881d2) {
      foreach(skull in level.var_e0e8d3ab378dbd31) {
        skull setscriptablepartstate("skull", "on");
      }

      level scriptable::function_dc174fecebb79952(&function_23aa9887be1881d2);
    }

    level utility::flag_set("t_complete");
    return;
  }

  level utility::flag_wait("t_complete");
}

function function_23aa9887be1881d2(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance getscriptablehaspart("skull")) {
    if(isPlayer(eattacker) && objweapon.basename == "sat_ww_firefly_zm" && !level utility::flag("MQ_STEP_1_SUBPART_T1") && !level utility::flag("serum_brewed")) {
      instance setscriptablepartstate("skull", "on");

      if(!arraycontains(level.var_a68cf60101f6a416, instance)) {
        level.var_a68cf60101f6a416[level.var_a68cf60101f6a416.size] = instance;
      }

      level thread function_51f12524c830dd09();

      if(level.var_a68cf60101f6a416.size == 3) {
        level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1 = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 11);
        level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_abf3c5ed8d599e99", level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1);
        level scriptable::function_dc174fecebb79952(&function_23aa9887be1881d2);
        function_6251089029a12d03();
      }
    }

    return;
  }

  return;
}

function function_6251089029a12d03() {
  var_5b7c9a25ad4eff00 = utility::getStructArray("zone_launchpad_underground", "target");
  var_2a619b78bf37a89c = var_5b7c9a25ad4eff00[1];
  round_number = zm_round_logic::function_c00961f92fc28240() + 2;

  if(!level utility::flag("zursa_spawned")) {
    level utility::flag_set("zursa_spawned");
    Zursa = agent_manager::spawn_agent("zombie_callisto", var_2a619b78bf37a89c.origin, (0, 0, 0), "team_two_hundred");
    waitframe();

    if(isDefined(Zursa)) {
      Zursa utility::function_7c10ea82c1e305b8("base", "base_purple_eye");
      Zursa.var_16f6f3f5b489a0a2 = 1;
      level.var_2b5fa68e6a533218.Zursa = Zursa;
      level thread function_51f12524c830dd09();
      Zursa.no_powerups = 1;
      Zursa zombie_utils::function_b9f07a39b299f9d6(round_number);
      Zursa.ignore_enemy_count = 1;
      Zursa.var_a13bed1ac47e1b2c = 1;
      Zursa.var_33d9fb83f023e633 = 1;

      if(isDefined(var_2a619b78bf37a89c.script_animation)) {
        Zursa thread zone_spawner::function_ce10e453e7f7bb8e(var_2a619b78bf37a89c.zone);
      }
    }
  }
}

function private function_c75abda0166d9fb6(params) {
  level endon(#"game_ended");
  eattacker = params.eattacker;
  smeansofdeath = params.smeansofdeath;
  einflictor = params.einflictor;
  var_bd2c4ac1948d79c6 = params.victim;
  v_drop = self.origin;

  if(isstartstr(self.subclass, "zombie_shade") && !level utility::flag("MQ_STEP_1_SUBPART_S1") && !level utility::flag("e_lab_spawned")) {
    if(einflictor.var_fcda7168a743663a == % "saw_blade_trap_switch") {
      thread function_2acfd38b48985c4d(v_drop);
    }
  }

  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    if(isstartstr(self.subclass, "zombie_callisto") && !level utility::flag("MQ_STEP_1_SUBPART_T1") && !level utility::flag("t_lab_spawned")) {
      if(eattacker.vehicle.vehiclename == "veh_sat_firefly_pluto") {
        if(smeansofdeath == "MOD_ELEMENTAL_ELEC" || var_bd2c4ac1948d79c6.var_efc8dd6782b7f37e) {
          level.var_2b5fa68e6a533218.Zursa = undefined;
          thread function_bddaa527d939e464(v_drop);
        }
      }
    }
  }
}

function private function_2acfd38b48985c4d(position) {
  level utility::flag_set("MQ_STEP_1_SUBPART_S1");
  ground_pos = utility::drop_to_ground(position, 50, 3);
  level.var_2b5fa68e6a533218.var_1d9119fc586394a5 = common_item::function_47324f290423b2d1(%"hash_1e40a8b8a8ad16ae", position, ground_pos, undefined, 1);
  level.var_2b5fa68e6a533218.var_1d9119fc586394a5 thread function_25684080cbb71219("MQ_STEP_1_SUBPART_S1");
  level utility::delaythread(2, &function_51f12524c830dd09);
  level.var_2b5fa68e6a533218.var_1d9119fc586394a5 waittill(#"death");

  if(level.var_2b5fa68e6a533218.var_1d9119fc586394a5.pickedup) {
    return;
  }

  level.var_2b5fa68e6a533218.var_1d9119fc586394a5 = undefined;
  level utility::flag_clear("MQ_STEP_1_SUBPART_S1");
  level thread function_51f12524c830dd09();
}

function private function_25684080cbb71219(flag) {
  level endon(#"e_lab_spawned");
  level endon(#"t_lab_spawned");
  level endon(#"s_lab_spawned");
  wait 60;
  level utility::flag_clear(flag);

  if(isDefined(self)) {
    self freescriptable();
  }
}

function private function_bddaa527d939e464(position) {
  level utility::flag_set("MQ_STEP_1_SUBPART_T1");
  ground_pos = utility::drop_to_ground(position, 50, 3);
  level.var_2b5fa68e6a533218.var_28be4dc64cfd616c = common_item::function_47324f290423b2d1(%"hash_bc2f428d34840bf", position, ground_pos, undefined, 1);
  level.var_2b5fa68e6a533218.var_28be4dc64cfd616c thread function_25684080cbb71219("MQ_STEP_1_SUBPART_T1");
  level.wonder_veh utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_df3c234ed94054f7", #"hash_113b6790782c25b4", 1);
  level.var_2b5fa68e6a533218.var_28be4dc64cfd616c waittill(#"death");

  if(level.var_2b5fa68e6a533218.var_28be4dc64cfd616c.pickedup) {
    return;
  }

  level.var_2b5fa68e6a533218.var_28be4dc64cfd616c = undefined;
  level utility::flag_clear("MQ_STEP_1_SUBPART_T1");
}

function private function_51ea888de28a4948(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("e_complete");
    return;
  }

  level utility::flag_wait("e_complete");
}

function private function_45ce1e1d07c06e1f(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("t_complete");
    return;
  }

  level utility::flag_wait("t_complete");
}

function private function_edfe1e42d13cda3d(var_68437e0cad0dcb17) {
  level endon(#"game_ended");
  level utility::flag_wait("mq_serum_recipe_setup_done");

  if(level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c && arraycontains(level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c, var_68437e0cad0dcb17)) {
    level.var_2b5fa68e6a533218.var_473817d69f1e570b[level.var_2b5fa68e6a533218.var_473817d69f1e570b.size] = var_68437e0cad0dcb17;
    level thread function_51f12524c830dd09();
  }
}

function function_cde7c93464ef1421() {
  level.var_2b5fa68e6a533218.var_62f952030e71a060 = spawnscriptable(%"zm_sat_firefly_bench_ingredients", level.var_2b5fa68e6a533218.var_edf8c0a089c490a.origin, level.var_2b5fa68e6a533218.var_edf8c0a089c490a.angles);
  level.var_2b5fa68e6a533218.var_62f952030e71a060 setscriptablepartstate("ingredients", "mushroom");
  level.var_2b5fa68e6a533218.var_62f952030e71a060.code = "2";
  zm_quest::function_b57dfe9625966b0b(#"hash_aec8edec60b47bca", 0, #"ingredient_m", 2);
  level utility::flag_set("m_lab_spawned");
  level.var_2b5fa68e6a533218.var_c0461254d29cd23c = spawnscriptable(%"zm_sat_firefly_bench_ingredients", level.var_2b5fa68e6a533218.var_773fef53052846e.origin, level.var_2b5fa68e6a533218.var_773fef53052846e.angles);
  level.var_2b5fa68e6a533218.var_c0461254d29cd23c setscriptablepartstate("ingredients", "tentacle");
  level.var_2b5fa68e6a533218.var_c0461254d29cd23c.code = "3";
  zm_quest::function_b57dfe9625966b0b(#"hash_aec8edec60b47bca", 0, #"ingredient_t", 1);
  level utility::flag_set("t_lab_spawned");
  level.var_2b5fa68e6a533218.var_a1df8a765a8702b7 = spawnscriptable(%"zm_sat_firefly_bench_ingredients", level.var_2b5fa68e6a533218.var_c71b94d062f0f1c5.origin, level.var_2b5fa68e6a533218.var_c71b94d062f0f1c5.angles);
  level.var_2b5fa68e6a533218.var_a1df8a765a8702b7 setscriptablepartstate("ingredients", "eyes");
  level.var_2b5fa68e6a533218.var_a1df8a765a8702b7.code = "4";
  zm_quest::function_b57dfe9625966b0b(#"hash_aec8edec60b47bca", 0, #"ingredient_e", 1);
  level utility::flag_set("e_lab_spawned");
  level.var_2b5fa68e6a533218.var_86bee65d262cdf28 = spawnscriptable(%"zm_sat_firefly_bench_ingredients", level.var_2b5fa68e6a533218.var_96459405e9c48efe.origin, level.var_2b5fa68e6a533218.var_96459405e9c48efe.angles);
  level.var_2b5fa68e6a533218.var_86bee65d262cdf28 setscriptablepartstate("ingredients", "bones");
  level.var_2b5fa68e6a533218.var_86bee65d262cdf28.code = "5";
  zm_quest::function_b57dfe9625966b0b(#"hash_aec8edec60b47bca", 0, #"ingredient_b", 1);
  level utility::flag_set("b_lab_spawned");
  level.var_b7eb11317e933e5c delete();
  level.var_2b5fa68e6a533218.var_425d4d4a8c2c48f0 = spawnscriptable(%"zm_sat_firefly_bench_ingredients", level.var_2b5fa68e6a533218.var_c4295853d4e96d62.origin, level.var_2b5fa68e6a533218.var_c4295853d4e96d62.angles);
  level.var_2b5fa68e6a533218.var_425d4d4a8c2c48f0 setscriptablepartstate("ingredients", "shell");
  level.var_2b5fa68e6a533218.var_425d4d4a8c2c48f0.code = "1";
  zm_quest::function_b57dfe9625966b0b(#"hash_aec8edec60b47bca", 0, #"ingredient_s", 1);
  level utility::flag_set("s_lab_spawned");
}

function private function_949e038e56c0d3f7() {
  level endon(#"game_ended");
  level utility::flag_wait("mq_asset_setup_complete");
  var_1d889a48d1b26017 = randomint(10);

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    var_45434e59cfa0dfdb = ["1"];
  } else {
    var_45434e59cfa0dfdb = ["1", "3"];
    var_45434e59cfa0dfdb = arrayrandomize(var_45434e59cfa0dfdb, var_1d889a48d1b26017);
  }

  var_f728ac4d2490fb1c = ["2", "4", "5"];
  var_f728ac4d2490fb1c = arrayrandomize(var_f728ac4d2490fb1c, var_1d889a48d1b26017);

  for(var_81b5950436ec2e70 = 0; var_81b5950436ec2e70 < 2; var_81b5950436ec2e70++) {
    var_3e02db88170cdd43[var_81b5950436ec2e70] = var_f728ac4d2490fb1c[var_81b5950436ec2e70];
    level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c[level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c.size] = var_3e02db88170cdd43[var_81b5950436ec2e70];
  }

  for(var_81b5950436ec2e70 = 0; var_81b5950436ec2e70 < 1; var_81b5950436ec2e70++) {
    var_3e02db88170cdd43[var_81b5950436ec2e70] = var_45434e59cfa0dfdb[var_81b5950436ec2e70];
    level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c[level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c.size] = var_3e02db88170cdd43[var_81b5950436ec2e70];
  }

  level utility::flag_set("mq_serum_recipe_setup_done");
}

function private function_352a34fb85a0e198() {
  if(zm_save::function_1dda3554974a999e()) {
    if(level zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_85406ac6c81c5f3c") == 2) {
      level thread function_510b4d744c82df86();
      level utility::flag_set("p_added_serum");
      level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("chem_react", "serum_fail");
      level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("chem_beaker", "black");
      level thread function_991aa7091b8e1fae();
      level.var_a8b780a9b7020b14 = zm_round_logic::function_c00961f92fc28240() - 1;
      level callback::add("on_round_end", &function_9ca4495989cae596);
      level utility::flag_set("fmq_serum_cooldown");
      level thread function_51f12524c830dd09();
      return;
    }

    if(level zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_85406ac6c81c5f3c") == 1) {
      return;
    }

    if(!level utility::flag("serum_brewed")) {
      level thread function_949e038e56c0d3f7();
    }

    return;
  }

  level thread function_949e038e56c0d3f7();
}

function function_c7c069efc1f15608(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level thread function_991aa7091b8e1fae();

    if(level.var_2b5fa68e6a533218.var_6447e86964d14cdb.interact) {
      level.var_2b5fa68e6a533218.var_6447e86964d14cdb.interact freescriptable();
    }

    if(level zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_85406ac6c81c5f3c") == 3) {
      level utility::flag_set("p_added_serum");
      level utility::flag_set("serum_brewed");
      return;
    }
  }

  level utility::flag_wait("serum_brewed");
}

function private function_991aa7091b8e1fae() {
  level.var_742bd7779adb2b90 = [];
  var_9fc968fd7f780d1a = utility::getStructArray("s_r", "targetname");
  var_20c8d2cba981a953 = level zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_a5c120988ea1d7be");
  var_20c8d3cba981ab86 = level zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_a5c11f988ea1d60b");
  var_20c8d4cba981adb9 = level zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_a5c11e988ea1d458");

  if(var_20c8d2cba981a953) {
    var_7310184df876c4af = spawnscriptable("sat_zm_firefly_code", var_9fc968fd7f780d1a[0].origin, var_9fc968fd7f780d1a[0].angles);
    var_7310184df876c4af setscriptablepartstate("model", string(var_20c8d2cba981a953));
    var_7310184df876c4af setscriptablepartstate("reactive", "on");
    level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c[level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c.size] = string(var_20c8d2cba981a953);
    level.var_742bd7779adb2b90[level.var_742bd7779adb2b90.size] = string(var_20c8d2cba981a953);

    if(var_20c8d3cba981ab86) {
      var_7310194df876c6e2 = spawnscriptable("sat_zm_firefly_code", var_9fc968fd7f780d1a[1].origin, var_9fc968fd7f780d1a[1].angles);
      var_7310194df876c6e2 setscriptablepartstate("model", string(var_20c8d3cba981ab86));
      var_7310194df876c6e2 setscriptablepartstate("reactive", "on");
      level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c[level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c.size] = string(var_20c8d3cba981ab86);
      level.var_742bd7779adb2b90[level.var_742bd7779adb2b90.size] = string(var_20c8d3cba981ab86);
    }

    if(var_20c8d4cba981adb9) {
      var_73101a4df876c915 = spawnscriptable("sat_zm_firefly_code", var_9fc968fd7f780d1a[2].origin, var_9fc968fd7f780d1a[2].angles);
      var_73101a4df876c915 setscriptablepartstate("model", string(var_20c8d4cba981adb9));
      var_73101a4df876c915 setscriptablepartstate("reactive", "on");
      level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c[level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c.size] = string(var_20c8d4cba981adb9);
      level.var_742bd7779adb2b90[level.var_742bd7779adb2b90.size] = string(var_20c8d4cba981adb9);
    }

    level utility::flag_set("mq_serum_recipe_setup_done");
    level thread function_51f12524c830dd09();
    return;
  }

  var_1d889a48d1b26017 = randomint(10);
  level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c = arrayrandomize(level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c, var_1d889a48d1b26017);

  for(i = 0; i < level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c.size; i++) {
    var_11a9cf407be98f21 = var_9fc968fd7f780d1a[i];
    var_a8b870c44549360b = level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c[i];

    logstring("<dev string:x24>" + var_a8b870c44549360b);
    iprintlnbold("<dev string:x24>" + var_a8b870c44549360b);

    var_11a9cf407be98f21.sbl = spawnscriptable("sat_zm_firefly_code", var_11a9cf407be98f21.origin, var_11a9cf407be98f21.angles);
    var_11a9cf407be98f21.sbl setscriptablepartstate("model", var_a8b870c44549360b);
    var_11a9cf407be98f21.sbl setscriptablepartstate("reactive", "on");
    level.var_742bd7779adb2b90[level.var_742bd7779adb2b90.size] = var_a8b870c44549360b;
  }

  if(level.var_742bd7779adb2b90.size > 0) {
    level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_a5c120988ea1d7be", int(level.var_742bd7779adb2b90[0]));
    level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_a5c11f988ea1d60b", int(level.var_742bd7779adb2b90[1]));
    level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_a5c11e988ea1d458", int(level.var_742bd7779adb2b90[2]));
  }

  level utility::flag_set("mq_serum_recipe_setup_done");
  level thread function_51f12524c830dd09();
}

function private function_510b4d744c82df86() {
  level utility::flag_set("b_added_serum");
  level utility::flag_set("e_added_serum");
  level utility::flag_set("t_added_serum");
  level utility::flag_set("s_added_serum");
  level utility::flag_set("m_added_serum");
}

function private function_120b16c5b8c77045(player) {
  if(level.var_e3e77e288de4ad9f.size != level.var_742bd7779adb2b90.size) {
    return;
  }

  for(i = 0; i < level.var_e3e77e288de4ad9f.size; i++) {
    if(level.var_e3e77e288de4ad9f[i] == level.var_742bd7779adb2b90[i]) {
      level utility::flag_set("ingredient_success");
      continue;
    }

    level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("chem_react", "serum_fail");
    level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("chem_beaker", "black");
    level utility::flag_clear("ingredient_success");
    function_6aa246508bab14cf(player);
    break;
  }

  if(level utility::flag("ingredient_success")) {
    level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("chem_react", "bt_start");
    level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("chem_beaker", "red");
    level utility::flag_set("serum_brewed");
    level thread function_e7409c9d4f1b5143();
    player zm_vo::function_8c1a12974bd11f01(#"hash_55f0c40cf1c9153a", #"bc_flavor_player_positive");
    level utility::delaythread(2, &function_51f12524c830dd09);
  }
}

function private function_6aa246508bab14cf(player) {
  level.var_a8b780a9b7020b14 = zm_round_logic::function_c00961f92fc28240() - 1;
  level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_85406ac6c81c5f3c", 2);
  player zm_vo::function_8c1a12974bd11f01(#"serum_fail", #"bc_flavor_player_negative");

  if(!level callback::exists("on_round_end", &function_9ca4495989cae596)) {
    level callback::add("on_round_end", &function_9ca4495989cae596);
  }

  level utility::flag_set("fmq_serum_cooldown");
  level thread function_51f12524c830dd09();
}

function private function_9ca4495989cae596(params) {
  level endon(#"game_ended");
  current_round = zm_round_logic::function_c00961f92fc28240();

  if(current_round >= 999 || level zm_quest::function_b0a5181ebe7bb905() || level.var_a8b780a9b7020b14 < current_round) {
    level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("chem_react", "failure_end");
    level.var_e3e77e288de4ad9f = [];
    level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_85406ac6c81c5f3c", 1);
    level utility::flag_clear("b_added_serum");
    level utility::flag_clear("e_added_serum");
    level utility::flag_clear("t_added_serum");
    level utility::flag_clear("s_added_serum");
    level utility::flag_clear("m_added_serum");
    level callback::remove("on_round_end", &function_9ca4495989cae596);
    level utility::flag_clear("fmq_serum_cooldown");
    level thread function_51f12524c830dd09();
    return;
  }

  return;
}

function function_e7409c9d4f1b5143() {
  if(level.var_d99850134e514e88) {
    level scriptable::function_dc174fecebb79952(&function_5ac4691f98a1e240);
    level.var_d99850134e514e88 freescriptable();
  }

  if(level.var_2b5fa68e6a533218.var_ac8c764a517cefc3) {
    level.var_2b5fa68e6a533218.var_ac8c764a517cefc3 freescriptable();
  }

  if(level.var_2b5fa68e6a533218.var_c867e8cb15921f6b) {
    level callback::remove("on_round_end", &function_3c32fca6ecb44c2f);
    level.var_2b5fa68e6a533218.var_c867e8cb15921f6b freescriptable();
  }

  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    level scriptable::function_dc174fecebb79952(&function_23aa9887be1881d2);

    foreach(skull in level.var_e0e8d3ab378dbd31) {
      skull setscriptablepartstate("skull", "off");
    }
  }

  level utility::flag_set("MQ_STEP_1_SUBPART_M2");
  level utility::flag_set("m_complete");
  level utility::flag_set("b_complete");
  level utility::flag_set("s_complete");
  level utility::flag_set("e_complete");
  level utility::flag_set("t_complete");
}

function private function_932ca4a4bc798151(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("serum_brewed");
    level callback::remove(#"on_ai_killed", &function_c75abda0166d9fb6);

    if(isDefined(level.var_2b5fa68e6a533218.chem_beaker)) {
      level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("chem_react", "bt_start");
    } else if(!isDefined(level.var_2b5fa68e6a533218.chem_beaker)) {
      level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("chem_react", "bt_start");
    }

    level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("chem_beaker", "red");

    if(var_97787b06ac7d7c0f) {
      function_e7409c9d4f1b5143();
    }

    return;
  }

  level utility::flag_wait("serum_brewed");
  level callback::remove(#"on_ai_killed", &function_c75abda0166d9fb6);
}

function private function_f87bc8cc60b9a111(player) {
  level utility::flag_set("m_lab_spawned");
  level utility::flag_set("m_complete");
  level.var_2b5fa68e6a533218.var_62f952030e71a060 = spawnscriptable(%"zm_sat_firefly_bench_ingredients", level.var_2b5fa68e6a533218.var_edf8c0a089c490a.origin, level.var_2b5fa68e6a533218.var_edf8c0a089c490a.angles);
  level.var_2b5fa68e6a533218.var_62f952030e71a060 setscriptablepartstate("ingredients", "mushroom");
  level.var_2b5fa68e6a533218.var_62f952030e71a060.code = "2";
  zm_quest::function_b57dfe9625966b0b(#"hash_aec8edec60b47bca", 0, #"ingredient_m", 2);
  zm_quest::function_55fa563df88a2834(#"hash_aec8edec60b47bca", #"ingredient_m", 2, player);
  level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1 = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 6);
  level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_abf3c5ed8d599e99", level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1);

  if(isDefined(level.var_2b5fa68e6a533218.var_ac8c764a517cefc3)) {
    level.var_2b5fa68e6a533218.var_ac8c764a517cefc3 setscriptablepartstate("growth", "off");
  }

  if(level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c && arraycontains(level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c, level.var_2b5fa68e6a533218.var_62f952030e71a060.code)) {
    level.var_2b5fa68e6a533218.var_473817d69f1e570b[level.var_2b5fa68e6a533218.var_473817d69f1e570b.size] = level.var_2b5fa68e6a533218.var_62f952030e71a060.code;
    level utility::delaythread(1.5, &function_51f12524c830dd09);
    return;
  }

  return;
}

function private function_232bed5e748ff73d(player) {
  level utility::flag_set("t_lab_spawned");
  level utility::flag_set("t_complete");
  level.var_2b5fa68e6a533218.var_c0461254d29cd23c = spawnscriptable(%"zm_sat_firefly_bench_ingredients", level.var_2b5fa68e6a533218.var_773fef53052846e.origin, level.var_2b5fa68e6a533218.var_773fef53052846e.angles);
  level.var_2b5fa68e6a533218.var_c0461254d29cd23c setscriptablepartstate("ingredients", "tentacle");
  level.var_2b5fa68e6a533218.var_c0461254d29cd23c.code = "3";
  zm_quest::function_b57dfe9625966b0b(#"hash_aec8edec60b47bca", 0, #"ingredient_t", 1);
  level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1 = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 10);
  level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_abf3c5ed8d599e99", level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1);
  level scriptable::function_dc174fecebb79952(&function_23aa9887be1881d2);

  if(isDefined(player)) {
    zm_quest::function_55fa563df88a2834(#"hash_aec8edec60b47bca", #"ingredient_t", 1, player);
  }

  if(level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c && arraycontains(level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c, level.var_2b5fa68e6a533218.var_c0461254d29cd23c.code)) {
    level.var_2b5fa68e6a533218.var_473817d69f1e570b[level.var_2b5fa68e6a533218.var_473817d69f1e570b.size] = level.var_2b5fa68e6a533218.var_c0461254d29cd23c.code;
    level utility::delaythread(1.5, &function_51f12524c830dd09);
    return;
  }

  return;
}

function private function_5851d5b6d04b2099(player) {
  utility::registersharedfunc(#"hash_1322a125c1cb9b27", #"hash_78226dc4738cf984", undefined);
  level utility::flag_set("s_lab_spawned");
  level utility::flag_set("s_complete");
  level.var_2b5fa68e6a533218.var_425d4d4a8c2c48f0 = spawnscriptable(%"zm_sat_firefly_bench_ingredients", level.var_2b5fa68e6a533218.var_c4295853d4e96d62.origin, level.var_2b5fa68e6a533218.var_c4295853d4e96d62.angles);
  level.var_2b5fa68e6a533218.var_425d4d4a8c2c48f0 setscriptablepartstate("ingredients", "shell");
  level.var_2b5fa68e6a533218.var_425d4d4a8c2c48f0.code = "1";
  zm_quest::function_b57dfe9625966b0b(#"hash_aec8edec60b47bca", 0, #"ingredient_s", 1);
  level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1 = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 7);
  level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_abf3c5ed8d599e99", level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1);

  if(isDefined(player)) {
    zm_quest::function_55fa563df88a2834(#"hash_aec8edec60b47bca", #"ingredient_s", 1, player);
  }

  if(level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c && arraycontains(level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c, level.var_2b5fa68e6a533218.var_425d4d4a8c2c48f0.code)) {
    level.var_2b5fa68e6a533218.var_473817d69f1e570b[level.var_2b5fa68e6a533218.var_473817d69f1e570b.size] = level.var_2b5fa68e6a533218.var_425d4d4a8c2c48f0.code;
    level utility::delaythread(1.5, &function_51f12524c830dd09);
    return;
  }

  return;
}

function private function_b68825dab16677a(player) {
  level utility::flag_set("pause_tessie_task_mq");

  if(isDefined(level.var_8cff5e93e7f5e8) && (level.var_8cff5e93e7f5e8.var_c2afe1a671205584 == #"hash_292de6481f568fc8" || level.var_8cff5e93e7f5e8.var_c2afe1a671205584 == #"hash_118650abf6b05f4f")) {
    level val::set("task_mq", "task_logic_activate", 0);
  }

  level utility::flag_set("p_lab_spawned");

  if(isDefined(player)) {
    player zm_vo::function_8c1a12974bd11f01(#"pick_up_powder", #"hash_5212ed7ec42f115a");
    zm_quest::function_55fa563df88a2834(#"hash_aec8edec60b47bca", #"ingredient_p", 1, player);
  }

  foreach(other_player in level.players) {
    other_player thread utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_firefly_artifact_2");
  }

  level.var_2b5fa68e6a533218.var_368edee3f14a1c3 = spawnscriptable(%"zm_sat_firefly_bench_ingredients", level.var_2b5fa68e6a533218.var_e956823444b5d959.origin, level.var_2b5fa68e6a533218.var_e956823444b5d959.angles);
  level.var_2b5fa68e6a533218.var_368edee3f14a1c3 setscriptablepartstate("ingredients", "powder");
  level.var_2b5fa68e6a533218.var_489ba27b520e61fc setscriptablepartstate("vfx", "off");
  level thread function_51f12524c830dd09();
  function_ca68bd64abad6fc3();
  zm_quest::function_b57dfe9625966b0b(#"hash_aec8edec60b47bca", 0, #"ingredient_p", 1);
}

function private function_7a65c9f84c8b398e(player) {
  level utility::flag_set("e_lab_spawned");
  level utility::flag_set("e_complete");
  level.var_2b5fa68e6a533218.var_a1df8a765a8702b7 = spawnscriptable(%"zm_sat_firefly_bench_ingredients", level.var_2b5fa68e6a533218.var_c71b94d062f0f1c5.origin, level.var_2b5fa68e6a533218.var_c71b94d062f0f1c5.angles);
  level.var_2b5fa68e6a533218.var_a1df8a765a8702b7 setscriptablepartstate("ingredients", "eyes");
  level.var_2b5fa68e6a533218.var_a1df8a765a8702b7.code = "4";
  zm_quest::function_b57dfe9625966b0b(#"hash_aec8edec60b47bca", 0, #"ingredient_e", 1);
  level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1 = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 9);
  level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_abf3c5ed8d599e99", level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1);

  if(isDefined(player)) {
    zm_quest::function_55fa563df88a2834(#"hash_aec8edec60b47bca", #"ingredient_e", 1, player);
  }

  if(level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c && arraycontains(level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c, level.var_2b5fa68e6a533218.var_a1df8a765a8702b7.code)) {
    level.var_2b5fa68e6a533218.var_473817d69f1e570b[level.var_2b5fa68e6a533218.var_473817d69f1e570b.size] = level.var_2b5fa68e6a533218.var_a1df8a765a8702b7.code;
    level utility::delaythread(1.5, &function_51f12524c830dd09);
    return;
  }

  return;
}

function private function_32389e6e5a3bfe0d(player) {
  level utility::flag_set("b_lab_spawned");
  level utility::flag_set("b_complete");
  level.var_2b5fa68e6a533218.var_86bee65d262cdf28 = spawnscriptable(%"zm_sat_firefly_bench_ingredients", level.var_2b5fa68e6a533218.var_96459405e9c48efe.origin, level.var_2b5fa68e6a533218.var_96459405e9c48efe.angles);
  level.var_2b5fa68e6a533218.var_86bee65d262cdf28 setscriptablepartstate("ingredients", "bones");
  level.var_2b5fa68e6a533218.var_86bee65d262cdf28.code = "5";
  zm_quest::function_b57dfe9625966b0b(#"hash_aec8edec60b47bca", 0, #"ingredient_b", 1);
  level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1 = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1, 8);
  level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_abf3c5ed8d599e99", level.var_2b5fa68e6a533218.var_ca72b603e1c12fc1);

  if(isDefined(player)) {
    zm_quest::function_55fa563df88a2834(#"hash_aec8edec60b47bca", #"ingredient_b", 1, player);
  }

  if(level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c && arraycontains(level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c, level.var_2b5fa68e6a533218.var_86bee65d262cdf28.code)) {
    level.var_2b5fa68e6a533218.var_473817d69f1e570b[level.var_2b5fa68e6a533218.var_473817d69f1e570b.size] = level.var_2b5fa68e6a533218.var_86bee65d262cdf28.code;
    level utility::delaythread(1.5, &function_51f12524c830dd09);
    return;
  }

  return;
}

function function_ca68bd64abad6fc3() {
  var_9391e33986a40d4d = anglesToForward(level.var_2b5fa68e6a533218.var_6447e86964d14cdb.angles);
  var_caab51e0887b0963 = level.var_2b5fa68e6a533218.var_6447e86964d14cdb.origin + var_9391e33986a40d4d * 10;
  level.var_2b5fa68e6a533218.var_6447e86964d14cdb.interact = zm_quest::function_91f9590e98d57ff6(var_caab51e0887b0963, &function_f49c4ea9dd53db20, &function_dd29c34a6a5b8888, "medium_anyanglefov");
}

function function_f49c4ea9dd53db20(player) {
  var_30736d696a032221 = cos(20);
  playerangles = player getplayerangles();
  playerlookdir = anglesToForward(playerangles);
  player_view = player gettagorigin("j_head");

  if(isPlayer(player) && player getcamerathirdperson()) {
    player_view = player getcamerathirdpersonorigin();
    var_30736d696a032221 = cos(80);
  }

  var_391d5698adb08e8f = vectordot(playerlookdir, vectorNormalize(level.var_2b5fa68e6a533218.var_e956823444b5d959.origin - player_view));
  var_bf8d12c8712ee14d = vectordot(playerlookdir, vectorNormalize(level.var_2b5fa68e6a533218.var_96459405e9c48efe.origin - player_view));
  var_2abe985c549a93d9 = vectordot(playerlookdir, vectorNormalize(level.var_2b5fa68e6a533218.var_c4295853d4e96d62.origin - player_view));
  var_50c66d7ae2c3f39d = vectordot(playerlookdir, vectorNormalize(level.var_2b5fa68e6a533218.var_edf8c0a089c490a.origin - player_view));
  var_40dec4be6afcf1d = vectordot(playerlookdir, vectorNormalize(level.var_2b5fa68e6a533218.var_773fef53052846e.origin - player_view));
  var_9f4beb5769aa4332 = vectordot(playerlookdir, vectorNormalize(level.var_2b5fa68e6a533218.var_c71b94d062f0f1c5.origin - player_view));

  if(!level utility::flag("p_added_serum")) {
    level.var_8c3ee4a8015df21b = [var_391d5698adb08e8f, var_bf8d12c8712ee14d, var_2abe985c549a93d9, var_50c66d7ae2c3f39d, var_40dec4be6afcf1d, var_9f4beb5769aa4332];
  }

  if(level utility::flag("p_added_serum")) {
    level.var_8c3ee4a8015df21b = [var_bf8d12c8712ee14d, var_2abe985c549a93d9, var_50c66d7ae2c3f39d, var_40dec4be6afcf1d, var_9f4beb5769aa4332];
  }

  [var_81ccc78b471bf8f] = arraysort(level.var_8c3ee4a8015df21b, undefined, &function_b2a78e2ee069be42);

  if(!level utility::flag("p_added_serum") && var_391d5698adb08e8f > var_30736d696a032221 && var_391d5698adb08e8f >= var_81ccc78b471bf8f) {
    level utility::flag_set("p_added_serum");
    level.var_2b5fa68e6a533218.var_368edee3f14a1c3 setscriptablepartstate("vfx", "interacted");
    level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("chem_react", "p_added");
    level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("chem_beaker", "white");
    level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_85406ac6c81c5f3c", 1);
    wait 1.5;
    function_991aa7091b8e1fae();
    player zm_vo::function_8c1a12974bd11f01(#"place_powder", #"hash_5212ed7ec42f115a");
  }

  if(level utility::flag("p_added_serum") && level utility::flag("b_lab_spawned") && !level utility::flag("b_added_serum") && var_bf8d12c8712ee14d > var_30736d696a032221 && var_bf8d12c8712ee14d >= var_81ccc78b471bf8f) {
    level utility::flag_set("b_added_serum");
    level.var_2b5fa68e6a533218.var_86bee65d262cdf28 setscriptablepartstate("vfx", "interacted");
    level.var_e3e77e288de4ad9f[level.var_e3e77e288de4ad9f.size] = level.var_2b5fa68e6a533218.var_86bee65d262cdf28.code;
    level utility::delaythread(1.5, &function_51f12524c830dd09);

    if(level.var_e3e77e288de4ad9f.size == 3) {
      function_510b4d744c82df86();
      function_120b16c5b8c77045(player);
    } else {
      level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("audio", "add_ingredient");
    }
  }

  if(level utility::flag("p_added_serum") && level utility::flag("s_lab_spawned") && !level utility::flag("s_added_serum") && var_2abe985c549a93d9 > var_30736d696a032221 && var_2abe985c549a93d9 >= var_81ccc78b471bf8f) {
    level utility::flag_set("s_added_serum");
    level.var_2b5fa68e6a533218.var_425d4d4a8c2c48f0 setscriptablepartstate("vfx", "interacted");
    level.var_e3e77e288de4ad9f[level.var_e3e77e288de4ad9f.size] = level.var_2b5fa68e6a533218.var_425d4d4a8c2c48f0.code;
    level utility::delaythread(1.5, &function_51f12524c830dd09);

    if(level.var_e3e77e288de4ad9f.size == 3) {
      function_510b4d744c82df86();
      function_120b16c5b8c77045(player);
    } else {
      level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("audio", "add_ingredient");
    }
  }

  if(level utility::flag("p_added_serum") && level utility::flag("m_lab_spawned") && !level utility::flag("m_added_serum") && var_50c66d7ae2c3f39d > var_30736d696a032221 && var_50c66d7ae2c3f39d >= var_81ccc78b471bf8f) {
    level utility::flag_set("m_added_serum");
    level.var_2b5fa68e6a533218.var_62f952030e71a060 setscriptablepartstate("vfx", "interacted");
    level.var_e3e77e288de4ad9f[level.var_e3e77e288de4ad9f.size] = level.var_2b5fa68e6a533218.var_62f952030e71a060.code;
    level utility::delaythread(1.5, &function_51f12524c830dd09);

    if(level.var_e3e77e288de4ad9f.size == 3) {
      function_510b4d744c82df86();
      function_120b16c5b8c77045(player);
    } else {
      level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("audio", "add_ingredient");
    }
  }

  if(level utility::flag("p_added_serum") && level utility::flag("e_lab_spawned") && !level utility::flag("e_added_serum") && var_9f4beb5769aa4332 > var_30736d696a032221 && var_9f4beb5769aa4332 >= var_81ccc78b471bf8f) {
    level utility::flag_set("e_added_serum");
    level.var_2b5fa68e6a533218.var_a1df8a765a8702b7 setscriptablepartstate("vfx", "interacted");
    level.var_e3e77e288de4ad9f[level.var_e3e77e288de4ad9f.size] = level.var_2b5fa68e6a533218.var_a1df8a765a8702b7.code;
    level utility::delaythread(1.5, &function_51f12524c830dd09);

    if(level.var_e3e77e288de4ad9f.size == 3) {
      function_510b4d744c82df86();
      function_120b16c5b8c77045(player);
    } else {
      level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("audio", "add_ingredient");
    }
  }

  if(level utility::flag("p_added_serum") && level utility::flag("t_lab_spawned") && !level utility::flag("t_added_serum") && var_40dec4be6afcf1d > var_30736d696a032221 && var_40dec4be6afcf1d >= var_81ccc78b471bf8f) {
    level utility::flag_set("t_added_serum");
    level.var_2b5fa68e6a533218.var_c0461254d29cd23c setscriptablepartstate("vfx", "interacted");
    level.var_e3e77e288de4ad9f[level.var_e3e77e288de4ad9f.size] = level.var_2b5fa68e6a533218.var_c0461254d29cd23c.code;
    level utility::delaythread(1.5, &function_51f12524c830dd09);

    if(level.var_e3e77e288de4ad9f.size == 3) {
      function_510b4d744c82df86();
      function_120b16c5b8c77045(player);
    } else {
      level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("audio", "add_ingredient");
    }

    return;
  }

  return;
}

function function_dd29c34a6a5b8888(interact, player) {
  if(player.interactions_disabled || !level zm_sat_firefly::function_24006873400b7a8()) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  var_30736d696a032221 = cos(20);
  playerangles = player getplayerangles();
  playerlookdir = anglesToForward(playerangles);
  player_view = player gettagorigin("j_head");

  if(isPlayer(player) && player getcamerathirdperson()) {
    player_view = player getcamerathirdpersonorigin();
    var_30736d696a032221 = cos(80);
  }

  var_391d5698adb08e8f = vectordot(playerlookdir, vectorNormalize(level.var_2b5fa68e6a533218.var_e956823444b5d959.origin - player_view));

  sphere(level.var_2b5fa68e6a533218.var_e956823444b5d959.origin, 5, (1, 0, 0), 1, 1);

  var_bf8d12c8712ee14d = vectordot(playerlookdir, vectorNormalize(level.var_2b5fa68e6a533218.var_96459405e9c48efe.origin - player_view));

  sphere(level.var_2b5fa68e6a533218.var_96459405e9c48efe.origin, 5, (1, 0, 0), 1, 1);

  var_2abe985c549a93d9 = vectordot(playerlookdir, vectorNormalize(level.var_2b5fa68e6a533218.var_c4295853d4e96d62.origin - player_view));

  sphere(level.var_2b5fa68e6a533218.var_c4295853d4e96d62.origin, 5, (1, 0, 0), 1, 1);

  var_50c66d7ae2c3f39d = vectordot(playerlookdir, vectorNormalize(level.var_2b5fa68e6a533218.var_edf8c0a089c490a.origin - player_view));

  sphere(level.var_2b5fa68e6a533218.var_edf8c0a089c490a.origin, 5, (1, 0, 0), 1, 1);

  var_40dec4be6afcf1d = vectordot(playerlookdir, vectorNormalize(level.var_2b5fa68e6a533218.var_773fef53052846e.origin - player_view));

  sphere(level.var_2b5fa68e6a533218.var_773fef53052846e.origin, 5, (1, 0, 0), 1, 1);

  var_9f4beb5769aa4332 = vectordot(playerlookdir, vectorNormalize(level.var_2b5fa68e6a533218.var_c71b94d062f0f1c5.origin - player_view));

  sphere(level.var_2b5fa68e6a533218.var_c71b94d062f0f1c5.origin, 5, (1, 0, 0), 1, 1);

  if(!level utility::flag("p_added_serum")) {
    level.var_8c3ee4a8015df21b = [var_391d5698adb08e8f, var_bf8d12c8712ee14d, var_2abe985c549a93d9, var_50c66d7ae2c3f39d, var_40dec4be6afcf1d, var_9f4beb5769aa4332];
  }

  if(level utility::flag("p_added_serum")) {
    level.var_8c3ee4a8015df21b = [var_bf8d12c8712ee14d, var_2abe985c549a93d9, var_50c66d7ae2c3f39d, var_40dec4be6afcf1d, var_9f4beb5769aa4332];
  }

  [var_81ccc78b471bf8f] = arraysort(level.var_8c3ee4a8015df21b, undefined, &function_b2a78e2ee069be42);

  if(!level utility::flag("p_added_serum") && var_391d5698adb08e8f > var_30736d696a032221 && var_391d5698adb08e8f >= var_81ccc78b471bf8f) {
    return {
      #string: &"zm_sat_firefly/b_p_interact", #type: "HINT_NOICON"};
  }

  if(level utility::flag("p_added_serum") && level utility::flag("b_lab_spawned") && !level utility::flag("b_added_serum") && var_bf8d12c8712ee14d > var_30736d696a032221 && var_bf8d12c8712ee14d >= var_81ccc78b471bf8f) {
    return {
      #string: &"zm_sat_firefly/b_b_interact", #type: "HINT_NOICON"};
  }

  if(level utility::flag("p_added_serum") && level utility::flag("s_lab_spawned") && !level utility::flag("s_added_serum") && var_2abe985c549a93d9 > var_30736d696a032221 && var_2abe985c549a93d9 >= var_81ccc78b471bf8f) {
    return {
      #string: &"zm_sat_firefly/b_s_interact", #type: "HINT_NOICON"};
  }

  if(level utility::flag("p_added_serum") && level utility::flag("m_lab_spawned") && !level utility::flag("m_added_serum") && var_50c66d7ae2c3f39d > var_30736d696a032221 && var_50c66d7ae2c3f39d >= var_81ccc78b471bf8f) {
    return {
      #string: &"zm_sat_firefly/b_m_interact", #type: "HINT_NOICON"};
  }

  if(level utility::flag("p_added_serum") && level utility::flag("e_lab_spawned") && !level utility::flag("e_added_serum") && var_9f4beb5769aa4332 > var_30736d696a032221 && var_9f4beb5769aa4332 >= var_81ccc78b471bf8f) {
    return {
      #string: &"zm_sat_firefly/b_e_interact", #type: "HINT_NOICON"};
  }

  if(level utility::flag("p_added_serum") && level utility::flag("t_lab_spawned") && !level utility::flag("t_added_serum") && var_40dec4be6afcf1d > var_30736d696a032221 && var_40dec4be6afcf1d >= var_81ccc78b471bf8f) {
    return {
      #string: &"zm_sat_firefly/b_t_interact", #type: "HINT_NOICON"};
  }

  return {
    #string: &"", #type: "HINT_NOICON"};
}

function private function_b2a78e2ee069be42(var_b449a6cf38e90cd1, var_59f2c12b6b615667) {
  return var_b449a6cf38e90cd1 >= var_59f2c12b6b615667;
}

function private function_c423ec878b8fcdd1(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    if(level.var_2b5fa68e6a533218.var_6447e86964d14cdb.interact) {
      level.var_2b5fa68e6a533218.var_6447e86964d14cdb.interact freescriptable();
    }

    level utility::flag_set("serum_t_complete");
    return;
  }

  if(zm_save::function_1dda3554974a999e()) {
    if(level zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_85406ac6c81c5f3c") == 4) {
      level utility::flag_set("lt_failed");
      level utility::flag_set("p_added_serum");

      if(!level callback::exists("on_round_end", &function_f5697c72ddc52e99)) {
        level callback::add("on_round_end", &function_f5697c72ddc52e99);
      }

      return;
    }
  }

  if(level utility::flag("serum_brewed")) {
    level.var_c217b43063d59c10 = zone_manager::function_90e5c3e2272b0130(getclosestpointonnavmesh(level.var_2b5fa68e6a533218.var_6447e86964d14cdb.origin));
    zm_quest::function_fe2a9a31ab8fbcab(["zone_launchpad_maintenance"]);
    namespace_91592ddbb252e85a::function_2a49f9fa9277a208(["zone_launchpad_maintenance"]);
    level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_85406ac6c81c5f3c", 3);
    level utility::flag_set("mq_waiting_to_commence");
    level.var_2b5fa68e6a533218.var_767305fbc94bf06b = spawnscriptable(%"zm_sat_firefly_bench_ingredients", level.var_2b5fa68e6a533218.var_6447e86964d14cdb.origin + (-5, -5, 2), level.var_2b5fa68e6a533218.var_6447e86964d14cdb.angles);
    level.var_2b5fa68e6a533218.var_767305fbc94bf06b setscriptablepartstate("interact_final", "on_visible_final");
    level.var_2b5fa68e6a533218.var_767305fbc94bf06b.interaction = interaction::function_2558ae94964fd952(level.var_2b5fa68e6a533218.var_767305fbc94bf06b, &function_ca2b79814424b698, undefined, undefined, &function_fded4221e8164248);
  }

  level utility::flag_wait("serum_t_complete");
}

function function_7a94fcec2a51c86e() {
  switch (level.players.size) {
    case 1:
      return 40;
    case 2:
      return 60;
    case 3:
      return 95;
    case 4:
      return 95;
  }
}

function function_b98c2845fd69209e() {
  switch (level.players.size) {
    case 1:
      return 30;
    case 2:
      return 50;
    case 3:
      return 75;
    case 4:
      return 75;
  }

  return 30;
}

function function_cce2a93a49d55fb7(player) {
  killstreaks = player killstreak_utility::function_9215693d851efb5();
  var_574b1eded9a40341 = level.activekillstreaks;

  foreach(equipment in var_574b1eded9a40341) {
    if(equipment.equipmentref == "equip_mini_sentry") {
      equipment thread mini_sentry::function_ec8447ff35a8ead4();
      continue;
    }

    if(equipment.streakname == "dawg") {
      equipment.owner notify(#"killstreak_cancel");
      equipment thread dawg::function_f98e1e6151761c09();
      continue;
    }

    if(equipment.streakname == "remote_turret") {
      equipment.owner notify(#"killstreak_cancel");
      equipment notify(#"kill_turret", 1, 1, 0, 1);
      continue;
    }

    if(equipment.streakname == "rcxd") {
      equipment.owner notify(#"killstreak_cancel");
      equipment thread rcxd_shared::rcxd_explode();
      continue;
    }

    if(equipment.equipmentref == "equip_smart_seeker") {
      equipment thread smart_seeker::function_16e1c3f278107106();
    }
  }

  foreach(player in level.players) {
    if(player isconnected() && player.sessionstate == "playing") {
      if(player.var_e39ecdb6e8092826) {
        player thread utility::callsharedfunc(#"mutant_injection", #"hash_a5f95a84b4e1bbaf", 1);
      }
    }

    player notify(#"killstreak_cancel");
    player notify(#"equip_deploy_cancel");
  }
}

function private function_fded4221e8164248(interact, player) {
  if(player && player.interactions_disabled || !player val::get("interactions")) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  if(!function_634606a54374b25f()) {
    return {
      #string: &"zm_sat_firefly/b_m_cooldown", #type: "HINT_NOBUTTON"};
  }

  return {
    #string: &"zm_sat_firefly/b_m_final", #type: "HINT_NOICON"};
}

function function_ca2b79814424b698(user) {
  level endon(#"game_ended");

  if(!user val::get("interactions")) {
    return;
  }

  if(!function_634606a54374b25f()) {
    return;
  }

  level val::set("serum_trial", "task_logic_activate", 0);

  if(level.europa.europa.owner) {
    level.europa.europa.owner utility::callsharedfunc(#"europa", #"hash_461d60a67b99be95");
    params = {
      #var_1e16f21a93bcbe7f: 1
    };
    level.europa utility::callsharedfunc(#"europa", #"hash_128edca9c946949c", params);
  }

  level thread function_cce2a93a49d55fb7(user);
  level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_85406ac6c81c5f3c", 4);
  level utility::flag_set("progressing_mq_special_event");
  level thread function_51f12524c830dd09();
  level.var_2b5fa68e6a533218 utility::ent_flag_set("player_give_blood");
  level.var_2b5fa68e6a533218.var_767305fbc94bf06b setscriptablepartstate("interact_final", "off");
  level utility::delaythread(2, &function_51f12524c830dd09);
  player = user;
  level thread function_fd8ac58196d5256b(player);
  level.var_2b5fa68e6a533218.var_2f5fbc9f524084d1 = getEnt("lt_c", #targetname);
  level.var_2b5fa68e6a533218.var_2f5fbc9f524084d1 disconnectPaths();
  level.var_2b5fa68e6a533218.var_2f5fbc9f524084d1 solid();
  zm_round_spawning::function_b1aacaee86092345(1, "main_quest_pause_spawning");
  level thread zm_quest::function_97dffdc4f7e787fe(undefined, undefined, undefined, undefined, 0, 1, undefined, 1, undefined, 0.2);

  if(isPlayer(user)) {
    level thread function_e498d85c50eb65cf(user);
    player zm_vo::function_8c1a12974bd11f01(#"add_blood", #"hash_5212ed7ec42f115a");
  }

  level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("chem_react", "serum_success");
  level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("chem_react", "serum_s_loop");
  level thread function_acbb4445441c06bc(player);
  level zone_spawner::function_2ce7db1d59b307d8(level.var_c217b43063d59c10.zone_name);
  var_9f6979548cc4c8e7 = zone_manager::function_91bf10cdf9f58492(level.var_c217b43063d59c10.zone_name);

  foreach(player in var_9f6979548cc4c8e7) {
    player val::set("LT_EVENT", "round_spawning_ignore_player", 1);
    player val::set("mq_trial_active", "killstreaks", 0);
  }

  level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("chem_beaker", "purple");
  activateworldevent("we_lgt_yuri_lab", 1);
  level.var_89ec504cabff47d3 = utility::getStructArray("gd_lab", "targetname");

  foreach(door in level.var_89ec504cabff47d3) {
    door.fx = spawnscriptable("sat_zm_gd_fx", door.origin, door.angles);
  }

  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_cca7446f54ae8cb2");

  if(var_9f6979548cc4c8e7.size == 1) {
    wait 5;
  } else {
    wait 2;
  }

  if(level.var_9288b7dada2eea8f) {
    level.var_9288b7dada2eea8f setscriptablepartstate("trial_fog", "low");
  }

  function_fd2e82cacd542262();
  var_ec0a78dec5939f5 = arrayremove(level.players, player);
  a_players = arrayrandomize(var_ec0a78dec5939f5);

  foreach(player in a_players) {
    var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(#"hash_843c5510d6e2a57b");

    if(var_db75d3de862ce072) {
      return;
    }
  }
}

function private function_634606a54374b25f() {
  if(level utility::flag("progressing_bear_attack_quest")) {
    return false;
  }

  if(level utility::flag("progressing_dmps_ee")) {
    return false;
  }

  if(!zm_quest::function_f98968f17772726c(1)) {
    return false;
  }

  return true;
}

function function_fd8ac58196d5256b(player) {
  level utility::delaythread(0.5, &function_eb9437e8c03d6ff5);
  var_ec0a78dec5939f5 = arrayremove(level.players, player);
  var_f887049bdad087ed = utility::getStruct("s_warp_loc", "targetname");

  foreach(player in var_ec0a78dec5939f5) {
    level thread zm_fasttravel::function_cbb08198e7c84adf(var_f887049bdad087ed, player);
  }
}

function private function_eb9437e8c03d6ff5() {
  if(utility::issharedfuncdefined(#"hash_bd4be070b3c32991", #"hash_ee3a6dc51896d3d8")) {
    level.wonder_veh utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_ee3a6dc51896d3d8");
  }
}

function function_e498d85c50eb65cf(player) {
  player endon(#"death");
  var_6975d9b161813074 = utility::getStruct("cin_knife");
  cin_knife = utility::spawn_model("sat_vm_me_knife_rec", var_6975d9b161813074.origin, var_6975d9b161813074.angles);
  cin_knife.animname = "knife";
  s_scene = utility::getStruct("tag_align_chemistry_bench_equipment");

  if(isDefined(s_scene)) {
    s_scene scene::play([player, cin_knife], "shot_010", "sat_cin_zm_vig_bleed");
  }

  cin_knife delete();
}

function function_fd2e82cacd542262() {
  level.var_f67224250c557c3f = [];
  level.var_deadcacf8f58a5d2 = 0;
  var_ea6673a4edd68c40 = utility::getStructArray("zone_launchpad_maintenance", "target");
  var_ab670c933b000adf = var_ea6673a4edd68c40[0];
  var_8675bf91e4be6fa = arrayremove(var_ea6673a4edd68c40, var_ab670c933b000adf);

  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    round_number = zm_round_logic::function_c00961f92fc28240() + 2;
    var_215e83170a169367 = ["zombie_base", "zombie_shade", "zombie_base_armored_light"];
  } else {
    round_number = zm_round_logic::function_c00961f92fc28240();
    var_215e83170a169367 = ["zombie_base", "zombie_base_armored_light"];
  }

  level callback::add("on_zombie_ai_killed", &function_b4bc057083e4433b, level.var_2b5fa68e6a533218.var_6447e86964d14cdb.origin);
  level callback::add(#"player_laststand", &function_6a1fb6fde259e9e6);
  spawn_count = function_7a94fcec2a51c86e();
  i = 0;

  while(i < spawn_count) {
    if(!level utility::flag("serum_t_finished") && !level utility::flag("lt_failed")) {
      if(zm_utility::function_cf67225ad7a03071() >= 40) {
        wait 1;
        continue;
      }

      zombie_type = utility::array_random(var_215e83170a169367);

      if(zombie_type == "zombie_base" || zombie_type == "zombie_base_armored_light") {
        spawn_pos = utility::array_random(var_8675bf91e4be6fa);
        zombie = agent_manager::spawn_agent(zombie_type, spawn_pos.origin, spawn_pos.angles, "team_two_hundred");
      } else if(zombie_type == "zombie_shade") {
        spawn_pos = var_ab670c933b000adf;
        zombie = agent_manager::spawn_agent(zombie_type, spawn_pos.origin, spawn_pos.angles, "team_two_hundred");
      }

      if(isDefined(zombie)) {
        zombie.kiastring = #"zombie_kia_mission_kill";
        zombie.no_powerups = 1;
        zombie zombie_utils::function_b9f07a39b299f9d6(round_number);
        zombie.ignore_enemy_count = 1;
        zombie.var_a13bed1ac47e1b2c = 1;
        zombie.var_33d9fb83f023e633 = 1;
        zombie.var_7ee152b43c7188e1 = 1;
        zombie.var_547fd914ae7c05f4 = 1;
        zombie.b_ignore_cleanup = 1;
        level.var_f67224250c557c3f[level.var_f67224250c557c3f.size] = zombie;

        if(isDefined(spawn_pos.script_animation)) {
          zombie thread zone_spawner::function_ce10e453e7f7bb8e(spawn_pos);
        }

        if(isDefined(zombie) && (zombie_type == "zombie_base" || zombie_type == "zombie_base_armored_light")) {
          zombie utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
        } else if(isDefined(zombie) && zombie_type == "zombie_shade") {
          zombie setscriptablepartstate("eyes", "base_purple_eyes");
        }

        i++;
      }
    } else {
      break;
    }

    wait 1;
  }
}

function function_acbb4445441c06bc(player) {
  if(isDefined(player)) {
    player.health = 75;
    player.var_73e0820eff1cf356 = 1;
    player val::set("serum_health", "health_regen", 0);
    player utility::ent_flag_set("disable_player_heal_items");
    player callback::add(#"hash_11343ded26b4d165", &function_dde1f777defff9c);
  }
}

function private function_dde1f777defff9c(params) {
  if(params.var_82ee80dfabd57175 == level.var_b3bbee3f7fb27588) {
    return;
  }

  self dodamage(params.var_f707281bd40d9a81, self.origin, self, self, "MOD_UNKNOWN", level.weaponnone, "none");
}

function function_6a1fb6fde259e9e6(params) {
  if(isDefined(self.var_73e0820eff1cf356)) {
    if(self.var_73e0820eff1cf356 == 1) {
      level thread function_5375f9c9a8ebc30f();
      utility::ent_flag_clear("disable_player_heal_items");
      val::reset("serum_health", "health_regen");
      self.var_73e0820eff1cf356 = 0;
      callback::remove(#"hash_11343ded26b4d165", &function_dde1f777defff9c);
      level callback::remove("on_zombie_ai_killed", &function_b4bc057083e4433b, level.var_2b5fa68e6a533218.var_6447e86964d14cdb.origin);
      level callback::remove(#"player_laststand", &function_6a1fb6fde259e9e6);
    }
  }
}

function function_b4bc057083e4433b(params, struct) {
  if(isPlayer(params.eattacker) || isPlayer(params.eattacker.owner)) {
    if(self.var_547fd914ae7c05f4 && !level utility::flag("serum_t_finished")) {
      if(self && self tagexists("j_spineupper")) {
        playFXOnTag(level._effect[#"hash_b8932e3c4250d7a"], self, "j_spineupper");
      }

      level.var_deadcacf8f58a5d2++;
      level thread function_51f12524c830dd09();
      level thread function_ae24da73387b8f98(self getcentroid(), struct);
      level thread function_d0fa5bcc52354141();
    }
  }
}

function function_ae24da73387b8f98(v_start, v_end) {
  var_e91f73c41c7d1c26 = utility::spawn_model("tag_origin", v_start);
  var_ea4390d6e94b544 = utility::spawn_model("tag_origin", v_end);
  playFXOnTag(level._effect[#"hash_4f67e5238ad506d1"], var_e91f73c41c7d1c26, "tag_origin");
  playsoundatpos(var_e91f73c41c7d1c26.origin, #"evt_mq_stp1_soul_spawn");
  var_e91f73c41c7d1c26 playLoopSound(#"evt_mq_stp1_soul_lp");
  n_time = distance2d(v_start, v_end) / 200;
  var_e91f73c41c7d1c26 utility::function_8001268940441423(v_start, v_end, v_start + (0, 0, 48), n_time, 0, 1);
  wait n_time;
  playFXOnTag(level._effect[#"hash_670794fda5257d71"], var_ea4390d6e94b544, "tag_origin");
  playsoundatpos(var_ea4390d6e94b544.origin, #"evt_mq_stp1_soul_imp");
  var_e91f73c41c7d1c26 delete();
  var_ea4390d6e94b544 delete();
}

function function_5375f9c9a8ebc30f() {
  level val::reset("serum_trial", "task_logic_activate");
  level.var_deadcacf8f58a5d2 = 0;
  deactivateworldevent("we_lgt_yuri_lab", 1);
  level musicbank_utility::function_4f253fd35ec68cbc(level.players, #"hash_cca7446f54ae8cb2");
  level utility::flag_set("lt_failed");
  level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_85406ac6c81c5f3c", 4);
  level utility::flag_clear("progressing_mq_special_event");
  level utility::flag_clear("mq_waiting_to_commence");
  wait 1;

  foreach(zombie in level.var_f67224250c557c3f) {
    if(isalive(zombie)) {
      if(zombie.magic_bullet_shield || zombie.damageshield) {
        zombie utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
      }

      zombie kill();
    }

    waitframe();
  }

  foreach(door in level.var_89ec504cabff47d3) {
    door.fx setscriptablepartstate("vfx", "off");
  }

  level.var_2b5fa68e6a533218 utility::ent_flag_clear("player_give_blood");
  level.var_9288b7dada2eea8f setscriptablepartstate("trial_fog", "low_end_fast");
  level thread function_51f12524c830dd09();
  zm_round_spawning::function_b1aacaee86092345(0, "main_quest_pause_spawning");
  wait 1;
  level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("chem_react", "trial_failure");
  level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("chem_beaker", "red");
  level.var_2b5fa68e6a533218.var_2f5fbc9f524084d1 = getEnt("lt_c", #targetname);
  level.var_2b5fa68e6a533218.var_2f5fbc9f524084d1 connectpaths();
  level.var_2b5fa68e6a533218.var_2f5fbc9f524084d1 notsolid();

  if(!level callback::exists("on_round_end", &function_f5697c72ddc52e99)) {
    level callback::add("on_round_end", &function_f5697c72ddc52e99);
  }

  foreach(player in level.players) {
    player val::reset("LT_EVENT", "round_spawning_ignore_player");
    player val::reset("mq_trial_active", "killstreaks");
  }

  level zone_spawner::function_8a020f24a3b73c79(level.var_c217b43063d59c10.zone_name);
  level zm_quest::function_765655c7699f9fb7();
  namespace_91592ddbb252e85a::function_bcfc2c555363a3b5();
}

function function_f5697c72ddc52e99(params) {
  level utility::flag_clear("lt_failed");
  level callback::remove("on_round_end", &function_f5697c72ddc52e99);

  if(level.var_c217b43063d59c10) {
    level.var_c217b43063d59c10 = zone_manager::function_90e5c3e2272b0130(getclosestpointonnavmesh(level.var_2b5fa68e6a533218.var_6447e86964d14cdb.origin));
  }

  level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_85406ac6c81c5f3c", 3);
  zm_quest::function_fe2a9a31ab8fbcab(["zone_launchpad_maintenance"]);
  namespace_91592ddbb252e85a::function_2a49f9fa9277a208(["zone_launchpad_maintenance"]);

  if(!level.var_2b5fa68e6a533218.var_767305fbc94bf06b) {
    level.var_2b5fa68e6a533218.var_767305fbc94bf06b = spawnscriptable(%"zm_sat_firefly_bench_ingredients", level.var_2b5fa68e6a533218.var_6447e86964d14cdb.origin + (-5, -5, 2), level.var_2b5fa68e6a533218.var_6447e86964d14cdb.angles);
  }

  level.var_2b5fa68e6a533218.var_767305fbc94bf06b setscriptablepartstate("interact_final", "on_visible_final");

  if(!level.var_2b5fa68e6a533218.var_767305fbc94bf06b.interaction) {
    level.var_2b5fa68e6a533218.var_767305fbc94bf06b.interaction = interaction::function_2558ae94964fd952(level.var_2b5fa68e6a533218.var_767305fbc94bf06b, &function_ca2b79814424b698, undefined, undefined, &function_fded4221e8164248);
  }

  level thread function_51f12524c830dd09();
}

function function_d0fa5bcc52354141() {
  if(level.var_deadcacf8f58a5d2 >= function_b98c2845fd69209e()) {
    level val::reset("serum_trial", "task_logic_activate");
    level notify(#"hash_528661faec0131a");
    level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_85406ac6c81c5f3c", 3);
    level.var_9288b7dada2eea8f setscriptablepartstate("vfx", "on");
    level musicbank_utility::function_4f253fd35ec68cbc(level.players, #"hash_cca7446f54ae8cb2");
    level utility::flag_set("serum_t_finished");
    level thread function_32c809be8844353c();

    foreach(zombie in level.var_f67224250c557c3f) {
      if(isalive(zombie)) {
        if(zombie.magic_bullet_shield || zombie.damageshield) {
          zombie utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
        }

        zombie kill();
      }

      waitframe();
    }

    level thread function_975f6bb7d2fc4443();
    var_709ba58ea300af4a = utility::getStruct("s_psma");
    var_709ba58ea300af4a.powerup = powerups::powerup_drop("full_ammo", var_709ba58ea300af4a.origin, 60, undefined, "quest");
    wait 3;

    foreach(player in level.players) {
      pbgpostfxbundlestart(player, %"sat_zm_firefly_distortion_hallucination");
      player playlocalsound(#"hash_92ef19c79583b10d");
      curweapon = player getcurrentweapon();
      gestureref = "t10_ges_coughing_from_gas";

      if(isDefined(curweapon) && curweapon != level.weaponnone && !player isgestureplaying(gestureref)) {
        player forceplaygestureviewmodel(gestureref, undefined, 0.15, 0, 1, 1);
      }

      player allowreload(0);
      player disableweaponswitch();
    }

    wait 8;

    foreach(player in level.players) {
      pbgpostfxbundleend(player, %"sat_zm_firefly_distortion_hallucination");
      player allowreload(1);
      player enableweaponswitch();
      player val::reset("mq_trial_active", "killstreaks");
    }

    if(level.var_9288b7dada2eea8f) {
      level.var_9288b7dada2eea8f setscriptablepartstate("vfx", "disappear");
      level.var_9288b7dada2eea8f setscriptablepartstate("trial_fog", "low_end");
    }

    level callback::remove("on_zombie_ai_killed", &function_b4bc057083e4433b, level.var_2b5fa68e6a533218.var_6447e86964d14cdb.origin);
    level callback::remove(#"player_laststand", &function_6a1fb6fde259e9e6);
    deactivateworldevent("we_lgt_yuri_lab", 1);
    level utility::flag_set("serum_t_complete");

    foreach(door in level.var_89ec504cabff47d3) {
      door.fx setscriptablepartstate("vfx", "off");
      door.fx freescriptable();
    }

    zm_round_spawning::function_b1aacaee86092345(0, "main_quest_pause_spawning");
    wait 1;

    if(level.var_2b5fa68e6a533218.chem_beaker) {
      level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("chem_react", "serum_complete");
    }

    if(isDefined(level.var_2b5fa68e6a533218.var_2f5fbc9f524084d1)) {
      level.var_2b5fa68e6a533218.var_2f5fbc9f524084d1 = getEnt("lt_c", #targetname);
      level.var_2b5fa68e6a533218.var_2f5fbc9f524084d1 connectpaths();
      level.var_2b5fa68e6a533218.var_2f5fbc9f524084d1 notsolid();
    }

    if(level.var_c217b43063d59c10.zone_name) {
      level zone_spawner::function_8a020f24a3b73c79(level.var_c217b43063d59c10.zone_name);
    }

    level zm_quest::function_765655c7699f9fb7();
    namespace_91592ddbb252e85a::function_bcfc2c555363a3b5();
    level thread function_51f12524c830dd09();
    overlord::playevent(#"hash_fe767250e6b0c102", level.players, 5);
    wait 5;

    if(level.var_2b5fa68e6a533218.chem_beaker) {
      level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("chem_react", "off");
    }

    level utility::flag_clear("progressing_mq_special_event");
    level utility::flag_clear("mq_waiting_to_commence");
    wait 3;
    level thread function_51f12524c830dd09();

    foreach(player in level.players) {
      var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(#"hash_d81d74c738643cdf");

      if(var_db75d3de862ce072) {
        return;
      }
    }

    foreach(player in level.players) {
      var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(#"hash_d81d74c738643cdf", #"hash_5212ed7ec42f115a");

      if(var_db75d3de862ce072) {
        return;
      }
    }

    return;
  }

  return;
}

function function_32c809be8844353c() {
  foreach(player in level.players) {
    if(isDefined(player.var_73e0820eff1cf356)) {
      if(player.var_73e0820eff1cf356 == 1) {
        player.health = player.maxhealth;
        player utility::ent_flag_clear("disable_player_heal_items");
        player callback::remove(#"hash_11343ded26b4d165", &function_dde1f777defff9c);
        player val::reset("serum_health", "health_regen");
        player.var_73e0820eff1cf356 = 0;
      }
    } else {
      continue;
    }

    player val::reset("LT_EVENT", "round_spawning_ignore_player");
  }
}

function private function_8729cd74aece80ce(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("serum_t_complete");

    if(isDefined(level.var_2b5fa68e6a533218.chem_beaker)) {
      level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("chem_react", "off");
      level.var_2b5fa68e6a533218.chem_beaker setscriptablepartstate("chem_beaker", "purple");
    }

    level thread function_975f6bb7d2fc4443();
    return;
  }

  level utility::flag_wait("serum_t_complete");
}

function private function_1f4dc49f3eab262d(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    level function_a579706bcb3222d8("zmloot_quest_firefly_k_1");
  }
}

function private function_d13abee79adac4cc(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    function_261233f59a2ac264("zmloot_quest_firefly_k_1", b_skipped);
  }
}

function private function_3209fcf4f31c5af8(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    level function_a579706bcb3222d8("zmloot_quest_firefly_k_2");
  }
}

function private function_6a6f60c6ec15b281(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    function_261233f59a2ac264("zmloot_quest_firefly_k_2", b_skipped);
  }
}

function private function_f198d05300e33fdb(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    level function_a579706bcb3222d8("zmloot_quest_firefly_k_3");
  }
}

function private function_bc14ca2f37907a9e(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    function_261233f59a2ac264("zmloot_quest_firefly_k_3", b_skipped);
  }
}

function private function_c8bd0c6defb6468c(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    level thread function_51f12524c830dd09();
  }
}

function private function_7701206bc1c2001d(b_skipped, var_97787b06ac7d7c0f) {
  if(var_97787b06ac7d7c0f) {
    if(zm_quest::function_73720cdf21c3cfd7(level.var_7a9189a1c01f00be.key, #"hash_c03ed964990dd2bc")) {
      level thread function_9523bdb86ead5360();
    }
  }

  level thread zm_quest::function_ad7936cf139a7fd7(15);
}

function private function_9523bdb86ead5360() {
  level endon(#"game_ended");
  level utility::flag_wait("MQ_STEP_10_COMPLETE");

  if(level.var_2b5fa68e6a533218.var_d5a2309951a61519) {
    level thread common_item::function_869d7676e359a627(level.var_2b5fa68e6a533218.var_d5a2309951a61519);
  }
}

function private function_975f6bb7d2fc4443() {
  level endon(#"game_ended");
  level utility::flag_wait("zm_sat_firefly_script_mq_create_script_completed");
  level function_ae8648a02e488754();
  level function_74a5f4f7efc4e675();
  level function_5e73d78699f5ca06();
  level function_a0f80f5f77902345();
  level function_f901e1d9d88d74c3();
  level function_4f2b66733229d156();
  level function_5656b81fbea84944();
  var_7ea2925f82ff9e87 = utility::getStruct("firefly_audiolog_3");
  var_881839e21951901 = intel::function_b5b0f2028390608c(undefined, undefined, var_7ea2925f82ff9e87.origin, var_7ea2925f82ff9e87.angles, "zmintel_sat_firefly_audiolog_3", undefined);
  var_7ea28f5f82ff97ee = utility::getStruct("firefly_audiolog_4");
  var_881809e21951268 = intel::function_b5b0f2028390608c(undefined, undefined, var_7ea28f5f82ff97ee.origin, var_7ea28f5f82ff97ee.angles, "zmintel_sat_firefly_audiolog_4", undefined);
}

function private function_5e73d78699f5ca06() {
  var_b33276abcdcc75a8 = utility::getStruct("s_c_t", "targetname");
  level.var_2b5fa68e6a533218.var_d7c58e385057a5ca = spawnscriptable(%"zm_sat_firefly_mq_b_clock", var_b33276abcdcc75a8.origin, var_b33276abcdcc75a8.angles);
  var_8ac32171a96c087 = level zm_sat_firefly::function_24006873400b7a8() ? "clock_minimap" : "clock";
  level.var_2b5fa68e6a533218.var_d7c58e385057a5ca setscriptablepartstate("bc_model", var_8ac32171a96c087);
  var_9f6a015b37148a15 = utility::getStruct("bc_mh_f");
  var_4885313ff4d0696 = utility::getStruct("bc_hh_f");
  var_4fd34ed7ab066671 = utility::getStruct("bc_mh_r");
  var_f5b16ff0b34cbeca = utility::getStruct("bc_hh_r");
  var_9712b6330d54e27f = utility::getStruct("bc_mh_l");
  var_eccd64c888f25214 = utility::getStruct("bc_hh_l");
  var_1de417b17922fe1 = utility::getStruct("bc_mh_b");
  var_7a69cb8575553fa = utility::getStruct("bc_hh_b");
  level.var_2b5fa68e6a533218.var_75876c9ff261103b = utility::spawn_model("sat_zm_clock_tower_minute_hand", var_9f6a015b37148a15.origin, var_9f6a015b37148a15.angles);
  level.var_2b5fa68e6a533218.var_2cfa8d9fbd311b7c = utility::spawn_model("sat_zm_clock_tower_hour_hand", var_4885313ff4d0696.origin, var_4885313ff4d0696.angles);
  level.var_2b5fa68e6a533218.var_7587609ff260f5d7 = utility::spawn_model("sat_zm_clock_tower_minute_hand", var_4fd34ed7ab066671.origin, var_4fd34ed7ab066671.angles);
  level.var_2b5fa68e6a533218.var_2cfa799fbd30ef80 = utility::spawn_model("sat_zm_clock_tower_hour_hand", var_f5b16ff0b34cbeca.origin, var_f5b16ff0b34cbeca.angles);
  level.var_2b5fa68e6a533218.var_7587669ff2610309 = utility::spawn_model("sat_zm_clock_tower_minute_hand", var_9712b6330d54e27f.origin, var_9712b6330d54e27f.angles);
  level.var_2b5fa68e6a533218.var_2cfa979fbd31317a = utility::spawn_model("sat_zm_clock_tower_hour_hand", var_eccd64c888f25214.origin, var_eccd64c888f25214.angles);
  level.var_2b5fa68e6a533218.var_7587709ff2611907 = utility::spawn_model("sat_zm_clock_tower_minute_hand", var_1de417b17922fe1.origin, var_1de417b17922fe1.angles);
  level.var_2b5fa68e6a533218.var_2cfa899fbd3112b0 = utility::spawn_model("sat_zm_clock_tower_hour_hand", var_7a69cb8575553fa.origin, var_7a69cb8575553fa.angles);

  foreach(player in level.players) {
    player playlocalsound("amb_mq_clocktower_spawn_2d");
  }

  level thread function_4294d38c433ce8c8();
  level thread function_3e15fa2daf5f4b29();
  level thread function_937dbd1392300a7e();
  level thread function_ec8d5a7ebbfc9a0c();
}

function private function_4294d38c433ce8c8() {
  level.var_2b5fa68e6a533218.var_75876c9ff261103b endon(#"death");

  while(!level utility::flag("front_clock_paused") && level.var_2b5fa68e6a533218.var_75876c9ff261103b) {
    level.var_2b5fa68e6a533218.var_75876c9ff261103b rotateby((0, 0, -25), 0.5);
    level.var_2b5fa68e6a533218.var_2cfa8d9fbd311b7c rotateby((0, 0, 25), 0.5);
    waitframe();
  }
}

function private function_ec8d5a7ebbfc9a0c() {
  level.var_2b5fa68e6a533218.var_7587709ff2611907 endon(#"death");

  while(!level utility::flag("back_clock_paused") && level.var_2b5fa68e6a533218.var_7587709ff2611907) {
    level.var_2b5fa68e6a533218.var_7587709ff2611907 rotateby((0, 0, -25), 0.5);
    level.var_2b5fa68e6a533218.var_2cfa899fbd3112b0 rotateby((0, 0, 25), 0.5);
    waitframe();
  }
}

function private function_937dbd1392300a7e() {
  level.var_2b5fa68e6a533218.var_7587669ff2610309 endon(#"death");

  while(!level utility::flag("left_clock_paused") && level.var_2b5fa68e6a533218.var_7587669ff2610309) {
    level.var_2b5fa68e6a533218.var_7587669ff2610309 rotateby((0, 0, -25), 0.5);
    level.var_2b5fa68e6a533218.var_2cfa979fbd31317a rotateby((0, 0, 25), 0.5);
    waitframe();
  }
}

function private function_3e15fa2daf5f4b29() {
  level.var_2b5fa68e6a533218.var_7587609ff260f5d7 endon(#"death");

  while(!level utility::flag("right_clock_paused") && level.var_2b5fa68e6a533218.var_7587609ff260f5d7) {
    level.var_2b5fa68e6a533218.var_7587609ff260f5d7 rotateby((0, 0, -25), 0.5);
    level.var_2b5fa68e6a533218.var_2cfa799fbd30ef80 rotateby((0, 0, 25), 0.5);
    waitframe();
  }
}

function private function_ae8648a02e488754() {
  level.var_2b5fa68e6a533218.var_17cf20b23559c948 = [];
  level.var_2b5fa68e6a533218.var_c05225eadb335d26 = [];

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    function_f07f0f5b70f4ec35();
  } else {
    function_7cf201d59855050();
  }

  foreach(key in level.var_2b5fa68e6a533218.var_c05225eadb335d26) {
    key function_5ab8b11d6b3614f9();
  }

  level.var_2b5fa68e6a533218.var_7a5aedd799c9d22b = utility::spawn_script_origin();
  level.var_2b5fa68e6a533218.var_7a5aedd799c9d22b.var_a7339c2c551e2788 = 1;

  if(level.var_576445c1b2f1d271["override_jumppad_watchEnter"]) {
    level.var_2b5fa68e6a533218.var_fdd3d0c6333d2bfe = level.var_576445c1b2f1d271["override_jumppad_watchEnter"];
  }

  level.var_576445c1b2f1d271["override_jumppad_watchEnter"] = &function_307dfe07d2d4973;
  level utility::flag_set("MQ_STEP_10_INITIALIZED");
}

function private function_f07f0f5b70f4ec35() {
  var_17cf20b23559c948 = utility::getStructArray("m_ik_directed", "targetname");

  foreach(var_ba39b89925cb2697 in var_17cf20b23559c948) {
    var_72c3b01360eb16fb = int(var_ba39b89925cb2697.script_label);
    spawnoptions = function_8e56b994cfba74dc(var_ba39b89925cb2697);

    switch (var_72c3b01360eb16fb) {
      case 1:
        var_e59ad9c8fd1d38b2 = "zmloot_quest_firefly_k_1";
        break;
      case 2:
        var_e59ad9c8fd1d38b2 = "zmloot_quest_firefly_k_2";
        break;
      case 3:
        var_e59ad9c8fd1d38b2 = "zmloot_quest_firefly_k_3";
        break;
      default:
        assertmsg("<dev string:x57>");
        break;
    }

    item_bundle = function_553573b18e2f6b49(var_e59ad9c8fd1d38b2);
    level.var_2b5fa68e6a533218.var_17cf20b23559c948[var_e59ad9c8fd1d38b2] = var_ba39b89925cb2697;
    level.var_2b5fa68e6a533218.var_c05225eadb335d26[var_e59ad9c8fd1d38b2] = common_item::function_61c2c0251e742ffd(getscriptbundle(item_bundle), 1, spawnoptions);
  }
}

function private function_7cf201d59855050() {
  var_17cf20b23559c948 = utility::getStructArray("m_ik", "targetname");
  var_17cf20b23559c948 = arrayrandomize(var_17cf20b23559c948);
  var_16ebac066b121953 = zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_f04f47ded313ef48");

  if(zm_save::function_1dda3554974a999e() && var_16ebac066b121953) {
    foreach(var_ba39b89925cb2697 in var_17cf20b23559c948) {
      if(var_16ebac066b121953 == int(var_ba39b89925cb2697.script_noteworthy)) {
        var_e59ad9c8fd1d38b2 = "zmloot_quest_firefly_k_1";
      } else if(zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_f6df26d4ade782e1") == int(var_ba39b89925cb2697.script_noteworthy)) {
        var_e59ad9c8fd1d38b2 = "zmloot_quest_firefly_k_2";
      } else if(zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_a856caabc3628286") == int(var_ba39b89925cb2697.script_noteworthy)) {
        var_e59ad9c8fd1d38b2 = "zmloot_quest_firefly_k_3";
      } else {
        var_e59ad9c8fd1d38b2 = undefined;
      }

      if(isDefined(var_e59ad9c8fd1d38b2)) {
        item_bundle = function_553573b18e2f6b49(var_e59ad9c8fd1d38b2);
        spawnoptions = function_8e56b994cfba74dc(var_ba39b89925cb2697);
        level.var_2b5fa68e6a533218.var_17cf20b23559c948[var_e59ad9c8fd1d38b2] = var_ba39b89925cb2697;
        level.var_2b5fa68e6a533218.var_c05225eadb335d26[var_e59ad9c8fd1d38b2] = common_item::function_61c2c0251e742ffd(getscriptbundle(item_bundle), 1, spawnoptions);
      }
    }

    return;
  }

  for(i = 1; i <= 3; i++) {
    var_72c3b01360eb16fb = i;

    foreach(var_ba39b89925cb2697 in var_17cf20b23559c948) {
      if(var_72c3b01360eb16fb != int(var_ba39b89925cb2697.script_label)) {
        continue;
      }

      spawnoptions = function_8e56b994cfba74dc(var_ba39b89925cb2697);

      switch (var_72c3b01360eb16fb) {
        case 1:
          var_e59ad9c8fd1d38b2 = "zmloot_quest_firefly_k_1";
          level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_f04f47ded313ef48", int(var_ba39b89925cb2697.script_noteworthy));
          break;
        case 2:
          var_e59ad9c8fd1d38b2 = "zmloot_quest_firefly_k_2";
          level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_f6df26d4ade782e1", int(var_ba39b89925cb2697.script_noteworthy));
          break;
        case 3:
          var_e59ad9c8fd1d38b2 = "zmloot_quest_firefly_k_3";
          level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_a856caabc3628286", int(var_ba39b89925cb2697.script_noteworthy));
          break;
        default:
          assertmsg("<dev string:x57>");
          break;
      }

      item_bundle = function_553573b18e2f6b49(var_e59ad9c8fd1d38b2);
      level.var_2b5fa68e6a533218.var_17cf20b23559c948[var_e59ad9c8fd1d38b2] = var_ba39b89925cb2697;
      level.var_2b5fa68e6a533218.var_c05225eadb335d26[var_e59ad9c8fd1d38b2] = common_item::function_61c2c0251e742ffd(getscriptbundle(item_bundle), 1, spawnoptions);
      break;
    }
  }
}

function private function_307dfe07d2d4973(var_9f3cac99ec5eeae9, player) {
  if(!isalive(player) || !isPlayer(player)) {
    return;
  }

  if(player.var_57e070f1c0cc4a5f) {
    player function_cecc199610ab0976();
    player function_5d8a4281ec235ebe("zmloot_quest_firefly_k_1");
  }

  if(player.var_57e071f1c0cc4c92) {
    player function_8b0bb4dc5fa5b999();
    player function_5d8a4281ec235ebe("zmloot_quest_firefly_k_2");
  }

  if(player.var_57e072f1c0cc4ec5) {
    player function_debeb29cf24f75d4();
    player function_5d8a4281ec235ebe("zmloot_quest_firefly_k_3");
  }
}

function private function_a579706bcb3222d8(var_e59ad9c8fd1d38b2) {
  level endon(#"game_ended");
  level utility::flag_wait("MQ_STEP_10_INITIALIZED");

  if(level.var_2b5fa68e6a533218.var_17cf20b23559c948[var_e59ad9c8fd1d38b2]) {
    level.var_2b5fa68e6a533218.var_17cf20b23559c948[var_e59ad9c8fd1d38b2] utility::ent_flag_wait("MQ_STEP_10_SUBPART_COMPLETE");
  }
}

function private function_f1ac3844a976a89a(var_e59ad9c8fd1d38b2) {
  switch (var_e59ad9c8fd1d38b2) {
    case #"hash_9cdbafae6cb53df3":
      var_96b9ad8d374e9468 = 1;
      break;
    case #"hash_9cdbb0ae6cb53f86":
      var_96b9ad8d374e9468 = 2;
      break;
    case #"hash_9cdbb1ae6cb54119":
      var_96b9ad8d374e9468 = 3;
      break;
  }

  foreach(player in level.players) {
    switch (var_96b9ad8d374e9468) {
      case 1:
        if(player.var_57e070f1c0cc4a5f) {
          return true;
        }

        break;
      case 2:
        if(player.var_57e071f1c0cc4c92) {
          return true;
        }

        break;
      case 3:
        if(player.var_57e072f1c0cc4ec5) {
          return true;
        }

        break;
    }
  }

  return false;
}

function private function_5ab8b11d6b3614f9() {
  key = self;
  key setscriptablepartstate(key.type, "unusable");
  level.var_76c45cae2094c966[level.var_76c45cae2094c966.size] = key;
  key.ground_offset = (0, 0, 2);
  key thread function_f9efe139e20ee1f8();
}

function private function_261233f59a2ac264(var_e59ad9c8fd1d38b2, b_skipped) {
  level endon(#"game_ended");

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    if(!level utility::flag("found_entity_box")) {
      level utility::flag_set("found_entity_box");
    }

    if(!level utility::flag("observed_serum_changes_in_ashwood")) {
      level utility::flag_set("observed_serum_changes_in_ashwood");
    }
  }

  level utility::flag_wait("MQ_STEP_10_INITIALIZED");
  level.var_2b5fa68e6a533218.var_17cf20b23559c948[var_e59ad9c8fd1d38b2] utility::ent_flag_set("MQ_STEP_10_SUBPART_COMPLETE");

  if(isDefined(level.var_2b5fa68e6a533218.var_c05225eadb335d26[var_e59ad9c8fd1d38b2])) {
    level common_item::function_869d7676e359a627(level.var_2b5fa68e6a533218.var_c05225eadb335d26[var_e59ad9c8fd1d38b2]);
  }

  level.var_2b5fa68e6a533218.var_9e243431b011e057.var_f120c09693df732c[var_e59ad9c8fd1d38b2] utility::function_32b24db3127bff40("material", "off");
  level.var_2b5fa68e6a533218.var_9e243431b011e057.var_f120c09693df732c[var_e59ad9c8fd1d38b2] utility::function_32b24db3127bff40("model", "broken");
  function_193bc4cab35c87b9(b_skipped);
}

function private function_f9efe139e20ee1f8() {
  level endon(#"game_ended");
  self endon(#"death");
  level.var_2b5fa68e6a533218.var_17cf20b23559c948[self.type] endon(#"MQ_STEP_10_SUBPART_COMPLETE");
  utility::ent_flag_wait("fireflyww_is_retrieved");

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    if(!level utility::flag("found_entity_box")) {
      level utility::flag_set("found_entity_box");
    }

    if(!level utility::flag("observed_serum_changes_in_ashwood")) {
      level utility::flag_set("observed_serum_changes_in_ashwood");
    }
  }

  level thread function_51f12524c830dd09();

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    thread function_4d310fbc480aeb87(self.type);
  }

  self setscriptablepartstate(self.type, "visible");
  self.angles = (0, 0, self.angles[2]);
  wait 60;
  self notify(#"hash_3c618e3bf9af25ed");
  level thread function_14a3a9705dd671cb(self.type);
}

function private function_4d310fbc480aeb87(type) {
  self notify(#"hash_31b38dce8fd887fa");
  self endon(#"hash_31b38dce8fd887fa");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_3c618e3bf9af25ed");
  level.var_2b5fa68e6a533218.var_17cf20b23559c948[type] endon(#"MQ_STEP_10_SUBPART_COMPLETE");
  utility::function_adae3a467e19ce3("fireflyww_is_retrieved");

  while(true) {
    utility::ent_flag_wait("fireflyww_is_retrieved");
    level thread function_51f12524c830dd09();
    wait 0.75;
  }
}

function private function_14a3a9705dd671cb(var_e59ad9c8fd1d38b2) {
  var_1e4139ca72a33905 = level.var_2b5fa68e6a533218.var_17cf20b23559c948[var_e59ad9c8fd1d38b2];
  key = function_59e087ed91183be9(var_1e4139ca72a33905, var_e59ad9c8fd1d38b2);
  key function_5ab8b11d6b3614f9();
  level thread function_51f12524c830dd09();
}

function private function_59e087ed91183be9(s_spawn, var_e59ad9c8fd1d38b2) {
  if(isDefined(level.var_2b5fa68e6a533218.var_c05225eadb335d26[var_e59ad9c8fd1d38b2])) {
    level thread common_item::function_869d7676e359a627(level.var_2b5fa68e6a533218.var_c05225eadb335d26[var_e59ad9c8fd1d38b2]);
  }

  level.var_2b5fa68e6a533218.var_c05225eadb335d26[var_e59ad9c8fd1d38b2] = undefined;
  spawnoptions = function_8e56b994cfba74dc(s_spawn);
  item_bundle = function_553573b18e2f6b49(var_e59ad9c8fd1d38b2);
  key = common_item::function_61c2c0251e742ffd(getscriptbundle(item_bundle), 1, spawnoptions);
  level.var_2b5fa68e6a533218.var_c05225eadb335d26[key.type] = key;
  return key;
}

function private function_553573b18e2f6b49(var_e59ad9c8fd1d38b2) {
  item_bundle = undefined;

  switch (var_e59ad9c8fd1d38b2) {
    case #"hash_9cdbafae6cb53df3":
      item_bundle = % "hash_6179ed4f60060afc";
      break;
    case #"hash_9cdbb0ae6cb53f86":
      item_bundle = % "hash_6179f04f60061015";
      break;
    case #"hash_9cdbb1ae6cb54119":
      item_bundle = % "hash_6179ef4f60060e62";
      break;
    default:
      break;
  }

  return item_bundle;
}

function private function_5d8a4281ec235ebe(var_e59ad9c8fd1d38b2) {
  level.var_2b5fa68e6a533218.var_c05225eadb335d26[var_e59ad9c8fd1d38b2] = undefined;

  if(isalive(self)) {
    spawnoptions = common_item::function_b5f9898fe07a29f9(self);
    spawnoptions.var_fd47e835523b473f = 1;
    spawnoptions.var_9161cf0784b6951d = undefined;
    spawnoptions.critical = 1;
    item_bundle = function_553573b18e2f6b49(var_e59ad9c8fd1d38b2);
    key = common_item::function_61c2c0251e742ffd(getscriptbundle(item_bundle), 1, spawnoptions);
    level.var_2b5fa68e6a533218.var_c05225eadb335d26[key.type] = key;
    key thread function_f965214455f44bc5();
  } else if(self.last_valid_position) {
    s_spawn = spawnStruct();
    s_spawn.origin = utility::drop_to_ground(self.last_valid_position, 2);
    key = function_59e087ed91183be9(s_spawn, var_e59ad9c8fd1d38b2);
    key thread function_f965214455f44bc5();
  } else {
    level thread function_14a3a9705dd671cb(var_e59ad9c8fd1d38b2);
  }

  level thread function_51f12524c830dd09();

  if(level zm_quest::function_b0a5181ebe7bb905() && key) {
    key thread function_4d310fbc480aeb87(var_e59ad9c8fd1d38b2);
  }
}

function private function_f965214455f44bc5() {
  level endon(#"game_ended");
  self endon(#"death");
  level.var_2b5fa68e6a533218.var_17cf20b23559c948[self.type] endon(#"MQ_STEP_10_SUBPART_COMPLETE");
  wait 60;
  level thread function_14a3a9705dd671cb(self.type);
}

function private function_68498104ae35531c(player) {
  if(player.var_57e070f1c0cc4a5f) {
    return;
  }

  level endon(#"game_ended");
  assert(level.var_2b5fa68e6a533218.var_17cf20b23559c948.size > 0, "<dev string:x7c>");
  level.var_2b5fa68e6a533218.var_17cf20b23559c948["zmloot_quest_firefly_k_1"] endon(#"MQ_STEP_10_SUBPART_COMPLETE");
  player function_b03d757fa8187f83();
  level thread function_51f12524c830dd09();
  player utility::waittill_any("last_stand_enter", "death_or_disconnect");

  if(isalive(player)) {
    player function_cecc199610ab0976();
  }

  player function_5d8a4281ec235ebe("zmloot_quest_firefly_k_1");
}

function private function_b03d757fa8187f83() {
  self.var_57e070f1c0cc4a5f = 1;
  zm_quest::function_b57dfe9625966b0b(#"misc", 0, #"key_1", 1, undefined, self);
  zm_quest::function_55fa563df88a2834(#"misc", #"key_1", 1, self);
  n_damage = (self.maxhealth * 0.25 - self.health) * -1;

  if(n_damage > 0) {
    self dodamage(n_damage, self.origin, self, self, "MOD_UNKNOWN", level.weaponnone, "none", undefined, 65536);
  }

  callback::add(#"hash_11343ded26b4d165", &function_2c611904bcff4e9c);
  self setscriptablepartstate("key_effect_fx_1", "key_fx_on", 0);
  val::set("mq_key_1", "killstreaks", 0);
  val::set("mq_key_1", "health_regen", 0);
  val::set("mq_key_1", "weapon_pickup", 0);
  val::set("mq_key_1", "disallow_weapon_wallbuy", 1);
  val::set("mq_key_1", "disallow_magicbox", 1);
  thread function_5fcabfa7d8149c5d();
  thread zm_vo::function_8c1a12974bd11f01(#"key_health", #"hash_5212ed7ec42f115a");
}

function private function_cecc199610ab0976() {
  self.var_57e070f1c0cc4a5f = 0;
  zm_quest::function_b57dfe9625966b0b(#"misc", 0, #"key_1", 0, undefined, self);
  self setscriptablepartstate("key_effect_fx_1", "key_fx_off", 0);
  val::reset_all("mq_key_1");
  callback::remove(#"hash_11343ded26b4d165", &function_2c611904bcff4e9c);
  self notify(#"hash_e9f8276fdda0c2cb");
}

function private function_2c611904bcff4e9c(params) {
  if(params.var_82ee80dfabd57175 == level.var_b3bbee3f7fb27588 && self.var_57e070f1c0cc4a5f) {
    self.var_a04128eb351415aa = self.health;
  }
}

function private function_5fcabfa7d8149c5d() {
  self endon(#"death_or_disconnect");
  self endon(#"last_stand_enter");
  self endon(#"hash_e9f8276fdda0c2cb");
  level.var_2b5fa68e6a533218.var_17cf20b23559c948["zmloot_quest_firefly_k_1"] endon(#"MQ_STEP_10_SUBPART_COMPLETE");
  self.var_4d16f08c20c053fc = self.health;

  while(true) {
    waitframe();

    if(isDefined(self.var_a04128eb351415aa)) {
      if(self.health == self.var_a04128eb351415aa) {
        continue;
      }

      if(self.health > self.var_a04128eb351415aa) {
        n_damage = self.health - self.var_a04128eb351415aa;
        self dodamage(n_damage, self.origin, level.var_2b5fa68e6a533218.var_7a5aedd799c9d22b, self, "MOD_UNKNOWN", level.weaponnone, "none", undefined, 2);
        continue;
      }

      if(self.health < self.var_a04128eb351415aa && self.health > self.maxhealth * 0.25) {
        self.var_a04128eb351415aa = self.health;
        continue;
      }

      if(self.health < self.maxhealth * 0.25) {
        self.var_a04128eb351415aa = undefined;
        self.var_4d16f08c20c053fc = self.health;
        continue;
      }

      continue;
    }

    if(self.health > self.var_4d16f08c20c053fc) {
      n_damage = self.health - self.var_4d16f08c20c053fc;
      self dodamage(n_damage, self.origin, level.var_2b5fa68e6a533218.var_7a5aedd799c9d22b, self, "MOD_UNKNOWN", level.weaponnone, "none", undefined, 2);
    }

    self.var_4d16f08c20c053fc = self.health;
  }
}

function private function_c29a993db8cb8975(player) {
  if(player.var_57e071f1c0cc4c92) {
    return;
  }

  level endon(#"game_ended");
  assert(level.var_2b5fa68e6a533218.var_17cf20b23559c948.size > 0, "<dev string:x7c>");
  player function_3737085209210d04();
  level thread function_51f12524c830dd09();
  level.var_6be95cc530ecabed = level.var_449c32a0f392eed7;
  level.var_449c32a0f392eed7 = &function_ae0c89834822bbd0;
  player thread function_2257104c19efadbd();
  player utility::waittill_any("last_stand_enter", "death_or_disconnect", "key_2_removed");
  level.var_449c32a0f392eed7 = level.var_6be95cc530ecabed;
  level.var_6be95cc530ecabed = undefined;

  if(!level.var_2b5fa68e6a533218.var_17cf20b23559c948["zmloot_quest_firefly_k_2"] utility::ent_flag("MQ_STEP_10_SUBPART_COMPLETE")) {
    if(isalive(player)) {
      player function_8b0bb4dc5fa5b999();
    }

    player function_5d8a4281ec235ebe("zmloot_quest_firefly_k_2");
  }
}

function private function_ae0c89834822bbd0() {
  if(self.var_57e071f1c0cc4c92) {
    zm_utility::function_663d59490abc834f();
  }

  return zm_laststand::function_3f7c6ebe141d8f06();
}

function private function_3737085209210d04() {
  self.var_57e071f1c0cc4c92 = 1;
  zm_quest::function_b57dfe9625966b0b(#"misc", 0, #"key_2", 1, undefined, self);
  zm_quest::function_55fa563df88a2834(#"misc", #"key_2", 1, self);
  thread zm_utility::function_d47920bb0d5fa327("firefly_mq_setkey2vals");
  thread zm_utility::function_92275a9d3969d91d(undefined, undefined, 1, 1, 1);
  supers_mp::clearsuper(1);
  self switchtoweapon(self.var_cc1262e66dbb1c79);
  val::set("mq_key_2", "supers", 0);
  val::set("mq_key_2", "killstreaks", 0);
  val::set("mq_key_2", "armor", 0);
  val::set("mq_key_2", "supers", 0);
  val::set("mq_key_2", "weapon_switch", 0);
  val::set("mq_key_2", "script_weapon_switch", 0);
  val::set("mq_key_2", "weapon_pickup", 0);
  val::set("mq_key_2", "allow_zm_perks", 0);
  val::set("mq_key_2", "disallow_weapon_wallbuy", 1);
  val::set("mq_key_2", "disallow_magicbox", 1);
  self setscriptablepartstate("key_effect_fx_2", "key_fx_on", 0);
  thread zm_vo::function_8c1a12974bd11f01(#"key_equipment", #"hash_5212ed7ec42f115a");
}

function private function_8b0bb4dc5fa5b999() {
  self.var_57e071f1c0cc4c92 = undefined;
  zm_quest::function_b57dfe9625966b0b(#"misc", 0, #"key_2", 0, undefined, self);

  if(!self.inlaststand) {
    zm_utility::function_663d59490abc834f();
  }

  val::reset_all("mq_key_2");
  self setscriptablepartstate("key_effect_fx_2", "key_fx_off", 0);
  self notify(#"key_2_removed");
}

function private function_2257104c19efadbd() {
  self endon(#"death_or_disconnect");
  self endon(#"last_stand_enter");
  self endon(#"key_2_removed");
  level.var_2b5fa68e6a533218.var_17cf20b23559c948["zmloot_quest_firefly_k_2"] endon(#"MQ_STEP_10_SUBPART_COMPLETE");

  while(true) {
    wait 30;
    var_c21bf8345b5d52fb = item_equipment::function_ba3a484954eaadec("primary");

    if(isDefined(var_c21bf8345b5d52fb)) {
      var_e134b108436a522e = getscriptbundle(var_c21bf8345b5d52fb.name);
      var_dd68d4bea6f94a06 = equipment_mp::getequipmentmaxammo(var_e134b108436a522e.ref);
      var_bbc000cb15526507 = equipment_mp::getequipmentammo(var_e134b108436a522e.ref);

      if(var_bbc000cb15526507 < var_dd68d4bea6f94a06) {
        equipment_mp::setequipmentammo(var_e134b108436a522e.ref, var_c21bf8345b5d52fb.count + 1);
      }
    }

    var_3d5a7af2abb02fab = item_equipment::function_ba3a484954eaadec("secondary");

    if(isDefined(var_3d5a7af2abb02fab)) {
      var_d7cf30c80de3ad7e = getscriptbundle(var_3d5a7af2abb02fab.name);
      var_2057b2983b4325f6 = equipment_mp::getequipmentmaxammo(var_d7cf30c80de3ad7e.ref);
      var_83c3a08c35615cb7 = equipment_mp::getequipmentammo(var_d7cf30c80de3ad7e.ref);

      if(var_83c3a08c35615cb7 < var_2057b2983b4325f6) {
        equipment_mp::setequipmentammo(var_d7cf30c80de3ad7e.ref, var_3d5a7af2abb02fab.count + 1);
      }
    }
  }
}

function private function_1dbbcfc24a1187ca(player) {
  if(player.var_57e072f1c0cc4ec5) {
    return;
  }

  level endon(#"game_ended");
  assert(level.var_2b5fa68e6a533218.var_17cf20b23559c948.size > 0, "<dev string:x7c>");
  level.var_2b5fa68e6a533218.var_17cf20b23559c948["zmloot_quest_firefly_k_3"] endon(#"MQ_STEP_10_SUBPART_COMPLETE");
  player function_53918acfe30e0409();
  level thread function_51f12524c830dd09();
  player utility::waittill_any("last_stand_enter", "death_or_disconnect");

  if(isalive(player)) {
    player function_debeb29cf24f75d4();
  }

  player function_5d8a4281ec235ebe("zmloot_quest_firefly_k_3");
}

function private function_53918acfe30e0409() {
  self.var_57e072f1c0cc4ec5 = 1;
  zm_quest::function_b57dfe9625966b0b(#"misc", 0, #"key_3", 1, undefined, self);
  zm_quest::function_55fa563df88a2834(#"misc", #"key_3", 1, self);
  val::set("mq_key_3", "move_speed_scale", 0.5);
  val::set("mq_key_3", "cap_turn_rate", [100, 100]);
  val::set("mq_key_3", "killstreaks", 0);
  thread function_510f7a2c10b40900();
  self setscriptablepartstate("key_effect_fx_3", "key_fx_on");
  thread zm_vo::function_8c1a12974bd11f01(#"key_slow", #"hash_5212ed7ec42f115a");
}

function private function_510f7a2c10b40900() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_a7990c2518e49751");

  while(true) {
    val::set("mq_key_3", "move_speed_scale", 0.5);
    waitframe();
  }
}

function private function_debeb29cf24f75d4() {
  self.var_57e072f1c0cc4ec5 = undefined;
  zm_quest::function_b57dfe9625966b0b(#"misc", 0, #"key_3", 0, undefined, self);
  val::reset_all("mq_key_3");
  self setscriptablepartstate("key_effect_fx_3", "key_fx_off");
  self notify(#"hash_a7990c2518e49751");
}

function private function_74a5f4f7efc4e675() {
  level.var_2b5fa68e6a533218.var_9e243431b011e057 = spawnscriptable("zm_sat_firefly_mq_box", level.var_209ed49971299121.origin, level.var_209ed49971299121.angles);
  var_8ac32171a96c087 = level zm_sat_firefly::function_24006873400b7a8() ? "usable_minimap" : "usable";
  level.var_2b5fa68e6a533218.var_9e243431b011e057 setscriptablepartstate("model", var_8ac32171a96c087);
  level.var_2b5fa68e6a533218.var_9e243431b011e057.interact = interaction::function_2558ae94964fd952(level.var_2b5fa68e6a533218.var_9e243431b011e057, &function_c7b79b18836624e, undefined, undefined, &function_dd772d0e085b334c);
  level.var_2b5fa68e6a533218.var_9e243431b011e057.var_f120c09693df732c = [];
  var_b792f07836d1ebc2 = utility::getStructArray("eb_c", "targetname");

  foreach(var_2f9cef76b1136e71 in var_b792f07836d1ebc2) {
    chain = spawnscriptable(%"zm_sat_firefly_mq_box_chain", var_2f9cef76b1136e71.origin, var_2f9cef76b1136e71.angles);
    chain setscriptablepartstate("model", "chain_" + var_2f9cef76b1136e71.script_noteworthy);

    switch (int(var_2f9cef76b1136e71.script_noteworthy)) {
      case 1:
        level.var_2b5fa68e6a533218.var_9e243431b011e057.var_f120c09693df732c["zmloot_quest_firefly_k_1"] = chain;
        break;
      case 2:
        level.var_2b5fa68e6a533218.var_9e243431b011e057.var_f120c09693df732c["zmloot_quest_firefly_k_2"] = chain;
        break;
      case 3:
        level.var_2b5fa68e6a533218.var_9e243431b011e057.var_f120c09693df732c["zmloot_quest_firefly_k_3"] = chain;
        break;
      default:
        break;
    }
  }

  if(isDefined(level.var_2b5fa68e6a533218.var_b98c927f4155408e)) {
    level.var_2b5fa68e6a533218.var_b98c927f4155408e disconnectPaths();
    level.var_2b5fa68e6a533218.var_b98c927f4155408e solid();
  }

  level utility::flag_set("MQ_STEP_13_INITIALIZED");

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    level thread function_cdcc7005abdac764();
  }
}

function private function_cdcc7005abdac764() {
  level endon(#"game_ended");
  level utility::flag_wait("MQ_STEP_13_INITIALIZED");

  while(true) {
    if(utility::flag("observed_serum_changes_in_ashwood")) {
      return;
    }

    foreach(player in level.players) {
      if(distance2dsquared(player.origin, level.var_2b5fa68e6a533218.var_9e243431b011e057.origin + (-100, -1300, 0)) < squared(1400)) {
        utility::delaythread(10, &function_6e299688e483faef);
        return;
      }
    }

    waitframe();
  }
}

function private function_6e299688e483faef() {
  level thread function_44485fe59fa069a1();
  level utility::flag_set("observed_serum_changes_in_ashwood");
  level thread function_51f12524c830dd09();
}

function private function_44485fe59fa069a1() {
  level endon(#"game_ended");
  level utility::flag_wait("MQ_STEP_13_INITIALIZED");

  while(true) {
    if(level utility::flag("found_entity_box")) {
      return;
    }

    if(!level.var_2b5fa68e6a533218.var_9e243431b011e057) {
      level utility::flag_set("found_entity_box");
      return;
    }

    foreach(player in level.players) {
      if(distancesquared(player.origin, level.var_2b5fa68e6a533218.var_9e243431b011e057.origin) < squared(200)) {
        level utility::flag_set("found_entity_box");
        level thread function_51f12524c830dd09(2);
        return;
      }

      waitframe();
    }

    waitframe();
  }
}

function private function_dd772d0e085b334c(interact, player) {
  if(player.interactions_disabled || !level zm_sat_firefly::function_24006873400b7a8() || !zm_quest::function_f98968f17772726c(1) || interact.b_in_use || level utility::flag("opening_mq_entity_box") || level utility::flag("MQ_STEP_10_COMPLETE")) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(player.var_57e070f1c0cc4a5f || player.var_57e071f1c0cc4c92 || player.var_57e072f1c0cc4ec5) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_firefly_post/mq_step_2_square", #type: "HINT_BUTTON"};
  }

  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_c7b79b18836624e(player) {
  level endon(#"game_ended");

  if(self.b_in_use || level utility::flag("opening_mq_entity_box")) {
    return;
  }

  self.b_in_use = 1;

  if(player.var_57e070f1c0cc4a5f) {
    var_616bd8a7a7138618 = 1;
    level.var_2b5fa68e6a533218.var_17cf20b23559c948["zmloot_quest_firefly_k_1"] utility::ent_flag_set("MQ_STEP_10_SUBPART_COMPLETE");
    player function_cecc199610ab0976();
  }

  if(player.var_57e071f1c0cc4c92) {
    var_616bdba7a7138cb1 = 1;
    level.var_2b5fa68e6a533218.var_17cf20b23559c948["zmloot_quest_firefly_k_2"] utility::ent_flag_set("MQ_STEP_10_SUBPART_COMPLETE");
    player function_8b0bb4dc5fa5b999();
  }

  if(player.var_57e072f1c0cc4ec5) {
    var_616bdaa7a7138a7e = 1;
    level.var_2b5fa68e6a533218.var_17cf20b23559c948["zmloot_quest_firefly_k_3"] utility::ent_flag_set("MQ_STEP_10_SUBPART_COMPLETE");
    player function_debeb29cf24f75d4();
  }

  if(var_616bd8a7a7138618) {
    level.var_2b5fa68e6a533218.var_9e243431b011e057.var_f120c09693df732c["zmloot_quest_firefly_k_1"] function_3d9f052ca777da35(1);
  }

  if(var_616bdba7a7138cb1) {
    level.var_2b5fa68e6a533218.var_9e243431b011e057.var_f120c09693df732c["zmloot_quest_firefly_k_2"] function_3d9f052ca777da35(2);
  }

  if(var_616bdaa7a7138a7e) {
    level.var_2b5fa68e6a533218.var_9e243431b011e057.var_f120c09693df732c["zmloot_quest_firefly_k_3"] function_3d9f052ca777da35(3);
  }

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    var_cdb3da760ac24962 = 1;

    foreach(var_ba39b89925cb2697 in level.var_2b5fa68e6a533218.var_17cf20b23559c948) {
      if(!var_ba39b89925cb2697 utility::ent_flag("MQ_STEP_10_SUBPART_COMPLETE")) {
        var_cdb3da760ac24962 = 0;
      }
    }

    if(!var_cdb3da760ac24962) {
      level thread function_51f12524c830dd09();
    }
  }

  level utility::flag_set("mq_waiting_to_commence");
  level function_193bc4cab35c87b9();
  self.b_in_use = 0;
}

function private function_3d9f052ca777da35(var_165ae418cde8058c) {
  level endon(#"game_ended");
  level utility::flag_waitopen("entity_chain_break_in_progress");
  level utility::flag_set("entity_chain_break_in_progress");
  self setscriptablepartstate("material", "off");
  self setscriptablepartstate("vfx", "chain_" + var_165ae418cde8058c);
  wait 1;
  self setscriptablepartstate("model", "broken");
  level utility::flag_clear("entity_chain_break_in_progress");
}

function private function_193bc4cab35c87b9(b_skipped) {
  if(level utility::flag("mid_igc_started")) {
    return;
  }

  if(!zm_quest::function_f98968f17772726c(1)) {
    return;
  }

  foreach(var_ba39b89925cb2697 in level.var_2b5fa68e6a533218.var_17cf20b23559c948) {
    if(!var_ba39b89925cb2697 utility::ent_flag("MQ_STEP_10_SUBPART_COMPLETE")) {
      return;
    }
  }

  level thread function_74386f8970bda9b(b_skipped);
}

function private function_74386f8970bda9b(b_skipped) {
  level endon(#"game_ended");

  if(level utility::flag("MQ_STEP_10_COMPLETE") || level utility::flag("opening_mq_entity_box")) {
    return;
  }

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    level utility::flag_set("mq_guidance_delay_update_active");
  }

  level utility::flag_set("opening_mq_entity_box");
  level utility::flag_set("mid_igc_started");
  level utility::flag_wait("MQ_STEP_13_INITIALIZED");
  wait 1;

  if(!b_skipped) {
    function_e887612c6448b280();
    level utility::flag_wait("mid_igc_completed");
  }

  foreach(player in level.players) {
    player thread utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_firefly_artifact_4");
  }

  if(!b_skipped) {
    wait 1;
  }

  if(b_skipped && level.var_2b5fa68e6a533218.var_9e243431b011e057) {
    level.var_2b5fa68e6a533218.var_9e243431b011e057 freescriptable();
  }

  spawnoptions = common_item::function_bc5ff2958b71a708(level.var_209ed49971299121.origin);
  spawnoptions.var_9161cf0784b6951d = 0;
  spawnoptions.var_fd47e835523b473f = 1;
  spawnoptions.dropradiusscale = 0;
  spawnoptions.critical = 1;
  level.var_2b5fa68e6a533218.var_d5a2309951a61519 = common_item::function_61c2c0251e742ffd(%"hash_4cd553126f3209b7", 1, spawnoptions);
  level.var_2b5fa68e6a533218.var_d5a2309951a61519.disable_dragged = 1;
  level.var_2b5fa68e6a533218.var_d5a2309951a61519.origin = level.var_209ed49971299121.origin + (0, 0, 35);
  level.var_2b5fa68e6a533218.var_d5a2309951a61519 setscriptablepartstate("zmloot_quest_firefly_pluto_mg_part", "bobbing");
  level.var_2b5fa68e6a533218.var_249df699cacaa6d3 = createnavobstaclebybounds(level.var_2b5fa68e6a533218.var_d5a2309951a61519.origin, (20, 20, 75), level.var_2b5fa68e6a533218.var_d5a2309951a61519.angles);
  level utility::flag_set("MQ_STEP_10_COMPLETE");

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    utility::delaythread(4, &utility::flag_clear, "mq_guidance_delay_update_active");
    utility::delaythread(4, &function_51f12524c830dd09);
  }

  if(level zm_sat_firefly::function_24006873400b7a8()) {
    level thread function_5b807a420708df84();
  }

  if(isDefined(level.var_2b5fa68e6a533218.var_7a5aedd799c9d22b)) {
    level.var_2b5fa68e6a533218.var_7a5aedd799c9d22b delete();
  }

  if(isDefined(level.var_2b5fa68e6a533218.var_b98c927f4155408e)) {
    level.var_2b5fa68e6a533218.var_b98c927f4155408e connectpaths();
    level.var_2b5fa68e6a533218.var_b98c927f4155408e notsolid();
  }

  level.var_576445c1b2f1d271["override_jumppad_watchEnter"] = level.var_2b5fa68e6a533218.var_fdd3d0c6333d2bfe;
  level utility::flag_clear("opening_mq_entity_box");
  level thread function_e936285cbdeaaac9();
}

function function_e887612c6448b280(params) {
  zm_round_spawning::function_b1aacaee86092345(1, "main_quest_pause_spawning");
  level thread zm_quest::function_97dffdc4f7e787fe(undefined, undefined, undefined, undefined, 1);
  level thread zm_exfil::function_f26901c860968ae9(1);
  level musicbank_utility::function_4f253fd35ec68cbc(level.players);
  zm_quest::function_317ab028e5aff982();
  var_fa751e910eae1648 = ["zone_sunken_brothel_exterior"];
  zm_quest::function_fe2a9a31ab8fbcab(var_fa751e910eae1648);
  namespace_91592ddbb252e85a::function_2a49f9fa9277a208(var_fa751e910eae1648);
  utility::callsharedfunc(#"aether_shroud", #"hash_1273deb22f1e3ca2", var_fa751e910eae1648);

  foreach(player in level.players) {
    player utility::hidehudenable();
  }

  level thread common_item::cleanup_all_items();
  removeallcorpses();
  function_bd04c7a7423d895();

  foreach(player in level.players) {
    if(player.hidehudenabled == 1) {
      player utility::hidehuddisable();
    }
  }

  level thread zm_exfil::function_f26901c860968ae9(0);
  zm_quest::function_765655c7699f9fb7();
  namespace_91592ddbb252e85a::function_bcfc2c555363a3b5();
  utility::callsharedfunc(#"aether_shroud", #"hash_e34f2d0d3f7de38f", var_fa751e910eae1648);
  level thread function_4340f0a56ae30f25();
}

function function_bd04c7a7423d895() {
  level endon(#"game_ended");
  level utility::flag_set("progressing_mq_special_event");
  level function_e4ec6c7611abdf7d();
  level.var_209ed49971299121 scene::pre_stream(undefined, undefined, undefined, "sat_cin_zm_fly_mid");

  foreach(player in level.players) {
    level thread game_utility::fadetoblackforplayer(player, 1, 0.5);
  }

  wait 1;

  if(level.var_2b5fa68e6a533218.var_9e243431b011e057) {
    level.var_2b5fa68e6a533218.var_9e243431b011e057 freescriptable();
  }

  if(utility::issharedfuncdefined(#"hash_bd4be070b3c32991", #"hash_ee3a6dc51896d3d8")) {
    level.wonder_veh utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_ee3a6dc51896d3d8");
  }

  namespace_dfdafd23f30f0cfc::function_d696b1e2e8b90e1d();
  level val::set("trial_entity_igc", "task_logic_activate", 0);
  overlord::function_f2fedd3be0be82ef();

  foreach(player in level.players) {
    if(!isalive(player) || player.sessionstate == "spectator") {
      player thread function_411dee18c9cff509();
    } else if(player.inlaststand) {
      player thread laststand::exit("last_stand_self_revive");
    }

    player setclienttriggeraudiozone("zm_sat_firefly_igc");
    player val::set("mid_igc_scene", "killstreaks", 0);
    player val::set("mid_igc_scene", "damage", 0);
    player val::set("mid_igc_scene", "freezecontrols", 1);
    player val::set("mid_igc_scene", "allow_movement", 0);
    player val::set("mid_igc_scene", "ignoreme", 1);
    player val::set("mid_igc_scene", "ignore_afk", 1);
    battlechatter_mp::disablebattlechatter(player);
  }

  var_488d01dc677350fb = utility::getStruct("igc_warp_loc_c");

  foreach(player in level.players) {
    level thread zm_fasttravel::function_cbb08198e7c84adf(var_488d01dc677350fb, player, undefined, 0);
  }

  var_fdb91e9e77951be5 = gettime();

  while(!function_cb3f113c9a5d56f7("mp_infil_zm_sat_firefly_igc_tr")) {
    waitframe();
  }

  elapsed_time = (gettime() - var_fdb91e9e77951be5) * 0.001;
  time_to_wait = 2 - elapsed_time;
  playcinematicforall("sat_cin_zm_fly_mid", 1);

  if(time_to_wait > 0) {
    wait time_to_wait;
  }

  startnoninteractivesequence();

  foreach(player in level.players) {
    utility::delaythread(1, &game_utility::fadetoblackforplayer, player, 0, 0.5);
  }

  if(isDefined(level.var_209ed49971299121)) {
    level musicbank_utility::function_5aca66c390aa347d(level.players, #"mid_igc");
    level.var_209ed49971299121.var_685ee97bdd7a6dda = 1;
    level.var_209ed49971299121 scene::play(undefined, undefined, "sat_cin_zm_fly_mid");
  }

  level musicbank_utility::function_4f253fd35ec68cbc(level.players, #"mid_igc");

  foreach(player in level.players) {
    player val::reset_all("mid_igc_scene");
    battlechatter_mp::enablebattlechatter(player);
    player clearclienttriggeraudiozone();
  }

  stopcinematicforall(1, 1);
  level val::reset("trial_entity_igc", "task_logic_activate");
  function_4d2cf7ef166227();
  level thread function_cfa603ae5c0c86a6();
  level utility::flag_set("mid_igc_completed");
  level utility::flag_clear("progressing_mq_special_event");
  level utility::flag_clear("mq_waiting_to_commence");
}

function function_e4ec6c7611abdf7d() {
  level notify(#"hash_52deb545a992b8d8");
  loadinfiltransient("mp_infil_zm_sat_firefly_igc_tr");
}

function function_8fefc14e7445427d(var_8c1bb51515a07831) {
  level.var_209ed49971299121 scene::pre_stream(undefined, undefined, var_8c1bb51515a07831, "sat_cin_zm_fly_outro");
}

function private function_cfa603ae5c0c86a6() {
  level endon(#"game_ended");
  level endon(#"hash_52deb545a992b8d8");
  wait 12;
  unloadinfiltransient("mp_infil_zm_sat_firefly_igc_tr");
}

function function_1fe986547a94d74b() {
  foreach(sceneobjectdata in self.scenedata.sceneobjectdata) {
    if(sceneobjectdata.entity.animname == "entity" || sceneobjectdata.entity.animname == "entity_rear") {
      sceneobjectdata.entity.team = "allies";
      sceneobjectdata.entity.var_2fc3a5fb762afb6e = 1;
      level notify(#"hash_323ddea58a826636", undefined, [sceneobjectdata.entity]);
    }
  }
}

function function_3000fc7fba7d2d2f() {}

function function_411dee18c9cff509() {
  self endon(#"disconnect");
  self.var_14955bc056bab547 = 1;
  thread playerlogic::spawnclient();
  self waittill(#"spawned_player");
  waittillframeend();
}

function function_4340f0a56ae30f25() {
  level endon(#"game_ended");
  wait 10;

  if(level.var_a009ab14ee0d3223.var_3dc3592654238f63) {
    zm_round_logic::function_895fdc21ab019efe();
  }

  zm_round_spawning::function_b1aacaee86092345(0, "main_quest_pause_spawning");
}

function private function_5b807a420708df84() {
  level endon(#"game_ended");
  level utility::flag_wait("mg_part_picked_up");
  level thread function_51f12524c830dd09();
}

function private function_e936285cbdeaaac9() {
  level utility::flag_wait("upgraded_pluto_to_stage_" + 4);
  level thread function_51f12524c830dd09();

  if(!level callback::exists("mq_time_grabbed", &function_e3c24efa220d05ec)) {
    level callback::add("mq_time_grabbed", &function_e3c24efa220d05ec);
  }

  level.var_48cc97a1f94b97f4 = [];
  level.var_36d719ae538f565d = utility::getStructArray("s_te_ct", "targetname");
  level.var_5c015f173e573f1b = 0;
  level scriptable::scriptable_adddamagedcallback(&function_79097dca553af077);
  level thread function_ded22ec0ce7772c2();
}

function private function_79097dca553af077(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type == "zm_sat_firefly_mq_b_clock") {
    if(objweapon.basename == "sat_pluto_dg2") {
      if(!level utility::flag("time_grabbed")) {
        level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773 = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 1);
        level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_52cd95c3916c9cb4", level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773);
        level.var_2b5fa68e6a533218.var_d7c58e385057a5ca setscriptablepartstate("bc_vfx", "on");
        level.var_2b5fa68e6a533218.var_d7c58e385057a5ca setscriptablepartstate("audio", "time_paused");

        if(!level utility::flag("time_paused_1st_time")) {
          level musicbank_utility::function_5aca66c390aa347d(level.players, #"stoptime");
          level utility::flag_set("time_paused_1st_time");
        }

        level utility::flag_set("front_clock_paused");
        level utility::flag_set("back_clock_paused");
        level utility::flag_set("left_clock_paused");
        level utility::flag_set("right_clock_paused");

        foreach(struct in level.var_36d719ae538f565d) {
          face = struct.script_label;
          level.var_85f42b11f5f4bb87[face] = spawnscriptable(%"zm_sat_firefly_mq_t_essence", struct.origin, struct.angles);
          level.var_85f42b11f5f4bb87[face].string = struct.script_label;
          level.var_48cc97a1f94b97f4[level.var_48cc97a1f94b97f4.size] = level.var_85f42b11f5f4bb87[face];
          level.var_85f42b11f5f4bb87[face] setscriptablepartstate("bc_time", "vfx");
          level.var_85f42b11f5f4bb87[face] thread function_c117567b9ca92eff();
          level.var_76c45cae2094c966[level.var_76c45cae2094c966.size] = level.var_85f42b11f5f4bb87[face];
        }

        playFXOnTag(level._effect[#"hash_154e1aa00e44fe74"], level.var_2b5fa68e6a533218.var_75876c9ff261103b, "tag_origin");
        playFXOnTag(level._effect[#"hash_701a58b956f014c9"], level.var_2b5fa68e6a533218.var_2cfa8d9fbd311b7c, "tag_origin");
        playFXOnTag(level._effect[#"hash_154e1aa00e44fe74"], level.var_2b5fa68e6a533218.var_7587669ff2610309, "tag_origin");
        playFXOnTag(level._effect[#"hash_701a58b956f014c9"], level.var_2b5fa68e6a533218.var_2cfa979fbd31317a, "tag_origin");
        playFXOnTag(level._effect[#"hash_154e1aa00e44fe74"], level.var_2b5fa68e6a533218.var_7587609ff260f5d7, "tag_origin");
        playFXOnTag(level._effect[#"hash_701a58b956f014c9"], level.var_2b5fa68e6a533218.var_2cfa799fbd30ef80, "tag_origin");
        playFXOnTag(level._effect[#"hash_154e1aa00e44fe74"], level.var_2b5fa68e6a533218.var_7587709ff2611907, "tag_origin");
        playFXOnTag(level._effect[#"hash_701a58b956f014c9"], level.var_2b5fa68e6a533218.var_2cfa899fbd3112b0, "tag_origin");
        level utility::flag_set("time_grabbed");
        level thread function_51f12524c830dd09();
        level.var_2b5fa68e6a533218.var_d29ef0daadd2f60a = zm_round_logic::function_c00961f92fc28240();

        if(!level callback::exists("on_round_end", &function_9a9fa6247c764155)) {
          level callback::add("on_round_end", &function_9a9fa6247c764155);
        }

        level thread function_7adfaf4de183f0c3();
      }

      return;
    }

    if(objweapon.basename == "sat_ww_firefly_zm" && !level utility::flag("grace_shot")) {
      level thread function_5d68017a61bd7d32();
      return;
    }
  }
}

function function_5d68017a61bd7d32() {
  level utility::flag_set("grace_shot");
  wait 5;
  level utility::flag_clear("grace_shot");
}

function function_7adfaf4de183f0c3() {
  self notify(#"hash_b6720cc00fb57e4d");
  self endon(#"hash_b6720cc00fb57e4d");

  if(!level.wonder_veh.tedd.var_a60e28ae4bb8812c) {
    level.wonder_veh utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_df3c234ed94054f7", #"hash_4e00086db5cc3948", 1);
    level.wonder_veh.tedd.var_a60e28ae4bb8812c = 1;
  }
}

function private function_9a9fa6247c764155(params) {
  level endon(#"game_ended");
  level callback::remove("on_round_end", &function_9a9fa6247c764155);

  if(level utility::flag("grace_shot")) {
    wait 6;
  }

  if(!level utility::flag("no_time_left")) {
    if(isDefined(level.var_2b5fa68e6a533218.var_d7c58e385057a5ca)) {
      level.var_2b5fa68e6a533218.var_d7c58e385057a5ca setscriptablepartstate("bc_vfx", "off");
      level.var_2b5fa68e6a533218.var_d7c58e385057a5ca setscriptablepartstate("audio", "time_paused_end");
    }

    if(isDefined(level.var_85f42b11f5f4bb87["back"])) {
      level.var_76c45cae2094c966 = arrayremove(level.var_76c45cae2094c966, level.var_85f42b11f5f4bb87["back"]);
      level.var_85f42b11f5f4bb87["back"] freescriptable();
    }

    if(isDefined(level.var_85f42b11f5f4bb87["front"])) {
      level.var_76c45cae2094c966 = arrayremove(level.var_76c45cae2094c966, level.var_85f42b11f5f4bb87["front"]);
      level.var_85f42b11f5f4bb87["front"] freescriptable();
    }

    if(isDefined(level.var_85f42b11f5f4bb87["right"])) {
      level.var_76c45cae2094c966 = arrayremove(level.var_76c45cae2094c966, level.var_85f42b11f5f4bb87["right"]);
      level.var_85f42b11f5f4bb87["right"] freescriptable();
    }

    if(isDefined(level.var_85f42b11f5f4bb87["left"])) {
      level.var_76c45cae2094c966 = arrayremove(level.var_76c45cae2094c966, level.var_85f42b11f5f4bb87["left"]);
      level.var_85f42b11f5f4bb87["left"] freescriptable();
    }

    if(level.var_2b5fa68e6a533218.var_75876c9ff261103b) {
      stopFXOnTag(level._effect[#"hash_154e1aa00e44fe74"], level.var_2b5fa68e6a533218.var_75876c9ff261103b, "tag_origin");
    }

    if(level.var_2b5fa68e6a533218.var_2cfa8d9fbd311b7c) {
      stopFXOnTag(level._effect[#"hash_701a58b956f014c9"], level.var_2b5fa68e6a533218.var_2cfa8d9fbd311b7c, "tag_origin");
    }

    if(level.var_2b5fa68e6a533218.var_7587709ff2611907) {
      stopFXOnTag(level._effect[#"hash_154e1aa00e44fe74"], level.var_2b5fa68e6a533218.var_7587709ff2611907, "tag_origin");
    }

    if(level.var_2b5fa68e6a533218.var_2cfa899fbd3112b0) {
      stopFXOnTag(level._effect[#"hash_701a58b956f014c9"], level.var_2b5fa68e6a533218.var_2cfa899fbd3112b0, "tag_origin");
    }

    if(level.var_2b5fa68e6a533218.var_7587669ff2610309) {
      stopFXOnTag(level._effect[#"hash_154e1aa00e44fe74"], level.var_2b5fa68e6a533218.var_7587669ff2610309, "tag_origin");
    }

    if(level.var_2b5fa68e6a533218.var_2cfa979fbd31317a) {
      stopFXOnTag(level._effect[#"hash_701a58b956f014c9"], level.var_2b5fa68e6a533218.var_2cfa979fbd31317a, "tag_origin");
    }

    if(level.var_2b5fa68e6a533218.var_7587609ff260f5d7) {
      stopFXOnTag(level._effect[#"hash_154e1aa00e44fe74"], level.var_2b5fa68e6a533218.var_7587609ff260f5d7, "tag_origin");
    }

    if(level.var_2b5fa68e6a533218.var_2cfa799fbd30ef80) {
      stopFXOnTag(level._effect[#"hash_701a58b956f014c9"], level.var_2b5fa68e6a533218.var_2cfa799fbd30ef80, "tag_origin");
    }

    if(level utility::flag("front_clock_paused")) {
      level utility::flag_clear("front_clock_paused");
      level thread function_4294d38c433ce8c8();
    }

    if(level utility::flag("back_clock_paused")) {
      level utility::flag_clear("back_clock_paused");
      level thread function_ec8d5a7ebbfc9a0c();
    }

    if(level utility::flag("left_clock_paused")) {
      level utility::flag_clear("left_clock_paused");
      level thread function_937dbd1392300a7e();
    }

    if(level utility::flag("right_clock_paused")) {
      level utility::flag_clear("right_clock_paused");
      level thread function_3e15fa2daf5f4b29();
    }

    level.var_48cc97a1f94b97f4 = [];
  }

  level utility::flag_clear("time_grabbed");
  level utility::flag_clear("no_time_left");
  level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773 = utility::function_911d2d3c6d773726(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 1);
  level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773 = utility::function_911d2d3c6d773726(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 2);
  level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773 = utility::function_911d2d3c6d773726(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 3);
  level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773 = utility::function_911d2d3c6d773726(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 4);
  level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773 = utility::function_911d2d3c6d773726(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 5);
  level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773 = utility::function_911d2d3c6d773726(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 6);
  level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_52cd95c3916c9cb4", level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773);
  level.var_5c015f173e573f1b = 0;
  level.var_48cc97a1f94b97f4 = [];
  level thread function_51f12524c830dd09();
}

function private function_c117567b9ca92eff() {
  level endon(#"game_ended");
  self endon(#"death");
  utility::ent_flag_wait("fireflyww_is_retrieved");
  self setscriptablepartstate("bc_time", "off");
  level notify(#"mq_time_grabbed");
}

function private function_e3c24efa220d05ec(params) {
  scriptable = params.object;
  player = params.player;

  if(scriptable.type == "zm_sat_firefly_mq_t_essence") {
    switch (scriptable.string) {
      case #"hash_4b8799075d3a89b8":
        level.var_85f42b11f5f4bb87["front"] setscriptablepartstate("bc_time", "off");
        stopFXOnTag(level._effect[#"hash_154e1aa00e44fe74"], level.var_2b5fa68e6a533218.var_75876c9ff261103b, "tag_origin");
        stopFXOnTag(level._effect[#"hash_701a58b956f014c9"], level.var_2b5fa68e6a533218.var_2cfa8d9fbd311b7c, "tag_origin");
        level utility::flag_clear("front_clock_paused");
        level thread function_4294d38c433ce8c8();
        level.var_5c015f173e573f1b++;
        level.var_76c45cae2094c966 = arrayremove(level.var_76c45cae2094c966, level.var_85f42b11f5f4bb87["front"]);
        level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773 = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 2);
        level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_52cd95c3916c9cb4", level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773);
        break;
      case #"hash_96815ce4f2a3dbc5":
        level.var_85f42b11f5f4bb87["right"] setscriptablepartstate("bc_time", "off");
        stopFXOnTag(level._effect[#"hash_154e1aa00e44fe74"], level.var_2b5fa68e6a533218.var_7587609ff260f5d7, "tag_origin");
        stopFXOnTag(level._effect[#"hash_701a58b956f014c9"], level.var_2b5fa68e6a533218.var_2cfa799fbd30ef80, "tag_origin");
        level utility::flag_clear("right_clock_paused");
        level thread function_3e15fa2daf5f4b29();
        level.var_76c45cae2094c966 = arrayremove(level.var_76c45cae2094c966, level.var_85f42b11f5f4bb87["right"]);
        level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773 = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 3);
        level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_52cd95c3916c9cb4", level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773);
        level.var_5c015f173e573f1b++;
        break;
      case #"hash_c9b3133a17a3b2d0":
        level.var_85f42b11f5f4bb87["left"] setscriptablepartstate("bc_time", "off");
        stopFXOnTag(level._effect[#"hash_154e1aa00e44fe74"], level.var_2b5fa68e6a533218.var_7587669ff2610309, "tag_origin");
        stopFXOnTag(level._effect[#"hash_701a58b956f014c9"], level.var_2b5fa68e6a533218.var_2cfa979fbd31317a, "tag_origin");
        level utility::flag_clear("left_clock_paused");
        level thread function_937dbd1392300a7e();
        level.var_76c45cae2094c966 = arrayremove(level.var_76c45cae2094c966, level.var_85f42b11f5f4bb87["left"]);
        level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773 = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 4);
        level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_52cd95c3916c9cb4", level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773);
        level.var_5c015f173e573f1b++;
        break;
      case #"hash_5163a22eb8c03302":
        level.var_85f42b11f5f4bb87["back"] setscriptablepartstate("bc_time", "off");
        stopFXOnTag(level._effect[#"hash_154e1aa00e44fe74"], level.var_2b5fa68e6a533218.var_7587709ff2611907, "tag_origin");
        stopFXOnTag(level._effect[#"hash_701a58b956f014c9"], level.var_2b5fa68e6a533218.var_2cfa899fbd3112b0, "tag_origin");
        level utility::flag_clear("back_clock_paused");
        level thread function_ec8d5a7ebbfc9a0c();
        level.var_76c45cae2094c966 = arrayremove(level.var_76c45cae2094c966, level.var_85f42b11f5f4bb87["back"]);
        level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773 = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 5);
        level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_52cd95c3916c9cb4", level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773);
        level.var_5c015f173e573f1b++;
        break;
    }

    if(level.var_5c015f173e573f1b == 4) {
      level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773 = utility::function_911d2d3c6d773726(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 1);
      level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773 = utility::function_911d2d3c6d773726(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 2);
      level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773 = utility::function_911d2d3c6d773726(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 3);
      level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773 = utility::function_911d2d3c6d773726(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 4);
      level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773 = utility::function_911d2d3c6d773726(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 5);
      level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773 = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 6);
      level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_52cd95c3916c9cb4", level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773);
      level.var_2b5fa68e6a533218.var_d7c58e385057a5ca setscriptablepartstate("bc_vfx", "off");
      level.var_2b5fa68e6a533218.var_d7c58e385057a5ca setscriptablepartstate("audio", "time_paused_end");
      level utility::flag_set("no_time_left");
    }

    player setscriptablepartstate("time_essence_fx", "time_fx_on", 0);
    player.var_92e4552d4ab5f9c4 = 1;

    if(!level zm_quest::function_b0a5181ebe7bb905()) {
      player thread function_6bec0b63f79e2d71();
    }

    if(!player callback::exists("ww_missle_fired", &function_46b87eee795bfc65)) {
      player callback::add("ww_missle_fired", &function_46b87eee795bfc65);
    }

    if(!player callback::exists(#"player_item_drop", &drop_time)) {
      player callback::add(#"player_item_drop", &drop_time);
    }

    if(!level utility::flag("time_vo")) {
      player zm_vo::function_8c1a12974bd11f01(#"collect_time", #"bc_flavor_player_positive");
      level utility::flag_set("time_vo");
    }

    if(isDefined(player) && !level utility::flag("rt_head_rotation_complete") && !level utility::flag("rt_complete")) {
      player thread function_28037398e39c4d1c(level.var_9c518ff94c15f3cc);
    }

    level thread function_51f12524c830dd09();
  }
}

function private function_46b87eee795bfc65(params) {
  player = params.player;
  var_bcf844794091ed41 = params.projectile.origin + anglesToForward(params.projectile.angles) * 1000;
  var_f02b0bfeb6334a99 = makeweapon(utility::function_d0cb6b33aff40a94(#"hash_1e765889611cc1d3"));
  player.projectile = weapon_utility::_magicbullet(var_f02b0bfeb6334a99, params.projectile.origin, var_bcf844794091ed41, player);
  player.projectile thread function_81da43d0a5ac6407();
  params.projectile delete();
  var_4db47a06753df7af = spawnStruct();
  var_4db47a06753df7af = {
    #player: params.player, #projectile: level.projectile
  };
  callback::callback("ww_magic_missile_fired", var_4db47a06753df7af);

  if(player.var_92e4552d4ab5f9c4 == 1) {
    player setscriptablepartstate("time_essence_fx", "time_fx_deactivate", 0);
    player.projectile.var_54428b34faf5dd20 = 1;
    player callback::remove("ww_missle_fired", &function_46b87eee795bfc65);
    level notify(#"hash_4a5b43f840e4fcd2");
    waitframe();
    player.var_92e4552d4ab5f9c4 = 0;
  }

  level utility::delaythread(1.5, &function_51f12524c830dd09);
}

function private drop_time(params) {
  waitframe();

  if(!(isDefined(params) && isDefined(params.item.weaponobj))) {
    return;
  }

  if(params.weaponobj.basename != "sat_ww_firefly_zm") {
    return;
  }

  callback::remove(#"player_item_drop", &drop_time);
  self setscriptablepartstate("time_essence_fx", "time_fx_deactivate", 0);
  callback::remove("ww_missle_fired", &function_46b87eee795bfc65);
  self.var_92e4552d4ab5f9c4 = 0;
  level thread function_51f12524c830dd09();
}

function private function_81da43d0a5ac6407() {
  level endon(#"game_ended");
  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");
  fx_model = spawn("script_model", self.origin);
  fx_model.angles = self.angles;
  fx_model linkTo(self);
  fx_model setModel(%"wpn_sat_wm_ww_firefly_spike");
  fx_model setscriptablepartstate("vfx", "trail_time");
  self waittill(#"missile_stuck", stuckto, stuckpart, surfacetype, velocity, position, normal);
  fx_model delete();
  var_d8c7a0fac844e6b = spawnscriptable(%"scriptable_ww_firefly_impact", position, vectortoangles(normal));
  var_d8c7a0fac844e6b utility::function_7c10ea82c1e305b8("impact", "impact_time");
  utility::delaythread(0.1, &destroy_projectile, var_d8c7a0fac844e6b);
}

function private delay_endon(string) {
  level endon(#"game_ended");
  self waittill(string);
  waitframe();
  self notify("delay_" + string);
}

function private destroy_projectile(var_d8c7a0fac844e6b) {
  if(self) {
    self delete();
  }

  if(var_d8c7a0fac844e6b) {
    var_d8c7a0fac844e6b freescriptable();
  }
}

function function_6bec0b63f79e2d71() {
  level endon(#"game_ended");
  self endon(#"death");
  level endon(#"hash_4a5b43f840e4fcd2");
  wait 90;
  self setscriptablepartstate("time_essence_fx", "time_fx_deactivate", 0);
  callback::remove("ww_missle_fired", &function_46b87eee795bfc65);
  self.var_92e4552d4ab5f9c4 = 0;
  level thread function_51f12524c830dd09();
}

function private function_f12a2834e9a39d84(b_skipped, var_97787b06ac7d7c0f) {
  level.var_a1ec83b385e3b000 = [];
  level.var_212b532b587fd4cd = level.var_2b5fa68e6a533218.var_9569ed39e1646d45.angles;
  level.var_2b5fa68e6a533218.var_ecc347ac46bbd82c = 0;

  if(!level callback::exists("zone_changed", &function_725b491b402ab242)) {
    level callback::add("zone_changed", &function_725b491b402ab242);
  }

  if(!level callback::exists(#"player_death", &function_15a8e8376444928e)) {
    level callback::add(#"player_death", &function_15a8e8376444928e);
  }

  if(!level callback::exists(#"player_disconnect", &function_15a8e8376444928e)) {
    level callback::add(#"player_disconnect", &function_15a8e8376444928e);
  }

  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    level scriptable::scriptable_adddamagedcallback(&function_659a33e06466f4ca);
    level.var_32aa4f629e3bd2b9 = [];
    level.var_df04f7aec829e67a = utility::getStructArray("e_lp_spawn", "targetname");
    level.var_cafc1e8d77bae3f5 = [];
    level.var_749849e3d61e0cca = spawnscriptable("sat_zm_firefly_mq_lp_vfx", level.var_df04f7aec829e67a[0].origin, level.var_df04f7aec829e67a[0].angles);
    level.var_cafc1e8d77bae3f5[level.var_cafc1e8d77bae3f5.size] = level.var_749849e3d61e0cca;
    level.var_749848e3d61e0a97 = spawnscriptable("sat_zm_firefly_mq_lp_vfx", level.var_df04f7aec829e67a[1].origin, level.var_df04f7aec829e67a[1].angles);
    level.var_cafc1e8d77bae3f5[level.var_cafc1e8d77bae3f5.size] = level.var_749848e3d61e0a97;
    level.var_749847e3d61e0864 = spawnscriptable("sat_zm_firefly_mq_lp_vfx", level.var_df04f7aec829e67a[2].origin, level.var_df04f7aec829e67a[2].angles);
    level.var_cafc1e8d77bae3f5[level.var_cafc1e8d77bae3f5.size] = level.var_749847e3d61e0864;
    level.var_bbbc25946f465a87 = level.var_cafc1e8d77bae3f5;
    level.var_f20a379c3f3e3800 = utility::array_random(level.var_bbbc25946f465a87);
    level.var_f20a379c3f3e3800 setscriptablepartstate("sparks", "sparks");
    level.var_f20a379c3f3e3800.active = 1;
    level.var_bbbc25946f465a87 = arrayremove(level.var_bbbc25946f465a87, level.var_f20a379c3f3e3800);
  }
}

function private function_5a4b27c47e64ccf5(b_skipped, var_97787b06ac7d7c0f) {}

function function_ded22ec0ce7772c2() {
  level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773 = level zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_52cd95c3916c9cb4") ?? 0;
  time_paused = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 1);
  var_6c0484b5b7b9dc77 = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 2);
  var_8d20c79dc3cdcdcc = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 3);
  var_9afa393654330c2d = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 4);
  var_2bbc1fbeaee1647b = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 5);
  var_ab8be58b2ecde59e = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 6);

  if(var_ab8be58b2ecde59e) {
    level callback::add("on_round_end", &function_9a9fa6247c764155);
    level.var_2b5fa68e6a533218.var_d29ef0daadd2f60a = zm_round_logic::function_c00961f92fc28240();
    level utility::flag_set("time_grabbed");
    level utility::flag_set("no_time_left");
    level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773 = utility::function_911d2d3c6d773726(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 1);
    level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773 = utility::function_911d2d3c6d773726(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 2);
    level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773 = utility::function_911d2d3c6d773726(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 3);
    level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773 = utility::function_911d2d3c6d773726(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 4);
    level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773 = utility::function_911d2d3c6d773726(level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773, 5);
    level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_52cd95c3916c9cb4", level.var_2b5fa68e6a533218.var_cf19d9c1e8d2d773);
    return;
  }

  if(time_paused) {
    level.var_2b5fa68e6a533218.var_d7c58e385057a5ca setscriptablepartstate("bc_vfx", "on");
    level.var_2b5fa68e6a533218.var_d7c58e385057a5ca setscriptablepartstate("audio", "time_paused");
    level utility::flag_set("front_clock_paused");
    level utility::flag_set("back_clock_paused");
    level utility::flag_set("left_clock_paused");
    level utility::flag_set("right_clock_paused");

    foreach(struct in level.var_36d719ae538f565d) {
      face = struct.script_label;
      level.var_85f42b11f5f4bb87[face] = spawnscriptable(%"zm_sat_firefly_mq_t_essence", struct.origin, struct.angles);
      level.var_85f42b11f5f4bb87[face].string = struct.script_label;
      level.var_48cc97a1f94b97f4[level.var_48cc97a1f94b97f4.size] = level.var_85f42b11f5f4bb87[face];
      level.var_85f42b11f5f4bb87[face] setscriptablepartstate("bc_time", "vfx");
      level.var_85f42b11f5f4bb87[face] thread function_c117567b9ca92eff();
      level.var_76c45cae2094c966[level.var_76c45cae2094c966.size] = level.var_85f42b11f5f4bb87[face];
    }

    playFXOnTag(level._effect[#"hash_154e1aa00e44fe74"], level.var_2b5fa68e6a533218.var_75876c9ff261103b, "tag_origin");
    playFXOnTag(level._effect[#"hash_701a58b956f014c9"], level.var_2b5fa68e6a533218.var_2cfa8d9fbd311b7c, "tag_origin");
    playFXOnTag(level._effect[#"hash_154e1aa00e44fe74"], level.var_2b5fa68e6a533218.var_7587669ff2610309, "tag_origin");
    playFXOnTag(level._effect[#"hash_701a58b956f014c9"], level.var_2b5fa68e6a533218.var_2cfa979fbd31317a, "tag_origin");
    playFXOnTag(level._effect[#"hash_154e1aa00e44fe74"], level.var_2b5fa68e6a533218.var_7587609ff260f5d7, "tag_origin");
    playFXOnTag(level._effect[#"hash_701a58b956f014c9"], level.var_2b5fa68e6a533218.var_2cfa799fbd30ef80, "tag_origin");
    playFXOnTag(level._effect[#"hash_154e1aa00e44fe74"], level.var_2b5fa68e6a533218.var_7587709ff2611907, "tag_origin");
    playFXOnTag(level._effect[#"hash_701a58b956f014c9"], level.var_2b5fa68e6a533218.var_2cfa899fbd3112b0, "tag_origin");
    level thread function_51f12524c830dd09();
    level utility::flag_set("time_grabbed");
    level.var_2b5fa68e6a533218.var_d29ef0daadd2f60a = zm_round_logic::function_c00961f92fc28240();

    if(!level callback::exists("on_round_end", &function_9a9fa6247c764155)) {
      level callback::add("on_round_end", &function_9a9fa6247c764155);
    }
  }

  if(var_6c0484b5b7b9dc77) {
    level.var_85f42b11f5f4bb87["front"] setscriptablepartstate("bc_time", "off");
    stopFXOnTag(level._effect[#"hash_154e1aa00e44fe74"], level.var_2b5fa68e6a533218.var_75876c9ff261103b, "tag_origin");
    stopFXOnTag(level._effect[#"hash_701a58b956f014c9"], level.var_2b5fa68e6a533218.var_2cfa8d9fbd311b7c, "tag_origin");
    level utility::flag_clear("front_clock_paused");
    level thread function_4294d38c433ce8c8();
    level.var_5c015f173e573f1b++;
    level.var_76c45cae2094c966 = arrayremove(level.var_76c45cae2094c966, level.var_85f42b11f5f4bb87["front"]);
  }

  if(var_8d20c79dc3cdcdcc) {
    level.var_85f42b11f5f4bb87["right"] setscriptablepartstate("bc_time", "off");
    stopFXOnTag(level._effect[#"hash_154e1aa00e44fe74"], level.var_2b5fa68e6a533218.var_7587609ff260f5d7, "tag_origin");
    stopFXOnTag(level._effect[#"hash_701a58b956f014c9"], level.var_2b5fa68e6a533218.var_2cfa799fbd30ef80, "tag_origin");
    level utility::flag_clear("right_clock_paused");
    level thread function_3e15fa2daf5f4b29();
    level.var_5c015f173e573f1b++;
    level.var_76c45cae2094c966 = arrayremove(level.var_76c45cae2094c966, level.var_85f42b11f5f4bb87["right"]);
  }

  if(var_9afa393654330c2d) {
    level.var_85f42b11f5f4bb87["left"] setscriptablepartstate("bc_time", "off");
    stopFXOnTag(level._effect[#"hash_154e1aa00e44fe74"], level.var_2b5fa68e6a533218.var_7587669ff2610309, "tag_origin");
    stopFXOnTag(level._effect[#"hash_701a58b956f014c9"], level.var_2b5fa68e6a533218.var_2cfa979fbd31317a, "tag_origin");
    level utility::flag_clear("left_clock_paused");
    level thread function_937dbd1392300a7e();
    level.var_5c015f173e573f1b++;
    level.var_76c45cae2094c966 = arrayremove(level.var_76c45cae2094c966, level.var_85f42b11f5f4bb87["left"]);
  }

  if(var_2bbc1fbeaee1647b) {
    level.var_85f42b11f5f4bb87["back"] setscriptablepartstate("bc_time", "off");
    stopFXOnTag(level._effect[#"hash_154e1aa00e44fe74"], level.var_2b5fa68e6a533218.var_7587709ff2611907, "tag_origin");
    stopFXOnTag(level._effect[#"hash_701a58b956f014c9"], level.var_2b5fa68e6a533218.var_2cfa899fbd3112b0, "tag_origin");
    level utility::flag_clear("back_clock_paused");
    level thread function_ec8d5a7ebbfc9a0c();
    level.var_5c015f173e573f1b++;
    level.var_76c45cae2094c966 = arrayremove(level.var_76c45cae2094c966, level.var_85f42b11f5f4bb87["back"]);
  }
}

function function_4350df6f8255caf6() {
  if(level.var_2b5fa68e6a533218.var_ecc347ac46bbd82c == 1) {
    level thread overlord::playevent(#"hash_fde6764903be6c9c", level.players);
  }

  if(level.var_2b5fa68e6a533218.var_ecc347ac46bbd82c == 4) {
    level thread overlord::playevent(#"hash_63e2cd853e7be086", level.players);
  }
}

function function_725b491b402ab242(params) {
  foreach(player in level.players) {
    player.var_77898ab40e53d0ae = player zone_manager::get_current_zone();

    if(player.var_77898ab40e53d0ae.script_zone_name == "zone_exit115_close_to_launchpad" || player.var_77898ab40e53d0ae.script_zone_name == "zone_exit115_close_to_sunken") {
      if(!level utility::flag("exit_react")) {
        level utility::flag_set("exit_react");
        function_1007da3875deb276(player, "Exit_react", "Exit_react_response", 0, undefined, 100, 2);
        break;
      }
    }

    if(player.var_77898ab40e53d0ae.script_zone_name == "zone_launchpad_control_room") {
      if(!level utility::flag("launchpad_react")) {
        level utility::flag_set("launchpad_react");
        function_1007da3875deb276(player, "launch_react", "launch_react_response", 0, undefined, 100, 2);
        break;
      }
    }

    if(player.var_77898ab40e53d0ae.script_zone_name == "zone_farm_house") {
      if(!level utility::flag("farm_react")) {
        level utility::flag_set("farm_react");
        level thread function_1007da3875deb276(self, "farm_family", "farm_family_response", 0, undefined, 100, 2);
        break;
      }
    }
  }

  if(level utility::flag("launchpad_react") && level utility::flag("exit_react") && level utility::flag("farm_react")) {
    level callback::remove("zone_changed", &function_725b491b402ab242);
  }
}

function private function_1007da3875deb276(player, var_d9a98ad3b14f016a, var_b46164d6a83800f2, wait_time, flag, var_58fac4a176659fc = 100, var_4f2bf94274a798ed = 5) {
  if(!isDefined(flag) || !level utility::flag(flag)) {
    var_dbd4a8bf2dd79088 = player;
    var_77b4e41770617090 = getplayersinradius(player.origin, 500);
    var_db75d3de862ce072 = var_dbd4a8bf2dd79088 zm_vo::function_8c1a12974bd11f01(var_d9a98ad3b14f016a + "_1");

    if(var_db75d3de862ce072) {
      wait var_4f2bf94274a798ed;

      if(utility::percent_chance(var_58fac4a176659fc)) {
        foreach(player in var_77b4e41770617090) {
          var_85d5a9daf5765c70 = player zm_vo::function_8c1a12974bd11f01(var_b46164d6a83800f2 + "_1");

          if(var_85d5a9daf5765c70) {
            break;
          }
        }
      }

      if(flag) {
        level utility::flag_set(flag);
        wait wait_time;
        level utility::flag_clear(flag);
      }

      return;
    }

    var_db75d3de862ce072 = var_dbd4a8bf2dd79088 zm_vo::function_8c1a12974bd11f01(var_d9a98ad3b14f016a + "_2");

    if(var_db75d3de862ce072) {
      wait var_4f2bf94274a798ed;

      if(utility::percent_chance(var_58fac4a176659fc)) {
        foreach(player in var_77b4e41770617090) {
          var_85d5a9daf5765c70 = player zm_vo::function_8c1a12974bd11f01(var_b46164d6a83800f2 + "_2");

          if(var_85d5a9daf5765c70) {
            break;
          }
        }
      }

      if(flag) {
        level utility::flag_set(flag);
        wait wait_time;
        level utility::flag_clear(flag);
      }

      return;
    }

    var_db75d3de862ce072 = var_dbd4a8bf2dd79088 zm_vo::function_8c1a12974bd11f01(var_d9a98ad3b14f016a + "_3");

    if(var_db75d3de862ce072) {
      wait var_4f2bf94274a798ed;

      if(utility::percent_chance(var_58fac4a176659fc)) {
        foreach(player in var_77b4e41770617090) {
          var_85d5a9daf5765c70 = player zm_vo::function_8c1a12974bd11f01(var_b46164d6a83800f2 + "_3");

          if(var_85d5a9daf5765c70) {
            break;
          }
        }
      }

      if(flag) {
        level utility::flag_set(flag);
        wait wait_time;
        level utility::flag_clear(flag);
      }

      return;
    }
  }
}

function private function_f901e1d9d88d74c3() {
  level utility::flag_wait("mq_asset_setup_complete");
  var_d2739718bc8585c2 = utility::getStructArray("rot_tme_start", "targetname");
  var_3f705b3aed7a7111 = [level.var_2b5fa68e6a533218.var_77bb8e15d0471db0, level.var_2b5fa68e6a533218.var_77bb9115d0472449, level.var_2b5fa68e6a533218.var_77bb9015d0472216, level.var_2b5fa68e6a533218.var_77bb9315d04728af];

  for(i = 0; i < var_d2739718bc8585c2.size; i++) {
    var_9f317e2cacb9bffe = var_d2739718bc8585c2[i];
    var_4dac22baaf995e84 = var_3f705b3aed7a7111[i];
    var_4dac22baaf995e84 function_18683c611198a2c8(var_9f317e2cacb9bffe.origin, var_9f317e2cacb9bffe.angles);
    var_1594b9fd2eb465fd = var_4dac22baaf995e84.var_c62d300b95955020;
    var_1594b9fd2eb465fd.path_array = [var_9f317e2cacb9bffe.origin];
    var_9f317e2cacb9bffe.targetname += i;
    var_4dac22baaf995e84.target = var_9f317e2cacb9bffe.targetname;
    var_ed92d3edd3eded9 = var_9f317e2cacb9bffe;

    for(;;) {
      if(!var_ed92d3edd3eded9.target) {
        break;
      }

      var_ed92d3edd3eded9 = utility::getStruct(var_ed92d3edd3eded9.target, "targetname");
      var_1594b9fd2eb465fd.path_array[var_1594b9fd2eb465fd.path_array.size] = var_ed92d3edd3eded9.origin;
    }

    var_1594b9fd2eb465fd.path_array[var_1594b9fd2eb465fd.path_array.size] = var_9f317e2cacb9bffe.origin;
    var_4dac22baaf995e84 thread function_4c537fac1c57d014("MQ_STEP_16_SUBPART_1_PART_2_COMPLETE", 5);
  }

  level utility::flag_set("rt_tme_sbls_spawned");
}

function private function_201d089e46387d58(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("rt_complete");
    level thread function_4d4d3e7533d706cd();
    return;
  }

  level.var_2b5fa68e6a533218.var_76aaaf4d5507ab79 = spawnscriptable("zm_sat_firefly_mq_farm_torture_audio", level.var_2b5fa68e6a533218.var_9569ed39e1646d45.origin);
  level.var_db53d39d8f26eea6 = [];
  level.var_29cf8c224f0a42fa = [];
  level.var_68b2b7caa40294f2 = [];
  level.var_2b5fa68e6a533218.var_2f36aceb98cdb0af = level zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_100cd5e55825b63b") ?? 0;
  level.var_503f019276314fe = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_2f36aceb98cdb0af, 1);

  if(zm_save::function_1dda3554974a999e()) {
    level.var_df2a8da022fc5734 = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_2f36aceb98cdb0af, 2);
    level.var_e313801fe8f146af = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_2f36aceb98cdb0af, 3);
    level.var_4255117970ca664a = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_2f36aceb98cdb0af, 4);
    level.var_48456d449e950b2d = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_2f36aceb98cdb0af, 5);

    if(level.var_df2a8da022fc5734) {
      level.var_2b5fa68e6a533218.var_de842018558c1466.sbl = spawnscriptable(%"zm_sat_firefly_mq_rc", level.var_2b5fa68e6a533218.var_de842018558c1466.origin, level.var_2b5fa68e6a533218.var_de842018558c1466.angles);
      level.var_2b5fa68e6a533218.var_4e5b08d3ee427851 = spawnscriptable(%"zm_sat_firefly_mq_rc", level.var_2b5fa68e6a533218.var_de842018558c1466.origin + (0, 0, 50), level.var_2b5fa68e6a533218.var_de842018558c1466.angles);
      zm_quest::function_b57dfe9625966b0b(#"ritual", 0, #"hash_9acbcab92c8fe8f2", 1);
      level.var_2b5fa68e6a533218 utility::ent_flag_set("rt_item_1_collected");
      function_a7117b7813b261b0(level.var_2b5fa68e6a533218.var_4e5b08d3ee427851, "interact_rc_1");
    }

    if(level.var_e313801fe8f146af) {
      level.var_2b5fa68e6a533218.var_de841f18558c1233.sbl = spawnscriptable(%"zm_sat_firefly_mq_rc", level.var_2b5fa68e6a533218.var_de841f18558c1233.origin, level.var_2b5fa68e6a533218.var_de841f18558c1233.angles);
      level.var_2b5fa68e6a533218.var_f05f94c5e1dfa1c4 = spawnscriptable(%"zm_sat_firefly_mq_rc", level.var_2b5fa68e6a533218.var_de841f18558c1233.origin + (0, 0, 50), level.var_2b5fa68e6a533218.var_de841f18558c1233.angles);
      zm_quest::function_b57dfe9625966b0b(#"ritual", 0, #"hash_9acbc9b92c8fe73f", 1);
      level.var_2b5fa68e6a533218 utility::ent_flag_set("rt_item_2_collected");
      function_a7117b7813b261b0(level.var_2b5fa68e6a533218.var_f05f94c5e1dfa1c4, "interact_rc_2");
    }

    if(level.var_4255117970ca664a) {
      level.var_2b5fa68e6a533218.var_de841e18558c1000.sbl = spawnscriptable(%"zm_sat_firefly_mq_rc", level.var_2b5fa68e6a533218.var_de841e18558c1000.origin, level.var_2b5fa68e6a533218.var_de841e18558c1000.angles);
      level.var_2b5fa68e6a533218.var_ded52789b883e433 = spawnscriptable(%"zm_sat_firefly_mq_rc", level.var_2b5fa68e6a533218.var_de841e18558c1000.origin + (0, 0, 50), level.var_2b5fa68e6a533218.var_de841e18558c1000.angles);
      zm_quest::function_b57dfe9625966b0b(#"ritual", 0, #"hash_9acbc8b92c8fe58c", 1);
      level.var_2b5fa68e6a533218 utility::ent_flag_set("rt_item_3_collected");
      function_a7117b7813b261b0(level.var_2b5fa68e6a533218.var_ded52789b883e433, "interact_rc_3");
    }

    if(level.var_48456d449e950b2d) {
      level.var_2b5fa68e6a533218.var_de842518558c1f65.sbl = spawnscriptable(%"zm_sat_firefly_mq_rc", level.var_2b5fa68e6a533218.var_de842518558c1f65.origin, level.var_2b5fa68e6a533218.var_de842518558c1f65.angles);
      level.var_2b5fa68e6a533218.var_938dbd62de96e0d6 = spawnscriptable(%"zm_sat_firefly_mq_rc", level.var_2b5fa68e6a533218.var_de842518558c1f65.origin + (0, 0, 50), level.var_2b5fa68e6a533218.var_de842518558c1f65.angles);
      zm_quest::function_b57dfe9625966b0b(#"ritual", 0, #"hash_9acbc7b92c8fe3d9", 1);
      level.var_2b5fa68e6a533218 utility::ent_flag_set("rt_item_4_collected");
      function_a7117b7813b261b0(level.var_2b5fa68e6a533218.var_938dbd62de96e0d6, "interact_rc_4");
    }

    if(level.var_503f019276314fe) {
      level utility::flag_set("rt_head_rotation_complete");
      level.var_2b5fa68e6a533218 utility::ent_flag_set("knock_head");
      level utility::flag_set("no_tme");
      level.var_2b5fa68e6a533218.var_9569ed39e1646d45 setscriptablepartstate("vfx", "on");
      level callback::remove(#"player_death", &function_15a8e8376444928e);
      level callback::remove(#"player_disconnect", &function_15a8e8376444928e);
      function_63e3ed862924333b();
    }
  }

  level utility::flag_wait("rt_complete");
}

function function_4d4d3e7533d706cd() {
  level utility::flag_wait("begin_round_logic");
  var_7ea2915f82ff9c54 = utility::getStruct("firefly_audiolog_2");
  var_bda089c36e25a214 = intel::function_b5b0f2028390608c(undefined, undefined, var_7ea2915f82ff9c54.origin, var_7ea2915f82ff9c54.angles, "zmintel_sat_firefly_audiolog_2", undefined);
}

function private function_28037398e39c4d1c(trigger) {
  self endon(#"hash_4a5b43f840e4fcd2");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  var_3ca565a1bc51a3e7 = utility::function_6f5d2e1f1ff70482(gettime());
  progress = 0;
  level.var_a1ec83b385e3b000 = function_5713d46873b29625(level.var_a1ec83b385e3b000);
  level.var_f73f3bdb090ed79 = 0;

  if(!level.var_a1ec83b385e3b000) {
    return;
  }

  while(isalive(self) && self.var_92e4552d4ab5f9c4 == 1 && !level utility::flag("rt_head_rotation_complete")) {
    wait 1;

    if(progress >= 10) {
      level.var_2b5fa68e6a533218.var_9569ed39e1646d45 setscriptablepartstate("vfx", "on");
      level.var_2b5fa68e6a533218.var_9569ed39e1646d45 stoploopsound();
      level.var_2b5fa68e6a533218.var_9569ed39e1646d45 playSound(#"hash_995ca21a47acf974");
      level utility::flag_set("rt_head_rotation_complete");
      level thread function_51f12524c830dd09();
      break;
    }

    var_3c36ab1749484279 = getplayersinradius(trigger.origin, 25);

    if(arraycontains(var_3c36ab1749484279, self) && !arraycontains(level.var_a1ec83b385e3b000, self)) {
      level.var_a1ec83b385e3b000[level.var_a1ec83b385e3b000.size] = self;
    } else if(isDefined(level.var_a1ec83b385e3b000) && !arraycontains(var_3c36ab1749484279, self) && arraycontains(level.var_a1ec83b385e3b000, self)) {
      level.var_a1ec83b385e3b000 = arrayremove(level.var_a1ec83b385e3b000, self);
      continue;
    }

    if(level.var_a1ec83b385e3b000.size >= 1) {
      level.var_2b5fa68e6a533218.var_9569ed39e1646d45 rotateby(level.var_1a21ca402bc88876, 1);
      progress += 1;
      level thread function_51f12524c830dd09();

      if(!level.var_f73f3bdb090ed79) {
        level.var_f73f3bdb090ed79 = 1;
        level.var_2b5fa68e6a533218.var_9569ed39e1646d45 playSound(#"hash_d9a31263267d146d");
        level.var_2b5fa68e6a533218.var_9569ed39e1646d45 playLoopSound(#"hash_41ee57821edd6333");
      }

      continue;
    }

    if(!level utility::flag("rt_head_rotation_complete") && level.var_a1ec83b385e3b000.size == 0 && level.var_212b532b587fd4cd != level.var_2b5fa68e6a533218.var_9569ed39e1646d45.angles) {
      level.var_2b5fa68e6a533218.var_9569ed39e1646d45 rotateTo(level.var_212b532b587fd4cd, 0.1);

      if(progress > 0) {
        progress = 0;
      }

      level thread function_51f12524c830dd09();

      if(level.var_f73f3bdb090ed79) {
        level.var_f73f3bdb090ed79 = 0;
        level.var_2b5fa68e6a533218.var_9569ed39e1646d45 stoploopsound();
        level.var_2b5fa68e6a533218.var_9569ed39e1646d45 playSound(#"hash_38701b9cf37e8b93");
      }

      continue;
    }

    continue;
  }

  if(level utility::flag("rt_head_rotation_complete")) {
    if(!level callback::exists("ww_magic_missile_fired", &function_65ce0f744e1a2f3f)) {
      level callback::add("ww_magic_missile_fired", &function_65ce0f744e1a2f3f);
    }

    return;
  }

  level.var_2b5fa68e6a533218.var_9569ed39e1646d45 rotateTo(level.var_212b532b587fd4cd, 0.1);
  progress = 0;
  level.var_a1ec83b385e3b000 = arrayremove(level.var_a1ec83b385e3b000, self);
  level.var_a1ec83b385e3b000 = function_5713d46873b29625(level.var_a1ec83b385e3b000);
  level.var_f73f3bdb090ed79 = 0;
  level.var_2b5fa68e6a533218.var_9569ed39e1646d45 stoploopsound();
  level.var_2b5fa68e6a533218.var_9569ed39e1646d45 playSound(#"hash_38701b9cf37e8b93");
}

function private function_65ce0f744e1a2f3f(sparams) {
  projectile = sparams.projectile;
  player = sparams.player;

  if(!isalive(player) || !player.var_92e4552d4ab5f9c4 || level.var_2b5fa68e6a533218 utility::ent_flag("knock_head")) {
    return;
  }

  level.var_2b5fa68e6a533218 notify(#"hash_3c5da4f990b4beaa");
  level.var_2b5fa68e6a533218 endon(#"hash_3c5da4f990b4beaa");
  player.projectile endon(#"hash_fbf7ba582ad61604");
  player.projectile endon(#"hash_f9b16b9a03ce09cd");
  player.projectile endon(#"death");
  player endon(#"death_or_disconnect");
  player.projectile waittill(#"missile_stuck", stuckto, stuckpart, surfacetype, velocity, position, normal);

  if(!ispointinvolume(player.projectile.origin, level.var_2b5fa68e6a533218.var_7e8a0b7c5c8ea5e2, 1)) {
    return;
  }

  level.var_2b5fa68e6a533218 utility::ent_flag_set("knock_head");
  level utility::flag_set("MQ_STEP_16_SUBPART_1_PART_2_COMPLETE");
  level thread function_51f12524c830dd09();
  level thread function_63e3ed862924333b(player);
  player.projectile delete();
}

function private function_63e3ed862924333b(player) {
  level.var_2b5fa68e6a533218.var_9569ed39e1646d45 rotateTo(level.var_2b5fa68e6a533218.var_9569ed39e1646d45.angles - (0, 0, 60), 0.1);
  level.var_2b5fa68e6a533218.var_9569ed39e1646d45 setscriptablepartstate("vfx_react", "on");
  playsoundatpos(level.var_2b5fa68e6a533218.var_9569ed39e1646d45.origin, #"hash_4dfff0c703c0cad7");

  if(isDefined(level.var_2b5fa68e6a533218.var_76aaaf4d5507ab79)) {
    level.var_2b5fa68e6a533218.var_76aaaf4d5507ab79 setscriptablepartstate("audio", "skull_vfx");
  }

  level callback::remove("ww_missle_fired", &function_65ce0f744e1a2f3f);
  level callback::remove(#"player_death", &function_15a8e8376444928e);
  level callback::remove(#"player_disconnect", &function_15a8e8376444928e);
  level thread function_4d4d3e7533d706cd();
  level.var_2b5fa68e6a533218.var_77bb8e15d0471db0 thread function_25bd9f7ae6026d2(%"hash_7d2704e9eeaef57b", level.var_2b5fa68e6a533218 utility::ent_flag("rt_item_1_collected"));
  level.var_2b5fa68e6a533218.var_77bb9115d0472449 utility::delaythread(0.5, &function_25bd9f7ae6026d2, %"hash_7d2705e9eeaef72e", level.var_2b5fa68e6a533218 utility::ent_flag("rt_item_2_collected"));
  level.var_2b5fa68e6a533218.var_77bb9015d0472216 utility::delaythread(1, &function_25bd9f7ae6026d2, %"hash_7d2706e9eeaef8e1", level.var_2b5fa68e6a533218 utility::ent_flag("rt_item_3_collected"));
  level.var_2b5fa68e6a533218.var_77bb9315d04728af utility::delaythread(1.5, &function_25bd9f7ae6026d2, %"hash_7d2707e9eeaefa94", level.var_2b5fa68e6a533218 utility::ent_flag("rt_item_4_collected"));

  if(!level.var_3fd3620a7f7742bf) {
    if(isDefined(player)) {
      player zm_vo::function_8c1a12974bd11f01(#"shoot_head", #"hash_5212ed7ec42f115a");
    }

    level.var_2b5fa68e6a533218.var_2f36aceb98cdb0af = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_2f36aceb98cdb0af, 1);
    level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_100cd5e55825b63b", level.var_2b5fa68e6a533218.var_2f36aceb98cdb0af);
    wait 4;
    a_players = arrayrandomize(level.players);

    foreach(player in a_players) {
      var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(#"hash_9f015df2aa505095");

      if(var_db75d3de862ce072) {
        return;
      }
    }

    foreach(player in a_players) {
      var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(#"hash_9f015df2aa505095", #"hash_5212ed7ec42f115a");

      if(var_db75d3de862ce072) {
        return;
      }
    }
  }
}

function function_15a8e8376444928e(sparams) {
  player = sparams.victim ?? self;

  if(arraycontains(level.var_a1ec83b385e3b000, player)) {
    level.var_a1ec83b385e3b000 = arrayremove(level.var_a1ec83b385e3b000, player);
  }

  if(level.var_a1ec83b385e3b000.size == 0 && level.var_212b532b587fd4cd != level.var_2b5fa68e6a533218.var_9569ed39e1646d45.angles) {
    level.var_2b5fa68e6a533218.var_9569ed39e1646d45 rotateTo(level.var_212b532b587fd4cd, 0.1);
    level thread function_51f12524c830dd09();

    if(level.var_f73f3bdb090ed79) {
      level.var_f73f3bdb090ed79 = 0;
      level.var_2b5fa68e6a533218.var_9569ed39e1646d45 stoploopsound();
      level.var_2b5fa68e6a533218.var_9569ed39e1646d45 playSound(#"hash_38701b9cf37e8b93");
    }
  }
}

function private function_25bd9f7ae6026d2(item, flag) {
  if(flag) {
    level utility::flag_wait("rt_tme_sbls_spawned");
    self.var_c62d300b95955020.linkedparent notify(#"stop_curve");
    self.var_c62d300b95955020.linkedparent notify(#"stop_pathing");
    self.var_c62d300b95955020 utility::function_32b24db3127bff40("body", "hide");
    return;
  }

  if(!self.sbl && self.var_c62d300b95955020.linkedparent && !level utility::flag("no_tme")) {
    level utility::flag_wait("rt_tme_sbls_spawned");
    self.var_c62d300b95955020.linkedparent notify(#"stop_curve");
    self.var_c62d300b95955020.linkedparent notify(#"hash_e661f1eb81919568");
    self.var_c62d300b95955020 utility::function_32b24db3127bff40("body", "pathing");
    self.var_c62d300b95955020.linkedparent moveTo(level.var_2b5fa68e6a533218.var_898dc8ebeafff41c, 1, 1);
    wait 1.025;
    self.var_c62d300b95955020.linkedparent utility::follow_spiral(15, 45, (0, 0, 1), 45, 3, level.var_2b5fa68e6a533218.var_898dc8ebeafff41c, 3);
    path_array = [self.var_c62d300b95955020.linkedparent.origin, self.origin];
    self.var_c62d300b95955020.linkedparent utility::function_2159dd4196ff4b81(path_array, 1.5, 1, 1, 1, 1, 0.2);
    self.var_c62d300b95955020 utility::function_32b24db3127bff40("body", "hide");
  }

  if(!flag) {
    level utility::flag_wait("rt_tme_sbls_spawned");
    self.var_c62d300b95955020.linkedparent notify(#"stop_curve");
    self.var_c62d300b95955020.linkedparent notify(#"stop_pathing");
    self.var_c62d300b95955020 utility::function_32b24db3127bff40("body", "hide");
    var_e9f4068e48e8e8e = self;
    spawnoptions = common_item::function_bc5ff2958b71a708(var_e9f4068e48e8e8e.origin, var_e9f4068e48e8e8e.angles);
    spawnoptions.var_fd47e835523b473f = 1;
    spawnoptions.dropradiusscale = 0;
    spawnoptions.critical = 1;
    self.sbl = common_item::function_61c2c0251e742ffd(item, 1, spawnoptions);
    self.sbl.disable_dragged = 1;
  }
}

function private function_a7c97c1f5482a147(player) {
  if(!level.var_2b5fa68e6a533218 utility::ent_flag("rt_item_1_collected")) {
    level.var_2b5fa68e6a533218 utility::ent_flag_set("rt_item_1_collected");
    level.var_2b5fa68e6a533218.var_de842018558c1466.sbl = spawnscriptable(%"zm_sat_firefly_mq_rc", level.var_2b5fa68e6a533218.var_de842018558c1466.origin, level.var_2b5fa68e6a533218.var_de842018558c1466.angles);
    level.var_2b5fa68e6a533218.var_de842018558c1466.sbl setscriptablepartstate("rc_b", "visible");
    level.var_2b5fa68e6a533218.var_de842018558c1466.sbl setscriptablepartstate("audio", "default");
    var_7ea8519f47a09d18 = level zm_sat_firefly::function_24006873400b7a8() ? "rc_b_ping" : "off";
    level.var_2b5fa68e6a533218.var_de842018558c1466.sbl setscriptablepartstate("ping", var_7ea8519f47a09d18);
    zm_quest::function_b57dfe9625966b0b(#"ritual", 0, #"hash_9acbcab92c8fe8f2", 1);
    zm_quest::function_55fa563df88a2834(#"ritual", #"hash_9acbcab92c8fe8f2", 1, player);
    thread function_1007da3875deb276(player, "pick_up_head", "pick_up_head_response", 30, "rt_item");
    level.var_2b5fa68e6a533218.var_4e5b08d3ee427851 = spawnscriptable(%"zm_sat_firefly_mq_rc", level.var_2b5fa68e6a533218.var_de842018558c1466.origin + (0, 0, 50), level.var_2b5fa68e6a533218.var_de842018558c1466.angles);
    var_87976ac560cb18e6 = level zm_sat_firefly::function_24006873400b7a8() ? "on_visable_rt_1" : "st_visable_rt_1";
    level.var_2b5fa68e6a533218.var_4e5b08d3ee427851 setscriptablepartstate("interact_rc_1", var_87976ac560cb18e6);
    level.var_2b5fa68e6a533218.var_4e5b08d3ee427851 scriptable::scriptable_addusedcallbackbypart("interact_rc_1", &function_a7117b7813b261b0);
    level thread function_51f12524c830dd09();
  }
}

function private function_834050021a3b54a2(player) {
  if(!level.var_2b5fa68e6a533218 utility::ent_flag("rt_item_2_collected")) {
    level.var_2b5fa68e6a533218 utility::ent_flag_set("rt_item_2_collected");
    level.var_2b5fa68e6a533218.var_de841f18558c1233.sbl = spawnscriptable(%"zm_sat_firefly_mq_rc", level.var_2b5fa68e6a533218.var_de841f18558c1233.origin, level.var_2b5fa68e6a533218.var_de841f18558c1233.angles);
    level.var_2b5fa68e6a533218.var_de841f18558c1233.sbl setscriptablepartstate("rc_m", "visible");
    level.var_2b5fa68e6a533218.var_de841f18558c1233.sbl setscriptablepartstate("audio", "default");
    var_7ea8519f47a09d18 = level zm_sat_firefly::function_24006873400b7a8() ? "rc_m_ping" : "off";
    level.var_2b5fa68e6a533218.var_de841f18558c1233.sbl setscriptablepartstate("ping", var_7ea8519f47a09d18);
    zm_quest::function_b57dfe9625966b0b(#"ritual", 0, #"hash_9acbc9b92c8fe73f", 1);
    zm_quest::function_55fa563df88a2834(#"ritual", #"hash_9acbc9b92c8fe73f", 1, player);
    thread function_1007da3875deb276(player, "pick_up_mask", "pick_up_mask_response", 30, "rt_item");
    level.var_2b5fa68e6a533218.var_f05f94c5e1dfa1c4 = spawnscriptable(%"zm_sat_firefly_mq_rc", level.var_2b5fa68e6a533218.var_de841f18558c1233.origin + (0, 0, 50), level.var_2b5fa68e6a533218.var_de841f18558c1233.angles);
    var_5096a5df4a62a4d1 = level zm_sat_firefly::function_24006873400b7a8() ? "on_visable_rt_2" : "st_visable_rt_2";
    level.var_2b5fa68e6a533218.var_f05f94c5e1dfa1c4 setscriptablepartstate("interact_rc_2", var_5096a5df4a62a4d1);
    level.var_2b5fa68e6a533218.var_f05f94c5e1dfa1c4 scriptable::scriptable_addusedcallbackbypart("interact_rc_2", &function_a7117b7813b261b0);
    level thread function_51f12524c830dd09();
  }
}

function private function_cd839ef2d57e8d2d(player) {
  if(!level.var_2b5fa68e6a533218 utility::ent_flag("rt_item_3_collected")) {
    level.var_2b5fa68e6a533218 utility::ent_flag_set("rt_item_3_collected");
    level.var_2b5fa68e6a533218.var_de841e18558c1000.sbl = spawnscriptable(%"zm_sat_firefly_mq_rc", level.var_2b5fa68e6a533218.var_de841e18558c1000.origin, level.var_2b5fa68e6a533218.var_de841e18558c1000.angles);
    level.var_2b5fa68e6a533218.var_de841e18558c1000.sbl setscriptablepartstate("rc_w", "visible");
    level.var_2b5fa68e6a533218.var_de841e18558c1000.sbl setscriptablepartstate("audio", "default");
    var_7ea8519f47a09d18 = level zm_sat_firefly::function_24006873400b7a8() ? "rc_w_ping" : "off";
    level.var_2b5fa68e6a533218.var_de841e18558c1000.sbl setscriptablepartstate("ping", var_7ea8519f47a09d18);
    zm_quest::function_b57dfe9625966b0b(#"ritual", 0, #"hash_9acbc8b92c8fe58c", 1);
    zm_quest::function_55fa563df88a2834(#"ritual", #"hash_9acbc8b92c8fe58c", 1, player);
    thread function_1007da3875deb276(player, "pick_up_goblet", "pick_up_goblet_response", 30, "rt_item");
    level.var_2b5fa68e6a533218.var_ded52789b883e433 = spawnscriptable(%"zm_sat_firefly_mq_rc", level.var_2b5fa68e6a533218.var_de841e18558c1000.origin + (0, 0, 50), level.var_2b5fa68e6a533218.var_de841e18558c1000.angles);
    var_8492870c3b841184 = level zm_sat_firefly::function_24006873400b7a8() ? "on_visable_rt_3" : "st_visable_rt_3";
    level.var_2b5fa68e6a533218.var_ded52789b883e433 setscriptablepartstate("interact_rc_3", var_8492870c3b841184);
    level.var_2b5fa68e6a533218.var_ded52789b883e433 scriptable::scriptable_addusedcallbackbypart("interact_rc_3", &function_a7117b7813b261b0);
    level thread function_51f12524c830dd09();
  }
}

function private function_41350fde921f6048(player) {
  if(!level.var_2b5fa68e6a533218 utility::ent_flag("rt_item_4_collected")) {
    level.var_2b5fa68e6a533218 utility::ent_flag_set("rt_item_4_collected");
    level.var_2b5fa68e6a533218.var_de842518558c1f65.sbl = spawnscriptable(%"zm_sat_firefly_mq_rc", level.var_2b5fa68e6a533218.var_de842518558c1f65.origin, level.var_2b5fa68e6a533218.var_de842518558c1f65.angles);
    level.var_2b5fa68e6a533218.var_de842518558c1f65.sbl setscriptablepartstate("rc_r", "visible");
    level.var_2b5fa68e6a533218.var_de842518558c1f65.sbl setscriptablepartstate("audio", "default");
    var_7ea8519f47a09d18 = level zm_sat_firefly::function_24006873400b7a8() ? "rc_r_ping" : "off";
    level.var_2b5fa68e6a533218.var_de842518558c1f65.sbl setscriptablepartstate("ping", var_7ea8519f47a09d18);
    zm_quest::function_b57dfe9625966b0b(#"ritual", 0, #"hash_9acbc7b92c8fe3d9", 1);
    zm_quest::function_55fa563df88a2834(#"ritual", #"hash_9acbc7b92c8fe3d9", 1, player);
    thread function_1007da3875deb276(player, "pick_up_razor", "pick_up_razor_response", 30, "rt_item");
    level.var_2b5fa68e6a533218.var_938dbd62de96e0d6 = spawnscriptable(%"zm_sat_firefly_mq_rc", level.var_2b5fa68e6a533218.var_de842518558c1f65.origin + (0, 0, 50), level.var_2b5fa68e6a533218.var_de842518558c1f65.angles);
    var_672e0a8c431b48c7 = level zm_sat_firefly::function_24006873400b7a8() ? "on_visable_rt_4" : "st_visable_rt_4";
    level.var_2b5fa68e6a533218.var_938dbd62de96e0d6 setscriptablepartstate("interact_rc_4", var_672e0a8c431b48c7);
    level.var_2b5fa68e6a533218.var_938dbd62de96e0d6 scriptable::scriptable_addusedcallbackbypart("interact_rc_4", &function_a7117b7813b261b0);
    level thread function_51f12524c830dd09();
  }
}

function private function_a7117b7813b261b0(instance, part, state, user, bautouse, usestring) {
  instance setscriptablepartstate(part, "off");
  level.var_db53d39d8f26eea6[level.var_db53d39d8f26eea6.size] = instance;
  level thread function_51f12524c830dd09();

  switch (part) {
    case #"hash_bbfa264dc4ecdc3c":
      var_bf4c981702519794 = utility::getStruct("s_rt_i_loc_4", "targetname");
      level.var_5af8c23741005f0e = spawnscriptable(%"sat_zm_firefly_mq_r_r", var_bf4c981702519794.origin, var_bf4c981702519794.angles);
      level.var_5af8c23741005f0e setscriptablepartstate("anim", "intro_pose");
      level.var_5af8c23741005f0e setscriptablepartstate("vfx", "on");
      level.var_2b5fa68e6a533218.var_de842518558c1f65.sbl setscriptablepartstate("rc_r", "active");
      level.var_f5c5a92c500e3a8 = utility::spawn_model("tag_origin", level.var_5af8c23741005f0e.origin, level.var_5af8c23741005f0e.angles);
      waitframe();
      level.var_5af8c23741005f0e utility::scriptable_setparententity(level.var_f5c5a92c500e3a8);
      level.var_5af8c23741005f0e.var_9357a8136499cba4 = var_bf4c981702519794.origin;
      level.var_5af8c23741005f0e.starting_angles = var_bf4c981702519794.angles;
      level.var_2b5fa68e6a533218.var_de842518558c1f65.sbl setscriptablepartstate("audio", "item_placed");
      level.var_68b2b7caa40294f2[level.var_68b2b7caa40294f2.size] = level.var_5af8c23741005f0e;
      level.var_2b5fa68e6a533218.var_2f36aceb98cdb0af = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_2f36aceb98cdb0af, 5);
      level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_100cd5e55825b63b", level.var_2b5fa68e6a533218.var_2f36aceb98cdb0af);
      break;
    case #"hash_bbfa254dc4ecdaa9":
      var_bf4c851702516dcb = utility::getStruct("s_rt_i_loc_3", "targetname");
      level.var_9f6da3cc8f183d5b = spawnscriptable(%"sat_zm_firefly_mq_r_g", var_bf4c851702516dcb.origin, var_bf4c851702516dcb.angles);
      level.var_9f6da3cc8f183d5b setscriptablepartstate("anim", "intro_pose");
      level.var_9f6da3cc8f183d5b setscriptablepartstate("vfx", "on");
      level.var_2b5fa68e6a533218.var_de841e18558c1000.sbl setscriptablepartstate("rc_w", "active");
      level.var_32df94767768d511 = utility::spawn_model("tag_origin", level.var_9f6da3cc8f183d5b.origin, level.var_9f6da3cc8f183d5b.angles);
      waitframe();
      level.var_9f6da3cc8f183d5b utility::scriptable_setparententity(level.var_32df94767768d511);
      level.var_9f6da3cc8f183d5b.var_9357a8136499cba4 = var_bf4c851702516dcb.origin;
      level.var_9f6da3cc8f183d5b.starting_angles = var_bf4c851702516dcb.angles;
      level.var_2b5fa68e6a533218.var_de841e18558c1000.sbl setscriptablepartstate("audio", "item_placed");
      level.var_68b2b7caa40294f2[level.var_68b2b7caa40294f2.size] = level.var_9f6da3cc8f183d5b;
      level.var_2b5fa68e6a533218.var_2f36aceb98cdb0af = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_2f36aceb98cdb0af, 4);
      level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_100cd5e55825b63b", level.var_2b5fa68e6a533218.var_2f36aceb98cdb0af);
      break;
    case #"hash_bbfa244dc4ecd916":
      var_bf4c7f1702516099 = utility::getStruct("s_rt_i_loc_2", "targetname");
      level.var_7c90c8b857eb7e46 = spawnscriptable(%"sat_zm_firefly_mq_r_m", var_bf4c7f1702516099.origin, var_bf4c7f1702516099.angles);
      level.var_7c90c8b857eb7e46 setscriptablepartstate("anim", "intro_pose");
      level.var_7c90c8b857eb7e46 setscriptablepartstate("vfx", "on");
      level.var_2b5fa68e6a533218.var_de841f18558c1233.sbl setscriptablepartstate("rc_m", "active");
      level.var_ba11de82dd667d10 = utility::spawn_model("tag_origin", level.var_7c90c8b857eb7e46.origin, level.var_7c90c8b857eb7e46.angles);
      waitframe();
      level.var_7c90c8b857eb7e46 utility::scriptable_setparententity(level.var_ba11de82dd667d10);
      level.var_7c90c8b857eb7e46.var_9357a8136499cba4 = var_bf4c7f1702516099.origin;
      level.var_7c90c8b857eb7e46.starting_angles = var_bf4c7f1702516099.angles;
      level.var_2b5fa68e6a533218.var_de841f18558c1233.sbl setscriptablepartstate("audio", "item_placed");
      level.var_68b2b7caa40294f2[level.var_68b2b7caa40294f2.size] = level.var_7c90c8b857eb7e46;
      level.var_2b5fa68e6a533218.var_2f36aceb98cdb0af = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_2f36aceb98cdb0af, 3);
      level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_100cd5e55825b63b", level.var_2b5fa68e6a533218.var_2f36aceb98cdb0af);
      break;
    case #"hash_bbfa234dc4ecd783":
      var_bf4c881702517464 = utility::getStruct("s_rt_i_loc_1", "targetname");
      level.var_8cb93b1484679ab4 = spawnscriptable("sat_zm_firefly_mq_r_b", var_bf4c881702517464.origin, var_bf4c881702517464.angles);
      level.var_8cb93b1484679ab4 setscriptablepartstate("anim", "intro_pose");
      level.var_8cb93b1484679ab4 setscriptablepartstate("vfx", "on");
      level.var_2b5fa68e6a533218.var_de842018558c1466.sbl setscriptablepartstate("rc_b", "active");
      level.var_2a618cd6835f0f46 = utility::spawn_model("tag_origin", level.var_8cb93b1484679ab4.origin, level.var_8cb93b1484679ab4.angles);
      waitframe();
      level.var_8cb93b1484679ab4 utility::scriptable_setparententity(level.var_2a618cd6835f0f46);
      level.var_8cb93b1484679ab4.var_9357a8136499cba4 = var_bf4c881702517464.origin;
      level.var_8cb93b1484679ab4.starting_angles = var_bf4c881702517464.angles;
      level.var_2b5fa68e6a533218.var_de842018558c1466.sbl setscriptablepartstate("audio", "item_placed");
      level.var_68b2b7caa40294f2[level.var_68b2b7caa40294f2.size] = level.var_8cb93b1484679ab4;
      level.var_2b5fa68e6a533218.var_2f36aceb98cdb0af = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_2f36aceb98cdb0af, 2);
      level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_100cd5e55825b63b", level.var_2b5fa68e6a533218.var_2f36aceb98cdb0af);
      break;
  }

  if(level.var_68b2b7caa40294f2.size == 4) {
    foreach(item in level.var_68b2b7caa40294f2) {
      item setscriptablepartstate("anim", "intro");
    }

    level.var_2b5fa68e6a533218.var_d6b80ced7b65f870 = spawnscriptable(%"zm_sat_firefly_mq_rc", instance.origin + (0, 0, 25), instance.angles);
    var_58a4bebd7e076b37 = level zm_sat_firefly::function_24006873400b7a8() ? "on_visable_rt_trial" : "st_visable_rt_trial";
    level.var_2b5fa68e6a533218.var_d6b80ced7b65f870 setscriptablepartstate("interact_rt_trial", var_58a4bebd7e076b37);
    level.var_2b5fa68e6a533218.var_d6b80ced7b65f870 scriptable::scriptable_addusedcallbackbypart("interact_rt_trial", &function_9d7f338bea4a1634);
    level thread function_51f12524c830dd09();
  }
}

function private function_9d7f338bea4a1634(instance, part, state, user, bautouse, usestring) {
  instance setscriptablepartstate(part, "off");

  foreach(player in level.players) {
    zonename = player zone_manager::get_current_zone();

    if(arraycontains(["zone_farm", "zone_farm_house", "zone_farm_barn", "zone_farm_garage", "zone_farm_cellar", "zone_farm_road", "zone_farm_gate", "zone_farm_rear", "zone_farm_close_to_sunken", "zone_farm_close_to_tower"], zonename.script_zone_name)) {
      player playlocalsound(#"hash_2125bffc03127285");
      level musicbank_utility::function_5aca66c390aa347d(player, #"hash_649d3177969ffc6");
    }
  }

  level thread function_76edbb488fd7c887();
  level thread function_63738c201e7386e6();
  level thread defend_timer();
  level thread function_cc06ffe65806d316();
  level utility::flag_set("rt_trial_started");
  level notify(#"rt_trial_started");
  level.var_2b5fa68e6a533218.var_d6b80ced7b65f870 scriptable::function_369a834929711390("interact_rt_trial", &function_9d7f338bea4a1634);
  quest_ref = function_dc6a8903cbb1d35a() ? #"hash_1e69a942eb882c54" : #"sat_zm_quest_firefly_ui";

  if(quest_ref == #"sat_zm_quest_firefly_ui") {
    if(level.var_2b5fa68e6a533218.var_f2b547d6a287fbb6) {
      level thread function_bfbfce5dc21fb78d();
    } else {
      level.var_2b5fa68e6a533218.var_f2b547d6a287fbb6 = #"hash_50883e8403ecf4a7";
      level zm_quest::function_fba942a1cfd85f5d(1, 1, #"sat_zm_quest_firefly_ui", #"hash_50883e8403ecf4a7");
      level zm_quest::function_fb3af5600f6a9441(2, 1, #"sat_zm_quest_firefly_ui", #"hash_50883e8403ecf4a7");
    }
  }

  level thread function_51f12524c830dd09();

  if(function_dc6a8903cbb1d35a() && zm_quest::function_878e500f7d327f32(#"firefly_mq", #"hash_4c25b1fbd9b6e496").completed && zm_quest::function_878e500f7d327f32(#"firefly_mq", #"hash_42ce0ef6b3f2cf17").completed || level.var_2b5fa68e6a533218.var_f2b547d6a287fbb6 == #"hash_50883e8403ecf4a7") {
    wait 1;
    level zm_quest::function_9f49b2a045ece8ae(30, 1, quest_ref, #"hash_50883e8403ecf4a7");
    level zm_quest::function_612a9ad0db22c29c(75000, 1, quest_ref, #"hash_50883e8403ecf4a7");
  }
}

function private function_bfbfce5dc21fb78d() {
  level endon(#"game_ended");
  level endon(#"rt_encounter_failure");
  level endon(#"hash_2e9f51d6eed522e5");

  while(level.var_2b5fa68e6a533218.var_f2b547d6a287fbb6) {
    wait 1;
  }

  wait 1;
  level.var_2b5fa68e6a533218.var_f2b547d6a287fbb6 = #"hash_50883e8403ecf4a7";
  level zm_quest::function_fba942a1cfd85f5d(1, 1, #"sat_zm_quest_firefly_ui", #"hash_50883e8403ecf4a7");
  level zm_quest::function_fb3af5600f6a9441(2, 1, #"sat_zm_quest_firefly_ui", #"hash_50883e8403ecf4a7");
  level zm_quest::function_9f49b2a045ece8ae(30, 1, #"sat_zm_quest_firefly_ui", #"hash_50883e8403ecf4a7");
  level zm_quest::function_612a9ad0db22c29c(level.var_2b5fa68e6a533218.var_5c68d2161d372b58 * 1000, 1, #"sat_zm_quest_firefly_ui", #"hash_50883e8403ecf4a7");
}

function function_cc06ffe65806d316() {
  if(!level.var_2b5fa68e6a533218.var_4b25e80f6ee62b44) {
    level.var_2b5fa68e6a533218.var_4b25e80f6ee62b44 = 1;
    overlord::playevent(#"hash_5a4955666e4ba96e", level.players);
  }
}

function private defend_timer() {
  level endon(#"rt_encounter_failure");
  level endon(#"hash_2e9f51d6eed522e5");
  var_c9ae47efdea43238 = 75;
  var_427b3d2c2f8fb546 = utility::function_6f5d2e1f1ff70482(gettime());

  do {
    wait 1;
    time_passed = utility::function_6f5d2e1f1ff70482(gettime()) - var_427b3d2c2f8fb546;
    level.var_2b5fa68e6a533218.var_5c68d2161d372b58 = var_c9ae47efdea43238 - time_passed;
  }
  while(time_passed < var_c9ae47efdea43238);

  if(level utility::flag("rt_encounter_failure")) {
    return;
  }

  level utility::flag_set("rt_complete");
  level utility::flag_set("rt_ui_complete");

  foreach(player in level.players) {
    zonename = player zone_manager::get_current_zone();

    if(arraycontains(["zone_farm", "zone_farm_house", "zone_farm_barn", "zone_farm_garage", "zone_farm_cellar", "zone_farm_road", "zone_farm_gate", "zone_farm_rear", "zone_farm_close_to_sunken", "zone_farm_close_to_tower"], zonename.script_zone_name)) {
      player playlocalsound(#"hash_666b64e7557da10c");
      level musicbank_utility::function_5aca66c390aa347d(player, #"hash_404cb80acbd9291b");
      continue;
    }

    level musicbank_utility::function_4f253fd35ec68cbc(player, #"hash_649d3177969ffc6");
  }

  function_2e9e44b3f7f036b();
  level notify(#"hash_2e9f51d6eed522e5");
}

function private function_76edbb488fd7c887() {
  level.var_2b5fa68e6a533218.var_f50009c65a8eac1c = 30;
  level.var_5af8c23741005f0e.linkedparent.attractor = zombie_attractor_manager::add_attractor(level.var_5af8c23741005f0e.linkedparent, 1, 1000, 1, undefined, &function_99fb0b5303877adf);
  zombie_attractor_manager::function_1497469a46932be2(level.var_5af8c23741005f0e.linkedparent.attractor, level.var_5af8c23741005f0e.origin, level.var_5af8c23741005f0e.angles, 75, 4);
  zombie_attractor_manager::function_4c34b0f066a9d9fe(level.var_5af8c23741005f0e.linkedparent.attractor, 360);
  zombie_attractor_manager::function_a2aab3762aaa055f(level.var_5af8c23741005f0e.linkedparent.attractor, level.var_5af8c23741005f0e.origin + (0, 0, 25), (40, 40, 75), level.var_5af8c23741005f0e.angles);
  level.var_5af8c23741005f0e.linkedparent.var_35bfccb17eb9f515 = 0;
  level.var_5af8c23741005f0e.linkedparent setCanDamage(1);
  level.var_5af8c23741005f0e.linkedparent thread function_e178b741508bf2f0();
  level.var_ce3bf6f569913dd2 = createnavobstaclebybounds(level.var_5af8c23741005f0e.origin, (35, 35, 35), level.var_5af8c23741005f0e.angles);
  level.var_5af8c23741005f0e.linkedparent moveTo(level.var_5af8c23741005f0e.origin + (0, 0, 75), 45);
  level.var_5af8c23741005f0e setscriptablepartstate("anim", "loop");
  level.var_5af8c23741005f0e.var_e0b96ebe104c55de = level.var_2b5fa68e6a533218.var_de842518558c1f65.sbl;
  level.var_5af8c23741005f0e.var_e0b96ebe104c55de.part = "rc_r";
  level.var_5af8c23741005f0e.var_e0b96ebe104c55de setscriptablepartstate("audio", "ritual_start");
  level.var_8cb93b1484679ab4.linkedparent.attractor = zombie_attractor_manager::add_attractor(level.var_8cb93b1484679ab4.linkedparent, 1, 1000, 1, undefined, &function_99fb0b5303877adf);
  zombie_attractor_manager::function_1497469a46932be2(level.var_8cb93b1484679ab4.linkedparent.attractor, level.var_8cb93b1484679ab4.origin, level.var_8cb93b1484679ab4.angles, 75, 4);
  zombie_attractor_manager::function_4c34b0f066a9d9fe(level.var_8cb93b1484679ab4.linkedparent.attractor, 360);
  zombie_attractor_manager::function_a2aab3762aaa055f(level.var_8cb93b1484679ab4.linkedparent.attractor, level.var_8cb93b1484679ab4.origin + (0, 0, 25), (40, 40, 75), level.var_8cb93b1484679ab4.angles);
  level.var_8cb93b1484679ab4.linkedparent.var_35bfccb17eb9f515 = 0;
  level.var_8cb93b1484679ab4.linkedparent thread function_e178b741508bf2f0();
  level.var_1e19cd77076ce240 = createnavobstaclebybounds(level.var_8cb93b1484679ab4.origin, (35, 35, 35), level.var_8cb93b1484679ab4.angles);
  level.var_8cb93b1484679ab4.linkedparent moveTo(level.var_8cb93b1484679ab4.origin + (0, 0, 75), 45);
  level.var_8cb93b1484679ab4 setscriptablepartstate("anim", "loop");
  level.var_8cb93b1484679ab4.var_e0b96ebe104c55de = level.var_2b5fa68e6a533218.var_de842018558c1466.sbl;
  level.var_8cb93b1484679ab4.var_e0b96ebe104c55de.part = "rc_b";
  level.var_8cb93b1484679ab4.var_e0b96ebe104c55de setscriptablepartstate("audio", "ritual_start");
  level.var_9f6da3cc8f183d5b.linkedparent.attractor = zombie_attractor_manager::add_attractor(level.var_9f6da3cc8f183d5b.linkedparent, 1, 1000, 1, undefined, &function_99fb0b5303877adf);
  zombie_attractor_manager::function_1497469a46932be2(level.var_9f6da3cc8f183d5b.linkedparent.attractor, level.var_9f6da3cc8f183d5b.origin, level.var_9f6da3cc8f183d5b.angles, 75, 4);
  zombie_attractor_manager::function_4c34b0f066a9d9fe(level.var_9f6da3cc8f183d5b.linkedparent.attractor, 360);
  zombie_attractor_manager::function_a2aab3762aaa055f(level.var_9f6da3cc8f183d5b.linkedparent.attractor, level.var_9f6da3cc8f183d5b.origin + (0, 0, 25), (40, 40, 75), level.var_9f6da3cc8f183d5b.angles);
  level.var_9f6da3cc8f183d5b.linkedparent.var_35bfccb17eb9f515 = 0;
  level.var_9f6da3cc8f183d5b.linkedparent setCanDamage(1);
  level.var_9f6da3cc8f183d5b.linkedparent thread function_e178b741508bf2f0();
  level.var_205095285d61180d = createnavobstaclebybounds(level.var_9f6da3cc8f183d5b.origin, (35, 35, 35), level.var_9f6da3cc8f183d5b.angles);
  level.var_9f6da3cc8f183d5b.linkedparent moveTo(level.var_9f6da3cc8f183d5b.origin + (0, 0, 75), 45);
  level.var_9f6da3cc8f183d5b setscriptablepartstate("anim", "loop");
  level.var_9f6da3cc8f183d5b.var_e0b96ebe104c55de = level.var_2b5fa68e6a533218.var_de841e18558c1000.sbl;
  level.var_9f6da3cc8f183d5b.var_e0b96ebe104c55de.part = "rc_w";
  level.var_9f6da3cc8f183d5b.var_e0b96ebe104c55de setscriptablepartstate("audio", "ritual_start");
  level.var_7c90c8b857eb7e46.linkedparent.attractor = zombie_attractor_manager::add_attractor(level.var_7c90c8b857eb7e46.linkedparent, 1, 1000, 1, undefined, &function_99fb0b5303877adf);
  zombie_attractor_manager::function_1497469a46932be2(level.var_7c90c8b857eb7e46.linkedparent.attractor, level.var_7c90c8b857eb7e46.origin, level.var_7c90c8b857eb7e46.angles, 75, 4);
  zombie_attractor_manager::function_4c34b0f066a9d9fe(level.var_7c90c8b857eb7e46.linkedparent.attractor, 360);
  zombie_attractor_manager::function_a2aab3762aaa055f(level.var_7c90c8b857eb7e46.linkedparent.attractor, level.var_7c90c8b857eb7e46.origin + (0, 0, 25), (40, 40, 75), level.var_7c90c8b857eb7e46.angles);
  level.var_7c90c8b857eb7e46.linkedparent.var_35bfccb17eb9f515 = 0;
  level.var_7c90c8b857eb7e46.linkedparent setCanDamage(1);
  level.var_7c90c8b857eb7e46.linkedparent thread function_e178b741508bf2f0();
  level.var_e5ba184f1c45deca = createnavobstaclebybounds(level.var_7c90c8b857eb7e46.origin, (35, 35, 35), level.var_7c90c8b857eb7e46.angles);
  level.var_7c90c8b857eb7e46.linkedparent moveTo(level.var_7c90c8b857eb7e46.origin + (0, 0, 75), 45);
  level.var_7c90c8b857eb7e46 setscriptablepartstate("anim", "loop");
  level.var_7c90c8b857eb7e46.var_e0b96ebe104c55de = level.var_2b5fa68e6a533218.var_de841f18558c1233.sbl;
  level.var_7c90c8b857eb7e46.var_e0b96ebe104c55de.part = "rc_m";
  level.var_7c90c8b857eb7e46.var_e0b96ebe104c55de setscriptablepartstate("audio", "ritual_start");
}

function private function_e178b741508bf2f0(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  level endon(#"rt_encounter_failure");
  level endon(#"hash_2e9f51d6eed522e5");
  level.var_2b5fa68e6a533218.var_f3f92c86a947d7b8 = 0;

  while(isDefined(self.attractor)) {
    self waittill(#"damage", damage, attacker);

    if(isPlayer(attacker)) {
      continue;
    }

    if(self.var_35bfccb17eb9f515 < 30) {
      self.var_35bfccb17eb9f515++;
      level.var_2b5fa68e6a533218.var_f50009c65a8eac1c = self.var_35bfccb17eb9f515;
      var_50c4e18722712d3e = 30 - level.var_2b5fa68e6a533218.var_f50009c65a8eac1c;
      var_50c4e18722712d3e = clamp(var_50c4e18722712d3e, 0, 30);

      if(function_dc6a8903cbb1d35a() || level.var_2b5fa68e6a533218.var_f2b547d6a287fbb6 == #"hash_50883e8403ecf4a7") {
        if(self.var_35bfccb17eb9f515 > level.var_2b5fa68e6a533218.var_f3f92c86a947d7b8) {
          level.var_2b5fa68e6a533218.var_f3f92c86a947d7b8 = self.var_35bfccb17eb9f515;
          quest_ref = level zm_sat_firefly::function_24006873400b7a8() && level.var_cef21da19561e27d ? #"hash_1e69a942eb882c54" : #"sat_zm_quest_firefly_ui";
          level zm_quest::function_9f49b2a045ece8ae(var_50c4e18722712d3e, 1, quest_ref, #"hash_50883e8403ecf4a7");
        }
      }
    }

    if(self.var_35bfccb17eb9f515 >= 30) {
      level thread function_2e9e44b3f7f036b();
      self.linkedchildren[0].var_e0b96ebe104c55de setscriptablepartstate(self.linkedchildren[0].var_e0b96ebe104c55de.part, "failed");
      function_ddb4f2afd5c01d25(self);

      foreach(player in level.players) {
        zonename = player zone_manager::get_current_zone();

        if(zonename && arraycontains(["zone_farm", "zone_farm_house", "zone_farm_barn", "zone_farm_garage", "zone_farm_cellar", "zone_farm_road", "zone_farm_gate", "zone_farm_rear", "zone_farm_close_to_sunken", "zone_farm_close_to_tower"], zonename.script_zone_name)) {
          player playlocalsound(#"hash_62ce73c759a0c3bd");
          level musicbank_utility::function_5aca66c390aa347d(player, #"hash_563ad6b7af631b26");
          continue;
        }

        level musicbank_utility::function_4f253fd35ec68cbc(player, #"hash_649d3177969ffc6");
      }

      level notify(#"rt_encounter_failure");
      break;
    }
  }
}

function private function_99fb0b5303877adf(attractor, zombie) {
  level endon(#"rt_encounter_failure");
  level endon(#"hash_2e9f51d6eed522e5");

  if(level utility::flag("rt_encounter_failure")) {
    return false;
  }

  if(zombie.subclass == "zombie_callisto" || zombie.subclass == "zombie_callisto_hvt") {
    return false;
  }

  if(!isDefined(level.var_7c90c8b857eb7e46.linkedparent.attractor)) {
    return false;
  }

  if(!isDefined(level.var_8cb93b1484679ab4.linkedparent.attractor)) {
    return false;
  }

  if(!isDefined(level.var_5af8c23741005f0e.linkedparent.attractor)) {
    return false;
  }

  if(!isDefined(level.var_9f6da3cc8f183d5b.linkedparent.attractor)) {
    return false;
  }

  return true;
}

function private function_63738c201e7386e6() {
  level endon(#"game_ended");
  level endon(#"rt_encounter_failure");
  level endon(#"hash_2e9f51d6eed522e5");
  var_215e83170a169367 = ["zombie_base", "zombie_base_armored_light", "zombie_base_armored_heavy"];
  a_spawn_locs = zone_spawner::function_20c574a6ba7cc5c6(["zone_farm", "zone_farm_house", "zone_farm_barn", "zone_farm_garage", "zone_farm_gate", "zone_farm_rear"], "zombie_base");
  zm_quest::function_97dffdc4f7e787fe(undefined, undefined, undefined, undefined, 0);
  wait 2;
  var_ca27f2becbe427c1 = function_f6e067c3dad131c6();
  var_1023ddb615d1328c = [];
  var_8f241604573c83fa = function_2ccddfbfda5c0f96();
  counter = 0;

  while(counter < var_8f241604573c83fa) {
    var_d7b3a1f33b95bf77 = zm_utility::function_922d522db5f1ceda(1, ["normal"], var_1023ddb615d1328c);

    if(var_d7b3a1f33b95bf77) {
      ai_type = utility::array_random(var_215e83170a169367);
      var_4b9e6823c50621d = utility::array_random(a_spawn_locs);
      zombie = function_a6029a0cc41a68be(ai_type, var_4b9e6823c50621d);
      counter += 1;
    } else {
      wait 1;
    }

    wait var_ca27f2becbe427c1;
  }
}

function function_2ccddfbfda5c0f96() {
  switch (level.players.size) {
    case 1:
      return 25;
    case 2:
      return 35;
    case 3:
      return 45;
    case 4:
      return 55;
  }
}

function function_f6e067c3dad131c6() {
  switch (level.players.size) {
    case 1:
      return 1.5;
    case 2:
      return 1.25;
    case 3:
      return 1;
    case 4:
      return 1;
  }
}

function private function_a6029a0cc41a68be(zombie_type, spawner) {
  level endon(#"rt_encounter_failure");
  level endon(#"hash_2e9f51d6eed522e5");

  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    round_number = zm_round_logic::function_c00961f92fc28240() + 2;
  } else {
    round_number = zm_round_logic::function_c00961f92fc28240();
  }

  zombie = agent_manager::spawn_agent(zombie_type, spawner.origin, (0, 0, 0), "team_two_hundred");

  if(isDefined(zombie) && !level utility::flag("rt_trial_failed")) {
    zombie utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
    zombie.kiastring = #"zombie_kia_mission_kill";
    zombie.no_powerups = 1;
    zombie zombie_utils::function_b9f07a39b299f9d6(round_number);
    zombie.ignore_enemy_count = 1;
    zombie.var_a13bed1ac47e1b2c = 1;
    zombie.var_52576d86e5d19ab3 = 1;
    zombie val::set("firefly_rt_encounter", "ignore_cleanup", 1);
    zombie.var_33d9fb83f023e633 = 1;
    zombie.var_43b5041135e7c790 = 1;
    zombie.nocorpse = 1;
    zombie.forceannihilate = 1;
    level.var_29cf8c224f0a42fa[level.var_29cf8c224f0a42fa.size] = zombie;

    if(isDefined(spawner.script_animation)) {
      zombie thread zone_spawner::function_ce10e453e7f7bb8e(spawner);
    }
  }
}

function private function_2e9e44b3f7f036b() {
  level utility::flag_clear("rt_trial_started");
  quest_ref = level zm_sat_firefly::function_24006873400b7a8() && level.var_cef21da19561e27d ? #"hash_1e69a942eb882c54" : #"sat_zm_quest_firefly_ui";

  if(function_dc6a8903cbb1d35a() || level.var_2b5fa68e6a533218.var_f2b547d6a287fbb6 == #"hash_50883e8403ecf4a7") {
    level zm_quest::function_9f49b2a045ece8ae(0, 1, quest_ref, #"hash_50883e8403ecf4a7");
  }

  zombie_attractor_manager::remove_attractor(level.var_7c90c8b857eb7e46.linkedparent.attractor);
  level.var_7c90c8b857eb7e46.linkedparent.attractor = undefined;
  destroynavobstacle(level.var_e5ba184f1c45deca);
  zombie_attractor_manager::remove_attractor(level.var_8cb93b1484679ab4.linkedparent.attractor);
  level.var_8cb93b1484679ab4.linkedparent.attractor = undefined;
  destroynavobstacle(level.var_1e19cd77076ce240);
  zombie_attractor_manager::remove_attractor(level.var_9f6da3cc8f183d5b.linkedparent.attractor);
  level.var_9f6da3cc8f183d5b.linkedparent.attractor = undefined;
  destroynavobstacle(level.var_205095285d61180d);
  zombie_attractor_manager::remove_attractor(level.var_5af8c23741005f0e.linkedparent.attractor);
  level.var_5af8c23741005f0e.linkedparent.attractor = undefined;
  destroynavobstacle(level.var_ce3bf6f569913dd2);

  foreach(item in level.var_68b2b7caa40294f2) {
    if(!level utility::flag("rt_complete")) {
      item setscriptablepartstate("anim", "drop");
      item.linkedparent moveTo(item.var_9357a8136499cba4, 1);
      level utility::flag_clear("rt_interact_triggered");
      level utility::flag_set("rt_trial_failed");

      if(function_dc6a8903cbb1d35a() || level.var_2b5fa68e6a533218.var_f2b547d6a287fbb6 == #"hash_50883e8403ecf4a7") {
        level zm_quest::function_fb3af5600f6a9441(3, 1, quest_ref, #"hash_50883e8403ecf4a7");

        if(level.var_2b5fa68e6a533218.var_f2b547d6a287fbb6 == #"hash_50883e8403ecf4a7") {
          level.var_2b5fa68e6a533218.var_f2b547d6a287fbb6 = undefined;
        }
      }

      level.var_2b5fa68e6a533218.var_de842018558c1466.sbl setscriptablepartstate("audio", "item_placed");
      level.var_2b5fa68e6a533218.var_de841f18558c1233.sbl setscriptablepartstate("audio", "item_placed");
      level.var_2b5fa68e6a533218.var_de841e18558c1000.sbl setscriptablepartstate("audio", "item_placed");
      level.var_2b5fa68e6a533218.var_de842518558c1f65.sbl setscriptablepartstate("audio", "item_placed");
    }
  }

  level utility::delaythread(2.5, &function_51f12524c830dd09);

  if(level utility::flag("rt_complete")) {
    if(function_dc6a8903cbb1d35a() || level.var_2b5fa68e6a533218.var_f2b547d6a287fbb6 == #"hash_50883e8403ecf4a7") {
      level zm_quest::function_fb3af5600f6a9441(4, 1, quest_ref, #"hash_50883e8403ecf4a7");

      if(level.var_2b5fa68e6a533218.var_f2b547d6a287fbb6 == #"hash_50883e8403ecf4a7") {
        level.var_2b5fa68e6a533218.var_f2b547d6a287fbb6 = undefined;
      }
    }

    level.var_2b5fa68e6a533218.var_77bb8e15d0471db0 thread function_9eeb8920fdd8157d(level.var_2b5fa68e6a533218.var_de842018558c1466.origin);
    level.var_2b5fa68e6a533218.var_77bb9115d0472449 thread function_9eeb8920fdd8157d(level.var_2b5fa68e6a533218.var_de841f18558c1233.origin);
    level.var_2b5fa68e6a533218.var_77bb9015d0472216 thread function_9eeb8920fdd8157d(level.var_2b5fa68e6a533218.var_de841e18558c1000.origin);
    level.var_2b5fa68e6a533218.var_77bb9315d04728af thread function_9eeb8920fdd8157d(level.var_2b5fa68e6a533218.var_de842518558c1f65.origin);
    level thread zm_quest::function_97dffdc4f7e787fe(undefined, undefined, undefined, undefined, 0, 0, 1);

    if(level zm_quest::function_b0a5181ebe7bb905()) {
      zm_round_spawning::function_b1aacaee86092345(1, "main_quest_pause_spawning");
    }

    level.var_5af8c23741005f0e setscriptablepartstate("model", "off");
    level.var_8cb93b1484679ab4 setscriptablepartstate("model", "off");
    level.var_9f6da3cc8f183d5b setscriptablepartstate("model", "off");
    level.var_7c90c8b857eb7e46 setscriptablepartstate("model", "off");
    level.var_5af8c23741005f0e setscriptablepartstate("vfx", "off");
    level.var_8cb93b1484679ab4 setscriptablepartstate("vfx", "off");
    level.var_9f6da3cc8f183d5b setscriptablepartstate("vfx", "off");
    level.var_7c90c8b857eb7e46 setscriptablepartstate("vfx", "off");
    level.var_2b5fa68e6a533218.var_de842018558c1466.sbl setscriptablepartstate("rc_b", "off_state");
    level.var_2b5fa68e6a533218.var_de842018558c1466.sbl setscriptablepartstate("audio", "off");
    level.var_2b5fa68e6a533218.var_de841f18558c1233.sbl setscriptablepartstate("rc_m", "off_state");
    level.var_2b5fa68e6a533218.var_de841f18558c1233.sbl setscriptablepartstate("audio", "off");
    level.var_2b5fa68e6a533218.var_de841e18558c1000.sbl setscriptablepartstate("rc_w", "off_state");
    level.var_2b5fa68e6a533218.var_de841e18558c1000.sbl setscriptablepartstate("audio", "off");
    level.var_2b5fa68e6a533218.var_de842518558c1f65.sbl setscriptablepartstate("rc_r", "off_state");
    level.var_2b5fa68e6a533218.var_de842518558c1f65.sbl setscriptablepartstate("audio", "off");
    level.var_2b5fa68e6a533218.var_ecc347ac46bbd82c++;

    foreach(player in level.players) {
      var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(#"hash_bda77eba6ad6db5e", #"bc_flavor_player_positive");

      if(var_db75d3de862ce072) {
        break;
      }
    }

    level thread function_4350df6f8255caf6();
  }
}

function function_9eeb8920fdd8157d(var_1f0eaf3c0895040a) {
  self.var_c62d300b95955020.linkedparent.origin = var_1f0eaf3c0895040a;
  wait 0.5;
  self.var_c62d300b95955020 utility::function_32b24db3127bff40("body", "ready_nohealth_white");
  wait 13;
  self.var_c62d300b95955020 thread function_51e889cea6b518fe();
}

function private function_ddb4f2afd5c01d25(item) {
  if(!isDefined(level.var_3cbaeb92671f6b9b)) {
    level.var_3cbaeb92671f6b9b = item.linkedchildren[0];
    level.var_3cbaeb92671f6b9b setscriptablepartstate("vfx", "failed");
  }

  level utility::flag_clear("recharge_in_progress");
  level utility::flag_clear("rt_ui_complete");
  level.var_2b5fa68e6a533218.var_697a9dca9b09b003 = spawnscriptable(%"zm_sat_firefly_mq_rc", level.var_3cbaeb92671f6b9b.var_9357a8136499cba4 + (0, 0, 25), level.var_3cbaeb92671f6b9b.starting_angles);
  level.var_2b5fa68e6a533218.var_697a9dca9b09b003 setscriptablepartstate("recharge_event", "on_visable_recharge");
  level.var_2b5fa68e6a533218.var_697a9dca9b09b003 scriptable::scriptable_addusedcallbackbypart("recharge_event", &function_ff9005d55b03ad17);
}

function function_ff9005d55b03ad17(instance, part, state, user, bautouse, usestring) {
  level utility::flag_clear("rt_recharge_failure");

  if(isDefined(level.var_3cbaeb92671f6b9b)) {
    level.var_3cbaeb92671f6b9b.var_e0b96ebe104c55de setscriptablepartstate(level.var_3cbaeb92671f6b9b.var_e0b96ebe104c55de.part, "failed");
  }

  level utility::flag_clear("recharge_complete");
  level utility::flag_set("recharge_in_progress");
  level utility::flag_set("rt_ui_complete");
  instance setscriptablepartstate(part, "off");
  level.var_9f6da3cc8f183d5b setscriptablepartstate("anim", "drop_pose");
  level.var_7c90c8b857eb7e46 setscriptablepartstate("anim", "drop_pose");
  level.var_8cb93b1484679ab4 setscriptablepartstate("anim", "drop_pose");
  level.var_5af8c23741005f0e setscriptablepartstate("anim", "drop_pose");
  instance scriptable::function_369a834929711390("recharge_event", &function_ff9005d55b03ad17);
  level callback::remove("on_zombie_ai_killed", &function_26b92c76dbe253b9, level.var_3cbaeb92671f6b9b.origin);
  level callback::add("on_zombie_ai_killed", &function_26b92c76dbe253b9, level.var_3cbaeb92671f6b9b.origin);
  level.var_632caaab045ae359 = 0;
  level thread function_51f12524c830dd09();

  if(function_dc6a8903cbb1d35a()) {
    level zm_quest::function_9f49b2a045ece8ae(level.var_632caaab045ae359, 1, #"hash_1e69a942eb882c54", #"hash_b99e08150dccf6aa");
  }
}

function function_26b92c76dbe253b9(params, struct) {
  level endon(#"recharge_complete");
  level endon(#"rt_recharge_failure");
  var_a92687f65c006cfb = isPlayer(params.eattacker) || isDefined(level.europa) && level.europa europa::is_activated() && isPlayer(level.europa.europa.owner);

  if(var_a92687f65c006cfb && !level utility::flag("recharge_complete")) {
    level.var_632caaab045ae359++;

    if(function_dc6a8903cbb1d35a()) {
      level zm_quest::function_9f49b2a045ece8ae(level.var_632caaab045ae359, 1, #"hash_1e69a942eb882c54", #"hash_b99e08150dccf6aa");
    }

    var_251f4e1af05f5cd3 = zone_manager::get_current_zone();

    if(isDefined(self) && isDefined(var_251f4e1af05f5cd3.zone_name) && arraycontains(["zone_farm", "zone_farm_house", "zone_farm_barn", "zone_farm_garage", "zone_farm_gate", "zone_farm_rear"], var_251f4e1af05f5cd3.zone_name)) {
      if(self.subclass == "zombie_callisto" || self.subclass == "zombie_callisto_hvt") {
        playFXOnTag(level._effect[#"hash_b8932e3c4250d7a"], self, "j_Spine1");
      } else {
        playFXOnTag(level._effect[#"hash_b8932e3c4250d7a"], self, "j_spineupper");
      }

      level thread function_53c7e7fee27e1b88(self getcentroid(), struct);
    }

    level thread function_2c010d1391e0367();
  }
}

function function_53c7e7fee27e1b88(v_start, v_end) {
  e_fx = utility::spawn_model("tag_origin", v_start);
  e_fx playSound(#"evt_mq_stp1_soul_spawn");
  e_fx playLoopSound(#"evt_mq_stp1_soul_lp");
  playFXOnTag(level._effect[#"hash_4f67e5238ad506d1"], e_fx, "tag_origin");
  n_time = distance2d(v_start, v_end) / 400;
  e_fx utility::function_8001268940441423(v_start, v_end, v_start + (0, 0, 48), n_time, 0, 1);
  playsoundatpos(e_fx.origin, #"evt_mq_stp1_soul_imp");
  e_fx delete();
}

function function_2c010d1391e0367() {
  if(level.var_632caaab045ae359 == 30) {
    level notify(#"hash_6337c4174075843d");
    level callback::remove("on_zombie_ai_killed", &function_26b92c76dbe253b9, level.var_3cbaeb92671f6b9b.origin);
    level utility::flag_set("recharge_complete");
    level utility::flag_clear("rt_trial_failed");

    if(function_dc6a8903cbb1d35a()) {
      level zm_quest::function_fb3af5600f6a9441(4, 1, #"hash_1e69a942eb882c54", #"hash_b99e08150dccf6aa");
    }

    level.var_3cbaeb92671f6b9b.var_e0b96ebe104c55de setscriptablepartstate(level.var_3cbaeb92671f6b9b.var_e0b96ebe104c55de.part, "active");
    level.var_3cbaeb92671f6b9b setscriptablepartstate("vfx", "on");
    level.var_9f6da3cc8f183d5b setscriptablepartstate("anim", "intro");
    level.var_7c90c8b857eb7e46 setscriptablepartstate("anim", "intro");
    level.var_8cb93b1484679ab4 setscriptablepartstate("anim", "intro");
    level.var_5af8c23741005f0e setscriptablepartstate("anim", "intro");
    level.var_2b5fa68e6a533218.var_d6b80ced7b65f870 = spawnscriptable(%"zm_sat_firefly_mq_rc", level.var_3cbaeb92671f6b9b.var_9357a8136499cba4 + (0, 0, 25), level.var_3cbaeb92671f6b9b.starting_angles);
    level.var_2b5fa68e6a533218.var_d6b80ced7b65f870 setscriptablepartstate("interact_rt_trial", "st_visable_rt_trial");
    level.var_2b5fa68e6a533218.var_d6b80ced7b65f870 scriptable::scriptable_addusedcallbackbypart("interact_rt_trial", &function_9d7f338bea4a1634);
    level thread function_51f12524c830dd09();
    level.var_3cbaeb92671f6b9b = undefined;
  }
}

function private function_f7b69f547a581ee1(b_skipped, var_97787b06ac7d7c0f) {
  if(isDefined(level.var_2b5fa68e6a533218.var_76aaaf4d5507ab79)) {
    level.var_2b5fa68e6a533218.var_76aaaf4d5507ab79 freescriptable();
    level.var_2b5fa68e6a533218.var_76aaaf4d5507ab79 = undefined;
  }

  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_wait("rt_tme_sbls_spawned");
    level.var_2b5fa68e6a533218.var_77bb8e15d0471db0.var_c62d300b95955020 thread function_51e889cea6b518fe(undefined, 1);
    level.var_2b5fa68e6a533218.var_77bb9115d0472449.var_c62d300b95955020 thread function_51e889cea6b518fe(undefined, 1);
    level.var_2b5fa68e6a533218.var_77bb9015d0472216.var_c62d300b95955020 thread function_51e889cea6b518fe(undefined, 1);
    level.var_2b5fa68e6a533218.var_77bb9315d04728af.var_c62d300b95955020 thread function_51e889cea6b518fe(undefined, 1);
    level utility::flag_set("rt_head_rotation_complete");
    level.var_2b5fa68e6a533218 utility::ent_flag_set("knock_head");
    level utility::flag_set("no_tme");
    level.var_2b5fa68e6a533218.var_9569ed39e1646d45 setscriptablepartstate("vfx", "on");
    level.var_2b5fa68e6a533218.var_9569ed39e1646d45 setscriptablepartstate("vfx_react", "on");
    level.var_2b5fa68e6a533218.var_9569ed39e1646d45 rotateTo(level.var_2b5fa68e6a533218.var_9569ed39e1646d45.angles - (0, 0, 60), 0.1);
    level utility::flag_set("rt_complete");
    return;
  }

  level utility::flag_wait("rt_complete");

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    zm_quest::function_317ab028e5aff982();
    level utility::flag_set("mq_guidance_delay_update_active");
    level zm_quest::function_fba942a1cfd85f5d(1, 1, #"hash_1e69a942eb882c54", #"hash_50883e8403ecf4a7");
    level zm_quest::function_fb3af5600f6a9441(4, 1, #"hash_1e69a942eb882c54", #"hash_50883e8403ecf4a7");
    level utility::delaythread(15, &utility::flag_clear, "mq_guidance_delay_update_active");
    level thread function_51f12524c830dd09();
    zm_round_spawning::function_b1aacaee86092345(0, "main_quest_pause_spawning");
  }

  level callback::remove(#"player_death", &function_15a8e8376444928e);
  level callback::remove(#"player_disconnect", &function_15a8e8376444928e);
}

function private function_4f2b66733229d156() {
  level.var_2b5fa68e6a533218.var_282fdcfedaebd2c8 function_18683c611198a2c8(level.var_9e5f091f640cd16[0].origin);
  level.var_2b5fa68e6a533218.var_53f5aa5e19ca282e function_18683c611198a2c8(level.var_9e5f091f640cd16[1].origin);
  level.var_2b5fa68e6a533218.var_a35c0e09a86a04ec function_18683c611198a2c8(level.var_9e5f091f640cd16[1].origin);
  level utility::flag_set("rm_tme_sbls_spawned");
}

function private function_c5932954de2b5cf7(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    level utility::flag_set("rm_complete");
    return;
  }

  level utility::flag_wait("MQ_STEP_10_COMPLETE");
  level.var_b95267eb2a4bc6f1 = ["waitress_trapped", "trucker_trapped", "mechanic_trapped"];
  level.var_b0a198b879431346 = [];
  level.var_b283ab83e33f557f = [];
  level.var_2b5fa68e6a533218.var_c1c90274a32137ba = utility::getStructArray("st_sp", "targetname");
  level.var_9e5f091f640cd16 = utility::getStructArray("light_l", "targetname");
  level.var_2b5fa68e6a533218.var_689ee4a098cdca99 = spawnscriptable(%"zm_sat_firefly_mq_rm_storm", level.var_2b5fa68e6a533218.var_c1c90274a32137ba[0].origin, level.var_2b5fa68e6a533218.var_c1c90274a32137ba[0].angles);

  if(!level callback::exists(#"europa_activated", &function_d5f365891568f2e3)) {
    level callback::add(#"europa_activated", &function_d5f365891568f2e3);
  }

  if(!level callback::exists(#"hash_37755561c52ab458", &function_eb72bd0fbdf08bba)) {
    level callback::add(#"hash_37755561c52ab458", &function_eb72bd0fbdf08bba);
  }

  if(!level callback::exists("zone_changed", &function_dc9369c6243aae27)) {
    level callback::add("zone_changed", &function_dc9369c6243aae27);
  }

  if(!level callback::exists("on_round_start", &function_9341edf52a130859)) {
    level callback::add("on_round_start", &function_9341edf52a130859);
  }

  level thread function_4c18626961fedcc0();
  level utility::flag_wait("rm_complete");
}

function private function_4c18626961fedcc0() {
  level utility::flag_wait_all("mq_asset_setup_complete", "init_level_living_world_bundles", "rm_tme_sbls_spawned");

  if(!level.var_b0a198b879431346) {
    level.var_b0a198b879431346 = [];
  }

  if(!level.var_b283ab83e33f557f) {
    level.var_b283ab83e33f557f = [];
  }

  storage_int = zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_7df80fbfdd3e3d9c") ?? 0;
  var_9e56f820941676b9 = [level.var_2b5fa68e6a533218.var_282fdcfedaebd2c8, level.var_2b5fa68e6a533218.var_53f5aa5e19ca282e, level.var_2b5fa68e6a533218.var_a35c0e09a86a04ec];
  var_81bd08a38f1e9aa4 = ["mechanic_killed", "trucker_killed", "waitress_killed"];

  if(storage_int > 0) {
    for(i = 0; i < 3; i++) {
      var_c9556342507f4b3f = utility::function_e98a690ce7443031(storage_int, i + 1);

      if(var_c9556342507f4b3f) {
        level utility::flag_set(var_81bd08a38f1e9aa4[i]);
        level notify(var_9e56f820941676b9[i].var_3920f827ef511acd[0]);
        var_9e56f820941676b9[i].var_c62d300b95955020 thread function_51e889cea6b518fe(undefined, 1);

        switch (i) {
          case 0:
            var_1728ab14b8397ddc = getscriptablearray("tme_t", "targetname");
            var_1728ab14b8397ddc[0] utility::function_7c10ea82c1e305b8("splash_listener", "dead");
            level.var_b283ab83e33f557f[level.var_b283ab83e33f557f.size] = "mechanic_trapped";
            level.var_b0a198b879431346[level.var_b0a198b879431346.size] = level.var_2b5fa68e6a533218.var_282fdcfedaebd2c8;
            level utility::flag_set("trunk_opened");
            break;
          case 1:
            level utility::flag_set("trucker_register_vo");
            level function_26fe0f89b1588c69(level.wonder_veh, undefined, level.var_2b5fa68e6a533218.Semi);
            level.var_b283ab83e33f557f[level.var_b283ab83e33f557f.size] = "trucker_trapped";
            level.var_b0a198b879431346[level.var_b0a198b879431346.size] = level.var_2b5fa68e6a533218.var_53f5aa5e19ca282e;
            level utility::flag_set("s_opened");
            break;
          case 2:
            level utility::flag_set("waitress_register_vo");
            level function_e5ac8e5a0a840663(undefined, level.players[0], level.var_2b5fa68e6a533218.var_8274c2ac910347cb, undefined, undefined, "MOD_MELEE");
            level.var_b283ab83e33f557f[level.var_b283ab83e33f557f.size] = "waitress_trapped";
            level.var_b0a198b879431346[level.var_b0a198b879431346.size] = level.var_2b5fa68e6a533218.var_a35c0e09a86a04ec;
            level utility::flag_set("register_open");
            break;
        }
      }
    }
  }
}

function function_659a33e06466f4ca(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type == "zm_sat_firefly_mq_lp" && objweapon.basename == "sat_pluto_dg2" && !utility::flag("storm_round_active")) {
    if(instance.targetname == "exit_lp_3" && !level utility::flag("1_l_set") && level.var_749847e3d61e0864.active) {
      level utility::flag_set("1_l_set");
      level.var_749847e3d61e0864 setscriptablepartstate("sparks", "amb");
      level.var_32aa4f629e3bd2b9[level.var_32aa4f629e3bd2b9.size] = instance;

      if(level.var_bbbc25946f465a87.size > 0) {
        level.var_f20a379c3f3e3800 = utility::array_random(level.var_bbbc25946f465a87);
        level.var_f20a379c3f3e3800 setscriptablepartstate("sparks", "sparks");
        level.var_f20a379c3f3e3800.active = 1;
        level.var_bbbc25946f465a87 = arrayremove(level.var_bbbc25946f465a87, level.var_f20a379c3f3e3800);
      }
    }

    if(instance.targetname == "exit_lp_2" && !level utility::flag("2_l_set") && level.var_749849e3d61e0cca.active) {
      level utility::flag_set("2_l_set");
      level.var_749849e3d61e0cca setscriptablepartstate("sparks", "amb");
      level.var_32aa4f629e3bd2b9[level.var_32aa4f629e3bd2b9.size] = instance;

      if(level.var_bbbc25946f465a87.size > 0) {
        level.var_f20a379c3f3e3800 = utility::array_random(level.var_bbbc25946f465a87);
        level.var_f20a379c3f3e3800 setscriptablepartstate("sparks", "sparks");
        level.var_f20a379c3f3e3800.active = 1;
        level.var_bbbc25946f465a87 = arrayremove(level.var_bbbc25946f465a87, level.var_f20a379c3f3e3800);
      }
    }

    if(instance.targetname == "exit_lp_1" && !level utility::flag("3_l_set") && level.var_749848e3d61e0a97.active) {
      level utility::flag_set("3_l_set");
      level.var_749848e3d61e0a97 setscriptablepartstate("sparks", "amb");
      level.var_32aa4f629e3bd2b9[level.var_32aa4f629e3bd2b9.size] = instance;

      if(level.var_bbbc25946f465a87.size > 0) {
        level.var_f20a379c3f3e3800 = utility::array_random(level.var_bbbc25946f465a87);
        level.var_f20a379c3f3e3800 setscriptablepartstate("sparks", "sparks");
        level.var_f20a379c3f3e3800.active = 1;
        level.var_bbbc25946f465a87 = arrayremove(level.var_bbbc25946f465a87, level.var_f20a379c3f3e3800);
      }
    }

    if(level.var_32aa4f629e3bd2b9.size == 3 && !level utility::flag("storm_round_active")) {
      level utility::flag_set("force_storm_activated");
      function_f44db4867b1e63c3();
    }
  }
}

function private function_d5f365891568f2e3(sparams) {
  level thread function_51f12524c830dd09();
}

function private function_eb72bd0fbdf08bba(sparams) {
  level thread function_51f12524c830dd09();
}

function private function_9341edf52a130859(params) {
  current_round = zm_round_logic::function_c00961f92fc28240();
  percent = randomintrange(1, 100);

  if(!isDefined(level.var_30c4acb15190fa0)) {
    level.var_30c4acb15190fa0 = current_round;
  }

  if((level zm_quest::function_b0a5181ebe7bb905() || current_round >= 999 || level.var_30c4acb15190fa0 + 1 != current_round && (percent <= 75 || level.var_30c4acb15190fa0 + 3 == current_round)) && !utility::flag("storm_round_active")) {
    foreach(player in level.players) {
      player playlocalsound(#"hash_5363767acfb6d407");
    }

    level.var_d1944e9cdd528a27 = spawnscriptable("zm_sat_firefly_mq_lightning", level.var_9e5f091f640cd16[0].origin, level.var_9e5f091f640cd16[0].angles);
    level.var_d1944f9cdd528c5a = spawnscriptable("zm_sat_firefly_mq_lightning", level.var_9e5f091f640cd16[1].origin, level.var_9e5f091f640cd16[1].angles);
    level.var_d194509cdd528e8d = spawnscriptable("zm_sat_firefly_mq_lightning", level.var_9e5f091f640cd16[2].origin, level.var_9e5f091f640cd16[2].angles);
    level.var_2b5fa68e6a533218.var_689ee4a098cdca99 setscriptablepartstate("visual", "active");

    if(!level utility::flag("waitress_killed")) {
      level.var_d1944e9cdd528a27 setscriptablepartstate("lightning", "purple_amb");
    }

    if(!level utility::flag("trucker_killed")) {
      level.var_d194509cdd528e8d setscriptablepartstate("lightning", "red_amb");
    }

    if(!level utility::flag("mechanic_killed")) {
      level.var_d1944f9cdd528c5a setscriptablepartstate("lightning", "yellow_amb");
    }

    level.var_2b5fa68e6a533218.var_689ee4a098cdca99 setscriptablepartstate("audio", "active");
    level.var_30c4acb15190fa0 = zm_round_logic::function_c00961f92fc28240();
    level utility::flag_set("storm_round_active");
    level thread function_51f12524c830dd09();

    if(!level callback::exists("ww_magic_missile_fired", &function_da229b62a7811c8a)) {
      level callback::add("ww_magic_missile_fired", &function_da229b62a7811c8a);
    }

    if(!level callback::exists("on_round_end", &function_9fcc03f14b0df158)) {
      level callback::add("on_round_end", &function_9fcc03f14b0df158);
    }

    if(!level zm_quest::function_b0a5181ebe7bb905()) {
      foreach(var_77370fbfd915fa28 in level.var_cafc1e8d77bae3f5) {
        var_77370fbfd915fa28 setscriptablepartstate("sparks", "off");
        var_77370fbfd915fa28.active = 0;
      }
    }
  }
}

function function_f44db4867b1e63c3() {
  if(!utility::flag("storm_round_active")) {
    foreach(player in level.players) {
      player playlocalsound(#"hash_5363767acfb6d407");
    }

    level.var_d1944e9cdd528a27 = spawnscriptable("zm_sat_firefly_mq_lightning", level.var_9e5f091f640cd16[0].origin, level.var_9e5f091f640cd16[0].angles);
    level.var_d1944f9cdd528c5a = spawnscriptable("zm_sat_firefly_mq_lightning", level.var_9e5f091f640cd16[1].origin, level.var_9e5f091f640cd16[1].angles);
    level.var_d194509cdd528e8d = spawnscriptable("zm_sat_firefly_mq_lightning", level.var_9e5f091f640cd16[2].origin, level.var_9e5f091f640cd16[2].angles);
    level.var_2b5fa68e6a533218.var_689ee4a098cdca99 setscriptablepartstate("visual", "active");

    if(!level utility::flag("waitress_killed")) {
      level.var_d1944e9cdd528a27 setscriptablepartstate("lightning", "purple_amb");
    }

    if(!level utility::flag("trucker_killed")) {
      level.var_d194509cdd528e8d setscriptablepartstate("lightning", "red_amb");
    }

    if(!level utility::flag("mechanic_killed")) {
      level.var_d1944f9cdd528c5a setscriptablepartstate("lightning", "yellow_amb");
    }

    level.var_2b5fa68e6a533218.var_689ee4a098cdca99 setscriptablepartstate("audio", "active");
    level.var_30c4acb15190fa0 = zm_round_logic::function_c00961f92fc28240();
    level utility::flag_set("storm_round_active");
    level thread function_51f12524c830dd09();

    if(!level callback::exists("ww_magic_missile_fired", &function_da229b62a7811c8a)) {
      level callback::add("ww_magic_missile_fired", &function_da229b62a7811c8a);
    }

    if(!level callback::exists("on_round_end", &function_9fcc03f14b0df158)) {
      level callback::add("on_round_end", &function_9fcc03f14b0df158);
    }
  }
}

function private function_da229b62a7811c8a(sparams) {
  projectile = sparams.projectile;
  player = sparams.player;

  if(!isalive(player) || !player.var_92e4552d4ab5f9c4 || level.var_2b5fa68e6a533218 utility::ent_flag("exit_clock_triggered")) {
    return;
  }

  level.var_2b5fa68e6a533218 notify(#"hash_618b7425201ce371");
  level.var_2b5fa68e6a533218 endon(#"hash_618b7425201ce371");
  player.projectile endon(#"hash_d31f87be96580738");
  player.projectile endon(#"hash_f9b16b9a03ce09cd");
  player.projectile endon(#"death");
  player endon(#"death_or_disconnect");
  player.projectile waittill(#"missile_stuck", stuckto, stuckpart, surfacetype, velocity, position, normal);

  if(!ispointinvolume(position, level.var_2b5fa68e6a533218.var_c6206675aa212976, 1)) {
    return;
  }

  playsoundatpos(level.var_2b5fa68e6a533218.var_c6206675aa212976.origin, #"hash_ac883a6d9d26702d");
  level thread namespace_3a4065374e79757b::function_c2dc5fbb02fcae3a("rom_music", ["zone_exit115", "zone_exit115_close_to_sunken", "zone_exit115_close_to_launchpad", "zone_exit115_gas", "zone_exit115_diner", "zone_exit115_diner_roof", "zone_exit115_pump_roof", "zone_exit115_diner_parking", "zone_exit115_gas_roof"], #"rom_event");
  level.var_2b5fa68e6a533218 utility::ent_flag_set("exit_clock_triggered");
  level.var_2b5fa68e6a533218.var_6142146ce55b97c6 = player;
  level thread function_6bf285fb2855f625();
  player.projectile delete();
}

function private function_9fcc03f14b0df158(params) {
  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    level utility::flag_clear("1_l_set");
    level utility::flag_clear("2_l_set");
    level utility::flag_clear("3_l_set");
    level.var_32aa4f629e3bd2b9 = [];
    level.var_bbbc25946f465a87 = [];

    foreach(var_77370fbfd915fa28 in level.var_cafc1e8d77bae3f5) {
      var_77370fbfd915fa28 setscriptablepartstate("sparks", "off");
      var_77370fbfd915fa28.active = 0;
    }

    level.var_bbbc25946f465a87 = level.var_cafc1e8d77bae3f5;
    level.var_f20a379c3f3e3800 = utility::array_random(level.var_bbbc25946f465a87);
    level.var_f20a379c3f3e3800 setscriptablepartstate("sparks", "sparks");
    level.var_f20a379c3f3e3800.active = 1;
    level.var_bbbc25946f465a87 = arrayremove(level.var_bbbc25946f465a87, level.var_f20a379c3f3e3800);
    level utility::flag_clear("force_storm_activated");
  }

  if(level utility::flag("storm_round_active") && !level utility::flag("storm_triggered")) {
    level callback::remove("ww_magic_missile_fired", &function_da229b62a7811c8a);
    level utility::flag_clear("storm_round_active");
    level thread function_51f12524c830dd09();

    foreach(player in level.players) {
      player playlocalsound(#"hash_c4d2fe608ba4f4b8");
    }

    scriptable::function_dc174fecebb79952(&function_e5ac8e5a0a840663);
    scriptable::function_dc174fecebb79952(&function_26fe0f89b1588c69);
    level callback::remove("on_round_end", &function_9fcc03f14b0df158);
    level.var_2b5fa68e6a533218 utility::ent_flag_clear("exit_clock_triggered");
    level thread namespace_3a4065374e79757b::function_e9fd14ede793ef0d("rom_music");
    level.var_2b5fa68e6a533218.var_8274c2ac910347cb setscriptablepartstate("audio", "off");
    level.var_2b5fa68e6a533218.Semi setscriptablepartstate("audio", "off");
    level.var_2b5fa68e6a533218.var_689ee4a098cdca99 setscriptablepartstate("visual", "off");
    level.var_2b5fa68e6a533218.var_689ee4a098cdca99 setscriptablepartstate("audio", "off");
    level.var_d1944e9cdd528a27 setscriptablepartstate("lightning", "off");
    level.var_d1944f9cdd528c5a setscriptablepartstate("lightning", "off");
    level.var_d194509cdd528e8d setscriptablepartstate("lightning", "off");

    if(isDefined(level.var_d1944e9cdd528a27)) {
      level.var_d1944e9cdd528a27 freescriptable();
    }

    if(isDefined(level.var_d1944f9cdd528c5a)) {
      level.var_d1944f9cdd528c5a freescriptable();
    }

    if(isDefined(level.var_d194509cdd528e8d)) {
      level.var_d194509cdd528e8d freescriptable();
    }

    if(isDefined(level.var_e636110aaea58ffb)) {
      level.var_e636110aaea58ffb freescriptable();
    }

    if(isDefined(level.var_3382104fdce0bb2e)) {
      level.var_3382104fdce0bb2e freescriptable();
    }

    if(isDefined(level.var_538c24d6eb05abc5)) {
      level.var_538c24d6eb05abc5 freescriptable();
    }

    level val::reset("task_firefly_lightning", "task_logic_activate");
  }
}

function private function_d18c88307e2dd370() {
  level.var_1728ab14b8397ddc = getscriptablearray("tme_t", "targetname");
  var_cde055eaee3644d1 = level.var_1728ab14b8397ddc[0] getlinkedscriptableinstance();

  if(!level utility::flag("trigger_mq_rm_mechanic")) {
    level.europa utility::callsharedfunc(#"europa", #"hash_28df9ffe0637327e", "firefly_mq_mechanic_car", var_cde055eaee3644d1, undefined, 150, undefined, 1, 0, undefined, &function_72ccc92207d5f022);
  }
}

function private function_e5ac8e5a0a840663(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  player = eattacker;

  if(instance getscriptablehaspart("exit_register_model") && isPlayer(eattacker) && smeansofdeath == "MOD_MELEE" && !level utility::flag("register_open")) {
    level.var_2b5fa68e6a533218.var_8274c2ac910347cb setscriptablepartstate("exit_register_model", "open");
    level utility::flag_set("register_open");
    level thread function_51f12524c830dd09();
    var_82af389d912e0a3a = utility::getStruct("wait_s", "targetname");
    var_82af1a9d912dc840 = utility::getStruct("wait_m", "targetname");
    var_82af259d912de071 = utility::getStruct("wait_f", "targetname");
    var_64eeee9b79f446a1 = utility::spawn_model("tag_origin", var_82af389d912e0a3a.origin, var_82af389d912e0a3a.angles);
    var_64eeee9b79f446a1 playSound(#"hash_54c66bbedaf2d9b5");
    playFXOnTag(level._effect[#"hash_3cf6252e4e7f807a"], var_64eeee9b79f446a1, "tag_origin");
    var_64eeee9b79f446a1 utility::function_8001268940441423(var_82af389d912e0a3a.origin, var_82af259d912de071.origin, var_82af1a9d912dc840.origin, 2, 0, 0, 1);
    stopFXOnTag(level._effect[#"hash_3cf6252e4e7f807a"], var_64eeee9b79f446a1, "tag_origin");
    var_64eeee9b79f446a1 delete();

    if(player && !level utility::flag("waitress_register_vo")) {
      level thread function_1007da3875deb276(player, "waitress_react", "waitress_react_response", 15, "exit_tme_released");
    }

    scriptable::function_ecfda6e42bbe0ddc(&function_e5ac8e5a0a840663);
    level thread function_31fc71ceccca860a();
    return;
  }

  return;
}

function private function_26fe0f89b1588c69(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(einflictor.owner) {
    player = einflictor.owner;
  }

  if(instance getscriptablehaspart("model_s")) {
    if(einflictor.vehiclename == "veh_sat_firefly_pluto") {
      if(!level utility::flag("s_opened")) {
        level.var_2b5fa68e6a533218.Semi setscriptablepartstate("anim", "open");
        level utility::flag_set("s_opened");
        level thread function_51f12524c830dd09();
        truck_s = utility::getStruct("truck_s", "targetname");
        truck_m = utility::getStruct("truck_m", "targetname");
        truck_f = utility::getStruct("truck_f", "targetname");
        var_1251896c87095f53 = utility::spawn_model("tag_origin", truck_s.origin, truck_s.angles);
        playFXOnTag(level._effect[#"hash_b4c9af50ccec2eb2"], var_1251896c87095f53, "tag_origin");
        var_1251896c87095f53 playSound(#"hash_54c66bbedaf2d9b5");
        var_1251896c87095f53 utility::function_8001268940441423(truck_s.origin, truck_f.origin, truck_m.origin, 2, 0, 0, 1);
        stopFXOnTag(level._effect[#"hash_b4c9af50ccec2eb2"], var_1251896c87095f53, "tag_origin");
        var_1251896c87095f53 delete();

        if(player && !level utility::flag("trucker_register_vo")) {
          level thread function_1007da3875deb276(player, "trucker_react", "trucker_react_response", 15, "exit_tme_released");
        }

        scriptable::function_ecfda6e42bbe0ddc(&function_26fe0f89b1588c69);
        level thread function_7e0607615a661c38();
      }
    }

    return;
  }

  return;
}

function private function_6bf285fb2855f625() {
  level val::set("task_firefly_lightning", "task_logic_activate", 0);
  level.var_2b5fa68e6a533218.var_689ee4a098cdca99 setscriptablepartstate("visual", "frozen");

  if(!level utility::flag("register_open")) {
    level.var_2b5fa68e6a533218.var_8274c2ac910347cb setscriptablepartstate("audio", "rattling");
    scriptable::scriptable_adddamagedcallback(&function_e5ac8e5a0a840663);
  }

  if(!level utility::flag("s_opened")) {
    level.var_2b5fa68e6a533218.Semi setscriptablepartstate("audio", "rattling");
    scriptable::scriptable_adddamagedcallback(&function_26fe0f89b1588c69);
  }

  if(!level utility::flag("truck_opened")) {
    function_d18c88307e2dd370();
    level.var_1728ab14b8397ddc[0] setscriptablepartstate("audio", "rattling");
  }

  level.var_2b5fa68e6a533218.var_38e00b8a244cfd9e setscriptablepartstate("clock_fx", "time_on");
  level.var_2b5fa68e6a533218.var_38e00a8a244cfb6b setscriptablepartstate("clock_fx", "time_on");

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    level.var_2b5fa68e6a533218.var_7c5bb825986572b1 = 120;
  } else {
    level.var_2b5fa68e6a533218.var_7c5bb825986572b1 = 60;
  }

  level thread function_e4c1117efcea5b35();
  level utility::flag_set("storm_triggered");
  level thread function_e328bdae271b62d9();
  level thread function_1d0c96ca6658ea03();
  level thread function_bf0c3d536c57f12e();

  if(!level utility::flag("waitress_killed") && level.var_d1944e9cdd528a27) {
    level.var_d1944e9cdd528a27 setscriptablepartstate("lightning", "purple_l");
    level.var_e636110aaea58ffb = spawnscriptable(%"zm_sat_firefly_mq_lightning_audio", level.var_9e5f091f640cd16[0].origin);
  }

  if(!level utility::flag("trucker_killed") && level.var_d194509cdd528e8d) {
    level.var_d194509cdd528e8d setscriptablepartstate("lightning", "red_l");
    level.var_538c24d6eb05abc5 = spawnscriptable(%"zm_sat_firefly_mq_lightning_audio", level.var_9e5f091f640cd16[2].origin);
  }

  if(!level utility::flag("mechanic_killed") && level.var_d1944f9cdd528c5a) {
    level.var_d1944f9cdd528c5a setscriptablepartstate("lightning", "yellow_l");
    level.var_3382104fdce0bb2e = spawnscriptable(%"zm_sat_firefly_mq_lightning_audio", level.var_9e5f091f640cd16[1].origin);
  }

  level thread function_e612981ba979c7cd();

  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    foreach(scriptable in level.var_cafc1e8d77bae3f5) {
      scriptable setscriptablepartstate("sparks", "off");
    }
  }
}

function function_e4c1117efcea5b35() {
  level.var_848b75f3ddd1cdd2 rotateby((-360, 0, 0), level.var_2b5fa68e6a533218.var_7c5bb825986572b1);
  level.var_848b74f3ddd1cb9f rotateby((360, 0, 0), level.var_2b5fa68e6a533218.var_7c5bb825986572b1);
  level waittill(#"hash_ccc3c78d9782a9cc");

  if(level.var_2b5fa68e6a533218.var_7c5bb825986572b1 > 2) {
    level.var_848b75f3ddd1cdd2 rotateTo(level.var_a3bc59cde59aca90.angles, 0.1);
    level.var_848b74f3ddd1cb9f rotateTo(level.var_a3bc5ccde59ad129.angles, 0.1);
  }
}

function function_e328bdae271b62d9() {
  level endon(#"hash_ccc3c78d9782a9cc");

  if(!function_dc6a8903cbb1d35a()) {
    if(level.var_2b5fa68e6a533218.var_f2b547d6a287fbb6) {
      level thread function_3c88ec2c924c8868();
    } else {
      level.var_2b5fa68e6a533218.var_f2b547d6a287fbb6 = #"hash_a9ec022910499c23";
      level zm_quest::function_fba942a1cfd85f5d(1, 1, #"sat_zm_quest_firefly_ui", #"hash_a9ec022910499c23");
      level zm_quest::function_fb3af5600f6a9441(2, 1, #"sat_zm_quest_firefly_ui", #"hash_a9ec022910499c23");
      level zm_quest::function_612a9ad0db22c29c(60000, 1, #"sat_zm_quest_firefly_ui", #"hash_a9ec022910499c23");
    }
  }

  level.var_2b5fa68e6a533218.var_2717efb7ff4f32ba = level.var_2b5fa68e6a533218.var_7c5bb825986572b1;
  level thread function_51f12524c830dd09();
  var_427b3d2c2f8fb546 = utility::function_6f5d2e1f1ff70482(gettime());

  do {
    wait 1;
    time_passed = utility::function_6f5d2e1f1ff70482(gettime()) - var_427b3d2c2f8fb546;
    level.var_2b5fa68e6a533218.var_2717efb7ff4f32ba = level.var_2b5fa68e6a533218.var_7c5bb825986572b1 - time_passed;
  }
  while(level.var_2b5fa68e6a533218.var_2717efb7ff4f32ba > 0);

  if(!function_dc6a8903cbb1d35a() && level.var_2b5fa68e6a533218.var_f2b547d6a287fbb6 == #"hash_a9ec022910499c23") {
    wait 2;
    level zm_quest::function_fb3af5600f6a9441(0, 1, #"sat_zm_quest_firefly_ui", #"hash_a9ec022910499c23");
    level.var_2b5fa68e6a533218.var_f2b547d6a287fbb6 = undefined;
  }

  level thread function_8a1decb98a5c3a69();
}

function function_1d0c96ca6658ea03() {
  level endon(#"hash_ccc3c78d9782a9cc");

  if(level.var_b283ab83e33f557f.size < 3) {
    level utility::waittill_any_in_array(level.var_b95267eb2a4bc6f1);
    level thread function_bd615ac08dc7bb75();
    return;
  }

  if(level.var_b283ab83e33f557f.size == 3 && level.var_2b5fa68e6a533218.var_2717efb7ff4f32ba > 8) {
    wait 3;
    level zm_quest::function_fb3af5600f6a9441(0, 1, #"sat_zm_quest_firefly_ui", #"hash_a9ec022910499c23");
    level zm_quest::function_612a9ad0db22c29c(0, 1, #"sat_zm_quest_firefly_ui", #"hash_a9ec022910499c23");
    level thread function_8a1decb98a5c3a69();
    return;
  }
}

function function_bd615ac08dc7bb75() {
  if(level utility::flag("waitress_trapped") && !arraycontains(level.var_b283ab83e33f557f, "waitress_trapped")) {
    flags = arrayremove(level.var_b95267eb2a4bc6f1, "waitress_trapped");
    level.var_b283ab83e33f557f[level.var_b283ab83e33f557f.size] = "waitress_trapped";
  }

  if(level utility::flag("trucker_trapped") && !arraycontains(level.var_b283ab83e33f557f, "trucker_trapped")) {
    flags = arrayremove(level.var_b95267eb2a4bc6f1, "trucker_trapped");
    level.var_b283ab83e33f557f[level.var_b283ab83e33f557f.size] = "trucker_trapped";
  }

  if(level utility::flag("mechanic_trapped") && !arraycontains(level.var_b283ab83e33f557f, "mechanic_trapped")) {
    flags = arrayremove(level.var_b95267eb2a4bc6f1, "mechanic_trapped");
    level.var_b283ab83e33f557f[level.var_b283ab83e33f557f.size] = "mechanic_trapped";
  }

  level thread function_1d0c96ca6658ea03();
}

function function_8a1decb98a5c3a69() {
  var_f01826e32ccd3a13 = level.var_2b5fa68e6a533218.var_a35c0e09a86a04ec.scene_ents["actors"][0];
  var_f01827e32ccd3c46 = level.var_2b5fa68e6a533218.var_53f5aa5e19ca282e.scene_ents["actors"][0];
  var_f01828e32ccd3e79 = level.var_2b5fa68e6a533218.var_282fdcfedaebd2c8.scene_ents["actors"][0];

  if(utility::flag("waitress_trapped")) {
    level thread function_f10d2ac95e8e93a9(var_f01826e32ccd3a13);
  }

  if(utility::flag("trucker_trapped")) {
    level thread function_39bd7cb89bf9e3a5(var_f01827e32ccd3c46);
  }

  if(utility::flag("mechanic_trapped")) {
    level thread function_20e7738caf1b1d7d(var_f01828e32ccd3e79);
  }

  if(level utility::flag("storm_round_active")) {
    level utility::flag_clear("storm_round_active");
    level utility::flag_clear("storm_triggered");
    level callback::remove("ww_magic_missile_fired", &function_da229b62a7811c8a);

    foreach(player in level.players) {
      player playlocalsound(#"hash_c4d2fe608ba4f4b8");
    }

    level.var_2b5fa68e6a533218.var_38e00b8a244cfd9e setscriptablepartstate("clock_fx", "off");
    level.var_2b5fa68e6a533218.var_38e00a8a244cfb6b setscriptablepartstate("clock_fx", "off");
    scriptable::function_dc174fecebb79952(&function_e5ac8e5a0a840663);
    scriptable::function_dc174fecebb79952(&function_26fe0f89b1588c69);
    level.var_2b5fa68e6a533218 utility::ent_flag_clear("exit_clock_triggered");
    level thread function_51f12524c830dd09();
    level.var_2b5fa68e6a533218.var_8274c2ac910347cb setscriptablepartstate("audio", "off");
    level.var_2b5fa68e6a533218.Semi setscriptablepartstate("audio", "off");
    level thread namespace_3a4065374e79757b::function_e9fd14ede793ef0d("rom_music");
    level.var_4b5e3dd6a4212168 = undefined;
    level.var_4b5e3ed6a421239b = undefined;
    level.var_4b5e3fd6a42125ce = undefined;

    if(!level utility::flag("waitress_killed")) {
      level.var_d1944e9cdd528a27 setscriptablepartstate("lightning", "off");
      level.var_d1944e9cdd528a27 setscriptablepartstate("impact", "purple_impact");
      playsoundatpos(level.var_e636110aaea58ffb.origin, #"hash_798938cd22121ec1");
    }

    if(!level utility::flag("trucker_killed")) {
      level.var_d194509cdd528e8d setscriptablepartstate("lightning", "off");
      level.var_d194509cdd528e8d setscriptablepartstate("impact", "red_impact");
      playsoundatpos(level.var_538c24d6eb05abc5.origin, #"hash_798938cd22121ec1");
    }

    if(!level utility::flag("mechanic_killed")) {
      level.var_d1944f9cdd528c5a setscriptablepartstate("lightning", "off");
      level.var_d1944f9cdd528c5a setscriptablepartstate("impact", "yellow_impact");
      playsoundatpos(level.var_3382104fdce0bb2e.origin, #"hash_798938cd22121ec1");
    }

    level.var_2b5fa68e6a533218.var_689ee4a098cdca99 setscriptablepartstate("visual", "off");
    level.var_2b5fa68e6a533218.var_689ee4a098cdca99 setscriptablepartstate("audio", "off");
    level val::reset("task_firefly_lightning", "task_logic_activate");
    wait 4;

    if(!level utility::flag("waitress_killed")) {
      level.var_d1944e9cdd528a27 freescriptable();
      level.var_e636110aaea58ffb freescriptable();
    }

    if(!level utility::flag("trucker_killed")) {
      level.var_d194509cdd528e8d freescriptable();
      level.var_538c24d6eb05abc5 freescriptable();
    }

    if(!level utility::flag("mechanic_killed")) {
      level.var_d1944f9cdd528c5a freescriptable();
      level.var_3382104fdce0bb2e freescriptable();
    }
  }

  level notify(#"hash_ccc3c78d9782a9cc");
  level utility::flag_clear("storm_round_active");
  wait 5;

  if(!level utility::flag("rm_finished") && !level zm_quest::function_b0a5181ebe7bb905() && !level utility::flag("force_storm_activated")) {
    level utility::flag_clear("1_l_set");
    level utility::flag_clear("2_l_set");
    level utility::flag_clear("3_l_set");
    level.var_32aa4f629e3bd2b9 = [];
    level.var_bbbc25946f465a87 = [];

    foreach(var_77370fbfd915fa28 in level.var_cafc1e8d77bae3f5) {
      var_77370fbfd915fa28 setscriptablepartstate("sparks", "off");
      var_77370fbfd915fa28.active = 0;
    }

    level.var_bbbc25946f465a87 = level.var_cafc1e8d77bae3f5;
    level.var_f20a379c3f3e3800 = utility::array_random(level.var_bbbc25946f465a87);
    level.var_f20a379c3f3e3800 setscriptablepartstate("sparks", "sparks");
    level.var_f20a379c3f3e3800.active = 1;
    level.var_bbbc25946f465a87 = arrayremove(level.var_bbbc25946f465a87, level.var_f20a379c3f3e3800);
  }
}

function private function_3c88ec2c924c8868() {
  level endon(#"game_ended");
  level endon(#"hash_ccc3c78d9782a9cc");

  while(level.var_2b5fa68e6a533218.var_f2b547d6a287fbb6) {
    wait 1;
  }

  wait 1;
  level.var_2b5fa68e6a533218.var_f2b547d6a287fbb6 = #"hash_a9ec022910499c23";
  level zm_quest::function_fba942a1cfd85f5d(1, 1, #"sat_zm_quest_firefly_ui", #"hash_a9ec022910499c23");
  level zm_quest::function_fb3af5600f6a9441(2, 1, #"sat_zm_quest_firefly_ui", #"hash_a9ec022910499c23");
  level zm_quest::function_612a9ad0db22c29c(60000, 1, #"sat_zm_quest_firefly_ui", #"hash_a9ec022910499c23");
}

function function_bf0c3d536c57f12e() {
  var_dd40cf6520d59892 = gettime() + utility::function_4b74c15943231980(level.var_2b5fa68e6a533218.var_7c5bb825986572b1);
  var_7c5d015b003daf9b = 0;
  var_b29ee84ff1629531 = 1 / level.var_2b5fa68e6a533218.var_7c5bb825986572b1;
  var_a8b8b4299fb3149d = utility::getStruct("slow_zone");

  while(gettime() < var_dd40cf6520d59892) {
    var_f01826e32ccd3a13 = level.var_2b5fa68e6a533218.var_a35c0e09a86a04ec.scene_ents["actors"][0];
    var_f01827e32ccd3c46 = level.var_2b5fa68e6a533218.var_53f5aa5e19ca282e.scene_ents["actors"][0];
    var_f01828e32ccd3e79 = level.var_2b5fa68e6a533218.var_282fdcfedaebd2c8.scene_ents["actors"][0];
    var_7c5d015b003daf9b += var_b29ee84ff1629531;
    var_27d11395809a8019 = min(1, max(var_7c5d015b003daf9b, 0.1));
    function_d8b75b0a6f35296d(var_27d11395809a8019);
    function_8480c01544182a46(var_27d11395809a8019);
    physics_setgravityragdollscalar(var_27d11395809a8019);
    function_61bb4aaaa2e5a524(var_27d11395809a8019);
    a_ai = getaiarrayinradius(var_a8b8b4299fb3149d.origin, 2000, zm_utility::function_bd2c15d9f0354e97());
    a_ai = arrayremove(a_ai, var_f01826e32ccd3a13);
    a_ai = arrayremove(a_ai, var_f01827e32ccd3c46);
    a_ai = arrayremove(a_ai, var_f01828e32ccd3e79);

    foreach(ai in a_ai) {
      if(isalive(ai)) {
        ai asm::function_d82cb83c9c260d49(0.5);
        ai asm::function_24133a663bba593c();
      }
    }

    if(!level utility::flag("storm_triggered")) {
      break;
    }

    wait 1;
  }

  a_ai = getaiarrayinradius(var_a8b8b4299fb3149d.origin, 2000, zm_utility::function_bd2c15d9f0354e97());

  foreach(ai in a_ai) {
    if(isalive(ai)) {
      ai asm::function_d82cb83c9c260d49(1);
      ai asm::function_24133a663bba593c();
    }
  }

  function_d8b75b0a6f35296d(1);
  function_8480c01544182a46(1);
  physics_setgravityragdollscalar(1);
  function_61bb4aaaa2e5a524(1);
}

function private function_31fc71ceccca860a() {
  ent = level.var_2b5fa68e6a533218.var_a35c0e09a86a04ec.scene_ents["actors"][0];
  level utility::flag_set("trigger_mq_rm_waitress");

  if(isDefined(ent)) {
    if(ent && isalive(ent) && ent tagexists("j_spineupper")) {
      level thread function_a0136d848c35e792(0.5, level._effect[#"hash_3007ebff4fd3bba5"], ent, "j_spineupper");
    }

    playsoundatpos(ent.origin, #"hash_798942ec8d76db17");
    function_e612981ba979c7cd();
  }
}

function private function_7e0607615a661c38() {
  ent = level.var_2b5fa68e6a533218.var_53f5aa5e19ca282e.scene_ents["actors"][0];
  level utility::flag_set("trigger_mq_rm_trucker");

  if(isDefined(ent)) {
    if(ent && isalive(ent) && ent tagexists("j_spineupper")) {
      playFXOnTag(level._effect[#"hash_db0d31f13e310e89"], ent, "j_spineupper");
    }

    playsoundatpos(ent.origin, #"hash_798942ec8d76db17");
    function_e612981ba979c7cd();
  }
}

function private function_72ccc92207d5f022(sparams) {
  if(level.var_2b5fa68e6a533218 utility::ent_flag("exit_clock_triggered")) {
    level.var_1728ab14b8397ddc[0] setscriptablepartstate("splash_listener", "dead");
    ent = level.var_2b5fa68e6a533218.var_282fdcfedaebd2c8.scene_ents["actors"][0];
    level.europa utility::callsharedfunc(#"europa", #"hash_3ac6bb166921f4af", "firefly_mq_mechanic_car");
    level utility::flag_set("trigger_mq_rm_mechanic");

    if(isDefined(ent)) {
      mech_s = utility::getStruct("mech_s", "targetname");
      mech_m = utility::getStruct("mech_m", "targetname");
      mech_f = utility::getStruct("mech_f", "targetname");
      var_b372554cd7c5fcc9 = utility::spawn_model("tag_origin", mech_s.origin, mech_s.angles);
      playFXOnTag(level._effect[#"hash_32a4f52caee98d22"], var_b372554cd7c5fcc9, "tag_origin");
      var_b372554cd7c5fcc9 playSound(#"hash_54c66bbedaf2d9b5");
      var_b372554cd7c5fcc9 utility::function_8001268940441423(mech_s.origin, mech_f.origin, mech_m.origin, 2, 0, 0, 1);
      stopFXOnTag(level._effect[#"hash_32a4f52caee98d22"], var_b372554cd7c5fcc9, "tag_origin");
      var_b372554cd7c5fcc9 delete();
      player = level.europa.europa.owner;
      level thread function_1007da3875deb276(player, "mechanic_react", "mechanic_react_response", 15, "exit_tme_released");

      if(ent && isalive(ent) && ent tagexists("j_spineupper")) {
        playFXOnTag(level._effect[#"hash_d996e9d98fc2f639"], ent, "j_spineupper");
      }

      playsoundatpos(ent.origin, #"hash_798942ec8d76db17");
      level utility::flag_set("trunk_opened");
      level thread function_51f12524c830dd09();
      function_e612981ba979c7cd();
    }
  }
}

function function_e612981ba979c7cd() {
  if(level utility::flag("trigger_mq_rm_mechanic") && !isDefined(level.var_4b5e3ed6a421239b) && !level utility::flag("mechanic_complete")) {
    level.var_4b5e3ed6a421239b = level.var_d1944f9cdd528c5a;
    level.var_4b5e3ed6a421239b thread function_ff4489a842d4411d("mechanic_trapped", "mechanic_complete", level.var_2b5fa68e6a533218.var_282fdcfedaebd2c8);
  }

  if(level utility::flag("trigger_mq_rm_trucker") && !isDefined(level.var_4b5e3fd6a42125ce) && !level utility::flag("trucker_complete")) {
    level.var_4b5e3fd6a42125ce = level.var_d194509cdd528e8d;
    level.var_4b5e3fd6a42125ce thread function_9129e7ac6194d0c5("trucker_trapped", "trucker_complete", level.var_2b5fa68e6a533218.var_53f5aa5e19ca282e);
  }

  if(level utility::flag("trigger_mq_rm_waitress") && !isDefined(level.var_4b5e3dd6a4212168) && !level utility::flag("waitress_complete")) {
    level.var_4b5e3dd6a4212168 = level.var_d1944e9cdd528a27;
    level.var_4b5e3dd6a4212168 thread function_299d04cb5a32b749("waitress_trapped", "waitress_complete", level.var_2b5fa68e6a533218.var_a35c0e09a86a04ec);
  }
}

function function_299d04cb5a32b749(flag, flag_endon, var_5b206124260dfbd4) {
  level endon(flag_endon);

  while(isDefined(level.var_4b5e3dd6a4212168) && !level utility::flag(flag)) {
    ent = level.var_2b5fa68e6a533218.var_a35c0e09a86a04ec.scene_ents["actors"][0];
    var_9474e0531b2efda1 = getaiarrayinradius(self.origin, 75, zm_utility::function_bd2c15d9f0354e97());

    if(ent && arraycontains(var_9474e0531b2efda1, ent)) {
      level utility::flag_set(flag);
      level thread function_51f12524c830dd09();
      ent val::set("mq_exit_lw", "death", 0);
      ent val::set("mq_exit_lw", "damage", 0);
      ent namespace_f4f7019540228268::stun("deadwire", level.var_2b5fa68e6a533218.var_7c5bb825986572b1, undefined, "shocked_on", undefined, "electrical");
    }

    waitframe();
  }
}

function function_f10d2ac95e8e93a9(ent) {
  if(isDefined(ent)) {
    var_b75d6f03e04d06f3 = getaiarrayinradius(level.var_d1944e9cdd528a27.origin, 75);
    arrayremove(var_b75d6f03e04d06f3, ent);
    level thread function_95c8ebe554568145(var_b75d6f03e04d06f3);
    playsoundatpos(level.var_e636110aaea58ffb.origin, #"hash_798938cd22121ec1");
    playsoundatpos(level.var_e636110aaea58ffb.origin, #"hash_8b31c6e03bfdb8bc");
    level.var_d1944e9cdd528a27 setscriptablepartstate("lightning", "off");
    level.var_d1944e9cdd528a27 setscriptablepartstate("impact", "purple_impact");
    level.var_e636110aaea58ffb freescriptable();
    ent.var_48960fedb514aedd = 1;
    level utility::flag_set("waitress_killed");
    storage_int = zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_7df80fbfdd3e3d9c") ?? 0;
    storage_int = utility::function_5362640c80ccf9c5(storage_int, 3);
    zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_7df80fbfdd3e3d9c", storage_int);
    wait 0.25;
    ent kill();
    level.var_2b5fa68e6a533218.var_a35c0e09a86a04ec thread function_74801da6071cccb4(ent.origin);
    level.var_b0a198b879431346[level.var_b0a198b879431346.size] = ent;

    if(level.var_b0a198b879431346.size == 3) {
      level utility::flag_set("rm_finished");
      overlord::playevent(#"last_lightning_strike", level.players);
      function_e237bf348825a45();
      level.var_2b5fa68e6a533218.var_ecc347ac46bbd82c++;
      level thread function_4350df6f8255caf6();
    }

    level utility::flag_clear("waitress_trapped");
    level notify(#"waitress_complete");
  }
}

function function_9129e7ac6194d0c5(flag, flag_endon, var_5b206124260dfbd4) {
  level endon(flag_endon);

  while(isDefined(level.var_4b5e3fd6a42125ce) && !level utility::flag(flag)) {
    ent = level.var_2b5fa68e6a533218.var_53f5aa5e19ca282e.scene_ents["actors"][0];
    var_9474e0531b2efda1 = getaiarrayinradius(self.origin, 75, zm_utility::function_bd2c15d9f0354e97());

    if(ent && arraycontains(var_9474e0531b2efda1, ent)) {
      level utility::flag_set(flag);
      level thread function_51f12524c830dd09();
      ent val::set("mq_exit_lw", "death", 0);
      ent val::set("mq_exit_lw", "damage", 0);
      ent namespace_f4f7019540228268::stun("deadwire", level.var_2b5fa68e6a533218.var_7c5bb825986572b1, undefined, "shocked_on", undefined, "electrical");
    }

    waitframe();
  }
}

function function_39bd7cb89bf9e3a5(ent) {
  if(isDefined(ent)) {
    var_b75d6f03e04d06f3 = getaiarrayinradius(level.var_d194509cdd528e8d.origin, 75);
    arrayremove(var_b75d6f03e04d06f3, ent);
    level thread function_95c8ebe554568145(var_b75d6f03e04d06f3);
    playsoundatpos(level.var_538c24d6eb05abc5.origin, #"hash_798938cd22121ec1");
    playsoundatpos(level.var_538c24d6eb05abc5.origin, #"hash_8b31c6e03bfdb8bc");
    level.var_d194509cdd528e8d setscriptablepartstate("lightning", "off");
    level.var_d194509cdd528e8d setscriptablepartstate("impact", "red_impact");
    level.var_538c24d6eb05abc5 freescriptable();
    level utility::flag_set("trucker_killed");
    ent.var_48960fedb514aedd = 1;
    storage_int = zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_7df80fbfdd3e3d9c") ?? 0;
    storage_int = utility::function_5362640c80ccf9c5(storage_int, 2);
    zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_7df80fbfdd3e3d9c", storage_int);
    wait 0.25;
    ent kill();
    level.var_2b5fa68e6a533218.var_53f5aa5e19ca282e thread function_74801da6071cccb4(ent.origin);
    level.var_b0a198b879431346[level.var_b0a198b879431346.size] = ent;

    if(level.var_b0a198b879431346.size == 3) {
      level utility::flag_set("rm_finished");
      overlord::playevent(#"last_lightning_strike", level.players);
      function_e237bf348825a45();
      level.var_2b5fa68e6a533218.var_ecc347ac46bbd82c++;
      level thread function_4350df6f8255caf6();
    }

    level utility::flag_clear("trucker_trapped");
    level notify(#"trucker_complete");
  }
}

function function_ff4489a842d4411d(flag, flag_endon, var_5b206124260dfbd4) {
  level endon(flag_endon);

  while(isDefined(level.var_4b5e3ed6a421239b) && !level utility::flag(flag)) {
    ent = level.var_2b5fa68e6a533218.var_282fdcfedaebd2c8.scene_ents["actors"][0];
    var_9474e0531b2efda1 = getaiarrayinradius(self.origin, 75, zm_utility::function_bd2c15d9f0354e97());

    if(ent && arraycontains(var_9474e0531b2efda1, ent)) {
      level utility::flag_set(flag);
      level thread function_51f12524c830dd09();
      ent val::set("mq_exit_lw", "death", 0);
      ent val::set("mq_exit_lw", "damage", 0);
      ent namespace_f4f7019540228268::stun("deadwire", level.var_2b5fa68e6a533218.var_7c5bb825986572b1, undefined, "shocked_on", undefined, "electrical");
    }

    waitframe();
  }
}

function function_20e7738caf1b1d7d(ent) {
  if(isDefined(ent)) {
    var_b75d6f03e04d06f3 = getaiarrayinradius(level.var_d1944f9cdd528c5a.origin, 75);
    arrayremove(var_b75d6f03e04d06f3, ent);
    level thread function_95c8ebe554568145(var_b75d6f03e04d06f3);
    playsoundatpos(level.var_3382104fdce0bb2e.origin, #"hash_798938cd22121ec1");
    playsoundatpos(level.var_3382104fdce0bb2e.origin, #"hash_8b31c6e03bfdb8bc");
    level.var_d1944f9cdd528c5a setscriptablepartstate("lightning", "off");
    level.var_d1944f9cdd528c5a setscriptablepartstate("impact", "yellow_impact");
    level.var_3382104fdce0bb2e freescriptable();
    level utility::flag_set("mechanic_killed");
    ent.var_48960fedb514aedd = 1;
    wait 0.25;
    ent kill();
    storage_int = zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_7df80fbfdd3e3d9c") ?? 0;
    storage_int = utility::function_5362640c80ccf9c5(storage_int, 1);
    zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_7df80fbfdd3e3d9c", storage_int);
    level.var_2b5fa68e6a533218.var_282fdcfedaebd2c8 thread function_74801da6071cccb4(ent.origin);
    level.var_b0a198b879431346[level.var_b0a198b879431346.size] = ent;

    if(level.var_b0a198b879431346.size == 3) {
      level utility::flag_set("rm_finished");
      overlord::playevent(#"last_lightning_strike", level.players);
      function_e237bf348825a45();
      level.var_2b5fa68e6a533218.var_ecc347ac46bbd82c++;
      level thread function_4350df6f8255caf6();
    }

    level utility::flag_clear("mechanic_trapped");
    level notify(#"mechanic_complete");
  }
}

function function_95c8ebe554568145(radius) {
  if(level.europa) {
    radius = arrayremove(radius, level.europa);
  }

  foreach(ai in radius) {
    if(isalive(ai)) {
      ai namespace_f4f7019540228268::stun("deadwire", 8, undefined, "shocked_on", undefined, "electrical");
      wait 8;

      if(isalive(ai)) {
        ai kill();
      }
    }
  }
}

function function_3b2045d47235cf38(params) {
  if(!self.var_75df36ef28a0d2cc) {
    return;
  }

  if(self.var_f2bc035a31b7e81b.script_noteworthy != "mq_rm_waitress" && self.var_f2bc035a31b7e81b.script_noteworthy != "mq_rm_trucker" && self.var_f2bc035a31b7e81b.script_noteworthy != "mq_rm_mechanic") {
    return;
  }

  var_614ba0a0972c2c85 = function_955f614470e71cb2(level.var_2b5fa68e6a533218.var_a35c0e09a86a04ec.origin, 250);
  var_614b9da0972c25ec = function_955f614470e71cb2(level.var_2b5fa68e6a533218.var_53f5aa5e19ca282e.origin, 250);
  var_614bb6a0972c5ce7 = function_955f614470e71cb2(level.var_2b5fa68e6a533218.var_282fdcfedaebd2c8.origin, 250);
  var_847d084dec62c9ef = arraycombineunique(var_614ba0a0972c2c85, var_614b9da0972c25ec, var_614bb6a0972c5ce7);
  level utility::array_delete(var_847d084dec62c9ef);
  spawn_origin = self.var_f2bc035a31b7e81b;
  utility::delaythread(5, &function_ae030cf9fd7a4d00, spawn_origin);
}

function private function_ae030cf9fd7a4d00(var_23c2913362468818) {
  level zm_utility::function_157b74f7b9e1ef04(var_23c2913362468818.origin);

  if(!level utility::flag("waitress_killed") && !isDefined(level.var_2b5fa68e6a533218.var_a35c0e09a86a04ec.scene_ents["actors"][0])) {
    level.var_2b5fa68e6a533218.var_a35c0e09a86a04ec thread namespace_2304945b2f8bccb::function_1c202629fc51a01b();
  }

  if(!level utility::flag("trucker_killed") && !isDefined(level.var_2b5fa68e6a533218.var_53f5aa5e19ca282e.scene_ents["actors"][0])) {
    level.var_2b5fa68e6a533218.var_53f5aa5e19ca282e thread namespace_2304945b2f8bccb::function_1c202629fc51a01b();
  }

  if(!level utility::flag("mechanic_killed") && !isDefined(level.var_2b5fa68e6a533218.var_282fdcfedaebd2c8.scene_ents["actors"][0])) {
    level.var_2b5fa68e6a533218.var_282fdcfedaebd2c8 thread namespace_2304945b2f8bccb::function_1c202629fc51a01b();
  }
}

function function_e237bf348825a45() {
  level thread function_7d2d8b432a8b5b8d();
  level callback::remove("ww_magic_missile_fired", &function_da229b62a7811c8a);

  foreach(player in level.players) {
    player playlocalsound(#"hash_c4d2fe608ba4f4b8");
    player playlocalsound(#"hash_18dd9f0b3955e925");
  }

  level.var_2b5fa68e6a533218.var_689ee4a098cdca99 setscriptablepartstate("visual", "off");
  level.var_2b5fa68e6a533218.var_689ee4a098cdca99 setscriptablepartstate("audio", "off");
  level thread namespace_3a4065374e79757b::function_e9fd14ede793ef0d("rom_music");
  scriptable::function_dc174fecebb79952(&function_e5ac8e5a0a840663);
  scriptable::function_dc174fecebb79952(&function_26fe0f89b1588c69);
  level callback::remove("on_round_end", &function_9fcc03f14b0df158);
  level callback::remove("on_round_start", &function_9341edf52a130859);
  level.var_2b5fa68e6a533218 utility::ent_flag_clear("exit_clock_triggered");
  level utility::flag_clear("storm_round_active");
  level utility::flag_set("rm_complete");
  level val::reset("task_firefly_lightning", "task_logic_activate");
  level thread function_51f12524c830dd09();
}

function function_7d2d8b432a8b5b8d() {
  a_players = arrayrandomize(level.players);

  foreach(player in a_players) {
    var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(#"hash_f50cf62b30b2edb7");

    if(var_db75d3de862ce072) {
      return;
    }
  }

  foreach(player in a_players) {
    var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(#"hash_f50cf62b30b2edb7", #"bc_flavor_player_positive");

    if(var_db75d3de862ce072) {
      return;
    }
  }
}

function function_dc9369c6243aae27(params) {
  foreach(player in level.players) {
    player.var_77898ab40e53d0ae = player zone_manager::get_current_zone();

    if(isalive(player) && (player.var_77898ab40e53d0ae.script_zone_name == "zone_exit115_pump_roof" || player.var_77898ab40e53d0ae.script_zone_name == "zone_exit115_gas_roof" || player.var_77898ab40e53d0ae.script_zone_name == "zone_exit115_gas" || player.var_77898ab40e53d0ae.script_zone_name == "zone_exit115_close_to_launchpad" || player.var_77898ab40e53d0ae.script_zone_name == "zone_exit115" || player.var_77898ab40e53d0ae.script_zone_name == "zone_exit115_close_to_sunken" || player.var_77898ab40e53d0ae.script_zone_name == "zone_exit115_diner" || player.var_77898ab40e53d0ae.script_zone_name == "zone_exit115_diner_roof" || player.var_77898ab40e53d0ae.script_zone_name == "zone_exit115_diner_parking")) {
      return;
    }
  }

  var_c24810cb2a758563 = [level.var_2b5fa68e6a533218.var_a35c0e09a86a04ec, level.var_2b5fa68e6a533218.var_53f5aa5e19ca282e, level.var_2b5fa68e6a533218.var_282fdcfedaebd2c8];

  foreach(var_d233e16c76a2f417 in var_c24810cb2a758563) {
    if(!var_d233e16c76a2f417.isplaying) {
      continue;
    }

    var_33c29c7734ab4ba9 = var_d233e16c76a2f417.scene_ents["actors"][0];

    if(!isalive(var_33c29c7734ab4ba9)) {
      continue;
    }

    var_33c29c7734ab4ba9 utility::function_7c10ea82c1e305b8("simple_dissolve", "fade_out");
    wait 0.25;

    if(isalive(var_33c29c7734ab4ba9)) {
      var_33c29c7734ab4ba9.var_48960fedb514aedd = 1;
      var_33c29c7734ab4ba9.nocorpse = 1;
      var_33c29c7734ab4ba9.var_a13bed1ac47e1b2c = 1;
      var_33c29c7734ab4ba9 kill();
    }
  }
}

function function_74801da6071cccb4(var_1f0eaf3c0895040a) {
  self.var_c62d300b95955020.linkedparent.origin = var_1f0eaf3c0895040a + (0, 0, 24);
  wait 0.5;
  self.var_c62d300b95955020 utility::function_32b24db3127bff40("body", "ready_nohealth_white");
  wait 10;
  self.var_c62d300b95955020 thread function_51e889cea6b518fe(20);
}

function private function_e7d384d24c7e626b(params, effect_id) {
  [ent] = self.scene_ents["actors"];

  if(!ent) {
    return;
  }

  if(!ent callback::exists(#"on_ai_killed", &function_3b2045d47235cf38)) {
    ent callback::add(#"on_ai_killed", &function_3b2045d47235cf38);
  }

  ent val::set("mq_exit_lw", "ignoreme", 1);
  ent val::set("mq_exit_lw", "ammomod_immune", 1);
  ent val::set("mq_exit_lw", "disallow_knockdown", 1);
  ent.health = 5000;
  ent.var_7ee152b43c7188e1 = 1;
  ent.nocorpse = 1;
  ent.no_powerups = 1;
  ent.var_bfbdd882fff3fed0 = 1;
  ent.var_772c1d46c61305f8 = 1;
  ent.var_825b17c932865df = 1;
  ent.var_15598d8e493afe88 = 1;
  ent.var_a13bed1ac47e1b2c = 1;
  ent.var_5fd54450fc8a5f1f = 1;
  ent.var_5927d2279779cec0 = 0;
  ent.ignore_enemy_count = 1;
  ent.var_eb92c31552620100 = 1;
  ent.var_b7336f8de223f9ec = 0;
  ent.var_19238dbcc969affa = 0;
  ent.var_3807d4363cfee498 = 1;
  ent.forceannihilate = 1;
  ent.var_be5ccf6d16f6b59e = 1;
  ent.var_bce0df8eeb62e23 = 1;
  ent val::set("mq_exit_lw", "ignore_cleanup", 1);
  ent val::set("mq_exit_lw", "allow_secondary_attack_damage", 1);
  ent val::set("mq_exit_lw", "allow_brot", 0);
  ent val::set("mq_exit_lw", "death", 0);
  ent val::set("mq_exit_lw", "damage", 0);

  if(self.isplaying) {
    ent val::set("mq_exit_lw", "death", 1);
    ent val::set("mq_exit_lw", "damage", 1);

    if(ent && ent tagexists("j_spineupper")) {
      level thread function_a0136d848c35e792(0.5, effect_id, ent, "j_spineupper");
    }

    ent.isanimating = 1;
    ent.kiastring = #"zombie_kia_mission_kill";
    ent utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
    level thread function_51f12524c830dd09();
  }
}

function private function_a0136d848c35e792(delay, effectid, entity, tag) {
  level endon(#"game_ended");
  entity endon(#"death");
  wait delay;

  if(entity) {
    playFXOnTag(effectid, entity, tag);
  }
}

function private function_dd99a71e4a101282(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    if(b_skipped) {
      storage_int = utility::function_5362640c80ccf9c5(0, 1);
      storage_int = utility::function_5362640c80ccf9c5(storage_int, 2);
      storage_int = utility::function_5362640c80ccf9c5(storage_int, 3);
      zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_7df80fbfdd3e3d9c", storage_int);
    }

    level thread function_4c18626961fedcc0();
    level utility::flag_set("rm_complete");

    if(!level zm_quest::function_b0a5181ebe7bb905()) {
      level scriptable::function_dc174fecebb79952(&function_659a33e06466f4ca);

      if(level.var_cafc1e8d77bae3f5) {
        foreach(var_77370fbfd915fa28 in level.var_cafc1e8d77bae3f5) {
          var_77370fbfd915fa28 setscriptablepartstate("sparks", "off");
          var_77370fbfd915fa28.active = 0;
        }
      }
    }
  }

  level utility::flag_wait("rm_complete");
  level scriptable::function_dc174fecebb79952(&function_659a33e06466f4ca);

  if(!function_dc6a8903cbb1d35a() && level.var_2b5fa68e6a533218.var_f2b547d6a287fbb6 == #"hash_a9ec022910499c23") {
    level zm_quest::function_fb3af5600f6a9441(0, 1, #"sat_zm_quest_firefly_ui", #"hash_a9ec022910499c23");
    level.var_2b5fa68e6a533218.var_f2b547d6a287fbb6 = undefined;
  }

  level callback::remove("on_round_end", &function_9fcc03f14b0df158);
  level callback::remove("on_round_start", &function_9341edf52a130859);
  level callback::remove(#"europa_activated", &function_d5f365891568f2e3);
  level callback::remove(#"hash_37755561c52ab458", &function_eb72bd0fbdf08bba);
  level callback::remove("zone_changed", &function_dc9369c6243aae27);
  level thread function_51f12524c830dd09();
}

function private function_7a1543589492469e(b_skipped, var_97787b06ac7d7c0f) {
  level thread function_51f12524c830dd09();
}

function private function_35b389162ffda45c(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("MQ_STEP_18_SUBPART_1_PART_1_COMPLETE");
  level utility::flag_wait("MQ_STEP_18_SUBPART_1_PART_2_COMPLETE");
}

function private function_485887b4007e47ad(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped && !var_97787b06ac7d7c0f) {
    foreach(var_bc006453d24e4625 in level.var_2b5fa68e6a533218.var_ef34f022f6878042) {
      var_bc006453d24e4625 function_5c05657b7f838097();
    }
  }
}

function private function_90af5b0ee9979fb1(b_skipped, var_97787b06ac7d7c0f) {
  if(!level utility::flag("MQ_STEP_18_SUBPART_2_SETUP_COMPLETE")) {
    function_6eb922f384db03c2();
  }

  if(!b_skipped) {
    function_3123f4b0d810d110();
    level utility::flag_wait("MQ_STEP_18_COMPLETE");
  }
}

function private function_195835814d3f5928(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    function_9967f2afb4e83953(var_97787b06ac7d7c0f);
    level thread function_75dc7be36c68240b();
  }
}

function private function_a0f80f5f77902345() {
  level.var_2b5fa68e6a533218.var_34d7fcb669434dc4 = utility::getStructArray("rob_t_start", "targetname");

  foreach(struct in level.var_2b5fa68e6a533218.var_34d7fcb669434dc4) {
    struct function_18683c611198a2c8(struct.origin, struct.angles);
    struct.var_c62d300b95955020 setscriptablepartstate("body", "ready_nohealth");
  }

  level.var_2b5fa68e6a533218.var_c1b4af25d38a0549 = utility::getStructArray("rob_tme_scramble", "targetname");
  level function_ba700cbf48f78c97();

  if(level zm_save::function_1dda3554974a999e()) {
    function_8e46b9f293d2d49c();
  }

  level utility::flag_set("mq_rob_assets_init");
}

function private function_8e46b9f293d2d49c() {
  level endon(#"game_ended");
  var_e660742656863905 = zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_c2611c99fced9d6a");

  if(var_e660742656863905) {
    switch (var_e660742656863905) {
      case 1:
        level.var_2b5fa68e6a533218.var_ef34f022f6878042[1] function_5c05657b7f838097();
        break;
      case 2:
        level.var_2b5fa68e6a533218.var_ef34f022f6878042[2] function_5c05657b7f838097();
        break;
      case 3:
        level.var_2b5fa68e6a533218.var_ef34f022f6878042[1] function_5c05657b7f838097();
        level.var_2b5fa68e6a533218.var_ef34f022f6878042[2] function_5c05657b7f838097();
        break;
      default:
        assertmsg("<dev string:xe4>");
        break;
    }

    return;
  }

  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_b41d9ae7533d062", 0);
  }
}

function private function_75dc7be36c68240b() {
  level endon(#"game_ended");
  level utility::flag_wait("mq_rob_assets_init");
  level utility::flag_wait("mq_asset_setup_complete");
  var_6571e60aa4dd38e9 = function_c64ef284017f7618();

  if(!isDefined(var_6571e60aa4dd38e9)) {
    function_833068d37e562839();
    var_6571e60aa4dd38e9 = function_c64ef284017f7618();
  }

  foreach(var_f75ed44302e9e434, var_bfa63142dae9c774 in level.var_2b5fa68e6a533218.var_3a88947d03fceef9) {
    var_a328dda496000c8f = var_f75ed44302e9e434 * 2;
    var_cb55da3209786166 = getsubstr(var_6571e60aa4dd38e9, var_a328dda496000c8f, var_a328dda496000c8f + 1);
    var_3c5d0152c915b228 = getsubstr(var_6571e60aa4dd38e9, var_a328dda496000c8f + 1, var_a328dda496000c8f + 2);
    level.var_2b5fa68e6a533218.var_bbf63f26705e4e9[var_f75ed44302e9e434] setscriptablepartstate("code", var_cb55da3209786166 + var_3c5d0152c915b228);
  }
}

function private function_ba700cbf48f78c97() {
  level utility::flag_clear("MQ_STEP_18_SUBPART_1_PART_1_COMPLETE");
  level utility::flag_clear("MQ_STEP_18_SUBPART_1_PART_2_COMPLETE");
  level thread function_51f12524c830dd09();

  foreach(index, var_bc006453d24e4625 in level.var_2b5fa68e6a533218.var_ef34f022f6878042) {
    var_bc006453d24e4625 thread function_146462c5814ca781(index);
    var_bc006453d24e4625.var_7939d68e42f921ad setCanDamage(1);
    var_bc006453d24e4625.var_7939d68e42f921ad.health = 99999;
    var_bc006453d24e4625 thread function_6be987315176fe18();
    var_bc006453d24e4625 setscriptablepartstate("time_vfx", "off");
    var_bc006453d24e4625 setscriptablepartstate("audio", "amb_fast");
  }

  level thread function_e0b1bf200165ffca();
}

function private function_6be987315176fe18() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"time_harnessed");

  while(true) {
    self.var_7939d68e42f921ad waittill(#"damage", amount, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon);
    player = attacker;

    if(isPlayer(player) && objweapon.basename == "sat_ww_firefly_ee_zm" && player.projectile.var_54428b34faf5dd20) {
      function_5c05657b7f838097(attacker);
      return;
    }
  }
}

function private function_146462c5814ca781(index) {
  self notify(#"hash_e94b3da243fe58c8");
  self endon(#"hash_e94b3da243fe58c8");
  level endon(#"game_ended");
  self endon(#"death");
  utility::ent_flag_clear("time_harnessed");
  self endon(#"time_harnessed");

  if(index == 0) {
    wait 1;
  }

  if(!self.var_4c1cb74fbd599725) {
    var_4c1cb74fbd599725 = utility::spawn_tag_origin(self.origin, self.angles);
    utility::scriptable_setparententity(var_4c1cb74fbd599725);
    self.var_7939d68e42f921ad linkTo(var_4c1cb74fbd599725);
    self.var_4c1cb74fbd599725 = var_4c1cb74fbd599725;
  }

  while(true) {
    self.var_4c1cb74fbd599725 rotateby((0, 180, 0), 0.5);
    self.var_4c1cb74fbd599725 waittill(#"rotatedone");
    self.var_4c1cb74fbd599725 rotateby((0, 180, 0), 0.5);
    self.var_4c1cb74fbd599725 waittill(#"rotatedone");
  }
}

function private function_44c4e8c77dc5f1c3() {
  self notify(#"hash_22a104113e3dcd6");
  self endon(#"hash_22a104113e3dcd6");
  level endon(#"game_ended");
  self endon(#"death");
  level endon(#"hash_1a206c10356c3e9");

  if(!self.var_4c1cb74fbd599725) {
    var_4c1cb74fbd599725 = utility::spawn_tag_origin(self.origin, self.angles);
    utility::scriptable_setparententity(var_4c1cb74fbd599725);
    self.var_7939d68e42f921ad linkTo(var_4c1cb74fbd599725);
    self.var_4c1cb74fbd599725 = var_4c1cb74fbd599725;
  }

  while(true) {
    self.var_4c1cb74fbd599725 rotateby((0, 180, 0), 2);
    self.var_4c1cb74fbd599725 waittill(#"rotatedone");
    self.var_4c1cb74fbd599725 rotateby((0, 180, 0), 2);
    self.var_4c1cb74fbd599725 waittill(#"rotatedone");
  }
}

function private function_5c05657b7f838097(player) {
  if(isDefined(player)) {
    player damagefeedback::updatehitmarker("standard", 0, 0, 0, undefined);
  }

  self setscriptablepartstate("time_vfx", "time_effected");
  self setscriptablepartstate("audio", "amb_slow");
  thread function_44c4e8c77dc5f1c3();
  zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_c2611c99fced9d6a", self.var_a90f130e22ae58a1);

  if(!utility::flag("MQ_STEP_18_SUBPART_1_PART_1_COMPLETE")) {
    level utility::flag_set("MQ_STEP_18_SUBPART_1_PART_1_COMPLETE");

    if(player) {
      level thread battlechatter_mp::trysaylocalsound(player, #"hash_5212ed7ec42f115a", 1);
    }
  } else {
    level utility::flag_set("MQ_STEP_18_SUBPART_1_PART_2_COMPLETE");
    zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_c2611c99fced9d6a", 3);

    if(player) {
      player thread zm_vo::function_8c1a12974bd11f01(#"hash_f6f76c8a28c0d57c", #"bc_flavor_player_positive", 1);
    }
  }

  utility::ent_flag_set("time_harnessed");
}

function private function_3123f4b0d810d110() {
  level endon(#"game_ended");
  level utility::flag_wait("mq_asset_setup_complete");
  level utility::flag_wait("mq_rob_assets_init");
  level val::set("task_firefly_rocket_launch", "task_logic_activate", 0);
  scriptable::scriptable_adddamagedcallback(&function_42a952e37e04b8fa);
  level thread function_8d90a438c3e65014();

  if(!zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_b41d9ae7533d062")) {
    level function_833068d37e562839();
  }

  level thread function_9d00e12088190ee5();

  foreach(var_f75ed44302e9e434, var_bfa63142dae9c774 in level.var_2b5fa68e6a533218.var_3a88947d03fceef9) {
    var_bfa63142dae9c774 thread function_28214c1e92ca8833(var_f75ed44302e9e434);
  }

  level thread function_51f12524c830dd09();
  level thread function_4939e613a3d41df0();
}

function private function_e0b1bf200165ffca() {
  foreach(struct in level.var_2b5fa68e6a533218.var_34d7fcb669434dc4) {
    struct thread function_4c537fac1c57d014("MQ_STEP_18_SUBPART_1_PART_2_COMPLETE");
  }
}

function private function_4c537fac1c57d014(var_68b32a8bafee7061, var_135404d5ea44612a = 4) {
  level endon(#"game_ended");
  self.var_c62d300b95955020.linkedparent endon(#"stop_pathing");
  level endon(var_68b32a8bafee7061);
  wait randomfloatrange(0.5, var_135404d5ea44612a);
  self.var_c62d300b95955020 setscriptablepartstate("body", "pathing");
  a_structs = self.var_c62d300b95955020.path_array;

  if(!a_structs) {
    a_structs = [];
    a_structs[a_structs.size] = self.origin;
    var_ed92d3edd3eded9 = utility::getStruct(self.target, "targetname");

    if(isDefined(var_ed92d3edd3eded9)) {
      a_structs[a_structs.size] = var_ed92d3edd3eded9.origin;

      while(isDefined(var_ed92d3edd3eded9.target)) {
        var_ed92d3edd3eded9 = utility::getStruct(var_ed92d3edd3eded9.target, "targetname");
        a_structs[a_structs.size] = var_ed92d3edd3eded9.origin;
      }
    }

    a_structs[a_structs.size] = self.origin;
  }

  while(true) {
    self.var_c62d300b95955020.linkedparent utility::function_2159dd4196ff4b81(a_structs, var_135404d5ea44612a, 1, 1, 1, 1, 0.2);
  }
}

function private function_8d90a438c3e65014() {
  foreach(struct in level.var_2b5fa68e6a533218.var_34d7fcb669434dc4) {
    struct thread function_e8e5721a3b8d9f8a();
  }
}

function private function_e8e5721a3b8d9f8a() {
  level endon(#"game_ended");
  self.var_c62d300b95955020.linkedparent notify(#"stop_curve");
  self.var_c62d300b95955020.linkedparent notify(#"hash_e661f1eb81919568");
  waitframe();
  var_bdd5725ddde1a788 = utility::getStruct(self.script_noteworthy, "targetname");
  self.var_c62d300b95955020.linkedparent moveTo(var_bdd5725ddde1a788.origin, 2);
  wait 2;
  self.var_c62d300b95955020 setscriptablepartstate("body", "ready_nohealth_small");
}

function private function_19af7fff2800627e(var_97787b06ac7d7c0f) {
  foreach(struct in level.var_2b5fa68e6a533218.var_34d7fcb669434dc4) {
    struct thread function_e7bac44a0a1817b3(var_97787b06ac7d7c0f);
  }
}

function private function_e7bac44a0a1817b3(var_97787b06ac7d7c0f) {
  level endon(#"game_ended");
  self.var_c62d300b95955020 setscriptablepartstate("body", "ready_nohealth_white");
  wait 5;
  self.var_c62d300b95955020 utility::function_32b24db3127bff40("body", "pathing_white");
  var_1ab62e0234da10d9 = utility::getStruct(self.script_noteworthy, "targetname");
  var_363a9bdf772ac53 = utility::getStruct(var_1ab62e0234da10d9.target, "targetname");
  self.var_c62d300b95955020.linkedparent moveTo(var_363a9bdf772ac53.origin, 0.75);
  self.var_c62d300b95955020.linkedparent waittill(#"movedone");
  self.var_c62d300b95955020 function_51e889cea6b518fe(undefined, var_97787b06ac7d7c0f);
}

function private function_51e889cea6b518fe(var_df7ddbdfac54c14c = 10, var_5659d238633982c6) {
  level endon(#"game_ended");
  self endon(#"hash_f22860f3763c8ebe");

  if(self.var_fbe467ccf23756e9) {
    return;
  }

  self.var_fbe467ccf23756e9 = 1;
  self.linkedparent notify(#"stop_curve");
  self.linkedparent notify(#"hash_e661f1eb81919568");
  self.linkedparent notify(#"stop_pathing");
  waitframe();
  utility::function_32b24db3127bff40("body", "pathing_white_pyramid");
  wait 1.25;
  var_e5380d1478701a4 = utility::getStruct("fmq_tme_p_s_l", "targetname");

  if(!self.linkedparent) {
    assertmsg("<dev string:x110>");
    return;
  }

  if(var_5659d238633982c6) {
    wait randomfloatrange(0, 4);
  } else {
    self.linkedparent utility::function_2159dd4196ff4b81([self.origin, var_e5380d1478701a4.origin], var_df7ddbdfac54c14c, 1, 1, 1, 1, 0.5);
  }

  if(!isDefined(level.var_2b5fa68e6a533218.var_bf0258f4b25a417d)) {
    level.var_2b5fa68e6a533218.var_bf0258f4b25a417d = [];
  }

  level.var_2b5fa68e6a533218.var_bf0258f4b25a417d[level.var_2b5fa68e6a533218.var_bf0258f4b25a417d.size] = self;

  if(level.var_2b5fa68e6a533218.var_bf0258f4b25a417d.size == 12) {
    level.var_2b5fa68e6a533218 utility::ent_flag_set("is_all_tmes_orbiting");
  }

  var_7c722b71bebbfdde = function_a4d0d29cca6913e0();

  while(self.linkedparent) {
    self.linkedparent thread utility::follow_circle(1465, 4, var_e5380d1478701a4.origin, 1, var_7c722b71bebbfdde, undefined, undefined, 0);
    waitframe();
    self.linkedparent waittill(#"hash_178b30eec613e765");
  }
}

function private function_a4d0d29cca6913e0() {
  angle = level.var_2b5fa68e6a533218.var_bf0258f4b25a417d.size * 16.363;

  switch (level.var_2b5fa68e6a533218.var_bf0258f4b25a417d.size + 1) {
    case 1:
      return (angle, 0, 0);
    case 2:
      return (angle, 30, 0);
    case 3:
      return (angle, 150, 0);
    case 4:
      return (angle, 60, 0);
    case 5:
      return (angle, 180, 0);
    case 6:
      return (angle, 90, 0);
    case 7:
      return (angle, 120, 0);
    case 8:
      return (angle, 30, 0);
    case 9:
      return (angle, 180, 0);
    case 10:
      return (angle, 150, 0);
    case 11:
      return (angle, 60, 0);
    case 12:
      return (angle, 0, 30);
    default:
      return;
  }
}

function private function_6eb922f384db03c2() {
  level.var_2b5fa68e6a533218.var_56c393dc73005358 = ["110020130207", "171402100419", "041306081304", "220400151413"];
  level utility::flag_set("MQ_STEP_18_SUBPART_2_SETUP_COMPLETE");
}

function private function_833068d37e562839() {
  var_bcd61fd5ba205348 = randomint(4);
  zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_b41d9ae7533d062", var_bcd61fd5ba205348);
}

function private function_c64ef284017f7618() {
  var_bcd61fd5ba205348 = zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_b41d9ae7533d062");
  return level.var_2b5fa68e6a533218.var_56c393dc73005358[var_bcd61fd5ba205348];
}

function private function_9d00e12088190ee5(var_bcd61fd5ba205348) {
  level endon(#"game_ended");
  level endon(#"MQ_STEP_18_COMPLETE");
  level endon(#"hash_1a206c10356c3e9");
  var_6571e60aa4dd38e9 = function_c64ef284017f7618();

  while(true) {
    i = 0;

    while(i < var_6571e60aa4dd38e9.size) {
      var_cb55da3209786166 = getsubstr(var_6571e60aa4dd38e9, i, i + 1);
      var_3c5d0152c915b228 = getsubstr(var_6571e60aa4dd38e9, i + 1, i + 2);
      var_e2d472ed836651cd = getsubstr(var_6571e60aa4dd38e9, i + 2, i + 3);
      var_39cdb9c4c33f587c = getsubstr(var_6571e60aa4dd38e9, i + 3, i + 4);
      level.var_2b5fa68e6a533218.var_3df89a9ad0d870d9[1] setscriptablepartstate("symbol", var_cb55da3209786166 + var_3c5d0152c915b228);
      level.var_2b5fa68e6a533218.var_3df89a9ad0d870d9[2] setscriptablepartstate("symbol", var_e2d472ed836651cd + var_39cdb9c4c33f587c);
      wait 2;
      i += 4;
    }

    waitframe();
  }
}

function private function_28214c1e92ca8833(var_f75ed44302e9e434) {
  level endon(#"game_ended");
  level endon(#"MQ_STEP_18_COMPLETE");
  utility::ent_flag_clear("button_shot");
  self endon(#"button_shot");
  level endon(#"hash_1a206c10356c3e9");
  wait randomfloatrange(0, 2);
  var_a328dda496000c8f = var_f75ed44302e9e434 * 2;

  while(true) {
    for(i = 0; i < 4; i++) {
      var_858ab1ccd22a8999 = level.var_2b5fa68e6a533218.var_56c393dc73005358[i];
      var_cb55da3209786166 = getsubstr(var_858ab1ccd22a8999, var_a328dda496000c8f, var_a328dda496000c8f + 1);
      var_3c5d0152c915b228 = getsubstr(var_858ab1ccd22a8999, var_a328dda496000c8f + 1, var_a328dda496000c8f + 2);
      level.var_2b5fa68e6a533218.var_bbf63f26705e4e9[var_f75ed44302e9e434] setscriptablepartstate("code", var_cb55da3209786166 + var_3c5d0152c915b228);
      wait 0.75;
    }
  }
}

function private function_42a952e37e04b8fa(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != % "zm_sat_firefly_mq_rob_circle") {
    return;
  }

  if(instance utility::ent_flag("button_shot")) {
    return;
  }

  instance utility::ent_flag_set("button_shot");
  playsoundatpos(instance.origin, #"hash_aad611355c024e78");

  if(isPlayer(eattacker)) {
    level.var_2b5fa68e6a533218.var_1f67860f50883a5a = eattacker;
    eattacker damagefeedback::updatehitmarker("standard", 0, 0, 0, undefined);
  }

  if(level zm_quest::function_b0a5181ebe7bb905() && !instance function_14cb2495ac1427e8()) {
    level thread function_c0377aeb32ffe142();
    return;
  }

  level thread function_51f12524c830dd09();

  if(!level utility::flag("MQ_STEP_18_SUBPART_2_IN_PROGRESS")) {
    level utility::flag_set("MQ_STEP_18_SUBPART_2_IN_PROGRESS");
    level thread function_25adfff052a3a6ec();
  }
}

function private function_14cb2495ac1427e8() {
  var_81ab6a37bde3dbbf = 0;

  for(i = 0; i < level.var_2b5fa68e6a533218.var_3a88947d03fceef9.size; i++) {
    button = level.var_2b5fa68e6a533218.var_3a88947d03fceef9[i];

    if(self == button) {
      var_81ab6a37bde3dbbf = i;
      break;
    }
  }

  var_59d37da6fef62603 = level.var_2b5fa68e6a533218.var_bbf63f26705e4e9[var_81ab6a37bde3dbbf] getscriptablepartstate("code");
  var_4ee7607ad46bd62d = function_c64ef284017f7618();
  var_a328dda496000c8f = var_81ab6a37bde3dbbf * 2;
  var_cb55da3209786166 = getsubstr(var_4ee7607ad46bd62d, var_a328dda496000c8f, var_a328dda496000c8f + 1);
  var_3c5d0152c915b228 = getsubstr(var_4ee7607ad46bd62d, var_a328dda496000c8f + 1, var_a328dda496000c8f + 2);

  if(var_59d37da6fef62603 == var_cb55da3209786166 + var_3c5d0152c915b228) {
    return true;
  }

  return false;
}

function private function_25adfff052a3a6ec() {
  self notify(#"hash_c950fafdaea23725");
  self endon(#"hash_c950fafdaea23725");
  level endon(#"game_ended");
  level endon(#"MQ_STEP_18_COMPLETE");
  level endon(#"hash_1a206c10356c3e9");
  zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_c2611c99fced9d6a", 0);
  wait 300;
  level utility::flag_clear("MQ_STEP_18_SUBPART_2_IN_PROGRESS");
  level thread function_c0377aeb32ffe142();
}

function private function_4939e613a3d41df0() {
  level endon(#"game_ended");
  level endon(#"hash_1a206c10356c3e9");
  level utility::array_wait(level.var_2b5fa68e6a533218.var_3a88947d03fceef9, "button_shot");
  level function_4aa0dfb4467145c9();
}

function private function_4aa0dfb4467145c9() {
  var_326b5d27a0c73e29 = "";

  for(i = 0; i < level.var_2b5fa68e6a533218.var_bbf63f26705e4e9.size; i++) {
    var_82e30c4150fe2cf4 = level.var_2b5fa68e6a533218.var_bbf63f26705e4e9[i];
    var_84140d7a4aab8a5 = var_82e30c4150fe2cf4 getscriptablepartstate("code");
    var_326b5d27a0c73e29 += var_84140d7a4aab8a5;
  }

  if(var_326b5d27a0c73e29 == function_c64ef284017f7618()) {
    level thread function_9967f2afb4e83953();
    return;
  }

  level thread function_c0377aeb32ffe142();
}

function private function_9967f2afb4e83953(var_97787b06ac7d7c0f = 0) {
  zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_c2611c99fced9d6a", 3);

  if(!var_97787b06ac7d7c0f) {
    level thread function_6c6e6127c7bb2be1();
  }

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    zm_quest::function_317ab028e5aff982();
    level utility::flag_set("mq_guidance_delay_update_active");
    level zm_quest::function_fba942a1cfd85f5d(1, 1, #"hash_1e69a942eb882c54", #"hash_af8dd385a89e6f86");
    level zm_quest::function_fb3af5600f6a9441(4, 1, #"hash_1e69a942eb882c54", #"hash_af8dd385a89e6f86");
    level utility::delaythread(24.25, &utility::flag_clear, "mq_guidance_delay_update_active");
  }

  level thread function_51f12524c830dd09();
  level utility::flag_set("MQ_STEP_18_COMPLETE");
  scriptable::function_dc174fecebb79952(&function_42a952e37e04b8fa);
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"rocket_launch");
  level thread function_218caf1aecacc4b2(var_97787b06ac7d7c0f);
  level thread function_19af7fff2800627e(var_97787b06ac7d7c0f);
  level.var_2b5fa68e6a533218.var_3df89a9ad0d870d9[1] setscriptablepartstate("symbol", "off");
  level.var_2b5fa68e6a533218.var_3df89a9ad0d870d9[2] setscriptablepartstate("symbol", "off");
  level val::reset("task_firefly_rocket_launch", "task_logic_activate");

  iprintln("<dev string:x16d>");
}

function private function_c0377aeb32ffe142(var_97787b06ac7d7c0f = 0) {
  level endon(#"game_ended");
  level notify(#"hash_1a206c10356c3e9");
  zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_c406b8b62698fbdf", 1);
  level val::reset("task_firefly_rocket_launch", "task_logic_activate");
  println("<dev string:x181>");

  foreach(var_82e30c4150fe2cf4 in level.var_2b5fa68e6a533218.var_bbf63f26705e4e9) {
    var_82e30c4150fe2cf4 setscriptablepartstate("code", "off");
  }

  level.var_2b5fa68e6a533218.var_3df89a9ad0d870d9[1] setscriptablepartstate("symbol", "off");
  level.var_2b5fa68e6a533218.var_3df89a9ad0d870d9[2] setscriptablepartstate("symbol", "off");
  level thread function_3bc6b66dd1405335();
  level function_ba700cbf48f78c97();

  if(!var_97787b06ac7d7c0f) {
    zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_c2611c99fced9d6a", 0);
  }

  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_b41d9ae7533d062", 0);
  }

  level utility::flag_wait("MQ_STEP_18_SUBPART_1_PART_1_COMPLETE");
  level utility::flag_wait("MQ_STEP_18_SUBPART_1_PART_2_COMPLETE");
  level function_3123f4b0d810d110();
}

function private function_218caf1aecacc4b2(var_97787b06ac7d7c0f = 0) {
  level endon(#"game_ended");

  if(level utility::flag("launched_rocket")) {
    return;
  }

  level utility::flag_set("launched_rocket");

  if(var_97787b06ac7d7c0f) {
    level.var_2b5fa68e6a533218.var_6d8315922e18d6ea setscriptablepartstate("body", "rocket_launch_skip");
    level.var_2b5fa68e6a533218.var_495811384d1534d7 setscriptablepartstate("body", "rocket_launch_skip");
    level.var_2b5fa68e6a533218.var_c2c3b59126cc5902 freescriptable();
    return;
  }

  foreach(player in level.players) {
    player thread zm_utility::function_9cf333522f114129(1, 0.3, 1);
    player val::set("mq_rob", "round_spawning_ignore_player", 1);
  }

  zm_quest::function_97dffdc4f7e787fe(undefined, undefined, undefined, undefined, 0, undefined, undefined, undefined, undefined, undefined, 1);
  level waittill(#"hash_7ec73666dfbf33a7");
  level thread function_194fef29413ba8e6();
  level thread function_b2a020affcca9bf6();
  level.var_2b5fa68e6a533218.var_c2c3b59126cc5902 setscriptablepartstate("body", "rocket_launch");
  level.var_2b5fa68e6a533218.var_6d8315922e18d6ea setscriptablepartstate("body", "rocket_launch");
  level.var_2b5fa68e6a533218.var_495811384d1534d7 setscriptablepartstate("body", "rocket_launch");
  wait 24.25;
  level.var_2b5fa68e6a533218.var_c2c3b59126cc5902 freescriptable();
  level notify(#"hash_62bcf736ed0172af");
  level.var_2b5fa68e6a533218.var_ecc347ac46bbd82c++;
  level thread function_4350df6f8255caf6();

  foreach(player in level.players) {
    player val::reset_all("mq_rob");
  }
}

function private function_b2a020affcca9bf6() {
  level endon(#"game_ended");
  level endon(#"hash_62bcf736ed0172af");
  var_8a37e26b3d3ea615 = utility::getStruct("grom_r", "targetname");
  wait 4.5;
  time = 0;

  while(true) {
    if(time >= 10) {
      return;
    }

    var_f43eb6e734c44585 = getplayersinradius(var_8a37e26b3d3ea615.origin, 10000, 10000);

    if(time >= 7) {
      var_928a0a6921163787 = "low_highfreq";
      var_1488d5b0b0d8e0ea = 0.1;
    } else if(time >= 4) {
      var_928a0a6921163787 = "artillery_rumble_light";
      var_1488d5b0b0d8e0ea = 0.2;
    } else {
      var_928a0a6921163787 = "damage_heavy";
      var_1488d5b0b0d8e0ea = 0.3;
    }

    foreach(player in var_f43eb6e734c44585) {
      player playRumbleOnEntity(var_928a0a6921163787);
      player earthquakeforplayer(var_1488d5b0b0d8e0ea, 0.1, var_8a37e26b3d3ea615.origin, 10000);
    }

    time += 0.1;
    wait 0.1;
  }
}

function private function_194fef29413ba8e6() {
  level endon(#"game_ended");
  wait 5;
  s_center = utility::getStruct("grom_r_center", "targetname");
  attacker_ent = utility::spawn_script_origin(s_center.origin);
  attacker_ent.team = "team_hundred_ninety";
  timer = 0;

  while(true) {
    if(timer >= 4) {
      attacker_ent delete();
      return;
    }

    a_players = getplayersinradius(s_center.origin, 205, 500);

    foreach(player in a_players) {
      player dodamage(player.maxhealth * 0.25, s_center.origin, level.var_2b5fa68e6a533218.var_c2c3b59126cc5902, attacker_ent, "MOD_FIRE");
    }

    wait 0.5;
    timer += 0.5;
  }
}

function private function_5656b81fbea84944() {
  var_22a109586adae5b6 = utility::getStruct("fmq_vic_tme", "targetname");
  var_22a109586adae5b6 function_18683c611198a2c8(var_22a109586adae5b6.origin, var_22a109586adae5b6.angles);
  level.var_2b5fa68e6a533218.var_dee451882263a43c = var_22a109586adae5b6.var_c62d300b95955020;
  level.var_2b5fa68e6a533218.var_dee451882263a43c.interact = zm_quest::function_91f9590e98d57ff6(var_22a109586adae5b6.origin, &function_a05610f92cc35d62, &function_60d20da83619570c);
  level.var_2b5fa68e6a533218.var_dee451882263a43c.interact.myParent = level.var_2b5fa68e6a533218.var_dee451882263a43c;
  var_473cc4eb7726e3b4 = utility::getStruct("fmq_eve_tme", "targetname");
  var_473cc4eb7726e3b4.origin += (0, 0, -16);
  var_473cc4eb7726e3b4 function_18683c611198a2c8(var_473cc4eb7726e3b4.origin, var_473cc4eb7726e3b4.angles);
  level.var_2b5fa68e6a533218.var_3e348e3ca4cd9dba = var_473cc4eb7726e3b4.var_c62d300b95955020;

  foreach(var_4786b10986cc8f7f in [var_22a109586adae5b6, var_473cc4eb7726e3b4]) {
    var_4786b10986cc8f7f.var_c62d300b95955020.path_array = [var_4786b10986cc8f7f.origin];
    var_ed92d3edd3eded9 = var_4786b10986cc8f7f;

    for(;;) {
      if(!var_ed92d3edd3eded9.target) {
        break;
      }

      var_ed92d3edd3eded9 = utility::getStruct(var_ed92d3edd3eded9.target, "targetname");
      var_4786b10986cc8f7f.var_c62d300b95955020.path_array[var_4786b10986cc8f7f.var_c62d300b95955020.path_array.size] = var_ed92d3edd3eded9.origin;
    }
  }

  level utility::delaythreadendon(randomfloatrange(0.5, 4), ["game_ended", "stop_victor_pathing"], &function_7422505ad6afa4b, level.var_2b5fa68e6a533218.var_dee451882263a43c);
  level utility::delaythreadendon(randomfloatrange(0.5, 4), ["game_ended", "stop_evelyn_pathing"], &function_7422505ad6afa4b, level.var_2b5fa68e6a533218.var_3e348e3ca4cd9dba);
  level utility::flag_set("rg_tme_sbls_spawned");
}

function private function_7e06de1d80274bbc(b_skipped, var_97787b06ac7d7c0f) {
  if(var_97787b06ac7d7c0f || b_skipped) {
    level thread function_fa364c3ce66ab7da();
    return;
  }

  level utility::flag_wait("rg_tme_sbls_spawned");
  level.var_2b5fa68e6a533218.var_9fb5453968c8518c = level zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_490d7f4123a6f3d5") ?? 0;
  var_29d78b861e733f29 = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_9fb5453968c8518c, 1);
  var_af563ee767e1d6eb = utility::function_e98a690ce7443031(level.var_2b5fa68e6a533218.var_9fb5453968c8518c, 2);

  foreach(player in level.players) {
    player utility::player_prestream_assets("firefly_moviescreen", "model", ["sat_zm_firefly_moviescreen_01"], [500], -1);
  }

  level callback::remove(#"player_spawned", &function_72e1aba0d44ce004);
  level callback::add(#"player_spawned", &function_72e1aba0d44ce004);

  if(var_29d78b861e733f29) {
    level notify(#"stop_victor_pathing");
    level.var_2b5fa68e6a533218.var_dee451882263a43c thread function_51e889cea6b518fe(undefined, 1);
    level.var_2b5fa68e6a533218 utility::ent_flag_set("fmq_interact_vic");
  } else {
    level.var_2b5fa68e6a533218.var_dee451882263a43c utility::function_32b24db3127bff40("body", "ready_nohealth");
    level.var_2b5fa68e6a533218 utility::ent_flag_wait("fmq_interact_vic");
  }

  level.var_2b5fa68e6a533218.var_9fb5453968c8518c = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_9fb5453968c8518c, 1);
  level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_490d7f4123a6f3d5", level.var_2b5fa68e6a533218.var_9fb5453968c8518c);

  if(isDefined(level.var_b80a9a092fddfcaa)) {
    playsoundatpos(level.var_b80a9a092fddfcaa.origin, #"hash_fa58ad77bf3a4eee");
  }

  level thread function_51f12524c830dd09();

  if(var_af563ee767e1d6eb) {
    level notify(#"stop_evelyn_pathing");
    level.var_2b5fa68e6a533218.var_3e348e3ca4cd9dba.linkedparent.origin = level.var_2b5fa68e6a533218.var_3e348e3ca4cd9dba.path_array[0];
    level.var_2b5fa68e6a533218 utility::ent_flag_set("fmq_reels_collected");
    level thread function_fa364c3ce66ab7da();
  } else {
    level thread function_e47323afb7748df7();
    level callback::add("ww_magic_missile_fired", &function_3793facd02bf9221);
    level callback::add("ww_missle_fired", &function_6b40368c86254203);
    level scriptable::scriptable_adddamagedcallback(&function_b051dba289496384);
    level.var_2b5fa68e6a533218 utility::ent_flag_wait("fmq_reels_collected");
  }

  level.var_2b5fa68e6a533218.var_9fb5453968c8518c = utility::function_5362640c80ccf9c5(level.var_2b5fa68e6a533218.var_9fb5453968c8518c, 2);
  level zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_490d7f4123a6f3d5", level.var_2b5fa68e6a533218.var_9fb5453968c8518c);
  level.var_2b5fa68e6a533218.var_6094ff75331c5265.sbl utility::function_32b24db3127bff40("model", "hidden");
  level thread function_51f12524c830dd09();
  level.var_2b5fa68e6a533218.var_3e348e3ca4cd9dba utility::function_32b24db3127bff40("body", "ready_nohealth");
  level function_7caf5224324fdf07();
}

function private function_72e1aba0d44ce004(spawndata) {
  utility::player_prestream_assets("firefly_moviescreen", "model", ["sat_zm_firefly_moviescreen_01"], undefined, -1);
}

function private function_7422505ad6afa4b(var_2ec5346d7c5b6ec8) {
  var_2ec5346d7c5b6ec8.linkedparent endon(#"stop_pathing");
  var_2ec5346d7c5b6ec8 utility::function_32b24db3127bff40("body", "pathing");

  while(level.var_2b5fa68e6a533218.var_7be076c9078045aa < 5) {
    var_2ec5346d7c5b6ec8.linkedparent utility::function_2159dd4196ff4b81(var_2ec5346d7c5b6ec8.path_array, 4, 1, 1, 1, 0.5, 1);
  }

  var_2ec5346d7c5b6ec8.linkedparent notify(#"stop_curve");
  var_2ec5346d7c5b6ec8.linkedparent notify(#"hash_e661f1eb81919568");
  waitframe();
  var_2ec5346d7c5b6ec8.linkedparent moveTo(var_2ec5346d7c5b6ec8.path_array[0], 2);
  wait 3;
  state = level.var_2b5fa68e6a533218.var_3e348e3ca4cd9dba == var_2ec5346d7c5b6ec8 ? "hide" : "ready_nohealth";

  if(var_2ec5346d7c5b6ec8) {
    var_2ec5346d7c5b6ec8 utility::function_32b24db3127bff40("body", state);
  }

  level thread function_51f12524c830dd09();
}

function private function_a05610f92cc35d62(player) {
  if(!isDefined(player) || player.interactions_disabled || level.var_2b5fa68e6a533218 utility::ent_flag("fmq_interact_vic")) {
    return;
  }

  if(!self.myParent utility::function_9f2c41c1dcc8c94("body", "ready_nohealth")) {
    return;
  }

  level.var_2b5fa68e6a533218 utility::ent_flag_set("fmq_interact_vic");

  iprintlnbold("<dev string:x194>");

  level.var_2b5fa68e6a533218.var_dee451882263a43c utility::function_32b24db3127bff40("body", "ready_nohealth_white");
  level.var_2b5fa68e6a533218.var_dee451882263a43c utility::delaythread(8, &function_51e889cea6b518fe);

  if(player zm_vo::function_d3785c098ea1f74b()) {
    var_b307f2d6fda5ed16 = #"hash_59bba2317fab1491";
    var_677488369eba3eea = #"hash_898d876fa88cb45";
  } else if(player zm_vo::function_7ed0a81efeb7904c()) {
    var_b307f2d6fda5ed16 = #"hash_59bb9f317fab0f78";
    var_677488369eba3eea = #"hash_898d576fa88c62c";
  } else if(player zm_vo::function_8d8f944f384d6c84()) {
    var_b307f2d6fda5ed16 = #"hash_59bba0317fab112b";
    var_677488369eba3eea = #"hash_898d676fa88c7df";
  } else {
    return;
  }

  var_4f05c713178aed7f = level player_banter::function_3b5ae9db63bad39(var_b307f2d6fda5ed16, [player]);

  if(var_4f05c713178aed7f) {
    if(player.origin) {
      var_f42aeb9d9f51930f = player.origin;
    } else {
      var_f42aeb9d9f51930f = self.origin;
    }

    a_players = getplayersinradius(var_f42aeb9d9f51930f, 1000);

    if(arraycontains(a_players, player)) {
      a_players = arrayremove(a_players, player);
    }

    var_822e0221debe40e5 = level player_banter::function_3b5ae9db63bad39(var_677488369eba3eea, a_players);
  }
}

function private function_7caf5224324fdf07() {
  level endon(#"game_ended");
  var_3e348e3ca4cd9dba = level.var_2b5fa68e6a533218.var_3e348e3ca4cd9dba;
  playsoundatpos(var_3e348e3ca4cd9dba.origin, #"hash_33f12ba6a1c00405");

  iprintlnbold("<dev string:x1ac>");

  var_3e348e3ca4cd9dba utility::function_32b24db3127bff40("body", "ready_nohealth");
  trigger = spawn("noent_volume_trigger_radius", var_3e348e3ca4cd9dba.origin + (0, 0, -45), 0, 86, 32);
  var_8a129ef1e3c8fc67 = trigger.origin;

  do {
    trigger waittill(#"trigger", triggeredent);
    var_5b634e38035693a4 = isPlayer(triggeredent);
  }
  while(!var_5b634e38035693a4);

  trigger delete();

  iprintlnbold("<dev string:x1c1>");

  var_73c24546e4a40763 = utility::getStruct("fmq_tme_p_s_l", "targetname");
  a_players = getplayersinradius(var_8a129ef1e3c8fc67, 250);
  level overlord::playevent(#"hash_7e5df96fd4e68c76", a_players);
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"rog_complete");
  var_3e348e3ca4cd9dba utility::function_32b24db3127bff40("body", "ready_nohealth_white");
  var_3e348e3ca4cd9dba utility::delaythread(8, &function_51e889cea6b518fe);
  wait 3;

  iprintlnbold("<dev string:x1e0>");

  level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c thread scene::play(undefined, "open");
  level.var_2b5fa68e6a533218.var_ecc347ac46bbd82c++;
  level thread function_4350df6f8255caf6();
  function_13aa4b97f0bc74aa();
}

function private function_60d20da83619570c(interact, player) {
  var_3110435dbe98fbce = zm_quest::function_878e500f7d327f32(#"firefly_mq", #"hash_fdfd900907cdfa82");

  if(!level zm_sat_firefly::function_24006873400b7a8() || level.var_2b5fa68e6a533218 utility::ent_flag("fmq_interact_vic") || !var_3110435dbe98fbce.started) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(!interact.myParent utility::function_9f2c41c1dcc8c94("body", "ready_nohealth")) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  return {
    #string: &"shared_hintstrings/hint_activate", #type: "HINT_NOICON"};
}

function private function_e47323afb7748df7(var_4bc944111eddb54 = 0) {
  self notify(#"hash_21f6a63662846385");
  self endon(#"hash_21f6a63662846385");
  level endon(#"game_ended");
  level.var_2b5fa68e6a533218 utility::ent_flag_set("fmq_flash_projections");
  level.var_b80a9a092fddfcaa setscriptablepartstate("vfx", "time_on");

  if(var_4bc944111eddb54) {
    if(!level.var_2b5fa68e6a533218.var_f4126c605631d71f) {
      level.var_2b5fa68e6a533218.var_f4126c605631d71f = 1;

      foreach(var_ae09d76a4daa0b7a in level.var_2b5fa68e6a533218.var_1d4bf0e83d76a347) {
        var_ae09d76a4daa0b7a.sbl utility::function_32b24db3127bff40("model", "spawn");
        var_e5cfb10c3b51186d = level zm_sat_firefly::function_24006873400b7a8() ? "ping" : "off";
        var_ae09d76a4daa0b7a.sbl setscriptablepartstate("ping", var_e5cfb10c3b51186d);
        var_ae09d76a4daa0b7a.fx_tag = utility::spawn_model("tag_origin", var_ae09d76a4daa0b7a.sbl.origin, vectortoangles((0, 0, 1)));
      }

      level.var_2b5fa68e6a533218 utility::delaythreadendon(1.5, "fmq_reel_shot", &function_51f12524c830dd09);
    }

    foreach(player in level.players) {
      player utility::player_prestream_assets("firefly_moviescreen", "model", ["sat_zm_firefly_moviescreen_01"], [500], 6);
    }

    level.var_2b5fa68e6a533218.var_6094ff75331c5265.sbl utility::function_32b24db3127bff40("reactive", "frame_" + level.var_2b5fa68e6a533218.var_6094ff75331c5265.var_b195750bd60da34[0]);
    level.var_2b5fa68e6a533218.var_6094ff75331c5265.sbl utility::function_32b24db3127bff40("model", "slowed");
    wait 1;

    foreach(projection in level.var_2b5fa68e6a533218.var_6094ff75331c5265.var_b195750bd60da34) {
      level.var_b80a9a092fddfcaa setscriptablepartstate("slide_change_audio", "on");
      wait 0.2;
      var_34f1b236f4c468c1 = "frame_" + projection;
      level.var_2b5fa68e6a533218.var_6094ff75331c5265.sbl utility::function_7c10ea82c1e305b8("reactive", var_34f1b236f4c468c1);
      wait 2;
    }
  }

  level.var_2b5fa68e6a533218.var_6094ff75331c5265.sbl utility::function_32b24db3127bff40("model", "blurred");
  level.var_b80a9a092fddfcaa setscriptablepartstate("vfx", "off");
  level.var_2b5fa68e6a533218 utility::ent_flag_clear("fmq_flash_projections");
}

function private function_6b40368c86254203(sparams) {
  projectile = sparams.projectile;
  player = sparams.player;
  var_48f771d857f96884 = undefined;

  foreach(var_ae09d76a4daa0b7a in level.var_2b5fa68e6a533218.var_1d4bf0e83d76a347) {
    if(var_ae09d76a4daa0b7a.trig) {
      var_48f771d857f96884 = var_ae09d76a4daa0b7a;
      break;
    }
  }

  if(!isalive(player) || level.var_2b5fa68e6a533218 utility::ent_flag("fmq_reels_shoot_cooldown") || !var_48f771d857f96884.trig || var_48f771d857f96884 utility::ent_flag("was_shot")) {
    return;
  }

  level.var_2b5fa68e6a533218 notify(#"hash_d274d0ef06a89394");
  level.var_2b5fa68e6a533218 endon(#"hash_d274d0ef06a89394");
  projectile endon(#"fmq_reels_collected");
  projectile endon(#"hash_f9b16b9a03ce09cd");
  projectile endon(#"death");
  player endon(#"death_or_disconnect");
  projectile waittill(#"missile_stuck", stuckto, stuckpart, surfacetype, velocity, position, normal);

  if(!ispointinvolume(position, var_48f771d857f96884.trig, 1) || var_48f771d857f96884 utility::ent_flag("was_shot")) {
    return;
  }

  var_48f771d857f96884 thread function_b051dba289496384(undefined, player, var_48f771d857f96884, undefined, undefined, "MOD_IMPACT", {
    #basename: "sat_ww_firefly_zm"});
  projectile delete();
}

function private function_3793facd02bf9221(sparams) {
  projectile = sparams.projectile;
  player = sparams.player;

  if(!isalive(player) || !player.var_92e4552d4ab5f9c4 || level.var_2b5fa68e6a533218 utility::ent_flag("fmq_flash_projections")) {
    return;
  }

  level.var_2b5fa68e6a533218 notify(#"hash_15b61ce3653e5e30");
  level.var_2b5fa68e6a533218 endon(#"hash_15b61ce3653e5e30");
  player.projectile endon(#"fmq_reels_collected");
  player.projectile endon(#"hash_f9b16b9a03ce09cd");
  player.projectile endon(#"death");
  player endon(#"death_or_disconnect");
  player.projectile waittill(#"missile_stuck", stuckto, stuckpart, surfacetype, velocity, position, normal);

  if(!ispointinvolume(position, level.var_2b5fa68e6a533218.var_fe4f943399f6d844, 1)) {
    return;
  }

  level utility::flag_set("projector_shot");
  level thread function_e47323afb7748df7(1);
  player.projectile delete();
}

function private function_b051dba289496384(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != "zm_sat_firefly_mq_projector_reel") {
    return;
  }

  level.var_2b5fa68e6a533218 endon(#"fmq_reels_collected");

  if(!isDefined(level.var_2b5fa68e6a533218.var_173f2bc430883e9a)) {
    level.var_2b5fa68e6a533218.var_173f2bc430883e9a = 0;
  }

  level.var_2b5fa68e6a533218.var_7dae430f8145e423 = [];

  if(smeansofdeath != "MOD_IMPACT" || objweapon.basename != "sat_ww_firefly_zm" || level.var_2b5fa68e6a533218 utility::ent_flag("fmq_reels_shoot_cooldown")) {
    return;
  }

  level.var_2b5fa68e6a533218 notify(#"fmq_reel_shot");
  level.var_2b5fa68e6a533218.var_7dae430f8145e423 = arraycombineunique(level.var_2b5fa68e6a533218.var_7dae430f8145e423, [eattacker]);
  var_dea49845d15cfd9f = level.var_2b5fa68e6a533218.var_1d4bf0e83d76a347[level.var_2b5fa68e6a533218.var_173f2bc430883e9a];

  if(var_dea49845d15cfd9f != instance) {
    level.var_2b5fa68e6a533218 utility::ent_flag_set("fmq_reels_shoot_cooldown");
    level thread function_51f12524c830dd09();
    level.var_2b5fa68e6a533218.var_173f2bc430883e9a = 0;

    iprintlnbold("<dev string:x1f9>");

    var_4f05c713178aed7f = 0;

    foreach(var_5d19d9a92cae702 in level.var_2b5fa68e6a533218.var_7dae430f8145e423) {
      if(isalive(var_5d19d9a92cae702)) {
        var_5d19d9a92cae702 val::set("mq_jumpscare", "show_hud", 0);
        var_5d19d9a92cae702 playlocalsound(#"hash_3940b62aa7f7aee4");
        playfxontagforclients(level._effect["jump_scare"], var_5d19d9a92cae702, "j_head", var_5d19d9a92cae702);
        var_5d19d9a92cae702 thread utility::delaythread(1.8, &val::set, "mq_jumpscare", "show_hud", 1);

        if(!isDefined(var_5d19d9a92cae702.shockname)) {
          var_5d19d9a92cae702 thread utility::delaythread(1, &shellshock_utility_cpmp::_shellshock, %"concussion_grenade_mp", #"stun", 2, 1);
        }

        damage = var_5d19d9a92cae702.health - 10;
        var_5d19d9a92cae702 dodamage(damage, var_5d19d9a92cae702.origin, instance, instance, "MOD_UNKNOWN");

        if(!var_4f05c713178aed7f && !var_5d19d9a92cae702.var_865506b1370069bb) {
          var_4f05c713178aed7f = level player_banter::function_3b5ae9db63bad39("jump_scare_react", [var_5d19d9a92cae702]);
          var_5d19d9a92cae702.var_865506b1370069bb = var_4f05c713178aed7f;
        }
      }
    }

    var_4cf0254c1a6537f2 = utility::array_random(level.var_2b5fa68e6a533218.var_7dae430f8145e423);

    if(!var_4f05c713178aed7f && isPlayer(var_4cf0254c1a6537f2)) {
      level thread battlechatter_mp::trysaylocalsound(var_4cf0254c1a6537f2, #"bc_flavor_player_negative");
    }

    level.var_2b5fa68e6a533218.var_7dae430f8145e423 = [];
    level utility::thread_on_notify("on_round_end", &utility::ent_flag_clear, level.var_2b5fa68e6a533218, level, "game_ended", "fmq_reels_shoot_cooldown");
    level utility::thread_on_notify("on_round_end", &function_51f12524c830dd09, level.var_2b5fa68e6a533218, level, "game_ended", 0.5);
    level utility::array_thread(level.var_2b5fa68e6a533218.var_1d4bf0e83d76a347, &utility::ent_flag_clear, "was_shot");
    return;
  }

  instance utility::ent_flag_set("was_shot");
  level.var_2b5fa68e6a533218.var_173f2bc430883e9a++;
  level thread function_51f12524c830dd09();
  playsoundatpos(instance.origin, #"hash_10e3a9dfda20014b");

  iprintlnbold("<dev string:x21a>");

  if(instance.fx_tag) {
    playFXOnTag(level._effect[#"hash_938297d9ecb16935"], instance.fx_tag, "tag_origin");
  }

  if(level.var_2b5fa68e6a533218.var_173f2bc430883e9a >= level.var_2b5fa68e6a533218.var_1d4bf0e83d76a347.size) {
    if(!level.var_2b5fa68e6a533218 utility::ent_flag("fmq_reels_collected")) {
      level thread function_fa364c3ce66ab7da();
      level scriptable::function_dc174fecebb79952(&function_b051dba289496384);
      level.var_2b5fa68e6a533218 utility::ent_flag_set("fmq_reels_collected");
      level.var_2b5fa68e6a533218 notify(#"fmq_reels_collected");
    }
  }
}

function function_fa364c3ce66ab7da() {
  level utility::flag_wait("begin_round_logic");
  var_7f2f2a0d183329d4 = utility::getStruct("firefly_audiolog_11");
  var_208662613acb405d = intel::function_b5b0f2028390608c(undefined, undefined, var_7f2f2a0d183329d4.origin, var_7f2f2a0d183329d4.angles, "zmintel_sat_firefly_audiolog_11", undefined);
  var_7f2f2d0d1833306d = utility::getStruct("firefly_audiolog_12");
  var_f44dd88206798a4c = intel::function_b5b0f2028390608c(undefined, undefined, var_7f2f2d0d1833306d.origin, var_7f2f2d0d1833306d.angles, "zmintel_sat_firefly_audiolog_12", undefined);
  var_7f2f2c0d18332e3a = utility::getStruct("firefly_audiolog_13");
  var_3409f6bbf7e1d73f = intel::function_b5b0f2028390608c(undefined, undefined, var_7f2f2c0d18332e3a.origin, var_7f2f2c0d18332e3a.angles, "zmintel_sat_firefly_audiolog_13", undefined);
  var_7f2f270d1833233b = utility::getStruct("firefly_audiolog_14");
  var_bcfb9594cd86d7e6 = intel::function_b5b0f2028390608c(undefined, undefined, var_7f2f270d1833233b.origin, var_7f2f270d1833233b.angles, "zmintel_sat_firefly_audiolog_14", undefined);
}

function private function_13aa4b97f0bc74aa() {
  if(!level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c.sbl) {
    var_f5faf167b9b3cb0c = level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c scene::get_entity("Prop 2");
    var_f5faf167b9b3cb0c hide();
    item_bundle = getscriptbundle(%"hash_6d0c3b5492fa9e89");
    spawnoptions = common_item::function_bc5ff2958b71a708(level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c.origin, level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c.angles);
    spawnoptions.var_fd47e835523b473f = 1;
    spawnoptions.dropradiusscale = 0;
    spawnoptions.critical = 1;
    positioningdata = common_item::function_b4bee4333994e45a(level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c.var_249bac45f5f72d5, level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c.var_a9bfdc3a96f3557);
    level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c.sbl = common_item::function_2352d25db9e97696(item_bundle, 1, positioningdata, spawnoptions);
    level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c.sbl function_7653c765b6c7b815();
    level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c.sbl.disable_dragged = 1;
    level.var_2b5fa68e6a533218 utility::ent_flag_set("fmq_d_w_spawned");
    level utility::flag_set("mq_waiting_to_commence");
    level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c.sbl.interact = zm_quest::function_91f9590e98d57ff6(level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c.origin, &function_e06617e1b739fab9, &function_621a2e27d1f1d2df);
  }
}

function private function_e06617e1b739fab9(player) {
  if(!isalive(player) || player.interactions_disabled || player.var_4dd755ed5fd56bbe) {
    return;
  }

  var_4f05c713178aed7f = level player_banter::function_3b5ae9db63bad39("death_whistle_interact", [player]);

  if(!var_4f05c713178aed7f) {
    level thread battlechatter_mp::trysaylocalsound(player, #"bc_flavor_player_negative");
  }

  player.var_4dd755ed5fd56bbe = 1;
}

function private function_621a2e27d1f1d2df(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_fe26faf9757d7b0d(b_skipped, var_97787b06ac7d7c0f) {
  if(var_97787b06ac7d7c0f || b_skipped) {
    level utility::flag_wait("rg_tme_sbls_spawned");
    level notify(#"stop_victor_pathing");
    level.var_2b5fa68e6a533218.var_dee451882263a43c thread function_51e889cea6b518fe(undefined, 1);
    level notify(#"stop_evelyn_pathing");
    level.var_2b5fa68e6a533218.var_3e348e3ca4cd9dba thread function_51e889cea6b518fe(undefined, 1);
  }

  level callback::remove("ww_magic_missile_fired", &function_3793facd02bf9221);
  level callback::remove("ww_missle_fired", &function_6b40368c86254203);
}

function private function_438526e248ab792b(b_skipped, var_97787b06ac7d7c0f) {
  if(var_97787b06ac7d7c0f || b_skipped) {
    level.var_2b5fa68e6a533218.var_be82617e5e8087bd = level.players;
    level utility::flag_clear("pause_tessie_task_mq");

    if(!level val::get("task_logic_activate")) {
      level val::set("task_mq", "task_logic_activate");
    }

    return;
  }

  level utility::flag_wait("initial_player_spawned");

  while(!level.europa) {
    waitframe();
  }

  if(!level callback::exists(#"europa_activated", &function_ec5cd6201700e7ce)) {
    level callback::add(#"europa_activated", &function_ec5cd6201700e7ce);
  }

  if(!level callback::exists(#"hash_37755561c52ab458", &function_ffa7fe56e1e0b59f)) {
    level callback::add(#"hash_37755561c52ab458", &function_ffa7fe56e1e0b59f);
  }

  var_b83dc7ad03fc2ae7 = level zm_quest::function_878e500f7d327f32(#"firefly_mq", #"hash_fdfd900907cdfa82");

  if(var_b83dc7ad03fc2ae7.b_skipped || zm_save::function_fcccc3d2a616b1c7()) {
    level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c thread scene::play(undefined, "open");
    function_13aa4b97f0bc74aa();
  }

  level thread function_51f12524c830dd09();
  level.var_2b5fa68e6a533218 utility::ent_flag_wait("fmq_d_w_spawned");
  tag_align_europa_retrievable = utility::getStruct("tag_align_europa_retrievable", "targetname");
  position = tag_align_europa_retrievable.origin + anglesToForward(tag_align_europa_retrievable.angles) * 3.5;
  var_fcd4e1312bdebbf = {
    #var_bf8f0b27690d6415: &function_907ea1ac2be9bebb, #var_526dd43ba7802c1a: &function_4c0ad5d5e5a64246, #var_d7d8a562c7e3e38: &function_502e82b4eeebc48c, #var_8ef7781f0cbd54b9: 1, #var_268620f07d7dadb6: 2, #angles: tag_align_europa_retrievable.angles, #radius: 64, #position: position, #target: level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c.sbl, #name: "fmq_d_w_pu"};
  level.europa utility::callsharedfunc(#"europa", #"hash_28df9ffe0637327e", var_fcd4e1312bdebbf);
  level thread function_51f12524c830dd09();
  level.var_2b5fa68e6a533218 utility::ent_flag_wait("fmq_d_w_pu");

  foreach(other_player in level.players) {
    other_player thread utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_firefly_artifact_6");
  }

  level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c.sbl freescriptable();
  level.europa.var_f13b901f97986fb7 = 1;

  while(isDefined(level.europa) && !level.europa europa::is_activated() && !level.var_2b5fa68e6a533218 utility::ent_flag("fmq_skip_final")) {
    waitframe();
  }

  if(!level.var_2b5fa68e6a533218 utility::ent_flag("fmq_skip_final")) {
    level.europa europa::function_cdec0e301075f132();

    if(!level callback::exists(#"hash_79d24ca84454391d", &function_35c19c098aa9c9d0)) {
      level callback::add(#"hash_79d24ca84454391d", &function_35c19c098aa9c9d0);
    }

    var_ba899aacc5c661bd = {
      #var_28885ce1396c1cd4: 1, #var_8ef7781f0cbd54b9: 1, #angles: level.var_2b5fa68e6a533218.var_7e11f868ba59df86.angles, #pos: level.var_2b5fa68e6a533218.var_7e11f868ba59df86.origin, #owner: level.europa europa::function_9184cca58937bd7a() ?? level.players[0]
    };
    level.europa utility::callsharedfunc(#"europa", #"hash_a81108c3938eece5", var_ba899aacc5c661bd);
    level thread function_51f12524c830dd09();
    level.var_2b5fa68e6a533218 utility::ent_flag_wait("europa_reach_dest");
    level thread function_51f12524c830dd09();
  }

  level.var_2b5fa68e6a533218 utility::ent_flag_wait("is_all_tmes_orbiting");
  level.var_2b5fa68e6a533218.var_af7565197778973a = arraycopy(level.var_2b5fa68e6a533218.var_bf0258f4b25a417d);
  var_ae3e24dfe43ddbb2 = utility::getStructArray("fmq_tmes", "targetname");

  for(var_39e9cd9094b8a27 = 0; var_39e9cd9094b8a27 < level.var_2b5fa68e6a533218.var_af7565197778973a.size; var_39e9cd9094b8a27++) {
    var_fa80ffd30d85cba2 = int(var_ae3e24dfe43ddbb2[var_39e9cd9094b8a27].script_noteworthy);

    if(!isDefined(level.var_2b5fa68e6a533218.var_ae3e24dfe43ddbb2[var_fa80ffd30d85cba2])) {
      level.var_2b5fa68e6a533218.var_ae3e24dfe43ddbb2[var_fa80ffd30d85cba2] = [];
    }

    level.var_2b5fa68e6a533218.var_ae3e24dfe43ddbb2[var_fa80ffd30d85cba2][level.var_2b5fa68e6a533218.var_ae3e24dfe43ddbb2[var_fa80ffd30d85cba2].size] = var_ae3e24dfe43ddbb2[var_39e9cd9094b8a27];
    var_ae3e24dfe43ddbb2[var_39e9cd9094b8a27].var_5e29f7a2306a2b69 = [];
    var_ae3e24dfe43ddbb2[var_39e9cd9094b8a27].var_5e29f7a2306a2b69["restart_start"] = var_ae3e24dfe43ddbb2[var_39e9cd9094b8a27].origin + (0, 0, 650);
    var_ae3e24dfe43ddbb2[var_39e9cd9094b8a27].var_5e29f7a2306a2b69["end"] = var_ae3e24dfe43ddbb2[var_39e9cd9094b8a27].origin;
  }

  var_4083c5ee3f4b653c = 0;

  while(true) {
    level.var_2b5fa68e6a533218 utility::function_c8aa9ca39ac53bd0(["is_step_5_active", "is_all_tmes_orbiting"]);
    level utility::flag_set("progressing_mq_special_event");

    iprintlnbold("<dev string:x22d>");

    level thread function_e1a721c21e59893c();

    if(isDefined(level.europa) && level.europa europa::is_activated()) {
      level.europa utility::callsharedfunc(#"europa", #"hash_eabd008e66cba461");

      foreach(player in level.players) {
        player playlocalsound(#"evt_mq_stp7_whistle_blow_2d");
      }

      level.europa utility::waittill_notify_or_timeout("europa_blow_whistle_end", 12);
    }

    level.var_2b5fa68e6a533218 utility::ent_flag_set("europa_blown_whistle");

    if(!level.var_2b5fa68e6a533218.var_4eb5b7006685e0f1) {
      level.var_2b5fa68e6a533218.var_4eb5b7006685e0f1 = level player_banter::function_3b5ae9db63bad39("death_whistle_react");
    }

    level musicbank_utility::function_5aca66c390aa347d(level.players, #"tme_collection");
    playsoundatpos((13735, 4300, 1247), #"hash_3af83f2c328ba750");

    iprintlnbold("<dev string:x24f>");

    self.var_ae3e24dfe43ddbb2 = arraycopy(level.var_2b5fa68e6a533218.var_ae3e24dfe43ddbb2);
    self.var_2e9f351b04e87b7 = 0;
    self.var_92ace9f986e8d3e5 = 1;
    function_fcc4ccef22024514(var_4083c5ee3f4b653c);
    level thread zm_round_spawning::function_b1aacaee86092345(0, "fmq_watch_blow_dw");
    function_bc5f6cc759608282();
    level.var_2b5fa68e6a533218 notify(#"hash_af378652bc1a73ce");
    level.var_2b5fa68e6a533218 utility::ent_flag_clear("is_step_5_active");
    level utility::flag_clear("progressing_mq_special_event");
    level utility::flag_clear("mq_waiting_to_commence");
    level musicbank_utility::function_4f253fd35ec68cbc(level.players, #"tme_collection");

    if(self.completed) {
      return;
    }

    if(!level.var_2b5fa68e6a533218 utility::ent_flag("is_step_5_complete")) {
      if(!level.wonder_veh.tedd.var_2ac9d6e8d1c0897) {
        level.wonder_veh.tedd.var_2ac9d6e8d1c0897 = 1;
        level thread function_85cacedfae0a8ed5();
      }

      level.var_2b5fa68e6a533218.var_7e11f868ba59df86 utility::ent_flag_set("is_on_cooldown");
      level thread function_51f12524c830dd09();

      if(self.effect) {
        self.effect = undefined;
        stopFXOnTag(self.effect, level.wonder_veh, "tag_aether_cannister");
      }

      foreach(player in level.players) {
        if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player)) {
          player playsoundtoplayer("evt_mq_stp7_step_fail", player);
        }
      }

      level utility::array_thread(level.var_2b5fa68e6a533218.var_af7565197778973a, &utility::ent_flag_clear, "is_collected");
      function_fcc4ccef22024514(2);
      level waittill(#"on_round_end");
      level.var_2b5fa68e6a533218.var_7e11f868ba59df86 utility::ent_flag_clear("is_on_cooldown");
      level.var_2b5fa68e6a533218 utility::ent_flag_clear("europa_blown_whistle");
      level thread function_51f12524c830dd09();
      var_4083c5ee3f4b653c = 1;
      continue;
    }

    break;
  }

  var_4c293309f6c3860a = {
    #angles: level.var_2b5fa68e6a533218.var_7e11f868ba59df86.angles, #pos: level.var_2b5fa68e6a533218.var_7e11f868ba59df86.origin, #owner: level.europa europa::function_9184cca58937bd7a() ?? level.players[0]
  };
  level.europa utility::callsharedfunc(#"europa", #"hash_a81108c3938eece5", var_4c293309f6c3860a);
  level.europa utility::callsharedfunc(#"europa", #"hash_c3e2334e7794ce1a", 1);
  level.europa utility::callsharedfunc(#"europa", #"hash_f611d6f3acf4e752", 0);
  level.europa utility::callsharedfunc(#"europa", #"hash_5f5fd94d52a75c86");
  level.europa utility::callsharedfunc(#"europa", #"hash_128edca9c946949c");
  level.europa.var_f13b901f97986fb7 = 0;

  if(level.var_2b5fa68e6a533218.var_7e11f868ba59df86.interact) {
    level.var_2b5fa68e6a533218.var_7e11f868ba59df86.interact freescriptable();
  }

  level.var_2b5fa68e6a533218.var_be82617e5e8087bd = level.players;
  var_4f05c713178aed7f = player_banter::function_3b5ae9db63bad39("drive_success");

  if(!var_4f05c713178aed7f) {
    level thread battlechatter_mp::trysaylocalsound(player, #"bc_flavor_player_positive");
  }
}

function private function_ec5cd6201700e7ce(sparams) {
  level thread function_51f12524c830dd09();
}

function private function_ffa7fe56e1e0b59f(sparams) {
  level thread function_51f12524c830dd09();
}

function private function_85cacedfae0a8ed5() {
  level endon(#"game_ended");

  foreach(player in level.players) {
    player.bcdisabled = 1;
    level notify("kill_queued_bc_sound_" + player.name);
  }

  level.wonder_veh utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_df3c234ed94054f7", #"hash_b00761a0f47cc437", 1);
  wait 3;

  foreach(player in level.players) {
    player.bcdisabled = 0;
  }
}

function private function_bc5f6cc759608282() {
  level endon(#"game_ended");
  level.var_2b5fa68e6a533218 endon(#"hash_75778e23c219d770");
  self endon(#"hash_2c4eefaf7e2b24b6");
  var_188c41a6dcc9ad4d = gettime();

  while(level.var_2b5fa68e6a533218 utility::ent_flag("is_step_5_active") && !utility::time_has_passed(var_188c41a6dcc9ad4d, 300)) {
    corner_a = level.wonder_veh.origin + vectorNormalize(anglesToForward(level.wonder_veh.angles)) * 160 + vectorNormalize(anglestoright(level.wonder_veh.angles)) * 64;
    corner_b = level.wonder_veh.origin + vectorNormalize(anglesToForward(level.wonder_veh.angles)) * 160 - vectorNormalize(anglestoright(level.wonder_veh.angles)) * 64;
    corner_c = level.wonder_veh.origin - vectorNormalize(anglesToForward(level.wonder_veh.angles)) * 128 - vectorNormalize(anglestoright(level.wonder_veh.angles)) * 64;
    corner_d = level.wonder_veh.origin - vectorNormalize(anglesToForward(level.wonder_veh.angles)) * 128 + vectorNormalize(anglestoright(level.wonder_veh.angles)) * 64;

    var_d7df4edf6aab651d = function_8442723ed4b0bfc7(corner_a, corner_b, corner_c, corner_d);

    if(var_d7df4edf6aab651d) {
      level thread function_9532d621d831bd5b(var_d7df4edf6aab651d, undefined, undefined, level.wonder_veh);
    }

    waitframe();
  }
}

function private function_8442723ed4b0bfc7(corner_a, corner_b, corner_c, corner_d) {
  foreach(var_c62d300b95955020 in level.var_2b5fa68e6a533218.var_af7565197778973a) {
    if(!var_c62d300b95955020 || var_c62d300b95955020 utility::ent_flag("is_collected") || distancesquared(var_c62d300b95955020.origin, level.wonder_veh.origin) > squared(400)) {
      continue;
    }

    var_819f9e1c4127d91e = utility::function_3fa3de7c5aef7907(var_c62d300b95955020.origin, corner_a, corner_b, corner_c, corner_d);

    if(var_819f9e1c4127d91e) {
      level thread debug::drawsphere(var_c62d300b95955020.origin, 8, level.framedurationseconds * 30, (1, 1, 1));

      return var_c62d300b95955020;
    }
  }
}

function private function_502e82b4eeebc48c(sparams) {
  if(sparams.target) {
    sparams.target setscriptablepartstate(sparams.target.type, "hidden");
  }

  level.europa utility::callsharedfunc(#"europa", #"hash_c3e2334e7794ce1a", 0);
  level.europa utility::callsharedfunc(#"europa", #"hash_f611d6f3acf4e752", 1);

  if(level.europa.europa.owner) {
    level.europa.europa.owner utility::callsharedfunc(#"europa", #"hash_461d60a67b99be95");
  }

  if(level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c.sbl.interact) {
    level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c.sbl.interact freescriptable();
    level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c.sbl.interact = undefined;
  }

  level.europa thread dialogue::say(#"hash_4640d2555c228f22", 1);
}

function private function_4c0ad5d5e5a64246(sparams) {
  playsoundatpos(self.origin, #"hash_4295918e8e0523f3");
  level.var_2b5fa68e6a533218 utility::ent_flag_set("fmq_d_w_pu");
  level utility::callsharedfunc(#"europa", #"hash_3ac6bb166921f4af", "fmq_d_w_pu");
}

function private function_907ea1ac2be9bebb(sparams) {
  if(!level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c.sbl.interact) {
    level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c.sbl.interact = zm_quest::function_91f9590e98d57ff6(level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c.origin, &function_e06617e1b739fab9, &function_621a2e27d1f1d2df);
  }

  if(sparams.target) {
    sparams.target setscriptablepartstate(sparams.target.type, "visible");
  }

  Klaus = level.europa;

  if(Klaus && Klaus europa::is_activated() && !Klaus europa::function_23cd7b201182ed4f()) {
    Klaus utility::callsharedfunc(#"europa", #"hash_c3e2334e7794ce1a", 1);
    Klaus utility::callsharedfunc(#"europa", #"hash_f611d6f3acf4e752", 0);

    if(Klaus europa::function_9184cca58937bd7a()) {
      Klaus europa::function_9184cca58937bd7a() utility::callsharedfunc(#"europa", #"hash_c7ca27e86991f1a7");
      return;
    }

    Klaus utility::callsharedfunc(#"europa", #"hash_128edca9c946949c");
  }
}

function private function_35c19c098aa9c9d0(sparams) {
  level endon(#"game_ended");
  Klaus = sparams.europa;
  targetpos = sparams.targetpos;
  result = sparams.result;
  var_c31ea0b4562fb886 = distancesquared(Klaus.origin, level.var_2b5fa68e6a533218.var_7e11f868ba59df86.origin) < 10000;

  if(!result || !var_c31ea0b4562fb886) {
    wait 1;

    iprintlnbold("<dev string:x25c>");

    player = Klaus europa::function_9184cca58937bd7a() ?? level.players[0];
    var_85cfc28c45b380d0 = level.var_2b5fa68e6a533218.var_7e11f868ba59df86.origin;

    if(!Klaus europa::function_e9ffefeaa3c0f880(#"hash_a81108c3938eece5")) {
      Klaus utility::callsharedfunc(#"europa", #"hash_a81108c3938eece5", {
        #pos: var_85cfc28c45b380d0, #owner: player
      });
    }

    return;
  }

  level.var_2b5fa68e6a533218 utility::ent_flag_set("europa_reach_dest");
  level callback::remove(#"hash_79d24ca84454391d", &function_35c19c098aa9c9d0);

  iprintlnbold("<dev string:x284>");

  Klaus utility::callsharedfunc(#"europa", #"hash_6b1dc50e85b392ca");
  Klaus thread function_7bfd192a693a1af2();
}

function private function_7bfd192a693a1af2() {
  self notify(#"hash_37b045134969f0ff");
  self endon(#"hash_37b045134969f0ff");
  level endon(#"game_ended");
  self endon(#"europa_deactivated");
  targetangles = level.var_2b5fa68e6a533218.var_7e11f868ba59df86.angles;
  fwd = anglesToForward(targetangles);
  radius = 32;
  var_5e0352b977dff8bf = 10;
  var_6c4c1759d5e9d274 = 100;

  while(true) {
    foreach(player in level.players) {
      vec = player.origin - self.origin;
      dis = length(vec);

      if(dis < radius) {
        var_6ea0795cd53e17ad = max(radius - dis, var_5e0352b977dff8bf);

        if(dis > 0) {
          dir = vectorNormalize(vec);

          if(vectordot(dir, fwd) < 0) {
            dir = fwd;
            var_6ea0795cd53e17ad = var_6c4c1759d5e9d274;
          }
        } else {
          dir = fwd;
        }

        force = dir * var_6ea0795cd53e17ad;
        player thread europa::function_313e66d43ca5607f(force);
      }
    }

    waitframe();
  }
}

function private function_7c5fcba23816ef10(player, var_92017573cc208c25 = 0) {
  level endon(#"game_ended");

  if(var_92017573cc208c25) {
    level.var_9075568a1189c7c9 = 1;
    level.var_2b5fa68e6a533218 utility::ent_flag_set("is_step_5_active");
    level.var_2b5fa68e6a533218 notify(#"is_step_5_active");
    return;
  }

  if(!level.var_2b5fa68e6a533218 utility::ent_flag("europa_reach_dest") || level.var_2b5fa68e6a533218 utility::ent_flag("is_step_5_active") || self.myParent utility::ent_flag("is_on_cooldown") || level utility::flag("start_final_step_vote")) {
    return;
  }

  if(!zm_quest::function_f98968f17772726c(1)) {
    return;
  }

  level utility::flag_set("start_final_step_vote");
  level.var_9075568a1189c7c9 = 1;
  var_3faf858e79cd17bb = spawnStruct();
  var_3faf858e79cd17bb.var_13b821efe9485acc = &"hash_368ffead421750f5";
  var_3faf858e79cd17bb.description = &"zm_hud/start_final_encounter";
  b_passed = zm_quest::vote_think(player, var_3faf858e79cd17bb);

  if(b_passed) {
    level thread zm_round_spawning::function_b1aacaee86092345(1, "fmq_watch_blow_dw");
    level thread zm_quest::function_97dffdc4f7e787fe(undefined, undefined, undefined, undefined, 0, 0, 1, undefined, undefined, 0.2);
    wait 2;

    if(isPlayer(player)) {
      level.var_2b5fa68e6a533218.var_7002a144b4b849f2 = player calloutmarkerping::function_81aa43aad6e47820(level.wonder_veh getentitynumber());
      level.wonder_veh thread calloutmarkerping::function_3c501da3379eca0a(player, level.var_2b5fa68e6a533218.var_7002a144b4b849f2, ["complete_TME"], undefined, 30);
      level.var_2b5fa68e6a533218.var_a5c9e2e7db282696 = player;

      if(!level.var_2b5fa68e6a533218.var_3f3c4c4ce0952d46) {
        var_4f05c713178aed7f = level player_banter::function_3b5ae9db63bad39("klaus_interact", [player]);

        if(!var_4f05c713178aed7f) {
          level thread battlechatter_mp::trysaylocalsound(player, #"hash_5212ed7ec42f115a");
        }

        wait 2;
        level.europa thread dialogue::say(#"hash_36ff381158e6efda", 1);
        level.var_2b5fa68e6a533218.var_3f3c4c4ce0952d46 = 1;
      }
    }

    level.var_2b5fa68e6a533218 utility::ent_flag_set("is_step_5_active");
    level.var_2b5fa68e6a533218 notify(#"is_step_5_active");
  } else {
    level.var_9075568a1189c7c9 = 0;
  }

  level utility::flag_clear("start_final_step_vote");
}

function private function_d3af3153b0d7e164(interact, player) {
  if(interact.myParent utility::ent_flag("is_on_cooldown")) {
    return {
      #string: &"shared_hintstrings/trap_cooldown_hint", #type: "HINT_NOBUTTON"};
  }

  if(!level zm_sat_firefly::function_24006873400b7a8() || !level.var_2b5fa68e6a533218 utility::ent_flag("europa_reach_dest") || level.var_2b5fa68e6a533218 utility::ent_flag("is_step_5_active") || level.var_2b5fa68e6a533218 utility::ent_flag("is_step_5_complete")) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  return {
    #string: &"shared_hintstrings/hint_activate", #type: "HINT_NOICON"};
}

function private function_e1a721c21e59893c() {
  level endon(#"game_ended");

  while(!level.wonder_veh.tedd.var_dac3db85ab646dfa) {
    wait 1;
    a_players = getplayersinradius(level.wonder_veh.tedd.origin, 200);

    if(a_players.size > 0 && !level.wonder_veh.tedd.var_dac3db85ab646dfa) {
      foreach(player in level.players) {
        player.bcdisabled = 1;
        level notify("kill_queued_bc_sound_" + player.name);
      }

      level.wonder_veh thread utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_df3c234ed94054f7", #"hash_b01152a0f484ff3f", 1);
      level.wonder_veh.tedd.var_dac3db85ab646dfa = 1;
    }
  }

  wait 3;

  foreach(player in level.players) {
    player.bcdisabled = 0;
  }
}

function private function_fcc4ccef22024514(var_705728f8241d8020 = 0) {
  level endon(#"game_ended");
  var_4c86b1981530578d = 0;

  for(var_fa80ffd30d85cba2 = 1; var_fa80ffd30d85cba2 < level.var_2b5fa68e6a533218.var_ae3e24dfe43ddbb2.size + 1; var_fa80ffd30d85cba2++) {
    var_ae3e24dfe43ddbb2 = level.var_2b5fa68e6a533218.var_ae3e24dfe43ddbb2[var_fa80ffd30d85cba2];

    for(var_128dc8dfaab81e8 = 0; var_128dc8dfaab81e8 < var_ae3e24dfe43ddbb2.size; var_128dc8dfaab81e8++) {
      var_efde2a3377644e09 = var_ae3e24dfe43ddbb2[var_128dc8dfaab81e8];

      if(!isDefined(var_efde2a3377644e09.var_c62d300b95955020)) {
        var_efde2a3377644e09.var_c62d300b95955020 = function_5d6e2127b19ad9dd(var_fa80ffd30d85cba2);
      }

      var_efde2a3377644e09.var_c62d300b95955020.var_efde2a3377644e09 = var_efde2a3377644e09;
      var_c62d300b95955020 = var_efde2a3377644e09.var_c62d300b95955020;
      restart_start = var_efde2a3377644e09.var_5e29f7a2306a2b69["restart_start"];
      end = var_efde2a3377644e09.var_5e29f7a2306a2b69["end"];

      if(var_705728f8241d8020 == 0) {
        var_d351bfdc03bee94a = distance(var_c62d300b95955020.linkedparent.origin, end);
        move_time = math::remap(var_d351bfdc03bee94a, 0, 15000, 5, 8);
        move_time = clamp(move_time, 5, 8);
      }

      if(!isDefined(move_time)) {
        move_time = 3.5;
      }

      var_64b5d34a4c778083 = level.var_2b5fa68e6a533218.var_4734fc996f874eff.var_fe85b8b24c101f9c ?? 0;

      switch (var_705728f8241d8020) {
        case 0:
          var_c62d300b95955020 notify(#"hash_f22860f3763c8ebe");
          var_c62d300b95955020.linkedparent notify(#"hash_85eaafb1a4703057");
          var_1b79315579b1df73 = averagepoint([var_c62d300b95955020.linkedparent.origin, end]);
          var_29930b6a681ff9b = distance(var_c62d300b95955020.linkedparent.origin, var_1b79315579b1df73);
          var_9ff7b1b7dd1448a1 = (var_1b79315579b1df73[0], var_1b79315579b1df73[1], var_29930b6a681ff9b);
          var_c62d300b95955020 utility::function_32b24db3127bff40("body", "pathing_white");
          var_c62d300b95955020.linkedparent thread utility::function_8001268940441423(var_c62d300b95955020.linkedparent.origin, end, var_9ff7b1b7dd1448a1, move_time, var_64b5d34a4c778083);
          var_c62d300b95955020 thread utility::delaythread(move_time + 0.5, &utility::function_32b24db3127bff40, "body", "ready");
          break;
        case 1:
          var_c62d300b95955020.linkedparent.origin = restart_start;
          waitframe();
          var_c62d300b95955020 utility::function_32b24db3127bff40("body", "pathing_white");
          var_c62d300b95955020.linkedparent thread utility::function_2159dd4196ff4b81([restart_start, end], move_time, 1, 1, 1, 1, 0.5, var_64b5d34a4c778083);
          var_c62d300b95955020 thread utility::delaythread(move_time + 0.5, &utility::function_32b24db3127bff40, "body", "ready");
          break;
        case 2:
          var_c62d300b95955020.linkedparent.origin = end;
          waitframe();

          if(!var_c62d300b95955020 utility::function_9f2c41c1dcc8c94("body", "hide")) {
            var_c62d300b95955020 utility::function_32b24db3127bff40("body", "pathing_white");
          }

          var_c62d300b95955020.linkedparent thread utility::function_2159dd4196ff4b81([end, restart_start], move_time, 1, 1, 1, 1, 0.5, var_64b5d34a4c778083);
          var_c62d300b95955020 thread utility::delaythread(move_time + 0.5, &utility::function_32b24db3127bff40, "body", "hide");
          break;
        default:
          break;
      }
    }

    if(!var_4c86b1981530578d) {
      var_4c86b1981530578d = 1;
      level thread utility::delaythread(move_time + 0.5, &function_51f12524c830dd09);
    }

    if(var_705728f8241d8020 != 2) {
      wait 4;
    }
  }

  var_dafe4f398875fe1e = move_time + 1;

  if(var_705728f8241d8020 == 0 || var_705728f8241d8020 == 1) {
    level.var_2b5fa68e6a533218 thread utility::delaythread(var_dafe4f398875fe1e, &utility::ent_flag_set, "TMEs_deployed");
    return;
  }

  level.var_2b5fa68e6a533218 thread utility::delaythread(var_dafe4f398875fe1e, &utility::ent_flag_clear, "TMEs_deployed");
}

function private function_5d6e2127b19ad9dd(var_fa80ffd30d85cba2) {
  foreach(var_c62d300b95955020 in level.var_2b5fa68e6a533218.var_bf0258f4b25a417d) {
    if(!isDefined(var_c62d300b95955020.var_fa80ffd30d85cba2)) {
      var_c62d300b95955020.var_fa80ffd30d85cba2 = var_fa80ffd30d85cba2;
    }

    if(!var_c62d300b95955020 || var_c62d300b95955020.var_fa80ffd30d85cba2 != var_fa80ffd30d85cba2) {
      continue;
    }

    level.var_2b5fa68e6a533218.var_bf0258f4b25a417d = arrayremove(level.var_2b5fa68e6a533218.var_bf0258f4b25a417d, var_c62d300b95955020);
    return var_c62d300b95955020;
  }
}

function private function_9532d621d831bd5b(instance, note, param, var_64ffacba090c91be, var_6ae8eee558ce035d = 0) {
  level endon(#"game_ended");

  if(var_64ffacba090c91be != level.wonder_veh) {
    return;
  }

  if(instance utility::ent_flag("is_collected")) {
    return;
  }

  instance utility::function_32b24db3127bff40("body", "collected");
  instance utility::ent_flag_set("is_collected");
  var_efde2a3377644e09 = instance.var_efde2a3377644e09;
  var_fa80ffd30d85cba2 = int(var_efde2a3377644e09.script_noteworthy);
  var_68fad60cc7dea6df = int(var_efde2a3377644e09.script_parameters);
  var_4b8b42af3f05317c = level zm_quest::function_878e500f7d327f32(#"firefly_mq", #"tme_collection");
  level.wonder_veh playSound(#"hash_c49f667699f5393d");

  if(var_4b8b42af3f05317c.var_92ace9f986e8d3e5 != var_fa80ffd30d85cba2) {
    level.var_2b5fa68e6a533218 utility::ent_flag_clear("is_step_5_active");
    return;
  }

  var_4b8b42af3f05317c.var_ae3e24dfe43ddbb2[var_fa80ffd30d85cba2] = arrayremove(var_4b8b42af3f05317c.var_ae3e24dfe43ddbb2[var_fa80ffd30d85cba2], var_efde2a3377644e09);

  if(var_68fad60cc7dea6df == 12 && var_4b8b42af3f05317c.var_ae3e24dfe43ddbb2[4].size != 0) {
    level.var_2b5fa68e6a533218 utility::ent_flag_clear("is_step_5_active");
    return;
  }

  if(var_4b8b42af3f05317c.var_ae3e24dfe43ddbb2[var_fa80ffd30d85cba2].size == 0) {
    var_4b8b42af3f05317c.var_92ace9f986e8d3e5++;
  }

  var_4b8b42af3f05317c.var_2e9f351b04e87b7++;
  level thread function_51f12524c830dd09();
  playFXOnTag(level._effect["wonder_tme_impact"], level.wonder_veh, "tag_origin");

  if(!level.wonder_veh.tedd.var_cc65388a7f50390e) {
    level.wonder_veh thread utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_df3c234ed94054f7", #"hash_b04073a0f4aca814", 1);
    level utility::delaythread(3, &player_banter::function_3b5ae9db63bad39, "wisp_run_response");
    level.wonder_veh.tedd.var_cc65388a7f50390e = 1;
  }

  foreach(var_291a3f367a04cbd, var_d19aa157ebb5b6b3 in var_4b8b42af3f05317c.var_ae3e24dfe43ddbb2) {
    logstring("TME Collection Info: Group " + var_291a3f367a04cbd + " has " + var_d19aa157ebb5b6b3.size + " TMEs remaining");

    iprintlnbold("<dev string:x2a7>" + var_291a3f367a04cbd + "<dev string:x2c3>" + var_d19aa157ebb5b6b3.size + "<dev string:x2c9>");
  }

  logstring("TME Collection Info: TME number " + var_68fad60cc7dea6df + " collected from group " + var_fa80ffd30d85cba2);

  iprintlnbold("<dev string:x2d9>" + var_68fad60cc7dea6df + "<dev string:x2fa>" + var_fa80ffd30d85cba2);

  logstring("TME Collection Info: Number of TMEs collected: " + var_4b8b42af3f05317c.var_2e9f351b04e87b7);

  iprintlnbold("<dev string:x311>" + var_4b8b42af3f05317c.var_2e9f351b04e87b7);

  if(var_4b8b42af3f05317c.var_92ace9f986e8d3e5 >= 5) {
    level.var_2b5fa68e6a533218 utility::ent_flag_set("is_step_5_complete");
    level.var_2b5fa68e6a533218 utility::ent_flag_clear("is_step_5_active");
    level scriptable::function_65c9f35ffd4310f8("tme_collected", &function_9532d621d831bd5b);
    playFXOnTag(level._effect["wonder_tme_cascade"], level.wonder_veh, "tag_aether_cannister");
    level.wonder_veh playSound(#"hash_ce22d6d9323ddb33");

    foreach(player in level.players) {
      player utility::hidehudenable();
      player thread zm_utility::function_9cf333522f114129(0.75, 0.25);
    }

    return;
  }

  instance calloutmarkerping::function_608710c894185549();
  instance utility::function_32b24db3127bff40("body", "pathing_white");
  instance utility::ent_flag_set("is_energy_flying");
  var_e886712156d88f1f = 8;
  movetime = undefined;
  var_80ada6efc370f11c = 0;
  var_427b3d2c2f8fb546 = utility::function_6f5d2e1f1ff70482(gettime());

  while(!var_6ae8eee558ce035d) {
    var_cb0209b713fe3e13 = utility::function_6f5d2e1f1ff70482(gettime()) - var_427b3d2c2f8fb546;

    if(var_cb0209b713fe3e13 > var_e886712156d88f1f) {
      targetpos = level.wonder_veh gettagorigin("tag_aether_cannister");
      instance.linkedparent moveTo(targetpos, 0.03);
      wait 0.03;
      break;
    }

    if(!var_80ada6efc370f11c) {
      var_80ada6efc370f11c = 1;
      start = instance.linkedparent.origin;
      wait 0.5;
      targetpos = level.wonder_veh.origin + (0, 0, 64);
      var_57b263f3fd0a3e14 = (start + targetpos) / 2;
      handle = (var_57b263f3fd0a3e14[0], var_57b263f3fd0a3e14[1], var_57b263f3fd0a3e14[2] + 164);
      instance.linkedparent thread utility::function_8001268940441423(start, targetpos, handle, 0.5);
    } else {
      targetpos = level.wonder_veh.origin + (0, 0, 64);
      movetime = !movetime ? 0.5 : movetime / 1.25;
      movetime = clamp(movetime, 0.03, 0.5);
      instance.linkedparent moveTo(targetpos, movetime);
      wait movetime;
    }

    targetpos = level.wonder_veh.origin + (0, 0, 64);
    var_46d522a970be1ce1 = distancesquared(targetpos, instance.linkedparent.origin);

    if(var_46d522a970be1ce1 <= 250) {
      break;
    }
  }

  level.wonder_veh playSound(#"hash_ce22d6d9323ddb33");
  playFXOnTag(level._effect["wonder_tme_cascade"], level.wonder_veh, "tag_aether_cannister");
  instance utility::function_32b24db3127bff40("body", "cascade_energy");
  instance utility::ent_flag_clear("is_energy_flying");
}

function private function_7d29f5d1076dc5ee(b_skipped, var_97787b06ac7d7c0f) {}

function function_9b874a2c1e46bd64(b_skipped, var_97787b06ac7d7c0f) {
  level thread zm_exfil::function_f26901c860968ae9(1);

  if(level.var_a009ab14ee0d3223.var_3dc3592654238f63) {
    zm_round_logic::function_895fdc21ab019efe();
  }

  level utility::flag_clear("rbz_allow_exfil");
  level thread zm_utility::function_d65026d5f7ec85db();
  level zm_quest::function_317ab028e5aff982();

  if(isDefined(level.var_2b5fa68e6a533218.var_7002a144b4b849f2) && isDefined(level.var_2b5fa68e6a533218.var_a5c9e2e7db282696)) {
    level.var_2b5fa68e6a533218.var_a5c9e2e7db282696 calloutmarkerping::function_7c0ee9d4b604e6d6(level.var_2b5fa68e6a533218.var_7002a144b4b849f2);
  }

  level.wonder_veh notify(#"complete_TME");
  level.wonder_veh vehicle_setspeed(0, 0, 500);
  level.var_2b5fa68e6a533218.var_a7e6b7111b41fa4a = [];
  level.var_2b5fa68e6a533218.var_a7e6b7111b41fa4a = arraycopy(level.wonder_veh.occupants);
  function_cdc669dbc8ea2101(level.var_2b5fa68e6a533218.var_a7e6b7111b41fa4a);

  for(i = 0; i < level.players.size; i++) {
    player = level.players[i];

    if(isalive(player) && arraycontains(level.var_2b5fa68e6a533218.var_a7e6b7111b41fa4a, player)) {
      player val::set("fmq_last_step", "ignore_playable_area_check", 1);
      player val::group_set("fmq_last_step", 0);
    }
  }

  wait 0.75;
  level utility::flag_waitopen("garage_player_teleport_in_use");

  for(i = 0; i < level.players.size; i++) {
    player = level.players[i];

    if(isalive(player) && arraycontains(level.var_2b5fa68e6a533218.var_a7e6b7111b41fa4a, player)) {
      data = {
        #exittype: "INVOLUNTARY", #allowairexit: 1
      };
      player.var_941ebfa7d3fd44b6 = vehicle_occupancy::function_338f50d73ebf6fe4(level.wonder_veh, player);
      level thread vehicle_occupancy::exit(level.wonder_veh, player.var_941ebfa7d3fd44b6, player, data, 1);
    }
  }

  foreach(player in level.players) {
    if(player.hidehudenabled == 1) {
      player utility::hidehuddisable();
    }

    player val::group_reset("fmq_last_step");
  }

  foreach(var_c62d300b95955020 in level.var_2b5fa68e6a533218.var_af7565197778973a) {
    if(var_c62d300b95955020) {
      var_c62d300b95955020 freescriptable();
    }
  }

  level namespace_6433565dc899915b::start_boss_fight(1);

  foreach(player in level.players) {
    player utility::hidehudenable();
  }

  function_47c67d976be20925();

  foreach(player in level.players) {
    if(player.hidehudenabled == 1) {
      player utility::hidehuddisable();
    }
  }
}

function function_52789a30ccc7b2d5(b_skipped, var_97787b06ac7d7c0f) {
  var_b58d12027162c327 = zm_utility::get_round_number();

  if(var_b58d12027162c327 >= 60 && !level.var_dd5a72f42d9c38e && !level.var_ae96560687cb440) {
    level.var_dd5a72f42d9c38e = 1;
  } else if(!level.var_dd5a72f42d9c38e && !level.var_ae96560687cb440) {
    level.var_ae96560687cb440 = 1;
  }

  level callback::remove("mq_time_grabbed", &function_e3c24efa220d05ec);
  level scriptable::function_dc174fecebb79952(&function_79097dca553af077);
  level thread function_4294d38c433ce8c8();
  level thread function_3e15fa2daf5f4b29();
  level thread function_937dbd1392300a7e();
  level thread function_ec8d5a7ebbfc9a0c();
}

function function_47c67d976be20925(var_4e210348ebf1c353 = 0) {
  level endon(#"game_ended");
  level val::set("outro_igc", "task_logic_activate", 0);
  overlord::function_f2fedd3be0be82ef();

  foreach(player in level.players) {
    if(!isalive(player) || player.sessionstate == "spectator") {
      player thread function_411dee18c9cff509();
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
    battlechatter_mp::disablebattlechatter(player);
  }

  while(!function_cb3f113c9a5d56f7("mp_infil_zm_sat_firefly_igc_tr")) {
    waitframe();
  }

  level musicbank_utility::function_5aca66c390aa347d(level.players, #"end_igc");
  playcinematicforall("sat_cin_zm_fly_outro", 1);
  startnoninteractivesequence();

  if(isDefined(level.var_209ed49971299121)) {
    level.var_209ed49971299121.var_685ee97bdd7a6dda = 1;
    level.var_209ed49971299121 scene::play(undefined, undefined, "sat_cin_zm_fly_outro");
  }

  teleport_pos = utility::getStruct("ft_loc", "targetname");

  foreach(player in level.players) {
    battlechatter_mp::enablebattlechatter(player);
    player val::reset_all("outro_igc_scene");
    player function_e19ccf4da1a61ba7(teleport_pos.origin);
    player clearclienttriggeraudiozone();
  }

  level musicbank_utility::function_4f253fd35ec68cbc(level.players, #"end_igc");
  stopcinematicforall(1, 1);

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

  zone_manager::function_b59ce32b3b1a7b17("zone_boss_arena", 0);
  level val::reset("outro_igc", "task_logic_activate");
  level utility::flag_clear("pause_tessie_task_mq");

  if(!level val::get("task_logic_activate")) {
    level val::set("task_mq", "task_logic_activate");
  }

  namespace_dfdafd23f30f0cfc::function_d696b1e2e8b90e1d();
  function_4d2cf7ef166227();
  level thread function_cfa603ae5c0c86a6();
  level utility::flag_set("outro_igc_completed");

  foreach(player in level.players) {
    if(player.hidehudenabled == 1) {
      player utility::hidehuddisable();
    }
  }
}

function function_4e3e29730a919174() {}

function function_f9d1c4fa910f3012() {}

function function_78f9d6116fa25d95(teleport_pos) {
  wait 1;
  level thread zm_quest::function_2e003fa13e881f92(teleport_pos);
  wait 33;
  zm_round_spawning::function_b1aacaee86092345(0, "final_scene");
  level utility::flag_set("rbz_allow_exfil");
}

function function_51f12524c830dd09(delay) {
  self notify(#"hash_778dd37121336354");
  self endon(#"hash_778dd37121336354");
  level endon(#"game_ended");

  if(level.var_2b5fa68e6a533218) {
    level.var_2b5fa68e6a533218 endon(#"zm_quest_completed");
  }

  var_38f42c598f72843e = level zm_quest::function_878e500f7d327f32(#"firefly_pluto_upgrade", #"hash_173b92792d6221e1");

  while(!var_38f42c598f72843e.completed) {
    waitframe();
  }

  level.var_e31c12da3fb0b953 utility::ent_flag_wait("wwq_guidance_finished");

  if(delay) {
    wait delay;
  }

  var_f1fda4194b5323db = level.var_2b5fa68e6a533218.steps[level.var_2b5fa68e6a533218.var_7be076c9078045aa];

  if(!level zm_sat_firefly::function_24006873400b7a8() || !level.var_cef21da19561e27d) {
    return;
  }

  level utility::flag_waitopen("mq_guidance_delay_update_active");

  if(var_f1fda4194b5323db.ref == #"hash_c5e99a32540703c9" || var_f1fda4194b5323db.ref == #"hash_8e15f8805ec569f2" || var_f1fda4194b5323db.ref == #"serum_trial") {
    function_791a74f050911743();
    return;
  }

  if(var_f1fda4194b5323db.ref == #"hash_6862143d688fc459") {
    function_a4adb7ee2a335b02();
    return;
  }

  if(var_f1fda4194b5323db.ref == #"complete_rituals") {
    if(!level utility::flag("mg_part_picked_up")) {
      utility::delaythread(1, &zm_quest::update_guidance, [[level.var_2b5fa68e6a533218.var_d5a2309951a61519, 45, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_d5a2309951a61519]], #"hash_1e69a942eb882c54", #"hash_590a6965b5f304a9");
      return;
    } else if(!level utility::flag("upgraded_pluto_to_stage_" + 4) && level utility::flag("mg_part_picked_up")) {
      level thread zm_quest::update_guidance([[level.s_garage.var_f6e7c40f830138d1, 55, undefined, undefined, undefined, level.s_garage.var_f6e7c40f830138d1]], #"hash_1e69a942eb882c54", #"hash_ae459b6890284a0d");
      return;
    }

    if(!zm_quest::function_878e500f7d327f32(#"firefly_mq", #"hash_dbc50456c0a63765").completed) {
      function_ce520b33d30de8d7();
      return;
    } else if(!zm_quest::function_878e500f7d327f32(#"firefly_mq", #"hash_4c25b1fbd9b6e496").completed) {
      function_c348901be13d0416();
      return;
    } else if(!zm_quest::function_878e500f7d327f32(#"firefly_mq", #"hash_42ce0ef6b3f2cf17").completed) {
      function_21221da02810a25();
      return;
    }
  }

  if(var_f1fda4194b5323db.ref == #"hash_fdfd900907cdfa82" && !zm_quest::function_878e500f7d327f32(#"firefly_mq", #"hash_fdfd900907cdfa82").completed) {
    function_1db52bce84bf07f4();
    return;
  }

  if(var_f1fda4194b5323db.ref == #"tme_collection" && !zm_quest::function_878e500f7d327f32(#"firefly_mq", #"tme_collection").completed) {
    function_3961c3ae0b892ad2();
    return;
  }
}

function private function_791a74f050911743() {
  if(!level.var_2b5fa68e6a533218.var_de27e0e0dbcc45d1 && !level utility::flag("MQ_STEP_1_SUBPART_R1")) {
    level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.perk_machine.var_b69810c6c14b1634, 124, undefined, undefined, undefined, level.var_2b5fa68e6a533218.perk_machine.var_b69810c6c14b1634]], #"hash_1e69a942eb882c54", #"hash_e8765a6ac138c761");
    return;
  }

  if(level.var_b94c15fba41166a1 < 1 && !level utility::flag("MQ_STEP_1_SUBPART_R1")) {
    level thread zm_quest::update_guidance(undefined, #"hash_1e69a942eb882c54", #"hash_e5e8835567232cc9");
    return;
  }

  if(level.var_b94c15fba41166a1 >= 1 && !level utility::flag("MQ_STEP_1_SUBPART_R1")) {
    level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.var_489ba27b520e61fc, 55, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_489ba27b520e61fc]], #"hash_1e69a942eb882c54", #"hash_91fdfbf12aa705bb");
    return;
  }

  if(!level utility::flag("MQ_STEP_1_SUBPART_R2")) {
    level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.var_489ba27b520e61fc, 55, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_489ba27b520e61fc]], #"hash_1e69a942eb882c54", #"hash_b146c8582b18ece8");
    return;
  }

  if(!level utility::flag("p_lab_spawned")) {
    level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.powder, 16, undefined, undefined, undefined, level.var_2b5fa68e6a533218.powder]], #"hash_1e69a942eb882c54", #"hash_3d1f44ad70efda0d");
    return;
  }

  if(!level utility::flag("p_added_serum")) {
    level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.chem_beaker, 8, undefined, undefined, undefined, level.var_2b5fa68e6a533218.chem_beaker]], #"hash_1e69a942eb882c54", #"hash_3df92cfcc0befaea");

    if(!level.var_2b5fa68e6a533218 utility::ent_flag("player_saw_ch_bkr")) {
      level.var_2b5fa68e6a533218.chem_beaker thread utility::delay_notify(60, "cancel_player_distance_and_look_at_looping_check");
      level.var_2b5fa68e6a533218.chem_beaker zm_quest::function_124b24d6d500ae55(200, 1);
      level.var_2b5fa68e6a533218 utility::ent_flag_set("player_saw_ch_bkr");
    }

    level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.var_e956823444b5d959.origin, 8]], #"hash_1e69a942eb882c54", #"hash_160d9f601284c92");
    return;
  }

  if(!level.var_2b5fa68e6a533218 utility::ent_flag("player_saw_ingr")) {
    if(zm_save::function_1dda3554974a999e()) {
      level.var_2b5fa68e6a533218 utility::ent_flag_set("player_saw_ingr");
      level thread function_51f12524c830dd09();
      return;
    }

    var_9fc968fd7f780d1a = utility::getStructArray("s_r", "targetname");
    level thread zm_quest::update_guidance([[var_9fc968fd7f780d1a[1].origin, 8]], #"hash_1e69a942eb882c54", #"hash_3eb3edc87a5943e9");
    level zm_quest::function_9f49b2a045ece8ae(0, 1, #"hash_1e69a942eb882c54", #"hash_3eb3edc87a5943e9");

    if(!level.var_2b5fa68e6a533218 utility::ent_flag("player_saw_ingr")) {
      wait 4;
      var_9fc968fd7f780d1a[1] thread utility::delay_notify(10, "cancel_player_distance_and_look_at_for_duration_looping_check");
      var_9fc968fd7f780d1a[1] zm_quest::function_55725a808ca55e5a(300, 1, 3);
      level.var_2b5fa68e6a533218 utility::ent_flag_set("player_saw_ingr");
    }

    level thread function_51f12524c830dd09();
    return;
  }

  if(level.var_2b5fa68e6a533218.var_473817d69f1e570b.size != level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c.size) {
    var_68437e0cad0dcb17 = undefined;

    for(i = 0; i < level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c.size; i++) {
      var_68437e0cad0dcb17 = level.var_742bd7779adb2b90[i];

      if(isDefined(var_68437e0cad0dcb17) && arraycontains(level.var_2b5fa68e6a533218.var_473817d69f1e570b, var_68437e0cad0dcb17)) {
        continue;
      }

      break;
    }

    if(!isDefined(var_68437e0cad0dcb17)) {
      return;
    }

    switch (var_68437e0cad0dcb17) {
      case #"hash_31100fbc01bd387c":
        if(level utility::flag("s_lab_spawned")) {
          var_fe0e62bba060478e = #"hash_b6cd99456e09fe30";
          break;
        }

        while(!level.var_2b5fa68e6a533218.var_6bccffed9c89dc93 && !level utility::flag("s_lab_spawned")) {
          var_5b26823cf1b5c5fc = [];

          foreach(var_83a33bf8622a40fc in level.var_58811afe83422174) {
            foreach(var_e66db791ea75a85d in var_83a33bf8622a40fc.var_395649a1ecde9e39) {
              if(var_e66db791ea75a85d.sbl utility::function_9f2c41c1dcc8c94("body", "dead") || var_e66db791ea75a85d.sbl.var_628c20d6dce0f) {
                continue;
              }

              var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [var_e66db791ea75a85d.sbl, 55, undefined, undefined, undefined, var_e66db791ea75a85d.sbl];
            }
          }

          var_fe0e62bba060478e = #"hash_61ad1823c71daf54";
          level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_1e69a942eb882c54", var_fe0e62bba060478e);
          level zm_quest::function_9f49b2a045ece8ae(level.var_2b5fa68e6a533218.var_473817d69f1e570b.size, 1, #"hash_1e69a942eb882c54", var_fe0e62bba060478e);
          wait 2;
        }

        if(!level utility::flag("s_lab_spawned")) {
          var_fe0e62bba060478e = #"hash_b6cd99456e09fe30";
          level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.var_6bccffed9c89dc93, 8, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_6bccffed9c89dc93]], #"hash_1e69a942eb882c54", var_fe0e62bba060478e);
          level zm_quest::function_9f49b2a045ece8ae(level.var_2b5fa68e6a533218.var_473817d69f1e570b.size, 1, #"hash_1e69a942eb882c54", var_fe0e62bba060478e);
          level utility::flag_wait("s_lab_spawned");
        }

        break;
      case #"hash_311012bc01bd3d35":
        if(level utility::flag("m_lab_spawned")) {
          var_fe0e62bba060478e = #"hash_7e41fb8ba608849a";
          break;
        }

        if(!level utility::flag("MQ_STEP_1_SUBPART_M2")) {
          var_fe0e62bba060478e = #"hash_b21a54c22373c4d1";
          level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.var_c4f892389a0752c7, 8, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_c4f892389a0752c7]], #"hash_1e69a942eb882c54", var_fe0e62bba060478e);
        } else if(!level utility::flag("MQ_STEP_1_SUBPART_M1")) {
          var_fe0e62bba060478e = #"hash_bbf7a7e8035b15a";
          level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.var_ac8c764a517cefc3, 16, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_ac8c764a517cefc3]], #"hash_1e69a942eb882c54", var_fe0e62bba060478e);
        } else if(!level utility::flag("m_ready")) {
          var_fe0e62bba060478e = #"hash_cd6634fbc59ab8df";
          level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.var_ac8c764a517cefc3, 16, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_ac8c764a517cefc3]], #"hash_1e69a942eb882c54", var_fe0e62bba060478e);
        } else if(!level utility::flag("m_lab_spawned")) {
          var_fe0e62bba060478e = #"hash_7e41fb8ba608849a";
          level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.var_884e07cccf460ea, 16, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_884e07cccf460ea]], #"hash_1e69a942eb882c54", var_fe0e62bba060478e);
          level zm_quest::function_9f49b2a045ece8ae(level.var_2b5fa68e6a533218.var_473817d69f1e570b.size, 1, #"hash_1e69a942eb882c54", var_fe0e62bba060478e);
          level utility::flag_wait("m_lab_spawned");
        }

        break;
      case #"hash_31100cbc01bd33c3":
        if(level utility::flag("e_lab_spawned")) {
          var_fe0e62bba060478e = #"hash_e48692b8ee08d206";
          break;
        }

        if(!level utility::flag("MQ_STEP_1_SUBPART_S1")) {
          var_995c695f8409acb1 = utility::getStructArray("saw_blade_trap_switch", "targetname");
          var_5b26823cf1b5c5fc = [];

          foreach(trap in var_995c695f8409acb1) {
            foreach(var_701627f1f9c48fe in trap.var_8cb293bbcf96b67) {
              var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [var_701627f1f9c48fe.var_8622ed559ae149a4, 8, undefined, undefined, undefined, var_701627f1f9c48fe.var_8622ed559ae149a4];
            }
          }

          var_fe0e62bba060478e = #"hash_976ac48ef88ca2ce";
          level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_1e69a942eb882c54", var_fe0e62bba060478e);
        } else if(!level utility::flag("e_lab_spawned")) {
          var_fe0e62bba060478e = #"hash_e48692b8ee08d206";
          level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.var_1d9119fc586394a5, 8, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_1d9119fc586394a5]], #"hash_1e69a942eb882c54", var_fe0e62bba060478e);
          level zm_quest::function_9f49b2a045ece8ae(level.var_2b5fa68e6a533218.var_473817d69f1e570b.size, 1, #"hash_1e69a942eb882c54", var_fe0e62bba060478e);
          level utility::flag_wait("e_lab_spawned");
        }

        break;
      case #"hash_31100bbc01bd3230":
        if(level utility::flag("b_lab_spawned")) {
          var_fe0e62bba060478e = #"hash_7359652c3ecdf223";
          break;
        }

        if(!level.var_d99850134e514e88 && !level.var_2b5fa68e6a533218.bone) {
          var_fe0e62bba060478e = #"hash_b8c0e592bca3ee5b";
          var_3159739d579ec536 = utility::getStruct("bb_hang", "targetname");
          level thread zm_quest::update_guidance([[var_3159739d579ec536.origin, -56]], #"hash_1e69a942eb882c54", var_fe0e62bba060478e);
        } else if(!level.var_2b5fa68e6a533218.bone) {
          var_fe0e62bba060478e = #"hash_525bd29de454184e";
          level thread zm_quest::update_guidance([[level.var_d99850134e514e88, 8, undefined, undefined, undefined, level.var_d99850134e514e88]], #"hash_1e69a942eb882c54", var_fe0e62bba060478e);
        } else if(!level utility::flag("b_lab_spawned")) {
          var_fe0e62bba060478e = #"hash_7359652c3ecdf223";
          level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.bone, 8, undefined, undefined, undefined, level.var_2b5fa68e6a533218.bone]], #"hash_1e69a942eb882c54", var_fe0e62bba060478e);
          level zm_quest::function_9f49b2a045ece8ae(level.var_2b5fa68e6a533218.var_473817d69f1e570b.size, 1, #"hash_1e69a942eb882c54", var_fe0e62bba060478e);
          level utility::flag_wait("b_lab_spawned");
        }

        break;
      default:
        break;
    }

    if(var_fe0e62bba060478e) {
      level zm_quest::function_9f49b2a045ece8ae(level.var_2b5fa68e6a533218.var_473817d69f1e570b.size, 1, #"hash_1e69a942eb882c54", var_fe0e62bba060478e);
    }

    return;
  }

  if(level utility::flag("fmq_serum_cooldown") || level utility::flag("lt_failed")) {
    var_fe0e62bba060478e = level utility::flag("fmq_serum_cooldown") ? #"hash_89ba593065cdd2b8" : #"hash_b09ab7ffdf622c66";
    level zm_quest::function_fb3af5600f6a9441(3, 1, #"hash_1e69a942eb882c54", var_fe0e62bba060478e);
    level utility::delaythread(2, &zm_quest::update_guidance, [[level.var_2b5fa68e6a533218.chem_beaker, 8, undefined, undefined, undefined, level.var_2b5fa68e6a533218.chem_beaker]], #"hash_1e69a942eb882c54", #"hash_8d5be3b8fb4d54e6");
    return;
  }

  if(!level utility::flag("serum_brewed")) {
    var_9fc968fd7f780d1a = utility::getStructArray("s_r", "targetname");

    if(!level.var_2b5fa68e6a533218 utility::ent_flag("player_give_ser_attempt")) {
      level thread zm_quest::update_guidance([[var_9fc968fd7f780d1a[1].origin]], #"hash_1e69a942eb882c54", #"hash_89ba593065cdd2b8");
      level zm_quest::function_9f49b2a045ece8ae(level.var_e3e77e288de4ad9f.size, 1, #"hash_1e69a942eb882c54", #"hash_89ba593065cdd2b8");
      level.var_2b5fa68e6a533218.chem_beaker zm_quest::function_124b24d6d500ae55(200, 1);

      if(!isDefined(level.var_2b5fa68e6a533218.var_8f48fec34480c61a)) {
        level.var_2b5fa68e6a533218.var_8f48fec34480c61a = 45;
      }

      while(level.var_2b5fa68e6a533218.var_8f48fec34480c61a > 0) {
        wait 1;
        level.var_2b5fa68e6a533218.var_8f48fec34480c61a--;
      }

      level.var_2b5fa68e6a533218 utility::ent_flag_set("player_give_ser_attempt");
    }

    var_68437e0cad0dcb17 = undefined;

    for(i = 0; i < level.var_742bd7779adb2b90.size; i++) {
      var_68437e0cad0dcb17 = level.var_742bd7779adb2b90[i];

      if(level.var_e3e77e288de4ad9f[i] == var_68437e0cad0dcb17) {
        continue;
      }

      break;
    }

    if(!isDefined(var_68437e0cad0dcb17)) {
      return;
    }

    var_5b26823cf1b5c5fc = [];

    switch (var_68437e0cad0dcb17) {
      case #"hash_31100fbc01bd387c":
        var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [level.var_2b5fa68e6a533218.var_425d4d4a8c2c48f0, 8, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_425d4d4a8c2c48f0];
        break;
      case #"hash_311012bc01bd3d35":
        var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [level.var_2b5fa68e6a533218.var_62f952030e71a060, 8, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_62f952030e71a060];
        break;
      case #"hash_311011bc01bd3ba2":
        var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [level.var_2b5fa68e6a533218.var_c0461254d29cd23c, 8, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_c0461254d29cd23c];
        break;
      case #"hash_31100cbc01bd33c3":
        var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [level.var_2b5fa68e6a533218.var_a1df8a765a8702b7, 8, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_a1df8a765a8702b7];
        break;
      case #"hash_31100bbc01bd3230":
        var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [level.var_2b5fa68e6a533218.var_86bee65d262cdf28, 8, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_86bee65d262cdf28];
        break;
      default:
        var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [level.var_2b5fa68e6a533218.chem_beaker, 8, undefined, undefined, undefined, level.var_2b5fa68e6a533218.chem_beaker];
        break;
    }

    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_1e69a942eb882c54", #"hash_89ba593065cdd2b8");
    level zm_quest::function_9f49b2a045ece8ae(level.var_e3e77e288de4ad9f.size, 1, #"hash_1e69a942eb882c54", #"hash_89ba593065cdd2b8");
    return;
  }

  if(!level.var_2b5fa68e6a533218 utility::ent_flag("player_give_blood")) {
    level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.chem_beaker, 8, undefined, undefined, undefined, level.var_2b5fa68e6a533218.chem_beaker]], #"hash_1e69a942eb882c54", #"hash_be5ef4333758542c");
    level.var_2b5fa68e6a533218 utility::ent_flag_wait("player_give_blood");
    return;
  }

  if(!level utility::flag("serum_t_complete")) {
    var_eb0bc8edbe24edfb = function_b98c2845fd69209e();

    if(level.var_deadcacf8f58a5d2 == var_eb0bc8edbe24edfb) {
      level zm_quest::function_fb3af5600f6a9441(4, 1, #"hash_1e69a942eb882c54", #"hash_b09ab7ffdf622c66");
      level zm_quest::function_b5d75b34f712db9a();
      return;
    }

    level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.chem_beaker, 8, undefined, undefined, undefined, level.var_2b5fa68e6a533218.chem_beaker]], #"hash_1e69a942eb882c54", #"hash_b09ab7ffdf622c66");
    var_d8a74dd4eccf04fe = level.var_deadcacf8f58a5d2 ?? 0;

    if(var_eb0bc8edbe24edfb) {
      progress = var_d8a74dd4eccf04fe / var_eb0bc8edbe24edfb * 100;
    }

    level zm_quest::function_9f49b2a045ece8ae(progress, 1, #"hash_1e69a942eb882c54", #"hash_b09ab7ffdf622c66");
  }
}

function private function_a4adb7ee2a335b02() {
  level endon(#"game_ended");
  level utility::flag_wait("MQ_STEP_10_INITIALIZED");
  level utility::flag_wait("MQ_STEP_13_INITIALIZED");

  if(!level utility::flag("observed_serum_changes_in_ashwood") && !level utility::flag("found_entity_box") && level.var_2b5fa68e6a533218.var_9e243431b011e057) {
    level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.var_9e243431b011e057.origin + (-100, -1300, 0), 250], [level.var_2b5fa68e6a533218.var_9e243431b011e057.origin + (-100, -1300, 0), undefined, 1400]], #"hash_1e69a942eb882c54", #"hash_1b9aca16185ac4f8");
    return;
  }

  if(!level utility::flag("found_entity_box") && level.var_2b5fa68e6a533218.var_9e243431b011e057) {
    level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.var_9e243431b011e057, 55, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_9e243431b011e057]], #"hash_1e69a942eb882c54", #"hash_1ad960e9b2cb4980");
    return;
  }

  if(!level utility::flag("MQ_STEP_10_COMPLETE")) {
    b_success = function_100a16008cb8bf2f("zmloot_quest_firefly_k_3");

    if(!isDefined(b_success)) {
      b_success = function_100a16008cb8bf2f("zmloot_quest_firefly_k_2");
    }

    if(!isDefined(b_success)) {
      b_success = function_100a16008cb8bf2f("zmloot_quest_firefly_k_1");
    }
  }
}

function private function_7c15639ab6d0e803(var_f4790684f1cd3da2, var_eb4cfd1207256b2, var_3cfd3b385aca460b) {
  if(!function_3c5e0dd66dd7487f() && level.var_5c015f173e573f1b == 4) {
    level thread zm_quest::update_guidance(undefined, #"hash_1e69a942eb882c54", var_3cfd3b385aca460b);
    return true;
  } else if(!level utility::flag("time_grabbed") && !function_3c5e0dd66dd7487f() && !level.var_5c015f173e573f1b) {
    level thread zm_quest::update_guidance(function_28d09d3428eb3710(), #"hash_1e69a942eb882c54", var_f4790684f1cd3da2);
    return true;
  } else if(level.var_85f42b11f5f4bb87 && !function_3c5e0dd66dd7487f()) {
    level thread zm_quest::update_guidance(function_28d09d3428eb3710(), #"hash_1e69a942eb882c54", var_eb4cfd1207256b2);
    return true;
  }

  return false;
}

function private function_ce520b33d30de8d7() {
  if(!level.var_2b5fa68e6a533218 utility::ent_flag("knock_head")) {
    if(!function_3c5e0dd66dd7487f() && function_7c15639ab6d0e803(#"hash_5e3e5583a87ad20f", #"hash_9618352a169e3b2b", #"hash_c7320ef1ded8d812")) {
      return;
    } else if(function_3c5e0dd66dd7487f()) {
      var_675e96bb33ae0cef = utility::getStruct("f_c", "targetname");

      if(!level.var_2b5fa68e6a533218 utility::ent_flag("player_saw_f_c") && !zm_save::function_1dda3554974a999e()) {
        level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.var_675e96bb33ae0cef, undefined, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_675e96bb33ae0cef]], #"hash_1e69a942eb882c54", #"hash_6354a137ebb829ed");
        var_675e96bb33ae0cef zm_quest::function_124b24d6d500ae55(300, 1);
        var_675e96bb33ae0cef thread utility::delay_notify(45, "cancel_player_distance_and_look_at_looping_check");
        var_675e96bb33ae0cef zm_quest::function_124b24d6d500ae55(130, 1);
        level.var_2b5fa68e6a533218 utility::ent_flag_set("player_saw_f_c");
        level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.var_898dc8ebeafff41c, 0, 250], [level.var_2b5fa68e6a533218.var_898dc8ebeafff41c]], #"hash_1e69a942eb882c54", #"hash_13336f755b3f5925");
        wait 45;
      }

      if(level.var_a1ec83b385e3b000.size == 0) {
        level thread zm_quest::update_guidance([[level.var_9c518ff94c15f3cc.origin]], #"hash_1e69a942eb882c54", #"hash_13336f755b3f5925");
      }

      if(level.var_a1ec83b385e3b000.size > 0 && !level utility::flag("rt_head_rotation_complete")) {
        level thread zm_quest::update_guidance([[level.var_9c518ff94c15f3cc.origin]], #"hash_1e69a942eb882c54", #"hash_dd3d8fbbffe38303");
      } else if(level utility::flag("rt_head_rotation_complete") && !level utility::flag("knock_head")) {
        level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.var_9569ed39e1646d45.origin]], #"hash_1e69a942eb882c54", #"hash_a6001ddf00422611");
      }
    }

    return;
  }

  if(!level.var_2b5fa68e6a533218 utility::ent_flag("rt_item_1_collected") || !level.var_2b5fa68e6a533218 utility::ent_flag("rt_item_2_collected") || !level.var_2b5fa68e6a533218 utility::ent_flag("rt_item_3_collected") || !level.var_2b5fa68e6a533218 utility::ent_flag("rt_item_4_collected")) {
    if(!level.var_2b5fa68e6a533218 utility::ent_flag("rt_clear_hud_objects_for_spiral")) {
      level.var_2b5fa68e6a533218 utility::ent_flag_set("rt_clear_hud_objects_for_spiral");
      level thread zm_quest::update_guidance(undefined, #"hash_1e69a942eb882c54", #"hash_f187490f12e85cb7");
      wait 8;
    }

    var_2db23173efddb9ab = [level.var_2b5fa68e6a533218.var_77bb8e15d0471db0, level.var_2b5fa68e6a533218.var_77bb9115d0472449, level.var_2b5fa68e6a533218.var_77bb9015d0472216, level.var_2b5fa68e6a533218.var_77bb9315d04728af];
    var_f0247958e0d3cb75 = ["rt_item_1_collected", "rt_item_2_collected", "rt_item_3_collected", "rt_item_4_collected"];

    if(!level.var_2b5fa68e6a533218 utility::ent_flag("rt_delay_set_show_ritual_items")) {
      level.var_2b5fa68e6a533218 utility::ent_flag_set("rt_delay_set_show_ritual_items");
      level.var_2b5fa68e6a533218 utility::delaythread(60, &utility::ent_flag_set, "rt_show_ritual_items");
    }

    if(!level.var_2b5fa68e6a533218 utility::ent_flag("rt_show_ritual_items")) {
      var_5b26823cf1b5c5fc = [];

      for(i = 0; i < var_2db23173efddb9ab.size; i++) {
        if(level.var_2b5fa68e6a533218 utility::ent_flag(var_f0247958e0d3cb75[i])) {
          continue;
        }

        rt_item = var_2db23173efddb9ab[i];
        var_d3194b669d6d81e1 = utility::getStruct(rt_item.target2, "targetname");
        data = [var_d3194b669d6d81e1.origin, undefined];
        var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = data;
        data = [var_d3194b669d6d81e1.origin, undefined, 450];
        var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = data;
      }

      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_1e69a942eb882c54", #"hash_f187490f12e85cb7");
      progress = 4 - var_5b26823cf1b5c5fc.size / 2;
      level zm_quest::function_9f49b2a045ece8ae(progress, 1, #"hash_1e69a942eb882c54", #"hash_f187490f12e85cb7");
      level.var_2b5fa68e6a533218 utility::ent_flag_wait("rt_show_ritual_items");
    }

    var_5b26823cf1b5c5fc = [];

    foreach(idx, var_4dac22baaf995e84 in var_2db23173efddb9ab) {
      if(level.var_2b5fa68e6a533218 utility::ent_flag(var_f0247958e0d3cb75[idx])) {
        continue;
      }

      data = [var_4dac22baaf995e84.sbl, 16, undefined, undefined, undefined, var_4dac22baaf995e84.sbl];
      var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = data;
    }

    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_1e69a942eb882c54", #"hash_f187490f12e85cb7");
    progress = 4 - var_5b26823cf1b5c5fc.size;
    level zm_quest::function_9f49b2a045ece8ae(progress, 1, #"hash_1e69a942eb882c54", #"hash_f187490f12e85cb7");
    return;
  }

  if(level.var_db53d39d8f26eea6.size != 4) {
    var_5b26823cf1b5c5fc = [];
    var_857ec0e7633edaf7 = [level.var_2b5fa68e6a533218.var_4e5b08d3ee427851, level.var_2b5fa68e6a533218.var_f05f94c5e1dfa1c4, level.var_2b5fa68e6a533218.var_ded52789b883e433, level.var_2b5fa68e6a533218.var_938dbd62de96e0d6];

    foreach(var_ad37dc1bc8c70ab5 in var_857ec0e7633edaf7) {
      if(!arraycontains(level.var_db53d39d8f26eea6, var_ad37dc1bc8c70ab5)) {
        var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [var_ad37dc1bc8c70ab5, -45];
      }
    }

    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_1e69a942eb882c54", #"hash_273aeea74fab3db2");
    progress = 4 - var_5b26823cf1b5c5fc.size;
    level zm_quest::function_9f49b2a045ece8ae(progress, 1, #"hash_1e69a942eb882c54", #"hash_273aeea74fab3db2");
    return;
  }

  if(level utility::flag("rt_trial_failed")) {
    if(!level utility::flag("recharge_in_progress")) {
      level thread zm_quest::update_guidance([[level.var_3cbaeb92671f6b9b.linkedparent]], #"hash_1e69a942eb882c54", #"hash_8313f6df6562d305");
    } else if(!level utility::flag("rt_recharge_failure")) {
      level thread zm_quest::update_guidance([[level.var_3cbaeb92671f6b9b.linkedparent]], #"hash_1e69a942eb882c54", #"hash_b99e08150dccf6aa");
    }

    return;
  }

  if(!level utility::flag("rt_trial_started") && level utility::flag("recharge_complete")) {
    level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.var_d6b80ced7b65f870, 20, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_d6b80ced7b65f870]], #"hash_1e69a942eb882c54", #"hash_12d4c910376c5071");
    return;
  }

  if(!level utility::flag("rt_trial_started")) {
    level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.var_d6b80ced7b65f870, -40, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_d6b80ced7b65f870]], #"hash_1e69a942eb882c54", #"hash_12d4c910376c5071");
    return;
  }

  if(level utility::flag("rt_trial_started")) {
    var_5b26823cf1b5c5fc = [];

    foreach(var_ad37dc1bc8c70ab5 in level.var_68b2b7caa40294f2) {
      var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [var_ad37dc1bc8c70ab5.linkedparent];
    }

    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_1e69a942eb882c54", #"hash_50883e8403ecf4a7");
  }
}

function private function_c348901be13d0416() {
  if(!level.var_2b5fa68e6a533218 utility::ent_flag("exit_clock_triggered")) {
    if(!level utility::flag("storm_round_active") && !level utility::flag("rm_complete")) {
      level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.var_689ee4a098cdca99.origin + (0, 0, 164)]], #"hash_1e69a942eb882c54", #"hash_865bc83aedbdcfb9");
    } else if(!function_3c5e0dd66dd7487f() && function_7c15639ab6d0e803(#"hash_5a803bb75b9dbdec", #"hash_1d4d21e59abda864", #"hash_316bf7314904a125")) {
      return;
    } else if(function_3c5e0dd66dd7487f()) {
      level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.var_38e00b8a244cfd9e, undefined, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_38e00b8a244cfd9e]], #"hash_1e69a942eb882c54", #"hash_1844a378a5dd98cb");
    }

    return;
  }

  if(!level utility::flag("trunk_opened")) {
    if(isDefined(level.europa) && isDefined(level.var_2b5fa68e6a533218.var_282fdcfedaebd2c8.origin) && !level.europa europa::is_activated()) {
      level utility::flag_wait("europa_assets_ready");
      var_56d03ded4f585fe8 = function_47c86977a18df38b(level.europa_unlock_ee.var_7c61a76d1c4dbd41, level.var_2b5fa68e6a533218.var_282fdcfedaebd2c8.origin);
      var_8cd165ed55735a6d = [[var_56d03ded4f585fe8, 25, undefined, undefined, undefined, var_56d03ded4f585fe8]];
      var_cf6e560b1bb30f75 = #"hash_4bb6b090de4211f1";
    } else {
      var_8cd165ed55735a6d = [];
      var_5b26823cf1b5c5fc = [level.var_1728ab14b8397ddc[0] getlinkedscriptableinstance(), 45, 150];
      var_8cd165ed55735a6d[var_8cd165ed55735a6d.size] = var_5b26823cf1b5c5fc;
      var_5b26823cf1b5c5fc = [level.var_1728ab14b8397ddc[0] getlinkedscriptableinstance(), 45];
      var_8cd165ed55735a6d[var_8cd165ed55735a6d.size] = var_5b26823cf1b5c5fc;
      var_cf6e560b1bb30f75 = #"hash_3f5caaaaff25dbf6";
    }
  } else if(!level utility::flag("mechanic_killed") && !level.var_2b5fa68e6a533218.var_282fdcfedaebd2c8.isplaying) {
    var_8cd165ed55735a6d = [[level.var_2b5fa68e6a533218.var_282fdcfedaebd2c8.scene_ents["actors"][0]]];
    var_cf6e560b1bb30f75 = #"hash_972495a44cf8c39d";
  } else if(!level utility::flag("mechanic_trapped") && !level utility::flag("mechanic_killed")) {
    var_8cd165ed55735a6d = [];
    var_5b26823cf1b5c5fc = [level.var_9e5f091f640cd16[1].origin, 24];
    var_8cd165ed55735a6d[var_8cd165ed55735a6d.size] = var_5b26823cf1b5c5fc;
    Mechanic = level.var_2b5fa68e6a533218.var_282fdcfedaebd2c8.scene_ents["actors"][0];
    var_5b26823cf1b5c5fc = [Mechanic, 90, undefined, undefined, undefined, Mechanic];
    var_8cd165ed55735a6d[var_8cd165ed55735a6d.size] = var_5b26823cf1b5c5fc;
    var_cf6e560b1bb30f75 = #"hash_ece8123f7cc756f8";
  } else if(!level utility::flag("s_opened")) {
    var_5e576a44a20916a = level.var_2b5fa68e6a533218.var_6142146ce55b97c6;

    if(isDefined(level.wonder_veh) && isPlayer(var_5e576a44a20916a)) {
      level.var_2b5fa68e6a533218.var_7002a144b4b849f2 = var_5e576a44a20916a calloutmarkerping::function_81aa43aad6e47820(level.wonder_veh getentitynumber());
      level.wonder_veh thread calloutmarkerping::function_3c501da3379eca0a(var_5e576a44a20916a, level.var_2b5fa68e6a533218.var_7002a144b4b849f2, ["remove_trckr_step_ping"], undefined, 30);
    }

    var_8cd165ed55735a6d = [[level.var_2b5fa68e6a533218.Semi.origin, 24]];
    var_cf6e560b1bb30f75 = #"hash_dc0e184e3e65f6d0";
  } else if(!level utility::flag("trucker_killed") && !level.var_2b5fa68e6a533218.var_53f5aa5e19ca282e.isplaying) {
    if(isDefined(level.var_2b5fa68e6a533218.var_7002a144b4b849f2) && isDefined(level.wonder_veh)) {
      level.wonder_veh calloutmarkerping::function_7c0ee9d4b604e6d6(level.var_2b5fa68e6a533218.var_7002a144b4b849f2);
      level.wonder_veh notify(#"hash_c59c6ca55554801d");
    }

    var_8cd165ed55735a6d = [[level.var_2b5fa68e6a533218.var_53f5aa5e19ca282e.scene_ents["actors"][0].origin, 24]];
    var_cf6e560b1bb30f75 = #"hash_97249ca44cf8cf82";
  } else if(!level utility::flag("trucker_trapped") && !level utility::flag("trucker_killed")) {
    var_8cd165ed55735a6d = [];
    var_5b26823cf1b5c5fc = [level.var_9e5f091f640cd16[2].origin, 24];
    var_8cd165ed55735a6d[var_8cd165ed55735a6d.size] = var_5b26823cf1b5c5fc;
    Trucker = level.var_2b5fa68e6a533218.var_53f5aa5e19ca282e.scene_ents["actors"][0];
    var_5b26823cf1b5c5fc = [Trucker, 90, undefined, undefined, undefined, Trucker];
    var_8cd165ed55735a6d[var_8cd165ed55735a6d.size] = var_5b26823cf1b5c5fc;
    var_cf6e560b1bb30f75 = #"hash_ece81b3f7cc76643";
  } else if(!level utility::flag("register_open")) {
    var_8cd165ed55735a6d = [[level.var_2b5fa68e6a533218.var_8274c2ac910347cb.origin]];
    var_cf6e560b1bb30f75 = #"hash_59270f59bd34a04d";
  } else if(!level utility::flag("waitress_killed") && !level.var_2b5fa68e6a533218.var_a35c0e09a86a04ec.isplaying) {
    var_8cd165ed55735a6d = [[level.var_2b5fa68e6a533218.var_a35c0e09a86a04ec.scene_ents["actors"][0].origin]];
    var_cf6e560b1bb30f75 = #"hash_97249ba44cf8cdcf";
  } else if(!level utility::flag("waitress_trapped") && !level utility::flag("waitress_killed")) {
    var_8cd165ed55735a6d = [];
    var_5b26823cf1b5c5fc = [level.var_9e5f091f640cd16[0].origin, 24];
    var_8cd165ed55735a6d[var_8cd165ed55735a6d.size] = var_5b26823cf1b5c5fc;
    Waitress = level.var_2b5fa68e6a533218.var_a35c0e09a86a04ec.scene_ents["actors"][0];
    var_5b26823cf1b5c5fc = [Waitress, 90, undefined, undefined, undefined, Waitress];
    var_8cd165ed55735a6d[var_8cd165ed55735a6d.size] = var_5b26823cf1b5c5fc;
    var_cf6e560b1bb30f75 = #"hash_ece81c3f7cc767f6";
  }

  if(isDefined(var_cf6e560b1bb30f75) && level utility::flag("storm_triggered")) {
    level thread zm_quest::update_guidance(var_8cd165ed55735a6d, #"hash_1e69a942eb882c54", var_cf6e560b1bb30f75);
    level zm_quest::function_612a9ad0db22c29c(level.var_2b5fa68e6a533218.var_2717efb7ff4f32ba * 1000, 1, #"hash_1e69a942eb882c54", var_cf6e560b1bb30f75);
  }
}

function private function_21221da02810a25() {
  if(!level utility::flag("MQ_STEP_18_SUBPART_1_PART_1_COMPLETE") || !level utility::flag("MQ_STEP_18_SUBPART_1_PART_2_COMPLETE")) {
    if(!function_3c5e0dd66dd7487f() && function_7c15639ab6d0e803(#"hash_5d057ea6d1ff2081", #"hash_23be4eb81ea83ead", #"hash_6fc8add89654aad0")) {
      return;
    } else if(function_3c5e0dd66dd7487f()) {
      var_8cd165ed55735a6d = [];

      foreach(var_bc006453d24e4625 in level.var_2b5fa68e6a533218.var_ef34f022f6878042) {
        if(!var_bc006453d24e4625 utility::ent_flag("time_harnessed")) {
          array = [];
          array[0] = var_bc006453d24e4625;
          array[1] = 175;
          array[5] = var_bc006453d24e4625;
          var_8cd165ed55735a6d[var_8cd165ed55735a6d.size] = array;
        }
      }

      level thread zm_quest::update_guidance(var_8cd165ed55735a6d, #"hash_1e69a942eb882c54", #"hash_37b084a4a0c6408c");
    }

    return;
  }

  if(!zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_c406b8b62698fbdf")) {
    var_8cd165ed55735a6d = [];

    foreach(var_82e30c4150fe2cf4 in level.var_2b5fa68e6a533218.var_3df89a9ad0d870d9) {
      marker = [var_82e30c4150fe2cf4.origin + (-10, -2, 0), 50];
      var_8cd165ed55735a6d[var_8cd165ed55735a6d.size] = marker;
    }

    level thread zm_quest::update_guidance(var_8cd165ed55735a6d, #"hash_1e69a942eb882c54", #"hash_2615fc67ad8ecce8");
    level thread function_fc8dff50cae01388();
    return;
  } else {
    var_bcd61fd5ba205348 = zm_quest::function_73720cdf21c3cfd7(#"firefly_mq", #"hash_b41d9ae7533d062");

    switch (var_bcd61fd5ba205348) {
      case 0:
        var_cf6e560b1bb30f75 = #"hash_6f0a5657b3945323";
        break;
      case 1:
        var_cf6e560b1bb30f75 = #"hash_6f0a5757b39454d6";
        break;
      case 2:
        var_cf6e560b1bb30f75 = #"hash_6f0a5857b3945689";
        break;
      case 3:
        var_cf6e560b1bb30f75 = #"hash_6f0a5957b394583c";
        break;
      default:
        assertmsg("<dev string:x341>");
        break;
    }
  }

  var_8cd165ed55735a6d = [];

  for(i = 0; i < level.var_2b5fa68e6a533218.var_3a88947d03fceef9.size; i++) {
    button = level.var_2b5fa68e6a533218.var_3a88947d03fceef9[i];
    var_82e30c4150fe2cf4 = level.var_2b5fa68e6a533218.var_bbf63f26705e4e9[i];

    if(!button utility::ent_flag("button_shot")) {
      var_2a67ebefb8a60884 = [];
      var_2a67ebefb8a60884[0] = button.origin + (-15, 0, 18);
      var_2a67ebefb8a60884[5] = var_82e30c4150fe2cf4;
      var_8cd165ed55735a6d[var_8cd165ed55735a6d.size] = var_2a67ebefb8a60884;
      break;
    }
  }

  level thread zm_quest::update_guidance(var_8cd165ed55735a6d, #"hash_1e69a942eb882c54", var_cf6e560b1bb30f75);
  return;
}

function private function_1db52bce84bf07f4() {
  if(!level.var_2b5fa68e6a533218 utility::ent_flag("fmq_interact_vic")) {
    level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.var_dee451882263a43c, undefined, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_dee451882263a43c]], #"hash_1e69a942eb882c54", #"hash_6969e704fe6e92d0");
    return;
  }

  if(!level utility::flag("projector_shot")) {
    if(!function_3c5e0dd66dd7487f() && function_7c15639ab6d0e803(#"hash_2a3554392a61d263", #"hash_7c2312c2e42f14a7", #"hash_7045c211e8b1874d")) {
      return;
    } else if(function_3c5e0dd66dd7487f()) {
      level thread zm_quest::update_guidance([[level.var_b80a9a092fddfcaa, 16, undefined, undefined, undefined, level.var_b80a9a092fddfcaa]], #"hash_1e69a942eb882c54", #"hash_a99102e1e3aa5213");
    }

    return;
  }

  if(!level.var_2b5fa68e6a533218 utility::ent_flag("fmq_reels_collected")) {
    if(!level.var_2b5fa68e6a533218 utility::ent_flag("fmq_reels_shoot_cooldown")) {
      var_dea49845d15cfd9f = level.var_2b5fa68e6a533218.var_1d4bf0e83d76a347[level.var_2b5fa68e6a533218.var_173f2bc430883e9a ?? 0];
      level zm_quest::function_9f49b2a045ece8ae(level.var_2b5fa68e6a533218.var_173f2bc430883e9a, 1, #"hash_1e69a942eb882c54", #"hash_17bcf2e7199259bc");
      level thread zm_quest::update_guidance([[var_dea49845d15cfd9f.sbl, undefined, undefined, undefined, undefined, var_dea49845d15cfd9f.sbl]], #"hash_1e69a942eb882c54", #"hash_17bcf2e7199259bc");
    } else {
      level zm_quest::function_9f49b2a045ece8ae(0, 1, #"hash_1e69a942eb882c54", #"hash_17bcf2e7199259bc");
      level thread zm_quest::update_guidance(undefined, #"hash_1e69a942eb882c54", #"hash_3c0fd626ad2d56d4");
    }

    return;
  }

  if(level.var_2b5fa68e6a533218 utility::ent_flag("fmq_reels_collected")) {
    level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.var_3e348e3ca4cd9dba, undefined, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_3e348e3ca4cd9dba]], #"hash_1e69a942eb882c54", #"hash_9b9fd319913fa2ba");
  }
}

function private function_3961c3ae0b892ad2() {
  if(!level.var_2b5fa68e6a533218 utility::ent_flag("fmq_d_w_pu")) {
    var_f5faf167b9b3cb0c = level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c scene::get_entity("Prop 2");
    var_5b26823cf1b5c5fc = [[level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c.sbl, 15, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c.sbl]];
    var_cf6e560b1bb30f75 = #"hash_5297b48e2c93c943";

    if(isDefined(level.europa) && isDefined(level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c.origin) && !level.europa europa::is_activated()) {
      level utility::flag_wait("europa_assets_ready");
      var_56d03ded4f585fe8 = function_47c86977a18df38b(level.europa_unlock_ee.var_7c61a76d1c4dbd41, level.var_2b5fa68e6a533218.var_766a71b8f84c0a8c.origin);
      var_5b26823cf1b5c5fc = [[var_56d03ded4f585fe8, 25, undefined, undefined, undefined, var_56d03ded4f585fe8]];
      var_cf6e560b1bb30f75 = #"hash_70e041263589298e";
    }

    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_1e69a942eb882c54", var_cf6e560b1bb30f75);
    return;
  }

  if(level.var_2b5fa68e6a533218 utility::ent_flag("fmq_d_w_pu") && !level.var_2b5fa68e6a533218 utility::ent_flag("europa_reach_dest")) {
    level thread zm_quest::update_guidance([[level.europa, 90, undefined, undefined, undefined, level.europa]], #"hash_1e69a942eb882c54", #"hash_a1a3eda5a611b4b4");
    return;
  }

  if(level.var_2b5fa68e6a533218.var_7e11f868ba59df86 utility::ent_flag("is_on_cooldown")) {
    level zm_quest::function_fb3af5600f6a9441(3, 1, #"hash_1e69a942eb882c54", #"hash_9af3a3b5fa350d65");
    level zm_quest::function_9f49b2a045ece8ae(0, 1, #"hash_1e69a942eb882c54", #"hash_9af3a3b5fa350d65");
    level utility::delaythread(2.5, &zm_quest::update_guidance, [[level.europa, 90, undefined, undefined, undefined, level.europa]], #"hash_1e69a942eb882c54", #"hash_814fbee6570bc393");
    return;
  }

  if(level.var_2b5fa68e6a533218 utility::ent_flag("europa_reach_dest") && !level.var_2b5fa68e6a533218 utility::ent_flag("is_step_5_active")) {
    level thread zm_quest::update_guidance([[level.europa, 90, undefined, undefined, undefined, level.europa]], #"hash_1e69a942eb882c54", #"hash_feb5064aaca2a339");
    return;
  }

  if(level.var_2b5fa68e6a533218 utility::ent_flag("europa_blown_whistle")) {
    var_4b8b42af3f05317c = level zm_quest::function_878e500f7d327f32(#"firefly_mq", #"tme_collection");
    var_ae3e24dfe43ddbb2 = var_4b8b42af3f05317c.var_ae3e24dfe43ddbb2[var_4b8b42af3f05317c.var_92ace9f986e8d3e5];

    if(var_4b8b42af3f05317c.var_92ace9f986e8d3e5 >= 5) {
      level utility::delaythread(1, &zm_quest::function_317ab028e5aff982);
    }

    var_8cd165ed55735a6d = [];

    foreach(var_efde2a3377644e09 in var_ae3e24dfe43ddbb2) {
      var_68fad60cc7dea6df = int(var_efde2a3377644e09.script_parameters);

      if(var_68fad60cc7dea6df == 12 && var_4b8b42af3f05317c.var_ae3e24dfe43ddbb2[4].size > 1) {
        continue;
      }

      data = [var_efde2a3377644e09.var_c62d300b95955020, undefined, undefined, undefined, undefined, var_efde2a3377644e09.var_c62d300b95955020];
      var_8cd165ed55735a6d[var_8cd165ed55735a6d.size] = data;
    }

    level thread zm_quest::update_guidance(var_8cd165ed55735a6d, #"hash_1e69a942eb882c54", #"hash_9af3a3b5fa350d65");
    level zm_quest::function_9f49b2a045ece8ae(var_4b8b42af3f05317c.var_2e9f351b04e87b7, 1, #"hash_1e69a942eb882c54", #"hash_9af3a3b5fa350d65");
  }
}

function private function_fc8dff50cae01388() {
  if(level utility::flag("doing_rob_code_grace_period")) {
    return;
  }

  level utility::flag_set("doing_rob_code_grace_period");
  level endon(#"game_ended");
  wait 45;
  zm_quest::function_4eefe6de31f5ddab(#"firefly_mq", #"hash_c406b8b62698fbdf", 1);
  level thread function_51f12524c830dd09();
}

function private function_dc6a8903cbb1d35a() {
  return level zm_sat_firefly::function_24006873400b7a8() && level.var_cef21da19561e27d;
}

function private function_3c5e0dd66dd7487f() {
  foreach(player in level.players) {
    if(player.var_92e4552d4ab5f9c4) {
      return true;
    }
  }

  return false;
}

function private function_28d09d3428eb3710() {
  var_36d719ae538f565d = utility::getStructArray("s_te_ct", "targetname");
  var_d772d62f2d0d2323 = utility::function_54fdde0a73217354(var_36d719ae538f565d, 1, 1);

  if(!level.var_85f42b11f5f4bb87 || level.var_85f42b11f5f4bb87.size < 1) {
    return [[var_d772d62f2d0d2323, 200, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_d7c58e385057a5ca]];
  }

  var_5b26823cf1b5c5fc = [];

  foreach(var_85f42b11f5f4bb87 in level.var_85f42b11f5f4bb87) {
    if(arraycontains(level.var_76c45cae2094c966, var_85f42b11f5f4bb87)) {
      return [[var_85f42b11f5f4bb87, 65, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_d7c58e385057a5ca]];
    }
  }

  return [[var_d772d62f2d0d2323, 200, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_d7c58e385057a5ca]];
}

function private function_100a16008cb8bf2f(var_e59ad9c8fd1d38b2) {
  if(!level.var_2b5fa68e6a533218.var_17cf20b23559c948[var_e59ad9c8fd1d38b2] utility::ent_flag("MQ_STEP_10_SUBPART_COMPLETE")) {
    switch (var_e59ad9c8fd1d38b2) {
      case #"hash_9cdbafae6cb53df3":
        var_d73db6c2e5fab9c = #"hash_5b13957ee04f9c77";
        var_1537dd135032bc07 = #"hash_e4a5b7e559d80532";
        break;
      case #"hash_9cdbb0ae6cb53f86":
        var_d73db6c2e5fab9c = #"hash_5b13967ee04f9e2a";
        var_1537dd135032bc07 = #"hash_e4a5b6e559d8037f";
        break;
      case #"hash_9cdbb1ae6cb54119":
        var_d73db6c2e5fab9c = #"hash_5b13977ee04f9fdd";
        var_1537dd135032bc07 = #"hash_e4a5b5e559d801cc";
        break;
      default:
        break;
    }

    if(function_f1ac3844a976a89a(var_e59ad9c8fd1d38b2)) {
      level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.var_9e243431b011e057, 55, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_9e243431b011e057]], #"hash_1e69a942eb882c54", #"hash_b73a69039bbbddc9");
      return 1;
    }

    if(distance2dsquared(level.var_2b5fa68e6a533218.var_c05225eadb335d26[var_e59ad9c8fd1d38b2].origin, level.var_2b5fa68e6a533218.var_17cf20b23559c948[var_e59ad9c8fd1d38b2].origin) < squared(10)) {
      level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.var_c05225eadb335d26[var_e59ad9c8fd1d38b2], 25, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_c05225eadb335d26[var_e59ad9c8fd1d38b2]]], #"hash_1e69a942eb882c54", var_d73db6c2e5fab9c);
      return 1;
    }

    level thread zm_quest::update_guidance([[level.var_2b5fa68e6a533218.var_c05225eadb335d26[var_e59ad9c8fd1d38b2], 25, undefined, undefined, undefined, level.var_2b5fa68e6a533218.var_c05225eadb335d26[var_e59ad9c8fd1d38b2]]], #"hash_1e69a942eb882c54", var_1537dd135032bc07);
    return 1;
  }
}

function private function_8e56b994cfba74dc(var_3bdd455166e4e8ee) {
  if(!isDefined(var_3bdd455166e4e8ee.angles)) {
    var_3bdd455166e4e8ee.angles = (0, 0, 0);
  }

  spawnoptions = common_item::function_bc5ff2958b71a708(var_3bdd455166e4e8ee.origin, var_3bdd455166e4e8ee.angles);
  spawnoptions.var_fd47e835523b473f = 1;
  spawnoptions.dropradiusscale = 0;
  spawnoptions.critical = 1;
  return spawnoptions;
}

function private function_3bc6b66dd1405335() {
  if(isPlayer(level.var_2b5fa68e6a533218.var_1f67860f50883a5a)) {
    level thread battlechatter_mp::trysaylocalsound(level.var_2b5fa68e6a533218.var_1f67860f50883a5a, #"bc_flavor_player_negative");
    return;
  }

  a_players = getplayersinradius(level.var_2b5fa68e6a533218.var_3df89a9ad0d870d9[1].origin, 400);
  player = utility::array_random(a_players);

  if(isPlayer(player)) {
    level thread battlechatter_mp::trysaylocalsound(player, #"bc_flavor_player_negative");
  }
}

function private function_6c6e6127c7bb2be1() {
  level endon(#"game_ended");
  var_b80bd72ecfdb3628 = utility::getStruct("grom_r", "targetname");
  wait 4;
  var_52426913721caae6 = utility::spawn_tag_origin(var_b80bd72ecfdb3628.origin, var_b80bd72ecfdb3628.angles);
  var_52426913721caae6 dialogue::say(#"hash_cbd10aeebce10d86");
  wait 0.75;
  var_29aea06549213709 = [];
  var_b4fa171f0a0ba919 = zone_manager::function_14488b22d0abde53("zone_launchpad_control_room");
  var_29aea06549213709 = arraycombineunique(var_29aea06549213709, zone_manager::function_91bf10cdf9f58492(var_b4fa171f0a0ba919.script_zone_name));
  var_a92294849cacd30c = var_b4fa171f0a0ba919 zone_manager::function_9be530aafa9bf229();

  foreach(var_3e93a84f7823f14f in var_a92294849cacd30c) {
    var_29aea06549213709 = arraycombineunique(var_29aea06549213709, zone_manager::function_91bf10cdf9f58492(var_3e93a84f7823f14f.script_zone_name));
  }

  foreach(player in var_29aea06549213709) {
    var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(#"hash_73656e488b72167f", undefined);

    if(var_db75d3de862ce072) {
      break;
    }
  }

  if(!var_db75d3de862ce072 && var_29aea06549213709.size > 0) {
    player = utility::array_random(var_29aea06549213709);

    if(player) {
      player zm_vo::function_8c1a12974bd11f01(#"hash_73656e488b72167f", #"bc_flavor_player_positive", 2);
    }
  }

  level notify(#"hash_7ec73666dfbf33a7");
  var_52426913721caae6 dialogue::say(#"hash_18bc4d200a4b5718");
  wait 0.5;
  var_52426913721caae6 dialogue::say(#"hash_18bc50200a4b5c31");
  var_52426913721caae6 delete();
  wait 8;
  overlord::playevent(#"hash_af4cb22a955cb828", level.players);
  zm_quest::function_8934bb2a9028bdc5();
  var_6346151e8ded0c8 = getplayersinradius(var_b80bd72ecfdb3628.origin, 4750);

  foreach(player in var_6346151e8ded0c8) {
    var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(#"hash_c66fde86fc9aab4");

    if(var_db75d3de862ce072) {
      return;
    }
  }
}

function private function_ec607680b6966673() {
  level.var_2b5fa68e6a533218.var_4734fc996f874eff = spawnStruct();

  if(!isDefined(level.var_2b5fa68e6a533218.var_4734fc996f874eff.var_fe85b8b24c101f9c)) {
    level.var_2b5fa68e6a533218.var_4734fc996f874eff.var_fe85b8b24c101f9c = 0;
  }

  zm_quest::function_1b5b11caffa04d9a(#"firefly_mq", #"hash_8e15f8805ec569f2");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x359>", "<dev string:x37a>", &function_571d9b5396a629af);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x386>", "<dev string:x3b0>", &function_e30ad185bc784128);
  zm_quest::function_394bdba74beda0aa();
  zm_quest::function_1b5b11caffa04d9a(#"firefly_mq", #"hash_6862143d688fc459");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3c1>", "<dev string:x3de>", &function_cb99f9aed705316c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3f1>", "<dev string:x40e>", &function_2de93bba78d207c5);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x421>", "<dev string:x43e>", &function_76afd0676803cc02);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x451>", "<dev string:x478>", &function_3187d5a886ba28ca);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x492>", "<dev string:x4b9>", &function_fa9513c268373436);
  zm_quest::function_394bdba74beda0aa();
  devgui::function_9082edeb5db93280("<dev string:x4cc>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4e2>", "<dev string:x4ec>", &function_c5acaf4ed8618673);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x500>", "<dev string:x512>", &function_e7d371d1dea8f550);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x521>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x53b>", "<dev string:x54b>", &function_719ad2caeb0f814a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x55b>", "<dev string:x56c>", &function_e6dbd042f2f2ef3c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x57d>", "<dev string:x58e>", &function_1dc0045e9bd50592);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x59f>", "<dev string:x5b1>", &function_42728010b5a23c24);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5c3>", "<dev string:x5b1>", &function_f5d0bb32cfbbed3b);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x4cc>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5da>", "<dev string:x5e7>", &function_e887612c6448b280);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5f4>", "<dev string:x601>", &function_75a4dbd4ca1223b1);
  devgui::function_77df7fe7dd273e10();
  zm_quest::function_1b5b11caffa04d9a(#"firefly_mq", #"hash_dbc50456c0a63765");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x60e>", "<dev string:x621>", &function_744155b584927852);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x638>", "<dev string:x64d>", &function_e6ff34c9d066ea27);
  zm_quest::function_394bdba74beda0aa();
  zm_quest::function_1b5b11caffa04d9a(#"firefly_mq", #"tme_collection");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x663>", "<dev string:x679>", &function_43e9d32cd20f7f3a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x68f>", "<dev string:x6a8>", &function_b94aaebbb12a7556);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6c1>", "<dev string:x6e6>", &function_1e7dfce1bf7351c0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x700>", "<dev string:x718>", &function_af02ac73829237f8);
  zm_quest::function_394bdba74beda0aa();
}

function function_719ad2caeb0f814a() {
  level.var_9288b7dada2eea8f setscriptablepartstate("<dev string:x72e>", "<dev string:x732>");
}

function function_e6dbd042f2f2ef3c() {
  level.var_9288b7dada2eea8f setscriptablepartstate("<dev string:x72e>", "<dev string:x735>");
}

function function_1dc0045e9bd50592() {
  level.var_9288b7dada2eea8f setscriptablepartstate("<dev string:x73f>", "<dev string:x749>");
}

function function_42728010b5a23c24() {
  level.var_9288b7dada2eea8f setscriptablepartstate("<dev string:x73f>", "<dev string:x74d>");
}

function function_f5d0bb32cfbbed3b() {
  level.var_9288b7dada2eea8f setscriptablepartstate("<dev string:x73f>", "<dev string:x755>");
}

function private function_571d9b5396a629af() {
  function_b68825dab16677a(level.players[0]);
}

function private function_e30ad185bc784128() {
  if(isDefined(level.var_2b5fa68e6a533218.var_f728ac4d2490fb1c)) {
    function_5851d5b6d04b2099(level.players[0]);
    function_232bed5e748ff73d(level.players[0]);
    function_f87bc8cc60b9a111(level.players[0]);
    function_32389e6e5a3bfe0d(level.players[0]);
    function_7a65c9f84c8b398e(level.players[0]);
  }
}

function private function_cb99f9aed705316c() {
  println("<dev string:x762>");

  if(isDefined(level.var_2b5fa68e6a533218.var_c05225eadb335d26["<dev string:x781>"])) {
    level thread common_item::function_869d7676e359a627(level.var_2b5fa68e6a533218.var_c05225eadb335d26["<dev string:x781>"]);
  }

  function_68498104ae35531c(level.players[0]);
}

function private function_2de93bba78d207c5() {
  println("<dev string:x79a>");

  if(isDefined(level.var_2b5fa68e6a533218.var_c05225eadb335d26["<dev string:x7b9>"])) {
    level thread common_item::function_869d7676e359a627(level.var_2b5fa68e6a533218.var_c05225eadb335d26["<dev string:x7b9>"]);
  }

  function_c29a993db8cb8975(level.players[0]);
}

function private function_76afd0676803cc02() {
  println("<dev string:x7d2>");

  if(isDefined(level.var_2b5fa68e6a533218.var_c05225eadb335d26["<dev string:x7f1>"])) {
    level thread common_item::function_869d7676e359a627(level.var_2b5fa68e6a533218.var_c05225eadb335d26["<dev string:x7f1>"]);
  }

  function_1dbbcfc24a1187ca(level.players[0]);
}

function private function_3187d5a886ba28ca() {
  if(!level utility::flag("<dev string:x80a>")) {
    level utility::flag_set("<dev string:x80a>");

    foreach(key in level.var_2b5fa68e6a533218.var_c05225eadb335d26) {
      key thread function_a91e4c05bd8855f0();
    }

    return;
  }

  level utility::flag_clear("<dev string:x80a>");
}

function private function_a91e4c05bd8855f0() {
  self notify(#"hash_16646dc905138005");
  self endon(#"hash_16646dc905138005");
  self endon(#"death");
  level endon(#"game_ended");

  while(true) {
    if(level utility::flag("<dev string:x80a>")) {
      utility::draw_circle(self.origin, 15, (1, 0, 0), undefined, undefined, 5);
    }

    waitframe();
  }
}

function private function_fa9513c268373436() {
  self notify(#"hash_e36e92e8f0c49b43");
  self endon(#"hash_e36e92e8f0c49b43");
  var_17cf20b23559c948 = utility::getStructArray("<dev string:x817>", "<dev string:x81c>");

  foreach(var_ba39b89925cb2697 in var_17cf20b23559c948) {
    var_72c3b01360eb16fb = int(var_ba39b89925cb2697.script_label);

    switch (var_72c3b01360eb16fb) {
      case 1:
        var_e59ad9c8fd1d38b2 = "<dev string:x781>";
        break;
      case 2:
        var_e59ad9c8fd1d38b2 = "<dev string:x7b9>";
        break;
      case 3:
        var_e59ad9c8fd1d38b2 = "<dev string:x7f1>";
        break;
      default:
        assertmsg("<dev string:x57>");
        break;
    }

    item_bundle = function_553573b18e2f6b49(var_e59ad9c8fd1d38b2);
    spawnoptions = function_8e56b994cfba74dc(var_ba39b89925cb2697);
    key = common_item::function_61c2c0251e742ffd(getscriptbundle(item_bundle), 1, spawnoptions);
    key thread function_a91e4c05bd8855f0();
  }
}

function private function_c5acaf4ed8618673() {
  player = level.players[0];
  player setscriptablepartstate("<dev string:x827>", "<dev string:x837>", 0);
  player.var_92e4552d4ab5f9c4 = 1;
  level thread function_51f12524c830dd09();

  if(!utility::flag("<dev string:x842>") && !level utility::flag("<dev string:x85c>")) {
    player thread function_28037398e39c4d1c(level.var_9c518ff94c15f3cc);
  }

  player thread function_6bec0b63f79e2d71();
  player callback::remove("<dev string:x868>", &function_46b87eee795bfc65);
  player callback::add("<dev string:x868>", &function_46b87eee795bfc65);
}

function private function_744155b584927852() {
  function_63e3ed862924333b();
}

function private function_e6ff34c9d066ea27() {
  foreach(player in level.players) {
    level.var_2b5fa68e6a533218.var_77bb8e15d0471db0 thread function_a7c97c1f5482a147(player);
    level.var_2b5fa68e6a533218.var_77bb9115d0472449 thread function_834050021a3b54a2(player);
    level.var_2b5fa68e6a533218.var_77bb9015d0472216 thread function_cd839ef2d57e8d2d(player);
    level.var_2b5fa68e6a533218.var_77bb9315d04728af thread function_41350fde921f6048(player);
  }
}

function private function_43e9d32cd20f7f3a(parameters) {
  level.var_2b5fa68e6a533218 utility::ent_flag_set("<dev string:x878>");
  level.var_2b5fa68e6a533218 utility::ent_flag_set("<dev string:x883>");
  level thread function_7c5fcba23816ef10(level.players[0], 1);
  level.var_2b5fa68e6a533218 utility::ent_flag_wait("<dev string:x892>");

  for(var_fa80ffd30d85cba2 = 0; var_fa80ffd30d85cba2 < level.var_2b5fa68e6a533218.var_ae3e24dfe43ddbb2.size; var_fa80ffd30d85cba2++) {
    var_136feb007baf3d5f = var_fa80ffd30d85cba2 + 1;
    var_ae3e24dfe43ddbb2 = level.var_2b5fa68e6a533218.var_ae3e24dfe43ddbb2[var_136feb007baf3d5f];

    for(var_39e9cd9094b8a27 = 0; var_39e9cd9094b8a27 < var_ae3e24dfe43ddbb2.size; var_39e9cd9094b8a27++) {
      var_efde2a3377644e09 = var_ae3e24dfe43ddbb2[var_39e9cd9094b8a27];
      var_68fad60cc7dea6df = int(var_efde2a3377644e09.script_parameters);

      if(var_68fad60cc7dea6df == 12) {
        continue;
      }

      level thread function_9532d621d831bd5b(var_efde2a3377644e09.var_c62d300b95955020, undefined, undefined, undefined, 1);
    }
  }

  iprintlnbold("<dev string:x8a0>");
}

function private function_b94aaebbb12a7556(parameters) {
  level.var_2b5fa68e6a533218 utility::ent_flag_set("<dev string:x878>");
  level.var_2b5fa68e6a533218 utility::ent_flag_set("<dev string:x883>");
  level thread function_7c5fcba23816ef10(level.players[0], 1);
}

function private function_1e7dfce1bf7351c0(parameters) {
  level.var_2b5fa68e6a533218 notify(#"hash_75778e23c219d770");
}

function private function_af02ac73829237f8(params) {
  level.var_2b5fa68e6a533218.var_4734fc996f874eff.var_fe85b8b24c101f9c = !level.var_2b5fa68e6a533218.var_4734fc996f874eff.var_fe85b8b24c101f9c;

  iprintlnbold("<dev string:x8c8>" + level.var_2b5fa68e6a533218.var_4734fc996f874eff.var_fe85b8b24c101f9c);

  level.var_e31c12da3fb0b953 notify(#"hash_b9f533ebda152539");
  level.var_e31c12da3fb0b953 endon(#"hash_b9f533ebda152539");

  while(level.var_2b5fa68e6a533218.var_4734fc996f874eff.var_fe85b8b24c101f9c) {
    for(var_fa80ffd30d85cba2 = 0; var_fa80ffd30d85cba2 < level.var_2b5fa68e6a533218.var_ae3e24dfe43ddbb2.size; var_fa80ffd30d85cba2++) {
      var_136feb007baf3d5f = var_fa80ffd30d85cba2 + 1;
      var_ae3e24dfe43ddbb2 = level.var_2b5fa68e6a533218.var_ae3e24dfe43ddbb2[var_136feb007baf3d5f];

      for(var_39e9cd9094b8a27 = 0; var_39e9cd9094b8a27 < var_ae3e24dfe43ddbb2.size; var_39e9cd9094b8a27++) {
        var_2500d19a2fc015da = var_ae3e24dfe43ddbb2[var_39e9cd9094b8a27];

        if(var_2500d19a2fc015da.var_c62d300b95955020.linkedparent) {
          sphere(var_2500d19a2fc015da.var_c62d300b95955020.linkedparent.origin, 30, (1, 0, 0), 1, 1);
        }
      }
    }

    waitframe();
  }
}

function private function_a1bc14bae0ec080c() {
  function_b68825dab16677a(level.players[0]);
}

function private function_e7d371d1dea8f550() {
  for(i = 0; i < 12; i++) {
    var_5b206124260dfbd4 = spawnscriptable(%"sat_zm_firefly_mq_veh_tme", (0, 0, 0), (0, 0, 0));
    var_5b206124260dfbd4 setscriptablepartstate("<dev string:x8db>", "<dev string:x8e0>");
    ent = utility::spawn_model("<dev string:x8ee>", var_5b206124260dfbd4.origin, var_5b206124260dfbd4.angles);
    var_5b206124260dfbd4 utility::scriptable_setparententity(ent);
    var_5b206124260dfbd4 thread function_51e889cea6b518fe();
    wait randomfloatrange(0, 2.1);
  }
}

function private function_75a4dbd4ca1223b1(params) {
  level endon(#"game_ended");
  level function_e4ec6c7611abdf7d();
  level thread zm_exfil::function_f26901c860968ae9(1);

  if(level.var_a009ab14ee0d3223.var_3dc3592654238f63) {
    zm_round_logic::function_895fdc21ab019efe();
  }

  level utility::flag_clear("rbz_allow_exfil");
  level zm_utility::function_d65026d5f7ec85db();

  foreach(player in level.players) {
    player utility::hidehudenable();
    level thread game_utility::fadetoblackforplayer(player, 1, 0.5);
  }

  level val::set("outro_igc", "task_logic_activate", 0);
  overlord::function_f2fedd3be0be82ef();

  foreach(player in level.players) {
    if(!isalive(player) || player.sessionstate == "spectator") {
      player thread function_411dee18c9cff509();
    } else if(player.inlaststand) {
      player thread laststand::exit("last_stand_self_revive");
    }

    player setclienttriggeraudiozone("zm_sat_firefly_igc");
    player val::set("outro_igc_scene", "killstreaks", 0);
    player val::set("outro_igc_scene", "damage", 0);
    player val::set("outro_igc_scene", "freezecontrols", 1);
    player val::set("outro_igc_scene", "allow_movement", 0);
  }

  while(!function_cb3f113c9a5d56f7("mp_infil_zm_sat_firefly_igc_tr")) {
    waitframe();
  }

  level musicbank_utility::function_5aca66c390aa347d(level.players, #"end_igc");
  playcinematicforall("sat_cin_zm_fly_outro", 1);
  wait 2;
  startnoninteractivesequence();

  foreach(player in level.players) {
    utility::delaythread(1, &game_utility::fadetoblackforplayer, player, 0, 0.5);
  }

  if(isDefined(level.var_209ed49971299121)) {
    level.var_209ed49971299121.var_685ee97bdd7a6dda = 1;
    level.var_209ed49971299121 scene::play(undefined, undefined, "sat_cin_zm_fly_outro");
  }

  foreach(player in level.players) {
    if(player.hidehudenabled == 1) {
      player utility::hidehuddisable();
    }

    player val::reset_all("outro_igc_scene");
    player clearclienttriggeraudiozone();
  }

  stopcinematicforall(1, 1);
  level val::reset("outro_igc", "task_logic_activate");
  function_4d2cf7ef166227();
  level thread function_cfa603ae5c0c86a6();
  level utility::flag_set("outro_igc_completed");
  level thread zm_exfil::function_f26901c860968ae9(0);
  zm_quest::function_765655c7699f9fb7();
  level thread function_4340f0a56ae30f25();
}