/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_40915f0acfcaef8b.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_459d37d348a75c7f;
#using script_5907bad9d2eef165;
#using script_7edf952f8921aa6b;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_ad1874c2491b0e65;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"grappling_hook_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"grappling_hook_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"grappling_hook_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc("super_grappling_hook", #"hash_14c5c7f6eecd5b36", &function_b0e42dcb8494dda8);
  utility::registersharedfunc("super_grappling_hook", #"hash_ae0f197de9d113e2", &function_be78b22d2b5c7b0);
  function_dae30526b3926999();
}

function private function_dae30526b3926999() {
  var_7c34069d474e21b9 = level.var_5ff959d4abc65644[#"grappling_hook_upgrade"];

  for(i = 0; i < var_7c34069d474e21b9.size; i++) {
    var_337abaf6a67108d0 = var_7c34069d474e21b9[i];

    if(!var_337abaf6a67108d0.var_dbd327aba4c43eb1) {
      continue;
    }

    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_dbd327aba4c43eb1);
    var_2b1f270043cc62d2 = "grappling_hook_vfx_" + i;
    level._effect[var_2b1f270043cc62d2] = var_79c19d93af41a9e7;
  }
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"grappling_hook_upgrade"][rarity];
  self.var_f3ec02a4b94d421 = var_337abaf6a67108d0.var_aae248587fab2df7;
  self.var_e66c3c05fdbb64ed = var_337abaf6a67108d0.var_8c11963cb777d4d7;
  self.var_8e1a265718b34bae = var_337abaf6a67108d0.var_d9153e018b47cb57;

  if(self.var_8e1a265718b34bae) {
    self.var_7aebbe4b49c5aafd = var_337abaf6a67108d0.var_66e33adb3ca0a5e7;
    self.var_dc5f963a9219cce6 = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_46816373df6bc23, "grapplingHookStunEnemiesDuration is not defined in skill bundle");
    self.var_5a3300a1b4a098db = var_337abaf6a67108d0.var_daf4ff792bf505f6;
    self.var_5a10508c200b5c97 = "grappling_hook_vfx_" + rarity;
    self.var_846cc98c3eabb494 = var_337abaf6a67108d0.var_937c58ab6fd12536;
    assert(!callback::exists(#"hash_1f58d346fb5d2615", &function_7b154fc7c0f16741));
    callback::add(#"hash_1f58d346fb5d2615", &function_7b154fc7c0f16741);
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  self notify(#"hash_9253361a20eeeecb");

  if(self.var_8e1a265718b34bae) {
    assert(callback::exists(#"hash_1f58d346fb5d2615", &function_7b154fc7c0f16741));
    callback::remove(#"hash_1f58d346fb5d2615", &function_7b154fc7c0f16741);
  }

  self.var_f3ec02a4b94d421 = undefined;
  self.var_e66c3c05fdbb64ed = undefined;
  self.var_8e1a265718b34bae = undefined;
  self.var_dc5f963a9219cce6 = undefined;
  self.var_7aebbe4b49c5aafd = undefined;
  self.var_5a10508c200b5c97 = undefined;
  self.var_846cc98c3eabb494 = undefined;
}

function private function_b0e42dcb8494dda8() {
  return self.var_f3ec02a4b94d421;
}

function private function_be78b22d2b5c7b0() {
  return self.var_e66c3c05fdbb64ed;
}

function private function_7b154fc7c0f16741(callbackparams) {
  if(!isalive(callbackparams.entity)) {
    return;
  }

  victim = callbackparams.entity;

  if(self.var_8e1a265718b34bae && victim) {
    if(victim namespace_56c17948148b183f::function_93ea8042dfa88681() > self.var_7aebbe4b49c5aafd) {
      return;
    }

    duration = self.var_dc5f963a9219cce6;
    radius = self.var_5a3300a1b4a098db;

    if(radius) {
      enemies_in_range = function_d51b4d2bee3ead3b(victim, radius);

      foreach(enemy in enemies_in_range) {
        enemy namespace_756f197ace00fa07::function_b9db4da0435f78c6(self, duration);
        enemy thread namespace_756f197ace00fa07::shock_fx(self, duration);
      }

      effect_id = utility::getfx(self.var_5a10508c200b5c97);
      playFX(effect_id, victim.origin);
      playsoundatpos(victim.origin, self.var_846cc98c3eabb494);
      return;
    }

    victim namespace_756f197ace00fa07::function_b9db4da0435f78c6(self, duration);
    victim thread namespace_756f197ace00fa07::shock_fx(self, duration);
  }
}

function private function_d51b4d2bee3ead3b(victim, range) {
  enemies_in_range = [];
  var_683b5ad3ab170b76 = getaiarrayinradius(victim.origin, range);

  foreach(agent in var_683b5ad3ab170b76) {
    if(!function_4de5a741f5baa1c4(agent)) {
      continue;
    }

    enemies_in_range[enemies_in_range.size] = agent;
  }

  return enemies_in_range;
}

function private function_4de5a741f5baa1c4(agent) {
  if(!isalive(agent)) {
    return false;
  }

  if(agent.team == self.team) {
    return false;
  }

  var_d7437a31e5bc7bb3 = agent namespace_56c17948148b183f::function_93ea8042dfa88681();

  if(!var_d7437a31e5bc7bb3 || var_d7437a31e5bc7bb3 > self.var_7aebbe4b49c5aafd) {
    return false;
  }

  if(agent zombie_utils::function_bf1464d09f4e4b40()) {
    return false;
  }

  return true;
}