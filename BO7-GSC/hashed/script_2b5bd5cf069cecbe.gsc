/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2b5bd5cf069cecbe.gsc
**********************************************/

#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_sat_ruby_teleport_back_cs;

function private autoexec __init__system__() {
  system::register(#"zm_sat_ruby_teleport_back_cs", undefined, &function_b39ecd3d51489472, undefined);
}

function private function_b39ecd3d51489472() {
  thread structs_init();
}

function private structs_init() {
  main();
}

function main(unused, unused2) {
  if(utility::flag_exist("zm_sat_ruby_teleport_back_cs")) {
    return;
  }

  if(!create_script_utility::filter("zm_sat_ruby_teleport_back_cs")) {
    return;
  }

  us = create_script_utility::function_4579dd5df27ceeca();
  utility::flag_init("zm_sat_ruby_teleport_back_cs");
  s = {};
  level thread cs_return_and_wait_for_flag(us, s, "zm_sat_ruby_teleport_back_cs");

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

  s create_script_utility::cs_setup_arrays(us, "zm_sat_ruby_teleport_back_cs");
  create_script_utility::cs_flags_init(s);
  level thread createstructs(s, us, cf);
  level thread create_script_utility::wait_for_flags(s, "zm_sat_ruby_teleport_back_cs");
}

function private createstructs(fe, us, cf) {
  f = &create_script_utility::strike_additem;
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_teleport_back_cs";
  fe[[f]](s, us, cf, (4476, 701.5, 47), (0, 0, 0), "cspf_0_auto14943191313276647055", "cspf_0_auto12838885354152493914");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_teleport_back_cs";
  fe[[f]](s, us, cf, (3839, 819, -43), (0, 247.56, 0), "cspf_0_auto18316205288097584319");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_teleport_back_cs";
  fe[[f]](s, us, cf, (4265, 499.5, 278.5), (0, 0, 0), "teleport_back_pos", "cspf_0_auto14943191313276647055");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_teleport_back_cs";
  fe[[f]](s, us, cf, (4395.86, 744.5, -41), (0, 229.42, 0), "cspf_0_auto12838885354152493914");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_teleport_back_cs";
  fe[[f]](s, us, cf, (4491, 630, -41), (0, 229.42, 0), "cspf_0_auto12838885354152493914");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_teleport_back_cs";
  fe[[f]](s, us, cf, (4471, 197.5, 94), (0, 0, 0), "cspf_0_auto14943191313276647055", "cspf_0_auto7468209785617022851");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_teleport_back_cs";
  fe[[f]](s, us, cf, (3968, 777, -43), (0, 239.75, 0), "cspf_0_auto18316205288097584319");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_teleport_back_cs";
  fe[[f]](s, us, cf, (3832.5, 811, 163), (0, 0, 0), "cspf_0_auto14943191313276647055", "cspf_0_auto18316205288097584319");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_teleport_back_cs";
  fe[[f]](s, us, cf, (3628.5, 945, -112.5), (0, 0, 0), "cspf_0_auto18316205288097584319");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_teleport_back_cs";
  fe[[f]](s, us, cf, (3559, 1128, -162.5), (0, 210.23, 0), "cspf_0_auto12717703240842136290");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_teleport_back_cs";
  fe[[f]](s, us, cf, (3488.5, 1236.5, -110.5), (0, 0, 0), "cspf_0_auto14943191313276647055", "cspf_0_auto12717703240842136290");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_teleport_back_cs";
  fe[[f]](s, us, cf, (3468.5, 1294, -164.5), (0, 224.35, 0), "cspf_0_auto12717703240842136290");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_teleport_back_cs";
  fe[[f]](s, us, cf, (3305, 1396, -164.5), (0, 237.74, 0), "cspf_0_auto12717703240842136290");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_teleport_back_cs";
  fe[[f]](s, us, cf, (4449.09, 658.97, -41), (0, 229.42, 0), "cspf_0_auto12838885354152493914");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_teleport_back_cs";
  fe[[f]](s, us, cf, (4489.17, 115.22, -42), (0, 188.65, 0), "cspf_0_auto7468209785617022851");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_teleport_back_cs";
  fe[[f]](s, us, cf, (4356.83, 237.21, -42), (0, 188.65, 0), "cspf_0_auto7468209785617022851");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_teleport_back_cs";
  fe[[f]](s, us, cf, (4420.47, 174.57, -42), (0, 188.65, 0), "cspf_0_auto7468209785617022851");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_teleport_back_cs";
  fe[[f]](s, us, cf, (4475.5, 188.5, -42), (0, 188.65, 0), "cspf_0_auto7468209785617022851");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_teleport_back_cs";
  fe[[f]](s, us, cf, (4406.13, 682.59, -41), (0, 229.42, 0), "cspf_0_auto12838885354152493914");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_teleport_back_cs";
  fe[[f]](s, us, cf, (3904, 820, -43), (0, 259.77, 0), "cspf_0_auto18316205288097584319");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_teleport_back_cs";
  fe[[f]](s, us, cf, (3783.5, 828.5, -43), (0, 252.58, 0), "cspf_0_auto18316205288097584319");
  s = {};
  s.var_c58c73b693c2719b = "zm_sat_ruby_teleport_back_cs";
  fe[[f]](s, us, cf, (3376.5, 1361.5, -164.5), (0, 232.35, 0), "cspf_0_auto12717703240842136290");
  fe utility::ent_flag_set("cs_objects_created");
  function_75f4a755dfd427b6();
}

function private function_75f4a755dfd427b6() {}

function cleanup() {
  create_script_utility::function_c23e4871d58664b5("zm_sat_ruby_teleport_back_cs");
}