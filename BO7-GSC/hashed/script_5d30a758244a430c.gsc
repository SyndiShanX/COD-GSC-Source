/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5d30a758244a430c.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using script_1b56c93663a131b8;
#using script_2ac9beb1e2a3768f;
#using script_40e20f7a89e97828;
#using script_66878054d141dbc0;
#using script_7e49e414c2648d6f;
#using script_df8c162c8d4de02;
#using scripts\common\utility;

#namespace namespace_275c1ca75ab16d5;

function private function_b840cf6bb7f160dc(var_dafe4dc0a58bbd2c) {}

function main() {
  level thread function_e1b608a9f3b728d2();
}

function function_e1b608a9f3b728d2() {
  snd::start_init(&_start);
  snd::wait_init();
}

function _start(start_point) {
  assert(start_point == level.current_activity.dataobjects["<dev string:x24>"].value, "<dev string:x35>");
  level thread music(start_point);

  switch (start_point) {
    case #"hash_dbd99654e329169e":
      break;
    case #"hash_7555eda58d5fc60":
    case #"hash_266a2dcc18346e30":
    case #"hash_4d25cac9c61bed6b":
    case #"hash_e3d7df7ed03c196e":
      level thread infil();
      break;
    case #"hash_fd0edf528cdd02a3":
      level thread function_1984aacc484c6967();
      break;
    case #"hash_422290f8014d24ef":
    case #"hash_9b293513631236aa":
      level thread ambush();
      break;
    case #"hash_215d7983f6759f9c":
    case #"hash_5014ed4caeb735db":
    case #"hash_705f5535126edd40":
    case #"hash_830bc48b60b596db":
    case #"hash_942aa66648343ad8":
    case #"hash_c9df48e12b379797":
    case #"hash_d2f2c5a0e42efe1c":
      break;
    case #"hash_dda44f983ac1237b":
      level thread OB_LIBRA_BOSS_1();
      break;
    case #"hash_dda450983ac1250e":
      level thread OB_LIBRA_BOSS_2();
      break;
    case #"hash_dda451983ac126a1":
      level thread OB_LIBRA_BOSS_3();
      break;
    case #"hash_b6c30c76d3ea549":
      break;
    case #"hash_b574885db2acbf49":
      level thread function_8ae4489dbc824d9c();
      break;
    case #"hash_3dd1b0578ff495b1":
      break;
    case #"hash_6684272dc57f0457":
    case #"hash_e345c3f4ca13f5e3":
    case #"hash_e345c4f4ca13f776":
    case #"hash_e345c5f4ca13f909":
      level thread OB_LIBRA_BOSS_1();
      break;
    case #"hash_6d961012822f635":
    default:

      snd::function_7a77574e2157fbce("<dev string:x67>" + start_point + "<dev string:x86>");

      break;
  }
}

function private function_2f8bab071e3e576a(var_dafe4dc0a58bbd2c) {}

function private function_269826bfc5146f8f(state, squad) {
  switch (state) {
    case #"hash_1c39674e5b0de0f3":
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_libra_targets_idle_lp");
      break;
    case #"hash_9e02cd4a0f3ca981":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_libra_targets_ahead_lp", 4, 120, 2, 16, 16);
      thread function_79fa01f8afcd6d65();
      break;
    case #"hash_3015d6b4c9f55525":
    case #"hash_7b6614415d1b2e48":
    default:
      break;
  }
}

function music(start) {
  level endon(#"game_ended");

  if(snd::did_once("libra_audio::music")) {
    return;
  }

  current_activity = namespace_6d6019dc2e6fcbab::function_887b5f3679586641();
  var_75d307dc39c381ca = snd::function_7a86238ee2359651(current_activity);
  squad = teams::function_72b89edf6b47c40a(var_75d307dc39c381ca[0]);
  start = current_activity.type;
  assert(isPlayer(var_75d307dc39c381ca[0]));
  assert(snd::issquad(squad));

  switch (start) {
    default:

      snd::function_7a77574e2157fbce("<dev string:x88>" + start + "<dev string:x86>");

    case #"hash_dbd99654e329169e":
      utility::flag_wait("flat_sat_libra_offshore_approach_done");
    case #"hash_7555eda58d5fc60":
    case #"hash_266a2dcc18346e30":
    case #"hash_4d25cac9c61bed6b":
    case #"hash_e3d7df7ed03c196e":
      wait 1;
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_libra_targets_idle_lp", 6, 120, 0, 16, 16);
      wait 1;
      namespace_6d6019dc2e6fcbab::function_54ea0af205a8525f(squad, &function_269826bfc5146f8f);
      utility::flag_wait("flag_infil_packing_done");
      namespace_6d6019dc2e6fcbab::function_9decba9f8c0cb18(squad);
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
    case #"hash_fd0edf528cdd02a3":
      namespace_6d6019dc2e6fcbab::function_933c60716cce0c4e(squad, "mx_libra_answers", 3, 125, 4, 16, 16);
      utility::flag_wait("flag_igc_answers_done");
    case #"hash_9b293513631236aa":
      utility::flag_wait("flag_activate_ambush_gas");
      wait 1;
    case #"hash_422290f8014d24ef":
    case #"hash_705f5535126edd40":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_libra_need_an_exit_lp", 6, 125, 0, 32, 32);
      utility::flag_wait("flag_pre_processing_dead");
    case #"hash_830bc48b60b596db":
      utility::flag_wait("start_processing");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      utility::flag_wait("flag_igc_processing_start");
      namespace_6d6019dc2e6fcbab::function_933c60716cce0c4e(squad, "mx_libra_bioreactor", 1, 120, 0, 4, 4);
      utility::flag_wait("flag_igc_processing_done");
    case #"hash_5014ed4caeb735db":
    case #"hash_942aa66648343ad8":
    case #"hash_c9df48e12b379797":
      wait 1.17647;
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_libra_bioreactor_combat_lp", 4, 146, 4, 16, 32);
      utility::flag_wait_all("pump_a_done", "pump_b_done");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      wait 0.410959;
    case #"hash_d2f2c5a0e42efe1c":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_libra_pressure_maxed_out_lp", 4, 146, 4, 16, 16);
      utility::flag_wait("flag_backtrack_done");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
    case #"hash_215d7983f6759f9c":
      utility::flag_wait("flag_igc_boss_intro_start");
      utility::flag_wait("flag_igc_boss_intro_done");
    case #"hash_dda44f983ac1237b":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_libra_boss_fight_lp", 4, 176, 0, 32, 32);
      level waittill(#"hash_ad45311b34cc0f29");
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_libra_finishing_blow_1", 1, 176, 0, 8, 8);
      utility::flag_wait("stage1_done");
    case #"hash_dda450983ac1250e":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_libra_boss_fight_lp", 4, 176, 0, 32, 32);
      level waittill(#"hash_ad45311b34cc0f29");
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_libra_finishing_blow_2", 1, 176, 0, 8, 8);
      utility::flag_wait("stage2_done");
    case #"hash_dda451983ac126a1":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_libra_boss_fight_lp", 4, 176, 0, 32, 32);
      level waittill(#"hash_ad45311b34cc0f29");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      utility::flag_wait("stage3_done");
    case #"hash_b6c30c76d3ea549":
      utility::flag_wait("flag_igc_boss_outro_start");
      utility::flag_wait("flag_igc_boss_outro_end");
    case #"hash_b574885db2acbf49":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_libra_final_flight_lp", 4, 176, 2, 32, 32);
      squad thread function_7346541e446151ab();
      utility::flag_wait("flag_escape_done");
      namespace_6d6019dc2e6fcbab::function_5834d7396ef78548(squad, 8, 176, 4, 24, 8);
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      utility::flag_wait("flag_escape_done_fade_out");
      utility::flag_wait("flag_escape_really_done");
    case #"hash_6684272dc57f0457":
    case #"hash_e345c3f4ca13f5e3":
    case #"hash_e345c4f4ca13f776":
    case #"hash_e345c5f4ca13f909":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_libra_final_flight_lp", 4, 176, 2, 32, 32);
      break;
    case #"hash_6d961012822f635":
    case #"hash_3dd1b0578ff495b1":
      break;
  }
}

function private function_2c5d77dfa4257082(radius, height) {
  self endon(#"death");

  while(true) {
    if(snd::function_542b9fda0c23d8f4() > 1) {
      end = self.origin + (0, 0, height);
      color = (randomfloatrange(0.5, 1), randomfloatrange(0.5, 1), randomfloatrange(0.5, 1));
      cylinder(self.origin, end, radius, color, 0, 1);
    }

    waitframe();
  }
}

function private function_99191b48f1871cd3(db, var_b9def8dccad90b9e, var_b9bb0adccab0b87c) {
  self endon(#"disconnect");
  self endon(#"hash_e4bee99316aa549c");
  scale = 0;

  while(isPlayer(self)) {
    var_8e3640ad33caf24f = self.origin[2];
    var_a6674761febab260 = snd::scalerp(var_8e3640ad33caf24f, 3800, 7600, 0, 0.65);
    var_a6674761febab260 = int((var_a6674761febab260 * 100 + 2.5) * 0.2) * 5 * 0.01;

    if(scale != var_a6674761febab260) {
      scale = var_a6674761febab260;
      self setsoundsubmix("boost_music", 0.1, var_a6674761febab260);

      if(snd::function_542b9fda0c23d8f4() > 0) {
        snd::function_7a77574e2157fbce("<dev string:xa6>" + var_8e3640ad33caf24f + "<dev string:xb1>" + scale * 10 + "<dev string:xb8>" + var_a6674761febab260);
      }
    }

    wait 0.1;
  }
}

function private function_e5e2697143a6746c(trigger) {
  self endon(#"disconnect");
  self endon(#"hash_e4bee99316aa549c");
  assert(isent(trigger));

  while(true) {
    trigger waittill(#"trigger", ent);

    if(isPlayer(ent) && ent == self) {
      thread function_99191b48f1871cd3(8, 3800, 7600);
      break;
    }

    continue;
  }
}

function private function_7346541e446151ab() {
  level endon(#"game_ended");
  trigger = spawn("trigger_radius", (-2000, 7600, 3800), 0, 1500, 3800);

  trigger thread function_2c5d77dfa4257082(1500, 3800);

  foreach(player in self.players) {
    if(isPlayer(player)) {
      player thread function_e5e2697143a6746c(trigger);
    }
  }

  utility::flag_wait("flag_escape_done");

  foreach(player in self.players) {
    self notify(#"hash_e4bee99316aa549c");
  }

  trigger delete();
}

function function_a005f32d57da9939(ai_array, area, alias, delay_min, delay_max, var_a0c6c922d00f038d, stop_notify, var_a2d104d8f5909ab1) {
  self endon(#"shutdown");
  assert(isDefined(ai_array), "<dev string:xc2>");
  assert(isDefined(alias), "<dev string:xe4>");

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
    snd::function_2e8132539dbcad93("<dev string:x103>", 0, 900, 1.5, "<dev string:x119>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x11b>", 0, 924, 1.5, "<dev string:x119>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x131>", 0, 948, 1.5, "<dev string:x119>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x147>", 0, 972, 1.5, "<dev string:x119>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x15d>", 0, 996, 1.5, "<dev string:x119>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x173>", 0, 1020, 1.5, "<dev string:x119>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x189>", 0, 1044, 1.5, "<dev string:x119>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x19f>", 0, 1068, 1.5, "<dev string:x119>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x1b5>" + area, 0, 900, 1.5, "<dev string:x119>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x1b5>" + alias, 0, 924, 1.5, "<dev string:x119>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x1b5>" + delay_min, 0, 948, 1.5, "<dev string:x119>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x1b5>" + delay_max, 0, 972, 1.5, "<dev string:x119>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x1b5>" + var_3461520060ecfb78, 0, 996, 1.5, "<dev string:x119>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x1b5>" + var_a0c6c922d00f038d, 0, 1020, 1.5, "<dev string:x119>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x1b5>" + var_a2d104d8f5909ab1, 0, 1044, 1.5, "<dev string:x119>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x1b5>" + var_28550e9b34272241, 0, 1068, 1.5, "<dev string:x119>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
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

function function_5e72d150e2e9dc1e() {
  start_pos = (5350, -1572, 1440);
  end_pos = (5350, -1100, 1440);
  alias = "tst_coco_1000hz_lp_copy";

  while(true) {
    function_d1161a541268e089(start_pos, end_pos, 5, alias);
    wait 3;
  }
}

function function_d1161a541268e089(start_pos, end_pos, move_time, alias) {
  sound_ent = spawn("script_model", start_pos);
  sound_ent setModel("tag_origin");
  var_ec5e5ae187cc3a63 = undefined;

  if(isDefined(sound_ent)) {
    var_ec5e5ae187cc3a63 = snd::play(alias, sound_ent);
    sound_ent thread function_93fd062dc6811fde(move_time, var_ec5e5ae187cc3a63);
    sound_ent moveTo(end_pos, move_time);
    wait move_time * 0.5;

    if(isDefined(var_ec5e5ae187cc3a63)) {
      sound_ent.var_cac4a93d34346d1b = 1;
      snd::stop(var_ec5e5ae187cc3a63);
    }

    wait move_time * 0.2;

    if(isDefined(sound_ent)) {
      sound_ent delete();
    }
  }
}

function function_93fd062dc6811fde(total_time, var_ec5e5ae187cc3a63) {
  self endon(#"death");
  self.var_cac4a93d34346d1b = 0;

  while(isDefined(self)) {
    text_color = (0, 1, 0);

    if(self.var_cac4a93d34346d1b) {
      text = "STOPPED";
      text_color = (1, 0, 0);
    } else {
      text = "PLAYING";
    }

    print3d(self.origin + (0, 0, 15), text, text_color, 1, 1.5, 1, 1);

    waitframe();
  }
}

function private function_d2b66ccfae167420(var_dafe4dc0a58bbd2c) {}

function infil() {}

function function_79fa01f8afcd6d65() {
  wait 0.75;
  snd::play("dxx_libra_infil_analysis_spotted_l", (3239, -1594, 1502));
  snd::play("dxx_libra_infil_analysis_spotted_r", (4045, -753, 1533));
}

function function_a489203dbfc6a70c() {
  snd::play("dxx_libra_retreat_int", (2653, -1346, 1411));
}

function function_6ca3d41c38c4d604() {
  var_4471c6b619b7950e = snd::play("amb_quad_3d_libra_storage_lr", (852, -1927, 1528));
  utility::flag_wait("robotic_lines_disabled");
  snd::stop(var_4471c6b619b7950e);
  var_4471c6b619b7950e = undefined;
}

function function_63b025f5c9945ee7() {
  level endon(#"flag_igc_answers_start");

  while(true) {
    utility::flag_wait("in_pre_vista_hallway");
    level thread function_a584048f49334b82();
    level thread function_5fce124a297e8aeb();
    utility::flag_waitopen("in_pre_vista_hallway");
    level notify(#"hash_996f91380784f121");
    level notify(#"hash_6f1012bfae7bc085");
  }
}

function function_a584048f49334b82() {
  level endon(#"hash_538823b5e8d69c33");
  level endon(#"hash_996f91380784f121");
  var_69fb913ac44d46e7 = getEnt("vista_tube_entrance_door", #script_noteworthy);

  if(isDefined(var_69fb913ac44d46e7)) {
    var_2ad08719df8b9c50 = snd::play("evt_libra_pre_vista_submix", var_69fb913ac44d46e7.origin);
  }

  level waittill(#"hash_996f91380784f121");

  if(isDefined(var_2ad08719df8b9c50)) {
    snd::stop(var_2ad08719df8b9c50);
    var_2ad08719df8b9c50 = undefined;
  }
}

function function_5fce124a297e8aeb() {
  level endon(#"hash_538823b5e8d69c33");
  level endon(#"hash_6f1012bfae7bc085");
  var_6cabbbcae234a150 = getEnt("vista_chamber", "targetname");

  if(!isDefined(var_6cabbbcae234a150)) {
    return;
  }

  foreach(player in level.players) {
    player.var_2b1a84110760762 = 0;
  }

  while(true) {
    foreach(player in level.players) {
      if(player istouching(var_6cabbbcae234a150) && isalive(player)) {
        if(!player.var_2b1a84110760762) {
          player playsoundtoplayer(#"hash_a37922472830e24d", player);
          player.var_2b1a84110760762 = 1;
        }

        continue;
      }

      player.var_2b1a84110760762 = 0;
    }

    waitframe();
  }
}

function function_e4c47ab5254bf37c() {
  level endon(#"flag_igc_answers_start");

  while(true) {
    utility::flag_wait("vista_chamber");
    level thread function_baf1e6cf72b8bf0d();
    utility::flag_waitopen("vista_chamber");
    level notify(#"hash_538823b5e8d69c33");
  }
}

function function_baf1e6cf72b8bf0d() {
  level endon(#"hash_538823b5e8d69c33");
  var_6cabbbcae234a150 = getEnt("vista_chamber", "targetname");

  if(!isDefined(var_6cabbbcae234a150)) {
    return;
  }

  while(true) {
    var_a4ffd32ecd0df562 = [];

    foreach(player in level.players) {
      if(player istouching(var_6cabbbcae234a150) && isalive(player)) {
        var_a4ffd32ecd0df562[var_a4ffd32ecd0df562.size] = player;
      }
    }

    if(var_a4ffd32ecd0df562.size > 0) {
      wait 5;
      var_dc6520db472b7603 = [(-2899, -2775, 1746), (-2800, -3310, 1814), (-2707, -3835, 1724)];
      snd::play("evt_libra_vista_gong_hit", var_dc6520db472b7603);
    }

    wait 20;
  }
}

function function_ddf1397edd228987() {
  snd::play("dxx_libra_retreat_int", (736, -4453, 1379));
}

function function_c0de1a36e5c5791() {
  snd::play("dxx_libra_retreat_int", (1742, -5031, 1040));
}

function function_65ced7f0b3eaf0d6(var_7182ce63690734f7) {
  switch (var_7182ce63690734f7) {
    case #"hash_84f1d2b9067b5f6c":
      snd::play("evt_cradle_packer_group_destroy", (2078, -5153, 1227));
      break;
    case #"hash_84f1d5b9067b6425":
      snd::play("evt_cradle_packer_group_destroy", (1846, -5012, 996));
      break;
    case #"hash_84f1d4b9067b6292":
      snd::play("evt_cradle_packer_group_destroy", (2413, -5011, 996));
      break;
    default:
      break;
  }
}

function function_1984aacc484c6967() {
  level waittill(#"hash_6bdbefc166df5fc4");
  audio_utility::function_f8fa1bfbdb18edb5(level.players, "mp_sat_ob_libra_igc_reduce_amb");
  wait 6;
  var_decbd0368b866208 = snd::play("sat_ob_libra_igc_answers_amb_monitor", (3096, -5055, 1055));
  utility::flag_wait("flag_igc_answers_done");
  snd::stop(var_decbd0368b866208);
  audio_utility::function_5b885ff87a1180d4(level.players, "mp_sat_ob_libra_igc_reduce_amb");
}

function ambush() {
  audio_utility::function_5b885ff87a1180d4(level.players, "mp_sat_ob_libra_igc_reduce_amb");
}

function function_f0fb8f47b756762f() {
  var_7716ccc8e9d439bc = [(4857, -5189, 1315), (3658, -4501, 1384), (4355, -4686, 1314)];
  thread function_7b7c6f535f20fd81();
  wait 1.5;
  snd::play("dxx_libra_spotted_int", var_7716ccc8e9d439bc);
}

function function_7b7c6f535f20fd81() {
  level utility::flag_wait("flag_ambush_first_ff_disabled");
  wait 2;
  wave1_enemies = getaiarray();
  level.audio.var_25e584ceb1945db6["ambush_wave1"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["ambush_wave1"] thread function_a005f32d57da9939(wave1_enemies, "ambush_wave1", "dxx_libra_mech_bot_combat", 3, 6, 3, undefined, 800);
}

function function_8965bc616d65aa2e(ender) {
  level endon(ender);

  while(true) {
    utility::ent_flag_wait("flag_inside_ambush_exit_hallucination");
    level.snd.var_11f6270d915c2f5b = "mp_sat_ob_ambush_underwater";
    thread function_4a027c1a9d404288();
    utility::function_adae3a467e19ce3("flag_inside_ambush_exit_hallucination");
    self notify(#"hash_a512dc5d9e0a9aaa");
    level.snd.var_11f6270d915c2f5b = undefined;
    self playlocalsound("evt_libra_vista_water_exit");
  }
}

function function_4a027c1a9d404288() {
  self endon(#"hash_a512dc5d9e0a9aaa");

  while(true) {
    self waittill(#"hash_d6c47bd2cde09578");
    self playlocalsound("evt_swim_plunge");
    self setentitysoundcontext("atmosphere", "underwater");
    utility::waittill_any("jup_swim_surface", "jup_swim_none");
    self playlocalsound("evt_swim_surface");
    self setentitysoundcontext("atmosphere", "default");
  }
}

function function_d1e64575a2949ae2() {
  ambush_exit_swim_door = getEnt("ambush_exit_swim_door", #script_noteworthy);
  ambush_exit_swim_door waittill(#"opening");
  utility::function_adae3a467e19ce3("flag_inside_ambush_exit_hallucination");
  snd::play("evt_ambush_exit_lighting_change", self);
}

function function_365b0bd51dacb480() {
  snd::play("uin_armory_mech_console_activate", level.mech_activation_button.origin);
}

function function_b5eea268771eaafd() {
  snd::play("evt_armory_mech_activate_hum_start", self.origin);
}

function function_e9aa80dabef66abd(var_80eb65c29de32dad) {
  if(var_80eb65c29de32dad == 0) {
    snd::play("evt_armory_mech_awake_01", self);
  } else {
    snd::play("evt_armory_mech_awake_02", self);
  }

  var_eb5db6a6f723b0f1 = snd::play("evt_armory_mech_activate_hum_lp", self.origin);
  level waittill(#"hash_f88cba1ff7a2dd9b");
  snd::stop(var_eb5db6a6f723b0f1);
  var_eb5db6a6f723b0f1 = undefined;
}

function function_6ed49f8c46d36378() {
  self endon(#"death");

  while(true) {
    utility::ent_flag_wait("flag_mech_torso_moving");
    var_5939dd7500787cac = snd::play("veh_roomba_move_lp", self);
    utility::function_adae3a467e19ce3("flag_mech_torso_moving");
    snd::stop(var_5939dd7500787cac);
    var_5939dd7500787cac = undefined;
  }
}

function function_b75198a735b395e5() {
  snd::play("wpn_mech_rocket_shot", self.origin);
  var_8dbe144c9846fb7a = snd::play("wpn_mech_rocket_passby", self);
  self waittill(#"death");
  org = self.origin;
  snd::stop(var_8dbe144c9846fb7a);
  snd::play("exp_mech_rocket", org);
  snd::play("exp_mech_rocket_debris", org);
}

function function_48b90f27dbfbf2e4(org) {
  snd::play("evt_metal_door_break", org);
}

function OB_LIBRA_BOSS_1() {
  thread function_90320f1e5f34319();
  level.audio.var_d9593992833a6187 = 0;
  audio_utility::function_f8fa1bfbdb18edb5(level.players, "mp_sat_ob_libra_mechboss_phase_1", 0.1, 1);
  utility::flag_wait("stage1_done");
  audio_utility::function_5b885ff87a1180d4(level.players, "mp_sat_ob_libra_mechboss_phase_1", 0.5);
}

function OB_LIBRA_BOSS_2() {
  thread function_9031df1e5f33c80();
  level.audio.var_d9593992833a6187 = 1;
  audio_utility::function_f8fa1bfbdb18edb5(level.players, "mp_sat_ob_libra_mechboss_phase_2", 0.1, 1);
  utility::flag_wait("stage2_done");
  audio_utility::function_5b885ff87a1180d4(level.players, "mp_sat_ob_libra_mechboss_phase_2", 0.5);
}

function OB_LIBRA_BOSS_3() {
  level.audio.var_d9593992833a6187 = 1;
  audio_utility::function_f8fa1bfbdb18edb5(level.players, "mp_sat_ob_libra_mechboss_phase_3", 0.1, 1);
  utility::flag_wait("stage3_done");
  audio_utility::function_5b885ff87a1180d4(level.players, "mp_sat_ob_libra_mechboss_phase_3", 0.5);
}

function function_90320f1e5f34319() {
  level waittill(#"hash_f29b51f71ea4c03f");
  playsoundatpos((10459, 7094, 846), "sat_ob_libra_igc_bossfight_ph1_missile_exp");
}

function function_9031df1e5f33c80() {
  level waittill(#"hash_f29b52f71ea4c1f2");
  playsoundatpos((10459, 7094, 846), "sat_ob_libra_igc_bossfight_ph2_missile_exp");
}

function function_d47549347432056e() {
  thread function_ed93aa05af7460e3();
  thread function_946cc0027706220b();
  thread function_d8d81fb892a297d1();
}

function function_ed93aa05af7460e3() {
  self notify(#"hash_bcffa5df5b0f9e1f");
  self endon(#"hash_bcffa5df5b0f9e1f");
  var_6624db29781921cb = self;
  var_6624db29781921cb endon(#"death");

  while(true) {
    var_6624db29781921cb waittill(#"hash_1601f7cb97eb9dae");
    snd::play("evt_mech_boss_damaged_trans", var_6624db29781921cb.origin);
    var_6624db29781921cb function_6bfb8a977e41777e("evt_mech_boss_cradled_hurt", 0.8);
  }
}

function function_44f88a399bba3744() {
  var_6624db29781921cb = self;
  snd::play("evt_mech_boss_disable", var_6624db29781921cb.origin);
  var_6624db29781921cb function_6bfb8a977e41777e("evt_mech_boss_cradled_voice_long", 0.8);
}

function function_a6c278e91eb2eac() {
  var_6624db29781921cb = self;
  var_6624db29781921cb waittill(#"hash_495ac743f4a51ccc");
  snd::play("evt_mech_boss_superjump", var_6624db29781921cb);
  var_6624db29781921cb.var_63859b990234d13c = snd::play("evt_mech_boss_flying_trail", var_6624db29781921cb);
  var_6624db29781921cb waittill(#"hash_56a8588b5971215");
  wait 0.6;
  snd::stop(var_6624db29781921cb.var_63859b990234d13c, 0.2);
  var_6624db29781921cb.var_63859b990234d13c = undefined;
  audio_utility::function_f8fa1bfbdb18edb5(level.players, "mp_sat_ob_libra_bossfight_general", 0, 0.5);
  wait 0.08;
  land = snd::play("evt_mech_boss_superland", var_6624db29781921cb);
  var_6624db29781921cb function_6bfb8a977e41777e("evt_mech_boss_cradled_voice_med", 0.8);
  wait 0.5;
  snd::stop(land);
  audio_utility::function_5b885ff87a1180d4(level.players, "mp_sat_ob_libra_bossfight_general");
}

function function_4b819102971da534() {
  var_6624db29781921cb = self;

  if(!isDefined(var_6624db29781921cb.var_b93a3466c2b63148)) {
    var_6624db29781921cb function_6bfb8a977e41777e("evt_mech_boss_cradled_voice_med", 0);
    var_6624db29781921cb.var_63859b990234d13c = snd::play("evt_mech_boss_incoming", var_6624db29781921cb);
    var_6624db29781921cb.var_b93a3466c2b63148 = 1;
  } else {
    var_6624db29781921cb waittill(#"hash_9d050d7a35d26480");
    snd::play("evt_mech_boss_superjump", var_6624db29781921cb);
    var_6624db29781921cb.var_63859b990234d13c = snd::play("evt_mech_boss_flying_trail", var_6624db29781921cb);
  }

  var_6624db29781921cb waittill(#"hash_786e7b81e1a2f4a1");
  wait 0.6;
  snd::stop(var_6624db29781921cb.var_63859b990234d13c, 0.1);
  var_6624db29781921cb.var_63859b990234d13c = undefined;
  audio_utility::function_f8fa1bfbdb18edb5(level.players, "mp_sat_ob_libra_bossfight_general", 0, 0.5);
  wait 0.04;
  snd::play("evt_mech_boss_superland", var_6624db29781921cb);
  snd::play("evt_mech_boss_superand_debris_lr", var_6624db29781921cb);
  var_6624db29781921cb function_6bfb8a977e41777e("evt_mech_boss_cradled_voice_short", 0.8);
  wait 0.4;
  audio_utility::function_5b885ff87a1180d4(level.players, "mp_sat_ob_libra_bossfight_general");
}

function function_946cc0027706220b() {
  var_6624db29781921cb = self;
  var_6624db29781921cb endon(#"death");
  var_6624db29781921cb endon(#"hash_e366536acf3b52f5");
  var_6624db29781921cb thread function_ae6182066382a844();
  var_6624db29781921cb childthread function_48b161ec7314ace1();
  var_6624db29781921cb.var_ade11b2adbb8dbaa = snd::play("evt_mech_boss_beam_lp_body", var_6624db29781921cb.origin);
  var_6624db29781921cb.var_1eadeea17173545b = snd::play("evt_mech_boss_beam_lp_hum", var_6624db29781921cb);
  snd::play("evt_mech_boss_beam_start", var_6624db29781921cb);
  var_6624db29781921cb function_6bfb8a977e41777e("evt_mech_boss_cradled_voice_med", 0);
  offset = 500;

  while(true) {
    direction = vectorNormalize(var_6624db29781921cb.var_6eaba06e400e8633.origin - var_6624db29781921cb.origin);
    final = var_6624db29781921cb.origin + direction * offset;
    var_6624db29781921cb.var_ade11b2adbb8dbaa moveTo(final, 0.1);
    waitframe();
  }
}

function function_ae6182066382a844() {
  var_6624db29781921cb = self;
  var_6624db29781921cb endon(#"death");
  var_6624db29781921cb waittill(#"hash_e366536acf3b52f5");
  snd::stop(var_6624db29781921cb.var_ade11b2adbb8dbaa);
  snd::stop(var_6624db29781921cb.var_1eadeea17173545b);
}

function function_48b161ec7314ace1() {
  var_6624db29781921cb = self;

  while(true) {
    var_6624db29781921cb waittill(#"hash_90d0f73e9ebc8f82");
    var_6624db29781921cb function_6bfb8a977e41777e("evt_mech_boss_cradled_voice_med", 0.2);
    wait 0.5;
  }
}

function function_d8d81fb892a297d1() {
  self notify(#"hash_a7b1cc79a145c85e");
  self endon(#"hash_a7b1cc79a145c85e");
  var_6624db29781921cb = self;
  var_6624db29781921cb endon(#"death");
  var_6624db29781921cb childthread function_d11bac27b8a67a80();
  var_6624db29781921cb childthread function_9d8acad3fce4e9ae();
}

function function_d11bac27b8a67a80() {
  var_6624db29781921cb = self;

  while(true) {
    var_6624db29781921cb waittill(#"marker_placed");
    marker = snd::play("ui_alert_mortar", var_6624db29781921cb.var_e8196b1de7e7b7dd);
    wait 3;
    snd::stop(marker);
    marker = undefined;
  }
}

function function_9d8acad3fce4e9ae() {
  var_6624db29781921cb = self;

  while(true) {
    self waittill(#"mortar_launch");
    missile = var_6624db29781921cb.grenades[var_6624db29781921cb.grenades.size - 1];
    missile thread function_8f304fd19b830a76();
  }
}

function function_8f304fd19b830a76() {
  missile = self;
  missile.var_f73a47a8339e8d9b = snd::play("evt_mech_boss_mortar_trail", missile);
  missile waittill(#"exploded");
  var_cbc01698b215f895 = missile.var_f73a47a8339e8d9b.origin;
  snd::stop(missile.var_f73a47a8339e8d9b);
  missile.var_f73a47a8339e8d9b = undefined;
  snd::play("exp_mech_boss_mortar", var_cbc01698b215f895);
  snd::play("evt_mech_boss_mortar_debris_lr", var_cbc01698b215f895);
}

function function_6bfb8a977e41777e(alias, start_delay) {
  if(!level.audio.var_d9593992833a6187) {
    return;
  }

  var_6624db29781921cb = self;
  snd::play([start_delay, alias, 0], var_6624db29781921cb);
}

function function_3560b6b6768232bb() {
  snd::waitforplayers();
  assert(isPlayer(level.players[0]));
  squad = snd::function_c0c0d18177bbad02(level.players[0]);
  assert(snd::issquad(squad));
  level.audio.var_25e584ceb1945db6["armory"] = spawnStruct();
  namespace_6d6019dc2e6fcbab::function_54ea0af205a8525f(squad, &function_2e89d1fe07e471e6);
}

function private function_2e89d1fe07e471e6(state, squad) {
  switch (state) {
    case #"hash_1c39674e5b0de0f3":
      if(isDefined(level.audio.var_25e584ceb1945db6["armory"]) && isstruct(level.audio.var_25e584ceb1945db6["armory"])) {
        level.audio.var_25e584ceb1945db6["armory"] notify(#"squad_idling");
        level.audio.var_25e584ceb1945db6["armory"] thread function_a005f32d57da9939(level.var_43dab29e2279f72b, "armory", "dxx_libra_idle_oneshot_int", 3, 8, 3, "squad_in_combat");
        thread function_da81985ea2e5438a();
      }

      break;
    case #"hash_9e02cd4a0f3ca981":
      if(isDefined(level.audio.var_25e584ceb1945db6["armory"]) && isstruct(level.audio.var_25e584ceb1945db6["armory"])) {
        level.audio.var_25e584ceb1945db6["armory"] notify(#"squad_in_combat");
        level.audio.var_25e584ceb1945db6["armory"] thread function_a005f32d57da9939(level.var_43dab29e2279f72b, "armory", "dxx_libra_coordinated_int", 3, 8, 3, "squad_idling");
      }

      self notify(#"hash_c9884d3ddb818442");
      break;
    case #"hash_3015d6b4c9f55525":
    case #"hash_7b6614415d1b2e48":
    default:
      break;
  }
}

function function_da81985ea2e5438a() {
  var_277ace80348798fe = snd::play("dxx_libra_pre_processing_idle_lp", (7728, -7102, 842));
  thread function_a795d57eaefda125(var_277ace80348798fe, (7702, -7401, 842), 5);

  if(isDefined(var_277ace80348798fe)) {
    utility::delaythread(5, &function_a795d57eaefda125, var_277ace80348798fe, (6897, -8022, 842), 15);
  }

  self waittill(#"hash_c9884d3ddb818442");
  snd::stop(var_277ace80348798fe);
}

function function_a795d57eaefda125(var_277ace80348798fe, position, time) {
  if(isDefined(var_277ace80348798fe)) {
    var_277ace80348798fe moveTo(position, time);
  }
}

function function_fb418899097f8fb7() {
  if(!isDefined(level.var_85d1921440291690)) {
    level.var_85d1921440291690 = snd::play("amb_emt_reactor_start_synth_state_lp", level.cradle_sphere);
  }
}

function function_3e6395b6451a1a8d() {
  snd::play("vfx_reactor_explo_enemy_enter_start_01", self);
}

function function_17b69484dae782e8(var_dc6a4b4b351da087, var_d67f4e21ff0a661b, var_ce105577fef8df6b, time_left, door) {
  var_3cb389bfb5f5daf2 = utility::getStruct(var_dc6a4b4b351da087, "targetname");
  var_3aa8eb44e3a7dd38 = snd::play("fly_reactor_pool_open_hatch_attached_servo_lp_01", door);
  snd::play("evt_plr_activate_reactor_pseudo_hit", (3735, -7414, 1400));
  snd::play("amb_evt_reactor_pool_open_hatch_main_start_01", [(3822, -8113, 1233), (3834, -6707, 1233)]);
  snd::play("fly_plr_activate_reactor_comp", var_3cb389bfb5f5daf2.origin);
  snd::play("fly_reactor_pool_open_hatch_main_start_01", door.origin + (0, 0, 100));
  snd::play("fly_reactor_pool_open_hatch_main_start_mech_01", door.origin + (0, 0, 100));
  snd::play("amb_reactor_pool_open_alarm_01", (3751, -7435, 1002));

  if(level.var_1f6deb184845f55b == 0) {
    level.var_d2ceb8253e913ab7 = snd::play("amb_reactor_pool_open_hatch_main_room_fill_lp_01", (3751, -7435, 1002));
    level.var_f1fb950902accf15 = snd::play([0, "amb_evt_reactor_pool_open_activated_massive_stress_lp_01", 1], (4714, -7420, 1460));
    level.var_f1fb920902acc87c = snd::play([0, "amb_evt_reactor_pool_open_activated_massive_stress_lp_01", 1], (3065, -7393, 1460));
  }

  utility::flag_wait_any(var_d67f4e21ff0a661b, var_ce105577fef8df6b);

  if(level.var_1f6deb184845f55b == 0) {
    snd::stop(level.var_6dea871a4987310a);
    level.var_6dea871a4987310a = undefined;
    snd::stop(level.var_d2ceb8253e913ab7);
    level.var_d2ceb8253e913ab7 = undefined;
    snd::stop(level.var_f1fb950902accf15);
    level.var_f1fb950902accf15 = undefined;
    snd::stop(level.var_f1fb920902acc87c);
    level.var_f1fb920902acc87c = undefined;
    snd::stop(level.var_7787b3ed940e3f5f);
    level.var_7787b3ed940e3f5f = undefined;
    snd::stop(level.var_7787b4ed940e4192);
    level.var_7787b4ed940e4192 = undefined;
  }

  snd::stop(var_3aa8eb44e3a7dd38, 0.5);
  var_3aa8eb44e3a7dd38 = undefined;

  if(utility::flag(var_ce105577fef8df6b)) {
    snd::play("fly_reactor_pool_open_hatch_main_off_01", door.origin);
  }
}

function function_88dfdf8869b920e9(var_dc6a4b4b351da087) {
  var_3cb389bfb5f5daf2 = utility::getStruct(var_dc6a4b4b351da087, "targetname");
  snd::play("fly_reactor_pool_door_comp_interrupt_01", var_3cb389bfb5f5daf2.origin);
  snd::play("fly_reactor_pool_open_hatch_main_off_01", (3743, -7420, 831));
}

function function_300975db3e742073() {
  snd::play("fly_reactor_pool_door_open_success_end_01", (3751, -7435, 1002));
}

function function_7a23717c3f03bc75() {
  var_6a6c476f2970be0a = snd::play("amb_reactor_pool_lift_comp_attract_lp_01", (3499, -7410, 1151));
  utility::flag_wait("start_sphere_raise");
  snd::stop(var_6a6c476f2970be0a);
  var_6a6c476f2970be0a = undefined;
  snd::play("fly_plr_activate_reactor_comp", (3499, -7410, 1151));
  snd::play("fly_reactor_pool_lift_first_raise_top_01", (3731, -7407, 1450));
  snd::play("fly_reactor_pool_lift_first_raise_bottom_01", (3731, -7407, 920));
}

function function_aa9fb818aed27570(end_time) {
  level endon(#"hash_8b4a703fe980c27e");

  if(!isDefined(level.var_bc0351a68c53356e)) {
    snd::play("fly_reactor_lift_reactor_switch_direction_01", level.cradle_sphere);
    level.var_bc0351a68c53356e = snd::play("fly_reactor_lift_upward_mech_bottom_lp", level.cradle_sphere);
    level.var_bc0350a68c53333b = snd::play("fly_reactor_lift_upward_mech_top_lp", (3734, -7408, 1682));
  }

  level notify(#"hash_91df1e33a3b24bcb");

  if(isDefined(level.var_10d694bd157a8dfc)) {
    snd::stop(level.var_10d694bd157a8dfc);
    level.var_10d694bd157a8dfc = undefined;
  }

  thread function_ada546a75619b00c(end_time);

  while(!utility::flag("lift_complete") && level.var_ff20ab7152533249 != 0) {
    wait_time = randomfloatrange(1, 4);
    wait wait_time;
    snd::play("amb_reactor_lift_descend_metal_mvmt", level.cradle_sphere);
    snd::play("amb_reactor_lift_descend_dumpster_metal_mvmt", level.cradle_sphere);
  }
}

function function_ada546a75619b00c(end_time) {
  level endon(#"hash_5f68a3195ff21d61");
  wait end_time;
  level notify(#"hash_8b4a703fe980c27e");

  if(isDefined(level.var_bc0351a68c53356e)) {
    snd::stop(level.var_bc0351a68c53356e);
    level.var_bc0351a68c53356e = undefined;
    snd::stop(level.var_bc0350a68c53333b);
    level.var_bc0350a68c53333b = undefined;
  }
}

function function_64906a1170a7a844(end_time) {
  level endon(#"hash_611892dc46ae5e36");

  if(!isDefined(level.var_10d694bd157a8dfc)) {
    snd::play("fly_reactor_lift_reactor_switch_direction_01", level.cradle_sphere);
    level.var_10d694bd157a8dfc = snd::play("fly_reactor_lift_downward_mech_lp", level.cradle_sphere);
  }

  if(isDefined(level.var_bc0351a68c53356e)) {
    snd::stop(level.var_bc0351a68c53356e);
    level.var_bc0351a68c53356e = undefined;
    snd::stop(level.var_bc0350a68c53333b);
    level.var_bc0350a68c53333b = undefined;
  }

  thread function_1163926ad1b88d98(end_time);

  while(!utility::flag("lift_complete") && !utility::flag("lift_bottom") && level.var_ff20ab7152533249 == 0) {
    wait_time = randomfloatrange(1, 4);
    wait wait_time;
    snd::play("amb_reactor_lift_descend_metal_mvmt", level.cradle_sphere);
    snd::play("amb_reactor_lift_descend_air_release", level.cradle_sphere);
    snd::play("amb_reactor_lift_descend_dumpster_metal_mvmt", level.cradle_sphere);
  }
}

function function_1163926ad1b88d98(end_time) {
  level endon(#"hash_5f68a3195ff21d61");
  wait end_time;
  level notify(#"hash_611892dc46ae5e36");
  snd::play("fly_reactor_lift_downward_impact_bottom_01", level.cradle_sphere);

  if(isDefined(level.var_10d694bd157a8dfc)) {
    snd::stop(level.var_10d694bd157a8dfc);
    level.var_10d694bd157a8dfc = undefined;
  }
}

function function_5d1b09ee49fe7578() {
  snd::play("fly_reactor_pool_lift_raise_success_01", (3751, -7435, 1500));
  snd::play([2.5, "amb_reactor_pool_lift_raise_success_puzzle_hvac_start_01", 0], (2736, -7414, 1208));
  level.var_260a7a9e84ab5d9b = snd::play([2.5, "amb_reactor_pool_lift_raise_success_puzzle_hvac_lp", 0], (2736, -7414, 1208));

  if(isDefined(level.var_bc0351a68c53356e)) {
    snd::stop(level.var_bc0351a68c53356e);
    level.var_bc0351a68c53356e = undefined;
    snd::stop(level.var_bc0350a68c53333b);
    level.var_bc0350a68c53333b = undefined;
  }

  if(isDefined(self.var_d3760acf7c6db823)) {
    snd::stop(self.var_d3760acf7c6db823);
    self.var_d3760acf7c6db823 = undefined;
  }
}

function function_e209a231f05103a1(var_dc6a4b4b351da087) {
  var_3cb389bfb5f5daf2 = utility::getStruct(var_dc6a4b4b351da087, "targetname");
  snd::play("fly_plr_activate_reactor_comp", var_3cb389bfb5f5daf2.origin);
}

function function_2a58c67eb62af6ef() {
  snd::play([1.5, "evt_ui_reactor_comp_lockout_hack_01", 0], (2773, -7405, 1056));
}

function function_d014452496a2e975() {
  self endon(#"death_or_disconnect");
  self setsoundsubmix("mp_sat_ob_libra_pipe_puzz_interact", 0.75);
  utility::waittill_any_return("death", "ConnectionPuzzleClosed", "ConnectionPuzzleCompleted");
  self clearsoundsubmix("mp_sat_ob_libra_pipe_puzz_interact", 0.75);
}

function function_8ef60b68c8765c11() {
  level.var_24ca31e9d3576e5b = 1;

  while(true) {
    level waittill(#"ConnectionPuzzleCompleted");

    switch (level.var_24ca31e9d3576e5b) {
      case 1:
        level thread function_659a3937515df35a();
        level notify(#"hash_50d3f1c15e4e5198", "oh_no_not_good");
        break;
      case 2:
        level thread function_20c2c264ae709736();
        level notify(#"hash_50d3f1c15e4e5198", "nuclear_meltdown_vibes");
        break;
    }
  }
}

function function_659a3937515df35a() {
  level.var_24ca31e9d3576e5b = 2;
  snd::play("fly_reactor_puzzle_first_solve_shutdown_01", (3740, -7405, 1522));
  level.audio.var_38c387cfe83f8ad9 = snd::play("amb_reactor_computer_alarm_lp_01", (2773, -7405, 1056));
  level thread function_9f5ac14c9e3500e4();

  if(isDefined(level.var_260a7a9e84ab5d9b)) {
    snd::stop(level.var_260a7a9e84ab5d9b, 0.5);
    level.var_260a7a9e84ab5d9b = undefined;
  }
}

function function_9f5ac14c9e3500e4() {
  snd::play("fly_reactor_internal_pressure_raise_oneshot_01", (3740, -7405, 1522));
}

function function_20c2c264ae709736() {
  level.var_24ca31e9d3576e5b = 3;
  snd::play("fly_plr_activate_reactor_comp", (2773, -7405, 1056));
  snd::play("fly_reactor_puzzle_first_solve_shutdown_01", (3740, -7405, 1522));
  level thread function_9f5ac44c9e35077d();
}

function function_9f5ac44c9e35077d() {
  snd::play("fly_reactor_internal_pressure_raise_oneshot_02", (3740, -7405, 1522));
}

function function_1de68d9f3cdb878d() {
  if(isDefined(level.var_e04c0425c57a325.health)) {
    function_398bc9ee922d91fd("BossPressure", level.var_e04c0425c57a325.health);

    switch (level.var_e04c0425c57a325.health) {
      case 5:
        level.var_ea109ab25d1576a5 = 0;
        level.var_d810c642b64bf1e3 = 0;
        level.var_d810c842b64bf649 = 0;
        level.var_d80c4b42b646ed8b = 0;
        level.var_d803da42b63e095a = 0;
        level.var_d803d842b63e04f4 = 0;
        level.var_56cf2b5f3fed9cfb = 0;
        level.var_473d88f54bb2e65d = 0;
        break;
      case 9:
        if(!istrue(level.var_ea109ab25d1576a5)) {
          level.var_ea109ab25d1576a5 = 1;
          snd::play("evt_reactor_pressure_build_stress_01", level.cradle_sphere.origin + (0, 0, 110));
          level.var_ca81ca9e0e483ef8 = snd::play([0, "evt_reactor_breath_pressure_lp_01", 2], level.cradle_sphere.origin + (0, 0, 70));
        }

        break;
      case 25:
        if(!istrue(level.var_d810c642b64bf1e3)) {
          utility::flag_wait("pump_interact_b_restarted");
          level.var_d810c642b64bf1e3 = 1;
          snd::play([0, "evt_reactor_pseudo_explo_01", 0], level.cradle_sphere.origin + (0, 0, 110));
        }
      case 27:
        if(!istrue(level.var_d810c842b64bf649)) {
          level.var_d810c842b64bf649 = 1;
          snd::play("evt_reactor_pressure_build_stress_02", level.cradle_sphere.origin + (0, 0, 110));
          snd::play([0.75, "evt_reactor_pain_screaming_02", 0], level.cradle_sphere.origin + (0, 0, 110));
        }

        break;
      case 50:
        function_5ef27a0d28403d72();
        function_584005243e042da7();
        break;
      case 58:
        if(!istrue(level.var_d80c4b42b646ed8b)) {
          level.var_d80c4b42b646ed8b = 1;
          snd::play("evt_reactor_pressure_build_stress_03", level.cradle_sphere.origin + (0, 0, 110));
        }

        break;
      case 75:
        if(!istrue(level.var_d803da42b63e095a)) {
          utility::flag_wait("pump_interact_a_restarted");
          level.var_d803da42b63e095a = 1;
          snd::play([0, "evt_reactor_pseudo_explo_02", 0], level.cradle_sphere.origin + (0, 0, 110));
          snd::play("evt_reactor_pain_screaming_04", level.cradle_sphere.origin + (0, 0, 110));
        }

        break;
      case 77:
        if(!istrue(level.var_d803d842b63e04f4)) {
          level.var_d803d842b63e04f4 = 1;
          snd::play("evt_reactor_pressure_build_stress_04", level.cradle_sphere.origin + (0, 0, 110));
        }

        break;
      default:
        break;
    }
  }
}

function function_5ef27a0d28403d72() {
  if(!level.var_56cf2b5f3fed9cfb) {
    level.var_56cf2b5f3fed9cfb = 1;
    snd::play([0, "evt_reactor_pressure_build_light_change_01", 0], level.cradle_sphere.origin + (0, 0, 110));
    snd::stop(level.var_85d1921440291690, 2);
  }
}

function function_584005243e042da7() {
  if(!level.var_473d88f54bb2e65d) {
    level.var_32d93d3d9c35a9cb = snd::play([0, "evt_reactor_pool_open_activated_massive_stress_lp_01", 2], (5091, -7413, 1684));
    level.var_32d93e3d9c35abfe = snd::play([0, "evt_reactor_pool_open_activated_massive_stress_lp_01", 2], (3136, -7413, 1684));
    level.var_473d88f54bb2e65d = 1;
  }
}

function function_61181979347a98f2() {
  snd::play([0.25, "evt_reactor_pseudo_explo_03", 0], (3740, -7405, 1522));
  snd::play([0.75, "evt_reactor_pain_screaming_05", 0], (3740, -7405, 1522));

  if(!isDefined(level.var_ca81ca9e0e483ef8)) {
    level.var_ca81ca9e0e483ef8 = snd::play([0, "evt_reactor_breath_pressure_lp_01", 1], (3740, -7405, 1522));
    level.var_f1fb950902accf15 = snd::play([0, "amb_evt_reactor_pool_open_activated_massive_stress_lp_01", 1], (4714, -7420, 1460));
    level.var_f1fb920902acc87c = snd::play([0, "amb_evt_reactor_pool_open_activated_massive_stress_lp_01", 1], (3065, -7393, 1460));
  }

  if(isstruct(level.audio.var_25e584ceb1945db6["processing_pump_enemies_wave2"])) {
    level.audio.var_25e584ceb1945db6["processing_pump_enemies_wave2"] notify(#"processing_backtrack_started");
  }
}

function function_e8b498a5e90c78af() {
  if(!isDefined(self.var_babe2252c9ac2cdc)) {
    self.var_babe2252c9ac2cdc = [];
  }

  var_babe6452c9acbe02 = function_fa643dbd3d8ac192("amb_libra_alarm_01", 2, (3707, -7414, 1935), "stop_pressure_alarm_1");
  self.var_babe2252c9ac2cdc[self.var_babe2252c9ac2cdc.size] = var_babe6452c9acbe02;
  level waittill(#"hash_b6ddec61831339a3");
  var_babe6352c9acbbcf = function_fa643dbd3d8ac192("amb_libra_alarm_02", 1.6, (5067, -7414, 1141), "stop_pressure_alarm_2");
  self.var_babe2252c9ac2cdc[self.var_babe2252c9ac2cdc.size] = var_babe6352c9acbbcf;
  level waittill(#"hash_da7d2c131250d9fa");
  var_babe6252c9acb99c = function_fa643dbd3d8ac192("amb_libra_alarm_03", 1.3, (6191, -7414, 913), "stop_pressure_alarm_3");
  self.var_babe2252c9ac2cdc[self.var_babe2252c9ac2cdc.size] = var_babe6252c9acb99c;
  var_babe6152c9acb769 = function_fa643dbd3d8ac192("amb_libra_alarm_01", 1.3, (7956, -7699, 1004), "stop_pressure_alarm_4");
  self.var_babe2252c9ac2cdc[self.var_babe2252c9ac2cdc.size] = var_babe6152c9acb769;
  level waittill(#"hash_47abaac0fc590ff0");
  function_3387e318da5f6259();
}

function function_8a1846a4c3c224f8() {
  if(isDefined(level.audio.var_38c387cfe83f8ad9)) {
    snd::stop(level.audio.var_4c1c9ad0b9212915);
    snd::stop(level.audio.var_4279ea2cb133c7cf);
    snd::stop(level.audio.var_38c387cfe83f8ad9);
    level.audio.var_4c1c9ad0b9212915 = undefined;
    level.audio.var_4279ea2cb133c7cf = undefined;
    level.audio.var_38c387cfe83f8ad9 = undefined;
  }

  if(isDefined(level.var_ca81ca9e0e483ef8)) {
    snd::stop(level.var_ca81ca9e0e483ef8);
    snd::stop(level.var_32d93d3d9c35a9cb);
    snd::stop(level.var_32d93e3d9c35abfe);
    level.var_ca81ca9e0e483ef8 = undefined;
    level.var_32d93d3d9c35a9cb = undefined;
    level.var_32d93e3d9c35abfe = undefined;
  }

  if(isDefined(level.var_ea109ab25d1576a5)) {
    level.var_ea109ab25d1576a5 = undefined;
    level.var_d810c642b64bf1e3 = undefined;
    level.var_d810c842b64bf649 = undefined;
    level.var_d80c4b42b646ed8b = undefined;
    level.var_d803da42b63e095a = undefined;
    level.var_d803d842b63e04f4 = undefined;
    level.var_56cf2b5f3fed9cfb = undefined;
    level.var_473d88f54bb2e65d = undefined;
  }
}

function function_e5927efd9f56b920() {
  wait 3;
  var_50fb8db73d6cb953 = getaiarray();
  level.audio.var_25e584ceb1945db6["processing_doors_wave1"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["processing_doors_wave1"] thread function_a005f32d57da9939(var_50fb8db73d6cb953, "processing_doors_wave1", "dxx_libra_coordinated_int", 2, 8, 3, "processing_doors_wave2_spawned", 500);
  wait 17;
  var_50fb8db73d6cb953 = undefined;
  var_50fb8eb73d6cbb86 = getaiarray();
  level.audio.var_25e584ceb1945db6["processing_doors_wave2"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["processing_doors_wave2"] thread function_a005f32d57da9939(var_50fb8eb73d6cbb86, "processing_doors_wave2", "dxx_libra_coordinated_int", 2, 8, 3, "processing_lift_wave1_spawned", 500);

  if(isstruct(level.audio.var_25e584ceb1945db6["processing_doors_wave1"])) {
    level.audio.var_25e584ceb1945db6["processing_doors_wave1"] notify(#"processing_doors_wave2_spawned");
  }
}

function function_84d61cc73e4c68c4() {
  wait 6;
  var_7ed573e139906c0f = getaiarray();
  level.audio.var_25e584ceb1945db6["processing_lift_wave1"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["processing_lift_wave1"] thread function_a005f32d57da9939(var_7ed573e139906c0f, "processing_lift_wave1", "dxx_libra_coordinated_int", 2, 8, 3, "processing_pump_wave1_spawned", 500);

  if(isstruct(level.audio.var_25e584ceb1945db6["processing_doors_wave2"])) {
    level.audio.var_25e584ceb1945db6["processing_doors_wave2"] notify(#"processing_lift_wave1_spawned");
  }
}

function function_d5a3f261295838b1() {
  wait 6;
  processing_pump_enemies_wave1 = getaiarray();
  level.audio.var_25e584ceb1945db6["processing_pump_enemies_wave1"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["processing_pump_enemies_wave1"] thread function_a005f32d57da9939(processing_pump_enemies_wave1, "processing_pump_enemies_wave1", "dxx_libra_coordinated_int", 2, 6, 3, "processing_pump_wave2_spawned", 500);

  if(isstruct(level.audio.var_25e584ceb1945db6["processing_lift_wave1"])) {
    level.audio.var_25e584ceb1945db6["processing_lift_wave1"] notify(#"processing_pump_wave1_spawned");
  }

  level waittill(#"hash_2a0dcc7eeca909ad");
  wait 6;
  processing_pump_enemies_wave1 = undefined;
  processing_pump_enemies_wave2 = getaiarray();
  level.audio.var_25e584ceb1945db6["processing_pump_enemies_wave2"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["processing_pump_enemies_wave2"] thread function_a005f32d57da9939(processing_pump_enemies_wave2, "processing_pump_enemies_wave2", "dxx_libra_coordinated_int", 2, 6, 3, "processing_backtrack_started", 500);

  if(isstruct(level.audio.var_25e584ceb1945db6["processing_pump_enemies_wave1"])) {
    level.audio.var_25e584ceb1945db6["processing_pump_enemies_wave1"] notify(#"processing_pump_wave2_spawned");
  }
}

function function_71b8a97ce2054d2d() {
  wait 0.5;
  snd::play("dxx_libra_processing_door_breach", (5192, -7414, 859));
}

function function_9b68dd8c571716b0() {
  wait 1;
  var_949b203c0170a3c4 = [(5146, -7406, 1294), (5154, -6767, 1048), (5168, -8060, 1041)];
  snd::play("dxx_libra_charge_int", var_949b203c0170a3c4);
  wait 6;
  utility::flag_set("audio_processing_lift_started");
}

function function_beeb82f7235e4f98(alias, var_1724e1fd129deef) {
  snd::play(alias, var_1724e1fd129deef);
}

function function_8ae4489dbc824d9c() {
  if(!isDefined(level.audio)) {
    level.audio = spawnStruct();
  }

  level.audio.var_afd89f2efad592c0 = "amb_cradled_esc_start_light";
  level.audio.var_b54ae4dd0190953 = "amb_cradled_esc_start_medium";
  level.audio.var_54f6e9544c22dc3 = "amb_cradled_esc_start_heavy";
  level.audio.var_28e1d8d614115774 = "amb_cradled_esc_start_alt_light";
  level.audio.var_a038f5ff6339051f = "amb_cradled_esc_start_alt_medium";
  level.audio.var_29e693dac13da06f = "amb_cradled_esc_start_alt_heavy";
  level.audio.var_5e0449b3fdbff9a8 = "cradle_light_alt";
  level.audio.var_3e9f43df51bb7033 = "cradle_medium_alt";
  level.audio.var_b5beef1704e53383 = "cradle_heavy_alt";
  level.audio.var_8af083e7838b625c = "cradle_light";
  level.audio.var_e505b827fc3bc597 = "cradle_medium";
  level.audio.var_e06681f0753bde67 = "cradle_heavy";
  level.audio.var_38be5817df870224 = "amb_cradled_esc_disorientation_light";
  level.audio.var_f57232e5d6c8a5af = "amb_cradled_esc_disorientation_medium";
  level.audio.var_991f4d40c39291ff = "amb_cradled_esc_disorientation_heavy";
  level.audio.var_da19411ab0035170 = "amb_cradled_disorientation_alt_light";
  level.audio.var_6d8958d6252b262b = "amb_cradled_disorientation_alt_medium";
  level.audio.var_bddca696a16a3dfb = "amb_cradled_disorientation_alt_heavy";
  level utility::flag_wait("flag_escape_gauntlet_solo_door_burst");
  level thread namespace_a350a26c6d662a6a::function_e86e3be9023f00c9();
  audio_utility::function_63bf1584c79c055(level.players, "evt_libra_boss_escape_water_hit_plr");
  audio_utility::function_f8fa1bfbdb18edb5(level.players, "mp_sat_ob_libra_player_escape_swim");
  setglobalsoundcontext("atmosphere", "underwater");
  snd::play("amb_emt_libra_underwater_bubbles_lp", (-1375, 9012, 2730));
  snd::play("amb_emt_libra_underwater_bubbles_lp", (-2067, 7499, 3775));
  utility::flag_wait("flag_escape_done");
  setglobalsoundcontext("atmosphere", "default");
  audio_utility::function_63bf1584c79c055(level.players, "evt_libra_boss_escape_water_surface");
}

function function_ab96b19a993a95db(ent) {
  var_bdb5d26c858ad90e = snd::play("amb_emt_libra_rotator_lp", ent);
}

function function_9efda6347b7516e6(var_2cebba92da9a31f9) {
  snd::play("fly_evt_libra_boss_escape_platforms_break", var_2cebba92da9a31f9);
}

function function_c0661bf35792b445(entity, var_afc9435033accb48) {
  if(!isDefined(entity) || !isDefined(var_afc9435033accb48)) {
    return;
  }

  entity endon(#"death");
  entity endon(#"hash_563d277eb589a1a8");
  level endon(#"game_ended");
  entity.var_1574387370b29910 = undefined;
  entity.var_afc9435033accb48 = var_afc9435033accb48;
  utility::flag_wait("start_sphere_raise");

  while(isDefined(entity)) {
    var_6a6e2707cf0b119b = entity.origin[2];
    var_e71cb9100f2b935e = var_6a6e2707cf0b119b > var_afc9435033accb48;

    if(entity.var_1574387370b29910 != var_e71cb9100f2b935e) {
      entity notify(#"hash_3c91da87703f6ef5");

      if(var_e71cb9100f2b935e) {
        entity thread function_8d5cb27d015f26b2();
      } else {
        entity thread function_4bcb5cc6bf6fc506();
      }

      entity.var_1574387370b29910 = var_e71cb9100f2b935e;
    }

    if(utility::flag("lift_complete")) {
      snd::stop(self.var_d3760acf7c6db823);
      self.var_d3760acf7c6db823 = undefined;
      entity notify(#"hash_563d277eb589a1a8");
    } else if(utility::flag("lift_bottom")) {
      snd::stop(self.var_7e7ba85123d2e2c7);
      self.var_7e7ba85123d2e2c7 = undefined;
      level waittill(#"hash_91df1e33a3b24bcb");
      self.var_7e7ba85123d2e2c7 = snd::play("amb_reactor_submerged_water_lp", self);
    }

    wait 1;
  }
}

function function_8d5cb27d015f26b2() {
  self endon(#"death");
  self endon(#"hash_3c91da87703f6ef5");
  self endon(#"hash_563d277eb589a1a8");
  level endon(#"game_ended");
  function_3f8fe4248b1601f();
  snd::play("amb_reactor_emerge_water_start_01", self);
  self.var_d3760acf7c6db823 = snd::play("amb_reactor_emerge_water_lp", (3767, -7399, 730));

  while(true) {
    wait 0.2;
  }
}

function function_4bcb5cc6bf6fc506() {
  self endon(#"death");
  self endon(#"hash_3c91da87703f6ef5");
  self endon(#"hash_563d277eb589a1a8");
  level endon(#"game_ended");
  function_3f8fe4248b1601f();
  snd::play("amb_reactor_submerged_water_start_01", self);
  self.var_7e7ba85123d2e2c7 = snd::play("amb_reactor_submerged_water_lp", self);

  while(true) {
    wait 0.2;
  }
}

function function_3f8fe4248b1601f() {
  if(isDefined(self.var_d3760acf7c6db823) && snd::function_638a49787272dbb4(self.var_d3760acf7c6db823)) {
    snd::stop(self.var_d3760acf7c6db823);
    self.var_d3760acf7c6db823 = undefined;
  }

  if(isDefined(self.var_7e7ba85123d2e2c7) && snd::function_638a49787272dbb4(self.var_7e7ba85123d2e2c7)) {
    snd::stop(self.var_7e7ba85123d2e2c7);
    self.var_7e7ba85123d2e2c7 = undefined;
  }
}

function function_13be8af648b36ac7(entity) {
  if(isDefined(entity)) {
    entity notify(#"hash_563d277eb589a1a8");
    entity function_3f8fe4248b1601f();
    entity.var_1574387370b29910 = undefined;
    entity.var_afc9435033accb48 = undefined;
  }
}

function function_249f993fca6018ef(entity, var_afc9435033accb48) {
  if(!isDefined(entity) || !isDefined(var_afc9435033accb48)) {
    return;
  }

  return entity.origin[2] > var_afc9435033accb48;
}

function function_62b52dd1ba94cc46(entity) {
  if(!isDefined(entity)) {
    return;
  }

  return entity.origin[2];
}

function function_fa643dbd3d8ac192(soundalias, interval, origin, notifyname) {
  if(!isDefined(soundalias) || !isDefined(interval) || !isDefined(origin) || !isDefined(notifyname)) {
    return;
  }

  alarm = spawnStruct();
  alarm.soundalias = soundalias;
  alarm.interval = interval;
  alarm.origin = origin;
  alarm.notifyname = notifyname;
  alarm.isplaying = 1;
  thread function_e4f9ad0087c2288e(alarm, origin);
  thread function_9a2939f0cdec60fb(alarm);
  return alarm;
}

function function_e4f9ad0087c2288e(alarm, origin) {
  self endon(#"disconnect");
  self endon("stop_alarm_" + alarm.notifyname);

  while(alarm.isplaying) {
    snd::play(alarm.soundalias, origin);
    wait alarm.interval;
  }
}

function function_9a2939f0cdec60fb(alarm) {
  self endon(#"disconnect");
  self waittill(alarm.notifyname);
  alarm.isplaying = 0;
  self notify("stop_alarm_" + alarm.notifyname);

  if(isDefined(self.var_babe2252c9ac2cdc)) {
    for(i = 0; i < self.var_babe2252c9ac2cdc.size; i++) {
      if(self.var_babe2252c9ac2cdc[i] == alarm) {
        array_remove_index(self.var_babe2252c9ac2cdc, i);
        break;
      }
    }
  }
}

function function_ca907cc4283ee068(alarm) {
  if(isDefined(alarm) && isDefined(alarm.notifyname)) {
    alarm.isplaying = 0;
    self notify(alarm.notifyname);
    return true;
  }

  return false;
}

function function_3387e318da5f6259() {
  if(!isDefined(self.var_babe2252c9ac2cdc) || self.var_babe2252c9ac2cdc.size == 0) {
    return;
  }

  var_da0283ed0f80a5c0 = [];

  for(i = 0; i < self.var_babe2252c9ac2cdc.size; i++) {
    var_da0283ed0f80a5c0[i] = self.var_babe2252c9ac2cdc[i];
  }

  for(i = 0; i < var_da0283ed0f80a5c0.size; i++) {
    if(isDefined(var_da0283ed0f80a5c0[i])) {
      function_ca907cc4283ee068(var_da0283ed0f80a5c0[i]);
    }
  }

  self.var_babe2252c9ac2cdc = [];
}

function array_remove_index(array, index) {
  for(i = index; i < array.size - 1; i++) {
    array[i] = array[i + 1];
  }

  array[array.size - 1] = undefined;
  newarray = [];

  for(i = 0; i < array.size - 1; i++) {
    newarray[i] = array[i];
  }

  return newarray;
}