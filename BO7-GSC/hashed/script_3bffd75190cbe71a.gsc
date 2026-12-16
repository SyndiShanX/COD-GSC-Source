/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3bffd75190cbe71a.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using script_24f7ed44210ca8cc;
#using scripts\mp\utility\audio_utility.gsc;
#using scripts\ob\systems\region_difficulty_manager.gsc;
#using scripts\ob\ob_skill_select.gsc;
#using script_6c127c3e52a25f42;
#using scripts\common\callbacks;
#using scripts\common\chyron;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\scene;
#using scripts\common\scripted_widgets;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\coop;
#using scripts\mp\flags;
#using scripts\mp\outofbounds;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\squad_utility;
#using scripts\mp\utility\teams;
#using scripts\ob\systems\ob_laststand;
#using scripts\ob\systems\weapons\ob_damage;

#namespace namespace_d09a185ed4e90d62;

function private autoexec __init__system__() {
  system::register(#"hash_fcc76f75f48aadae", undefined, undefined, &post_main);
}

function private post_main() {
  if(level.var_bb86f77304f193c4.var_3d6368d667a0a3df) {
    level.var_1885dec6f8399bd0 = &init;
  }
}

function init() {
  namespace_f2445a4de17ee25::function_316cb76449f3acf7("skydive_protection", &function_875afa1ed9526daf);
  utility::registersharedfunc(#"ob_infil", #"hash_516c884e13c5892d", &function_37b81b745b4903ee);
  level.var_99540244ff335aea = getdvarint(@ "hash_2fe0283b419ff08a", 0);
  function_a59564178de1b75a();
  callback::add(#"hash_cef9136f9b434dc1", &function_d014195f691dae8);

  if(level.var_99540244ff335aea) {
    function_87c7e25bfa2eabc3("<dev string:x24>");

    level.prematchperiodend = 0;
    function_f9e8a3609dfb0d34();
    level notify(#"matchstarttimer_done");
    return;
  }

  function_5a5b625aaa92f33a();

  audio_utility::snd_transient_load("mp_sat_ob_infil");
  setomnvar("ui_mp_extended_load_screen", 1);
  level.var_8afd2d97bc4003e4 = 1;
  level.var_c57ff57d8b66d391 = 1;
  level.var_6e16ed2f1c707b6b = undefined;
  introcinematic = undefined;
  level.var_c25edcdc503d44d4 = 0;
  introtime = 0;
  level.var_5fa98923ab3e7005 = (56000, -120000, -28000);
  level.var_7b88dfbdb5d8d5c0 = getEnt("infil_cargo_interior", #targetname);

  if(level.var_7b88dfbdb5d8d5c0) {
    level.var_5fa98923ab3e7005 = level.var_7b88dfbdb5d8d5c0.origin;
    level.var_7b88dfbdb5d8d5c0.animname = "Plane Interior";
  }

  if(function_1ff84f2b845961f7(level.gametypebundle.infilscene)) {
    var_2284df034cd69342 = {
      #angles: (0, 0, 0), #origin: level.var_5fa98923ab3e7005
    };
    var_2284df034cd69342 scene::set_scriptbundle(level.gametypebundle.infilscene);
    var_a14e24fc894d696d = function_bfc7f0203dd8156b(var_2284df034cd69342);
    var_cf544f3201022156 = {
      #duration: var_a14e24fc894d696d, #root: var_2284df034cd69342
    };
    level.var_c25edcdc503d44d4 = var_a14e24fc894d696d;
    var_2c0d6ddc00a463a3 = undefined;

    if(function_1ff84f2b845961f7(level.gametypebundle.var_f73f75bc18095713)) {
      var_811965ac224fd0ff = {
        #angles: (0, 0, 0), #origin: level.var_5fa98923ab3e7005
      };
      var_811965ac224fd0ff scene::set_scriptbundle(level.gametypebundle.var_f73f75bc18095713);
      var_11a0df937060c8f6 = function_bfc7f0203dd8156b(var_811965ac224fd0ff);
      var_2c0d6ddc00a463a3 = {
        #duration: var_11a0df937060c8f6, #root: var_811965ac224fd0ff
      };

      if(var_11a0df937060c8f6 < level.var_c25edcdc503d44d4) {
        level.var_c25edcdc503d44d4 = var_11a0df937060c8f6;
      }
    }

    level.var_6e16ed2f1c707b6b = {
      #var_78eed15048ee5e9: var_2c0d6ddc00a463a3, #squad: var_cf544f3201022156
    };
    introtime = level.var_c25edcdc503d44d4 + 1;
  }

  level.var_700dd5df08919387 = undefined;
  level.var_51624f48ee0fe809 = 0;

  if(level.gametypebundle.infilcinematic) {
    level.var_700dd5df08919387 = level.gametypebundle.infilcinematic;
    level.var_51624f48ee0fe809 = 7.2;
  }

  var_6dc0e7c0c75875b2 = !isDefined(level.var_6e16ed2f1c707b6b) && !level.var_bb86f77304f193c4.var_173f965a054b098a;

  if(var_6dc0e7c0c75875b2) {
    level.var_99540244ff335aea = 1;

    function_87c7e25bfa2eabc3("<dev string:x33>");
  }

  if(!level.var_99540244ff335aea) {
    function_6b45b717e316b78a();
    callback::add(#"player_connect", &on_player_connect);
  }

  level.prematchperiod = getdvarint(@ "scr_game_graceperiod", 60);
  level.prematchperiodend = getdvarint(@ "hash_7061556e5a6fcbc7", 15);
  level.matchcountdowntime = level.prematchperiodend;
  var_6308f62086d3f2fc = getdvarint(@ "hash_569988245b912ed1", level.prematchperiod);
  level.var_6734264e64ccfc94 = gettime() + var_6308f62086d3f2fc * 1000;
  level.var_c2271683e2743ad5 = getdvarint(@ "hash_d6c6f27e2890ab87", 3);
  level.var_d41f84f9409d4b15 = getdvarfloat(@ "hash_39ea6191970eb227", 45);
  level.var_65957518390e3d2a = &function_1850a9749b8a371a;
  flags::gameflagset("infil_setup_complete");
  flags::gameflagwait("prematch_started");
  level notify(#"matchstarttimer_done");
  flags::gameflagset("infil_started");

  function_87c7e25bfa2eabc3("<dev string:x50>");

  if(level.var_99540244ff335aea) {
    setomnvar("ui_mp_extended_load_screen", 0);

    foreach(player in level.players) {
      function_7b86a57d161f7a4e(player);
      player utility::ent_flag_set("ob_infil_boots_on_ground");
      thread game_utility::fadetoblackforplayerkeepui(player, 0, 0.1);
    }

    level.prematchperiodend = 0;
    function_f9e8a3609dfb0d34();
    return;
  }

  setomnvar("ui_mp_extended_load_screen", 0);
  callback::callback("on_ob_infil_start_music");
  level thread function_c1a3ec8341ceb045(level.var_6e16ed2f1c707b6b);
}

function function_1850a9749b8a371a() {
  if(!isDefined(level.var_c588fd68c410d1bb)) {
    level.var_c588fd68c410d1bb = gettime();
  }

  lobbysize = function_e2939bfa2e5a9527();

  if(level.players.size < lobbysize) {
    level.var_c588fd68c410d1bb = gettime();
    return 0;
  }

  streamcomplete = 0;
  var_7b38f4d9571e2c83 = level.var_c588fd68c410d1bb + utility::function_4b74c15943231980(level.var_d41f84f9409d4b15);

  if(gettime() > var_7b38f4d9571e2c83) {
    return 1;
  }

  var_33b79c2de07ec7e9 = level.var_c588fd68c410d1bb + utility::function_4b74c15943231980(level.var_c2271683e2743ad5);

  if(gettime() < var_33b79c2de07ec7e9) {
    return 0;
  }

  if(level.players.size > 0) {
    streamcomplete = 1;

    foreach(team in level.teamnamelist) {
      players = teams::getteamdata(team, "players");

      foreach(player in players) {
        if(!player.pers["streamSyncComplete"] || player.model == "" || !player ispredictedstreamposready() || !player isadditionalstreamposready()) {
          streamcomplete = 0;
          break;
        }
      }

      if(!streamcomplete) {
        break;
      }
    }
  }

  return streamcomplete;
}

function private function_67fa9741f1134e09(players, var_3f2c1303dc415cc7, var_54a5f2e566ae5e83, var_58bb242dbcd8b7e1, var_b483ba80eff709a7) {
  var_9751566d86d61a5e = getdvarint(@ "hash_3dda3394b75e1428", 1);

  if(var_9751566d86d61a5e) {
    function_9c5605d761757fd1("doInfilWithScene_clientSquadAvatars players", players);
  }

  squadplayers = [];
  var_9c88df13e06e565 = [];
  level thread function_25c8d45c0442064b(level.var_5fa98923ab3e7005, var_54a5f2e566ae5e83 + (var_b483ba80eff709a7 ?? 0) + 5);
  callback::callback("on_ob_infil_start_music");

  foreach(idx, player in players) {
    if(!isDefined(player)) {
      continue;
    }

    function_3214823f1c456b68("Sky infil for player[" + player.name + "].");
    squadmembers = player squad_utility::getsquadmembers();
    squadsize = max(1, squadmembers.size ?? 0);
    teamname = player.team ?? "fallback";
    squadid = player.sessionsquadid ?? idx;
    var_c356c00922324d17 = function_a85b42d0fa11d5f9(teamname, squadid);
    player.var_ce1ab1bdca3ff24 = function_7d6d4303a13c5843(var_c356c00922324d17, player);
    player thread function_f89c6bf83e2c5a0d();

    if(squadsize == 1 && isDefined(var_3f2c1303dc415cc7.var_78eed15048ee5e9)) {
      var_9c88df13e06e565[var_9c88df13e06e565.size] = player;
    } else {
      squadplayers[squadplayers.size] = player;
    }

    player utility::player_prestream_assets("entity", squadmembers, undefined, var_b483ba80eff709a7 ?? 5);
    player utility::player_prestream_camera(level.var_5fa98923ab3e7005, var_b483ba80eff709a7 ?? 5);
  }

  if(isDefined(var_58bb242dbcd8b7e1) && var_b483ba80eff709a7 > 0) {
    thread function_22c21c6206c6cef5(players, var_58bb242dbcd8b7e1, var_b483ba80eff709a7);
    wait max(var_b483ba80eff709a7 - 2, 0);
  }

  audio_utility::function_63bf1584c79c055(players, "scn_sat_ob_infil");

  if(squadplayers.size > 0) {
    thread function_b16a3ae64f363de8(squadplayers, var_3f2c1303dc415cc7.squad);
  }

  if(var_9c88df13e06e565.size > 0) {
    thread function_b16a3ae64f363de8(var_9c88df13e06e565, var_3f2c1303dc415cc7.var_78eed15048ee5e9);
  }

  wait var_54a5f2e566ae5e83;
  players = function_5713d46873b29625(players);

  foreach(player in players) {
    function_4506b2420317e728(player, player.var_ce1ab1bdca3ff24.position, player.var_ce1ab1bdca3ff24.angles);
    player.var_ce1ab1bdca3ff24 = undefined;
  }
}

function private function_ef48fd015d3132e(players) {
  var_9751566d86d61a5e = getdvarint(@ "hash_3dda3394b75e1428", 1);

  if(var_9751566d86d61a5e) {
    function_9c5605d761757fd1("doGroundInfilWithNoIGC players", players);
  }

  foreach(idx, player in players) {
    if(!isDefined(player)) {
      continue;
    }

    function_3214823f1c456b68("Ground infil for player[" + player.name + "].");
    teamname = player.team ?? "fallback";
    squadid = player.sessionsquadid ?? idx;
    var_c356c00922324d17 = function_a85b42d0fa11d5f9(teamname, squadid);
    playerspawn = function_7d6d4303a13c5843(var_c356c00922324d17, player);
    function_18d5de1bbad61183(player, playerspawn.position, playerspawn.angles);
  }
}

function private function_6b45b717e316b78a() {
  level.var_24dbb734902c37c2 = [];
  level.var_e2c7cb31dd509c86 = [];
}

function private function_a614fe3f01f8258b(player) {
  if(level.var_bb86f77304f193c4.var_46535b1d85e8cbad) {
    coop::function_367a5824a0d5edd4(player);
  }

  if(function_e04b9b9876d8d7af(player)) {
    function_3214823f1c456b68("Player[" + player.name + "] queued for ground infil.");
    level.var_e2c7cb31dd509c86[level.var_e2c7cb31dd509c86.size] = player;
    level notify(#"hash_806ef1002c4612e2");
    return;
  }

  function_3214823f1c456b68("Player[" + player.name + "] queued for sky infil.");
  level.var_24dbb734902c37c2[level.var_24dbb734902c37c2.size] = player;
  level notify(#"hash_b410ecc0684e25a8");
}

function private function_238c8d697915235a() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  function_3214823f1c456b68("Begin load watcher for Player[" + self.name + "].");

  if(!isbot(self)) {
    utility::ent_flag_wait("squad_play_begin");
  }

  function_3214823f1c456b68("Player[" + self.name + "] finished loading.");
  self.var_e7aa9a9a4adfd15b = 1;
  self.var_3cd24ac08444fb5a = gettime();
}

function private function_8e9060f9cb6c5c35(player) {
  return player.var_e7aa9a9a4adfd15b == 1;
}

function private function_b6dfa011b9620a1a(player) {
  if(!function_8e9060f9cb6c5c35(player)) {
    return false;
  }

  if(!isbot(self)) {
    maxwaittime = player.var_3cd24ac08444fb5a + 10000;

    if(gettime() > maxwaittime) {
      return true;
    }
  }

  var_1305154d75d10c36 = 1;
  squadmates = player squad_utility::getsquadmembers();

  foreach(squadmate in squadmates) {
    if(!function_8e9060f9cb6c5c35(squadmate)) {
      var_1305154d75d10c36 = 0;
      break;
    }
  }

  if(!var_1305154d75d10c36) {
    return false;
  }

  return true;
}

function private function_c1a3ec8341ceb045(var_3f2c1303dc415cc7) {
  level endon(#"game_ended");

  if(isDefined(var_3f2c1303dc415cc7)) {
    thread function_686a5257e8aa2988(var_3f2c1303dc415cc7);
  } else {
    assert(level.var_bb86f77304f193c4.var_173f965a054b098a, "<dev string:x62>");
  }

  thread function_83fa4ab483f7fbb0();
}

function private function_686a5257e8aa2988(var_3f2c1303dc415cc7) {
  level endon(#"game_ended");
  function_3214823f1c456b68("Sky infil thread begin.");
  assert(isDefined(var_3f2c1303dc415cc7.squad), "<dev string:x9f>");

  if(isDefined(var_3f2c1303dc415cc7.var_78eed15048ee5e9.duration)) {
    var_2984f96335003694 = max(var_3f2c1303dc415cc7.squad.duration, var_3f2c1303dc415cc7.var_78eed15048ee5e9.duration);
    var_1fa029215b9c5f24 = min(var_3f2c1303dc415cc7.squad.duration, var_3f2c1303dc415cc7.var_78eed15048ee5e9.duration);
  } else {
    var_2984f96335003694 = var_3f2c1303dc415cc7.squad.duration;
    var_1fa029215b9c5f24 = var_3f2c1303dc415cc7.squad.duration;
  }

  var_3580162c6292e94b = var_2984f96335003694 + level.var_51624f48ee0fe809 + 1;
  var_5ea5de8e13e3508e = 1;

  while(true) {
    if(level.var_24dbb734902c37c2.size == 0) {
      function_3214823f1c456b68("No players for sky ifil. Waiting for players.");
      level waittill(#"hash_b410ecc0684e25a8");
      function_3214823f1c456b68("Players queued for sky infil.");
    }

    var_5810b36739e82ed = [];

    foreach(player in level.var_24dbb734902c37c2) {
      if(!isDefined(player)) {
        continue;
      }

      if(!function_b6dfa011b9620a1a(player)) {
        function_87c7e25bfa2eabc3("<dev string:xba>" + player.name + "<dev string:xc2>");

        continue;
      }

      function_3214823f1c456b68("Player[" + player.name + "] ready for sky infil.");
      var_5810b36739e82ed[var_5810b36739e82ed.size] = player;
    }

    foreach(var_b1c4a8fbb5b20426 in var_5810b36739e82ed) {
      level.var_24dbb734902c37c2 = arrayremove(level.var_24dbb734902c37c2, var_b1c4a8fbb5b20426);
    }

    level.var_226b527667b07458 = 1;

    foreach(player in var_5810b36739e82ed) {
      thread game_utility::fadetoblackforplayerkeepui(player, 1, 0.5);
    }

    if(var_5810b36739e82ed.size > 0) {
      wait 0.5;
    }

    var_9751566d86d61a5e = getdvarint(@ "hash_3dda3394b75e1428", 1) && var_5810b36739e82ed.size > 0;

    if(var_9751566d86d61a5e) {
      function_9c5605d761757fd1("Sky infil ready players pre-JIP", var_5810b36739e82ed);
    }

    function_b226066162b642bc(var_5810b36739e82ed);
    waitframe();
    var_5810b36739e82ed = function_68b638709b384e6b(var_5810b36739e82ed);

    if(var_9751566d86d61a5e) {
      function_9c5605d761757fd1("Sky infil ready players post-JIP", var_5810b36739e82ed);
    }

    var_e342953a499c7986 = var_5810b36739e82ed.size > 0;

    if(var_e342953a499c7986) {
      if(level.var_2af5eff9670c77a5) {
        level thread function_20297fff807fedbb(var_5810b36739e82ed);
        wait var_5ea5de8e13e3508e;
      } else {
        level thread function_67fa9741f1134e09(var_5810b36739e82ed, var_3f2c1303dc415cc7, var_1fa029215b9c5f24, level.var_700dd5df08919387, level.var_51624f48ee0fe809);
        wait var_3580162c6292e94b;
      }
    } else {
      wait var_5ea5de8e13e3508e;
    }

    if(!level.infilcompleted && var_e342953a499c7986) {
      function_f9e8a3609dfb0d34();
    }

    level.var_226b527667b07458 = undefined;
    level notify(#"hash_f9776a108e4c938e");
  }
}

function private function_83fa4ab483f7fbb0(var_3f2c1303dc415cc7) {
  level endon(#"game_ended");
  function_3214823f1c456b68("Ground infil thread begin.");

  while(true) {
    if(level.var_e2c7cb31dd509c86.size == 0) {
      function_3214823f1c456b68("No players for ground ifil. Waiting for players.");
      level waittill(#"hash_806ef1002c4612e2");
      function_3214823f1c456b68("Players queued for ground infil.");
    }

    var_5810b36739e82ed = [];

    foreach(player in level.var_e2c7cb31dd509c86) {
      if(!isDefined(player)) {
        continue;
      }

      if(!function_b6dfa011b9620a1a(player)) {
        function_87c7e25bfa2eabc3("<dev string:xba>" + player.name + "<dev string:xdd>");

        continue;
      }

      function_3214823f1c456b68("Player[" + player.name + "] ready for ground infil.");
      var_5810b36739e82ed[var_5810b36739e82ed.size] = player;
    }

    foreach(var_b1c4a8fbb5b20426 in var_5810b36739e82ed) {
      level.var_e2c7cb31dd509c86 = arrayremove(level.var_e2c7cb31dd509c86, var_b1c4a8fbb5b20426);
    }

    var_9751566d86d61a5e = getdvarint(@ "hash_3dda3394b75e1428", 1) && var_5810b36739e82ed.size > 0;

    if(var_9751566d86d61a5e) {
      function_9c5605d761757fd1("Ground infil ready players pre-JIP", var_5810b36739e82ed);
    }

    function_b226066162b642bc(var_5810b36739e82ed);
    var_5810b36739e82ed = function_68b638709b384e6b(var_5810b36739e82ed);

    if(var_9751566d86d61a5e) {
      function_9c5605d761757fd1("Ground infil ready players post-JIP", var_5810b36739e82ed);
    }

    if(var_5810b36739e82ed.size > 0) {
      level thread function_ef48fd015d3132e(var_5810b36739e82ed);

      if(!level.infilcompleted) {
        function_f9e8a3609dfb0d34();
      }
    }

    waitframe();
  }
}

function private function_68b638709b384e6b(var_5810b36739e82ed) {
  if(var_5810b36739e82ed.size == 0) {
    return var_5810b36739e82ed;
  }

  if(gettime() < level.var_6734264e64ccfc94 || getdvarint(@ "hash_a961217fdcc1b273", 1) == 0) {
    return var_5810b36739e82ed;
  }

  var_8c12447d7bcd696d = [];

  foreach(player in var_5810b36739e82ed) {
    if(!player.var_eb49e78dc0dd2e96) {
      continue;
    }

    squadmates = player squad_utility::getsquadmembers(undefined, 1);

    foreach(squadmate in squadmates) {
      if(squadmate == player || !isalive(squadmate) || !squadmate.var_4a59d674db96c66a || squadmate.sessionstate != "playing" || squadmate.disconnecting || squadmate.oob) {
        continue;
      }

      var_262e9fd903da565d = {
        #squadmate: squadmate, #player: player
      };
      var_8c12447d7bcd696d[var_8c12447d7bcd696d.size] = var_262e9fd903da565d;
      break;
    }
  }

  foreach(var_262e9fd903da565d in var_8c12447d7bcd696d) {
    player = var_262e9fd903da565d.player;
    var_5810b36739e82ed = arrayremove(var_5810b36739e82ed, player);
    thread function_58fd859ecf6db684(player, var_262e9fd903da565d.squadmate);
  }

  return var_5810b36739e82ed;
}

function private function_58fd859ecf6db684(var_7b9ebbc7ad4addd3, squadmate) {
  level endon(#"game_ended");
  var_7b9ebbc7ad4addd3 endon(#"disconnect");

  if(function_e04b9b9876d8d7af(var_7b9ebbc7ad4addd3)) {
    function_3214823f1c456b68("Player[" + var_7b9ebbc7ad4addd3.name + "] started join-in-progress ground infil on squadmate[" + squadmate.name + "].");
    var_34a64143880e4f30 = var_7b9ebbc7ad4addd3[[level.var_9a7facf0cbad27fd]](squadmate);

    if(var_34a64143880e4f30.success) {
      spawnorigin = var_34a64143880e4f30.origin;

      if(isPlayer(squadmate)) {
        spawnangles = squadmate getplayerangles(1);
      }
    } else {
      var_c356c00922324d17 = function_a85b42d0fa11d5f9(var_7b9ebbc7ad4addd3.team, var_7b9ebbc7ad4addd3.sessionsquadid);
      playerspawn = function_7d6d4303a13c5843(var_c356c00922324d17, var_7b9ebbc7ad4addd3);
      spawnorigin = playerspawn.position;
      spawnangles = playerspawn.angles;
    }

    function_18d5de1bbad61183(var_7b9ebbc7ad4addd3, spawnorigin, spawnangles);
    return;
  }

  function_3214823f1c456b68("Player[" + var_7b9ebbc7ad4addd3.name + "] started join-in-progress sky infil on squadmate[" + squadmate.name + "].");
  var_7b9ebbc7ad4addd3 setplayerangles(squadmate getplayerangles(1));
  thread game_utility::fadetoblackforplayerkeepui(var_7b9ebbc7ad4addd3, 0, 1);
  function_7b86a57d161f7a4e(var_7b9ebbc7ad4addd3);
  function_37b81b745b4903ee(var_7b9ebbc7ad4addd3, squadmate getorigin(), 1);
}

function private function_20297fff807fedbb(players) {
  var_9751566d86d61a5e = getdvarint(@ "hash_3dda3394b75e1428", 1);

  if(var_9751566d86d61a5e) {
    function_9c5605d761757fd1("DoSkyInfilOutsideOfInfilPeriod players", players);
  }

  foreach(player in players) {
    function_3214823f1c456b68("Player[" + player.name + "] started sky infil after infil period ended.");
    var_c356c00922324d17 = function_a85b42d0fa11d5f9(player.team, player.sessionsquadid);
    playerspawn = function_7d6d4303a13c5843(var_c356c00922324d17, player);
    thread function_4506b2420317e728(player, playerspawn.position, playerspawn.angles);
  }
}

function private function_c4f84aa6be2cb910() {
  level endon(#"game_ended");

  if(level.var_2af5eff9670c77a5) {
    return;
  }

  if(level.var_226b527667b07458) {
    level waittill(#"hash_f9776a108e4c938e");
  }

  audio_utility::snd_transient_unload("mp_sat_ob_infil");

  if(!level.var_5bfcb984d60bccb6 && function_cb3f113c9a5d56f7("mp_infil_ob_sat_avalon_endgame_tr")) {
    unloadinfiltransient("mp_infil_ob_sat_avalon_endgame_tr");
  }

  level.var_2af5eff9670c77a5 = 1;
  function_3214823f1c456b68("Infil period ended. Infil transient unloaded.");
}

function private function_b226066162b642bc(players) {
  foreach(player in players) {
    if(level.var_bb86f77304f193c4.var_46535b1d85e8cbad) {
      coop::function_c3c78f0c69cbacc5(player);
    }

    player notify(#"pre_infil_complete");
  }
}

function private function_b00b1f8d068ea963(propent, var_b2db4670db316177, players, var_67cfce767370223e) {
  propent function_3ce65e6c3056261f(var_b2db4670db316177, %"fullbody_usmc_ar_br_infil", "body_usmc_ar_br_infil", var_67cfce767370223e);

  foreach(player in players) {
    squadsize = max(1, squad_utility::getsquadsize(player));

    if(squadsize <= var_b2db4670db316177) {
      propent hidefromplayer(player);
    }
  }
}

function private function_b16a3ae64f363de8(players, scene) {
  level endon(#"game_ended");

  foreach(player in players) {
    thread game_utility::fadetoblackforplayerkeepui(player, 0, 0);
    player thread function_364629d11638608d(max(scene.duration - 0.6, 0), 0.5, 0.2, 0.5);
    player function_a565dafac620d68e(%"hw_sat_lm_avalon_ob_cine");
  }

  existingentities = arraycopy(players);
  sceneroot = {
    #angles: scene.root.angles, #origin: scene.root.origin
  };
  sceneroot scene::init(existingentities, undefined, scene.root.script_scenescriptbundle);
  sceneroot scene::function_b95eab90f9ebc981(players);
  sceneentities = sceneroot scene::get_entities();

  foreach(entity in sceneentities) {
    entity hide();

    foreach(player in players) {
      entity showtoplayer(player);
    }
  }

  for(var_b2db4670db316177 = 0; var_b2db4670db316177 < 4; var_b2db4670db316177++) {
    var_620a3a715c02221d = sceneroot scene::get_entity("Player " + var_b2db4670db316177 + 1);

    if(isDefined(var_620a3a715c02221d)) {
      function_b00b1f8d068ea963(var_620a3a715c02221d, var_b2db4670db316177, players, 0);
    }

    var_40d82d1fdbbbcba8 = sceneroot scene::get_entity("Player Male " + var_b2db4670db316177 + 1);

    if(isDefined(var_40d82d1fdbbbcba8)) {
      function_b00b1f8d068ea963(var_40d82d1fdbbbcba8, var_b2db4670db316177, players, 1);
    }

    var_acfcf5bfe3bb3cd1 = sceneroot scene::get_entity("Player Female " + var_b2db4670db316177 + 1);

    if(isDefined(var_acfcf5bfe3bb3cd1)) {
      function_b00b1f8d068ea963(var_acfcf5bfe3bb3cd1, var_b2db4670db316177, players, 2);
    }

    var_170e1061149ecb86 = sceneroot scene::get_entity("Pod " + var_b2db4670db316177 + 1);

    if(isDefined(var_170e1061149ecb86)) {
      foreach(player in players) {
        squadsize = max(1, squad_utility::getsquadsize(player));

        if(squadsize <= var_b2db4670db316177) {
          var_170e1061149ecb86 hidefromplayer(player);
        }
      }
    }

    var_10da192d3692dc2c = sceneroot scene::get_entity("Static Pod " + var_b2db4670db316177 + 1);

    if(isDefined(var_10da192d3692dc2c)) {
      tagname = "tag_tube_0" + var_b2db4670db316177 + 1;

      if(isDefined(level.var_7b88dfbdb5d8d5c0) && level.var_7b88dfbdb5d8d5c0 tagexists(tagname)) {
        var_10da192d3692dc2c linkTo(level.var_7b88dfbdb5d8d5c0, tagname, (0, 0, 0), (0, 0, 0));
      }

      foreach(player in players) {
        squadsize = max(1, squad_utility::getsquadsize(player));

        if(squadsize > var_b2db4670db316177) {
          var_10da192d3692dc2c hidefromplayer(player);
        }
      }
    }
  }

  sceneroot scene::play();
  sceneroot scene::cleanup();

  foreach(player in players) {
    if(player) {
      player function_72cf2eee8e035013(%"hw_sat_lm_avalon_ob_cine");
    }
  }
}

function private function_f9e8a3609dfb0d34() {
  if(level.infilcompleted) {
    return;
  }

  function_3214823f1c456b68("First infil completed.");
  thread function_a8d6961930d4237b();
  level.infilcompleted = 1;
  utility::flag_set("ob_infil_completed");
  callback::callback("on_ob_infil_complete");
}

function private function_a8d6961930d4237b() {
  level endon(#"gamed_ended");

  if(level.var_99540244ff335aea || level.var_bb86f77304f193c4.var_173f965a054b098a) {
    return;
  }

  if(!level.gametypebundle.var_a0bc95847e61dfe1) {
    waittimesec = getdvarint(@ "hash_67e537056ee477e0", -1);

    if(waittimesec < 0) {
      return;
    }

    wait waittimesec;
  }

  if(isarray(level.var_24dbb734902c37c2)) {
    var_3af660ebc1721a69 = arraycopy(level.var_24dbb734902c37c2);
  } else {
    var_3af660ebc1721a69 = [];
  }

  while(true) {
    var_8d1f606531959b2d = 1;

    foreach(player in var_3af660ebc1721a69) {
      var_f41c0ade3616bf03 = !isDefined(player) || player.var_4a59d674db96c66a;

      if(!var_f41c0ade3616bf03) {
        var_8d1f606531959b2d = 0;
        break;
      }
    }

    if(var_8d1f606531959b2d) {
      break;
    }

    wait 5;
  }

  function_c4f84aa6be2cb910();
}

function on_player_connect(params) {
  self endon(#"disconnect");
  self.var_eb49e78dc0dd2e96 = gettime() > level.var_6734264e64ccfc94;
  self setclientdvar(@ "hash_eaef35f1868b3ac2", 0);
  function_3214823f1c456b68("Setting pre infil Vals for Player[" + self.name + "] on connect.");
  function_3fbcc065eab9775f();
  self setsoundsubmix("mp_sat_ob_infil", 1, 1);
  thread game_utility::fadetoblackforplayerkeepui(self, 1, 0);
  function_a614fe3f01f8258b(self);
  thread function_238c8d697915235a();
  thread function_ec775ba23c6f26e2();
  thread function_89939968ea3d3ac();
  ret = utility::waittill_any_ents_return(self, "infil_val_reset", self, "giveLoadout");

  if(ret == "giveLoadout") {
    function_3214823f1c456b68("Setting pre infil Vals for Player[" + self.name + "] due to giveLoadout nukeAll vals.");
    val::reset_all("ob_infil");
    function_3fbcc065eab9775f();
  }

  if(!function_80a6da3b3dedc271(self)) {
    thread function_598d417325d643bb(10);
  }
}

function private function_3fbcc065eab9775f() {
  val::set("ob_infil", "hide", 2);
  val::set("ob_infil", "freezecontrols", 1);
  val::set("ob_infil", "allow_movement", 0);
  val::set("ob_infil", "crouch", 0);
  val::set("ob_infil", "prone", 0);
  val::set("ob_infil", "melee", 0);
  val::set("ob_infil", "offhand_primary_weapons", 0);
  val::set("ob_infil", "offhand_secondary_weapons", 0);
  val::set("ob_infil", "weapon", 0);
  val::set("ob_infil", "damage", 0);
  val::set("ob_infil", "killstreaks", 0);
  val::set("ob_infil", "ignoreme", 1);
  val::set("ob_infil", "ads", 0);
  val::set("ob_infil", "weapon_switch", 0);
  val::set("ob_infil", "action_slot_weapon", 0);
  val::set("ob_infil", "armor", 0);
  val::set("ob_infil", "supers", 0);
  val::set("ob_infil", "show_hud", 0);
  val::set("ob_infil", "allow_skill_select", 0);
}

function private function_ec775ba23c6f26e2() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(flags::gameflagexists("prematch_values_reset") && flags::gameflag("prematch_values_reset")) {
    return;
  }

  flags::function_2f3408423ccc9b2e("prematch_values_reset");

  if(!self.var_4a59d674db96c66a) {
    function_3214823f1c456b68("Refreezing controls for Player[" + self.name + "] after prematch end unfroze them.");
    val::reset("ob_infil", "freezecontrols");
    val::reset("ob_infil", "fire");
    val::set("ob_infil", "freezecontrols", 1);
    val::set("ob_infil", "fire", 0);
  }
}

function private function_89939968ea3d3ac() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(self.var_4a59d674db96c66a) {
    return;
  }

  self.var_706de8bb5c536b91 = 1;
  self waittill(#"infil_val_reset");
  self.var_706de8bb5c536b91 = undefined;
}

function private function_7b86a57d161f7a4e(player) {
  player val::reset_all("ob_infil");
  player.var_4a59d674db96c66a = 1;
  player notify(#"infil_val_reset");
  player notify(#"infil_igc_finished");
  player clearsoundsubmix("mp_sat_ob_infil", 1);
  player setclientdvar(@ "hash_eaef35f1868b3ac2", 1);
  function_3214823f1c456b68("Player[" + player.name + "] completed infil.");
  thread function_3e2b0e3e2833ec37(player);
}

function private function_e04b9b9876d8d7af(player) {
  return istrue(level.var_bb86f77304f193c4.var_173f965a054b098a);
}

function private function_51b111d3e35b0a(lhs, rhs) {
  return lhs.script_priority < rhs.script_priority || isDefined(lhs.script_priority) && !isDefined(rhs.script_priority);
}

function private function_c65e0a9e96844dbc(var_3089553fc8d1b2e) {
  var_f612bc4cb157ce95 = 1;
  objecttype = level.var_bb86f77304f193c4.var_419e50f583382ba0 ?? "ob_infil_point";

  if(isstring(var_3089553fc8d1b2e)) {
    objecttype = objecttype + "_" + var_3089553fc8d1b2e;
    var_f612bc4cb157ce95 = 0;
  }

  var_552f4a35482e2f4b = utility::getStructArray(objecttype, "targetname");

  for(i = 0; i < var_552f4a35482e2f4b.size; i++) {
    if(isstring(var_552f4a35482e2f4b[i].script_priority)) {
      var_552f4a35482e2f4b[i].script_priority = int(var_552f4a35482e2f4b[i].script_priority);
    }
  }

  if(!isDefined(var_552f4a35482e2f4b) || var_552f4a35482e2f4b.size == 0) {
    if(var_f612bc4cb157ce95) {
      return function_fdcdaa3e603108a();
    } else {
      return [];
    }
  }

  var_26b5c99686a682e = [];

  foreach(var_c8d1441831b0f6fa in var_552f4a35482e2f4b) {
    if(outofbounds::ispointinoutofbounds(var_c8d1441831b0f6fa.origin, "team_players")) {
      function_87c7e25bfa2eabc3("<dev string:xfb>" + var_c8d1441831b0f6fa.origin + "<dev string:x128>");

      continue;
    }

    var_26b5c99686a682e[var_26b5c99686a682e.size] = var_c8d1441831b0f6fa;
  }

  var_552f4a35482e2f4b = var_26b5c99686a682e;
  var_552f4a35482e2f4b = utility::array_randomize(var_552f4a35482e2f4b);

  if(isstring(var_3089553fc8d1b2e)) {
    var_552f4a35482e2f4b = arraysort(var_552f4a35482e2f4b, undefined, &function_51b111d3e35b0a);
  }

  return var_552f4a35482e2f4b;
}

function private function_64809ae134b50587(targetname) {
  playerpoints = utility::getStructArray(targetname, "targetname");

  foreach(point in playerpoints) {
    point.script_priority = int(point.script_priority);
  }

  playerpoints = utility::array_randomize(playerpoints);
  playerpoints = arraysort(playerpoints, undefined, &function_51b111d3e35b0a);
  return playerpoints;
}

function private function_fdcdaa3e603108a() {
  spawnpoints = [];
  var_edfd661da95b09af = 8;
  var_b9f614735fa60db7 = getdvarint(@ "hash_d39e874ab189936f", 10000);
  center = (0, 0, var_b9f614735fa60db7);
  var_d5dc73e19a3dc899 = 360 / var_edfd661da95b09af;

  for(i = 0; i < 32; i++) {
    point = function_34f24d36df92858c(center, 20000, var_d5dc73e19a3dc899 * i);
    var_edb277e2dd71b47c = {
      #origin: point
    };
    spawnpoints[spawnpoints.size] = var_edb277e2dd71b47c;
  }

  println("<dev string:x13c>");
  debug::cylinder(center, center + (0, 0, 1), 20000, (1, 1, 1), 60);

  return spawnpoints;
}

function private function_4506b2420317e728(player, spawnpoint, spawnangles) {
  var_b9f614735fa60db7 = getdvarint(@ "hash_d39e874ab189936f", 10000);
  spawnpoint = (spawnpoint[0], spawnpoint[1], var_b9f614735fa60db7);
  function_7b86a57d161f7a4e(player);

  if(!getdvarint(@ "hash_ea4a45a654d42107", 0)) {
    player thread function_223b82ea64fe846c(spawnpoint, spawnangles);
  }

  if(player namespace_e613a6e333a2b64a::function_184eb6a2bf8dfc06()) {
    player.var_65a7e747451e94 = 1;
    player val::set("infil", "allow_skill_select", 0);
    player notify(#"allow_skill_select");
  }

  thread game_utility::fadetoblackforplayerkeepui(player, 0, 0.2);
  player.var_8b4dd1978732538 = 1;
  player thread function_7980024f06e348f9(1);
}

function private function_37b81b745b4903ee(player, spawnpoint, var_fd59b98aa7119681) {
  player.var_ae2f31b5ab5d5db1 = 1;

  if(var_fd59b98aa7119681 || getdvarint(@ "hash_45ebffbbc5b1ee8", 0) || utility::callsharedfunc(#"hash_7fb2e1e120e72d78", #"hash_24ed85b21a923519", player)) {
    var_b9f614735fa60db7 = getdvarint(@ "hash_d39e874ab189936f", 10000);
    angles = player getplayerangles();
    var_6853d8ffcf80e279 = 35;
    backdist = 10000;
    var_c54d6568bc9fd77b = region_difficulty_manager::function_11649682d2320bdd();
    var_3c3712ac408c6b5c = outofbounds::ispointinoutofbounds(spawnpoint, player.team);

    if(var_3c3712ac408c6b5c || region_difficulty_manager::function_f9fbb630598afdc7(spawnpoint) == var_c54d6568bc9fd77b) {
      if(isDefined(player.var_27fd0d2a449557bf)) {
        spawnpoint = player.var_27fd0d2a449557bf;
        backdist = 0;
        var_6853d8ffcf80e279 = 89;
      } else {
        var_2daea754dac56fe3 = function_dffa38b3d22956d6(player);

        if(isDefined(var_2daea754dac56fe3)) {
          spawnpoint = var_2daea754dac56fe3;
          backdist = 0;
          var_6853d8ffcf80e279 = 89;
        }
      }
    }

    var_6c701364c147136c = (spawnpoint[0] - cos(angles[1]) * backdist, spawnpoint[1] - sin(angles[1]) * backdist, var_b9f614735fa60db7);
    var_3c3712ac408c6b5c = outofbounds::ispointinoutofbounds(var_6c701364c147136c, player.team);

    if(var_3c3712ac408c6b5c || region_difficulty_manager::function_f9fbb630598afdc7(var_6c701364c147136c) == var_c54d6568bc9fd77b) {
      var_6c701364c147136c = (spawnpoint[0], spawnpoint[1], var_b9f614735fa60db7);
      var_6853d8ffcf80e279 = 89;
    }

    player thread function_a493719143214bb6(var_6c701364c147136c, var_6853d8ffcf80e279);
    player.var_8b4dd1978732538 = 1;
    player thread function_7980024f06e348f9(0);
    return;
  }

  function_a57a464164c6affa(player);
}

function function_d7465d10fe54d67(point) {
  return getgroundposition(point, 32, 7000, 72);
}

function function_b2a877843ebea2a5(point, spawningplayer) {
  nearplayers = getplayersinradius(point, 32, 80);
  var_99832b73655b85ff = point;
  point2d = (point[0], point[1], 0);

  foreach(otherplayer in nearplayers) {
    if(spawningplayer && otherplayer == spawningplayer) {
      continue;
    }

    var_3dc4ba3a1c17501 = (otherplayer.origin[0], otherplayer.origin[1], 0);

    if(distancesquared(point2d, var_3dc4ba3a1c17501) < 400) {
      respawnlocation = ob_laststand::function_92c887ce7a7f2c71(spawningplayer, otherplayer, var_99832b73655b85ff);

      if(respawnlocation.success) {
        var_99832b73655b85ff = respawnlocation.origin;
        break;
      }
    }
  }

  return var_99832b73655b85ff;
}

function private function_18d5de1bbad61183(player, spawnpoint, spawnangles) {
  level endon(#"game_ended");
  player endon(#"disconnect");
  player val::set("beginInfilGrnd", "world_fade", 1);
  player val::set("beginInfilGrnd", "show_hud", 0);
  player val::set("beginInfilGrnd", "ignoreme", 1);
  player val::set("beginInfilGrnd", "damage", 0);
  player val::set("beginInfilGrnd", "freezecontrols", 1);
  player val::set("beginInfilGrnd", "allow_movement", 0);
  squad = teams::function_72b89edf6b47c40a(player);

  while(squad.var_2c44544a01cc415e || player.sessionstate != "playing") {
    waitframe();
  }

  function_7b86a57d161f7a4e(player);
  var_c86a69144687409a = function_d7465d10fe54d67(spawnpoint);
  player setOrigin(var_c86a69144687409a);

  if(isvector(spawnangles)) {
    player setplayerangles(spawnangles);
  } else {
    lookatposition = (0, 0, 0);

    if(isDefined(level.var_5c46967ddd4fbeae[self.sessionsquadid].contract)) {
      lookatposition = level.var_5c46967ddd4fbeae[self.sessionsquadid].contract.origin;
    }

    var_ad035bb53bb32b3f = lookatposition - var_c86a69144687409a;
    var_ad035bb53bb32b3f = vectornormalize2(var_ad035bb53bb32b3f);
    player setplayerangles(vectortoangles(var_ad035bb53bb32b3f));
  }

  player utility::players_stream_wait([player]);
  player val::reset_all("beginInfilGrnd");
  player utility::ent_flag_set("ob_infil_boots_on_ground");
  game_utility::fadetoblackforplayerkeepui(player, 0, 1);
}

function private function_223b82ea64fe846c(spawnposition, spawnangles) {
  self endon(#"disconnect");
  self endon(#"death");
  self setclientomnvar("ui_br_altimeter_state", 2);
  chyron::show_chyron("end_game_intro");
  var_fc75dd9dfa94c13e = getdvarint(@ "hash_5db0a07ca1709ca", 3000);

  if(!isDefined(spawnangles)) {
    lookatposition = (0, 0, 0);

    if(isDefined(level.var_5c46967ddd4fbeae[self.sessionsquadid].contract)) {
      lookatposition = level.var_5c46967ddd4fbeae[self.sessionsquadid].contract.origin;
    }

    var_ad035bb53bb32b3f = lookatposition - spawnposition;
    var_ad035bb53bb32b3f = utility::flatten_vector(var_ad035bb53bb32b3f);
    yaw = vectortoyaw(var_ad035bb53bb32b3f);
    spawnangles = (65, yaw, 0);
  }

  thread function_2d3e0f7e2cb1b9fc(self, spawnposition + (0, 0, var_fc75dd9dfa94c13e), (0, spawnangles[1], 0), 20);
  val::set("ob_infil_skydive", "show_hud", 0);
  val::set("ob_infil_skydive", "allow_movement", 0);
  val::set("ob_infil_skydive", "freezecontrols_allowlook", 1);

  if(var_fc75dd9dfa94c13e > 0) {
    var_f61f1fa627f35e33 = spawnposition + (0, 0, var_fc75dd9dfa94c13e);
    self setOrigin(var_f61f1fa627f35e33);
    self setplayerangles((65, spawnangles[1], 0));
    function_adfe6a8b09fe9345(self);
    self lerpfovbypreset("65_instant_noscale");
    self skydive_beginfreefall();
    self skydive_setdeploymentstatus(0);
    var_863447e9a84a81b4 = self getvelocity();
    var_863447e9a84a81b4 = (var_863447e9a84a81b4[0], var_863447e9a84a81b4[1], -1200);
    waitframe();
    self setvelocity(var_863447e9a84a81b4);

    while(self getorigin()[2] > spawnposition[2]) {
      wait 0.25;
    }

    self lerpfovbypreset("default");
  } else {
    self setOrigin(spawnposition);
    self setplayerangles((65, spawnangles[1], 0));
    function_adfe6a8b09fe9345(self);
  }

  self skydive_setdeploymentstatus(1);
  self skydive_deployparachute();
  var_3345c1d37f86cce0 = self getvelocity();
  var_b276b0c578a86b0c = (cos(spawnangles[1]), sin(spawnangles[1]), 0) * 5;
  self setvelocity(var_3345c1d37f86cce0 + var_b276b0c578a86b0c);
  wait 1;
  self function_fb7478f54c834704(0);
  self lerpfovbypreset("hellstorm_missile_zoom_out");
  wait 2.4;
  self lerpfovbypreset("default_2seconds");
  self function_fa215e46adf60c7d();
  val::reset_all("ob_infil_skydive");
}

function private function_a493719143214bb6(spawnposition, var_6853d8ffcf80e279) {
  self endon(#"disconnect");
  self endon(#"death");
  self setclientomnvar("ui_br_altimeter_state", 2);
  playerangles = self getplayerangles(1);
  angles = (var_6853d8ffcf80e279, playerangles[1], 0);
  forward = anglesToForward(angles);
  var_db00252655788ca2 = self isswimming();
  self setOrigin(spawnposition - forward * 1500);
  self setplayerangles(angles);
  var_863447e9a84a81b4 = forward * 800;
  self skydive_beginfreefall();
  self skydive_setdeploymentstatus(1);
  self skydive_deployparachute();
  waitframe();
  self setvelocity(var_863447e9a84a81b4);

  if(var_db00252655788ca2) {
    self enableweaponswitch();
  }

  function_adfe6a8b09fe9345(self);
}

function private function_34f24d36df92858c(center, radius, deg) {
  return center + (radius * cos(deg), radius * sin(deg), 0);
}

function private function_7980024f06e348f9(var_d1d0bcdb696b1e5a) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self waittill(#"skydive_end");

  while(!self isonground() && !self isswimming()) {
    waitframe();
  }

  self setclientomnvar("ui_br_altimeter_state", 0);

  if(self.var_65a7e747451e94) {
    self.var_65a7e747451e94 = undefined;
    val::reset("infil", "allow_skill_select");
    self notify(#"allow_skill_select");
  }

  self.var_8b4dd1978732538 = undefined;
  utility::ent_flag_set("ob_infil_boots_on_ground");
  function_a57a464164c6affa(self);
}

function function_a57a464164c6affa(player) {
  level endon(#"game_ended");
  player endon(#"disconnect");

  if(level.var_bb86f77304f193c4.var_8cc60970dae0196e > 0) {
    utility::waittill_notify_or_timeout("death", level.var_bb86f77304f193c4.var_8cc60970dae0196e);
  }

  player utility::ent_flag_set("ob_infil_boots_on_ground");
  player.var_ae2f31b5ab5d5db1 = undefined;
}

function private function_875afa1ed9526daf(einflictor, victim, eattacker, idamage, smeansofdeath, objweapon, vpoint, vdir, shitloc, idflags, var_cdd29ad5d1362c2) {
  if(victim.var_ae2f31b5ab5d5db1) {
    factor = level.var_bb86f77304f193c4.var_4ce23f158e880bda ?? 1;

    if(smeansofdeath != "MOD_SUICIDE" && smeansofdeath != "MOD_FALLING") {
      idamage *= factor;
    }
  }

  return idamage;
}

function private function_f89c6bf83e2c5a0d() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(level.var_bb86f77304f193c4.var_173f965a054b098a) {
    return;
  }

  self waittill(#"infil_igc_finished");

  if(self.operatorcustomization.dialogset != #"") {
    wait 5;
    event = hashcat(self.operatorcustomization.dialogset, "_avalon_general_infil");
    overlord::playevent(event, [self]);
  }
}

function private function_364629d11638608d(delaysec, var_42bf9810d46b422c, var_3886642e0182cbd0, var_a7446aca0975fe9d) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self.var_88ecd18010f31c3e = newclienthudelem(self);
  self.var_88ecd18010f31c3e.x = 0;
  self.var_88ecd18010f31c3e.y = 0;
  self.var_88ecd18010f31c3e setshader("white", 640, 480);
  self.var_88ecd18010f31c3e.alignx = "left";
  self.var_88ecd18010f31c3e.aligny = "top";
  self.var_88ecd18010f31c3e.horzalign = "fullscreen";
  self.var_88ecd18010f31c3e.vertalign = "fullscreen";
  self.var_88ecd18010f31c3e.sort = -1;
  self.var_88ecd18010f31c3e.color = (1, 1, 1);
  self.var_88ecd18010f31c3e.alpha = 0;
  self.var_88ecd18010f31c3e.foreground = 1;
  self.var_88ecd18010f31c3e setshowinrealism(1);
  wait delaysec;

  if(!isDefined(self.var_88ecd18010f31c3e)) {
    return;
  }

  self.var_88ecd18010f31c3e fadeovertime(var_42bf9810d46b422c);
  self.var_88ecd18010f31c3e.alpha = 1;
  wait var_42bf9810d46b422c + var_3886642e0182cbd0;

  if(!isDefined(self.var_88ecd18010f31c3e)) {
    return;
  }

  self.var_88ecd18010f31c3e fadeovertime(var_a7446aca0975fe9d);
  self.var_88ecd18010f31c3e.alpha = 0;
  wait var_a7446aca0975fe9d;

  if(!isDefined(self.var_88ecd18010f31c3e)) {
    return;
  }

  self.var_88ecd18010f31c3e destroy();
}

function private function_bfc7f0203dd8156b(sceneroot) {
  duration = 0;
  shots = sceneroot scene::function_837e044d37c5d180();

  foreach(shotname in shots) {
    duration += sceneroot scene::function_b3c7b792a7a154fa(shotname);
  }

  return duration;
}

function private function_25c8d45c0442064b(sceneorigin, durationsec) {
  level endon(#"game_ended");
  cloudfx = spawnscriptable("ob_sat_infil_clouds_big", sceneorigin, (0, 0, 0));
  wait durationsec;
  cloudfx freescriptable();
}

function private function_2d3e0f7e2cb1b9fc(player, spawnpoint, angles, lifetime) {
  level endon(#"game_ended");
  payload = [#"teamselect", player getentitynumber()];
  cloudfx = spawnscriptable("ob_sat_infil_clouds_small", spawnpoint, angles, undefined, payload);
  wait lifetime;
  cloudfx freescriptable();
}

function private function_22c21c6206c6cef5(players, var_58bb242dbcd8b7e1, var_b483ba80eff709a7) {
  level endon(#"game_ended");

  foreach(player in players) {
    thread function_dbd82f3e03a65244(player, var_58bb242dbcd8b7e1, var_b483ba80eff709a7);
  }
}

function private function_dbd82f3e03a65244(player, var_58bb242dbcd8b7e1, var_b483ba80eff709a7) {
  level endon(#"game_ended");
  player endon(#"disconnect");
  player endon(#"hash_f00e723290db74d1");
  squad = teams::function_72b89edf6b47c40a(player);

  if(isDefined(squad)) {
    squad endon(#"squad_movie_all");
  }

  player setclientomnvar("ui_coop_bink_overlay_state", 1);
  player setclientomnvar("ui_is_bink_skippable", 0);
  player playcinematicforplayer(var_58bb242dbcd8b7e1, 1);
  wait var_b483ba80eff709a7;

  if(isDefined(player)) {
    player stopcinematicforplayer();
    player setclientomnvar("ui_coop_bink_overlay_state", 0);
  }
}

function private function_1ff84f2b845961f7(scenescriptbundlename) {
  if(!isDefined(scenescriptbundlename)) {
    return false;
  }

  scriptbundle = getscriptbundle(isxhashasset(scenescriptbundlename) ? scenescriptbundlename : hashcat(%"scenescriptbundle:", scenescriptbundlename));

  if(!isDefined(scriptbundle)) {
    function_3214823f1c456b68("<dev string:x193>" + scenescriptbundlename + "<dev string:x1be>");

    return false;
  }

  return true;
}

function private function_a59564178de1b75a() {
  assert(!isDefined(level.var_545ef9ab9c6543e5), "<dev string:x1e7>");
  level.var_545ef9ab9c6543e5 = {
    #cache: [], #spawngroups: []
  };
  level.var_545ef9ab9c6543e5.var_b9bde4b5a01582ff = ["difficulty_undefined": #"hash_81e7f326e0890bc9", "difficulty6": #"hash_81e7f626e08910e2", "difficulty5": #"hash_81e7f626e08910e2", "difficulty_darkaether": #"hash_81e7f626e08910e2", "difficulty_hard": #"hash_81e7f126e0890863", "difficulty_normal": #"hash_81e7f026e08906b0", "difficulty_easy": #"hash_81e7f326e0890bc9"];
  level.var_545ef9ab9c6543e5.var_bd324f950de0475 = [4: #"hash_81e7f626e08910e2", 3: #"hash_81e7f126e0890863", #"hash_81e7f026e08906b0", 1: #"hash_81e7f326e0890bc9"];
  var_45b0cc6818941038 = function_c65e0a9e96844dbc();
  assert(var_45b0cc6818941038.size > 0, "<dev string:x205>");
  var_a436f5a8fba8622b = [#"hash_81e7f626e08910e2": {
    #next: 0, #spawns: [], #var_3d86edfba8f431af: 1
  }, #"hash_81e7f126e0890863": {
    #next: 0, #spawns: [], #var_3d86edfba8f431af: 1
  }, #"hash_81e7f026e08906b0": {
    #next: 0, #spawns: [], #var_3d86edfba8f431af: 1
  }, #"hash_81e7f326e0890bc9": {
    #next: 0, #spawns: [], #var_3d86edfba8f431af: 1
  }];

  foreach(var_53a99f8d9947a69b in var_45b0cc6818941038) {
    if(isstring(var_53a99f8d9947a69b.script_tier)) {
      var_53a99f8d9947a69b.script_tier = int(var_53a99f8d9947a69b.script_tier);
    }

    if(var_53a99f8d9947a69b.script_tier >= 1 && var_53a99f8d9947a69b.script_tier <= 4) {
      tierkey = level.var_545ef9ab9c6543e5.var_bd324f950de0475[var_53a99f8d9947a69b.script_tier];
    } else {
      difficulty = region_difficulty_manager::function_e95a73996d4d3229(var_53a99f8d9947a69b.origin);
      tierkey = level.var_545ef9ab9c6543e5.var_b9bde4b5a01582ff[difficulty];
    }

    spawn = {
      #next: 0, #var_c8d1441831b0f6fa: var_53a99f8d9947a69b
    };
    spawn.var_c8d1441831b0f6fa.var_3c6fee8cc983ee25 = tierkey;
    group = var_a436f5a8fba8622b[tierkey];
    group.spawns[group.spawns.size] = spawn;
  }

  foreach(key, group in var_a436f5a8fba8622b) {
    if(group.spawns.size == 0) {
      continue;
    }

    group.var_3d86edfba8f431af = ceil(32 / group.spawns.size);
    level.var_545ef9ab9c6543e5.spawngroups[key] = group;
  }

  if(!isDefined(level.var_545ef9ab9c6543e5.spawngroups[#"hash_81e7f326e0890bc9"])) {
    group = {
      #next: 0, #spawns: [{
        #var_3c6fee8cc983ee25: #"hash_81e7f326e0890bc9", #origin: (50000, -50000, 5000)
      }], #var_3d86edfba8f431af: 32
    };
    level.var_545ef9ab9c6543e5.spawngroups[#"hash_81e7f326e0890bc9"] = group;
  }

  foreach(entry in level.var_bb86f77304f193c4.var_d1429610f1e41c45) {
    if(entry.key && entry.suffix) {
      var_45b0cc6818941038 = function_c65e0a9e96844dbc(entry.suffix);

      if(var_45b0cc6818941038.size > 0) {
        var_1e57933e068283df = {
          #next: 0, #spawns: [], #var_3d86edfba8f431af: 1
        };

        foreach(var_53a99f8d9947a69b in var_45b0cc6818941038) {
          spawn = {
            #next: 0, #var_c8d1441831b0f6fa: var_53a99f8d9947a69b
          };
          var_f4e44025f1467677 = function_64809ae134b50587(var_53a99f8d9947a69b.target);

          if(var_f4e44025f1467677.size > 0) {
            spawn.var_c8d1441831b0f6fa.playerpoints = var_f4e44025f1467677;
          }

          spawn.var_c8d1441831b0f6fa.var_3c6fee8cc983ee25 = entry.key;
          var_1e57933e068283df.spawns[var_1e57933e068283df.spawns.size] = spawn;
        }

        var_1e57933e068283df.var_3d86edfba8f431af = ceil(32 / var_45b0cc6818941038.size);
        level.var_545ef9ab9c6543e5.spawngroups[entry.key] = var_1e57933e068283df;
      }
    }
  }

  var_ec72b700c9d778c7 = utility::getStructArray("ob_infil_lookat", "targetname");
  level.var_545ef9ab9c6543e5.var_ec72b700c9d778c7 = [];

  foreach(point in var_ec72b700c9d778c7) {
    if(isstring(point.script_tier)) {
      point.script_tier = int(point.script_tier);
    }

    tier = level.var_545ef9ab9c6543e5.var_bd324f950de0475[point.script_tier];

    if(isDefined(tier)) {
      if(!isDefined(level.var_545ef9ab9c6543e5.var_ec72b700c9d778c7[tier])) {
        level.var_545ef9ab9c6543e5.var_ec72b700c9d778c7[tier] = [];
      }

      level.var_545ef9ab9c6543e5.var_ec72b700c9d778c7[tier][level.var_545ef9ab9c6543e5.var_ec72b700c9d778c7[tier].size] = point.origin;
    }
  }
}

function private function_de851fb1f50d2aaa(teamname, squadid) {
  assert(isDefined(level.var_545ef9ab9c6543e5), "<dev string:x227>");
  var_3c6fee8cc983ee25 = function_4fd9d1183b250426(teamname, squadid);
  spawngroup = level.var_545ef9ab9c6543e5.spawngroups[var_3c6fee8cc983ee25] ?? level.var_545ef9ab9c6543e5.spawngroups[#"hash_81e7f326e0890bc9"];
  spawn = spawngroup.spawns[spawngroup.next];
  spawngroup.next = int(mod(spawngroup.next + 1, spawngroup.spawns.size));
  spawnposition = spawn.var_c8d1441831b0f6fa.origin;

  if(level.var_bb86f77304f193c4.var_173f965a054b098a) {
    radius = spawn.var_c8d1441831b0f6fa.radius ?? 300;
  } else {
    radius = 1000;
  }

  var_43611e54b5c898fe = level.var_bb86f77304f193c4.var_173f965a054b098a ? 100 : 200;
  radius = clamp(radius - var_43611e54b5c898fe, 0, radius);

  if(spawngroup.var_3d86edfba8f431af > 1) {
    angle = 360 / spawngroup.var_3d86edfba8f431af * spawn.next;
    spawnposition = function_34f24d36df92858c(spawnposition, radius, angle);
    spawn.next = int(mod(spawn.next + 1, spawngroup.var_3d86edfba8f431af));
  }

  return {
    #var_c8d1441831b0f6fa: spawn.var_c8d1441831b0f6fa, #position: spawnposition
  };
}

function function_d90cc6bf931664bd(player) {
  assert(isPlayer(player));
  playerspawn = undefined;

  if(isDefined(level.var_545ef9ab9c6543e5)) {
    var_c356c00922324d17 = function_a85b42d0fa11d5f9(player.team, player.sessionsquadid);

    if(isDefined(var_c356c00922324d17)) {
      playerspawn = function_7d6d4303a13c5843(var_c356c00922324d17, player);
    }
  }

  return playerspawn;
}

function function_dffa38b3d22956d6(player) {
  assert(isPlayer(player));
  playerpos = undefined;
  playerspawn = function_d90cc6bf931664bd(player);

  if(playerspawn) {
    playerpos = playerspawn.position;
  }

  return playerpos;
}

function private function_a85b42d0fa11d5f9(teamname, squadid) {
  assert(isDefined(level.var_545ef9ab9c6543e5), "<dev string:x227>");

  if(!isDefined(level.var_545ef9ab9c6543e5.cache[teamname][squadid])) {
    function_b8e5bf0d65411f9c(teamname, squadid);
  }

  return level.var_545ef9ab9c6543e5.cache[teamname][squadid];
}

function function_923eca4cafbaf80(player) {
  assert(isDefined(level.var_545ef9ab9c6543e5), "<dev string:x227>");

  if(isDefined(level.var_545ef9ab9c6543e5.cache[player.team][player.sessionsquadid])) {
    return level.var_545ef9ab9c6543e5.cache[player.team][player.sessionsquadid].position;
  }
}

function function_e2631975ae393a9d() {
  var_280857d60d1293d4 = [];

  foreach(player in level.players) {
    if(!var_280857d60d1293d4[player.sessionsquadid]) {
      function_b8e5bf0d65411f9c(player.team, player.sessionsquadid);
      var_280857d60d1293d4[player.sessionsquadid] = 1;
    }
  }
}

function private function_b8e5bf0d65411f9c(teamname, squadid) {
  assert(isDefined(level.var_545ef9ab9c6543e5), "<dev string:x227>");

  if(!isDefined(level.var_545ef9ab9c6543e5.cache[teamname])) {
    level.var_545ef9ab9c6543e5.cache[teamname] = [];
  }

  spawnposition = function_de851fb1f50d2aaa(teamname, squadid);
  level.var_545ef9ab9c6543e5.cache[teamname][squadid] = {
    #squadid: squadid, #teamname: teamname, #next: 0, #var_c8d1441831b0f6fa: spawnposition.var_c8d1441831b0f6fa, #position: spawnposition.position
  };
  return level.var_545ef9ab9c6543e5.cache[teamname][squadid];
}

function private function_7d6d4303a13c5843(var_c356c00922324d17, player) {
  squad = teams::getsquaddata(var_c356c00922324d17.teamname, var_c356c00922324d17.squadid);

  if(isarray(squad.var_b91e72be8e4d31f6) && squad.var_b91e72be8e4d31f6.size > 0) {
    assert(isDefined(player.sessionuimemberindex));
    var_b0cf1b4901d4b5fb = int(clamp(player.sessionuimemberindex, 0, max(0, squad.var_b91e72be8e4d31f6.size - 1)));
    spawnloc = squad.var_b91e72be8e4d31f6[var_b0cf1b4901d4b5fb];
    return {
      #angles: isvector(spawnloc) ? undefined : spawnloc.angles, #position: isvector(spawnloc) ? spawnloc : spawnloc.origin
    };
  }

  if(var_c356c00922324d17.var_c8d1441831b0f6fa.playerpoints.size > 0) {
    var_98383e3e410096af = var_c356c00922324d17.var_c8d1441831b0f6fa.playerpoints[var_c356c00922324d17.next];
    var_c356c00922324d17.next = int(mod(var_c356c00922324d17.next + 1, var_c356c00922324d17.var_c8d1441831b0f6fa.playerpoints.size));
    return {
      #angles: var_98383e3e410096af.angles, #position: var_98383e3e410096af.origin
    };
  }

  radius = level.var_bb86f77304f193c4.var_173f965a054b098a ? 100 : 200;
  angle = 90 * var_c356c00922324d17.next;
  spawnposition = function_34f24d36df92858c(var_c356c00922324d17.position, radius, angle);
  var_c356c00922324d17.next = int(mod(var_c356c00922324d17.next + 1, 4));
  playerspawnangles = level.var_bb86f77304f193c4.var_173f965a054b098a ? var_c356c00922324d17.var_c8d1441831b0f6fa.angles : function_446d2a015a111e6f(var_c356c00922324d17);
  return {
    #angles: playerspawnangles, #position: spawnposition
  };
}

function private function_446d2a015a111e6f(var_c356c00922324d17) {
  var_ec72b700c9d778c7 = level.var_545ef9ab9c6543e5.var_ec72b700c9d778c7[var_c356c00922324d17.var_c8d1441831b0f6fa.var_3c6fee8cc983ee25] ?? [(0, 0, 0)];
  var_b1c011ea249a79ce = undefined;
  bestdistsqr = undefined;

  foreach(point in var_ec72b700c9d778c7) {
    vec = point - var_c356c00922324d17.var_c8d1441831b0f6fa.origin;
    distsqr = length2dsquared(vec);

    if(!isDefined(bestdistsqr) || distsqr < bestdistsqr) {
      bestdistsqr = distsqr;
      var_b1c011ea249a79ce = vec;
    }
  }

  var_b1c011ea249a79ce = vectornormalize2(var_b1c011ea249a79ce);
  angles = vectortoangles(var_b1c011ea249a79ce);
  return angles;
}

function private function_4fd9d1183b250426(teamname, squadid) {
  key = #"hash_81e7f326e0890bc9";

  if(level.squaddata[teamname][squadid].players.size == 0) {
    return key;
  }

  var_e6fa451065a83938 = undefined;

  foreach(player in level.squaddata[teamname][squadid].players) {
    currentmission = namespace_299913de46d0a77::function_35a4b91d1599df3e(player);

    if(!isDefined(currentmission.startpoint)) {
      continue;
    }

    index = level.var_28c4907db51eb251[currentmission.key];

    if(!isDefined(var_e6fa451065a83938) || index < var_e6fa451065a83938) {
      key = currentmission.startpoint;
      var_e6fa451065a83938 = index;
    }
  }

  if(key != #"hash_81e7f326e0890bc9") {
    return key;
  }

  var_62091bc5dde2bfa9 = undefined;

  foreach(player in level.squaddata[teamname][squadid].players) {
    if(!isDefined(var_62091bc5dde2bfa9) || player.powertier < var_62091bc5dde2bfa9) {
      var_62091bc5dde2bfa9 = player.powertier;
    }
  }

  if(isDefined(var_62091bc5dde2bfa9)) {
    if(var_62091bc5dde2bfa9 < (level.var_bb86f77304f193c4.var_5e8546e76bd93ca2 ?? 10)) {
      key = #"hash_81e7f326e0890bc9";
    } else if(var_62091bc5dde2bfa9 < (level.var_bb86f77304f193c4.var_d84a7144f4d58f97 ?? 30)) {
      key = #"hash_81e7f026e08906b0";
    } else if(var_62091bc5dde2bfa9 < (level.var_bb86f77304f193c4.var_81b44f54cb4cf3e4 ?? 45)) {
      key = #"hash_81e7f126e0890863";
    } else {
      key = #"hash_81e7f626e08910e2";
    }
  }

  return key;
}

function function_cf564904f7af50b3(player) {
  if(getdvarint(@ "hash_2fe0283b419ff08a", 0)) {
    return false;
  }

  return level.var_bb86f77304f193c4.var_3d6368d667a0a3df && !player.var_4a59d674db96c66a;
}

function private function_d014195f691dae8(params) {
  if(!isDefined(level.var_545ef9ab9c6543e5)) {
    return;
  }

  if(!isDefined(level.squaddata[params.team][params.index])) {
    if(isDefined(level.var_545ef9ab9c6543e5.cache[params.team][params.index])) {
      level.var_545ef9ab9c6543e5.cache[params.team][params.index] = undefined;
    }
  }
}

function private function_adfe6a8b09fe9345(player) {
  if(player.sessionstate == "playing" && !isDefined(player getlinkedparent())) {
    position = player getorigin();
    position = function_d7465d10fe54d67(position);
    player.var_27fd0d2a449557bf = position;
    player.var_755ed09478df002 = player getvelocity();
  }
}

function private function_598d417325d643bb(timeoutsec) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"end_game_screen_dismissed");
  endonmessages = ["scripted_widget_destroyed_" + "EndGameScreen", "end_game_screen_dismissed", "death_or_disconnect"];
  thread utility::thread_on_notify("hint_close_anim_complete", &function_f741f4806456d756, undefined, self, endonmessages, "EndGameScreen");
  thread utility::thread_on_notify("pre_infil_complete", &function_f741f4806456d756, undefined, self, endonmessages, "EndGameScreen");
  thread utility::thread_on_notify("infil_igc_finished", &function_f741f4806456d756, undefined, self, endonmessages, "EndGameScreen");
  scripted_widgets::create("EndGameScreen", "scripted_widget_three_panel_screen", {
    #var_75cd5d826f93b64c: 1
  }, 1);
  wait timeoutsec;
  function_f741f4806456d756("EndGameScreen");
}

function private function_f741f4806456d756(ref) {
  scripted_widgets::destroy("EndGameScreen");
  namespace_2e2cfc2d2aa907c8::reset("EndGameScreen");
  self notify(#"end_game_screen_dismissed");
}

function private function_80a6da3b3dedc271(player) {
  hasStartedAvalonFreeroam = player getplayerdata(level.var_6f9b00680ed002d8, "hasStartedAvalonFreeroam");
  return hasStartedAvalonFreeroam == 1;
}

function private function_3e2b0e3e2833ec37(player) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  player setplayerdata(level.var_6f9b00680ed002d8, "hasStartedAvalonFreeroam", 1);
  waitframe();
  player function_432458e83a394206(4);
}

function private function_3214823f1c456b68(str) {
  logstring("PORTAL INFIL" + ": " + str);
}

function private function_9c5605d761757fd1(label, players) {
  string = label;

  if(players.size > 0) {
    foreach(idx, player in players) {
      if(!isDefined(player)) {
        string += "\n-----------[" + idx + "] <undefined>";
        continue;
      }

      string += "\n-----------[" + idx + "] " + player.name;
    }
  } else {
    string += " empty";
  }

  function_3214823f1c456b68(string);
}

function private function_87c7e25bfa2eabc3(str) {
  println("<dev string:x246>" + "<dev string:x253>" + str);
}

function function_5a5b625aaa92f33a() {
  devgui::function_9082edeb5db93280("<dev string:x256>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x260>", "<dev string:x277>", &function_ba8140dfc8cf2f5);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x28e>", "<dev string:x2a0>", &function_333f11626510d05e);
  devgui::function_77df7fe7dd273e10();
}

function function_ba8140dfc8cf2f5() {
  if(level.var_6e16ed2f1c707b6b) {
    foreach(player in level.players) {
      player val::set("<dev string:x2b2>", "<dev string:x2bb>", 0);
    }

    thread function_67fa9741f1134e09(level.players, level.var_6e16ed2f1c707b6b, level.var_c25edcdc503d44d4, level.var_700dd5df08919387, level.var_51624f48ee0fe809);
  }
}

function private function_333f11626510d05e() {
  currentval = getdvarint(@ "hash_9f93ac7466aef871", 0);
  setDvar(@ "hash_9f93ac7466aef871", !currentval);

  if(!currentval) {
    thread function_4c2f55a75cec90dd();
  }
}

function private function_c25613fab980f680(key) {
  if(key == #"hash_81e7f326e0890bc9" || key == #"hash_81e7f026e08906b0" || key == #"hash_81e7f126e0890863" || key == #"hash_81e7f626e08910e2") {
    return 0;
  }

  return 1;
}

function private function_4c2f55a75cec90dd() {
  self notify("6181fe9753c226e0");
  self endon("6181fe9753c226e0");
  level endon(#"game_ended");

  if(!isDefined(level.var_545ef9ab9c6543e5)) {
    return;
  }

  while(getdvarint(@ "hash_9f93ac7466aef871", 0) == 1) {
    foreach(spawnkey, spawngroup in level.var_545ef9ab9c6543e5.spawngroups) {
      keystring = getxhashsourcename(spawnkey);

      foreach(spawn in spawngroup.spawns) {
        if(function_c25613fab980f680(spawnkey)) {
          radius = spawn.var_c8d1441831b0f6fa.radius ?? 300;
        } else {
          radius = 1000;
        }

        debug::cylinder(spawn.var_c8d1441831b0f6fa.origin, spawn.var_c8d1441831b0f6fa.origin + (0, 0, 1), radius, (1, 1, 1), level.framedurationseconds);
        text = "<dev string:x2c4>" + keystring + "<dev string:x2cb>" + (spawn.var_c8d1441831b0f6fa.script_priority ?? "<dev string:x2d8>") + "<dev string:x2dd>";
        debug::print3d(spawn.var_c8d1441831b0f6fa.origin, text, (1, 1, 1), level.framedurationseconds);

        if(spawn.var_c8d1441831b0f6fa.playerpoints.size > 0) {
          foreach(point in spawn.var_c8d1441831b0f6fa.playerpoints) {
            text = "<dev string:x2df>" + (spawn.var_c8d1441831b0f6fa.script_priority ?? "<dev string:x2d8>") + "<dev string:x2dd>";
            debug::print3d(point.position, text, (0, 1, 0), level.framedurationseconds);
            debug::sphere(point.position, 5, (1, 1, 1), level.framedurationseconds);
            debug::line(spawn.var_c8d1441831b0f6fa.origin, point.position, (0, 1, 0), level.framedurationseconds);
          }
        }
      }
    }

    foreach(var_12c16f23e2119dbe, team in level.var_545ef9ab9c6543e5.cache) {
      foreach(var_d0f59770f1a89cd7, var_c356c00922324d17 in team) {
        debug::cylinder(var_c356c00922324d17.position, var_c356c00922324d17.position + (0, 0, 1), 100, (1, 0, 0), level.framedurationseconds);
        text = "<dev string:x2eb>" + var_12c16f23e2119dbe + "<dev string:x2f3>" + var_d0f59770f1a89cd7 + "<dev string:x2dd>";
        debug::print3d(var_c356c00922324d17.position, text, (1, 0, 0), level.framedurationseconds);
      }
    }

    waitframe();
  }
}

# /