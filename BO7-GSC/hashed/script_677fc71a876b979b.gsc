/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_677fc71a876b979b.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_2662a1dbfc1df441;

function private autoexec __init__system__() {
  system::register(#"hash_aff0137402fc285f", undefined, &function_e47656f085246f86, undefined);
}

function function_e47656f085246f86() {
  level._effect["vfx_perk_dw_aoe_exp"] = loadfxasset("vfx_t10_gameplay_zm_dead_wire_elec_ball");
  level._effect["vfx_perk_dw_aoe_exp_end_disappear"] = loadfxasset("vfx_t10_gameplay_zm_dead_wire_elec_ball_disappear");
  level thread function_7b052897240930dd();
}

function function_7b052897240930dd() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"hash_4783aea15d61b4da", &function_91160392a6076cd5, &function_c0073e12bad0edc8);
}

function function_91160392a6076cd5() {
  params = {};
  params.spawnradius = level.var_6b7d0ff3117537fa[#"hash_4783aea15d61b4da"].spawnradius;
  params.damageradius = level.var_6b7d0ff3117537fa[#"hash_4783aea15d61b4da"].damageradius;
  params.tickrate = level.var_6b7d0ff3117537fa[#"hash_4783aea15d61b4da"].tickrate;
  params.var_66691c6b8ccdeb7b = level.var_6b7d0ff3117537fa[#"hash_4783aea15d61b4da"].var_66691c6b8ccdeb7b;
  params.var_d8738ec9cef3fcdb = level.var_6b7d0ff3117537fa[#"hash_4783aea15d61b4da"].var_d8738ec9cef3fcdb;
  params.var_1fc0ceac8cf654c8 = level.var_6b7d0ff3117537fa[#"hash_4783aea15d61b4da"].var_1fc0ceac8cf654c8;
  params.var_934c3232f51d2a7b = level.var_6b7d0ff3117537fa[#"hash_4783aea15d61b4da"].var_934c3232f51d2a7b;

  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_60d40f03c28a1599", params);
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_c0073e12bad0edc8() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_a251d339c4146e19");
  }

  wait 1;

  iprintlnbold("<dev string:x46>");
}