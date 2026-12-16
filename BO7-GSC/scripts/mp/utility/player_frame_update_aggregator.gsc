/*****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\utility\player_frame_update_aggregator.gsc
*****************************************************************/

#using scripts\mp\flags;

#namespace player_frame_update_aggregator;

function init() {
  level.playerframeupdatecallbacks = [];
  level thread runupdates();
}

function runupdates() {
  level endon(#"game_ended");
  flags::gameflagwait("prematch_done");

  if(level.playerframeupdatecallbacks.size == 0) {
    level.playerframeupdatecallbacks = undefined;
    return;
  }

  while(true) {
    foreach(player in level.players) {
      foreach(callback in level.playerframeupdatecallbacks) {
        player[[callback]]();
      }
    }

    waitframe();
  }
}

function registerplayerframeupdatecallback(callback) {
  assert(!game["<dev string:x24>"], "<dev string:x30>");

  if(!isDefined(level.playerframeupdatecallbacks)) {
    level.playerframeupdatecallbacks = [];
  }

  level.playerframeupdatecallbacks[level.playerframeupdatecallbacks.size] = callback;
}