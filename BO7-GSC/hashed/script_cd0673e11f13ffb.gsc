/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_cd0673e11f13ffb.gsc
*********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\status_effects\effect_stun.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\mp\equipment;

#namespace namespace_af99cca4c138ef90;

function private autoexec __init__system__() {
  system::register(#"hash_987821ef1a0460af", undefined, undefined, &function_5096d11544eb171b);
}

function function_5096d11544eb171b() {
  if(!level.var_1dff0459b58198e9) {
    return;
  }

  level thread function_144e4c70353af0d2();
}

function function_144e4c70353af0d2() {
  if(!level.var_1dff0459b58198e9) {
    return;
  }

  callback::add("zm_perk_obtained", &function_288f120db5b6defb);
  callback::add(#"player_item_pickup", &on_item_pickup);
  callback::add(#"on_ai_killed", &function_898876c70e7b4e18);
  utility::registersharedfunc(#"zombie", #"hash_931449f5e45bb9e2", &function_b24ce1fab233a12);
  utility::registersharedfunc(#"zombie", #"hash_844ec3842490d875", &function_12aa92b4ed9dd30a);
  level._effect["elemental_equipment_proc"] = loadfxasset("vfx_perk_pdh_torso_burst");
}

function private function_288f120db5b6defb(params) {
  if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_elemental_pop", #"elemental_pop_electric_cherry")) {
    thread function_7fe11b6adc96f8a4();
    thread function_f16232e20232bc2b();
  }
}

function private function_7fe11b6adc96f8a4() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self endon("specialty_elemental_pop" + "_stop");
  self.var_da857539a11929b4 = 0;

  while(true) {
    self waittill(#"reload_start");

    if(isPlayer(self) && isalive(self)) {
      if(!isDefined(self.var_928bc68836cd280c)) {
        self.var_928bc68836cd280c = 0;
      }

      if(!isDefined(self.var_9840c0bb6ac62c39)) {
        self.var_9840c0bb6ac62c39 = [];
      }

      current_weapon = self getcurrentweapon();

      if(arraycontains(self.var_9840c0bb6ac62c39, current_weapon)) {
        continue;
      }

      cooldowntime = utility::function_4b74c15943231980(level.zombie_augments[#"elemental_pop_electric_cherry"].cooldowntime);

      if(gettime() > self.var_928bc68836cd280c + cooldowntime) {
        self.var_da857539a11929b4 = 0;
      }

      self.var_9840c0bb6ac62c39 = arraycombineunique(self.var_9840c0bb6ac62c39, [current_weapon]);
      self.var_da857539a11929b4++;
      thread function_6e336800c72a315c();
    }
  }
}

function private function_f16232e20232bc2b() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self endon("specialty_elemental_pop" + "_stop");

  while(true) {
    self waittill(#"hash_ef47b53296157ce6");

    if(isPlayer(self)) {
      if(isarray(self.var_9840c0bb6ac62c39)) {
        current_weapon = self getcurrentweapon();
        self.var_9840c0bb6ac62c39 = utility::function_d751969553a4bddd(self.var_9840c0bb6ac62c39, current_weapon);
        self.var_928bc68836cd280c = gettime();
      }
    }
  }
}

function private on_item_pickup(params) {
  if(!isDefined(params.item.weaponobj)) {
    return;
  }

  if(isPlayer(self)) {
    if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_elemental_pop", #"elemental_pop_electric_cherry")) {
      if(isarray(self.var_9840c0bb6ac62c39)) {
        var_58445c6c78ac9ddf = params.item.weaponobj;
        self.var_9840c0bb6ac62c39 = utility::function_d751969553a4bddd(self.var_9840c0bb6ac62c39, var_58445c6c78ac9ddf);
      }
    }
  }
}

function private function_6e336800c72a315c() {
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(!isPlayer(self)) {
    return;
  }

  damagemax = level.zombie_augments[#"elemental_pop_electric_cherry"].electriccherrymaxdamage;
  damagemin = level.zombie_augments[#"elemental_pop_electric_cherry"].electriccherrymindamage;
  radiusmax = level.zombie_augments[#"elemental_pop_electric_cherry"].var_af9fe7a63afa4398;
  radiusmin = level.zombie_augments[#"elemental_pop_electric_cherry"].var_afc3dda63b22a852;
  weapon = self getcurrentweapon();
  currentammo = self getcurrentweaponclipammo();
  maxammo = weaponclipsize(weapon);

  if(maxammo <= 0) {
    return;
  }

  var_361f9c4ebf7a714f = 1 - currentammo / maxammo;
  clamp(var_361f9c4ebf7a714f, 0, 1);
  var_5d05503c69d97725 = mapfloat(0, 1, radiusmin, radiusmax, var_361f9c4ebf7a714f);
  var_ebcc90c69d045cb1 = mapfloat(0, 1, damagemin, damagemax, var_361f9c4ebf7a714f);
  radius = var_5d05503c69d97725;
  ai_array = getaiarrayinradius(self.origin, radius);
  stun_duration = level.zombie_augments[#"elemental_pop_electric_cherry"].electriccherrystunduration;
  var_1750e29c4552e157 = 0;

  switch (self.var_da857539a11929b4) {
    case 0:
    case 1:
      var_1750e29c4552e157 = undefined;
      break;
    case 2:
      var_1750e29c4552e157 = 8;
      break;
    case 3:
      var_1750e29c4552e157 = 4;
      break;
    case 4:
      var_1750e29c4552e157 = 2;
      break;
    default:
      var_1750e29c4552e157 = 0;
      break;
  }

  if(self.var_da857539a11929b4 <= 4) {
    utility::function_32b24db3127bff40("electric_cherry_fx", "electric_cherry_fx_on");
    self playsoundonmovingent(#"hash_c78df0e50556dec7");
  }

  foreach(index, enemy in ai_array) {
    if(!isagent(enemy) || !isalive(enemy)) {
      continue;
    }

    if(index >= var_1750e29c4552e157) {
      continue;
    }

    if(utility::issharedfuncdefined(#"game", #"hash_1e485ee80b4faab7") && isDefined(enemy.aicategory)) {
      var_ebcc90c69d045cb1 = [[utility::getsharedfunc(#"game", #"hash_1e485ee80b4faab7")]](var_ebcc90c69d045cb1, namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin), #"hash_2997dbc56f363f39", enemy.aicategory, undefined, undefined);
    }

    if(!isDefined(level.electric_cherry_throttle)) {
      level.electric_cherry_throttle = throttle::throttle_initialize("electric_cherry_throttle", 1);
    }

    level throttle::throttle_wait_in_queue(level.electric_cherry_throttle, enemy);

    if(isalive(enemy) && enemy.health - var_ebcc90c69d045cb1 <= 0) {
      enemy.var_131e47171c5da8d0 = 1;
    }

    if(enemy.aicategory == "normal" && !enemy zombie_utils::function_bf1464d09f4e4b40()) {
      enemy namespace_f4f7019540228268::stun("electric_cherry", stun_duration, self, undefined, undefined, "electrical");
    }

    enemy dodamage(var_ebcc90c69d045cb1, enemy.origin, self, self, "MOD_ELEMENTAL_ELEC", "<explicitweaponnone>", "none", undefined, 65536);
    chance = level.zombie_augments[#"elemental_pop_electric_cherry"].var_152f186928756d4;
    callback::callback("shocked");
    enemy utility::function_32b24db3127bff40("shocked_lightning_electric_cherry", "shocked_on");
    enemy thread function_a58ad5a4586df87c(stun_duration);
  }

  wait 1.5;
  utility::function_32b24db3127bff40("electric_cherry_fx", "electric_cherry_fx_off");
}

function private function_a58ad5a4586df87c(duration) {
  self endon(#"death");
  wait duration;
  utility::function_32b24db3127bff40("shocked_lightning_electric_cherry", "shocked_off");
}

function function_b24ce1fab233a12(chance, weapon) {
  chance = level.zombie_augments[#"elemental_pop_elemental_equipment"].var_bed21b6f8f805e59;
  return chance;
}

function function_12aa92b4ed9dd30a(weapon) {
  if(isweapon(weapon)) {
    weaponref = undefined;

    if(utility::issharedfuncdefined(#"equipment", #"getequipmentreffromweapon")) {
      weaponref = [[utility::getsharedfunc(#"equipment", #"getequipmentreffromweapon")]](weapon);
    }

    if(isDefined(weaponref)) {
      if(equipment_mp::isequipmentlethal(weaponref) || equipment_mp::isequipmenttactical(weaponref)) {
        return true;
      }
    }
  }

  return false;
}

function private function_898876c70e7b4e18(sparams) {
  if(isPlayer(sparams.eattacker) && sparams.eattacker utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_elemental_pop", #"elemental_pop_refresh_mint")) {
    if(self.aicategory == "special" || self.aicategory == "elite") {
      currentcooldown = 0;
      var_d059b0fb6e7e4969 = level.perkbundles["specialty_elemental_pop"].var_54d8132e73b1be17 ?? 2;

      if(isDefined(sparams.eattacker.var_9db3c6b649ecf485)) {
        currentcooldown = level.ammo_mods[sparams.eattacker.var_9db3c6b649ecf485].var_d8565ba5d24b8a01;
      }

      cooldown = var_d059b0fb6e7e4969 * currentcooldown;

      if(cooldown < level.perkbundles["specialty_elemental_pop"].var_8b4c0ca328de0b6d) {
        cooldown = level.perkbundles["specialty_elemental_pop"].var_8b4c0ca328de0b6d;
      }

      if(sparams.eattacker utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_elemental_pop", #"elemental_pop_more_pop")) {
        cooldown -= cooldown * level.zombie_augments[#"elemental_pop_more_pop"].var_10fca521ede5ea4e;
      }

      sparams.eattacker.var_436d1d31c48df750 = 0;
    }
  }
}