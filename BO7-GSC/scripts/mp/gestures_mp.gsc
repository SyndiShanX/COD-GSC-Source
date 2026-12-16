/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gestures_mp.gsc
**************************************/

#using scripts\mp\gestures.gsc;
#using script_76a9469bdb2c8bb1;
#using scripts\common\notetrack;

#namespace gestures_mp;

function init_mp() {
  lui_game_event_aggregator::registeronluieventcallback(&gestures::watchradialgestureactivation);
  notetrack::function_b25e047f92f346cb();
}