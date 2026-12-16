/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_94cc546430bc67b.gsc
*********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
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

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_1b8ed7983626b61b = {
    #bundle: var_337abaf6a67108d0
  };
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self.var_1b8ed7983626b61b = undefined;
}

function private function_90d53b0c7ecce76c() {
  self setscriptablepartstate(#"skill_vampire_fx", #"on");
}

function private function_853edee5252c1743(params) {
  attacker = function_de4f79cd5a4757dc(params);

  if(!attacker) {
    return params.idamage;
  }

  var_da55798eb12048a0 = attacker.var_1b8ed7983626b61b;
  inflictor = params.einflictor;

  if(!inflictor || !var_da55798eb12048a0) {
    return params.idamage;
  }

  if(self.inlaststand) {
    return;
  }

  bundle = var_da55798eb12048a0.bundle;

  if(!attacker function_d7d6b4b42013468c(params, bundle)) {
    return params.idamage;
  }

  var_349a4c74e33eabb3 = !isalive(self);
  attacker function_dcb41c62d6326359(var_349a4c74e33eabb3, bundle);
  return params.idamage;
}

function private function_dcb41c62d6326359(var_349a4c74e33eabb3, bundle) {
  function_88ae1dd436ca2f5(bundle, var_349a4c74e33eabb3);
  function_693f8235dfce3bb1(bundle, var_349a4c74e33eabb3);
}

function private function_d7d6b4b42013468c(params, bundle) {
  weapon = params.objweapon ?? params.sweapon;

  if(function_e55161cf863c7b63(weapon, bundle.var_ccfebacb714efb8f)) {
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

function private function_88ae1dd436ca2f5(bundle, var_349a4c74e33eabb3) {
  var_21a616de5cefe416 = self.health < self.maxhealth;

  if(!var_21a616de5cefe416) {
    return;
  }

  var_16a395bddb0d814b = var_349a4c74e33eabb3 ? bundle.var_fc36b2a334426c29 : bundle.var_97d53e300f160504;

  if(!var_16a395bddb0d814b) {
    return;
  }

  new_health = int(self.health + var_16a395bddb0d814b);
  self.health = minint(new_health, self.maxhealth);
  thread function_90d53b0c7ecce76c();
}

function private function_693f8235dfce3bb1(bundle, var_349a4c74e33eabb3) {
  if(!var_349a4c74e33eabb3) {
    return;
  }

  percentage = bundle.var_7d0ef3e22b2ad096;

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