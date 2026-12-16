/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5318bf47136c0e25.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_16ea1b94f0f381b3;
#using scripts\common\status_effects\effect_stun.gsc;
#using scripts\mp\ammomods\deadwire.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zombie_augments;

function private autoexec __init__system__() {
  system::register(#"hash_4b051ce6bf0af9b7", undefined, &function_eb72b50bbe92c2af, undefined);
}

function function_eb72b50bbe92c2af() {
  if(!level.var_1dff0459b58198e9) {
    return;
  }

  var_d026fba7f85341e1 = level.zombie_augments[#"deadwire_chain_lightning"].var_9c428a695fb1a65c;

  if(isDefined(var_d026fba7f85341e1)) {
    level._effect["chain_lightning_bolt"] = loadfxasset(var_d026fba7f85341e1);
  }

  var_7c40a68298c33660 = level.zombie_augments[#"deadwire_lightning_strike"].var_9c428a695fb1a65c;

  if(isDefined(var_7c40a68298c33660)) {
    level._effect["lightning_strike"] = loadfxasset(var_7c40a68298c33660);
  }

  if(!isDefined(level.var_f8783cc01e00d64d)) {
    content = ["physicscontents_edge", "physicscontents_glass", "physicscontents_water", "physicscontents_missileclip", "physicscontents_item", "physicscontents_itemclip", "physicscontents_clipshot", "physicscontents_characterproxy", "physicscontents_playerclip"];
    level.var_f8783cc01e00d64d = physics_createcontents(content);
  }

  callback::add("deadwire_stunned", &function_27165913099fc21f);
  callback::add("deadwire_end", &function_cc2e4f1ae8750909);
  callback::add("deadwire_orb_end", &function_3a4796fe627a2bf7);
  callback::add("deadwire_orb_created", &function_9a445348434ae6ce);
  utility::registersharedfunc(#"zm", #"hash_e0b1c7d4bf83c32e", &function_cfb479748ffdedc9);
}

function private function_9a445348434ae6ce(params) {
  if(isPlayer(params.attacker)) {
    thread function_4938a76e567318f8(params);
  }

  if(isPlayer(params.attacker) && params.attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"deadwire_ball_lightning")) {
    thread function_f7a08427ba643bd2(params.attacker, params.zombie, params.vpoint);
  }
}

function private function_f7a08427ba643bd2(player, zombie, vpoint) {
  self endon(#"death");

  if(isDefined(zombie)) {
    dir = zombie.origin - player.origin;
  } else if(isDefined(vpoint)) {
    dir = vpoint - player getcentroid();
  } else {
    dir = self.origin - player.origin;
  }

  groundpos = getgroundposition(self.origin, 1);
  groundpos = (groundpos[0], groundpos[1], groundpos[2] + 64);
  self.origin = groundpos;
  dir = vectorNormalize(dir);
  dir = (dir[0], dir[1], 0);
  var_393ecb60eb119a92 = gettime();

  while(isDefined(self)) {
    cur_time = gettime();
    delta_time = cur_time - var_393ecb60eb119a92;

    if(delta_time > 0) {
      var_393ecb60eb119a92 = cur_time;
      nextpos = self.origin + dir * 30 / delta_time;
      var_ab26527ca6237708 = getaiarray();
      var_8aacec21e2897264 = getEntArray("deadwire_orb", "targetname");
      ignoreents = arraycombine(var_8aacec21e2897264, var_ab26527ca6237708);
      ignoreents = arraycombine(level.players, ignoreents);
      traceresults = trace::sphere_trace(nextpos, nextpos, 16, ignoreents, level.var_f8783cc01e00d64d, undefined, 1);

      if(traceresults["fraction"] < 1) {
        impactnormal = (traceresults["normal"] ?? dir) * 1.57;

        if(impactnormal[2] <= 0) {
          var_8182dcf9669b382e = dir - 2 * vectordot(dir, impactnormal) * impactnormal;
          var_8182dcf9669b382e = vectorNormalize(var_8182dcf9669b382e);
          dir = var_8182dcf9669b382e;
        } else {
          dir *= -1;
        }

        self.origin += dir * 30 / delta_time;
      } else {
        self.origin += dir * 30 / delta_time;
      }
    }

    waitframe();
  }
}

function function_4938a76e567318f8(params) {
  if(params.var_2712320395f4ae2 || params.attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"deadwire_chain_lightning")) {
    function_84353587f9c6f54c(params);
  }
}

function private function_27165913099fc21f(params) {
  if(!isPlayer(params.attacker)) {
    return;
  }

  if(!isalive(self)) {
    return;
  }

  if(params.var_9f3ca9dcada2e0ef) {
    return;
  }

  if(params.attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"hash_20438e41b7109065")) {
    function_5032dad5ac97b7a4(params.death, params.attacker, params.mod, params.sweapon, params.vpoint, params.shitloc, params.modelindex);
  }

  if(params.attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"deadwire_lightning_strike")) {
    function_cfb479748ffdedc9(params);
  }
}

function private function_cfb479748ffdedc9(params) {
  level endon(#"game_ended");

  if(!isPlayer(params.attacker) || !isDefined(self)) {
    return;
  }

  if(!isDefined(level.var_424bd41014fd7334)) {
    level.var_424bd41014fd7334 = throttle::throttle_initialize("deadwire_lightning_strike", 1, level.framedurationseconds);
  }

  player = params.attacker;
  var_788dabeb0e0fd453 = spawnscriptable("ammomod_proc_deadwire_lightning_strike", self.origin);
  playsoundatpos(self.origin + (0, 0, 75), #"hash_f55d02ed9cf27f90");
  radius = level.zombie_augments[#"deadwire_lightning_strike"].var_901a5f8724e17b24 ?? 500;
  zombies = getaiarrayinradius(self.origin, radius);
  var_9b6b45a8209e52b8 = level.gametypebundle.var_e039e3d3a8e46ee6 ?? "health_zombie_base";
  roundnumber = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
  var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_bb9b98eb7368a15a(var_9b6b45a8209e52b8, roundnumber);
  var_acc753cf42a616aa = level.zombie_augments[#"deadwire_lightning_strike"].var_960a7c304b01eb3d ?? 0.2;
  var_12f063abe7d4b368 = level.zombie_augments[#"deadwire_lightning_strike"].var_db25e7202fb3bb57 ?? 0.1;
  var_2d89c0b635f98795 = int(var_1a1c333cb875e7e1 * var_acc753cf42a616aa);
  var_e21158bb604c43db = int(var_1a1c333cb875e7e1 * var_12f063abe7d4b368);
  stunduration = level.zombie_augments[#"deadwire_lightning_strike"].var_83dd17a5fc6725eb ?? 2;

  if(params.attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"deadwire_extension")) {
    stunduration += stunduration * (level.zombie_augments[#"deadwire_extension"].var_884fee97f4c95bc7 ?? 0.5);
  }

  if(params.attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"deadwire_damage_boost")) {
    var_2d89c0b635f98795 += int(var_2d89c0b635f98795 * (level.zombie_augments[#"deadwire_damage_boost"].var_e3d0eb79fd6fe167 ?? 0.1));
    var_e21158bb604c43db += int(var_e21158bb604c43db * (level.zombie_augments[#"deadwire_damage_boost"].var_e3d0eb79fd6fe167 ?? 0.1));
  }

  nearbyplayers = getplayersinradius(self.origin, 500);

  foreach(nearbyplayer in nearbyplayers) {
    nearbyplayer playRumbleOnEntity("damage_light");
    nearbyplayer earthquakeforplayer(0.5, 0.75, self.origin, 500);
  }

  foreach(zombie in zombies) {
    if(!isalive(zombie) || zombie.team == player.team || isDefined(zombie.takedamage) && !zombie.takedamage) {
      continue;
    }

    if(player && utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
      if(!level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](player, zombie)) {
        continue;
      }
    }

    if(!zombie.magic_bullet_shield && !zombie.damageshield) {
      var_1b93e63d065af3a3 = zombie namespace_56c17948148b183f::function_feef09f91455fd5a();
      zombie deadwire::function_7d2ed88e3e2bee8d(var_2d89c0b635f98795);
      zombie dodamage(var_2d89c0b635f98795, zombie.origin, player, player, "MOD_ELEMENTAL_ELEC", params.sweapon, undefined, undefined, 536936448);
      var_c6c7e49bbf95d83d = 0;

      if(var_2d89c0b635f98795 >= zombie.health) {
        var_c6c7e49bbf95d83d = 1;
      }

      if((var_1b93e63d065af3a3 == 1 || var_1b93e63d065af3a3 == 2) && !zombie utility::ent_flag("deadwire_stunned") && !zombie function_c0b6ac82b2e6239() && isalive(zombie) && zombie.health > 0 && !var_c6c7e49bbf95d83d) {
        zombie namespace_f4f7019540228268::stun("deadwire_lightning_strike", stunduration, player, undefined, undefined, "electrical");
        zombie utility::ent_flag_set("deadwire_stunned");
        zombie thread function_7b6b195e638c4192(var_e21158bb604c43db, player, params.sweapon);
        zombie thread function_1e0814637a0379c9();
      }
    }

    throttle::throttle_wait_in_queue(level.var_424bd41014fd7334, player);
  }

  wait 1;

  if(isDefined(var_788dabeb0e0fd453)) {
    var_788dabeb0e0fd453 freescriptable();
  }
}

function private function_1e0814637a0379c9() {
  self endon(#"death");
  deadwire::function_b63bfe497fdd29a5();
  callback::callback("shocked");

  while(function_c0b6ac82b2e6239()) {
    waitframe();
  }

  deadwire::function_6c9041f038ca75a5();
  callback::callback("shocked_end");
}

function private function_7b6b195e638c4192(var_e21158bb604c43db, player, sweapon) {
  self endon(#"death");

  while(isalive(self) && function_c0b6ac82b2e6239() && !self.magic_bullet_shield && !self.damageshield) {
    deadwire::function_7d2ed88e3e2bee8d(var_e21158bb604c43db);
    self dodamage(var_e21158bb604c43db, self.origin, player, player, "MOD_ELEMENTAL_ELEC", sweapon, undefined, undefined, 536936448);
    wait 1;
  }

  utility::ent_flag_clear("deadwire_stunned");
}

function function_84353587f9c6f54c(params) {
  self endon(#"death");

  if(!isai(params.zombie)) {
    return;
  }

  zombie = params.zombie;

  if(zombie.var_6b869a91288da75f) {
    zombie.var_6b869a91288da75f = 0;
    return;
  }

  enemyai = getaiarrayinradius(self.origin, level.zombie_augments[#"deadwire_chain_lightning"].var_871b4e2b1d59c826 ?? 256);

  foreach(enemy in enemyai) {
    if(!isalive(enemy) || enemy.team == self.owner.team || isDefined(enemy.takedamage) && !enemy.takedamage) {
      continue;
    }

    if(self.owner && utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
      if(!level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](self.owner, enemy)) {
        continue;
      }
    }

    if(!enemy utility::ent_flag("deadwire_stunned") && enemy != zombie && !enemy zombie_utils::function_bf1464d09f4e4b40()) {
      var_e2df0ee6ef993eb = enemy;
      break;
    }
  }

  var_73f48f1e926fe99e = level.zombie_augments[#"deadwire_chain_lightning"].var_ccaa993412c0d42f ?? 3;
  var_3587e6e19cab6a7a = zombie;
  var_3abb9f22b65c2916 = self;
  var_7b1280ad4bfc2a01 = self.origin;

  for(i = 0; i < var_73f48f1e926fe99e; i++) {
    if(isDefined(var_e2df0ee6ef993eb)) {
      start_point = var_7b1280ad4bfc2a01;

      if(isalive(var_3587e6e19cab6a7a)) {
        start_point = var_3587e6e19cab6a7a gettagorigin("j_spine4", 1) ?? var_7b1280ad4bfc2a01;
      }

      var_3587e6e19cab6a7a = var_e2df0ee6ef993eb;
      var_3abb9f22b65c2916 = var_e2df0ee6ef993eb;
      var_7b1280ad4bfc2a01 = var_e2df0ee6ef993eb.origin;
      var_3abb9f22b65c2916 thread function_94dda606b4a69149(start_point, var_e2df0ee6ef993eb, 0.15);
      var_3abb9f22b65c2916 waittill(#"hash_db96ceadb4c31a63");

      if(isalive(var_e2df0ee6ef993eb)) {
        var_e2df0ee6ef993eb.var_6b869a91288da75f = 1;
        var_e2df0ee6ef993eb.var_e137d49f289f0726 = level.zombie_augments[#"deadwire_chain_lightning"].var_141b0936f3a11396 ?? 0.5;

        if(params.var_9f3ca9dcada2e0ef) {
          var_e2df0ee6ef993eb deadwire::function_97d4335963cfad58(params.death, params.attacker, params.mod, params.sweapon, params.vpoint, params.shitloc, params.modelindex, params.var_2712320395f4ae2);
        } else {
          var_496ddc075f150eb2 = {
            #modelindex: params.modelindex, #shitloc: params.shitloc, #vpoint: params.vpoint, #sweapon: params.sweapon, #mod: params.mod, #attacker: params.attacker, #death: params.death
          };
          var_e2df0ee6ef993eb deadwire::function_da9e946cbc502a41(var_496ddc075f150eb2);
        }

        if(isDefined(var_e2df0ee6ef993eb.var_a185a4690f0742be)) {
          var_3abb9f22b65c2916 = var_e2df0ee6ef993eb.var_a185a4690f0742be;
        }
      }
    }

    enemyai = getaiarrayinradius(var_7b1280ad4bfc2a01, level.zombie_augments[#"deadwire_chain_lightning"].var_871b4e2b1d59c826 ?? 256);

    foreach(enemy in enemyai) {
      if(!isalive(enemy) || enemy.team == self.owner.team || isDefined(enemy.takedamage) && !enemy.takedamage) {
        continue;
      }

      if(!enemy utility::ent_flag("deadwire_stunned") && enemy != var_e2df0ee6ef993eb && !enemy zombie_utils::function_bf1464d09f4e4b40()) {
        var_e2df0ee6ef993eb = enemy;
        break;
      }
    }

    wait 0.2;
  }
}

function function_94dda606b4a69149(start_point, ai_target, arc_travel_time) {
  end_point = function_6e9b2982148bc1a2(ai_target);

  if(!isDefined(end_point)) {
    self notify(#"hash_db96ceadb4c31a63");
    return;
  }

  var_a542a8f69a73e0fa = utility::spawn_tag_origin(start_point);
  var_a542a8f69a73e0fa show();
  bolt_fx = "chain_lightning_bolt";

  if(isDefined(level._effect[bolt_fx])) {
    fx = playFXOnTag(level._effect[bolt_fx], var_a542a8f69a73e0fa, "tag_origin");
  }

  while(distance2d(var_a542a8f69a73e0fa.origin, end_point) > 30) {
    var_a542a8f69a73e0fa moveTo(end_point, 0.15);
    var_a542a8f69a73e0fa waittill(#"movedone");

    if(isalive(ai_target)) {
      end_point = function_6e9b2982148bc1a2(ai_target);
    } else {
      break;
    }

    wait 0.5;
  }

  self notify(#"hash_db96ceadb4c31a63");
  var_a542a8f69a73e0fa delete();
}

function function_6e9b2982148bc1a2(ai_target) {
  end_point = ai_target gettagorigin("j_spine4", 1);

  if(!isDefined(end_point)) {
    end_point = ai_target.origin;
  }

  return end_point;
}

function private function_5032dad5ac97b7a4(death, attacker, mod, sweapon, vpoint, shitloc, modelindex) {
  self endon(#"death");
  var_65614d559662e52e = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["deadwire"].var_d208127147eabcce ?? 128;
  var_d67a8371ebe34343 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["deadwire"].var_51d66b79243599fd ?? 0.01;
  var_64c3057772e890e3 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["deadwire"].var_1f56a5bf31d3ae89 ?? 0.005;
  var_45b783e266e7e358 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["deadwire"].var_a9ad3c62dfcc8a47 ?? 0.05;
  var_ea1307f000be7508 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["deadwire"].var_9372fcf1a8535a8 ?? 0.2;
  var_dbc8e7e019acc253 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["deadwire"].var_6190324ede7a1773 ?? 0.025;
  var_15cd55f25d8be271 = self.team;

  while(gettime() < self.var_999598dcc2589801) {
    playFXOnTag(utility::getfx("vfx_perk_dw_aoe_exp"), self, "j_spine4");
    var_e5f8ff6069bd05f1 = getaiarrayinradius(self.origin, var_65614d559662e52e);

    foreach(zombie in var_e5f8ff6069bd05f1) {
      if(!isalive(zombie) || zombie.team != var_15cd55f25d8be271) {
        continue;
      }

      var_1b93e63d065af3a3 = zombie namespace_56c17948148b183f::function_feef09f91455fd5a();

      if(var_1b93e63d065af3a3 == 2) {
        var_be54cac8928065d0 = int(zombie.maxhealth * var_d67a8371ebe34343);
      } else if(var_1b93e63d065af3a3 == 3) {
        var_be54cac8928065d0 = int(zombie.maxhealth * var_64c3057772e890e3);
      } else if(isDefined(zombie.subclass) && issubstr(zombie.subclass, "warlord")) {
        var_be54cac8928065d0 = int(zombie.maxhealth * var_64c3057772e890e3);
      } else {
        var_be54cac8928065d0 = int(zombie.maxhealth * var_45b783e266e7e358);
      }

      if(attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"deadwire_damage_boost")) {
        var_be54cac8928065d0 += int(var_be54cac8928065d0 * (level.zombie_augments[#"deadwire_damage_boost"].var_e3d0eb79fd6fe167 ?? 0.1));
      }

      zombie val::set("deadwire", "pain", 0);

      if(!zombie.magic_bullet_shield && !zombie.damageshield) {
        zombie deadwire::function_7d2ed88e3e2bee8d(var_be54cac8928065d0);
        zombie dodamage(var_be54cac8928065d0, zombie.origin, attacker, attacker, "MOD_ELEMENTAL_ELEC", sweapon, "none", undefined, 536936448);
      }

      zombie val::reset("deadwire", "pain");
    }

    throttle::throttle_wait_in_queue(level.var_9a52e467395c0c0e, self);
  }

  params = spawnStruct();
  params.attacker = attacker;
  callback::callback("shocked_end", params);
}

function private function_3a4796fe627a2bf7(params) {
  if(isPlayer(params.attacker) && !self.var_3459569f97557c2f && params.attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"deadwire_aftershock")) {
    var_eac70aafdbc51fed = level.zombie_augments[#"deadwire_aftershock"].var_eac70aafdbc51fed ?? 0.33;
    var_eac70aafdbc51fed *= 100;
    var_d87d6fb54f9e98df = level.zombie_augments[#"deadwire_aftershock"].var_d87d6fb54f9e98df ?? 3;
    var_65614d559662e52e = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["deadwire"].var_d208127147eabcce ?? 128;
    zombies = getaiarrayinradius(self.origin, var_65614d559662e52e);

    if(!isDefined(self.var_ee00edcef2cc5df1)) {
      self.var_ee00edcef2cc5df1 = 0;
    }

    if(self.var_ee00edcef2cc5df1 < var_d87d6fb54f9e98df) {
      foreach(zombie in zombies) {
        if(params.attacker && utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
          if(!level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](params.attacker, zombie)) {
            continue;
          }
        }

        if(utility::percent_chance(var_eac70aafdbc51fed) && !zombie zombie_utils::function_bf1464d09f4e4b40() && zombie.team != params.attacker.team) {
          self.var_ee00edcef2cc5df1++;
          var_496ddc075f150eb2 = {
            #var_3459569f97557c2f: 1, #modelindex: undefined, #shitloc: "none", #vpoint: zombie.origin, #sweapon: "<explicitweaponnone>", #mod: "MOD_ELEMENTAL_ELEC", #attacker: params.attacker, #death: params.death
          };
          zombie thread deadwire::function_da9e946cbc502a41(var_496ddc075f150eb2);
          break;
        }
      }
    }
  }
}

function private function_cc2e4f1ae8750909(params) {
  if(!isalive(self)) {
    return;
  }

  if(isDefined(self.var_e137d49f289f0726)) {
    self.var_e137d49f289f0726 = undefined;
  }
}

function private function_c0b6ac82b2e6239() {
  if(self.type == "zombie") {
    return zombie_stun::is_stunned();
  }

  return gettime() < self._blackboard.shockedendtime;
}