/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_b1029dbd1504632.gsc
*********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\powerups;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_fa59c197b239aa9a;

function private autoexec __init__system__() {
  system::register(#"hash_5b7983ac243fa626", undefined, undefined, &function_62c2cf69fbe0ffdd);
}

function private function_62c2cf69fbe0ffdd() {
  if(!getdvarint(@ "hash_bb9c6e9d56b8b577", 0)) {
    return;
  }

  level._effect["mantis_gp_celebrate"] = loadfxasset("vfx_present_box_opening");
  zm_quest::register_quest_step(#"hash_5b7983ac243fa626", #"spawn_flag", &function_742efcee435b833e, &function_9aa95442cfca8695);
  zm_quest::register_quest_step(#"hash_5b7983ac243fa626", #"spawn_powerup", &function_46c5ce48d2be7608, &function_6e18c4a47bb14131);
  zm_quest::register_quest_step(#"hash_5b7983ac243fa626", #"loop_execution", &function_a8edf4125dbf5588, &function_24267c24be7d2f78);
  level utility::flag_wait("begin_round_logic");
  zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_5b7983ac243fa626");
  level callback::add("on_round_start", &on_round_start);
}

function function_742efcee435b833e(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");

  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level.var_6ce62f2b0df3936b = zm_utility::get_round_number();
  level.var_175baa9544e54d14 = utility::getStructArray("hole_pos", "script_noteworthy");
  var_72867871174a6345 = utility::array_random(level.var_175baa9544e54d14);
  level.var_fb8c01164b4a4046 = spawnscriptable("zm_sat_mantis_golf_powerup_ee_flag", var_72867871174a6345.origin, var_72867871174a6345.angles);
  level.var_1f7d298f60bf90ae = utility::getStruct(var_72867871174a6345.target, "targetname");
  level.var_403ad8b73c6c23d6 = getscriptablearray("golf_powerup_ball", "targetname");
  level.var_4c8e3d5901f5285b = utility::getStructArray("ball_pos", "script_noteworthy");
  function_ba80e0b5c5168875(level.var_403ad8b73c6c23d6);
  level thread function_ec67274eb79b31ef();
  level function_14c689c1c4345178();
  level waittill(#"hash_2da5ecdec7c15fa1");
}

function function_9aa95442cfca8695(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level.var_175baa9544e54d14 = utility::getStructArray("hole_pos", "script_noteworthy");
    var_72867871174a6345 = utility::array_random(level.var_175baa9544e54d14);
    level.var_fb8c01164b4a4046 = spawnscriptable("zm_sat_mantis_golf_powerup_ee_flag", var_72867871174a6345.origin, var_72867871174a6345.angles);
    level.var_fb8c01164b4a4046 setscriptablepartstate("base", "hide");
    level.var_1f7d298f60bf90ae = utility::getStruct(var_72867871174a6345.target, "targetname");
    level.var_403ad8b73c6c23d6 = getscriptablearray("golf_powerup_ball", "targetname");
    level.var_4c8e3d5901f5285b = utility::getStructArray("ball_pos", "script_noteworthy");
    function_ba80e0b5c5168875(level.var_403ad8b73c6c23d6);
  }
}

function function_ba80e0b5c5168875(balls) {
  if(!balls || !level.var_4c8e3d5901f5285b) {
    return;
  }

  var_45f0fcc53ed6ae58 = arrayrandomize(level.var_4c8e3d5901f5285b);

  foreach(ball in balls) {
    foreach(loc in var_45f0fcc53ed6ae58) {
      ball.origin = loc.origin;
      var_45f0fcc53ed6ae58 = arrayremove(var_45f0fcc53ed6ae58, loc);
      break;
    }
  }
}

function function_46c5ce48d2be7608(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");

  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  function_786da0d62c3d914c();
}

function function_6e18c4a47bb14131(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    if(zm_quest::function_73720cdf21c3cfd7(#"hash_5b7983ac243fa626", #"hash_1fe17efd2fcf810e")) {
      level.var_6ce62f2b0df3936b = zm_quest::function_73720cdf21c3cfd7(#"hash_5b7983ac243fa626", #"hash_1fe17efd2fcf810e");
    }
  }
}

function function_786da0d62c3d914c() {
  level.var_fb8c01164b4a4046 setscriptablepartstate("base", "hide");
  level.var_6ce62f2b0df3936b = zm_utility::get_round_number();
  zm_quest::function_4eefe6de31f5ddab(#"hash_5b7983ac243fa626", #"hash_1fe17efd2fcf810e", level.var_6ce62f2b0df3936b);
  playFX(level._effect["mantis_gp_celebrate"], level.var_1f7d298f60bf90ae.origin);
  playsoundatpos(level.var_1f7d298f60bf90ae.origin + (0, 0, 15), #"hash_997c14386d048ea8");
  wait 0.5;

  if(level.var_aef99ecd3ab9268a.hitcount == 1) {
    level powerups::powerup_drop("bonus_points_team", level.var_1f7d298f60bf90ae.origin + (32, 0, 32), undefined, undefined, "quest");
    level powerups::powerup_drop("insta_kill", level.var_1f7d298f60bf90ae.origin + (0, 32, 32), undefined, undefined, "quest");
    level powerups::powerup_drop("full_armor", level.var_1f7d298f60bf90ae.origin + (32, 32, 32), undefined, undefined, "quest");
    play_vo();
    return;
  }

  level powerups::powerup_drop("bonus_points_team", level.var_1f7d298f60bf90ae.origin + (32, 0, 32), undefined, undefined, "quest");
}

function play_vo() {
  if(level.var_4610ccbe85182a62 || !isDefined(level.var_aef99ecd3ab9268a.var_b6a5243ab32ae3d5)) {
    return;
  }

  wait 1;
  var_db75d3de862ce072 = level.var_aef99ecd3ab9268a.var_b6a5243ab32ae3d5 zm_vo::function_8c1a12974bd11f01(#"hash_ae3077c95d1c4245", #"bc_flavor_player_positive");

  if(var_db75d3de862ce072) {
    level.var_4610ccbe85182a62 = 1;
  }
}

function function_a8edf4125dbf5588(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");

  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  while(true) {
    level waittill(#"hash_2da5ecdec7c15fa1");
    function_786da0d62c3d914c();
  }
}

function function_24267c24be7d2f78(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level.var_fb8c01164b4a4046 setscriptablepartstate("base", "hide");
  }
}

function on_round_start(params) {
  if(!isDefined(level.var_6ce62f2b0df3936b)) {
    return;
  }

  current_round = zm_utility::get_round_number();

  if(current_round - level.var_6ce62f2b0df3936b == 5) {
    var_d5c9266919f2d68 = function_59cd731a4c48b848();

    if(var_d5c9266919f2d68) {
      level.var_6ce62f2b0df3936b++;
      return;
    }

    var_72867871174a6345 = utility::array_random(level.var_175baa9544e54d14);
    level.var_fb8c01164b4a4046.origin = var_72867871174a6345.origin;
    level.var_fb8c01164b4a4046 setscriptablepartstate("base", "show");
    level.var_1f7d298f60bf90ae = utility::getStruct(var_72867871174a6345.target, "targetname");
    function_ba80e0b5c5168875(level.var_403ad8b73c6c23d6);
    level.var_6ce62f2b0df3936b = current_round;
    level thread function_ec67274eb79b31ef();
    level function_14c689c1c4345178();
  }
}

function function_59cd731a4c48b848() {
  foreach(player in level.players) {
    if(distancesquared(player.origin, level.var_1f7d298f60bf90ae.origin) < 250000) {
      return true;
    }
  }

  return false;
}

function function_ec67274eb79b31ef() {
  level endon(#"game_ended");

  while(true) {
    foreach(ball in level.var_403ad8b73c6c23d6) {
      if(distancesquared(ball.origin, level.var_1f7d298f60bf90ae.origin) < 9) {
        level notify(#"hash_2da5ecdec7c15fa1");
        level.var_aef99ecd3ab9268a = ball;

        foreach(player in level.players) {
          if(distancesquared(player.origin, level.var_1f7d298f60bf90ae.origin) < 90000) {
            player playsoundtoplayer("evt_ee_complete_success_stinger", player);
          }
        }

        return;
      }
    }

    var_9c39bfc2688c4ae5 = getaiarrayinradius(level.var_1f7d298f60bf90ae.origin, 350, "team_two_hundred");

    foreach(zombie in var_9c39bfc2688c4ae5) {
      zombie.forceannihilate = 1;
    }

    wait 0.1;
  }
}

function function_14c689c1c4345178() {
  foreach(ball in level.var_403ad8b73c6c23d6) {
    ball.hitcount = 0;
    ball thread function_904640f0f24b2595();
  }
}

function function_904640f0f24b2595() {
  self notify(#"hash_39473635ce13a46");
  self endon(#"hash_39473635ce13a46");
  level endon(#"game_ended");
  level endon(#"hash_2da5ecdec7c15fa1");

  while(self.hitcount < 2) {
    self waittill(#"damage", damage, attacker);
    self.var_b6a5243ab32ae3d5 = attacker;
    self.hitcount++;
    wait 0.3;
  }
}