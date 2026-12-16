/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5cdea9fec9d024f8.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis_quest_mq.gsc;
#using script_4382611bb6bbf2a0;
#using scripts\mp\zm\systems\zm_music.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_6f62bde560f47748;

function function_91333c41fcf08041() {
  if(!isDefined(level.var_fced6cea364a9934)) {
    level.var_fced6cea364a9934 = spawnStruct();
  }

  if(!isDefined(level.var_fced6cea364a9934.var_d7471cf7f600bf44)) {
    level.var_fced6cea364a9934.var_d7471cf7f600bf44 = utility::getStruct("hopscotch_start_pos", "targetname");
  }

  if(!isDefined(level.var_fced6cea364a9934.var_fa795a9c34416db2)) {
    level.var_fced6cea364a9934.var_fa795a9c34416db2 = utility::getStruct("hopscotch_center", "targetname");
  }

  level.var_fced6cea364a9934.interaction = zm_quest::function_91f9590e98d57ff6(level.var_fced6cea364a9934.var_d7471cf7f600bf44.origin, &function_e6401affb97a31fd, &function_3105a533c1dba21);
  level.var_fced6cea364a9934.sbl = spawnscriptable(level.var_fced6cea364a9934.var_d7471cf7f600bf44.script_noteworthy, level.var_fced6cea364a9934.var_d7471cf7f600bf44.origin, level.var_fced6cea364a9934.var_d7471cf7f600bf44.angles);
  level.var_fced6cea364a9934.sbl utility::function_7c10ea82c1e305b8("base", "play");
  function_6354ff37229896d7();

  function_802388fa3789fd79();
}

function function_802388fa3789fd79() {
  level endon(#"game_ended");
  level endon(#"hash_8bca792c7256f74a");

  while(true) {
    if(isDefined(level.var_fced6cea364a9934.var_1548893898ff5418)) {
      foreach(var_6271e36734e22cd3 in level.var_fced6cea364a9934.var_1548893898ff5418) {
        level thread utility::draw_circle(var_6271e36734e22cd3.center, 10, (1, 0, 0), 1, 0, 100);
      }
    }

    waitframe();
  }
}

function function_e76515b906525ba7() {
  level endon(#"game_ended");
  level endon(#"hash_9f746bc43c0d3767");

  while(true) {
    foreach(var_8733a09fe114dda8 in level.var_fced6cea364a9934.var_1548893898ff5418) {
      level thread function_6996ff7fb25c9b41(var_8733a09fe114dda8.center, 37.5);
      print3d(var_8733a09fe114dda8.center, string(var_8733a09fe114dda8.index), (1, 0, 0), 1, 0.3, 50, 1);
      waitframe();
    }

    wait 1;
  }
}

function function_6996ff7fb25c9b41(var_8733a09fe114dda8, var_23db0ba90da1297c) {
  v_forward = anglesToForward(level.var_fced6cea364a9934.var_fa795a9c34416db2.angles);
  var_1797ef2d4e032c54 = anglestoleft(level.var_fced6cea364a9934.var_fa795a9c34416db2.angles);
  v_right = anglestoright(level.var_fced6cea364a9934.var_fa795a9c34416db2.angles);
  vector1 = var_8733a09fe114dda8 + v_forward * var_23db0ba90da1297c + v_right * var_23db0ba90da1297c;
  vector2 = var_8733a09fe114dda8 + v_forward * var_23db0ba90da1297c + var_1797ef2d4e032c54 * var_23db0ba90da1297c;
  vector3 = var_8733a09fe114dda8 - v_forward * var_23db0ba90da1297c + var_1797ef2d4e032c54 * var_23db0ba90da1297c;
  var_581ea6790791c7c7 = var_8733a09fe114dda8 - v_forward * var_23db0ba90da1297c + v_right * var_23db0ba90da1297c;
  level thread utility::draw_line_for_time(vector1, vector2, 1, 0, 0, 50, "<dev string:x24>");
  level thread utility::draw_line_for_time(vector2, vector3, 1, 0, 0, 50, "<dev string:x24>");
  level thread utility::draw_line_for_time(var_581ea6790791c7c7, vector3, 1, 0, 0, 50, "<dev string:x24>");
  level thread utility::draw_line_for_time(vector1, var_581ea6790791c7c7, 1, 0, 0, 50, "<dev string:x24>");
}

function function_6354ff37229896d7() {
  if(isDefined(level.var_fced6cea364a9934.var_1548893898ff5418)) {
    return;
  }

  if(!isDefined(level.var_fced6cea364a9934.var_1548893898ff5418)) {
    level.var_fced6cea364a9934.var_1548893898ff5418 = [];
  }

  var_1548893898ff5418 = level.var_fced6cea364a9934.var_1548893898ff5418;
  v_forward = anglesToForward(level.var_fced6cea364a9934.var_fa795a9c34416db2.angles);
  var_1797ef2d4e032c54 = anglestoleft(level.var_fced6cea364a9934.var_fa795a9c34416db2.angles);
  v_right = anglestoright(level.var_fced6cea364a9934.var_fa795a9c34416db2.angles);

  for(i = 1; i <= 12; i++) {
    if(!isDefined(level.var_fced6cea364a9934.var_1548893898ff5418[i])) {
      level.var_fced6cea364a9934.var_1548893898ff5418[i] = spawnStruct();
    }

    if(i == 1) {
      var_1548893898ff5418[i].center = level.var_fced6cea364a9934.var_fa795a9c34416db2.origin + v_forward * 75 * (i - 1);
    } else if(i == 12) {
      var_1548893898ff5418[i].center = level.var_fced6cea364a9934.var_fa795a9c34416db2.origin + v_forward * 75 * int(i / 2);
    } else if(i % 2 == 0) {
      var_1548893898ff5418[i].center = level.var_fced6cea364a9934.var_fa795a9c34416db2.origin + v_forward * 75 * int(i / 2) + var_1797ef2d4e032c54 * 37.5;
    } else if(i % 2 == 1) {
      var_1548893898ff5418[i].center = level.var_fced6cea364a9934.var_fa795a9c34416db2.origin + v_forward * 75 * int(i / 2) + v_right * 37.5;
    }

    var_1548893898ff5418[i].index = i;
  }
}

function function_3105a533c1dba21(instance, player) {
  if(!zm_quest::function_f98968f17772726c() || player function_6765b0d058b35abf() != 1 || !zm_quest::function_b0a5181ebe7bb905() || player.var_e39ecdb6e8092826) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  return {
    #icon: "ui_icon_zm_ping_work_bench", #buttoncallout: &"zm_sat_mantis/maintis_minigame_btn", #description: &"zm_sat_mantis/maintis_minigame_des", #title: &"zm_sat_mantis/maintis_minigame_tile", #type: "HINT_BUTTON"};
}

function function_e6401affb97a31fd(player) {
  if(!zm_quest::function_f98968f17772726c()) {
    return;
  }

  if(player function_6765b0d058b35abf() != 1) {
    return;
  }

  if(player.var_e39ecdb6e8092826) {
    return;
  }

  level.var_fced6cea364a9934.activator = player;

  if(!level.var_fced6cea364a9934.var_4f05c713178aed7f) {
    level.var_fced6cea364a9934.var_4f05c713178aed7f = 1;
    player thread zm_vo::function_8c1a12974bd11f01(#"start_hopscotch", #"bc_flavor_player_positive");
  }

  level utility::flag_set("progressing_mini_games");
  namespace_2d09656773c0c203::function_4ef47d3c5c627fb6();
  level thread function_4f622d83ac4bd7f3(player);
}

function function_4f622d83ac4bd7f3(player) {
  if(utility::issharedfuncdefined(#"hash_35a8a38414b22d5", #"disable")) {
    utility::callsharedfunc(#"hash_35a8a38414b22d5", #"disable");
  }

  level val::set("tasks_hopscotch", "task_logic_activate", 0);
  level.var_fced6cea364a9934.interaction zm_quest::function_9170db4686f796e2();
  level.var_fced6cea364a9934.var_ca2d0ce0b3113291 = spawnscriptable("sat_zm_sat_scriptable_mantis_mq_child_game_sound", level.var_fced6cea364a9934.var_fa795a9c34416db2.origin);
  level notify(#"hash_8bca792c7256f74a");
  level thread namespace_3a4065374e79757b::function_c2dc5fbb02fcae3a("hop_game_music", ["zone_street_3_p", "zone_street_4_p", "zone_street_6_p", "zone_street_1_p"], #"hash_45407f5a18fefe7");

  if(player getcamerathirdperson()) {
    player.var_1ce3a5123b8daa9d = 1;
  } else {
    player.var_1ce3a5123b8daa9d = 0;
    player setcamerathirdperson(1);
  }

  player val::set("hopscotch_active", "allow_toggle_third_person", 0);
  level thread function_69af76e7678a2c30();
  level.var_fced6cea364a9934.navobstacle = createnavbadplacebybounds((76566, -31870, -124), (250, 75, 0), (0, 135, 0));

  level thread function_e76515b906525ba7();

  player val::set("hopscotch_active", "ignoreme", 1);

  if(isDefined(level.var_fced6cea364a9934.sbl)) {
    level.var_fced6cea364a9934.sbl freescriptable();
  }

  level.var_fced6cea364a9934.var_ca2d0ce0b3113291 utility::function_7c10ea82c1e305b8("laughter_sound", "playing");
  player thread function_f0c45cd0a1e81afc();
  level thread function_a6ceafa168d51b9e();
  level thread function_c68281967309573(player);
  level thread function_566b7c9c9f9b536f(player);
}

function function_566b7c9c9f9b536f(player) {
  level endon(#"game_ended");
  level waittill(#"hash_9f746bc43c0d3767", b_success);
  level thread namespace_3a4065374e79757b::function_e9fd14ede793ef0d("hop_game_music");
  level.var_fced6cea364a9934.var_ca2d0ce0b3113291 freescriptable();

  if(!b_success) {
    if(!level.var_fced6cea364a9934.var_6f783d42b80c3b4b) {
      level.var_fced6cea364a9934.var_6f783d42b80c3b4b = 1;
      level utility::delaythread(0.5, &zm_quest::function_d5ef98341fd6a057, [#"hash_bcbc98e533ed8e8b", #"hash_bcbc99e533ed903e", #"hash_bcbc9ae533ed91f1"]);
    }
  }

  if(isDefined(level.var_fced6cea364a9934.var_908d337ab4e37f2e)) {
    level.var_fced6cea364a9934.var_908d337ab4e37f2e delete();
  }

  if(utility::issharedfuncdefined(#"hash_35a8a38414b22d5", #"enable")) {
    utility::callsharedfunc(#"hash_35a8a38414b22d5", #"enable");
  }

  if(level.var_fced6cea364a9934.navobstacle) {
    destroynavobstacle(level.var_fced6cea364a9934.navobstacle);
  }

  if(!isDefined(player)) {
    return;
  }

  player utility::delaythread(2, &val::reset, "hopscotch_active", "ignoreme");
  level val::reset("tasks_hopscotch", "task_logic_activate");
  player val::reset("hopscotch_active", "allow_toggle_third_person");

  if(!player.var_1ce3a5123b8daa9d) {
    if(player.disable_third_person_toggle) {
      if(player.var_e39ecdb6e8092826 && player.var_601e02a7a3cf108f) {
        player.var_601e02a7a3cf108f.var_5828aa3111d7fa78 = 0;
      }
    } else {
      player setcamerathirdperson(0);
    }
  }

  player.var_1ce3a5123b8daa9d = undefined;
}

function function_a6ceafa168d51b9e() {
  level endon(#"game_ended");
  level endon(#"hash_9f746bc43c0d3767");
  wait 120;
  level notify(#"hash_9f746bc43c0d3767", 0);
}

function function_c68281967309573(player) {
  level endon(#"game_ended");
  level endon(#"hash_9f746bc43c0d3767");

  if(!isDefined(level.var_fced6cea364a9934.var_1548893898ff5418)) {
    return;
  }

  level.var_fced6cea364a9934.var_73453026cc0d5e49 = level.var_fced6cea364a9934.var_1548893898ff5418.size;

  if(isDefined(level.var_fced6cea364a9934.var_908d337ab4e37f2e)) {
    level.var_fced6cea364a9934.var_908d337ab4e37f2e delete();
  }

  level.var_fced6cea364a9934.var_8b22718377607e46 = gettime();

  while(true) {
    if(isDefined(player)) {
      player playRumbleOnEntity("damage_light");
    }

    var_3ca0b5660abea2a0 = level.var_fced6cea364a9934.var_1548893898ff5418[level.var_fced6cea364a9934.var_73453026cc0d5e49].center;
    level.var_fced6cea364a9934.var_908d337ab4e37f2e = utility::spawn_model("tag_origin", var_3ca0b5660abea2a0, (0, 45, 0));
    playFXOnTag(level._effect["hopscotch_bad_cell"], level.var_fced6cea364a9934.var_908d337ab4e37f2e, "tag_origin");
    wait 1;
    stopFXOnTag(level._effect["hopscotch_bad_cell"], level.var_fced6cea364a9934.var_908d337ab4e37f2e, "tag_origin");
    level.var_fced6cea364a9934.var_908d337ab4e37f2e delete();

    if(level.var_fced6cea364a9934.var_73453026cc0d5e49 == 1) {
      level.var_fced6cea364a9934.var_73453026cc0d5e49 = level.var_fced6cea364a9934.var_1548893898ff5418.size;
    }

    level.var_fced6cea364a9934.var_73453026cc0d5e49--;
    level.var_fced6cea364a9934.var_8b22718377607e46 = gettime();
  }
}

function function_f0c45cd0a1e81afc() {
  level endon(#"game_ended");
  level endon(#"hash_9f746bc43c0d3767");
  self endon(#"death_or_disconnect");
  var_f15d6fca52776008 = function_6765b0d058b35abf();
  self.var_a982f5f9bfb8cad4 = 0;
  var_a95527904ce5e02f = 0;

  while(true) {
    if(!self.var_a982f5f9bfb8cad4) {
      var_ea7532e1a9196547 = function_6765b0d058b35abf();

      if(var_ea7532e1a9196547 != -1 && var_ea7532e1a9196547 == 1) {
        self.var_a982f5f9bfb8cad4 = 1;
        var_f15d6fca52776008 = 1;

        iprintlnbold("<dev string:x2f>");
      }

      waitframe();
      continue;
    } else {
      var_1d9b95212777dc32 = function_6765b0d058b35abf();

      if(var_1d9b95212777dc32 == -1) {
        iprintlnbold("<dev string:x44>" + var_1d9b95212777dc32);

        level notify(#"hash_9f746bc43c0d3767", 0);
        break;
      }

      if(var_1d9b95212777dc32 == level.var_fced6cea364a9934.var_73453026cc0d5e49 && self isonground()) {
        var_f3a87081845b3c3e = utility::time_has_passed(level.var_fced6cea364a9934.var_8b22718377607e46, 0.5);

        if(var_f3a87081845b3c3e) {
          iprintlnbold("<dev string:x44>" + var_1d9b95212777dc32);

          level notify(#"hash_9f746bc43c0d3767", 0);
          break;
        }
      }
    }

    if(self isjumping()) {
      while(!self isonground()) {
        waitframe();
      }

      var_ea7532e1a9196547 = function_6765b0d058b35abf();

      if(var_ea7532e1a9196547 != var_f15d6fca52776008) {
        if(abs(var_ea7532e1a9196547 - var_f15d6fca52776008) == 1 && function_10f1d9f658b65c31(var_a95527904ce5e02f, var_ea7532e1a9196547, var_f15d6fca52776008)) {
          var_f15d6fca52776008 = var_ea7532e1a9196547;

          iprintlnbold("<dev string:x5a>" + var_ea7532e1a9196547);

          if(var_ea7532e1a9196547 == 1 && var_a95527904ce5e02f) {
            iprintlnbold("<dev string:x63>");

            level notify(#"hash_9f746bc43c0d3767", 1);
            break;
          }

          if(var_ea7532e1a9196547 == 12) {
            var_a95527904ce5e02f = 1;
          }
        } else {
          iprintlnbold("<dev string:x44>" + var_ea7532e1a9196547);

          level notify(#"hash_9f746bc43c0d3767", 0);
          break;
        }
      }
    } else if(var_ea7532e1a9196547 != function_6765b0d058b35abf()) {
      iprintlnbold("<dev string:x7c>" + function_6765b0d058b35abf());

      level notify(#"hash_9f746bc43c0d3767", 0);
      break;
    }

    wait 0.1;
  }
}

function function_10f1d9f658b65c31(var_a95527904ce5e02f, var_ea7532e1a9196547, var_f15d6fca52776008) {
  if(var_a95527904ce5e02f) {
    return (var_f15d6fca52776008 > var_ea7532e1a9196547);
  }

  return var_f15d6fca52776008 < var_ea7532e1a9196547;
}

function function_6765b0d058b35abf() {
  foreach(var_1548893898ff5418 in level.var_fced6cea364a9934.var_1548893898ff5418) {
    if(namespace_3424894d82205bda::function_cd0ac729c8f775e1(self.origin, var_1548893898ff5418.center, 37.5, level.var_fced6cea364a9934.var_fa795a9c34416db2.angles[1])) {
      return var_1548893898ff5418.index;
    }
  }

  return -1;
}

function function_69af76e7678a2c30() {
  level endon(#"game_ended");
  a_zombies = getaiarrayinradius((76566, -31870, -124), 150, "team_two_hundred");

  foreach(zombie in a_zombies) {
    zombie thread zombie_knockdown::function_6fc167d4a3590991((76566, -31870, -124), 300);
    waitframe();
  }
}