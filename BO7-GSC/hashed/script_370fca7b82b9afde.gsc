/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_370fca7b82b9afde.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_771edb71374fd13e;

function private autoexec __init__system__() {
  system::register(#"hash_bde6704db4d1bae0", undefined, &function_fb3b08378fc5f513, undefined);
}

function function_fb3b08378fc5f513() {
  level thread function_75595be4d36b8bc2();
}

function function_75595be4d36b8bc2() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"hash_88a2e12b2adfe68f", &function_22b7cc463678af18, &function_d7912624ee5ef50f);
}

function function_22b7cc463678af18() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_55a9a58c14db7f76");
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_d7912624ee5ef50f() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_bc21eef9c580b8f6");
  }

  wait 1;

  iprintlnbold("<dev string:x52>");
}