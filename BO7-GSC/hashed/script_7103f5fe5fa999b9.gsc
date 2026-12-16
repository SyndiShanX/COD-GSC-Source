/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7103f5fe5fa999b9.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_firefly_script_zone_unlocks_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_firefly_script_zone_unlocks_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_firefly_script_zone_unlocks_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_firefly_script_zone_unlocks_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_firefly_script_zone_unlocks_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_firefly_script_zone_unlocks_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_firefly_script_zone_unlocks_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_zone_unlocks_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.var_2786cd7f4a19a76f = (124, 129.436, 127.5);
  s.var_2763db7f49f37e81 = (124, 98.5, 108);
  s.var_987019073a9ea125 = "22740.7";
  s.groupid = "Wood";
  s.height = 128;
  s.length = "128";
  s.name = "noent_volume_trigger_box - launchpad_to_115";
  s.width = "128";
  fe[[f]](s, us, cf, (-9550.9, -5056.25, 1546), (0, 308.38, 0), "zone_unlock_trig", "launchpad_to_115_ts_db");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_zone_unlocks_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.var_2786cd7f4a19a76f = (124, 129.436, 127.5);
  s.var_2763db7f49f37e81 = (124, 90.5, 108);
  s.var_987019073a9ea125 = "22740.7";
  s.groupid = "Wood";
  s.height = 128;
  s.length = "128";
  s.name = "noent_volume_trigger_box - 115_to_launchpad";
  s.width = "128";
  fe[[f]](s, us, cf, (-13638.3, 2241.01, 512), (0, 286.38, 0), "zone_unlock_trig", "115_to_launchpad_ts_db");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_zone_unlocks_cs";
  s.groupid = "Wood";
  fe[[f]](s, us, cf, (-13628.4, 2244.7, 413), (0, 105.95, 0), "zone_unlock_barrier", "115_to_launchpad_ts_db");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_zone_unlocks_cs";
  s.groupid = "Wood";
  fe[[f]](s, us, cf, (-9541.91, -5049.95, 1447), (0, 129.49, 0), "zone_unlock_barrier", "launchpad_to_115_ts_db");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_firefly_script_zone_unlocks_cs");
}