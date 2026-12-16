/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4dca6e98baa4f997.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_15205e305e6bd729;

function private autoexec __init__system__() {
  system::register(#"hash_eec81d495648c42b", undefined, &function_fbe00c66335cf112, undefined);
}

function function_fbe00c66335cf112() {
  level thread function_a81d86d4b689834d();
}

function function_a81d86d4b689834d() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"hash_3385fa4802fa103e", &function_b17cd266c7c37a29, &function_7ae6297455c30ecc);
}

function function_b17cd266c7c37a29() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_8ecfa4a159b4a6b1");
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_7ae6297455c30ecc() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_b39effb9248ec731");
  }

  wait 1;

  iprintlnbold("<dev string:x51>");
}