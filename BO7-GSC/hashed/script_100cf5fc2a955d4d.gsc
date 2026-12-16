/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_100cf5fc2a955d4d.gsc
**********************************************/

#using scripts\mp\agents\agent_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\damage;

#namespace specialty_melee_damage_mod;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(params.var_bf34439fc0ca3cec) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_melee_damage_mod", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd);
  }

  damage::function_3232791951a34daf(&function_965672de7aad19cb);
  agent_utils::function_168d65b5587f8d40(&function_6d838cba69719615);
  utility::registersharedfunc(#"zombie_damage", #"hash_7b7e42eb24435073", &function_6d838cba69719615);
}

function function_6ce37c33262c0eae() {
  self.var_2ed733cb8503d95 = self.var_9842326056fd7207.var_2ed733cb8503d95;
}

function function_eff5d9a49fdbc5cd() {
  self.var_2ed733cb8503d95 = undefined;
}

function function_965672de7aad19cb(eattacker, einflictor, victim, idamage, objweapon, smeansofdeath, shitloc, idflags, var_cdd29ad5d1362c2, partname, unmodifieddamage) {
  if(smeansofdeath == "MOD_MELEE" && eattacker.var_2ed733cb8503d95) {
    return (idamage * eattacker.var_2ed733cb8503d95);
  }

  return idamage;
}

function private function_6d838cba69719615(params) {
  if(isDefined(params.objweapon) && isPlayer(params.eattacker) && params.smeansofdeath == "MOD_MELEE" && params.eattacker.var_2ed733cb8503d95) {
    return (params.idamage * params.eattacker.var_2ed733cb8503d95);
  }

  return params.idamage;
}