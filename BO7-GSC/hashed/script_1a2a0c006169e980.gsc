/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1a2a0c006169e980.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\utility;
#using scripts\mp\utility\perk;

#namespace namespace_3eaa032d39fd8e3b;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"explosive_resistance", &init);
}

function init() {
  utility::registersharedfunc(#"explosive_resistance", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"explosive_resistance", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"explosive_resistance"][rarity];
  perk::giveperk("specialty_reduce_explosion_damage", var_337abaf6a67108d0.var_3c419b94e6ef2d68);
  return true;
}

function function_c51f1692ecb73bfe() {
  perk::removeperk("specialty_reduce_explosion_damage");
}