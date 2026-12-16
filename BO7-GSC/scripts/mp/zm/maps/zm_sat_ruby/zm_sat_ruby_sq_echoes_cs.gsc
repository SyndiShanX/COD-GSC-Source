/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_sq_echoes_cs.gsc
***********************************************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_ruby_sq_echoes_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_ruby_sq_echoes_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_ruby_sq_echoes_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_ruby_sq_echoes_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_ruby_sq_echoes_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_ruby_sq_echoes_cs");

  if(!create_script_utility::cs_is_starttime()) {
    create_script_utility::endcreatescript(s);
  }
}

function private cs_return_and_wait_for_flag(us, s, cf) {
  level endon(#"game_ended");
  create_script_utility::wait_for_cs_flag(cf);

  if(!isDefined(us)) {
    us = "pfx";
  }

  s create_script_utility::cs_setup_arrays(us, "zm_sat_ruby_sq_echoes_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_ruby_sq_echoes_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "toy";
  fe[[f]](s, us, cf, (2681.61, 731.54, 20.4), (348.69, 2.31, -98.76), "sq_echoes_toy");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.height = 128;
  s.name = "trigger_D";
  fe[[f]](s, us, cf, (2175, 308, -714), (0, 0, 0), "sq_echoes_trigger_objects_d", undefined, undefined, undefined, undefined, undefined, undefined, 128);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "enter";
  fe[[f]](s, us, cf, (2956, 359, -714), (0, 270, 0), "sq_echoes_cave");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.script_scenescriptbundle = "sat_zm_ruby_hallucination_enter_cave";
  fe[[f]](s, us, cf, (2678.5, 725.5, 25), (0, 0, 0), "ruby_echoes_enter_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "drawing_interact";
  fe[[f]](s, us, cf, (2944.85, 84.74, -673), (343.42, 267.08, 0), "sq_echoes_cave_interact");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "shade_spawn";
  fe[[f]](s, us, cf, (2651, 711, -709), (0, 270, 0), "echoes_shade_spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "exit";
  fe[[f]](s, us, cf, (2707, 852, -22.2), (0, 47.01, 0), "sq_echoes_cave_exit");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "shade_spawn";
  fe[[f]](s, us, cf, (2385, 686, -713), (0, 90, 0), "echoes_shade_spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "shade_spawn";
  fe[[f]](s, us, cf, (2509, 729, -709), (0, 270, 0), "echoes_shade_spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "shade_spawn";
  fe[[f]](s, us, cf, (2575, 683, -709), (0, 90, 0), "echoes_shade_spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "shade_spawn";
  fe[[f]](s, us, cf, (2614, -113, -714), (0, 80.9, 0), "echoes_shade_spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "shade_spawn";
  fe[[f]](s, us, cf, (2247, -69, -713), (0, 63.6, 0), "echoes_shade_spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "shade_spawn";
  fe[[f]](s, us, cf, (2368, -91, -709), (0, 157.8, 0), "echoes_shade_spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "shade_spawn";
  fe[[f]](s, us, cf, (2587.64, -59.89, -711), (0, 243.7, 0), "echoes_shade_spawn", undefined, "15");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "shade_spawn";
  fe[[f]](s, us, cf, (2163, 165, -715), (0, 180, 0), "echoes_shade_spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "shade_spawn";
  fe[[f]](s, us, cf, (2163, 409, -715), (0, 360, 0), "echoes_shade_spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "shade_spawn";
  fe[[f]](s, us, cf, (2197, 307, -709), (0, 180, 0), "echoes_shade_spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "shade_spawn";
  fe[[f]](s, us, cf, (2144, 243, -714.82), (0, 360, 0), "echoes_shade_spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "shade_spawn";
  fe[[f]](s, us, cf, (2967, 209, -709), (0, 180, 0), "echoes_shade_spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "shade_spawn";
  fe[[f]](s, us, cf, (2967, 425, -709), (0, 360, 0), "echoes_shade_spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "shade_spawn";
  fe[[f]](s, us, cf, (3001, 351, -709), (0, 180, 0), "echoes_shade_spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "shade_spawn";
  fe[[f]](s, us, cf, (2929, 285, -709), (0, 360, 0), "echoes_shade_spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "toor_bala";
  fe[[f]](s, us, cf, (2943.75, 55.75, -650), (40, 90.39, 0.25), "sq_echoes_cave_monster");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.height = 128;
  s.name = "trigger_A";
  fe[[f]](s, us, cf, (2898, -21, -714), (0, 90, 0), "sq_echoes_trigger_objects_a", undefined, undefined, undefined, undefined, undefined, undefined, 256);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.height = 128;
  s.name = "trigger_B";
  fe[[f]](s, us, cf, (2226, 650, -714), (0, 90, 0), "sq_echoes_trigger_objects_b", undefined, undefined, undefined, undefined, undefined, undefined, 256);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "toyMove";
  fe[[f]](s, us, cf, (2624, 714, 30), (355.54, 237.32, -0.58), "sq_echoes_toy_move", "cspf_0_auto5759475990260425712");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "skull";
  fe[[f]](s, us, cf, (2944.5, 62, -643), (45, 90, 0), "sq_echoes_cave_skull");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.height = 128;
  s.name = "trigger_C";
  fe[[f]](s, us, cf, (2944, 346, -714), (0, 0, 0), "sq_echoes_trigger_objects_c", undefined, undefined, undefined, undefined, undefined, undefined, 128);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "toor_bala_scene";
  fe[[f]](s, us, cf, (2160, 323, -651), (22, 292.64, 0), "sq_echoes_cave_monster_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.height = 128;
  s.name = "trigger_vision_A1";
  fe[[f]](s, us, cf, (2402.71, 718.06, -714), (0, 90, 0), "sq_echoes_trigger_vision", "vision_target_a1", "a1", undefined, undefined, undefined, undefined, 150);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.height = 128;
  s.name = "trigger_vision_B2";
  fe[[f]](s, us, cf, (2949.43, 25.07, -714), (0, 245, 0), "sq_echoes_trigger_vision", "vision_target_b2", "b2", undefined, undefined, undefined, undefined, 128);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "vision_target";
  fe[[f]](s, us, cf, (2489.19, 792.26, -680.52), (0, 241, 0), "vision_target_a1");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "vision_target";
  fe[[f]](s, us, cf, (2820.73, -48.34, -635.52), (0, 45, 0), "vision_target_b2", undefined, "30");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.height = 128;
  s.name = "trigger_vision_A2";
  fe[[f]](s, us, cf, (2478, 719, -714), (0, 90, 0), "sq_echoes_trigger_vision", "vision_target_a2", "a2", undefined, undefined, undefined, undefined, 128);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "vision_target";
  fe[[f]](s, us, cf, (2504.85, 788.87, -643.66), (0, 221.85, 0), "vision_target_a1", undefined, "20");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "vision_target";
  s.script_label = "move";
  fe[[f]](s, us, cf, (2940.54, -35.21, -711.12), (0, 45, 0), "vision_target_b2");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "vision_target";
  fe[[f]](s, us, cf, (2879, -46, -713), (0, 45, 0), "vision_target_b2");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "vision_target";
  fe[[f]](s, us, cf, (2833.47, 33.14, -710.99), (0, 45, 0), "vision_target_b2", undefined, "15");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "vision_target";
  s.script_label = "move";
  fe[[f]](s, us, cf, (2495, 753, -710.43), (0, 0, 0), "vision_target_a2", undefined, "16");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "vision_target";
  fe[[f]](s, us, cf, (2458, 761, -708), (0, 0, 0), "vision_target_a2", undefined, "8");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.height = 128;
  s.name = "trigger_vision_B3";
  fe[[f]](s, us, cf, (2945, 119, -714), (0, 245, 0), "sq_echoes_trigger_vision", "vision_target_b3", "b3", undefined, undefined, undefined, undefined, 128);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.height = 128;
  s.name = "trigger_vision_A2_alt";
  fe[[f]](s, us, cf, (2171, 260, -722), (0, 90, 0), "sq_echoes_trigger_vision", "vision_target_a2_alt", "a2", undefined, undefined, undefined, undefined, 96);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "vision_target";
  fe[[f]](s, us, cf, (2944.37, 53.24, -648), (0, 92.23, 0), "vision_target_b3", undefined, "25");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.height = 128;
  s.name = "trigger_vision_A3";
  fe[[f]](s, us, cf, (2830, 664, -714), (0, 90, 0), "sq_echoes_trigger_vision", "vision_target_a3", "a3", undefined, undefined, undefined, undefined, 96);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "vision_target";
  s.script_label = "move";
  fe[[f]](s, us, cf, (2161.42, 310.58, -713.52), (0, 0, 0), "vision_target_a2_alt", undefined, "16");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  s.name = "vision_target";
  fe[[f]](s, us, cf, (3003, 559, -683), (0, 0, 0), "vision_target_a3", undefined, "20");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_echoes_cs";
  fe[[f]](s, us, cf, (2546, 599, 47), (0, 0, 0), "cspf_0_auto5759475990260425712");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_ruby_sq_echoes_cs");
}