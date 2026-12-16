/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_47c886f5c75804ca.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace mp_sat_avalon_q1_ob_contract_cancer_locate_cs;

function private autoexec __init__system__() {
  system::register(#"mp_sat_avalon_q1_ob_contract_cancer_locate_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("mp_sat_avalon_q1_ob_contract_cancer_locate_cs")) {
    return;
  }

  if(!create_script_utility::filter("mp_sat_avalon_q1_ob_contract_cancer_locate_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("mp_sat_avalon_q1_ob_contract_cancer_locate_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "mp_sat_avalon_q1_ob_contract_cancer_locate_cs");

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

  s create_script_utility::cs_setup_arrays(us, "mp_sat_avalon_q1_ob_contract_cancer_locate_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "mp_sat_avalon_q1_ob_contract_cancer_locate_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("mp_sat_avalon_q1_ob_contract_cancer_locate_cs");
}