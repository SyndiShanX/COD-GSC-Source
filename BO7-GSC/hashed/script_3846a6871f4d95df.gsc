/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3846a6871f4d95df.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_8d1ddb55c0e7cd3a;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"heal_faster", &init);
}

function init() {
  utility::registersharedfunc(#"heal_faster", #"hash_8b7b39470f2518c2", &function_fcbe0a248afcdb76);
  utility::registersharedfunc(#"heal_faster", #"hash_4aa03f4559ac50a5", &function_b572c791e3588669);
}

function function_fcbe0a248afcdb76(rarity) {
  skillbundle = level.var_5ff959d4abc65644[#"heal_faster"][rarity];
  self.var_7034e8260c884d28 = skillbundle.var_a1a8cdc11c5e8b81;

  if(!callback::exists(#"hash_6a8a551945faab9", &function_98aeb207057c1d96)) {
    callback::add(#"hash_6a8a551945faab9", &function_98aeb207057c1d96);
  }

  return true;
}

function function_b572c791e3588669() {
  self.var_7034e8260c884d28 = undefined;
  callback::remove(#"hash_6a8a551945faab9", &function_98aeb207057c1d96);
}

function function_98aeb207057c1d96(params) {
  if(isDefined(self.var_7034e8260c884d28)) {
    params.var_2b32a8de075bfd54 *= self.var_7034e8260c884d28;
  }
}