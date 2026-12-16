/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2d10569578747f4c.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_6635e8ebd719a3cf;

function private autoexec __init__system__() {
  system::register(#"hash_bc5ccef015c33ac7", undefined, &function_641c77d84abd5726, undefined);
}

function function_641c77d84abd5726() {
  level thread function_a5ea686cb367cc69();
}

function function_a5ea686cb367cc69() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"hash_1f4641af054a8ca", &function_9ee84d01d9be345d, &function_55ba0801b7e5dcb0);
}

function function_9ee84d01d9be345d() {
  params = {};
  params.var_786c9fa7547cf486 = level.var_6b7d0ff3117537fa[#"hash_1f4641af054a8ca"].var_c424a3ded13d25ce;

  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_71dc99d0008764c5", params);
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_55ba0801b7e5dcb0() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_252bece89d291145");
  }

  wait 1;

  iprintlnbold("<dev string:x49>");
}