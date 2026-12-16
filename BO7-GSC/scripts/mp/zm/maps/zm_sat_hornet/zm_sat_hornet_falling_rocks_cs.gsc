/*******************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_falling_rocks_cs.gsc
*******************************************************************************/

#using scripts\common\create_script_utility;
#using scripts\common\utility;

#namespace zm_sat_hornet_falling_rocks_cs;

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_hornet_falling_rocks_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_hornet_falling_rocks_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_hornet_falling_rocks_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_hornet_falling_rocks_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_hornet_falling_rocks_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_hornet_falling_rocks_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_falling_rocks_cs";
  fe[[f]](s, us, cf, (0, -24576, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_falling_rocks_cs";
  s.name = "falling_rock_center";
  s.script_radius = "1400";
  fe[[f]](s, us, cf, (-27635.5, 48230.1, 28772), (0, 0, 0), "fr_struct", undefined, "zm_boss_arena", undefined, undefined, undefined, undefined, 1500);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_falling_rocks_cs";
  s.name = "earthquake_center";
  fe[[f]](s, us, cf, (-27572.4, 47124.6, 28769), (0, 0, 0), "fr_eq_loc");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_hornet_falling_rocks_cs");
}