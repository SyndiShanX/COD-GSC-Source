/**********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_ee_bongo_cs.gsc
**********************************************************************/

#using scripts\common\create_script_utility;
#using scripts\common\utility;

#namespace zm_sat_ruby_ee_bongo_cs;

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_ruby_ee_bongo_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_ruby_ee_bongo_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_ruby_ee_bongo_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_ruby_ee_bongo_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_ruby_ee_bongo_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_ruby_ee_bongo_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_ee_bongo_cs";
  s.name = "spawn";
  fe[[f]](s, us, cf, (-174.93, 830.11, 252), (0, 204.37, 0), "ruby_ee_bongo", "cspf_0_auto15650602561265804182");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_ee_bongo_cs";
  s.name = "spawn";
  fe[[f]](s, us, cf, (382.37, 844.06, 252), (0, 156.37, 0), "ruby_ee_bongo", "cspf_0_auto5688643168286996258");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_ee_bongo_cs";
  s.name = "spawn";
  fe[[f]](s, us, cf, (41, -2601, 328), (0, 277.47, 0), "ruby_ee_bongo", "cspf_0_auto14636376563130235028");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_ee_bongo_cs";
  fe[[f]](s, us, cf, (277, 637, 252), (0, 132.5, 0), "cspf_0_auto559290991323501075");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_ee_bongo_cs";
  fe[[f]](s, us, cf, (55, 679, 259), (0, 0, 0), "cspf_0_auto15650602561265804182");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_ee_bongo_cs";
  s.name = "spawn";
  fe[[f]](s, us, cf, (277.24, 575.33, 252), (0, 233.6, 0), "ruby_ee_bongo", "cspf_0_auto559290991323501075");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_ee_bongo_cs";
  s.name = "spawn";
  fe[[f]](s, us, cf, (1923, -2648, 344), (0, 254.07, 0), "ruby_ee_bongo", "cspf_0_auto9409668115646270484");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_ee_bongo_cs";
  fe[[f]](s, us, cf, (226, -2494, 328), (0, 0, 0), "cspf_0_auto14636376563130235028");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_ee_bongo_cs";
  s.name = "spawn";
  fe[[f]](s, us, cf, (1480.25, -3406.15, 8), (0, 42.2, 0), "ruby_ee_bongo", "cspf_0_auto7859308786440704017");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_ee_bongo_cs";
  fe[[f]](s, us, cf, (1938, -3026, 344), (0, 0, 0), "cspf_0_auto9409668115646270484");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_ee_bongo_cs";
  fe[[f]](s, us, cf, (1416.49, -3298.72, 8), (0, 0, 0), "cspf_0_auto7859308786440704017");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_ee_bongo_cs";
  fe[[f]](s, us, cf, (396.35, 957.38, 252), (0, 0, 0), "cspf_0_auto5688643168286996258");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_ruby_ee_bongo_cs");
}