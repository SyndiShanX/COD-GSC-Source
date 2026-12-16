/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7d17b45b7b78bbeb.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_locust_intel_create_script;

function private autoexec __init__system__() {
  system::register(#"zm_sat_locust_intel_create_script", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_locust_intel_create_script")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_locust_intel_create_script")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_locust_intel_create_script");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_locust_intel_create_script");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_locust_intel_create_script");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_locust_intel_create_script");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_intel_create_script";
  s.groupid = "audiologs";
  s.script_string = "zmintel_sat_locust_audiolog_2";
  fe[[f]](s, us, cf, (1358.25, 6038.92, 104.45), (0, 133, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_intel_create_script";
  s.groupid = "Documents";
  s.script_string = "zmintel_sat_locust_document_4";
  fe[[f]](s, us, cf, (3045.34, 3218.58, 215.88), (83.16, 50.78, -97.57), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_intel_create_script";
  s.groupid = "audiologs";
  s.script_string = "zmintel_sat_locust_audiolog_1";
  fe[[f]](s, us, cf, (4115.48, 600.36, 268.81), (0, 320.2, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_intel_create_script";
  s.groupid = "audiologs";
  s.script_string = "zmintel_sat_locust_audiolog_3";
  fe[[f]](s, us, cf, (3390.62, 390.73, 243.37), (0, 267.9, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_intel_create_script";
  s.groupid = "Documents";
  s.script_string = "zmintel_sat_locust_document_8";
  fe[[f]](s, us, cf, (7279.28, 1234.35, 1632.88), (88.41, 142.17, 1.97), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_intel_create_script";
  s.groupid = "Documents";
  s.script_string = "zmintel_sat_locust_document_7";
  fe[[f]](s, us, cf, (7256.86, 1472.14, 492.51), (0, 237.1, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_intel_create_script";
  s.groupid = "audiologs";
  s.script_string = "zmintel_sat_locust_audiolog_4";
  fe[[f]](s, us, cf, (2572.61, 3420.51, 101.64), (0, 240.1, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_intel_create_script";
  s.groupid = "audiologs";
  s.script_string = "zmintel_sat_locust_audiolog_9";
  fe[[f]](s, us, cf, (-30.64, 6119.72, 341.12), (0, 0, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_intel_create_script";
  s.groupid = "audiologs";
  s.script_string = "zmintel_sat_locust_audiolog_5";
  fe[[f]](s, us, cf, (-1650.89, 4706.13, 192.05), (0, 33, -1), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_intel_create_script";
  s.groupid = "Documents";
  fe[[f]](s, us, cf, (-1649.82, 5474.71, 484.95), (349.77, 341.29, -10.94), "p_vt_s");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_intel_create_script";
  s.groupid = "Documents";
  fe[[f]](s, us, cf, (-1789.06, 5654.66, 352.74), (0.02, 346.34, -0.26), "p_vt_l");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_intel_create_script";
  s.groupid = "Documents";
  s.script_string = "zmintel_sat_locust_document_3";
  fe[[f]](s, us, cf, (4183.14, 4482.93, 115.78), (0, 246.1, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_intel_create_script";
  s.groupid = "Documents";
  s.script_string = "zmintel_sat_locust_document_5";
  fe[[f]](s, us, cf, (1593.97, 6262.01, 248.75), (0, 213.3, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_intel_create_script";
  s.groupid = "Documents";
  s.script_string = "zmintel_sat_locust_document_2";
  fe[[f]](s, us, cf, (347.8, 2625.29, 84.14), (0, 0, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_intel_create_script";
  s.groupid = "Documents";
  s.script_string = "zmintel_sat_locust_document_1";
  fe[[f]](s, us, cf, (4354.48, 5872.72, 254.66), (6.51, 308.96, 2.21), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_intel_create_script";
  s.groupid = "artifacts";
  s.script_string = "zmintel_sat_locust_artifact_5";
  fe[[f]](s, us, cf, (-623.61, 5233.78, 360.76), (0, 119.6, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_locust_intel_create_script";
  s.groupid = "artifacts";
  s.script_string = "zmintel_sat_locust_artifact_4";
  fe[[f]](s, us, cf, (1201.93, 6334.48, 120.75), (0, 187, 0), undefined, undefined, "zombie_intel");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_locust_intel_create_script");
}