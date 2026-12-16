/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7ca07c04178e8a16.gsc
**********************************************/

#using script_459d37d348a75c7f;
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

function private function_9fa013dd9c4681cb(rarity) {
  skillbundle = level.var_5ff959d4abc65644[#"elusive_target"][rarity];

  if(isDefined(skillbundle.var_70705b21662e6239)) {
    val::set("skill_elusive_target", "attackeraccuracy", skillbundle.var_70705b21662e6239);
    self.var_f31b2bd077bd461c = 1;
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  if(isDefined(self.var_f31b2bd077bd461c)) {
    val::reset("skill_elusive_target", "attackeraccuracy");
    self.var_f31b2bd077bd461c = undefined;
  }
}