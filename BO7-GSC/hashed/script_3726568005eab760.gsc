/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3726568005eab760.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using script_762e73cd6088bff;
#using scripts\common\utility;

#namespace explosive_resistance;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"explosive_resistance", &init);
}

function init() {
  utility::registersharedfunc(#"explosive_resistance", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"explosive_resistance", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  perk::giveperk("specialty_reduce_explosion_damage", var_337abaf6a67108d0.var_3c419b94e6ef2d68);
  return true;
}

function function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  perk::removeperk("specialty_reduce_explosion_damage");
}