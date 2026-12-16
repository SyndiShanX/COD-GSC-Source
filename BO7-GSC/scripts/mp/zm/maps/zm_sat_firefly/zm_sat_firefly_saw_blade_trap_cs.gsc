/**********************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_saw_blade_trap_cs.gsc
**********************************************************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_firefly_saw_blade_trap_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_firefly_saw_blade_trap_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_firefly_saw_blade_trap_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_firefly_saw_blade_trap_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_firefly_saw_blade_trap_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_firefly_saw_blade_trap_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_firefly_saw_blade_trap_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_firefly_saw_blade_trap_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_saw_blade_trap_cs";
  s.script_label = "sat_zm_saw_blade_trap_switch";
  fe[[f]](s, us, cf, (-11755.2, 2895.42, 544.14), (0, 36.73, 0), "cspf_0_auto2705621408616611156", undefined, "switch");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_saw_blade_trap_cs";
  s.script_label = "sat_zm_saw_blade_trap_switch";
  fe[[f]](s, us, cf, (3455.27, 235.61, 530.82), (354.15, 0, 0), "cspf_0_auto680726397122299896", undefined, "switch");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_saw_blade_trap_cs";
  s.script_cost = int(1000);
  s.script_duration = float(40);
  s.script_power = "power_on3";
  s.script_timeout = float(60);
  fe[[f]](s, us, cf, (3608.41, 397.42, 583.87), (0, 0, 0), "saw_blade_trap_switch", "cspf_0_auto680726397122299896", "zone_sunken_brothel_exterior", undefined, undefined, undefined, undefined, 80);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_saw_blade_trap_cs";
  s.script_label = "sat_zm_saw_blade_trap";
  fe[[f]](s, us, cf, (3636.95, 197.46, 491.24), (355, 0, -0), "cspf_0_auto680726397122299896", "cspf_0_auto14989292371882612894", "trap");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_saw_blade_trap_cs";
  s.script_label = "sat_zm_saw_blade_trap_switch";
  s.script_parameters = "no_minimap";
  fe[[f]](s, us, cf, (3446.33, 237.74, 529.66), (3.79, 180, 0), "cspf_0_auto680726397122299896", undefined, "switch");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_saw_blade_trap_cs";
  s.script_cost = int(1000);
  s.script_duration = float(40);
  s.script_timeout = float(60);
  fe[[f]](s, us, cf, (-11693.9, 3030.4, 563.95), (0, 0, 0), "saw_blade_trap_switch", "cspf_0_auto2705621408616611156", undefined, undefined, undefined, undefined, undefined, 80);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_saw_blade_trap_cs";
  s.script_label = "sat_zm_saw_blade_trap";
  fe[[f]](s, us, cf, (-11669.6, 3091.82, 487.53), (0, 0, 0), "cspf_0_auto2705621408616611156", "cspf_0_auto7115015175019822714", "trap");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_saw_blade_trap_cs";
  s.script_label = "sat_zm_saw_blade_trap_switch";
  fe[[f]](s, us, cf, (14007.5, -4569.38, 617.5), (0, 44.93, 0), "cspf_0_auto15078538651346556228", undefined, "switch");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_saw_blade_trap_cs";
  s.script_cost = int(1000);
  s.script_duration = float(40);
  s.script_power = "power_on2";
  s.script_timeout = float(60);
  fe[[f]](s, us, cf, (14071, -4507.55, 648.36), (0, 0, 0), "saw_blade_trap_switch", "cspf_0_auto15078538651346556228", "zone_farm", undefined, undefined, undefined, undefined, 80);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_saw_blade_trap_cs";
  s.script_label = "sat_zm_saw_blade_trap";
  fe[[f]](s, us, cf, (14131.2, -4414.64, 568.68), (0, 0, 0), "cspf_0_auto15078538651346556228", "cspf_0_auto6318708266281942297", "trap");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_saw_blade_trap_cs";
  fe[[f]](s, us, cf, (3633.52, 197.52, 524.13), (355, 0, -0), "cspf_0_auto14989292371882612894");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_saw_blade_trap_cs";
  fe[[f]](s, us, cf, (14130.7, -4414.76, 599.97), (0, 0, 0), "cspf_0_auto6318708266281942297");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_saw_blade_trap_cs";
  fe[[f]](s, us, cf, (-11669.4, 3092.83, 520.36), (0, 0, 0), "cspf_0_auto7115015175019822714");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_firefly_saw_blade_trap_cs");
}