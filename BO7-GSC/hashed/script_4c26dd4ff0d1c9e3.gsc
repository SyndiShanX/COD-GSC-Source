/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4c26dd4ff0d1c9e3.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\utility;

#namespace namespace_cead48f56c6ed417;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"survival_life_drain_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"survival_life_drain_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"survival_life_drain_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"super_survival_life_drain", #"hash_7a6e92d24a1118bd", &function_4c41fbae5b7f3695);
  utility::registersharedfunc(#"super_survival_life_drain", #"hash_e4efac09d11d4af8", &function_164a31309973139a);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"survival_life_drain_upgrade"][rarity];

  if(var_337abaf6a67108d0.var_e9ee377f0b337ccf) {
    self.var_2ab9c96bcb1a06e2 = {
      #var_59ccda7ffb366960: var_337abaf6a67108d0.var_ba26f30e49015ff6, #var_d923a574ac8311d4: var_337abaf6a67108d0.var_c7bf8f3f128793aa, #var_e656600881b31dd9: var_337abaf6a67108d0.var_2598137e1b100fa0, #currentweaponclipammo: var_337abaf6a67108d0.var_528135f34108ee48
    };
  }

  if(var_337abaf6a67108d0.var_80a97dab991a0df7) {
    assert(var_337abaf6a67108d0.var_332e741c1abd42a5 > 0);
    self.var_7925ee698ec1da7f = {
      #var_3faa2d6eba2c8c69: var_337abaf6a67108d0.var_167726cf99160923, #var_545a3574cac17377: var_337abaf6a67108d0.var_332e741c1abd42a5, #var_4d4e7a8d2c222868: var_337abaf6a67108d0.var_8018889ebe0e59bb
    };
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  self.var_2ab9c96bcb1a06e2 = undefined;
  self.var_7925ee698ec1da7f = undefined;
}

function private function_4c41fbae5b7f3695() {
  return self.var_2ab9c96bcb1a06e2;
}

function private function_164a31309973139a() {
  return self.var_7925ee698ec1da7f;
}