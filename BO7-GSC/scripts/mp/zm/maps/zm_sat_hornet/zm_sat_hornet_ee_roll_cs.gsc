/*************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_ee_roll_cs.gsc
*************************************************************************/

#using scripts\common\create_script_utility;
#using scripts\common\utility;

#namespace zm_sat_hornet_ee_roll_cs;

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_hornet_ee_roll_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_hornet_ee_roll_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_hornet_ee_roll_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_hornet_ee_roll_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_hornet_ee_roll_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_hornet_ee_roll_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_roll_cs";
  fe[[f]](s, us, cf, (3108, -20581, 418.32), (0, 76, 0), "gch_r_start");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_roll_cs";
  fe[[f]](s, us, cf, (3091.99, -20583.1, 428.32), (0, 76, 0), "gch_r_end");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_roll_cs";
  fe[[f]](s, us, cf, (3093, -20583, 420.32), (0, 76, 0), "gch_r_ctrl");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_roll_cs";
  fe[[f]](s, us, cf, (3123, -20595, 383), (0, 173.1, 0), "gch_bar");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_roll_cs";
  fe[[f]](s, us, cf, (3077, -20581, 433.32), (0, 353.1, 0), "gch_cam");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_roll_cs";
  s.groupid = "trail_path";
  fe[[f]](s, us, cf, (3000, -20704, 409.32), (0, 180, 0), "cspf_0_auto17323803074291568319", "cspf_0_auto745313670465178504");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_roll_cs";
  s.groupid = "trail_path";
  fe[[f]](s, us, cf, (3108, -20581, 417.32), (0, 180, 0), "gch_trail_path", "cspf_0_auto17323803074291568319");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_roll_cs";
  s.groupid = "trail_path";
  fe[[f]](s, us, cf, (2824, -20744, 468.32), (0, 180, 0), "cspf_0_auto745313670465178504", "cspf_0_auto12868552679632718854");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_roll_cs";
  s.groupid = "trail_path";
  fe[[f]](s, us, cf, (2581, -20690, 453.01), (357.48, 180.05, -1.19), "cspf_0_auto12868552679632718854", "cspf_0_auto5680303928471548103");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_ee_roll_cs";
  s.groupid = "trail_path";
  fe[[f]](s, us, cf, (2440, -20776, 417.4), (0, 0, 0), "cspf_0_auto5680303928471548103", "zone_second_bailey");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_hornet_ee_roll_cs");
}