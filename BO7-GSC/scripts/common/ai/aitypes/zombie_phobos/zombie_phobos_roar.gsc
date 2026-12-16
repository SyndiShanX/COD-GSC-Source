/**************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_roar.gsc
**************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_jumpout.gsc;
#using script_41e73c1fdc7f422a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_spit.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_enraged.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_metabones;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\utility;

#namespace namespace_ca9978cebbb3215f;

function function_6a68654ad25a8341(var_4b4d72d84afd1ebd) {}

function function_854c976a13f0454a() {
  function_1ec425f3f92d8f8f();
}

function function_69ef059d45b92064() {
  self.var_56c57836c3b34998 = [];
  thread function_8bc369299fe3deff();
}

function function_104cfd9ccf3cfc7c(taskid, params) {
  var_75d0b9a26ca80a5e = gettime() - (self.roar_end_time ?? self.birthtime);

  if(!utility::time_has_passed(self.roar_end_time ?? self.birthtime, 10)) {
    return 0;
  }

  var_41a56ae8b462ba1a = clamp(math::remap(var_75d0b9a26ca80a5e, 10, utility::function_4b74c15943231980(90), 0, 1), 0, 1);
  return var_41a56ae8b462ba1a;
}

function function_ff7f2a7bff8ab2e1(taskid, params) {
  if(!isDefined(self.var_f744e8be8b657e6e)) {
    return 0;
  }

  var_7fe1fb55bb2d6630 = namespace_fd2d2fbc48dff5d5::function_f70810ebb0103f22(self);
  var_24cb63031538dab = min(math::remap(var_7fe1fb55bb2d6630 / 3, 0, 1, 0, 0.6), 1);
  return var_24cb63031538dab;
}

function function_c7897229d37d955e(taskid, params) {
  if(!isDefined(self.var_f744e8be8b657e6e)) {
    return 0;
  }

  var_4e5d6d60c74d4864 = function_5713d46873b29625(self.var_f744e8be8b657e6e);
  var_34e2f828c658e76e = 128;
  var_1c70308270a7653b = function_47c86977a18df38b(var_4e5d6d60c74d4864, self.origin, 380 + var_34e2f828c658e76e);

  if(!isDefined(var_1c70308270a7653b)) {
    return 0.5;
  }

  var_defb0cc400ac09a0 = zombie_phobos_metabones::function_d106078919e7275f() / 8;
  return 1 - var_defb0cc400ac09a0;
}

function function_cedfa072635ea803(taskid, params) {
  ai_array = getaiarrayinradius(self.origin, 3000, self.team);
  var_837d2836350030f9 = ai_array.size - 1 ?? 0;
  var_25f2d4c4ac58dfb8 = clamp(math::remap(var_837d2836350030f9, 0, 12, 1, 0), 0, 1);
  return var_25f2d4c4ac58dfb8;
}

function function_d3fd3b5f35883f43(taskid, params) {
  targets = self function_f017e352a29a57a1(self.origin, 3000, 1);
  var_183a89e9b23e8aed = 0;

  foreach(target in targets) {
    if(math::within_fov_2d(self.origin, self.angles, target.origin, cos(45))) {
      var_183a89e9b23e8aed += 1;
    }
  }

  var_36d3d3b0b3981883 = 0;

  if(var_183a89e9b23e8aed > 0) {
    var_36d3d3b0b3981883 = math::remap(var_183a89e9b23e8aed / targets.size, 0, 1, 0, 0.5);
  }

  return var_36d3d3b0b3981883;
}

function function_ff773bbeb5f4ad55(taskid, params) {
  var_ed4f9e6b5701c53f = self.origin + anglesToForward(self.angles) * 400;
  hit_wall = navtrace(self.origin, var_ed4f9e6b5701c53f, self);

  if(function_d8e8286414ef3f72()) {
    col = hit_wall ? (1, 0, 0) : (0, 1, 0);
    line(self.origin, var_ed4f9e6b5701c53f, col, 1, 1);
    function_668348767426d9b6("<dev string:x24>", var_ed4f9e6b5701c53f);
  }

  if(hit_wall) {
    return anim.failure;
  }

  return anim.success;
}

function private function_8bc369299fe3deff() {
  self endon(#"death");

  while(true) {
    self waittill(#"roar_start");
    thread function_22ad31757b57f22c();
  }
}

function private function_22ad31757b57f22c() {
  self endon(#"death");
  self endon(#"roar_end");
  var_e80863c1defc201e = 4000;

  if(namespace_9b5133e30c53a4d3::is_enraged()) {
    var_e80863c1defc201e = 3800;
  }

  self function_786bb6aa1b76c7ee("roar_end_time", var_e80863c1defc201e);
  self waittill(#"start_roar_loop");
  function_b45e6b0e9ee6a607();
  thread utility::thread_on_notify("roar_end", &cleanup_roar, self, self, ["cleanup_roar"]);

  if(namespace_9b5133e30c53a4d3::is_enraged() && !istrue(self.var_e46525bdff4f9d3b)) {
    utility::function_32b24db3127bff40("mouth", "rising_bile");
    thread function_1160fec90724d917();
  }

  thread function_ace97dac694931f();
  thread function_309faa2542e3e11e();
  thread function_a83a7491b3c6fb39();
  self waittill(#"end_roar_loop");
  self.roar_end_time = gettime();
  cleanup_roar();
}

function function_b45e6b0e9ee6a607() {
  zombie_phobos_metabones::function_ade6bd8d44bfe960(1);
  utility::function_7c10ea82c1e305b8("roar", "on");
}

function cleanup_roar() {
  zombie_phobos_metabones::function_ade6bd8d44bfe960(0);
  utility::function_32b24db3127bff40("mouth", "base");
  utility::function_7c10ea82c1e305b8("roar", "outro");

  if(namespace_6c4d6141d1639ba9::is_outside_arena()) {
    self notify(#"outside_arena_roar_end");
  }

  self notify(#"cleanup_roar");
}

function function_309faa2542e3e11e() {
  self endon(#"death");
  self endon(#"end_roar_loop");
  self endon(#"end_roar");
  var_899f13d46cd7e7c8 = 1400;

  while(self getaiblackboarddynamic("in_roar_loop")) {
    earthquake(0.3, 3, self.origin, var_899f13d46cd7e7c8);
    players = getplayersinradius(self.origin, var_899f13d46cd7e7c8);

    foreach(player in players) {
      if(!player utility::ent_flag("phobos_roar_rumble")) {
        thread function_2fe2987a0e0b51d2(player, var_899f13d46cd7e7c8);
      }
    }

    wait 1;
  }
}

function function_dc50a71fce5760fd(phobos, func) {
  phobos.var_4da43c6a7a1311e9 = func;
}

function function_a83a7491b3c6fb39() {
  self notify(#"hash_e53c891bcfa29c0f");
  self endon(#"hash_e53c891bcfa29c0f");
  self endon(#"death");
  var_adb3866d6c1affc5 = 9;

  if(namespace_6c4d6141d1639ba9::is_outside_arena()) {
    var_adb3866d6c1affc5 = namespace_6c4d6141d1639ba9::function_aa28bc246d1fda07();
  }

  utility::ent_flag_clear("pause_add_spawning");
  self notify(#"hash_12bf6fbc603b1cfc");
  end_time = gettime() + utility::function_4b74c15943231980(9);

  while(gettime() < end_time) {
    var_864032e43e9729ed = [];
    self.var_f744e8be8b657e6e = function_5713d46873b29625(self.var_f744e8be8b657e6e);

    foreach(Gas in self.var_f744e8be8b657e6e) {
      var_3af5c6b5a0378a74 = int(max(int(Gas.radius / 25), 2));
      var_52f4b35f26ff8437 = getrandomnavpoints(Gas.origin, Gas.radius, var_3af5c6b5a0378a74);
      var_864032e43e9729ed = arraycombine(var_864032e43e9729ed, var_52f4b35f26ff8437);
    }

    if(isDefined(self.var_4da43c6a7a1311e9)) {
      self childthread[[self.var_4da43c6a7a1311e9]](self, var_864032e43e9729ed);
    } else {
      var_864032e43e9729ed = arrayrandomize(var_864032e43e9729ed);
      var_6b64ee88f680e931 = self.nearbyplayers.size;
      num_to_spawn = 5 * var_6b64ee88f680e931;
      var_dd1ec8f49d4a4046 = 40;
      aitype = function_b3988325430ce242("zombie_base");

      if(isDefined(self.var_183395a55b9ebcf4)) {
        aitype = [[self.var_183395a55b9ebcf4]]();
      }

      while(num_to_spawn > 0) {
        foreach(spawn_point in var_864032e43e9729ed) {
          if(num_to_spawn <= 0) {
            break;
          }

          self.var_56c57836c3b34998 = function_46f9072493651dc9(self.var_56c57836c3b34998);

          if(self.var_56c57836c3b34998.size < var_dd1ec8f49d4a4046) {
            zombie = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(aitype, spawn_point, (0, 0, 0), self.team);

            if(isDefined(zombie)) {
              zombie thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("spawn", "spawn_end", undefined, undefined, "spawn_animating");
              zombie zombie_utils::function_b9f07a39b299f9d6(zombie_utils::function_4bf8f8029470b1a(), 1, 1);
              zombie utility::ent_flag_set("phobos_spawn");

              if(isDefined(self.var_7b6457a80abc9e9c)) {
                zombie.var_50c96a5c56dab386 = self.var_7b6457a80abc9e9c;
              }

              zombie.no_powerups = 1;
              speed = utility::cointoss() ? "run" : "walk";

              if(isDefined(self.var_32ea6ebf8381db91)) {
                speed = zombie[[self.var_32ea6ebf8381db91]]();
              }

              zombie zombie_utils::function_a8ce00e0448cb6f0(speed, "phobos_base", 6);

              if(!isDefined(self.var_56c57836c3b34998)) {
                self.var_56c57836c3b34998 = [];
              }

              self.var_56c57836c3b34998[self.var_56c57836c3b34998.size] = zombie;
              params = spawnStruct();
              params.zombie = zombie;
              zombie callback::callback("on_zombie_phobos_spawn_roared", params);
              num_to_spawn--;
            }
          }

          wait 0.1;
        }

        waitframe();
      }
    }

    wait 5;
  }
}

function private function_1160fec90724d917() {
  self endon(#"death");
  self endon(#"end_roar_loop");
  self endon(#"end_roar");
  aitype = function_b3988325430ce242("zombie_parasite");
  spawn_point = self gettagorigin("j_tongue6");
  num_to_spawn = 4;

  while(num_to_spawn > 0) {
    zombie = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(aitype, spawn_point, (0, 0, 0), self.team);

    if(isDefined(zombie)) {
      params = spawnStruct();
      params.zombie = zombie;
      zombie callback::callback("on_zombie_phobos_spawn_parasite", params);
      num_to_spawn--;
    }

    waitframe();
  }
}

function private function_ace97dac694931f() {
  self endon(#"death");
  self endon(#"end_roar");

  while(true) {
    var_3e5df7c437647749 = getaiarrayinradius(self.origin, 380);

    foreach(zombie in var_3e5df7c437647749) {
      if(zombie.type != "zombie") {
        continue;
      }

      if(!issubstr(zombie.subclass, "zombie_base")) {
        continue;
      }

      if(zombie utility::ent_flag("phobos_empowered")) {
        continue;
      }

      nearby_players = getplayersinradius(zombie.origin, 380);

      if(nearby_players.size > 0) {
        if(function_d8e8286414ef3f72()) {
          function_668348767426d9b6("<dev string:x35>", zombie.origin);
        }

        continue;
      }

      zombie zombie_stun::stun_ai(5);
    }

    result = utility::waittill_notify_or_timeout_return("end_roar_loop", 1);
    var_3e5df7c437647749 = getaiarrayinradius(self.origin, 390);

    if(result != "timeout") {
      foreach(zombie in var_3e5df7c437647749) {
        if(isalive(zombie) && issubstr(zombie.subclass, "zombie_base") && zombie zombie_stun::is_stunned()) {
          zombie.forceannihilate = 1;
          zombie kill(self.origin, self, self, "MOD_MELEE");
          zombie_phobos_metabones::function_9824f865944fa41d(self, 1);
        }
      }

      break;
    }
  }
}

function private function_2fe2987a0e0b51d2(player, var_899f13d46cd7e7c8) {
  player endon(#"death");
  assert(!player utility::ent_flag("<dev string:x53>"));
  player utility::ent_flag_set("phobos_roar_rumble");
  player playrumblelooponentity("steady_rumble");

  while(true) {
    var_6406b411db6be5c4 = isalive(self);
    var_142023f7e745d008 = 0;
    var_7eb7e23ce7ac5e38 = 0;

    if(var_6406b411db6be5c4) {
      var_48607cfdb87ffbae = distance2dsquared(self.origin, player.origin);
      var_142023f7e745d008 = var_48607cfdb87ffbae > squared(var_899f13d46cd7e7c8);
      var_7eb7e23ce7ac5e38 = !self getaiblackboarddynamic("in_roar_loop");
    }

    if(!var_6406b411db6be5c4 || var_7eb7e23ce7ac5e38 || var_142023f7e745d008) {
      player utility::ent_flag_clear("phobos_roar_rumble");
      player stoprumble("steady_rumble");
      return;
    }

    waitframe();
  }
}

function function_4e28392984a29ec(var_e46525bdff4f9d3b = 1) {
  self.var_e46525bdff4f9d3b = var_e46525bdff4f9d3b;
}

function function_20d9361fc6071bb1(taskid, params) {
  return anim.success;
}

function function_1ec425f3f92d8f8f() {
  devgui::function_9082edeb5db93280("<dev string:x66>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7e>", "<dev string:x89>", &function_6167bd4dd082d22);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x9b>", "<dev string:xa6>", &function_7491d81ce5b766d3);
  devgui::function_77df7fe7dd273e10();
}

function private function_6167bd4dd082d22() {
  phobos = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xb8>");

  if(isDefined(phobos)) {
    phobos namespace_896b586af011dc97::function_70cf8f67298d0e72();
  }
}

function private function_7491d81ce5b766d3(params) {
  devgui::function_3f8a26ec96988e80("<dev string:xc6>", @ "hash_f71ad421155b2c2a");
}

function private function_d8e8286414ef3f72() {
  return getdvarint(@ "hash_f71ad421155b2c2a", 0) > 0;
}

function private function_668348767426d9b6(text, origin) {
  if(function_d8e8286414ef3f72()) {
    print3d(origin + (0, 0, 70), "<dev string:xd8>" + text, (1, 0, 0));
  }
}

# /