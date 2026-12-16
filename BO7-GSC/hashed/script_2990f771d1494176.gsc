/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2990f771d1494176.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\utility;
#using scripts\common\values;

#namespace skill_elusive_target;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"elusive_target", &init);
}

function init() {
  utility::registersharedfunc(#"elusive_target", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"elusive_target", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  if(isDefined(var_337abaf6a67108d0.var_70705b21662e6239)) {
    val::set("skill_elusive_target", "attackeraccuracy", var_337abaf6a67108d0.var_70705b21662e6239);
  }

  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  if(isDefined(var_337abaf6a67108d0.var_70705b21662e6239)) {
    val::reset("skill_elusive_target", "attackeraccuracy");
  }
}