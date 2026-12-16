/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3e1a528c475ed72.gsc
*********************************************/

#using script_2fe74ee229c972c3;
#using script_762e73cd6088bff;
#using scripts\common\utility;

#namespace namespace_e168c3c6bc0db787;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"fast_weapon_swap", &init);
}

function private init() {
  utility::registersharedfunc(#"fast_weapon_swap", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"fast_weapon_swap", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  give_perk("specialty_skill_fast_weapon_swap");
  self setclientomnvar("skill_fast_weapon_swap_perk_tier", var_337abaf6a67108d0.skilllevel);
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  function_50fef9089f76661b("specialty_skill_fast_weapon_swap");
  self setclientomnvar("skill_fast_weapon_swap_perk_tier", 0);
}

function private give_perk(perk_name) {
  if(!isDefined(perk_name) || perk_name == "NONE") {
    return;
  }

  perk::giveperk(perk_name);
}

function private function_50fef9089f76661b(perk_name) {
  if(!isDefined(perk_name) || perk_name == "NONE") {
    return;
  }

  if(!isDefined(self.perks[perk_name])) {
    return;
  }

  perk::removeperk(perk_name);
}