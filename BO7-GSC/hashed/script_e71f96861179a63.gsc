/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_e71f96861179a63.gsc
*********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_firefly_europa_unlock_quest_create_script;

function private autoexec __init__system__() {
  system::register(#"zm_sat_firefly_europa_unlock_quest_create_script", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_firefly_europa_unlock_quest_create_script")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_firefly_europa_unlock_quest_create_script")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_firefly_europa_unlock_quest_create_script");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_firefly_europa_unlock_quest_create_script");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_firefly_europa_unlock_quest_create_script");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_firefly_europa_unlock_quest_create_script");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_europa_unlock_quest_create_script";
  fe[[f]](s, us, cf, (23652.9, -1444.09, 318.77), (0, 91.1, 0), undefined, undefined, "viper_respawn_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_europa_unlock_quest_create_script";
  s.is_cs_model = 1;
  s.model = "sat_zm_radio_call_boxes_fxanim";
  s.var_8ef9cdfc2a34bab3 = "1";
  fe[[f]](s, us, cf, (4438, -3083, 442.5), (5.03, 359.12, -9.88), undefined, undefined, "europa_summon");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_europa_unlock_quest_create_script";
  fe[[f]](s, us, cf, (24248.5, 2200, 486), (0, 269.71, 0), undefined, undefined, "viper_box");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_europa_unlock_quest_create_script";
  fe[[f]](s, us, cf, (4720, -3322, 418.26), (356.52, 166.62, 10.54), undefined, undefined, "europa_spawner");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_europa_unlock_quest_create_script";
  fe[[f]](s, us, cf, (23194.5, -405.07, 512.04), (353.13, 0.08, -3.01), undefined, undefined, "europa_quest_stun");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_europa_unlock_quest_create_script";
  fe[[f]](s, us, cf, (3082.5, -397.5, 374.5), (0, 0, 10.51), undefined, undefined, "europa_quest_stun");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_europa_unlock_quest_create_script";
  s.is_cs_model = 1;
  s.model = "sat_zm_torture_chair_conect_console_fxanim";
  s.var_8ef9cdfc2a34bab3 = "1";
  fe[[f]](s, us, cf, (4637.77, -3261.7, 471.29), (349.64, 269.46, -5.04), undefined, undefined, "europa_unlock_device");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_europa_unlock_quest_create_script";
  fe[[f]](s, us, cf, (23800.5, 1978, 315.7), (0, 0, 0), undefined, undefined, "stabilizer_fallback_loc");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_europa_unlock_quest_create_script";
  s.is_cs_model = 1;
  s.model = "t10_zm_emf_access_fob_dyn";
  s.var_8ef9cdfc2a34bab3 = "1";
  fe[[f]](s, us, cf, (4631.23, -3256.59, 471.07), (4.69, 354.76, 78.97), undefined, undefined, "europa_unlock_chip");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_europa_unlock_quest_create_script";
  s.is_cs_model = 1;
  s.model = "sat_zm_torture_chair_conect_wires";
  s.var_8ef9cdfc2a34bab3 = "1";
  fe[[f]](s, us, cf, (4637.77, -3261.7, 471.29), (349.64, 269.46, -5.04), undefined, undefined, "europa_unlock_wire");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_europa_unlock_quest_create_script";
  s.is_cs_model = 1;
  s.model = "sat_zm_radio_call_boxes_fxanim";
  s.var_8ef9cdfc2a34bab3 = "1";
  fe[[f]](s, us, cf, (23195.1, -433.68, 522.82), (11.67, 184.37, 0.9), undefined, undefined, "europa_summon");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_europa_unlock_quest_create_script";
  s.is_cs_model = 1;
  s.model = "sat_zm_radio_call_boxes_fxanim";
  s.var_8ef9cdfc2a34bab3 = "1";
  fe[[f]](s, us, cf, (13642, 2910, 1057.5), (0.27, 307.5, -0), undefined, undefined, "europa_summon");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_europa_unlock_quest_create_script";
  s.is_cs_model = 1;
  s.model = "sat_zm_radio_call_boxes_fxanim";
  s.var_8ef9cdfc2a34bab3 = "1";
  fe[[f]](s, us, cf, (-13347.4, 3782.43, 467.13), (0, 133.8, 0), undefined, undefined, "europa_summon");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_europa_unlock_quest_create_script";
  s.is_cs_model = 1;
  s.model = "sat_zm_radio_call_boxes_fxanim";
  s.var_8ef9cdfc2a34bab3 = "1";
  fe[[f]](s, us, cf, (13515.3, -3248.93, 875.21), (0, 315.5, 0), undefined, undefined, "europa_summon");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_europa_unlock_quest_create_script";
  s.is_cs_model = 1;
  s.model = "sat_zm_radio_call_boxes_fxanim";
  s.var_8ef9cdfc2a34bab3 = "1";
  fe[[f]](s, us, cf, (-6915.49, -6697.98, 1617.72), (0, 111, 0), undefined, undefined, "europa_summon");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_europa_unlock_quest_create_script";
  fe[[f]](s, us, cf, (4720, -3321.5, 417.76), (0, 170.12, 0), "europa_align_ref", undefined, "europa_align_ref");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_europa_unlock_quest_create_script";
  fe[[f]](s, us, cf, (24265, 2134, 534), (325.23, 196.78, 94.71), undefined, undefined, "viper_box_deactivated");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_firefly_europa_unlock_quest_create_script");
}