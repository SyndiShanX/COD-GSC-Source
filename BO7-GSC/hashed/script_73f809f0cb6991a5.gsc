/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_73f809f0cb6991a5.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_448bdf8fd7b7ecfd;

function private autoexec __init__system__() {
  system::register(#"hash_7a875af976670cf3", undefined, &function_4b0bf257eadf4b98, undefined);
}

function function_4b0bf257eadf4b98() {
  level thread function_a6710113edee7b51();
}

function function_a6710113edee7b51() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"hash_f3e8a30323baa1f4", &function_5aa289353840d171, &function_45bdee2354b5cbd4);
}

function function_5aa289353840d171() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_952324a16c7cdfa5");
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_45bdee2354b5cbd4() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_a6783edcfb547925");
  }

  wait 1;

  iprintlnbold("<dev string:x62>");
}