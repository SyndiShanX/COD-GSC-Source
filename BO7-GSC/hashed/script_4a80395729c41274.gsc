/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4a80395729c41274.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_70e3f08762d9e4cb;

function private autoexec __init__system__() {
  system::register(#"hash_b3ef00f467e78ca5", undefined, &function_2a621c1eee4aa1da, undefined);
}

function function_2a621c1eee4aa1da() {
  level thread function_cf8664a8164ace1f();
}

function function_cf8664a8164ace1f() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"no_armor", &function_8c9253fbc2eccd6f, &function_b7ad14af06e9b8ca);
  utility::registersharedfunc(#"powerup_full_armor", #"should_drop", &function_f8f92cf6745ead9);
}

function function_f8f92cf6745ead9() {
  return !(isDefined(level.var_d387a7914df3c24a) && level.var_d387a7914df3c24a.var_2dc492758425fa76);
}

function function_8c9253fbc2eccd6f() {
  params = {};

  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_3a6d94f9b2678bf3", params);
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_b7ad14af06e9b8ca() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_847ff52fa9c6bd73");
  }

  wait 1;

  iprintlnbold("<dev string:x49>");
}