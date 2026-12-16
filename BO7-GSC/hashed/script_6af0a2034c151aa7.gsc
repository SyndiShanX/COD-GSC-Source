/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6af0a2034c151aa7.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_locust_oob_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_locust_oob_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_locust_oob_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_locust_oob_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_locust_oob_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_locust_oob_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_locust_oob_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_locust_oob_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_oob_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.var_2786cd7f4a19a76f = (1020, 3452, 44);
  s.var_2763db7f49f37e81 = (1356, 2424, 576);
  s.height = 128;
  s.length = "128";
  s.width = "128";
  fe[[f]](s, us, cf, (8444, 25612, 4556), (0, 5, 0), "OutOfBounds");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_oob_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.var_2786cd7f4a19a76f = (40, 99, 54);
  s.var_2763db7f49f37e81 = (32, 32, 32);
  s.groupid = "Life Brush Wall Jump";
  s.height = 32;
  s.length = "32";
  s.width = "32";
  fe[[f]](s, us, cf, (1864, 6234, 206), (0, 357.4, 0), "fishery_island_life");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_oob_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.var_2786cd7f4a19a76f = (448, 1472, 40);
  s.var_2763db7f49f37e81 = (1056, 1280, 576);
  s.height = 128;
  s.length = "128";
  s.width = "128";
  fe[[f]](s, us, cf, (-2144, 4640, -160), (0, 30, 0), "OutOfBounds");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_locust_oob_cs");
}