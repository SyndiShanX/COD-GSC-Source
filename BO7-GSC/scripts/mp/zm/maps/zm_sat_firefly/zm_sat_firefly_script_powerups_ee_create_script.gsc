/*************************************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_script_powerups_ee_create_script.gsc
*************************************************************************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_firefly_script_powerups_ee_create_script;

function private autoexec __init__system__() {
  system::register(#"zm_sat_firefly_script_powerups_ee_create_script", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_firefly_script_powerups_ee_create_script")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_firefly_script_powerups_ee_create_script")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_firefly_script_powerups_ee_create_script");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_firefly_script_powerups_ee_create_script");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_firefly_script_powerups_ee_create_script");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_firefly_script_powerups_ee_create_script");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_powerups_ee_create_script";
  fe[[f]](s, us, cf, (17911, 2885, 766), (12.05, 261.19, -65.68), "pu_ee_complete_spawn", undefined, "free_perk", undefined, undefined, undefined, undefined, undefined, undefined, undefined);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_powerups_ee_create_script";
  fe[[f]](s, us, cf, (-13181, 3266, 922), (0, 45, 0), "pu_ee_spawn", undefined, "bonus_points_team", undefined, undefined, undefined, undefined, undefined, undefined, undefined);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_powerups_ee_create_script";
  fe[[f]](s, us, cf, (-7454, -7670, 1504), (0, 99.87, 0), "pu_ee_spawn", undefined, "full_power", undefined, undefined, undefined, undefined, undefined, undefined, undefined);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_powerups_ee_create_script";
  fe[[f]](s, us, cf, (4968.25, -1405.86, 503.46), (7.04, 119.37, -3.64), "pu_ee_spawn", undefined, "nuke", undefined, undefined, undefined, undefined, undefined, undefined, undefined);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_powerups_ee_create_script";
  fe[[f]](s, us, cf, (10778, 496, 1152), (0, 206.59, 0), "pu_ee_spawn", undefined, "double_points", undefined, undefined, undefined, undefined, undefined, undefined, undefined);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_powerups_ee_create_script";
  fe[[f]](s, us, cf, (12953, -4331, 1364), (0, 132.65, 0), "pu_ee_spawn", undefined, "insta_kill", undefined, undefined, undefined, undefined, undefined, undefined, undefined);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_powerups_ee_create_script";
  fe[[f]](s, us, cf, (8802, -4396, 781), (0, 284.04, 0), "pu_ee_spawn", undefined, "full_armor", undefined, undefined, undefined, undefined, undefined, undefined, undefined);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_powerups_ee_create_script";
  fe[[f]](s, us, cf, (13363, 2195, 1435), (0, 7.43, 0), "pu_ee_complete_spawn", undefined, "fire_sale", undefined, undefined, undefined, undefined, undefined, undefined, undefined);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_powerups_ee_create_script";
  fe[[f]](s, us, cf, (23113, -600, 614), (0, 277.6, 0), "pu_ee_spawn", undefined, "full_ammo", undefined, undefined, undefined, undefined, undefined, undefined, undefined);
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_firefly_script_powerups_ee_create_script");
}