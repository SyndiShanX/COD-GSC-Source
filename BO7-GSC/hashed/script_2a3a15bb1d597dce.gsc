/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2a3a15bb1d597dce.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\utility;
#using scripts\mp\utility\perk;

#namespace namespace_8a41c56d8382fbd3;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"quick_deploy", &init);
}

function init() {
  utility::registersharedfunc(#"quick_deploy", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"quick_deploy", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"quick_deploy"][rarity];
  self.var_17f324669ec8c766 = var_337abaf6a67108d0.var_95cfcbf1b34f881c;
  perk::giveperk("specialty_pitcher");
  perk::giveperk("specialty_skill_multitasker");
  self setclientomnvar("skill_multitasker_perk_tier", rarity);
  return true;
}

function private function_c51f1692ecb73bfe() {
  if(isDefined(self.perks["specialty_skill_multitasker"])) {
    perk::removeperk("specialty_skill_multitasker");
  }

  if(isDefined(self.perks["specialty_pitcher"])) {
    perk::removeperk("specialty_pitcher");
  }

  self setclientomnvar("skill_multitasker_perk_tier", 0);
  self.var_17f324669ec8c766 = undefined;
}