/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_380326d125a7cf09.gsc
**********************************************/

#using script_2b51dca51198db31;
#using script_2fe74ee229c972c3;
#using scripts\mp\agents\agent_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_7905062fc10ab9ac;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"blindside", &init);
}

function init() {
  utility::registersharedfunc(#"blindside", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"blindside", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_3e62534cfb89b109 = {
    #bundle: var_337abaf6a67108d0
  };
  zombie_utils::function_dfae6a5bd222c586(&function_17fdfda41f9aa95a);
  agent_utils::function_bc89b9076dd93902(&function_17fdfda41f9aa95a);
  callback::add(#"hash_2346898712859996", &function_5a63e712bfca9051);
  return true;
}

function private function_5a63e712bfca9051(params) {
  var_d4ae92bb291a6441 = damage_utility::validshotcheck(params.smeansofdeath, params.eattacker);
  var_d813b41229ff5a22 = damage_utility::isheadshot(params.shitloc, params.smeansofdeath, params.eattacker, var_d4ae92bb291a6441);
  params.idamage = params.victim function_53cb5df58d60a6(params.eattacker, params.idamage, var_d813b41229ff5a22, params.vdamagedir);
}

function private function_17fdfda41f9aa95a(params) {
  return function_53cb5df58d60a6(params.eattacker, params.idamage, params.biscritical, params.vdir);
}

function private function_53cb5df58d60a6(attacker, damage, var_d813b41229ff5a22, var_1a2fe1673a17d643) {
  if(!var_1a2fe1673a17d643) {
    return damage;
  }

  assert(isPlayer(attacker));
  bundle = attacker.var_3e62534cfb89b109.bundle;
  var_4dd40b545f52c90e = callback::response(6, #"hash_70c49d15a6f8da89");

  if(var_4dd40b545f52c90e.size) {
    foreach(context in var_4dd40b545f52c90e) {
      var_cb9750b87adf8ac7 = damage_utility::function_96098e54715671d3(context.var_9e36a9b603d3cba4, context.originalangles, bundle.var_9d7545a9786d1210);

      if(var_cb9750b87adf8ac7) {
        break;
      }
    }
  } else {
    var_cb9750b87adf8ac7 = damage_utility::function_96098e54715671d3(var_1a2fe1673a17d643, self.angles, bundle.var_9d7545a9786d1210);
  }

  if(var_cb9750b87adf8ac7) {
    return function_1151d81e79215477(attacker, damage, bundle, var_d813b41229ff5a22);
  }

  return damage;
}

function private function_1151d81e79215477(attacker, damage, bundle, var_d813b41229ff5a22) {
  var_552a3dba4b641ff = self.health == self.maxhealth && var_d813b41229ff5a22;

  if(isPlayer(self)) {
    multiplier = var_552a3dba4b641ff ? bundle.var_35761cc9761ee24b ?? 1 : bundle.var_b4ffa6ab3fa76439 ?? 1;
  } else {
    multiplier = var_552a3dba4b641ff ? bundle.var_c3926072cd28d724 ?? 1 : bundle.var_98f11a27bf15461e ?? 1;
  }

  return damage * multiplier;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  zombie_utils::function_10c0c35c21e3ed9d(&function_17fdfda41f9aa95a);
  agent_utils::function_def5273cfe3c9109(&function_17fdfda41f9aa95a);

  if(callback::exists(#"hash_2346898712859996", &function_5a63e712bfca9051)) {
    callback::remove(#"hash_2346898712859996", &function_5a63e712bfca9051);
  }

  self.var_3e62534cfb89b109 = undefined;
}