/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5187c1aae546e962.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_d1e0de55b150be0a;

function private autoexec __init__system__() {
  system::register(#"hash_912ef24afd4946b4", undefined, &function_530cec1028dc3a47, undefined);
}

function function_530cec1028dc3a47() {
  level thread function_25dde5d5610e7d46();
}

function function_25dde5d5610e7d46() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"hash_cfa149c96aad097b", &function_2d883f411fd18a94, &function_c1c84cad7eaf18db);
}

function function_2d883f411fd18a94() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_2caa8db4289a072");
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_c1c84cad7eaf18db() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_9eb1ad3b8dd931f2");
  }

  wait 1;

  iprintlnbold("<dev string:x4f>");
}