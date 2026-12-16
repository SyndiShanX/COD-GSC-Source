/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7daa97abe1af8e61.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\utility;

#namespace saw_cq_crash_sites_avalon_cs;

function main(unused, unused2) {
  if(utility::flag_exist("saw_cq_crash_sites_avalon_cs")) {
    return;
  }

  if(!create_script_utility::filter("saw_cq_crash_sites_avalon_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("saw_cq_crash_sites_avalon_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "saw_cq_crash_sites_avalon_cs");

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

  s create_script_utility::cs_setup_arrays(us, "saw_cq_crash_sites_avalon_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "saw_cq_crash_sites_avalon_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "0";
  fe[[f]](s, us, cf, (11952, 23968, 1072), (0, 0, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "4";
  fe[[f]](s, us, cf, (6014, -3760, 801.02), (360, 360, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "7";
  fe[[f]](s, us, cf, (11966, 5434, 369.02), (360, 360, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "3";
  fe[[f]](s, us, cf, (-12998, 5714, 1217.02), (360, 360, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "10";
  fe[[f]](s, us, cf, (13398, 16318, 38.77), (0, 336, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "2";
  fe[[f]](s, us, cf, (31516, 12408, 814), (0, 0, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "12";
  fe[[f]](s, us, cf, (30256, 5212, 702), (0, 0, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "5";
  fe[[f]](s, us, cf, (-24, 5042, 175.18), (0, 0, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "8";
  fe[[f]](s, us, cf, (21030, 21284, 706), (0, 0, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "13";
  fe[[f]](s, us, cf, (30798, -24626, 582), (0, 0, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "14";
  fe[[f]](s, us, cf, (10692, -33306, 4338), (0, 0, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "15";
  fe[[f]](s, us, cf, (-24396, -13854, 1420), (0, 0, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "16";
  fe[[f]](s, us, cf, (-27992, -29122, 938), (0, 0, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "18";
  fe[[f]](s, us, cf, (-12516, 31412, 656), (0, 0, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "20";
  fe[[f]](s, us, cf, (-16758, -2628, 1628), (0, 0, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "21";
  fe[[f]](s, us, cf, (-1240, -19544, 232.95), (0, 332, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "22";
  fe[[f]](s, us, cf, (26868, -13682, 677.85), (0, 0, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "23";
  fe[[f]](s, us, cf, (-33540, -3182, 604), (0, 0, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "9";
  fe[[f]](s, us, cf, (43632, -10742, 582), (0, 0, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "1";
  fe[[f]](s, us, cf, (-14968, 12852, 1125.02), (0, 0, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "6";
  fe[[f]](s, us, cf, (10318, 41956, 1557.02), (360, 360, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "19";
  fe[[f]](s, us, cf, (22412, -20236, 361.02), (0, 0, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "24";
  fe[[f]](s, us, cf, (-38428, 12088, 236), (0, 0, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "25";
  fe[[f]](s, us, cf, (-15394, -19428, 590), (0, 0, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "11";
  fe[[f]](s, us, cf, (29408, 31034, 3014), (0, 0, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "26";
  fe[[f]](s, us, cf, (-22876, 30916, 2642), (0, 0, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  s = {};
  s.var_c58c73b693c2719b = "saw_cq_crash_sites_avalon_cs";
  s.script_index = "17";
  fe[[f]](s, us, cf, (28970, -4992, 338), (0, 0, 0), undefined, undefined, "ironclad_crash_site", undefined, undefined, undefined, undefined, 1000);
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("saw_cq_crash_sites_avalon_cs");
}