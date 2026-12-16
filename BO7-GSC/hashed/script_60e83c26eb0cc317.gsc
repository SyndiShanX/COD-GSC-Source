/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_60e83c26eb0cc317.gsc
**********************************************/

#namespace join_team_aggregator;

function onplayerjointeam(player) {
  thread onplayerjointeamnospectator(player);

  if(isDefined(level.onjointeamcallbacks)) {
    foreach(callback in level.onjointeamcallbacks) {
      self[[callback]](player);
    }
  }

  level notify(#"player_joined_team", player);
  level notify(player.team + "_new_member");
}

function registeronplayerjointeamcallback(callback) {
  if(!isDefined(level.onjointeamcallbacks)) {
    level.onjointeamcallbacks = [];
  }

  level.onjointeamcallbacks[level.onjointeamcallbacks.size] = callback;
}

function onplayerjointeamnospectator(player) {
  player notify(#"hash_c4c3867ada721e30");

  if(player.sessionstate == "spectator") {
    player endon(#"death_or_disconnect");
    player endon(#"hash_c4c3867ada721e30");

    while(player.sessionstate == "spectator") {
      waitframe();
    }
  }

  if(isDefined(level.onjointeamnospectatorcallbacks)) {
    foreach(callback in level.onjointeamnospectatorcallbacks) {
      self[[callback]](player);
    }
  }
}

function registeronplayerjointeamnospectatorcallback(callback) {
  if(!isDefined(level.onjointeamnospectatorcallbacks)) {
    level.onjointeamnospectatorcallbacks = [];
  }

  level.onjointeamnospectatorcallbacks[level.onjointeamnospectatorcallbacks.size] = callback;
}