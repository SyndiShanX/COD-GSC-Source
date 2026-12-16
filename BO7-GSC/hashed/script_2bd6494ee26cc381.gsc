/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2bd6494ee26cc381.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\utility;

#namespace namespace_51d2eeb1ec48337b;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"cradle_gas_grenade_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"cradle_gas_grenade_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"cradle_gas_grenade_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc("equip_gas_grenade", #"hash_6ab81a5a8df063b1", &function_f6b1775fdb1ea792);
  utility::registersharedfunc("equip_gas_grenade", #"hash_3999244ea26d60b1", &function_6eae97a071effbf1);
  utility::registersharedfunc("equip_gas_grenade", #"hash_95fcd19aa80083b2", &function_89da6494ddb6748b);
  utility::registersharedfunc("super_cradle_gas_grenade", #"hash_8921a2c5511486bf", &function_631b24a9c036ca2e);
  utility::registersharedfunc("super_cradle_gas_grenade", #"hash_bbbc4a1e00d68ab5", &function_5c253152f713ce38);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_9b5a7b5461d92a0c = {
    #bundle: var_337abaf6a67108d0
  };
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self.var_9b5a7b5461d92a0c = undefined;
}

function private function_f6b1775fdb1ea792() {
  return self.var_9b5a7b5461d92a0c.bundle.var_3d25bebacd72faf5;
}

function private function_6eae97a071effbf1() {
  return self.var_9b5a7b5461d92a0c.bundle.var_3773c65a5f3f2df6;
}

function private function_89da6494ddb6748b() {
  return self.var_9b5a7b5461d92a0c.bundle.var_b4242293466549ed;
}

function private function_631b24a9c036ca2e() {
  return self.var_9b5a7b5461d92a0c.bundle.var_bb3614286810c4ac;
}

function private function_5c253152f713ce38() {
  return self.var_9b5a7b5461d92a0c.bundle.var_a7305a59c043d722;
}