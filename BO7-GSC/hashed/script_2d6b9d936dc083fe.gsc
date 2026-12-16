/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2d6b9d936dc083fe.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_1bc87ceebe0f06ec;

function private autoexec __init__system__() {
  system::register(#"hash_235a6ffbcd99b0ba", undefined, &function_96031515cf7cd4f3, undefined);
}

function function_96031515cf7cd4f3() {
  level thread function_e53671b20c326808();
}

function function_e53671b20c326808() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"no_augments", &function_bc1e99f79dad4dce, &function_fef9fd560eac474d);
}

function function_bc1e99f79dad4dce() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_7b764bfa39f0c244");
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_fef9fd560eac474d() {
  wait 1;

  iprintlnbold("<dev string:x42>");
}