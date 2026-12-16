/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3315b28854700ac5.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_579065caeb085993;

function private autoexec __init__system__() {
  system::register(#"hash_64121ecb8aea8e29", undefined, &function_28755adf21a208f8, undefined);
}

function function_28755adf21a208f8() {
  level thread function_57bb7dfac2152f17();
}

function function_57bb7dfac2152f17() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"hash_cb78228e43236404", &function_6fff1255221eb693, &function_6a904633d1db26ae);
}

function function_6fff1255221eb693() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    weapon = level.var_6b7d0ff3117537fa[#"hash_cb78228e43236404"].var_6718e43890e2a86a;
    lethal = level.var_6b7d0ff3117537fa[#"hash_cb78228e43236404"].var_ff3ee3776ce12904;
    level utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d6ffe8bb178fbd1f", weapon, lethal);
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_6a904633d1db26ae() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    level.var_d387a7914df3c24a.var_a551bdc7e905a4fd = 0;
  }

  wait 1;

  iprintlnbold("<dev string:x4a>");
}