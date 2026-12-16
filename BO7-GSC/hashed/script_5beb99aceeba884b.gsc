/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5beb99aceeba884b.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_e731bbcd9bdfc343;

function private autoexec __init__system__() {
  system::register(#"hash_f452630738f912b9", undefined, &function_6da9a10aacb0e856, undefined);
}

function function_6da9a10aacb0e856() {
  level thread function_5e63be747449d98f();
}

function function_5e63be747449d98f() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"elemental_base_zombies", &function_4e841e9d86ee921b, &function_f0bea1bef46cea36);
}

function function_4e841e9d86ee921b() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_81b66b3a8c3fedfb");
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_f0bea1bef46cea36() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_a85ad2b8cbb2a37b");
  }

  wait 1;

  iprintlnbold("<dev string:x4d>");
}