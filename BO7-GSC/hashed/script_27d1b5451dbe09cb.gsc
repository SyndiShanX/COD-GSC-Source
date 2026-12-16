/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_27d1b5451dbe09cb.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_mantis_ee_golf_powerup_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_mantis_ee_golf_powerup_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_mantis_ee_golf_powerup_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_mantis_ee_golf_powerup_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_mantis_ee_golf_powerup_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_mantis_ee_golf_powerup_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_mantis_ee_golf_powerup_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_mantis_ee_golf_powerup_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_golf_powerup_cs";
  s.name = "hole_pos";
  fe[[f]](s, us, cf, (79709, -32279.5, -186), (0, 0, 0), undefined, "cspf_0_auto12910339013484203139", "hole_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_golf_powerup_cs";
  s.name = "hole_pos";
  fe[[f]](s, us, cf, (79766.2, -32162.8, -186), (0, 0, 0), undefined, "cspf_0_auto508069745159863413", "hole_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_golf_powerup_cs";
  s.name = "hole_pos";
  fe[[f]](s, us, cf, (79725.2, -32154.3, -186), (0, 0, 0), undefined, "cspf_0_auto17147826837053442029", "hole_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_golf_powerup_cs";
  s.name = "hole_origin";
  fe[[f]](s, us, cf, (79709, -32279.2, -129), (0, 0, 0), "cspf_0_auto12910339013484203139", undefined, "hole_origin", undefined, undefined, undefined, undefined, 2);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_golf_powerup_cs";
  s.name = "hole_origin";
  fe[[f]](s, us, cf, (79637.5, -32338.8, -129), (0, 0, 0), "cspf_0_auto19598203080703122", undefined, "hole_origin", undefined, undefined, undefined, undefined, 2);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_golf_powerup_cs";
  s.name = "hole_origin";
  fe[[f]](s, us, cf, (79725.2, -32154.2, -129), (0, 0, 0), "cspf_0_auto17147826837053442029", undefined, "hole_origin", undefined, undefined, undefined, undefined, 2);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_golf_powerup_cs";
  s.name = "hole_origin";
  fe[[f]](s, us, cf, (79766.2, -32162.8, -129), (0, 0, 0), "cspf_0_auto508069745159863413", undefined, "hole_origin", undefined, undefined, undefined, undefined, 2);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_golf_powerup_cs";
  s.name = "ball_pos";
  fe[[f]](s, us, cf, (79743.2, -32166, -126), (0, 0, 0), undefined, undefined, "ball_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_golf_powerup_cs";
  s.name = "ball_pos";
  fe[[f]](s, us, cf, (79693.2, -32268, -126), (0, 0, 0), undefined, undefined, "ball_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_golf_powerup_cs";
  s.name = "ball_pos";
  fe[[f]](s, us, cf, (79647.2, -32322, -126), (0, 0, 0), undefined, undefined, "ball_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_golf_powerup_cs";
  s.name = "ball_pos";
  fe[[f]](s, us, cf, (79596, -32393, -126.56), (0, 0, 0), undefined, undefined, "ball_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_golf_powerup_cs";
  s.name = "ball_pos";
  fe[[f]](s, us, cf, (79607.2, -32414, -126.75), (0, 0, 0), undefined, undefined, "ball_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_golf_powerup_cs";
  s.name = "ball_pos";
  fe[[f]](s, us, cf, (79630.7, -32408.5, -126.85), (0, 0, 0), undefined, undefined, "ball_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_golf_powerup_cs";
  s.name = "ball_pos";
  fe[[f]](s, us, cf, (79617.2, -32352, -126), (0, 0, 0), undefined, undefined, "ball_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_golf_powerup_cs";
  s.name = "ball_pos";
  fe[[f]](s, us, cf, (79624.2, -32299, -126), (0, 0, 0), undefined, undefined, "ball_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_golf_powerup_cs";
  s.name = "ball_pos";
  fe[[f]](s, us, cf, (79758.2, -32227, -126), (0, 0, 0), undefined, undefined, "ball_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_golf_powerup_cs";
  s.name = "ball_pos";
  fe[[f]](s, us, cf, (79729.2, -32134, -126), (0, 0, 0), undefined, undefined, "ball_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_golf_powerup_cs";
  s.name = "ball_pos";
  fe[[f]](s, us, cf, (79782.2, -32152, -124), (0, 0, 0), undefined, undefined, "ball_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_golf_powerup_cs";
  s.name = "ball_pos";
  fe[[f]](s, us, cf, (79775.2, -32117, -126.56), (0, 0, 0), undefined, undefined, "ball_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_golf_powerup_cs";
  s.name = "ball_pos";
  fe[[f]](s, us, cf, (79693.2, -32305, -126), (0, 0, 0), undefined, undefined, "ball_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_golf_powerup_cs";
  s.name = "ball_pos";
  fe[[f]](s, us, cf, (79666.2, -32216, -126), (0, 0, 0), undefined, undefined, "ball_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_ee_golf_powerup_cs";
  s.name = "hole_pos";
  fe[[f]](s, us, cf, (79637.5, -32339, -186), (0, 0, 0), undefined, "cspf_0_auto19598203080703122", "hole_pos");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_mantis_ee_golf_powerup_cs");
}