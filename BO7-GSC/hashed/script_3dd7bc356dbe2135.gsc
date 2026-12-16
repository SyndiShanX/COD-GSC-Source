/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3dd7bc356dbe2135.gsc
**********************************************/

#using script_1d517e4b72132535;
#using script_260830c4068c44eb;
#using script_4cd4ef577b89a116;
#using script_cb233a7d6343014;

#namespace init;

function main() {
  stealth_manager::main();
}

function set_stealth_mode(enabled, musichidden, musicspotted) {
  if(enabled) {
    if(isDefined(musichidden) && isDefined(musicspotted)) {
      level thread utility::stealth_music(musichidden, musicspotted);
    }

    level thread threat_sight::threat_sight_set_enabled(1);

    foreach(player in level.players) {
      player thread player::main();
    }
  } else {
    level thread utility::stealth_music_stop();
    level thread threat_sight::threat_sight_set_enabled(0);
  }

  if(isDefined(level.stealth.fnsetstealthmode)) {
    level thread[[level.stealth.fnsetstealthmode]](enabled, musichidden, musicspotted);
  }
}