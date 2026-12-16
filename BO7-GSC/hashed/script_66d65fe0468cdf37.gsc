/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_66d65fe0468cdf37.gsc
**********************************************/

#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using script_4bf223434bdc0646;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\values;

#namespace exfil_spawner;

function autoexec function_ad0841201e850a5c() {
  agent_spawner::function_531211d6229eb8c8("exfil", &spawn_agent);

  function_2666dbce81e798da();
}

function private spawn_agent(aitype, params) {
  var_1b3c678f60c10bda = undefined;
  var_9dc066f55533ae6e = undefined;
  var_3d9ebffc1c6a16c1 = undefined;
  var_588d4d50dff36d18 = undefined;
  selected_player = undefined;
  var_c0b3defd3cc90f15 = undefined;
  var_b56fad0e72116e21 = undefined;
  var_438357f9255dfa9d = 0;
  var_12e16941b3386ee8 = 0;

  if(isDefined(level.var_c7e360f994ad771b.var_42ada65a735fd2f3.origin)) {
    var_1607e8c4dc559e56 = isDefined(level.var_41b52e54c6e6ac2c) ? [[level.var_41b52e54c6e6ac2c]](level.var_c7e360f994ad771b) : [];
    var_c0b3defd3cc90f15 = level.var_c7e360f994ad771b.var_42ada65a735fd2f3.origin;

    if(var_1607e8c4dc559e56.size > 0) {
      var_b56fad0e72116e21 = zone_manager::function_14488b22d0abde53(utility::array_random(var_1607e8c4dc559e56));
    } else {
      var_b56fad0e72116e21 = zone_manager::function_90e5c3e2272b0130(var_c0b3defd3cc90f15);
    }
  }

  is_elite = 0;
  aitype = function_b3988325430ce242(aitype) ?? aitype;
  var_f9429974aeea6b33 = namespace_c7157c2cd884c5d5::function_e05919b47b9a0cda("elite");

  if(arraycontains(var_f9429974aeea6b33, aitype)) {
    is_elite = 1;
  }

  if(isDefined(var_c0b3defd3cc90f15)) {
    var_c68ccaab1174cea1 = function_47c86977a18df38b(utility::get_alive_players(), var_c0b3defd3cc90f15);
    var_774c0b07496cfb12 = istrue(params.var_774c0b07496cfb12);

    if(var_774c0b07496cfb12 || is_elite) {
      var_1b3c678f60c10bda = var_c0b3defd3cc90f15;
      var_9dc066f55533ae6e = var_b56fad0e72116e21;
      var_438357f9255dfa9d = 1;
    } else {
      selected_player = utility::array_random(level.players);

      if(isDefined(selected_player)) {
        var_77898ab40e53d0ae = selected_player.var_e596d52df0e4ad4.zone_struct ?? zone_manager::function_90e5c3e2272b0130(selected_player.origin);
        var_9dc066f55533ae6e = undefined;
        var_1b3c678f60c10bda = undefined;

        if(zone_manager::function_3ff6878b2e7f0b5(var_77898ab40e53d0ae)) {
          var_12e16941b3386ee8 = 1;
          var_1b3c678f60c10bda = selected_player.origin;
          var_9dc066f55533ae6e = selected_player.var_e596d52df0e4ad4.zone_struct ?? zone_manager::function_90e5c3e2272b0130(selected_player.origin);
        } else {
          var_bb9a42d0b4e5ecf5 = function_40be4efa9ac54eea(selected_player, var_77898ab40e53d0ae, aitype);

          if(var_bb9a42d0b4e5ecf5.size > 0) {
            var_588d4d50dff36d18 = var_bb9a42d0b4e5ecf5;
            var_9dc066f55533ae6e = utility::array_random(var_bb9a42d0b4e5ecf5);
            var_1b3c678f60c10bda = var_9dc066f55533ae6e.origin;
          }
        }
      }
    }
  }

  if(!isDefined(var_9dc066f55533ae6e) || !function_8f5f58bdd9e44f42(var_9dc066f55533ae6e, aitype)) {
    return;
  }

  if(var_9dc066f55533ae6e === var_b56fad0e72116e21) {
    ai = agent_spawner::function_a55a10f85b2c3acf(aitype, "zone", {
      #zones: [var_b56fad0e72116e21]
    });
    return ai;
  }

  if(isDefined(var_1b3c678f60c10bda)) {
    var_c1d267c4624f01e6 = getclosestpointonnavmesh(var_1b3c678f60c10bda);
    spawn_positions = getrandomnavpoints(var_c1d267c4624f01e6, 3000, 32);
    var_b48edb6243292e44 = undefined;
    closest_dist = undefined;

    if(isDefined(spawn_positions)) {
      var_d825c8a9da1fd067 = [];

      foreach(pos in spawn_positions) {
        var_48607cfdb87ffbae = distance2dsquared(var_c1d267c4624f01e6, pos);

        if(var_12e16941b3386ee8) {
          if(var_48607cfdb87ffbae < 62500) {
            continue;
          }

          if(var_48607cfdb87ffbae > 1000000) {
            continue;
          }

          player_forward = anglesToForward(selected_player.angles);
          var_601dbba119b9dd8e = pos - var_c1d267c4624f01e6;

          if(vectordot(player_forward, var_601dbba119b9dd8e) > 0) {
            var_507c4a781f4f8c9a = 64;
            player_right = anglestoright(selected_player.angles);

            if(abs(vectordot(player_right, var_601dbba119b9dd8e)) < var_507c4a781f4f8c9a) {
              continue;
            }
          }
        } else {
          if(var_48607cfdb87ffbae < 10000) {
            continue;
          }

          if(var_48607cfdb87ffbae > 9000000) {
            continue;
          }
        }

        if(!isDefined(var_588d4d50dff36d18)) {
          var_588d4d50dff36d18 = [var_9dc066f55533ae6e];
        }

        current_zone = zone_manager::function_90e5c3e2272b0130(pos);

        if(isDefined(current_zone) && (var_9dc066f55533ae6e === current_zone || arraycontains(var_588d4d50dff36d18, current_zone))) {
          var_d825c8a9da1fd067[var_d825c8a9da1fd067.size] = pos;

          if(isDefined(var_c0b3defd3cc90f15)) {
            dist = distance2dsquared(var_c0b3defd3cc90f15, pos);

            if(!isDefined(closest_dist) || dist < closest_dist) {
              closest_dist = dist;
              var_b48edb6243292e44 = pos;
            }
          }
        }
      }

      if(var_12e16941b3386ee8) {
        spawn_pos = var_b48edb6243292e44;
      } else {
        spawn_pos = utility::array_random(var_d825c8a9da1fd067);
      }

      if(!isDefined(spawn_pos)) {
        return;
      }

      var_9516781d60c11d99 = 0;

      if(isDefined(selected_player)) {
        var_9516781d60c11d99 = vectortoyaw(selected_player.origin - spawn_pos);
      }

      agent = agent_manager::spawn_agent(aitype, spawn_pos, (0, var_9516781d60c11d99, 0));

      if(isDefined(agent)) {
        agent callback::callback("on_exfil_ai_spawned");
        spawn_loc = spawnStruct();
        spawn_loc.origin = spawn_pos;
        script_animation = isDefined(level.scr_anim[agent.animname]["spawn_air"]) ? "spawn_air" : isDefined(level.scr_anim[agent.animname]["spawn_fast"]) ? "spawn_fast" : "spawn";
        spawn_loc.script_animation = script_animation;
        agent thread agent_spawner::function_ce10e453e7f7bb8e(spawn_loc);

        if(var_438357f9255dfa9d) {
          agent val::set("exfil_spawner", "ignore_cleanup", 1);
          agent.var_dff84042581698c3 = 1;
        }
      }

      return agent;
    }
  }
}

function private function_edfc7383b8c609cf() {
  count = 0;
  ai_array = getaiarray();

  foreach(ai in ai_array) {
    if(ai.var_dff84042581698c3) {
      count += 1;
    }
  }

  return count;
}

function private function_8f5f58bdd9e44f42(zone, aitype) {
  var_85f0c35a2f6b17b0 = ai::function_29ab862ec4f51541(aitype);
  assert(isDefined(var_85f0c35a2f6b17b0));
  var_1a9b0f646392d240 = function_b3988325430ce242(var_85f0c35a2f6b17b0);
  var_a8f32289faa2f30e = level.var_1d03be60f0a95b1c[zone.script_zone_name];

  if(isDefined(var_a8f32289faa2f30e)) {
    foreach(var_be0e80d5b51fdb6c in var_a8f32289faa2f30e) {
      if(isDefined(var_be0e80d5b51fdb6c.var_d4e786d76c6edbd7) && arraycontains(var_be0e80d5b51fdb6c.var_d4e786d76c6edbd7, var_85f0c35a2f6b17b0)) {
        return true;
      }
    }
  }

  return false;
}

function private function_40be4efa9ac54eea(player, var_77898ab40e53d0ae, aitype) {
  if(!isDefined(var_77898ab40e53d0ae)) {
    return [];
  }

  var_c96b1c3cfbbd6aac = var_77898ab40e53d0ae zone_manager::function_9be530aafa9bf229(1, 1);
  player_direction = player namespace_af5a2e4a7277c1d::function_6aa4b5494255506b();
  var_675929c77aea7442 = -1;
  var_5debe042d3caec64 = [var_77898ab40e53d0ae];
  possible_zones = [];
  new_zone = var_77898ab40e53d0ae;
  var_1bdba433a495e631 = 3;

  for(var_20c8b0019bf67588 = 0; var_20c8b0019bf67588 < var_1bdba433a495e631 && isDefined(new_zone); var_20c8b0019bf67588++) {
    var_c96b1c3cfbbd6aac = new_zone zone_manager::function_9be530aafa9bf229(1, 1);
    var_675929c77aea7442 = -1;

    foreach(var_82733f6af6e5f6d7 in var_c96b1c3cfbbd6aac) {
      if(arraycontains(var_5debe042d3caec64, var_82733f6af6e5f6d7)) {
        continue;
      }

      var_5debe042d3caec64[var_5debe042d3caec64.size] = var_82733f6af6e5f6d7;

      if(function_8f5f58bdd9e44f42(var_82733f6af6e5f6d7, aitype)) {
        dot_product = vectordot(player_direction, vectorNormalize(var_82733f6af6e5f6d7.origin - player.origin));

        if(dot_product > var_675929c77aea7442 && dot_product > 0) {
          possible_zones[possible_zones.size] = var_82733f6af6e5f6d7;
          var_675929c77aea7442 = dot_product;
          new_zone = var_82733f6af6e5f6d7;
        }
      }
    }
  }

  return possible_zones;
}

function function_2666dbce81e798da() {
  devgui::function_9082edeb5db93280("<dev string:x24>" + "<dev string:x30>" + "<dev string:x36>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x38>", "<dev string:x4f>", &function_b998ae43db9ea7a4, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_b998ae43db9ea7a4() {
  while(true) {
    if(isDefined(level.players)) {
      foreach(player in level.players) {
        var_29c712a3c9b9188c = getclosestpointonnavmesh(player.origin);
        sphere(var_29c712a3c9b9188c, 2, (0, 0, 1), 1, 1);
        utility::draw_circle(var_29c712a3c9b9188c, 250, (0, 0, 1), 1, 1, 1);
        utility::draw_circle(var_29c712a3c9b9188c, 1000, (0, 0, 1), 1, 1, 1);
      }
    }

    waitframe();
  }
}

# /