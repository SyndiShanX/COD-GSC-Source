/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5f1512526321b2d5.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_85631793772f11db;

function private autoexec __init__system__() {
  system::register(#"hash_977ffa807a76f281", undefined, &function_2eaed64df9f77528, undefined);
}

function function_2eaed64df9f77528() {
  level thread function_e15ccbee1a555c87();
}

function function_e15ccbee1a555c87() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"hash_a14e25c046c1bf6c", &function_225cc3a0aa8c7a63, &function_862c5ca01462f51e);
}

function function_225cc3a0aa8c7a63() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_36ef036793a13743");
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_862c5ca01462f51e() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_786cc79d952b8fc3");
  }

  wait 1;

  iprintlnbold("<dev string:x46>");
}