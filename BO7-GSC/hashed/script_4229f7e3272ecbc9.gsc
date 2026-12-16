/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4229f7e3272ecbc9.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_firefly_script_bullseye_ee_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_firefly_script_bullseye_ee_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_firefly_script_bullseye_ee_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_firefly_script_bullseye_ee_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_firefly_script_bullseye_ee_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_firefly_script_bullseye_ee_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_firefly_script_bullseye_ee_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_firefly_script_bullseye_ee_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_bullseye_ee_cs";
  fe[[f]](s, us, cf, (12358, 544, 1058), (0, 60, 0), "cspf_0_auto5431579010458976381", undefined, "static");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_bullseye_ee_cs";
  fe[[f]](s, us, cf, (12474, 3019, 1088), (0, 24, 0), undefined, undefined, "firefly_trophy_interact");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_bullseye_ee_cs";
  s.is_cs_model = 1;
  s.model = "sat_zm_axe_throwing_trophy_gold";
  s.var_8ef9cdfc2a34bab3 = "1";
  fe[[f]](s, us, cf, (12471, 3017, 1081.5), (0, 25.6, 1.1), undefined, undefined, "bullseye_ee_trophy");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_bullseye_ee_cs";
  fe[[f]](s, us, cf, (12274, 588, 1084), (0, 60, 0), undefined, "cspf_0_auto5431579010458976381", "bullseye_target_start");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_bullseye_ee_cs";
  fe[[f]](s, us, cf, (12318, 568, 1108), (0, 60, 0), "cspf_0_auto5431579010458976381", undefined, "static");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_bullseye_ee_cs";
  fe[[f]](s, us, cf, (12314, 564, 1020), (0, 60, 0), "cspf_0_auto5431579010458976381", undefined, "static");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_bullseye_ee_cs";
  fe[[f]](s, us, cf, (12288, 580, 1064), (0, 60, 0), "cspf_0_auto5431579010458976381", undefined, "static");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_bullseye_ee_cs";
  fe[[f]](s, us, cf, (12228, 602, 1078), (0, 60, 0), "cspf_0_auto5431579010458976381", undefined, "static");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_bullseye_ee_cs";
  fe[[f]](s, us, cf, (12234, 598, 1018), (0, 60, 0), "cspf_0_auto5431579010458976381", undefined, "static");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_bullseye_ee_cs";
  s.groupid = "Axe";
  fe[[f]](s, us, cf, (12814, 2749, 1059), (0, 285, 0), "combataxe_bullseye_ee_start");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_bullseye_ee_cs";
  fe[[f]](s, us, cf, (12600, 1412, 956), (0, 180.29, 0), "combataxe_bullseye_ee_respawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_bullseye_ee_cs";
  s.script_scenescriptbundle = "t10_zm_cosmic_bowling_openning_1p";
  fe[[f]](s, us, cf, (12304, 728, 1007), (0, 60, 0), "bullseye_mr_peek_dance_scene");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_bullseye_ee_cs";
  fe[[f]](s, us, cf, (12459, 861, 903.95), (0, 0, 0), "bullseye_reward_pos", undefined, undefined, undefined, undefined, undefined, undefined, 100);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_bullseye_ee_cs";
  fe[[f]](s, us, cf, (12815, 2744, 1052), (0, 195, 110.3), undefined, undefined, "bullseye_pickup_axe");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_firefly_script_bullseye_ee_cs");
}