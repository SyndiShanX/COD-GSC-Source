/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_67509c766d136317.gsc
**********************************************/

#using script_11083f13727030d8;
#using script_353e34c229ca1589;
#using script_49ad4836e54c2e6b;
#using script_49e4a4c208f44b76;
#using scripts\common\callbacks;
#using scripts\mp\class;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\gamescore;
#using scripts\mp\gametypes\common;
#using scripts\mp\globallogic;
#using scripts\mp\hud_message;
#using scripts\mp\persistence;
#using scripts\mp\spawnlogic;

#namespace sticks;

function main() {
  globallogic::init();
  globallogic::setupcallbacks();
  allowed[0] = game_utility::getgametype();
  gameobjects::main(allowed);
  level.initializematchrules = &initializematchrules;
  [[level.initializematchrules]]();
  level thread game_utility_mp::reinitializematchrulesonmigration();
  updategametypedvars();
  callback::add(#"player_spawned", &onspawnplayer);
  callback::add(#"player_death", &onplayerkilled);
  level.onstartgametype = &onstartgametype;
  level.onplayerconnect = &onplayerconnect;
  level.getspawnpoint = &getspawnpoint;
  level.onnormaldeath = &onnormaldeath;
  level.onplayerscore = &onplayerscore;
  level.didhalfscorevoboost = 0;
  level.var_b9f5b44894d6b0f3 = 1;
  level.denyclasschoice = 1;
  level.bypassclasschoicefunc = &class::alwaysgamemodeclass;
  createloadouts();
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata(1);
}

function updategametypedvars() {
  common::updatecommongametypedvars();
  level.var_b9f5b44894d6b0f3 = getmatchrulesdata("commonOption", "overrideScoringOnExtraScore5") ?? 1;
  setDvar(@ "hash_a04518df9d9f211e", 0);
  setDvar(@ "hash_1c6e2fb602f2f4a3", level.var_b9f5b44894d6b0f3);
  setDvar(@ "meatshield_enabled", 0);
}

function onstartgametype() {
  setclientnamemode("auto_change");

  foreach(entry in level.teamnamelist) {
    game_utility_mp::setobjectivetext(entry, &"objectives/dm");

    if(level.splitscreen) {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/dm");
    } else {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/dm_score");
    }

    game_utility_mp::setobjectivehinttext(entry, &"objectives/dm_hint");
  }

  initspawns();
}

function initspawns() {
  spawnlogic::setactivespawnlogic(#"default");
  spawnkey = spawnlogic::function_d5c160a4110b573e();

  if(spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
    spawnlogic::function_e2bf4a9ddf11bc78(spawnkey);
  } else {
    spawnlogic::function_9bd2654564d3372d(#"start", #"start", "mp_dm_spawn_start", undefined, 1);
    spawnlogic::function_9bd2654564d3372d(#"primary", #"primary", "mp_dm_spawn");
    spawnlogic::function_9bd2654564d3372d(#"fallback", #"fallback", "mp_tdm_spawn_secondary", undefined, 1);
  }

  spawnlogic::finalizemap();
}

function getspawnpoint() {
  if(level.ingraceperiod) {
    if(level.ingraceperiod) {
      spawnpoints = spawnlogic::getstartspawnpoints();

      if(!isDefined(level.requiresminstartspawns)) {
        assert(spawnpoints.size != 0 || spawnpoints.size >= 8, "<dev string:x24>" + 8 + "<dev string:x3b>");
      }
    }
  }

  return spawnlogic::function_3f9d5fcfb93d4190(self);
}

function onspawnplayer(spawndata) {
  hud_message::function_ef4318a0090caa0f(#"kill");
  level notify(#"spawned_player");
}

function onnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  if(!level.didhalfscorevoboost) {
    attackerscore = attacker.pers["extraScore5"];

    if(attackerscore >= int(level.scorelimit * level.currentround - level.scorelimit / 2)) {
      thread dohalftimevo(attacker);
    }
  }
}

function onplayerkilled(deathdata) {
  if(deathdata.attacker == deathdata.victim || deathdata.meansofdeath == "MOD_SUICIDE") {
    deathdata.victim function_a66940b69c2f23b4();
  }
}

function onplayerscore(event, player, originalpoints, victim, eventinfo) {
  player stats::function_fe615555f60e88b9(player.pers["extrascore5"] + originalpoints);

  if(event == #"elimination_combataxe") {
    player stats::setextrascore0(player.pers["extrascore0"] + 1);
    player dialog::leaderdialogonplayer(#"humiliate", "gametype");
    victim function_a66940b69c2f23b4();
  }

  return originalpoints;
}

function function_a66940b69c2f23b4() {
  stats::function_fe615555f60e88b9(0);
  stats::setextrascore1(self.pers["extrascore1"] + 1);

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
    if(isDefined(self.leaderboarddata["setbacks"])) {
      self.leaderboarddata["setbacks"] = self.leaderboarddata["setbacks"] + 1;
    }

    if(isDefined(level.leaderboardfunc["setbacks"])) {
      [[level.leaderboardfunc["setbacks"]]](self, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:x49>");

    if(isDefined(self.pers["setbacks"])) {
      self.pers["setbacks"] = self.pers["setbacks"] + 1;
    }
  }

  persistence::statsetchild("round", "setbacks", self.pers["setbacks"]);
}

function dohalftimevo(attacker) {
  attacker dialog::leaderdialogonplayer("ffa_lead_first");
  newarray = arraysort(level.players, undefined, &compare_player_score);

  if(isDefined(newarray[1])) {
    newarray[1] dialog::leaderdialogonplayer("ffa_lead_second");
  }

  if(isDefined(newarray[2]) && newarray.size > 2) {
    newarray[2] dialog::leaderdialogonplayer("ffa_lead_third");
  }

  if(isDefined(newarray[newarray.size - 1]) && newarray.size > 3) {
    newarray[newarray.size - 1] dialog::leaderdialogonplayer("ffa_lead_last");
  }

  level.didhalfscorevoboost = 1;
}

function compare_player_score(left, right) {
  return left.pers["extrascore5"] >= right.pers["extrascore5"];
}

function onplayerconnect(player) {
  player class::function_e84a99f0f4904c66();
  player.pers["gamemodeLoadout"] = function_86e5b1603761ed9d();
  player stats::setextrascore2(player.pers["extrascore5"] ?? 0, "extrascore5");
}

function createloadouts() {
  level.var_bfecd355a230c40c = [];

  assert(isDefined(level.gametypebundle.var_14a374941dd4696c), "<dev string:x6f>");
  assert(level.gametypebundle.var_14a374941dd4696c.size == 1, "<dev string:xd5>");

  classtablebundle = getscriptbundle(level.gametypebundle.var_14a374941dd4696c[0].bundle);

  assert(isDefined(classtablebundle), "<dev string:xfd>");
  assert(classtablebundle.classlist.size == 1, "<dev string:xd5>");

  loadoutentry = classtablebundle.classlist[0];
  assert(isDefined(loadoutentry), "<dev string:x139>");
  var_79240becd50c909e = hashcat(%"classtableentry:", loadoutentry.entry);
  var_227506a321482ad6 = getscriptbundle(var_79240becd50c909e);
  assert(isDefined(var_227506a321482ad6), "<dev string:x175>");
  var_b07fcefd2263f569 = class::function_79947c7814a64d0e(var_227506a321482ad6);
  level.currentloadout = var_b07fcefd2263f569;
}

function function_86e5b1603761ed9d() {
  return level.currentloadout;
}

function ontimelimit() {
  winner = gamescore::gethighestscoringplayer();

  if(game["finalRound"] == 1) {
    thread gamelogic_mp::endgame(winner, game["end_reason"]["objective_completed"]);
    return;
  }

  thread gamelogic_mp::endgame(winner, game["end_reason"]["time_limit_reached"]);
}