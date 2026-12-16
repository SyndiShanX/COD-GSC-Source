/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_484837838b4aef4e.gsc
**********************************************/

#using script_9f373040138a030;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_110017181faa407a;

function private autoexec __init__system__() {
  system::register(#"hash_eeb05de90358f743", undefined, &function_cdfc7621ada84003, undefined);
}

function function_cdfc7621ada84003() {
  level thread function_d3bf86b8ebc2f4be();
}

function function_d3bf86b8ebc2f4be() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"hash_c0b55876ba2d886f", &function_45deb2ec439e98cc, &function_c80623d8dd485db3);
}

function function_45deb2ec439e98cc() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    var_e6b3c7f388c52992 = level.var_6b7d0ff3117537fa[#"hash_c0b55876ba2d886f"].var_f180062fd8380015;
    level utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_7dfc9bdac73805a2", var_e6b3c7f388c52992);
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_c80623d8dd485db3() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    level utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_cf734eacedf02322");
  }

  wait 1;

  iprintlnbold("<dev string:x49>");
}