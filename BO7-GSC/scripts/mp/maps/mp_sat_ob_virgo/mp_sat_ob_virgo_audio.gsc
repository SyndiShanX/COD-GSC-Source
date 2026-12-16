/*********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_ob_virgo\mp_sat_ob_virgo_audio.gsc
*********************************************************************/

#using script_194f8050b4a6d3a1;
#using script_1b56c93663a131b8;
#using script_2ac9beb1e2a3768f;
#using script_40e20f7a89e97828;
#using script_4f9ce8d249a99f4a;
#using script_66878054d141dbc0;
#using script_7e49e414c2648d6f;
#using script_cea808c219d9690;
#using script_df8c162c8d4de02;
#using scripts\common\scene;
#using scripts\common\utility;

#namespace namespace_2e934bd8682aa640;

function private function_b840cf6bb7f160dc(var_dafe4dc0a58bbd2c) {}

function main() {
  level thread function_e1b608a9f3b728d2();
}

function function_e1b608a9f3b728d2() {
  snd::start_init(&_start);
  snd::wait_init();
  function_ffd9703f7faa0b76();
}

function function_ffd9703f7faa0b76() {
  if(!isDefined(level.audio)) {
    level.audio = spawnStruct();
  }

  level.audio.radio_data = [];
  level.audio.radio_data[0] = spawnStruct();
  level.audio.radio_data[0].position = (-15307, 3517, -3027);
  level.audio.radio_data[0].name = "CIV_RADIO_1";
  level.audio.radio_data[0].color = (1, 0.2, 0.2);
  level.audio.radio_data[0].sounds = [];
  level.audio.radio_data[0].sounds[0] = [0, "dx_wc_irgo_vbch_anc2_weareonceagainnotify"];
  level.audio.radio_data[0].sounds[1] = [12.5, "dx_wc_irgo_vbch_anc2_pleasestayinyourhome"];
  level.audio.radio_data[0].sounds[2] = [20, "dx_wc_irgo_vbch_anc2_donotattempttoengage"];
  level.audio.radio_data[0].sounds[3] = [28, "dx_wc_irgo_vbch_anc2_emergencycrewsareswe"];
  level.audio.radio_data[1] = spawnStruct();
  level.audio.radio_data[1].position = (-16873, 4477, -3003);
  level.audio.radio_data[1].name = "CIV_RADIO_2";
  level.audio.radio_data[1].color = (0.2, 0.8, 1);
  level.audio.radio_data[1].sounds = [];
  level.audio.radio_data[1].sounds[0] = [0, "dx_wc_irgo_vbch_anc2_emergencyserviceshav"];
  level.audio.radio_data[1].sounds[1] = [11.5, "dx_wc_irgo_vbch_anc2_wevereceivedwordthat"];
  level.audio.radio_data[1].sounds[2] = [22, "dx_wc_irgo_vbch_anc1_incaseyourejustjoini"];
  level.audio.radio_data[1].sounds[3] = [31.5, "dx_wc_irgo_vbch_anc1_themilitaryisheroica"];
  level.audio.radio_data[2] = spawnStruct();
  level.audio.radio_data[2].position = (-23337, -13758, 1030);
  level.audio.radio_data[2].name = "POLICE_RADIO_1";
  level.audio.radio_data[2].color = (1, 0.6, 0);
  level.audio.radio_data[2].sounds = [];
  level.audio.radio_data[2].sounds[0] = [0, "dx_wc_irgo_vbch_cop1_mygodhediditthatfuck"];
  level.audio.radio_data[2].sounds[1] = [5.5, "dx_wc_irgo_vbch_cop1_imatsouthalamedaands"];
  level.audio.radio_data[2].sounds[2] = [11.5, "dx_wc_irgo_vbch_cop1_ifthereareanyambulan"];
  level.audio.radio_data[2].sounds[3] = [14.5, "dx_wc_irgo_vbch_cop1_downtownisashitshow"];
  level.audio.radio_data[3] = spawnStruct();
  level.audio.radio_data[3].position = (-11405, -13086, 194);
  level.audio.radio_data[3].name = "POLICE_RADIO_2";
  level.audio.radio_data[3].color = (0.8, 0.2, 1);
  level.audio.radio_data[3].sounds = [];
  level.audio.radio_data[3].sounds[0] = [0, "dx_wc_irgo_vbch_cop3_imtryingtoclearstude"];
  level.audio.radio_data[3].sounds[1] = [7.5, "dx_wc_irgo_vbch_cop3_wevegotmultiplewound"];
  level.audio.radio_data[3].sounds[2] = [12.75, "dx_wc_irgo_vbch_cop3_wherethehellisthearm"];
  level.audio.radio_data[3].sounds[3] = [16.5, "dx_wc_irgo_vbch_cop3_callinthenationalgua"];
  level.audio.radio_data[4] = spawnStruct();
  level.audio.radio_data[4].position = (-16019, -13739, 491);
  level.audio.radio_data[4].name = "POLICE_RADIO_3";
  level.audio.radio_data[4].color = (0.2, 1, 0.4);
  level.audio.radio_data[4].sounds = [];
  level.audio.radio_data[4].sounds[0] = [0, "dx_wc_irgo_vbch_cop2_wevegotbuildingscoll"];
  level.audio.radio_data[4].sounds[1] = [3.5, "dx_wc_irgo_vbch_cop2_weneedrescuecrewstod"];
  level.audio.radio_data[4].sounds[2] = [6.75, "dx_wc_irgo_vbch_cop2_jesusisanyoneatdispa"];
  level.audio.radio_data[4].sounds[3] = [11, "dx_wc_irgo_vbch_cop2_ivegotcivilianshunke"];
}

function _start(start_point) {
  assert(start_point == level.current_activity.dataobjects["<dev string:x24>"].value, "<dev string:x35>");
  level thread music(start_point);

  switch (start_point) {
    case #"hash_10903da23dd32bb":
      level thread function_9eb8bbd215630f1a();
      break;
    case #"hash_b51b9caea6dc7bfe":
      level thread function_c8efaf52d5f588fd();
      break;
    case #"hash_2976e97972b32226":
      level thread function_25b968d1c6dc557d();
      break;
    case #"hash_5e5406cadfa84c4b":
      level thread freeway_parkour();
      break;
    case #"hash_218b5f67abd323e1":
      level thread function_4032f83a9368c150();
      break;
    case #"hash_96a2719bc6e0df33":
      level thread function_34526ba84e85868a();
      break;
    case #"hash_45eb8afefb4240a6":
      level thread function_3a9d9a44ae7adb63();
      break;
    case #"hash_efa7a0bf276b3722":
      level thread function_9b76a3acdaa4b507();
      break;
    case #"hash_3ff6ca525005bd72":
      level thread function_2510a60800e4704f();
      break;
    case #"hash_2cf7c9861bdf9fa6":
      level thread function_19e874b763c4f223();
      break;
    case #"hash_2cf7ca861bdfa139":
      level thread function_19e873b763c4eff0();
      break;
    case #"hash_3dd1b0578ff495b1":
      break;
    case #"hash_93e81566e67e8897":
      break;
    case #"hash_93e81666e67e8a2a":
      break;
    case #"hash_315dced068d2e73f":
    case #"hash_352ec4ded987cbda":
    case #"hash_4e371a30356f0f3b":
      level thread namespace_a350a26c6d662a6a::function_be0e9dd8c09bbe32();
      break;
    case #"hash_6d961012822f635":
    default:

      snd::function_7a77574e2157fbce("<dev string:x67>" + start_point + "<dev string:x86>");

      break;
  }
}

function private function_2f8bab071e3e576a(var_dafe4dc0a58bbd2c) {}

function music(start) {
  level endon(#"game_ended");

  if(snd::did_once("virgo_audio::music")) {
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

    case #"hash_10903da23dd32bb":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_virgo_back_here_lp", 3, 79, 4, 16, 16);
      utility::flag_wait("flag_virgo_memory_jump_01_done");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
    case #"hash_b51b9caea6dc7bfe":
      utility::flag_wait("flag_spawn_hill_enemies");
    case #"hash_2976e97972b32226":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_virgo_unflappable_110_lp", 4, 110, 4, 16, 16);
      utility::flag_wait("flag_freeway_broken_done");
    case #"hash_5e5406cadfa84c4b":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_virgo_climbing_lp", 4, 110, 4, 16, 16);
      utility::flag_wait("flag_virgo_memory_jump_02_done");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      utility::flag_wait("flag_frogger_to_crashsite_bink_done");
    case #"hash_218b5f67abd323e1":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_virgo_unflappable_110_lp", 4, 110, 4, 16, 16);
      utility::flag_wait("flag_crashed_drone_interacted");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      wait 6.7;
    case #"hash_96a2719bc6e0df33":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_avalon_combat_e_lp", 10, 155, 15, 28, 224);
      utility::flag_wait_any("play_single_titan_dead_vo", "all_drone_juggers_dead");
      namespace_6d6019dc2e6fcbab::function_5834d7396ef78548(squad, 6, 155, 10, 14, 14);
      wait 1.16129;
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      utility::flag_wait("flag_void_1_bink_done");
    case #"hash_45eb8afefb4240a6":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_virgo_back_here_lp", 3, 79, 4, 16, 16);
      utility::flag_wait("flag_warehouse_interact");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      wait 6.65;
      wait 3.85;
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_virgo_too_late", 4, 164, 4, 32, 48);
      wait 16;
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_virgo_roji_combat_lp", 1, 164, 4, 32, 48);
      utility::flag_wait("flag_japan_interior_clear");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
    case #"hash_efa7a0bf276b3722":
      utility::flag_wait("flag_japan_fight_combat_start");
      wait 4.39024;
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_virgo_roji_combat_lp", 4, 164, 4, 32, 48);
      utility::flag_wait("flag_japan_tanks_defeated");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      utility::flag_wait("flag_virgo_japan_fight_done");
      utility::flag_wait_or_timeout("flag_void_2_bink_done", 180);
    case #"hash_2cf7c9861bdf9fa6":
    case #"hash_2cf7ca861bdfa139":
    case #"hash_3ff6ca525005bd72":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_virgo_giant_harper_lp", 6, 140, 0, 16, 48);
      utility::flag_wait("flag_virgo_harper_boss_3");
      level waittill(#"hash_2e3ff762df82a737");
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_virgo_collapse", 6, 140, 4, 52, 52);
    case #"hash_3dd1b0578ff495b1":
      break;
    case #"hash_93e81566e67e8897":
    case #"hash_93e81666e67e8a2a":
      break;
    case #"hash_315dced068d2e73f":
    case #"hash_352ec4ded987cbda":
    case #"hash_4e371a30356f0f3b":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_avalon_combat_e_lp", 10, 155, 15, 28, 224);
      break;
    case #"hash_6d961012822f635":
      break;
  }
}

function function_a005f32d57da9939(ai_array, area, alias, delay_min, delay_max, var_a0c6c922d00f038d, stop_notify, var_a2d104d8f5909ab1) {
  self endon(#"shutdown");
  assert(isDefined(ai_array), "<dev string:xa6>");
  assert(isDefined(alias), "<dev string:xc8>");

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
    snd::function_2e8132539dbcad93("<dev string:xe7>", 0, 900, 1.5, "<dev string:xfd>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:xff>", 0, 924, 1.5, "<dev string:xfd>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x115>", 0, 948, 1.5, "<dev string:xfd>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x12b>", 0, 972, 1.5, "<dev string:xfd>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x141>", 0, 996, 1.5, "<dev string:xfd>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x157>", 0, 1020, 1.5, "<dev string:xfd>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x16d>", 0, 1044, 1.5, "<dev string:xfd>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x183>", 0, 1068, 1.5, "<dev string:xfd>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x199>" + area, 0, 900, 1.5, "<dev string:xfd>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x199>" + alias, 0, 924, 1.5, "<dev string:xfd>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x199>" + delay_min, 0, 948, 1.5, "<dev string:xfd>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x199>" + delay_max, 0, 972, 1.5, "<dev string:xfd>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x199>" + var_3461520060ecfb78, 0, 996, 1.5, "<dev string:xfd>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x199>" + var_a0c6c922d00f038d, 0, 1020, 1.5, "<dev string:xfd>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x199>" + var_a2d104d8f5909ab1, 0, 1044, 1.5, "<dev string:xfd>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    snd::function_2e8132539dbcad93("<dev string:x199>" + var_28550e9b34272241, 0, 1068, 1.5, "<dev string:xfd>", (0.937255, 0.937255, 0.937255), 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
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

function function_45d0930e6846da7e(var_ef65c94d0ec9997b) {
  if(!isDefined(var_ef65c94d0ec9997b) || var_ef65c94d0ec9997b == "") {
    return;
  }

  wait 1;

  switch (var_ef65c94d0ec9997b) {
    case #"hash_bf2f9adbd2b41d5":
      var_eb975daf67b51c87 = scene::get_entity("echo_jet");

      if(isDefined(var_eb975daf67b51c87)) {
        snd::play("evt_echo_start_jet", [var_eb975daf67b51c87, "tag_body"]);
      }

      break;
    default:
      break;
  }
}

function private function_e672ac13277823fe(var_dafe4dc0a58bbd2c) {}

function function_9eb8bbd215630f1a() {
  level thread function_795913aa9be6a99b();
}

function function_795913aa9be6a99b() {
  level utility::flag_wait("flag_intro_igc_done");
  level thread function_d55bc987ca386788(level.audio.radio_data[0]);
  level thread function_d55bc987ca386788(level.audio.radio_data[1]);
}

function function_3c3f27e9fc553deb(var_b3b65227e010c7f3) {
  snd::play("cin_sat_virgo_cradle_wormhole_open", self.origin);
  loop = snd::play("cin_sat_virgo_cradle_wormhole_lp", self.origin);
  utility::flag_wait(var_b3b65227e010c7f3);
  snd::stop(loop);
}

function private function_e657c439ef212ed1(var_dafe4dc0a58bbd2c) {}

function function_c8efaf52d5f588fd() {
  waitframe();
  level thread function_67a3f30bc8488c46();
  loop = snd::play("amb_emt_highway_surreal_lp", (-12088, -13214, 931));
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_player_inverted_freeway", "flag_player_at_inverted_ambush");
  level utility::flag_wait("flag_player_at_inverted_ambush");
  snd::stop(loop);
}

function function_67a3f30bc8488c46() {
  level thread function_d55bc987ca386788(level.audio.radio_data[3]);
  level thread function_d55bc987ca386788(level.audio.radio_data[4]);
}

function function_701a2990b0aa9a5e() {
  level utility::flag_wait("flag_spawn_intro_upside_down");
  level.audio.var_25e584ceb1945db6["intro_ambush"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["intro_ambush"] thread function_a005f32d57da9939(level.var_aa9beb68d0bc45f3, "intro_ambush", "dxx_virgo_cradled_soldier_combat_ext", 2, 7, 3, "ambush_bots_spawned");
  level utility::flag_wait("flag_initial_ambush_fallback");
  wait 5;

  if(isstruct(level.audio.var_25e584ceb1945db6["intro_ambush"])) {
    level.audio.var_25e584ceb1945db6["intro_ambush"] notify(#"ambush_bots_spawned");
  }

  var_d801e6aee365ec75 = getaiarray();
  level.audio.var_25e584ceb1945db6["intro_ambush_bots"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["intro_ambush_bots"] thread function_a005f32d57da9939(var_d801e6aee365ec75, "intro_ambush_bots", "dxx_virgo_mech_bot_combat_ext", 2, 7, 3, "fallback_initiated");
  level utility::flag_wait("flag_sandwich_fallback");
  wait 3;

  if(isstruct(level.audio.var_25e584ceb1945db6["intro_ambush_bots"])) {
    level.audio.var_25e584ceb1945db6["intro_ambush_bots"] notify(#"fallback_initiated");
  }

  var_b26067720896cb38 = getaiarray();
  level.audio.var_25e584ceb1945db6["sandwich_fallback"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["sandwich_fallback"] thread function_a005f32d57da9939(var_b26067720896cb38, "sandwich_fallback", "dxx_virgo_mech_bot_combat_ext", 3, 7, 3, "squad_at_canyon_end");
  level utility::flag_wait("flag_start_canyon_flippers");
  wait 4;

  if(isstruct(level.audio.var_25e584ceb1945db6["sandwich_fallback"])) {
    level.audio.var_25e584ceb1945db6["sandwich_fallback"] notify(#"squad_at_canyon_end");
  }

  var_313bcd588a09d3cf = getaiarray();
  level.audio.var_25e584ceb1945db6["broken_canyon"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["broken_canyon"] thread function_a005f32d57da9939(var_313bcd588a09d3cf, "broken_canyon", "dxx_virgo_mech_bot_combat_ext", 3, 7, 3, "parkour_started");
  level utility::flag_wait("flag_freeway_broken_done");
  wait 5;

  if(isstruct(level.audio.var_25e584ceb1945db6["broken_canyon"])) {
    level.audio.var_25e584ceb1945db6["broken_canyon"] notify(#"parkour_started");
  }
}

function private function_f08b76b0d0482ca1(var_dafe4dc0a58bbd2c) {}

function function_25b968d1c6dc557d() {}

function private function_7a9777560746fe52(var_dafe4dc0a58bbd2c) {}

function freeway_parkour() {
  level thread function_caf7c5b16de8a56f();
}

function function_caf7c5b16de8a56f() {
  level thread function_d55bc987ca386788(level.audio.radio_data[2]);
}

function function_7aa4f6f25beab23b() {
  wait 2.4;
  snd::play("evt_emt_fake_platform_trigger_shake", self);
}

function private function_e0ca6b4a74be3ac4(var_dafe4dc0a58bbd2c) {}

function function_4032f83a9368c150() {}

function function_3000468f399a5b2d() {
  var_82f5c14df0b74894 = [];
  var_6928e5a46d4d397f = [];
  var_82f5c14df0b74894["intro"] = (-19012, 5981, -1181);
  var_82f5c14df0b74894["crashsite"] = (-42753, 4081, 2547);
  var_82f5c14df0b74894["parkour"] = (-27914, -10907, 1230);
  var_6928e5a46d4d397f["intro"] = "amb_emt_drones_intro_lp";
  var_6928e5a46d4d397f["crashsite"] = "amb_emt_drones_crashsite_lp";
  var_6928e5a46d4d397f["parkour"] = "amb_emt_drones_parkour_lp";

  if(isDefined(level.var_e4f1efa912604b1b)) {
    snd::stop(level.var_e4f1efa912604b1b);
  }

  level.var_e4f1efa912604b1b = [];
  level.var_e4f1efa912604b1b["intro"] = snd::play(var_6928e5a46d4d397f["intro"], var_82f5c14df0b74894["intro"]);
  level.var_e4f1efa912604b1b["crashsite"] = snd::play(var_6928e5a46d4d397f["crashsite"], var_82f5c14df0b74894["crashsite"]);
  level.var_e4f1efa912604b1b["parkour"] = snd::play(var_6928e5a46d4d397f["parkour"], var_82f5c14df0b74894["parkour"]);
  thread function_dcd5d3f72d917943();
}

function function_dcd5d3f72d917943() {
  level utility::flag_wait("flag_void_1_bink_done");

  if(isDefined(level.var_e4f1efa912604b1b)) {
    snd::stop(level.var_e4f1efa912604b1b["intro"]);
    snd::stop(level.var_e4f1efa912604b1b["crashsite"]);
    snd::stop(level.var_e4f1efa912604b1b["parkour"]);
    level.var_e4f1efa912604b1b = undefined;
  }
}

function function_31cb18815c09c6d4() {
  if(isDefined(level.var_e4f1efa912604b1b)) {
    snd::stop(level.var_e4f1efa912604b1b["intro"]);
    snd::stop(level.var_e4f1efa912604b1b["crashsite"]);
    snd::stop(level.var_e4f1efa912604b1b["parkour"]);
    level.var_e4f1efa912604b1b = undefined;
  }
}

function function_ba83f72ce4264ff() {
  var_3ee68c60aa47ad01 = getaiarray();
  level.audio.var_25e584ceb1945db6["drone_wave_1"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["drone_wave_1"] thread function_a005f32d57da9939(var_3ee68c60aa47ad01, "drone_wave_1", "dxx_virgo_coordinated_ext", 3, 7, 3, "wave_2_started");
  utility::flag_wait("flag_toDrone_wave2");
  wait 3;

  if(isstruct(level.audio.var_25e584ceb1945db6["drone_wave_1"])) {
    level.audio.var_25e584ceb1945db6["drone_wave_1"] notify(#"wave_2_started");
  }

  var_9e37f53d04a0e778 = getaiarray();
  level.audio.var_25e584ceb1945db6["drone_wave_2"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["drone_wave_2"] thread function_a005f32d57da9939(var_9e37f53d04a0e778, "drone_wave_2", "dxx_virgo_coordinated_ext", 3, 7, 3, "wave_3_started");
  utility::flag_wait("flag_toDrone_wave3");
  wait 3;

  if(isstruct(level.audio.var_25e584ceb1945db6["drone_wave_2"])) {
    level.audio.var_25e584ceb1945db6["drone_wave_2"] notify(#"wave_3_started");
  }

  var_a7e7e9012f0b22fb = getaiarray();
  level.audio.var_25e584ceb1945db6["drone_wave_3"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["drone_wave_3"] thread function_a005f32d57da9939(var_a7e7e9012f0b22fb, "drone_wave_3", "dxx_virgo_coordinated_ext", 3, 7, 3);
}

function private function_e99ecfd46fd7961e(var_dafe4dc0a58bbd2c) {}

function function_34526ba84e85868a() {}

function function_b871b7a802609553() {
  level utility::flag_wait("flag_drone_hack_done");
  var_efcdebb326f926dc = snd::play("evt_drone_hack_lp", (-42217, 1597, -3648));
  level utility::flag_wait("flag_drone_hacked");
  snd::stop(var_efcdebb326f926dc);
}

function function_24dd5d8313d8c9f9() {
  level utility::flag_wait("flag_hack_wave_01_spawned");
  var_3ee68c60aa47ad01 = getaiarray();
  level.audio.var_25e584ceb1945db6["hack_wave_1"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["hack_wave_1"] thread function_a005f32d57da9939(var_3ee68c60aa47ad01, "hack_wave_1", "dxx_virgo_cradled_soldier_combat_ext", 3, 7, 3, "wave_2_started");
  level utility::flag_wait("flag_hack_wave_02_spawned");

  if(isstruct(level.audio.var_25e584ceb1945db6["hack_wave_1"])) {
    level.audio.var_25e584ceb1945db6["hack_wave_1"] notify(#"wave_2_started");
  }

  var_9e37f53d04a0e778 = getaiarray();
  level.audio.var_25e584ceb1945db6["hack_wave_2"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["hack_wave_2"] thread function_a005f32d57da9939(var_9e37f53d04a0e778, "hack_wave_2", "dxx_virgo_cradled_soldier_combat_ext", 3, 7, 3, "wave_3_started");
  level utility::flag_wait("flag_hack_wave_03_spawned");

  if(isstruct(level.audio.var_25e584ceb1945db6["hack_wave_2"])) {
    level.audio.var_25e584ceb1945db6["hack_wave_2"] notify(#"wave_3_started");
  }

  var_a7e7e9012f0b22fb = getaiarray();
  level.audio.var_25e584ceb1945db6["hack_wave_3"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["hack_wave_3"] thread function_a005f32d57da9939(var_a7e7e9012f0b22fb, "hack_wave_3", "dxx_virgo_cradled_soldier_combat_ext", 3, 7, 3);
}

function private function_7f23d8301ea5708f(var_dafe4dc0a58bbd2c) {}

function function_3a9d9a44ae7adb63() {}

function function_13842d094a190850() {
  level utility::flag_wait("flag_japan_alley_1");
  var_1861e8b54c4ffe58 = getaiarray();
  level.audio.var_25e584ceb1945db6["japan_intro_alley"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["japan_intro_alley"] thread function_a005f32d57da9939(var_1861e8b54c4ffe58, "japan_intro_alley", "dxx_virgo_coordinated_ext", 2, 8, 2, "japan_intro_1_started", 400);
  level utility::flag_wait("flag_japan_intro_enemies_spawned");

  if(isstruct(level.audio.var_25e584ceb1945db6["japan_intro_alley"])) {
    level.audio.var_25e584ceb1945db6["japan_intro_alley"] notify(#"japan_intro_1_started");
  }

  level.audio.var_25e584ceb1945db6["japan_intro_1"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["japan_intro_1"] thread function_a005f32d57da9939(level.var_cbd8c0da2ff9af3c, "japan_intro_1", "dxx_virgo_coordinated_ext", 2, 8, 2, "japan_intro_2_started", 400);
}

function private function_cae1e457be661433(var_dafe4dc0a58bbd2c) {}

function function_9b76a3acdaa4b507() {}

function function_82a021be57ae5af1(flag_name) {
  origin = self.origin;
  var_34a7061e9a951d57 = snd::play("fly_robot_frozen_lp", origin + (0, 0, 50));
  function_dfa407d3b2f0037d(flag_name);
  waitframe();
  snd::play("fly_plr_kill_robot", origin + (0, 0, 50));
  snd::stop(var_34a7061e9a951d57);
  var_34a7061e9a951d57 = undefined;
}

function function_dfa407d3b2f0037d(flag_name) {
  self endon(#"damage");
  self endon(#"death");
  level utility::flag_wait(flag_name);
}

function function_969f050a61ba447c() {
  level utility::flag_wait("flag_japan_fight_combat_start");
  var_2ddaa60f5e88c507 = getaiarray();
  level.audio.var_25e584ceb1945db6["japan_fight_wave_1"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["japan_fight_wave_1"] thread function_a005f32d57da9939(var_2ddaa60f5e88c507, "japan_fight_wave_1", "dxx_virgo_mech_bot_combat_ext", 2, 8, 2, "japan_fight_wave_2_started", 400);
  level utility::flag_wait("flag_garden_wave_1_cleared");

  if(isstruct(level.audio.var_25e584ceb1945db6["japan_fight_wave_1"])) {
    level.audio.var_25e584ceb1945db6["japan_fight_wave_1"] notify(#"japan_fight_wave_2_started");
  }

  var_af4142f0d9533a = getaiarray();
  level.audio.var_25e584ceb1945db6["japan_fight_wave_2"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["japan_fight_wave_2"] thread function_a005f32d57da9939(var_af4142f0d9533a, "japan_fight_wave_2", "dxx_virgo_mech_bot_combat_ext", 2, 8, 2, "japan_fight_wave_3_started", 400);
  level utility::flag_wait("flag_garden_wave_2_cleared");

  if(isstruct(level.audio.var_25e584ceb1945db6["japan_fight_wave_2"])) {
    level.audio.var_25e584ceb1945db6["japan_fight_wave_2"] notify(#"japan_fight_wave_3_started");
  }

  var_714538edd17cc91 = getaiarray();
  level.audio.var_25e584ceb1945db6["japan_fight_wave_3"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["japan_fight_wave_3"] thread function_a005f32d57da9939(var_714538edd17cc91, "japan_fight_wave_3", "dxx_virgo_mech_bot_combat_ext", 2, 8, 2, "japan_fight_wave_4_started", 400);
  level utility::flag_wait("flag_garden_wave_3_cleared");

  if(isstruct(level.audio.var_25e584ceb1945db6["japan_fight_wave_3"])) {
    level.audio.var_25e584ceb1945db6["japan_fight_wave_3"] notify(#"japan_fight_wave_4_started");
  }

  var_3530f283839764b4 = getaiarray();
  level.audio.var_25e584ceb1945db6["japan_fight_wave_4"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["japan_fight_wave_4"] thread function_a005f32d57da9939(var_3530f283839764b4, "japan_fight_wave_4", "dxx_virgo_mech_bot_combat_ext", 2, 8, 2, "flag_garden_wave_4_done", 400);
}

function private function_23334a56d7bd9da7(var_dafe4dc0a58bbd2c) {}

function function_2510a60800e4704f() {
  level thread namespace_a350a26c6d662a6a::function_e86e3be9023f00c9();
  level thread function_23b50e112396fc95();
}

function function_19e874b763c4f223() {
  level thread namespace_a350a26c6d662a6a::function_e86e3be9023f00c9();
  level thread function_23b50e112396fc95();
}

function function_19e873b763c4eff0() {
  level thread namespace_a350a26c6d662a6a::function_e86e3be9023f00c9();
  level thread function_23b50e112396fc95();
}

function function_23b50e112396fc95() {
  if(snd::did_once("virgo_audio::carrier_giant_boss_submix")) {
    return;
  }

  audio_utility::function_f8fa1bfbdb18edb5(level.players, "mp_sat_ob_virgo_giant_boss", 0.1, 1);
  utility::flag_wait("flag_virgo_harper_boss_3");
  audio_utility::function_5b885ff87a1180d4(level.players, "mp_sat_ob_virgo_giant_boss", 1);
}

function function_658f02408d1a0c7c() {
  self playLoopSound("prj_harper_giant_energy_ball_lp");
}

function function_b62b97edcae5f766(stun_duration) {
  var_92b8a27a98e022b2 = stun_duration / 2;
  self setclienttriggeraudiozone("mp_sat_ob_virgo_carrier_scripted_boss_stunned", 0.25);
  self playsoundtoplayer("evt_plr_2d_shockwave_ring_hit_01", self);
  wait var_92b8a27a98e022b2;
  self clearclienttriggeraudiozone(var_92b8a27a98e022b2);
}

function function_619612726bb47e08(originpoint, max_radius, max_speed) {
  max_radius = getdvarfloat(@ "hash_eb0728328b9612a0", max_radius);

  var_ccf9a72ba0ac0132 = max_speed;

  var_ccf9a72ba0ac0132 = getdvarfloat(@ "hash_9ae12f01fd46d8a0", max_speed);

  foreach(player in level.players) {
    if(player::isreallyalive(player) && player.sessionstate == "playing") {
      var_955a679f57c867b3 = distance(originpoint, player.origin);
      var_a25c34876e5bb299 = vectorNormalize(player.origin - originpoint);
      sound_ent = spawn("script_model", originpoint);
      sound_ent setModel("tag_origin");
      player playsoundtoplayer("evt_harper_giant_hand_deck_smash_shockwave_wall", player, sound_ent);
      end_point = originpoint + var_a25c34876e5bb299 * max_radius;
      travel_time = max_radius / var_ccf9a72ba0ac0132;
      sound_ent moveTo(end_point, travel_time);
      sound_ent thread function_8304881221dcdec4(travel_time + 0.5);
    }
  }
}

function function_8304881221dcdec4(time) {
  self endon(#"death");
  wait time;
  self delete();
}

function function_930721c6d3c319f9() {
  snd::play("amb_harper_giant_hit_boat_water_metal_slosh", (42880, 27478, -187));
  snd::play("amb_harper_giant_hit_boat_water_metal_slosh", (39998, 25537, -187));
  snd::play("amb_harper_giant_hit_boat_water_metal_slosh", (43539, 33261, 187));
  snd::play("amb_harper_giant_hit_boat_water_metal_slosh", (38994, 31273, -187));
}

function function_1f7a248ebb88b236(var_dc6a4b4b351da087, flag_end, point) {
  var_303335a17af3a027 = utility::getStruct(var_dc6a4b4b351da087, "targetname");
  var_53b23303ec6fb973 = snd::play("evt_carrier_hack_radar_lp_01", var_303335a17af3a027);
  audio_utility::function_63bf1584c79c055(level.players, "evt_carrier_hack_radar_start_01");
  var_132db6bf9462bd94 = snd::play("evt_carrier_hack_circle_field_lp_01", point.origin + (0, 0, 40));
  audio_utility::function_63bf1584c79c055(level.players, "evt_carrier_hack_radar_start_ui_01");
  level utility::flag_wait(flag_end);
  snd::stop(var_53b23303ec6fb973);
  var_53b23303ec6fb973 = undefined;
  snd::stop(var_132db6bf9462bd94);
  var_132db6bf9462bd94 = undefined;
  audio_utility::function_63bf1584c79c055(level.players, "evt_carrier_hack_radar_ui_complete_01");
}

function function_b704c972d05c20db() {
  if(isDefined(self)) {
    wait 0.1;
    snd::play("evt_carrier_hack_radar_complete_rockets_launch_01", self);
    self waittill(#"death");
    snd::play("evt_carrier_hack_radar_complete_rockets_explo_dist_01", self);
  }
}

function function_d55bc987ca386788(var_b71ef2296c11d14a) {
  while(true) {
    foreach(player in level.players) {
      if(player::isreallyalive(player) && player.sessionstate == "playing") {
        if(distance(player.origin, var_b71ef2296c11d14a.position) < 1000) {
          if(snd::function_542b9fda0c23d8f4() > 2) {
            level thread function_4482cd30668c5dd1(var_b71ef2296c11d14a.position, var_b71ef2296c11d14a.name, var_b71ef2296c11d14a.color);
          }

          for(j = 0; j < var_b71ef2296c11d14a.sounds.size; j++) {
            snd::play(var_b71ef2296c11d14a.sounds[j], var_b71ef2296c11d14a.position);
          }

          return;
        }
      }
    }

    wait 1;
  }
}

function function_4482cd30668c5dd1(position, var_6934ed48417975f9, color) {
  while(true) {
    print3d(position + (0, 0, 64), var_6934ed48417975f9 + "<dev string:x1af>", color, 1, 1, 1, 1);
    print3d(position + (0, 0, 32), "<dev string:x1b7>" + position, color * 0.5, 1, 0.6, 1, 1);

    waitframe();
  }
}

function function_fccab8fa354ccc3c() {
  level utility::flag_wait("flag_carrier_1_spawned");
  var_813ff14d2f458e3 = getaiarray();
  level.audio.var_25e584ceb1945db6["boss_fight_lull_1"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["boss_fight_lull_1"] thread function_a005f32d57da9939(var_813ff14d2f458e3, "boss_fight_lull_1", "dxx_virgo_cradled_soldier_combat_ext", 2, 8, 3, "boss_lull_2");
  level utility::flag_wait("flag_carrier_2_spawned");

  if(isstruct(level.audio.var_25e584ceb1945db6["boss_fight_lull_1"])) {
    level.audio.var_25e584ceb1945db6["boss_fight_lull_1"] notify(#"boss_lull_2");
  }

  var_ec61d2566af40956 = getaiarray();
  level.audio.var_25e584ceb1945db6["boss_fight_lull_2"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["boss_fight_lull_2"] thread function_a005f32d57da9939(var_ec61d2566af40956, "boss_fight_lull_2", "dxx_virgo_cradled_soldier_combat_ext", 2, 8, 3);
}