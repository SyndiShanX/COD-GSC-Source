/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1e400474ef41c4ae.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using script_762e73cd6088bff;
#using scripts\common\utility;

#namespace namespace_8a41c56d8382fbd3;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"quick_deploy", &init);
}

function init() {
  utility::registersharedfunc(#"quick_deploy", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"quick_deploy", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_432aeb35bfd9cf59 = {
    #bundle: var_337abaf6a67108d0
  };
  perk::giveperk("specialty_pitcher");
  perk::giveperk("specialty_skill_multitasker");
  self setclientomnvar("skill_multitasker_perk_tier", var_337abaf6a67108d0.skilllevel);
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  if(isDefined(self.perks["specialty_skill_multitasker"])) {
    perk::removeperk("specialty_skill_multitasker");
  }

  if(isDefined(self.perks["specialty_pitcher"])) {
    perk::removeperk("specialty_pitcher");
  }

  self setclientomnvar("skill_multitasker_perk_tier", 0);
  self.var_432aeb35bfd9cf59 = undefined;
}