/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1c9e67530f57e13f.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\utility;
#using scripts\mp\utility\perk;

#namespace namespace_6fa81aae9a5a91ba;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"stealthy", &init);
}

function init() {
  utility::registersharedfunc(#"stealthy", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"stealthy", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"stealthy"][rarity];
  perk::giveperk("specialty_skill_stealthy_quietmove");
  self setclientomnvar("skill_stealthy_quietmove_perk_tier", rarity);
  var_e27e383d5fc33271 = var_337abaf6a67108d0.var_1ee36a15d33999e4;

  if(var_e27e383d5fc33271) {
    self.var_4bf65e3e1e897f1f = var_e27e383d5fc33271;
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  if(isDefined(self.perks["specialty_skill_stealthy_quietmove"])) {
    perk::removeperk("specialty_skill_stealthy_quietmove");
  }

  self setclientomnvar("skill_stealthy_quietmove_perk_tier", 0);
  self.var_4bf65e3e1e897f1f = undefined;
}