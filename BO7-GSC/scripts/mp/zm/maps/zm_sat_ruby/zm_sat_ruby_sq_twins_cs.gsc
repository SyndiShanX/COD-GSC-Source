/**********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_sq_twins_cs.gsc
**********************************************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_ruby_sq_twins_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_ruby_sq_twins_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_ruby_sq_twins_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_ruby_sq_twins_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_ruby_sq_twins_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_ruby_sq_twins_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_ruby_sq_twins_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_ruby_sq_twins_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_twins_cs";
  fe[[f]](s, us, cf, (232, -826, 252.1), (0, 335.5, 0), "ruby_sq_tw_scenes", undefined, undefined, undefined, undefined, undefined, undefined, 48, undefined, undefined);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_twins_cs";
  fe[[f]](s, us, cf, (1021, 1703, 284), (0, 182.6, 0), "ruby_sq_tw_scenes", undefined, undefined, undefined, undefined, undefined, undefined, 48, undefined, undefined);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_twins_cs";
  fe[[f]](s, us, cf, (-3198, 201, 7), (0, 325.9, 0), "ruby_sq_tw_scenes", undefined, undefined, undefined, undefined, undefined, undefined, 48, undefined, undefined);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_twins_cs";
  fe[[f]](s, us, cf, (4338, 749, -48), (0, 50.5, 0), "ruby_sq_tw_scenes", undefined, undefined, undefined, undefined, undefined, undefined, 48, undefined, undefined);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_twins_cs";
  fe[[f]](s, us, cf, (272, -1530, 200), (0, 48.1, 0), "ruby_sq_tw_scenes", undefined, undefined, undefined, undefined, undefined, undefined, 48, undefined, undefined);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_twins_cs";
  fe[[f]](s, us, cf, (1115, -3334, 344), (0, 3.7, 0), "ruby_sq_tw_scenes", undefined, undefined, undefined, undefined, undefined, undefined, 48, undefined, undefined);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_twins_cs";
  fe[[f]](s, us, cf, (4183, -2439, 0), (0, 3.7, 0), "ruby_sq_tw_scenes", undefined, undefined, undefined, undefined, undefined, undefined, 48, undefined, undefined);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_twins_cs";
  fe[[f]](s, us, cf, (3704, -1724, 16), (0, 219.6, 0), "ruby_sq_tw_scenes", undefined, undefined, undefined, undefined, undefined, undefined, 48, undefined, undefined);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_sq_twins_cs";
  fe[[f]](s, us, cf, (1398, 1876, 252), (0, 127.9, 0), "ruby_sq_tw_scenes", undefined, undefined, undefined, undefined, undefined, undefined, 48, undefined, undefined);
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_ruby_sq_twins_cs");
}