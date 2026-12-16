/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_39710e9606d8ace6.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_common;
#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace mp_sat_avalon_q3_ob_activity_suprise_shipment_cs;

function private autoexec __init__system__() {
  system::register(#"mp_sat_avalon_q3_ob_activity_suprise_shipment_cs", #"activity_common", &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("mp_sat_avalon_q3_ob_activity_suprise_shipment_cs")) {
    return;
  }

  if(!create_script_utility::filter("mp_sat_avalon_q3_ob_activity_suprise_shipment_cs")) {
    return;
  }

  activity_common::function_e1df676808c1d1e3(&function_4cd78e661617f3);
  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("mp_sat_avalon_q3_ob_activity_suprise_shipment_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "mp_sat_avalon_q3_ob_activity_suprise_shipment_cs");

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

  s create_script_utility::cs_setup_arrays(us, "mp_sat_avalon_q3_ob_activity_suprise_shipment_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "mp_sat_avalon_q3_ob_activity_suprise_shipment_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_suprise_shipment_cs";
  s.activity_bundle = "sat_ob_activitydefinition_surprise_shipment_whitebox";
  s.name = "SURPRISE_SHIPMENT_FORT_STORAGE";
  fe[[f]](s, "SURPRISE_SHIPMENT_FORT_STORAGE", cf, (-38970.2, -35779.4, 1016.36), (0, 270, 0), "activity_nexus_variant", undefined, undefined, "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_suprise_shipment_cs";
  s.activity_bundle = "sat_ob_activitydefinition_surprise_shipment_whitebox";
  s.name = "SURPRISE_SHIPMENT_SAM_SITE";
  fe[[f]](s, "SURPRISE_SHIPMENT_SAM_SITE", cf, (-31009.4, -19751, 234.12), (0, 270, 0), "activity_nexus_variant", undefined, undefined, "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_suprise_shipment_cs";
  s.activity_bundle = "sat_ob_activitydefinition_surprise_shipment_whitebox";
  s.name = "SURPRISE_SHIPMENT_BASE";
  fe[[f]](s, "SURPRISE_SHIPMENT_BASE", cf, (-19966.5, -41355.3, 352.24), (0, 180, 0), "activity_nexus_variant", undefined, undefined, "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_suprise_shipment_cs";
  s.activity_bundle = "sat_ob_activitydefinition_surprise_shipment_whitebox";
  s.name = "SURPRISE_SHIPMENT_PARKING_LOT";
  fe[[f]](s, "SURPRISE_SHIPMENT_PARKING_LOT", cf, (-22146.8, -31584.4, 433.07), (0, 90, 0), "activity_nexus_variant", undefined, undefined, "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("mp_sat_avalon_q3_ob_activity_suprise_shipment_cs");
}

function function_4cd78e661617f3() {
  activityinfostruct = {};
  activityinfostruct.name = "REV_OB_SURPRISE_SHIPMENT";
  activityinfostruct.scriptbundle = "sat_ob_activitydefinition_surprise_shipment";
  activityinfostruct.mainfunction = &main;
  activityinfostruct.var_934f068483ae4ddb = &function_d4323822d7042e5a;
  activityinfostruct.metadatafunction = &function_d9dd7965c51c95d1;
  return activityinfostruct;
}

function function_d4323822d7042e5a(var_4312b79c960726b6, fe, us, cf = "mp_sat_avalon_q3_ob_activity_suprise_shipment_cs") {
  switch (var_4312b79c960726b6) {
    case #"hash_7e05e0ceaf5b8e5":
      function_f7d6bac5b0ffd1bd(fe, us, cf);
      break;
    case #"hash_c0e48a51ae8ad63d":
      function_89dde9dd8c036fb5(fe, us, cf);
      break;
    case #"hash_c3fca2a0050a44bb":
      function_9ff54ec2a7b914c3(fe, us, cf);
      break;
    case #"hash_8be4b2583f253afa":
      function_6d468578ac8f992(fe, us, cf);
      break;
  }
}

function function_f7d6bac5b0ffd1bd(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_suprise_shipment_cs";
  s.name = "ability_crate";
  fe[[f]](s, "SURPRISE_SHIPMENT_FORT_STORAGE", cf, (-38831, -35900.9, 1023), (0, 271.84, 0), "ability_case_SURPRISE_SHIPMENT_FORT_STORAGE", undefined, undefined, undefined, undefined, (0, 0, 0), (0, 0, 0));
}

function function_89dde9dd8c036fb5(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_suprise_shipment_cs";
  s.name = "ability_crate";
  fe[[f]](s, "SURPRISE_SHIPMENT_SAM_SITE", cf, (-31174.7, -19796.1, 242.47), (0, 82.17, -0.98), "ability_case_SURPRISE_SHIPMENT_SAM_SITE", undefined, undefined, undefined, undefined, (0, 0, 0), (0, 0, 0));
}

function function_9ff54ec2a7b914c3(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_suprise_shipment_cs";
  s.name = "ability_crate";
  fe[[f]](s, "SURPRISE_SHIPMENT_BASE", cf, (-19880.6, -41636.3, 362.29), (0, 189.85, 0), "ability_case_SURPRISE_SHIPMENT_BASE", undefined, undefined, undefined, undefined, (0, 0, 0), (0, 0, 0));
}

function function_6d468578ac8f992(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_suprise_shipment_cs";
  s.name = "ability_crate";
  fe[[f]](s, "SURPRISE_SHIPMENT_PARKING_LOT", cf, (-21984.4, -32385.7, 440.12), (0, 181.42, 0), "ability_case_SURPRISE_SHIPMENT_PARKING_LOT", undefined, undefined, undefined, undefined, (0, 0, 0), (0, 0, 0));
}

function function_d9dd7965c51c95d1() {
  activityinstances = [];
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_ob_activitydefinition_surprise_shipment_whitebox";
  var_881289d7987bc770.cf = "mp_sat_avalon_q3_ob_activity_suprise_shipment_cs";
  var_881289d7987bc770.scriptstructorigin = (-38970.2, -35779.4, 1016.36);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [];
  var_881289d7987bc770.var_31ce4477e3543d24 = [];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [];
  var_881289d7987bc770.locationradius = [];
  activityinstances["SURPRISE_SHIPMENT_FORT_STORAGE"] = var_881289d7987bc770;
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_ob_activitydefinition_surprise_shipment_whitebox";
  var_881289d7987bc770.cf = "mp_sat_avalon_q3_ob_activity_suprise_shipment_cs";
  var_881289d7987bc770.scriptstructorigin = (-31009.4, -19751, 234.12);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [];
  var_881289d7987bc770.var_31ce4477e3543d24 = [];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [];
  var_881289d7987bc770.locationradius = [];
  activityinstances["SURPRISE_SHIPMENT_SAM_SITE"] = var_881289d7987bc770;
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_ob_activitydefinition_surprise_shipment_whitebox";
  var_881289d7987bc770.cf = "mp_sat_avalon_q3_ob_activity_suprise_shipment_cs";
  var_881289d7987bc770.scriptstructorigin = (-19966.5, -41355.3, 352.24);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [];
  var_881289d7987bc770.var_31ce4477e3543d24 = [];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [];
  var_881289d7987bc770.locationradius = [];
  activityinstances["SURPRISE_SHIPMENT_BASE"] = var_881289d7987bc770;
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_ob_activitydefinition_surprise_shipment_whitebox";
  var_881289d7987bc770.cf = "mp_sat_avalon_q3_ob_activity_suprise_shipment_cs";
  var_881289d7987bc770.scriptstructorigin = (-22146.8, -31584.4, 433.07);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [];
  var_881289d7987bc770.var_31ce4477e3543d24 = [];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [];
  var_881289d7987bc770.locationradius = [];
  activityinstances["SURPRISE_SHIPMENT_PARKING_LOT"] = var_881289d7987bc770;
  return activityinstances;
}