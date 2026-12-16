/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1da6a642c738a895.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_3e95ecfec1c42281;

function private autoexec __init__system__() {
  system::register(#"hash_dca1dbdeefcbdd03", undefined, &function_ebd8ce9e801a5ea8, undefined);
}

function function_ebd8ce9e801a5ea8() {
  level thread function_9c5203ce28ce33dd();
}

function function_9c5203ce28ce33dd() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"randomize_wallbuys", &function_2ffafacf04671849, &function_8ad2cc501af026c);
}

function function_2ffafacf04671849() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_c4ae10983bda3b29");
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_8ad2cc501af026c() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_1624c36a629258a9");
  }

  wait 1;

  iprintlnbold("<dev string:x50>");
}