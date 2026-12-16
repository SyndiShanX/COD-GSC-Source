/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4d9a73280e471a83.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\utility;

#namespace namespace_cead48f56c6ed417;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"survival_life_drain_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"survival_life_drain_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"survival_life_drain_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"super_survival_life_drain", #"hash_c07e6164b9ac6a24", &function_c39671a85731e860);
  utility::registersharedfunc(#"super_survival_life_drain", #"hash_e4efac09d11d4af8", &function_164a31309973139a);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_80a97dab991a0df7) {
    assert(var_337abaf6a67108d0.var_332e741c1abd42a5 > 0);
  }

  self.var_f6412220e583a288 = {
    #bundle: var_337abaf6a67108d0
  };
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self.var_f6412220e583a288 = undefined;
}

function private function_c39671a85731e860() {
  bundle = self.var_f6412220e583a288.bundle;

  if(!bundle.var_e9ee377f0b337ccf) {
    return;
  }

  var_cd5c5caa959ad99b = {
    #var_59ccda7ffb366960: bundle.var_ba26f30e49015ff6, #var_d923a574ac8311d4: bundle.var_c7bf8f3f128793aa, #var_e656600881b31dd9: bundle.var_2598137e1b100fa0, #currentweaponclipammo: bundle.var_528135f34108ee48
  };
  return var_cd5c5caa959ad99b;
}

function private function_164a31309973139a() {
  bundle = self.var_f6412220e583a288.bundle;

  if(!bundle.var_80a97dab991a0df7) {
    return;
  }

  var_e3268429a108888f = {
    #var_3faa2d6eba2c8c69: bundle.var_167726cf99160923, #var_545a3574cac17377: bundle.var_332e741c1abd42a5, #var_4d4e7a8d2c222868: bundle.var_8018889ebe0e59bb
  };
  return var_e3268429a108888f;
}