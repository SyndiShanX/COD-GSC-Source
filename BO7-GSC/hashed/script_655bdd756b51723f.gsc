/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_655bdd756b51723f.gsc
**********************************************/

#using script_2fe74ee229c972c3;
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

function function_fcbe0a248afcdb76(var_337abaf6a67108d0) {
  self.var_ff6fdb8f310ca2bc = {
    #bundle: var_337abaf6a67108d0
  };

  if(!callback::exists(#"hash_6a8a551945faab9", &function_98aeb207057c1d96)) {
    callback::add(#"hash_6a8a551945faab9", &function_98aeb207057c1d96);
  }

  return true;
}

function function_b572c791e3588669(var_337abaf6a67108d0) {
  self.var_ff6fdb8f310ca2bc = undefined;
  callback::remove(#"hash_6a8a551945faab9", &function_98aeb207057c1d96);
}

function function_98aeb207057c1d96(params) {
  var_da55798eb12048a0 = self.var_ff6fdb8f310ca2bc;

  if(var_da55798eb12048a0) {
    params.var_2b32a8de075bfd54 *= var_da55798eb12048a0.bundle.var_a1a8cdc11c5e8b81;
  }
}