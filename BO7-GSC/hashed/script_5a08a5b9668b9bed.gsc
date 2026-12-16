/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5a08a5b9668b9bed.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_scarab_ee_powerups_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_scarab_ee_powerups_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_scarab_ee_powerups_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_scarab_ee_powerups_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_scarab_ee_powerups_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_scarab_ee_powerups_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_scarab_ee_powerups_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_scarab_ee_powerups_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_ee_powerups_cs";
  fe[[f]](s, us, cf, (575.25, 4784.25, 710), (12.05, 261.19, -65.68), "pu_ee_complete_spawn", undefined, "free_perk");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_ee_powerups_cs";
  fe[[f]](s, us, cf, (-1187.75, -5601.75, 1187.75), (0, 40.9, 0), "pu_ee_spawn", undefined, "bonus_points_team");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_ee_powerups_cs";
  fe[[f]](s, us, cf, (-2509, 1320, 1992), (0, 133.11, 0), "pu_ee_spawn", undefined, "full_power");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_ee_powerups_cs";
  fe[[f]](s, us, cf, (9103.5, 940.14, 1115.71), (7.04, 119.37, -3.64), "pu_ee_spawn", undefined, "nuke");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_ee_powerups_cs";
  fe[[f]](s, us, cf, (591.5, -6678.5, 1297.25), (0, 191.76, 0), "pu_ee_spawn", undefined, "double_points");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_ee_powerups_cs";
  fe[[f]](s, us, cf, (-4281.75, -2060.25, 1134), (0, 132.65, 0), "pu_ee_spawn", undefined, "insta_kill");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_ee_powerups_cs";
  fe[[f]](s, us, cf, (1554.75, 1158.75, 1692.75), (0, 32.64, 0), "pu_ee_spawn", undefined, "full_armor");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_ee_powerups_cs";
  fe[[f]](s, us, cf, (-6272.75, 2552, 1354.25), (0, 7.43, 0), "pu_ee_complete_spawn", undefined, "fire_sale");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_ee_powerups_cs";
  fe[[f]](s, us, cf, (-438.11, -4011.29, 1902.5), (0, 102, 0), "pu_ee_spawn", undefined, "full_ammo");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_scarab_ee_powerups_cs");
}