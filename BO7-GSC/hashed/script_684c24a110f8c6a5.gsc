/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_684c24a110f8c6a5.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_1612720317449093;

function private autoexec __init__system__() {
  system::register(#"hash_743ca4913bdfa59d", undefined, &function_496045873104add8, undefined);
}

function function_496045873104add8() {
  level thread function_c09917d40dc468b7();
  level._effect["relic_perk_machines_give_random_perks"] = loadfxasset("vfx_sat_gameplay_zm_r_mod_random");
}

function function_c09917d40dc468b7() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"hash_1b8617771672b354", &function_dc68e6f2d1a99727, &function_cb534878d9dde862);
}

function function_dc68e6f2d1a99727() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_1798131fa56a0fbb");
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_cb534878d9dde862() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_f9cefde5c456883b");
  }

  wait 1;

  iprintlnbold("<dev string:x56>");
}