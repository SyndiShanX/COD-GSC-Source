/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_24b45f4550fa420a.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_firefly_script_loot_destruction_creature_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_firefly_script_loot_destruction_creature_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_firefly_script_loot_destruction_creature_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_firefly_script_loot_destruction_creature_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_firefly_script_loot_destruction_creature_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_firefly_script_loot_destruction_creature_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_firefly_script_loot_destruction_creature_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_loot_destruction_creature_cs";
  fe[[f]](s, us, cf, (22875.4, 536.12, 270.6), (0, 314.45, 0), "scriptable_loot_des_creature_0", undefined, "sc_nw_scriptable_loot_des_creature");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_loot_destruction_creature_cs";
  fe[[f]](s, us, cf, (12793, 1684.8, 1024.7), (0, 216.28, 0), "scriptable_loot_des_creature_post_1", "scriptable_loot_des_creature_1", "sc_nw_scriptable_loot_des_creature_post");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_loot_destruction_creature_cs";
  fe[[f]](s, us, cf, (22879.9, 606.32, 298.9), (0, 314.45, 0), "scriptable_loot_des_creature_post_0", "scriptable_loot_des_creature_0", "sc_nw_scriptable_loot_des_creature_post");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_loot_destruction_creature_cs";
  fe[[f]](s, us, cf, (12766, 1716.7, 983.1), (0, 211.3, 0), "scriptable_loot_des_creature_1", undefined, "sc_nw_scriptable_loot_des_creature");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_loot_destruction_creature_cs";
  fe[[f]](s, us, cf, (2833, -3226.4, 418.6), (0, 60, 0), "scriptable_loot_des_creature_post_2", "scriptable_loot_des_creature_2", "sc_nw_scriptable_loot_des_creature_post");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_loot_destruction_creature_cs";
  fe[[f]](s, us, cf, (2862.5, -3245.5, 381.1), (0, 60, 0), "scriptable_loot_des_creature_2", undefined, "sc_nw_scriptable_loot_des_creature");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_loot_destruction_creature_cs";
  fe[[f]](s, us, cf, (-7257.12, -6216.46, 1571.4), (0, 264.81, 0), "scriptable_loot_des_creature_post_3", "scriptable_loot_des_creature_3", "sc_nw_scriptable_loot_des_creature_post");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_loot_destruction_creature_cs";
  fe[[f]](s, us, cf, (-7300.08, -6225.33, 1533), (0, 264.81, 0), "scriptable_loot_des_creature_3", undefined, "sc_nw_scriptable_loot_des_creature");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_loot_destruction_creature_cs";
  fe[[f]](s, us, cf, (-12842.1, 2638.17, 415.4), (0, 40.75, 0), "scriptable_loot_des_creature_post_4", "scriptable_loot_des_creature_4", "sc_nw_scriptable_loot_des_creature_post");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_loot_destruction_creature_cs";
  fe[[f]](s, us, cf, (-12808.7, 2607.88, 375.1), (0, 40.75, 0), "scriptable_loot_des_creature_4", undefined, "sc_nw_scriptable_loot_des_creature");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_loot_destruction_creature_cs";
  fe[[f]](s, us, cf, (14022, -3011, 598.1), (0, 300, 0), "scriptable_loot_des_creature_5", undefined, "sc_nw_scriptable_loot_des_creature");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_firefly_script_loot_destruction_creature_cs";
  fe[[f]](s, us, cf, (14083, -2975, 635), (0, 300, 0), "scriptable_loot_des_creature_post_5", "scriptable_loot_des_creature_5", "sc_nw_scriptable_loot_des_creature_post");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_firefly_script_loot_destruction_creature_cs");
}