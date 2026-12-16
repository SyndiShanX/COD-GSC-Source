/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_76a8553564402be8.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_3ee1eb085938b652;

function private autoexec __init__system__() {
  system::register(#"hash_64884af7e71f197d", undefined, &function_66ac28c1191b023d, undefined);
}

function function_66ac28c1191b023d() {
  level thread function_fdc5a4ece36a9246();
}

function function_fdc5a4ece36a9246() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"hash_45b90ec96daab099", &function_44bfff863f2b7ebc, &function_913f661ae6c48483);
}

function function_44bfff863f2b7ebc() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d63c9c5b24a5004a");
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_913f661ae6c48483() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_f24df7e0f48f68ca");
  }

  wait 1;

  iprintlnbold("<dev string:x4e>");
}