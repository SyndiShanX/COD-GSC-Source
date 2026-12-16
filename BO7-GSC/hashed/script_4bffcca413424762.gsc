/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4bffcca413424762.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_firefly_script_garage_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_firefly_script_garage_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_firefly_script_garage_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_firefly_script_garage_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_firefly_script_garage_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_firefly_script_garage_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_firefly_script_garage_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_firefly_script_garage_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_garage_cs";
  s.groupid = "Garage";
  fe[[f]](s, us, cf, (3774, -1065, -328.5), (0, 270, 0), "garage_player_teleport_station");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_garage_cs";
  s.groupid = "Garage";
  fe[[f]](s, us, cf, (3955.5, -894, -328), (0, 270, 0), "garage_upgrade_station");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_garage_cs";
  s.groupid = "Garage";
  s.name = "Boss";
  fe[[f]](s, us, cf, (46364, -2484, -128), (0, 270, 0), "boss_garage_player_teleport_station");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_garage_cs";
  s.groupid = "Garage";
  fe[[f]](s, us, cf, (3777, -1083.5, -332), (0, 270, 0), "garage_pluto_spawn", undefined, undefined, undefined, undefined, undefined, undefined, 115);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_garage_cs";
  s.groupid = "PAP";
  fe[[f]](s, us, cf, (3957.96, -901.11, -275.65), (16.83, 270, 0), "garage_pap_hanging_part");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_garage_cs";
  s.groupid = "Turret";
  fe[[f]](s, us, cf, (3958.31, -900.52, -282.9), (0, 0, 270), "garage_turret_part");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_garage_cs";
  s.groupid = "Power";
  fe[[f]](s, us, cf, (4115.5, -1040.01, -328), (0, 270, 0), "garage_door", undefined, "02");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_garage_cs";
  s.groupid = "Power";
  fe[[f]](s, us, cf, (3788, -1228, -328), (0, 0, 0), "garage_door", undefined, "01");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_garage_cs";
  s.groupid = "Power";
  fe[[f]](s, us, cf, (3524, -1040, -328), (0, -90, 0), "garage_door", undefined, "02");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_garage_cs";
  s.groupid = "Garage";
  s.name = "Boss";
  fe[[f]](s, us, cf, (46727, 1645, -177), (0, 270, 0), "boss_garage_player_teleport_station");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_garage_cs";
  s.name = "script_struct";
  fe[[f]](s, us, cf, (23141, 479, 314.49), (357.05, 345.58, -1.7), "pluto_start_spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_garage_cs";
  s.groupid = "Garage";
  fe[[f]](s, us, cf, (4031, -1232, -255.99), (0, 270, 0), "garage_summon_station");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_garage_cs";
  s.groupid = "Abom";
  fe[[f]](s, us, cf, (4021.54, -889, -255.92), (0, -90, 0), "garage_abom_part", undefined, "c_t10_zmb_abomination_head_ri");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_garage_cs";
  s.groupid = "Garage";
  fe[[f]](s, us, cf, (3800, -995.5, -328.5), (0, 83.31, -0), "s_garage", undefined, undefined, undefined, undefined, undefined, undefined, 350);
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_firefly_script_garage_cs");
}