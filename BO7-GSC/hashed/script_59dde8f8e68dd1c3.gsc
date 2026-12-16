/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_59dde8f8e68dd1c3.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_locust_powerups_ee_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_locust_powerups_ee_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_locust_powerups_ee_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_locust_powerups_ee_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_locust_powerups_ee_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_locust_powerups_ee_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_locust_powerups_ee_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_locust_powerups_ee_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_powerups_ee_cs";
  fe[[f]](s, us, cf, (6798, 2160, 163), (0, 259.4, -20), "pu_ee_spawn", undefined, "bonus_points_team");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_powerups_ee_cs";
  fe[[f]](s, us, cf, (225, 3079, 264), (0, 210, 0), "pu_ee_spawn", undefined, "full_power");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_powerups_ee_cs";
  fe[[f]](s, us, cf, (-2820, 4289, 246), (0, 300, 0), "pu_ee_spawn", undefined, "nuke");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_powerups_ee_cs";
  fe[[f]](s, us, cf, (1220, 8562, 485.13), (6.8, 0, 0), "pu_ee_spawn", undefined, "double_points");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_powerups_ee_cs";
  fe[[f]](s, us, cf, (6276, 6320, 302), (0, 225, 0), "pu_ee_spawn", undefined, "insta_kill");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_powerups_ee_cs";
  fe[[f]](s, us, cf, (3893, 924, 319.01), (0, 253.8, 0), "pu_ee_spawn", undefined, "full_armor");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_powerups_ee_cs";
  fe[[f]](s, us, cf, (3253, 3773, 410.01), (352.02, 98.54, 12.27), "pu_ee_complete_spawn", undefined, "fire_sale");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_powerups_ee_cs";
  fe[[f]](s, us, cf, (2427, 5969, 463.01), (0, 77.5, 0), "pu_ee_spawn", undefined, "full_ammo");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_powerups_ee_cs";
  s.name = "free_perk";
  fe[[f]](s, us, cf, (3681, -1022, 289), (0, 0, 0), "pu_ee_complete_spawn", undefined, "free_perk");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_locust_powerups_ee_cs");
}