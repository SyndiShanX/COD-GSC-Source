/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6b319528e1607fad.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_459d37d348a75c7f;
#using script_5907bad9d2eef165;
#using script_5bb3a0801b10adf3;
#using script_7edf952f8921aa6b;
#using scripts\common\callbacks;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\trigger;

#namespace namespace_951cdf2634befde0;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"rupture_fist", &init);
}

function init() {
  utility::registersharedfunc(#"rupture_fist", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"rupture_fist", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"rupture_fist", #"hash_8698c290a2e85469", &function_23a1359020b364ea);
  callback::add(#"on_ai_damaged", &function_daa3204372b061f8);
  function_dae30526b3926999();
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"rupture_fist"][rarity];
  var_573e441a332ddd96 = "rupture_fist_explosion_vfx_" + rarity;
  var_938204f8bea8f888 = "rupture_fist_electrocution_zone_vfx_" + rarity;
  var_8ccfc961de952271 = var_337abaf6a67108d0.var_dde1cb7de626a118;
  self.var_951cdf2634befde0 = {
    #var_9ce7c9839cbe4948: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_5afbcf42e1046853, "No score event weapon defined for the skill Rupture Fist"), #var_8ccfc961de952271: var_8ccfc961de952271, #var_fabb60a4405ae729: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_f2a3e4de40073de7, "No stun affected enemy tier defined for skill Rupture Fist"), #var_e4416890f3c03726: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_90ea3303729c8e9b, "No max tier defined for the skill Rupture Fist"), #vfx: utility::function_b720276ae54a4d70(var_573e441a332ddd96, "No vfx defined for the skill Rupture Fist"), #var_3e7f4bfd639410e1: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_cb62b88b9c9e600b, "No explosion sound defined for skill Rupture Fist"), #var_efdbf10c02afb60d: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_e97f8dc49b1e29c8, "No human damage multiplier defined for skill Rupture Fist"), #var_824f15a6c14f90ee: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_a95eeb8079c1d255, "No zombie damage multiplier defined for skill Rupture Fist"), #var_ec9ab0b29c0db98b: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_53a72716b65f10ad, "No explosion damage defined for skill Rupture Fist"), #var_b56563f040bb2ae0: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_ef79ffc40cbd24c8, "No effect duration defined for skill Rupture Fist"), #var_af9ab9f5a2a74882: var_337abaf6a67108d0.var_674a98717793e576, #var_cb4001eae1903b4c: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_be24131494aa3d84, "No effect chance defined for skill Rupture Fist"), #explosion_radius: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_8207ec820e172c92, "No explosion radius defined for skill Rupture Fist"), #var_c282d3fd319d6bd6: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_165a2557240f4488, "No explosion chance defined for skill Rupture Fist"), #cooldown: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_f89428f84c988c2c, "No cooldown defined for skill Rupture Fist")
  };

  if(var_8ccfc961de952271) {
    var_b3a48d88d3589adc = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_4993cb4a5119e0f6, "No cooldown defined for electrocution zone");
    var_7e63503b14582221 = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_3ab3a881cdf0e337, "No duration defined for electrocution zone");
    assert(var_b3a48d88d3589adc >= var_7e63503b14582221, "<dev string:x24>");
    self.var_951cdf2634befde0.var_9ef0221f4d82b56f = {
      #var_1c33eb938ceb7dc9: var_337abaf6a67108d0.var_cc58fee51a807cf5, #var_de06b7f0de9e70e4: [], #sfx: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_f801a67492a0e9ce, "No sfx defined for electrocution zone"), #vfx: utility::function_b720276ae54a4d70(var_938204f8bea8f888, "No vfx defined for electrocution zone"), #var_46166bd3ef23e211: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_e4e527ffe6555be9, "No human damage defined for electrocution zone"), #zombie_damage: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_49878f756bababdc, "No zombie damage defined for electrocution zone"), #damage_interval: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_df6f8af60d277717, "No damage interval defined for electrocution zone"), #duration: var_7e63503b14582221, #radius: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_81264e0755f0bab1, "No radius defined for electrocution zone"), #cooldown: var_b3a48d88d3589adc
    };
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  self.var_951cdf2634befde0 = undefined;
}

function private function_23a1359020b364ea(var_337abaf6a67108d0) {
  return [var_337abaf6a67108d0.var_5afbcf42e1046853];
}

function private function_daa3204372b061f8(params) {
  attacker = params.eattacker;
  var_9de79a8bb33602b3 = attacker.var_951cdf2634befde0;

  if(!var_9de79a8bb33602b3 || attacker player::isinlaststand()) {
    return;
  }

  if(!attacker function_4de5a741f5baa1c4(self) || params.smeansofdeath != "MOD_MELEE") {
    return;
  }

  var_1b9b7f93e5f5f874 = var_9de79a8bb33602b3.cooldown * 1000;
  current_time = gettime();

  if(var_9de79a8bb33602b3.var_d553b2c2d2e44901 && current_time - var_9de79a8bb33602b3.var_d553b2c2d2e44901 < var_1b9b7f93e5f5f874) {
    return;
  }

  if(!utility::percent_chance(var_9de79a8bb33602b3.var_c282d3fd319d6bd6)) {
    return;
  }

  var_9de79a8bb33602b3.var_d553b2c2d2e44901 = current_time;
  attacker thread function_c01b8ed7d64c69f8(self, params, var_9de79a8bb33602b3);

  if(var_9de79a8bb33602b3.var_8ccfc961de952271) {
    var_308357bcc5dea878 = var_9de79a8bb33602b3.var_9ef0221f4d82b56f;
    var_4fcb22397625b0d2 = var_308357bcc5dea878.cooldown * 1000;

    if(var_308357bcc5dea878.var_d553b2c2d2e44901 && current_time - var_308357bcc5dea878.var_d553b2c2d2e44901 < var_4fcb22397625b0d2) {
      return;
    }

    var_308357bcc5dea878.var_d553b2c2d2e44901 = current_time;
    attacker thread function_5c5645630469a02(self.origin, self.angles, var_308357bcc5dea878);
  }
}

function private function_c01b8ed7d64c69f8(victim, params, var_9de79a8bb33602b3) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  trace_start = params.vpoint - params.vdir * 50;
  trace_end = params.vpoint + params.vdir * 50;
  var_c66fd07051d28ca7 = trace::ray_trace(trace_start, trace_end, self);
  hit_pos = var_c66fd07051d28ca7["position"] ?? params.vpoint;
  fx = utility::getfx(var_9de79a8bb33602b3.vfx);
  playFX(fx, hit_pos);
  playsoundatpos(victim.origin, var_9de79a8bb33602b3.var_3e7f4bfd639410e1);
  ai_array = sortbydistance(function_d51b4d2bee3ead3b(victim.origin, var_9de79a8bb33602b3.explosion_radius), self.origin);

  foreach(agent in ai_array) {
    var_ae72a0ec4364b2f1 = var_9de79a8bb33602b3.var_ec9ab0b29c0db98b * function_83832ae0cc67d5dc(agent, var_9de79a8bb33602b3.var_824f15a6c14f90ee, var_9de79a8bb33602b3.var_efdbf10c02afb60d);
    agent dodamage(var_ae72a0ec4364b2f1, agent.origin, params.einflictor, self, undefined, var_9de79a8bb33602b3.var_9ce7c9839cbe4948, "torso_upper");
    waitframe();

    if(function_4de5a741f5baa1c4(agent)) {
      if(utility::percent_chance(var_9de79a8bb33602b3.var_cb4001eae1903b4c) || var_9de79a8bb33602b3.var_af9ab9f5a2a74882 && victim == agent) {
        function_ff327e52f685a5e5(agent, var_9de79a8bb33602b3.var_b56563f040bb2ae0, agent.origin);
      }
    }
  }
}

function private function_5c5645630469a02(origin, angles, var_1c6cdadde9310421) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  trigger = spawn("trigger_radius", origin, 0, var_1c6cdadde9310421.radius, 100);
  trigger.parent = self;
  area = utility::spawn_tag_origin(origin, anglesToForward(angles));
  area show();
  play_fx(var_1c6cdadde9310421.vfx, var_1c6cdadde9310421.sfx, area, "tag_origin");
  trigger::makeenterexittrigger(trigger, &function_d8cd2f7fa94e765e, undefined, undefined, "rupture_fist_exit_electrocution_zone");
  thread function_4f2984213f2bb7a3(trigger, var_1c6cdadde9310421.duration, area, var_1c6cdadde9310421.vfx, var_1c6cdadde9310421.sfx);
  thread function_586164889d82137f(origin, var_1c6cdadde9310421.radius, var_1c6cdadde9310421.duration);

  function_9441ad2f2e7ef38f(origin, var_1c6cdadde9310421.radius, var_1c6cdadde9310421.duration);
}

function private function_586164889d82137f(origin, radius, duration) {
  ai_array = function_d51b4d2bee3ead3b(origin, radius);
  var_1c33eb938ceb7dc9 = self.var_951cdf2634befde0.var_9ef0221f4d82b56f.var_1c33eb938ceb7dc9;

  foreach(agent in ai_array) {
    if(agent.type == "zombie" && var_1c33eb938ceb7dc9) {
      agent effect_slow::slow("rupture_fist_slow", var_1c33eb938ceb7dc9, duration, self, undefined, 0, "cold");
      continue;
    }

    if(agent.type == "human") {
      function_ff327e52f685a5e5(agent, duration, origin);
    }
  }
}

function private function_9441ad2f2e7ef38f(origin, radius, duration) {
  level endon(#"game_ended");
  start_time = gettime();
  duration_ms = duration * 1000;

  while(gettime() - start_time < duration_ms) {
    sphere(origin, radius, (0, 1, 0), 1, 1);
    waitframe();
  }
}

function private function_d8cd2f7fa94e765e(ent, trigger) {
  if(!isagent(ent)) {
    return;
  }

  if(!trigger.parent function_4de5a741f5baa1c4(ent)) {
    return;
  }

  var_9de79a8bb33602b3 = trigger.parent.var_951cdf2634befde0;

  if(!arraycontains(var_9de79a8bb33602b3.var_9ef0221f4d82b56f.var_de06b7f0de9e70e4, ent)) {
    trigger.parent function_ff327e52f685a5e5(ent, var_9de79a8bb33602b3.var_b56563f040bb2ae0, ent.origin);
  }

  ent thread function_da1d9d746c7037c4(trigger.parent, trigger);
}

function private function_da1d9d746c7037c4(attacker, trigger) {
  self endon(#"rupture_fist_exit_electrocution_zone", #"death");
  attacker endon(#"death_or_disconnect");
  trigger endon(#"death");
  var_9de79a8bb33602b3 = attacker.var_951cdf2634befde0;
  damage = function_83832ae0cc67d5dc(self, var_9de79a8bb33602b3.var_9ef0221f4d82b56f.zombie_damage, var_9de79a8bb33602b3.var_9ef0221f4d82b56f.var_46166bd3ef23e211);

  while(true) {
    self dodamage(damage, self.origin, attacker, attacker, undefined, var_9de79a8bb33602b3.var_9ce7c9839cbe4948, "torso_upper");
    wait var_9de79a8bb33602b3.var_9ef0221f4d82b56f.damage_interval;
  }
}

function private function_4f2984213f2bb7a3(trigger, duration, area, vfx, sfx) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  wait duration;
  self.var_951cdf2634befde0.var_9ef0221f4d82b56f.var_de06b7f0de9e70e4 = [];
  function_ef43be02fba15831(vfx, sfx, area, "tag_origin");
  trigger delete();
  area delete();
}

function private play_fx(vfx, sfx, area, tag) {
  fx = utility::getfx(vfx);
  playFXOnTag(fx, area, tag);
  area playLoopSound(sfx);
}

function private function_ef43be02fba15831(vfx, sfx, area, tag) {
  fx = utility::getfx(vfx);
  killfxontag(fx, area, tag);
  area stoploopsound(sfx);
}

function private function_ff327e52f685a5e5(agent, var_b56563f040bb2ae0, origin) {
  if(!function_49073cbdb62bd4(agent, self.var_951cdf2634befde0.var_fabb60a4405ae729)) {
    return;
  }

  var_e3aa705aa59671ab = {
    #aistunduration: var_b56563f040bb2ae0, #source: #"rupture_fist", #var_794fc2a038c4bc78: origin
  };
  thread namespace_1737a6b20b5b89c4::function_c4c4f539eb76482f(var_e3aa705aa59671ab, agent);
  agent thread namespace_756f197ace00fa07::shock_fx(self, var_b56563f040bb2ae0);

  if(self.var_951cdf2634befde0.var_9ef0221f4d82b56f.var_de06b7f0de9e70e4) {
    self.var_951cdf2634befde0.var_9ef0221f4d82b56f.var_de06b7f0de9e70e4 = arraycombineunique(self.var_951cdf2634befde0.var_9ef0221f4d82b56f.var_de06b7f0de9e70e4, [agent]);
  }
}

function private function_d51b4d2bee3ead3b(var_8d9df0c94d8afe34, radius) {
  enemies_in_range = [];
  var_683b5ad3ab170b76 = getaiarrayinradius(var_8d9df0c94d8afe34, radius);

  foreach(agent in var_683b5ad3ab170b76) {
    if(!isalive(agent)) {
      utility::callsharedfunc(#"skills", #"hash_1b1f0da753019fa9", #"rupture_fist");
    }

    if(!function_4de5a741f5baa1c4(agent)) {
      continue;
    }

    enemies_in_range[enemies_in_range.size] = agent;
  }

  return enemies_in_range;
}

function private function_4de5a741f5baa1c4(agent) {
  if(agent == self) {
    return false;
  }

  if(!isalive(agent)) {
    return false;
  }

  if(!function_49073cbdb62bd4(agent, self.var_951cdf2634befde0.var_e4416890f3c03726)) {
    return false;
  }

  if(agent.team == self.team) {
    return false;
  }

  if(agent zombie_utils::function_bf1464d09f4e4b40()) {
    return false;
  }

  return true;
}

function private function_83832ae0cc67d5dc(agent, zombie_damage, var_46166bd3ef23e211) {
  if(agent.type == "zombie") {
    return zombie_damage;
  }

  return var_46166bd3ef23e211;
}

function private function_49073cbdb62bd4(agent, var_c04e417f8531bdb5) {
  var_d7437a31e5bc7bb3 = agent namespace_56c17948148b183f::function_93ea8042dfa88681();
  return var_d7437a31e5bc7bb3 && var_d7437a31e5bc7bb3 <= var_c04e417f8531bdb5;
}

function private function_dae30526b3926999() {
  var_7c34069d474e21b9 = level.var_5ff959d4abc65644[#"rupture_fist"];

  foreach(rarity, var_337abaf6a67108d0 in var_7c34069d474e21b9) {
    if(!var_337abaf6a67108d0.var_82c4e98b675c8420) {
      continue;
    }

    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_82c4e98b675c8420);
    var_573e441a332ddd96 = "rupture_fist_explosion_vfx_" + rarity;
    level._effect[var_573e441a332ddd96] = var_79c19d93af41a9e7;

    if(!var_337abaf6a67108d0.var_40587574c7940349) {
      continue;
    }

    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_40587574c7940349);
    var_938204f8bea8f888 = "rupture_fist_electrocution_zone_vfx_" + rarity;
    level._effect[var_938204f8bea8f888] = var_79c19d93af41a9e7;
  }
}