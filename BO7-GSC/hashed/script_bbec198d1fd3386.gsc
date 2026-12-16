/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_bbec198d1fd3386.gsc
*********************************************/

#using scripts\common\activity_nexus\activity_common;
#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace mp_sat_avalon_city_ob_activity_scorpio_cs;

function private autoexec __init__system__() {
  system::register(#"mp_sat_avalon_city_ob_activity_scorpio_cs", #"activity_common", &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("mp_sat_avalon_city_ob_activity_scorpio_cs")) {
    return;
  }

  if(!create_script_utility::filter("mp_sat_avalon_city_ob_activity_scorpio_cs")) {
    return;
  }

  activity_common::function_e1df676808c1d1e3(&function_4cd78e661617f3);
  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("mp_sat_avalon_city_ob_activity_scorpio_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "mp_sat_avalon_city_ob_activity_scorpio_cs");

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

  s create_script_utility::cs_setup_arrays(us, "mp_sat_avalon_city_ob_activity_scorpio_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "mp_sat_avalon_city_ob_activity_scorpio_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_city_ob_activity_scorpio_cs";
  s.activity_bundle = "sat_activitydef_scorpio_unlock";
  s.name = "scorpio_unlock_path_01";
  fe[[f]](s, "scorpio_unlock_path_01", cf, (14741, -2880, 2033), (0, 0, 0), "activity_nexus_variant", undefined, undefined, "scorpio_activity_link_01");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_city_ob_activity_scorpio_cs";
  fe[[f]](s, "scorpio_unlock_path_01", cf, (14741, -2880, 2014), (0, 0, 0), "activity_nexus_spatial_zone", undefined, "Proximity_Join_Zone", undefined, "scorpio_activity_link_01", undefined, undefined, 800);
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_city_ob_activity_scorpio_cs";
  fe[[f]](s, "scorpio_unlock_path_01", cf, (14741, -2880, 2014), (0, 0, 0), "activity_nexus_spatial_zone", undefined, "Proximity_Abandon_Zone", undefined, "scorpio_activity_link_01", undefined, undefined, 1600);
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_city_ob_activity_scorpio_cs";
  s.activity_bundle = "sat_activitydef_scorpio_unlock";
  s.name = "scorpio_unlock_path_02";
  fe[[f]](s, "scorpio_unlock_path_02", cf, (59529, 25061, 939), (0, 0, 0), "activity_nexus_variant", undefined, undefined, "scorpio_activity_link_02");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_city_ob_activity_scorpio_cs";
  fe[[f]](s, "scorpio_unlock_path_02", cf, (59529, 25061, 920), (0, 0, 0), "activity_nexus_spatial_zone", undefined, "Proximity_Join_Zone", undefined, "scorpio_activity_link_02", undefined, undefined, 800);
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_city_ob_activity_scorpio_cs";
  fe[[f]](s, "scorpio_unlock_path_02", cf, (59529, 25061, 920), (0, 0, 0), "activity_nexus_spatial_zone", undefined, "Proximity_Abandon_Zone", undefined, "scorpio_activity_link_02", undefined, undefined, 1600);
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("mp_sat_avalon_city_ob_activity_scorpio_cs");
}

function function_4cd78e661617f3() {
  activityinfostruct = {};
  activityinfostruct.mainfunction = &main;
  activityinfostruct.var_934f068483ae4ddb = &function_d4323822d7042e5a;
  activityinfostruct.metadatafunction = &function_d9dd7965c51c95d1;
  return activityinfostruct;
}

function function_d4323822d7042e5a(var_4312b79c960726b6, fe, us, cf = "mp_sat_avalon_city_ob_activity_scorpio_cs") {
  switch (var_4312b79c960726b6) {
    case #"hash_9aad2031c3f457d7":
      function_4757c6367d8509bf(fe, us, cf);
      break;
    case #"hash_9aad2131c3f4596a":
      function_4757c7367d850bf2(fe, us, cf);
      break;
  }
}

function function_4757c6367d8509bf(fe, us, cf) {
  f = &create_script_utility::strike_additem;
}

function function_4757c7367d850bf2(fe, us, cf) {
  f = &create_script_utility::strike_additem;
}

function function_d9dd7965c51c95d1() {
  activityinstances = [];
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_activitydef_scorpio_unlock";
  var_881289d7987bc770.cf = "mp_sat_avalon_city_ob_activity_scorpio_cs";
  var_881289d7987bc770.scriptstructorigin = (14741, -2880, 2033);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [];
  var_881289d7987bc770.var_31ce4477e3543d24 = [];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [];
  var_881289d7987bc770.locationradius = [];
  activityinstances["scorpio_unlock_path_01"] = var_881289d7987bc770;
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_activitydef_scorpio_unlock";
  var_881289d7987bc770.cf = "mp_sat_avalon_city_ob_activity_scorpio_cs";
  var_881289d7987bc770.scriptstructorigin = (59529, 25061, 939);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [];
  var_881289d7987bc770.var_31ce4477e3543d24 = [];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [];
  var_881289d7987bc770.locationradius = [];
  activityinstances["scorpio_unlock_path_02"] = var_881289d7987bc770;
  return activityinstances;
}