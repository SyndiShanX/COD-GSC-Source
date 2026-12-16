/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1bd1e1a3c000c2f.gsc
*********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_locust_quest_pap_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_locust_quest_pap_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_locust_quest_pap_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_locust_quest_pap_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_locust_quest_pap_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_locust_quest_pap_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_locust_quest_pap_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_locust_quest_pap_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_pap_cs";
  fe[[f]](s, us, cf, (4496, 5662, 272), (0, 214.3, 0), "quest_pap_ambrose", undefined, "shoulder_power");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_pap_cs";
  fe[[f]](s, us, cf, (37.5, 6314, 352), (0, 211, 0), "quest_pap_ambrose", undefined, "foot_power");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_pap_cs";
  fe[[f]](s, us, cf, (3038, 9558, 1650), (0, 62, 0), "quest_pap_terminal");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_pap_cs";
  fe[[f]](s, us, cf, (890, 3733, 42), (0, 0, -90), "locust_pap_zm_tube_loot_0");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_pap_cs";
  fe[[f]](s, us, cf, (3912, 3546, 99.66), (0, 0, -90), "locust_pap_zm_tube_loot_1");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_pap_cs";
  fe[[f]](s, us, cf, (-2121, 5533, 383), (0, 30, 0), "robot_controller", undefined, "primary");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_pap_cs";
  fe[[f]](s, us, cf, (1704, 5844, 234), (0, 0, 0), "quest_pap_circle", undefined, undefined, undefined, undefined, undefined, undefined, 1440);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_pap_cs";
  fe[[f]](s, us, cf, (-1964, 5394, 352), (0, 30, 0), "quest_pap_spawn_area", undefined, undefined, undefined, undefined, undefined, undefined, 96);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_pap_cs";
  fe[[f]](s, us, cf, (-2082, 5598, 352), (0, 30, 0), "quest_pap_spawn_area", undefined, undefined, undefined, undefined, undefined, undefined, 96);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_pap_cs";
  fe[[f]](s, us, cf, (-2004, 5718.5, 396), (0, 119, 0), "quest_pap_reader");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_locust_quest_pap_cs");
}