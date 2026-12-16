/***********************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_loom_minion\zombie_loom_minion_web.gsc
***********************************************************************************/

#using scripts\common\callbacks;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_be61b1d1bea6369e;

function function_e5c4221a1bd3de40() {
  if(!val::is_registered("webbed")) {
    val::register("webbed", 0, 1, "$self");
  }

  if(!val::is_registered("recently_webbed")) {
    val::register("recently_webbed", 0, 1, "$self");
  }

  level function_487b0789fb3aac34();
  self.var_7f8ab9bb9f4957fc = &function_b5f6b47915a06582;
}

function function_5bb4500fdc442e03(taskid, params) {
  return self.enemy && !function_f864d31caba69143(self.enemy);
}

function function_54a243df0782aab4(ent, var_13705529e983b8e7) {
  if(!ent val::get("webbed")) {
    if(var_13705529e983b8e7 && ent.var_963a530349ac7cff && gettime() - ent.var_963a530349ac7cff < var_13705529e983b8e7) {
      return true;
    }

    return false;
  }

  return true;
}

function function_f864d31caba69143(ent) {
  return ent val::get("recently_webbed");
}

function function_b8cfe9fcaedbda68(attacker, var_8a559bd1e93b800b, var_6e8fd9afd952a448, var_d27c3c32728c6db9) {
  if(!isalive(self)) {
    return;
  }

  if(isPlayer(self) && function_a76b284e8414acbb()) {
    return;
  }

  val::set("loom_minion_webbed_projectile", "recently_webbed", 1);
  val::set("loom_minion_webbed_projectile", "webbed", 1);
  utility::function_32b24db3127bff40("web_fx", "web_on");
  effect_slow::slow("loom_minion_webbed_projectile", var_8a559bd1e93b800b, var_6e8fd9afd952a448, attacker, &function_c56003a2409a610d, undefined, undefined, var_d27c3c32728c6db9);
  var_5a8fefe18257c36c = attacker.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_3f7cbf6f5e4833c6 ?? 1;
  max_time_s = attacker.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_6e2778e796115d44 ?? 2;
  self.var_e66475cc61690441 = randomfloatrange(var_5a8fefe18257c36c * 1000, max_time_s * 1000);

  if(isPlayer(self)) {
    var_62e858c45bbf3f11 = utility::getfx("loom_minion_ranged_attack_screen_fx");

    if(var_62e858c45bbf3f11) {
      playfxontagforclients(var_62e858c45bbf3f11, self, "j_head", self);
    }
  }
}

function private function_c56003a2409a610d(cooldown) {
  val::reset("loom_minion_webbed_projectile", "webbed");
  self.var_963a530349ac7cff = gettime();

  if(!val::get("webbed")) {
    utility::function_32b24db3127bff40("web_fx", "web_off");
  }

  thread function_e74e617e53f23f7c(cooldown);
}

function private function_e74e617e53f23f7c(cooldown) {
  self notify(#"hash_1bf4a90992a37dc4");
  self endon(#"hash_1bf4a90992a37dc4");

  if(cooldown) {
    wait cooldown;
  }

  if(self) {
    val::reset("loom_minion_webbed_projectile", "recently_webbed");
  }
}

function private function_b5f6b47915a06582(damage, eattacker, weapon, mod, vpoint) {
  if(isDefined(eattacker) && issubstr(eattacker.subclass, "zombie_loom_minion") && function_54a243df0782aab4(self)) {
    damage = int(damage * eattacker.var_440882cde5a176f6);
  }

  return damage;
}

function private function_487b0789fb3aac34() {
  callback::add(#"player_damaged", &function_74aba2c9e0c82d18);
  callback::add(#"on_used_super", &function_f6857bf535618581);
  callback::add("usurped_power_deploying", &function_cf765afc7357fd63);
  callback::add("on_healingaura_healed", &function_cf765afc7357fd63);
  callback::add(#"hash_91e20fc675ced952", &function_cf765afc7357fd63);
  callback::add("lightray_healing", &function_cf765afc7357fd63);
}

function function_a76b284e8414acbb() {
  var_a486f1d1629803ac = isPlayer(self) && self.var_6df713f21e9075d1.var_73e37bf886655ce7.ref == "zmloot_scarab_loom_ride_ee_mask";
  return var_a486f1d1629803ac || utility::ent_flag("wiley_fox_active") || utility::ent_flag("is_usurped_power_grabbed") || function_f864d31caba69143(self);
}

function private function_74aba2c9e0c82d18(params) {
  if(params.smeansofdeath == "MOD_BURNED" || params.smeansofdeath == "MOD_FIRE") {
    function_cf765afc7357fd63();
  }
}

function private function_f6857bf535618581(params) {
  if(isPlayer(params.player)) {
    super_ref = params.superinfo.staticdata.ref;

    if(super_ref == "super_healing_aura" || super_ref == "super_wiley_fox") {
      params.player function_cf765afc7357fd63();
    }
  }
}

function private function_cf765afc7357fd63(params) {
  if(function_54a243df0782aab4(self) && effect_slow::function_6fab6266b5f636c3("loom_minion_webbed_projectile")) {
    effect_slow::function_80a4bd13b5ba303a("loom_minion_webbed_projectile");
  }
}