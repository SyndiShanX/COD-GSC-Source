/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6473b69ef89580f9.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_2fe74ee229c972c3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_7b1e082b2533e255;
#using scripts\common\ai\aitypes\shared\zombie\zombie_toxic_gas.gsc;
#using scripts\common\callbacks;
#using scripts\common\throttle;
#using scripts\common\utility;

#namespace skill_contagious;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"Contagious", &init);
}

function init() {
  utility::registersharedfunc(#"Contagious", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"Contagious", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"Contagious", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  level callback::add(#"on_ai_killed", &function_8c5e06ee1e60aeb7);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_ff90598e7a98987a) {
    var_337abaf6a67108d0.var_2c2ad7af91f047d2 = var_337abaf6a67108d0.var_ff90598e7a98987a * 1000;
  }

  if(var_337abaf6a67108d0.contagiouscooldown) {
    var_337abaf6a67108d0.var_d5f622d2b0b45eae = var_337abaf6a67108d0.contagiouscooldown * 1000;
  }

  if(var_337abaf6a67108d0.var_4586255f0ce85c39) {
    var_337abaf6a67108d0.var_fa8a6e516ef8baca = int(var_337abaf6a67108d0.var_4586255f0ce85c39);
  }

  var_337abaf6a67108d0.var_201a1202847ebcb7 = throttle::throttle_initialize("skillContagiousDamage", 1, level.framedurationseconds);

  if(var_337abaf6a67108d0.contagiousaisettings) {
    var_337abaf6a67108d0.var_b9ce507508487bcd = getscriptbundle(var_337abaf6a67108d0.contagiousaisettings);
    function_3dc144077bad065a(var_337abaf6a67108d0.var_b9ce507508487bcd);
  }

  if(var_337abaf6a67108d0.var_c6bcde8df2c79eb8 || var_337abaf6a67108d0.var_76cb4691a96818f4) {
    var_337abaf6a67108d0.var_a407d454a8d7ebfb = [];
    var_337abaf6a67108d0.var_a407d454a8d7ebfb["human"] = var_337abaf6a67108d0.var_76cb4691a96818f4;
    var_337abaf6a67108d0.var_a407d454a8d7ebfb["zombie"] = var_337abaf6a67108d0.var_c6bcde8df2c79eb8;
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.contagiousaisettings, "<dev string:x24>");
  assert(var_337abaf6a67108d0.var_b9ce507508487bcd, "<dev string:x60>");
  assert(var_337abaf6a67108d0.var_e3a7793ed9ecda, "<dev string:xad>");
  self.var_bd97684a23244b1b = {
    #var_6dfacee19e181612: 0, #var_431fa3d24605ee9e: 0, #bundle: var_337abaf6a67108d0
  };
  return true;
}

function private function_3dc144077bad065a(ai_settings) {
  if(ai_settings.annihilatevfx) {
    if(!utility::fxexists(ai_settings.vfxaliasprefix + "_annihilate")) {
      utility::add_fx(ai_settings.vfxaliasprefix + "_annihilate", ai_settings.annihilatevfx);
    }
  }
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self.var_bd97684a23244b1b = undefined;
}

function private function_8c5e06ee1e60aeb7(params) {
  attacker = params.eattacker;
  var_da55798eb12048a0 = attacker.var_bd97684a23244b1b;
  bundle = var_da55798eb12048a0.bundle;

  if(function_c7b4be9e390784b(params, var_da55798eb12048a0, bundle)) {
    function_46c489384275b54d(params, var_da55798eb12048a0, bundle);
  }
}

function private function_6c13310c1403c7bf(params, bundle) {
  if(bundle.var_10cbece38c70a211 && params.sweapon.basenamehash == bundle.var_10cbece38c70a211) {
    return false;
  }

  if(isai(params.einflictor)) {
    return false;
  }

  victim = params.victim;

  if(victim zombie_utils::function_bf1464d09f4e4b40()) {
    return false;
  }

  if(victim.var_d6894f01a36b4ff3.var_fda156cf6c87580d) {
    return false;
  }

  if(bundle.var_da918a86f5daf6ee && victim namespace_56c17948148b183f::function_93ea8042dfa88681() > bundle.var_da918a86f5daf6ee) {
    return false;
  }

  return true;
}

function private function_f24cb827ddded220(current_time, var_da55798eb12048a0, bundle) {
  if(bundle.var_2c2ad7af91f047d2) {
    var_4c33f33266873761 = current_time - var_da55798eb12048a0.var_431fa3d24605ee9e;

    if(var_4c33f33266873761 < bundle.var_2c2ad7af91f047d2) {
      return true;
    }
  }

  if(bundle.var_d5f622d2b0b45eae) {
    var_65748306ff906cfd = current_time - var_da55798eb12048a0.var_6dfacee19e181612;

    if(var_65748306ff906cfd < bundle.var_d5f622d2b0b45eae) {
      return true;
    }
  }

  return false;
}

function private function_c7b4be9e390784b(params, var_da55798eb12048a0, bundle) {
  if(!params.eattacker) {
    return false;
  }

  if(!var_da55798eb12048a0) {
    return false;
  }

  if(!function_6c13310c1403c7bf(params, bundle)) {
    return false;
  }

  current_time = gettime();

  if(function_f24cb827ddded220(current_time, var_da55798eb12048a0, bundle)) {
    return false;
  }

  var_da55798eb12048a0.var_431fa3d24605ee9e = current_time;

  if(!utility::percent_chance(bundle.var_e3a7793ed9ecda)) {
    return false;
  }

  return true;
}

function private function_46c489384275b54d(params, var_da55798eb12048a0, bundle) {
  attacker = params.eattacker;
  aisettings = bundle.var_b9ce507508487bcd;
  victim = params.victim;
  var_46063ece3767f60b = victim.origin;

  if(aisettings.annihilatevfx) {
    effect_id = utility::getfx(aisettings.vfxaliasprefix + "_annihilate");

    if(effect_id) {
      if(utility::hastag(victim.model, "j_spine4")) {
        effect_pos = victim gettagorigin("j_spine4");
        effect_angles = victim gettagangles("j_spine4");
      } else {
        effect_pos = victim.origin;
        effect_angles = victim.angles;
      }

      if(effect_pos && effect_angles) {
        playFX(effect_id, effect_pos, anglesToForward(effect_angles), anglestoup(effect_angles));
      }
    }
  }

  throttle::throttle_wait_in_queue(bundle.var_201a1202847ebcb7, attacker);
  var_da55798eb12048a0.var_6dfacee19e181612 = gettime();

  if(bundle.var_d6028cb14b5d4ddf) {
    assert(bundle.var_fa8a6e516ef8baca, "<dev string:xe0>");
    assert(bundle.var_1bfb4a04288a2674, "<dev string:xfe>");
    victim namespace_c64d7b3dd0a8ccd6::function_406853fa76ebcedb(attacker, var_46063ece3767f60b, (0, 0, 0), "from_contagious_skill", bundle.var_d6028cb14b5d4ddf, bundle.var_fa8a6e516ef8baca, bundle.var_1bfb4a04288a2674, undefined, undefined, undefined, aisettings, bundle.var_eafaf58060228b5a, bundle.var_a407d454a8d7ebfb);
  }

  if(aisettings.explosionradius) {
    enemies = utility::function_f754506ecfae9afb(var_46063ece3767f60b, aisettings.explosionradius, undefined, bundle.var_1bfb4a04288a2674, 0);
    var_3bb68d1c22cc6b57 = 0;

    foreach(enemy in enemies) {
      if(!player_utility::playersareenemies(attacker, enemy) || enemy zombie_utils::function_33a24849a0dfd13b() || enemy.var_cb7d26c0b717bb94) {
        continue;
      }

      if(!isalive(enemy)) {
        continue;
      }

      var_32ef5c6ab944e354 = bundle.var_c9fe1ac1f9ccdacf && (!bundle.var_18ae1e95afba0d8c || var_3bb68d1c22cc6b57 < bundle.var_18ae1e95afba0d8c);
      var_4047cc52e53bd66f = !bundle.var_86d5f4b275bb46f1 || enemy namespace_56c17948148b183f::function_93ea8042dfa88681() <= bundle.var_86d5f4b275bb46f1;

      if(var_32ef5c6ab944e354 && var_4047cc52e53bd66f && utility::percent_chance(bundle.var_c9fe1ac1f9ccdacf)) {
        enemy thread function_e90e28055b54c9a6(attacker, bundle);
        var_3bb68d1c22cc6b57++;
        continue;
      }

      if(bundle.var_8bbf50cd27a291d0) {
        enemy dodamage(bundle.var_8bbf50cd27a291d0, var_46063ece3767f60b, attacker, victim, "MOD_EXPLOSIVE", bundle.var_10cbece38c70a211, "torso_upper");
      }
    }
  }
}

function private function_e90e28055b54c9a6(attacker, bundle) {
  self endon(#"death");
  utility::callsharedfunc(#"zombie_utils", #"turn_ai", attacker, {
    #state: "brainrot_on", #part: "brainrot"});
  self disableaimassist();
  self.var_914a5379b8e8fd3 = 1;
  self.owner = attacker;
  self.skillref = #"Contagious";

  if(bundle.var_c2ad86040659bdb > 0) {
    self function_fa32376aaa88a7a2(self.origin, bundle.var_c2ad86040659bdb);
  }

  if(bundle.var_9da348e316764460) {
    attacker thread utility::callsharedfunc(#"player", #"doscoreevent", bundle.var_9da348e316764460);
  }

  assert(bundle.var_913fd8305526dddb, "<dev string:x11c>");
  wait bundle.var_913fd8305526dddb;
  self kill(self.origin);
}