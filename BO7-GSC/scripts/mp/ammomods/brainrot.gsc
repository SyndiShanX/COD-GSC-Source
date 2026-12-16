/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\ammomods\brainrot.gsc
********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_169d47bdecd29782;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_vox.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\status_effects\effect_charm;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace brainrot;

function private autoexec __init__system__() {
  system::register("brainrot", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_110ef6aab454db38();
}

function function_110ef6aab454db38() {
  if(!level.var_63141d9a04f77f16) {
    return;
  }

  level endon(#"game_ended");
  var_93cc854bec2ecb1f = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["brainrot"];

  if(!isDefined(var_93cc854bec2ecb1f)) {
    return;
  }

  utility::flag_wait("ammo_mods_ready");
  utility::flag_init("brainrot_ready");
  procpercent = getdvarfloat(@ "hash_e5d9831d19a49874", var_93cc854bec2ecb1f.procpercent ?? 0.15);
  var_a3e31d9c9d0c8ca6 = getdvarfloat(@ "hash_7a0b932dc704d890", var_93cc854bec2ecb1f.var_9225566c1a61c6ca ?? 0.03);
  cooldownentity = getdvarfloat(@ "hash_48bb866e33cc0a98", var_93cc854bec2ecb1f.cooldownentity ?? 0);
  cooldownattacker = getdvarfloat(@ "hash_b274fefae7b30b9c", var_93cc854bec2ecb1f.cooldownattacker ?? 40);
  cooldownglobal = getdvarfloat(@ "hash_73abd79b8e6537b4", var_93cc854bec2ecb1f.cooldownglobal ?? 5);
  var_92c00cb857963986 = getdvarint(@ "hash_98bef196ad6233f7", var_93cc854bec2ecb1f.occursondeath ?? 1);
  var_2d38a15555828531 = var_93cc854bec2ecb1f.var_2d38a15555828531 ?? "";
  var_1c73b60ea00808df = var_93cc854bec2ecb1f.var_1c73b60ea00808df ?? "";
  element = var_93cc854bec2ecb1f.element ?? "toxic";

  if(isDefined(var_93cc854bec2ecb1f.var_249a3c10e04d102e)) {
    level._effect["vfx_t10_gameplay_zm_ai_zai_explo_aoe_brain_rot"] = loadfxasset(var_93cc854bec2ecb1f.var_5b37412bbe77f21e);
  }

  if(isDefined(var_93cc854bec2ecb1f.var_569668107b9673ef)) {
    level._effect["brainrot_elite_explosion"] = loadfxasset(var_93cc854bec2ecb1f.var_569668107b9673ef);
  }

  if(isDefined(var_93cc854bec2ecb1f.var_249a3c10e04d102e)) {
    level._effect["brainrot_bloat_explosion"] = loadfxasset(var_93cc854bec2ecb1f.var_249a3c10e04d102e);
  }

  if(isDefined(var_93cc854bec2ecb1f.var_3a9f1a8e7ba365ed)) {
    level._effect["brainrot_bloat_explosion_special"] = loadfxasset(var_93cc854bec2ecb1f.var_3a9f1a8e7ba365ed);
  }

  if(isDefined(var_93cc854bec2ecb1f.var_1570f962fb95286d)) {
    level._effect["brainrot_bloat_explosion_elite"] = loadfxasset(var_93cc854bec2ecb1f.var_1570f962fb95286d);
  }

  level.var_7c526b990a6af27b = 0;

  if(!isDefined(level.var_16a47224d339782d)) {
    level.var_16a47224d339782d = [];
  }

  if(!isDefined(level.var_4e35a25e6239e87b)) {
    level.var_4e35a25e6239e87b = [];
  }

  level callback::add(#"on_ai_killed", &function_f13dfd3d3c688eb0);
  ammo_mod::function_6375ba921e1ad6ed("brainrot", var_93cc854bec2ecb1f.id ?? 1, procpercent, var_a3e31d9c9d0c8ca6, cooldownentity, cooldownattacker, cooldownglobal, var_92c00cb857963986, &function_9528776cfa1c472f, var_2d38a15555828531, var_1c73b60ea00808df, &function_49ffc995621dbc95, element);
  utility::flag_set("brainrot_ready");
  utility::registersharedfunc(#"brainrot", #"hash_a8325ae4a081c092", &function_49ffc995621dbc95);

  level thread function_9a38547797dbdcd0();
}

function function_a29d4f157bc3ad36(func) {
  if(!isDefined(level.var_16a47224d339782d)) {
    level.var_16a47224d339782d = [];
  }

  level.var_16a47224d339782d[level.var_16a47224d339782d.size] = func;
}

function function_4d49fdd39129ad88(func) {
  if(!isDefined(level.var_4e35a25e6239e87b)) {
    level.var_4e35a25e6239e87b = [];
  }

  level.var_4e35a25e6239e87b[level.var_4e35a25e6239e87b.size] = func;
}

function function_8c9337fec8ea11f(func) {
  foreach(var_6d9e6996838e4cc0 in level.var_4e35a25e6239e87b) {
    if(func == var_6d9e6996838e4cc0) {
      level.var_4e35a25e6239e87b = arrayremove(level.var_4e35a25e6239e87b, func);
      return;
    }
  }
}

function function_45642f61c104f71a() {
  var_5f7ae2b5f87aaea6 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["brainrot"].ammomodduration ?? 15;
  return var_5f7ae2b5f87aaea6;
}

function function_d62a23cb12f2e1c7() {
  var_98bf31502b3ca422 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["brainrot"].var_98bf31502b3ca422 ?? 6;
  return var_98bf31502b3ca422;
}

function function_529ec219117c3ac2() {
  var_801b8ba167677ba4 = level.gametypebundle.var_a2b029d0cb1a61cc ?? 15;
  return var_801b8ba167677ba4;
}

function function_9528776cfa1c472f(var_496ddc075f150eb2) {
  death = var_496ddc075f150eb2.death;
  attacker = var_496ddc075f150eb2.attacker;
  mod = var_496ddc075f150eb2.mod;
  sweapon = var_496ddc075f150eb2.sweapon;
  vpoint = var_496ddc075f150eb2.vpoint;
  shitloc = var_496ddc075f150eb2.shitloc;
  modelindex = var_496ddc075f150eb2.modelindex;

  if(level.var_16a47224d339782d.size > 0) {
    foreach(var_511d306b51d343a2 in level.var_16a47224d339782d) {
      [[var_511d306b51d343a2]](death, attacker, mod, sweapon, vpoint, shitloc, modelindex);
    }

    return;
  }

  function_2fa96fd205e9d8f7(attacker, sweapon);
}

function function_2fa96fd205e9d8f7(attacker, sweapon) {
  var_801b8ba167677ba4 = level.gametypebundle.var_a2b029d0cb1a61cc ?? 15;

  if(level.var_7c526b990a6af27b >= var_801b8ba167677ba4 && var_801b8ba167677ba4 != -1) {
    return;
  }

  if(!isPlayer(attacker) || !isalive(self)) {
    return;
  }

  ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();
  var_5f7b7d57ebbd7e6 = ai_tier == 3;
  var_7f63dcfbb6ef1846 = attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"brainrot_big_game");
  var_5f7ae2b5f87aaea6 = function_45642f61c104f71a();

  if(ai_tier == 2 || var_5f7b7d57ebbd7e6) {
    success = effect_charm::charm(var_5f7ae2b5f87aaea6, attacker, &function_f0be3019567210d, "toxic", 0);
  } else if(ai_tier == 1) {
    success = effect_charm::charm(var_5f7ae2b5f87aaea6, attacker, &function_8259e310173767bd, "toxic");
  }

  if(success) {
    function_a8dd3ca93248e895(attacker, sweapon);
  }
}

function function_a8dd3ca93248e895(attacker, sweapon, var_b2d91ee4aa9cf552 = 0) {
  assert(isai(self));
  self._blackboard.var_ea5eb773cb969ee1 = 1;
  self._blackboard.var_1b77d9c7d397d112 = attacker;
  self._blackboard.var_3144a4e051a50472 = 500;
  attacker.var_71a7e715ab17e632 = self;
  self.ignore_enemy_count = 1;
  level.var_7c526b990a6af27b++;
  self function_fa32376aaa88a7a2(attacker.origin, 2000);
  val::set("brainrot", "ignoreme", 1);
  self disableaimassist();
  params = spawnStruct();
  params.attacker = attacker;
  self.var_bd22ba6c600a23a3 = attacker;
  ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();
  utility::function_7c10ea82c1e305b8("icon", "active_brainrot");

  if(sweapon) {
    self.var_6d31abe6b171ada8 = sweapon;
  } else if(isPlayer(attacker)) {
    self.var_6d31abe6b171ada8 = attacker getcurrentweapon();
  }

  enemiesarray = [self];
  level notify(#"hash_323ddea58a826636", attacker.team, enemiesarray, 1);
  self setsafeguardent(attacker);
  self setsafeguardrange(100);
  var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", zombie_utils::function_4bf8f8029470b1a());
  var_e4b17a51430e8fa5 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["brainrot"].var_79ee00753258f705 ?? 0.5;
  var_afe71cbf6df8b2c9 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["brainrot"].var_4f81d183aac26f25 ?? 2;
  var_172e08a154e4fddd = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["brainrot"].var_803c1fd06889eca5 ?? 2;
  var_29f2cb5ee0852502 = 0;

  if(!var_b2d91ee4aa9cf552 && isPlayer(attacker) && attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"brainrot_more_damage")) {
    var_db8854d93beb49c7 = 1;
    var_29f2cb5ee0852502 = level.zombie_augments[#"brainrot_more_damage"].var_2ccdfad329f73c24 ?? 0.5;
    var_29f2cb5ee0852502 *= var_1a1c333cb875e7e1;
  }

  if(ai_tier == 1) {
    self.var_cab75db7e9e5b64c = var_1a1c333cb875e7e1 * var_e4b17a51430e8fa5;

    if(var_29f2cb5ee0852502 != 0) {
      self.var_cab75db7e9e5b64c += var_29f2cb5ee0852502;
    }
  } else if(ai_tier == 2) {
    self.var_cab75db7e9e5b64c = var_1a1c333cb875e7e1 * var_afe71cbf6df8b2c9;

    if(var_29f2cb5ee0852502 != 0) {
      self.var_cab75db7e9e5b64c += var_29f2cb5ee0852502;
    }
  } else if(ai_tier == 3) {
    self.var_cab75db7e9e5b64c = var_1a1c333cb875e7e1 * var_172e08a154e4fddd;

    if(var_29f2cb5ee0852502 != 0) {
      self.var_cab75db7e9e5b64c += var_29f2cb5ee0852502;
    }
  }

  if(isPlayer(attacker)) {
    attacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"brain_rotted");
  }

  if(!isDefined(attacker.var_a7deecafeff95c7)) {
    attacker.var_a7deecafeff95c7 = 0;
  }

  attacker.var_a7deecafeff95c7 = int(attacker.var_a7deecafeff95c7 + 1);
  self.var_7406c56074db89d1 = 0;
  callback::callback("on_turned", params);

  if(self.type != "zombie") {
    utility::function_32b24db3127bff40("brainrot", "brainrot_on");
  }
}

function function_ffef2a9f046cf585() {
  waitframe();

  if(isalive(self)) {
    self.health = self.maxhealth;
  }
}

function function_49ffc995621dbc95() {
  if(level.ammo_mods["brainrot"].var_619b827d8f50a2bf[self.basearchetype]) {
    return false;
  }

  if(self.var_33d9fb83f023e633) {
    return false;
  }

  if(isDefined(self.var_8ec107c571aa0b8d)) {
    var_9025d0b7c1f4fc6f = [[self.var_8ec107c571aa0b8d]]();

    if(!var_9025d0b7c1f4fc6f) {
      return false;
    }
  }

  foreach(var_511d306b51d343a2 in level.var_4e35a25e6239e87b) {
    if(![[var_511d306b51d343a2]]()) {
      return false;
    }
  }

  if(!val::get("allow_brot")) {
    return false;
  }

  var_5d2be2573d1e49a3 = function_529ec219117c3ac2();

  if(level.var_7c526b990a6af27b >= var_5d2be2573d1e49a3 && var_5d2be2573d1e49a3 != -1) {
    return false;
  }

  return true;
}

function function_f0be3019567210d() {
  callback::callback("on_brainrot_end");
  self endon(#"death");
  utility::function_7c10ea82c1e305b8("icon", "active");
  utility::function_32b24db3127bff40("brainrot", "brainrot_off");

  if(isDefined(self._blackboard)) {
    self._blackboard.var_ea5eb773cb969ee1 = 0;
    self._blackboard.var_1b77d9c7d397d112 = undefined;
  }

  if(isPlayer(self.var_bd22ba6c600a23a3)) {
    self.var_bd22ba6c600a23a3.var_cca0c8973424675a["brainrot"] = gettime() / 1000;
    self.var_bd22ba6c600a23a3.var_71a7e715ab17e632 = undefined;
    var_46eee909340e6bd0 = self.var_bd22ba6c600a23a3;
    oldweapon = self.var_6d31abe6b171ada8;
  }

  self.var_bd22ba6c600a23a3 = undefined;
  self.var_6d31abe6b171ada8 = undefined;
  self.ignore_enemy_count = 0;
  ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();

  if(ai_tier == 3) {
    if(isDefined(level._effect["brainrot_elite_explosion"])) {
      playFX(utility::getfx("brainrot_elite_explosion"), self.origin);
    }
  } else if(isDefined(level._effect["vfx_t10_gameplay_zm_ai_zai_explo_aoe_brain_rot"])) {
    playFX(utility::getfx("vfx_t10_gameplay_zm_ai_zai_explo_aoe_brain_rot"), self.origin);
  }

  self.ignore_enemy_count = 0;
  level.var_7c526b990a6af27b--;
  self.ignoreme = 0;
  self enableaimassist();
  var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", zombie_utils::function_4bf8f8029470b1a());

  if(self.var_b25073734ba2cd70 == "elite" && isPlayer(var_46eee909340e6bd0) && var_46eee909340e6bd0 utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"brainrot_big_game")) {
    var_1a1c333cb875e7e1 *= 4;
  } else if(ai_tier == 2 && isDefined(level._effect["brainrot_bloat_explosion_special"])) {
    playFX(utility::getfx("brainrot_bloat_explosion_special"), self.origin);
  } else if(ai_tier == 3 && isDefined(level._effect["brainrot_bloat_explosion_elite"])) {
    playFX(utility::getfx("brainrot_bloat_explosion_elite"), self.origin);
  } else if(isDefined(level._effect["brainrot_bloat_explosion"])) {
    playFX(utility::getfx("brainrot_bloat_explosion"), self.origin);
  } else {
    var_1a1c333cb875e7e1 *= 4;
  }

  if(self.health - var_1a1c333cb875e7e1 <= 0) {
    self.var_bd22ba6c600a23a3 = var_46eee909340e6bd0;
    self.var_6d31abe6b171ada8 = oldweapon;
  } else {
    zombie_vox::function_5ac4bed4a907abf5("pain");
  }

  if(self.health - var_1a1c333cb875e7e1 < 1) {
    self.var_e797f68de73ece4e = "_brot";
  }

  self dodamage(var_1a1c333cb875e7e1, self.origin, self.var_bd22ba6c600a23a3, self.var_bd22ba6c600a23a3, "MOD_ELEMENTAL_TOXIC");

  if(isalive(self)) {
    enemiesarray = [self];
    level notify(#"hash_323ddea58a826636", undefined, enemiesarray);
    stuntime = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["brainrot"].var_766c909cf279415 ?? 2;

    if(self.type == "zombie") {
      zombie_stun::stun_ai(stuntime);
      return;
    }

    if(self.type == "human") {
      if(isPlayer(var_46eee909340e6bd0)) {
        self notify(#"flashbang", self.origin, 1, undefined, var_46eee909340e6bd0, var_46eee909340e6bd0.team, stuntime);
        return;
      }

      self notify(#"flashbang", self.origin, 1, undefined, undefined, undefined, stuntime);
    }
  }
}

function function_8259e310173767bd() {
  if(isPlayer(self.var_bd22ba6c600a23a3)) {
    self.var_bd22ba6c600a23a3.var_71a7e715ab17e632 = undefined;
    self.var_bd22ba6c600a23a3.var_cca0c8973424675a["brainrot"] = gettime() / 1000;
  }

  if(!isalive(self)) {
    return;
  }

  callback::callback("on_brainrot_end");

  if(self.var_923fd785fff9159b) {
    return;
  }

  if(self.type != "zombie") {
    utility::function_32b24db3127bff40("brainrot", "brainrot_off");
  }

  if(isDefined(level._effect["vfx_t10_gameplay_zm_ai_zai_explo_aoe_brain_rot"])) {
    playFX(utility::getfx("vfx_t10_gameplay_zm_ai_zai_explo_aoe_brain_rot"), self.origin);
  }

  var_efb2a1ee83e59eef = !self.magic_bullet_shield && !self.damageshield && (self.type == "zombie" || self.type == "human") && isalive(self) && self.health > 0 && !self.var_e0e4db18d0d40024;

  if(var_efb2a1ee83e59eef) {
    self.forceannihilate = 1;
    self.var_e797f68de73ece4e = "_brot";

    if(isPlayer(self.var_bd22ba6c600a23a3) && isalive(self.var_bd22ba6c600a23a3)) {
      if(isweapon(self.var_6d31abe6b171ada8)) {
        self kill(self.origin, self.var_bd22ba6c600a23a3, undefined, undefined, self.var_6d31abe6b171ada8);
      } else {
        self kill(self.origin, self.var_bd22ba6c600a23a3);
      }

      return;
    }

    self kill(self.origin);
  }
}

function function_f13dfd3d3c688eb0(sparams) {
  if(isDefined(self.var_1d4e843913d68110)) {
    zombie_attractor_manager::remove_attractor(self.var_1d4e843913d68110);
  }

  if(isDefined(sparams.eattacker) && isDefined(sparams.eattacker.var_bd22ba6c600a23a3)) {
    if(!isDefined(sparams.eattacker.var_7406c56074db89d1)) {
      sparams.eattacker.var_7406c56074db89d1 = 0;
    }

    sparams.eattacker.var_7406c56074db89d1++;

    if(sparams.eattacker.var_7406c56074db89d1 === 5 && isPlayer(sparams.eattacker.var_bd22ba6c600a23a3)) {
      sparams.eattacker.var_bd22ba6c600a23a3 namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_cystemic");

      if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
        sparams.eattacker.var_bd22ba6c600a23a3 utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_cystemic");
      }
    }
  }

  if(isPlayer(self.var_bd22ba6c600a23a3)) {
    level.var_7c526b990a6af27b--;
    level.var_7c526b990a6af27b = int(clamp(level.var_7c526b990a6af27b, 0, 15));

    if(!isDefined(self.var_bd22ba6c600a23a3.var_a7deecafeff95c7)) {
      self.var_bd22ba6c600a23a3.var_a7deecafeff95c7 = 0;
    }

    self.var_bd22ba6c600a23a3.var_a7deecafeff95c7 = max(self.var_bd22ba6c600a23a3.var_a7deecafeff95c7 - 1, 0);
  }
}

function function_624181cff324eaa5() {
  foreach(player in level.players) {
    currentweapon = player getcurrentweapon();
    player ammo_mod::add_ammo_mod_to_weapon(currentweapon, "<dev string:x24>");
    player iprintlnbold("<dev string:x2d>");
  }
}

function function_9a38547797dbdcd0() {
  devgui::function_9082edeb5db93280("<dev string:x44>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x55>", "<dev string:x64>", &function_624181cff324eaa5, 0);
  devgui::function_77df7fe7dd273e10();
}

# /