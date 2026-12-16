/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4555c2fca57f1b6d.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_common;
#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace mp_sat_avalon_city_ob_activity_harvester_orb_cs;

function private autoexec __init__system__() {
  system::register(#"mp_sat_avalon_city_ob_activity_harvester_orb_cs", #"activity_common", &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
  activity_common::function_e1df676808c1d1e3(&function_4cd78e661617f3);
}

function main(unused, unused2) {
  if(utility::flag_exist("mp_sat_avalon_city_ob_activity_harvester_orb_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("mp_sat_avalon_city_ob_activity_harvester_orb_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "mp_sat_avalon_city_ob_activity_harvester_orb_cs");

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

  s create_script_utility::cs_setup_arrays(us, "mp_sat_avalon_city_ob_activity_harvester_orb_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "mp_sat_avalon_city_ob_activity_harvester_orb_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_city_ob_activity_harvester_orb_cs";
  s.activity_bundle = "sat_activitydef_harvesterorb";
  s.name = "HARVESTERORB_CITY_HIGHTOWN";
  fe[[f]](s, "HARVESTERORB_CITY_HIGHTOWN", cf, (-23349.9, 13321.7, 1322.42), (0, 0, 0), undefined, undefined, "activity_nexus_variant", "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_city_ob_activity_harvester_orb_cs";
  s.activity_bundle = "sat_activitydef_harvesterorb";
  s.name = "HARVESTERORB_CITY_LOWTOWN";
  fe[[f]](s, "HARVESTERORB_CITY_LOWTOWN", cf, (4592.1, 8664.7, 85.32), (0, 0, 0), undefined, undefined, "activity_nexus_variant", "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_city_ob_activity_harvester_orb_cs";
  s.activity_bundle = "sat_activitydef_harvesterorb";
  s.name = "HARVESTERORB_CITY_HIGHTTOWN_PARK";
  fe[[f]](s, "HARVESTERORB_CITY_HIGHTTOWN_PARK", cf, (-13534.9, -3651.3, 837.03), (0, 0, 0), undefined, undefined, "activity_nexus_variant", "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_city_ob_activity_harvester_orb_cs";
  s.activity_bundle = "sat_activitydef_harvesterorb";
  s.name = "HARVESTERORB_CITY_CLIFF";
  fe[[f]](s, "HARVESTERORB_CITY_CLIFF", cf, (3022.1, -7518.3, 1282), (0, 0, 0), undefined, undefined, "activity_nexus_variant", "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("mp_sat_avalon_city_ob_activity_harvester_orb_cs");
}

function function_4cd78e661617f3() {
  activityinfostruct = {};
  activityinfostruct.name = "REV_OB_HARVESTERORB";
  activityinfostruct.scriptbundle = "sat_activitydef_harvesterorb";
  activityinfostruct.mainfunction = &main;
  activityinfostruct.var_934f068483ae4ddb = &function_d4323822d7042e5a;
  activityinfostruct.metadatafunction = &function_d9dd7965c51c95d1;
  return activityinfostruct;
}

function function_d4323822d7042e5a(var_4312b79c960726b6, fe, us, cf = "mp_sat_avalon_city_ob_activity_harvester_orb_cs") {
  switch (var_4312b79c960726b6) {
    case #"hash_3c256faeb360c58d":
      function_efbf2b33c9360055(fe, us, cf);
      break;
    case #"hash_51b07680fa506071":
      function_f543ed18b6df6b79(fe, us, cf);
      break;
    case #"hash_53d2d47ae5c57fd0":
      function_2925b21270e8c4f8(fe, us, cf);
      break;
    case #"hash_25c321b8cc1dd8f1":
      function_9ac96613bf86d759(fe, us, cf);
      break;
  }
}

function function_efbf2b33c9360055(fe, us, cf) {
  f = &create_script_utility::strike_additem;
}

function function_f543ed18b6df6b79(fe, us, cf) {
  f = &create_script_utility::strike_additem;
}

function function_2925b21270e8c4f8(fe, us, cf) {
  f = &create_script_utility::strike_additem;
}

function function_9ac96613bf86d759(fe, us, cf) {
  f = &create_script_utility::strike_additem;
}

function function_d9dd7965c51c95d1() {
  activityinstances = [];
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_activitydef_harvesterorb";
  var_881289d7987bc770.cf = "mp_sat_avalon_city_ob_activity_harvester_orb_cs";
  var_881289d7987bc770.scriptstructorigin = (-23349.9, 13321.7, 1322.42);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [(-23349.9, 13321.7, 1322.42)];
  var_881289d7987bc770.var_31ce4477e3543d24 = [(0, 0, 0)];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [(0, 0, 0)];
  var_881289d7987bc770.locationradius = [1000];
  activityinstances["HARVESTERORB_CITY_HIGHTOWN"] = var_881289d7987bc770;
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_activitydef_harvesterorb";
  var_881289d7987bc770.cf = "mp_sat_avalon_city_ob_activity_harvester_orb_cs";
  var_881289d7987bc770.scriptstructorigin = (4592.1, 8664.7, 85.32);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [(4592.1, 8664.7, 85.32)];
  var_881289d7987bc770.var_31ce4477e3543d24 = [(0, 0, 0)];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [(0, 0, 0)];
  var_881289d7987bc770.locationradius = [1000];
  activityinstances["HARVESTERORB_CITY_LOWTOWN"] = var_881289d7987bc770;
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_activitydef_harvesterorb";
  var_881289d7987bc770.cf = "mp_sat_avalon_city_ob_activity_harvester_orb_cs";
  var_881289d7987bc770.scriptstructorigin = (-13534.9, -3651.3, 837.03);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [(-13534.9, -3651.3, 837.03)];
  var_881289d7987bc770.var_31ce4477e3543d24 = [(0, 0, 0)];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [(0, 0, 0)];
  var_881289d7987bc770.locationradius = [1000];
  activityinstances["HARVESTERORB_CITY_HIGHTTOWN_PARK"] = var_881289d7987bc770;
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_activitydef_harvesterorb";
  var_881289d7987bc770.cf = "mp_sat_avalon_city_ob_activity_harvester_orb_cs";
  var_881289d7987bc770.scriptstructorigin = (3022.1, -7518.3, 1282);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [(3022.1, -7518.3, 1282)];
  var_881289d7987bc770.var_31ce4477e3543d24 = [(0, 0, 0)];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [(0, 0, 0)];
  var_881289d7987bc770.locationradius = [1000];
  activityinstances["HARVESTERORB_CITY_CLIFF"] = var_881289d7987bc770;
  return activityinstances;
}