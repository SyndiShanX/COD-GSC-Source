/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_706f729308a4e563.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_firefly_bear_attack_quest_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_firefly_bear_attack_quest_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_firefly_bear_attack_quest_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_firefly_bear_attack_quest_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_firefly_bear_attack_quest_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_firefly_bear_attack_quest_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_firefly_bear_attack_quest_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_firefly_bear_attack_quest_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_bear_attack_quest_cs";
  fe[[f]](s, us, cf, (-1313.91, -5510.44, 724.01), (355.25, 57.89, -2.83), "cspf_0_auto6331187674119366434");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_bear_attack_quest_cs";
  fe[[f]](s, us, cf, (-1084.33, 421.97, 112.77), (10.33, 168.36, 0.44), undefined, "cspf_0_auto13251383654275557984", "ba_ee_1st_fp_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_bear_attack_quest_cs";
  fe[[f]](s, us, cf, (-2675.8, 1106.51, -143.2), (357.01, 142.03, 3.12), "cspf_0_auto14693276468085083938", "cspf_0_auto4044977251881518895");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_bear_attack_quest_cs";
  fe[[f]](s, us, cf, (-3408.47, 1547.25, -155.45), (357.51, 92.28, 1.52), "cspf_0_auto4044977251881518895", "cspf_0_auto10883523974986492722");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_bear_attack_quest_cs";
  fe[[f]](s, us, cf, (-3664.52, 2687.76, -155.81), (356.54, 101.09, 0.37), "cspf_0_auto10883523974986492722", "cspf_0_auto9198907305098778795");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_bear_attack_quest_cs";
  fe[[f]](s, us, cf, (-3858.09, 3238.35, -147.58), (1.21, 116.6, -2.21), "cspf_0_auto9198907305098778795");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_bear_attack_quest_cs";
  fe[[f]](s, us, cf, (-1472.8, 8756.02, 319.31), (0, 0, 90), "sq_bear_attack_center_cave");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_bear_attack_quest_cs";
  fe[[f]](s, us, cf, (-2058.72, 680.6, -117.72), (9.59, 159.46, -0.59), "cspf_0_auto13251383654275557984", "cspf_0_auto14693276468085083938");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_bear_attack_quest_cs";
  fe[[f]](s, us, cf, (-1522.27, 9539.2, 310.68), (0, 264.27, 0), "sq_bear_attack_bear_cave_spawn_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_bear_attack_quest_cs";
  fe[[f]](s, us, cf, (-1540.7, 8029.23, 309.07), (0, 90.58, 0), "sq_bear_attack_player_cave_spawn_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_bear_attack_quest_cs";
  fe[[f]](s, us, cf, (-1410.31, 8674.19, 315.57), (355.7, 57.18, 0), "sq_bear_attack_chest");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_bear_attack_quest_cs";
  fe[[f]](s, us, cf, (-4152.87, 3012.71, -107.22), (0, 24.08, 0), undefined, undefined, "ba_ee_return_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_bear_attack_quest_cs";
  fe[[f]](s, us, cf, (-1412.5, 8675.91, 317), (0, 235, -32.08), undefined, undefined, "ba_ee_necklace_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_bear_attack_quest_cs";
  fe[[f]](s, us, cf, (1083.92, -2748.51, -53.78), (355.35, 236.08, -0.69), undefined, "cspf_0_auto4929001926231759672", "ba_ee_1st_fp_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_bear_attack_quest_cs";
  fe[[f]](s, us, cf, (-1403.39, 8687.38, 323.3), (0, 135, 0), undefined, undefined, "ba_ee_common_reward_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_bear_attack_quest_cs";
  fe[[f]](s, us, cf, (530.63, -3777.34, 95.04), (349.87, 213.48, 1.68), "cspf_0_auto4929001926231759672", "cspf_0_auto6217257560524589818");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_bear_attack_quest_cs";
  fe[[f]](s, us, cf, (-608.93, -4458.11, 309.43), (349.83, 212.68, 3.4), "cspf_0_auto6217257560524589818", "cspf_0_auto16970319403647750926");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_bear_attack_quest_cs";
  fe[[f]](s, us, cf, (-1880.74, -5123.93, 634.81), (355.71, 255.87, -6.27), "cspf_0_auto16970319403647750926", "cspf_0_auto2513605891726887883");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_bear_attack_quest_cs";
  fe[[f]](s, us, cf, (-1968.07, -5805.81, 752.89), (357.44, 0.78, -10.03), "cspf_0_auto2513605891726887883", "cspf_0_auto6331187674119366434");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_bear_attack_quest_cs";
  fe[[f]](s, us, cf, (-10606.3, -2597.91, 1303.58), (2.77, 86.74, -7.04), undefined, "cspf_0_auto1741928954482172226", "ba_ee_1st_fp_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_bear_attack_quest_cs";
  fe[[f]](s, us, cf, (-10720.3, -1854.3, 1197.46), (7.59, 106.94, -4.64), "cspf_0_auto1741928954482172226", "cspf_0_auto12077899422883944933");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_bear_attack_quest_cs";
  fe[[f]](s, us, cf, (-10892.5, -1089.36, 1086.99), (12.18, 141.47, 1.53), "cspf_0_auto12077899422883944933", "cspf_0_auto1281300119154301664");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_bear_attack_quest_cs";
  s.name = "script_struct";
  fe[[f]](s, us, cf, (-11524.4, -828.86, 977.81), (356.64, 237.03, 10.92), "cspf_0_auto1281300119154301664", "cspf_0_auto3904060850292085356");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_bear_attack_quest_cs";
  fe[[f]](s, us, cf, (-11810.4, -1361.74, 1025.62), (355.43, 237.59, 7.15), "cspf_0_auto3904060850292085356");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_firefly_bear_attack_quest_cs");
}