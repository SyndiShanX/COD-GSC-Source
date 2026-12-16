/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_748ef65dd8da00b6.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_6168ef0f8e83a9ca;

function private autoexec __init__system__() {
  system::register(#"hash_5d68e7c85b6f79b", undefined, &function_527d76ce6b1cd85b, undefined);
}

function function_527d76ce6b1cd85b() {
  level thread function_a127f269f1b41e86();
}

function function_a127f269f1b41e86() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"hash_36bc7ab5ef9c8d9f", &function_e91ecbdb201440c, &function_63a6005aea292bf3);
}

function function_e91ecbdb201440c() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    level utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_70586852998134e2");
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_63a6005aea292bf3() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    level utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_c3f6cb2e4d0c662");
  }

  wait 1;

  iprintlnbold("<dev string:x49>");
}