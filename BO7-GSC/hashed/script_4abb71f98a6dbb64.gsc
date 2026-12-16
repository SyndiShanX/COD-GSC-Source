/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4abb71f98a6dbb64.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_b10e51d053f72f2c;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"mega_jump_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"mega_jump_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"mega_jump_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"mega_jump_upgrade"][rarity];
  var_9767f3df71ac6508 = var_337abaf6a67108d0.var_9cfd52160ce5170;

  if(var_9767f3df71ac6508) {
    self.var_8162a0277a37d485 = var_9767f3df71ac6508;
    assert(!callback::exists(#"hash_86780b4d4ebbf370", &function_aa0284db7b8997a7));
    callback::add(#"hash_86780b4d4ebbf370", &function_aa0284db7b8997a7);
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  if(self.var_8162a0277a37d485) {
    assert(callback::exists(#"hash_86780b4d4ebbf370", &function_aa0284db7b8997a7));
    callback::remove(#"hash_86780b4d4ebbf370", &function_aa0284db7b8997a7);
    self.var_8162a0277a37d485 = undefined;
  }
}

function private function_aa0284db7b8997a7(params) {
  var_7c8c50a28f825baf = self.maxhealth * self.var_8162a0277a37d485;
  new_health = int(self.health + var_7c8c50a28f825baf);
  self.health = minint(new_health, self.maxhealth);
}