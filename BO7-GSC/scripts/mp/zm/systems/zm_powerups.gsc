/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_powerups.gsc
*************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_vehicle_attack.gsc;
#using scripts\mp\zm\points.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\callbacks;
#using scripts\common\powerups;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\common\powerups\nuke;
#using scripts\mp\common\powerups\powerups;

#namespace zm_powerups;

function function_8814f20eb9ae6e88() {
  utility::flag_wait("system_preinit_complete");
  namespace_567218689409ed7a::init(&points::function_dba92d8d0d986e4d, &points::function_39510422a7587608);
  level callback::add("on_round_ai_spawn_started", &on_round_ai_spawn_started);
  level callback::add("on_round_last_ai_killed", &on_round_last_ai_killed);
  nuke::function_da3f6806a9d04f42(&function_1dee1a08fb35468);
  powerups::function_ec104e299cd2d1(&function_ac8b95bb5965f259);
  root = powerups::function_8ee77fc699f9d8c3();
  root.var_702fcdb304535fd8 = &function_b47aa97d79fac275;
  root.var_fda058ab47aeb2c0 = &function_61afae3fc98be476;
  root.var_7e48fc8856716bef = &function_9a2c72be3c18ccba;
  function_9a0f44637042c0a6();
  bundle = powerups::function_7b1dd8e8c5ce76a0();
  level.powerups_root.var_2bdbb0ac4a86c6b4 = bundle.var_3a8d076dd0f5523c;
  level.powerups_root.var_517ad9a558e38e13 = bundle.var_1751d29d964aeb90;
  level.powerups_root.var_be6168698e2361d3 = bundle.var_bf2f6ec9827a6fe2;
  level.powerups_root.var_b3d074587716a5df = bundle.var_196a3232e1846400;
  level.powerups_root.var_eb0306fb78be6de2 = bundle.var_eb0306fb78be6de2;
  level utility::flag_set("zm_powerups_init_done");
}

function private function_9a0f44637042c0a6() {
  powerups::function_b866c9218ee4cb7("powerup_drop_max_per_round", powerups::function_7b1dd8e8c5ce76a0().var_f25a0cc4b3f393e1);
}

function private on_round_ai_spawn_started(params) {
  if(isDefined(params.roundendrewardlist)) {
    foreach(var_b1365af5585d51ef in params.roundendrewardlist) {
      switch (var_b1365af5585d51ef.rewardtype) {
        case #"hash_f2ed8a54cbe19f9b":
          powerups::function_b3ef1ccbc3c4bbbb(0);
          break;
        default:
          break;
      }
    }
  }

  function_d3e1d0b1946abaa5(0);
}

function private on_round_last_ai_killed(params) {
  if(!isDefined(params.roundendrewardlist) || level.var_d387a7914df3c24a.var_a56fc07f056a7549) {
    return;
  }

  foreach(var_b1365af5585d51ef in params.roundendrewardlist) {
    switch (var_b1365af5585d51ef.rewardtype) {
      case #"hash_f2ed8a54cbe19f9b":
        level thread function_ca94ff5e7e47739(var_b1365af5585d51ef.rewardref, params.ai, params.attacker, params.var_664fc2b93d674b62);
        break;
      default:
        break;
    }
  }
}

function private function_ca94ff5e7e47739(powerup_ref, var_a69b69de36072cb1, attacker, var_f54a75d1f8e8c15c) {
  level endon(#"game_ended");
  var_21c3b67f1a74cd8e = var_f54a75d1f8e8c15c ?? undefined;
  var_35933e006285be5d = var_a69b69de36072cb1.var_5e0be30a5816a64d;

  if(!isDefined(var_21c3b67f1a74cd8e)) {
    if(var_a69b69de36072cb1._blackboard.onTheWall) {
      var_1cd42b467bcdb140 = 600;
      var_288fe9115b5c78a3 = 0.99;
      tracestartpoint = var_35933e006285be5d;
      upvec = anglestoup(var_a69b69de36072cb1.angles);
      var_f644e34742f74a80 = (0, 0, -1);

      if(vectordot(upvec, var_f644e34742f74a80) <= var_288fe9115b5c78a3) {
        var_431cdd75f367342b = 25;
        tracestartpoint += var_431cdd75f367342b * upvec;
      }

      traceendpoint = tracestartpoint + var_1cd42b467bcdb140 * var_f644e34742f74a80;
      var_ea45101bd908ef3d = physics_raycast(tracestartpoint, traceendpoint, trace::create_world_contents(), [], 0, "physicsquery_closest");

      if(isDefined(var_ea45101bd908ef3d[0]["position"])) {
        var_21c3b67f1a74cd8e = var_ea45101bd908ef3d[0]["position"];
      }

      if(!isDefined(var_21c3b67f1a74cd8e)) {
        var_acaf412df6146f78 = 80;
        var_308e3f214dd03bad = anglesToForward(attacker.angles);
        var_cac82374854c57c6 = getclosestpointonnavmesh(attacker.origin);
        var_ca95aba406b0b283 = var_cac82374854c57c6 + var_308e3f214dd03bad * var_acaf412df6146f78;
        var_b7ed01cdc20ed8cf = navtrace(var_cac82374854c57c6, var_ca95aba406b0b283, var_a69b69de36072cb1, 1);
        var_21c3b67f1a74cd8e = var_b7ed01cdc20ed8cf["position"];
      }
    } else if(isDefined(var_a69b69de36072cb1)) {
      foreach(zone_struct in level.zone_manager.inited_defs) {
        var_ebf5adb85ab05c49 = zone_manager::function_ac62281be3d43322(var_35933e006285be5d);

        if(var_ebf5adb85ab05c49 == zone_struct.zone_name) {
          var_21c3b67f1a74cd8e = var_35933e006285be5d;
          break;
        }
      }

      killedbyplayer = isDefined(attacker.origin) && attacker.origin != (0, 0, 0);

      if(!isDefined(var_21c3b67f1a74cd8e)) {
        var_28343eb233cd40f = var_a69b69de36072cb1 getpath();

        if(!isDefined(var_28343eb233cd40f) && killedbyplayer) {
          var_62ba1c66e7827a78 = getclosestpointonnavmesh(var_35933e006285be5d);
          var_28343eb233cd40f = var_a69b69de36072cb1 findpath(var_62ba1c66e7827a78, attacker.origin);
        }

        if(isDefined(var_28343eb233cd40f)) {
          foreach(point in var_28343eb233cd40f) {
            foreach(zone_struct in level.zone_manager.inited_defs) {
              var_ebf5adb85ab05c49 = zone_manager::function_ac62281be3d43322(point);

              if(var_ebf5adb85ab05c49 == zone_struct.zone_name) {
                var_21c3b67f1a74cd8e = point;
                break;
              }
            }

            if(isDefined(var_21c3b67f1a74cd8e)) {
              break;
            }
          }
        }
      }

      if(!isDefined(var_21c3b67f1a74cd8e)) {
        if(killedbyplayer) {
          var_21c3b67f1a74cd8e = getclosestpointonnavmesh(var_35933e006285be5d);
        } else if(isDefined(level.players[0])) {
          level.players[0] function_c387dec4aca29a14();
          var_27317a5528a81d9b = 100;

          if(isDefined(level.players[0])) {
            var_21c3b67f1a74cd8e = level.players[0].origin + anglesToForward(level.players[0].angles) * var_27317a5528a81d9b;
          }
        }
      }
    }
  }

  if(isDefined(var_21c3b67f1a74cd8e)) {
    if(isDefined(var_a69b69de36072cb1) && var_a69b69de36072cb1 namespace_20f61628c2a5aebc::function_80e29e81af8dfa24()) {
      var_57b6925b3b3843bc = squared(150);
      var_df6fa663feac5e3f = 80;
      var_21c3b67f1a74cd8e += anglesToForward(var_a69b69de36072cb1.angles) * -1 * var_df6fa663feac5e3f;
    } else {
      var_57b6925b3b3843bc = squared(75);
    }

    ground_origin = utility::drop_to_ground(var_21c3b67f1a74cd8e, 30, -200);

    if(distancesquared(ground_origin, var_21c3b67f1a74cd8e) >= var_57b6925b3b3843bc) {
      var_21c3b67f1a74cd8e = ground_origin;
    }

    powerups::function_7275e99e3c9ca9a2(powerup_ref, var_21c3b67f1a74cd8e, "drop");
    waitframe();
    powerups::function_b3ef1ccbc3c4bbbb(1);
  }
}

function function_c387dec4aca29a14() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  while(true) {
    zone_name = zone_manager::function_ac62281be3d43322(self.origin);

    if(isDefined(zone_name)) {
      break;
    }

    wait 1;
  }
}

function private function_1dee1a08fb35468(var_ea2388c8f39e62f6) {
  if(var_ea2388c8f39e62f6 && nuke::function_793f52c28e9c0afd()) {
    zm_round_spawning::function_b1aacaee86092345(1, "powerup_nuke_pause_spawning");
    return;
  }

  zm_round_spawning::function_b1aacaee86092345(0, "powerup_nuke_pause_spawning");
}

function private function_9a2c72be3c18ccba() {
  var_f12d271fff81f3c5 = [];

  foreach(player in level.players) {
    if(isPlayer(player) && self.team == player.team) {
      var_f701773818298fb4 = 1;

      if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
        var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](self, player);
      }

      if(var_f701773818298fb4) {
        var_f12d271fff81f3c5[var_f12d271fff81f3c5.size] = player;
      }
    }
  }

  return var_f12d271fff81f3c5;
}

function private function_ac8b95bb5965f259(powerup) {
  var_221b23d61b25cd4d = function_ac40c2f0aea04061();

  if(!isDefined(var_221b23d61b25cd4d)) {
    return;
  }

  function_d3e1d0b1946abaa5(var_221b23d61b25cd4d + 1);
}

function function_d3e1d0b1946abaa5(n_count) {
  root = powerups::function_8ee77fc699f9d8c3();
  root.var_dc90547ffa71a8f5 = n_count;
}

function private function_ac40c2f0aea04061() {
  root = powerups::function_8ee77fc699f9d8c3();

  if(!isDefined(root.var_dc90547ffa71a8f5)) {
    return;
  }

  return root.var_dc90547ffa71a8f5;
}

function private function_b47aa97d79fac275(params) {
  assert(self == level);
  var_1c003c2d27a6ca98 = function_50fe6394383606f0(params);

  if(!namespace_567218689409ed7a::function_84bf81b6a17f43ab(params)) {
    return 0;
  }

  if(level.var_d387a7914df3c24a.var_a56fc07f056a7549) {
    return var_1c003c2d27a6ca98;
  }

  if(isDefined(function_ac40c2f0aea04061()) && function_ac40c2f0aea04061() >= powerups::function_c6d79568fefa1f13("powerup_drop_max_per_round") && !var_1c003c2d27a6ca98 && !var_1c003c2d27a6ca98) {
    return 0;
  }

  player = params.eattacker;

  if(!isPlayer(player)) {
    return 0;
  }

  if(level.powerups_root.var_eb0306fb78be6de2) {
    var_a13bed1ac47e1b2c = params.var_ff1fcfacc6a3651d.var_a13bed1ac47e1b2c;
    droprate = level.powerups_root.var_2bdbb0ac4a86c6b4;
    currentround = zm_round_logic::function_c00961f92fc28240();

    if(currentround > level.powerups_root.var_517ad9a558e38e13) {
      var_a264a50e7f695684 = currentround - level.powerups_root.var_517ad9a558e38e13;
      var_8401141f3d2fc36f = var_a264a50e7f695684 * level.powerups_root.var_be6168698e2361d3;
      droprate = max(droprate - var_8401141f3d2fc36f, level.powerups_root.var_b3d074587716a5df);
    }

    var_3d4536294df9b076 = randomfloat(1);
    var_6b823e4600bbbedf = droprate >= var_3d4536294df9b076;

    if(!var_6b823e4600bbbedf && !var_a13bed1ac47e1b2c && var_1c003c2d27a6ca98) {
      return 1;
    }

    if(!isDefined(level.powerups_root.var_75b2a0f7a5e43011)) {
      level.powerups_root.var_75b2a0f7a5e43011 = 0;
    }

    if(var_6b823e4600bbbedf && level.powerups_root.var_75b2a0f7a5e43011 + utility::function_4b74c15943231980(2) < gettime()) {
      level.powerups_root.var_75b2a0f7a5e43011 = gettime();
      return var_6b823e4600bbbedf;
    }

    return var_6b823e4600bbbedf;
  }

  root = powerups::function_8ee77fc699f9d8c3();
  players = player function_9a2c72be3c18ccba();

  if(!isDefined(root.var_cf6a4eb637767dc8)) {
    root.var_cf6a4eb637767dc8 = 0;
    root.var_9b8b6b7f3726d294 = player function_9bb0ae36d394784b(players.size);
  }

  root.var_cf6a4eb637767dc8++;
  var_6b823e4600bbbedf = isDefined(level.var_3dcd842934704d44) && !params.etarget.var_a13bed1ac47e1b2c || root.var_cf6a4eb637767dc8 >= root.var_9b8b6b7f3726d294;

  if(var_6b823e4600bbbedf) {
    if(root.var_cf6a4eb637767dc8 >= root.var_9b8b6b7f3726d294) {
      function_8d76196d518e9db7();
      root.var_cf6a4eb637767dc8 = 0;
      root.var_9b8b6b7f3726d294 = player function_9bb0ae36d394784b(players.size);
    }
  } else if(!params.etarget.var_a13bed1ac47e1b2c && var_1c003c2d27a6ca98) {
    return 1;
  }

  return var_6b823e4600bbbedf;
}

function function_fb99058524336897(var_ebda770a8165cfce) {
  if(!isDefined(level.var_1db3142b2dbcd1a9)) {
    level.var_1db3142b2dbcd1a9 = [];
  }

  level.var_1db3142b2dbcd1a9 = arraycombineunique(level.var_1db3142b2dbcd1a9, [var_ebda770a8165cfce]);
}

function private function_50fe6394383606f0(params) {
  if(isPlayer(params.eattacker) && isDefined(level.var_1db3142b2dbcd1a9)) {
    foreach(func in level.var_1db3142b2dbcd1a9) {
      var_d5bf8c681388b1f4 = [[func]](params);

      if(var_d5bf8c681388b1f4) {
        return var_d5bf8c681388b1f4;
      }
    }
  }
}

function private function_61afae3fc98be476(params) {
  if(isai(self) && (self.var_48960fedb514aedd || self.var_a13bed1ac47e1b2c || self.var_66f3cbed3259b86f)) {
    return false;
  }

  return true;
}

function private function_8d76196d518e9db7() {
  var_6e5c5ae3070308ea = 990;
  var_9ce0657461521a0c = 999;
  drop_event_ranges = powerups::function_c6d79568fefa1f13("drop_event_ranges");

  foreach(var_11569b3c8558cea9 in drop_event_ranges) {
    var_11569b3c8558cea9.n_min = min(var_6e5c5ae3070308ea, var_11569b3c8558cea9.n_min + var_11569b3c8558cea9.var_45162660329a9117);
    var_11569b3c8558cea9.n_max = min(var_9ce0657461521a0c, var_11569b3c8558cea9.n_max + var_11569b3c8558cea9.var_45162660329a9117);
  }

  powerups::function_b866c9218ee4cb7("drop_event_ranges", drop_event_ranges);
}

function private function_9bb0ae36d394784b(n_players) {
  range = function_c53c229a55131535(n_players);
  var_9b8b6b7f3726d294 = undefined;

  if(range["max"] != 0 || range["min"] != 0) {
    if(range["max"] > range["min"]) {
      var_9b8b6b7f3726d294 = powerups::function_c22fadb914bc23e8(range["min"], range["max"]);
    } else {
      root = powerups::function_8ee77fc699f9d8c3();
      assertmsg("<dev string:x24>" + root.var_169c06f1fc1a8e07 + "<dev string:x6c>");
    }
  }

  return var_9b8b6b7f3726d294;
}

function private function_c53c229a55131535(n_players) {
  drop_event_ranges = powerups::function_c6d79568fefa1f13("drop_event_ranges");
  assert(isarray(drop_event_ranges) && drop_event_ranges.size > 0, "<dev string:x84>");
  var_2a96daa45eee8902 = powerups::function_c6d79568fefa1f13("drop_event_incremental_number_per_player") ?? 0;
  var_9427f9900954be7 = 999;
  var_ce8f7a9fb0155a1a = 990;
  var_aab995099c6bc79c = 999;

  foreach(var_11569b3c8558cea9 in drop_event_ranges) {
    var_67b7ee11dc76cc8f = abs(var_11569b3c8558cea9.n_players - n_players);

    if(var_67b7ee11dc76cc8f < var_9427f9900954be7) {
      var_a8bc9f3576bd578 = (n_players - var_11569b3c8558cea9.n_players) * var_2a96daa45eee8902;
      var_ce8f7a9fb0155a1a = var_11569b3c8558cea9.n_min + var_a8bc9f3576bd578;
      var_aab995099c6bc79c = var_11569b3c8558cea9.n_max + var_a8bc9f3576bd578;
      var_9427f9900954be7 = var_67b7ee11dc76cc8f;
    }
  }

  range = [];
  range["min"] = int(var_ce8f7a9fb0155a1a);
  range["max"] = int(var_aab995099c6bc79c);
  return range;
}