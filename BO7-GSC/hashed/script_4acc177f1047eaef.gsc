/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4acc177f1047eaef.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_mantis_intel_create_script;

function private autoexec __init__system__() {
  system::register(#"zm_sat_mantis_intel_create_script", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_mantis_intel_create_script")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_mantis_intel_create_script")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_mantis_intel_create_script");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_mantis_intel_create_script");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_mantis_intel_create_script");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_mantis_intel_create_script");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_intel_create_script";
  s.script_string = "zmintel_sat_mantis_audiolog_2";
  fe[[f]](s, us, cf, (55236.3, -30565.7, 50.85), (0, 25.5, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_intel_create_script";
  s.script_string = "zmintel_sat_mantis_audiolog_1";
  fe[[f]](s, us, cf, (56199.9, -31517.3, 82.49), (337.29, 219.33, -25.06), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_intel_create_script";
  s.script_string = "zmintel_sat_mantis_audiolog_3";
  fe[[f]](s, us, cf, (79454.8, -31855.9, -82.05), (0, 110.2, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_intel_create_script";
  s.script_string = "zmintel_sat_mantis_audiolog_5";
  fe[[f]](s, us, cf, (76396.1, -32598.9, -57.12), (0, 330.6, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_intel_create_script";
  s.script_string = "zmintel_sat_mantis_audiolog_4";
  fe[[f]](s, us, cf, (55016.2, -30115.5, 48.29), (0, 114.8, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_intel_create_script";
  s.script_string = "zmintel_sat_mantis_audiolog_6";
  fe[[f]](s, us, cf, (54208.6, -32715.7, -91.74), (0, 110.2, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_intel_create_script";
  s.script_string = "zmintel_sat_mantis_document_1";
  fe[[f]](s, us, cf, (55391.8, -30321.6, -83.47), (359.3, 110.2, -0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_intel_create_script";
  s.script_string = "zmintel_sat_mantis_document_2";
  fe[[f]](s, us, cf, (78940.7, -31587.2, -86.56), (0, 275.5, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_intel_create_script";
  s.script_string = "zmintel_sat_mantis_document_3";
  fe[[f]](s, us, cf, (77690, -32046.7, -88.63), (89.9, 317.1, -179.8), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_intel_create_script";
  fe[[f]](s, us, cf, (76958, -29665, -102), (90, 0, -115), "chalk_d_2");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_intel_create_script";
  fe[[f]](s, us, cf, (54707, -31778.5, -96), (90, 326, -86), "chalk_d_3");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_intel_create_script";
  fe[[f]](s, us, cf, (78214, -30666, -71), (90, 0, -78), "chalk_d_4");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_intel_create_script";
  fe[[f]](s, us, cf, (57014, -31332, -104), (90, 0, -150), "chalk_d_1");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_mantis_intel_create_script");
}