/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_74d89fa69b99e9ef.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_459d37d348a75c7f;
#using script_5907bad9d2eef165;
#using script_5bb3a0801b10adf3;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_8c5f204f9f5e9d81;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"vision_pulse_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"vision_pulse_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"vision_pulse_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"super_vision_pulse", #"hash_4dde45b2dd2ee40b", &function_449dd2a8f44a73e4);
  utility::registersharedfunc(#"super_vision_pulse", #"hash_295417749f5b26a0", &function_d0f3ca4146eeef8b);
  utility::registersharedfunc(#"super_vision_pulse", #"hash_8ae2ea78813ee0dd", &function_7973fb63776aaa51);
  level callback::add(#"on_ai_killed", &function_91d3c2c2bc07dbb1);
  function_dae30526b3926999();
}

function private function_dae30526b3926999() {
  var_7c34069d474e21b9 = level.var_5ff959d4abc65644[#"vision_pulse_upgrade"];

  foreach(rarity, var_337abaf6a67108d0 in var_7c34069d474e21b9) {
    if(!isstruct(var_337abaf6a67108d0) || !var_337abaf6a67108d0.var_113387a3a7c68e67) {
      continue;
    }

    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_113387a3a7c68e67);
    var_2b1f270043cc62d2 = "vision_pulse_upgrade_stun_vfx" + rarity;
    level._effect[var_2b1f270043cc62d2] = var_79c19d93af41a9e7;
  }
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"vision_pulse_upgrade"][rarity];
  self.var_dd3cc3ce65735348 = {};
  var_bbb9e31466247c8 = var_337abaf6a67108d0.var_38807514c47d2906;
  var_fa0181af0d6f5cf7 = var_337abaf6a67108d0.var_5623ce26b0ae3c85;

  if(var_bbb9e31466247c8 || var_fa0181af0d6f5cf7) {
    self.var_dd3cc3ce65735348.var_d26b0645051f3be8 = {
      #ai: var_fa0181af0d6f5cf7, #player: var_bbb9e31466247c8
    };
  }

  if(var_337abaf6a67108d0.var_e1dbeed48c629770) {
    self.var_dd3cc3ce65735348.var_9d448bc3adc30766 = {
      #var_fe58711e0713af45: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_272e23300b04be08, "visionPulseUpgradePulseOnKillDurationOffsetPerc is not defined in skill_vision_pulse_upgrade bundle"), #var_65af1664bc038dfe: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_4bb7e2e6b3490fff, "visionPulseUpgradePulseOnKillNumEnemies is not defined in skill_vision_pulse_upgrade bundle")
    };
  }

  stun_duration = var_337abaf6a67108d0.var_59e3953e3040cfe5;
  var_a5fab10f9055a0f1 = var_337abaf6a67108d0.var_e1f4a364dc90f9ab;

  if(stun_duration && var_a5fab10f9055a0f1) {
    var_2b1f270043cc62d2 = "vision_pulse_upgrade_stun_vfx" + rarity;

    if(!level._effect[var_2b1f270043cc62d2]) {
      assertmsg("<dev string:x24>");
    }

    self.var_dd3cc3ce65735348.stun = {
      #var_21f6f0ab4cf48023: 0, #sfx: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_3ca900a3c79b5724, "No SFX defined for Vision Pulse Upgrade stun effect"), #vfx: utility::function_b720276ae54a4d70(var_2b1f270043cc62d2, "No VFX defined for Vision Pulse Upgrade stun effect"), #var_46629f9a8025bc14: var_337abaf6a67108d0.var_9fd92bb37678a50f, #cooldown: var_337abaf6a67108d0.var_50bac31f5b3b2fa0, #radius: var_a5fab10f9055a0f1, #duration: stun_duration
    };
  }

  return true;
}

function private function_91d3c2c2bc07dbb1(params) {
  attacker = params.eattacker;

  if(!attacker) {
    return;
  }

  var_e3aa705aa59671ab = attacker.var_dd3cc3ce65735348.stun;

  if(!var_e3aa705aa59671ab) {
    return;
  }

  if(!function_95b7f3f432e598cf(var_e3aa705aa59671ab.var_46629f9a8025bc14)) {
    return;
  }

  if(!function_ad2c74140260fdaa(attacker)) {
    return;
  }

  if(var_e3aa705aa59671ab.cooldown) {
    current_time = gettime();
    cooldown_ms = var_e3aa705aa59671ab.cooldown * 1000;

    if(var_e3aa705aa59671ab.var_21f6f0ab4cf48023 + cooldown_ms > current_time) {
      return;
    }

    var_e3aa705aa59671ab.var_21f6f0ab4cf48023 = current_time;
  }

  function_a5bb3ea53a0d1ab(attacker, var_e3aa705aa59671ab);
}

function private function_95b7f3f432e598cf(var_4bdaa0ce0e924a5a) {
  if(!var_4bdaa0ce0e924a5a) {
    return true;
  }

  tiernumber = namespace_56c17948148b183f::function_93ea8042dfa88681();
  return var_4bdaa0ce0e924a5a >= tiernumber;
}

function private function_ad2c74140260fdaa(attacker) {
  var_d43ad5893f3bc32 = attacker.var_56c65bfb13ade932;

  if(!var_d43ad5893f3bc32) {
    return 0;
  }

  var_17b4a16dae681f48 = self getentitynumber();
  return var_d43ad5893f3bc32.var_f6e9adc3ecc6f9b7[var_17b4a16dae681f48];
}

function private function_a5bb3ea53a0d1ab(attacker, var_e3aa705aa59671ab) {
  fx = utility::getfx(var_e3aa705aa59671ab.vfx);
  playFX(fx, self.origin);
  playsoundatpos(self.origin, var_e3aa705aa59671ab.sfx);
  enemies_in_range = getaiarrayinradius(self.origin, var_e3aa705aa59671ab.radius);
  var_e3aa705aa59671ab = {
    #aistunduration: var_e3aa705aa59671ab.duration, #source: #"vision_pulse_upgrade"
  };

  foreach(enemy in enemies_in_range) {
    if(!enemy function_95b7f3f432e598cf(var_e3aa705aa59671ab.var_46629f9a8025bc14)) {
      continue;
    }

    attacker thread namespace_1737a6b20b5b89c4::function_c4c4f539eb76482f(var_e3aa705aa59671ab, enemy);
    enemy thread namespace_756f197ace00fa07::shock_fx(attacker, var_e3aa705aa59671ab.duration);
  }
}

function private function_c51f1692ecb73bfe() {
  self.var_dd3cc3ce65735348 = undefined;
}

function private function_449dd2a8f44a73e4() {
  return self.var_dd3cc3ce65735348.var_d26b0645051f3be8.ai;
}

function private function_d0f3ca4146eeef8b() {
  return self.var_dd3cc3ce65735348.var_d26b0645051f3be8.player;
}

function private function_7973fb63776aaa51() {
  return self.var_dd3cc3ce65735348.var_9d448bc3adc30766;
}