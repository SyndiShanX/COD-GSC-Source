/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4b71c86a3da197d.gsc
*********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\utility;
#using scripts\mp\utility\perk;

#namespace namespace_57c47b4dccd20370;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"aiming_expert", &init);
}

function private init() {
  utility::registersharedfunc(#"aiming_expert", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"aiming_expert", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"aiming_expert"][rarity];
  var_354f0ef0fd61771a = var_337abaf6a67108d0.var_71d5a8bd856c3ee6;

  if(var_354f0ef0fd61771a) {
    self setaimspreadmovementscale(var_354f0ef0fd61771a);
  }

  var_24c370e467870b8a = var_337abaf6a67108d0.var_a5ccee6ad39a137f;

  if(var_24c370e467870b8a) {
    perk::giveperk("specialty_skill_weapon_control");
    self setclientomnvar("skill_weapon_control_perk_tier", rarity);
  }

  var_2980da15269d7066 = var_337abaf6a67108d0.var_65a2c9ebc4183fc5;

  if(var_2980da15269d7066) {
    perk::giveperk("specialty_skill_move_to_fire_speed");
    self setclientomnvar("skill_move_to_fire_speed_perk_tier", rarity);
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  self setaimspreadmovementscale(1);

  if(isDefined(self.perks["specialty_skill_weapon_control"])) {
    perk::removeperk("specialty_skill_weapon_control");
  }

  self setclientomnvar("skill_weapon_control_perk_tier", 0);

  if(isDefined(self.perks["specialty_skill_move_to_fire_speed"])) {
    perk::removeperk("specialty_skill_move_to_fire_speed");
  }

  self setclientomnvar("skill_move_to_fire_speed_perk_tier", 0);
}