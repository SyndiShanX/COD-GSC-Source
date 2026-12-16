/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_419666d0bbaf62a4.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_ce678cba674f5118;

function private autoexec __init__system__() {
  system::register(#"hash_734fb1760196f80e", undefined, &function_8c142224989fec9, undefined);
}

function function_8c142224989fec9() {
  level thread function_856f194b5e6e467c();
}

function function_856f194b5e6e467c() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"hash_811ac96901a51875", &function_62c2f801586ced5a, &function_bbdcd365591e6639);
}

function function_62c2f801586ced5a() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_a681a2a6dfb281f0");
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_bbdcd365591e6639() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_4268a7072b021370");
  }

  wait 1;

  iprintlnbold("<dev string:x56>");
}