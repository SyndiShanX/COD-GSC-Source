/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_67b03b4d18c3c619.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_mantis_script_survival_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_mantis_script_survival_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_mantis_script_survival_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_mantis_script_survival_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_mantis_script_survival_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_mantis_script_survival_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_mantis_script_survival_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_mantis_script_survival_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_script_survival_cs";
  fe[[f]](s, us, cf, (55379, -31502, -119), (0, 65, 0), "cspf_0_auto13162117426066871742");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_script_survival_cs";
  fe[[f]](s, us, cf, (55337, -31483, -119), (0, 65, 0), "cspf_0_auto13162117426066871742");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_script_survival_cs";
  fe[[f]](s, us, cf, (55413, -31518, -119), (0, 65, 0), "cspf_0_auto13162117426066871742");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_script_survival_cs";
  fe[[f]](s, us, cf, (55460, -31540, -119), (0, 65, 0), "cspf_0_auto13162117426066871742");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_script_survival_cs";
  fe[[f]](s, us, cf, (55210.7, -31644.2, -97.5), (0, 3.79, 0), "survival_round_accelerant_future");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_script_survival_cs";
  fe[[f]](s, us, cf, (55288, -31488, -89), (0, 0, 0), "survival_spawn_set_future", "cspf_0_auto13162117426066871742", "survival_spawn_set_future");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_mantis_script_survival_cs");
}