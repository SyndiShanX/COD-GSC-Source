/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_da687c20952ee7d.gsc
*********************************************/

#using script_169d47bdecd29782;
#using script_2fe74ee229c972c3;
#using scripts\mp\agents\agent_utils.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_734dce84c468439b;
#using scripts\common\utility;

#namespace namespace_975238ffe8fe6c90;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"lucky_rounds", &init);
}

function init() {
  utility::registersharedfunc(#"lucky_rounds", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"lucky_rounds", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"lucky_rounds", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_5087003321acde9) {
    var_337abaf6a67108d0.var_7ffbefd0a427258d = var_337abaf6a67108d0.var_5087003321acde9 * 1000;
  }

  if(var_337abaf6a67108d0.var_3927def8a6d6cedc) {
    var_337abaf6a67108d0.var_c8c79fa583f2e690 = var_337abaf6a67108d0.var_3927def8a6d6cedc * 1000;
  }

  if(var_337abaf6a67108d0.var_9b84f0e5cff78875) {
    var_337abaf6a67108d0.var_83416ee5a297d56d = [];
    var_337abaf6a67108d0.var_83416ee5a297d56d["brainrot"] = var_337abaf6a67108d0.var_9b84f0e5cff78875.brainrot;
    var_337abaf6a67108d0.var_83416ee5a297d56d["cryofreeze"] = var_337abaf6a67108d0.var_9b84f0e5cff78875.cryofreeze;
    var_337abaf6a67108d0.var_83416ee5a297d56d["deadwire"] = var_337abaf6a67108d0.var_9b84f0e5cff78875.deadwire;
    var_337abaf6a67108d0.var_83416ee5a297d56d["fw_ammomod"] = var_337abaf6a67108d0.var_9b84f0e5cff78875.Firework;
    var_337abaf6a67108d0.var_83416ee5a297d56d["lightray"] = var_337abaf6a67108d0.var_9b84f0e5cff78875.lightray;
    var_337abaf6a67108d0.var_83416ee5a297d56d["napalmburst"] = var_337abaf6a67108d0.var_9b84f0e5cff78875.napalmburst;
    var_337abaf6a67108d0.var_83416ee5a297d56d["shadowvortex"] = var_337abaf6a67108d0.var_9b84f0e5cff78875.shadowvortex;
    var_337abaf6a67108d0.var_83416ee5a297d56d["shatterblast"] = var_337abaf6a67108d0.var_9b84f0e5cff78875.shatterblast;
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.var_2f0fc7406bf487f5, "<dev string:x24>");

  if(var_337abaf6a67108d0.var_47bbfb1826b772a) {
    assert(var_337abaf6a67108d0.var_eddf4284089c3a89, "<dev string:x71>");
    assert(var_337abaf6a67108d0.var_4d19a4295b8d684a, "<dev string:xc1>");
    assert(var_337abaf6a67108d0.var_2d468112eabed670, "<dev string:x115>");
    assert(var_337abaf6a67108d0.var_c8c79fa583f2e690, "<dev string:x169>");
    assert(var_337abaf6a67108d0.var_bec4841fbae7e9b3, "<dev string:x1bf>");
    assert(var_337abaf6a67108d0.var_442d008d701596c4, "<dev string:x216>");
    assert(var_337abaf6a67108d0.var_ef223181f020e59e, "<dev string:x26c>");
  }

  zombie_utils::function_dfae6a5bd222c586(&function_e6d3aa1da950bd63);
  agent_utils::function_bc89b9076dd93902(&function_e6d3aa1da950bd63);
  self.var_eac37c0ecf8382ec = {
    #var_827b6a0825d4e729: 0, #bundle: var_337abaf6a67108d0
  };
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self.var_eac37c0ecf8382ec = undefined;
  zombie_utils::function_10c0c35c21e3ed9d(&function_e6d3aa1da950bd63);
  agent_utils::function_def5273cfe3c9109(&function_e6d3aa1da950bd63);
}

function private function_e6d3aa1da950bd63(params) {
  if(function_53cde647e319559a(params)) {
    attacker = params.eattacker ?? params.attacker;
    bundle = attacker.var_eac37c0ecf8382ec.bundle;
    var_7bf66648a3f62aa9 = {
      #var_30d1e904fc7d78db: #"lucky_rounds", #cooldown: bundle.var_2188c58ebe2f3d77, #var_3b55b60765b98d29: [1, 2, 3], #var_37be93f6c213c614: arraycopy(bundle.var_c091a68e1712f13c), #objweapon: params.objweapon, #partname: params.partname, #modelindex: params.modelindex, #timeoffset: params.timeoffset, #shitloc: params.shitloc, #vdir: params.vdir, #vpoint: params.vpoint, #idflags: params.idflags, #idamage: params.idamage, #inflictor: params.einflictor ?? params.inflictor, #probability: bundle.var_af0a4236dff43850, #player: attacker
    };

    if(utility::issharedfuncdefined(#"skills", #"hash_79530ea7319d30d6")) {
      var_803e14de483b50d9 = utility::callsharedfunc(#"skills", #"hash_79530ea7319d30d6", var_7bf66648a3f62aa9);

      if(var_803e14de483b50d9) {
        scriptable_state = bundle.var_83416ee5a297d56d[var_803e14de483b50d9];

        if(scriptable_state) {
          attacker utility::function_7c10ea82c1e305b8(bundle.var_2f0fc7406bf487f5, scriptable_state);
        }

        if(bundle.var_47bbfb1826b772a) {
          function_476d76cc777ad513(var_7bf66648a3f62aa9, var_803e14de483b50d9, bundle);
        }
      }
    }
  }

  return params.idamage;
}

function private function_53cde647e319559a(params) {
  attacker = params.eattacker ?? params.attacker;
  var_da55798eb12048a0 = attacker.var_eac37c0ecf8382ec;

  if(!var_da55798eb12048a0 || !isalive(self) || !isalive(attacker) || player::isinlaststand(attacker)) {
    return false;
  }

  means_of_death = params.smeansofdeath;

  if(!means_of_death || !utility::isbulletdamage(means_of_death) && means_of_death != "MOD_PROJECTILE" && means_of_death != "MOD_IMPACT" && !utility::ismeleedamage(means_of_death)) {
    return false;
  }

  weapon = params.objweapon;
  inflictor = params.einflictor ?? params.inflictor;

  if(!weapon || isnullweapon(weapon)) {
    return false;
  }

  if(weapon::issuperweapon(weapon.basename) || weapon.classname == "grenade" || inflictor.classname == "grenade") {
    return false;
  }

  if(self.var_698a6ce8c4e37bad) {
    return false;
  }

  if(function_f24cb827ddded220(var_da55798eb12048a0.bundle.var_7ffbefd0a427258d, var_da55798eb12048a0.var_827b6a0825d4e729)) {
    return false;
  }

  var_da55798eb12048a0.var_827b6a0825d4e729 = gettime();
  return true;
}

function private function_f24cb827ddded220(cooldown_ms, var_241a160eac6a925) {
  if(!cooldown_ms) {
    return false;
  }

  return gettime() - var_241a160eac6a925 < cooldown_ms;
}

function private function_476d76cc777ad513(var_7bf66648a3f62aa9, var_803e14de483b50d9, bundle) {
  var_7bf66648a3f62aa9.probabilities[var_803e14de483b50d9] = undefined;
  var_7bf66648a3f62aa9.var_30d1e904fc7d78db = undefined;
  var_7bf66648a3f62aa9.cooldown = undefined;
  var_ae537c8c93d00240 = function_13e69ebb59ae8f7f(var_803e14de483b50d9);

  if(var_ae537c8c93d00240 == 1) {
    thread function_c4cdae55488ad7ba(var_7bf66648a3f62aa9, bundle);
    return;
  }

  if(var_ae537c8c93d00240 == 0) {
    function_efbdfb7f9acc0e6b(var_7bf66648a3f62aa9, bundle);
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

function private function_c4cdae55488ad7ba(var_7bf66648a3f62aa9, bundle) {
  level endon(#"game_ended");
  radius = bundle.var_4d19a4295b8d684a;
  chance = bundle.var_2d468112eabed670;
  var_c04e417f8531bdb5 = bundle.var_eddf4284089c3a89;
  duration = bundle.var_c8c79fa583f2e690;
  var_5370ad597397cd96 = bundle.var_bec4841fbae7e9b3;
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

function private function_efbdfb7f9acc0e6b(var_7bf66648a3f62aa9, bundle) {
  radius = bundle.var_442d008d701596c4;
  chance = bundle.var_ef223181f020e59e;
  var_c04e417f8531bdb5 = bundle.var_eddf4284089c3a89;
  cooldown = var_7bf66648a3f62aa9.cooldown;
  var_7bf66648a3f62aa9.probability = chance;
  function_62fe0258688fe2b1(var_7bf66648a3f62aa9, radius, cooldown, var_c04e417f8531bdb5);
}

function private function_62fe0258688fe2b1(var_7bf66648a3f62aa9, radius, cooldown, var_c04e417f8531bdb5) {
  enemies_in_range = getaiarrayinradius(self.origin, radius);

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

function private function_e85384de877db986(cooldown) {
  level endon(#"game_ended");
  self.var_698a6ce8c4e37bad = 1;
  utility::waittill_any_in_array_or_timeout(["death"], cooldown);
  self.var_698a6ce8c4e37bad = undefined;
}