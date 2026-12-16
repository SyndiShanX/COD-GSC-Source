/*****************************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_necrotic_fan_create_script.gsc
*****************************************************************************************/

#using scripts\common\create_script_utility;
#using scripts\common\utility;

#namespace zm_sat_hornet_necrotic_fan_create_script;

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_hornet_necrotic_fan_create_script")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_hornet_necrotic_fan_create_script")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_hornet_necrotic_fan_create_script");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_hornet_necrotic_fan_create_script");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_hornet_necrotic_fan_create_script");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_hornet_necrotic_fan_create_script");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_necrotic_fan_create_script";
  fe[[f]](s, us, cf, (33073, 41842, 16663), (0, 0, 0), "nf_blocker");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_necrotic_fan_create_script";
  fe[[f]](s, us, cf, (33321, 43058, 16753), (0, 0, 0), "nf_blocker");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_necrotic_fan_create_script";
  fe[[f]](s, us, cf, (32808.5, 42669.5, 16685), (0, 0, 0), "nf_blocker");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_necrotic_fan_create_script";
  s.script_scenescriptbundle = "sat_cin_zm_vig_death_diana";
  fe[[f]](s, us, cf, (33390, 42226, 16626), (0, 0, 0), "sat_cin_zm_vig_death_diana");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_necrotic_fan_create_script";
  fe[[f]](s, us, cf, (32192.5, 42239.5, 16672), (0, 0, 0), "nf_blocker");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_necrotic_fan_create_script";
  fe[[f]](s, us, cf, (32562, 41886, 16674), (0, 0, 0), "nf_blocker");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_necrotic_fan_create_script";
  fe[[f]](s, us, cf, (34340, 42274, 16685), (0, 0, 0), "nf_blocker");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_necrotic_fan_create_script";
  fe[[f]](s, us, cf, (33250.5, 41042.5, 16634), (0, 0, 0), "nf_blocker");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_necrotic_fan_create_script";
  fe[[f]](s, us, cf, (33694, 41828, 16671), (0, 0, 0), "nf_blocker");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_necrotic_fan_create_script";
  fe[[f]](s, us, cf, (34095.5, 41541.5, 16686), (0, 0, 0), "nf_blocker");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_necrotic_fan_create_script";
  s.script_scenescriptbundle = "sat_cin_zm_hornet_outro";
  fe[[f]](s, us, cf, (33390, 42226, 16626), (0, 0, 0), "sat_cin_zm_hornet_outro");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_hornet_necrotic_fan_create_script";
  fe[[f]](s, us, cf, (0, 0, 0), (0, 0, 0));
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_hornet_necrotic_fan_create_script");
}