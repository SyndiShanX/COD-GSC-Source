/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1be84237c9d67451.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace mp_sat_avalon_quad_03_ob_pvp_spawns_cs;

function private autoexec __init__system__() {
  system::register(#"mp_sat_avalon_quad_03_ob_pvp_spawns_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("mp_sat_avalon_quad_03_ob_pvp_spawns_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("mp_sat_avalon_quad_03_ob_pvp_spawns_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "mp_sat_avalon_quad_03_ob_pvp_spawns_cs");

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

  s create_script_utility::cs_setup_arrays(us, "mp_sat_avalon_quad_03_ob_pvp_spawns_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "mp_sat_avalon_quad_03_ob_pvp_spawns_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_pvp_spawns_cs";
  s.name = "pvp_spawn";
  s.variantname = "content_struct";
  fe[[f]](s, us, cf, (-19009, -42331, 558), (0, 0, 0), "pvp_spawn");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_pvp_spawns_cs";
  s.name = "pvp_spawn";
  s.variantname = "content_struct";
  fe[[f]](s, us, cf, (-15386.9, -22554.4, 429.3), (0, 0, 0), "pvp_spawn");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_pvp_spawns_cs";
  s.name = "pvp_spawn";
  s.variantname = "content_struct";
  fe[[f]](s, us, cf, (-33565, -33104, 677), (0, 0, 0), "pvp_spawn");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_pvp_spawns_cs";
  s.name = "pvp_spawn";
  s.variantname = "content_struct";
  fe[[f]](s, us, cf, (-31887, -22931, 806), (0, 0, 0), "pvp_spawn");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_pvp_spawns_cs";
  s.name = "pvp_spawn";
  s.variantname = "content_struct";
  fe[[f]](s, us, cf, (-36630.7, -16430.6, 386.5), (0, 0, 0), "pvp_spawn");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_pvp_spawns_cs";
  s.name = "pvp_spawn";
  s.variantname = "content_struct";
  fe[[f]](s, us, cf, (-37463, -40284, 1068), (0, 0, 0), "pvp_spawn");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_pvp_spawns_cs";
  s.name = "pvp_spawn";
  s.variantname = "content_struct";
  fe[[f]](s, us, cf, (-44482, -24543, 380), (0, 0, 0), "pvp_spawn");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_pvp_spawns_cs";
  s.name = "pvp_spawn";
  s.variantname = "content_struct";
  fe[[f]](s, us, cf, (-23986, -49228, 138), (0, 0, 0), "pvp_spawn");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_pvp_spawns_cs";
  s.name = "pvp_spawn";
  s.variantname = "content_struct";
  fe[[f]](s, us, cf, (-31884.3, -12416.7, 119.7), (0, 0, 0), "pvp_spawn");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_pvp_spawns_cs";
  s.name = "pvp_spawn";
  s.variantname = "content_struct";
  fe[[f]](s, us, cf, (-22195, -30673, 670), (0, 0, 0), "pvp_spawn");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_pvp_spawns_cs";
  s.name = "pvp_spawn";
  s.variantname = "content_struct";
  fe[[f]](s, us, cf, (-30223, -54746, 491), (0, 0, 0), "pvp_spawn");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_pvp_spawns_cs";
  s.name = "pvp_spawn";
  s.variantname = "content_struct";
  fe[[f]](s, us, cf, (-26127.5, -13773.6, 932.2), (0, 0, 0), "pvp_spawn");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_pvp_spawns_cs";
  s.name = "pvp_spawn";
  s.variantname = "content_struct";
  fe[[f]](s, us, cf, (-48936, -15376, 85), (0, 0, 0), "pvp_spawn");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_pvp_spawns_cs";
  s.name = "pvp_spawn";
  s.variantname = "content_struct";
  fe[[f]](s, us, cf, (-12731, -29810, 215), (0, 0, 0), "pvp_spawn");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_pvp_spawns_cs";
  s.name = "pvp_spawn";
  s.variantname = "content_struct";
  fe[[f]](s, us, cf, (-34258, -48593, 550), (0, 0, 0), "pvp_spawn");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_pvp_spawns_cs";
  s.name = "pvp_spawn";
  s.variantname = "content_struct";
  fe[[f]](s, us, cf, (-29364, -39996, 658), (0, 0, 0), "pvp_spawn");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_pvp_spawns_cs";
  s.name = "pvp_spawn";
  s.variantname = "content_struct";
  fe[[f]](s, us, cf, (-45545.3, -6899.8, 323.3), (0, 0, 0), "pvp_spawn");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_pvp_spawns_cs";
  s.name = "pvp_spawn";
  s.variantname = "content_struct";
  fe[[f]](s, us, cf, (-47600, -31766, 422), (0, 0, 0), "pvp_spawn");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("mp_sat_avalon_quad_03_ob_pvp_spawns_cs");
}