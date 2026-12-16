/************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_ee_nya_cs.gsc
************************************************************************/

#using scripts\common\create_script_utility;
#using scripts\common\utility;

#namespace zm_sat_hornet_ee_nya_cs;

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_hornet_ee_nya_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_hornet_ee_nya_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_hornet_ee_nya_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_hornet_ee_nya_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_hornet_ee_nya_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_hornet_ee_nya_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_nya_cs";
  fe[[f]](s, us, cf, (2275, -20474, 397.92), (359.76, 346.1, 0.94), "ny_nug_sp");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_nya_cs";
  fe[[f]](s, us, cf, (3170, -21050, 402), (349.4, 180, -4.1), "ny_tdr_sp");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_nya_cs";
  fe[[f]](s, us, cf, (2258, -20458, 397.92), (359.76, 256.1, 0.94), "ny_nug_pi_sp");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_hornet_ee_nya_cs");
}