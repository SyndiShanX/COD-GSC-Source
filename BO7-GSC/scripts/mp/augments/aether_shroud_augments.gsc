/**********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\augments\aether_shroud_augments.gsc
**********************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\common\field_upgrades\field_upgrades_aether_shroud.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_762e73cd6088bff;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\gametypes\common;
#using scripts\mp\outofbounds;
#using scripts\mp\supers;
#using scripts\mp\weapons;

#namespace namespace_c9d6c214057bd83a;

function private autoexec __init__system__() {
  system::register(#"hash_5c83dd815e348405", undefined, &function_b6040f3ff3555b9d, undefined);
}

function function_b6040f3ff3555b9d() {
  if(!level.var_1dff0459b58198e9) {
    return;
  }

  level._effect["aether_shroud_teleport"] = loadfxasset("vfx_t10_gameplay_zm_ai_aether_shroud_quickmove");
  callback::add(#"player_connect", &function_d683e59d349a267);
  callback::add(#"on_ai_killed", &function_39000a8ac04a6b77);
  callback::add(#"player_disconnect", &function_70e0b61acc98bd45);
  zombie_utils::function_dfae6a5bd222c586(&function_cdb581edad8e148f);
  utility::registersharedfunc(#"aether_shroud", #"hash_1273deb22f1e3ca2", &function_26955fb0cb56b2a9);
  utility::registersharedfunc(#"aether_shroud", #"hash_e34f2d0d3f7de38f", &function_cf4dc7376f7f1a44);
  namespace_990f4bbf2f40eb8a::function_fc2c22d3c418e1c4(undefined, undefined, "aether_shroud_teleport_exclude_volume");

  if(isDefined(level.zombie_augments[#"aether_shroud_afterimage"])) {
    var_2849d1231115e2d6 = level.zombie_augments[#"aether_shroud_afterimage"].var_9c428a695fb1a65c;

    if(isDefined(var_2849d1231115e2d6)) {
      level._effect["aether_shroud_afterimage_fx"] = loadfxasset(var_2849d1231115e2d6);
    }
  }

  if(!isDefined(level.var_db9bfced1ac2187f)) {
    content = ["physicscontents_edge", "physicscontents_glass", "physicscontents_water", "physicscontents_missileclip", "physicscontents_item", "physicscontents_vehicleclip", "physicscontents_itemclip", "physicscontents_clipshot", "physicscontents_characterproxy", "physicscontents_playerclip", "physicscontents_vehicle"];
    level.var_db9bfced1ac2187f = physics_createcontents(content);
  }
}

function function_26955fb0cb56b2a9(var_36d111777242349b) {
  if(!isDefined(level.var_9b4c25e805ef1d13)) {
    level.var_9b4c25e805ef1d13 = [];
  }

  level.var_9b4c25e805ef1d13 = arraycombine(level.var_9b4c25e805ef1d13, var_36d111777242349b);
}

function function_cf4dc7376f7f1a44(var_36d111777242349b) {
  if(!isDefined(level.var_9b4c25e805ef1d13)) {
    level.var_9b4c25e805ef1d13 = [];
  }

  foreach(index, zone_name in var_36d111777242349b) {
    if(arraycontains(level.var_9b4c25e805ef1d13, zone_name)) {
      level.var_9b4c25e805ef1d13[index] = undefined;

      if(isint(index)) {
        function_cdc669dbc8ea2101(level.var_9b4c25e805ef1d13);
      }
    }
  }
}

function function_70e0b61acc98bd45(params) {
  if(utility::ent_flag("aether_shroud_in_use") && function_cc279e012ff064d8(#"aether_shroud_group_shroud")) {
    n_radius = level.zombie_augments[#"aether_shroud_taken"].var_d0066831520586e2 ?? 512;
    n_radius *= n_radius;

    foreach(player in level.players) {
      if(self == player) {
        continue;
      }

      if(self.team != player.team) {
        continue;
      }

      if(player utility::ent_flag("aether_shroud_in_use")) {
        continue;
      }

      if(distance2dsquared(player.origin, self.origin) < n_radius) {
        var_2c7685b112620c59 = 1;

        if(player.var_568623dc77af5450) {
          foreach(other_player in level.players) {
            if(player == other_player || other_player.team != self.team) {
              continue;
            }

            if(distance2dsquared(player.origin, other_player.origin) < n_radius && other_player utility::ent_flag("aether_shroud_in_use") && other_player function_cc279e012ff064d8(#"aether_shroud_group_shroud")) {
              var_2c7685b112620c59 = 0;
              break;
            }
          }
        }

        if(var_2c7685b112620c59) {
          player val::reset("aether_shroud_group_shroud", "ignoreme");
          player.var_568623dc77af5450 = undefined;
          player namespace_990f4bbf2f40eb8a::function_a77d049ba5227e1f();
          player callback::callback("aether_shroud_group_remove", {
            #player: player
          });

          if(!player.var_1136ead1ffb2b240) {
            player notify(#"end_aether_shroud");
          }
        }
      }
    }
  }
}

function function_d683e59d349a267(sparams) {
  callback::add("aether_shroud_started", &function_4f5b04ef9255ff9f);
  callback::add("aether_shroud_ended", &function_40903914617b36ca);
}

function function_4f5b04ef9255ff9f(sparams) {
  if(function_cc279e012ff064d8(#"aether_shroud_aether_dash")) {
    thread aether_shroud_teleport();
  }

  if(function_cc279e012ff064d8(#"aether_shroud_taken")) {
    thread function_8f6828f25223fcf();
    thread function_f7b21b4e7d877e53();
  }

  if(function_cc279e012ff064d8(#"aether_shroud_group_shroud")) {
    thread aether_shroud_group_shroud();
  }

  if(function_cc279e012ff064d8(#"aether_shroud_shadow_blade")) {
    if(isDefined(self.var_cc1262e66dbb1c79)) {
      self.var_e128bf4e7e72ad92 = self getcurrentweapon();
      self.var_47becf40f7dbb431 = 0;
      self switchtoweaponimmediate(self.var_cc1262e66dbb1c79);
      val::set("aether_shroud_shadow_blade", "weapon_switch", 0);

      if(function_cc279e012ff064d8(#"aether_shroud_shadow_blade") && !utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_m_mod", #"m_mod_faster_melee")) {
        perk::giveperk("specialty_fastermelee");
      }

      thread function_48b8aa69cf868c45();
    }
  }

  if(function_cc279e012ff064d8(#"aether_shroud_otherworldly_reload")) {
    var_120b9d0a64d3eb60 = 0.2;
    currentweapon = self getcurrentweapon();
    var_e7fbfc2875d4ef21 = weaponclipsize(currentweapon);
    var_482e9999b75ed3d8 = istrue(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_z_mod", #"z_mod_pack_mule"));
    var_1d280e09faabad5b = utility::get_max_stock_ammo(currentweapon, var_482e9999b75ed3d8);
    var_7ee2cd26e86a1ceb = weapon::iswonderweapon(currentweapon);

    if(var_7ee2cd26e86a1ceb) {
      var_120b9d0a64d3eb60 = 0.2;
    }

    if(currentweapon.reloaddisabled) {
      var_e7fbfc2875d4ef21 = weaponclipsize(currentweapon);
      var_120b9d0a64d3eb60 = 0.2;
      new_amount = int(min(self getweaponammoclip(currentweapon) + var_e7fbfc2875d4ef21 * var_120b9d0a64d3eb60, var_e7fbfc2875d4ef21));
      self setweaponammoclip(currentweapon, new_amount);
    } else {
      maxammo = var_e7fbfc2875d4ef21 + var_1d280e09faabad5b;
      var_bdc8dd5df33ebf9d = self getweaponammoclip(currentweapon);
      var_24a260af7d55ca7 = self getweaponammostock(currentweapon);

      if(maxammo == 0) {
        if(!currentweapon.ismelee && var_bdc8dd5df33ebf9d < currentweapon.clipsize) {
          new_amount = var_bdc8dd5df33ebf9d + max(1, maxammo * var_120b9d0a64d3eb60);
          new_amount = min(new_amount, var_e7fbfc2875d4ef21);
          self setweaponammoclip(currentweapon, int(new_amount));
        }
      } else {
        var_214465b829b6e892 = max(1, maxammo * var_120b9d0a64d3eb60);
        var_214465b829b6e892 = max(var_214465b829b6e892, var_bdc8dd5df33ebf9d);
        var_94d4d4ee80644599 = abs(var_e7fbfc2875d4ef21 - var_bdc8dd5df33ebf9d);
        var_116769b3c270cd5c = var_214465b829b6e892 > var_94d4d4ee80644599 ? var_214465b829b6e892 - var_94d4d4ee80644599 : 0;
        self setweaponammoclip(currentweapon, int(min(var_bdc8dd5df33ebf9d + var_214465b829b6e892, var_e7fbfc2875d4ef21)));
        self setweaponammostock(currentweapon, int(min(var_24a260af7d55ca7 + var_116769b3c270cd5c, var_1d280e09faabad5b)));
      }
    }
  }

  if(function_cc279e012ff064d8(#"aether_shroud_afterimage")) {
    thread function_3ef7dfb91d9bc704();
  }
}

function private function_b35a83dbab9c07c6() {
  if(!isDefined(level.var_5bf75935e0906b72)) {
    level.var_5bf75935e0906b72 = [];
  }

  player = self;

  if(isDefined(player.var_11a8ef77fa83ab5c)) {
    player.var_11a8ef77fa83ab5c function_3d49312028a8aacd();
  }

  forward = vectorNormalize(anglesToForward(self.angles));
  forward *= 64;
  spawnorigin = self.origin + forward;

  if(!utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", spawnorigin)) {
    left = vectorNormalize(anglestoleft(self.angles));
    left *= 64;
    spawnorigin = self.origin + left;
  }

  if(!utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", spawnorigin)) {
    right = vectorNormalize(anglestoright(self.angles));
    right *= 64;
    spawnorigin = self.origin + right;
  }

  if(!utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", spawnorigin)) {
    behind = vectorNormalize(anglesToForward(self.angles));
    behind *= -1;
    behind *= 64;
    spawnorigin = self.origin + behind;
  }

  if(!utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", spawnorigin)) {
    spawnorigin = self.origin;
  }

  var_e37decb7880dc140 = getclosestpointonnavmesh(spawnorigin);
  var_e37decb7880dc140 = getgroundposition(var_e37decb7880dc140, 1);
  offset = (0, 0, 0);
  var_e37decb7880dc140 += offset;
  player.var_11a8ef77fa83ab5c = spawn("script_model", var_e37decb7880dc140);
  player.var_11a8ef77fa83ab5c function_ce21f4102d5d17f6(player.operatorcustomization.skinref, "super_combat_hologram_aether_shadow_clone");
  player.var_11a8ef77fa83ab5c.team = player.team;
  player.var_11a8ef77fa83ab5c.owner = player;
  player.var_11a8ef77fa83ab5c setentityowner(player);
  player.var_11a8ef77fa83ab5c setotherent(player);
  player.var_11a8ef77fa83ab5c.angles = player.angles;
  player.var_11a8ef77fa83ab5c scriptmodelplayanim("mp_stand_melee_hit_01_me_fists", "combatHolo_notify");
  player.var_11a8ef77fa83ab5c.spawnedtype = 0;
  player.var_11a8ef77fa83ab5c setscriptablepartstate(#"fx", #"on");
  level.var_5bf75935e0906b72 = function_46f9072493651dc9(level.var_5bf75935e0906b72);
  level.var_5bf75935e0906b72[level.var_5bf75935e0906b72.size] = player.var_11a8ef77fa83ab5c;
}

function function_40903914617b36ca(sparams) {
  foreach(player in level.players) {
    if(self.team != player.team) {
      continue;
    }

    player val::reset("aether_shroud_group_shroud", "ignoreme");

    if(player.var_568623dc77af5450) {
      player.var_568623dc77af5450 = undefined;
      player namespace_990f4bbf2f40eb8a::function_a77d049ba5227e1f();

      if(!player.var_1136ead1ffb2b240) {
        player notify(#"end_aether_shroud");
      }
    }
  }

  if(isDefined(self.var_e128bf4e7e72ad92)) {
    self switchtoweaponimmediate(self.var_e128bf4e7e72ad92);
    self.var_e128bf4e7e72ad92 = undefined;
  }

  self notify(#"end_taken_speedup");
  val::reset("aether_shroud_shadow_blade", "weapon_switch");

  if(function_cc279e012ff064d8(#"aether_shroud_shadow_blade") && !utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_m_mod", #"m_mod_faster_melee")) {
    perk::removeperk("specialty_fastermelee");
  }
}

function function_48b8aa69cf868c45() {
  self endon(#"end_aether_shroud");
  self endon(#"death_or_disconnect");
  self playsoundevent(%"sndevent_shadowblade_raise");

  while(true) {
    self waittill(#"melee_swipe_start");
    self playsoundevent(%"sndevent_shadowblade_melee");
  }
}

function private aether_shroud_group_shroud() {
  self notify(#"hash_376c07da71b1b48e");
  self endon(#"hash_376c07da71b1b48e");
  self endon(#"end_aether_shroud");
  self endon(#"death_or_disconnect");
  usetime = level.superglobals.staticsuperdata["super_aether_shroud"].usetime;
  starttime = gettime();
  endtime = starttime + usetime * 1000;
  n_radius = level.zombie_augments[#"aether_shroud_taken"].var_d0066831520586e2 ?? 512;
  n_radius *= n_radius;
  self.aether_shroud_group_shroud = [];

  while(true) {
    foreach(player in level.players) {
      if(player == self) {
        continue;
      }

      if(self.team != player.team) {
        continue;
      }

      if(player utility::ent_flag("aether_shroud_in_use")) {
        continue;
      }

      var_58df457fb4eec4cf = 0;

      foreach(other_player in level.players) {
        if(other_player == player) {
          continue;
        }

        if(self.team != other_player.team) {
          continue;
        }

        var_f701773818298fb4 = 1;

        if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
          var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](other_player, player);
        }

        if(!var_f701773818298fb4) {
          continue;
        }

        if(player.inlaststand) {
          continue;
        }

        if(distance2dsquared(player.origin, other_player.origin) < n_radius && other_player utility::ent_flag("aether_shroud_in_use") && other_player function_cc279e012ff064d8(#"aether_shroud_group_shroud")) {
          var_58df457fb4eec4cf = 1;
          break;
        }
      }

      if(var_58df457fb4eec4cf && !player.var_568623dc77af5450) {
        player.var_568623dc77af5450 = 1;
        player val::set("aether_shroud_group_shroud", "ignoreme", 1);
        player thread namespace_990f4bbf2f40eb8a::function_e4cf58e5cd81aa53();
        callback::callback("aether_shroud_group_set", {
          #duration: (endtime - gettime()) * 0.001, #player: player
        });
        continue;
      }

      if(!var_58df457fb4eec4cf && player.var_568623dc77af5450) {
        self.aether_shroud_group_shroud = arrayremove(self.aether_shroud_group_shroud, player);
        player val::reset("aether_shroud_group_shroud", "ignoreme");
        player.var_568623dc77af5450 = undefined;
        player namespace_990f4bbf2f40eb8a::function_a77d049ba5227e1f();
        callback::callback("aether_shroud_group_remove", {
          #player: player
        });

        if(!player.var_1136ead1ffb2b240) {
          player notify(#"end_aether_shroud");
        }
      }
    }

    wait 0.1;
  }
}

function private function_f7b21b4e7d877e53() {
  speedup = level.zombie_augments[#"aether_shroud_taken"].var_ba7df557bc039720 ?? 0.1;
  weapons::addextramovespeed("aether_shroud_taken", speedup);

  if(!common::function_8ff835bf23198a0("quick_revive_escape_plan")) {
    common::function_ac4bf3256b2545e3("aether_shroud_taken", speedup);
  }

  weapons::updatemovespeedscale();
  thread function_4f07e6fe59370726();
}

function private function_4f07e6fe59370726(duration) {
  self endon(#"disconnect");
  utility::waittill_any_timeout(20, "end_taken_speedup");
  weapons::removeextramovespeed("aether_shroud_taken");

  if(common::function_8ff835bf23198a0("aether_shroud_taken")) {
    common::function_d85a92c557ea5a52("aether_shroud_taken");
  }

  weapons::updatemovespeedscale();
}

function private function_8f6828f25223fcf() {
  var_4def85738bdd9da6 = throttle::throttle_initialize("aether_shroud_taken_throttle", 3, level.framedurationseconds);
  playFX(utility::getfx("energy_mine_sm_explo"), (self.origin[0], self.origin[1], self.origin[2] + 32));
  n_radius = level.zombie_augments[#"aether_shroud_taken"].var_79c9e06aa33242d2 ?? 250;
  var_4fc2a9a74f9ebedd = getaiarrayinradius(self.origin, n_radius);

  if(utility::issharedfuncdefined(#"zm", #"hash_275603844e04e7ac")) {
    var_4fc2a9a74f9ebedd = level[[utility::getsharedfunc(#"zm", #"hash_275603844e04e7ac")]](var_4fc2a9a74f9ebedd, self);
  }

  objweapon = makeweapon("aether_shroud");
  var_622931df2c9b536 = level.zombie_augments[#"aether_shroud_taken"].var_7db130b6cd8d5555 ?? 2;
  current_round = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
  var_bf311a89c929edce = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", current_round);
  damage = var_bf311a89c929edce * var_622931df2c9b536;

  foreach(agent in var_4fc2a9a74f9ebedd) {
    if(!isalive(agent)) {
      continue;
    }

    if(agent.team === self.team) {
      continue;
    }

    agent dodamage(damage, self.origin, self, self, "MOD_ELEMENTAL_DARK", objweapon, "none", undefined, 1073807360);
    throttle::throttle_wait_in_queue(var_4def85738bdd9da6, agent);
  }
}

function private function_cc279e012ff064d8(augmentname) {
  return istrue(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", augmentname));
}

function private function_980ca3f64c4c71d0(velocity) {
  self endon(#"death_or_disconnect");

  while(self.var_916bcfb673de02e9) {
    if(isPlayer(self)) {
      self setvelocity(velocity);
    }

    waitframe();
  }
}

function private aether_shroud_teleport() {
  self endon(#"disconnect");

  if(self.var_1578f316e0680993) {
    return;
  }

  if(self.var_d1c4c78b9fb7d153) {
    return;
  }

  fxid = utility::getfx("aether_shroud_teleport");
  playFXOnTag(fxid, self, "j_spine4");
  var_12905f37d92d8d76 = 1000;
  var_88d00a565ab1cb5a = self getvelocity();
  var_2582f21136ae4b4a = vectorNormalize(var_88d00a565ab1cb5a);
  var_4c9d1becf9041a5c = var_88d00a565ab1cb5a;

  if(var_88d00a565ab1cb5a[0] < 65 && var_88d00a565ab1cb5a[0] > -65 && var_88d00a565ab1cb5a[1] < 65 && var_88d00a565ab1cb5a[1] > -65) {
    forward = anglesToForward(self.angles);
    forward = vectorNormalize(forward);
    var_2582f21136ae4b4a = forward;
  }

  var_1d38eac419590601 = clamp(var_2582f21136ae4b4a[0] * var_12905f37d92d8d76, -700, 700);
  var_8c48e7f3e107e820 = clamp(var_2582f21136ae4b4a[1] * var_12905f37d92d8d76, -700, 700);
  var_a949e5f0bda0d0eb = clamp(var_2582f21136ae4b4a[2], -50, 50);
  var_88d00a565ab1cb5a += (var_1d38eac419590601, var_8c48e7f3e107e820, var_a949e5f0bda0d0eb);

  if(self tagexists("tag_flash")) {
    playercenter = self gettagorigin("tag_flash");
  } else {
    playercenter = self getcentroid();
  }

  finalpos = playercenter + var_88d00a565ab1cb5a;
  self.var_916bcfb673de02e9 = 1;
  var_87ccf04521c5906c = vectorNormalize(var_88d00a565ab1cb5a);
  var_87ccf04521c5906c *= 32;
  var_cc8a79a2faf6c706 = playercenter + var_87ccf04521c5906c;
  enemiesnearby = getaiarrayinradius(self.origin, 1024);
  ignoreents = arraycombine(level.players, enemiesnearby);
  traceresults = trace::sphere_trace(playercenter, var_cc8a79a2faf6c706, 16, ignoreents, level.var_db9bfced1ac2187f, undefined, 1);

  if(traceresults["fraction"] < 1) {
    var_222d1843a08c282b = traceresults["position"];

    if(distance2d(var_222d1843a08c282b, playercenter) < 24) {
      self.var_916bcfb673de02e9 = undefined;

      if(isalive(self)) {
        stopFXOnTag(fxid, self, "j_spine4");
      }

      return;
    }
  }

  thread function_351e6a3d32e9c5c4(playercenter, finalpos, self.origin);
  waitframe();

  if(isPlayer(self) && isalive(self) && !self.inlaststand) {
    thread function_980ca3f64c4c71d0(var_88d00a565ab1cb5a);
  }

  wait 0.5;

  if(isPlayer(self) && self.var_916bcfb673de02e9) {
    self setvelocity(var_4c9d1becf9041a5c);
    self.var_916bcfb673de02e9 = undefined;

    if(isalive(self)) {
      stopFXOnTag(fxid, self, "j_spine4");
    }
  }
}

function private function_922a1a48e134f43d(var_4836193860876db2) {
  self endon(#"death_or_disconnect");
  var_e96d56c3afcd87ea = self gettagorigin("j_spine4");
  var_4836193860876db2 = (var_4836193860876db2[0], var_4836193860876db2[1], var_e96d56c3afcd87ea[2]);
  var_dfaf5ea0de9deccb = spawn("script_model", var_e96d56c3afcd87ea);
  var_dfaf5ea0de9deccb setModel("tag_origin");
  fxid = utility::getfx("aether_shroud_teleport");
  playFXOnTag(fxid, var_dfaf5ea0de9deccb, "tag_origin");
  var_dfaf5ea0de9deccb moveTo(var_4836193860876db2, 0.2);
  wait 0.2;
  var_e96d56c3afcd87ea = self gettagorigin("j_spine4");
  var_dfaf5ea0de9deccb moveTo(var_e96d56c3afcd87ea, 0.2);
  wait 0.2;
  var_dfaf5ea0de9deccb linktoblendtotag(self, "j_spine4");
  stopFXOnTag(fxid, var_dfaf5ea0de9deccb, "tag_origin");
  wait 1;
  var_dfaf5ea0de9deccb delete();
}

function private function_351e6a3d32e9c5c4(origin, var_4836193860876db2, playerstartpos) {
  self endon(#"death_or_disconnect");
  position_offset = origin - playerstartpos;
  var_4836193860876db2 += position_offset;
  contents = trace::create_character_contents();
  trace = trace::sphere_trace_get_all_results(origin, var_4836193860876db2, 64, self, contents);
  var_407deca8e101f26f = [];

  foreach(trace_result in trace) {
    if(isai(trace_result["entity"]) && isalive(trace_result["entity"]) && !isDefined(trace_result["entity"].var_bd22ba6c600a23a3)) {
      var_407deca8e101f26f[var_407deca8e101f26f.size] = trace_result["entity"];
    }
  }

  objweapon = makeweapon("aether_shroud");

  if(isDefined(var_407deca8e101f26f) && var_407deca8e101f26f.size != 0) {
    var_d5bdb577cea76e64 = [];

    foreach(var_98872adae464510a in var_407deca8e101f26f) {
      if(isalive(var_98872adae464510a) && var_98872adae464510a.team != self.team && var_98872adae464510a.aicategory == "normal" && !var_98872adae464510a.magic_bullet_shield && !var_98872adae464510a.damageshield) {
        var_d5bdb577cea76e64[var_d5bdb577cea76e64.size] = var_98872adae464510a;
      }
    }

    if(utility::issharedfuncdefined(#"zm", #"hash_275603844e04e7ac")) {
      var_d5bdb577cea76e64 = level[[utility::getsharedfunc(#"zm", #"hash_275603844e04e7ac")]](var_d5bdb577cea76e64, self);
    }

    var_d5bdb577cea76e64 = sortbydistance(var_d5bdb577cea76e64, origin);
    var_4def85738bdd9da6 = throttle::throttle_initialize("aether_shroud_dash_kill", 3, level.framedurationseconds);

    foreach(var_5ca2d7e6c048e8e3 in var_d5bdb577cea76e64) {
      var_5ca2d7e6c048e8e3 function_7f8988ce63c1623d(0);
      throttle::throttle_wait_in_queue(var_4def85738bdd9da6, var_5ca2d7e6c048e8e3);

      if(isalive(var_5ca2d7e6c048e8e3)) {
        var_5ca2d7e6c048e8e3.forceannihilate = 1;
        var_5ca2d7e6c048e8e3.var_e797f68de73ece4e = "_ashroud";
        var_5ca2d7e6c048e8e3 kill(var_5ca2d7e6c048e8e3.origin, self, self, "MOD_ELEMENTAL_DARK", objweapon);
      }
    }

    throttle::throttle_destroy(var_4def85738bdd9da6);
  }
}

function function_8094dea2161ae8af(v_destination) {
  if(utility::issharedfuncdefined(#"zombie", #"hash_bad01cbc996e3dba")) {
    if(!utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", v_destination)) {
      return true;
    }
  }

  if(outofbounds::ispointinoutofbounds(v_destination, "allies")) {
    return true;
  }

  foreach(var_9f829dd4984d562e in level.var_6f847c531576ce6b) {
    if(isDefined(var_9f829dd4984d562e.v_position) && isDefined(var_9f829dd4984d562e.n_radius)) {
      if(distancesquared(v_destination, var_9f829dd4984d562e.v_position) <= var_9f829dd4984d562e.n_radius * var_9f829dd4984d562e.n_radius) {
        return true;
      }
    }

    if(isstring(var_9f829dd4984d562e.var_3e8ffd1c444a5a2a)) {
      var_ff314ef2e0bfea9c = getEntArray(var_9f829dd4984d562e.var_3e8ffd1c444a5a2a, #targetname);

      foreach(var_ffa2ad0d48677b74 in var_ff314ef2e0bfea9c) {
        if(var_ffa2ad0d48677b74 istouchingpoint(v_destination)) {
          return true;
        }
      }
    }
  }

  level.var_1eb7c7e5ddc66725 = function_5713d46873b29625(level.var_1eb7c7e5ddc66725);

  if(level.var_1eb7c7e5ddc66725.size > 0) {
    foreach(var_97295a559c409ff5 in level.var_1eb7c7e5ddc66725) {
      if(var_97295a559c409ff5 istouchingpoint(v_destination)) {
        return false;
      }
    }

    return true;
  }

  if(utility::issharedfuncdefined(#"zombie", #"hash_907ea089ee1bd681")) {
    if(isDefined(level.var_9b4c25e805ef1d13) && level.var_9b4c25e805ef1d13.size != 0) {
      foreach(zone_name in level.var_9b4c25e805ef1d13) {
        if(utility::callsharedfunc(#"zombie", #"hash_907ea089ee1bd681", v_destination, zone_name)) {
          return false;
        }
      }

      return true;
    }
  }

  return false;
}

function function_cdb581edad8e148f(sparams) {
  damage = sparams.idamage ?? 0;
  player = sparams.eattacker;

  if(isPlayer(player) && sparams.objweapon === player.var_cc1262e66dbb1c79 && player.var_1136ead1ffb2b240 && !self.var_b795d0841faf84e9 && player function_cc279e012ff064d8(#"aether_shroud_shadow_blade")) {
    var_3e63619e0a687f94 = level.zombie_augments[#"aether_shroud_shadow_blade"].var_21d463038d40326a ?? 2;
    var_2b13d298a40ccf7d = level.zombie_augments[#"aether_shroud_shadow_blade"].var_70e4d0618a90013e ?? 2.5;
    var_fa374033ee44da94 = level.zombie_augments[#"aether_shroud_shadow_blade"].var_9c100cf70bb30a42 ?? 0.25;
    var_e2ac4e6581a11235 = level.zombie_augments[#"aether_shroud_shadow_blade"].var_f75c9717c25dca3 ?? 0.34;
    var_901e13599a664cf1 = level.zombie_augments[#"aether_shroud_shadow_blade"].var_c65fbf07d97462e3 ?? 0.05;
    var_abda743fe3202116 = level.zombie_augments[#"aether_shroud_shadow_blade"].var_8960573fd0b3fad2 ?? 0.01;
    var_472e105160179c4b = level.zombie_augments[#"aether_shroud_shadow_blade"].var_d480b6ab3bfa482d ?? 0.005;
    current_round = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
    var_bf311a89c929edce = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", current_round) ?? self.maxhealth;
    var_578d71b7c00fc4ba = var_bf311a89c929edce * var_fa374033ee44da94 ?? 100;
    var_6a02108301e17dc = undefined;

    if(self.aicategory === "normal") {
      damage = var_bf311a89c929edce;
    } else {
      damage = max(damage, var_578d71b7c00fc4ba);

      if(sparams.biscritical) {
        damage *= var_2b13d298a40ccf7d;
      } else {
        damage *= var_3e63619e0a687f94;
      }

      if(self.aicategory === "special") {
        var_6a02108301e17dc = self.maxhealth * var_e2ac4e6581a11235;
      } else if(self.aicategory === "elite") {
        var_6a02108301e17dc = self.maxhealth * var_901e13599a664cf1;
      } else if(self.aicategory === "hvt") {
        var_6a02108301e17dc = self.maxhealth * var_abda743fe3202116;
      } else if(self.aicategory === "boss") {
        var_6a02108301e17dc = self.maxhealth * var_472e105160179c4b;
      }
    }

    if(damage < var_578d71b7c00fc4ba) {
      damage = var_578d71b7c00fc4ba;
    }

    if(var_6a02108301e17dc && damage > var_6a02108301e17dc) {
      damage = var_6a02108301e17dc;
    }

    sparams.idflags |= 1073741824;

    if(sparams.idamage > damage) {
      damage = sparams.idamage;
    }

    if(self.aicategory == "normal" && self.health < damage) {
      self.var_e797f68de73ece4e = "_ashroud";
    }
  }

  return damage;
}

function function_39000a8ac04a6b77(sparams) {
  if(isPlayer(sparams.eattacker)) {
    player = sparams.eattacker;

    if(!isDefined(player.var_47becf40f7dbb431)) {
      player.var_47becf40f7dbb431 = 0;
    }

    if(player function_cc279e012ff064d8(#"aether_shroud_shadow_blade") && player.var_1136ead1ffb2b240 && player.var_47becf40f7dbb431 < 20) {
      player.var_47becf40f7dbb431++;
      var_68ed3aee0ade8b7 = level.zombie_augments[#"aether_shroud_shadow_blade"].var_696d30b2fe2515a4 ?? 0.1;
      player supers_mp::function_9f116b8da4a01a94(var_68ed3aee0ade8b7);
    }
  }
}

function private function_3ef7dfb91d9bc704() {
  var_4a05f5feb3565b90 = level.zombie_augments[#"aether_shroud_afterimage"].var_5dd12c6d4d0a70b1 ?? 3;
  var_c81a917552049716 = level.zombie_augments[#"aether_shroud_afterimage"].var_9e3c204d4a033eb5 ?? 256;
  var_8b7a1c31e76499db = level.zombie_augments[#"aether_shroud_extension"].var_756d4b57563470dc ?? 1;
  function_b35a83dbab9c07c6();
  self.var_11a8ef77fa83ab5c.attractor = zombie_attractor_manager::add_attractor(self.var_11a8ef77fa83ab5c, 2, var_c81a917552049716, 1, undefined, &function_963d46e8f7f835a1, 0, undefined, 1);

  if(function_cc279e012ff064d8(#"aether_shroud_extension")) {
    var_4a05f5feb3565b90 += var_4a05f5feb3565b90 * var_8b7a1c31e76499db;
  }

  self.var_11a8ef77fa83ab5c thread function_c6888b245cdb3386(var_4a05f5feb3565b90);
}

function function_c6888b245cdb3386(var_4a05f5feb3565b90) {
  level endon(#"game_ended");
  wait var_4a05f5feb3565b90;

  if(self) {
    fxorigin = (self.origin[0], self.origin[1], self.origin[2] + 32);

    if(isDefined(level._effect["aether_shroud_afterimage_fx"])) {
      playFX(utility::getfx("aether_shroud_afterimage_fx"), fxorigin);
    }

    self.owner thread function_5cc6fff085f46f55(self);
    function_3d49312028a8aacd();
  }
}

function function_3d49312028a8aacd() {
  if(!isDefined(self)) {
    return;
  }

  fxid = utility::getfx("energy_mine_split");
  fxorigin = (self.origin[0], self.origin[1], self.origin[2] + 32);
  playFX(fxid, fxorigin);
  player = self.owner;

  if(isDefined(self.attractor)) {
    zombie_attractor_manager::remove_attractor(self.attractor);
  }

  self delete();

  if(isPlayer(player)) {
    player.var_11a8ef77fa83ab5c = undefined;
  }
}

function function_963d46e8f7f835a1(attractor, zombie) {
  if(zombie zombie_utils::function_bf1464d09f4e4b40()) {
    return false;
  }

  if(zombie.aicategory == "hvt") {
    return false;
  }

  return true;
}

function function_5cc6fff085f46f55(clone) {
  var_4def85738bdd9da6 = throttle::throttle_initialize("aether_shroud_afterimage_throttle", 3, level.framedurationseconds);
  radius = level.zombie_augments[#"aether_shroud_afterimage"].var_a22a44aace6caad2 ?? 200;
  var_2b5d1dc7ccc7c88 = level.zombie_augments[#"aether_shroud_afterimage"].var_eaeb69a92b7c3188 ?? 0.51;
  objweapon = makeweapon("aether_shroud");
  damagepos = clone.origin;
  player = clone.owner;
  zombies = getaiarrayinradius(damagepos, radius);

  if(utility::issharedfuncdefined(#"zm", #"hash_275603844e04e7ac")) {
    zombies = level[[utility::getsharedfunc(#"zm", #"hash_275603844e04e7ac")]](zombies, player);
  }

  if(zombies.size > 0) {
    round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(player.origin);
    zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
    damage = zombie_base_health * var_2b5d1dc7ccc7c88;

    foreach(zombie in zombies) {
      if(zombie.aicategory == "normal" && !issubstr(zombie.subclass, "zombie_base_armored")) {
        zombie zombie_knockdown::function_6fc167d4a3590991(damagepos);
      }

      zombie dodamage(damage, damagepos, player, player, "MOD_ELEMENTAL_DARK", objweapon, "none", undefined, 1073807360);
      throttle::throttle_wait_in_queue(var_4def85738bdd9da6, zombie);
    }
  }
}