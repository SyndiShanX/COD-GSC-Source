/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7c268d2d07c48bb4.gsc
**********************************************/

#using script_459d37d348a75c7f;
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
  utility::registersharedfunc(#"super_active_camo", #"hash_5190df3c7627426b", &function_3bb406c9357ba949);
  utility::registersharedfunc(#"super_active_camo", #"hash_b2b55951020458be", &function_abe865ec1659135b);
  utility::registersharedfunc(#"super_active_camo", #"hash_c3b7d7b4a25f05ea", &function_3d6ff3bacb880820);
  utility::registersharedfunc(#"super_active_camo", #"hash_57df9ea72261e1db", &function_2833dc25872d5a7a);
  level callback::add(#"on_ai_killed", &function_91d3c2c2bc07dbb1);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"active_camo_upgrade"][rarity];
  self.var_cb447b7661f91345 = {
    #var_a9575a2a3a3445bc: {
      #duration: var_337abaf6a67108d0.var_21b8a3682b6c5c42, #multiplier: var_337abaf6a67108d0.var_b4c33710cfa82791
    }, #var_94625e7adb1b8753: var_337abaf6a67108d0.var_596ab9df543d72cb, #var_c8328b148a3fabde: var_337abaf6a67108d0.var_c0d91b57d548cda6, #var_3b6d0a3dab29cc73: var_337abaf6a67108d0.var_a47348c695580f42, #var_5f159458f21a7f1c: var_337abaf6a67108d0.var_fa639eaddd49e1c
  };
  return true;
}

function private function_c51f1692ecb73bfe() {
  self.var_cb447b7661f91345 = undefined;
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

  attacker supers_mp::function_9f116b8da4a01a94(attacker.var_cb447b7661f91345.var_5f159458f21a7f1c);
}

function private function_7aa1d58079de29b6() {
  return self.var_cb447b7661f91345.var_5f159458f21a7f1c > 0;
}

function private function_3bb406c9357ba949() {
  return self.var_cb447b7661f91345.var_c8328b148a3fabde;
}

function private function_abe865ec1659135b() {
  return self.var_cb447b7661f91345.var_3b6d0a3dab29cc73;
}

function private function_3d6ff3bacb880820() {
  return self.var_cb447b7661f91345.var_94625e7adb1b8753;
}

function private function_2833dc25872d5a7a() {
  return self.var_cb447b7661f91345.var_a9575a2a3a3445bc;
}