/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6a3dd77101f91b86.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_mantis_ee_jumpscare_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_mantis_ee_jumpscare_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_mantis_ee_jumpscare_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_mantis_ee_jumpscare_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_mantis_ee_jumpscare_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_mantis_ee_jumpscare_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_mantis_ee_jumpscare_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_mantis_ee_jumpscare_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_jumpscare_cs";
  s.name = "antenna_loc";
  fe[[f]](s, us, cf, (77782.1, -30502.1, 178.07), (0, 222.9, 0), undefined, undefined, "js_ee_antenna_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_jumpscare_cs";
  s.name = "orb_loc_2";
  fe[[f]](s, us, cf, (75846.1, -30280.1, 300), (0, 203.9, 0), "2", undefined, "js_ee_orb_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_jumpscare_cs";
  s.name = "orb_loc_3";
  fe[[f]](s, us, cf, (77148.1, -28668.1, 300), (0, 203.9, 0), "3", undefined, "js_ee_orb_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_jumpscare_cs";
  s.name = "orb_loc_4";
  fe[[f]](s, us, cf, (79098.1, -29046.1, 300), (0, 203.9, 0), "4", undefined, "js_ee_orb_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_jumpscare_cs";
  s.name = "orb_loc_5";
  fe[[f]](s, us, cf, (79836.1, -30802.1, 300), (0, 203.9, 0), "5", undefined, "js_ee_orb_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_jumpscare_cs";
  s.name = "orb_loc_6";
  fe[[f]](s, us, cf, (78404.1, -32424.1, 300), (0, 203.9, 0), "6", undefined, "js_ee_orb_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_jumpscare_cs";
  s.name = "tv_loc";
  fe[[f]](s, us, cf, (77769.6, -30574.6, 50.08), (0, 23.9, 0), undefined, "cspf_0_auto9132620263224643675", "js_ee_tv_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_jumpscare_cs";
  s.name = "tv_loc_target";
  fe[[f]](s, us, cf, (77777, -30569.2, 42.78), (0, 27.5, 0), "cspf_0_auto9132620263224643675");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_jumpscare_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.var_2786cd7f4a19a76f = (334, 196, 8);
  s.var_2763db7f49f37e81 = (40, 27.853, 22);
  s.height = 128;
  s.length = "128";
  s.width = "128";
  fe[[f]](s, us, cf, (78011.1, -30336.7, 33.01), (0, 204.8, 0), undefined, undefined, "check_players_in_tv_room");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_mantis_ee_jumpscare_cs");
}