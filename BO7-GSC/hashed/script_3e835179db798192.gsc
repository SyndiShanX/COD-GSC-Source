/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3e835179db798192.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_bfd524631ba27e3a;

function private autoexec __init__system__() {
  system::register(#"hash_7759fd5834dc2894", undefined, &function_7d9bf169b2bc0c97, undefined);
}

function function_7d9bf169b2bc0c97() {
  level thread function_5271f176b46d5cf6();
}

function function_5271f176b46d5cf6() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"no_arsenal", &function_80c53d48928c8094, &function_927a34c97a3e6adb);
}

function function_80c53d48928c8094() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_cce3eee982ef66e2");
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_927a34c97a3e6adb() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_37ca20a5ed12d462");
  }

  wait 1;

  iprintlnbold("<dev string:x41>");
}