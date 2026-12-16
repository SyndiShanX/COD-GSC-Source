/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_219a39a70c5a47cf.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_2fe74ee229c972c3;
#using script_46770d2f87eb2745;
#using script_5fdf68c7957b0d13;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_8c5f204f9f5e9d81;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"vision_pulse_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"vision_pulse_upgrade", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"vision_pulse_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"vision_pulse_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"super_vision_pulse", #"hash_4dde45b2dd2ee40b", &function_449dd2a8f44a73e4);
  utility::registersharedfunc(#"super_vision_pulse", #"hash_295417749f5b26a0", &function_d0f3ca4146eeef8b);
  utility::registersharedfunc(#"super_vision_pulse", #"hash_8ae2ea78813ee0dd", &function_7973fb63776aaa51);
  level callback::add(#"on_ai_killed", &function_91d3c2c2bc07dbb1);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_50bac31f5b3b2fa0) {
    var_337abaf6a67108d0.var_6dc25e35d5a395ac = var_337abaf6a67108d0.var_50bac31f5b3b2fa0 * 1000;
  }

  if(var_337abaf6a67108d0.var_113387a3a7c68e67) {
    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_113387a3a7c68e67);
    fx_id = "vision_pulse_upgrade_stun_vfx" + var_337abaf6a67108d0.skilllevel;
    level._effect[fx_id] = var_79c19d93af41a9e7;
    var_337abaf6a67108d0.var_48039e9011c436aa = fx_id;
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_e1dbeed48c629770) {
    assert(var_337abaf6a67108d0.var_4bb7e2e6b3490fff, "<dev string:x24>");
    assert(var_337abaf6a67108d0.var_272e23300b04be08, "<dev string:x80>");
  }

  self.var_379c3e585024fbc9 = {
    #stun: undefined, #bundle: var_337abaf6a67108d0
  };

  if(var_337abaf6a67108d0.var_59e3953e3040cfe5 && var_337abaf6a67108d0.var_e1f4a364dc90f9ab) {
    assert(var_337abaf6a67108d0.var_48039e9011c436aa, "<dev string:xe4>");
    assert(var_337abaf6a67108d0.var_3ca900a3c79b5724, "<dev string:x115>");
    self.var_379c3e585024fbc9.stun = {
      #var_7c52512d489b61bb: 0
    };
  }

  return true;
}

function private function_91d3c2c2bc07dbb1(params) {
  attacker = params.eattacker;

  if(!attacker) {
    return;
  }

  var_6481a24a536a3037 = attacker.var_379c3e585024fbc9;

  if(!var_6481a24a536a3037) {
    return;
  }

  var_e3aa705aa59671ab = var_6481a24a536a3037.stun;

  if(!var_e3aa705aa59671ab) {
    return;
  }

  bundle = var_6481a24a536a3037.bundle;

  if(!function_95b7f3f432e598cf(bundle.var_9fd92bb37678a50f)) {
    return;
  }

  if(!function_ad2c74140260fdaa(attacker)) {
    return;
  }

  cooldown_ms = bundle.var_6dc25e35d5a395ac;

  if(cooldown_ms) {
    current_time = gettime();

    if(var_e3aa705aa59671ab.var_7c52512d489b61bb + cooldown_ms > current_time) {
      return;
    }

    var_e3aa705aa59671ab.var_7c52512d489b61bb = current_time;
  }

  function_a5bb3ea53a0d1ab(attacker, bundle);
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

function private function_a5bb3ea53a0d1ab(attacker, bundle) {
  fx = utility::getfx(bundle.var_48039e9011c436aa);
  playFX(fx, self.origin);
  playsoundatpos(self.origin, bundle.var_3ca900a3c79b5724);
  enemies_in_range = getaiarrayinradius(self.origin, bundle.var_e1f4a364dc90f9ab);
  var_182c7b6369bc995 = {
    #aistunduration: bundle.var_59e3953e3040cfe5, #source: #"vision_pulse_upgrade"
  };

  foreach(enemy in enemies_in_range) {
    if(!enemy function_95b7f3f432e598cf(bundle.var_9fd92bb37678a50f)) {
      continue;
    }

    attacker thread namespace_1737a6b20b5b89c4::function_c4c4f539eb76482f(var_182c7b6369bc995, enemy);
    enemy thread namespace_756f197ace00fa07::shock_fx(attacker, bundle.var_59e3953e3040cfe5);
  }
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self.var_379c3e585024fbc9 = undefined;
}

function private function_449dd2a8f44a73e4() {
  return self.var_379c3e585024fbc9.bundle.var_5623ce26b0ae3c85;
}

function private function_d0f3ca4146eeef8b() {
  return self.var_379c3e585024fbc9.bundle.var_38807514c47d2906;
}

function private function_7973fb63776aaa51() {
  bundle = self.var_379c3e585024fbc9.bundle;

  if(!bundle.var_e1dbeed48c629770) {
    return;
  }

  return {
    #var_fe58711e0713af45: bundle.var_272e23300b04be08, #var_65af1664bc038dfe: bundle.var_4bb7e2e6b3490fff
  };
}