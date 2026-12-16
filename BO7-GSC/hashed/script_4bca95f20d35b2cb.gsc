/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4bca95f20d35b2cb.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\utility;

#namespace namespace_812218d41af72145;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"overcharge_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"overcharge_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"overcharge_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"super_overcharge", #"hash_5414cd4daff8eb00", &function_cdb3b96701b9927f);
  utility::registersharedfunc(#"super_overcharge", #"hash_93a2a2cba40b1c22", &function_4ac07585d03c0c8);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"overcharge_upgrade"][rarity];

  if(var_337abaf6a67108d0.var_6cbe537c293b1ee9) {
    self.var_7251227db9b1a09d = var_337abaf6a67108d0.var_6cbe537c293b1ee9;
  }

  self.var_9935d2387a07071b = {
    #var_87450f43e61d8fdc: var_337abaf6a67108d0.var_872467f0a6dedeff, #var_19edb0b6050c8cf0: var_337abaf6a67108d0.var_6c9cbc0629e9865c
  };
  return true;
}

function private function_c51f1692ecb73bfe() {
  self.var_7251227db9b1a09d = undefined;
  self.var_9935d2387a07071b = undefined;
}

function private function_cdb3b96701b9927f() {
  return self.var_7251227db9b1a09d;
}

function private function_4ac07585d03c0c8(var_dd36d7f10213a92) {
  var_6481a24a536a3037 = self.var_9935d2387a07071b;

  if(!var_6481a24a536a3037) {
    return false;
  }

  var_cec2ae9c5f79aaa6 = self == var_dd36d7f10213a92;
  return var_cec2ae9c5f79aaa6 && var_6481a24a536a3037.var_19edb0b6050c8cf0 || !var_cec2ae9c5f79aaa6 && var_6481a24a536a3037.var_87450f43e61d8fdc;
}