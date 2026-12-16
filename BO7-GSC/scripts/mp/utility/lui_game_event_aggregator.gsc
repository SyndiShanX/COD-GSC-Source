/************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\utility\lui_game_event_aggregator.gsc
************************************************************/

#namespace lui_game_event_aggregator;

function init() {
  level thread onplayerconnect();
}

function onplayerconnect() {
  function_78b4de56e3c7923a();
  level notify(#"hash_530062dd71d753bc");

  for(;;) {
    level waittill(#"connected", player);
    player thread onplayerconnected();
  }
}

function registeronluieventcallback(callback, channel = "__all__") {
  function_78b4de56e3c7923a();

  if(!isDefined(level.var_9398dff023585316[channel])) {
    level.var_9398dff023585316[channel] = [];
  }

  level.var_9398dff023585316[channel][level.var_9398dff023585316[channel].size] = callback;
}

function onplayerconnected() {
  self endon(#"disconnect");
  level endon(#"game_ended");

  for(;;) {
    self waittill(#"luinotifyserver", channel, val);

    if(isDefined(level.var_9398dff023585316[channel])) {
      foreach(callback in level.var_9398dff023585316[channel]) {
        self[[callback]](channel, val);
      }
    }

    foreach(callback in level.var_9398dff023585316["__all__"]) {
      self[[callback]](channel, val);
    }
  }
}

function function_78b4de56e3c7923a() {
  if(!isDefined(level.var_9398dff023585316)) {
    level.var_9398dff023585316 = [];
  }

  if(!isDefined(level.var_9398dff023585316["__all__"])) {
    level.var_9398dff023585316["__all__"] = [];
  }
}