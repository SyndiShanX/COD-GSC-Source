/*******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\selftest\test_selftest_get_player.gsc
*******************************************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_player;

#namespace test_selftest_get_player;

function event_handler[testautomation] main() {
  autotests::function_af110396fd3e2290(#"test_selftest_get_player", #"test", &function_749fab9fb8e11de7, &setup);
}

function setup() {
  return autotests::function_5c8c87763724c132();
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  return false;
}