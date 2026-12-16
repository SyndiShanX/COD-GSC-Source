/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_673ed437de3aa2f8.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_scarab_ee_anvil_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_scarab_ee_anvil_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_scarab_ee_anvil_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_scarab_ee_anvil_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_scarab_ee_anvil_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_scarab_ee_anvil_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_scarab_ee_anvil_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_scarab_ee_anvil_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_ee_anvil_cs";
  fe[[f]](s, us, cf, (3288.54, 2444.47, 2330.58), (0, 316.96, 0.83), undefined, undefined, "ee_anvil_offer_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_ee_anvil_cs";
  fe[[f]](s, us, cf, (3268.62, 2511.54, 2276.99), (0, 43.55, 0), undefined, undefined, "ee_anvil_reward_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_ee_anvil_cs";
  fe[[f]](s, us, cf, (3341.38, 2481.33, 2276.98), (0, 43.55, 0), undefined, undefined, "ee_anvil_reward_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_ee_anvil_cs";
  fe[[f]](s, us, cf, (3298.37, 2489.64, 2276.99), (0, 43.55, 0), undefined, undefined, "ee_anvil_reward_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_ee_anvil_cs";
  fe[[f]](s, us, cf, (3371.16, 2495.69, 2276.99), (0, 43.55, 0), undefined, undefined, "ee_anvil_reward_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_ee_anvil_cs";
  fe[[f]](s, us, cf, (3328.82, 2459.55, 2276.99), (0, 43.55, 0), undefined, undefined, "ee_anvil_reward_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_ee_anvil_cs";
  fe[[f]](s, us, cf, (3314.58, 2523.81, 2276.99), (0, 43.55, 0), undefined, undefined, "ee_anvil_reward_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_ee_anvil_cs";
  fe[[f]](s, us, cf, (3327.84, 2501.11, 2276.99), (0, 43.55, 0), undefined, undefined, "ee_anvil_reward_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_ee_anvil_cs";
  fe[[f]](s, us, cf, (3361.02, 2429.01, 2276.99), (0, 49.69, 0), undefined, undefined, "ee_anvil_reward_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_ee_anvil_cs";
  fe[[f]](s, us, cf, (3286.9, 2445.42, 2328), (0, 316.96, -0.88), undefined, undefined, "ee_anvil_gunlet_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_ee_anvil_cs";
  fe[[f]](s, us, cf, (3367.15, 2460.41, 2276.98), (0, 43.55, 0), undefined, undefined, "ee_anvil_reward_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_ee_anvil_cs";
  fe[[f]](s, us, cf, (3349.04, 2526.65, 2276.99), (0, 43.55, 0), undefined, undefined, "ee_anvil_reward_loc");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_scarab_ee_anvil_cs");
}