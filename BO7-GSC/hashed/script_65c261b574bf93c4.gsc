/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_65c261b574bf93c4.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\utility;

#namespace namespace_b10e51d053f72f2c;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"mega_jump_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"mega_jump_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"mega_jump_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc("super_mega_jump", #"hash_8017d0662b5d464", &function_dd40b152168ebb67);
  utility::registersharedfunc("super_mega_jump", #"hash_2c5f615801de8fc3", &function_c1587fb7d00e2cdf);
  utility::registersharedfunc("super_mega_jump", #"hash_424e162a1e8fa5fe", &function_ba461e1d65def6be);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_7d9d8f21bc818c04 = {
    #bundle: var_337abaf6a67108d0
  };
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self.var_7d9d8f21bc818c04 = undefined;
}

function private function_dd40b152168ebb67() {
  return self.var_7d9d8f21bc818c04.bundle.var_aab01d404eb4ddfb;
}

function private function_c1587fb7d00e2cdf() {
  return self.var_7d9d8f21bc818c04.bundle.var_ff431d50b6c6b634;
}

function private function_ba461e1d65def6be() {
  return self.var_7d9d8f21bc818c04.bundle.var_e643affe5bc52e35;
}