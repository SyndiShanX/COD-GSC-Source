/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5a1d92ee75c17fbb.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_b5e90a065f09deed;

function private autoexec __init__system__() {
  system::register(#"hash_e382295ea75b053f", undefined, &function_8db6c9a06146f826, undefined);
}

function function_8db6c9a06146f826() {
  level thread function_983a7b4684c40659();
}

function function_983a7b4684c40659() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"hash_4f7c03ce0b91409f", &function_ee4c51da3480ca74, &function_1e5f42c9edb0593b);
}

function function_ee4c51da3480ca74() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_2ec63fc4ecf657ea");
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_1e5f42c9edb0593b() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_1d327898b0ab96a");
  }

  wait 1;

  iprintlnbold("<dev string:x46>");
}