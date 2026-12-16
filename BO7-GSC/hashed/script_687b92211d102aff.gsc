/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_687b92211d102aff.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_common;
#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace mp_sat_avalon_q2_ob_activity_cradle_vent_cs;

function private autoexec __init__system__() {
  system::register(#"mp_sat_avalon_q2_ob_activity_cradle_vent_cs", #"activity_common", &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("mp_sat_avalon_q2_ob_activity_cradle_vent_cs")) {
    return;
  }

  if(!create_script_utility::filter("mp_sat_avalon_q2_ob_activity_cradle_vent_cs")) {
    return;
  }

  activity_common::function_e1df676808c1d1e3(&function_4cd78e661617f3);
  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("mp_sat_avalon_q2_ob_activity_cradle_vent_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "mp_sat_avalon_q2_ob_activity_cradle_vent_cs");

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

  s create_script_utility::cs_setup_arrays(us, "mp_sat_avalon_q2_ob_activity_cradle_vent_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "mp_sat_avalon_q2_ob_activity_cradle_vent_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q2_ob_activity_cradle_vent_cs";
  s.activity_bundle = "sat_activitydefinition_cradle_vents";
  s.name = "CRADLE_VENTS_STABLE";
  fe[[f]](s, "CRADLE_VENTS_STABLE", cf, (33815.5, 47357.9, 1414.74), (0, 86, 0), "activity_nexus_variant", undefined, undefined, "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q2_ob_activity_cradle_vent_cs";
  fe[[f]](s, "CRADLE_VENTS_STABLE", cf, (33936.3, 47463.1, 1415.25), (0, 86, 0), "activity_nexus_spatial_zone", undefined, "join_radius", undefined, "activity_link", (0, 0, 0), (0, 0, 0), 2500);
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q2_ob_activity_cradle_vent_cs";
  s.activity_bundle = "sat_activitydefinition_cradle_vents";
  s.name = "CRADLE_VENTS_FIELD";
  fe[[f]](s, "CRADLE_VENTS_FIELD", cf, (3920.64, 40751.5, 464.37), (0, 164.6, 0), "activity_nexus_variant", undefined, undefined, "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q2_ob_activity_cradle_vent_cs";
  fe[[f]](s, "CRADLE_VENTS_FIELD", cf, (3801.39, 40844.7, 451.31), (0, 164.6, 0), "activity_nexus_spatial_zone", undefined, "join_radius", undefined, "activity_link", (0, 0, 0), (0, 0, 0), 2500);
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q2_ob_activity_cradle_vent_cs";
  s.activity_bundle = "sat_activitydefinition_cradle_vents";
  s.name = "CRADLE_VENTS_POLICE";
  fe[[f]](s, "CRADLE_VENTS_POLICE", cf, (1605.3, 25470.2, 502.59), (350.41, 282.82, -0.74), "activity_nexus_variant", undefined, undefined, "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q2_ob_activity_cradle_vent_cs";
  fe[[f]](s, "CRADLE_VENTS_POLICE", cf, (1578.87, 25324.7, 504.72), (350.41, 282.82, -0.74), "activity_nexus_spatial_zone", undefined, "join_radius", undefined, "activity_link", (0, 0, 0), (0, 0, 0), 2500);
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q2_ob_activity_cradle_vent_cs";
  s.activity_bundle = "sat_activitydefinition_cradle_vents";
  s.name = "CRADLE_VENTS_COLOSSEUM";
  fe[[f]](s, "CRADLE_VENTS_COLOSSEUM", cf, (47158.3, 19268.8, 282.76), (0, 296.9, 0), "activity_nexus_variant", undefined, undefined, "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q2_ob_activity_cradle_vent_cs";
  fe[[f]](s, "CRADLE_VENTS_COLOSSEUM", cf, (47108.7, 19116.6, 287.09), (0, 296.9, 0), "activity_nexus_spatial_zone", undefined, "join_radius", undefined, "activity_link", (0, 0, 0), (0, 0, 0), 2500);
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("mp_sat_avalon_q2_ob_activity_cradle_vent_cs");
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

function function_d4323822d7042e5a(var_4312b79c960726b6, fe, us, cf = "mp_sat_avalon_q2_ob_activity_cradle_vent_cs") {
  switch (var_4312b79c960726b6) {
    case #"hash_3a7e8de9e525b10d":
      function_a136f6bed94a5e65(fe, us, cf);
      break;
    case #"hash_eace2f85adf0874e":
      function_2bc5e6e73418c366(fe, us, cf);
      break;
    case #"hash_2c1bf74ad429c198":
      function_809e62ef5775ed90(fe, us, cf);
      break;
    case #"hash_2b41c39d0dbc3980":
      function_bbf12add1e0bbc78(fe, us, cf);
      break;
  }
}

function function_a136f6bed94a5e65(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q2_ob_activity_cradle_vent_cs";
  s.name = "power_core";
  fe[[f]](s, "CRADLE_VENTS_STABLE", cf, (33968.3, 47431.9, 1415.39), (0, 230.69, 0), "power_core", undefined, "CRADLE_VENTS_STABLE", undefined, undefined, (0, 0, 0), (0, 0, 0));
}

function function_2bc5e6e73418c366(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q2_ob_activity_cradle_vent_cs";
  s.name = "power_core";
  fe[[f]](s, "CRADLE_VENTS_FIELD", cf, (3838.3, 40869.9, 449.47), (354.4, 309.29, 0), "power_core", undefined, "CRADLE_VENTS_FIELD", undefined, undefined, (0, 0, 0), (0, 0, 0));
}

function function_809e62ef5775ed90(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q2_ob_activity_cradle_vent_cs";
  s.name = "power_core";
  fe[[f]](s, "CRADLE_VENTS_POLICE", cf, (1539.3, 25344.9, 503.33), (359.87, 67.82, -2.32), "power_core", undefined, "CRADLE_VENTS_POLICE", undefined, undefined, (0, 0, 0), (0, 0, 0));
}

function function_bbf12add1e0bbc78(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q2_ob_activity_cradle_vent_cs";
  s.name = "power_core";
  fe[[f]](s, "CRADLE_VENTS_COLOSSEUM", cf, (47065.2, 19126.9, 286.19), (0, 81.59, 0), "power_core", undefined, "CRADLE_VENTS_COLOSSEUM", undefined, undefined, (0, 0, 0), (0, 0, 0));
}

function function_d9dd7965c51c95d1() {
  activityinstances = [];
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_activitydefinition_cradle_vents";
  var_881289d7987bc770.cf = "mp_sat_avalon_q2_ob_activity_cradle_vent_cs";
  var_881289d7987bc770.scriptstructorigin = (33815.5, 47357.9, 1414.74);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [];
  var_881289d7987bc770.var_31ce4477e3543d24 = [];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [];
  var_881289d7987bc770.locationradius = [];
  activityinstances["CRADLE_VENTS_STABLE"] = var_881289d7987bc770;
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_activitydefinition_cradle_vents";
  var_881289d7987bc770.cf = "mp_sat_avalon_q2_ob_activity_cradle_vent_cs";
  var_881289d7987bc770.scriptstructorigin = (3920.64, 40751.5, 464.37);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [];
  var_881289d7987bc770.var_31ce4477e3543d24 = [];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [];
  var_881289d7987bc770.locationradius = [];
  activityinstances["CRADLE_VENTS_FIELD"] = var_881289d7987bc770;
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_activitydefinition_cradle_vents";
  var_881289d7987bc770.cf = "mp_sat_avalon_q2_ob_activity_cradle_vent_cs";
  var_881289d7987bc770.scriptstructorigin = (1605.3, 25470.2, 502.59);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [];
  var_881289d7987bc770.var_31ce4477e3543d24 = [];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [];
  var_881289d7987bc770.locationradius = [];
  activityinstances["CRADLE_VENTS_POLICE"] = var_881289d7987bc770;
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_activitydefinition_cradle_vents";
  var_881289d7987bc770.cf = "mp_sat_avalon_q2_ob_activity_cradle_vent_cs";
  var_881289d7987bc770.scriptstructorigin = (47158.3, 19268.8, 282.76);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [];
  var_881289d7987bc770.var_31ce4477e3543d24 = [];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [];
  var_881289d7987bc770.locationradius = [];
  activityinstances["CRADLE_VENTS_COLOSSEUM"] = var_881289d7987bc770;
  return activityinstances;
}