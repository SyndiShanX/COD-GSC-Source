/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\bots\bots_gametype_conflict.gsc
******************************************************/

#using script_4a941421347ff7df;
#using scripts\mp\bots\bots_gametype_mp_super;

#namespace bots_gametype_conflict;

function main() {
  setup_callbacks();
}

function setup_callbacks() {
  bots_gametype_mp_super::initialize(&function_829c13d5f5b6c2d5);
}

function private function_829c13d5f5b6c2d5(mind_personality) {
  decisions = mind_config::function_d7308b3b2b54a661();
  decisions[decisions.size] = "ControlFob";
  return decisions;
}