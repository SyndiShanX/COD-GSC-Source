/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_73de011fe26f0314.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\supers;

#namespace namespace_f2bb8901765b5f58;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"active_camo_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"active_camo_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"active_camo_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"super_active_camo", #"hash_57df9ea72261e1db", &function_2833dc25872d5a7a);
  level callback::add(#"on_ai_killed", &function_91d3c2c2bc07dbb1);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_9cc47cb28e52bc38 = {
    #bundle: var_337abaf6a67108d0
  };
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self.var_9cc47cb28e52bc38 = undefined;
}

function private function_91d3c2c2bc07dbb1(params) {
  attacker = params.eattacker;

  if(!attacker) {
    return;
  }

  if(!attacker function_7aa1d58079de29b6()) {
    return;
  }

  smeansofdeath = params.smeansofdeath;

  if(!utility::ismeleedamage(smeansofdeath)) {
    return;
  }

  attacker supers_mp::function_9f116b8da4a01a94(attacker.var_9cc47cb28e52bc38.bundle.var_fa639eaddd49e1c);
}

function private function_7aa1d58079de29b6() {
  return self.var_9cc47cb28e52bc38.bundle.var_fa639eaddd49e1c > 0;
}

function private function_2833dc25872d5a7a() {
  bundle = self.var_9cc47cb28e52bc38.bundle;
  return {
    #duration: bundle.var_21b8a3682b6c5c42, #multiplier: bundle.var_b4c33710cfa82791
  };
}