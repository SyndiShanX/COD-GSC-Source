/*************************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_script_museum_interacts_cs.gsc
*************************************************************************************/

#using scripts\common\create_script_utility;
#using scripts\common\utility;

#namespace zm_sat_ruby_script_museum_interacts_cs;

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_ruby_script_museum_interacts_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_ruby_script_museum_interacts_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_ruby_script_museum_interacts_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_ruby_script_museum_interacts_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_ruby_script_museum_interacts_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_ruby_script_museum_interacts_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_museum_interacts_cs";
  s.name = "script_struct_exhibit";
  fe[[f]](s, us, cf, (297.12, 260.04, 292.36), (0, 184.74, 0), "ruby_museum_interact");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_museum_interacts_cs";
  s.name = "script_struct_exhibit_twins";
  fe[[f]](s, us, cf, (-58, 525, 291), (0, 276.92, 0), "ruby_museum_interact", undefined, "vo_twins");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_museum_interacts_cs";
  s.alias1 = "dx_zm_ruwn_rbyw_thur_rw2msmdln1";
  s.alias2 = "dx_zm_ruwn_rbyw_thur_rw2msmdln2";
  s.name = "script_struct_exhibit_vo";
  fe[[f]](s, us, cf, (116, 3, 300), (0, 6.42, 0), "ruby_museum_interact", undefined, "ruby_museum_star_map");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_museum_interacts_cs";
  s.alias1 = "dx_zm_ruwn_rbyw_thur_rw2msatsdln1";
  s.alias2 = "dx_zm_ruwn_rbyw_thur_rw2msatsdln2";
  s.name = "script_struct_exhibit_vo";
  fe[[f]](s, us, cf, (76, -621, 300), (0, 186.29, 0), "ruby_museum_interact", undefined, "ruby_museum_saturn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_museum_interacts_cs";
  s.alias1 = "dx_zm_ruwn_rbyw_thur_rw2mstskldln1";
  s.alias2 = "dx_zm_ruwn_rbyw_thur_rw2mstskldln2";
  s.name = "script_struct_exhibit_vo";
  fe[[f]](s, us, cf, (-292.88, -672.96, 293.86), (0, 276.66, 0), "ruby_museum_interact", undefined, "ruby_museum_star_skull");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_museum_interacts_cs";
  s.alias1 = "dx_zm_ruwn_rbyw_thur_rw2mmdln1";
  s.alias2 = "dx_zm_ruwn_rbyw_thur_rw2mmdln2";
  s.name = "script_struct_exhibit_vo";
  fe[[f]](s, us, cf, (-760.38, -175.46, 299.86), (0, 352.36, 0), "ruby_museum_interact", undefined, "ruby_museum_mineral");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_museum_interacts_cs";
  s.alias1 = "dx_zm_ruwn_rbyw_thur_rw2mrd";
  s.name = "script_struct_exhibit_rocket";
  fe[[f]](s, us, cf, (-235.88, 290.04, 294.86), (0, 7.74, 0), "ruby_museum_interact", undefined, "ruby_museum_rocket");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_museum_interacts_cs";
  s.name = "script_struct_exhibit";
  fe[[f]](s, us, cf, (-212.88, -663.96, 293.86), (0, 276.66, 0), "ruby_museum_interact");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_museum_interacts_cs";
  s.name = "script_struct_exhibit";
  fe[[f]](s, us, cf, (-219, -607, 294), (0, 96.66, 0), "ruby_museum_interact");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_museum_interacts_cs";
  s.alias1 = "dx_zm_ruwn_rbyw_thur_rw2mddln1";
  s.alias2 = "dx_zm_ruwn_rbyw_thur_rw2mddln2";
  s.name = "script_struct_exhibit_vo";
  fe[[f]](s, us, cf, (-299, -616, 294), (0, 96.66, 0), "ruby_museum_interact", undefined, "ruby_museum_dagger");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_museum_interacts_cs";
  s.name = "script_struct_exhibit";
  fe[[f]](s, us, cf, (23, 533, 291), (0, 276.92, 0), "ruby_museum_interact");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_museum_interacts_cs";
  s.name = "script_struct_exhibit";
  fe[[f]](s, us, cf, (305.12, 178.04, 292.36), (0, 184.74, 0), "ruby_museum_interact");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_museum_interacts_cs";
  s.alias1 = "dx_zm_ruwn_rbyw_thur_rw2mmrdln1";
  s.alias2 = "dx_zm_ruwn_rbyw_thur_rw2mmrdln2";
  s.name = "script_struct_exhibit_vo";
  fe[[f]](s, us, cf, (101.12, 387.04, 300.36), (0, 184.74, 0), "ruby_museum_interact", undefined, "ruby_museum_martian_relic");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_museum_interacts_cs";
  s.name = "script_struct_exhibit";
  fe[[f]](s, us, cf, (-448.88, -836.46, 299.86), (0, 186.29, 0), "ruby_museum_interact");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_ruby_script_museum_interacts_cs");
}