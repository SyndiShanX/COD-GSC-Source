/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_36ea95e3b3cfc2f8.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_locust_ee_big_mouth_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_locust_ee_big_mouth_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_locust_ee_big_mouth_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_locust_ee_big_mouth_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_locust_ee_big_mouth_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_locust_ee_big_mouth_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_locust_ee_big_mouth_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_locust_ee_big_mouth_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_big_mouth_cs";
  s.name = "soul_transfer_loc";
  fe[[f]](s, us, cf, (6052.31, 7252.86, 262.21), (0, 0, 0), "william_transfer", "cspf_0_auto15928469626961489871", undefined, undefined, undefined, undefined, undefined, 50);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_big_mouth_cs";
  fe[[f]](s, us, cf, (2948.03, 2840.69, 224.06), (0, 150, 0), "william_mount");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_big_mouth_cs";
  fe[[f]](s, us, cf, (5863.65, 7159.91, 262.12), (0, 135, 0), "william_deposit", "cspf_0_auto3224102874724000113", undefined, undefined, undefined, undefined, undefined, 70);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_big_mouth_cs";
  fe[[f]](s, us, cf, (6518.84, 2641.62, 176.15), (67, 240, 180), "william_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_big_mouth_cs";
  s.name = "soul_transfer_loc";
  fe[[f]](s, us, cf, (5458.22, 7278.66, 257.14), (0, 0, 0), "william_transfer", "cspf_0_auto5253085986840387634", undefined, undefined, undefined, undefined, undefined, 50);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_big_mouth_cs";
  s.name = "soul_transfer_loc";
  fe[[f]](s, us, cf, (6011.57, 6411.63, 275.17), (0, 0, 0), "william_transfer", "cspf_0_auto11508701687153682185", undefined, undefined, undefined, undefined, undefined, 70);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_big_mouth_cs";
  s.name = "attractor_slot";
  fe[[f]](s, us, cf, (6045.08, 6460.76, 272.31), (0, 0, 0), "cspf_0_auto11508701687153682185");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_big_mouth_cs";
  s.name = "attractor_slot";
  fe[[f]](s, us, cf, (5975.77, 6434.57, 268.05), (0, 0, 0), "cspf_0_auto11508701687153682185");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_big_mouth_cs";
  s.name = "attractor_slot";
  fe[[f]](s, us, cf, (6070.37, 7221.9, 262.21), (0, 0, 0), "cspf_0_auto15928469626961489871");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_big_mouth_cs";
  s.name = "attractor_slot";
  fe[[f]](s, us, cf, (6019.94, 7273.22, 262.21), (0, 0, 0), "cspf_0_auto15928469626961489871");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_big_mouth_cs";
  s.name = "attractor_slot";
  fe[[f]](s, us, cf, (5489.65, 7279.48, 257.14), (0, 0, 0), "cspf_0_auto5253085986840387634");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_big_mouth_cs";
  s.name = "attractor_slot";
  fe[[f]](s, us, cf, (5422.48, 7280.67, 262.43), (0, 0, 0), "cspf_0_auto5253085986840387634");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_big_mouth_cs";
  s.name = "attractor_slot";
  fe[[f]](s, us, cf, (5813.49, 7146.66, 234.98), (0, 0, 0), "cspf_0_auto3224102874724000113");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_ee_big_mouth_cs";
  s.name = "attractor_slot";
  fe[[f]](s, us, cf, (5846.03, 7111.79, 235.03), (0, 0, 0), "cspf_0_auto3224102874724000113");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_locust_ee_big_mouth_cs");
}