/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_56c34b4e08749c41.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\utility;

#namespace namespace_3eae97e5cc1027b9;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"monkey_bomb_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"monkey_bomb_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"monkey_bomb_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"monkey_bomb_upgrade"][rarity];
  return true;
}

function private function_c51f1692ecb73bfe() {}