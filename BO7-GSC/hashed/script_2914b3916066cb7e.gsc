/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2914b3916066cb7e.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_scarab_script_black_room_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_scarab_script_black_room_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_scarab_script_black_room_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_scarab_script_black_room_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_scarab_script_black_room_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_scarab_script_black_room_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_scarab_script_black_room_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_scarab_script_black_room_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_black_room_cs";
  s.name = "temple_2";
  fe[[f]](s, us, cf, (-3792.65, 2662.18, 1593), (0, 314.2, 0), "black_room_portal", "cspf_0_auto15132474903529437213");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_black_room_cs";
  s.name = "temple_3";
  fe[[f]](s, us, cf, (-5879.38, -928.19, 1673.94), (0, 180, 0), "black_room_portal", "cspf_0_auto10576586995787772830");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_black_room_cs";
  s.name = "temple_4";
  fe[[f]](s, us, cf, (3733.34, 2144.71, 1875.5), (0, 315.14, 0), "black_room_portal", "cspf_0_auto11125090541932177243");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_black_room_cs";
  fe[[f]](s, us, cf, (4920, -1575, 1529), (0, 180, 0), "black_room_center");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_black_room_cs";
  fe[[f]](s, us, cf, (5224, -1575, 1529), (0, 180, 0), "black_room_player_transport");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_black_room_cs";
  fe[[f]](s, us, cf, (4122.5, -2391, 1305), (0, 180.88, 0), "cspf_0_auto7733065570360506469");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_black_room_cs";
  fe[[f]](s, us, cf, (-3675.5, 2558, 1512), (0, 0, 0), "cspf_0_auto18006420777393432375");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_black_room_cs";
  fe[[f]](s, us, cf, (-6022, -940.5, 1616), (0, 0, 0), "cspf_0_auto9572323405812869053");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_black_room_cs";
  fe[[f]](s, us, cf, (3824, 2064, 1814), (0, 0, 0), "cspf_0_auto13773883606427170331");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_black_room_cs";
  fe[[f]](s, us, cf, (4920, -1577, 1557), (0, 180, 0), "cage_fx_origin");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_black_room_cs";
  fe[[f]](s, us, cf, (4188.5, -2389.5, 1307), (0, 178.46, 0), "cspf_0_auto7792535058605645667", "cspf_0_auto7733065570360506469");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_black_room_cs";
  fe[[f]](s, us, cf, (-3737.5, 2622.5, 1512), (0, 313.73, 0), "cspf_0_auto15132474903529437213", "cspf_0_auto18006420777393432375");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_black_room_cs";
  fe[[f]](s, us, cf, (-5942, -940, 1616), (0, 179.09, 0), "cspf_0_auto10576586995787772830", "cspf_0_auto9572323405812869053");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_black_room_cs";
  fe[[f]](s, us, cf, (3776, 2112.5, 1814), (0, 314.89, 0), "cspf_0_auto11125090541932177243", "cspf_0_auto13773883606427170331");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_script_black_room_cs";
  s.name = "temple_1";
  fe[[f]](s, us, cf, (4258.78, -2399.05, 1378.5), (0, 0, 0), "black_room_portal", "cspf_0_auto7792535058605645667");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_scarab_script_black_room_cs");
}