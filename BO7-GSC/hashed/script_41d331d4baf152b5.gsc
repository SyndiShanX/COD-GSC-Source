/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_41d331d4baf152b5.gsc
**********************************************/

#using script_657e27b4628aaf50;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_ebf458353e5e5741;

function private autoexec __init__system__() {
  system::register(#"hash_9bc9ec1b775036e3", undefined, &function_475c300e820c7f88, undefined);
}

function function_475c300e820c7f88() {
  level thread function_d6ac0a2a077d0df5();
}

function function_d6ac0a2a077d0df5() {
  namespace_c4ffb30e278ebec8::function_aaec245d0ee7dcf1(#"enemy_health_regen", &function_86d74ed183354ad1, &function_c35994a1c71fa7b4);
}

function function_86d74ed183354ad1() {
  params = {};
  params.var_786c9fa7547cf486 = level.var_6b7d0ff3117537fa[#"enemy_health_regen"].var_8d8ef3dcd7ee3537;
  params.var_1f2e7fef2279c144 = [];
  params.var_1f2e7fef2279c144["normal"] = {};
  params.var_1f2e7fef2279c144["normal"].var_7df6a590dfd9d111 = level.var_6b7d0ff3117537fa[#"enemy_health_regen"].var_67d7ed75d224cd1e;
  params.var_1f2e7fef2279c144["normal"].var_2ebe82c4c0441f06 = level.var_6b7d0ff3117537fa[#"enemy_health_regen"].var_5103fa4c6f434673;
  params.var_1f2e7fef2279c144["special"] = {};
  params.var_1f2e7fef2279c144["special"].var_7df6a590dfd9d111 = level.var_6b7d0ff3117537fa[#"enemy_health_regen"].var_de79d16d8e880788;
  params.var_1f2e7fef2279c144["special"].var_2ebe82c4c0441f06 = level.var_6b7d0ff3117537fa[#"enemy_health_regen"].var_9cf5385eec3b4136;
  params.var_1f2e7fef2279c144["elite"] = {};
  params.var_1f2e7fef2279c144["elite"].var_7df6a590dfd9d111 = level.var_6b7d0ff3117537fa[#"enemy_health_regen"].var_d1ca59b4c0552e88;
  params.var_1f2e7fef2279c144["elite"].var_2ebe82c4c0441f06 = level.var_6b7d0ff3117537fa[#"enemy_health_regen"].var_265eb8b2ea14ce36;
  params.var_1f2e7fef2279c144["boss"] = {};
  params.var_1f2e7fef2279c144["boss"].var_7df6a590dfd9d111 = level.var_6b7d0ff3117537fa[#"enemy_health_regen"].var_bc587fab73d9b22;
  params.var_1f2e7fef2279c144["boss"].var_2ebe82c4c0441f06 = level.var_6b7d0ff3117537fa[#"enemy_health_regen"].var_4dd28cec87d68190;

  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_92f712e086839b09", params);
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_c35994a1c71fa7b4() {
  if(utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651")) {
    utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_e46dc5b2ad3bb889");
  }

  wait 1;

  iprintlnbold("<dev string:x49>");
}