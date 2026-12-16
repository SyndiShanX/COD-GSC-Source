/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1217276089cbb6e4.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\utility;
#using scripts\mp\utility\perk;

#namespace namespace_cc2496c20602ab59;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"reload_speed", &init);
}

function init() {
  utility::registersharedfunc(#"reload_speed", #"hash_8b7b39470f2518c2", &function_72454632f96977d1);
  utility::registersharedfunc(#"reload_speed", #"hash_4aa03f4559ac50a5", &function_cf3b987a77a5ef5e);
}

function function_72454632f96977d1(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"reload_speed"][rarity];

  if(var_337abaf6a67108d0.var_ff34bf6bae104e46) {
    self.var_e3fe2c7d86803aff = var_337abaf6a67108d0.var_ff34bf6bae104e46;
    perk::giveperk(self.var_e3fe2c7d86803aff);
  }

  return true;
}

function function_cf3b987a77a5ef5e() {
  if(self.var_e3fe2c7d86803aff && isDefined(self.perks[self.var_e3fe2c7d86803aff])) {
    perk::removeperk(self.var_e3fe2c7d86803aff);
  }
}