/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7fdd626f44af312d.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_locust_ee_gnomes_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_locust_ee_gnomes_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_locust_ee_gnomes_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_locust_ee_gnomes_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_locust_ee_gnomes_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_locust_ee_gnomes_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_locust_ee_gnomes_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_locust_ee_gnomes_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_gnomes_cs";
  fe[[f]](s, us, cf, (7445.22, 1365.82, 1420.7), (358.43, 25.6, 1.7), "eegn_gn_wo");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_gnomes_cs";
  fe[[f]](s, us, cf, (985.91, 1227.42, 318.05), (357.87, 215.16, -2.21), "eegn_gn_wo");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_gnomes_cs";
  fe[[f]](s, us, cf, (-2420.96, 7045.59, 799.91), (0, 5.92, 0), "eegn_gn_wo");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_gnomes_cs";
  fe[[f]](s, us, cf, (3020.5, 3827, 148), (0, 326.83, 0), "eegn_gn_as");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_gnomes_cs";
  fe[[f]](s, us, cf, (3015.5, 3789, 139.5), (0, 9.19, 0), "eegn_gn_as");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_gnomes_cs";
  fe[[f]](s, us, cf, (3005.5, 3799, 146), (0, 338.16, 0), "eegn_gn_as");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_gnomes_cs";
  fe[[f]](s, us, cf, (3041.5, 3829, 139.5), (0, 306.6, 0), "eegn_gn_as");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_gnomes_cs";
  fe[[f]](s, us, cf, (4959.72, 7429.48, 348.9), (0, 280, 0), "eegn_gn_wo");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_gnomes_cs";
  fe[[f]](s, us, cf, (3024.25, 3808.75, 140), (0, 336.18, 0), "eegn_gn_in");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_locust_ee_gnomes_cs");
}