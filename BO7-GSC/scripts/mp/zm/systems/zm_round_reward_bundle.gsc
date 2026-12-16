/************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_round_reward_bundle.gsc
************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_cd6e66e0a099c35f;

function private autoexec __init__system__() {
  system::register(#"hash_adc3b030fb1d1a7c", undefined, undefined, &function_f75faca5a021ce14);
}

function private function_f75faca5a021ce14() {
  if(isDefined(level.var_a5aa4c06a8ae1426)) {
    return;
  }

  level.var_a5aa4c06a8ae1426 = spawnStruct();
  utility::flag_set("round_reward_bundle_initialized");

  function_ad56df72cd156833();
}

function function_fbc9326d735aa670(var_2effb277747ddf1d = % "hash_6d582bfa5b312e0d", rewardreference, var_640bc609bb798598) {
  if(isxhashasset(var_2effb277747ddf1d)) {
    var_2effb277747ddf1d = var_2effb277747ddf1d;
  } else if(isstring(var_2effb277747ddf1d)) {
    var_2effb277747ddf1d = "roundrewardbundle:" + var_2effb277747ddf1d;
  }

  var_6834535c7f2c1055 = getscriptbundle(var_2effb277747ddf1d);
  var_453d1489f7ab3219 = isxhash(rewardreference) ? rewardreference : getxhash(rewardreference);
  var_44561fffd408386a = function_35089264bf4f094b(var_6834535c7f2c1055, var_453d1489f7ab3219);

  if(!isDefined(var_640bc609bb798598)) {
    var_640bc609bb798598 = (0, 0, 0);
  }

  var_a6bdff5762913810 = function_56691545fbd494f7(var_44561fffd408386a, var_640bc609bb798598);
  return var_a6bdff5762913810.itemspawnlist;
}

function function_8cbad2bff5b7cc1(var_2effb277747ddf1d = % "hash_6d582bfa5b312e0d", rewardreference, var_640bc609bb798598) {
  if(isxhashasset(var_2effb277747ddf1d)) {
    var_2effb277747ddf1d = var_2effb277747ddf1d;
  } else if(isstring(var_2effb277747ddf1d)) {
    var_2effb277747ddf1d = "roundrewardbundle:" + var_2effb277747ddf1d;
  }

  var_6834535c7f2c1055 = getscriptbundle(var_2effb277747ddf1d);
  var_453d1489f7ab3219 = isxhash(rewardreference) ? rewardreference : getxhash(rewardreference);
  var_44561fffd408386a = function_35089264bf4f094b(var_6834535c7f2c1055, var_453d1489f7ab3219);

  if(!isDefined(var_640bc609bb798598)) {
    var_640bc609bb798598 = (0, 0, 0);
  }

  var_a6bdff5762913810 = function_56691545fbd494f7(var_44561fffd408386a, var_640bc609bb798598);

  if(isDefined(var_a6bdff5762913810.var_aa76c22fdd12654) && isDefined(var_a6bdff5762913810.var_aca5a22fdf74676)) {
    if(var_a6bdff5762913810.var_aa76c22fdd12654 == var_a6bdff5762913810.var_aca5a22fdf74676 || var_a6bdff5762913810.var_aa76c22fdd12654 > var_a6bdff5762913810.var_aca5a22fdf74676) {
      assert(var_a6bdff5762913810.var_aa76c22fdd12654 <= var_a6bdff5762913810.var_aca5a22fdf74676, "<dev string:x24>");
      item_count = var_a6bdff5762913810.var_aa76c22fdd12654;
    } else {
      item_count = randomintrange(var_a6bdff5762913810.var_aa76c22fdd12654, var_a6bdff5762913810.var_aca5a22fdf74676 + 1);
    }
  }

  if(!isDefined(item_count)) {
    item_count = 1;
  }

  var_aaf013937e69a716 = common_item::function_e36125b8d87d8baf(var_a6bdff5762913810.itemspawnlist, item_count);
  return var_aaf013937e69a716;
}

function function_35089264bf4f094b(var_6834535c7f2c1055, var_453d1489f7ab3219) {
  foreach(var_974e7326e0afeb4e in var_6834535c7f2c1055.reward_bundles) {
    if(var_453d1489f7ab3219 == var_974e7326e0afeb4e.rewardreference) {
      return var_974e7326e0afeb4e;
    }
  }

  return var_6834535c7f2c1055.reward_bundles[0];
}

function function_56691545fbd494f7(var_44561fffd408386a, var_640bc609bb798598) {
  foreach(var_a6bdff5762913810 in var_44561fffd408386a.var_4510f02dc55f01b9) {
    n_round = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(var_640bc609bb798598);

    if(n_round < var_a6bdff5762913810.minround) {
      continue;
    }

    if(var_a6bdff5762913810.maxround != 0 && n_round > var_a6bdff5762913810.maxround) {
      continue;
    }

    return var_a6bdff5762913810;
  }

  return var_44561fffd408386a.var_4510f02dc55f01b9[0];
}

function private function_ad56df72cd156833() {}

# /