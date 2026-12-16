/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7b0873e51b7a8bca.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_ec9dd589bdf6cdf4;

function private autoexec __init__system__() {
  system::register(#"hash_aca54b37df2a6a45", undefined, &function_8801ba887cd5aeda, undefined);
}

function function_8801ba887cd5aeda() {
  level thread function_648ec1516ce2eddf();
}

function function_648ec1516ce2eddf() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"hash_d8b0d1a0c6dd54d6", &function_760f29ca18674f8f, &function_ce9d639a1832ec6a);
}

function function_760f29ca18674f8f() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    var_b43c25da64eeab97 = level.var_6b7d0ff3117537fa[#"hash_d8b0d1a0c6dd54d6"].var_11f4dca635b1fc55;
    level utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_16b8fb81542b725d", var_b43c25da64eeab97);
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_ce9d639a1832ec6a() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    level utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_2cda259edf2ea2dd");
  }

  wait 1;

  iprintlnbold("<dev string:x4c>");
}