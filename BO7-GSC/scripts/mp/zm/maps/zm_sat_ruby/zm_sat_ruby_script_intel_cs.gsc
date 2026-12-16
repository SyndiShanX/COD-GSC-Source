/**************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_script_intel_cs.gsc
**************************************************************************/

#using scripts\common\create_script_utility;
#using scripts\common\utility;

#namespace zm_sat_ruby_script_intel_cs;

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_ruby_script_intel_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_ruby_script_intel_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_ruby_script_intel_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_ruby_script_intel_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_ruby_script_intel_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_ruby_script_intel_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_intel_cs";
  fe[[f]](s, us, cf, (1921.5, -2650, 93.5), (0, 70.83, 0), "ruby_document2_stack");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_intel_cs";
  s.script_string = "zmintel_sat_ruby_audiolog_1";
  fe[[f]](s, us, cf, (257.75, 1617, 321), (0, 0, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_intel_cs";
  s.script_string = "zmintel_sat_ruby_audiolog_2";
  fe[[f]](s, us, cf, (4994.75, -705, 58.75), (0, 244.63, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_intel_cs";
  s.script_string = "zmintel_sat_ruby_audiolog_4";
  fe[[f]](s, us, cf, (3758.25, -2580.5, 16.5), (0, 0, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_intel_cs";
  s.script_string = "zmintel_sat_ruby_audiolog_3";
  fe[[f]](s, us, cf, (1483, -3244.5, 386.5), (0, 118.31, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_intel_cs";
  fe[[f]](s, us, cf, (912.75, 873.5, 443.75), (0, 70.83, 0), "pluto_spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_intel_cs";
  fe[[f]](s, us, cf, (912.75, 873.5, 236.5), (0, 70.83, 0), "ruby_document1_land");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_intel_cs";
  s.script_string = "zmintel_sat_ruby_document_3";
  fe[[f]](s, us, cf, (3963.5, 944.5, -85), (45.74, 47.37, -12.25), undefined, undefined, "zombie_intel");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_ruby_script_intel_cs");
}