/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5f499cd1fc64e574.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\utility;

#namespace fall_damage_reduction;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"fall_damage_reduction", &init);
}

function init() {
  utility::registersharedfunc(#"fall_damage_reduction", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"fall_damage_reduction", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_3bf56b2cb4cf6514 = {
    #bundle: var_337abaf6a67108d0
  };
  return true;
}

function function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self.var_3bf56b2cb4cf6514 = undefined;
}