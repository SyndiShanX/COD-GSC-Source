/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_61e8cf60ba45a399.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_firefly_script_loot_buddy_chompy_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_firefly_script_loot_buddy_chompy_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_firefly_script_loot_buddy_chompy_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_firefly_script_loot_buddy_chompy_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_firefly_script_loot_buddy_chompy_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_firefly_script_loot_buddy_chompy_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_firefly_script_loot_buddy_chompy_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_firefly_script_loot_buddy_chompy_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_loot_buddy_chompy_cs";
  fe[[f]](s, us, cf, (23013.6, -165.17, 432.57), (4, 85.19, -8.95), "loot_buddy_chompy", undefined, "zone_jplaza");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_loot_buddy_chompy_cs";
  fe[[f]](s, us, cf, (13132.2, -3886.21, 623.57), (0, 348.5, 0), "loot_buddy_chompy", undefined, "zone_farm");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_loot_buddy_chompy_cs";
  fe[[f]](s, us, cf, (-7096.93, -6638.74, 1576), (0, 52.45, 0), "loot_buddy_chompy", undefined, "zone_launchpad");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_loot_buddy_chompy_cs";
  fe[[f]](s, us, cf, (-12584.6, 2662.59, 422.96), (0, 131.2, 0), "loot_buddy_chompy", undefined, "zone_exit115");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_loot_buddy_chompy_cs";
  fe[[f]](s, us, cf, (13541.1, 2465.94, 1055.96), (0, 349.68, 0), "loot_buddy_chompy", undefined, "zone_lakefront");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_loot_buddy_chompy_cs";
  fe[[f]](s, us, cf, (4469.63, -2634.85, 255.67), (343.82, 267.37, -4.71), "loot_buddy_chompy", undefined, "zone_sunken");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_firefly_script_loot_buddy_chompy_cs");
}