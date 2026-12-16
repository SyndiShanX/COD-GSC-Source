/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\juggernaut_mp.gsc
****************************************************/

#using script_3b191b2e09722437;
#using scripts\mp\killstreaks\juggernaut.gsc;
#using scripts\common\callbacks;
#using scripts\mp\hud_message;
#using scripts\mp\killstreaks\killstreaks;

#namespace juggernaut_mp;

function init() {
  if(!isDefined(level.killstreaksetups["juggernaut"])) {
    killstreaks::registerkillstreak("juggernaut", &juggernaut::tryusejuggernautfromstruct);
    callback::add(#"player_spawned", &jugg_registeronplayerspawncallback);
    callback::add(#"hash_dff7cb7b68f75deb", &function_83b7c3c81cbe9a3c);
  }
}

function jugg_registeronplayerspawncallback(function) {}

function private function_83b7c3c81cbe9a3c(params) {
  game_object = params.game_object;
  player = params.player;

  if(!player.isjuggernaut || gameobjects_common::function_4ef76e3b34a88a08(game_object) != #"hash_2095ec3bdbd63649") {
    return true;
  }

  player hud_message::showerrormessage(%"killstreaks/jugg_cannot_be_picked_up", undefined, 5);
  return false;
}