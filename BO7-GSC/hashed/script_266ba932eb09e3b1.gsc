/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_266ba932eb09e3b1.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_common;
#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace mp_sat_avalon_q3_ob_activity_cradle_convergence_cs;

function private autoexec __init__system__() {
  system::register(#"mp_sat_avalon_q3_ob_activity_cradle_convergence_cs", #"activity_common", &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("mp_sat_avalon_q3_ob_activity_cradle_convergence_cs")) {
    return;
  }

  if(!create_script_utility::filter("mp_sat_avalon_q3_ob_activity_cradle_convergence_cs")) {
    return;
  }

  activity_common::function_e1df676808c1d1e3(&function_4cd78e661617f3);
  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("mp_sat_avalon_q3_ob_activity_cradle_convergence_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs");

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

  s create_script_utility::cs_setup_arrays(us, "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.activity_bundle = "sat_activitydef_global_activity_poi_boss";
  s.name = "POI_BOSS_LISTENING_POST";
  fe[[f]](s, "POI_BOSS_LISTENING_POST", cf, (-21142.5, -46243, 382.71), (0, 190, 0), "activity_nexus_variant", "activity_nexus_variant", undefined, "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  fe[[f]](s, "POI_BOSS_LISTENING_POST", cf, (-22310.8, -43207.8, 355.58), (0, 0, 0), "activity_nexus_spatial_zone", undefined, "Awareness_Zone", undefined, "activity_link", (0, 0, 0), (0, 0, 0), 5500);
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.activity_bundle = "sat_activitydef_global_activity_poi_boss";
  s.name = "POI_BOSS_FORT";
  fe[[f]](s, "POI_BOSS_FORT", cf, (-36110.3, -44564.3, 495.57), (0, 93.7, 0), "activity_nexus_variant", "activity_nexus_variant", undefined, "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  fe[[f]](s, "POI_BOSS_FORT", cf, (-37729.8, -41923, 726.8), (0, 0, 0), "activity_nexus_spatial_zone", undefined, "Awareness_Zone", undefined, "activity_link", (0, 0, 0), (0, 0, 0), 4500);
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("mp_sat_avalon_q3_ob_activity_cradle_convergence_cs");
}

function function_4cd78e661617f3() {
  activityinfostruct = {};
  activityinfostruct.name = "REV_OB_POI_BOSS";
  activityinfostruct.scriptbundle = "sat_activitydef_global_activity_poi_boss";
  activityinfostruct.mainfunction = &main;
  activityinfostruct.var_934f068483ae4ddb = &function_d4323822d7042e5a;
  activityinfostruct.metadatafunction = &function_d9dd7965c51c95d1;
  return activityinfostruct;
}

function function_d4323822d7042e5a(var_4312b79c960726b6, fe, us, cf = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs") {
  switch (var_4312b79c960726b6) {
    case #"hash_b63bf6ce783f9aa2":
      function_2748ab6f71b12cca(fe, us, cf);
      break;
    case #"hash_33c822fdbe60e443":
      function_238df2bce1cf70b(fe, us, cf);
      break;
  }
}

function function_2748ab6f71b12cca(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.var_78a630fdcef41731 = "3500";
  fe[[f]](s, "POI_BOSS_LISTENING_POST", cf, (-21142.5, -46242.9, 382.72), (0, 190, 0), "cspf_3_auto13159979657078099638", undefined, "s_boss_spawn_pos_alt", undefined, undefined, (0, 0, 0), (0, 0, 0), 3500);
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.name = "s_deposit_portal";
  fe[[f]](s, "POI_BOSS_LISTENING_POST", cf, (-25028.8, -40231.1, 692.31), (0, 310, 0), "cspf_3_auto13159979657078099638", undefined, "s_deposit_portal", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.name = "s_deposit_portal";
  fe[[f]](s, "POI_BOSS_LISTENING_POST", cf, (-25198.1, -41785.1, 660), (0, 340, 0), "cspf_3_auto13159979657078099638", undefined, "s_deposit_portal", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.name = "s_center";
  fe[[f]](s, "POI_BOSS_LISTENING_POST", cf, (-21142.5, -46242.9, 382.72), (0, 190, 0), "activity_nexus_variant", "cspf_3_auto13159979657078099638", "POI_BOSS_LISTENING_POST", undefined, undefined, (0, 0, 0), (0, 0, 0), 500);
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.name = "s_deposit_portal";
  fe[[f]](s, "POI_BOSS_LISTENING_POST", cf, (-25837.5, -44534.5, 472), (0, 15, 0), "cspf_3_auto13159979657078099638", undefined, "s_deposit_portal", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.name = "s_deposit_portal";
  fe[[f]](s, "POI_BOSS_LISTENING_POST", cf, (-22515.1, -40550.3, 450.61), (0, 10, 0), "cspf_3_auto13159979657078099638", undefined, "s_deposit_portal", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.name = "s_deposit_portal";
  fe[[f]](s, "POI_BOSS_LISTENING_POST", cf, (-20226.9, -39575.4, 409.04), (0, 105, 0), "cspf_3_auto13159979657078099638", undefined, "s_deposit_portal", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.name = "s_deposit_portal";
  fe[[f]](s, "POI_BOSS_LISTENING_POST", cf, (-23584.8, -43865.9, 573.34), (0, 10, 0), "cspf_3_auto13159979657078099638", undefined, "s_deposit_portal", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.name = "s_deposit_portal";
  fe[[f]](s, "POI_BOSS_LISTENING_POST", cf, (-20719.3, -44834.8, 440.98), (0, 283.5, 0), "cspf_3_auto13159979657078099638", undefined, "s_deposit_portal", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.name = "s_deposit_portal";
  fe[[f]](s, "POI_BOSS_LISTENING_POST", cf, (-19484.7, -43463.6, 396.14), (0, 10, 0), "cspf_3_auto13159979657078099638", undefined, "s_deposit_portal", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.name = "s_deposit_portal";
  fe[[f]](s, "POI_BOSS_LISTENING_POST", cf, (-20251.1, -41643.9, 406.26), (0, 10, 0), "cspf_3_auto13159979657078099638", undefined, "s_deposit_portal", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.name = "s_deposit_portal";
  fe[[f]](s, "POI_BOSS_LISTENING_POST", cf, (-22918.6, -39528, 836), (0, 283.5, 0), "cspf_3_auto13159979657078099638", undefined, "s_deposit_portal", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.var_78a630fdcef41731 = "3500";
  fe[[f]](s, "POI_BOSS_LISTENING_POST", cf, (-21142.5, -46242.9, 382.72), (0, 190, 0), "cspf_3_auto13159979657078099638", undefined, "s_boss_spawn_pos", undefined, undefined, (0, 0, 0), (0, 0, 0), 3500);
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.name = "script_struct_leash";
  fe[[f]](s, "POI_BOSS_LISTENING_POST", cf, (-21178.2, -46235.9, 382.3), (0, 190, 0), "cspf_3_auto13159979657078099638", undefined, "s_boss_tether_data", undefined, undefined, (0, 0, 0), (0, 0, 0), 6000);
}

function function_238df2bce1cf70b(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.name = "script_struct_leash";
  fe[[f]](s, "POI_BOSS_FORT", cf, (-36078.2, -44523.3, 501.48), (0, 190, 0), "cspf_4_auto3775574694229595671", undefined, "s_boss_tether_data", undefined, undefined, (0, 0, 0), (0, 0, 0), 5000);
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.var_78a630fdcef41731 = "3500";
  fe[[f]](s, "POI_BOSS_FORT", cf, (-36110.3, -44564.3, 495.6), (0, 93.7, 0), "cspf_4_auto3775574694229595671", undefined, "s_boss_spawn_pos_alt", undefined, undefined, (0, 0, 0), (0, 0, 0), 3500);
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.name = "s_deposit_portal";
  fe[[f]](s, "POI_BOSS_FORT", cf, (-38588.5, -42082.6, 779.76), (0, 180, 0), "cspf_4_auto3775574694229595671", undefined, "s_deposit_portal", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.name = "s_deposit_portal";
  fe[[f]](s, "POI_BOSS_FORT", cf, (-39377.3, -40866.3, 954.42), (0, 228.1, 0), "cspf_4_auto3775574694229595671", undefined, "s_deposit_portal", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.name = "s_center";
  fe[[f]](s, "POI_BOSS_FORT", cf, (-36110.3, -44564.3, 495.6), (0, 93.7, 0), "activity_nexus_variant", "cspf_4_auto3775574694229595671", "POI_BOSS_FORT", undefined, undefined, (0, 0, 0), (0, 0, 0), 500);
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.name = "s_deposit_portal";
  fe[[f]](s, "POI_BOSS_FORT", cf, (-38338.6, -40263.1, 1090.17), (0, 270, 0), "cspf_4_auto3775574694229595671", undefined, "s_deposit_portal", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.name = "s_deposit_portal";
  fe[[f]](s, "POI_BOSS_FORT", cf, (-37305.7, -40647.8, 930.42), (0, 0, 0), "cspf_4_auto3775574694229595671", undefined, "s_deposit_portal", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.name = "s_deposit_portal";
  fe[[f]](s, "POI_BOSS_FORT", cf, (-36907.7, -41608.9, 788.42), (0, 90, 0), "cspf_4_auto3775574694229595671", undefined, "s_deposit_portal", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.name = "s_deposit_portal";
  fe[[f]](s, "POI_BOSS_FORT", cf, (-37471.3, -42581.3, 1116.25), (0, 270, 0), "cspf_4_auto3775574694229595671", undefined, "s_deposit_portal", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.name = "s_deposit_portal";
  fe[[f]](s, "POI_BOSS_FORT", cf, (-37939.5, -43190, 737.66), (0, 270, 0), "cspf_4_auto3775574694229595671", undefined, "s_deposit_portal", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.name = "s_deposit_portal";
  fe[[f]](s, "POI_BOSS_FORT", cf, (-39355.9, -42798.1, 752.16), (0, 270, 0), "cspf_4_auto3775574694229595671", undefined, "s_deposit_portal", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.name = "s_deposit_portal";
  fe[[f]](s, "POI_BOSS_FORT", cf, (-36129.2, -42094.2, 779.2), (0, 0, 0), "cspf_4_auto3775574694229595671", undefined, "s_deposit_portal", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.name = "s_deposit_portal";
  fe[[f]](s, "POI_BOSS_FORT", cf, (-38622.5, -39277.7, 943), (0, 270, 0), "cspf_4_auto3775574694229595671", undefined, "s_deposit_portal", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  s.var_78a630fdcef41731 = "3500";
  fe[[f]](s, "POI_BOSS_FORT", cf, (-36110.3, -44564.3, 495.6), (0, 93.7, 0), "cspf_4_auto3775574694229595671", undefined, "s_boss_spawn_pos", undefined, undefined, (0, 0, 0), (0, 0, 0), 3500);
}

function function_d9dd7965c51c95d1() {
  activityinstances = [];
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_activitydef_global_activity_poi_boss";
  var_881289d7987bc770.cf = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  var_881289d7987bc770.scriptstructorigin = (-21142.5, -46243, 382.71);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [(-22310.8, -43207.8, 355.58)];
  var_881289d7987bc770.var_31ce4477e3543d24 = [(0, 0, 0)];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [(0, 0, 0)];
  var_881289d7987bc770.locationradius = [4500];
  activityinstances["POI_BOSS_LISTENING_POST"] = var_881289d7987bc770;
  var_881289d7987bc770 = {};
  var_881289d7987bc770.scriptbundle = "sat_activitydef_global_activity_poi_boss";
  var_881289d7987bc770.cf = "mp_sat_avalon_q3_ob_activity_cradle_convergence_cs";
  var_881289d7987bc770.scriptstructorigin = (-36110.3, -44564.3, 495.57);
  var_881289d7987bc770.scriptstructoriginoffset = (0, 0, 0);
  var_881289d7987bc770.locationorigin = [(-37729.8, -41923, 726.8)];
  var_881289d7987bc770.var_31ce4477e3543d24 = [(0, 0, 0)];
  var_881289d7987bc770.var_ccd7cc494eeab31b = [(0, 0, 0)];
  var_881289d7987bc770.locationradius = [3500];
  activityinstances["POI_BOSS_FORT"] = var_881289d7987bc770;
  return activityinstances;
}