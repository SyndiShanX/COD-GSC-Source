/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\augments\cryofreeze_augments.gsc
*******************************************************/

#using script_169d47bdecd29782;
#using script_16ea1b94f0f381b3;
#using scripts\mp\ammomods\cryofreeze.gsc;
#using scripts\common\callbacks;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\status_effects\status_effects;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_f3bb0977006117b1;

function private autoexec __init__system__() {
  system::register(#"hash_736491ad7b84e968", undefined, &function_125ff5e62fef73a0, undefined);
}

function function_125ff5e62fef73a0() {
  if(!level.var_1dff0459b58198e9) {
    return;
  }

  level._effect["vfx_cryofreeze_cloud"] = loadfxasset("vfx_t10_gameplay_zm_weapons_aat_cryofreeze_cloud");
  callback::add(#"on_ai_killed", &function_88e821e08c48ac7e);
  callback::add("on_cryofreeze_proc", &on_cryofreeze_proc);
  callback::add("on_cryofreeze_end", &on_cryofreeze_end);
}

function on_cryofreeze_proc(sparams) {
  if(sparams.attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"cryofreeze_aoe_proc")) {
    var_c1b4bee94a5cb1e7 = level.zombie_augments[#"cryofreeze_aoe_proc"].var_1909c3d46d92a1cb ?? 0.2;
    var_c1b4bee94a5cb1e7 *= 100;

    if(utility::percent_chance(var_c1b4bee94a5cb1e7)) {
      var_7d43ccfa569e3184 = level.zombie_augments[#"cryofreeze_aoe_proc"].var_f96f4ff13705dfa1 ?? 80;
      var_fdc5e4472f1e2a76 = getaiarrayinradius(self.origin, var_7d43ccfa569e3184);

      foreach(enemy in var_fdc5e4472f1e2a76) {
        if(!isalive(enemy)) {
          continue;
        }

        if(sparams.attacker && utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
          if(!level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](sparams.attacker, enemy)) {
            continue;
          }
        }

        var_44e67989a65101ee = enemy namespace_56c17948148b183f::function_feef09f91455fd5a();

        if(var_44e67989a65101ee == 1 || var_44e67989a65101ee == 2) {
          enemy cryofreeze::function_2c6acf2c700ce10c(sparams.death, sparams.attacker, sparams.mod, sparams.sweapon, sparams.vpoint, sparams.shitloc, sparams.modelindex);
        }
      }
    }
  }
}

function private function_5334db04552010b(sparams, var_6a281268be5a5a79) {
  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"cryofreeze_post_freeze_damage")) {
    var_f9be01380a8122ba = level.zombie_augments[#"cryofreeze_aoe_proc"].var_6c14fd4a16173a0d ?? 0.2;
  }

  return var_f9be01380a8122ba ?? 0;
}

function private function_4b452410be58ea71(sparams, var_6a281268be5a5a79) {
  var_b7431aebc8f57943 = [3: sparams.var_8df9c840a26c394, 2: sparams.var_b9b58463138b2998, 1: sparams.var_8015106350a22efc];
  ai_tier = sparams.var_2a910b69b3bb40ff ? var_6a281268be5a5a79[[sparams.var_2a910b69b3bb40ff]]() : var_6a281268be5a5a79 namespace_56c17948148b183f::function_feef09f91455fd5a();
  return var_b7431aebc8f57943[ai_tier] ?? 0;
}

function private function_97ad5a71581918a2(sparams) {
  return isDefined(sparams.var_8015106350a22efc) || isDefined(sparams.var_b9b58463138b2998) || isDefined(sparams.var_8df9c840a26c394);
}

function on_cryofreeze_end(sparams) {
  if(!isPlayer(sparams.attacker) || !isalive(self)) {
    return;
  }

  if(function_97ad5a71581918a2(sparams)) {
    damage = sparams.attacker function_4b452410be58ea71(sparams, self);
  } else {
    var_f9be01380a8122ba = sparams.attacker function_5334db04552010b(sparams, self);

    if(var_f9be01380a8122ba) {
      round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
      var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
      damage = int(var_1a1c333cb875e7e1 * var_f9be01380a8122ba);
      var_7dfd56bef4ead19f = 1073807360;
    }
  }

  if(damage) {
    self dodamage(damage, self.origin, sparams.attacker, sparams.attacker, "MOD_ELEMENTAL_COLD", sparams.sweapon, "none", undefined, var_7dfd56bef4ead19f);
  }
}

function function_10e7160d111da25b() {
  isslowed = status_effects::function_fa35fc2723e956eb("slow", "cryofreeze") || status_effects::function_fa35fc2723e956eb("slow", "frost_blast") || status_effects::function_fa35fc2723e956eb("slow", "frost_blast_frozen");
  return isslowed;
}

function function_88e821e08c48ac7e(sparams) {
  if(isPlayer(sparams.eattacker) && function_10e7160d111da25b() && sparams.eattacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"cryofreeze_ice_cloud")) {
    if(isDefined(sparams.sweapon) && sparams.eattacker utility::callsharedfunc(#"ammo_mod", #"hash_dd0e24457cb788c3", sparams.sweapon, "cryofreeze")) {
      var_19ca8537b8a10b4a = level.zombie_augments[#"cryofreeze_ice_cloud"].var_83c6d0ab77ec2a58 ?? 0.1;
      var_19ca8537b8a10b4a *= 100;

      if(utility::percent_chance(var_19ca8537b8a10b4a)) {
        if(!isDefined(sparams.eattacker.var_b04406898fd71d03)) {
          sparams.eattacker.var_b04406898fd71d03 = 0;
        }

        if(sparams.eattacker.var_b04406898fd71d03 < 2) {
          sparams.eattacker.var_b04406898fd71d03++;
          thread cryofreeze_ice_cloud(sparams.eattacker);
        }
      }
    }
  }
}

function cryofreeze_ice_cloud(attacker) {
  level endon(#"game_ended");
  duration = level.zombie_augments[#"cryofreeze_ice_cloud"].var_3de6cfb938e4b9f4 ?? 5;
  radius = level.zombie_augments[#"cryofreeze_ice_cloud"].var_759d342d28adc6e2 ?? 200;
  duration *= 1000;
  starttime = gettime();
  lasttime = gettime();
  attacker.var_bcd1358d847dc63a = gettime();
  cloudorigin = (self.origin[0], self.origin[1], self.origin[2] + 60);
  area = utility::spawn_tag_origin(cloudorigin, anglesToForward(self.angles));
  area show();
  fxid = utility::getfx("vfx_cryofreeze_cloud");
  playFXOnTag(fxid, area, "tag_origin");
  area playSound(#"hash_8b5b74a11146138f");

  while(lasttime - starttime < duration) {
    lasttime = gettime();
    var_fdc5e4472f1e2a76 = getaiarrayinradius(area.origin, radius);

    foreach(enemy in var_fdc5e4472f1e2a76) {
      if(!isalive(enemy)) {
        continue;
      }

      if(attacker && utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
        if(!level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](attacker, enemy)) {
          continue;
        }
      }

      var_44e67989a65101ee = enemy namespace_56c17948148b183f::function_feef09f91455fd5a();

      if(var_44e67989a65101ee == 1 || var_44e67989a65101ee == 2) {
        enemy thread function_fa254d81097de275(attacker);
        waitframe();
      }
    }

    wait 1;
  }

  killfxontag(fxid, area, "tag_origin");

  if(isPlayer(attacker)) {
    if(!isDefined(attacker.var_b04406898fd71d03)) {
      attacker.var_b04406898fd71d03 = 0;
    }

    attacker.var_b04406898fd71d03--;

    if(attacker.var_b04406898fd71d03 < 0) {
      attacker.var_b04406898fd71d03 = 0;
    }
  }

  area delete();
}

function private function_fa254d81097de275(attacker) {
  level endon(#"game_ended");
  self endon(#"death");

  if(cryofreeze::function_3ab62d591579fc28()) {
    return;
  }

  waitframe();

  if(!isalive(self)) {
    return;
  }

  thread cryofreeze::function_9bffdecb8a0a3a1e();
  utility::ent_flag_init("cryofreeze_active");
  utility::ent_flag_set("cryofreeze_active");
  self.var_e957ff879042cc5f = attacker;
  slowpercent = level.zombie_augments[#"cryofreeze_ice_cloud"].var_1fd59878126a6ee9 ?? 0.5;
  var_1ed5334dae68bf11 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["cryofreeze"].ammomodduration ?? 5;
  effect_slow::slow("cryofreeze", slowpercent, var_1ed5334dae68bf11, attacker, &cryofreeze::function_cb9164f240124e13, 0, "cold");
}