/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_40d18fedac31cf1b.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_locust_rh_create_script;

function private autoexec __init__system__() {
  system::register(#"zm_sat_locust_rh_create_script", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_locust_rh_create_script")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_locust_rh_create_script")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_locust_rh_create_script");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_locust_rh_create_script");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_locust_rh_create_script");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_locust_rh_create_script");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_rh_create_script";
  fe[[f]](s, us, cf, (2905, 4087, 103.85), (0, 282.4, 0), "tb_wat_final");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_rh_create_script";
  fe[[f]](s, us, cf, (2684, 4302, 40.85), (0, 291.8, 0), "tb_wat");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_rh_create_script";
  fe[[f]](s, us, cf, (2802, 4230, 256), (0, 291.8, 0), "tb_wat_mid");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_rh_create_script";
  fe[[f]](s, us, cf, (6250, 7256, 276), (0, 278.9, 0), "fk_sp");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_rh_create_script";
  fe[[f]](s, us, cf, (6651, 6905, 276), (0, 191.3, 0), "fk_sp");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_rh_create_script";
  fe[[f]](s, us, cf, (5991, 7490, 276), (0, 278.9, 0), "fk_sp");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_rh_create_script";
  fe[[f]](s, us, cf, (5648, 7445, 270), (0, 266.9, 0), "fk_sp");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_rh_create_script";
  fe[[f]](s, us, cf, (5981, 6432, 273), (0, 151.6, 0), "fk_sp");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_rh_create_script";
  fe[[f]](s, us, cf, (6401, 1407, 376), (7.12, 281.17, -2.26), "kk_sp");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_rh_create_script";
  fe[[f]](s, us, cf, (2693, 4300, 57), (0, 0, 0));
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_locust_rh_create_script");
}