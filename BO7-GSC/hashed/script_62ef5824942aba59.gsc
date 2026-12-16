/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_62ef5824942aba59.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_459d37d348a75c7f;
#using script_695745feb4e24e93;
#using script_7edf952f8921aa6b;
#using scripts\common\callbacks;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\mp\utility\player_utility;

#namespace namespace_b8ffddd0de3e19c;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"hash_81464ca6642ffb61", &init);
}

function init() {
  utility::registersharedfunc(#"hash_81464ca6642ffb61", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"hash_81464ca6642ffb61", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  level callback::add(#"on_ai_killed", &function_8c5e06ee1e60aeb7);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"hash_81464ca6642ffb61"][rarity];
  assert(var_337abaf6a67108d0.contagiousaisettings, "<dev string:x24>");
  ai_settings = getscriptbundle(var_337abaf6a67108d0.contagiousaisettings);
  assert(ai_settings, "<dev string:x60>");
  self.var_bd97684a23244b1b = {
    #var_5b5b77834743ac03: throttle::throttle_initialize("skillContagiousDamage", 1, level.framedurationseconds), #var_6dfacee19e181612: 0, #var_431fa3d24605ee9e: 0, #var_f16220c2a57cfcc6: (var_337abaf6a67108d0.contagiouscooldown ?? 0) * 1000, #var_4868407632ab247a: (var_337abaf6a67108d0.var_ff90598e7a98987a ?? 0) * 1000, #var_e35cba048743bd86: var_337abaf6a67108d0.var_da918a86f5daf6ee, #explosiondamage: var_337abaf6a67108d0.var_8bbf50cd27a291d0, #var_e93d86394e0fe891: var_337abaf6a67108d0.var_10cbece38c70a211, #explosionradius: ai_settings.explosionradius, #aisettings: ai_settings, #gasdamage: var_337abaf6a67108d0.var_eafaf58060228b5a, #var_f7250d882605ca38: var_337abaf6a67108d0.var_1bfb4a04288a2674, #var_6d5baab9981064b5: int(var_337abaf6a67108d0.var_4586255f0ce85c39 ?? 0), #gasduration: var_337abaf6a67108d0.var_d6028cb14b5d4ddf, #var_94b95c12e0e01048: var_337abaf6a67108d0.var_9da348e316764460, #var_200f51673061bdd9: var_337abaf6a67108d0.var_86d5f4b275bb46f1, #var_e6d8d889598aca8c: var_337abaf6a67108d0.var_18ae1e95afba0d8c, #var_e59622b39f0d2773: var_337abaf6a67108d0.var_c2ad86040659bdb, #brainrotduration: var_337abaf6a67108d0.var_913fd8305526dddb, #var_c7a3ebc842c168a7: var_337abaf6a67108d0.var_c9fe1ac1f9ccdacf, #var_424a36eddaf06f4e: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_e3a7793ed9ecda, "Contagious requires a trigger chance to be defined")
  };
  function_3dc144077bad065a(ai_settings);

  if(var_337abaf6a67108d0.var_c6bcde8df2c79eb8 || var_337abaf6a67108d0.var_76cb4691a96818f4) {
    self.var_bd97684a23244b1b.var_16d0b855a4333197 = [];
    self.var_bd97684a23244b1b.var_16d0b855a4333197["zombie"] = var_337abaf6a67108d0.var_c6bcde8df2c79eb8;
    self.var_bd97684a23244b1b.var_16d0b855a4333197["human"] = var_337abaf6a67108d0.var_76cb4691a96818f4;
  }

  return true;
}

function private function_3dc144077bad065a(ai_settings) {
  if(ai_settings.annihilatevfx) {
    if(!utility::fxexists(ai_settings.vfxaliasprefix + "_annihilate")) {
      utility::add_fx(ai_settings.vfxaliasprefix + "_annihilate", ai_settings.annihilatevfx);
    }
  }
}

function private function_c51f1692ecb73bfe() {
  self.var_bd97684a23244b1b = undefined;
}

function private function_8c5e06ee1e60aeb7(params) {
  if(function_c7b4be9e390784b(params)) {
    function_46c489384275b54d(params);
  }
}

function private function_6c13310c1403c7bf(params, var_da55798eb12048a0) {
  if(var_da55798eb12048a0.var_e93d86394e0fe891 && params.sweapon.basenamehash == var_da55798eb12048a0.var_e93d86394e0fe891) {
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

  if(var_da55798eb12048a0.var_e35cba048743bd86 && victim namespace_56c17948148b183f::function_93ea8042dfa88681() > var_da55798eb12048a0.var_e35cba048743bd86) {
    return false;
  }

  return true;
}

function private function_f24cb827ddded220(current_time, var_da55798eb12048a0) {
  if(var_da55798eb12048a0.var_4868407632ab247a) {
    var_4c33f33266873761 = current_time - var_da55798eb12048a0.var_431fa3d24605ee9e;

    if(var_4c33f33266873761 < var_da55798eb12048a0.var_4868407632ab247a) {
      return true;
    }
  }

  if(var_da55798eb12048a0.var_f16220c2a57cfcc6) {
    var_65748306ff906cfd = current_time - var_da55798eb12048a0.var_6dfacee19e181612;

    if(var_65748306ff906cfd < var_da55798eb12048a0.var_f16220c2a57cfcc6) {
      return true;
    }
  }

  return false;
}

function private function_c7b4be9e390784b(params) {
  attacker = params.eattacker;

  if(!attacker) {
    return false;
  }

  var_da55798eb12048a0 = attacker.var_bd97684a23244b1b;

  if(!var_da55798eb12048a0) {
    return false;
  }

  if(!function_6c13310c1403c7bf(params, var_da55798eb12048a0)) {
    return false;
  }

  current_time = gettime();

  if(function_f24cb827ddded220(current_time, var_da55798eb12048a0)) {
    return false;
  }

  var_da55798eb12048a0.var_431fa3d24605ee9e = current_time;

  if(!utility::percent_chance(var_da55798eb12048a0.var_424a36eddaf06f4e)) {
    return false;
  }

  return true;
}

function private function_46c489384275b54d(params) {
  attacker = params.eattacker;
  var_da55798eb12048a0 = attacker.var_bd97684a23244b1b;
  victim = params.victim;
  var_46063ece3767f60b = victim.origin;

  if(var_da55798eb12048a0.aisettings.annihilatevfx) {
    effect_id = utility::getfx(var_da55798eb12048a0.aisettings.vfxaliasprefix + "_annihilate");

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

  throttle::throttle_wait_in_queue(attacker.var_bd97684a23244b1b.var_5b5b77834743ac03, attacker);
  attacker.var_bd97684a23244b1b.var_6dfacee19e181612 = gettime();

  if(var_da55798eb12048a0.gasduration) {
    assert(var_da55798eb12048a0.var_6d5baab9981064b5, "<dev string:xad>");
    assert(var_da55798eb12048a0.var_f7250d882605ca38, "<dev string:xcb>");
    victim namespace_c64d7b3dd0a8ccd6::function_406853fa76ebcedb(attacker, var_46063ece3767f60b, (0, 0, 0), "from_contagious_skill", var_da55798eb12048a0.gasduration, var_da55798eb12048a0.var_6d5baab9981064b5, var_da55798eb12048a0.var_f7250d882605ca38, undefined, undefined, undefined, var_da55798eb12048a0.aisettings, var_da55798eb12048a0.gasdamage, var_da55798eb12048a0.var_16d0b855a4333197);
  }

  if(var_da55798eb12048a0.explosionradius) {
    enemies = utility::function_f754506ecfae9afb(var_46063ece3767f60b, var_da55798eb12048a0.explosionradius, undefined, var_da55798eb12048a0.var_f7250d882605ca38, 0);
    var_3bb68d1c22cc6b57 = 0;

    foreach(enemy in enemies) {
      if(!player_utility::playersareenemies(attacker, enemy) || enemy zombie_utils::function_33a24849a0dfd13b() || enemy.var_cb7d26c0b717bb94) {
        continue;
      }

      if(!isalive(enemy)) {
        continue;
      }

      var_32ef5c6ab944e354 = var_da55798eb12048a0.var_c7a3ebc842c168a7 && (!var_da55798eb12048a0.var_e6d8d889598aca8c || var_3bb68d1c22cc6b57 < var_da55798eb12048a0.var_e6d8d889598aca8c);
      var_4047cc52e53bd66f = !var_da55798eb12048a0.var_200f51673061bdd9 || enemy namespace_56c17948148b183f::function_93ea8042dfa88681() <= var_da55798eb12048a0.var_200f51673061bdd9;

      if(var_32ef5c6ab944e354 && var_4047cc52e53bd66f && utility::percent_chance(var_da55798eb12048a0.var_c7a3ebc842c168a7)) {
        enemy thread function_e90e28055b54c9a6(attacker, var_da55798eb12048a0);
        var_3bb68d1c22cc6b57++;
        continue;
      }

      if(var_da55798eb12048a0.explosiondamage) {
        enemy dodamage(var_da55798eb12048a0.explosiondamage, var_46063ece3767f60b, attacker, victim, "MOD_EXPLOSIVE", var_da55798eb12048a0.var_e93d86394e0fe891, "torso_upper");
      }
    }
  }
}

function private function_e90e28055b54c9a6(attacker, var_da55798eb12048a0) {
  self endon(#"death");
  utility::callsharedfunc(#"zombie_utils", #"turn_ai", attacker, {
    #state: "brainrot_on", #part: "brainrot"});
  self disableaimassist();
  self.var_914a5379b8e8fd3 = 1;
  self.owner = attacker;
  self.skillref = #"hash_81464ca6642ffb61";

  if(var_da55798eb12048a0.var_e59622b39f0d2773 > 0) {
    self function_fa32376aaa88a7a2(self.origin, var_da55798eb12048a0.var_e59622b39f0d2773);
  }

  if(var_da55798eb12048a0.var_94b95c12e0e01048) {
    attacker thread utility::callsharedfunc(#"player", #"doscoreevent", var_da55798eb12048a0.var_94b95c12e0e01048);
  }

  assert(var_da55798eb12048a0.brainrotduration, "<dev string:xe9>");
  wait var_da55798eb12048a0.brainrotduration;
  self kill(self.origin);
}