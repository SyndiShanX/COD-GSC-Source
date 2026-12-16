/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4e0bdce9aa137152.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using script_762e73cd6088bff;
#using scripts\common\utility;

#namespace namespace_904ebbea25df4447;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"wingsuit_expert", &init);
}

function init() {
  utility::registersharedfunc(#"wingsuit_expert", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"wingsuit_expert", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  perk::giveperk("specialty_skill_wingsuit_expert");
  self setclientomnvar("skill_wingsuit_expert_perk_tier", var_337abaf6a67108d0.skilllevel);
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  perk::removeperk("specialty_skill_wingsuit_expert");
  self setclientomnvar("skill_wingsuit_expert_perk_tier", 0);
}