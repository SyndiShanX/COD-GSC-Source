/**********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_ee_simon_cs.gsc
**********************************************************************/

#using scripts\common\create_script_utility;
#using scripts\common\utility;

#namespace zm_sat_ruby_ee_simon_cs;

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_ruby_ee_simon_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_ruby_ee_simon_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_ruby_ee_simon_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_ruby_ee_simon_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_ruby_ee_simon_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_ruby_ee_simon_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_ee_simon_cs";
  fe[[f]](s, us, cf, (1463, -3333, 241), (0, 117.16, 0), "ruby_ee_simon", undefined, "2");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_ee_simon_cs";
  fe[[f]](s, us, cf, (1472, -3327, 241), (0, 117.16, 0), "ruby_ee_simon", undefined, "1");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_ee_simon_cs";
  fe[[f]](s, us, cf, (1453, -3339, 241), (0, 117.16, 0), "ruby_ee_simon", undefined, "3");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_ee_simon_cs";
  fe[[f]](s, us, cf, (1432, -3349, 241), (0, 117.16, 0), "ruby_ee_simon", undefined, "5");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_ee_simon_cs";
  fe[[f]](s, us, cf, (1442, -3343, 241), (0, 117.16, 0), "ruby_ee_simon", undefined, "4");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_ee_simon_cs";
  fe[[f]](s, us, cf, (1453, -3339, 241), (0, 118.16, 0), "ruby_ee_simon_reward");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_ruby_ee_simon_cs");
}