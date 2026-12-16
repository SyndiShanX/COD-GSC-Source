/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\benchmark.gsc
**********************************************/

#using script_315aa86810d944c;
#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\bradley_spawner;
#using scripts\mp\gametypes\common;
#using scripts\mp\globallogic;
#using scripts\mp\hud_message;
#using scripts\mp\spawnlogic;

#namespace benchmark;

function main() {
  if(getDvar(@ "g_mapname") == "mp_background") {
    return;
  }

  globallogic::init();
  globallogic::setupcallbacks();
  allowed[0] = game_utility::getgametype();
  gameobjects::main(allowed);
  level.initializematchrules = &initializematchrules;
  [[level.initializematchrules]]();
  level thread game_utility_mp::reinitializematchrulesonmigration();
  updategametypedvars();
  level.teambased = 1;
  level.disableforfeit = 1;
  level.onstartgametype = &onstartgametype;
  level.getspawnpoint = &getspawnpoint;
  level.onnormaldeath = &onnormaldeath;
  level.modeonspawnplayer = &onspawnplayer;
  level.endgame = &benchmarkendgame;

  if(namespace_ea83ef75335221dd::function_1213863ac8d76692()) {
    thread namespace_ea83ef75335221dd::function_309c07effd44c8f1();
  }
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
  setdynamicdvar(@ "scr_war_promode", 0);
}

function onstartgametype() {
  setclientnamemode("auto_change");

  if(!isDefined(game["switchedsides"])) {
    game["switchedsides"] = 0;
  }

  if(game["switchedsides"]) {
    oldattackers = game["attackers"];
    olddefenders = game["defenders"];
    game["attackers"] = olddefenders;
    game["defenders"] = oldattackers;
  }

  foreach(entry in level.teamnamelist) {
    game_utility_mp::setobjectivetext(entry, &"objectives/war");

    if(level.splitscreen) {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/war");
    } else {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/war_score");
    }

    game_utility_mp::setobjectivehinttext(entry, &"objectives/war_hint");
  }

  bradley_spawner::inittankspawns();
}

function updategametypedvars() {
  common::updatecommongametypedvars();
}

function getspawnpoint() {
  spawnarray = spawnlogic::getspawnpointarray("mp_spawn_point");

  if(!isDefined(spawnarray) || spawnarray.size == 0) {
    spawnarray = spawnlogic::getspawnpointarray("mp_tdm_spawn");
  }

  return spawnarray[0];
}

function onspawnplayer(revivespawn) {
  hud_message::function_ef4318a0090caa0f(#"kill");
}

function onnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  common::oncommonnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon);
}

function benchmarkendgame(winner, endreasontext, nukedetonated) {
  if(level.gameended) {
    return;
  }

  playerendmatch();
  setclientmatchdata("isPublicMatch", 0);
  sendclientmatchdata();
  level notify(#"hash_ee6c6cbce51ca4db");
  exitlevel(0);
  level.gameended = 1;
}