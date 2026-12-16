/******************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_script_traps_cs.gsc
******************************************************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_scarab_script_traps_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_scarab_script_traps_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_scarab_script_traps_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_scarab_script_traps_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_scarab_script_traps_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_scarab_script_traps_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_scarab_script_traps_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_scarab_script_traps_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_traps_cs";
  s.is_cs_trigger = 1;
  s.var_2786cd7f4a19a76f = (116, 342, 202);
  s.var_2763db7f49f37e81 = (140, 260, 128);
  s.height = 128;
  s.length = "128";
  s.width = "128";
  fe[[f]](s, us, cf, (-1372.65, 328.12, 1592.01), (0, 355.72, 0), "cspf_1_auto1388732153387127557", undefined, "right", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_traps_cs";
  s.is_cs_trigger = 1;
  s.var_2786cd7f4a19a76f = (116, 366, 202);
  s.var_2763db7f49f37e81 = (142, 310, 128);
  s.height = 128;
  s.length = "128";
  s.width = "128";
  fe[[f]](s, us, cf, (-1618.65, 623.12, 1592.01), (0, 310.2, 0), "cspf_1_auto1388732153387127557", undefined, "left", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_traps_cs";
  s.name = "right impact1";
  fe[[f]](s, us, cf, (-1362.41, 571.48, 1592), (0, 332, 0), "cspf_1_auto1388732153387127557", undefined, "right", undefined, undefined, (0, 0, 0), (0, 0, 0), 150);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_traps_cs";
  s.name = "dummy trap";
  fe[[f]](s, us, cf, (-1757, 224.5, 1614), (0, 270.18, 0), "cspf_1_auto15244276466097398626", "cspf_1_auto1388732153387127557", "trap", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_traps_cs";
  s.name = "left impact1";
  fe[[f]](s, us, cf, (-1465.26, 772.86, 1592), (0, 332, 0), "cspf_1_auto1388732153387127557", undefined, "left", undefined, undefined, (0, 0, 0), (0, 0, 0), 175);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_traps_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.var_2786cd7f4a19a76f = (550, 918, 590);
  s.var_2763db7f49f37e81 = (1180, 1251.85, 190);
  s.height = 128;
  s.length = "128";
  s.Triton = "exclude";
  s.width = "128";
  fe[[f]](s, us, cf, (-1626.9, 769.3, 1391.01), (0, 122.8, 0), undefined, undefined, "check_zombie_in_radius_a", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_traps_cs";
  s.name = "attractor impact2";
  fe[[f]](s, us, cf, (-1513.76, 616.36, 1598), (0, 332, 0), "titan_attractor_impact_a", undefined, undefined, undefined, undefined, (0, 0, 0), (0, 0, 0), 150);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_traps_cs";
  s.name = "stone trap struct";
  s.script_label = "_a";
  fe[[f]](s, us, cf, (-1774, 204.5, 1676), (0, 315.18, 0), "stone_titan_trap", "cspf_1_auto15244276466097398626", undefined, undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_traps_cs";
  s.name = "stone trap switch";
  fe[[f]](s, us, cf, (-1688.5, 192, 1589.62), (0, 46.18, 0), "cspf_1_auto15244276466097398626", undefined, "switch", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_traps_cs";
  s.name = "outer left fist attractor";
  fe[[f]](s, us, cf, (-1515.76, 608.86, 1592), (0, 332, 0), "titan_fist_attractor_a", undefined, "left_a", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_traps_cs";
  s.script_scenescriptbundle = "ai_sat_zm_scarab_titan_trap_a";
  fe[[f]](s, us, cf, (0, 0, 0), (0, 0, 0), "titan_trap_scene_a", undefined, undefined, undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_traps_cs";
  s.is_cs_trigger = 1;
  s.var_2786cd7f4a19a76f = (116, 276, 184);
  s.var_2763db7f49f37e81 = (128, 214, 128);
  s.height = 128;
  s.length = "128";
  s.width = "128";
  fe[[f]](s, us, cf, (1957, -1692, 1365.5), (0, 343.19, 0), "cspf_2_auto1388732153387127557", undefined, "left", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_traps_cs";
  s.name = "right impact1";
  fe[[f]](s, us, cf, (1926.5, -1795, 1365.5), (0, 253.36, 0), "cspf_2_auto1388732153387127557", undefined, "left", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_traps_cs";
  s.name = "right impact1";
  fe[[f]](s, us, cf, (1431.5, -1872.5, 1365.5), (0, 281.62, 0), "cspf_2_auto1388732153387127557", undefined, "right", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_traps_cs";
  s.is_cs_trigger = 1;
  s.var_2786cd7f4a19a76f = (116, 230, 202);
  s.var_2763db7f49f37e81 = (128, 206, 128);
  s.height = 128;
  s.length = "128";
  s.width = "128";
  fe[[f]](s, us, cf, (1428, -1787, 1365.5), (0, 11.94, 0), "cspf_2_auto1388732153387127557", undefined, "right", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_traps_cs";
  s.name = "dummy trap";
  fe[[f]](s, us, cf, (1589.13, -1424.11, 1373), (0, 204.59, 0), "cspf_2_auto15244276466097398626", "cspf_2_auto1388732153387127557", "trap", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_traps_cs";
  s.name = "stone trap struct";
  s.script_label = "_b";
  fe[[f]](s, us, cf, (1648.3, -1449.6, 1390), (0, 249.59, 0), "stone_titan_trap", "cspf_2_auto15244276466097398626", undefined, undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_traps_cs";
  s.name = "stone trap switch";
  fe[[f]](s, us, cf, (1710.5, -1583.5, 1363), (0, 270, 0), "cspf_2_auto15244276466097398626", undefined, "switch", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_traps_cs";
  s.name = "attractor impact1";
  fe[[f]](s, us, cf, (1390.09, -1744.54, 1363), (0, 206.49, 0), "titan_attractor_impact_b", undefined, undefined, undefined, undefined, (0, 0, 0), (0, 0, 0), 150);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_traps_cs";
  s.name = "attractor impact2";
  fe[[f]](s, us, cf, (1714.09, -1782.54, 1363), (0, 206.49, 0), "titan_attractor_impact_b", undefined, undefined, undefined, undefined, (0, 0, 0), (0, 0, 0), 150);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_traps_cs";
  s.name = "outer left fist attractor";
  fe[[f]](s, us, cf, (1818.86, -1822.36, 1363), (0, 206.49, 0), "titan_fist_attractor_b", undefined, "left_b", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_traps_cs";
  s.name = "outer right fist attractor";
  fe[[f]](s, us, cf, (1258.25, -1691.3, 1363), (0, 200.59, 0), "titan_fist_attractor_b", undefined, "right_b", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_traps_cs";
  s.is_cs_trigger = 1;
  s.var_898e0b7df0c0f535 = 1;
  s.var_2786cd7f4a19a76f = (550, 918, 94);
  s.var_2763db7f49f37e81 = (1180, 775.853, 190);
  s.height = 128;
  s.length = "128";
  s.Triton = "exclude";
  s.width = "128";
  fe[[f]](s, us, cf, (1515.1, -1714.7, 1391.01), (0, 178.8, 0), undefined, undefined, "check_zombie_in_radius_b", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_traps_cs";
  s.script_scenescriptbundle = "ai_sat_scrab_titan_trap_b";
  fe[[f]](s, us, cf, (0, 0, 0), (0, 0, 0), "titan_trap_scene_b", undefined, undefined, undefined, undefined, (0, 0, 0), (0, 0, 0));
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_scarab_script_traps_cs");
}