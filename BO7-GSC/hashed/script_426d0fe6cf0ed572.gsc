/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_426d0fe6cf0ed572.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\supers;

#namespace namespace_e0fcd4769f2d0aca;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"black_hat_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"black_hat_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"black_hat_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"super_black_hat", #"hash_58e6af5b72d0a002", &function_533fc142226d5a53);
  utility::registersharedfunc(#"super_black_hat", #"hash_2a678715a290a1b6", &function_8a2e03b6df26336c);
  utility::registersharedfunc(#"super_black_hat", #"hash_a634ad25367dcf2e", &function_fc7b45de7e32dfe8);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"black_hat_upgrade"][rarity];

  if(var_337abaf6a67108d0.var_d05978dc74fc5b97) {
    self.var_62b9af091e0b74de = var_337abaf6a67108d0.var_d05978dc74fc5b97;
    self.var_3523efe8167c4cc3 = squared(var_337abaf6a67108d0.var_d05978dc74fc5b97);
  }

  if(var_337abaf6a67108d0.var_fa2e86d05111ef95) {
    self.var_d5576a5eabd1fa40 = var_337abaf6a67108d0.var_fa2e86d05111ef95;
    callback::add("super_black_hat_success_hack", &function_a642120bcaea8e15);
  }

  if(var_337abaf6a67108d0.var_430bedc2fdc7de77) {
    self.var_dd8ab931980c1d93 = var_337abaf6a67108d0.var_430bedc2fdc7de77;
  }

  if(var_337abaf6a67108d0.var_341969a194d4382f) {
    self.var_1a99ccaf4465a231 = var_337abaf6a67108d0.var_341969a194d4382f;
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  self.var_62b9af091e0b74de = undefined;
  self.var_3523efe8167c4cc3 = undefined;

  if(self.var_d5576a5eabd1fa40) {
    self.var_d5576a5eabd1fa40 = undefined;
    callback::remove("super_black_hat_success_hack", &function_a642120bcaea8e15);
  }

  self.var_dd8ab931980c1d93 = undefined;
  self.var_1a99ccaf4465a231 = undefined;
}

function private function_533fc142226d5a53() {
  return self.var_62b9af091e0b74de;
}

function private function_8a2e03b6df26336c() {
  return self.var_3523efe8167c4cc3;
}

function private function_fc7b45de7e32dfe8() {
  return self.var_dd8ab931980c1d93;
}

function private function_a642120bcaea8e15(params) {
  points = self.var_d5576a5eabd1fa40;
  assert(points);
  supers_mp::givesuperpoints(points, undefined, 0);

  if(self.var_1a99ccaf4465a231) {
    self playsoundtoplayer(self.var_1a99ccaf4465a231, self);
  }
}