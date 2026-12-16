/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3af35cd3817dbc69.gsc
**********************************************/

#using scripts\mp\agents\agent_utils.gsc;
#using script_459d37d348a75c7f;
#using script_7edf952f8921aa6b;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\utility\damage_utility;

#namespace namespace_7905062fc10ab9ac;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"blindside", &init);
}

function init() {
  utility::registersharedfunc(#"blindside", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"blindside", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"blindside"][rarity];
  self.var_7723d48f13556639 = {
    #var_dae2a8aaeefe8591: var_337abaf6a67108d0.var_9d7545a9786d1210, #var_9275a0c0eae6e1fb: var_337abaf6a67108d0.var_c3926072cd28d724 ?? 1, #var_4a7794c1963d8a7a: var_337abaf6a67108d0.var_35761cc9761ee24b ?? 1, #var_f93fc58c171e307e: var_337abaf6a67108d0.var_98f11a27bf15461e ?? 1, #var_b99b620b858cb1c5: var_337abaf6a67108d0.var_b4ffa6ab3fa76439 ?? 1
  };
  zombie_utils::function_dfae6a5bd222c586(&function_17fdfda41f9aa95a);
  agent_utils::function_bc89b9076dd93902(&function_17fdfda41f9aa95a);
  callback::add(#"hash_2346898712859996", &function_5a63e712bfca9051);
  return true;
}

function private function_5a63e712bfca9051(params) {
  var_d4ae92bb291a6441 = damage_utility::validshotcheck(params.smeansofdeath, params.eattacker);
  var_d813b41229ff5a22 = damage_utility::isheadshot(params.shitloc, params.smeansofdeath, params.eattacker, var_d4ae92bb291a6441);
  params.idamage = params.victim function_53cb5df58d60a6(params.eattacker, params.idamage, var_d813b41229ff5a22);
}

function private function_17fdfda41f9aa95a(params) {
  return function_53cb5df58d60a6(params.eattacker, params.idamage, params.biscritical);
}

function private function_53cb5df58d60a6(attacker, damage, var_d813b41229ff5a22) {
  assert(isPlayer(attacker));
  var_da55798eb12048a0 = attacker.var_7723d48f13556639;
  var_e3561cfc3db04e50 = damage_utility::function_7c59274be5208560(attacker.angles, self.angles, var_da55798eb12048a0.var_dae2a8aaeefe8591);

  if(var_e3561cfc3db04e50) {
    return function_1151d81e79215477(attacker, damage, var_da55798eb12048a0, var_d813b41229ff5a22);
  }

  return damage;
}

function private function_1151d81e79215477(attacker, damage, var_da55798eb12048a0, var_d813b41229ff5a22) {
  var_552a3dba4b641ff = self.health == self.maxhealth && var_d813b41229ff5a22;

  if(isPlayer(self)) {
    multiplier = var_552a3dba4b641ff ? var_da55798eb12048a0.var_4a7794c1963d8a7a : var_da55798eb12048a0.var_b99b620b858cb1c5;
  } else {
    multiplier = var_552a3dba4b641ff ? var_da55798eb12048a0.var_9275a0c0eae6e1fb : var_da55798eb12048a0.var_f93fc58c171e307e;
  }

  return damage * multiplier;
}

function private function_c51f1692ecb73bfe() {
  zombie_utils::function_10c0c35c21e3ed9d(&function_17fdfda41f9aa95a);
  agent_utils::function_def5273cfe3c9109(&function_17fdfda41f9aa95a);

  if(callback::exists(#"hash_2346898712859996", &function_5a63e712bfca9051)) {
    callback::remove(#"hash_2346898712859996", &function_5a63e712bfca9051);
  }

  self.var_7723d48f13556639 = undefined;
}