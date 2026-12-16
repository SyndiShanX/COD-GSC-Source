/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\utility\join_squad_aggregator.gsc
********************************************************/

#namespace join_squad_aggregator;

function onplayerjoinsquad(player) {
  if(!isDefined(level.onjoinsquadcallbacks)) {
    level.onjoinsquadcallbacks = [];
  }

  foreach(callback in level.onjoinsquadcallbacks) {
    self[[callback]](player);
  }
}

function registeronplayerjoinsquadcallback(callback) {
  if(!isDefined(level.onjoinsquadcallbacks)) {
    level.onjoinsquadcallbacks = [];
  }

  level.onjoinsquadcallbacks[level.onjoinsquadcallbacks.size] = callback;
}

function function_3efb30390246d5d1(player) {
  if(!isDefined(level.var_a0608b4c1593ab84)) {
    level.var_a0608b4c1593ab84 = [];
  }

  foreach(callback in level.var_a0608b4c1593ab84) {
    self[[callback]](player);
  }
}

function function_ced28cc2c2efdabf(callback) {
  if(!isDefined(level.var_a0608b4c1593ab84)) {
    level.var_a0608b4c1593ab84 = [];
  }

  level.var_a0608b4c1593ab84[level.var_a0608b4c1593ab84.size] = callback;
}