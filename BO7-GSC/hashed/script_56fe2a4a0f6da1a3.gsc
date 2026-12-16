/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_56fe2a4a0f6da1a3.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_locust_script_game_over_scene_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_locust_script_game_over_scene_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_locust_script_game_over_scene_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_locust_script_game_over_scene_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_locust_script_game_over_scene_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_locust_script_game_over_scene_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_locust_script_game_over_scene_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_locust_script_game_over_scene_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_04,zmb_duo_05,zmb_solo_01,shade_01,zmb_duo_03";
  fe[[f]](s, us, cf, (3640, -504, 202.36), (0, 1, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_02,zmb_solo_01,zmb_duo_03";
  fe[[f]](s, us, cf, (3808, 212, 156.49), (0, 96, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_solo_01,zmb_solo_02,zmb_duo_03";
  fe[[f]](s, us, cf, (3584, 1496, 220.89), (0, 141, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_03";
  fe[[f]](s, us, cf, (1468, 1708, 160), (0, 61, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "necropincer,zmb_duo_03";
  fe[[f]](s, us, cf, (2352, 968, 219.11), (0, 1, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_03";
  fe[[f]](s, us, cf, (660, 1860, 160), (0, 31, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_03";
  fe[[f]](s, us, cf, (936, 3448, -152), (0, 211, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_05,zmb_duo_03";
  fe[[f]](s, us, cf, (-328, 4012, 160), (0, 261, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_03,zmb_duo_05,zmb_solo_01,zmb_solo_02,zmb_solo_03,shade_01,callisto_01,necropincer";
  fe[[f]](s, us, cf, (1900, 7700, 506.3), (0, 26, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_05,zmb_duo_03";
  fe[[f]](s, us, cf, (-988, 4588, 160), (0, 31, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  fe[[f]](s, us, cf, (9160, 25928, 4889), (0, 188.28, 0), "sat_cin_zm_vig_plr_dth_virgil_01", undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_03";
  fe[[f]](s, us, cf, (-420, 6528, 304), (0, 186, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_03";
  fe[[f]](s, us, cf, (-1360, 4996, 160), (0, 216, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_03";
  fe[[f]](s, us, cf, (-1140, 5940, 352), (0, 241, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_solo_01,zmb_solo_02,shade_01,necropincer,zmb_duo_03";
  fe[[f]](s, us, cf, (-764, 7076, 258.35), (0, 26, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_03";
  fe[[f]](s, us, cf, (3764, 7984, 257.88), (0, 176, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_03";
  fe[[f]](s, us, cf, (1156, 5614, 256), (0, 91, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_03";
  fe[[f]](s, us, cf, (4308, 6076, 222.15), (0, 51, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_05,zmb_duo_03";
  fe[[f]](s, us, cf, (5136, 6080, 223.92), (0, 116, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_03";
  fe[[f]](s, us, cf, (5720, 6728, 218.05), (0, 221, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_solo_01,zmb_duo_03";
  fe[[f]](s, us, cf, (4774, 5674, 223.97), (0, 91, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_02,shade_01,necropincer,zmb_duo_03";
  fe[[f]](s, us, cf, (4584, 4488, 92.2), (0, 181, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "shade_01,zmb_duo_03";
  fe[[f]](s, us, cf, (5080, 3920, 149.45), (0, 181, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_05,shade_01,zmb_duo_03";
  fe[[f]](s, us, cf, (4586, 2746, 176), (0, 83, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_05,zmb_duo_03";
  fe[[f]](s, us, cf, (4102, 3578, 114.14), (0, 156, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_04,shade_01,zmb_duo_03,necropincer";
  fe[[f]](s, us, cf, (3376, 1928, 222.32), (0, 91, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_05,shade_01,zmb_duo_03";
  fe[[f]](s, us, cf, (2812, 3052, 160), (0, 101, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_03";
  fe[[f]](s, us, cf, (2702, 3738, 66.64), (0, 275, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "necropincer,zmb_duo_03";
  fe[[f]](s, us, cf, (5920, 1484, 105.97), (0, 246, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_04,zmb_duo_05,zmb_duo_03";
  fe[[f]](s, us, cf, (6972, 2612, 96.04), (0, 281, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_05,shade_01,necropincer,zmb_duo_03";
  fe[[f]](s, us, cf, (6448, 1224, 191.5), (0, 11, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_05,necropincer,zmb_duo_03";
  fe[[f]](s, us, cf, (1022, 6284, 64), (0, 271, 0), undefined, undefined, "zombie_game_over_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_script_game_over_scene_cs";
  s.script_string = "zmb_duo_03";
  fe[[f]](s, us, cf, (-428, 5952, 304), (0, 201, 0), undefined, undefined, "zombie_game_over_scene");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_locust_script_game_over_scene_cs");
}