/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_361edaa2bbfe16a4.gsc
**********************************************/

#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using scripts\common\callbacks;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\common;
#using scripts\mp\globallogic;
#using scripts\mp\spawnlogic;

#namespace template;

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
  callback::add(#"player_spawned", &onspawnplayer);
  level.teambased = 1;
  level.onstartgametype = &onstartgametype;
  level.getspawnpoint = &getspawnpoint;
  level.onnormaldeath = &onnormaldeath;

  if(game_utility_mp::matchmakinggame()) {
    level.shouldgamelobbyremainintact = &shouldgamelobbyremainintact;
  }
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
    game_utility_mp::setobjectivetext(entry, &"objectives/template");

    if(level.splitscreen) {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/template");
    } else {
      game_utility_mp::setobjectivescoretext(entry, &"hash_1ffc5eb0426f6ae4");
    }

    game_utility_mp::setobjectivehinttext(entry, &"hash_36076ec9adea0ac3");
  }

  if(isDefined(level.initspawnsoverridefunc)) {
    [[level.initspawnsoverridefunc]]();
    return;
  }

  initspawns();
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
}

function updategametypedvars() {
  common::updatecommongametypedvars();
}

function initspawns() {
  if(getdvarint(@ "hash_742caa13b3c2e685")) {
    return;
  }

  spawnlogic::function_6dbabb72223a4bca();
  spawnlogic::setactivespawnlogic(#"default");
  spawnkey = spawnlogic::function_d5c160a4110b573e();

  if(spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
    spawnlogic::function_3cdbb94b81729d5f(spawnkey);
  } else {
    spawnlogic::function_9bd2654564d3372d(#"start", #"start_attackers", "mp_tdm_spawn_allies_start", game["attackers"]);
    spawnlogic::function_9bd2654564d3372d(#"start", #"start_defenders", "mp_tdm_spawn_axis_start", game["defenders"]);
    spawnlogic::function_17e08e497a9b4136(#"primary", #"primary", "mp_tdm_spawn");
    spawnlogic::function_17e08e497a9b4136(#"fallback", #"fallback", "mp_tdm_spawn_secondary", 1);
  }

  spawnlogic::finalizemap();
}

function getspawnpoint() {
  return spawnlogic::function_3f9d5fcfb93d4190(self);
}

function onspawnplayer(spawndata) {}

function onnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  common::oncommonnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon);
}

function shouldgamelobbyremainintact() {
  axisscore = int(game["teamScores"]["axis"]);
  alliesscore = int(game["teamScores"]["allies"]);
  differential = axisscore - alliesscore;
  return differential < 10;
}