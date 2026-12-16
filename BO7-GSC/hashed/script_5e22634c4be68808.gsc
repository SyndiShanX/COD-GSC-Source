/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5e22634c4be68808.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_2fe74ee229c972c3;
#using script_5fdf68c7957b0d13;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\supers;

#namespace namespace_157310c98e9b7b4c;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"annihilator_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"annihilator_upgrade", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"annihilator_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"annihilator_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  level callback::add(#"player_damaged", &function_b3ef44fd26e51c0d);
  level callback::add(#"on_ai_killed", &function_169d1ccb4f276163);
  level callback::add(#"player_death", &function_169d1ccb4f276163);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_2ee51a5b1d102bdb) {
    var_337abaf6a67108d0.var_90684a23daf8fec3 = var_337abaf6a67108d0.var_2ee51a5b1d102bdb * 1000;
  }

  if(var_337abaf6a67108d0.var_9d79b175a3c0bb6a) {
    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_9d79b175a3c0bb6a);
    fx_id = "annihilator_upgrade_explosion_vfx_" + var_337abaf6a67108d0.skilllevel;
    level._effect[fx_id] = var_79c19d93af41a9e7;
    var_337abaf6a67108d0.var_6f3be7bd423f5167 = fx_id;
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_86f8b37b9481f87) {
    assert(var_337abaf6a67108d0.var_6095f1e88ab67854, "<dev string:x24>");
    assert(var_337abaf6a67108d0.var_4cd90f98113d9a32, "<dev string:x86>");
    assert(var_337abaf6a67108d0.var_812b66c2d3accb48, "<dev string:xe2>");
    assert(var_337abaf6a67108d0.var_9f090130da58c5c7, "<dev string:x13e>");
    assert(var_337abaf6a67108d0.var_97c390b3228ae47e, "<dev string:x19a>");
    assert(var_337abaf6a67108d0.var_731d38758520636d, "<dev string:x1fc>");
  }

  self.var_6a3b654082f6d347 = {
    #var_7576cd56f350f7b8: undefined, #bundle: var_337abaf6a67108d0
  };
  assert(!callback::exists(#"hash_2f7a081cd065e655", &function_b3ef44fd26e51c0d));
  callback::add(#"hash_2f7a081cd065e655", &function_b3ef44fd26e51c0d);
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  assert(callback::exists(#"hash_2f7a081cd065e655", &function_b3ef44fd26e51c0d));
  callback::remove(#"hash_2f7a081cd065e655", &function_b3ef44fd26e51c0d);
  self.var_6a3b654082f6d347 = undefined;
}

function private function_169d1ccb4f276163(params) {
  attacker = params.eattacker ?? params.attacker;

  if(!attacker) {
    return;
  }

  attacker function_999d2dbce9976554(self, params);
}

function private function_b3ef44fd26e51c0d(params) {
  victim = params.victim;

  if(!isalive(victim)) {
    return;
  }

  function_999d2dbce9976554(victim, params);
}

function private function_999d2dbce9976554(victim, params) {
  var_da55798eb12048a0 = self.var_6a3b654082f6d347;

  if(!var_da55798eb12048a0) {
    return;
  }

  bundle = var_da55798eb12048a0.bundle;

  if(!bundle.var_86f8b37b9481f87) {
    return;
  }

  curr_time = bundle.var_90684a23daf8fec3 ? gettime() : undefined;
  weapon = params.sweapon ?? params.objweapon;

  if(!function_67031c518c0d83d2(var_da55798eb12048a0, bundle, victim, weapon, curr_time)) {
    return;
  }

  function_3c5c601393d04707(var_da55798eb12048a0, bundle, victim, curr_time);
}

function private function_67031c518c0d83d2(var_da55798eb12048a0, bundle, victim, weapon, curr_time) {
  if(var_da55798eb12048a0.var_7576cd56f350f7b8 > curr_time) {
    return false;
  }

  if(!function_a9bdbbc229bf8075(bundle, weapon)) {
    return false;
  }

  if(!victim function_8ef697ddcfb5f2ec(bundle.var_6095f1e88ab67854)) {
    return false;
  }

  if(!utility::percent_chance(bundle.var_4cd90f98113d9a32)) {
    return false;
  }

  return true;
}

function private function_8ef697ddcfb5f2ec(var_4bdaa0ce0e924a5a) {
  if(!isDefined(var_4bdaa0ce0e924a5a)) {
    return true;
  }

  if(self.classname == "player") {
    return true;
  }

  tiernumber = namespace_56c17948148b183f::function_93ea8042dfa88681();
  return var_4bdaa0ce0e924a5a >= tiernumber;
}

function private function_a9bdbbc229bf8075(bundle, weapon) {
  var_e93a67c34276fb3f = supers_mp::getsuperrefforsuperweapon(weapon);
  return var_e93a67c34276fb3f ? getxhash(var_e93a67c34276fb3f) == bundle.abilityref : 0;
}

function private function_3c5c601393d04707(var_da55798eb12048a0, bundle, victim, curr_time) {
  if(curr_time) {
    var_da55798eb12048a0.var_7576cd56f350f7b8 = curr_time + bundle.var_90684a23daf8fec3;
  }

  var_d0a9d177707a4448 = victim.origin;
  playFX(utility::getfx(bundle.var_6f3be7bd423f5167), var_d0a9d177707a4448);
  playsoundatpos(var_d0a9d177707a4448, bundle.var_731d38758520636d);
  var_3c20848c5ed95f7a = utility::function_f754506ecfae9afb(var_d0a9d177707a4448, bundle.var_812b66c2d3accb48, undefined, 100, 0);
  var_69570da408b5cb1a = [];

  foreach(enemy in var_3c20848c5ed95f7a) {
    if(!player_utility::playersareenemies(self, enemy) || enemy.var_cb7d26c0b717bb94) {
      continue;
    }

    var_69570da408b5cb1a[var_69570da408b5cb1a.size] = enemy;
    enemy dodamage(bundle.var_9f090130da58c5c7, var_d0a9d177707a4448, self, self, "MOD_EXPLOSIVE", "<explicitweaponnone>", "torso_upper");
  }

  var_e3aa705aa59671ab = {
    #var_794fc2a038c4bc78: var_d0a9d177707a4448, #var_c27a2418f1d8f32d: 1, #aistunduration: bundle.var_97c390b3228ae47e, #playersstunduration: bundle.var_97c390b3228ae47e, #source: #"annihilator_upgrade"
  };
  thread namespace_1737a6b20b5b89c4::function_336faa60d5212254(var_e3aa705aa59671ab, var_69570da408b5cb1a);
}