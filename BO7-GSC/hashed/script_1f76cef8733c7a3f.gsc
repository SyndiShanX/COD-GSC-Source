/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1f76cef8733c7a3f.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_aa797d4c6942d15f;

function private autoexec __init__system__() {
  system::register(#"hash_e75323ca84b8afa9", undefined, &function_ea84f00d35f69eea, undefined);
}

function function_ea84f00d35f69eea() {
  level thread function_a9464337978690c3();
}

function function_a9464337978690c3() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"hash_6358f8a3135ad6e6", &function_9de70041e463e143, &function_a24164fb5888ab7e);
}

function function_9de70041e463e143() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_74e12d08ec24b807");
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_a24164fb5888ab7e() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_10c8316937744987");
  }

  wait 1;

  iprintlnbold("<dev string:x56>");
}