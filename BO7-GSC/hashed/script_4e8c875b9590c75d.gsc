/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4e8c875b9590c75d.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_365d70fb70c8962b;

function private autoexec __init__system__() {
  system::register(#"hash_a4fa8f38ead22221", undefined, &function_cd89d3d8c24261c0, undefined);
}

function function_cd89d3d8c24261c0() {
  level thread function_295918373c3cca97();
}

function function_295918373c3cca97() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"mimics_infiltrate", &function_bcdcd346fbeea183, &function_92a14b6416ca8dbe);
}

function function_bcdcd346fbeea183() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    var_7d4c78b7d42d3e = level.var_6b7d0ff3117537fa[#"mimics_infiltrate"].var_e459055b1abf306e;
    var_890e01022cbb2e0a = level.var_6b7d0ff3117537fa[#"mimics_infiltrate"].var_fab5fba4572960f2;
    level utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_fbbb0712f33c62e6", var_7d4c78b7d42d3e, undefined, undefined, var_890e01022cbb2e0a);
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_92a14b6416ca8dbe() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    level.var_d387a7914df3c24a.var_17778bfafdc97691 = 0;
  }

  wait 1;

  iprintlnbold("<dev string:x48>");
}