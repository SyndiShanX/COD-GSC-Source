/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_396ab71ba4409a1c.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_firefly_script_pluto_upgrade_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_firefly_script_pluto_upgrade_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_firefly_script_pluto_upgrade_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_firefly_script_pluto_upgrade_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_firefly_script_pluto_upgrade_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_firefly_script_pluto_upgrade_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_firefly_script_pluto_upgrade_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_firefly_script_pluto_upgrade_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_pluto_upgrade_cs";
  s.is_cs_model = 1;
  s.groupid = "Pluto";
  s.model = "sat_zm_refrigerator_door_right";
  s.var_4a62bf732f3923cb = "1";
  s.var_8ef9cdfc2a34bab3 = "1";
  fe[[f]](s, us, cf, (-12391.8, 3421.25, 506), (0, 306.68, 0), "freezer_door_r");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_pluto_upgrade_cs";
  s.groupid = "Pluto";
  s.script_animation = "spawn";
  fe[[f]](s, us, cf, (-12223, 3735, 488), (0, 210, 0), undefined, undefined, "freezer_key_zombie_spawner");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_pluto_upgrade_cs";
  s.groupid = "Pluto";
  fe[[f]](s, us, cf, (-12430.5, 3409.5, 539.5), (0, 305.43, 0), undefined, undefined, "abom_carcass_itemspawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_pluto_upgrade_cs";
  s.is_cs_model = 1;
  s.groupid = "Pluto";
  s.model = "sat_zm_refrigerator_door_left";
  s.var_4a62bf732f3923cb = "1";
  s.var_8ef9cdfc2a34bab3 = "1";
  fe[[f]](s, us, cf, (-12441, 3384.25, 506), (0, 307.08, 0), "freezer_door_l");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_pluto_upgrade_cs";
  s.groupid = "Pluto";
  fe[[f]](s, us, cf, (-12416, 3403, 534), (0, 306.7, 0), undefined, undefined, "pluto_freezer_interact");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_pluto_upgrade_cs";
  fe[[f]](s, us, cf, (-12425, 3416, 528), (0, 308.9, 0), "pluto_upgrade_abom_step5");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_pluto_upgrade_cs";
  fe[[f]](s, us, cf, (-12413, 3391, 488), (0, 0, 0), "cspf_0_auto18098924277240266978");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_pluto_upgrade_cs";
  fe[[f]](s, us, cf, (-12208, 3552, 488), (0, 0, 0), "freezer_key_default_drop");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_pluto_upgrade_cs";
  fe[[f]](s, us, cf, (-11987, 3326, 525), (0, 0, 0), "pluto_upgrade_abom_step2", undefined, undefined, undefined, undefined, undefined, undefined, 500);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_pluto_upgrade_cs";
  fe[[f]](s, us, cf, (-11485, 3428, 538), (0, 307.1, 0), "pluto_upgrade_abom_step1");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_pluto_upgrade_cs";
  s.is_cs_model = 1;
  s.model = "sat_zm_refrigerator_buckle_lock";
  s.var_8ef9cdfc2a34bab3 = "1";
  fe[[f]](s, us, cf, (-12416.5, 3402.5, 534.5), (0, 307.6, 0), undefined, "cspf_0_auto18098924277240266978", "pluto_upgrade_lock");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_firefly_script_pluto_upgrade_cs");
}