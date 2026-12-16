/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_556f1865688447e0.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\utility;

#namespace skill_equipment_hound;

function private autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"equipment_hound", &init);
}

function private init() {
  utility::registersharedfunc(#"equipment_hound", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"equipment_hound", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"equipment_hound"][rarity];
  var_83da8fd4a6239c83 = var_337abaf6a67108d0.var_8d571cf6a37e03f3;
  var_ddf9c632d4775273 = var_337abaf6a67108d0.var_3eabafc7f68cc2c8;
  utility::callsharedfunc(#"skills", #"hash_2fd3deb81c953c81", #"equipment_hound", var_83da8fd4a6239c83, "primary", var_ddf9c632d4775273);
  return true;
}

function private function_c51f1692ecb73bfe() {}