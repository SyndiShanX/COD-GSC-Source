/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_14bca0c2d3c4ea67.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_a0181e8fa6bed3;

function private autoexec __init__system__() {
  system::register(#"hash_43909687ec89a361", undefined, &function_a321b2bfc6faf8c2, undefined);
}

function function_a321b2bfc6faf8c2() {
  level thread function_7d3f00b61b9a5607();
}

function function_7d3f00b61b9a5607() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"hash_5bb600c492d2656e", &function_8bdd48a10798cebb, &function_f6db951dbfcfcb56);
}

function function_8bdd48a10798cebb() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_fc4a6888094c2e9b");
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_f6db951dbfcfcb56() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_3e65155aca0efc1b");
  }

  wait 1;

  iprintlnbold("<dev string:x51>");
}