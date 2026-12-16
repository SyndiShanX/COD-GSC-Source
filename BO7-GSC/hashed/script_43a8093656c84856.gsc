/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_43a8093656c84856.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_2aa77b5f4dfc2051;
#using script_49e4a4c208f44b76;
#using script_7c5632db7555b4f5;
#using script_df8c162c8d4de02;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\gamescore;

#namespace music_br;

function init() {
  level.nosuspensemusic = 1;
  musicbank_utility::function_237aede9267c8f53();
  utility::registersharedfunc(#"br", #"hash_6273eabc6f3c9c58", &function_cf834448db92f66a);
  callback::add(#"player_connect", &onplayerconnect);
}

function onplayerconnect(params) {
  if(!isbrgamemode()) {
    return;
  }

  musicpack = self getplayerdata("common", "commonCustomization", "musicbox");
  self.musicpack = musicpack;
  musicbank_utility::function_c5abc550e9f75f30();
}

function private function_2f8bab071e3e576a() {}

function function_b470fe57c3fc9749(players = level.players) {
  br_players = [];

  if(isarray(players)) {
    foreach(player in players) {
      var_6dcaff7a6b1fdf18 = player namespace_9d8e359c3b1041e5::isplayerinorgoingtogulagsharedfunc();
      var_48eb0d752fcb7698 = istrue(player.var_d91b23b8f5ff99d6);
      var_9e12fbacf0be5b04 = istrue(player.brwinnerscircle);

      if(isPlayer(player) && !isagent(player) && !isbot(player) && !var_6dcaff7a6b1fdf18 && !var_48eb0d752fcb7698 && !var_9e12fbacf0be5b04) {
        br_players[br_players.size] = player;
      }
    }
  } else {
    assertmsg("<dev string:x24>" + "<dev string:x40>");
  }

  return br_players;
}

function private function_4f9a6ca901f77293() {}

function function_1a27a248097165ef(players) {
  assert(isarray(players), "<dev string:x63>" + "<dev string:x40>");

  if(game_utility::getgametype() == "dmz") {
    return;
  }

  var_9c9d641855dc3666 = 9;
  map_name = game_utility::getmapname();

  if(isstring(map_name) && isstartstr(map_name, "mp_wz2_sierra")) {
    var_9c9d641855dc3666 = 13;
  }

  if(level.matchcountdowntime > var_9c9d641855dc3666) {
    waittime = level.matchcountdowntime - var_9c9d641855dc3666;
    wait waittime;
    musicbank_utility::function_5aca66c390aa347d(players, #"br_lobby_outro");
    audio_utility::function_f8fa1bfbdb18edb5(players, "mp_br_lobby_fade", 8);
    return;
  }

  println("<dev string:x7f>" + level.matchcountdowntime);
}

function function_af7220102b36ae29(players) {
  assert(isarray(players), "<dev string:xae>" + "<dev string:x40>");
  musicbank_utility::function_4f253fd35ec68cbc(players);
  musicbank_utility::function_5aca66c390aa347d(players, #"br_infil");
}

function function_68293509b7c0bc7(player) {
  assert(isPlayer(player), "<dev string:xc7>" + "<dev string:xdf>");
  musicbank_utility::function_5aca66c390aa347d(player, #"br_infil_jump");
  player.jump_music = 1;
}

function function_cf834448db92f66a(player) {
  assert(isPlayer(player), "<dev string:x101>" + "<dev string:xdf>");

  if(player.jump_music == 1) {
    var_25948400f7a49343 = 0;
    map_name = game_utility::getmapname();

    if(isstring(map_name) && isstartstr(map_name, "mp_wz2_sierra")) {
      var_25948400f7a49343 = 1;
    }

    if(var_25948400f7a49343) {
      musicbank_utility::function_5aca66c390aa347d(player, #"hash_6d4b3da162a10905");
    }

    player.jump_music = 0;
  }
}

function function_a7fb040e884f8833(players) {
  assert(isarray(players), "<dev string:x122>" + "<dev string:x40>");
  musicbank_utility::function_5aca66c390aa347d(players, #"br_exfil");
}

function function_7373b0c330e6519(player) {
  assert(isPlayer(player), "<dev string:x13b>" + "<dev string:xdf>");
  musicbank_utility::function_5aca66c390aa347d(player, #"br_gulag_intro");
}

function function_4a82360c26e13c11(player) {
  assert(isPlayer(player), "<dev string:x154>" + "<dev string:xdf>");
  musicbank_utility::function_5aca66c390aa347d(player, #"br_gulag_win");
}

function function_f9d258715af63e80(player) {
  assert(isPlayer(player), "<dev string:x16b>" + "<dev string:xdf>");
  musicbank_utility::function_5aca66c390aa347d(player, #"br_gulag_lose");
}

function function_9b0c03ce19bdfe20(player) {
  assert(isPlayer(player), "<dev string:x183>" + "<dev string:xdf>");
  musicbank_utility::function_5aca66c390aa347d(player, #"br_gulag_outro");
}

function function_800a641abdbdca63(var_8395dd679d4e4d89) {
  if(isxhash(var_8395dd679d4e4d89) && var_8395dd679d4e4d89 != #"") {
    players = function_b470fe57c3fc9749();
    audio_utility::function_6a0ed3b9fb942369(players, "", undefined, "wartracks");
    waitframe();
    waitframe();
    musicbank_utility::function_5aca66c390aa347d(players, var_8395dd679d4e4d89);
  }
}

function function_fe87426d6e01e1a5(circleindex, circletotal, delaytime) {
  level endon(#"game_ended");

  if(!isDefined(delaytime)) {
    delaytime = 0.05;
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
  highindex = int(var_588f2cc8afa138a1 * 3) - 1;
  finalindex = int(max(1, circletotal - 1));
  waittime = max(0.05, delaytime);
  wait waittime;
  var_8395dd679d4e4d89 = #"";

  if(circleindex <= lowindex) {
    var_8395dd679d4e4d89 = #"hash_d64c9546b620ee00";
  } else if(circleindex <= medindex) {
    var_8395dd679d4e4d89 = #"hash_dde6cb46ba22f73c";
  } else if(circleindex <= highindex) {
    var_8395dd679d4e4d89 = #"hash_8b6a5104def94c22";
  } else if(circleindex == finalindex) {
    function_800a641abdbdca63(#"hash_8b6a5104def94c22");

    while(!level.circleclosing) {
      waitframe();
    }

    var_8395dd679d4e4d89 = #"hash_5ed131eea5532c56";
  }

  function_800a641abdbdca63(var_8395dd679d4e4d89);
}

function function_3f8afb44656937d7(player) {
  assert(isPlayer(player), "<dev string:x19c>" + "<dev string:xdf>");
  musicbank_utility::function_5aca66c390aa347d(player, #"br_winners_circle");
}

function function_f3392105d8ec1ad2(player) {
  assert(isPlayer(player), "<dev string:x1bd>" + "<dev string:xdf>");
  musicbank_utility::function_4f253fd35ec68cbc(player);
}

function private function_ec975b83e077a8c3() {}

function function_80eb8d35f2f8013() {
  players = function_b470fe57c3fc9749(level.players);
  utility::delaythread(0.8, &musicbank_utility::function_5aca66c390aa347d, players, #"hash_6887fc81455ca1a3");
}

function function_93cd8f6274d9a5fe() {
  players = function_b470fe57c3fc9749(level.players);
  musicbank_utility::function_5aca66c390aa347d(players, #"hash_7867526b5db5120e");
}

function function_f0d88829286f07de() {
  players = function_b470fe57c3fc9749(level.players);
  musicbank_utility::function_5aca66c390aa347d(players, #"hash_3c2feeca8e78b16e");
}

function function_736c3fc77a5028e9() {
  players = function_b470fe57c3fc9749(level.players);
  musicbank_utility::function_5aca66c390aa347d(players, #"hash_ec267930b0560bb9");
}

function function_eed73b628c03adc1() {
  players = function_b470fe57c3fc9749(level.players);
  musicbank_utility::function_5aca66c390aa347d(players, #"br_cq_exfil");
}

function function_202a2c9c7f440549() {
  players = function_b470fe57c3fc9749(level.players);
  musicbank_utility::function_5aca66c390aa347d(players, #"hash_f6d042774d9cae83");
}

function private function_26d421c8b830cacd() {}

function function_a690c87bd8c0197f(player) {
  assert(isPlayer(player), "<dev string:x1dc>" + "<dev string:xdf>");
  musicbank_utility::function_5aca66c390aa347d(player, #"br_sv_exfil_loop");
}

function function_e037ff88764c5c4d(player) {
  assert(isPlayer(player), "<dev string:x204>" + "<dev string:xdf>");
  musicbank_utility::function_5aca66c390aa347d(player, #"br_sv_exfil_abort");
}

function function_1a1e8952968743f4(player) {
  assert(isPlayer(player), "<dev string:x22d>" + "<dev string:xdf>");
  musicbank_utility::function_5aca66c390aa347d(player, #"br_sv_exfil_success");
}

function private function_74bd7e84b6dca84c() {}

function function_62cd7abed575c794(total, wincost) {
  if(br_public::function_379fb7b09f4ef13e()) {
    return;
  }

  level notify(#"hash_94e235a6ed948fda");

  if(total >= wincost * level.plundermusicfourth) {
    thread function_2ea5d76018c5d51b();
    return;
  }

  if(total >= wincost * level.plundermusicthird) {
    thread function_e75e63359a6b1a86();
    return;
  }

  if(total >= wincost * level.plundermusicsecond) {
    thread function_78b8e843dfcf5f42();
    return;
  }

  if(total >= wincost * level.plundermusicfirst) {
    thread function_26146b107077245e();
  }
}

function function_26146b107077245e() {
  level endon(#"hash_c4a3e7c6737a489e");

  if(level.thirtypercent_music == 1) {
    return;
  }

  musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_2425f3ab2bc6b621");
  level.thirtypercent_music = 1;
}

function function_78b8e843dfcf5f42() {
  level endon(#"hash_8d52a506c3923ef2");

  if(level.fiftypercent_music == 1) {
    return;
  }

  musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_349a09c86d78f90e");
  level.fiftypercent_music = 1;
  level notify(#"hash_c4a3e7c6737a489e");
}

function function_e75e63359a6b1a86(team) {
  level endon(#"hash_fae709abc94cf42b");

  if(level.seventyfivepercent_music == 1) {
    return;
  }

  musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_570f24c907bf1052");
  level.seventyfivepercent_music = 1;
  level notify(#"hash_8d52a506c3923ef2");
}

function function_2ea5d76018c5d51b(team) {
  if(level.ninetypercent_music == 1) {
    return;
  }

  musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_660c3f1f3cfc8036");
  level.ninetypercent_music = 1;
  level notify(#"hash_fae709abc94cf42b");
}

function function_2b95e02fa518a0cb() {
  if(level.overtime_music == 1) {
    return;
  }

  musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_281de56a319f5f69");
  level.overtime_music = 1;
}

function function_7bb770e8a850621e() {
  if(isDefined(level.endmusicplayed)) {
    return;
  }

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