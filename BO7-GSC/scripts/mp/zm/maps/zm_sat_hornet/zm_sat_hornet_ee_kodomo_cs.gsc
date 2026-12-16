/***************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_ee_kodomo_cs.gsc
***************************************************************************/

#using scripts\common\create_script_utility;
#using scripts\common\utility;

#namespace zm_sat_hornet_ee_kodomo_cs;

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_hornet_ee_kodomo_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_hornet_ee_kodomo_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_hornet_ee_kodomo_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_hornet_ee_kodomo_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_hornet_ee_kodomo_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_hornet_ee_kodomo_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_kodomo_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.height = 144;
  fe[[f]](s, us, cf, (244, -20627, 707.74), (0, 0, 0), "tk_trig_area_ken", undefined, undefined, undefined, undefined, undefined, undefined, 72);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_kodomo_cs";
  fe[[f]](s, us, cf, (93, -20564, 935), (0, 0, 0), "tk_toy_ken");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_kodomo_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.height = 300;
  fe[[f]](s, us, cf, (383, -20560, 539), (0, 0, 0), "tk_trig_area", undefined, undefined, undefined, undefined, undefined, undefined, 256);
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_hornet_ee_kodomo_cs");
}