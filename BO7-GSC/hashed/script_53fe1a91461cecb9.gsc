/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_53fe1a91461cecb9.gsc
**********************************************/

#using scripts\mp\br\gametypes\br.gsc;
#using script_47a7dd805c87b33f;
#using script_7b1e082b2533e255;
#using scripts\mp\br\gametypes\br_ending.gsc;
#using scripts\common\utility;
#using scripts\mp\gamelogic;

#namespace ftue_infilexfil;

function function_d497210b108c1b30() {
  if(!(isDefined(level.player) && isDefined(level.allybot))) {
    return;
  }

  level.blackoverlay = ftue_utility::function_843d41bc87b22e7f("black", 0);
  level.blackoverlay.alpha = 1;
  level.player setstance("stand");
  level.allybot setstance("stand");
  level.blackoverlay fadeovertime(0.5);
  level.blackoverlay.alpha = 0;
  level.player setplayerangles((0, 50, 0));
  level.player playxcam("wz_gulag_player_acknowledge_r_xcam", 0, level.player.origin, (0, 55, 0));
  level.player playanimscriptsceneevent("scripted_scene", "wz_gulag_player_acknowledge_r_pistol");
  level.allybot playanimscriptsceneevent("scripted_scene", "wz_gulag_player_acknowledge_l");
  wait 4;
  level.blackoverlay fadeovertime(0.5);
  level.blackoverlay.alpha = 1;
  wait 0.5;
  level.player stopxcam();
  level.player stopanimscriptsceneevent();
  level.player setplayerangles(level.ftuedata.var_4dde55a6c96044a3);
  level.player setstance(level.ftuedata.var_4437967a27518457);
  level.allybot stopanimscriptsceneevent();
  level.allybot setstance(level.ftuedata.var_1e9ad18cc1dd3b9c);
  waitframe();
  level.blackoverlay fadeovertime(0.5);
  level.blackoverlay.alpha = 0;
}

function ftue_exfillaunch() {
  level endon(#"endingSceneStop");

  if(level.var_8767322e18918c3c) {
    return;
  }

  level.var_8767322e18918c3c = 1;
  level thread function_ef43efb395e84f2c();

  foreach(operator in level.players) {
    if(operator != level.players[0]) {
      operator player_utility::function_dbe5a52a6654a982();
      operator player_utility::function_9d378d725bb4831e("ftue_infilexfil::ftue_exfilLaunch()");
    }
  }

  level thread br::handleendgamesplash(level.player.team, 0);
  level.player setclientomnvar("ui_br_player_position", 1);
  wait 2;
  winners = [level.player];
  level.var_572d9d46430e6e25 = spawnStruct();
  level.var_572d9d46430e6e25.var_cb34d2b743970ba5 = "mgl_ftue_tutorial";
  br_ending::play_ending(winners);
  waitframe();
  function_488b3360ba7f6153();
  level notify(#"hash_2a09686c8b5c893e");
}

function function_ef43efb395e84f2c() {
  level endon(#"hash_2a09686c8b5c893e");
  hostplayer = gamelogic_mp::gethostplayer();

  if(!isDefined(hostplayer)) {
    return;
  }

  while(hostplayer buttonPressed("DPAD_LEFT")) {
    waitframe();
  }

  while(!hostplayer buttonPressed("DPAD_LEFT")) {
    waitframe();
  }

  level notify(#"endingSceneStop");
  br_ending::cleanup_ending(level.br_ending);
  function_488b3360ba7f6153();
}

function function_488b3360ba7f6153() {
  setomnvarforallclients("ui_world_fade", 1);
  setomnvarforallclients("ui_br_end_game_splash_type", 0);
  br_ending::function_d52030b44040d2ad([]);

  foreach(player in level.players) {
    if(player.hidehudenabled > 0) {
      player utility::hidehuddisable();
    }

    player cameraunlink();
    player stopxcam();
    player unlink();

    if(isDefined(player.player_rig)) {
      player.player_rig delete();
    }

    if(isDefined(player.__ending_origin)) {
      player setOrigin(player.__ending_origin);
    }

    player br_ending::player_abilities_enable();
    player.plotarmor = undefined;
    player.oobimmunity = undefined;
  }

  if(isDefined(level.br_ending)) {
    if(isDefined(level.br_ending.transientname)) {
      unloadinfiltransient(level.br_ending.transientname);
    }

    br_ending::cleanup_ending(level.br_ending);
    level.br_ending = undefined;
  }

  level.var_8767322e18918c3c = 0;
}