/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_594065beb89a840a.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\mp\agents\agent_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\events;

#namespace namespace_5b48d23acccc8cef;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"point_blank", &init);
}

function init() {
  utility::registersharedfunc(#"point_blank", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"point_blank", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.var_316e22d5e6fbb966, "<dev string:x24>");
  self.var_929fb50d57b0f4bb = {
    #bundle: var_337abaf6a67108d0
  };
  agent_utils::function_bc89b9076dd93902(&function_17fdfda41f9aa95a);
  zombie_utils::function_dfae6a5bd222c586(&function_17fdfda41f9aa95a);

  if(var_337abaf6a67108d0.var_57f6dbfd78bda511) {
    assert(!callback::exists(#"hash_2346898712859996", &function_6108cf3368c55e03));
    callback::add(#"hash_2346898712859996", &function_6108cf3368c55e03);
  }

  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_57f6dbfd78bda511) {
    assert(callback::exists(#"hash_2346898712859996", &function_6108cf3368c55e03));
    callback::remove(#"hash_2346898712859996", &function_6108cf3368c55e03);
  }

  agent_utils::function_def5273cfe3c9109(&function_17fdfda41f9aa95a);
  zombie_utils::function_10c0c35c21e3ed9d(&function_17fdfda41f9aa95a);
  self.var_929fb50d57b0f4bb = undefined;
}

function private function_17fdfda41f9aa95a(params) {
  attacker = params.eattacker;
  assert(isPlayer(attacker));
  damage_multiplier = attacker.var_929fb50d57b0f4bb.bundle.var_316e22d5e6fbb966;
  var_3f75b3bce6c75823 = events::getshotdistancetype(attacker, params.objweapon, params.smeansofdeath, attacker.origin, self.origin);
  var_786baafee0050f49 = params.idamage;

  if(var_3f75b3bce6c75823 == "pointblank") {
    var_786baafee0050f49 *= damage_multiplier;
  }

  return var_786baafee0050f49;
}

function private function_6108cf3368c55e03(params) {
  attacker = params.eattacker;
  assert(isPlayer(attacker));
  victim = params.victim;

  if(player_utility::isfriendly(victim.team, attacker)) {
    return;
  }

  damage_multiplier = attacker.var_929fb50d57b0f4bb.bundle.var_57f6dbfd78bda511;
  var_3f75b3bce6c75823 = events::getshotdistancetype(attacker, params.objweapon, params.smeansofdeath, attacker.origin, victim.origin);

  if(var_3f75b3bce6c75823 == "pointblank") {
    params.idamage *= damage_multiplier;
  }
}