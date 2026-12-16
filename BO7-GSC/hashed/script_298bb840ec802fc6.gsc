/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_298bb840ec802fc6.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_common;
#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace mp_sat_avalon_q4_ob_activity_possessed_convoy_cs;

function private autoexec __init__system__() {
  system::register(#"mp_sat_avalon_q4_ob_activity_possessed_convoy_cs", #"activity_common", &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("mp_sat_avalon_q4_ob_activity_possessed_convoy_cs")) {
    return;
  }

  if(!create_script_utility::filter("mp_sat_avalon_q4_ob_activity_possessed_convoy_cs")) {
    return;
  }

  activity_common::function_e1df676808c1d1e3(&function_4cd78e661617f3);
  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("mp_sat_avalon_q4_ob_activity_possessed_convoy_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "mp_sat_avalon_q4_ob_activity_possessed_convoy_cs");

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

  s create_script_utility::cs_setup_arrays(us, "mp_sat_avalon_q4_ob_activity_possessed_convoy_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "mp_sat_avalon_q4_ob_activity_possessed_convoy_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q4_ob_activity_possessed_convoy_cs";
  s.name = "POSSESSED_CONVOY_Q4_MOUNTAIN_RANGE";
  fe[[f]](s, "POSSESSED_CONVOY_Q4_MOUNTAIN_RANGE", cf, (8778.85, -13248.5, 1885.11), (0, 15.53, 0), "activity_nexus_variant", undefined, undefined, "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q4_ob_activity_possessed_convoy_cs";
  fe[[f]](s, "POSSESSED_CONVOY_Q4_MOUNTAIN_RANGE", cf, (22255.2, -16590.8, 590.35), (0, 0, 0), "activity_nexus_spatial_zone", undefined, "OB_Spacer_Spatial_Zone", undefined, "activity_link", (0, 0, 0), (0, 0, 0), 50);
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q4_ob_activity_possessed_convoy_cs";
  fe[[f]](s, "POSSESSED_CONVOY_Q4_WATER_TREATMENT", cf, (59284.2, -22774.9, 2479.99), (0, 0, 0), "activity_nexus_spatial_zone", undefined, "OB_Spacer_Spatial_Zone", undefined, "activity_link", (0, 0, 0), (0, 0, 0), 50);
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q4_ob_activity_possessed_convoy_cs";
  s.name = "POSSESSED_CONVOY_Q4_WATER_TREATMENT";
  fe[[f]](s, "POSSESSED_CONVOY_Q4_WATER_TREATMENT", cf, (48786.1, -5535.75, 416.24), (0, 15.53, 0), "activity_nexus_variant", undefined, undefined, "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("mp_sat_avalon_q4_ob_activity_possessed_convoy_cs");
}

function function_4cd78e661617f3() {
  activityinfostruct = {};
  activityinfostruct.name = "REV_OB_POSSESSED_CONVOY";
  activityinfostruct.scriptbundle = "sat_activitydefinition_possessed_convoy";
  activityinfostruct.mainfunction = &main;
  activityinfostruct.var_934f068483ae4ddb = &function_d4323822d7042e5a;
  activityinfostruct.metadatafunction = &function_d9dd7965c51c95d1;
  return activityinfostruct;
}

function function_d4323822d7042e5a(var_4312b79c960726b6, fe, us, cf = "mp_sat_avalon_q4_ob_activity_possessed_convoy_cs") {
  switch (var_4312b79c960726b6) {
    case #"hash_c68f8bab9cb69a65":
      function_a146f3cd7a1fe8ed(fe, us, cf);
      break;
    case #"hash_afae2955810bb528":
      function_c1a055e1874c8080(fe, us, cf);
      break;
  }
}

function function_a146f3cd7a1fe8ed(fe, us, cf) {
  f = &create_script_utility::strike_additem;
}

function function_c1a055e1874c8080(fe, us, cf) {
  f = &create_script_utility::strike_additem;
}

function function_d9dd7965c51c95d1() {
  activityinstances = [];
  var_881289d7987bc770 = {};
  var_881289d7987bc770.cf = "mp_sat_avalon_q4_ob_activity_possessed_convoy_cs";
  var_881289d7987bc770.scriptstructorigin = (8778.85, -13248.5, 1885.11);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [];
  var_881289d7987bc770.var_31ce4477e3543d24 = [];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [];
  var_881289d7987bc770.locationradius = [];
  activityinstances["POSSESSED_CONVOY_Q4_MOUNTAIN_RANGE"] = var_881289d7987bc770;
  var_881289d7987bc770 = {};
  var_881289d7987bc770.cf = "mp_sat_avalon_q4_ob_activity_possessed_convoy_cs";
  var_881289d7987bc770.scriptstructorigin = (48786.1, -5535.75, 416.24);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [];
  var_881289d7987bc770.var_31ce4477e3543d24 = [];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [];
  var_881289d7987bc770.locationradius = [];
  activityinstances["POSSESSED_CONVOY_Q4_WATER_TREATMENT"] = var_881289d7987bc770;
  return activityinstances;
}