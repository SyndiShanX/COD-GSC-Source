/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_10743e3cbf52a73f.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_scarab_intel_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_scarab_intel_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_scarab_intel_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_scarab_intel_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_scarab_intel_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_scarab_intel_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_scarab_intel_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_scarab_intel_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_intel_cs";
  s.script_string = "zmintel_sat_scarab_document_2";
  fe[[f]](s, us, cf, (832.75, 3457, 1862.25), (0, 131.93, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_intel_cs";
  s.script_string = "zmintel_sat_scarab_document_1";
  fe[[f]](s, us, cf, (-4785.75, 852, 1957), (0, 195.64, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_intel_cs";
  s.script_string = "zmintel_sat_scarab_document_3";
  fe[[f]](s, us, cf, (2891.75, 910.25, 1923), (0, 304.31, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_intel_cs";
  s.script_string = "zmintel_sat_scarab_audiolog_1";
  fe[[f]](s, us, cf, (-6667.25, -2215, 1530.75), (0, 325.35, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_intel_cs";
  s.name = "script_struct_zombie_intel";
  s.script_string = "zmintel_sat_scarab_audiolog_2";
  fe[[f]](s, us, cf, (-2862, 2745.5, 1552.25), (0, 41.74, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_intel_cs";
  s.script_string = "zmintel_sat_scarab_audiolog_5";
  fe[[f]](s, us, cf, (2412, 2309.5, 1967), (0, 190, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_intel_cs";
  s.script_string = "zmintel_sat_scarab_audiolog_4";
  fe[[f]](s, us, cf, (3127.25, -1171.25, 1509.5), (0, 22.45, 0), undefined, undefined, "zombie_intel");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_intel_cs";
  fe[[f]](s, us, cf, (482.5, -3807.5, 1995), (356.06, 281.38, 0), "bed_jump_trigger", undefined, undefined, undefined, undefined, undefined, undefined, 35);
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_intel_cs";
  fe[[f]](s, us, cf, (449.5, -3809.5, 1882.5), (356.06, 281.38, 0), "scarab_document_6_landing");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_intel_cs";
  fe[[f]](s, us, cf, (243.75, -4022.25, 1817.75), (83.88, 179.85, 80.87), "scarab_doc_5");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_scarab_intel_cs");
}