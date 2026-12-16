/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4cb9e2d1627cbe74.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_aac3f01b28d67012;

function private autoexec __init__system__() {
  system::register(#"hash_a124d7cc68d8a188", undefined, &function_63c481970894f39, undefined);
}

function function_63c481970894f39() {
  level thread function_c83867ae4483cc2e();
}

function function_c83867ae4483cc2e() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"hash_a0057b82df40c0ad", &function_d9329f905a16db48, &function_763c1e8ff402a81f);
}

function function_d9329f905a16db48() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_e632fde24edc95ba");
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_763c1e8ff402a81f() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_27b0c2185066ee3a");
  }

  wait 1;

  iprintlnbold("<dev string:x46>");
}