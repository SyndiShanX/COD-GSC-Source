/**************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\utility\disconnect_event_aggregator.gsc
**************************************************************/

#namespace disconnect_event_aggregator;

function rundisconnectcallbacks(player) {
  if(!isDefined(level.ondisconnecteventcallbacks)) {
    level.ondisconnecteventcallbacks = [];
  }

  foreach(callback in level.ondisconnecteventcallbacks) {
    level thread[[callback]](player);
  }
}

function function_589bed54937d9441(player) {
  if(!isDefined(level.var_dccc3fee13c73343)) {
    level.var_dccc3fee13c73343 = [];
  }

  foreach(callback in level.var_dccc3fee13c73343) {
    level thread[[callback]](player);
  }
}

function function_c57c9f42e530d106(player) {
  if(!isDefined(level.var_b067ee7bb3d45b0e)) {
    level.var_b067ee7bb3d45b0e = [];
  }

  foreach(callback in level.var_b067ee7bb3d45b0e) {
    level[[callback]](player);
  }
}

function registerondisconnecteventcallback(callback) {
  if(!isDefined(level.ondisconnecteventcallbacks)) {
    level.ondisconnecteventcallbacks = [];
  }

  level.ondisconnecteventcallbacks[level.ondisconnecteventcallbacks.size] = callback;
}

function function_11efe509aba577f7(callback) {
  if(!isDefined(level.var_dccc3fee13c73343)) {
    level.var_dccc3fee13c73343 = [];
  }

  level.var_dccc3fee13c73343[level.var_dccc3fee13c73343.size] = callback;
}

function function_f460203966e88ab0(callback) {
  if(!isDefined(level.var_b067ee7bb3d45b0e)) {
    level.var_b067ee7bb3d45b0e = [];
  }

  level.var_b067ee7bb3d45b0e[level.var_b067ee7bb3d45b0e.size] = callback;
}