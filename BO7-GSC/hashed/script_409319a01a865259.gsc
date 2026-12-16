/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_409319a01a865259.gsc
**********************************************/

#using scripts\mp\agents\agent_utils.gsc;
#using script_459d37d348a75c7f;
#using script_7edf952f8921aa6b;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\utility\damage_utility;

#namespace namespace_1cc1e89366aaa7dc;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"big_hit", &init);
}

function init() {
  utility::registersharedfunc(#"big_hit", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"big_hit", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"big_hit"][rarity];
  self.var_943816b5ba51ceb7 = var_337abaf6a67108d0.var_6b7da2d374eaf9ed;
  zombie_utils::function_dfae6a5bd222c586(&function_5e3e0df18122335a);
  agent_utils::function_bc89b9076dd93902(&function_5e3e0df18122335a);
  callback::add(#"hash_2346898712859996", &on_player_damaged);
  return true;
}

function private on_player_damaged(params) {
  var_d4ae92bb291a6441 = damage_utility::validshotcheck(params.smeansofdeath, params.eattacker);
  var_d813b41229ff5a22 = damage_utility::isheadshot(params.shitloc, params.smeansofdeath, params.eattacker, var_d4ae92bb291a6441);
  params.idamage = params.victim function_418a5ba88030f8fa(params.eattacker, params.idamage, var_d813b41229ff5a22);
}

function private function_5e3e0df18122335a(params) {
  return function_418a5ba88030f8fa(params.eattacker, params.idamage, params.biscritical);
}

function private function_418a5ba88030f8fa(attacker, damage, var_d813b41229ff5a22) {
  assert(isPlayer(attacker));

  if(var_d813b41229ff5a22 && self.health == self.maxhealth) {
    damage *= attacker.var_943816b5ba51ceb7;
  }

  return damage;
}

function private function_c51f1692ecb73bfe() {
  zombie_utils::function_10c0c35c21e3ed9d(&function_5e3e0df18122335a);
  agent_utils::function_def5273cfe3c9109(&function_5e3e0df18122335a);

  if(callback::exists(#"hash_2346898712859996", &on_player_damaged)) {
    callback::remove(#"hash_2346898712859996", &on_player_damaged);
  }

  self.var_943816b5ba51ceb7 = undefined;
}