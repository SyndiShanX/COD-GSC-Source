/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_61739882eb458f64.gsc
**********************************************/

#using script_cb233a7d6343014;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_86f844ae43f9b1c5;

function private autoexec __init__system__() {
  system::register(#"hash_bd0ce24cb7cc4dea", undefined, undefined, &post_main);
}

function private post_main() {
  thread function_db6504fb6e043374();
}

function private function_db6504fb6e043374() {
  if(!(isDefined(level.gamemodebundle) && isDefined(level.gamemodebundle.stealthbundle))) {
    return;
  }

  stealthbundle = getscriptbundle(level.gamemodebundle.stealthbundle);

  if(!isDefined(stealthbundle)) {
    return;
  }

  level.var_1a4b3b50ca681d7b = stealthbundle.var_c6d53ea21280fefe;
  level.var_568ec233752d286a = stealthbundle.spottedsfxname;
  utility::flag_wait("stealth_enabled");

  if(isDefined(level.stealth)) {
    level.stealth.fnthreatsightplayersightaudio = &threat_sight_player_sight_audio;
    level.stealth.fnthreatsightplayersightaudiocleanup = &threat_sight_player_sight_audio_cleanup;
    level utility::flag_set("threat_sight_audio_enabled");
  }
}

function private threat_sight_player_sight_audio(anycansee, maxthreat, willdebugprint) {
  assert(isPlayer(self));
  player = self;

  if(!(isDefined(player.stealth) && isDefined(level.var_1a4b3b50ca681d7b) && isDefined(level.var_568ec233752d286a))) {
    return;
  }

  if(player stealth_manager::anyone_in_combat()) {
    if((!isDefined(player.stealth.previousmaxthreat) || player.stealth.previousmaxthreat < 1) && !isDefined(player.stealth.var_6ee2977c1102e273)) {
      player playsoundtoplayer(level.var_568ec233752d286a, player);
      player.stealth.var_6ee2977c1102e273 = 1;
    }

    maxthreat = 0;
  } else if((!isDefined(player.stealth.previousmaxthreat) || player.stealth.previousmaxthreat <= 0) && maxthreat > 0 && maxthreat < 1) {
    if(!isDefined(player.stealth.var_916ebf2fa37e8b46)) {
      player playsoundtoplayer(level.var_1a4b3b50ca681d7b, player);
      player.stealth.var_916ebf2fa37e8b46 = 1;
    }
  } else if(player.stealth.previousmaxthreat > 0 && maxthreat <= 0) {
    player.stealth.var_916ebf2fa37e8b46 = undefined;
    player.stealth.var_6ee2977c1102e273 = undefined;
  } else if((!isDefined(player.stealth.previousmaxthreat) || player.stealth.previousmaxthreat < 1) && maxthreat >= 1) {
    if(!isDefined(player.stealth.var_6ee2977c1102e273)) {
      player playsoundtoplayer(level.var_568ec233752d286a, player);
      player.stealth.var_6ee2977c1102e273 = 1;
    }
  }

  player.stealth.previousmaxthreat = maxthreat;
}

function private threat_sight_player_sight_audio_cleanup() {
  assert(isPlayer(self));
  player = self;

  if(isDefined(player.stealth)) {
    player.stealth.var_916ebf2fa37e8b46 = undefined;
    player.stealth.var_6ee2977c1102e273 = undefined;
    player.stealth.previousmaxthreat = undefined;
  }
}