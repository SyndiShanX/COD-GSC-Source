/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2ee644e31411546d.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_f80086451928c47b;

function private autoexec __init__system__() {
  system::register(#"hash_61a092c8b5babe9d", undefined, &function_c807987e83221970, undefined);
}

function function_c807987e83221970() {
  level thread function_705bff51974bc42f();
}

function function_705bff51974bc42f() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"no_ammo_cache", &function_9f5d431810a6767, &function_55145fa6720e53a2);
}

function function_9f5d431810a6767() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_3b26c24c45b712a3");
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_55145fa6720e53a2() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_2a0bc02420863723");
  }

  wait 1;

  iprintlnbold("<dev string:x45>");
}