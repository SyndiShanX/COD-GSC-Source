/***************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\fr.gsc
***************************************/

#using script_1e423a56bab234bd;
#using scripts\common\activity_nexus\activity_player_common.gsc;
#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_60e2a37437417e6d;
#using script_7a471b80bc5ba3b1;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\player_broadcasting;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\bradley_spawner;
#using scripts\mp\gametypes\common;
#using scripts\mp\globallogic;
#using scripts\mp\spawnlogic;

#namespace fr;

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
  level.onstartgametype = &onstartgametype;
  level.getspawnpoint = &getspawnpoint;
  level.onnormaldeath = &onnormaldeath;
  level.modeonspawnplayer = &onspawnplayer;
  level.onplayerkilled = &onplayerkilled;
  game["dialog"]["gametype"] = "gametype_tdm";
  game["dialog"]["boost"] = "boost_tdm";
  game["dialog"]["offense_obj"] = "boost_tdm";
  game["dialog"]["defense_obj"] = "boost_tdm";

  if(game_utility_mp::matchmakinggame()) {
    level.shouldgamelobbyremainintact = &shouldgamelobbyremainintact;
  }

  fr_safehouse::fr_safehouse_init();
  fr_activities::function_28c73955d5c2fd05();
  function_e498cfaad2126041();
  player_broadcasting::function_7fc000126b792810();

  if(getdvarint(@ "hash_3a0783f0e1830d67", 0)) {
    namespace_da4330528ad516c8::function_a6c5a773a1a531d0();
    fr_activities::function_4f99b92fc4adb8d("test_0");
  }
}

function function_e498cfaad2126041() {
  activity_common::function_3abef4d1ee430ea4();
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

  if(isDefined(level.initspawnsoverridefunc)) {
    [[level.initspawnsoverridefunc]]();
  } else {
    initspawns();
  }

  bradley_spawner::inittankspawns();

  if(getdvarint(@ "hash_3a0783f0e1830d67", 0)) {
    fr_activities::function_72bde6a92d906b41("test_0");
  }
}

function updategametypedvars() {
  common::updatecommongametypedvars();
}

function initspawns() {
  spawnlogic::function_6dbabb72223a4bca();
  spawnlogic::setactivespawnlogic(#"default");
  spawnlogic::addstartspawnpoints("mp_tdm_spawn_allies_start");
  spawnlogic::addstartspawnpoints("mp_tdm_spawn_axis_start");
  spawnlogic::addspawnpointslegacy(game["attackers"], "mp_tdm_spawn_allies_start");
  spawnlogic::addspawnpointslegacy(game["defenders"], "mp_tdm_spawn_axis_start");
  attackers = spawnlogic::getspawnpointarray("mp_tdm_spawn_allies_start");
  defenders = spawnlogic::getspawnpointarray("mp_tdm_spawn_axis_start");
  spawnlogic::registerspawnset(#"start_attackers", attackers);
  spawnlogic::registerspawnset(#"start_defenders", defenders);
  spawnlogic::addspawnpointslegacy("allies", "mp_tdm_spawn");
  spawnlogic::addspawnpointslegacy("axis", "mp_tdm_spawn");
  spawnlogic::addspawnpointslegacy("allies", "mp_tdm_spawn_secondary", 1, 1);
  spawnlogic::addspawnpointslegacy("axis", "mp_tdm_spawn_secondary", 1, 1);
  spawns = spawnlogic::getspawnpointarray("mp_tdm_spawn");
  spawnssecondary = spawnlogic::getspawnpointarray("mp_tdm_spawn_secondary");
  spawnlogic::registerspawnset(#"primary", spawns);
  spawnlogic::registerspawnset(#"fallback", spawnssecondary);
  spawnlogic::finalizemap();
}

function getspawnpoint() {
  spawnteam = self.pers["team"];
  spawnpoint = undefined;

  if(spawnlogic::shoulduseteamstartspawn()) {
    if(spawnteam == game["attackers"]) {
      spawnlogic::activatespawnset(#"start_attackers", 1);
      spawnpoint = spawnlogic::getspawnpointlegacy(self, spawnteam, undefined, #"start_attackers");
    } else {
      spawnlogic::activatespawnset(#"start_defenders", 1);
      spawnpoint = spawnlogic::getspawnpointlegacy(self, spawnteam, undefined, #"start_defenders");
    }
  } else {
    spawnlogic::activatespawnset(#"primary", 1);
    spawnpoint = spawnlogic::getspawnpointlegacy(self, spawnteam, undefined, #"fallback");
  }

  return spawnpoint;
}

function onspawnplayer(revivespawn) {
  if(level.fr_safehouse_enabled) {
    fr_safehouse::fr_safehouse_enter();
  }

  namespace_e55955ff7520be97::function_ecea5c2a0aaa9c90(self);
}

function onnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  common::oncommonnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon);
}

function onplayerkilled(einflictor, attacker, idamage, smeansofdeath, objweapon, vdir, shitloc, psoffsettime, deathanimduration, killid) {}

function shouldgamelobbyremainintact() {
  axisscore = int(game["teamScores"]["axis"]);
  alliesscore = int(game["teamScores"]["allies"]);
  differential = axisscore - alliesscore;
  return differential < 10;
}