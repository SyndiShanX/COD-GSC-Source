/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2f8750a821ab59a.gsc
*********************************************/

#using scripts\common\activity_nexus\activity_common;
#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace mp_sat_avalon_q2_ob_activity_hunt_squad_cs;

function private autoexec __init__system__() {
  system::register(#"mp_sat_avalon_q2_ob_activity_hunt_squad_cs", #"activity_common", &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("mp_sat_avalon_q2_ob_activity_hunt_squad_cs")) {
    return;
  }

  if(!create_script_utility::filter("mp_sat_avalon_q2_ob_activity_hunt_squad_cs")) {
    return;
  }

  activity_common::function_e1df676808c1d1e3(&function_4cd78e661617f3);
  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("mp_sat_avalon_q2_ob_activity_hunt_squad_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "mp_sat_avalon_q2_ob_activity_hunt_squad_cs");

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

  s create_script_utility::cs_setup_arrays(us, "mp_sat_avalon_q2_ob_activity_hunt_squad_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "mp_sat_avalon_q2_ob_activity_hunt_squad_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q2_ob_activity_hunt_squad_cs";
  s.activity_bundle = "sat_activitydef_hunt_squad_medium";
  s.name = "HUNT_SQUAD_MEDIUM";
  fe[[f]](s, "HUNT_SQUAD_MEDIUM", cf, (7408.22, 23931.3, 547.81), (0, 0, 0), "activity_nexus_variant", undefined, undefined, "activity_link", undefined, (0, 8, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q2_ob_activity_hunt_squad_cs";
  s.activity_bundle = "sat_activitydef_hunt_squad_hard";
  s.name = "HUNT_SQUAD_HARD";
  fe[[f]](s, "HUNT_SQUAD_HARD", cf, (7408.22, 23931.3, 547.81), (0, 0, 0), "activity_nexus_variant", undefined, undefined, "activity_link", undefined, (0, 8, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q2_ob_activity_hunt_squad_cs";
  s.activity_bundle = "sat_activitydef_hunt_squad_elite";
  s.name = "HUNT_SQUAD_ELITE";
  fe[[f]](s, "HUNT_SQUAD_ELITE", cf, (7408.22, 23931.3, 547.81), (0, 0, 0), "activity_nexus_variant", undefined, undefined, "activity_link", undefined, (0, 8, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q2_ob_activity_hunt_squad_cs";
  s.activity_bundle = "sat_activitydef_hunt_squad_easy";
  s.name = "HUNT_SQUAD_EASY";
  fe[[f]](s, "HUNT_SQUAD_EASY", cf, (7408.22, 23931.3, 547.81), (0, 0, 0), "activity_nexus_variant", undefined, undefined, "activity_link", undefined, (0, 8, 0), (0, 0, 0));
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("mp_sat_avalon_q2_ob_activity_hunt_squad_cs");
}

function function_4cd78e661617f3() {
  activityinfostruct = {};
  activityinfostruct.name = "REV_OB_HUNT_SQUAD";
  activityinfostruct.scriptbundle = "sat_activitydef_hunt_squad";
  activityinfostruct.mainfunction = &main;
  activityinfostruct.var_934f068483ae4ddb = &function_d4323822d7042e5a;
  activityinfostruct.metadatafunction = &function_d9dd7965c51c95d1;
  return activityinfostruct;
}

function function_d4323822d7042e5a(var_4312b79c960726b6, fe, us, cf = "mp_sat_avalon_q2_ob_activity_hunt_squad_cs") {
  switch (var_4312b79c960726b6) {
    case #"hash_c1bdd93a79fa145":
      function_752c3880b1a5663d(fe, us, cf);
      break;
    case #"hash_e4fb02047562e71f":
      function_3a3fb0cf87d8f737(fe, us, cf);
      break;
    case #"hash_390d25a0d9742d4d":
      function_1d23e7e8aaac8285(fe, us, cf);
      break;
    case #"hash_dd4f312323622680":
      function_b9f8eed0c9e40b98(fe, us, cf);
      break;
  }
}

function function_752c3880b1a5663d(fe, us, cf) {
  f = &create_script_utility::strike_additem;
}

function function_3a3fb0cf87d8f737(fe, us, cf) {
  f = &create_script_utility::strike_additem;
}

function function_1d23e7e8aaac8285(fe, us, cf) {
  f = &create_script_utility::strike_additem;
}

function function_b9f8eed0c9e40b98(fe, us, cf) {
  f = &create_script_utility::strike_additem;
}

function function_d9dd7965c51c95d1() {
  activityinstances = [];
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_activitydef_hunt_squad_medium";
  var_881289d7987bc770.cf = "mp_sat_avalon_q2_ob_activity_hunt_squad_cs";
  var_881289d7987bc770.scriptstructorigin = (7408.22, 23931.3, 547.81);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 8, 0);
  var_881289d7987bc770.locationorigin = [];
  var_881289d7987bc770.var_31ce4477e3543d24 = [];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [];
  var_881289d7987bc770.locationradius = [];
  activityinstances["HUNT_SQUAD_MEDIUM"] = var_881289d7987bc770;
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_activitydef_hunt_squad_hard";
  var_881289d7987bc770.cf = "mp_sat_avalon_q2_ob_activity_hunt_squad_cs";
  var_881289d7987bc770.scriptstructorigin = (7408.22, 23931.3, 547.81);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 8, 0);
  var_881289d7987bc770.locationorigin = [];
  var_881289d7987bc770.var_31ce4477e3543d24 = [];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [];
  var_881289d7987bc770.locationradius = [];
  activityinstances["HUNT_SQUAD_HARD"] = var_881289d7987bc770;
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_activitydef_hunt_squad_elite";
  var_881289d7987bc770.cf = "mp_sat_avalon_q2_ob_activity_hunt_squad_cs";
  var_881289d7987bc770.scriptstructorigin = (7408.22, 23931.3, 547.81);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 8, 0);
  var_881289d7987bc770.locationorigin = [];
  var_881289d7987bc770.var_31ce4477e3543d24 = [];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [];
  var_881289d7987bc770.locationradius = [];
  activityinstances["HUNT_SQUAD_ELITE"] = var_881289d7987bc770;
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_activitydef_hunt_squad_easy";
  var_881289d7987bc770.cf = "mp_sat_avalon_q2_ob_activity_hunt_squad_cs";
  var_881289d7987bc770.scriptstructorigin = (7408.22, 23931.3, 547.81);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 8, 0);
  var_881289d7987bc770.locationorigin = [];
  var_881289d7987bc770.var_31ce4477e3543d24 = [];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [];
  var_881289d7987bc770.locationradius = [];
  activityinstances["HUNT_SQUAD_EASY"] = var_881289d7987bc770;
  return activityinstances;
}