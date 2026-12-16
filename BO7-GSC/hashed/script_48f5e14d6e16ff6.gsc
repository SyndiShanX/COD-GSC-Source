/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_48f5e14d6e16ff6.gsc
*********************************************/

#using script_14d76aa023628152;
#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using script_3edd59d0d3fc3262;
#using script_49e4a4c208f44b76;
#using scripts\mp\ob\systems\ob_exfil.gsc;
#using scripts\common\save;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob;

#namespace namespace_b3838f71602cbab1;

function autoexec main() {
  if(getdvarint(@ "hash_e6afce2cf5cf7515") != 0) {
    return;
  }

  level utility::delaythread(0.1, &namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb, #"play_again", &function_f4a02073ec59c7bb);
  level utility::delaythread(0.1, &ui::lui_registercallback, "play_again", &function_f4a02073ec59c7bb);
  thread function_9ab149c88e532556();
}

function function_a67658b80a231508(player, playlistid, var_9d7aad92ea8a6b71) {
  self notify(#"hash_68365e293d252e43");
  self endon(#"hash_68365e293d252e43");

  if(isarray(player)) {
    firstkey = getfirstarraykey(player);
    player = player[firstkey];
  }

  assert(isPlayer(player));
  assert(isint(playlistid));
  level function_a1a9299cbf0c71e9(player, playlistid, var_9d7aad92ea8a6b71, "save");
}

function function_c89c30aa352ba841(player, var_9d7aad92ea8a6b71) {
  self notify(#"hash_d9c8b48b5885849");
  self endon(#"hash_d9c8b48b5885849");

  if(isarray(player)) {
    firstkey = getfirstarraykey(player);
    player = player[firstkey];
  }

  assert(isPlayer(player));

  if(!level.onlinegame) {
    squad = teams::function_72b89edf6b47c40a(player);

    foreach(squadmember in squad.players) {
      level thread game_utility::fadetoblackforplayer(squadmember, 1, 0.5);
    }

    wait 0.6;
    setDvar(@ "start", "default");
    setDvar(@ "hash_364afa6c813448af", "default");
    setDvar(@ "ob_sm_reload", 2);
    setDvar(@ "hash_d5d17ffd60db08fc", level.players.size);
    setDvar(@ "hash_10a81f3d3159dfd6", level.players.size);
    map_restart();
    return;
  }

  if(!isDefined(var_9d7aad92ea8a6b71)) {
    mapinfo = getmapscriptbundle();
    var_9d7aad92ea8a6b71 = mapinfo.var_3b3d5e9c999d96ec ?? mapinfo.var_27ceb9081ce7fe53;
  }

  level function_a1a9299cbf0c71e9(player, getplaylistid(), var_9d7aad92ea8a6b71, "save", 1);
}

function function_5f3a1579cbc6ac1e(player, var_9d7aad92ea8a6b71) {
  self notify(#"hash_928fa89eb67f28af");
  self endon(#"hash_928fa89eb67f28af");
  assert(level.var_91466c5be0885e53);

  if(isarray(player)) {
    firstkey = getfirstarraykey(player);
    player = player[firstkey];
  }

  if(!isPlayer(player)) {
    foreach(otherplayer in level.players) {
      if(!isPlayer(otherplayer)) {
        continue;
      }

      player = otherplayer;
      break;
    }
  }

  if(!isPlayer(player)) {
    return;
  }

  var_4958c50f292216ed = getdvarint(@ "hash_5da9edaa18195155", 255);
  var_bfeb025a42adb343 = getdvarint(@ "hash_64a9d1492e131c46", var_4958c50f292216ed);
  var_bfeb025a42adb343 = var_bfeb025a42adb343 ? var_bfeb025a42adb343 : var_4958c50f292216ed;
  level function_a1a9299cbf0c71e9(player, var_bfeb025a42adb343, var_9d7aad92ea8a6b71);
}

function private function_f4a02073ec59c7bb(param) {
  if(isPlayer(self)) {
    level thread function_c89c30aa352ba841(self);
    return;
  }

  if(level.players.size > 0) {
    level thread function_c89c30aa352ba841(level.players[0]);
  }
}

function function_de34b08af866fc29(var_3b43e5734634b6d2 = 1) {
  self notify(#"hash_bda2284a5c2d5dde");
  self endon(#"hash_bda2284a5c2d5dde");
  assert(self == level);
  assert(isthreaded());

  if(!level.onlinegame) {
    return;
  }

  if(var_3b43e5734634b6d2) {
    level utility::flag_wait("squad_play_begin");
  }

  wait 5;

  if(function_79a4880f8afcb151()) {
    level utility::delaythread(getdvarint(@ "hash_674208de5fa35ea6", 60), &function_de34b08af866fc29, 0);
    return;
  }

  function_a19af5e33ad1e493();
  save::clear_all();

  if(!function_9ff5a5ba55728756()) {
    exitlevel();
  }

  endlobby();
}

function function_a19af5e33ad1e493() {
  deregisterdvar(@ "start");
  deregisterdvar(@ "hash_364afa6c813448af");
}

function private function_9ab149c88e532556() {
  level utility::waittill_any("prematch_started", "prematch_done", "start_mode_setup", "infil_started", "player_ready_check");
  level utility::delaythread(getdvarint(@ "hash_674208de5fa35ea6", 60), &function_de34b08af866fc29, 0);
  function_b5380364f56f10a6();
  thread function_af85edf8ad007596();
}

function private function_b5380364f56f10a6() {
  if(!isDefined(level.var_c810704b6854c788)) {
    level.var_c810704b6854c788 = [];
  }

  if(!isDefined(level.var_c0872a1a92751920)) {
    level.var_c0872a1a92751920 = [];
  }

  var_1eb048ce41430987 = utility::getStructArray("content_struct", "variantname");

  foreach(var_acb6799292bf810d in var_1eb048ce41430987) {
    if(var_acb6799292bf810d.content_key == "exfil_interact_trans" && !arraycontains(level.var_c810704b6854c788, var_acb6799292bf810d)) {
      level.var_c810704b6854c788[level.var_c810704b6854c788.size] = var_acb6799292bf810d;
    }

    if(var_acb6799292bf810d.content_key == "exfil_interact_return" && !arraycontains(level.var_c0872a1a92751920, var_acb6799292bf810d)) {
      level.var_c0872a1a92751920[level.var_c0872a1a92751920.size] = var_acb6799292bf810d;
    }
  }
}

function private function_af85edf8ad007596() {
  foreach(location in level.var_c810704b6854c788) {
    thread function_e41ac30774d63f63(location);
  }

  foreach(location in level.var_c0872a1a92751920) {
    thread function_e41ac30774d63f63(location);
  }
}

function private function_e41ac30774d63f63(location) {
  if(isDefined(location.target)) {
    scriptables = getentitylessscriptablearray(location.target, "targetname");
    scriptables = arraycombine(scriptables, getscriptablearray(location.target, "targetname"));

    foreach(var_f79e356c67a435ea in scriptables) {
      var_f79e356c67a435ea setscriptablepartstate("door", "invisible");
    }
  }
}

function private function_a1a9299cbf0c71e9(player, playlistid, var_9d7aad92ea8a6b71, var_205c545a5e2d10b3, playagain) {
  assert(isPlayer(player));
  assert(self == level);

  if(!isPlayer(player)) {
    return function_9f66dedba533f39(player, "Invalid instigating player.");
  }

  var_26c7fe44e2669ceb = getplaylistname(playlistid);

  if((var_26c7fe44e2669ceb ?? "") == "") {
    return function_9f66dedba533f39(player, "Playlist " + playlistid + " not valid.");
  }

  if(isDefined(player.var_4c0bb12fd24cde2)) {
    return function_9f66dedba533f39(player, "Player " + player getentitynumber() + " ignored.");
  }

  if(!namespace_3a2a361a08f89b78::function_e2a674af714aea99(playlistid)) {
    return function_9f66dedba533f39(player, "Playlist " + playlistid + " not allowed.");
  }

  squad = player squad_utility::getsquadmembers();
  squadmembers = player squad_utility::getsquadmembers(player.team, 0);

  foreach(squadmember in squadmembers) {
    if(!isPlayer(squadmember)) {
      continue;
    }

    squadmember.var_4c0bb12fd24cde2 = playlistid;

    if(!ob::nightmare()) {
      consoleactivity = level.var_8ff57499f0d46359 ?? squadmember.var_f8d7f497f4294257;

      if(isDefined(consoleactivity)) {
        squadmember namespace_299913de46d0a77::function_55a89609490d06a0(consoleactivity);
      }
    }

    level thread game_utility::fadetoblackforplayer(squadmember, 1, 0.5);
  }

  objective = utility::callsharedfunc(#"hash_b6a497710e3ba456", #"hash_16a834ed5e7b8a54", player);
  level thread namespace_3a2a361a08f89b78::function_7ba10c84dd40a242(squadmembers, playlistid, var_205c545a5e2d10b3, var_9d7aad92ea8a6b71, objective, playagain);
}

function private function_9f66dedba533f39(var_64ffacba090c91be, msg) {
  var_83cac97df75739f9 = "unknown";

  if(var_64ffacba090c91be == level) {
    var_83cac97df75739f9 = "level";
  } else if(isent(var_64ffacba090c91be)) {
    var_83cac97df75739f9 = "e" + var_64ffacba090c91be getentitynumber();
  }

  msg = "exfilTransMsg() <" + var_83cac97df75739f9 + "> - " + msg;
  logprint(msg);

  iprintln(msg);

  return msg;
}