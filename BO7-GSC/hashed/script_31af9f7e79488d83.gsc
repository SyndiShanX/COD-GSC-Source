/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_31af9f7e79488d83.gsc
**********************************************/

#using script_1294ecea75d87e21;
#using scripts\mp\augments\phd_flopper_augments.gsc;
#using script_459d37d348a75c7f;
#using scripts\common\utility;

#namespace namespace_419e611fe49f2fae;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"slide_explosions", &init);
}

function init() {
  utility::registersharedfunc(#"slide_explosions", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"slide_explosions", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  function_dae30526b3926999();
}

function private function_dae30526b3926999() {
  var_7c34069d474e21b9 = level.var_5ff959d4abc65644[#"slide_explosions"];

  foreach(rarity, var_337abaf6a67108d0 in var_7c34069d474e21b9) {
    if(!var_337abaf6a67108d0.var_91db76c32cc10482) {
      continue;
    }

    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_91db76c32cc10482);
    var_2b1f270043cc62d2 = "slide_explosions_vfx_" + rarity;
    level._effect[var_2b1f270043cc62d2] = var_79c19d93af41a9e7;
  }
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"slide_explosions"][rarity];
  thread function_14d216afc0bde4a5(var_337abaf6a67108d0, rarity);
  thread function_567778c4fc54a1cc(var_337abaf6a67108d0, rarity);
  self.var_f848042a3ae2a83d = var_337abaf6a67108d0.var_ea432531f33538c2;
  return true;
}

function private function_14d216afc0bde4a5(var_337abaf6a67108d0, rarity) {
  self endon(#"hash_bc791104f0dee64d");
  var_1dec88b5aab227e2 = function_29ecc947a9797a3(var_337abaf6a67108d0, rarity);
  childthread namespace_4aba393c6a2de91a::function_d53625a8f54f6017(var_1dec88b5aab227e2, var_1dec88b5aab227e2.var_5bf53f6ee0902888, 1);
}

function private function_567778c4fc54a1cc(var_337abaf6a67108d0, rarity) {
  self endon(#"hash_ebd276832d0b84cc");
  var_9d2ace4d25a146c7 = function_703934539f636670(var_337abaf6a67108d0, rarity);
  childthread perk_phd_flopper::function_fab4f1a891d1f478(var_9d2ace4d25a146c7);
}

function private function_29ecc947a9797a3(var_337abaf6a67108d0, rarity) {
  params = {
    #var_f0eb6a76134372d9: 1, #var_b1efbe8423eff7e: var_337abaf6a67108d0.var_2ec6e7f645982c90, #var_f6277cfd2e9ec466: "slide_explosions_vfx_" + rarity, #var_92ec0b4f80daded1: "off", #var_fb6431738ed4a2bc: "on", #var_bc686430db369fde: var_337abaf6a67108d0.var_ea432531f33538c2, #var_b99b620b858cb1c5: var_337abaf6a67108d0.var_ef47c6781a77e7ac, #var_14a03f706f832132: var_337abaf6a67108d0.var_f5111ee640954aef, #var_9ca502d06aa386ac: var_337abaf6a67108d0.var_5633d1e0f89bf729, #var_c0620c080291fa7e: var_337abaf6a67108d0.var_1c12066b63511cdb, #var_3e786258d33d4042: var_337abaf6a67108d0.var_836c26f1fcb29981, #var_d988de028a0c0c19: var_337abaf6a67108d0.var_becdb0b62bd07db4, #var_f33b565bf9a122f: var_337abaf6a67108d0.var_dfc4c1a6580accf3, #var_5bf53f6ee0902888: var_337abaf6a67108d0.var_e13132e61a69b3b2
  };
  return params;
}

function private function_703934539f636670(var_337abaf6a67108d0, rarity) {
  params = {
    #var_f0eb6a76134372d9: 1, #var_b1efbe8423eff7e: var_337abaf6a67108d0.var_2ec6e7f645982c90, #var_f6277cfd2e9ec466: "slide_explosions_vfx_" + rarity, #var_b99b620b858cb1c5: var_337abaf6a67108d0.var_aa8027de17e67b93, #var_14a03f706f832132: var_337abaf6a67108d0.var_3ff6fda77ed2512, #var_9ca502d06aa386ac: var_337abaf6a67108d0.var_e7eff0eeb34ab86, #var_c0620c080291fa7e: var_337abaf6a67108d0.var_9ce83390eb2df368, #var_3e786258d33d4042: var_337abaf6a67108d0.var_836c26f1fcb29981, #var_d988de028a0c0c19: var_337abaf6a67108d0.var_becdb0b62bd07db4, #var_f33b565bf9a122f: var_337abaf6a67108d0.var_454dee18b6efb7e2, #var_1f7f873953586227: var_337abaf6a67108d0.var_387360e71970abb2
  };
  return params;
}

function private function_c51f1692ecb73bfe() {
  utility::function_32b24db3127bff40(self.var_f848042a3ae2a83d, "off");
  self.var_f848042a3ae2a83d = undefined;
  self notify(#"hash_bc791104f0dee64d");
  self notify(#"hash_ebd276832d0b84cc");
}