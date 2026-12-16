/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_56bc49d24c445545.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_scarab_ee_piano_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_scarab_ee_piano_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_scarab_ee_piano_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_scarab_ee_piano_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_scarab_ee_piano_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_scarab_ee_piano_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_scarab_ee_piano_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_scarab_ee_piano_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_ee_piano_cs";
  fe[[f]](s, us, cf, (240.95, -3988.74, 1769.63), (352.8, 232.99, 0.13), "ee_piano_rewards");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_ee_piano_cs";
  fe[[f]](s, us, cf, (245, -4030, 1773), (5.24, 99.91, 5.29), "piano_sbl_pos", undefined, "sat_zm_sat_scriptable_mantis_piano");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_ee_piano_cs";
  fe[[f]](s, us, cf, (242.81, -4016.02, 1804.39), (0.26, 101.9, 1.85), "ee_piano_pos");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_scarab_ee_piano_cs");
}