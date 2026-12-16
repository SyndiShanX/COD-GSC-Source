/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\ammomods\shatterblast.gsc
************************************************/

#using script_169d47bdecd29782;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\metabone;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;

#namespace shatterblast;

function private autoexec __init__system__() {
  system::register("shatterblast", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_a46dd36cea1a09cc();
}

function function_a46dd36cea1a09cc() {
  if(!level.var_63141d9a04f77f16) {
    return;
  }

  var_64ba81d5b4384c7b = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["shatterblast"];

  if(!isDefined(var_64ba81d5b4384c7b)) {
    return;
  }

  level._effect["shatterblast_explosion_effect"] = loadfxasset(var_64ba81d5b4384c7b.shatterblastvfx);
  level._effect["shatterblast_explosion_effect_100"] = loadfxasset("vfx_t10_gameplay_zm_weapons_perk_shatterblast_lvl0_explo_100_units");
  level endon(#"game_ended");
  utility::flag_wait("ammo_mods_ready");
  utility::flag_init("shatterblast_ready");
  procpercent = var_64ba81d5b4384c7b.procpercent ?? 0.3;
  var_a3e31d9c9d0c8ca6 = var_64ba81d5b4384c7b.var_9225566c1a61c6ca ?? 0.1;
  cooldownentity = var_64ba81d5b4384c7b.cooldownentity ?? 0;
  cooldownattacker = var_64ba81d5b4384c7b.cooldownattacker ?? 25;
  cooldownglobal = var_64ba81d5b4384c7b.cooldownglobal ?? 3;
  var_92c00cb857963986 = var_64ba81d5b4384c7b.occursondeath ?? 1;
  var_2d38a15555828531 = var_64ba81d5b4384c7b.var_2d38a15555828531 ?? "";
  var_1c73b60ea00808df = var_64ba81d5b4384c7b.var_1c73b60ea00808df ?? "";
  element = var_64ba81d5b4384c7b.element ?? "none";
  level.var_e8fe4c2e8b347bd1 = [];
  level.var_d676ceda69d5163f = [];
  level.var_b02e68faf5959223 = throttle::throttle_initialize("shatterblast_throttle", 1, level.framedurationseconds);
  ammo_mod::function_6375ba921e1ad6ed("shatterblast", var_64ba81d5b4384c7b.id ?? 5, procpercent, var_a3e31d9c9d0c8ca6, cooldownentity, cooldownattacker, cooldownglobal, var_92c00cb857963986, &function_d986400abd5a4a2b, var_2d38a15555828531, var_1c73b60ea00808df, &function_6e78681bfb8d88e1, element, &function_e1b004e594ad933a);
  utility::flag_set("shatterblast_ready");

  level thread function_21351bec52b7e74();
}

function function_35b212fc84fd06aa(func) {
  level.var_e8fe4c2e8b347bd1[level.var_e8fe4c2e8b347bd1.size] = func;
}

function function_3da4fc969dfb54bc(func) {
  level.var_d676ceda69d5163f[level.var_d676ceda69d5163f.size] = func;
}

function function_d986400abd5a4a2b(var_496ddc075f150eb2) {
  death = var_496ddc075f150eb2.death;
  attacker = var_496ddc075f150eb2.attacker;
  mod = var_496ddc075f150eb2.mod;
  sweapon = var_496ddc075f150eb2.sweapon;
  vpoint = var_496ddc075f150eb2.vpoint;
  shitloc = var_496ddc075f150eb2.shitloc;
  modelindex = var_496ddc075f150eb2.modelindex;
  attacker.var_e60310697abe19bd = 0;

  if(level.var_e8fe4c2e8b347bd1.size > 0) {
    foreach(var_511d306b51d343a2 in level.var_e8fe4c2e8b347bd1) {
      [[var_511d306b51d343a2]](death, attacker, mod, sweapon, vpoint, shitloc, modelindex);
    }

    return;
  }

  if(!isPlayer(attacker)) {
    return;
  }

  if(!function_aeab8824ff621976(attacker)) {
    return;
  }

  function_2160cd1e98996a4f(death, attacker, mod, sweapon, vpoint, shitloc, modelindex);
}

function function_e1b004e594ad933a(damage, attacker, sweapon) {
  if(utility::ent_flag("is_shatterblast_target")) {
    function_d239e21f192c3f19(damage, attacker);
  }
}

function function_2160cd1e98996a4f(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_9f3ca9dcada2e0ef = 0) {
  var_afb881460a65a72d = vpoint;

  if(isDefined(self.origin)) {
    var_afb881460a65a72d = (self.origin[0], self.origin[1], self.origin[2] + 48);
  }

  if(isPlayer(attacker) && function_88a7be98d80a32bb(attacker)) {
    playFX(utility::getfx("shatterblast_explosion_effect_100"), var_afb881460a65a72d);
  } else {
    playFX(utility::getfx("shatterblast_explosion_effect"), var_afb881460a65a72d);
  }

  thread shatterblast_explosion(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_9f3ca9dcada2e0ef);
}

function shatterblast_explosion(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_9f3ca9dcada2e0ef = 0, var_f4d6a76b9e4be123) {
  level endon(#"game_ended");
  attacker endon(#"disconnect");
  utility::ent_flag_set("is_shatterblast_target");
  var_88a7be98d80a32bb = !isPlayer(self) && isPlayer(attacker) && function_88a7be98d80a32bb(attacker);
  origin = vpoint;

  if(var_88a7be98d80a32bb) {
    radius = level.zombie_augments["shatterblast_big_game"].var_9d5c9b00b074a2e2 ?? 150;
  } else {
    radius = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["shatterblast"].var_d208127147eabcce ?? 128;
  }

  if(!var_9f3ca9dcada2e0ef) {
    if(isPlayer(attacker) && attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"shatterblast_blast_zone")) {
      radiuspercent = level.zombie_augments[#"shatterblast_blast_zone"].var_5384dca2e5e48914;
      var_1697cce140a58d4a = radius * radiuspercent;
      radius += var_1697cce140a58d4a;
    }
  }

  if(isPlayer(self) && var_f4d6a76b9e4be123) {
    origin = var_f4d6a76b9e4be123;
    callback::callback("shatterblast_explosion", {
      #radius: radius, #origin: origin, #target: "none", #attacker: self
    });
  } else {
    if(isDefined(self.origin)) {
      origin = (self.origin[0], self.origin[1], self.origin[2] + 48);
    }

    if(isPlayer(attacker)) {
      attacker callback::callback("shatterblast_explosion", {
        #radius: radius, #origin: origin, #target: self, #attacker: attacker
      });
    }
  }

  waitframe();
  var_b9ad913364a932a4 = getaiarrayinradius(origin, radius);
  var_734f3a5dd5c5c56d = 0;

  foreach(ai in var_b9ad913364a932a4) {
    if(attacker && utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
      if(!level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](attacker, ai)) {
        continue;
      }
    }

    if(!zombie_utils::function_bf1464d09f4e4b40()) {
      if(level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["shatterblast"].var_f2f6218d5f22d0a7) {
        ai thread function_70ac09dcfe415606(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, origin, level.var_b02e68faf5959223, var_9f3ca9dcada2e0ef);
      } else {
        ai shatterblast_damage(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, origin, var_9f3ca9dcada2e0ef);
      }

      var_734f3a5dd5c5c56d++;
    }
  }

  if(attacker && attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"shatterblast_blast_shield")) {
    var_12941877f8637641 = level.zombie_augments[#"shatterblast_blast_shield"].var_5393ae993f25f7a6 ?? 3;

    if(var_734f3a5dd5c5c56d >= var_12941877f8637641) {
      attacker callback::callback("shatterblast_begin_blast_shield");
    }
  }
}

function function_70ac09dcfe415606(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, damageorigin, throttle, var_9f3ca9dcada2e0ef) {
  ai = self;
  level endon(#"game_ended");
  attacker endon(#"disconnect");
  throttle::throttle_wait_in_queue(throttle, ai);

  if(isalive(ai)) {
    ai shatterblast_damage(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, damageorigin, var_9f3ca9dcada2e0ef);
  }
}

function shatterblast_damage(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, damageorigin, var_9f3ca9dcada2e0ef = 0) {
  var_2b5d1dc7ccc7c88 = 0;
  damageamount = 0;
  var_4bfd32ef07b4266b = 0;

  if(function_aeab8824ff621976(attacker)) {
    thread function_12a899cb891039c3(attacker, var_9f3ca9dcada2e0ef);
    var_2b5d1dc7ccc7c88 = float(level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["shatterblast"].var_a9ad3c62dfcc8a47 ?? 0.5);

    if(!var_9f3ca9dcada2e0ef) {
      if(isPlayer(attacker) && attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"shatterblast_blast_boost")) {
        var_893274c733117c9 = level.zombie_augments[#"shatterblast_blast_boost"].var_79bb112096d3c58e ?? 0.15;
        var_2b5d1dc7ccc7c88 += var_893274c733117c9;
      }
    }

    round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
    zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
    var_4bfd32ef07b4266b = int(zombie_base_health * var_2b5d1dc7ccc7c88);

    if(isPlayer(attacker) && function_88a7be98d80a32bb(attacker)) {
      var_60d3ffd7d2fed0ff = level.zombie_augments[#"shatterblast_big_game"].var_36a9717af2055687 ?? 0.5;
      var_4bfd32ef07b4266b += var_4bfd32ef07b4266b * var_60d3ffd7d2fed0ff;
    }

    if(var_4bfd32ef07b4266b > 0) {
      utility::ent_flag_set("shatterblast_damage");

      if(var_4bfd32ef07b4266b > self.health) {
        self.var_232e2d8941b0fabf = 1;
      }

      function_d239e21f192c3f19(var_4bfd32ef07b4266b, attacker);
      self dodamage(var_4bfd32ef07b4266b, damageorigin, attacker, attacker, "MOD_UNKNOWN", sweapon, shitloc, undefined, 1610678272);

      if(isalive(self)) {
        utility::ent_flag_clear("is_shatterblast_target");
        utility::ent_flag_clear("shatterblast_damage");

        if(!var_9f3ca9dcada2e0ef) {
          ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();

          if(isPlayer(attacker) && ai_tier == 1 && attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"shatterblast_blast_wave")) {
            zombie_knockdown::function_6fc167d4a3590991(vpoint);
          }
        }
      }

      if(!isalive(self) && attacker.var_e60310697abe19bd < 5 && !self.var_33df89471a965163) {
        function_9bcb6dd397e2bb95(attacker, damageorigin);
      }
    }
  }
}

function function_9bcb6dd397e2bb95(attacker, damageorigin) {
  self.var_33df89471a965163 = 1;

  if(!isDefined(damageorigin)) {
    damageorigin = attacker.origin;
  }

  var_24ed309d808c077a = self getcorpseentity();
  centerpoint = self getcentroid();
  v_dir = vectorNormalize(centerpoint - damageorigin);

  if(isDefined(var_24ed309d808c077a)) {
    var_12bed86b076c8833 = clamp(v_dir[0] * 5000, -8000, 8000);
    var_12bed76b076c8600 = clamp(v_dir[1] * 5000, -8000, 8000);
    var_12beda6b076c8c99 = clamp((v_dir[2] + 150) * 1500, 0, 4000);
    v_launch = (var_12bed86b076c8833, var_12bed76b076c8600, var_12beda6b076c8c99);
    right = anglestoright(v_launch);
    hitlocs = ["head", "left_arm_upper", "right_arm_upper", "left_leg_upper", "right_leg_upper"];
    index = randomintrange(0, hitlocs.size);
    var_24ed309d808c077a startragdollfromimpact(hitlocs[index], v_launch);
  }
}

function function_d239e21f192c3f19(damage, attacker) {
  var_de12d23103bcbf80 = utility::ent_flag("shatterblast_kill_scoreevent_awarded");
  var_508b8e476f4ac9a9 = self.health - damage < 1;

  if(!var_de12d23103bcbf80 && var_508b8e476f4ac9a9) {
    utility::ent_flag_set("shatterblast_kill_scoreevent_awarded");

    if(isPlayer(attacker)) {
      if(!isDefined(attacker.var_e60310697abe19bd)) {
        attacker.var_e60310697abe19bd = 0;
      }

      attacker.var_e60310697abe19bd++;
    }

    if(isPlayer(attacker) && attacker.var_e60310697abe19bd === 5) {
      attacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_hypergolic");
      thread function_923254e4da104d02(attacker);
    }

    self.var_e797f68de73ece4e = "_sblast";
  }
}

function private function_923254e4da104d02(attacker) {
  attacker endon(#"death_or_disconnect");
  waitframe();

  if(isPlayer(attacker) && isDefined(self)) {
    function_9bcb6dd397e2bb95(attacker);
  }
}

function function_aeab8824ff621976(attacker) {
  if(!isalive(self)) {
    return false;
  }

  if(self.team == attacker.team) {
    return false;
  }

  return true;
}

function function_6e78681bfb8d88e1() {
  if(level.ammo_mods["shatterblast"].var_619b827d8f50a2bf[self.basearchetype]) {
    return false;
  }

  if(isDefined(self.var_1e25d11456e53559)) {
    fail = [[self.var_1e25d11456e53559]]();

    if(!fail) {
      return false;
    }
  }

  foreach(var_511d306b51d343a2 in level.var_d676ceda69d5163f) {
    if(![[var_511d306b51d343a2]]()) {
      return false;
    }
  }

  return true;
}

function function_47b7627b81333e5c(shitloc, vpoint) {
  if(!isalive(self)) {
    return;
  }

  metabone_name = metabone::function_ddf2fd7b79c9d5b5(shitloc);

  if(!isDefined(metabone_name)) {
    metabone_name = metabone::function_2d9c443204521c97(vpoint);
  }

  if(metabone::function_30716bbed991d974(metabone_name)) {
    metabone::destroy_metabone(metabone_name);
  }
}

function function_12a899cb891039c3(eattacker, var_9f3ca9dcada2e0ef = 0) {
  self endon(#"death");

  if(!isDefined(self.metabones)) {
    return;
  }

  ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();

  if(!(ai_tier == 1 || ai_tier == 2)) {
    return;
  }

  attacker_origin = eattacker.origin;
  victim_origin = self.origin;
  center_point = self getcentroid();
  utility::ent_flag_init("shatterblast_damaged_armor");
  utility::ent_flag_set("shatterblast_damaged_armor");
  var_1ecb7066687d9062 = 0;

  foreach(var_690c89bce69046c5, metabone in self.metabones.info) {
    if(!metabone.is_active) {
      continue;
    }

    if(metabone::is_metabone_destroyed(var_690c89bce69046c5)) {
      continue;
    }

    if(!metabone::function_30716bbed991d974(var_690c89bce69046c5)) {
      continue;
    }

    metabone::destroy_metabone(var_690c89bce69046c5, eattacker, eattacker);
    var_1ecb7066687d9062++;
  }

  if(var_1ecb7066687d9062 > 0) {
    sparams = spawnStruct();
    sparams.eattacker = eattacker;
    sparams.var_1ecb7066687d9062 = var_1ecb7066687d9062;
    sparams.var_9f3ca9dcada2e0ef = var_9f3ca9dcada2e0ef;
    callback::callback("shatterblast_destroyed_armor", sparams);
  }

  waitframe();
  waitframe();
  utility::ent_flag_clear("shatterblast_damaged_armor");

  if(isDefined(attacker_origin) && isDefined(victim_origin) && isDefined(center_point)) {
    var_d27c0536fb4f01c9 = victim_origin - attacker_origin;
    var_d27c0536fb4f01c9 = vectorNormalize(var_d27c0536fb4f01c9);
    var_d27c0536fb4f01c9 *= 100;
    function_df0d7efb44b35968(center_point, 128, 128, var_d27c0536fb4f01c9);
  }
}

function private function_88a7be98d80a32bb(attacker) {
  ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();
  var_5f7b7d57ebbd7e6 = ai_tier == 3;
  var_17551b58c393ec01 = var_5f7b7d57ebbd7e6 && attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"shatterblast_big_game");
  return var_17551b58c393ec01;
}

function function_a96bb3b4313c2771() {
  foreach(player in level.players) {
    currentweapon = player getcurrentweapon();
    player ammo_mod::add_ammo_mod_to_weapon(currentweapon, "<dev string:x24>");
    player iprintlnbold("<dev string:x31>");
  }
}

function function_21351bec52b7e74() {
  devgui::function_9082edeb5db93280("<dev string:x4c>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5d>", "<dev string:x70>", &function_a96bb3b4313c2771, 0);
  devgui::function_77df7fe7dd273e10();
}

# /