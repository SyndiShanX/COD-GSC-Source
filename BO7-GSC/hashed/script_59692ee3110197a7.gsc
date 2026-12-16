/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_59692ee3110197a7.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_29940787e33b11b7;

function private autoexec __init__system__() {
  system::register(#"hash_5f837b494e3337c1", undefined, &function_98b75286b23002c2, undefined);
}

function function_98b75286b23002c2() {
  level thread function_6097646bc57598b3();
}

function function_6097646bc57598b3() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"no_mystery_box", &function_f6da026b8f39a833, &function_77a50f37906292ce);
}

function function_f6da026b8f39a833() {
  utility::flag_wait("magicbox_ready");

  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_16f7a837e5dabe5f");
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_77a50f37906292ce() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d5377e00b3d5c3df");
  }

  wait 1;

  iprintlnbold("<dev string:x47>");
}