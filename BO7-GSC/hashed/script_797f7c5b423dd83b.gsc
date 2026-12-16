/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_797f7c5b423dd83b.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_cd11ac6b11092c64;

function private autoexec __init__system__() {
  system::register(#"hash_491876eb20559a1a", undefined, &function_bec1ffb3c0a1ca47, undefined);
}

function function_bec1ffb3c0a1ca47() {
  level thread function_d1b25e93d7f7ee20();
}

function function_d1b25e93d7f7ee20() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"hash_6338753196da732b", &function_9d41b22bb38f58ee, &function_c9e4f7b97bde67ed);
}

function function_9d41b22bb38f58ee() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_545ec0b85eae52fc");
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_c9e4f7b97bde67ed() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_8d7cb05856e28f7c");
  }

  wait 1;

  iprintlnbold("<dev string:x50>");
}