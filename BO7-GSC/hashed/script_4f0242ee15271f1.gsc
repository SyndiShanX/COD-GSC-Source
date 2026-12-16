/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4f0242ee15271f1.gsc
*********************************************/

#using scripts\mp\agents\agent_utils.gsc;
#using script_459d37d348a75c7f;
#using script_5bb3a0801b10adf3;
#using script_7edf952f8921aa6b;
#using scripts\common\callbacks;
#using scripts\common\metabone;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace namespace_2a808933efccff24;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"armor_breaker", &init);
}

function init() {
  utility::registersharedfunc(#"armor_breaker", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"armor_breaker", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  level callback::add("on_armor_break", &on_armor_break);
  function_dae30526b3926999();
}

function private function_dae30526b3926999() {
  var_7c34069d474e21b9 = level.var_5ff959d4abc65644[#"armor_breaker"];

  foreach(rarity, var_337abaf6a67108d0 in var_7c34069d474e21b9) {
    if(!var_337abaf6a67108d0.var_1aae6125e8bd4129) {
      continue;
    }

    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_1aae6125e8bd4129);
    var_994e57629d8f02df = "armor_breaker_stun_vfx_" + rarity;
    level._effect[var_994e57629d8f02df] = var_79c19d93af41a9e7;
  }
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"armor_breaker"][rarity];
  var_5b4ceeeef9619979 = var_337abaf6a67108d0.var_3ecdc41878617294;

  if(var_5b4ceeeef9619979) {
    var_e66798b9a28caf6c = "armor_breaker_stun_vfx_" + rarity;
    self.var_7307e0cf81efde05 = {
      #var_3857a1693f5cecc8: var_337abaf6a67108d0.var_194be0d400a7cc86 ?? 0, #player_damage: var_337abaf6a67108d0.var_b13b136151e17097 ?? 0, #sfx: var_337abaf6a67108d0.var_d2569225b3c7f4ae, #vfx: var_e66798b9a28caf6c, #cooldown: var_337abaf6a67108d0.var_d3b990401a4aed3a ?? 0, #damage: var_337abaf6a67108d0.var_22de6a3a10ddfefe ?? 0, #duration: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_ea129092db5342eb, "armorBreakerStunDuration is not defined in skill_armor_breaker bundle"), #radius: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_179cc381e3ff868d, "armorBreakerStunRadius is not defined in skill_armor_breaker bundle")
    };
  }

  var_6d816db7519c9c45 = var_337abaf6a67108d0.var_eca1ef459a38361e;

  if(var_6d816db7519c9c45) {
    self.var_8c9b1bf4dd8f9c34 = var_6d816db7519c9c45;
    agent_utils::function_bc89b9076dd93902(&function_1f9cbada45928365);
    zombie_utils::function_dfae6a5bd222c586(&function_545f021b6232cd07);
  }

  var_dae64a907f9abac = var_337abaf6a67108d0.var_9be9b4cc63f27b63;

  if(var_dae64a907f9abac) {
    self.var_dae64a907f9abac[#"armor_breaker"] = 1;
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  if(self.var_8c9b1bf4dd8f9c34) {
    agent_utils::function_def5273cfe3c9109(&function_1f9cbada45928365);
    zombie_utils::function_10c0c35c21e3ed9d(&function_545f021b6232cd07);
  }

  self.var_7307e0cf81efde05 = undefined;
  self.var_8c9b1bf4dd8f9c34 = undefined;
  self.var_dae64a907f9abac[#"armor_breaker"] = undefined;
}

function private on_armor_break(params) {
  attacker = function_9ddabb09d291363f(params);

  if(!attacker) {
    return;
  }

  attacker.var_7307e0cf81efde05.var_983563b21db4bbaf = gettime() + attacker.var_7307e0cf81efde05.cooldown * 1000;
  radius = attacker.var_7307e0cf81efde05.radius;
  var_98dd5ad3f16e4c16 = getplayersandaiarrayinradius(self.origin, radius);
  function_17ae330a7014969a(attacker);
  function_e926fc4ed57b9d42(attacker, var_98dd5ad3f16e4c16);
  function_7dbec1908d95f4ed(attacker, var_98dd5ad3f16e4c16);
}

function private function_9ddabb09d291363f(params) {
  original_attacker = params.attacker;
  attacker = original_attacker.owner ?? original_attacker;

  if(!attacker.var_7307e0cf81efde05) {
    return;
  }

  if(params.smeansofdeath == "MOD_MELEE") {
    return;
  }

  if(original_attacker.isequipment || weapon::isweaponequipment(params.objweapon)) {
    return;
  }

  curr_time = gettime();

  if(curr_time < attacker.var_7307e0cf81efde05.var_983563b21db4bbaf) {
    return;
  }

  return attacker;
}

function private function_17ae330a7014969a(attacker) {
  vfx = attacker.var_7307e0cf81efde05.vfx;
  sfx = attacker.var_7307e0cf81efde05.sfx;

  if(vfx) {
    effect_id = utility::getfx(vfx);

    if(effect_id) {
      playFXOnTag(effect_id, self, "tag_origin");
    }
  }

  if(sfx) {
    self playSound(sfx);
  }
}

function private function_e926fc4ed57b9d42(attacker, var_98dd5ad3f16e4c16) {
  var_e3aa705aa59671ab = {
    #var_794fc2a038c4bc78: self.origin, #var_c27a2418f1d8f32d: 1, #aistunduration: attacker.var_7307e0cf81efde05.duration, #playersstunduration: attacker.var_7307e0cf81efde05.var_3857a1693f5cecc8, #var_e5ce0701eab1c69c: attacker.var_7307e0cf81efde05.radius, #source: #"armor_breaker"};
  attacker thread namespace_1737a6b20b5b89c4::function_336faa60d5212254(var_e3aa705aa59671ab, var_98dd5ad3f16e4c16);
}

function private function_7dbec1908d95f4ed(attacker, var_98dd5ad3f16e4c16) {
  damage = attacker.var_7307e0cf81efde05.damage;
  var_a78eabe217762d01 = attacker.var_7307e0cf81efde05.player_damage;

  foreach(enemy in var_98dd5ad3f16e4c16) {
    if(!isalive(enemy) || attacker.team == enemy.team) {
      continue;
    }

    var_47d03287c38f1221 = damage;

    if(isPlayer(enemy)) {
      var_47d03287c38f1221 = var_a78eabe217762d01;
    }

    enemy dodamage(var_47d03287c38f1221, self.origin, attacker, attacker, "MOD_IMPACT", undefined, "none", undefined);
  }
}

function private function_1f9cbada45928365(params) {
  attacker = params.eattacker ?? params.attacker;

  if(!attacker.var_8c9b1bf4dd8f9c34) {
    return params.idamage;
  }

  if(self.armorhealth <= 0) {
    return params.idamage;
  }

  var_5454f57201136c19 = params.idamage;
  return var_5454f57201136c19 * attacker.var_8c9b1bf4dd8f9c34;
}

function private function_545f021b6232cd07(params) {
  attacker = params.eattacker;

  if(!attacker.var_8c9b1bf4dd8f9c34) {
    return params.idamage;
  }

  var_792d7c603f887540 = metabone::function_906751e54d1bf5b3(params.metabonename);

  if(!var_792d7c603f887540 || var_792d7c603f887540 <= 0) {
    return params.idamage;
  }

  var_5454f57201136c19 = params.idamage;
  return var_5454f57201136c19 * attacker.var_8c9b1bf4dd8f9c34;
}