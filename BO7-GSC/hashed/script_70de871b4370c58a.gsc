/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_70de871b4370c58a.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_mantis_quest_lost_key_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_mantis_quest_lost_key_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_mantis_quest_lost_key_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_mantis_quest_lost_key_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_mantis_quest_lost_key_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_mantis_quest_lost_key_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_mantis_quest_lost_key_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_mantis_quest_lost_key_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (78522.5, -30397.2, 79.5), (0, 155.25, 0), "sq_lost_key_container_loc", "cspf_0_auto9138202777827591711", "accessory_locker_key_02");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (79104.8, -31776.8, 9.75), (0, 326.08, 0), "sq_lost_key_container_loc", "cspf_0_auto2785385768014272396", "accessory_locker_key_02");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (77672.5, -30158, 83.5), (0, 0, 0), "sq_lost_key_container_loc", "cspf_0_auto2768928957500836438", "accessory_locker_key_02");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (77741.2, -29849.2, 11.5), (0, 301.34, 0), "sq_lost_key_container_loc", "cspf_0_auto13477739808418808133", "accessory_locker_key_02");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (77049, -29994, -18.5), (0, 0, 0), "sq_lost_key_container_loc", "cspf_0_auto15865249143681469219", "accessory_locker_key_02");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (78433.8, -31588, 1.5), (0, 46.91, 0), "sq_lost_key_container_loc", "cspf_0_auto17151964315719265422", "accessory_locker_key_02");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (78658.2, -30397.7, 71), (0, 339.61, 0), "sq_lost_key_container_loc", "cspf_0_auto9181690623551312779", "accessory_locker_key_02");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (78708.2, -30439.7, 62.75), (0, 339.61, 0), "sq_lost_key_container_loc", "cspf_0_auto17937464478585102400", "accessory_locker_key_02");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (77948, -30479.2, 15.5), (0, 202.28, 0), "sq_lost_key_crate_loc", undefined, "decor_suitcase_01");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (79164, -31673.8, 10), (0, 145.87, 0), "sq_lost_key_container_loc", "cspf_0_auto5214747819311825051", "accessory_locker_key_02");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (79030.5, -31904.8, 9.75), (0, 326.08, 0), "sq_lost_key_container_loc", "cspf_0_auto11501601911896860126", "accessory_locker_key_02");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (77042, -31442.6, 8), (0, 326.08, 0), "sq_lost_key_container_loc", "cspf_0_auto9428060658381483451", "accessory_locker_key_02");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (77543.7, -30093.7, 11.25), (0, 301.34, 0), "sq_lost_key_container_loc", "cspf_0_auto18333242802571103413", "accessory_locker_key_02");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (77784.5, -29941.7, 11.25), (0, 294.72, 0), "sq_lost_key_container_loc", "cspf_0_auto453096339580835955", "accessory_locker_key_02");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (77488.5, -30927.6, -43.5), (359.89, 304.97, 0), "sq_lost_key_container_loc", "cspf_0_auto14699999061603715594", "accessory_locker_key_02");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (77660, -29958, 522), (0, 314, 0), "sq_clock_reward_loc", "sq_clock_reward_des");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (78326, -30370, -118), (0, 266, 0), "sq_clock_reward_des");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (78670, -30395, -126.63), (0, 0, 0), "cspf_0_auto9181690623551312779");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (78530, -30403, -126.63), (0, 0, 0), "cspf_0_auto9138202777827591711");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (78730, -30458, -126.63), (0, 0, 0), "cspf_0_auto17937464478585102400");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (79171, -31679, -113.71), (0, 0, 0), "cspf_0_auto5214747819311825051");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (79114, -31789, -113.71), (0, 0, 0), "cspf_0_auto2785385768014272396");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (79024, -31919, -113.71), (0, 0, 0), "cspf_0_auto11501601911896860126");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (77779, -29951, -121), (0, 0, 0), "cspf_0_auto453096339580835955");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (77692, -30140, 15), (0, 0, 0), "cspf_0_auto2768928957500836438");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (77740, -29846, -121), (0, 0, 0), "cspf_0_auto13477739808418808133");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (77561, -30091, -121), (0, 0, 0), "cspf_0_auto18333242802571103413");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (77072, -29953, -129), (0, 0, 0), "cspf_0_auto15865249143681469219");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (78424, -31572, -124), (0, 0, 0), "cspf_0_auto17151964315719265422");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (77037, -31454, -110), (0, 0, 0), "cspf_0_auto9428060658381483451");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_quest_lost_key_cs";
  fe[[f]](s, us, cf, (77585, -30929, -123), (0, 0, 0), "cspf_0_auto14699999061603715594");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_mantis_quest_lost_key_cs");
}