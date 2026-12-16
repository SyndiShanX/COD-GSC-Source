/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_114feb0d591e10d2.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\utility;
#using scripts\mp\utility\perk;

#namespace namespace_e168c3c6bc0db787;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"fast_weapon_swap", &init);
}

function private init() {
  utility::registersharedfunc(#"fast_weapon_swap", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"fast_weapon_swap", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_639ed4b838038c2e) {
  give_perk("specialty_skill_fast_weapon_swap");
  self setclientomnvar("skill_fast_weapon_swap_perk_tier", var_639ed4b838038c2e);
  return true;
}

function private function_c51f1692ecb73bfe() {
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