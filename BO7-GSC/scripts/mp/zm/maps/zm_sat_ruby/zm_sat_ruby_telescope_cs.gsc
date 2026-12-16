/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_telescope_cs.gsc
***********************************************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_ruby_telescope_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_ruby_telescope_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_ruby_telescope_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_ruby_telescope_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_ruby_telescope_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_ruby_telescope_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_ruby_telescope_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_ruby_telescope_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_telescope_cs";
  s.name = "rh";
  fe[[f]](s, us, cf, (-1280.5, -253.5, 2.5), (319.45, 106.03, 66.14), "rh_kite_1");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_telescope_cs";
  s.var_7067db76cedf314a = "58";
  s.var_5ce1d2fbee77fb09 = "19";
  s.name = "telescope_target_pos";
  fe[[f]](s, us, cf, (-1268, -228.5, 43.75), (0, 0, 0), "telescope_target_positions", undefined, "no_sun");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_telescope_cs";
  s.name = "telescope_view";
  fe[[f]](s, us, cf, (-1200.5, -207.75, -70.75), (310, 180, -0), "telescope_view_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_telescope_cs";
  s.var_7067db76cedf314a = "52";
  s.var_5ce1d2fbee77fb09 = "57";
  s.name = "telescope_target_pos";
  fe[[f]](s, us, cf, (-1281.75, -191.75, 39), (313, 180, -0), "telescope_target_positions");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_telescope_cs";
  s.var_7067db76cedf314a = "53";
  s.var_5ce1d2fbee77fb09 = "08";
  s.name = "telescope_target_pos";
  fe[[f]](s, us, cf, (-1282.25, -220, 39.5), (313, 180, -0), "telescope_target_positions");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_telescope_cs";
  s.var_7067db76cedf314a = "46";
  s.var_5ce1d2fbee77fb09 = "01";
  s.name = "telescope_target_pos";
  fe[[f]](s, us, cf, (-1295, -211.25, 27.25), (313, 180, -0), "telescope_target_positions");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_telescope_cs";
  s.var_7067db76cedf314a = "57";
  s.var_5ce1d2fbee77fb09 = "29";
  s.name = "telescope_target_pos";
  fe[[f]](s, us, cf, (-1273.75, -202, 44.5), (313, 180, -0), "telescope_target_positions");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_telescope_cs";
  s.var_7067db76cedf314a = "45";
  s.var_5ce1d2fbee77fb09 = "28";
  s.name = "telescope_target_pos";
  fe[[f]](s, us, cf, (-1295.75, -196.5, 26.75), (313, 180, -0), "telescope_target_positions");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_telescope_cs";
  s.name = "rh";
  fe[[f]](s, us, cf, (-1256, -164.25, 37.5), (0, 0, 0), "rh_kite_2");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_telescope_cs";
  s.var_7067db76cedf314a = "47";
  s.var_5ce1d2fbee77fb09 = "31";
  s.name = "telescope_target_pos";
  fe[[f]](s, us, cf, (-1292.25, -219.5, 30.25), (313, 180, -0), "telescope_target_positions");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_telescope_cs";
  s.var_7067db76cedf314a = "51";
  s.var_5ce1d2fbee77fb09 = "59";
  s.name = "telescope_target_pos";
  fe[[f]](s, us, cf, (-1284.25, -196.5, 37.5), (313, 180, -0), "telescope_target_positions");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_telescope_cs";
  s.var_7067db76cedf314a = "42";
  s.var_5ce1d2fbee77fb09 = "25";
  s.name = "telescope_target_pos";
  fe[[f]](s, us, cf, (-1296, -235.75, 20.25), (0, 0, 0), "telescope_target_positions", undefined, "no_sun");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_telescope_cs";
  s.name = "jumpscare";
  fe[[f]](s, us, cf, (-1294.25, -238, 19), (358.56, 9.62, 4.03), "ruby_ee_js");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_telescope_cs";
  s.var_7067db76cedf314a = "42";
  s.var_5ce1d2fbee77fb09 = "23";
  s.name = "telescope_target_pos";
  fe[[f]](s, us, cf, (-1296, -178.5, 20.25), (0, 0, 0), "telescope_target_positions", undefined, "no_sun");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_telescope_cs";
  s.var_7067db76cedf314a = "58";
  s.var_5ce1d2fbee77fb09 = "22";
  s.name = "telescope_target_pos";
  fe[[f]](s, us, cf, (-1266.75, -186.5, 44.5), (0, 0, 0), "telescope_target_positions", undefined, "no_sun");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_telescope_cs";
  s.var_7067db76cedf314a = "57";
  s.var_5ce1d2fbee77fb09 = "05";
  s.name = "telescope_target_pos";
  fe[[f]](s, us, cf, (-1273.25, -222.5, 44), (313, 180, -0), "telescope_target_positions");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_telescope_cs";
  s.var_7067db76cedf314a = "46";
  s.var_5ce1d2fbee77fb09 = "10";
  s.name = "telescope_target_pos";
  fe[[f]](s, us, cf, (-1292.75, -229.5, 28), (313, 180, -0), "telescope_target_positions");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_telescope_cs";
  s.var_7067db76cedf314a = "48";
  s.var_5ce1d2fbee77fb09 = "31";
  s.name = "telescope_target_pos";
  fe[[f]](s, us, cf, (-1289.25, -185.5, 32.75), (313, 180, -0), "telescope_target_positions");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_telescope_cs";
  s.var_7067db76cedf314a = "53";
  s.var_5ce1d2fbee77fb09 = "19";
  s.name = "telescope_target_pos";
  fe[[f]](s, us, cf, (-1281.25, -228.25, 38.5), (313, 180, -0), "telescope_target_positions");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_telescope_cs";
  s.var_7067db76cedf314a = "55";
  s.var_5ce1d2fbee77fb09 = "21";
  s.name = "telescope_target_pos";
  fe[[f]](s, us, cf, (-1276.25, -189.5, 42), (313, 180, -0), "telescope_target_positions");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_telescope_cs";
  s.var_7067db76cedf314a = "57";
  s.var_5ce1d2fbee77fb09 = "41";
  s.name = "telescope_target_pos";
  fe[[f]](s, us, cf, (-1273.75, -211.25, 44.5), (313, 180, -0), "telescope_target_positions");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_ruby_telescope_cs");
}