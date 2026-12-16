/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_60c68113f54ce91d.gsc
**********************************************/

#using script_169d47bdecd29782;
#using scripts\mp\agents\agent_utils.gsc;
#using script_459d37d348a75c7f;
#using script_7edf952f8921aa6b;
#using scripts\common\utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\weapon;

#namespace namespace_975238ffe8fe6c90;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"lucky_rounds", &init);
}

function init() {
  utility::registersharedfunc(#"lucky_rounds", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"lucky_rounds", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"lucky_rounds"][rarity];
  zombie_utils::function_dfae6a5bd222c586(&function_e6d3aa1da950bd63);
  agent_utils::function_bc89b9076dd93902(&function_e6d3aa1da950bd63);
  self.var_975238ffe8fe6c90 = {
    #var_8c6b5195628e1bd2: 0, #var_adebc5d5154b4e6a: 0, #var_b2d856041e0088e: var_337abaf6a67108d0.var_c091a68e1712f13c, #var_65d1982a7c72015d: var_337abaf6a67108d0.var_5087003321acde9 * 1000, #var_9958a05f17353f25: var_337abaf6a67108d0.var_2188c58ebe2f3d77 * 1000, #var_1104af16051f46f3: var_337abaf6a67108d0.var_af0a4236dff43850
  };
  self.var_975238ffe8fe6c90.scriptable_part = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_2f0fc7406bf487f5, "luckyRoundsAmmoModScriptablePart is not defined in skill_lucky_rounds bundle");
  self.var_975238ffe8fe6c90.scriptable_state = [];
  self.var_975238ffe8fe6c90.scriptable_state["brainrot"] = var_337abaf6a67108d0.var_9b84f0e5cff78875.brainrot;
  self.var_975238ffe8fe6c90.scriptable_state["cryofreeze"] = var_337abaf6a67108d0.var_9b84f0e5cff78875.cryofreeze;
  self.var_975238ffe8fe6c90.scriptable_state["deadwire"] = var_337abaf6a67108d0.var_9b84f0e5cff78875.deadwire;
  self.var_975238ffe8fe6c90.scriptable_state["fw_ammomod"] = var_337abaf6a67108d0.var_9b84f0e5cff78875.var_1a0c0d03c2971b9b;
  self.var_975238ffe8fe6c90.scriptable_state["lightray"] = var_337abaf6a67108d0.var_9b84f0e5cff78875.lightray;
  self.var_975238ffe8fe6c90.scriptable_state["napalmburst"] = var_337abaf6a67108d0.var_9b84f0e5cff78875.napalmburst;
  self.var_975238ffe8fe6c90.scriptable_state["shadowvortex"] = var_337abaf6a67108d0.var_9b84f0e5cff78875.shadowvortex;
  self.var_975238ffe8fe6c90.scriptable_state["shatterblast"] = var_337abaf6a67108d0.var_9b84f0e5cff78875.shatterblast;

  if(var_337abaf6a67108d0.var_47bbfb1826b772a) {
    self.var_975238ffe8fe6c90.var_be5e327ee532a0a9 = {
      #var_3dcd2dc1b8278030: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_ef223181f020e59e, "luckyRoundsContagiousEnemiesInstantChance is not defined in skill_lucky_rounds bundle"), #var_52b3683c9e60ff0a: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_442d008d701596c4, "luckyRoundsContagiousEnemiesInstantRadius is not defined in skill_lucky_rounds bundle"), #var_c35af320c8934b82: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_bec4841fbae7e9b3, "luckyRoundsContagiousEnemiesTimedProcDelay is not defined in skill_lucky_rounds bundle"), #var_50c9c1afdc2319ce: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_3927def8a6d6cedc, "luckyRoundsContagiousEnemiesTimedDuration is not defined in skill_lucky_rounds bundle"), #var_d0076e28df3c225a: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_2d468112eabed670, "luckyRoundsContagiousEnemiesTimedChance is not defined in skill_lucky_rounds bundle"), #var_b7f2c13f27d80b40: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_4d19a4295b8d684a, "luckyRoundsContagiousEnemiesTimedRadius is not defined in skill_lucky_rounds bundle"), #var_c04e417f8531bdb5: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_eddf4284089c3a89, "luckyRoundsContagiousEnemiesMaxTier is not defined in skill_lucky_rounds bundle"), #enabled: 1
    };
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  self.var_975238ffe8fe6c90 = undefined;
  zombie_utils::function_10c0c35c21e3ed9d(&function_e6d3aa1da950bd63);
  agent_utils::function_def5273cfe3c9109(&function_e6d3aa1da950bd63);
}

function private function_e6d3aa1da950bd63(params) {
  if(function_53cde647e319559a(params)) {
    attacker = params.eattacker ?? params.attacker;
    var_7bf66648a3f62aa9 = {
      #var_30d1e904fc7d78db: #"lucky_rounds", #cooldown: attacker.var_975238ffe8fe6c90.var_9958a05f17353f25 * 0.001, #var_3b55b60765b98d29: [1, 2, 3], #var_37be93f6c213c614: arraycopy(attacker.var_975238ffe8fe6c90.var_b2d856041e0088e), #objweapon: params.objweapon, #partname: params.partname, #modelindex: params.modelindex, #timeoffset: params.timeoffset, #shitloc: params.shitloc, #vdir: params.vdir, #vpoint: params.vpoint, #idflags: params.idflags, #idamage: params.idamage, #inflictor: params.einflictor ?? params.inflictor, #probability: attacker.var_975238ffe8fe6c90.var_1104af16051f46f3, #player: attacker
    };

    if(utility::issharedfuncdefined(#"skills", #"hash_79530ea7319d30d6")) {
      var_803e14de483b50d9 = utility::callsharedfunc(#"skills", #"hash_79530ea7319d30d6", var_7bf66648a3f62aa9);

      if(var_803e14de483b50d9) {
        scriptable_state = attacker.var_975238ffe8fe6c90.scriptable_state[var_803e14de483b50d9];

        if(scriptable_state) {
          attacker utility::function_7c10ea82c1e305b8(attacker.var_975238ffe8fe6c90.scriptable_part, scriptable_state);
        }

        if(attacker.var_975238ffe8fe6c90.var_be5e327ee532a0a9.enabled) {
          function_476d76cc777ad513(var_7bf66648a3f62aa9, var_803e14de483b50d9);
        }
      }
    }
  }

  return params.idamage;
}

function private function_53cde647e319559a(params) {
  attacker = params.eattacker ?? params.attacker;

  if(!attacker.var_975238ffe8fe6c90 || !isalive(self) || !isalive(attacker) || player::isinlaststand(attacker)) {
    return false;
  }

  means_of_death = params.smeansofdeath;

  if(means_of_death != "MOD_RIFLE_BULLET" && means_of_death != "MOD_PISTOL_BULLET" && means_of_death != "MOD_PROJECTILE" && means_of_death != "MOD_IMPACT" && means_of_death != "MOD_MELEE") {
    return false;
  }

  weapon = params.objweapon;
  inflictor = params.einflictor ?? params.inflictor;

  if(weapon::issuperweapon(weapon.basename) || weapon.classname == "grenade" || inflictor.classname == "grenade") {
    return false;
  }

  if(self.var_698a6ce8c4e37bad) {
    return false;
  }

  if(function_f24cb827ddded220(attacker.var_975238ffe8fe6c90.var_65d1982a7c72015d, attacker.var_975238ffe8fe6c90.var_8c6b5195628e1bd2)) {
    return false;
  }

  attacker.var_975238ffe8fe6c90.var_8c6b5195628e1bd2 = gettime();
  return true;
}

function private function_f24cb827ddded220(cooldown_ms, var_241a160eac6a925) {
  if(!cooldown_ms) {
    return false;
  }

  return gettime() - var_241a160eac6a925 < cooldown_ms;
}

function private function_476d76cc777ad513(var_7bf66648a3f62aa9, var_803e14de483b50d9) {
  var_7bf66648a3f62aa9.probabilities[var_803e14de483b50d9] = undefined;
  var_7bf66648a3f62aa9.var_30d1e904fc7d78db = undefined;
  var_7bf66648a3f62aa9.cooldown = undefined;
  var_ae537c8c93d00240 = function_13e69ebb59ae8f7f(var_803e14de483b50d9);

  if(var_ae537c8c93d00240 == 1) {
    thread function_c4cdae55488ad7ba(var_7bf66648a3f62aa9);
    return;
  }

  if(var_ae537c8c93d00240 == 0) {
    function_efbdfb7f9acc0e6b(var_7bf66648a3f62aa9);
  }
}

function private function_13e69ebb59ae8f7f(var_7c632e879fe5e94b) {
  switch (var_7c632e879fe5e94b) {
    case #"hash_41d942d30dd3f804":
    case #"hash_646d6f8aee3339b1":
    case #"hash_ac0effad69e31045":
      return 0;
    default:
      return 1;
  }
}

function private function_c4cdae55488ad7ba(var_7bf66648a3f62aa9) {
  level endon(#"game_ended");
  var_b18d2d0bba3a7ad2 = var_7bf66648a3f62aa9.player.var_975238ffe8fe6c90.var_be5e327ee532a0a9;
  radius = var_b18d2d0bba3a7ad2.var_b7f2c13f27d80b40;
  chance = var_b18d2d0bba3a7ad2.var_d0076e28df3c225a;
  var_c04e417f8531bdb5 = var_b18d2d0bba3a7ad2.var_c04e417f8531bdb5;
  duration = var_b18d2d0bba3a7ad2.var_50c9c1afdc2319ce * 1000;
  var_5370ad597397cd96 = var_b18d2d0bba3a7ad2.var_c35af320c8934b82;
  cooldown = var_7bf66648a3f62aa9.cooldown;
  var_7bf66648a3f62aa9.probability = chance;
  start_time = gettime();

  while(gettime() - start_time < duration) {
    if(!isalive(self)) {
      break;
    }

    function_62fe0258688fe2b1(var_7bf66648a3f62aa9, radius, cooldown, var_c04e417f8531bdb5);
    wait var_5370ad597397cd96;
  }
}

function private function_efbdfb7f9acc0e6b(var_7bf66648a3f62aa9) {
  var_b18d2d0bba3a7ad2 = var_7bf66648a3f62aa9.player.var_975238ffe8fe6c90.var_be5e327ee532a0a9;
  radius = var_b18d2d0bba3a7ad2.var_52b3683c9e60ff0a;
  chance = var_b18d2d0bba3a7ad2.var_3dcd2dc1b8278030;
  var_c04e417f8531bdb5 = var_b18d2d0bba3a7ad2.var_c04e417f8531bdb5;
  cooldown = var_7bf66648a3f62aa9.cooldown;
  var_7bf66648a3f62aa9.probability = chance;
  function_62fe0258688fe2b1(var_7bf66648a3f62aa9, radius, cooldown, var_c04e417f8531bdb5);
}

function private function_62fe0258688fe2b1(var_7bf66648a3f62aa9, radius, cooldown, var_c04e417f8531bdb5) {
  enemies_in_range = function_d51b4d2bee3ead3b(radius);

  foreach(enemy in enemies_in_range) {
    if(enemy == self) {
      continue;
    }

    if(enemy.var_698a6ce8c4e37bad) {
      continue;
    }

    ai_tier = enemy namespace_56c17948148b183f::function_93ea8042dfa88681();

    if(ai_tier > var_c04e417f8531bdb5) {
      continue;
    }

    if(utility::issharedfuncdefined(#"skills", #"hash_79530ea7319d30d6")) {
      var_803e14de483b50d9 = enemy utility::callsharedfunc(#"skills", #"hash_79530ea7319d30d6", var_7bf66648a3f62aa9);

      if(var_803e14de483b50d9) {
        enemy thread function_e85384de877db986(cooldown);
      }
    }
  }
}

function private function_d51b4d2bee3ead3b(radius) {
  enemies_in_range = [];
  var_683b5ad3ab170b76 = getaiarrayinradius(self.origin, radius);

  foreach(agent in var_683b5ad3ab170b76) {
    if(isalive(agent)) {
      enemies_in_range[enemies_in_range.size] = agent;
      continue;
    }

    utility::callsharedfunc(#"skills", #"hash_1b1f0da753019fa9", #"lucky_rounds");
  }

  return enemies_in_range;
}

function private function_e85384de877db986(cooldown) {
  level endon(#"game_ended");
  self.var_698a6ce8c4e37bad = 1;
  utility::waittill_any_in_array_or_timeout(["death"], cooldown);
  self.var_698a6ce8c4e37bad = undefined;
}