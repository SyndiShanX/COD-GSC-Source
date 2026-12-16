/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_772df6bf77f98bbe.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_459d37d348a75c7f;
#using script_5bb3a0801b10adf3;
#using scripts\common\callbacks;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\status_effects\status_effects;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\utility\weapon;

#namespace namespace_520667512c3b8543;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"cryo_cloud", &init);
  level callback::add(#"on_ai_damaged", &function_daa3204372b061f8);
}

function init() {
  utility::registersharedfunc(#"cryo_cloud", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"cryo_cloud", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"cryo_cloud", #"hash_8698c290a2e85469", &function_23a1359020b364ea);
  function_140e70e9d56ab48d();
}

function private function_140e70e9d56ab48d() {
  var_7c34069d474e21b9 = level.var_5ff959d4abc65644[#"cryo_cloud"];

  foreach(rarity, var_337abaf6a67108d0 in var_7c34069d474e21b9) {
    if(!var_337abaf6a67108d0.var_93d5b3d2ff68995e) {
      continue;
    }

    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_93d5b3d2ff68995e);
    var_2b1f270043cc62d2 = "cryo_cloud_fx_" + rarity;
    level._effect[var_2b1f270043cc62d2] = var_79c19d93af41a9e7;
  }
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"cryo_cloud"][rarity];
  var_2b1f270043cc62d2 = "cryo_cloud_fx_" + rarity;

  if(!level._effect[var_2b1f270043cc62d2]) {
    assertmsg("<dev string:x24>");
    return false;
  }

  self.var_a25de66db9bae74f = 1;
  self.var_f550dd67036db6dc = var_2b1f270043cc62d2;
  self.var_e0d4dca628768ed = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_dbac0fe69791d34b, "cryoCloudScoreEventsWeapon is not defined in skill_cryo_cloud bundle");
  self.var_d49e91b775cc6a = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_21b76b2c53ae7090, "cryoCloudChance is not defined in skill_cryo_cloud bundle");
  self.var_66ad0c488b33da03 = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_9e920f9d37d892fd, "cryoCloudCooldown is not defined in skill_cryo_cloud bundle");
  self.var_b37eabf249972dfe = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_771f0731570bd7fc, "cryoCloudDuration is not defined in skill_cryo_cloud bundle");
  self.var_c4062ec05700070 = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_22fa00265baa416a, "cryoCloudRadius is not defined in skill_cryo_cloud bundle");
  self.var_d78b2be45e8483e9 = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_27d94f800167705a, "cryoCloudSpawnSound is not defined in skill_cryo_cloud bundle");
  self.var_2b97dd2a8f0155fd = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_eda3e96c6f00159c, "cryoCloudHeightOffset is not defined in skill_cryo_cloud bundle");
  self.var_e69b6b970ab946e2 = {
    #var_6e8fd9afd952a448: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_4ebcaa2c7aab61f1, "cryoCloudSlowDuration is not defined in skill_cryo_cloud bundle"), #var_1c33eb938ceb7dc9: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_ce44be0e930d1eae, "cryoCloudSlowPercent is not defined in skill_cryo_cloud bundle"), #attacker: self
  };

  if(var_337abaf6a67108d0.var_88f889d95cf8077b) {
    self.var_fe49ed25bbfac188 = {
      #var_88e5812bbeba2168: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_738df51bddad5bc0, "cryoCloudFreezeDamageSoldier is not defined in skill_cryo_cloud bundle"), #zombie_damage: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_b10a2b8c8c91e244, "cryoCloudFreezeDamageZombie is not defined in skill_cryo_cloud bundle"), #frequency: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_b4d39197799b5010, "cryoCloudFreezeDamageFrequency is not defined in skill_cryo_cloud bundle")
    };
  }

  self.var_5d7304f4a4f005a7 = var_337abaf6a67108d0.var_5a09f0158fdfc63f;
  self.var_7faf972f2deb98f2 = var_337abaf6a67108d0.var_daf63dbe059e435b;
  self.var_79dde7646df6103 = var_337abaf6a67108d0.var_d40914ef8aedca03;
  assert(!callback::exists(#"hash_b99dff90394eb45e", &function_6ee8c4a2e67771df));
  assert(!callback::exists(#"hash_d17849261acc0f51", &function_6ee8c4a2e67771df));
  callback::add(#"hash_b99dff90394eb45e", &function_6ee8c4a2e67771df);
  callback::add(#"hash_d17849261acc0f51", &function_6ee8c4a2e67771df);
  self.var_cb3fae4250ed9340 = var_337abaf6a67108d0.var_2475098232b29569;

  if(self.var_cb3fae4250ed9340) {
    self.var_43b824fe2ae67379 = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_e8abaee73d5a0b6e, "cryoCloudContagiousRadius is not defined in skill_cryo_cloud bundle");
    self.var_65e85ae53e020d1f = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_9c711684f83a727, "cryoCloudContagiousChanceNormal is not defined in skill_cryo_cloud bundle");
    self.var_fc283d36752fc21f = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_950294db34ac2ad7, "cryoCloudContagiousChanceSpecial is not defined in skill_cryo_cloud bundle");
    thread function_20a49135462df95a();
  }

  thread function_14624944449f6a16();

  return true;
}

function private function_c51f1692ecb73bfe() {
  self notify(#"hash_a4582786ef055885");
  assert(callback::exists(#"hash_b99dff90394eb45e", &function_6ee8c4a2e67771df));
  assert(callback::exists(#"hash_d17849261acc0f51", &function_6ee8c4a2e67771df));
  callback::remove(#"hash_b99dff90394eb45e", &function_6ee8c4a2e67771df);
  callback::remove(#"hash_d17849261acc0f51", &function_6ee8c4a2e67771df);
  self.var_a25de66db9bae74f = undefined;
  self.var_f550dd67036db6dc = undefined;
  self.var_e0d4dca628768ed = undefined;
  self.var_d49e91b775cc6a = undefined;
  self.var_66ad0c488b33da03 = undefined;
  self.var_b37eabf249972dfe = undefined;
  self.var_c4062ec05700070 = undefined;
  self.var_d78b2be45e8483e9 = undefined;
  self.var_e69b6b970ab946e2 = undefined;
  self.var_fe49ed25bbfac188 = undefined;
  self.var_43b824fe2ae67379 = undefined;
  self.var_65e85ae53e020d1f = undefined;
  self.var_fc283d36752fc21f = undefined;
  self.var_efe3d059afcd74bd = undefined;
  self.var_5d7304f4a4f005a7 = undefined;
  self.var_7faf972f2deb98f2 = undefined;
  self.var_79dde7646df6103 = undefined;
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

  if(!attacker.var_a25de66db9bae74f) {
    return;
  }

  if(weapon::issuperweapon(weapon)) {
    return;
  }

  if(!original_attacker.isequipment && !weapon::isweaponequipment(weapon)) {
    return;
  }

  return attacker;
}

function private function_abdd8263a2317ba5(attacker) {
  curr_time = gettime();

  if(attacker.var_c96dd9ebd1fae4fd && attacker.var_c96dd9ebd1fae4fd > curr_time) {
    return;
  }

  if(!utility::percent_chance(attacker.var_d49e91b775cc6a)) {
    return;
  }

  thread cryofreeze_ice_cloud(attacker, curr_time);
}

function private cryofreeze_ice_cloud(attacker, curr_time) {
  level endon(#"game_ended");
  attacker.var_c96dd9ebd1fae4fd = curr_time + attacker.var_66ad0c488b33da03 * 1000;
  duration = attacker.var_b37eabf249972dfe * 1000;
  radius = attacker.var_c4062ec05700070;
  var_882eb8e83dcccd05 = attacker.var_d78b2be45e8483e9;
  var_c56231a366116560 = attacker.var_79dde7646df6103;
  height_offset = attacker.var_2b97dd2a8f0155fd;
  fx_id = attacker.var_f550dd67036db6dc;
  var_f0b0a73a5b706f60 = attacker.var_5d7304f4a4f005a7;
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
    enemies_in_range = attacker function_d51b4d2bee3ead3b(var_4dbffb3980e3fce6, radius);

    foreach(enemy in enemies_in_range) {
      enemy thread function_fa254d81097de275(attacker, attacker.var_cb3fae4250ed9340);
    }

    waitframe();
  }

  killfxontag(effect_id, area, "tag_origin");
  area play_sound(var_c56231a366116560, 0);
  area function_8e70d8edb4cc3f27(var_f0b0a73a5b706f60, 0);
  area delete();
}

function private function_20a49135462df95a() {
  level endon(#"game_ended");
  self endon(#"hash_a4582786ef055885");
  self.var_efe3d059afcd74bd = [];

  while(true) {
    wait 1;

    foreach(enemy in self.var_efe3d059afcd74bd) {
      if(!isalive(enemy) || !enemy status_effects::function_fa35fc2723e956eb("slow", "cryo_cloud_slow")) {
        self.var_efe3d059afcd74bd = arrayremove(self.var_efe3d059afcd74bd, enemy);
      }
    }

    if(self.var_efe3d059afcd74bd.size == 0) {
      continue;
    }

    foreach(enemy in self.var_efe3d059afcd74bd) {
      radius = self.var_43b824fe2ae67379;
      enemies_in_range = enemy function_d51b4d2bee3ead3b(enemy.origin, radius);

      foreach(var_64ed6caec8a08bfd in enemies_in_range) {
        if(var_64ed6caec8a08bfd == enemy) {
          continue;
        }

        ai_tier = var_64ed6caec8a08bfd namespace_56c17948148b183f::function_93ea8042dfa88681();

        switch (ai_tier) {
          case 1:
            if(!utility::percent_chance(self.var_65e85ae53e020d1f)) {
              continue;
            }

            break;
          case 2:
            if(!utility::percent_chance(self.var_fc283d36752fc21f)) {
              continue;
            }

            break;
          default:
            continue;
        }

        var_64ed6caec8a08bfd thread function_fa254d81097de275(self, 0);
      }
    }
  }
}

function private function_d51b4d2bee3ead3b(origin, radius) {
  enemies_in_range = [];
  var_683b5ad3ab170b76 = getaiarrayinradius(origin, radius);

  foreach(agent in var_683b5ad3ab170b76) {
    if(isalive(agent)) {
      enemies_in_range[enemies_in_range.size] = agent;
      continue;
    }

    utility::callsharedfunc(#"skills", #"hash_1b1f0da753019fa9", #"cryo_cloud");
  }

  return enemies_in_range;
}

function private function_fa254d81097de275(attacker, var_ba95b01880d09e2c) {
  if(function_8a02b687b1e1ba75()) {
    return;
  }

  freeze(attacker);
  attacker play_sound(attacker.var_7faf972f2deb98f2, 1);

  if(var_ba95b01880d09e2c) {
    attacker.var_efe3d059afcd74bd = arraycombineunique(attacker.var_efe3d059afcd74bd, [self]);
  }
}

function private function_8a02b687b1e1ba75() {
  if(self.type == "human") {
    return self.var_7a6c678617d8831f;
  }

  return !effect_slow::function_64adf2cc9d3408ad() || status_effects::function_fa35fc2723e956eb("slow", "cryo_cloud_slow");
}

function private freeze(attacker) {
  var_7c5b8cd15c051e82 = attacker.var_e69b6b970ab946e2;
  var_1c33eb938ceb7dc9 = var_7c5b8cd15c051e82.var_1c33eb938ceb7dc9;
  var_6e8fd9afd952a448 = var_7c5b8cd15c051e82.var_6e8fd9afd952a448;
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

  thread function_9057e46af5e56cb2(attacker.var_fe49ed25bbfac188, var_7c5b8cd15c051e82);
}

function private function_9057e46af5e56cb2(var_620830e9dfd72d68, var_7c5b8cd15c051e82) {
  level endon(#"game_ended");

  if(!var_620830e9dfd72d68) {
    return;
  }

  if(self.type == "zombie") {
    damage = var_620830e9dfd72d68.zombie_damage;
  } else if(self.type == "human") {
    damage = var_620830e9dfd72d68.var_88e5812bbeba2168;
  }

  assert(damage, "<dev string:x6a>");

  if(!damage) {
    return;
  }

  frequency = var_620830e9dfd72d68.frequency;
  start_time = gettime();
  var_48ee71281f56f926 = start_time;
  duration = var_7c5b8cd15c051e82.var_6e8fd9afd952a448 * 1000;
  attacker = var_7c5b8cd15c051e82.attacker;
  weapon = attacker.var_e0d4dca628768ed;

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

function private function_14624944449f6a16() {
  self notify("ab40bc99d21989d5");
  self endon("ab40bc99d21989d5");
  level endon(#"game_ended");

  while(true) {
    if(!self.var_a25de66db9bae74f) {
      return;
    }

    if(getdvarint(@ "hash_73a036339255c6e4", 0) == 0) {
      wait 0.1;
      continue;
    }

    thread cryofreeze_ice_cloud(self, gettime());
    setDvar(@ "hash_73a036339255c6e4", 0);
  }
}

# /