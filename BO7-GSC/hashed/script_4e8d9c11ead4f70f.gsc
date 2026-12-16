/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4e8d9c11ead4f70f.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_mantis_exfil_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_mantis_exfil_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_mantis_exfil_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_mantis_exfil_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_mantis_exfil_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_mantis_exfil_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_mantis_exfil_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_mantis_exfil_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_exfil_cs";
  s.script_int = int(120);
  s.script_label = "zombie_mangler_hvt";
  s.script_radius = int(9000);
  s.script_timer = int(30);
  fe[[f]](s, us, cf, (55000, -31816, 184), (0, 308.7, 0), "zm_exfil", "cspf_0_auto3739756290037545803");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_exfil_cs";
  fe[[f]](s, us, cf, (54600, -32064, -80), (0, 135, 0), "cspf_0_auto16911536170443586329");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_exfil_cs";
  fe[[f]](s, us, cf, (54422, -31763, -64), (0, 315, 0), "cspf_0_auto1284933450841619039", undefined, "interact");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_exfil_cs";
  fe[[f]](s, us, cf, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_exfil_cs";
  fe[[f]](s, us, cf, (54648, -31984, 32), (0, 135, 0), "cspf_0_auto1284933450841619039", "cspf_0_auto16911536170443586329", "teleport_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_exfil_cs";
  fe[[f]](s, us, cf, (54656, -32008, -80), (0, 135, 0), "cspf_0_auto16911536170443586329");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_exfil_cs";
  fe[[f]](s, us, cf, (54624, -32040, -80), (0, 135, 0), "cspf_0_auto16911536170443586329");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_exfil_cs";
  fe[[f]](s, us, cf, (54680, -31976, -80), (0, 135, 0), "cspf_0_auto16911536170443586329");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_exfil_cs";
  fe[[f]](s, us, cf, (54398, -31739, -123.89), (0, 315, 0), "cspf_0_auto3739756290037545803", "cspf_0_auto1284933450841619039", "zone_street_present");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_exfil_cs";
  fe[[f]](s, us, cf, (54802, -31986, -124), (0, 315, 0), "cspf_0_auto1284933450841619039", undefined, "hvt_spawn_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_exfil_cs";
  fe[[f]](s, us, cf, (77120, -32064, -80), (0, 135, 0), "cspf_0_auto3792238885705217103");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_exfil_cs";
  fe[[f]](s, us, cf, (76945, -31767, -64), (0, 315, 0), "cspf_0_auto18319990520155899661", undefined, "interact");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_exfil_cs";
  fe[[f]](s, us, cf, (77168, -31984, 32), (0, 135, 0), "cspf_0_auto18319990520155899661", "cspf_0_auto3792238885705217103", "teleport_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_exfil_cs";
  fe[[f]](s, us, cf, (77176, -32008, -80), (0, 135, 0), "cspf_0_auto3792238885705217103");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_exfil_cs";
  fe[[f]](s, us, cf, (77144, -32040, -80), (0, 135, 0), "cspf_0_auto3792238885705217103");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_exfil_cs";
  fe[[f]](s, us, cf, (77200, -31976, -80), (0, 135, 0), "cspf_0_auto3792238885705217103");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_exfil_cs";
  fe[[f]](s, us, cf, (76921, -31743, -123.09), (0, 315, 0), "cspf_0_auto3739756290037545803", "cspf_0_auto18319990520155899661", "zone_street_past");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_exfil_cs";
  fe[[f]](s, us, cf, (77038, -31853, -124), (0, 315, 0), "cspf_0_auto18319990520155899661", undefined, "hvt_spawn_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_mantis_exfil_cs";
  fe[[f]](s, us, cf, (54763, -31986, -133), (0, 0, 0), "cspf_0_auto1284933450841619039", undefined, "override_exfil_center");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_mantis_exfil_cs");
}