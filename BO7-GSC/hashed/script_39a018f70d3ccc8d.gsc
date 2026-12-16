/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_39a018f70d3ccc8d.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_208a12cbcccbfa63;
#using script_2fe74ee229c972c3;
#using scripts\mp\agents\agent_utils.gsc;
#using script_46770d2f87eb2745;
#using script_4f9ce8d249a99f4a;
#using script_5fdf68c7957b0d13;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_951cdf2634befde0;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"rupture_fist", &init);
}

function init() {
  utility::registersharedfunc(#"rupture_fist", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"rupture_fist", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"rupture_fist", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"rupture_fist", #"hash_8698c290a2e85469", &function_23a1359020b364ea);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_f89428f84c988c2c) {
    var_337abaf6a67108d0.var_46c0c52dfaafcf80 = var_337abaf6a67108d0.var_f89428f84c988c2c * 1000;
  }

  if(var_337abaf6a67108d0.var_4993cb4a5119e0f6) {
    var_337abaf6a67108d0.var_53ae661a2151dd16 = var_337abaf6a67108d0.var_4993cb4a5119e0f6 * 1000;
  }

  if(var_337abaf6a67108d0.var_82c4e98b675c8420) {
    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_82c4e98b675c8420);
    fx_id = "rupture_fist_explosion_vfx_" + var_337abaf6a67108d0.skilllevel;
    level._effect[fx_id] = var_79c19d93af41a9e7;
    var_337abaf6a67108d0.var_20cb072cf58b119d = fx_id;
  }

  if(var_337abaf6a67108d0.var_40587574c7940349) {
    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_40587574c7940349);
    fx_id = "rupture_fist_electrocution_zone_vfx_" + var_337abaf6a67108d0.skilllevel;
    level._effect[fx_id] = var_79c19d93af41a9e7;
    var_337abaf6a67108d0.var_1bebf0d9bdd075cc = fx_id;
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.var_46c0c52dfaafcf80, "<dev string:x24>");
  assert(var_337abaf6a67108d0.var_165a2557240f4488, "<dev string:x4f>");
  assert(var_337abaf6a67108d0.var_8207ec820e172c92, "<dev string:x82>");
  assert(var_337abaf6a67108d0.var_ef79ffc40cbd24c8, "<dev string:xb5>");
  assert(var_337abaf6a67108d0.var_53a72716b65f10ad, "<dev string:xe7>");
  assert(var_337abaf6a67108d0.var_a95eeb8079c1d255, "<dev string:x11a>");
  assert(var_337abaf6a67108d0.var_e97f8dc49b1e29c8, "<dev string:x155>");
  assert(var_337abaf6a67108d0.var_cb62b88b9c9e600b, "<dev string:x18f>");
  assert(var_337abaf6a67108d0.var_20cb072cf58b119d, "<dev string:x1c1>");
  assert(var_337abaf6a67108d0.var_90ea3303729c8e9b, "<dev string:x1eb>");
  assert(var_337abaf6a67108d0.var_f2a3e4de40073de7, "<dev string:x21a>");
  assert(var_337abaf6a67108d0.var_5afbcf42e1046853, "<dev string:x255>");
  self.var_bfdecd2508af91e = {
    #var_7050ad84b0cbc616: undefined, #var_87449c973343263: undefined, #bundle: var_337abaf6a67108d0
  };
  agent_utils::function_bc89b9076dd93902(&function_daa3204372b061f8);
  zombie_utils::function_dfae6a5bd222c586(&function_daa3204372b061f8);

  if(var_337abaf6a67108d0.var_dde1cb7de626a118) {
    assert(var_337abaf6a67108d0.var_53ae661a2151dd16, "<dev string:x28e>");
    assert(var_337abaf6a67108d0.var_3ab3a881cdf0e337, "<dev string:x2b9>");
    assert(var_337abaf6a67108d0.var_4993cb4a5119e0f6 >= var_337abaf6a67108d0.var_3ab3a881cdf0e337, "<dev string:x2e4>");
    assert(var_337abaf6a67108d0.var_81264e0755f0bab1, "<dev string:x32a>");
    assert(var_337abaf6a67108d0.var_df6f8af60d277717, "<dev string:x353>");
    assert(var_337abaf6a67108d0.var_49878f756bababdc, "<dev string:x385>");
    assert(var_337abaf6a67108d0.var_e4e527ffe6555be9, "<dev string:x3b5>");
    assert(var_337abaf6a67108d0.var_1bebf0d9bdd075cc, "<dev string:x3e4>");
    assert(var_337abaf6a67108d0.var_f801a67492a0e9ce, "<dev string:x40a>");
    self.var_bfdecd2508af91e.var_7050ad84b0cbc616 = {
      #var_87449c973343263: undefined, #var_26646d83bb630eed: []
    };
  }

  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self.var_bfdecd2508af91e = undefined;
  agent_utils::function_def5273cfe3c9109(&function_daa3204372b061f8);
  zombie_utils::function_10c0c35c21e3ed9d(&function_daa3204372b061f8);
}

function private function_23a1359020b364ea(var_337abaf6a67108d0) {
  return [var_337abaf6a67108d0.var_5afbcf42e1046853];
}

function private function_daa3204372b061f8(params) {
  damage = params.idamage;
  attacker = params.eattacker;
  var_da55798eb12048a0 = attacker.var_bfdecd2508af91e;

  if(!var_da55798eb12048a0 || attacker player::isinlaststand()) {
    return damage;
  }

  bundle = var_da55798eb12048a0.bundle;

  if(!attacker function_4de5a741f5baa1c4(self, bundle) || params.smeansofdeath != "MOD_MELEE") {
    return damage;
  }

  current_time = gettime();

  if(var_da55798eb12048a0.var_87449c973343263 && current_time - var_da55798eb12048a0.var_87449c973343263 < bundle.var_46c0c52dfaafcf80) {
    return damage;
  }

  if(!utility::percent_chance(bundle.var_165a2557240f4488)) {
    return damage;
  }

  var_da55798eb12048a0.var_87449c973343263 = current_time;
  attacker thread function_c01b8ed7d64c69f8(self, params, var_da55798eb12048a0, bundle);

  if(bundle.var_dde1cb7de626a118) {
    if(var_da55798eb12048a0.var_7050ad84b0cbc616.var_87449c973343263 && current_time - var_da55798eb12048a0.var_7050ad84b0cbc616.var_87449c973343263 < bundle.var_53ae661a2151dd16) {
      return damage;
    }

    var_da55798eb12048a0.var_7050ad84b0cbc616.var_87449c973343263 = current_time;
    attacker thread function_5c5645630469a02(self.origin, self.angles, var_da55798eb12048a0, bundle);
  }

  return damage;
}

function private function_c01b8ed7d64c69f8(victim, params, var_da55798eb12048a0, bundle) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  trace_start = params.vpoint - params.vdir * 50;
  trace_end = params.vpoint + params.vdir * 50;
  var_c66fd07051d28ca7 = trace::ray_trace(trace_start, trace_end, self);
  hit_pos = var_c66fd07051d28ca7["position"] ?? params.vpoint;
  fx = utility::getfx(bundle.var_20cb072cf58b119d);
  playFX(fx, hit_pos);
  playsoundatpos(victim.origin, bundle.var_cb62b88b9c9e600b);
  ai_array = sortbydistance(function_d51b4d2bee3ead3b(victim.origin, bundle.var_8207ec820e172c92, bundle), self.origin);

  foreach(agent in ai_array) {
    var_ae72a0ec4364b2f1 = bundle.var_53a72716b65f10ad * function_83832ae0cc67d5dc(agent, bundle.var_a95eeb8079c1d255, bundle.var_e97f8dc49b1e29c8);
    agent dodamage(var_ae72a0ec4364b2f1, agent.origin, params.einflictor, self, "MOD_IMPACT", bundle.var_5afbcf42e1046853, "torso_upper");
    waitframe();

    if(function_4de5a741f5baa1c4(agent, bundle)) {
      if(bundle.var_be24131494aa3d84 && utility::percent_chance(bundle.var_be24131494aa3d84) || bundle.var_bcf24689fa40a9ff && victim == agent) {
        function_ff327e52f685a5e5(agent, bundle.var_ef79ffc40cbd24c8, agent.origin, var_da55798eb12048a0, bundle);
      }
    }
  }
}

function private function_5c5645630469a02(origin, angles, var_da55798eb12048a0, bundle) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  trigger = spawn("trigger_radius", origin, 1, bundle.var_81264e0755f0bab1, 100);
  trigger.parent = self;
  area = utility::spawn_tag_origin(origin, anglesToForward(angles));
  area show();
  play_fx(bundle.var_1bebf0d9bdd075cc, bundle.var_f801a67492a0e9ce, area, "tag_origin");
  trigger::makeenterexittrigger(trigger, &function_d8cd2f7fa94e765e, undefined, undefined, "rupture_fist_exit_electrocution_zone");
  thread function_4f2984213f2bb7a3(trigger, bundle.var_3ab3a881cdf0e337, area, bundle.var_1bebf0d9bdd075cc, bundle.var_f801a67492a0e9ce, var_da55798eb12048a0);
  thread function_586164889d82137f(origin, bundle.var_81264e0755f0bab1, bundle.var_3ab3a881cdf0e337, var_da55798eb12048a0, bundle);

  function_9441ad2f2e7ef38f(origin, bundle.var_81264e0755f0bab1, bundle.var_3ab3a881cdf0e337);
}

function private function_586164889d82137f(origin, radius, duration, var_da55798eb12048a0, bundle) {
  ai_array = function_d51b4d2bee3ead3b(origin, radius, bundle);

  foreach(agent in ai_array) {
    if(agent.type == "zombie" && bundle.var_cc58fee51a807cf5) {
      agent effect_slow::slow("rupture_fist_slow", bundle.var_cc58fee51a807cf5, duration, self, undefined, 0, "cold");
      continue;
    }

    if(agent.type == "human") {
      function_ff327e52f685a5e5(agent, duration, origin, var_da55798eb12048a0, bundle);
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

  var_da55798eb12048a0 = trigger.parent.var_bfdecd2508af91e;
  bundle = var_da55798eb12048a0.bundle;

  if(!trigger.parent function_4de5a741f5baa1c4(ent, bundle)) {
    return;
  }

  if(!arraycontains(var_da55798eb12048a0.var_7050ad84b0cbc616.var_26646d83bb630eed, ent)) {
    trigger.parent function_ff327e52f685a5e5(ent, bundle.var_ef79ffc40cbd24c8, ent.origin, var_da55798eb12048a0, bundle);
  }

  ent thread function_da1d9d746c7037c4(trigger.parent, trigger, bundle);
}

function private function_da1d9d746c7037c4(attacker, trigger, bundle) {
  self endon(#"rupture_fist_exit_electrocution_zone", #"death");
  attacker endon(#"death_or_disconnect");
  trigger endon(#"death");
  damage = function_83832ae0cc67d5dc(self, bundle.var_49878f756bababdc, bundle.var_e4e527ffe6555be9);

  while(true) {
    self dodamage(damage, self.origin, attacker, attacker, "MOD_IMPACT", bundle.var_5afbcf42e1046853, "torso_upper");
    wait bundle.var_df6f8af60d277717;
  }
}

function private function_4f2984213f2bb7a3(trigger, duration, area, vfx, sfx, var_da55798eb12048a0) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  wait duration;
  var_da55798eb12048a0.var_7050ad84b0cbc616.var_26646d83bb630eed = [];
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

function private function_ff327e52f685a5e5(agent, var_b56563f040bb2ae0, origin, var_da55798eb12048a0, bundle) {
  if(!function_49073cbdb62bd4(agent, bundle)) {
    return;
  }

  if(bundle.var_1a8dc6f50ec1cf88 && agent.aicategory == "hvt") {
    return;
  }

  var_e3aa705aa59671ab = {
    #aistunduration: var_b56563f040bb2ae0, #source: #"rupture_fist", #var_794fc2a038c4bc78: origin
  };
  thread namespace_1737a6b20b5b89c4::function_c4c4f539eb76482f(var_e3aa705aa59671ab, agent);
  agent thread namespace_756f197ace00fa07::shock_fx(self, var_b56563f040bb2ae0);

  if(var_da55798eb12048a0.var_7050ad84b0cbc616.var_26646d83bb630eed) {
    var_da55798eb12048a0.var_7050ad84b0cbc616.var_26646d83bb630eed = arraycombineunique(var_da55798eb12048a0.var_7050ad84b0cbc616.var_26646d83bb630eed, [agent]);
  }
}

function private function_d51b4d2bee3ead3b(var_8d9df0c94d8afe34, radius, bundle) {
  enemies_in_range = [];
  var_683b5ad3ab170b76 = getaiarrayinradius(var_8d9df0c94d8afe34, radius);

  foreach(agent in var_683b5ad3ab170b76) {
    if(!function_4de5a741f5baa1c4(agent, bundle)) {
      continue;
    }

    enemies_in_range[enemies_in_range.size] = agent;
  }

  return enemies_in_range;
}

function private function_4de5a741f5baa1c4(agent, bundle) {
  if(agent == self) {
    return false;
  }

  if(!isalive(agent)) {
    return false;
  }

  if(!function_49073cbdb62bd4(agent, bundle)) {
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

function private function_49073cbdb62bd4(agent, bundle) {
  var_c04e417f8531bdb5 = bundle.var_f2a3e4de40073de7;
  var_d7437a31e5bc7bb3 = agent namespace_56c17948148b183f::function_93ea8042dfa88681();
  return var_d7437a31e5bc7bb3 && var_d7437a31e5bc7bb3 <= var_c04e417f8531bdb5;
}