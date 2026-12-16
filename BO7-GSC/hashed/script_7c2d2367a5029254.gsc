/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7c2d2367a5029254.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\utility;

#namespace namespace_41e144a731b7b4f;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"fall_damage_reduction", &init);
}

function init() {
  utility::registersharedfunc(#"fall_damage_reduction", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"fall_damage_reduction", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function function_9fa013dd9c4681cb(rarity) {
  skillbundle = level.var_5ff959d4abc65644[#"fall_damage_reduction"][rarity];
  self.var_92d2661aa9d38397 = skillbundle.var_c97737c628f19dc4;
  return true;
}

function function_c51f1692ecb73bfe() {
  self.var_92d2661aa9d38397 = undefined;
}