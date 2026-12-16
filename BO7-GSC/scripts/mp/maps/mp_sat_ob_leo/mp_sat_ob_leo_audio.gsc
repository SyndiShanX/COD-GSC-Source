/*****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_ob_leo\mp_sat_ob_leo_audio.gsc
*****************************************************************/

#using script_194f8050b4a6d3a1;
#using script_1b56c93663a131b8;
#using script_2ac9beb1e2a3768f;
#using script_40e20f7a89e97828;
#using script_7e49e414c2648d6f;
#using script_df8c162c8d4de02;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob;

#namespace namespace_ffc8435b0f244783;

function private function_b840cf6bb7f160dc(var_dafe4dc0a58bbd2c) {}

function main() {
  level thread function_e1b608a9f3b728d2();
}

function function_e1b608a9f3b728d2() {
  snd::start_init(&_start);
  snd::wait_init();
  function_ffd9703f7faa0b76();
}

function _start(start_point) {
  assert(start_point == level.current_activity.dataobjects["<dev string:x24>"].value, "<dev string:x35>");
  level thread music(start_point);

  switch (start_point) {
    case #"hash_51672506f611ca4a":
      break;
    case #"hash_467334473970d984":
      thread function_93b7d86c76423752();
      break;
    case #"hash_a1d886628b9c1c1e":
      thread function_32e70b0c8b7ad710();
      break;
    case #"hash_96fa93e80a5130d6":
      thread function_787a0eb47c915ecc();
      break;
    case #"hash_e5e2b903463c96aa":
      thread function_5b0f3e7a35efafe0();
      break;
    case #"hash_e5bfefc620da38f4":
      thread function_5b79f3c0eb54f836();
      break;
    case #"hash_4cf5504eabd79645":
      thread function_b743d141ec468f0f();
      break;
    case #"hash_f9795bae90c39839":
      thread function_decd80d24e2d627f();
      break;
    case #"hash_4cf54d4eabd7918c":
      thread function_b743d241ec469142();
      break;
    case #"hash_ce11eeaafec14929":
      thread function_42607662885b67a7();
      break;
    case #"hash_dc0662e0d214f970":
      thread function_ccb85fd92c765c52();
      break;
    case #"hash_4b5db5e5db98495a":
      thread function_72f73e969dd6980();
      break;
    case #"hash_76ac1ef9e822114f":
      thread function_cdd8a1cab597832d();
      break;
    case #"hash_5c82e121ec679214":
      thread function_120cd8aa9ae21c42();
      break;
    case #"hash_c2c6bde4feae3fa9":
      thread function_e540677a0d88de9();
      break;
    case #"hash_3dd1b0578ff495b1":
      break;
    case #"hash_6d961012822f635":
    default:

      snd::function_7a77574e2157fbce("<dev string:x67>" + start_point + "<dev string:x86>");

      break;
  }
}

function function_ffd9703f7faa0b76() {
  level.var_dde95b8965b386f9 = undefined;
  level.musicenabled = 1;
}

function private function_2f8bab071e3e576a(var_dafe4dc0a58bbd2c) {}

function function_27b85a4356035eaf(soundalias, position, var_919dd0b20808d248) {
  if(!isDefined(var_919dd0b20808d248)) {
    var_919dd0b20808d248 = soundexists(soundalias) ? lookupsoundlength(soundalias) * 0.001 : 3;
  }

  var_79e9f9d2dae26ef = int(var_919dd0b20808d248 * 1000);
  radius = 60;
  depthtest = 0;

  while(var_79e9f9d2dae26ef >= 0) {
    color = (randomfloatrange(0.5, 1), randomfloatrange(0.5, 1), randomfloatrange(0.5, 1));
    alpha = var_79e9f9d2dae26ef * 0.001 / var_919dd0b20808d248;

    snd::print3dplus(soundalias, position, -1, "<dev string:x88>", color, alpha);
    snd::debugcrosshair(position, radius, (0, 0, 0), color, alpha, depthtest);
    snd::linesphere(position, radius, color, alpha, depthtest);

    var_79e9f9d2dae26ef -= 50;
    waitframe();
  }
}

function function_8298dcb33227b392(soundalias, position) {
  var_fec5f8989584192c = getdvarint(@ "hash_a33fc260b488106f", 1);

  if(var_fec5f8989584192c) {
    playsoundatpos(position, soundalias);

    if(snd::function_542b9fda0c23d8f4() > 0) {
      level thread function_27b85a4356035eaf(soundalias, position);
    }

    return;
  }

  snd::play(soundalias, position);
}

function function_5f3d6d464ae58ac3(var_3d951ffb93d4309a, base_angles, distance, direction) {
  direction_vector = (0, 0, 0);

  switch (direction) {
    case #"hash_87171c4dee93dfa":
      direction_vector = anglesToForward(base_angles);
      break;
    case #"hash_38d3fa95564c8924":
      direction_vector = anglesToForward(base_angles) * -1;
      break;
    case #"hash_fa3db8f6bd73eb80":
      direction_vector = anglestoup(base_angles);
      break;
    case #"hash_f91b350a054b6175":
      direction_vector = anglestoup(base_angles) * -1;
      break;
    case #"hash_96815ce4f2a3dbc5":
      direction_vector = anglestoright(base_angles);
      break;
    case #"hash_c9b3133a17a3b2d0":
      direction_vector = anglestoright(base_angles) * -1;
      break;
    default:
      direction_vector = anglesToForward(base_angles);
      break;
  }

  return var_3d951ffb93d4309a + direction_vector * distance;
}

function function_dee2acc8b25628c8(targetname) {
  assert(isstring(targetname));
  struct = utility::getStruct(targetname, "targetname");

  while(!isDefined(struct.interact)) {
    waitframe();
  }

  struct.interact waittill(#"trigger", ent);
  return ent;
}

function private function_d3634107b1060946(state, squad) {
  switch (state) {
    case #"hash_1c39674e5b0de0f3":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_leo_stealth_party_lp", 2, 115, 2, 8, 24);
      break;
    case #"hash_9e02cd4a0f3ca981":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_leo_welcome_party_lp", 4, 115, 2, 8, 24);
      break;
    case #"hash_3015d6b4c9f55525":
    case #"hash_7b6614415d1b2e48":
    default:
      break;
  }
}

function music(start) {
  level endon(#"game_ended");

  if(snd::did_once("leo_audio::music")) {
    return;
  }

  current_activity = namespace_6d6019dc2e6fcbab::function_887b5f3679586641();
  var_75d307dc39c381ca = snd::function_7a86238ee2359651(current_activity);
  squad = teams::function_72b89edf6b47c40a(var_75d307dc39c381ca[0]);
  start = current_activity.type;
  assert(isPlayer(var_75d307dc39c381ca[0]));
  assert(snd::issquad(squad));

  if(ob::nightmare()) {
    wait 2;
    namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_leo_escape_lp", 5, 130, 4, 32, 40);
    return;
  }

  switch (start) {
    default:

      snd::function_7a77574e2157fbce("<dev string:x8f>" + start + "<dev string:x86>");

    case #"hash_467334473970d984":
    case #"hash_51672506f611ca4a":
      utility::flag_wait("flag_intro_encounter_start");
      namespace_6d6019dc2e6fcbab::function_54ea0af205a8525f(squad, &function_d3634107b1060946);
      utility::flag_wait("facility_intro_complete");
      namespace_6d6019dc2e6fcbab::function_9decba9f8c0cb18(squad);
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
    case #"hash_a1d886628b9c1c1e":
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_leo_stealth_party_lp");
      utility::flag_wait("flag_presentation_puzzle_solved");
      wait 1.04348;
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      utility::flag_wait("flag_central_guild_bots_spawn");
      wait 0.5;
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_leo_war_machines_stinger");
      wait 2.08696;
      namespace_6d6019dc2e6fcbab::function_54ea0af205a8525f(squad, &function_d3634107b1060946);
      utility::flag_wait("flag_central_player_exiting");
      namespace_6d6019dc2e6fcbab::function_9decba9f8c0cb18(squad);
    case #"hash_96fa93e80a5130d6":
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_leo_stealth_party_lp");
      utility::flag_wait("flag_labs_start_vignettes");
      wait 3;
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_leo_welcome_party_lp");
      utility::flag_wait("flag_leo_macguffin_igc_start");
    case #"hash_e5e2b903463c96aa":
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_leo_welcome_party_lp");
      utility::flag_wait("flag_leo_macguffin_igc_start");
      wait 0.5;
      namespace_6d6019dc2e6fcbab::function_933c60716cce0c4e(squad, "mx_leo_entering_the_core");
      utility::flag_wait("flag_leo_macguffin_igc_done");
      wait 0.545455;
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_leo_stealth_party_lp");
      utility::flag_wait("button_puzzle_complete");
      wait 1.04348;
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
    case #"hash_e5bfefc620da38f4":
      utility::flag_wait("facility_macguffin_core_interacted_with");
      wait 4;
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_leo_take_quantum_drive");
      utility::flag_wait("facility_macguffin_core_item_acquired");
      wait 2;
    case #"hash_4cf5504eabd79645":
    case #"hash_f9795bae90c39839":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_leo_scrap_em_lp", 4, 120, 2, 8, 24);
      utility::flag_wait("flag_leo_cradle_cinematic_start");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      namespace_6d6019dc2e6fcbab::function_d1c831ff3a27c407(squad, -3, 120, 8, 0, 4);
      utility::flag_wait("flag_leo_cradle_cinematic_done");
      utility::flag_wait("facility_cradle_complete");
    case #"hash_4cf54d4eabd7918c":
    case #"hash_ce11eeaafec14929":
      wait 2;
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_leo_escape_lp", 5, 130, 4, 32, 40);
      utility::flag_wait("flag_leo_transition_igc_start");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      utility::flag_wait("flag_leo_transition_igc_done");
      utility::flag_wait("facility_to_jungle_complete");
    case #"hash_4b5db5e5db98495a":
    case #"hash_dc0662e0d214f970":
      utility::flag_wait("flag_jungle_hill_enemies_spawned");
      wait 1.03448;
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_leo_raining_machetes_lp", 6, 116, 4, 8, 24);
      utility::flag_wait("jungle_village_combat_done");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      utility::flag_wait("flag_jungle_center_approach_enemies_spawned");
    case #"hash_76ac1ef9e822114f":
      function_dee2acc8b25628c8("jungle_village_obj_marker_end");
      namespace_6d6019dc2e6fcbab::function_933c60716cce0c4e(squad, "mx_leo_ghost");
      utility::flag_wait("jungle_mansion_complete");
    case #"hash_5c82e121ec679214":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_leo_nino_diablo_lp", 4, 113, 8, 8, 24);
      utility::flag_wait("flag_jungle_mansion_defend_complete");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      utility::flag_wait("flag_menendez_boss_outro_play");
      namespace_6d6019dc2e6fcbab::function_933c60716cce0c4e(squad, "mx_leo_menendez_boss_outro");
    case #"hash_6d961012822f635":
    case #"hash_3dd1b0578ff495b1":
    case #"hash_c2c6bde4feae3fa9":
      break;
  }
}

function function_a005f32d57da9939(ai_array, area, alias, delay_min, delay_max, var_a0c6c922d00f038d, stop_notify, var_a2d104d8f5909ab1) {
  self endon(#"shutdown");
  assert(isDefined(ai_array), "<dev string:xad>");
  assert(isDefined(alias), "<dev string:xcf>");

  if(!isDefined(delay_min)) {
    delay_min = 4;
  }

  if(!isDefined(delay_max)) {
    delay_max = 12;
  }

  if(!isDefined(var_a0c6c922d00f038d)) {
    var_a0c6c922d00f038d = 3;
  }

  if(!isDefined(stop_notify)) {
    stop_notify = "kill_walla";
  }

  if(!isDefined(var_a2d104d8f5909ab1)) {
    var_a2d104d8f5909ab1 = 600;
  }

  self.var_5b002fe606a501de = [];
  var_7b7ba6fb6492d9f0 = 0;

  while(true) {
    var_3461520060ecfb78 = 0;

    if(isarray(ai_array)) {
      foreach(enemy in ai_array) {
        if(isalive(enemy)) {
          var_3461520060ecfb78++;
        }
      }
    }

    if(var_3461520060ecfb78 >= var_a0c6c922d00f038d && !var_7b7ba6fb6492d9f0) {
      var_7b7ba6fb6492d9f0 = 1;
      thread function_5cd8a51ddf1846fe(ai_array, alias, delay_min, delay_max, var_a0c6c922d00f038d, var_a2d104d8f5909ab1);
      thread function_b4849f7d17ba4282(stop_notify, area);

      if(snd::function_5584988e43b61242() && snd::function_542b9fda0c23d8f4() > 1) {
        thread function_7791e4eb60691fd4(ai_array, area, alias, delay_min, delay_max, var_a0c6c922d00f038d, var_a2d104d8f5909ab1);
      }
    } else if(var_3461520060ecfb78 < var_a0c6c922d00f038d) {
      if(isDefined(self.var_5b002fe606a501de)) {
        foreach(var_9b967df2cd92fd7d in self.var_5b002fe606a501de) {
          if(isDefined(var_9b967df2cd92fd7d)) {
            snd::stop(var_9b967df2cd92fd7d);
          }
        }

        self.var_5b002fe606a501de = [];
      }

      self notify(#"shutdown");
    }

    wait 2;
  }
}

function function_5cd8a51ddf1846fe(ai_array, alias, delay_min, delay_max, var_a0c6c922d00f038d, var_a2d104d8f5909ab1) {
  self endon(#"shutdown");

  while(true) {
    var_4181133b64550dd7 = [];

    foreach(enemy in ai_array) {
      if(isalive(enemy)) {
        var_4181133b64550dd7[var_4181133b64550dd7.size] = enemy;
      }
    }

    if(var_4181133b64550dd7.size > 0) {
      var_de4982670a15467b = function_31f6bde986d776dc(var_4181133b64550dd7, var_a2d104d8f5909ab1, var_a0c6c922d00f038d);

      if(isDefined(self.var_5b002fe606a501de)) {
        foreach(var_9b967df2cd92fd7d in self.var_5b002fe606a501de) {
          if(isDefined(var_9b967df2cd92fd7d)) {
            snd::stop(var_9b967df2cd92fd7d);
          }
        }
      }

      self.var_5b002fe606a501de = [];

      foreach(group in var_de4982670a15467b) {
        if(group.size >= var_a0c6c922d00f038d) {
          function_398bc9ee922d91fd("aliveEnemies", group.size);
          origin = function_e15c92c26e1b5407(group);
          var_9b967df2cd92fd7d = snd::play(alias, origin + (0, 0, 40));

          if(isDefined(var_9b967df2cd92fd7d)) {
            var_9b967df2cd92fd7d function_70576dbab4f88e19("minAliveEnemies", var_a0c6c922d00f038d);
            var_8af87b52323155c7 = var_a0c6c922d00f038d + 5;
            var_9b967df2cd92fd7d function_70576dbab4f88e19("maxAliveEnemies", var_8af87b52323155c7);
            self.var_5b002fe606a501de[self.var_5b002fe606a501de.size] = var_9b967df2cd92fd7d;
          }
        }
      }
    }

    wait randomfloatrange(delay_min, delay_max);
  }
}

function function_31f6bde986d776dc(enemies, var_a2d104d8f5909ab1, var_39d3c2a0f8b9fbfe) {
  if(!isarray(enemies) || enemies.size == 0) {
    return [];
  }

  groups = [];
  var_3ab3583d42a66dcc = [];

  foreach(enemy in enemies) {
    if(!isalive(enemy)) {
      continue;
    }

    var_6e26ded212c15ad2 = 0;

    foreach(var_cad8c7ddbbe92698 in var_3ab3583d42a66dcc) {
      if(enemy == var_cad8c7ddbbe92698) {
        var_6e26ded212c15ad2 = 1;
        break;
      }
    }

    if(var_6e26ded212c15ad2) {
      continue;
    }

    var_e1d261ae901c8dab = [];
    var_e1d261ae901c8dab[var_e1d261ae901c8dab.size] = enemy;
    var_3ab3583d42a66dcc[var_3ab3583d42a66dcc.size] = enemy;
    var_40eebdc3c6173ebf = 1;

    while(var_40eebdc3c6173ebf) {
      var_40eebdc3c6173ebf = 0;

      foreach(var_fb5278f23bb634c7 in enemies) {
        if(!isalive(var_fb5278f23bb634c7)) {
          continue;
        }

        var_6e26ded212c15ad2 = 0;

        foreach(var_cad8c7ddbbe92698 in var_3ab3583d42a66dcc) {
          if(var_fb5278f23bb634c7 == var_cad8c7ddbbe92698) {
            var_6e26ded212c15ad2 = 1;
            break;
          }
        }

        if(var_6e26ded212c15ad2) {
          continue;
        }

        foreach(var_86e606242c029736 in var_e1d261ae901c8dab) {
          distance = distance(var_fb5278f23bb634c7.origin, var_86e606242c029736.origin);

          if(distance <= var_a2d104d8f5909ab1) {
            var_e1d261ae901c8dab[var_e1d261ae901c8dab.size] = var_fb5278f23bb634c7;
            var_3ab3583d42a66dcc[var_3ab3583d42a66dcc.size] = var_fb5278f23bb634c7;
            var_40eebdc3c6173ebf = 1;
            break;
          }
        }
      }
    }

    if(var_e1d261ae901c8dab.size >= var_39d3c2a0f8b9fbfe) {
      groups[groups.size] = var_e1d261ae901c8dab;
    }
  }

  return groups;
}

function function_e15c92c26e1b5407(enemies) {
  var_8b9e8ec00f7e6374 = (0, 0, 0);

  if(isarray(enemies) && enemies.size > 0) {
    var_eb4cba6b9f3563aa = [];

    foreach(enemy in enemies) {
      if(isalive(enemy)) {
        var_eb4cba6b9f3563aa[var_eb4cba6b9f3563aa.size] = enemy.origin;
      }
    }

    var_8b9e8ec00f7e6374 = snd::vectoraverage(var_eb4cba6b9f3563aa);
  }

  return var_8b9e8ec00f7e6374;
}

function function_7791e4eb60691fd4(ai_array, area, alias, delay_min, delay_max, var_a0c6c922d00f038d, var_a2d104d8f5909ab1) {
  self notify(#"hash_8c654ec31c8e4f7d");
  self endon(#"hash_8c654ec31c8e4f7d");
  self endon(#"hash_3dfbc488af8d3635");

  while(true) {
    var_3461520060ecfb78 = 0;

    if(isarray(ai_array)) {
      foreach(enemy in ai_array) {
        if(isalive(enemy)) {
          var_3461520060ecfb78++;
        }
      }
    }

    var_4181133b64550dd7 = [];

    foreach(enemy in ai_array) {
      if(isalive(enemy)) {
        var_4181133b64550dd7[var_4181133b64550dd7.size] = enemy;
      }
    }

    var_de4982670a15467b = function_31f6bde986d776dc(var_4181133b64550dd7, var_a2d104d8f5909ab1, var_a0c6c922d00f038d);
    var_28550e9b34272241 = var_de4982670a15467b.size;
    snd::function_2e8132539dbcad93("<dev string:xee>", 0, 900, 1.5, "<dev string:x104>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x106>", 0, 924, 1.5, "<dev string:x104>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x11c>", 0, 948, 1.5, "<dev string:x104>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x132>", 0, 972, 1.5, "<dev string:x104>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x148>", 0, 996, 1.5, "<dev string:x104>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x15e>", 0, 1020, 1.5, "<dev string:x104>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x174>", 0, 1044, 1.5, "<dev string:x104>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x18a>", 0, 1068, 1.5, "<dev string:x104>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x1a0>" + area, 0, 900, 1.5, "<dev string:x104>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x1a0>" + alias, 0, 924, 1.5, "<dev string:x104>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x1a0>" + delay_min, 0, 948, 1.5, "<dev string:x104>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x1a0>" + delay_max, 0, 972, 1.5, "<dev string:x104>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x1a0>" + var_3461520060ecfb78, 0, 996, 1.5, "<dev string:x104>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x1a0>" + var_a0c6c922d00f038d, 0, 1020, 1.5, "<dev string:x104>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x1a0>" + var_a2d104d8f5909ab1, 0, 1044, 1.5, "<dev string:x104>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x1a0>" + var_28550e9b34272241, 0, 1068, 1.5, "<dev string:x104>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    waitframe();
  }
}

function function_b4849f7d17ba4282(stop_notify, area) {
  self endon(#"hash_3dfbc488af8d3635");
  utility::waittill_any(stop_notify, "kill_walla", "shutdown");

  if(isDefined(area) && isstruct(level.audio.var_25e584ceb1945db6[area])) {
    level.audio.var_25e584ceb1945db6[area] = undefined;
  }

  self notify(#"hash_3dfbc488af8d3635");
}

function private function_820d11ac924d40b6(var_dafe4dc0a58bbd2c) {}

function function_93b7d86c76423752() {
  level utility::flag_wait("flag_intro_encounter_start");
  snd::play("dxx_leo_labs_intro_aftermath_walla", (14118, 3122, -4854));
}

function function_fb5bae64d4ed5f91(ai_array) {
  var_f173eef3b2ddd27d = snd::emitter("dxx_leo_idle_oneshot_int", (12997, 2185, -4805), [3, 9], [10, 50]);
  level waittill(#"flag_atrium1_stealth_broke");
  snd::stop(var_f173eef3b2ddd27d);
  level.audio.var_25e584ceb1945db6["facility_office_combat"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["facility_office_combat"] thread function_a005f32d57da9939(ai_array, "facility_office", "dxx_leo_coordinated_int", 3, 8, 3);
}

function private function_216fbe2cd9cf634(var_dafe4dc0a58bbd2c) {}

function function_32e70b0c8b7ad710() {}

function function_78bb15b768618217() {
  sound_org = function_5f3d6d464ae58ac3(self.origin, self.angles, 10, "right");
  var_1c55cfd53a83ae7 = snd::play("evt_leo_security_nodes_node_lp", sound_org);
  utility::waittill_any_ents_return(self, "damage", self, "turned_off", level, "countdown_end");
  snd::stop(var_1c55cfd53a83ae7, 0.25);
}

function function_bb9eac8dbe531558() {
  level endon(#"flag_central_nodes_destroyed");
  level endon(#"countdown_end");
  var_eb8025e11f3ad133 = [(15039, -61, -4647), (14183, 930, -4624), (15878, 831, -4622)];
  var_8d6f93dd3170341c = "evt_leo_security_nodes_timer";
  thread function_5734d400ede2a54a(var_eb8025e11f3ad133);

  while(true) {
    snd::play(var_8d6f93dd3170341c, var_eb8025e11f3ad133);
    wait 1;
  }
}

function function_5734d400ede2a54a(var_eb8025e11f3ad133) {
  level endon(#"flag_central_nodes_destroyed");
  level waittill(#"countdown_end");
  snd::play("evt_leo_security_nodes_timer_end", var_eb8025e11f3ad133);
}

function function_cb1bfffef55c52be() {
  function_8298dcb33227b392("evt_leo_presentation_stage_rise", (15226, 567, -4969));
  wait 9;
  function_8298dcb33227b392("evt_leo_presentation_bot_bootup", (15189, 606, -4962));
  function_8298dcb33227b392("evt_leo_presentation_bot_bootup", (15272, 510, -4955));
}

function function_17dd2a88a8a7c3d2() {
  wait 5;
  function_8298dcb33227b392("evt_leo_presentation_biome_lights_on", (14252, 420, -4845));
  wait 0.375;
  function_8298dcb33227b392("evt_leo_presentation_biome_lights_on", (14556, -106, -4845));
  wait 0.375;
  function_8298dcb33227b392("evt_leo_presentation_biome_lights_on", (15119, -363, -4850));
  wait 4.2;
  function_8298dcb33227b392("evt_leo_presentation_lights_on_01", (14615, 934, -4787));
  function_8298dcb33227b392("evt_leo_presentation_lights_on_02", (15367, 161, -4762));
}

function function_f098c4894a2adcfa() {
  function_8298dcb33227b392("evt_leo_presentation_guild_jingle", (15198, 528, -4703));
}

function function_8bba7d7d4edfd9f1() {
  function_8298dcb33227b392("fly_guildbot_alert_standing", (15189, 606, -4962));
  function_8298dcb33227b392("fly_guildbot_alert_standing", (15272, 510, -4955));
}

function private function_4343dcb8d8bfc2a0(var_dafe4dc0a58bbd2c) {}

function function_787a0eb47c915ecc() {
  utility::flag_wait("flag_labs_start_vignettes");
  wait 1;
  function_8298dcb33227b392("dxx_leo_labs_soldiers_catwalk_charge", (15088, -1483, -4570));
  function_8298dcb33227b392("fly_leo_labs_soldiers_charge_catwalk_running", (14928, -1624, -4558));
}

function function_18c871203a0fa700(labs1_wave1) {
  level.audio.var_25e584ceb1945db6["labs1"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["labs1"] thread function_a005f32d57da9939(labs1_wave1, "labs1", "dxx_leo_coordinated_int", 2, 7, 3, "labs_wave_2_started", 300);
  utility::flag_wait("flag_labs1_wave2");
  wait 3;
  var_4ec0c1ddf3f8f3a5 = getaiarray();

  if(isstruct(level.audio.var_25e584ceb1945db6["labs1"])) {
    level.audio.var_25e584ceb1945db6["labs1"] notify(#"labs_wave_2_started");
  }

  level.audio.var_25e584ceb1945db6["labs1_wave2"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["labs1_wave2"] thread function_a005f32d57da9939(var_4ec0c1ddf3f8f3a5, "labs1_wave2", "dxx_leo_coordinated_int", 2, 7, 3, undefined, 300);
}

function private function_161c165f6fbfc944(var_dafe4dc0a58bbd2c) {}

function function_5b0f3e7a35efafe0() {}

function private function_7b84d47cf5cbf0ca(var_dafe4dc0a58bbd2c) {}

function function_5b79f3c0eb54f836() {}

function function_200b39fe20626e5b() {
  function_8298dcb33227b392("evt_leo_quantum_button_press_deny", (14831, -4334, -4669));
}

function function_bc40e6924ff15f17() {
  if(snd::did_once("leo_audio::snd_leo_quantum_computer_loop")) {
    return;
  }

  level waittill(#"quantum_computer_lp_start");
  var_ec334fb161ec9bf8 = snd::play("amb_emt_leo_quantum_main_computer_lp", (14832, -4313, -4610));
  var_466fb4035c6a43ca = snd::play("emt_leo_quantum_computer_mech_lp", (14831, -4332, -4660));
  level waittill(#"hash_89e4bddcaa814cd8");
  wait 1.5;

  if(isDefined(var_ec334fb161ec9bf8)) {
    snd::stop(var_ec334fb161ec9bf8, 2);
    snd::stop(var_466fb4035c6a43ca, 2);
    var_ec334fb161ec9bf8 = undefined;
    var_466fb4035c6a43ca = undefined;
  }
}

function function_e0e6a157fbbbfcea() {
  level waittill(#"quantum_intro_mix_start");
  audio_utility::function_f8fa1bfbdb18edb5(level.players, "mp_sat_ob_leo_quantum_intro", 0.2);
  wait 1.7;
  audio_utility::function_5b885ff87a1180d4(level.players, "mp_sat_ob_leo_quantum_intro", 0.2);
  wait 3.1;
  audio_utility::function_f8fa1bfbdb18edb5(level.players, "mp_sat_ob_leo_quantum_intro", 0.2);
  wait 1.3;
  audio_utility::function_5b885ff87a1180d4(level.players, "mp_sat_ob_leo_quantum_intro", 0.2);
}

function function_52eae48a78348120() {
  level notify(#"hash_89e4bddcaa814cd8");
  snd::play("evt_quantum_chamber_shutdown", (14834, -4327, -4517));
}

function function_9f2ae7bd84918dfd(var_a7deccc0298edfaf, var_a7dec2c0298ec9b1) {
  snd::play("evt_leo_quantum_robot_bay_door_main", (14832, -4798, -4657));
  snd::play("evt_leo_quantum_robot_bay_door_left", var_a7deccc0298edfaf);
  snd::play("evt_leo_quantum_robot_bay_door_right", var_a7dec2c0298ec9b1);
}

function function_24c0f8ec1f7e2162() {
  function_8298dcb33227b392("fly_guildbot_alert_compact", (14990, -4881, -4707));
  wait randomfloatrange(0.2, 0.3);
  function_8298dcb33227b392("fly_guildbot_alert_compact", (14676, -4882, -4707));
}

function function_24c0f7ec1f7e1f2f() {
  function_8298dcb33227b392("fly_guildbot_alert_compact", (14925, -4888, -4707));
  wait randomfloatrange(0.2, 0.3);
  function_8298dcb33227b392("fly_guildbot_alert_compact", (14737, -4883, -4707));
}

function function_24c0f6ec1f7e1cfc() {
  function_8298dcb33227b392("fly_guildbot_alert_compact", (14799, -4890, -4707));
  wait randomfloatrange(0.2, 0.3);
  function_8298dcb33227b392("fly_guildbot_alert_compact", (14863, -4887, -4707));
}

function function_5e92f369f16985e0() {
  var_b06ae7d3ec200fee = [(15422, -4690, -4430), (14279, -4685, -4545)];
  snd::play("dxx_leo_quantum_spawn_closet_int", var_b06ae7d3ec200fee);
  snd::play("evt_leo_quantum_spawn_closet_alarm", var_b06ae7d3ec200fee);
}

function private function_4940f79028b4bff3(var_dafe4dc0a58bbd2c) {}

function function_b743d141ec468f0f() {}

function private function_3a2426b6f9f7e463(var_dafe4dc0a58bbd2c) {}

function function_decd80d24e2d627f() {}

function private function_1400c439735ba016(var_dafe4dc0a58bbd2c) {}

function function_b743d241ec469142() {}

function function_b278cdf47d285895() {
  wait 1;
  utility::exploder("snd_escape_alarms");
  utility::exploder("snd_escape_vent_walla");
  utility::exploder("snd_escape_tree_fire");
  utility::flag_wait("flag_leo_transition_igc_start");
  utility::stop_exploder("snd_escape_alarms");
  utility::stop_exploder("snd_escape_vent_walla");
  utility::stop_exploder("snd_escape_tree_fire");
}

function function_3f45abf1c1a57a72() {
  var_27b786c6e71bc318 = snd::play("amb_emt_leo_escape_tree_fire_lp", (12985, 3130, -4826));
  utility::flag_wait("flag_leo_transition_igc_start");
  snd::stop(var_27b786c6e71bc318);
}

function function_a39a0388f4ec2164() {
  snd::play("dxx_leo_guild_scientist_cradle_start", (12985, 3130, -4800));
  thread function_ea9da185141ff52();
  wait 2;
  level.audio.var_dd2e6fba24ac4e51 = snd::play("dxx_leo_guild_scientist_room_lp", (12985, 3130, -4800));
  level.audio.var_a4a96c67e0ed2ec4 = snd::play("evt_leo_escape_walla_lp_lr", (12985, 3130, -4800));
  level waittill(#"hash_d954a06bbae194");
  snd::stop(level.audio.var_dd2e6fba24ac4e51);
  snd::stop(level.audio.var_a4a96c67e0ed2ec4);
  var_97ca4e4973439167 = snd::play("evt_leo_escape_hallucination_chant_lp", (12985, 3130, -4800));
  level utility::flag_wait("flag_leo_transition_igc_start");
  snd::stop(var_97ca4e4973439167);
}

function function_ea9da185141ff52() {
  level utility::flag_wait("flag_atrium_escape_encounter_start");
  level.audio.var_754799d8085721f1 = snd::play("evt_leo_escape_hallucination_whisper_lp_lr", (12985, 3130, -4800));
  level utility::flag_wait("flag_leo_transition_igc_start");
  snd::stop(level.audio.var_754799d8085721f1);
}

function function_c3d7419126fe7ed2(var_af522e94e37bb3cb) {
  switch (var_af522e94e37bb3cb) {
    case #"hash_d582c3286e5c390f":
      return (isstring(level.audio.var_afd89f2efad592c0) ? level.audio.var_afd89f2efad592c0 : "amb_cradled_start_light");
    case #"hash_c71b112fe04823d6":
      return (isstring(level.audio.var_b54ae4dd0190953) ? level.audio.var_b54ae4dd0190953 : "amb_cradled_start_medium");
    case #"hash_2453c9ffec9f5c20":
      return (isstring(level.audio.var_54f6e9544c22dc3) ? level.audio.var_54f6e9544c22dc3 : "amb_cradled_start_heavy");
    default:
      return (isstring(level.audio.var_4083c1bf8eff0e8b) ? level.audio.var_4083c1bf8eff0e8b : "amb_cradled_start_medium");
  }
}

function function_2d9c65b845cabe3f() {
  self endon(#"disconnect");
  level endon(#"hash_e9f85cf1a2dc8e0d");
  function_48e242a6a8722ac6();

  while(true) {
    thread function_a04c89da588b727a(20);
    utility::waittill_any("cradle_dosed", "cradle_timeout");
    self notify(#"hash_2588c2a8c8acded9");

    if(isDefined(self.audio) && self.audio.var_84f0b79924837ecb == "dosed") {
      function_48e242a6a8722ac6();
      continue;
    }

    if(isDefined(self.audio) && self.audio.var_84f0b79924837ecb == "timeout") {
      if(!isDefined(level.audio)) {
        level.audio = spawnStruct();
      }

      if(!isDefined(level.audio.var_32d44f1835b6a82a)) {
        level.audio.var_32d44f1835b6a82a = 0;
      }

      level.audio.var_32d44f1835b6a82a++;
      function_48e242a6a8722ac6();
    }
  }
}

function function_a04c89da588b727a(var_8be444144e4c068e) {
  self endon(#"hash_2588c2a8c8acded9");
  self endon(#"disconnect");
  wait var_8be444144e4c068e;

  if(!isDefined(self.audio)) {
    self.audio = spawnStruct();
  }

  self.audio.var_84f0b79924837ecb = "timeout";
  self notify(#"cradle_timeout");
}

function function_48e242a6a8722ac6() {
  if(!isDefined(level.audio)) {
    return;
  }

  var_bd5cbe723d06cbce = level.audio.var_32d44f1835b6a82a;
  var_7b05250c8aea16c4 = 2;
  var_c84a596295540268 = 5;
  var_c05505f64062536c = 10;
  var_a9f4152166eafa70 = "";

  if(var_bd5cbe723d06cbce >= var_c05505f64062536c) {
    var_a9f4152166eafa70 = "evt_leo_escape_heartbeat_lp_veryfast";
  } else if(var_bd5cbe723d06cbce >= var_c84a596295540268) {
    var_a9f4152166eafa70 = "evt_leo_escape_heartbeat_lp_fast";
  } else if(var_bd5cbe723d06cbce >= var_7b05250c8aea16c4) {
    var_a9f4152166eafa70 = "evt_leo_escape_heartbeat_lp_med";
  } else {
    var_a9f4152166eafa70 = "evt_leo_escape_heartbeat_lp_slow";
  }

  if(level.audio.var_49508e60e7233898 != var_a9f4152166eafa70) {
    if(isDefined(level.audio.var_49508e60e7233898)) {
      snd::stop(level.audio.var_52ae209102bdfa42);
    }

    level.audio.var_49508e60e7233898 = var_a9f4152166eafa70;
    level.audio.var_52ae209102bdfa42 = snd::play(var_a9f4152166eafa70, (12985, 3130, -4800));
    level notify(#"hash_a457298f6de08c4a", var_a9f4152166eafa70, var_bd5cbe723d06cbce);
  }
}

function function_92b919d7fcfede0f() {
  level notify(#"hash_4b4046d6cc03862");

  if(isDefined(level.audio.var_49508e60e7233898)) {
    snd::stop(level.audio.var_52ae209102bdfa42);
    level.audio.var_49508e60e7233898 = undefined;
  }
}

function private function_e386791cf5a4fb9b(var_dafe4dc0a58bbd2c) {}

function function_42607662885b67a7() {}

function private function_d40b6693382ff22e(var_dafe4dc0a58bbd2c) {}

function function_ccb85fd92c765c52() {}

function private function_a796160cc6ae6bc(var_dafe4dc0a58bbd2c) {}

function function_72f73e969dd6980() {
  utility::flag_wait("flag_jungle_hill_enemies_spawned");
  snd::play("evt_leo_jungle_hilltop_cradle_spawn", (-2149, 3697, -64));
  snd::play("dxx_leo_jungle_hilltop_enemy_spawn_walla", (-2149, 3697, -64));
}

function function_e710af4789205a58(var_43535a0cd101c76b) {
  self endon(#"hash_9be0e4b7e2883c0e");

  if(isDefined(var_43535a0cd101c76b)) {
    while(true) {
      var_8a9d308345320821 = var_43535a0cd101c76b getscriptablepartstate("impact", 1);

      if(var_8a9d308345320821 == "show") {
        break;
      }

      wait 0.1;
    }

    function_8298dcb33227b392("dxx_leo_jungle_intro_machete_death", (-2190, 3688, -88));
    self notify(#"hash_9be0e4b7e2883c0e");
    return;
  }

  return;
}

function function_6a9b8b35cfb04c6e(vehicle) {
  snd::play("evt_leo_jungle_vehicle_entry", vehicle);
}

function function_c85a82d80eef7351() {
  if(snd::did_once("leo_audio::menendez_gate_attract_lp")) {
    return;
  }

  var_ba0df940a433086c = snd::play("evt_leo_menendez_gate_attract_lp", (-1331, -1562, 219));
  var_a65c1c3e989b405f = snd::emitter("evt_leo_menendez_gate_attract", (-1450, -1665, 240), [6, 12]);
  function_dee2acc8b25628c8("jungle_village_obj_marker_end");
  snd::stop(var_ba0df940a433086c);
  snd::stop(var_a65c1c3e989b405f);
}

function private function_97f9b7a1f9332eb9(var_dafe4dc0a58bbd2c) {}

function function_cdd8a1cab597832d() {}

function private function_73914e43e099ee9e(var_dafe4dc0a58bbd2c) {}

function function_120cd8aa9ae21c42() {}

function private function_308d5d7719d6a875(var_dafe4dc0a58bbd2c) {}

function function_e540677a0d88de9() {}