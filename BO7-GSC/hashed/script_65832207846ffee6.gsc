/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_65832207846ffee6.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_common;
#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace mp_sat_avalon_q1_ob_activity_harvester_orb_cs;

function private autoexec __init__system__() {
  system::register(#"mp_sat_avalon_q1_ob_activity_harvester_orb_cs", #"activity_common", &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
  activity_common::function_e1df676808c1d1e3(&function_4cd78e661617f3);
}

function main(unused, unused2) {
  if(utility::flag_exist("mp_sat_avalon_q1_ob_activity_harvester_orb_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("mp_sat_avalon_q1_ob_activity_harvester_orb_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "mp_sat_avalon_q1_ob_activity_harvester_orb_cs");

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

  s create_script_utility::cs_setup_arrays(us, "mp_sat_avalon_q1_ob_activity_harvester_orb_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "mp_sat_avalon_q1_ob_activity_harvester_orb_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q1_ob_activity_harvester_orb_cs";
  s.activity_bundle = "sat_activitydef_harvesterorb";
  s.name = "HARVESTERORB_Q1_GOLF";
  fe[[f]](s, "HARVESTERORB_Q1_GOLF", cf, (-27349.3, 44012.3, 1668.39), (0, 0, 0), undefined, undefined, "activity_nexus_variant", "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q1_ob_activity_harvester_orb_cs";
  s.activity_bundle = "sat_activitydef_harvesterorb";
  s.name = "HARVESTERORB_Q1_SUBURBS";
  fe[[f]](s, "HARVESTERORB_Q1_SUBURBS", cf, (-4976.64, 48358.9, 508.5), (0, 0, 0), undefined, undefined, "activity_nexus_variant", "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q1_ob_activity_harvester_orb_cs";
  s.activity_bundle = "sat_activitydef_harvesterorb";
  s.name = "HARVESTERORB_Q1_STADIUM";
  fe[[f]](s, "HARVESTERORB_Q1_STADIUM", cf, (-44503.9, 15255.7, 238.16), (0, 0, 0), undefined, undefined, "activity_nexus_variant", "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q1_ob_activity_harvester_orb_cs";
  s.activity_bundle = "sat_activitydef_harvesterorb";
  s.name = "HARVESTERORB_Q1_MANSION";
  fe[[f]](s, "HARVESTERORB_Q1_MANSION", cf, (-55014.9, 3064.7, 357.84), (0, 0, 0), undefined, undefined, "activity_nexus_variant", "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("mp_sat_avalon_q1_ob_activity_harvester_orb_cs");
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

function function_d4323822d7042e5a(var_4312b79c960726b6, fe, us, cf = "mp_sat_avalon_q1_ob_activity_harvester_orb_cs") {
  switch (var_4312b79c960726b6) {
    case #"hash_3f55ba7a91aee126":
      function_f3f618eb0845ff7e(fe, us, cf);
      break;
    case #"hash_df17f490f2b114d4":
      function_3b2c8b938869ff9c(fe, us, cf);
      break;
    case #"hash_ed5478836a5b725d":
      function_1dc994ae028d09c5(fe, us, cf);
      break;
    case #"hash_5a97c21ece27d033":
      function_5f0e1ebba935a22b(fe, us, cf);
      break;
  }
}

function function_f3f618eb0845ff7e(fe, us, cf) {
  f = &create_script_utility::strike_additem;
}

function function_3b2c8b938869ff9c(fe, us, cf) {
  f = &create_script_utility::strike_additem;
}

function function_1dc994ae028d09c5(fe, us, cf) {
  f = &create_script_utility::strike_additem;
}

function function_5f0e1ebba935a22b(fe, us, cf) {
  f = &create_script_utility::strike_additem;
}

function function_d9dd7965c51c95d1() {
  activityinstances = [];
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_activitydef_harvesterorb";
  var_881289d7987bc770.cf = "mp_sat_avalon_q1_ob_activity_harvester_orb_cs";
  var_881289d7987bc770.scriptstructorigin = (-27349.3, 44012.3, 1668.39);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [(-27349.3, 44012.3, 1668.39)];
  var_881289d7987bc770.var_31ce4477e3543d24 = [(0, 0, 0)];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [(0, 0, 0)];
  var_881289d7987bc770.locationradius = [1000];
  activityinstances["HARVESTERORB_Q1_GOLF"] = var_881289d7987bc770;
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_activitydef_harvesterorb";
  var_881289d7987bc770.cf = "mp_sat_avalon_q1_ob_activity_harvester_orb_cs";
  var_881289d7987bc770.scriptstructorigin = (-4976.64, 48358.9, 508.5);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [(-4976.64, 48358.9, 508.5)];
  var_881289d7987bc770.var_31ce4477e3543d24 = [(0, 0, 0)];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [(0, 0, 0)];
  var_881289d7987bc770.locationradius = [1000];
  activityinstances["HARVESTERORB_Q1_SUBURBS"] = var_881289d7987bc770;
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_activitydef_harvesterorb";
  var_881289d7987bc770.cf = "mp_sat_avalon_q1_ob_activity_harvester_orb_cs";
  var_881289d7987bc770.scriptstructorigin = (-44503.9, 15255.7, 238.16);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [(-44503.9, 15255.7, 238.16)];
  var_881289d7987bc770.var_31ce4477e3543d24 = [(0, 0, 0)];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [(0, 0, 0)];
  var_881289d7987bc770.locationradius = [1000];
  activityinstances["HARVESTERORB_Q1_STADIUM"] = var_881289d7987bc770;
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_activitydef_harvesterorb";
  var_881289d7987bc770.cf = "mp_sat_avalon_q1_ob_activity_harvester_orb_cs";
  var_881289d7987bc770.scriptstructorigin = (-55014.9, 3064.7, 357.84);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [(-55014.9, 3064.7, 357.84)];
  var_881289d7987bc770.var_31ce4477e3543d24 = [(0, 0, 0)];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [(0, 0, 0)];
  var_881289d7987bc770.locationradius = [1000];
  activityinstances["HARVESTERORB_Q1_MANSION"] = var_881289d7987bc770;
  return activityinstances;
}