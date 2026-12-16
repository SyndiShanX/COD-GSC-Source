/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1f3e67d8bb056556.gsc
**********************************************/

#using scripts\mp\agents\agent_utils.gsc;
#using script_459d37d348a75c7f;
#using script_7edf952f8921aa6b;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_305eb45483be47ab;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"last_shots_plus", &init);
}

function init() {
  utility::registersharedfunc(#"last_shots_plus", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"last_shots_plus", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  agent_utils::function_168d65b5587f8d40(&function_cb63e64abb1dbe2d);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"last_shots_plus"][rarity];
  self.var_4426c06f833b9612 = {
    #var_a586119203a03f94: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_f553a671bb5ca9cb, "lastShotsPlusLowAmmoCap is not defined in skill_last_shots_upgrade bundle"), #var_6adfb51b434e814a: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_8eaf5af36811bf1a, "lastShotsPlusAIBonusDamageMultiplier is not defined in skill_last_shots_upgrade bundle"), #var_d87534d3abf0cc0d: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_abf9830eee9f41d3, "lastShotsPlusPlayerBonusDamageMultiplier is not defined in skill_last_shots_upgrade bundle"), #var_26e81b2a1c1745d4: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_463237b1b1b3de25, "lastShotsPlusLowAmmoPercentage is not defined in skill_last_shots_upgrade bundle")
  };
  zombie_utils::function_dfae6a5bd222c586(&function_cb63e64abb1dbe2d);
  callback::add(#"hash_2346898712859996", &function_5a63e712bfca9051);
  return true;
}

function private function_c51f1692ecb73bfe() {
  self.var_4426c06f833b9612 = undefined;
  zombie_utils::function_10c0c35c21e3ed9d(&function_cb63e64abb1dbe2d);

  if(callback::exists(#"hash_2346898712859996", &function_5a63e712bfca9051)) {
    callback::remove(#"hash_2346898712859996", &function_5a63e712bfca9051);
  }
}

function private function_cb63e64abb1dbe2d(params) {
  return function_13ad81fc9fb7eeff(params.eattacker, params.idamage);
}

function private function_5a63e712bfca9051(params) {
  params.idamage = params.victim function_13ad81fc9fb7eeff(params.eattacker, params.idamage);
}

function private function_13ad81fc9fb7eeff(attacker, damage) {
  var_4426c06f833b9612 = attacker.var_4426c06f833b9612;

  if(!var_4426c06f833b9612) {
    return damage;
  }

  var_26e81b2a1c1745d4 = var_4426c06f833b9612.var_26e81b2a1c1745d4;
  var_830a8c59397245db = isPlayer(self) ? var_4426c06f833b9612.var_d87534d3abf0cc0d : var_4426c06f833b9612.var_6adfb51b434e814a;
  var_a586119203a03f94 = var_4426c06f833b9612.var_a586119203a03f94;

  if(!var_26e81b2a1c1745d4 || !var_830a8c59397245db || !var_a586119203a03f94) {
    assertmsg("<dev string:x24>");
    return damage;
  }

  damage = damage ?? 0;
  current_weapon = attacker getcurrentweapon();
  var_e7fbfc2875d4ef21 = weaponclipsize(current_weapon);

  if(current_weapon.isdualwield) {
    var_e7fbfc2875d4ef21 *= 2;
    var_5abdd9d410c85117 = int(var_e7fbfc2875d4ef21 * var_26e81b2a1c1745d4);
    var_125c78e6fcfedd89 = attacker getweaponammoclip(current_weapon, "left");
    var_4bb37d2b123c8bea = attacker getweaponammoclip(current_weapon, "right");
    var_887e692c680dc417 = var_125c78e6fcfedd89 + var_4bb37d2b123c8bea;
  } else {
    var_5abdd9d410c85117 = int(var_e7fbfc2875d4ef21 * var_26e81b2a1c1745d4);
    var_887e692c680dc417 = attacker getweaponammoclip(current_weapon);
  }

  if(var_5abdd9d410c85117 > var_a586119203a03f94) {
    var_5abdd9d410c85117 = var_a586119203a03f94;
  }

  if(var_887e692c680dc417 < var_5abdd9d410c85117) {
    damage = var_830a8c59397245db * damage;
  }

  return damage;
}