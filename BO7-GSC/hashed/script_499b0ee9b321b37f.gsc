/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_499b0ee9b321b37f.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_hornet_intel_create_script;

function private autoexec __init__system__() {
  system::register(#"zm_sat_hornet_intel_create_script", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_hornet_intel_create_script")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_hornet_intel_create_script")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_hornet_intel_create_script");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_hornet_intel_create_script");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_hornet_intel_create_script");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_hornet_intel_create_script");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_intel_create_script";
  s.script_string = "zmintel_sat_hornet_audiolog_8";
  fe[[f]](s, us, cf, (3134.5, -24103.2, 93), (0, 195.25, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_intel_create_script";
  s.script_string = "zmintel_sat_hornet_audiolog_7";
  fe[[f]](s, us, cf, (737, -23850, 135), (0, 345.5, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_intel_create_script";
  s.script_string = "zmintel_sat_hornet_audiolog_9";
  fe[[f]](s, us, cf, (-2523, -22292, 338), (0, 336.3, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_intel_create_script";
  fe[[f]](s, us, cf, (3050.5, -21486.5, 414.75), (0, 120.1, 0), "doc6_interact_landing1");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_intel_create_script";
  fe[[f]](s, us, cf, (3202.5, -21419.8, 435.75), (0, 152.96, 0), "hornet_document6_interact", undefined, "doc6_interact_landing4");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_intel_create_script";
  s.name = "script_struct";
  fe[[f]](s, us, cf, (-207, -17017, 1381), (0, 0, 0), "hornet_scroll_stack");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_intel_create_script";
  fe[[f]](s, us, cf, (-752.5, -17956.5, 1059), (0, 198.42, 0), "zmintel_sat_hornet_audiolog_11");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_intel_create_script";
  fe[[f]](s, us, cf, (3139, -21276, 442), (0, 0, 0), "hornet_document6_interact");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_intel_create_script";
  fe[[f]](s, us, cf, (3073, -21541, 452), (0, 120.1, 0), "hornet_document6_interact", undefined, "doc6_interact_landing1");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_intel_create_script";
  fe[[f]](s, us, cf, (3297, -21340, 432), (0, 133.1, 0), "hornet_document6_interact", undefined, "doc6_interact_landing3");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_intel_create_script";
  fe[[f]](s, us, cf, (3187, -20760, 427), (0, 286.7, 0), "hornet_document6_interact", undefined, "doc6_interact_landing2");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_intel_create_script";
  s.groupid = "evidence_room_locs";
  fe[[f]](s, us, cf, (-1295.87, -17710.4, 1205.75), (0, 12.02, 0), "zmintel_sat_hornet_audiolog_1");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_intel_create_script";
  fe[[f]](s, us, cf, (824.75, -17176.2, 1376.5), (0, 191.27, 0), "zmintel_sat_hornet_audiolog_6");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_intel_create_script";
  s.groupid = "evidence_room_locs";
  fe[[f]](s, us, cf, (-1321.81, -17744.5, 1223.75), (0, 12.02, 0), "zmintel_sat_hornet_audiolog_2");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_intel_create_script";
  fe[[f]](s, us, cf, (-244, -19280.2, 1169.25), (24.7, 359.96, -2.52), "hornet_audiolog_10_landing");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_intel_create_script";
  s.groupid = "evidence_room_locs";
  fe[[f]](s, us, cf, (-1312.34, -17776.5, 1207.89), (0.13, 304.5, -0.75), "zmintel_sat_hornet_audiolog_3");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_intel_create_script";
  s.groupid = "evidence_room_locs";
  fe[[f]](s, us, cf, (-1312.84, -17712.3, 1241.5), (0, 298.58, 0), "zmintel_sat_hornet_audiolog_4");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_intel_create_script";
  s.groupid = "evidence_room_locs";
  fe[[f]](s, us, cf, (-1324.85, -17729.3, 1205.5), (0, 12, 0), "zmintel_sat_hornet_audiolog_5");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_intel_create_script";
  s.groupid = "evidence_room_locs";
  fe[[f]](s, us, cf, (-1298.04, -17813.6, 1207.93), (0.7, 12.02, -0.21), "zmintel_sat_hornet_audiolog_12");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_intel_create_script";
  fe[[f]](s, us, cf, (3196, -20783.5, 381.75), (0, 286.7, 0), "doc6_interact_landing2");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_intel_create_script";
  fe[[f]](s, us, cf, (3292, -21297, 389.5), (0, 286.7, 0), "doc6_interact_landing3");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_intel_create_script";
  fe[[f]](s, us, cf, (3212, -21385.3, 399.25), (0, 152.96, 0), "doc6_interact_landing4");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_hornet_intel_create_script");
}