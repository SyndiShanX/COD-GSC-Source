/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_456b8423436438b3.gsc
**********************************************/

#using script_9f373040138a030;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_173a3fc162e92224;

function private autoexec __init__system__() {
  system::register(#"hash_cf4fc3dbed6ee2a2", undefined, &function_22bab3267b2c57c5, undefined);
}

function function_22bab3267b2c57c5() {
  level thread function_82424773b98f6620();
}

function function_82424773b98f6620() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"delay_health_regen", &function_a13e20f3a6484566, &function_82e45ef317bca145);
}

function function_a13e20f3a6484566() {
  params = {};
  params.var_786c9fa7547cf486 = level.var_6b7d0ff3117537fa[#"delay_health_regen"].var_c424a3ded13d25ce;

  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_167d321d2d00e99c", params);
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_82e45ef317bca145() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_67f3e4ef53b9071c");
  }

  wait 1;

  iprintlnbold("<dev string:x49>");
}