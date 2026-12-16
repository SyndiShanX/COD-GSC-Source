/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_67ad05783b5d9bf6.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\mp\agents\agent_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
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

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.var_463237b1b1b3de25, "<dev string:x24>");
  assert(var_337abaf6a67108d0.var_abf9830eee9f41d3, "<dev string:x75>");
  assert(var_337abaf6a67108d0.var_8eaf5af36811bf1a, "<dev string:xd0>");
  assert(var_337abaf6a67108d0.var_f553a671bb5ca9cb, "<dev string:x127>");
  self.var_db89a868f5714434 = {
    #bundle: var_337abaf6a67108d0
  };
  zombie_utils::function_dfae6a5bd222c586(&function_cb63e64abb1dbe2d);
  callback::add(#"hash_2346898712859996", &function_5a63e712bfca9051);
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self.var_db89a868f5714434 = undefined;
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
  var_da55798eb12048a0 = attacker.var_db89a868f5714434;

  if(!var_da55798eb12048a0) {
    return damage;
  }

  bundle = var_da55798eb12048a0.bundle;
  var_26e81b2a1c1745d4 = bundle.var_463237b1b1b3de25;
  var_830a8c59397245db = isPlayer(self) ? bundle.var_abf9830eee9f41d3 : bundle.var_8eaf5af36811bf1a;
  var_a586119203a03f94 = bundle.var_f553a671bb5ca9cb;

  if(!var_26e81b2a1c1745d4 || !var_830a8c59397245db || !var_a586119203a03f94) {
    assertmsg("<dev string:x171>");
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