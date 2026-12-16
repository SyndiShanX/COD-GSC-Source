/************************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_rocket_trap_create_script.gsc
************************************************************************************/

#using scripts\common\create_script_utility;
#using scripts\common\utility;

#namespace zm_sat_ruby_rocket_trap_create_script;

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_ruby_rocket_trap_create_script")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_ruby_rocket_trap_create_script")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_ruby_rocket_trap_create_script");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_ruby_rocket_trap_create_script");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_ruby_rocket_trap_create_script");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_ruby_rocket_trap_create_script");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_rocket_trap_create_script";
  s.script_label = "sat_zm_rocket_trap_swtich_handle";
  fe[[f]](s, us, cf, (2480, -539, 33), (331.92, 263.9, 0.67), "cspf_0_auto9878994379062229902", undefined, "switch");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_rocket_trap_create_script";
  s.name = "rocket1";
  fe[[f]](s, us, cf, (2500.17, -496.36, 51), (0, 73.71, 0), "cspf_0_auto9878994379062229902", "cspf_0_auto2074944954386227119", "trap");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_rocket_trap_create_script";
  s.name = "rocket1_target_1";
  fe[[f]](s, us, cf, (1961.95, -389.72, 50.31), (0, 247.26, 0), "cspf_0_auto2074944954386227119", undefined, undefined, undefined, undefined, undefined, undefined, 100);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_rocket_trap_create_script";
  s.name = "rocket1_target_3";
  fe[[f]](s, us, cf, (2090.22, -110.48, 64.85), (0, 333.6, 0), "cspf_0_auto2074944954386227119", undefined, undefined, undefined, undefined, undefined, undefined, 60);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_rocket_trap_create_script";
  s.name = "rocket2_target_1";
  fe[[f]](s, us, cf, (1844.34, -681.15, 16.34), (0, 0, 0), "cspf_0_auto5264493837485679954", undefined, undefined, undefined, undefined, undefined, undefined, 70);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_rocket_trap_create_script";
  s.name = "rocket2_target_2";
  fe[[f]](s, us, cf, (1947.62, -789.03, 0.68), (0, 0, 0), "cspf_0_auto5264493837485679954", undefined, undefined, undefined, undefined, undefined, undefined, 120);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_rocket_trap_create_script";
  s.name = "rocket2_target_3";
  fe[[f]](s, us, cf, (2120.36, -798.8, 11.97), (0, 0, 0), "cspf_0_auto5264493837485679954", undefined, undefined, undefined, undefined, undefined, undefined, 100);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_rocket_trap_create_script";
  s.name = "rocket2_target_4";
  fe[[f]](s, us, cf, (2240.66, -807.96, 13.53), (0, 0, 0), "cspf_0_auto5264493837485679954", undefined, undefined, undefined, undefined, undefined, undefined, 80);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_rocket_trap_create_script";
  s.name = "rocket1_target_2";
  fe[[f]](s, us, cf, (2038.22, -275.48, 64.85), (0, 329.7, 0), "cspf_0_auto2074944954386227119", undefined, undefined, undefined, undefined, undefined, undefined, 100);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_rocket_trap_create_script";
  s.script_cost = "500";
  s.script_duration = "15";
  s.script_timeout = "60";
  fe[[f]](s, us, cf, (2470, -568, 0), (0, 0, 0), "rocket_trap_switch", "cspf_0_auto9878994379062229902", undefined, undefined, undefined, undefined, undefined, 80);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_rocket_trap_create_script";
  s.name = "rocket2";
  fe[[f]](s, us, cf, (1824.17, -131.36, 216), (0.04, 203.72, -0.36), "cspf_0_auto9878994379062229902", "cspf_0_auto5264493837485679954", "trap");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_ruby_rocket_trap_create_script");
}