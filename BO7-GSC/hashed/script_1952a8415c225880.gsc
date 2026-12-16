/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1952a8415c225880.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_locust_quest_mq_robot_locate_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_locust_quest_mq_robot_locate_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_locust_quest_mq_robot_locate_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_locust_quest_mq_robot_locate_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_locust_quest_mq_robot_locate_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_locust_quest_mq_robot_locate_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_locust_quest_mq_robot_locate_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_locust_quest_mq_robot_locate_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  s.groupid = "Pyres - E";
  fe[[f]](s, us, cf, (5585.06, 5483.59, 194.63), (0, 0, 0), "quest_mq_pyre", undefined, "e");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  s.groupid = "Pyres - NE";
  fe[[f]](s, us, cf, (5665.91, 7459.18, 265.28), (0, 0, 0), "quest_mq_pyre", undefined, "ne");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  s.groupid = "Pyres - NW";
  fe[[f]](s, us, cf, (-1597.49, 7792.78, 283.85), (0, 0, 0), "quest_mq_pyre", undefined, "nw");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  s.script_radius = int(53);
  fe[[f]](s, us, cf, (5351.29, 3928.29, 153.79), (0, 0, 0), "mqlo_ha_fi", "cspf_0_auto11819280120952327644");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  s.script_radius = int(48);
  fe[[f]](s, us, cf, (4940, 6885, 323.25), (0, 90, 0), "mqlo_pe_lo", undefined, undefined, undefined, undefined, undefined, undefined, 48);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  s.groupid = "Pyres - S";
  fe[[f]](s, us, cf, (3407.94, -875.87, 381.64), (0, 0, 0), "quest_mq_pyre", undefined, "s");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  s.groupid = "Pyres - N";
  fe[[f]](s, us, cf, (4531.17, 7260.28, 311.84), (0, 0, 0), "quest_mq_pyre", undefined, "n");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  s.groupid = "Pyres - SE";
  fe[[f]](s, us, cf, (5328.59, 4573.17, 90.24), (0, 0, 0), "quest_mq_pyre", undefined, "se");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  s.groupid = "Pyres - W";
  fe[[f]](s, us, cf, (259.95, 5360.15, 70.9), (0, 0, 0), "quest_mq_pyre", undefined, "w");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  fe[[f]](s, us, cf, (-898.91, 7855.43, 328.95), (1.56, 337.92, -5.11), "mqlo_ss_dr");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  s.script_animation = "spawn";
  fe[[f]](s, us, cf, (5588.09, 3925.01, 167), (0, 180, 0), "mqlo_hv_sp");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  s.script_radius = int(53);
  fe[[f]](s, us, cf, (5350.29, 3928.29, 195.79), (0, 0, 0), "cspf_0_auto11819280120952327644");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  s.groupid = "Pyres - SW";
  fe[[f]](s, us, cf, (933.3, 973.44, 224), (0, 0, 0), "quest_mq_pyre", undefined, "sw");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  fe[[f]](s, us, cf, (4905.4, 7041.45, 522.11), (0, 270, 0), "mq_locate_wall");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  fe[[f]](s, us, cf, (4939.95, 6885.61, 320.15), (0, 0, 0), "mqlo_di_lo");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  s.groupid = "Church Candles";
  s.script_radius = int(128);
  fe[[f]](s, us, cf, (4695, 7000, 360), (0, 330.4, 0), "mq_locate_candle", undefined, undefined, undefined, undefined, undefined, undefined, 128);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  s.groupid = "Church Candles";
  s.script_radius = int(128);
  fe[[f]](s, us, cf, (5014, 7008, 336), (0, 178.8, 0), "mq_locate_candle", undefined, undefined, undefined, undefined, undefined, undefined, 128);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  s.groupid = "Church Candles";
  s.script_radius = int(128);
  fe[[f]](s, us, cf, (5185, 6755, 360), (0, 112.8, 0), "mq_locate_candle", undefined, undefined, undefined, undefined, undefined, undefined, 128);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  s.groupid = "Church Candles";
  s.script_radius = int(128);
  fe[[f]](s, us, cf, (4697, 6752, 360), (0, 37.5, 0), "mq_locate_candle", undefined, undefined, undefined, undefined, undefined, undefined, 128);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  s.groupid = "dmqlo_do_blo";
  fe[[f]](s, us, cf, (4846, 4218, 144), (0, 90, 0), "mqlo_do_blo");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  fe[[f]](s, us, cf, (4940, 6885, 1550), (180, 0, 0), "mqlo_co_lo");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  fe[[f]](s, us, cf, (9221.74, 24704.6, 5813.32), (0, 0, 0), "mq_vi_la");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  s.groupid = "mqlo_do_blo";
  fe[[f]](s, us, cf, (4259, 3927, 152), (0, 180, 0), "mqlo_do_blo");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  s.groupid = "mqlo_do_blo";
  fe[[f]](s, us, cf, (5020, 3636, 191), (0, 270, 0), "mqlo_do_blo");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  s.groupid = "mqlo_do_blo";
  fe[[f]](s, us, cf, (5680, 3665.5, 145), (0, 0, 0), "mqlo_do_blo");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  s.groupid = "mqlo_do_blo";
  fe[[f]](s, us, cf, (5355, 4219, 167), (0, 90, 0), "mqlo_do_blo");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_quest_mq_robot_locate_cs";
  s.groupid = "mqlo_do_blo";
  fe[[f]](s, us, cf, (5775, 4089.5, 153), (0, 90, 0), "mqlo_do_blo");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_locust_quest_mq_robot_locate_cs");
}