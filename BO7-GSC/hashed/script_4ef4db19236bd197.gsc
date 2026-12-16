/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4ef4db19236bd197.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace mp_sat_avalon_q4_ob_activity_pisces_aqua_duct_cs;

function private autoexec __init__system__() {
  system::register(#"mp_sat_avalon_q4_ob_activity_pisces_aqua_duct_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("mp_sat_avalon_q4_ob_activity_pisces_aqua_duct_cs")) {
    return;
  }

  if(!create_script_utility::filter("mp_sat_avalon_q4_ob_activity_pisces_aqua_duct_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("mp_sat_avalon_q4_ob_activity_pisces_aqua_duct_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "mp_sat_avalon_q4_ob_activity_pisces_aqua_duct_cs");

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

  s create_script_utility::cs_setup_arrays(us, "mp_sat_avalon_q4_ob_activity_pisces_aqua_duct_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "mp_sat_avalon_q4_ob_activity_pisces_aqua_duct_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q4_ob_activity_pisces_aqua_duct_cs";
  s.name = "turret";
  fe[[f]](s, us, cf, (36285.2, -2555, 313.5), (4.69, 85.44, -0.97), "s_pisces_turret");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q4_ob_activity_pisces_aqua_duct_cs";
  s.name = "turret";
  fe[[f]](s, us, cf, (51836.1, -2423.15, 866.51), (345.49, 73.75, 2.01), "s_pisces_turret");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q4_ob_activity_pisces_aqua_duct_cs";
  s.name = "cache";
  fe[[f]](s, us, cf, (39586.5, -3044, 479.34), (348.33, 355.08, 6.67), "pisces_aquaduct_weapon_cache", undefined, "ob_sat_item_select_weapon_sm_long_green");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q4_ob_activity_pisces_aqua_duct_cs";
  s.name = "mine";
  fe[[f]](s, us, cf, (48581.2, -2605, 512.89), (353.46, 270.23, -1.73), "s_pisces_mines");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q4_ob_activity_pisces_aqua_duct_cs";
  s.name = "mine";
  fe[[f]](s, us, cf, (48463.2, -2519, 505.16), (350.99, 270.43, -2.48), "s_pisces_mines");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q4_ob_activity_pisces_aqua_duct_cs";
  s.name = "mine";
  fe[[f]](s, us, cf, (48347.2, -2577, 520.48), (352.04, 270.58, -4.05), "s_pisces_mines");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q4_ob_activity_pisces_aqua_duct_cs";
  s.name = "mine";
  fe[[f]](s, us, cf, (48851.2, -2506, 502.53), (354.73, 270.19, 1.8), "s_pisces_mines");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q4_ob_activity_pisces_aqua_duct_cs";
  s.name = "mine";
  fe[[f]](s, us, cf, (47960.2, -2521, 550.78), (351.02, 270.58, -5.83), "s_pisces_mines");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q4_ob_activity_pisces_aqua_duct_cs";
  s.name = "cache";
  fe[[f]](s, us, cf, (40617, -3192, 1231.5), (0, 270.2, 0), "pisces_aquaduct_weapon_cache", undefined, "ob_sat_item_select_weapon_sm_long_green");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q4_ob_activity_pisces_aqua_duct_cs";
  s.name = "cache";
  fe[[f]](s, us, cf, (45153, -3193, 1231.5), (0, 269.2, 0), "pisces_aquaduct_weapon_cache", undefined, "ob_sat_item_select_weapon_sm_long_green");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q4_ob_activity_pisces_aqua_duct_cs";
  s.name = "cache";
  fe[[f]](s, us, cf, (48810, -3040, 511.19), (358.7, 181.46, -4.73), "pisces_aquaduct_weapon_cache", undefined, "ob_sat_item_select_weapon_sm_long_green");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("mp_sat_avalon_q4_ob_activity_pisces_aqua_duct_cs");
}