/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2c6871c80c925e53.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace mp_sat_avalon_quad_04_ob_nm_shards_cs;

function private autoexec __init__system__() {
  system::register(#"mp_sat_avalon_quad_04_ob_nm_shards_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("mp_sat_avalon_quad_04_ob_nm_shards_cs")) {
    return;
  }

  if(!create_script_utility::filter("mp_sat_avalon_quad_04_ob_nm_shards_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("mp_sat_avalon_quad_04_ob_nm_shards_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "mp_sat_avalon_quad_04_ob_nm_shards_cs");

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

  s create_script_utility::cs_setup_arrays(us, "mp_sat_avalon_quad_04_ob_nm_shards_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "mp_sat_avalon_quad_04_ob_nm_shards_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_04_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_04_ob_nm_shards_cs_1";
  fe[[f]](s, us, cf, (44120, -10544, 717), (0, 0, 0), "ob_nightmare_shard", undefined, "38");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_04_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_04_ob_nm_shards_cs_2";
  fe[[f]](s, us, cf, (49560, -8048, 928), (0, 0, 0), "ob_nightmare_shard", undefined, "37");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_04_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_04_ob_nm_shards_cs_3";
  fe[[f]](s, us, cf, (31824, -2912, 2158), (0, 0, 0), "ob_nightmare_shard", undefined, "39");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_04_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_04_ob_nm_shards_cs_4";
  fe[[f]](s, us, cf, (50640, -36000, 2843.5), (0, 0, 0), "ob_nightmare_shard", undefined, "42");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_04_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_04_ob_nm_shards_cs_5";
  fe[[f]](s, us, cf, (58232, -31536, 3296), (0, 0, 0), "ob_nightmare_shard", undefined, "40");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_04_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_04_ob_nm_shards_cs_6";
  fe[[f]](s, us, cf, (54744, -36896, 2040), (0, 0, 0), "ob_nightmare_shard", undefined, "41");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_04_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_04_ob_nm_shards_cs_7";
  fe[[f]](s, us, cf, (30200, -50128, 1145), (0, 0, 0), "ob_nightmare_shard", undefined, "44");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_04_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_04_ob_nm_shards_cs_8";
  fe[[f]](s, us, cf, (53336, -53168, 927), (0, 0, 0), "ob_nightmare_shard", undefined, "43");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_04_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_04_ob_nm_shards_cs_9";
  fe[[f]](s, us, cf, (23744, -40704, 1169.68), (0, 0, 0), "ob_nightmare_shard", undefined, "45");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_04_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_04_ob_nm_shards_cs_10";
  fe[[f]](s, us, cf, (30512, -18880, 1056), (0, 0, 0), "ob_nightmare_shard", undefined, "47");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_04_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_04_ob_nm_shards_cs_11";
  fe[[f]](s, us, cf, (11192, -32336, 5308), (0, 0, 0), "ob_nightmare_shard", undefined, "46");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_04_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_04_ob_nm_shards_cs_12";
  fe[[f]](s, us, cf, (16320, -8816, 3886.84), (0, 0, 0), "ob_nightmare_shard", undefined, "48");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_04_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_04_ob_nm_shards_cs_13";
  fe[[f]](s, us, cf, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_04_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_04_ob_nm_shards_cs_15";
  fe[[f]](s, us, cf, (944, -1120, 1416), (0, 0, 0), "ob_nightmare_shard", undefined, "49");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_04_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_04_ob_nm_shards_cs_16";
  fe[[f]](s, us, cf, (29802, -50468, 1096), (0, 222, 0), "act3_nm_network_hub", undefined, "sat_wc_quest_act3_quest1_network");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_04_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_04_ob_nm_shards_cs_17";
  fe[[f]](s, us, cf, (30466, -18842, 1008), (0, 326, 0), "act3_nm_network_hub", undefined, "sat_wc_quest_act3_quest4_network");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_04_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_04_ob_nm_shards_cs_18";
  fe[[f]](s, us, cf, (-1874, -962, 840), (0, 302, 0), "act3_nm_network_hub", undefined, "sat_wc_quest_act3_quest9_network1");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("mp_sat_avalon_quad_04_ob_nm_shards_cs");
}