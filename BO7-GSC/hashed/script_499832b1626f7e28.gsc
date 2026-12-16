/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_499832b1626f7e28.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_5906bc4e432d9940;

function private autoexec __init__system__() {
  system::register(#"hash_e096d939db65b17d", undefined, &function_2f50bcedd89d6fbd, undefined);
}

function function_2f50bcedd89d6fbd() {
  level thread function_cc8a747dedacd444();
}

function function_cc8a747dedacd444() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"weapon_change_carousel", &function_8f93a21101be801e, &function_dd4b609a44cbe53d);
}

function function_8f93a21101be801e() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    level utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_4bb517f9217423b8");
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_dd4b609a44cbe53d() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    level utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_72597f7760e6d938");
  }

  wait 1;

  iprintlnbold("<dev string:x4c>");
}