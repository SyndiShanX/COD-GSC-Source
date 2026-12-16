/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_45652be973ade5d6.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace mp_sat_avalon_quad_03_ob_infil_cs;

function private autoexec __init__system__() {
  system::register(#"mp_sat_avalon_quad_03_ob_infil_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("mp_sat_avalon_quad_03_ob_infil_cs")) {
    return;
  }

  if(!create_script_utility::filter("mp_sat_avalon_quad_03_ob_infil_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("mp_sat_avalon_quad_03_ob_infil_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "mp_sat_avalon_quad_03_ob_infil_cs");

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

  s create_script_utility::cs_setup_arrays(us, "mp_sat_avalon_quad_03_ob_infil_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "mp_sat_avalon_quad_03_ob_infil_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_point";
  s.tier = "4";
  fe[[f]](s, us, cf, (-58675, -578, 5000), (0, 0, 0), "ob_infil_point");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_point";
  s.tier = "4";
  fe[[f]](s, us, cf, (-56102, -1135, 5000), (0, 0, 0), "ob_infil_point");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_point";
  s.tier = "4";
  fe[[f]](s, us, cf, (-53456, -926, 5000), (0, 0, 0), "ob_infil_point");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_point";
  s.tier = "4";
  fe[[f]](s, us, cf, (-55124, -2638, 5000), (0, 0, 0), "ob_infil_point");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_point";
  s.tier = "4";
  fe[[f]](s, us, cf, (-57342, -3532, 5000), (0, 0, 0), "ob_infil_point");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_point";
  s.tier = "4";
  fe[[f]](s, us, cf, (-46701, -11704, 5000), (0, 0, 0), "ob_infil_point");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_point";
  s.tier = "4";
  fe[[f]](s, us, cf, (-44118, -13924, 5000), (0, 0, 0), "ob_infil_point");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_point";
  s.tier = "4";
  fe[[f]](s, us, cf, (-48650, -17364, 5000), (0, 0, 0), "ob_infil_point");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_point";
  s.tier = "4";
  fe[[f]](s, us, cf, (-43963, -20015, 5000), (0, 0, 0), "ob_infil_point");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_point";
  s.tier = "4";
  fe[[f]](s, us, cf, (-48778, -24223, 5000), (0, 0, 0), "ob_infil_point");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_point";
  s.tier = "4";
  fe[[f]](s, us, cf, (-49102, -28883, 5000), (0, 0, 0), "ob_infil_point");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_point";
  s.tier = "4";
  fe[[f]](s, us, cf, (-48172, -31710, 5000), (0, 0, 0), "ob_infil_point");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_point";
  s.tier = "4";
  fe[[f]](s, us, cf, (-40622, -26726, 5000), (0, 0, 0), "ob_infil_point");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_point";
  fe[[f]](s, us, cf, (-43289, -37447, 5000), (0, 0, 0), "ob_infil_point");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_point";
  fe[[f]](s, us, cf, (-41430, -38365, 5000), (0, 0, 0), "ob_infil_point");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_point";
  fe[[f]](s, us, cf, (-40388, -40505, 5000), (0, 0, 0), "ob_infil_point");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_point";
  fe[[f]](s, us, cf, (-38792, -43184, 5000), (0, 0, 0), "ob_infil_point");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_point";
  fe[[f]](s, us, cf, (-36782, -43776, 5000), (0, 0, 0), "ob_infil_point");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_point";
  fe[[f]](s, us, cf, (-38654, -47013, 5000), (0, 0, 0), "ob_infil_point");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_point";
  fe[[f]](s, us, cf, (-35226, -46919, 5000), (0, 0, 0), "ob_infil_point");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_look_at_4";
  s.tier = "4";
  fe[[f]](s, us, cf, (-31950, -31360, 0), (0, 0, 0), "ob_infil_lookat");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_point";
  fe[[f]](s, us, cf, (-35923, -40338, 5000), (0, 0, 0), "ob_infil_point");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_point";
  fe[[f]](s, us, cf, (-37549, -42520, 5000), (0, 0, 0), "ob_infil_point");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_point";
  fe[[f]](s, us, cf, (-35957, -42075, 5000), (0, 0, 0), "ob_infil_point");
  s = {};
  s.var_c58c73b693c2719b = "mp_sat_avalon_quad_03_ob_infil_cs";
  s.name = "infil_point";
  fe[[f]](s, us, cf, (-36495, -38138, 5000), (0, 0, 0), "ob_infil_point");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("mp_sat_avalon_quad_03_ob_infil_cs");
}