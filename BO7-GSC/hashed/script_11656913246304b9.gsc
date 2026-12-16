/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_11656913246304b9.gsc
**********************************************/

#using script_2b51dca51198db31;
#using script_2fe74ee229c972c3;
#using scripts\mp\agents\agent_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_1cc1e89366aaa7dc;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"big_hit", &init);
}

function init() {
  utility::registersharedfunc(#"big_hit", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"big_hit", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_cce8b331c2b93218 = {
    #bundle: var_337abaf6a67108d0
  };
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
    damage *= attacker.var_cce8b331c2b93218.bundle.var_6b7da2d374eaf9ed;
  }

  return damage;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  zombie_utils::function_10c0c35c21e3ed9d(&function_5e3e0df18122335a);
  agent_utils::function_def5273cfe3c9109(&function_5e3e0df18122335a);

  if(callback::exists(#"hash_2346898712859996", &on_player_damaged)) {
    callback::remove(#"hash_2346898712859996", &on_player_damaged);
  }

  self.var_cce8b331c2b93218 = undefined;
}