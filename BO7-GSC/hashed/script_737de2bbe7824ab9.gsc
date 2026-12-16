/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_737de2bbe7824ab9.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_ruby_script_survival_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_ruby_script_survival_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_ruby_script_survival_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_ruby_script_survival_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_ruby_script_survival_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_ruby_script_survival_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_ruby_script_survival_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_ruby_script_survival_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (4059, -41330, -12299), (0, 0, 0), undefined, "cspf_0_auto3842517081695162189", "survival_zone_temple");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (3958, -41404, -12492), (0, 0, 0), "cspf_0_auto3842517081695162189", "cspf_0_auto16773791663801158588", "survival_pap_set_zone_temple");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (4169, -41203.5, -12492), (0, 0, 0), "survival_spawn_set_zone_temple", "cspf_0_auto11274533013500027363");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (4207.5, -40922, -12804), (0, 270, 0), "cspf_0_auto11274533013500027363");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (3063.6, -42356.5, -13008), (0, 0, 0), "survival_round_accelerant_zone_temple");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (4079, -40921.5, -12804), (0, 270, 0), "cspf_0_auto11274533013500027363");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (4137.5, -40929, -12804), (0, 270, 0), "cspf_0_auto11274533013500027363");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (4014, -40924, -12804), (0, 270, 0), "cspf_0_auto11274533013500027363");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (4086, -41479, -12492), (0, 0, 0), "cspf_0_auto3842517081695162189", "cspf_0_auto2218153191670014700", "survival_wallbuy_set_zone_temple");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (3971.5, -41504.5, -12492), (0, 0, 0), "cspf_0_auto3842517081695162189", "cspf_0_auto11361195287378062176", "anywhere_but_here_spawn_set_zone_temple");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (3644, -40953.5, -12804), (0, 0, 0), "cspf_0_auto11361195287378062176");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (3617.5, -41011.5, -12804), (0, 0, 0), "cspf_0_auto11361195287378062176");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (3707.5, -40930.5, -12804), (0, 0, 0), "cspf_0_auto11361195287378062176");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (4589.66, -40994.5, -12804), (0, 193.83, 0), "cspf_0_auto11361195287378062176");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (4601.53, -40931.8, -12804), (0, 193.83, 0), "cspf_0_auto11361195287378062176");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (4533.5, -41032, -12804), (0, 193.83, 0), "cspf_0_auto11361195287378062176");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (3412, -42372.5, -13060), (0, 0, 0), "cspf_0_auto11361195287378062176");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (3460, -42448.5, -13060), (0, 0, 0), "cspf_0_auto11361195287378062176");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (3245.5, -42266.5, -13060), (0, 0, 0), "cspf_0_auto11361195287378062176");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (4186.5, -42093, -12930), (0, 0, 0), "cspf_0_auto11361195287378062176");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (4124.5, -42047, -12930), (0, 0, 0), "cspf_0_auto11361195287378062176");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (4054.5, -42091, -12930), (0, 0, 0), "cspf_0_auto11361195287378062176");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (5029.18, -42474.6, -12994), (0, 130, 0), "cspf_0_auto11361195287378062176");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (4927.8, -42555.7, -12994), (0, 130, 0), "cspf_0_auto11361195287378062176");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (5032.5, -42583, -12994), (0, 130, 0), "cspf_0_auto11361195287378062176");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (4000.31, -41510.5, -13026), (0, 276, 0), "cspf_0_auto11361195287378062176");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (4199.58, -41498, -13026), (0, 276, 0), "cspf_0_auto11361195287378062176");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_script_survival_cs";
  s.groupid = "zone_temple";
  fe[[f]](s, us, cf, (4086.5, -41449, -13026), (0, 276, 0), "cspf_0_auto11361195287378062176");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_ruby_script_survival_cs");
}