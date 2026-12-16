/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6d906c794395f895.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\utility;

#namespace mp_jup_st_b_ob_intel_cs;

function main(unused, us) {
  if(utility::flag_exist("mp_jup_st_b_ob_intel_cs")) {
    return;
  }

  if(!isDefined(us)) {
    us = create_script_utility::function_4579dd5df27ceeca();
  }

  utility::flag_init("mp_jup_st_b_ob_intel_cs");
  s = spawnStruct();
  level thread cs_return_and_wait_for_flag(us, s, "mp_jup_st_b_ob_intel_cs");

  if(!create_script_utility::cs_is_starttime()) {
    create_script_utility::endcreatescript(s);
  }
}

function cs_return_and_wait_for_flag(us, s, cf) {
  level endon(#"game_ended");
  create_script_utility::wait_for_cs_flag(cf);

  if(!isDefined(us)) {
    us = "pfx";
  }

  s create_script_utility::cs_setup_arrays(us, "mp_jup_st_b_ob_intel_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "mp_jup_st_b_ob_intel_cs");
}

function createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = create_script_utility::s();
  s.cs_flag = "mp_jup_st_b_ob_intel_cs";
  s.groupid = "deadbolt";
  s.name = "deadbolt_audio_intel";
  fe[[f]](s, us, cf, (1873.5, 23650, 1179), (0, 253.56, 0), "deadbolt_audio_intel", undefined, "intel_s0_deadbolt_audio_neverfun");
  s = create_script_utility::s();
  s.cs_flag = "mp_jup_st_b_ob_intel_cs";
  s.groupid = "deadbolt";
  s.name = "deadbolt_audio_intel";
  fe[[f]](s, us, cf, (878, 32838, 1465.5), (0, 359.32, 0), "deadbolt_audio_intel", undefined, "intel_s0_deadbolt_audio_imafed");
  s = create_script_utility::s();
  s.cs_flag = "mp_jup_st_b_ob_intel_cs";
  s.groupid = "deadbolt";
  s.name = "deadbolt_radio_intel";
  fe[[f]](s, us, cf, (4160, 28153.5, 1035.5), (0, 341.95, 0), "deadbolt_radio_intel", undefined, "intel_s0_deadbolt_radio_welcome");
  s = create_script_utility::s();
  s.cs_flag = "mp_jup_st_b_ob_intel_cs";
  s.groupid = "terminus";
  s.name = "terminus_radio_intel";
  fe[[f]](s, us, cf, (-10560.5, 30022, 1216), (0, 165.72, 0), "terminus_radio_intel", undefined, "intel_s0_terminus_radio_whatdoyou");
  s = create_script_utility::s();
  s.cs_flag = "mp_jup_st_b_ob_intel_cs";
  s.groupid = "stronghold";
  s.name = "terminus_audio_intel_stronghold_b_office_lg_01";
  fe[[f]](s, us, cf, (7848.92, 24942.2, 1198), (0, 343.03, 0), "terminus_audio_intel_warlord");
  s = create_script_utility::s();
  s.cs_flag = "mp_jup_st_b_ob_intel_cs";
  s.name = "note_intel";
  fe[[f]](s, us, cf, (11468.5, 36037.5, 1345), (0, 176.26, 0), "note_intel", undefined, "jup_zm_ob_intel_notes_02");
  s = create_script_utility::s();
  s.cs_flag = "mp_jup_st_b_ob_intel_cs";
  s.groupid = "stronghold";
  s.name = "terminus_audio_intel_stronghold_b_coalplant_office_02";
  fe[[f]](s, us, cf, (-8485.59, 35103.4, 1452.8), (0.99, 84.1, -0.1), "terminus_audio_intel_warlord");
  s = create_script_utility::s();
  s.cs_flag = "mp_jup_st_b_ob_intel_cs";
  s.groupid = "stronghold";
  s.name = "terminus_audio_intel_stronghold_b_store_abandoned_md_01";
  fe[[f]](s, us, cf, (-9188.75, 19172.2, 1672), (0.36, 90.1, 0), "terminus_audio_intel_warlord");
  s = create_script_utility::s();
  s.cs_flag = "mp_jup_st_b_ob_intel_cs";
  s.groupid = "stronghold";
  s.name = "terminus_audio_intel_stronghold_b_factory_md_3s_01";
  fe[[f]](s, us, cf, (5812.57, 31310.2, 1408.6), (0.73, 346.2, -0.24), "terminus_audio_intel_warlord");
  s = create_script_utility::s();
  s.cs_flag = "mp_jup_st_b_ob_intel_cs";
  s.groupid = "stronghold";
  s.name = "terminus_audio_intel_stronghold_b_station_house_01_a";
  fe[[f]](s, us, cf, (10766.2, 36134.7, 1486.62), (1, 85.8, -0.07), "terminus_audio_intel_warlord");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("mp_jup_st_b_ob_intel_cs");
}