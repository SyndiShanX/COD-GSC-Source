/****************************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_boss_fight_shadow_soul_cs.gsc
****************************************************************************************/

#using scripts\common\create_script_utility;
#using scripts\common\utility;

#namespace zm_sat_scarab_boss_fight_shadow_soul_cs;

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_scarab_boss_fight_shadow_soul_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_scarab_boss_fight_shadow_soul_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_scarab_boss_fight_shadow_soul_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_scarab_boss_fight_shadow_soul_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_scarab_boss_fight_shadow_soul_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_scarab_boss_fight_shadow_soul_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_boss_fight_shadow_soul_cs";
  fe[[f]](s, us, cf, (3616, 1967, 260), (0, 174, 0), undefined, undefined, "shadow_soul_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_boss_fight_shadow_soul_cs";
  fe[[f]](s, us, cf, (2996, 736, 160), (0, 122, 0), undefined, undefined, "shadow_soul_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_boss_fight_shadow_soul_cs";
  fe[[f]](s, us, cf, (885, 1586, 153), (0, 26, 0), undefined, undefined, "shadow_soul_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_boss_fight_shadow_soul_cs";
  fe[[f]](s, us, cf, (963, 2197, 324), (0, 0, 0), undefined, undefined, "shadow_soul_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_boss_fight_shadow_soul_cs";
  fe[[f]](s, us, cf, (1226, 2737, 333), (0, 330, 0), undefined, undefined, "shadow_soul_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_boss_fight_shadow_soul_cs";
  fe[[f]](s, us, cf, (3277, 1772, 411), (0, 180, 0), undefined, undefined, "shadow_soul_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_boss_fight_shadow_soul_cs";
  fe[[f]](s, us, cf, (3277, 2218, 390), (0, 180, 0), undefined, undefined, "shadow_soul_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_boss_fight_shadow_soul_cs";
  fe[[f]](s, us, cf, (1123, 3374, 214), (0, 312.3, 0), undefined, undefined, "shadow_soul_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_boss_fight_shadow_soul_cs";
  fe[[f]](s, us, cf, (2864.91, 3322.28, 214), (0, 244.59, 0), undefined, undefined, "shadow_soul_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_boss_fight_shadow_soul_cs";
  fe[[f]](s, us, cf, (2323, 605, 259), (0, 122, 0), undefined, undefined, "shadow_soul_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_boss_fight_shadow_soul_cs";
  fe[[f]](s, us, cf, (1292, 984, 233), (0, 122, 0), undefined, undefined, "shadow_soul_pos");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_scarab_boss_fight_shadow_soul_cs";
  fe[[f]](s, us, cf, (3528, 2816, 179), (0, 203.5, 0), undefined, undefined, "shadow_soul_pos");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_scarab_boss_fight_shadow_soul_cs");
}