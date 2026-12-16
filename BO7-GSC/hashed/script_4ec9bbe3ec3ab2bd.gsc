/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4ec9bbe3ec3ab2bd.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_mantis_relic_create_script;

function private autoexec __init__system__() {
  system::register(#"zm_sat_mantis_relic_create_script", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_mantis_relic_create_script")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_mantis_relic_create_script")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_mantis_relic_create_script");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_mantis_relic_create_script");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_mantis_relic_create_script");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_mantis_relic_create_script");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_relic_create_script";
  fe[[f]](s, us, cf, (54151.2, -33500.4, -114.68), (0, 0, 0), "stand_location");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_relic_create_script";
  fe[[f]](s, us, cf, (55438.7, -32179.7, 85.84), (0, 0, 0), "flame_trigger");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_relic_create_script";
  fe[[f]](s, us, cf, (55680.2, -31967.7, -103.19), (0, 0, 0), "bbq_check");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_relic_create_script";
  fe[[f]](s, us, cf, (53767.4, -31025.1, -103.19), (0, 0, 0), "bbq_check");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_relic_create_script";
  fe[[f]](s, us, cf, (75696.4, -30192.5, 38.97), (0, 0, 0), "electrical_target");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_relic_create_script";
  fe[[f]](s, us, cf, (79046.2, -31452.2, 74.15), (0, 0, 0), "roof_trigger");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_relic_create_script";
  fe[[f]](s, us, cf, (75436.3, -30466.4, 38.97), (0, 0, 0), "electrical_target");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_relic_create_script";
  fe[[f]](s, us, cf, (76745.6, -33005.5, -47.93), (0, 0, 0), "key_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_relic_create_script";
  fe[[f]](s, us, cf, (54869.1, -31296, -114.68), (0, 0, 0), "bomb_zone");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_mantis_relic_create_script");
}