/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_79f75503dc856b55.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_locust_ee_robot_head_powerups_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_locust_ee_robot_head_powerups_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_locust_ee_robot_head_powerups_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_locust_ee_robot_head_powerups_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_locust_ee_robot_head_powerups_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_locust_ee_robot_head_powerups_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_locust_ee_robot_head_powerups_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_locust_ee_robot_head_powerups_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.groupid = "lights";
  fe[[f]](s, us, cf, (2870.59, 9555.44, 1796.84), (0, 0, 0), "rh_exterior_light");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.var_2786cd7f4a19a76f = (2000, 1424, 1014);
  s.var_2763db7f49f37e81 = (1166, 1642, 378);
  s.groupid = "lighthouse";
  s.height = 128;
  s.length = "128";
  s.width = "128";
  fe[[f]](s, us, cf, (6370.32, 1675.59, 346.55), (0, 0, 0), "rh_lighthouse");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.groupid = "lights";
  fe[[f]](s, us, cf, (3029.89, 9526.36, 1704.87), (0, 0, 0), "rh_interior_ring");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.var_2786cd7f4a19a76f = (1518, 1336, 122);
  s.var_2763db7f49f37e81 = (710, 1642, 378);
  s.groupid = "spawn";
  s.height = 128;
  s.length = "128";
  s.width = "128";
  fe[[f]](s, us, cf, (3608, 400, 344), (0, 0, 0), "rh_spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.var_2786cd7f4a19a76f = (938, 1364, 122);
  s.var_2763db7f49f37e81 = (1326, 1768, 378);
  s.groupid = "downtown";
  s.height = 128;
  s.length = "128";
  s.width = "128";
  fe[[f]](s, us, cf, (4224, 3504, 352), (0, 0, 0), "rh_downtown");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.var_2786cd7f4a19a76f = (202, 1054, 122);
  s.var_2763db7f49f37e81 = (582, 984, 378);
  s.groupid = "downtown";
  s.height = 128;
  s.length = "128";
  s.width = "128";
  fe[[f]](s, us, cf, (2696, 3272, 344), (0, 0, 0), "rh_downtown");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.var_2786cd7f4a19a76f = (622, 910, 122);
  s.var_2763db7f49f37e81 = (182, 624, 378);
  s.groupid = "downtown";
  s.height = 128;
  s.length = "128";
  s.width = "128";
  fe[[f]](s, us, cf, (5344, 3728, 344), (0, 0, 0), "rh_downtown");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.var_2786cd7f4a19a76f = (806, -12, 232);
  s.var_2763db7f49f37e81 = (1430, 1224, 378);
  s.groupid = "market";
  s.height = 128;
  s.length = "128";
  s.width = "128";
  fe[[f]](s, us, cf, (5012.31, 6091.73, 346.55), (0, 0, 0), "rh_market");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.var_2786cd7f4a19a76f = (1930, 336, 376);
  s.var_2763db7f49f37e81 = (1794, 800, 378);
  s.groupid = "bridge";
  s.height = 128;
  s.length = "128";
  s.width = "128";
  fe[[f]](s, us, cf, (1639.41, 7969.73, 346.55), (0, 10, 0), "rh_bridge");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.var_2786cd7f4a19a76f = (154, 632, 232);
  s.var_2763db7f49f37e81 = (410, 448, 378);
  s.groupid = "market";
  s.height = 128;
  s.length = "128";
  s.width = "128";
  fe[[f]](s, us, cf, (4268.31, 6527.73, 346.55), (0, 0, 0), "rh_market");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.var_2786cd7f4a19a76f = (1312, 1384, 464);
  s.var_2763db7f49f37e81 = (1154, 1026, 380);
  s.groupid = "foundry";
  s.height = 128;
  s.length = "128";
  s.width = "128";
  fe[[f]](s, us, cf, (-752, 5152, 348), (0, 32, 0), "rh_foundry");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.var_2786cd7f4a19a76f = (1296, 1292, 186);
  s.var_2763db7f49f37e81 = (1852, 630, 532);
  s.groupid = "dock";
  s.height = 128;
  s.length = "128";
  s.width = "128";
  fe[[f]](s, us, cf, (452, 3172, 348), (0, 32, 0), "rh_dock");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.groupid = "lights";
  fe[[f]](s, us, cf, (3144.32, 9407.66, 1796.76), (0, 0, 0), "rh_exterior_light");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.var_2786cd7f4a19a76f = (898, 668, 186);
  s.var_2763db7f49f37e81 = (1852, 784, 532);
  s.groupid = "dock";
  s.height = 128;
  s.length = "128";
  s.width = "128";
  fe[[f]](s, us, cf, (1141.49, 2081.61, 346.55), (0, 32, 0), "rh_dock");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.var_2786cd7f4a19a76f = (996, 1356, 214);
  s.var_2763db7f49f37e81 = (990, 602, 378);
  s.groupid = "fishery";
  s.height = 128;
  s.length = "128";
  s.width = "128";
  fe[[f]](s, us, cf, (1902.46, 5417.71, 346.55), (0, 0, 0), "rh_fishery");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.var_2786cd7f4a19a76f = (296, 1014, 214);
  s.var_2763db7f49f37e81 = (112, 884, 378);
  s.groupid = "fishery";
  s.height = 128;
  s.length = "128";
  s.width = "128";
  fe[[f]](s, us, cf, (3011.51, 5752.7, 346.55), (0, 0, 0), "rh_fishery");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.var_2786cd7f4a19a76f = (50, 630, 214);
  s.var_2763db7f49f37e81 = (314, 428, 378);
  s.groupid = "fishery";
  s.height = 128;
  s.length = "128";
  s.width = "128";
  fe[[f]](s, us, cf, (862.27, 6143.77, 346.55), (0, 0, 0), "rh_fishery");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.groupid = "bridge";
  fe[[f]](s, us, cf, (1849.74, 7741.46, 505.41), (0, 0, 0), "rh_debug", undefined, "bridge");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.groupid = "fishery";
  fe[[f]](s, us, cf, (1860.75, 5723.86, 117.88), (0, 0, 0), "rh_debug", undefined, "fishery");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.groupid = "foundry";
  fe[[f]](s, us, cf, (-752.65, 6062.32, 343.69), (0, 0, 0), "rh_debug", undefined, "foundry");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.groupid = "dock";
  fe[[f]](s, us, cf, (905.38, 3443.87, -149.32), (0, 0, 0), "rh_debug", undefined, "dock");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.groupid = "spawn";
  fe[[f]](s, us, cf, (3408.28, 267.9, 202.06), (0, 0, 0), "rh_debug", undefined, "spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.groupid = "downtown";
  fe[[f]](s, us, cf, (3911.68, 3141.67, 96.37), (0, 0, 0), "rh_debug", undefined, "downtown");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.groupid = "lighthouse";
  fe[[f]](s, us, cf, (6212.81, 1813.7, 115.68), (0, 0, 0), "rh_debug", undefined, "lighthouse");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.groupid = "market";
  fe[[f]](s, us, cf, (4739.6, 5847.32, 221.6), (0, 0, 0), "rh_debug", undefined, "market");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.var_2786cd7f4a19a76f = (1518, -184, 122);
  s.var_2763db7f49f37e81 = (-834, 1314, 378);
  s.groupid = "spawn";
  s.height = 128;
  s.length = "128";
  s.width = "128";
  fe[[f]](s, us, cf, (1384, 344, 344), (0, 0, 0), "rh_spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  fe[[f]](s, us, cf, (3028.19, 9524.83, 1686.05), (0, 0, 0), "howard_fx");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_robot_head_powerups_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.var_2786cd7f4a19a76f = (1666, 316, 232);
  s.var_2763db7f49f37e81 = (894, 1224, 378);
  s.groupid = "market";
  s.height = 128;
  s.length = "128";
  s.width = "128";
  fe[[f]](s, us, cf, (5316.31, 7303.73, 346.55), (0, 0, 0), "rh_market");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_locust_ee_robot_head_powerups_cs");
}