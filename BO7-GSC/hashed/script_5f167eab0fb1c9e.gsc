/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5f167eab0fb1c9e.gsc
*********************************************/

#using script_169d47bdecd29782;
#using script_2fe74ee229c972c3;
#using script_5fdf68c7957b0d13;
#using script_734dce84c468439b;
#using scripts\common\callbacks;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\status_effects\status_effects;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace namespace_520667512c3b8543;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"cryo_cloud", &init);
  level callback::add(#"on_ai_damaged", &function_daa3204372b061f8);
}

function init() {
  utility::registersharedfunc(#"cryo_cloud", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"cryo_cloud", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"cryo_cloud", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"cryo_cloud", #"hash_8698c290a2e85469", &function_23a1359020b364ea);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_93d5b3d2ff68995e) {
    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_93d5b3d2ff68995e);
    var_2b1f270043cc62d2 = "cryo_cloud_fx_" + var_337abaf6a67108d0.skilllevel;
    level._effect[var_2b1f270043cc62d2] = var_79c19d93af41a9e7;
    var_337abaf6a67108d0.var_32bfb1eebcafa7e3 = var_2b1f270043cc62d2;
  }

  if(var_337abaf6a67108d0.var_9e920f9d37d892fd) {
    var_337abaf6a67108d0.var_518c3f3f467402d9 = var_337abaf6a67108d0.var_9e920f9d37d892fd * 1000;
  }

  if(var_337abaf6a67108d0.var_771f0731570bd7fc) {
    var_337abaf6a67108d0.var_36e834da355c05b0 = var_337abaf6a67108d0.var_771f0731570bd7fc * 1000;
  }

  if(var_337abaf6a67108d0.var_4ebcaa2c7aab61f1) {
    var_337abaf6a67108d0.var_ca7ed5586f7bc085 = var_337abaf6a67108d0.var_4ebcaa2c7aab61f1 * 1000;
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.var_32bfb1eebcafa7e3, "<dev string:x24>");
  assert(var_337abaf6a67108d0.var_dbac0fe69791d34b, "<dev string:x6a>");
  assert(var_337abaf6a67108d0.var_21b76b2c53ae7090, "<dev string:xaf>");
  assert(var_337abaf6a67108d0.var_518c3f3f467402d9, "<dev string:xe9>");
  assert(var_337abaf6a67108d0.var_36e834da355c05b0, "<dev string:x125>");
  assert(var_337abaf6a67108d0.var_ca7ed5586f7bc085, "<dev string:x161>");
  assert(var_337abaf6a67108d0.var_22fa00265baa416a, "<dev string:x1a1>");
  assert(var_337abaf6a67108d0.var_27d94f800167705a, "<dev string:x1db>");
  assert(var_337abaf6a67108d0.var_eda3e96c6f00159c, "<dev string:x219>");
  assert(var_337abaf6a67108d0.var_ce44be0e930d1eae, "<dev string:x259>");
  assert(var_337abaf6a67108d0.var_4ebcaa2c7aab61f1, "<dev string:x161>");

  if(var_337abaf6a67108d0.var_88f889d95cf8077b) {
    assert(var_337abaf6a67108d0.var_b4d39197799b5010, "<dev string:x298>");
    assert(var_337abaf6a67108d0.var_b10a2b8c8c91e244, "<dev string:x2e1>");
    assert(var_337abaf6a67108d0.var_738df51bddad5bc0, "<dev string:x327>");
  }

  self.var_a5895ed4542cb7af = {
    #currentcooldown: 0, #var_96394e012465d7c6: [], #bundle: var_337abaf6a67108d0
  };
  assert(!callback::exists(#"hash_b99dff90394eb45e", &function_6ee8c4a2e67771df));
  assert(!callback::exists(#"hash_d17849261acc0f51", &function_6ee8c4a2e67771df));
  callback::add(#"hash_b99dff90394eb45e", &function_6ee8c4a2e67771df);
  callback::add(#"hash_d17849261acc0f51", &function_6ee8c4a2e67771df);

  if(var_337abaf6a67108d0.var_2475098232b29569) {
    assert(var_337abaf6a67108d0.var_e8abaee73d5a0b6e, "<dev string:x36e>");
    assert(var_337abaf6a67108d0.var_9c711684f83a727, "<dev string:x3b2>");
    assert(var_337abaf6a67108d0.var_950294db34ac2ad7, "<dev string:x3fc>");
    thread function_20a49135462df95a(self.var_a5895ed4542cb7af, var_337abaf6a67108d0);
  }

  thread function_14624944449f6a16(self.var_a5895ed4542cb7af, var_337abaf6a67108d0);

  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self notify(#"hash_a4582786ef055885");
  assert(callback::exists(#"hash_b99dff90394eb45e", &function_6ee8c4a2e67771df));
  assert(callback::exists(#"hash_d17849261acc0f51", &function_6ee8c4a2e67771df));
  callback::remove(#"hash_b99dff90394eb45e", &function_6ee8c4a2e67771df);
  callback::remove(#"hash_d17849261acc0f51", &function_6ee8c4a2e67771df);
  self.var_a5895ed4542cb7af = undefined;
}

function private function_23a1359020b364ea(var_337abaf6a67108d0) {
  return [var_337abaf6a67108d0.var_dbac0fe69791d34b];
}

function private function_daa3204372b061f8(params) {
  original_attacker = params.einflictor ?? params.eattacker;
  attacker = function_9ddabb09d291363f(original_attacker, params.objweapon);

  if(!attacker) {
    return;
  }

  function_abdd8263a2317ba5(attacker);
}

function private function_6ee8c4a2e67771df(params) {
  attacker = function_9ddabb09d291363f(self, params.objweapon);

  if(!attacker) {
    return;
  }

  params.victim function_abdd8263a2317ba5(self);
}

function private function_9ddabb09d291363f(original_attacker, weapon) {
  attacker = original_attacker.owner ?? original_attacker;
  var_da55798eb12048a0 = attacker.var_a5895ed4542cb7af;
  bundle = var_da55798eb12048a0.bundle;

  if(!var_da55798eb12048a0) {
    return;
  }

  if(weapon::issuperweapon(weapon)) {
    return;
  }

  if(!original_attacker.isequipment && !weapon::isweaponequipment(weapon)) {
    return;
  }

  var_36eaa1b35919e313 = bundle.var_1bb55fd6fe0b926f ?? [];

  if(utility::callsharedfunc(#"skill", #"hash_51e6fd623b95a9a9", weapon, var_36eaa1b35919e313)) {
    return;
  }

  return attacker;
}

function private function_abdd8263a2317ba5(attacker) {
  var_da55798eb12048a0 = attacker.var_a5895ed4542cb7af;
  bundle = var_da55798eb12048a0.bundle;
  curr_time = gettime();

  if(var_da55798eb12048a0.currentcooldown && var_da55798eb12048a0.currentcooldown > curr_time) {
    return;
  }

  if(!utility::percent_chance(bundle.var_21b76b2c53ae7090)) {
    return;
  }

  thread cryofreeze_ice_cloud(attacker, curr_time, var_da55798eb12048a0, bundle);
}

function private cryofreeze_ice_cloud(attacker, curr_time, var_da55798eb12048a0, bundle) {
  level endon(#"game_ended");
  var_da55798eb12048a0.currentcooldown = curr_time + bundle.var_518c3f3f467402d9;
  duration = bundle.var_36e834da355c05b0;
  radius = bundle.var_22fa00265baa416a;
  var_882eb8e83dcccd05 = bundle.var_27d94f800167705a;
  var_c56231a366116560 = bundle.var_d40914ef8aedca03;
  height_offset = bundle.var_eda3e96c6f00159c;
  fx_id = bundle.var_32bfb1eebcafa7e3;
  var_f0b0a73a5b706f60 = bundle.var_5a09f0158fdfc63f;
  start_time = curr_time;
  var_48ee71281f56f926 = curr_time;
  var_4dbffb3980e3fce6 = (self.origin[0], self.origin[1], self.origin[2] + height_offset);
  area = utility::spawn_tag_origin(var_4dbffb3980e3fce6, anglesToForward(self.angles));
  effect_id = utility::getfx(fx_id);
  area show();
  playFXOnTag(effect_id, area, "tag_origin");
  area play_sound(var_882eb8e83dcccd05);
  area function_8e70d8edb4cc3f27(var_f0b0a73a5b706f60, 1);

  while(var_48ee71281f56f926 - start_time < duration) {
    var_48ee71281f56f926 = gettime();
    enemies_in_range = getaiarrayinradius(var_4dbffb3980e3fce6, radius);

    foreach(enemy in enemies_in_range) {
      enemy thread function_fa254d81097de275(attacker, bundle.var_2475098232b29569, var_da55798eb12048a0, bundle);
    }

    waitframe();
  }

  killfxontag(effect_id, area, "tag_origin");
  area play_sound(var_c56231a366116560, 0);
  area function_8e70d8edb4cc3f27(var_f0b0a73a5b706f60, 0);
  area delete();
}

function private function_20a49135462df95a(var_da55798eb12048a0, bundle) {
  level endon(#"game_ended");
  self endon(#"hash_a4582786ef055885");

  while(true) {
    wait 1;

    foreach(enemy in var_da55798eb12048a0.var_96394e012465d7c6) {
      if(!isalive(enemy) || !enemy status_effects::function_fa35fc2723e956eb("slow", "cryo_cloud_slow")) {
        var_da55798eb12048a0.var_96394e012465d7c6 = arrayremove(var_da55798eb12048a0.var_96394e012465d7c6, enemy);
      }
    }

    if(var_da55798eb12048a0.var_96394e012465d7c6.size == 0) {
      continue;
    }

    foreach(enemy in var_da55798eb12048a0.var_96394e012465d7c6) {
      radius = bundle.var_e8abaee73d5a0b6e;
      enemies_in_range = getaiarrayinradius(enemy.origin, radius);

      foreach(var_64ed6caec8a08bfd in enemies_in_range) {
        if(var_64ed6caec8a08bfd == enemy) {
          continue;
        }

        ai_tier = var_64ed6caec8a08bfd namespace_56c17948148b183f::function_93ea8042dfa88681();

        switch (ai_tier) {
          case 1:
            if(!utility::percent_chance(bundle.var_9c711684f83a727)) {
              continue;
            }

            break;
          case 2:
            if(!utility::percent_chance(bundle.var_950294db34ac2ad7)) {
              continue;
            }

            break;
          default:
            continue;
        }

        var_64ed6caec8a08bfd thread function_fa254d81097de275(self, 0, var_da55798eb12048a0, bundle);
      }
    }
  }
}

function private function_fa254d81097de275(attacker, var_ba95b01880d09e2c, var_da55798eb12048a0, bundle) {
  if(function_8a02b687b1e1ba75()) {
    return;
  }

  freeze(attacker, bundle);
  attacker play_sound(bundle.var_daf63dbe059e435b, 1);

  if(var_ba95b01880d09e2c) {
    var_da55798eb12048a0.var_96394e012465d7c6 = arraycombineunique(var_da55798eb12048a0.var_96394e012465d7c6, [self]);
  }
}

function private function_8a02b687b1e1ba75() {
  if(self.type == "human") {
    return self.var_7a6c678617d8831f;
  }

  return !effect_slow::function_64adf2cc9d3408ad() || status_effects::function_fa35fc2723e956eb("slow", "cryo_cloud_slow");
}

function private freeze(attacker, bundle) {
  var_1c33eb938ceb7dc9 = bundle.var_ce44be0e930d1eae;
  var_6e8fd9afd952a448 = bundle.var_4ebcaa2c7aab61f1;
  function_a0b4fb77a9a67821();

  if(self.type == "human") {
    self.var_7a6c678617d8831f = 1;
    var_e3aa705aa59671ab = {
      #aistunduration: var_6e8fd9afd952a448, #source: #"cryo_cloud"};
    attacker namespace_1737a6b20b5b89c4::function_c4c4f539eb76482f(var_e3aa705aa59671ab, self);
    thread function_13b647bdc22a36ee(var_6e8fd9afd952a448);
  } else {
    effect_slow::slow("cryo_cloud_slow", var_1c33eb938ceb7dc9, var_6e8fd9afd952a448, attacker, &function_9eaac2a7892fd360, 0, "cold");
  }

  thread function_9057e46af5e56cb2(attacker, bundle);
}

function private function_9057e46af5e56cb2(attacker, bundle) {
  level endon(#"game_ended");

  if(!bundle.var_88f889d95cf8077b) {
    return;
  }

  if(self.type == "zombie") {
    damage = bundle.var_b10a2b8c8c91e244;
  } else if(self.type == "human") {
    damage = bundle.var_738df51bddad5bc0;
  }

  assert(damage, "<dev string:x447>");

  if(!damage) {
    return;
  }

  frequency = bundle.var_b4d39197799b5010;
  start_time = gettime();
  var_48ee71281f56f926 = start_time;
  duration = bundle.var_ca7ed5586f7bc085;
  weapon = bundle.var_dbac0fe69791d34b;

  while(var_48ee71281f56f926 - start_time < duration) {
    if(!isalive(self) || !status_effects::function_fa35fc2723e956eb("slow", "cryo_cloud_slow")) {
      return;
    }

    self dodamage(damage, self.origin, attacker, attacker, "MOD_ELEMENTAL_COLD", weapon, "torso_upper", undefined);
    var_48ee71281f56f926 = gettime();
    wait frequency;
  }
}

function private function_13b647bdc22a36ee(duration) {
  level endon(#"game_ended");
  notify_msg = utility::waittill_any_in_array_or_timeout(["death"], duration);
  self.var_7a6c678617d8831f = undefined;
  function_9eaac2a7892fd360();
}

function private function_a0b4fb77a9a67821() {
  if(self isscriptable() && self getscriptablehaspart("cryofreeze")) {
    utility::function_7c10ea82c1e305b8("cryofreeze", "cryofreeze_on");
  }
}

function private function_9eaac2a7892fd360(...) {
  if(self isscriptable() && self getscriptablehaspart("cryofreeze")) {
    utility::function_7c10ea82c1e305b8("cryofreeze", "cryofreeze_shatter");
  }
}

function private play_sound(sfx, var_3977e1f9f2e985cd) {
  if(!sfx) {
    return;
  }

  if(var_3977e1f9f2e985cd) {
    self playsoundtoplayer(sfx, self);
    return;
  }

  self playSound(sfx);
}

function private function_8e70d8edb4cc3f27(sfx, play) {
  if(!sfx) {
    return;
  }

  if(play) {
    self playLoopSound(sfx);
    return;
  }

  self stoploopsound(sfx);
}

function private function_14624944449f6a16(var_da55798eb12048a0, bundle) {
  self notify(#"hash_bfaad46d6bcea358");
  self endon(#"hash_bfaad46d6bcea358");
  level endon(#"game_ended");

  while(true) {
    if(!var_da55798eb12048a0) {
      return;
    }

    if(getdvarint(@ "hash_73a036339255c6e4", 0) == 0) {
      wait 0.1;
      continue;
    }

    thread cryofreeze_ice_cloud(self, gettime(), var_da55798eb12048a0, bundle);
    setDvar(@ "hash_73a036339255c6e4", 0);
  }
}

# /