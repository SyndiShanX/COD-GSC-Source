/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7ca947eb17954434.gsc
**********************************************/

#using script_49e4a4c208f44b76;
#using scripts\common\utility;
#using scripts\mp\matchdata;

#namespace game_utility_mp;

function game_utility_mp_init() {
  utility::registersharedfunc(#"game_utility", #"gettimesincegamestart", &game_utility_mp_gettimesincegamestart);
}

function game_utility_mp_gettimesincegamestart() {
  return matchdata::gettimefrommatchstart(gettime());
}

function function_486a77b9c5d2bd09() {
  switch (game_utility::getgametype()) {
    case #"hash_1e4846dca3ccf38":
    case #"hash_ca6516c10db2c95":
    case #"hash_18e1b9ff1e247c84":
    case #"hash_7f9c384a34cc392f":
    case #"hash_9a6f07d0214a87db":
    case #"hash_c065cef60f38490a":
    case #"hash_c7f4420f385eeb3d":
      return true;
    default:
      return false;
  }

  return false;
}

function modeusesgroundwarteamoobtriggers(trigger) {
  if(isDefined(trigger.script_team)) {
    switch (game_utility::getgametype()) {
      case #"hash_1e4846dca3ccf38":
      case #"hash_ca6516c10db2c95":
      case #"hash_18e1b9ff1e247c84":
      case #"hash_7f9c384a34cc392f":
      case #"hash_9a6f07d0214a87db":
      case #"hash_c065cef60f38490a":
      case #"hash_c7f4420f385eeb3d":
        return true;
      default:
        return false;
    }
  }

  return true;
}