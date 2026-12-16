/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7205ecdd81d5e6ae.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_common;
#using scripts\common\create_script_utility;
#using scripts\common\utility;

#namespace mp_saw_mechanics_dronehunt_bongo_cs;

function main(unused, unused2) {
  if(utility::flag_exist("mp_saw_mechanics_dronehunt_bongo_cs")) {
    return;
  }

  if(!create_script_utility::filter("mp_saw_mechanics_dronehunt_bongo_cs")) {
    return;
  }

  activity_common::function_e1df676808c1d1e3(&function_4cd78e661617f3);
  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("mp_saw_mechanics_dronehunt_bongo_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "mp_saw_mechanics_dronehunt_bongo_cs");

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

  s create_script_utility::cs_setup_arrays(us, "mp_saw_mechanics_dronehunt_bongo_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "mp_saw_mechanics_dronehunt_bongo_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_saw_mechanics_dronehunt_bongo_cs";
  s.activity_bundle = "saw_activity_bongo_drone_hunt";
  s.name = "BONGO_DEV";
  fe[[f]](s, "BONGO_DEV", cf, (-104, -336, -144), (0, 0, 0), undefined, undefined, undefined, "BONGO_DEV", undefined, (0, 0, 0), (0, 0, 0));
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("mp_saw_mechanics_dronehunt_bongo_cs");
}

function function_4cd78e661617f3() {
  activityinfostruct = {};
  activityinfostruct.mainfunction = &main;
  activityinfostruct.var_934f068483ae4ddb = &function_d4323822d7042e5a;
  activityinfostruct.metadatafunction = &function_d9dd7965c51c95d1;
  return activityinfostruct;
}

function function_d4323822d7042e5a(var_4312b79c960726b6, fe, us, cf = "mp_saw_mechanics_dronehunt_bongo_cs") {
  switch (var_4312b79c960726b6) {
    case #"hash_ee77f8230ec2bcc2":
      function_3e1007cd30dde0ea(fe, us, cf);
      break;
  }
}

function function_3e1007cd30dde0ea(fe, us, cf) {
  f = &create_script_utility::strike_additem;
}

function function_d9dd7965c51c95d1() {
  activityinstances = [];
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "saw_activity_bongo_drone_hunt";
  var_881289d7987bc770.cf = "mp_saw_mechanics_dronehunt_bongo_cs";
  var_881289d7987bc770.scriptstructorigin = (-104, -336, -144);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [];
  var_881289d7987bc770.var_31ce4477e3543d24 = [];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [];
  var_881289d7987bc770.locationradius = [];
  activityinstances["BONGO_DEV"] = var_881289d7987bc770;
  return activityinstances;
}