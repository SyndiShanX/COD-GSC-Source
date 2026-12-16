/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_23c516eef2246627.gsc
**********************************************/

#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\common\powerups;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_b4d8298fe2b101cb;

function private autoexec __init__system__() {
  system::register(#"hash_8bbe250e14b1cd82", undefined, &function_b0de6741a1c9a942, undefined);
}

function function_b0de6741a1c9a942() {
  level thread function_69b48917d4004ff7();
}

function function_69b48917d4004ff7() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"hash_a30093ea55795340", &function_d6c51bc9fa81ab6f, &function_ec389fe9637302ca);
}

function function_d6c51bc9fa81ab6f() {
  powerups::function_ec104e299cd2d1(&function_ac8b95bb5965f259);
  level.var_db574ba71bb3d2ef = level.powerups_root.dropped_callbacks.size - 1;
  root = powerups::function_8ee77fc699f9d8c3();
  level.var_63cf0c728a61f6b0 = root.var_e976cc211ff8126;

  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    level utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_92bb2519713c4af4");
  }

  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_3b26c24c45b712a3");
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_ec389fe9637302ca() {
  level.powerups_root.dropped_callbacks[level.var_db574ba71bb3d2ef] = undefined;
  root = powerups::function_8ee77fc699f9d8c3();
  root.var_e976cc211ff8126 = level.var_63cf0c728a61f6b0;

  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    level utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_b78a80313c166b74");
  }

  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_2a0bc02420863723");
  }

  wait 1;

  iprintlnbold("<dev string:x55>");
}

function private function_ac8b95bb5965f259(powerup) {
  root = powerups::function_8ee77fc699f9d8c3();
  root.var_e976cc211ff8126 = 9;
}