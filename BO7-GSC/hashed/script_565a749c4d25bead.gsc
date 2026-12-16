/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_565a749c4d25bead.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_hornet_ee_powerups_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_hornet_ee_powerups_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_hornet_ee_powerups_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_hornet_ee_powerups_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_hornet_ee_powerups_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_hornet_ee_powerups_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_hornet_ee_powerups_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_hornet_ee_powerups_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_powerups_cs";
  fe[[f]](s, us, cf, (-2486, -21173, 43.28), (353.28, 202.74, -68.73), "pu_ee_spawn", undefined, "nuke");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_powerups_cs";
  fe[[f]](s, us, cf, (-735, -17969, 1032), (0, 341.8, -46.1), "pu_ee_spawn", undefined, "insta_kill");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_powerups_cs";
  fe[[f]](s, us, cf, (4410, -23679, 136), (0, 204.3, 0), "pu_ee_spawn", undefined, "full_power");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_powerups_cs";
  fe[[f]](s, us, cf, (2875, -21511, 502), (87.65, 85.93, -82.23), "pu_ee_spawn", undefined, "bonus_points_team");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_powerups_cs";
  fe[[f]](s, us, cf, (-345, -20521, 1330), (25.3, 131.69, -45.93), "pu_ee_spawn", undefined, "double_points");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_powerups_cs";
  fe[[f]](s, us, cf, (455, -18884, 1024.75), (356.6, 180, -90), "pu_ee_complete_spawn", undefined, "fire_sale");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_powerups_cs";
  fe[[f]](s, us, cf, (-572, -17300, 1190), (6.48, 114.27, 2.91), "pu_ee_spawn", undefined, "full_armor");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_powerups_cs";
  fe[[f]](s, us, cf, (2903, -21459, 568), (0, 256.3, 0), undefined, undefined, "bonus_points_team");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_powerups_cs";
  fe[[f]](s, us, cf, (2220, -19928, 487.99), (0, 270, 0), "pu_ee_complete_spawn", undefined, "free_perk");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_powerups_cs";
  fe[[f]](s, us, cf, (-1902, -21786, 294), (0, 0, 0), "pu_ee_spawn", undefined, "full_ammo");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_hornet_ee_powerups_cs");
}