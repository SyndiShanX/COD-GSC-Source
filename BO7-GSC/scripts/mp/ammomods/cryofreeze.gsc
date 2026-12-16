/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\ammomods\cryofreeze.gsc
**********************************************/

#using script_169d47bdecd29782;
#using scripts\common\ai\aitypes\shared\zombie\zombie_vehicle_attack.gsc;
#using scripts\mp\agents\agent_utils.gsc;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\status_effects\status_effects;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace cryofreeze;

function private autoexec __init__system__() {
  system::register("cryofreeze", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_2dca745acf501d9f();
}

function function_2dca745acf501d9f() {
  var_8c6a154c5cf4fb90 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["cryofreeze"];

  if(!isDefined(var_8c6a154c5cf4fb90)) {
    return;
  }

  level._effect["cryofreeze_impact"] = loadfxasset(var_8c6a154c5cf4fb90.var_69eb0504a891280a);

  if(!level.var_63141d9a04f77f16) {
    return;
  }

  level endon(#"game_ended");
  utility::flag_wait("ammo_mods_ready");
  utility::flag_init("cryofreeze_ready");
  procpercent = var_8c6a154c5cf4fb90.procpercent ?? 0.25;
  var_a3e31d9c9d0c8ca6 = var_8c6a154c5cf4fb90.var_9225566c1a61c6ca ?? 0.1;
  cooldownentity = var_8c6a154c5cf4fb90.cooldownentity ?? 0;
  cooldownattacker = var_8c6a154c5cf4fb90.cooldownattacker ?? 0;
  cooldownglobal = var_8c6a154c5cf4fb90.cooldownglobal ?? 1;
  var_92c00cb857963986 = var_8c6a154c5cf4fb90.occursondeath ?? 1;
  var_2d38a15555828531 = var_8c6a154c5cf4fb90.var_2d38a15555828531 ?? "";
  var_1c73b60ea00808df = var_8c6a154c5cf4fb90.var_1c73b60ea00808df ?? "";
  element = var_8c6a154c5cf4fb90.element ?? "cold";
  level.var_ed9894d5528f0838 = [];
  level.var_a97ed0e369675a2a = [];
  ammo_mod::function_6375ba921e1ad6ed("cryofreeze", var_8c6a154c5cf4fb90.id ?? 2, 0.25, 0.1, 0, 0, 1, 1, &function_2b4e21cd892a0ec4, "", "", &function_4d9b73d22509b99a, "cold");
  zombie_utils::function_dfae6a5bd222c586(&function_17fdfda41f9aa95a);
  agent_utils::function_168d65b5587f8d40(&function_17fdfda41f9aa95a);
  callback::add(#"on_ai_killed", &function_59d765cc2be00e3f);
  utility::flag_set("cryofreeze_ready");

  level thread function_cc698288ff8f8a6d();
}

function function_90bcd3433164913d(func) {
  level.var_ed9894d5528f0838[level.var_ed9894d5528f0838.size] = func;
}

function function_672eb05fe486d82b(func) {
  level.var_a97ed0e369675a2a[level.var_a97ed0e369675a2a.size] = func;
}

function function_2b4e21cd892a0ec4(var_496ddc075f150eb2) {
  death = var_496ddc075f150eb2.death;
  attacker = var_496ddc075f150eb2.attacker;
  mod = var_496ddc075f150eb2.mod;
  sweapon = var_496ddc075f150eb2.sweapon;
  vpoint = var_496ddc075f150eb2.vpoint;
  shitloc = var_496ddc075f150eb2.shitloc;
  modelindex = var_496ddc075f150eb2.modelindex;

  if(utility::ent_flag("cryofreeze_active") || utility::ent_flag("frost_blast_active")) {
    return;
  }

  if(level.var_ed9894d5528f0838.size > 0) {
    foreach(var_511d306b51d343a2 in level.var_ed9894d5528f0838) {
      [[var_511d306b51d343a2]](death, attacker, mod, sweapon, vpoint, shitloc, modelindex);
    }
  } else {
    thread function_2c6acf2c700ce10c(death, attacker, mod, sweapon, vpoint, shitloc, modelindex);
  }

  sparams = spawnStruct();
  sparams.death = death;
  sparams.attacker = attacker;
  sparams.mod = mod;
  sparams.sweapon = sweapon;
  sparams.vpoint = vpoint;
  sparams.shitloc = shitloc;
  sparams.modelindex = modelindex;
  callback::callback("on_cryofreeze_proc", sparams);
}

function function_2c6acf2c700ce10c(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_363e132bd47a1fc2, var_6f00244ca8efd0cc, var_ab6d30d8b89ae2a0) {
  level endon(#"game_ended");
  self endon(#"death");
  ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();
  var_5f7b7d57ebbd7e6 = ai_tier == 3;
  var_7f63dcfbb6ef1846 = isPlayer(attacker) && attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"cryofreeze_big_game");
  var_59fb39487166f319 = ai_tier == 1 || ai_tier == 2 || var_5f7b7d57ebbd7e6 && var_7f63dcfbb6ef1846;

  if(!var_59fb39487166f319) {
    return;
  }

  if(isagent(self)) {
    utility::ent_flag_init("cryofreeze_active");
    utility::ent_flag_set("cryofreeze_active");
    self.var_e957ff879042cc5f = attacker;
    callback::callback("on_enemy_cryofreeze", {
      #attacker: attacker
    });
  }

  waitframe();

  if(!isalive(self)) {
    return;
  }

  playFX(utility::getfx("cryofreeze_impact"), vpoint);
  thread function_9bffdecb8a0a3a1e();
  var_1ed5334dae68bf11 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["cryofreeze"].ammomodduration ?? 5;
  var_1c05f68547f28c32 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["cryofreeze"].var_b0fbadc22159932a ?? 0.5;
  var_1ed5334dae68bf11 = var_363e132bd47a1fc2 ?? var_1ed5334dae68bf11;
  var_1c05f68547f28c32 = var_6f00244ca8efd0cc ?? var_1c05f68547f28c32;

  if(attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"cryofreeze_full_frost")) {
    if(level.zombie_augments[#"cryofreeze_full_frost"].var_214081cd0d3cff45) {
      if(namespace_20f61628c2a5aebc::function_80e29e81af8dfa24()) {
        namespace_20f61628c2a5aebc::function_b6b04d95c27e889b(0);
        namespace_20f61628c2a5aebc::function_22391ae9d7a28a94(1);
      } else {
        val::set("cryofreeze", "ignoreall", 1);
      }

      var_1c05f68547f28c32 = 0.0001;
    }
  }

  if(utility::issharedfuncdefined(#"zombie", #"hash_5b5c73998683a47") && attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"cryofreeze_extension")) {
    if(isDefined(level.zombie_augments[#"cryofreeze_extension"].var_4f33ad360c40c03a)) {
      var_1ed5334dae68bf11 += var_1ed5334dae68bf11 * (level.zombie_augments[#"cryofreeze_extension"].var_4f33ad360c40c03a ?? 0.15);
    }
  }

  utility::ent_flag_init("cryofreeze_active");
  utility::ent_flag_set("cryofreeze_active");

  if(true) {
    self.var_e957ff879042cc5f = attacker;
    self.var_6315a92bfb008cb6 = sweapon;
    self.var_bb4d607514eb37ce = "_cfreeze";
    effect_slow::slow("cryofreeze", var_1c05f68547f28c32, var_1ed5334dae68bf11, attacker, &function_cb9164f240124e13, undefined, "cold");
    return;
  }

  utility::delaythreadendon(var_1ed5334dae68bf11, "death", &utility::ent_flag_clear, "cryofreeze_active");
  utility::delaythreadendon(var_1ed5334dae68bf11, "death", &utility::function_7c10ea82c1e305b8, "cryofreeze", "cryofreeze_shatter");
}

function function_78dcfeb8fef113fb(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_363e132bd47a1fc2, var_6f00244ca8efd0cc, var_ab6d30d8b89ae2a0, var_5bdd577455ff633e) {
  level endon(#"game_ended");
  self endon(#"death");
  ai_tier = var_5bdd577455ff633e.var_2a910b69b3bb40ff ? self[[var_5bdd577455ff633e.var_2a910b69b3bb40ff]]() : namespace_56c17948148b183f::function_feef09f91455fd5a();

  if(!(ai_tier == 1 || ai_tier == 2 || var_5bdd577455ff633e.var_15b287b00f8a004a && ai_tier == 3)) {
    return;
  }

  if(isagent(self)) {
    utility::ent_flag_init("cryofreeze_active");
    utility::ent_flag_set("cryofreeze_active");
    self.var_e957ff879042cc5f = attacker;
    self.var_6315a92bfb008cb6 = sweapon;
    callback::callback("on_enemy_cryofreeze", {
      #attacker: attacker
    });
  }

  waitframe();

  if(!isalive(self)) {
    return;
  }

  playFX(utility::getfx("cryofreeze_impact"), vpoint);
  thread function_9bffdecb8a0a3a1e();
  var_1ed5334dae68bf11 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["cryofreeze"].ammomodduration ?? 5;
  var_1c05f68547f28c32 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["cryofreeze"].var_b0fbadc22159932a ?? 0.5;
  var_1ed5334dae68bf11 = var_363e132bd47a1fc2 ?? var_1ed5334dae68bf11;
  var_1c05f68547f28c32 = var_6f00244ca8efd0cc ?? var_1c05f68547f28c32;
  utility::ent_flag_init("cryofreeze_active");
  utility::ent_flag_set("cryofreeze_active");

  if(true) {
    self.var_e957ff879042cc5f = attacker;
    self.var_bb4d607514eb37ce = "_cfreeze";
    effect_slow::slow("cryofreeze", var_1c05f68547f28c32, var_1ed5334dae68bf11, attacker, &function_cb9164f240124e13, undefined, "cold", var_5bdd577455ff633e.var_a918ba3f449dc3e8);
    return;
  }

  utility::delaythreadendon(var_1ed5334dae68bf11, "death", &utility::ent_flag_clear, "cryofreeze_active");
  utility::delaythreadendon(var_1ed5334dae68bf11, "death", &utility::function_7c10ea82c1e305b8, "cryofreeze", "cryofreeze_shatter");
}

function function_4d9b73d22509b99a() {
  if(level.ammo_mods["cryofreeze"].var_619b827d8f50a2bf[self.basearchetype]) {
    return false;
  }

  ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();
  var_59fb39487166f319 = ai_tier == 1 || ai_tier == 2 || ai_tier == 3;

  if(var_59fb39487166f319 && !effect_slow::function_64adf2cc9d3408ad()) {
    return false;
  }

  if(isDefined(self.var_57b29d5bfab580c2)) {
    var_372e08f6271bd644 = [[self.var_57b29d5bfab580c2]]();

    if(!var_372e08f6271bd644) {
      return false;
    }
  }

  foreach(var_511d306b51d343a2 in level.var_a97ed0e369675a2a) {
    if(![[var_511d306b51d343a2]]()) {
      return false;
    }
  }

  return true;
}

function function_3ab62d591579fc28() {
  return status_effects::function_fa35fc2723e956eb("slow", "cryofreeze");
}

function function_cb9164f240124e13(var_4c1b959655c9dc4e) {
  sparams = spawnStruct();
  sparams.attacker = self.var_e957ff879042cc5f;
  sparams.sweapon = self.var_6315a92bfb008cb6;
  sparams.var_8015106350a22efc = var_4c1b959655c9dc4e.var_c8e8a716bddec82a;
  sparams.var_b9b58463138b2998 = var_4c1b959655c9dc4e.var_cb3dac5950a83986;
  sparams.var_8df9c840a26c394 = var_4c1b959655c9dc4e.var_c4f96328fd4914a2;
  sparams.var_2a910b69b3bb40ff = var_4c1b959655c9dc4e.var_2a910b69b3bb40ff;
  callback::callback("on_cryofreeze_end", sparams);

  if(namespace_20f61628c2a5aebc::function_80e29e81af8dfa24()) {
    namespace_20f61628c2a5aebc::function_b6b04d95c27e889b(1);
    namespace_20f61628c2a5aebc::function_22391ae9d7a28a94(0);
  } else {
    val::reset("cryofreeze", "ignoreall");
  }

  utility::ent_flag_clear("cryofreeze_active");
  self.var_e957ff879042cc5f = undefined;
  self.var_6315a92bfb008cb6 = undefined;
  self.var_bb4d607514eb37ce = undefined;
  function_71e89e659a9c9031();
}

function function_9bffdecb8a0a3a1e() {
  level endon(#"game_ended");

  if(self isscriptable() && self getscriptablehaspart("cryofreeze")) {
    utility::function_7c10ea82c1e305b8("cryofreeze", "cryofreeze_off");
    waitframe();

    if(isalive(self)) {
      utility::function_7c10ea82c1e305b8("cryofreeze", "cryofreeze_on");
    }
  }
}

function function_71e89e659a9c9031() {
  if(self.var_8190876e151c62c9) {
    self.var_8190876e151c62c9 = 0;
    return;
  }

  utility::function_7c10ea82c1e305b8("cryofreeze", "cryofreeze_shatter");
}

function function_c239c417df47d199(str_label, str_tag) {
  level endon(#"game_ended");
  waitframe();
  fx = utility::getfx(str_label);

  if(isalive(self)) {
    stopFXOnTag(fx, self, str_tag);
  }

  waitframe();

  if(isalive(self)) {
    playFXOnTag(fx, self, str_tag);
  }
}

function function_17fdfda41f9aa95a(params) {
  if(utility::ent_flag("cryofreeze_active") && isPlayer(params.eattacker)) {
    damage = function_36317f7731e7fd4a(params.idamage, params.eattacker, params.smeansofdeath, params.shitloc, params.sweapon);

    if(utility::issharedfuncdefined(#"zombie", #"hash_6104e890a5cf3101") && utility::issharedfuncdefined(#"zombie", #"hash_5b5c73998683a47") && params.eattacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"cryofreeze_damage_boost")) {
      var_25e57424d791fc4e = utility::callsharedfunc(#"zombie", #"hash_6104e890a5cf3101", #"cryofreeze_damage_boost");
      damage += damage * (var_25e57424d791fc4e ?? 0.1);
    }

    if(damage >= self.health) {
      utility::ent_flag_set("frost_killed");
    }

    return damage;
  }

  return -1;
}

function function_59d765cc2be00e3f(params) {
  if(isagent(self) && isPlayer(params.eattacker) && utility::ent_flag("cryofreeze_active")) {
    if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
      params.eattacker utility::callsharedfunc(#"medal", #"track_rapid_kill", "cryofreeze");
    }
  }
}

function function_36317f7731e7fd4a(idamage, eattacker, smeansofdeath, shitloc, sweapon) {
  cryofreezedamagemultiplier = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["cryofreeze"].cryofreezedamagemultiplier ?? 1.25;
  idamage = cryofreezedamagemultiplier * idamage;
  return idamage;
}

function function_ed0611873d881f36() {
  foreach(player in level.players) {
    currentweapon = player getcurrentweapon();
    player ammo_mod::add_ammo_mod_to_weapon(currentweapon, "<dev string:x24>");
    player iprintlnbold("<dev string:x2f>");
  }
}

function function_cc698288ff8f8a6d() {
  devgui::function_9082edeb5db93280("<dev string:x48>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x59>", "<dev string:x6a>", &function_ed0611873d881f36, 0);
  devgui::function_77df7fe7dd273e10();
}

# /