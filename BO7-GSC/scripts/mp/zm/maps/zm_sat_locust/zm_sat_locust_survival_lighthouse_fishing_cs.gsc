/*********************************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_survival_lighthouse_fishing_cs.gsc
*********************************************************************************************/

#using scripts\common\create_script_utility;
#using scripts\common\utility;

#namespace zm_sat_locust_survival_lighthouse_fishing_cs;

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_locust_survival_lighthouse_fishing_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_locust_survival_lighthouse_fishing_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_locust_survival_lighthouse_fishing_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_locust_survival_lighthouse_fishing_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_locust_survival_lighthouse_fishing_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_locust_survival_lighthouse_fishing_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_survival_lighthouse_fishing_cs";
  s.groupid = "rod_barrel";
  s.name = "fishing_pole_barrel";
  fe[[f]](s, us, cf, (5592, 1256, 104), (0, 308, 0), undefined, "cspf_0_auto11277629128357191683", "fishing_pole_barrel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_survival_lighthouse_fishing_cs";
  s.groupid = "rod_barrel";
  s.name = "barrel_rod_1";
  fe[[f]](s, us, cf, (5601.97, 1261.45, 107), (300.06, 45.41, -8.22), "cspf_0_auto11277629128357191683", undefined, "in_barrel_fishing_rod");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_survival_lighthouse_fishing_cs";
  s.groupid = "rod_barrel";
  s.name = "barrel_rod_4";
  fe[[f]](s, us, cf, (5596.27, 1252.03, 104), (341.39, 20.97, 0.22), "cspf_0_auto11277629128357191683", undefined, "in_barrel_fishing_rod");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_survival_lighthouse_fishing_cs";
  s.groupid = "rod_barrel";
  s.name = "barrel_rod_3";
  fe[[f]](s, us, cf, (5586.13, 1257.25, 105), (346.68, 13.86, -12.08), "cspf_0_auto11277629128357191683", undefined, "in_barrel_fishing_rod");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_survival_lighthouse_fishing_cs";
  s.groupid = "rod_barrel";
  s.name = "barrel_rod_1";
  fe[[f]](s, us, cf, (5595.23, 1247.14, 105), (332.35, 293.45, 4.27), "cspf_0_auto11277629128357191683", undefined, "in_barrel_fishing_rod");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_survival_lighthouse_fishing_cs";
  fe[[f]](s, us, cf, (0, 0, 0), (0, 0, 0));
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_locust_survival_lighthouse_fishing_cs");
}