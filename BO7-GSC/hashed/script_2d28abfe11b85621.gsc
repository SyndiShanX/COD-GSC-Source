/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2d28abfe11b85621.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\utility;

#namespace zm_sat_ruby_initial_player_spawn_points_create_script;

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_ruby_initial_player_spawn_points_create_script")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_ruby_initial_player_spawn_points_create_script")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_ruby_initial_player_spawn_points_create_script");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_ruby_initial_player_spawn_points_create_script");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_ruby_initial_player_spawn_points_create_script");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_ruby_initial_player_spawn_points_create_script");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_initial_player_spawn_points_create_script";
  s.script_int = int(1);
  fe[[f]](s, us, cf, (-2878.25, 141.97, -0.24), (0, 354.3, 0), "initial_spawn_points");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_initial_player_spawn_points_create_script";
  s.script_int = int(2);
  fe[[f]](s, us, cf, (-2930.02, -140.43, -3.16), (0, 1.2, 0), "initial_spawn_points");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_initial_player_spawn_points_create_script";
  s.script_int = int(3);
  fe[[f]](s, us, cf, (-2837.05, 234.87, -2.59), (0, 356.4, 0), "initial_spawn_points");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_initial_player_spawn_points_create_script";
  s.script_int = int(0);
  fe[[f]](s, us, cf, (-2939.43, -285.37, -20.85), (0, 5.3, 0), "initial_spawn_points");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_ruby_initial_player_spawn_points_create_script");
}