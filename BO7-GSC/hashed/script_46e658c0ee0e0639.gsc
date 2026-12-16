/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_46e658c0ee0e0639.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_firefly_script_vdm_ee_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_firefly_script_vdm_ee_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_firefly_script_vdm_ee_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_firefly_script_vdm_ee_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_firefly_script_vdm_ee_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_firefly_script_vdm_ee_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_firefly_script_vdm_ee_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_firefly_script_vdm_ee_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_vdm_ee_cs";
  s.script_label = "vdm_gas";
  fe[[f]](s, us, cf, (-13277.6, 4414.06, 422.89), (0, 47.82, 0), undefined, undefined, "vdm_ee_machine");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_vdm_ee_cs";
  s.script_label = "vdm_tower";
  fe[[f]](s, us, cf, (25305.5, 667.23, 439.77), (0, 270.24, 0), undefined, undefined, "vdm_ee_machine");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_vdm_ee_cs";
  fe[[f]](s, us, cf, (-13269.6, 4416.96, 435.14), (0, 48.3, 0), undefined, undefined, "vdm_ee_drop_source");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_vdm_ee_cs";
  fe[[f]](s, us, cf, (25301.6, 659.85, 453.34), (0, 270, 0), undefined, undefined, "vdm_ee_drop_source");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_vdm_ee_cs";
  fe[[f]](s, us, cf, (25306.1, 617.62, 444.06), (0, 270, 0), undefined, undefined, "vdm_ee_drop_destination");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_vdm_ee_cs";
  fe[[f]](s, us, cf, (-13246.7, 4448.93, 422.42), (0, 48.3, 0), undefined, undefined, "vdm_ee_drop_destination");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_vdm_ee_cs";
  fe[[f]](s, us, cf, (-13254.4, 4429.09, 445.95), (0, 47.9, 0), undefined, undefined, "vdm_ee_food_drop_source");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_vdm_ee_cs";
  fe[[f]](s, us, cf, (25294.9, 640.7, 464.11), (0, 270.4, 0), undefined, undefined, "vdm_ee_food_drop_source");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_firefly_script_vdm_ee_cs");
}