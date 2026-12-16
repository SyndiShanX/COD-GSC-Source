/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3057739bdf43f4df.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using script_762e73cd6088bff;
#using scripts\common\utility;

#namespace namespace_6fa81aae9a5a91ba;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"stealthy", &init);
}

function init() {
  utility::registersharedfunc(#"stealthy", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"stealthy", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_5798802691d131d = {
    #bundle: var_337abaf6a67108d0
  };
  perk::giveperk("specialty_skill_stealthy_quietmove");
  self setclientomnvar("skill_stealthy_quietmove_perk_tier", var_337abaf6a67108d0.skilllevel);
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  if(isDefined(self.perks["specialty_skill_stealthy_quietmove"])) {
    perk::removeperk("specialty_skill_stealthy_quietmove");
  }

  self setclientomnvar("skill_stealthy_quietmove_perk_tier", 0);
  self.var_5798802691d131d = undefined;
}