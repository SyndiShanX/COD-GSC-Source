/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\augments\brainrot_augments.gsc
*****************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_169d47bdecd29782;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_bloat.gsc;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\ammomods\brainrot.gsc;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\status_effects\effect_charm;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_6ee0225e858eb258;

function private autoexec __init__system__() {
  system::register(#"hash_2ba3ea71fc28f439", undefined, &function_4983505a87865771, undefined);
}

function function_4983505a87865771() {
  if(!level.var_1dff0459b58198e9) {
    return;
  }

  level.brainrot_explosive_throttle = throttle::throttle_initialize("brainrot_explosive_throttle", 2, level.framedurationseconds);
  utility::registersharedfunc(#"zombie", #"brainrot_zombie", &function_db66ee1da3481a55);
  callback::add("on_brainrot_end", &on_brainrot_end);
  level thread function_24ef459c2f18f02b();
}

function function_24ef459c2f18f02b() {
  level endon(#"game_ended");
  utility::flag_wait("brainrot_ready");
  brainrot::function_a29d4f157bc3ad36(&function_db66ee1da3481a55);
}

function function_db66ee1da3481a55(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_bfdc95276da687fd, var_ddd47269e5d6cd98, var_b2d91ee4aa9cf552 = 0, force = 0) {
  var_801b8ba167677ba4 = level.gametypebundle.var_a2b029d0cb1a61cc ?? 15;

  if(level.var_7c526b990a6af27b >= var_801b8ba167677ba4 && var_801b8ba167677ba4 != -1) {
    return false;
  }

  if(self.var_eb92c31552620100) {
    return false;
  }

  if(!isPlayer(attacker)) {
    return false;
  }

  ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();
  var_5f7b7d57ebbd7e6 = ai_tier == 3;
  var_7f63dcfbb6ef1846 = attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"brainrot_big_game");

  if(!force && (!ai_tier || var_5f7b7d57ebbd7e6 && !var_7f63dcfbb6ef1846)) {
    return false;
  }

  var_5f7ae2b5f87aaea6 = brainrot::function_45642f61c104f71a();

  if(var_bfdc95276da687fd && !var_b2d91ee4aa9cf552) {
    var_5f7ae2b5f87aaea6 /= 2;

    if(attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"brainrot_extension")) {
      if(isDefined(level.zombie_augments[#"brainrot_extension"].var_86eaddfda83e0cb1)) {
        var_5f7ae2b5f87aaea6 += var_5f7ae2b5f87aaea6 * level.zombie_augments[#"brainrot_extension"].var_86eaddfda83e0cb1;
      }
    }
  }

  if(attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"brainrot_extension") && !var_b2d91ee4aa9cf552) {
    if(isDefined(level.zombie_augments[#"brainrot_extension"].var_86eaddfda83e0cb1)) {
      var_5f7ae2b5f87aaea6 += var_5f7ae2b5f87aaea6 * level.zombie_augments[#"brainrot_extension"].var_86eaddfda83e0cb1;
    }
  }

  if(var_5f7b7d57ebbd7e6) {
    var_5f7ae2b5f87aaea6 = 25;
  }

  if(var_ddd47269e5d6cd98 && var_ddd47269e5d6cd98 != 0) {
    var_5f7ae2b5f87aaea6 = var_ddd47269e5d6cd98;
  }

  if(ai_tier == 2 || var_5f7b7d57ebbd7e6) {
    success = effect_charm::charm(var_5f7ae2b5f87aaea6, attacker, &brainrot::function_f0be3019567210d, "toxic", 0);
  } else {
    success = effect_charm::charm(var_5f7ae2b5f87aaea6, attacker, &brainrot::function_8259e310173767bd, "toxic");
  }

  if(!success) {
    return false;
  }

  self.var_cee2283e80076f90 = var_b2d91ee4aa9cf552;

  if(isDefined(sweapon) && attacker ammo_mod::get_ammo_mod_name(sweapon) == "brainrot" && attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"brainrot_plague")) {
    self.var_bc3aafee8dfa99f5 = 1;
  }

  brainrot::function_a8dd3ca93248e895(attacker, sweapon, var_b2d91ee4aa9cf552);

  if(!var_b2d91ee4aa9cf552) {
    function_12aad532b17940ac(0, attacker);
  }

  if(attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"brainrot_irradiated") && !var_b2d91ee4aa9cf552) {
    utility::function_7c10ea82c1e305b8("brainrot_irradiated", "brainrot_irradiated_on");
    round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
    var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
    var_a7c5fcb80fa0c3a8 = level.zombie_augments[#"brainrot_irradiated"].var_b014cc459c5a064f ?? 150;
    var_d8afff0c44805062 = level.zombie_augments[#"brainrot_irradiated"].var_5f5694a06b533464 ?? 0.25;
    var_d8afff0c44805062 *= var_1a1c333cb875e7e1;
    thread function_b0228a1e7f266835(var_a7c5fcb80fa0c3a8, var_d8afff0c44805062, attacker);
  }

  return true;
}

function function_b0228a1e7f266835(radius, damage, attacker) {
  self endon(#"death");
  damage = int(damage);

  if(!isDefined(level.brainrot_irradiated_throttle)) {
    level.brainrot_irradiated_throttle = throttle::throttle_initialize("brainrot_irradiated_throttle", 2, level.framedurationseconds);
  }

  while(isalive(self) && zombie_utils::function_bf1464d09f4e4b40()) {
    zombies = getaiarrayinradius(self.origin, radius);

    foreach(zombie in zombies) {
      if(!isalive(zombie)) {
        continue;
      }

      if(attacker && utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
        if(!level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](attacker, zombie)) {
          continue;
        }
      }

      if(damage >= zombie.health) {
        if(isPlayer(attacker)) {
          attacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"brain_rotted");
        }
      }

      zombie dodamage(damage, self.origin, attacker, self, "MOD_ELEMENTAL_TOXIC", "<explicitweaponnone>", "none", undefined, 1073807360);
      throttle::throttle_wait_in_queue(level.brainrot_irradiated_throttle, attacker);
    }

    wait 1;
  }

  if(isalive(self)) {
    utility::function_7c10ea82c1e305b8("brainrot_irradiated", "brainrot_irradiated_off");
  }
}

function function_12aad532b17940ac(bforce = 0, attacker) {
  if(!isPlayer(attacker)) {
    return;
  }

  ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();

  if((ai_tier == 1 || ai_tier == 2) && (bforce || self.var_bd22ba6c600a23a3 utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"brainrot_bloat"))) {
    var_dcb1b1c258f5959c = level.zombie_augments[#"brainrot_bloat"].var_c56743025bcd7463 ?? 5;
    var_a80694a7adfcf9b9 = level.zombie_augments[#"brainrot_bloat"].var_c9213b9d9b4023ec ?? 100;

    if(attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"brainrot_extension")) {
      if(isDefined(level.zombie_augments[#"brainrot_extension"].var_86eaddfda83e0cb1)) {
        var_dcb1b1c258f5959c += var_dcb1b1c258f5959c * (level.zombie_augments[#"brainrot_extension"].var_86eaddfda83e0cb1 ?? 0.5);
      }
    }

    self.var_1d4e843913d68110 = zombie_attractor_manager::add_attractor(self, 1, var_a80694a7adfcf9b9, 0, undefined, &function_a2c55017fd65da9, 0, undefined, 1);
    self.var_1d4e843913d68110.var_9bc09bc79f28a18e = 1;
    self.var_8a4ce02f2bfc45a9 = 1;
    self playSound(#"hash_fd6f203e25c38c7");

    if(self getscriptableparthasstate("brainrot", "brainrot_bloat")) {
      self setscriptablepartstate("brainrot", "brainrot_bloat");
    }

    namespace_27d28dc1345f6289::function_2cd238f58ce9245b(var_dcb1b1c258f5959c, attacker);
    thread function_7da016c64a68ea68(var_dcb1b1c258f5959c);
  }
}

function function_7da016c64a68ea68(duration) {
  self endon(#"death");
  wait duration;
  ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();

  if(ai_tier == 1) {
    brainrot::function_8259e310173767bd();
  }

  if(isDefined(self.var_1d4e843913d68110)) {
    zombie_attractor_manager::remove_attractor(self.var_1d4e843913d68110);
  }
}

function function_a2c55017fd65da9(attractor, ai) {
  if(ai.var_840153567385cc6b) {
    return false;
  }

  ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();

  if(ai_tier == 1 || ai_tier == 2) {
    if(ai.team != attractor.source.team) {
      return true;
    }
  }

  return false;
}

function on_brainrot_end(sparams) {
  if(isDefined(self.var_1d4e843913d68110)) {
    zombie_attractor_manager::remove_attractor(self.var_1d4e843913d68110);
  }

  val::reset("brainrot", "ignoreme");

  if(!self.var_cee2283e80076f90 && isPlayer(self.var_bd22ba6c600a23a3) && utility::issharedfuncdefined(#"zombie", #"hash_5b5c73998683a47") && self.var_bd22ba6c600a23a3 utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"brainrot_explosive")) {
    thread function_236a1743295502c3(self.origin, self.var_bd22ba6c600a23a3);
  }

  if(self.type != "zombie") {
    utility::function_32b24db3127bff40("brainrot", "brainrot_off");
  }
}

function function_236a1743295502c3(origin, attacker) {
  ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();

  if(ai_tier == 1 && isDefined(level._effect["brainrot_bloat_explosion"])) {
    playFX(utility::getfx("brainrot_bloat_explosion"), self.origin);
  } else if(ai_tier == 2 && isDefined(level._effect["brainrot_bloat_explosion_special"])) {
    playFX(utility::getfx("brainrot_bloat_explosion_special"), self.origin);
  } else if(isDefined(level._effect["brainrot_bloat_explosion_elite"])) {
    playFX(utility::getfx("brainrot_bloat_explosion_elite"), self.origin);
  }

  var_375c3e35770652f = 0;
  var_d989e66c36010212 = level.zombie_augments[#"brainrot_explosive"].var_6c93be7b5aeea11b ?? 256;
  zombies = getaiarrayinradius(origin, var_d989e66c36010212);
  explosionorigin = self.origin;
  round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
  var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
  self playSound(#"hash_d39cf00849bc884a");

  foreach(zombie in zombies) {
    if(zombie == self || !isalive(zombie)) {
      continue;
    }

    if(attacker && utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
      if(!level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](attacker, zombie)) {
        continue;
      }
    }

    distance2d = distance2d(origin, zombie.origin);
    var_8bd444d2097f426c = max((var_d989e66c36010212 - distance2d) / var_d989e66c36010212, 0);
    damage = int(math::remap(var_8bd444d2097f426c, 0, 1, var_1a1c333cb875e7e1 / 2, var_1a1c333cb875e7e1));

    if(zombie.health - damage <= 0) {
      zombie.var_bd22ba6c600a23a3 = attacker;
    }

    zombie dodamage(damage, origin, attacker, self, "MOD_ELEMENTAL_TOXIC", "<explicitweaponnone>", "none", undefined, 1073807360);
    throttle::throttle_wait_in_queue(level.brainrot_explosive_throttle, attacker);
  }

  nearbyplayers = getplayersinradius(self.origin, 256);

  foreach(nearbyplayer in nearbyplayers) {
    nearbyplayer playRumbleOnEntity("damage_light");
    nearbyplayer earthquakeforplayer(0.5, 0.75, self.origin, 500);
  }

  waitframe();
  waitframe();

  foreach(zombie in zombies) {
    if(!isalive(zombie) && !zombie.var_33df89471a965163) {
      zombie.var_33df89471a965163 = 1;
      var_24ed309d808c077a = zombie getcorpseentity();

      if(isDefined(var_24ed309d808c077a) && var_375c3e35770652f < 6) {
        v_dir = vectorNormalize(var_24ed309d808c077a.origin - explosionorigin);
        var_12bed86b076c8833 = clamp(v_dir[0] * 5000, -5000, 5000);
        var_12bed76b076c8600 = clamp(v_dir[1] * 5000, -5000, 5000);
        var_12beda6b076c8c99 = clamp((v_dir[2] + 150) * 5000, 0, 5000);
        v_launch = (var_12bed86b076c8833, var_12bed76b076c8600, var_12beda6b076c8c99);
        var_24ed309d808c077a startragdollfromimpact("torso_upper", v_launch);
        var_375c3e35770652f++;
      }
    }
  }
}