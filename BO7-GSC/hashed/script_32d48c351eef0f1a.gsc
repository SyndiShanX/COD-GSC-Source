/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_32d48c351eef0f1a.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using script_5bb3a0801b10adf3;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_c490248749696e04;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"drone_launcher_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"drone_launcher_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"drone_launcher_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc("super_drone_launcher", #"hash_3e5d87be73b16451", &function_bb5f86f3d3df0f08);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"drone_launcher_upgrade"][rarity];

  if(var_337abaf6a67108d0.var_e0fe40d39aaa6d41) {
    callback::add("drone_destroyed", &function_d9362481f1713086);
    self.var_1abbf60167c404af = {
      #var_3857a1693f5cecc8: var_337abaf6a67108d0.var_7495cacd1160e558, #var_5a52a781df67c3ed: var_337abaf6a67108d0.var_193f319acc2a62c3, #radius: var_337abaf6a67108d0.var_da081784097154eb, #chance: var_337abaf6a67108d0.var_f9ca3a9a7a2ddc69
    };
  }

  self.var_a15ebb3ae376b630 = var_337abaf6a67108d0.var_6cb7606ff75756d6;
  return true;
}

function private function_c51f1692ecb73bfe() {
  if(self.var_1abbf60167c404af) {
    callback::remove("drone_destroyed", &function_d9362481f1713086);
    self.var_1abbf60167c404af = undefined;
  }

  self.var_a15ebb3ae376b630 = undefined;
}

function private function_d9362481f1713086(params) {
  drone = params.drone;

  if(!drone.issuper) {
    return;
  }

  if(utility::percent_chance(self.var_1abbf60167c404af.chance)) {
    data = self.var_1abbf60167c404af;
    var_5e243bf66254dc2e = {
      #var_794fc2a038c4bc78: params.origin, #var_c27a2418f1d8f32d: 1, #aistunduration: data.var_5a52a781df67c3ed, #playersstunduration: data.var_3857a1693f5cecc8, #var_e5ce0701eab1c69c: data.radius, #source: #"drone_launcher_upgrade"
    };
    thread namespace_1737a6b20b5b89c4::function_f3eb76017907e72f(var_5e243bf66254dc2e);
  }
}

function private function_bb5f86f3d3df0f08() {
  return self.var_a15ebb3ae376b630;
}