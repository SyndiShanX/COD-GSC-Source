/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_32ee13cfe39eb7d8.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\utility;
#using scripts\mp\utility\perk;

#namespace namespace_695687d4873ae23d;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"fast_melee", &init);
}

function init() {
  utility::registersharedfunc(#"fast_melee", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"fast_melee", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"fast_melee"][rarity];
  perk::giveperk("specialty_skill_fast_melee");
  self setclientomnvar("skill_fast_melee_perk_tier", var_337abaf6a67108d0.skilllevel);
  return true;
}

function private function_c51f1692ecb73bfe() {
  perk::removeperk("specialty_skill_fast_melee");
  self setclientomnvar("skill_fast_melee_perk_tier", 0);
}