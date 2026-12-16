/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2d18c2ac76d9a7e1.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace mp_sat_avalon_quad_01_ob_nm_shards_cs;

function private autoexec __init__system__() {
  system::register(#"mp_sat_avalon_quad_01_ob_nm_shards_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("mp_sat_avalon_quad_01_ob_nm_shards_cs")) {
    return;
  }

  if(!create_script_utility::filter("mp_sat_avalon_quad_01_ob_nm_shards_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("mp_sat_avalon_quad_01_ob_nm_shards_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "mp_sat_avalon_quad_01_ob_nm_shards_cs");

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

  s create_script_utility::cs_setup_arrays(us, "mp_sat_avalon_quad_01_ob_nm_shards_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "mp_sat_avalon_quad_01_ob_nm_shards_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_01_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_01_ob_nm_shards_cs_1";
  fe[[f]](s, us, cf, (-13463, -6934, 1392.25), (0, 0, 0), "ob_nightmare_shard", undefined, "01");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_01_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_01_ob_nm_shards_cs_2";
  fe[[f]](s, us, cf, (-16872, 6056, 2400), (0, 0, 0), "ob_nightmare_shard", undefined, "00");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_01_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_01_ob_nm_shards_cs_3";
  fe[[f]](s, us, cf, (-7520, 24176, 1831.75), (0, 0, 0), "ob_nightmare_shard", undefined, "02");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_01_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_01_ob_nm_shards_cs_4";
  fe[[f]](s, us, cf, (-9424, 26416, 820.75), (0, 0, 0), "ob_nightmare_shard", undefined, "03");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_01_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_01_ob_nm_shards_cs_5";
  fe[[f]](s, us, cf, (-29624, 41392, 2208), (0, 0, 0), "ob_nightmare_shard", undefined, "07");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_01_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_01_ob_nm_shards_cs_6";
  fe[[f]](s, us, cf, (-10400, 51264, 520), (0, 0, 0), "ob_nightmare_shard", undefined, "04");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_01_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_01_ob_nm_shards_cs_7";
  fe[[f]](s, us, cf, (-18136, 44056, 1240), (0, 0, 0), "ob_nightmare_shard", undefined, "05");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_01_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_01_ob_nm_shards_cs_8";
  fe[[f]](s, us, cf, (-32912, 37328, 2416), (0, 0, 0), "ob_nightmare_shard", undefined, "06");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_01_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_01_ob_nm_shards_cs_9";
  fe[[f]](s, us, cf, (-39072, 15720, 145), (0, 0, 0), "ob_nightmare_shard", undefined, "09");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_01_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_01_ob_nm_shards_cs_10";
  fe[[f]](s, us, cf, (-36536, 8200, 1416), (0, 0, 0), "ob_nightmare_shard", undefined, "08");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_01_ob_nm_shards_cs";
  s.entity_id = "mp_sat_avalon_quad_01_ob_nm_shards_cs_11";
  fe[[f]](s, us, cf, (0, 0, 0), (0, 0, 0));
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("mp_sat_avalon_quad_01_ob_nm_shards_cs");
}