/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4cd4970c1f2cc5d4.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_common;
#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace mp_sat_avalon_q3_ob_contract_libra_mission_launch_cs;

function private autoexec __init__system__() {
  system::register(#"mp_sat_avalon_q3_ob_contract_libra_mission_launch_cs", #"activity_common", &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("mp_sat_avalon_q3_ob_contract_libra_mission_launch_cs")) {
    return;
  }

  if(!create_script_utility::filter("mp_sat_avalon_q3_ob_contract_libra_mission_launch_cs")) {
    return;
  }

  activity_common::function_e1df676808c1d1e3(&function_4cd78e661617f3);
  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("mp_sat_avalon_q3_ob_contract_libra_mission_launch_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "mp_sat_avalon_q3_ob_contract_libra_mission_launch_cs");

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

  s create_script_utility::cs_setup_arrays(us, "mp_sat_avalon_q3_ob_contract_libra_mission_launch_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "mp_sat_avalon_q3_ob_contract_libra_mission_launch_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_contract_libra_mission_launch_cs";
  s.activity_bundle = "sat_activitydef_contract_libra_mission_launch";
  s.name = "REV_OB_LIBRA_MISSION_LAUNCH";
  fe[[f]](s, "REV_OB_LIBRA_MISSION_LAUNCH", cf, (-49088.7, -14731.2, 47.47), (0, 0, 0), "activity_nexus_variant", undefined, undefined, "activity_link");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_contract_libra_mission_launch_cs";
  fe[[f]](s, "REV_OB_LIBRA_MISSION_LAUNCH", cf, (-49174, -15080, 44.39), (0, 0, 0), "activity_nexus_spatial_zone", undefined, "test_radii", undefined, "activity_link", undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_contract_libra_mission_launch_cs";
  fe[[f]](s, "REV_OB_LIBRA_MISSION_LAUNCH", cf, (-49085.4, -15386.5, 81.02), (270, 180, -90), "activity_nexus_instance_joiner", undefined, "REV_OB_LIBRA_MISSION_LAUNCH", undefined, "activity_link");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("mp_sat_avalon_q3_ob_contract_libra_mission_launch_cs");
}

function function_4cd78e661617f3() {
  activityinfostruct = {};
  activityinfostruct.mainfunction = &main;
  activityinfostruct.var_934f068483ae4ddb = &function_d4323822d7042e5a;
  activityinfostruct.metadatafunction = &function_d9dd7965c51c95d1;
  return activityinfostruct;
}

function function_d4323822d7042e5a(var_4312b79c960726b6, fe, us, cf = "mp_sat_avalon_q3_ob_contract_libra_mission_launch_cs") {
  switch (var_4312b79c960726b6) {
    case #"hash_c8452f811645b640":
      function_698eead374685658(fe, us, cf);
      break;
  }
}

function function_698eead374685658(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_contract_libra_mission_launch_cs";
  fe[[f]](s, "REV_OB_LIBRA_MISSION_LAUNCH", cf, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_contract_libra_mission_launch_cs";
  fe[[f]](s, "REV_OB_LIBRA_MISSION_LAUNCH", cf, (-49050.2, -15421.9, 28), (0, 107, 0), "libra_mission_launch_teleport");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_contract_libra_mission_launch_cs";
  fe[[f]](s, "REV_OB_LIBRA_MISSION_LAUNCH", cf, (-49004.3, -15407.9, 28), (0, 107, 0), "libra_mission_launch_teleport");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_contract_libra_mission_launch_cs";
  fe[[f]](s, "REV_OB_LIBRA_MISSION_LAUNCH", cf, (-49096.1, -15436, 28), (0, 107, 0), "libra_mission_launch_teleport");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_contract_libra_mission_launch_cs";
  fe[[f]](s, "REV_OB_LIBRA_MISSION_LAUNCH", cf, (-49142, -15450, 28), (0, 107, 0), "libra_mission_launch_teleport");
}

function function_d9dd7965c51c95d1() {
  activityinstances = [];
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_activitydef_contract_libra_mission_launch";
  var_881289d7987bc770.cf = "mp_sat_avalon_q3_ob_contract_libra_mission_launch_cs";
  var_881289d7987bc770.scriptstructorigin = (-49088.7, -14731.2, 47.47);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [];
  var_881289d7987bc770.var_31ce4477e3543d24 = [];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [];
  var_881289d7987bc770.locationradius = [];
  activityinstances["REV_OB_LIBRA_MISSION_LAUNCH"] = var_881289d7987bc770;
  return activityinstances;
}