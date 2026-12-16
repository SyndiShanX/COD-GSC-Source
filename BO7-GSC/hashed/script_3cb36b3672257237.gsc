/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3cb36b3672257237.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_locust_ee_viking_helmets_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_locust_ee_viking_helmets_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_locust_ee_viking_helmets_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_locust_ee_viking_helmets_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_locust_ee_viking_helmets_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_locust_ee_viking_helmets_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_locust_ee_viking_helmets_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_locust_ee_viking_helmets_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_viking_helmets_cs";
  fe[[f]](s, us, cf, (5165.99, 4042.15, 181.79), (0, 313.62, 0), "vi_he_lo", undefined, "3");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_viking_helmets_cs";
  fe[[f]](s, us, cf, (5011.14, 4043.77, 181.78), (0, 245.76, 0), "vi_he_lo", undefined, "2");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_viking_helmets_cs";
  fe[[f]](s, us, cf, (4718.2, 3806.32, 181.8), (0, 40.43, 0), "vi_he_lo", undefined, "1");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_viking_helmets_cs";
  fe[[f]](s, us, cf, (5470.52, 3807.28, 181.85), (0, 125, 0), "vi_he_lo", undefined, "4");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_locust_ee_viking_helmets_cs");
}