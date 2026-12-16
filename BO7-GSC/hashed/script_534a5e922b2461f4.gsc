/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_534a5e922b2461f4.gsc
**********************************************/

#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_60fcf8e1731b342;

function private autoexec __init__system__() {
  system::register(#"hash_7e1d92939ffb1839", undefined, &function_89e542947f344df9, undefined);
}

function function_89e542947f344df9() {
  level thread function_16e5f79a82c91516();
}

function function_16e5f79a82c91516() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"hash_4a5af973a4cee44b", &function_c3a7014cd40f4d24, &function_823794fd1325790b);
}

function function_c3a7014cd40f4d24() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    var_7d4c78b7d42d3e = % "hash_316026ac255921e9";
    level utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_fbbb0712f33c62e6", var_7d4c78b7d42d3e);
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_823794fd1325790b() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    level.var_d387a7914df3c24a.var_17778bfafdc97691 = 0;
  }

  wait 1;

  iprintlnbold("<dev string:x54>");
}