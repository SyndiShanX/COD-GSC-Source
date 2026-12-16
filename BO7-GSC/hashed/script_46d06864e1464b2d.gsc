/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_46d06864e1464b2d.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_common;
#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace mp_sat_avalon_quad_03_ob_activity_cradle_vents_cs;

function private autoexec __init__system__() {
  system::register(#"mp_sat_avalon_quad_03_ob_activity_cradle_vents_cs", #"activity_common", &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("mp_sat_avalon_quad_03_ob_activity_cradle_vents_cs")) {
    return;
  }

  if(!create_script_utility::filter("mp_sat_avalon_quad_03_ob_activity_cradle_vents_cs")) {
    return;
  }

  activity_common::function_e1df676808c1d1e3(&function_4cd78e661617f3);
  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("mp_sat_avalon_quad_03_ob_activity_cradle_vents_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "mp_sat_avalon_quad_03_ob_activity_cradle_vents_cs");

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

  s create_script_utility::cs_setup_arrays(us, "mp_sat_avalon_quad_03_ob_activity_cradle_vents_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "mp_sat_avalon_quad_03_ob_activity_cradle_vents_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_activity_cradle_vents_cs";
  fe[[f]](s, us, cf, (32, 0, -16), (0, 0, 0), "q3_cradle_vents_parent_cs");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_activity_cradle_vents_cs";
  s.activity_bundle = "sat_activitydefinition_cradle_vents";
  s.name = "CRADLE_VENTS_SMALL_ISLAND";
  fe[[f]](s, "CRADLE_VENTS_SMALL_ISLAND", cf, (-36319.4, -49449.7, 199.97), (0, 30, 0), "activity_nexus_variant", undefined, undefined, "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_activity_cradle_vents_cs";
  fe[[f]](s, "CRADLE_VENTS_SMALL_ISLAND", cf, (-36164.6, -49491, 199.97), (0, 30, 0), "activity_nexus_spatial_zone", undefined, "join_radius", undefined, "activity_link", (0, 0, 0), (0, 0, 0), 2500);
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_activity_cradle_vents_cs";
  s.activity_bundle = "sat_activitydefinition_cradle_vents";
  s.name = "CRADLE_VENTS_MILITARY_OUTPOST";
  fe[[f]](s, "CRADLE_VENTS_MILITARY_OUTPOST", cf, (-18644.1, -15564.1, 301.19), (0, 55, 0), "activity_nexus_variant", undefined, undefined, "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_activity_cradle_vents_cs";
  fe[[f]](s, "CRADLE_VENTS_MILITARY_OUTPOST", cf, (-18486.4, -15536.2, 301.07), (0, 55, 0), "activity_nexus_spatial_zone", undefined, "join_radius", undefined, "activity_link", (0, 0, 0), (0, 0, 0), 2500);
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_activity_cradle_vents_cs";
  s.activity_bundle = "sat_activitydefinition_cradle_vents";
  s.name = "CRADLE_VENTS_MI_TRAINING";
  fe[[f]](s, "CRADLE_VENTS_MI_TRAINING", cf, (-23511.5, -28508.1, 935.02), (0, 0, 0), "activity_nexus_variant", undefined, undefined, "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_activity_cradle_vents_cs";
  fe[[f]](s, "CRADLE_VENTS_MI_TRAINING", cf, (-23398.1, -28621.3, 937.15), (0, 0, 0), "activity_nexus_spatial_zone", undefined, "join_radius", undefined, "activity_link", (0, 0, 0), (0, 0, 0), 2500);
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("mp_sat_avalon_quad_03_ob_activity_cradle_vents_cs");
}

function function_4cd78e661617f3() {
  activityinfostruct = {};
  activityinfostruct.name = "REV_OB_CRADLE_VENTS";
  activityinfostruct.scriptbundle = "sat_activitydefinition_cradle_vents";
  activityinfostruct.mainfunction = &main;
  activityinfostruct.var_934f068483ae4ddb = &function_d4323822d7042e5a;
  activityinfostruct.metadatafunction = &function_d9dd7965c51c95d1;
  return activityinfostruct;
}

function function_d4323822d7042e5a(var_4312b79c960726b6, fe, us, cf = "mp_sat_avalon_quad_03_ob_activity_cradle_vents_cs") {
  switch (var_4312b79c960726b6) {
    case #"hash_dec85bdcbf610127":
      function_4c3a0a14417932ff(fe, us, cf);
      break;
    case #"hash_17c7df3802724708":
      function_579493ffd8dcdb10(fe, us, cf);
      break;
    case #"hash_573f237438cc1a13":
      function_8a2ef03799962d9b(fe, us, cf);
      break;
  }
}

function function_4c3a0a14417932ff(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_activity_cradle_vents_cs";
  s.name = "power_core";
  fe[[f]](s, "CRADLE_VENTS_SMALL_ISLAND", cf, (-36172.6, -49535, 199.97), (0, 174.69, 0), "power_core", undefined, "CRADLE_VENTS_SMALL_ISLAND", undefined, undefined, (0, 0, 0), (0, 0, 0));
}

function function_579493ffd8dcdb10(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_activity_cradle_vents_cs";
  s.name = "power_core";
  fe[[f]](s, "CRADLE_VENTS_MILITARY_OUTPOST", cf, (-18475, -15579.4, 301.62), (0, 199.69, 0), "power_core", undefined, "CRADLE_VENTS_MILITARY_OUTPOST", undefined, undefined, (0, 0, 0), (0, 0, 0));
}

function function_8a2ef03799962d9b(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_activity_cradle_vents_cs";
  s.name = "power_core";
  fe[[f]](s, "CRADLE_VENTS_MI_TRAINING", cf, (-23427, -28655.4, 937.35), (0, 144.69, 0), "power_core", undefined, "CRADLE_VENTS_MI_TRAINING", undefined, undefined, (0, 0, 0), (0, 0, 0));
}

function function_d9dd7965c51c95d1() {
  activityinstances = [];
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_activitydefinition_cradle_vents";
  var_881289d7987bc770.cf = "mp_sat_avalon_quad_03_ob_activity_cradle_vents_cs";
  var_881289d7987bc770.scriptstructorigin = (-36319.4, -49449.7, 199.97);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [];
  var_881289d7987bc770.var_31ce4477e3543d24 = [];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [];
  var_881289d7987bc770.locationradius = [];
  activityinstances["CRADLE_VENTS_SMALL_ISLAND"] = var_881289d7987bc770;
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_activitydefinition_cradle_vents";
  var_881289d7987bc770.cf = "mp_sat_avalon_quad_03_ob_activity_cradle_vents_cs";
  var_881289d7987bc770.scriptstructorigin = (-18644.1, -15564.1, 301.19);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [];
  var_881289d7987bc770.var_31ce4477e3543d24 = [];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [];
  var_881289d7987bc770.locationradius = [];
  activityinstances["CRADLE_VENTS_MILITARY_OUTPOST"] = var_881289d7987bc770;
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_activitydefinition_cradle_vents";
  var_881289d7987bc770.cf = "mp_sat_avalon_quad_03_ob_activity_cradle_vents_cs";
  var_881289d7987bc770.scriptstructorigin = (-23511.5, -28508.1, 935.02);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [];
  var_881289d7987bc770.var_31ce4477e3543d24 = [];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [];
  var_881289d7987bc770.locationradius = [];
  activityinstances["CRADLE_VENTS_MI_TRAINING"] = var_881289d7987bc770;
  return activityinstances;
}