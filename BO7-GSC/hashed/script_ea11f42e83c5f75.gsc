/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_ea11f42e83c5f75.gsc
*********************************************/

#using scripts\mp\agents\agent_utils.gsc;
#using script_459d37d348a75c7f;
#using script_7edf952f8921aa6b;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_5fb90b1eb7087af8;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"berzerker", &init);
}

function init() {
  utility::registersharedfunc(#"berzerker", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"berzerker", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"berzerker"][rarity];
  self.var_70128e53efe2d825 = {
    #var_dd92f1c6c8f2c919: var_337abaf6a67108d0.var_7bc28909b7c8fac5 ?? 1, #var_86303715c45d4fa2: var_337abaf6a67108d0.var_937aabe5779c425e ?? 1, #var_2686e2c925a0a3: var_337abaf6a67108d0.var_1da626aa47b8d6dd
  };
  zombie_utils::function_dfae6a5bd222c586(&function_17fdfda41f9aa95a);
  agent_utils::function_bc89b9076dd93902(&function_17fdfda41f9aa95a);

  if(!callback::exists(#"hash_2346898712859996", &function_5a63e712bfca9051)) {
    callback::add(#"hash_2346898712859996", &function_5a63e712bfca9051);
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  zombie_utils::function_10c0c35c21e3ed9d(&function_17fdfda41f9aa95a);
  agent_utils::function_def5273cfe3c9109(&function_17fdfda41f9aa95a);

  if(callback::exists(#"hash_2346898712859996", &function_5a63e712bfca9051)) {
    callback::remove(#"hash_2346898712859996", &function_5a63e712bfca9051);
  }

  self.var_70128e53efe2d825 = undefined;
}

function private function_5a63e712bfca9051(params) {
  var_da55798eb12048a0 = params.eattacker.var_70128e53efe2d825;
  assert(var_da55798eb12048a0, "<dev string:x24>");
  params.idamage = function_13ad81fc9fb7eeff(params.eattacker, params.idamage, var_da55798eb12048a0.var_dd92f1c6c8f2c919, var_da55798eb12048a0.var_2686e2c925a0a3);
}

function private function_17fdfda41f9aa95a(params) {
  var_da55798eb12048a0 = params.eattacker.var_70128e53efe2d825;
  assert(var_da55798eb12048a0, "<dev string:x24>");
  return function_13ad81fc9fb7eeff(params.eattacker, params.idamage, var_da55798eb12048a0.var_86303715c45d4fa2, var_da55798eb12048a0.var_2686e2c925a0a3);
}

function private function_13ad81fc9fb7eeff(player, damage, damage_multiplier, var_2686e2c925a0a3) {
  assert(isPlayer(player), "<dev string:x4d>");

  if(player.inlaststand) {
    return damage;
  }

  var_bfd9a1b518cc6aa6 = player.health / player.maxhealth;

  if(var_2686e2c925a0a3 < var_bfd9a1b518cc6aa6) {
    return damage;
  }

  return damage * damage_multiplier;
}