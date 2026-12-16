/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_11e4609a8823eca5.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_common;
#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace mp_sat_avalon_quad_04_ob_convoy_cs;

function private autoexec __init__system__() {
  system::register(#"mp_sat_avalon_quad_04_ob_convoy_cs", #"activity_common", &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("mp_sat_avalon_quad_04_ob_convoy_cs")) {
    return;
  }

  if(!create_script_utility::filter("mp_sat_avalon_quad_04_ob_convoy_cs")) {
    return;
  }

  activity_common::function_e1df676808c1d1e3(&function_4cd78e661617f3);
  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("mp_sat_avalon_quad_04_ob_convoy_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "mp_sat_avalon_quad_04_ob_convoy_cs");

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

  s create_script_utility::cs_setup_arrays(us, "mp_sat_avalon_quad_04_ob_convoy_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "mp_sat_avalon_quad_04_ob_convoy_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_04_ob_convoy_cs";
  fe[[f]](s, "ARMORED_CONVOY_Q4_SHIP_YARD", cf, (27057.9, -47224.2, 207.67), (0, 0, 0), "activity_nexus_spatial_zone", undefined, "OB_Spacer_Spatial_Zone", undefined, "activity_link", (0, 0, 0), (0, 0, 0), 50);
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_04_ob_convoy_cs";
  s.name = "ARMORED_CONVOY_Q4_SHIP_YARD";
  fe[[f]](s, "ARMORED_CONVOY_Q4_SHIP_YARD", cf, (27656.4, -47187.4, 207.18), (359.83, 0, -0.28), undefined, undefined, "activity_nexus_variant", "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_04_ob_convoy_cs";
  s.name = "ARMORED_CONVOY_Q4_CONSTRUCTION_SILOS";
  fe[[f]](s, "ARMORED_CONVOY_Q4_CONSTRUCTION_SILOS", cf, (48360.5, -5774.17, 358.61), (0, 0, 0), undefined, undefined, "activity_nexus_variant", "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_04_ob_convoy_cs";
  fe[[f]](s, "ARMORED_CONVOY_Q4_CONSTRUCTION_SILOS", cf, (59284.2, -22774.9, 2479.99), (0, 0, 0), "activity_nexus_spatial_zone", undefined, "OB_Spacer_Spatial_Zone", undefined, "activity_link", (0, 0, 0), (0, 0, 0), 50);
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_04_ob_convoy_cs";
  fe[[f]](s, "ARMORED_CONVOY_Q4_MOUNTAIN_RANGE", cf, (22255.2, -16590.8, 590.35), (0, 0, 0), "activity_nexus_spatial_zone", undefined, "OB_Spacer_Spatial_Zone", undefined, "activity_link", (0, 0, 0), (0, 0, 0), 50);
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_04_ob_convoy_cs";
  s.name = "ARMORED_CONVOY_Q4_MOUNTAIN_RANGE";
  fe[[f]](s, "ARMORED_CONVOY_Q4_MOUNTAIN_RANGE", cf, (22240.4, -16901.4, 561.55), (0, 0, 0), "activity_nexus_variant", undefined, undefined, "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("mp_sat_avalon_quad_04_ob_convoy_cs");
}

function function_4cd78e661617f3() {
  activityinfostruct = {};
  activityinfostruct.name = "REV_OB_ARMORED_CONVOY";
  activityinfostruct.scriptbundle = "sat_activitydefinition_armoredconvoy";
  activityinfostruct.mainfunction = &main;
  activityinfostruct.var_934f068483ae4ddb = &function_d4323822d7042e5a;
  activityinfostruct.metadatafunction = &function_d9dd7965c51c95d1;
  return activityinfostruct;
}

function function_d4323822d7042e5a(var_4312b79c960726b6, fe, us, cf = "mp_sat_avalon_quad_04_ob_convoy_cs") {
  switch (var_4312b79c960726b6) {
    case #"hash_e5b99a056183e3e8":
      function_c49a6a0293358e0(fe, us, cf);
      break;
    case #"hash_351cacdd05553be5":
      function_c6f0a0f8c5f55f1d(fe, us, cf);
      break;
    case #"hash_ecccdad6b02bf454":
      function_866cc51b94c43f8c(fe, us, cf);
      break;
  }
}

function function_c49a6a0293358e0(fe, us, cf) {
  f = &create_script_utility::strike_additem;
}

function function_c6f0a0f8c5f55f1d(fe, us, cf) {
  f = &create_script_utility::strike_additem;
}

function function_866cc51b94c43f8c(fe, us, cf) {
  f = &create_script_utility::strike_additem;
}

function function_d9dd7965c51c95d1() {
  activityinstances = [];
  var_881289d7987bc770 = {};
  var_881289d7987bc770.cf = "mp_sat_avalon_quad_04_ob_convoy_cs";
  var_881289d7987bc770.scriptstructorigin = (27656.4, -47187.4, 207.18);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [];
  var_881289d7987bc770.var_31ce4477e3543d24 = [];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [];
  var_881289d7987bc770.locationradius = [];
  activityinstances["ARMORED_CONVOY_Q4_SHIP_YARD"] = var_881289d7987bc770;
  var_881289d7987bc770 = {};
  var_881289d7987bc770.cf = "mp_sat_avalon_quad_04_ob_convoy_cs";
  var_881289d7987bc770.scriptstructorigin = (48360.5, -5774.17, 358.61);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [];
  var_881289d7987bc770.var_31ce4477e3543d24 = [];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [];
  var_881289d7987bc770.locationradius = [];
  activityinstances["ARMORED_CONVOY_Q4_CONSTRUCTION_SILOS"] = var_881289d7987bc770;
  var_881289d7987bc770 = {};
  var_881289d7987bc770.cf = "mp_sat_avalon_quad_04_ob_convoy_cs";
  var_881289d7987bc770.scriptstructorigin = (22240.4, -16901.4, 561.55);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [];
  var_881289d7987bc770.var_31ce4477e3543d24 = [];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [];
  var_881289d7987bc770.locationradius = [];
  activityinstances["ARMORED_CONVOY_Q4_MOUNTAIN_RANGE"] = var_881289d7987bc770;
  return activityinstances;
}