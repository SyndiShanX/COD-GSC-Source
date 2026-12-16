/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_619bc0ac92f3b09f.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\utility\audio_utility.gsc;
#using scripts\mp\gamescore;
#using scripts\mp\gametypes\br_public;

#namespace namespace_71a804cd43aa58d9;

function br_circle_music(circleindex, circletotal, var_2687aca5dc3c5f0e) {
  level endon(#"game_ended");

  if(!isDefined(var_2687aca5dc3c5f0e)) {
    var_2687aca5dc3c5f0e = 0.05;
  }

  assert(isnumber(circleindex));
  assert(isnumber(circletotal));

  if(isstruct(level.br_circle)) {
    if(isnumber(level.br_circle.var_5250f41412e1fb53) && level.br_circle.var_5250f41412e1fb53 == circleindex) {
      return;
    } else {
      level.br_circle.var_5250f41412e1fb53 = circleindex;
    }
  }

  var_3379f9556c1b34a7 = int(circletotal - 1);
  var_642cc23c551931e6 = var_3379f9556c1b34a7 / 3;
  var_588f2cc8afa138a1 = int(floor(var_642cc23c551931e6));
  var_aae9e9363c9ab326 = int(var_588f2cc8afa138a1 * 3);
  var_4228de8e1ee38763 = int(max(0, var_3379f9556c1b34a7 - var_aae9e9363c9ab326));
  lowindex = int(var_588f2cc8afa138a1) - 1;
  medindex = int(var_588f2cc8afa138a1 * 2 + var_4228de8e1ee38763) - 1;
  highindex = int(var_588f2cc8afa138a1 * 3);
  finalindex = int(max(1, circletotal - 1));
  waittime = max(0.05, var_2687aca5dc3c5f0e);
  wait waittime;
  br_circle_state = "";
  br_circle_state_classic = "";

  if(circleindex <= lowindex) {
    br_circle_state = audio_utility::function_d4d265f3dcd0a13c("br_ring_low");
    br_circle_state_classic = audio_utility::function_d4d265f3dcd0a13c("br_ring_low_classic");
  } else if(circleindex <= medindex) {
    br_circle_state = audio_utility::function_d4d265f3dcd0a13c("br_ring_med");
    br_circle_state_classic = audio_utility::function_d4d265f3dcd0a13c("br_ring_med_classic");
  } else if(circleindex <= highindex) {
    br_circle_state = audio_utility::function_d4d265f3dcd0a13c("br_ring_high");
    br_circle_state_classic = audio_utility::function_d4d265f3dcd0a13c("br_ring_high_classic");
  } else if(circleindex == finalindex) {
    br_circle_state = audio_utility::function_d4d265f3dcd0a13c("br_ring_final");
    br_circle_state_classic = audio_utility::function_d4d265f3dcd0a13c("br_ring_final_classic");
  }

  players = function_8d3db877aaccbd2e();
  exfil_players = [];

  foreach(player in players) {
    if(isPlayer(player) && player.var_d91b23b8f5ff99d6) {
      exfil_players[exfil_players.size] = player;
    }
  }

  players = arrayremove(players, exfil_players);
  audio_utility::function_6a0ed3b9fb942369(players, br_circle_state, undefined, undefined, br_circle_state_classic);

  if(circleindex != finalindex) {
    wait 30;
    audio_utility::function_6a0ed3b9fb942369(players, "", undefined, "wartracks");
  }
}

function function_8d3db877aaccbd2e(players = level.players) {
  br_players = [];

  if(isarray(players)) {
    foreach(player in players) {
      var_6dcaff7a6b1fdf18 = player namespace_9d8e359c3b1041e5::isplayerinorgoingtogulagsharedfunc();

      if(isPlayer(player) && !isagent(player) && !isbot(player) && !var_6dcaff7a6b1fdf18) {
        br_players[br_players.size] = player;
      }
    }
  }

  return br_players;
}

function plunder_thirtypercent_music() {
  level endon(#"hash_c4a3e7c6737a489e");

  if(level.thirtypercent_music == 1) {
    return;
  }

  if(br_public::function_379fb7b09f4ef13e()) {
    return;
  }

  level notify(#"hash_94e235a6ed948fda");
  var_e4c68ae2811b7cbe = game["music"]["plunder_tenpercent"].size;
  tracknum = randomint(var_e4c68ae2811b7cbe);
  setmusicstate(game["music"]["plunder_tenpercent"][tracknum]);
  level.thirtypercent_music = 1;
}

function plunder_fiftypercent_music(team) {
  level endon(#"hash_8d52a506c3923ef2");

  if(level.fiftypercent_music == 1) {
    return;
  }

  if(br_public::function_379fb7b09f4ef13e()) {
    return;
  }

  var_e4c68ae2811b7cbe = game["music"]["plunder_thirtypercent"].size;
  tracknum = randomint(var_e4c68ae2811b7cbe);
  setmusicstate(game["music"]["plunder_thirtypercent"][tracknum]);
  level.fiftypercent_music = 1;
  level notify(#"hash_c4a3e7c6737a489e");
}

function plunder_seventyfivepercent_music(team) {
  level endon(#"hash_fae709abc94cf42b");

  if(level.seventyfivepercent_music == 1) {
    return;
  }

  if(br_public::function_379fb7b09f4ef13e()) {
    return;
  }

  var_e4c68ae2811b7cbe = game["music"]["plunder_fiftypercent"].size;
  tracknum = randomint(var_e4c68ae2811b7cbe);
  setmusicstate(game["music"]["plunder_fiftypercent"][tracknum]);
  level.seventyfivepercent_music = 1;
  level notify(#"hash_8d52a506c3923ef2");
}

function plunder_ninetypercent_music(team) {
  if(level.ninetypercent_music == 1) {
    return;
  }

  if(br_public::function_379fb7b09f4ef13e()) {
    return;
  }

  var_e4c68ae2811b7cbe = game["music"]["plunder_seventyfivepercent"].size;
  tracknum = randomint(var_e4c68ae2811b7cbe);
  setmusicstate(game["music"]["plunder_seventyfivepercent"][tracknum]);
  level.ninetypercent_music = 1;
  level notify(#"hash_fae709abc94cf42b");
}

function plunder_overtime_music() {
  if(level.overtime_music == 1) {
    return;
  }

  if(br_public::function_379fb7b09f4ef13e()) {
    return;
  }

  var_e4c68ae2811b7cbe = game["music"]["plunder_ninetypercent"].size;
  tracknum = randomint(var_e4c68ae2811b7cbe);
  setmusicstate(game["music"]["plunder_ninetypercent"][tracknum]);
  level.overtime_music = 1;
}

function plunder_endgame_music() {
  if(isDefined(level.endmusicplayed)) {
    return;
  }

  game["music"]["payback_lose"] = [];
  game["music"]["payback_lose"][game["music"]["payback_lose"].size] = "mp_lose_1";
  game["music"]["payback_lose"][game["music"]["payback_lose"].size] = "mp_draw_1";
  game["music"]["payback_lose"][game["music"]["payback_lose"].size] = "mp_lose_2";
  game["music"]["payback_lose"][game["music"]["payback_lose"].size] = "mp_draw_1";
  game["music"]["payback_win"] = [];
  game["music"]["payback_win"][game["music"]["payback_win"].size] = "mp_win_1";
  game["music"]["payback_win"][game["music"]["payback_win"].size] = "mp_win_2";
  placements = gamescore::getteamscoreplacements();
  level.endmusicplayed = 1;

  foreach(player in level.players) {
    placement = placements[player.team];

    if(placement <= 10) {
      payback_win = audio_utility::function_d4d265f3dcd0a13c("payback_win");
      player setplayermusicstate(payback_win);
    } else {
      payback_lose = audio_utility::function_d4d265f3dcd0a13c("payback_lose");
      player setplayermusicstate(payback_lose);
    }

    player setsoundsubmix("mp_matchend_music", 2);
    player enableplayerbreathsystem(0);
  }
}

function function_5fe360849893c300() {
  if(level.overtime_music) {
    return;
  }

  setmusicstate(game["music"]["plunder_bonustime_long"][0]);
  level.overtime_music = 1;
}

function function_ddacd2c9bc24f87e() {
  if(!isDefined(self.warp_music)) {
    self.warp_music = 1;
    self setplayermusicstate("iw9_mp_dmz_biobunker_enter");
  }
}