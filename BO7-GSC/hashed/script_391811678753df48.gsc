/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_391811678753df48.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_3ed313d23ebc4188;

function private autoexec __init__system__() {
  system::register(#"hash_149a9d3780074f36", undefined, &function_fa89f8622acf8c1d, undefined);
}

function function_fa89f8622acf8c1d() {
  level thread function_a3f4b687bd5c9134();
}

function function_a3f4b687bd5c9134() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"disable_powerups", &function_67d276785f14743a, &function_5c681d3b1ee35399);
}

function function_67d276785f14743a() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    level.var_d387a7914df3c24a.var_a56fc07f056a7549 = 1;
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_5c681d3b1ee35399() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    level.var_d387a7914df3c24a.var_a56fc07f056a7549 = 0;
  }

  wait 1;

  iprintlnbold("<dev string:x43>");
}