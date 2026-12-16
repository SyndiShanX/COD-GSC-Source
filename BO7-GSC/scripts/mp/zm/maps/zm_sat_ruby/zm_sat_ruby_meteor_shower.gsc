/************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_meteor_shower.gsc
************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_cannonball.gsc;
#using script_6549c4611bbb9960;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7ebf3468c1644f46;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_bebc84c222679f0d;

function init() {
  if(!getdvarint(@ "hash_513d74c8d078142d", 0)) {
    function_844fa2fcbb92d7eb();
  }
}

function function_844fa2fcbb92d7eb() {
  level.MeteorShower = {};
  level.MeteorShower.var_bd48f4293abf9d04 = getEntArray("trig_force_inside", "targetname");
  level.MeteorShower.var_40b86d1f075f137f = getEntArray("trig_force_outside", "targetname");
  level.MeteorShower.var_61317d3c911f068c = throttle::throttle_initialize("monitor_player_movements_during_meteor_shower", 1, 3);
  level waittill(#"scriptables_ready");
  level thread function_b2b82d59e8abc842();
  callback::add(#"player_laststand", &function_dd87fef17e864d87);
  callback::add(#"hash_8a9074faaf7b732f", &function_6785e794e345403c);
  callback::add(#"player_death", &function_4b39478aa22f0dd5);
  level callback::add("on_round_end", &on_round_end);
  level.MeteorShower.var_3c61cd17074f360 = ["zone_mainhall", "zone_planetarium", "zone_telescope", "zone_orrery_airlock", "zone_mainhall_left", "zone_planetarium_hallway_01", "zone_planetarium_hallway_02", "zone_planetarium_hallway_03", "zone_orrery_close_to_mainhall", "zone_orrery_upper_floor", "zone_orrery_close_to_courtyard", "zone_orrery", "zone_orrery_lower"];
}

function function_dd87fef17e864d87(params) {
  self.var_6af85eeaf0fcb766 = 1;
}

function function_6785e794e345403c(params) {
  wait 5;
  self.var_6af85eeaf0fcb766 = undefined;
}

function function_4b39478aa22f0dd5(params) {
  self.var_6af85eeaf0fcb766 = undefined;
}

function function_b2b82d59e8abc842() {
  self notify(#"hash_f5a3bd2c63d691c5");
  self endon(#"hash_f5a3bd2c63d691c5");
  level endon(#"game_ended");
  level endon(#"hash_99c5b834341eac0");
  deactivateworldevent("we_vfx_meteor_shower");

  while(true) {
    level waittill(#"on_round_start");
    round_number = zm_utility::get_round_number();

    if(zm_round_spawning::function_2aca523b730669ad(round_number)) {
      activateworldevent("we_vfx_meteor_shower");
      level thread function_a34deca2625e1056();
      level waittill(#"on_round_end");
      deactivateworldevent("we_vfx_meteor_shower");
      level notify(#"hash_1691f615d0cfcf52");
    }
  }
}

function function_a34deca2625e1056(var_1c6c5f47f14a8165 = 0) {
  level endon(#"game_ended");
  level endon(#"hash_99c5b834341eac0");
  level endon(#"hash_1691f615d0cfcf52");

  if(!var_1c6c5f47f14a8165) {
    delay = randomfloatrange(10, 15);
    wait delay;
  }

  level thread function_bd3ba33023c73d63();
  level thread function_d1f28f45f14c1967();
}

function private function_bd3ba33023c73d63() {
  self notify(#"hash_cb674aa895b37afd");
  self endon(#"hash_cb674aa895b37afd");
  level endon(#"game_ended");
  level endon(#"hash_99c5b834341eac0");
  level endon(#"hash_1691f615d0cfcf52");

  while(true) {
    level.MeteorShower.var_da4f4cdd7193471f = [];

    foreach(player in level.players) {
      var_9a44b11a34204aa1 = undefined;
      var_da4f4cdd7193471f = {
        #var_54aca238c760ecc4: player.var_6af85eeaf0fcb766, #var_e418631e0dd784e3: [], #zone: player zone_manager::get_current_zone(), #playerangles: player.angles, #playerorigin: player.origin
      };

      foreach(var_cf321d1da112129f in level.MeteorShower.var_bd48f4293abf9d04) {
        if(var_cf321d1da112129f istouching(player)) {
          var_9a44b11a34204aa1 = 1;
          break;
        }
      }

      var_77898ab40e53d0ae = player zone_manager::get_current_zone();

      if(var_77898ab40e53d0ae.script_zone_name && arraycontains(level.MeteorShower.var_3c61cd17074f360, var_77898ab40e53d0ae.script_zone_name)) {
        var_9a44b11a34204aa1 = 1;
      }

      if(var_9a44b11a34204aa1) {
        continue;
      }

      foreach(var_ae59c0c0d9d155f6 in level.MeteorShower.var_40b86d1f075f137f) {
        if(var_ae59c0c0d9d155f6 istouching(player)) {
          var_4adae13eb83af1d4 = getclosestpointonnavmesh(player.origin, undefined, undefined, undefined, undefined, 1);

          if(var_ae59c0c0d9d155f6 istouchingpoint(var_4adae13eb83af1d4)) {
            var_da4f4cdd7193471f.var_e418631e0dd784e3[0] = utility::drop_to_ground(var_4adae13eb83af1d4, 100);
            level.MeteorShower.var_da4f4cdd7193471f[level.MeteorShower.var_da4f4cdd7193471f.size] = var_da4f4cdd7193471f;
            break;
          }
        }
      }

      if(var_da4f4cdd7193471f.var_e418631e0dd784e3.size > 0) {
        continue;
      }

      var_7246622f53b81906 = function_7801d05a86b06144(player.origin, 32, 0, 64, 5);

      foreach(tacpoint in var_7246622f53b81906) {
        var_204a6a925cf5a73b = tacpoint.navzoneindex != -1 && isDefined(tacpoint.var_e94b81e2231e2a9);

        if(var_204a6a925cf5a73b && tacpointexposedtosky(tacpoint)) {
          var_da4f4cdd7193471f.var_e418631e0dd784e3[var_da4f4cdd7193471f.var_e418631e0dd784e3.size] = tacpoint.groundpos;
        }
      }

      level.MeteorShower.var_da4f4cdd7193471f[level.MeteorShower.var_da4f4cdd7193471f.size] = var_da4f4cdd7193471f;
    }

    level notify(#"hash_6739120d8b94cd5b");
    throttle::throttle_wait_in_queue(level.MeteorShower.var_61317d3c911f068c, level);
  }
}

function function_d1f28f45f14c1967() {
  level endon(#"game_ended");
  level endon(#"hash_99c5b834341eac0");
  level endon(#"hash_1691f615d0cfcf52");
  level.MeteorShower.var_49aa9241913767c = 1;

  while(true) {
    level waittill(#"hash_6739120d8b94cd5b");
    var_fc744f701f1b0116 = undefined;

    foreach(var_593ee9ad2e94f316 in level.MeteorShower.var_da4f4cdd7193471f) {
      if(var_593ee9ad2e94f316.var_e418631e0dd784e3.size > 0 && !isDefined(var_593ee9ad2e94f316.var_54aca238c760ecc4)) {
        var_f3af46d5cb247728 = 1;

        if(!function_e7c068b71e068fff(var_593ee9ad2e94f316.playerorigin)) {
          var_fc744f701f1b0116 = 1;
        }

        break;
      }
    }

    var_c9635fac6c75d098 = var_fc744f701f1b0116 && var_f3af46d5cb247728 && randomfloatrange(0, 100) < 75;

    if(var_c9635fac6c75d098) {
      var_5a3d4778a17fcdb4 = [];

      foreach(var_da4f4cdd7193471f in level.MeteorShower.var_da4f4cdd7193471f) {
        if(!isDefined(var_da4f4cdd7193471f.var_54aca238c760ecc4)) {
          var_5a3d4778a17fcdb4[var_5a3d4778a17fcdb4.size] = var_da4f4cdd7193471f;
        }
      }

      var_91e35adeb25ea193 = utility::array_random(var_5a3d4778a17fcdb4);
      var_d2b2ff10b10f251e = utility::array_random(var_91e35adeb25ea193.var_e418631e0dd784e3);
    } else {
      var_d2b2ff10b10f251e = function_2d906bc73e186ed6();
    }

    if(isDefined(var_d2b2ff10b10f251e)) {
      level thread function_593ad482a6e14ce(var_d2b2ff10b10f251e);
      level.MeteorShower.var_1ac87cad5ce56a7e = var_d2b2ff10b10f251e;
    }

    interval = randomfloatrange(2, 5);
    wait interval;
  }
}

function private function_2d906bc73e186ed6() {
  var_3b0b254721ed02e7 = 60;
  var_483c99022aad3d5e = 30;
  level.MeteorShower.var_489b6e19226266af = utility::array_random(level.MeteorShower.var_da4f4cdd7193471f);

  if(isDefined(level.MeteorShower.var_489b6e19226266af)) {
    var_5bc1911205522051 = randomfloatrange(0, 100) < 75;

    if(var_5bc1911205522051) {
      var_d2b2ff10b10f251e = utility::function_724309a65022770f(level.MeteorShower.var_489b6e19226266af.playerorigin, 3000, var_3b0b254721ed02e7, level.MeteorShower.var_489b6e19226266af.playerangles[1], undefined, &function_fb6476cd2db35782, var_483c99022aad3d5e);

      if(function_af71737b74c37d24(var_d2b2ff10b10f251e)) {
        level.MeteorShower.var_489b6e19226266af = undefined;
        return var_d2b2ff10b10f251e;
      }
    }

    if(isDefined(level.MeteorShower.var_489b6e19226266af.zone)) {
      var_71b6ec738aa4ddd9 = level.MeteorShower.var_489b6e19226266af.zone zone_manager::function_9be530aafa9bf229(1, 1);

      if(isDefined(var_71b6ec738aa4ddd9) && var_71b6ec738aa4ddd9.size > 0) {
        var_8573a8362a84f9fb = arrayrandomize(var_71b6ec738aa4ddd9);

        if(isDefined(var_8573a8362a84f9fb) && var_8573a8362a84f9fb.size > 0) {
          foreach(var_4e90d25f73f94f1e in var_8573a8362a84f9fb) {
            if(var_4e90d25f73f94f1e.is_enabled && var_4e90d25f73f94f1e.is_active) {
              var_d2b2ff10b10f251e = function_eb5de5214f8641a6(var_4e90d25f73f94f1e.origin);

              if(isDefined(var_d2b2ff10b10f251e)) {
                level.MeteorShower.var_489b6e19226266af = undefined;
                return var_d2b2ff10b10f251e;
              }
            }
          }
        }
      }
    }
  }

  return level.MeteorShower.var_1ac87cad5ce56a7e;
}

function private function_eb5de5214f8641a6(var_c65117d8a1611708) {
  var_c18d692323a803dc = 10;

  for(var_378615826c70e919 = 0; var_378615826c70e919 < var_c18d692323a803dc; var_378615826c70e919++) {
    var_d2b2ff10b10f251e = utility::function_7afe366c29a77c34(var_c65117d8a1611708, 3000);

    if(function_af71737b74c37d24(var_d2b2ff10b10f251e)) {
      return var_d2b2ff10b10f251e;
    }
  }
}

function private function_af71737b74c37d24(point) {
  var_1fda85c38f9d9fc1 = squared(150);

  if(distancesquared(point, level.MeteorShower.var_489b6e19226266af.playerorigin) <= var_1fda85c38f9d9fc1) {
    return false;
  }

  closesttacpoint = findclosesttacpoint(point);
  var_204a6a925cf5a73b = closesttacpoint.navzoneindex != -1 && isDefined(closesttacpoint.var_e94b81e2231e2a9);
  return var_204a6a925cf5a73b && tacpointexposedtosky(closesttacpoint);
}

function private function_fb6476cd2db35782(point) {
  var_1fda85c38f9d9fc1 = squared(150);

  if(distancesquared(point, level.MeteorShower.var_489b6e19226266af.playerorigin) > var_1fda85c38f9d9fc1) {
    return false;
  }

  closesttacpoint = findclosesttacpoint(point);
  var_d2637ae727876704 = closesttacpoint.navzoneindex == -1 || !isDefined(closesttacpoint.var_e94b81e2231e2a9);
  return var_d2637ae727876704 || !tacpointexposedtosky(closesttacpoint);
}

function on_round_end(params) {
  level.MeteorShower.var_49aa9241913767c = undefined;
}

function function_593ad482a6e14ce(var_d2b2ff10b10f251e) {
  level endon(#"game_ended");
  var_bddff182d98f59f6 = var_d2b2ff10b10f251e + (0, -1200, 7500);
  var_93436b5d97cfd76c = vectortoangles(var_d2b2ff10b10f251e - var_bddff182d98f59f6);
  mover = utility::spawn_model("tag_origin", var_bddff182d98f59f6, var_93436b5d97cfd76c);
  meteor = spawnscriptable("ruby_meteor", var_bddff182d98f59f6, var_93436b5d97cfd76c);
  meteor scriptablesetparententity(mover);
  mover moveTo(var_d2b2ff10b10f251e, 3.25);
  mover utility::waittill_notify_or_timeout("movedone", 3.25);
  var_5045f22a69c15ba8 = spawnscriptable("ruby_meteor_ground_impact", var_d2b2ff10b10f251e, (0, 0, 1));
  earthquake(0.7, 1, var_d2b2ff10b10f251e, 312.5);
  playrumbleonposition("heavy_1s", var_d2b2ff10b10f251e);
  var_e7405bf7d62c89d7 = getplayersandaiarrayinradius(var_d2b2ff10b10f251e, 250);

  if(getdvarfloat(@ "hash_a00ddf81f4c86fa5", -1) >= 1) {
    level thread utility::draw_circle(var_d2b2ff10b10f251e, 250, (0, 1, 0), 1, 0, 30);
  }

  foreach(var_34f854d455691dbe in var_e7405bf7d62c89d7) {
    dmg = var_34f854d455691dbe function_c99d7c6e55ebcdbc();
    var_35d58ac89bf4b5ca = distance(var_d2b2ff10b10f251e, var_34f854d455691dbe.origin);
    var_a9e6352b74faa839 = math::lerp_fraction(0, 250, var_35d58ac89bf4b5ca);

    if(isDefined(dmg)) {
      if(isPlayer(var_34f854d455691dbe) && !player::isinlaststand(var_34f854d455691dbe)) {
        if(!isDefined(var_34f854d455691dbe.var_6af85eeaf0fcb766)) {
          var_34f854d455691dbe function_aff9e3318887c1fb(var_d2b2ff10b10f251e, var_a9e6352b74faa839);
          var_34f854d455691dbe shellshock_utility_cpmp::_shellshock(%"shock_ruby_meteor_impact", #"damage", 1.5);
        }
      } else if(isai(var_34f854d455691dbe)) {
        if(dmg > var_34f854d455691dbe.health) {
          if(!var_34f854d455691dbe.noragdoll && !var_34f854d455691dbe.script_noragdoll) {
            var_34f854d455691dbe function_7ef5e200a10ee4e7(var_d2b2ff10b10f251e, var_a9e6352b74faa839);
          }

          var_34f854d455691dbe zm_cleanup_manager::function_dd62e2042418b7e5();
        } else if(self.subclass != "zombie_galileo") {
          if(var_34f854d455691dbe zombie_knockdown::function_99b2020a564d9c7e(var_d2b2ff10b10f251e)) {
            var_34f854d455691dbe function_29853e0388efeb81(var_d2b2ff10b10f251e, var_a9e6352b74faa839);
          } else if(var_34f854d455691dbe.aicategory) {
            var_34f854d455691dbe zombie_stun::stun_ai(2.5);
          }
        }
      }

      if(!(isPlayer(var_34f854d455691dbe) && isDefined(var_34f854d455691dbe.var_6af85eeaf0fcb766))) {
        var_34f854d455691dbe dodamage(dmg, var_d2b2ff10b10f251e, mover, mover, "MOD_EXPLOSIVE", level.weaponnone, "none", undefined, 1073741824);
      }
    }
  }

  level thread function_b1dbf66885785977(var_d2b2ff10b10f251e, var_93436b5d97cfd76c[1]);
  meteor freescriptable();
  wait 1;
  mover delete();
  wait 3;

  if(isDefined(var_5045f22a69c15ba8)) {
    var_5045f22a69c15ba8 freescriptable();
  }
}

function private function_c99d7c6e55ebcdbc() {
  dmg = 0;

  if(isPlayer(self)) {
    if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_phd_flopper", #"phdflopper_safe_slide") && self issprintsliding()) {
      dmg = 0;
    } else {
      dmg = 55;
    }
  } else if(isai(self)) {
    if(self.subclass == "zombie_galileo" || self.subclass == "zombie_galileo_drone") {
      dmg = 0;
    } else {
      dmg = namespace_9d8e359c3b1041e5::function_870440d8340968c0(self.subclass, zm_utility::get_round_number());

      if(self.aicategory) {
        switch (self.aicategory) {
          case #"hash_84fcf5e68d7230b2":
            dmg *= 0.25;
            break;
          case #"hash_8c089e813083e510":
            dmg *= 0.12;
            break;
          case #"hash_7b0e2f2ed84f34":
            dmg *= 0.1;
            break;
          case #"hash_4e47eb6c32f5b165":
            dmg *= 0.05;
            break;
          case #"hash_7e8a002ed096276c":
            dmg = 0;
            break;
        }
      }
    }
  } else {
    dmg = 50;
  }

  return dmg;
}

function private function_aff9e3318887c1fb(var_d2b2ff10b10f251e, var_a9e6352b74faa839) {
  var_86e55fb678d98536 = 50;
  var_fc001b893dc5e0db = 300;
  var_9bb6838a78485cf2 = 500;
  var_4875c4a245b82147 = vectornormalize2(self.origin - var_d2b2ff10b10f251e);

  if(var_4875c4a245b82147 == (0, 0, 0)) {
    var_4875c4a245b82147 = anglesToForward(self.angles);
  }

  var_49942a609994af62 = vectorcross(var_4875c4a245b82147, (0, 0, 1));
  var_d750b8a81b34edc6 = math::lerp(var_9bb6838a78485cf2, var_fc001b893dc5e0db, var_a9e6352b74faa839);
  var_f186e7fac7ca9a06 = getdvarfloat(@ "hash_21bfc2f5f654ff20", var_86e55fb678d98536);
  var_ef80cc2f15de82de = getdvarfloat(@ "hash_63a5c8451997935d", var_d750b8a81b34edc6);
  var_e404e8a66729064f = rotatepointaroundvector(var_49942a609994af62, var_4875c4a245b82147, var_f186e7fac7ca9a06);
  self knockback(var_e404e8a66729064f, var_ef80cc2f15de82de, 1);
}

function private function_29853e0388efeb81(var_d2b2ff10b10f251e, var_a9e6352b74faa839) {
  var_a85e18f6e2a76eef = 25;
  var_f0057641911a379a = 200;
  var_d76388e2199bd98f = 300;
  var_ef80cc2f15de82de = math::lerp(var_d76388e2199bd98f, var_f0057641911a379a, var_a9e6352b74faa839);
  var_f186e7fac7ca9a06 = var_a85e18f6e2a76eef;
  zombie_knockdown::function_6fc167d4a3590991(var_d2b2ff10b10f251e, var_ef80cc2f15de82de, var_f186e7fac7ca9a06);
}

function private function_7ef5e200a10ee4e7(var_d2b2ff10b10f251e, var_a9e6352b74faa839) {
  var_c31dc26c108992f8 = 45;
  var_f186e7fac7ca9a06 = var_c31dc26c108992f8;
  var_ef80cc2f15de82de = math::lerp(7000, 5500, var_a9e6352b74faa839);
  var_4875c4a245b82147 = vectornormalize2(self.origin - var_d2b2ff10b10f251e);
  var_49942a609994af62 = vectorcross(var_4875c4a245b82147, (0, 0, 1));
  var_e404e8a66729064f = rotatepointaroundvector(var_49942a609994af62, var_4875c4a245b82147, var_f186e7fac7ca9a06);
  var_e404e8a66729064f = var_ef80cc2f15de82de * var_e404e8a66729064f;
  self.ragdollimpactvector = var_e404e8a66729064f;
  self.ragdollhitloc = "torso_lower";
  self.forceragdollimmediate = 1;
}

function private function_b1dbf66885785977(var_dfd3708ddd6466e3, var_c5c4f0c50922dd67, var_7ffa0aaeaa288303) {
  if(!level.MeteorShower.var_49aa9241913767c) {
    return;
  }

  if(level utility::flag("bgb_time_out_active")) {
    return;
  }

  var_87c91812533c9c30 = undefined;

  if(level.var_a009ab14ee0d3223.var_5c8829ccd69f3862 - level.var_a009ab14ee0d3223.var_939db9ccafac43a7.size <= 0) {
    var_87c91812533c9c30 = 1;
  }

  var_dcc4b375335153af = randomintrange(2, 4);
  var_dbd1e0720212b830 = [];

  if(var_dcc4b375335153af == 1) {
    var_dbd1e0720212b830[0] = var_c5c4f0c50922dd67;
  } else {
    var_9f55d7ceeca21dbf = -70;
    var_cc0c8228db393d49 = 70;
    var_30496eadb602f2f8 = (var_cc0c8228db393d49 - var_9f55d7ceeca21dbf) / (var_dcc4b375335153af - 1);

    for(i = 0; i < var_dcc4b375335153af; i++) {
      spawnangles[i] = angleclamp180(var_c5c4f0c50922dd67 + var_9f55d7ceeca21dbf + i * var_30496eadb602f2f8);
    }
  }

  var_eee9da179dce7d86 = 0;

  for(i = 0; i < var_dcc4b375335153af; i++) {
    if(var_7ffa0aaeaa288303 || level.var_a009ab14ee0d3223.var_5c8829ccd69f3862 - level.var_a009ab14ee0d3223.var_939db9ccafac43a7.size <= 0) {
      return;
    }

    var_5c5f0b08b1ea248c = (0, spawnangles[i], 0);
    zombie_shade = agent_manager::spawn_agent("zombie_shade", var_dfd3708ddd6466e3, var_5c5f0b08b1ea248c);
    level.var_a009ab14ee0d3223.var_939db9ccafac43a7[level.var_a009ab14ee0d3223.var_939db9ccafac43a7.size] = zombie_shade;

    if(isDefined(zombie_shade)) {
      var_df622bf2765e51a6 = 600;
      var_567d9f7a7f216d20 = 75;
      var_15525c37c75b697e = 900;
      var_e80ef01ae4c28ac5 = 8;
      zombie_shade.var_1c0e0c6ae48aa459 = 1;
      zombie_shade.var_104b92bfbd83cbbb = "special_zombie_spawn";
      zombie_shade utility::ent_flag_wait_or_timeout("zombie_asm_init_finished", 0.5);
      roundnumber = zm_utility::get_round_number();
      zombie_shade zombie_utils::function_b9f07a39b299f9d6(roundnumber);
      var_fa9e89c63419ed31 = vectorcross((0, 0, 1), var_5c5f0b08b1ea248c);
      var_be2c47da36e907c1 = rotatepointaroundvector(var_fa9e89c63419ed31, var_5c5f0b08b1ea248c, -1 * getdvarfloat(@ "hash_7df1062a17f22630", var_567d9f7a7f216d20));
      zombie_shade namespace_5ab1d264026f6371::function_24f16fda82b04529(var_be2c47da36e907c1, getdvarfloat(@ "hash_a11d4d2b4c5987d6", var_df622bf2765e51a6), namespace_5ab1d264026f6371::function_7675d8c512712a21(1, getdvarfloat(@ "hash_ef310e3485c8db95", var_e80ef01ae4c28ac5), 0, getdvarfloat(@ "hash_f0461bfb4eb1db2e", var_15525c37c75b697e), undefined, 500), "roll_forward");
      zombie_shade namespace_5ab1d264026f6371::function_c47b4675a71d8167(&function_246c65be29de9445);
    }
  }

  zombie_shade thread function_ff30e2d96962a09f();
  return zombie_shade;
}

function private function_246c65be29de9445() {
  self.var_b6fba264632f0984 = "cannonball_failsafe";
  self.var_a13bed1ac47e1b2c = 1;
  self kill();
}

function function_ff30e2d96962a09f() {
  utility::waittill_notify_or_timeout("cannonball_end", 10);
  current_zone = zone_manager::get_current_zone();

  if(!current_zone.is_enabled && !self.damageshield) {
    self kill();
  }
}

function private function_e7c068b71e068fff(origin) {
  contents = trace::create_contents(0, 1, 0, 1, 1, 0, 1);
  return !trace::ray_trace_passed(origin, origin + (0, 0, 5000), undefined, contents);
}