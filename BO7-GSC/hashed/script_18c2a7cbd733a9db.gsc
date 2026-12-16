/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_18c2a7cbd733a9db.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using script_7edf952f8921aa6b;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace namespace_2c5f915a44c3f816;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"vampire", &init);
}

function init() {
  utility::registersharedfunc(#"vampire", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"vampire", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  level callback::add(#"on_ai_killed", &function_853edee5252c1743);
  level callback::add(#"on_ai_damaged", &function_853edee5252c1743);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"vampire"][rarity];
  self.var_2c5f915a44c3f816 = {
    #var_35e6654ec42f3f57: var_337abaf6a67108d0.var_ccfebacb714efb8f, #var_79c80916bccaeb67: var_337abaf6a67108d0.var_7d0ef3e22b2ad096, #var_a1696d84ef610732: var_337abaf6a67108d0.var_fc36b2a334426c29, #var_87b366d49e0a1b01: var_337abaf6a67108d0.var_97d53e300f160504
  };
  return true;
}

function private function_c51f1692ecb73bfe() {
  self.var_2c5f915a44c3f816 = undefined;
}

function private function_90d53b0c7ecce76c() {
  self setscriptablepartstate(#"hash_e843a17cf3d1ba46", #"on");
}

function private function_853edee5252c1743(params) {
  attacker = function_de4f79cd5a4757dc(params);

  if(!attacker) {
    return params.idamage;
  }

  var_2c79575fe5b162a9 = attacker.var_2c5f915a44c3f816;
  inflictor = params.einflictor;

  if(!inflictor || !var_2c79575fe5b162a9) {
    return params.idamage;
  }

  if(self.inlaststand) {
    return;
  }

  if(!attacker function_d7d6b4b42013468c(params, var_2c79575fe5b162a9)) {
    return params.idamage;
  }

  var_349a4c74e33eabb3 = !isalive(self);
  attacker function_dcb41c62d6326359(var_349a4c74e33eabb3, var_2c79575fe5b162a9);
  return params.idamage;
}

function private function_dcb41c62d6326359(var_349a4c74e33eabb3, var_2c79575fe5b162a9) {
  function_88ae1dd436ca2f5(var_2c79575fe5b162a9, var_349a4c74e33eabb3);
  function_693f8235dfce3bb1(var_2c79575fe5b162a9, var_349a4c74e33eabb3);
}

function private function_d7d6b4b42013468c(params, var_2c79575fe5b162a9) {
  weapon = params.objweapon ?? params.sweapon;

  if(function_e55161cf863c7b63(weapon, var_2c79575fe5b162a9.var_35e6654ec42f3f57)) {
    return true;
  }

  if(params.einflictor zombie_utils::function_bf1464d09f4e4b40()) {
    return true;
  }

  return false;
}

function private function_e55161cf863c7b63(weapon, var_35e6654ec42f3f57) {
  if(!var_35e6654ec42f3f57) {
    return false;
  }

  foreach(entry in var_35e6654ec42f3f57) {
    if(weapon.basename == entry.validweapons) {
      return true;
    }
  }

  return false;
}

function private function_de4f79cd5a4757dc(params) {
  if(!params.eattacker) {
    return;
  }

  attacker = params.eattacker;
  var_bd22ba6c600a23a3 = attacker.var_bd22ba6c600a23a3;

  if(isPlayer(var_bd22ba6c600a23a3) && isalive(var_bd22ba6c600a23a3)) {
    return var_bd22ba6c600a23a3;
  }

  return attacker.owner ?? attacker;
}

function private function_88ae1dd436ca2f5(var_2c79575fe5b162a9, var_349a4c74e33eabb3) {
  var_21a616de5cefe416 = self.health < self.maxhealth;

  if(!var_21a616de5cefe416) {
    return;
  }

  var_16a395bddb0d814b = var_349a4c74e33eabb3 ? var_2c79575fe5b162a9.var_a1696d84ef610732 : var_2c79575fe5b162a9.var_87b366d49e0a1b01;

  if(!var_16a395bddb0d814b) {
    return;
  }

  new_health = int(self.health + var_16a395bddb0d814b);
  self.health = minint(new_health, self.maxhealth);
  thread function_90d53b0c7ecce76c();
}

function private function_693f8235dfce3bb1(var_2c79575fe5b162a9, var_349a4c74e33eabb3) {
  if(!var_349a4c74e33eabb3) {
    return;
  }

  percentage = var_2c79575fe5b162a9.var_79c80916bccaeb67;

  if(!percentage) {
    return;
  }

  current_weapon = self getcurrentweapon();

  if(weapon::iskillstreakweapon(current_weapon.basename)) {
    return;
  }

  var_5628c0480959cfd5 = self getweaponammostock(current_weapon);
  max_ammo = weaponmaxammo(current_weapon);

  if(var_5628c0480959cfd5 >= max_ammo) {
    return;
  }

  var_661941a7f5882631 = max_ammo * percentage + var_5628c0480959cfd5;
  var_661941a7f5882631 = int(clamp(var_661941a7f5882631, 0, max_ammo));
  self setweaponammostock(current_weapon, var_661941a7f5882631);
}