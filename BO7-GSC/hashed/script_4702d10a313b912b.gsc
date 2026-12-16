/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4702d10a313b912b.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\gametypes\common;
#using scripts\mp\supers;
#using scripts\mp\utility\damage_utility;
#using scripts\mp\weapons;

#namespace namespace_3748401712e50093;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"death_machine_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"death_machine_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"death_machine_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  level callback::add(#"on_ai_killed", &function_7fac2b4d81927b4b);
  level callback::add(#"player_death", &function_7fac2b4d81927b4b);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"death_machine_upgrade"][rarity];

  if(var_337abaf6a67108d0.var_fd3b9df6f7ef96ab) {
    self.var_970cea30ecdd0415 = {
      #var_60223267ea846f6a: var_337abaf6a67108d0.abilityref, #var_b08c3638b72fb45: var_337abaf6a67108d0.var_c56997827f74988f, #chance: var_337abaf6a67108d0.var_fd3b9df6f7ef96ab
    };
  }

  if(var_337abaf6a67108d0.var_8740869960ca9041) {
    self.var_1f2764d5b347396d = var_337abaf6a67108d0.var_8740869960ca9041;
    callback::add(#"hash_34359c7af19bbedd", &function_e2db3441f7c4d55e);
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  if(self.var_1f2764d5b347396d) {
    callback::remove(#"hash_34359c7af19bbedd", &function_e2db3441f7c4d55e);
    self.var_1f2764d5b347396d = undefined;
  }

  self.var_970cea30ecdd0415 = undefined;
}

function private function_7fac2b4d81927b4b(params) {
  player = params.eattacker ?? params.attacker;

  if(!player) {
    return;
  }

  data = player.var_970cea30ecdd0415;

  if(!data.chance || !data.var_b08c3638b72fb45 || !data.var_60223267ea846f6a) {
    return;
  }

  weapon = params.sweapon ?? params.objweapon;
  var_e93a67c34276fb3f = supers_mp::getsuperrefforsuperweapon(weapon);

  if(!var_e93a67c34276fb3f || getxhash(var_e93a67c34276fb3f) != data.var_60223267ea846f6a) {
    return;
  }

  var_d813b41229ff5a22 = damage_utility::isheadshot(params.shitloc, params.smeansofdeath, player);

  if(!var_d813b41229ff5a22 && !params.victim.last_dmg_struct.biscritical) {
    return;
  }

  if(!utility::percent_chance(data.chance)) {
    return;
  }

  current_ammo = player getweaponammoclip(weapon);
  max_ammo = weaponclipsize(weapon);
  var_bd48e8dd61a3c03c = int(clamp(data.var_b08c3638b72fb45, 0, max_ammo - current_ammo));

  if(var_bd48e8dd61a3c03c > 0) {
    if(getdvarint(@ "hash_e0f89f2a4bd4ff98", 0)) {
      iprintlnbold("<dev string:x24>" + current_ammo + "<dev string:x33>" + var_bd48e8dd61a3c03c + "<dev string:x37>" + current_ammo + var_bd48e8dd61a3c03c);
    }

    player setweaponammoclip(weapon, current_ammo + var_bd48e8dd61a3c03c);
  }
}

function private function_e2db3441f7c4d55e(params) {
  self endon(#"death", #"disconnect");
  var_12e2707d89474d8a = supers_mp::function_d46fc482bb0d0edd("super_death_machine");
  var_c78aab349cd77c0d = supers_mp::function_cc6f5a44b1441e16(var_12e2707d89474d8a, "super_use_finished");
  function_a2890766f17296c6();
  self waittill(var_c78aab349cd77c0d);
  function_4a18866b788015e7();
}

function private function_a2890766f17296c6() {
  var_6b3038b8c446034e = weapons::function_1a21795a419517d7();

  if(var_6b3038b8c446034e) {
    common::function_ac4bf3256b2545e3("death_machine_upgrade", self.var_1f2764d5b347396d);
  } else {
    weapons::addextramovespeed("death_machine_upgrade", self.var_1f2764d5b347396d);
  }

  weapons::updatemovespeedscale();
}

function private function_4a18866b788015e7() {
  var_6b3038b8c446034e = weapons::function_1a21795a419517d7();

  if(var_6b3038b8c446034e) {
    if(common::function_8ff835bf23198a0("death_machine_upgrade")) {
      common::function_d85a92c557ea5a52("death_machine_upgrade");
    }
  } else if(weapons::function_67041fa03f87323c("death_machine_upgrade")) {
    weapons::removeextramovespeed("death_machine_upgrade");
  }

  weapons::updatemovespeedscale();
}