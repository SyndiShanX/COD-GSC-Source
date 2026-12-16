/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_808ec73645faad2.gsc
*********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_firefly_script_dev_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_firefly_script_dev_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_firefly_script_dev_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_firefly_script_dev_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_firefly_script_dev_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_firefly_script_dev_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_firefly_script_dev_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_dev_cs";
  s.groupid = "Pluto";
  fe[[f]](s, us, cf, (3868.05, -859.41, -285), (0, 359.64, 0), "dev_upgrade_pluto", undefined, "4");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_dev_cs";
  s.groupid = "Pluto";
  fe[[f]](s, us, cf, (3681.43, -860.51, -285), (0, 359.64, 0), "dev_upgrade_pluto", undefined, "1");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_dev_cs";
  s.groupid = "Pluto";
  fe[[f]](s, us, cf, (3745.38, -860.19, -285), (0, 359.64, 0), "dev_upgrade_pluto", undefined, "2");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_dev_cs";
  s.groupid = "Pluto";
  fe[[f]](s, us, cf, (3803.51, -859.08, -285), (0, 359.64, 0), "dev_upgrade_pluto", undefined, "3");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_dev_cs";
  s.groupid = "Pluto";
  fe[[f]](s, us, cf, (3745.09, -866.04, -241), (0, 264.68, 0), "upgrade_pluto_title");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_dev_cs";
  fe[[f]](s, us, cf, (13947.5, -4479.5, 575.75), (359.8, 43.66, 0.88), "s_farm_quick_revive", undefined, "specialty_quickrevive");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_firefly_script_dev_cs");
}