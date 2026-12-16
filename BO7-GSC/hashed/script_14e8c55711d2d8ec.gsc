/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_14e8c55711d2d8ec.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using script_762e73cd6088bff;
#using scripts\common\utility;

#namespace namespace_367af34657488731;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"gun_handler", &init);
}

function init() {
  utility::registersharedfunc(#"gun_handler", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"gun_handler", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  perk::giveperk("specialty_hip_fire_spread_reduce");
  perk::giveperk("specialty_reduce_flinch");
  self setclientomnvar("skill_gun_handler_perk_tier", var_337abaf6a67108d0.skilllevel);
  self setclientomnvar("skill_gun_flinch_perk_tier", var_337abaf6a67108d0.skilllevel);
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  if(isDefined(self.perks["specialty_hip_fire_spread_reduce"])) {
    perk::removeperk("specialty_hip_fire_spread_reduce");
  }

  if(isDefined(self.perks["specialty_reduce_flinch"])) {
    perk::removeperk("specialty_reduce_flinch");
  }

  self setclientomnvar("skill_gun_handler_perk_tier", -1);
  self setclientomnvar("skill_gun_flinch_perk_tier", 0);
}