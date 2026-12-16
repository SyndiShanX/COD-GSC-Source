/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_697d67b9858ce66a.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\utility;

#namespace mp_saw_mechanics_bongo_target_uplink_cs;

function main(unused, unused2) {
  if(utility::flag_exist("mp_saw_mechanics_bongo_target_uplink_cs")) {
    return;
  }

  if(!create_script_utility::filter("mp_saw_mechanics_bongo_target_uplink_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("mp_saw_mechanics_bongo_target_uplink_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "mp_saw_mechanics_bongo_target_uplink_cs");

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

  s create_script_utility::cs_setup_arrays(us, "mp_saw_mechanics_bongo_target_uplink_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "mp_saw_mechanics_bongo_target_uplink_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_saw_mechanics_bongo_target_uplink_cs";
  s.name = "MECHANICS_UPLINK_STATION";
  fe[[f]](s, us, cf, (-1450, 1950, -512), (0, -90, 0), "MECHANICS_TARGET_UPLINK", undefined, "uplink_station", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_saw_mechanics_bongo_target_uplink_cs";
  s.activity_bundle = "saw_activity_bongo_target_uplink";
  s.name = "MECHANICS_TARGET_UPLINK";
  fe[[f]](s, us, cf, (-1450, 1950, -512), (0, 0, 0), "activity_nexus_variant", "MECHANICS_TARGET_UPLINK", undefined, "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("mp_saw_mechanics_bongo_target_uplink_cs");
}