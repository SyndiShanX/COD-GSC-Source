/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5652578d3cbe2e.gsc
********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_scarab_script_ncfdpedestal_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_scarab_script_ncfdpedestal_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_scarab_script_ncfdpedestal_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_scarab_script_ncfdpedestal_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_scarab_script_ncfdpedestal_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_scarab_script_ncfdpedestal_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_scarab_script_ncfdpedestal_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_scarab_script_ncfdpedestal_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_ncfdpedestal_cs";
  fe[[f]](s, us, cf, (-31.18, -1942.9, 1312), (0, 85.5, 0), "np_loc", undefined, "1");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_ncfdpedestal_cs";
  fe[[f]](s, us, cf, (-2290.07, 3803.16, 1608.12), (0, 316.8, 0), "np_loc", undefined, "20");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_ncfdpedestal_cs";
  fe[[f]](s, us, cf, (-5026.33, -2363.82, 1488.18), (0, 270.4, 0), "np_loc", undefined, "2");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_ncfdpedestal_cs";
  fe[[f]](s, us, cf, (-3414.5, 2437.43, 1584.32), (0, 0, 0), "np_loc", undefined, "3");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_ncfdpedestal_cs";
  fe[[f]](s, us, cf, (3007.69, 2172.96, 1638.05), (0, 45.3, 0), "np_loc", undefined, "4");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_ncfdpedestal_cs";
  fe[[f]](s, us, cf, (1320.03, 3216.09, 1855.68), (0, 0, 0), "np_loc", undefined, "5");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_ncfdpedestal_cs";
  fe[[f]](s, us, cf, (3597.54, 679.69, 1783.6), (0, 0, 0), "np_loc", undefined, "6");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_ncfdpedestal_cs";
  fe[[f]](s, us, cf, (-4827.83, 769.68, 1706.43), (0, 323.62, 0), "np_loc", undefined, "7");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_ncfdpedestal_cs";
  fe[[f]](s, us, cf, (30192.5, 31750.2, 1568), (0, 298.3, 0), "np_loc", undefined, "8");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_ncfdpedestal_cs";
  fe[[f]](s, us, cf, (3956.54, -1729.81, 1306.85), (0, 0, 0), "np_loc", undefined, "9");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_ncfdpedestal_cs";
  fe[[f]](s, us, cf, (-0.19, -1715.4, 974), (0, 89.5, 0), "np_loc", undefined, "10");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_ncfdpedestal_cs";
  fe[[f]](s, us, cf, (-32.19, 57.1, 1312), (0, 85.5, 0), "np_loc", undefined, "11");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_ncfdpedestal_cs";
  fe[[f]](s, us, cf, (-868.19, 1575.61, 1648.12), (0, 118.8, 0), "np_loc", undefined, "12");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_ncfdpedestal_cs";
  fe[[f]](s, us, cf, (2521.84, 3142.18, 1814), (0, 44.8, 0), "np_loc", undefined, "13");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_ncfdpedestal_cs";
  fe[[f]](s, us, cf, (2761.32, 711.65, 1686.2), (0, 74.8, 0), "np_loc", undefined, "14");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_ncfdpedestal_cs";
  fe[[f]](s, us, cf, (3762.93, -462.84, 1595), (0, 0, 0), "np_loc", undefined, "15");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_ncfdpedestal_cs";
  fe[[f]](s, us, cf, (-6291.94, -800.91, 1615.5), (0, 0, 0), "np_loc", undefined, "16");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_ncfdpedestal_cs";
  fe[[f]](s, us, cf, (-3978.5, 1607.43, 1512.32), (0, 45, 0), "np_loc", undefined, "17");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_ncfdpedestal_cs";
  fe[[f]](s, us, cf, (1661.44, 1877.61, 1678.9), (0, 264.8, 0), "np_loc", undefined, "18");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_ncfdpedestal_cs";
  fe[[f]](s, us, cf, (30239.5, 29627.2, 1569.03), (0, 59.89, 0), "np_loc", undefined, "19");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_scarab_script_ncfdpedestal_cs");
}