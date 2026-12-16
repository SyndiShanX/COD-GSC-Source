/***************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_base_luna\zombie_base_luna.gsc
***************************************************************************/

#using script_16ea1b94f0f381b3;
#using script_214060780e647f61;
#using scripts\common\status_effects\effect_frost.gsc;
#using script_608016ec77eb8910;
#using scripts\common\ai\aitypes\shared\zombie\zombie_frost_aoe.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zombie_base_luna;

function precache(classname, aitypescriptbundle) {
  if(utility::flag("init_zombie_base_luna")) {
    return;
  }

  utility::flag_set("init_zombie_base_luna");
  var_35236e4fb58eb2e6 = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);
  var_fba8bb022b9e781b = namespace_10a0481b1db56804::function_2f885f1b3d8c9853(#"frost", var_35236e4fb58eb2e6.var_f2aedb3acfdab4de, var_35236e4fb58eb2e6.var_922929b1f3726d97, var_35236e4fb58eb2e6.var_30f3be52bf2ad7e, var_35236e4fb58eb2e6.var_9dab7b42c7392e86, &function_8c65b0f63fd224fc, &function_4bd20e25c231f722);
  var_fba8bb022b9e781b.damage = var_35236e4fb58eb2e6.var_d4d20d6eae9a5504;
  var_fba8bb022b9e781b.var_7f512c672a27c8a3 = var_35236e4fb58eb2e6.var_f5a3c83d5d3d9596;
  var_fba8bb022b9e781b.var_a57d5c336037ec4d = var_35236e4fb58eb2e6.var_71ec21b8ca3420a3;
  callback::add("on_" + aitypescriptbundle.subclass + "_spawned", &function_d84dc3343c2cd024);
}

function private function_d84dc3343c2cd024(params) {
  if(!level callback::exists(#"player_damaged", &function_59d32aeb813f48ba)) {
    level callback::add(#"player_damaged", &function_59d32aeb813f48ba);
  }

  callback::add("on_zombie_ai_killed", &function_88081eca94956113);
  callback::add("on_zombie_ai_damaged", &function_64f559b4dd120fcb);
  self.forceannihilate = 1;
  namespace_10a0481b1db56804::function_314bb0964f030c97(self, #"frost");
  var_35236e4fb58eb2e6 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  zombie_utils::function_a8ce00e0448cb6f0(level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && (var_35236e4fb58eb2e6.var_60930ceab02a469b == "super_sprint" || var_35236e4fb58eb2e6.var_60930ceab02a469b == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && var_35236e4fb58eb2e6.var_60930ceab02a469b == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && var_35236e4fb58eb2e6.var_60930ceab02a469b == "sprint" ? "run" : var_35236e4fb58eb2e6.var_60930ceab02a469b, "aitype_default", 0);
  zombie_utils::function_dfae6a5bd222c586(&function_14161aa9687db72);
}

function private function_59d32aeb813f48ba(params) {
  if(params.eattacker.subclass === "zombie_base_luna" && params.smeansofdeath != "MOD_ELEMENTAL_COLD" && !self.var_48fc1f163fceea29) {
    var_5625bf2969ff7762 = params.eattacker.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;

    if(!var_5625bf2969ff7762.var_b464f392d1561a2e) {
      return;
    }

    var_fb482adaaa3d0f0 = 0;

    if(!isDefined(self.var_dbabf7d0ff5292c0)) {
      self.var_dbabf7d0ff5292c0 = 0;
    }

    if(self.var_77cd9d3c34be9e02) {
      var_fb482adaaa3d0f0 = !utility::time_has_passed(self.var_77cd9d3c34be9e02, var_5625bf2969ff7762.var_59410d77d0e2690c);
    }

    self.var_77cd9d3c34be9e02 = gettime();

    if(var_fb482adaaa3d0f0) {
      self.var_dbabf7d0ff5292c0 += 1;
    } else {
      self.var_dbabf7d0ff5292c0 = 1;
    }

    if(var_5625bf2969ff7762.var_8c3e32bd887071fb > 0) {
      self.var_dbabf7d0ff5292c0 = min(self.var_dbabf7d0ff5292c0, var_5625bf2969ff7762.var_8c3e32bd887071fb);
    }

    if(self.var_dbabf7d0ff5292c0 >= var_5625bf2969ff7762.var_639bf129fc7bb9dc) {
      thread function_86f10f8782a74d9f(params.eattacker, self);
    }
  }
}

function function_86f10f8782a74d9f(Luna, target) {
  self notify(#"hash_749c5d087084bed0");
  self endon(#"hash_749c5d087084bed0");
  target endon(#"death");
  var_5625bf2969ff7762 = Luna.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  Luna = undefined;

  if(isPlayer(target) && isalive(target)) {
    var_3c6e807ed3e7d6cd = var_5625bf2969ff7762.var_591abf82fb3de952;
    var_f6c907423cdc3871 = target.var_dbabf7d0ff5292c0 - var_5625bf2969ff7762.var_639bf129fc7bb9dc;
    var_3c6e807ed3e7d6cd += var_f6c907423cdc3871 * var_5625bf2969ff7762.var_fed2b9e7c4769d22;
    target namespace_a9e1f27764c8fdfa::frost("zombie_base_luna", var_3c6e807ed3e7d6cd);
  }

  if(!target.var_55b77a3dcf2c07a1) {
    target.var_55b77a3dcf2c07a1 = target utility::spawn_script_origin();
    target thread utility::delete_on_death(target.var_55b77a3dcf2c07a1);
  }

  function_76c613236c2be35e(var_5625bf2969ff7762, target);

  if(isPlayer(target)) {
    target namespace_a9e1f27764c8fdfa::function_469529075965d8a7("zombie_base_luna");
  }

  if(target.var_55b77a3dcf2c07a1) {
    target.var_55b77a3dcf2c07a1 delete();
  }
}

function private function_76c613236c2be35e(var_5625bf2969ff7762, target) {
  start_time = gettime();

  for(var_5629c34060bf5021 = target.health; true; var_5629c34060bf5021 = target.health) {
    target utility::function_adae3a467e19ce3("luna_frost");
    target utility::ent_flag_set("luna_frost");
    target thread utility::ent_flag_clear_delayed("luna_frost", var_5625bf2969ff7762.var_e128fdde30001981);

    if(target.health > var_5629c34060bf5021) {
      break;
    }

    if(target.var_48fc1f163fceea29) {
      break;
    }

    var_ca03d0f898ae695f = istrue(target utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_phd_flopper", #"phdflopper_safe_slide"));
    var_fdcf0e4f05822d02 = istrue(target utility::callsharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb", "specialty_quickrevive"));
    time = var_5625bf2969ff7762.var_19cc3c2e59f4bb;

    if(var_ca03d0f898ae695f) {
      time *= var_5625bf2969ff7762.var_d8c6689d49508792;
    }

    if(var_fdcf0e4f05822d02) {
      time *= var_5625bf2969ff7762.var_9cbbbcf797be9cbc;
    }

    if(utility::time_has_passed(start_time, time)) {
      break;
    }

    damage = var_5625bf2969ff7762.frostdamage;
    target dodamage(damage, target.origin, target.var_55b77a3dcf2c07a1, target.var_55b77a3dcf2c07a1, "MOD_ELEMENTAL_COLD");
  }
}

function private function_88081eca94956113(params) {
  if(val::get("disable_elemental_effect")) {
    self.forceannihilate = undefined;
    return;
  }

  playsoundatpos(self.origin + (0, 0, 60), #"exp_ai_zombie_frost_death");

  if(!self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_6c7c89e4d3492f7b) {
    return;
  }

  var_46063ece3767f60b = self.origin;
  players = function_d63fe6a4c08ba6f5(var_46063ece3767f60b, self.var_d6894f01a36b4ff3.explosionradius, 200);

  foreach(player in players) {
    if(self.var_d6894f01a36b4ff3.explosionshock) {
      player namespace_9d8e359c3b1041e5::shellshocksharedfunc(self.var_d6894f01a36b4ff3.explosionshock, #"damage", 0.35);
    }

    player dodamage(self.var_d6894f01a36b4ff3.explosiondamage * (self.var_fe048a2106d8ef00[#"hash_61dfeccf44ff46dc"] ?? 1), var_46063ece3767f60b, self, self, "MOD_EXPLOSIVE", undefined, "head");
  }

  enemies = self function_f017e352a29a57a1(var_46063ece3767f60b, self.var_d6894f01a36b4ff3.explosionradius);
  ai_damage = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(var_46063ece3767f60b));

  foreach(enemy in enemies) {
    if(isai(enemy) && !enemy zombie_utils::function_33a24849a0dfd13b()) {
      enemy dodamage(ai_damage, var_46063ece3767f60b, self, self, "MOD_EXPLOSIVE", undefined, "head", undefined, 1073741824);
    }
  }

  if(!self.var_368ce8ea173e338d) {
    thread zombie_frost_aoe::function_1bb484a3702deab8(self.owner ?? self, var_46063ece3767f60b, (0, 0, 0), "from_zombie_base_toxic", 10, self.var_d6894f01a36b4ff3.var_f5f521496718f0f1, 96);
  }
}

function private function_8c65b0f63fd224fc(params) {
  Storm = params.Storm;
  var_fba8bb022b9e781b = params.var_fba8bb022b9e781b;
  targets = function_51b8ce76eb43aed5(Storm.source.origin, var_fba8bb022b9e781b.radius, var_fba8bb022b9e781b.height * 0.5, 1, 0, undefined, Storm.team);
  var_e81103e2661fcffb = params.cluster.var_cbc194220c15b3f;

  foreach(target in targets) {
    var_ca03d0f898ae695f = istrue(target utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_phd_flopper", #"phdflopper_safe_slide"));
    var_dd1609612609230e = var_ca03d0f898ae695f && target issprintsliding();

    if(target.var_48fc1f163fceea29) {
      continue;
    }

    if(!target utility::ent_flag("frost_storm_damaged")) {
      target utility::ent_flag_set("frost_storm_damaged");
      target thread utility::ent_flag_clear_delayed("frost_storm_damaged", var_fba8bb022b9e781b.var_7f512c672a27c8a3);
      damage = var_fba8bb022b9e781b.damage * (var_e81103e2661fcffb.var_fe048a2106d8ef00[#"frost_storm"] ?? 1);

      if(!var_dd1609612609230e) {
        target dodamage(damage, Storm.source.origin, var_e81103e2661fcffb, Storm.source, "MOD_ELEMENTAL_COLD", undefined, "none", undefined, 65536);
      }

      if(isPlayer(target) && isalive(target)) {
        if(!target utility::callsharedfunc(#"hash_4ec2f0575cdb9a26", #"hash_5f2e6769ea79096e") && !level callback::response(0, #"hash_8d9b0176c3befb4", {
            #player: target
          })) {
          target namespace_a9e1f27764c8fdfa::frost("luna_frost_storm", var_fba8bb022b9e781b.var_a57d5c336037ec4d);
        }

        target thread utility::thread_on_notify("frost_storm_damaged", &namespace_a9e1f27764c8fdfa::function_469529075965d8a7, target, undefined, undefined, "luna_frost_storm");
      }
    }
  }

  foreach(ai in level.var_b6784f7a5cfd99a3) {
    if(!isalive(ai) || ai.var_ce4d08748f6af2fa != #"frost") {
      continue;
    }

    if(ai val::get("disable_elemental_effect")) {
      continue;
    }

    if(distance2d(ai.origin, Storm.source.origin) > var_fba8bb022b9e781b.radius || abs(ai.origin[2] - Storm.source.origin[2]) > var_fba8bb022b9e781b.height * 0.5) {
      continue;
    }

    ai.var_6f3db760ef3e11d0 = gettime();

    if(!ai.var_8b15ef13e3dfbde4) {
      ai.var_8b15ef13e3dfbde4 = 1;
      var_35236e4fb58eb2e6 = ai.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
      ai zombie_utils::function_a8ce00e0448cb6f0(level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && (var_35236e4fb58eb2e6.var_3b9378c3de2beac9 == "super_sprint" || var_35236e4fb58eb2e6.var_3b9378c3de2beac9 == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && var_35236e4fb58eb2e6.var_3b9378c3de2beac9 == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && var_35236e4fb58eb2e6.var_3b9378c3de2beac9 == "sprint" ? "run" : var_35236e4fb58eb2e6.var_3b9378c3de2beac9, "aitype_default", 0);
      ai thread function_63d4442704c176f5();
    }
  }
}

function private function_63d4442704c176f5() {
  self notify(#"hash_b33465d9ee0f90b4");
  self endon(#"hash_b33465d9ee0f90b4");
  self endon(#"death");
  var_35236e4fb58eb2e6 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;

  while(true) {
    waitframe();

    if(utility::time_has_passed(self.var_6f3db760ef3e11d0, max(var_35236e4fb58eb2e6.var_f5a3c83d5d3d9596 * 2, 0.25))) {
      self.var_8b15ef13e3dfbde4 = 0;
      zombie_utils::function_a8ce00e0448cb6f0(level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && (var_35236e4fb58eb2e6.var_60930ceab02a469b == "super_sprint" || var_35236e4fb58eb2e6.var_60930ceab02a469b == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && var_35236e4fb58eb2e6.var_60930ceab02a469b == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && var_35236e4fb58eb2e6.var_60930ceab02a469b == "sprint" ? "run" : var_35236e4fb58eb2e6.var_60930ceab02a469b, "aitype_default", 0);
      return;
    }
  }
}

function private function_14161aa9687db72(params) {
  if(self.var_8b15ef13e3dfbde4) {
    var_5d08975e4bdff18b = clamp(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_b22e32a2379569a9, 0, 1);
    return (params.idamage * (1 - var_5d08975e4bdff18b));
  }

  return -1;
}

function private function_64f559b4dd120fcb(params) {
  if(params.var_5e5a2456deacd236 == "fire" || params.smeansofdeath == "MOD_FIRE" || params.smeansofdeath == "MOD_FIRE_BULLET" || params.smeansofdeath == "MOD_ELEMENTAL_FIRE") {
    utility::ent_flag_set("luna_fire_storm_immune");
    thread utility::delaythreadendon(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_b18523ede6daa5de, "luna_fire_storm_immune", &utility::ent_flag_clear, "luna_fire_storm_immune");
  }
}

function private function_4bd20e25c231f722(ai) {
  if(ai.var_368ce8ea173e338d) {
    return false;
  }

  if(ai utility::ent_flag("luna_fire_storm_immune")) {
    return false;
  }

  if(ai zombie_utils::function_bf1464d09f4e4b40()) {
    return false;
  }

  if(ai namespace_a2ac018b5e2d48d3::function_69bf142416af6da8()) {
    return false;
  }

  return true;
}