/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3edb54a989eaa411.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_scarab_initial_player_spawn_points_create_script;

function private autoexec __init__system__() {
  system::register(#"zm_sat_scarab_initial_player_spawn_points_create_script", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_scarab_initial_player_spawn_points_create_script")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_scarab_initial_player_spawn_points_create_script")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_scarab_initial_player_spawn_points_create_script");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_scarab_initial_player_spawn_points_create_script");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_scarab_initial_player_spawn_points_create_script");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_scarab_initial_player_spawn_points_create_script");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_initial_player_spawn_points_create_script";
  s.script_int = int(1);
  s.script_label = "spawn_room_1";
  fe[[f]](s, us, cf, (409.4, -3852.97, 1890.5), (0, 155.95, 0), "initial_spawn_points");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_initial_player_spawn_points_create_script";
  s.script_int = int(3);
  s.script_label = "spawn_room_1";
  fe[[f]](s, us, cf, (277, -3938, 1907), (6.1, 66, -0), "initial_spawn_points");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_initial_player_spawn_points_create_script";
  s.script_int = int(2);
  s.script_label = "spawn_room_2";
  fe[[f]](s, us, cf, (-310.41, -4115.56, 1965.5), (0, 53.07, 0), "initial_spawn_points");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_initial_player_spawn_points_create_script";
  s.script_int = int(0);
  s.script_label = "spawn_room_2";
  fe[[f]](s, us, cf, (-302.2, -4273.3, 1980), (0, 62.97, 0), "initial_spawn_points");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_scarab_initial_player_spawn_points_create_script");
}