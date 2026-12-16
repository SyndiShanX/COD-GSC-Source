/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1b9abc0e90f6896e.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_firefly_script_fasttravel_jumppads_create_script;

function private autoexec __init__system__() {
  system::register(#"zm_sat_firefly_script_fasttravel_jumppads_create_script", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_firefly_script_fasttravel_jumppads_create_script")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_firefly_script_fasttravel_jumppads_create_script")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_firefly_script_fasttravel_jumppads_create_script");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_firefly_script_fasttravel_jumppads_create_script");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_firefly_script_fasttravel_jumppads_create_script");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_firefly_script_fasttravel_jumppads_create_script");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_fasttravel_jumppads_create_script";
  s.name = "light_fixture";
  fe[[f]](s, us, cf, (24737, 670.76, 733.58), (297.62, 176.48, -20.52), "zm_jumppad_light_fixture");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_fasttravel_jumppads_create_script";
  s.name = "janustowers_farm_handle";
  s.script_parameters = "pad_janustowers,pad_farm";
  s.script_wait_01_max = float(8);
  s.script_wait_01_min = float(6.5);
  fe[[f]](s, us, cf, (18301.8, -2951.56, 5295.37), (0, 0, 4), "path_janustowers,path_farm", "fasttravel_jumppad_paths", "jumppad_path_handle");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_firefly_script_fasttravel_jumppads_create_script");
}