/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_73e4e47f896b8240.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\utility;

#namespace mp_saw_mechanics_cradle_gas_cs;

function main(unused, unused2) {
  if(utility::flag_exist("mp_saw_mechanics_cradle_gas_cs")) {
    return;
  }

  if(!create_script_utility::filter("mp_saw_mechanics_cradle_gas_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("mp_saw_mechanics_cradle_gas_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "mp_saw_mechanics_cradle_gas_cs");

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

  s create_script_utility::cs_setup_arrays(us, "mp_saw_mechanics_cradle_gas_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "mp_saw_mechanics_cradle_gas_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "mp_saw_mechanics_cradle_gas_cs";
  s.activity_bundle = "saw_activity_bongo_cradle_gas_bomb";
  s.name = "CRADLE_GAS_MAGICBOX_RIGHT";
  fe[[f]](s, us, cf, (840, -2112, -520), (0, 0, 0), "activity_nexus_variant", "CRADLE_GAS_MAGICBOX_RIGHT", undefined, "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_saw_mechanics_cradle_gas_cs";
  s.name = "CRADLE_GAS_MAGICBOX_RIGHT_MISSILE_IMPACT";
  fe[[f]](s, us, cf, (1160, -2112, -520), (0, -90, 0), "CRADLE_GAS_MAGICBOX_RIGHT", undefined, "missile_impact", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_saw_mechanics_cradle_gas_cs";
  s.activity_bundle = "saw_activity_bongo_cradle_gas_bomb";
  s.name = "CRADLE_GAS_MAGICBOX_LEFT";
  fe[[f]](s, us, cf, (552, -2112, -520), (0, 0, 0), "activity_nexus_variant", "CRADLE_GAS_MAGICBOX_LEFT", undefined, "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_saw_mechanics_cradle_gas_cs";
  s.name = "CRADLE_GAS_MAGICBOX_LEFT_missile_impact";
  fe[[f]](s, us, cf, (224, -2112, -520), (0, 90, 0), "CRADLE_GAS_MAGICBOX_LEFT", undefined, "missile_impact", undefined, undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_saw_mechanics_cradle_gas_cs";
  s.activity_bundle = "saw_activity_bongo_cradle_gas_bomb_mangler";
  s.name = "CRADLE_GAS_MANGLER_CENTER";
  fe[[f]](s, us, cf, (712, -2792, -520), (0, 0, 0), "activity_nexus_variant", "CRADLE_GAS_MANGLER_CENTER", undefined, "activity_link", undefined, (0, 0, 0), (0, 0, 0));
  s = {};
  s.var_c58c73b693c2719b = "mp_saw_mechanics_cradle_gas_cs";
  s.name = "CRADLE_GAS_MANGLER_CENTER_missile_impact";
  fe[[f]](s, us, cf, (712, -2792, -520), (0, 0, 0), "CRADLE_GAS_MANGLER_CENTER", undefined, "missile_impact", undefined, undefined, (0, 0, 0), (0, 0, 0));
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("mp_saw_mechanics_cradle_gas_cs");
}