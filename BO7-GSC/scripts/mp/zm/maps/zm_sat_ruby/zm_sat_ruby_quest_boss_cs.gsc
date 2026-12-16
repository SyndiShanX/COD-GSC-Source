/************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_quest_boss_cs.gsc
************************************************************************/

#using scripts\common\create_script_utility;
#using scripts\common\utility;

#namespace zm_sat_ruby_quest_boss_cs;

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_ruby_quest_boss_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_ruby_quest_boss_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_ruby_quest_boss_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_ruby_quest_boss_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_ruby_quest_boss_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_ruby_quest_boss_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_quest_boss_cs";
  s.name = "script_struct";
  fe[[f]](s, us, cf, (4130, -48366, -7334), (0, 90, 0), "ruby_boss_uranus_spawn_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_quest_boss_cs";
  s.name = "tower";
  fe[[f]](s, us, cf, (3253, -41606, -12366.5), (0, 0, 0), "ruby_boss_uranus_tower_2_emitter");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_quest_boss_cs";
  s.name = "tower";
  fe[[f]](s, us, cf, (5001, -41606, -12366.5), (0, 0, 0), "ruby_boss_uranus_tower_1_emitter");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_quest_boss_cs";
  s.name = "panel";
  fe[[f]](s, us, cf, (4120.5, -41278.8, -12759.5), (0, 90, 0), "ruby_boss_uranus_panel_interact");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_quest_boss_cs";
  s.name = "toxic_fog_spawn_pos";
  fe[[f]](s, us, cf, (3572, -42330, -12974), (0, 0, 0), "ruby_boss_uranus_toxic_fog_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_quest_boss_cs";
  s.name = "toxic_fog_spawn_pos";
  fe[[f]](s, us, cf, (3591, -41558, -12974), (0, 0, 0), "ruby_boss_uranus_toxic_fog_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_quest_boss_cs";
  s.name = "toxic_fog_spawn_pos";
  fe[[f]](s, us, cf, (4691, -42336, -12974), (0, 0, 0), "ruby_boss_uranus_toxic_fog_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_quest_boss_cs";
  s.name = "toxic_fog_spawn_pos";
  fe[[f]](s, us, cf, (4629, -41554, -12974), (0, 0, 0), "ruby_boss_uranus_toxic_fog_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_quest_boss_cs";
  s.name = "script_struct";
  fe[[f]](s, us, cf, (4130, -41892, -12936.8), (0, 90, 0), "ruby_boss_neptune_spawn_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_quest_boss_cs";
  s.name = "boss_mars_spawn";
  fe[[f]](s, us, cf, (4016.96, -40883.6, -12798.5), (0, 272.86, 0), "boss_mars_spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_quest_boss_cs";
  fe[[f]](s, us, cf, (4120.25, -41180.7, -12804.2), (0, 0, 0), "pedestal_spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_quest_boss_cs";
  s.name = "boss_mars_spawn";
  fe[[f]](s, us, cf, (4080.21, -40883.6, -12798.5), (0, 272.86, 0), "boss_mars_spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_quest_boss_cs";
  s.name = "boss_mars_spawn";
  fe[[f]](s, us, cf, (4147.21, -40884.4, -12798.5), (0, 272.86, 0), "boss_mars_spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_quest_boss_cs";
  s.name = "boss_mars_spawn";
  fe[[f]](s, us, cf, (4215.96, -40886.1, -12798.5), (0, 272.86, 0), "boss_mars_spawn");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_quest_boss_cs";
  fe[[f]](s, us, cf, (4109, -40477.7, -12432.5), (0, 0, 0), "mars_stairs_top");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_quest_boss_cs";
  fe[[f]](s, us, cf, (4109, -40778.2, -12773.8), (0, 0, 0), "mars_stairs_bottom");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_ruby_quest_boss_cs");
}