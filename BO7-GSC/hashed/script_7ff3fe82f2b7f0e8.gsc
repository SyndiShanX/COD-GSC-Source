/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7ff3fe82f2b7f0e8.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_459d37d348a75c7f;
#using script_5bb3a0801b10adf3;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\supers;

#namespace namespace_157310c98e9b7b4c;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"annihilator_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"annihilator_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"annihilator_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  level callback::add(#"player_damaged", &function_b3ef44fd26e51c0d);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"annihilator_upgrade"][rarity];
  self.var_bbcb39022a912bf3 = {
    #var_60223267ea846f6a: var_337abaf6a67108d0.abilityref
  };

  if(var_337abaf6a67108d0.var_155f8acccaaba63f) {
    self.var_bbcb39022a912bf3.stun = {
      #stun_duration: var_337abaf6a67108d0.var_7903d2e87a00c68b, #percent_chance: var_337abaf6a67108d0.var_1416fcb265b95723, #var_46629f9a8025bc14: var_337abaf6a67108d0.var_3da5dcd3029c6569
    };
  }

  assert(!callback::exists(#"hash_2f7a081cd065e655", &function_b3ef44fd26e51c0d));
  callback::add(#"hash_2f7a081cd065e655", &function_b3ef44fd26e51c0d);
  return true;
}

function private function_c51f1692ecb73bfe() {
  assert(callback::exists(#"hash_2f7a081cd065e655", &function_b3ef44fd26e51c0d));
  callback::remove(#"hash_2f7a081cd065e655", &function_b3ef44fd26e51c0d);
  self.var_bbcb39022a912bf3 = undefined;
}

function private function_b3ef44fd26e51c0d(params) {
  victim = params.victim;

  if(!isalive(victim)) {
    return;
  }

  config = self.var_bbcb39022a912bf3.stun;

  if(!config) {
    return;
  }

  weapon = params.sweapon ?? params.objweapon;

  if(!function_a9bdbbc229bf8075(weapon)) {
    return;
  }

  if(!victim function_95b7f3f432e598cf(config.var_46629f9a8025bc14)) {
    return;
  }

  if(!function_2bd2c4697da1df0b(config.percent_chance)) {
    return;
  }

  var_e3aa705aa59671ab = {
    #var_794fc2a038c4bc78: victim.origin, #var_c27a2418f1d8f32d: 1, #aistunduration: config.stun_duration, #playersstunduration: config.stun_duration, #var_e5ce0701eab1c69c: config.var_a5fab10f9055a0f1, #source: #"annihilator_upgrade"};
  namespace_1737a6b20b5b89c4::function_c4c4f539eb76482f(var_e3aa705aa59671ab, victim);
}

function private function_2bd2c4697da1df0b(percent) {
  return utility::percent_chance(percent);
}

function private function_95b7f3f432e598cf(var_4bdaa0ce0e924a5a) {
  if(!isDefined(var_4bdaa0ce0e924a5a)) {
    return true;
  }

  if(self.classname == "player") {
    return true;
  }

  tiernumber = namespace_56c17948148b183f::function_93ea8042dfa88681();
  return var_4bdaa0ce0e924a5a >= tiernumber;
}

function private function_a9bdbbc229bf8075(weapon) {
  var_e93a67c34276fb3f = supers_mp::getsuperrefforsuperweapon(weapon);
  var_60223267ea846f6a = self.var_bbcb39022a912bf3.var_60223267ea846f6a;
  return var_e93a67c34276fb3f ? getxhash(var_e93a67c34276fb3f) == var_60223267ea846f6a : 0;
}