/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_dc3d30fc6223a53.gsc
*********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_mantis_quest_ee_dblink_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_mantis_quest_ee_dblink_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_mantis_quest_ee_dblink_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_mantis_quest_ee_dblink_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_mantis_quest_ee_dblink_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_mantis_quest_ee_dblink_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_mantis_quest_ee_dblink_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_mantis_quest_ee_dblink_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_ee_dblink_cs";
  s.script_label = "m2";
  s.script_poi = "dmztest";
  fe[[f]](s, us, cf, (78205.8, -31326.2, -87.66), (0, 249.7, 0), "past", "cspf_0_auto14169780487724450918", "db_ee_m_loc_past");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_ee_dblink_cs";
  s.script_label = "m1";
  s.script_poi = "dmztest";
  fe[[f]](s, us, cf, (76813.1, -33433.6, -127.1), (0, 134.7, 0), undefined, "cspf_0_auto11515511605148953639", "db_ee_m_loc_past");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_ee_dblink_cs";
  s.script_label = "m1";
  s.script_poi = "dmztest";
  fe[[f]](s, us, cf, (53813.8, -31337.2, -124.51), (0, 93.21, 0), undefined, undefined, "db_ee_m_loc_future");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_ee_dblink_cs";
  s.script_poi = "dmztest";
  fe[[f]](s, us, cf, (78270.5, -31371.1, -113.51), (0, 323.6, 0), "cspf_0_auto14169780487724450918");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_ee_dblink_cs";
  s.script_poi = "dmztest";
  fe[[f]](s, us, cf, (76751.5, -33398.9, -116.84), (0, 310.1, 0), "cspf_0_auto11515511605148953639");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_ee_dblink_cs";
  s.script_label = "m3";
  s.script_poi = "dmztest";
  fe[[f]](s, us, cf, (53813.4, -31339.4, -124.67), (0, 95.8, 0), undefined, undefined, "db_ee_m_loc_future");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_ee_dblink_cs";
  s.script_label = "m4";
  s.script_poi = "dmztest";
  fe[[f]](s, us, cf, (53812.5, -31340.8, -124.21), (0, 97.54, 0), undefined, undefined, "db_ee_m_loc_future");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_ee_dblink_cs";
  s.script_label = "m2";
  s.script_poi = "dmztest";
  fe[[f]](s, us, cf, (53813.9, -31335.1, -122.7), (0, 95.26, 0), undefined, undefined, "db_ee_m_loc_future");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_ee_dblink_cs";
  s.script_label = "m3";
  s.script_poi = "dmztest";
  fe[[f]](s, us, cf, (76961.1, -30063.2, -120.96), (0, 108.5, 0), "past", "cspf_0_auto12330392192497876442", "db_ee_m_loc_past");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_ee_dblink_cs";
  s.script_poi = "dmztest";
  fe[[f]](s, us, cf, (76934.1, -29997.4, -115.61), (0, 118.7, 0), "cspf_0_auto12330392192497876442");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_ee_dblink_cs";
  s.script_label = "m4";
  s.script_poi = "dmztest";
  fe[[f]](s, us, cf, (77909, -32223.3, 86.43), (0, 137.6, 0), "past", "cspf_0_auto11382276242882596388", "db_ee_m_loc_past");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_ee_dblink_cs";
  s.script_poi = "dmztest";
  fe[[f]](s, us, cf, (77716.1, -32290.4, -113.51), (0, 323.6, 0), "cspf_0_auto11382276242882596388");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_mantis_quest_ee_dblink_cs");
}