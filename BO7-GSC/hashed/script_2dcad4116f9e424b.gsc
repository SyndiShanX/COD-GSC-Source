/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2dcad4116f9e424b.gsc
**********************************************/

#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_596b87215f1ff115;
#using scripts\common\create_script_utility;
#using scripts\common\utility;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\bradley_spawner;
#using scripts\mp\gametypes\common;
#using scripts\mp\globallogic;
#using scripts\mp\hud_message;
#using scripts\mp\spawnlogic;

#namespace training_course;

function main() {
  globallogic::init();
  globallogic::setupcallbacks();
  create_script_utility::initialize_create_script();
  allowed[0] = game_utility::getgametype();
  gameobjects::main(allowed);

  if(isbrgamemode()) {
    level.brenableagents = 1;
  }

  if(isusingmatchrulesdata()) {
    level.initializematchrules = &initializematchrules;
    [[level.initializematchrules]]();
    level thread game_utility_mp::reinitializematchrulesonmigration();
  } else {
    game_utility_mp::registerroundswitchdvar(game_utility::getgametype(), 0, 0, 9);
    game_utility_mp::registertimelimitdvar(game_utility::getgametype(), 1200);
    game_utility_mp::registerscorelimitdvar(game_utility::getgametype(), 75);
    game_utility_mp::registerroundlimitdvar(game_utility::getgametype(), 1);
    game_utility_mp::registerwinlimitdvar(game_utility::getgametype(), 1);
    game_utility_mp::registernumlivesdvar(game_utility::getgametype(), 0);
    game_utility_mp::registerhalftimedvar(game_utility::getgametype(), 0);
    game_utility_mp::function_d582c4f1d2f80ada(game_utility::getgametype(), 1);
  }

  updategametypedvars();
  level.onstartgametype = &function_ed1d01f8ea617e92;
  level.onnormaldeath = &onnormaldeath;
  level.modeonspawnplayer = &onspawnplayer;
  level.ontimelimit = &ontimelimit;
  level.weapondropfunction = &dropweaponfordeath;
  level.getspawnpoint = &getspawnpoint;
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
  setdynamicdvar(@ "scr_war_promode", 0);
  level.gametype = "training_course";
  setDvar(@ "hash_c11db9baa9e5bc9b", 1);
  setDvar(@ "scr_game_graceperiod", 15);
  setDvar(@ "scr_outofboundstime", 5);
  setDvar(@ "hash_e4187d1543c7477e", 0);
  setDvar(@ "hash_a2e7d8fdf5d91dd9", 1);
  setDvar(@ "hash_e94e38873c94b670", 1);
  level.istrainingcourse = 1;
  level.forcedend = 1;
  level.var_42440e0ca1525e31 = 1;
  level.roundenddelay = 0.5;
  level.allowperks = 0;
  level.var_93ad4d46e1702943 = 1;
  level.skipfinalkillcam = 1;
  level.weaponxpenabled = 0;
  level.playerxpenabled = 0;
  level.disableforfeit = 1;

  if(isbrgamemode()) {
    level.skipprematch = 1;
    level.skipprematchdropspawn = 1;
    level.prematchperiodend = 0;
    level.br_infils_disabled = 1;
    level.br_circle_disabled = 1;
    setDvar(@ "hash_18afe7a288a4b1e4", 1);
    setDvar(@ "hash_98f4cdf3fa51a9d0", 1);
  }
}

function getspawnpoint() {
  spawnarray = spawnlogic::getspawnpointarray("mp_spawn_point");

  if(!isDefined(spawnarray) || spawnarray.size == 0) {
    spawnarray = spawnlogic::getspawnpointarray("mp_tdm_spawn");
  }

  player_origin = self getorigin();
  closest_point = undefined;
  closest_distance = 100000000;
  map_name = game_utility::getmapname();
  var_85d6781e9982af1 = map_name == "mp_t10_island" || map_name == "mp_t10_trainingcourse";

  foreach(spawnpoint in spawnarray) {
    if(var_85d6781e9982af1 && utility::ispointinsidecircle(spawnpoint.origin, function_d58310d0f1d16d43((-30514, -57161, 290), self.var_349ee6f8c30659f1), 75)) {
      continue;
    }

    current_distance = distance(spawnpoint.origin, player_origin);

    if(current_distance < closest_distance) {
      closest_distance = current_distance;
      closest_point = spawnpoint;
    }
  }

  spawnpoint = closest_point;
  spawnpoint.origin = getgroundposition(spawnpoint.origin, 15);
  return spawnpoint;
}

function function_ed1d01f8ea617e92() {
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
  utility::flag_init("match_start");
  level thread function_98dc6c565066d4b4();
}

function function_98dc6c565066d4b4() {
  level endon(#"game_ended");
  level waittill(#"matchstarttimer_done");
  utility::flag_set("match_start");
}

function updategametypedvars() {
  common::updatecommongametypedvars();
}

function onspawnplayer(revivespawn) {
  hud_message::function_ef4318a0090caa0f(#"kill");
}

function onnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  common::oncommonnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon);
}

function dropweaponfordeath(attacker, smeansofdeath, weaponoverride, damage) {}

function ontimelimit() {
  if(!isDefined(level.var_d95b674c4a3e8f05)) {
    if(isDefined(level.var_5cda5e5f3aa0d6cb)) {
      game["winner"] = [[level.var_5cda5e5f3aa0d6cb]](team_utility::getotherteam(level.players[0].team));
    } else {
      game["winner"] = team_utility::getotherteam(level.players[0].team);
    }

    thread gamelogic_mp::endgame(game["winner"], game["end_reason"]["time_limit_reached"]);
    level.var_d95b674c4a3e8f05 = 1;
  }
}

function function_d58310d0f1d16d43(original_origin, var_349ee6f8c30659f1) {
  var_49255a1f4a4e4a18 = level.var_714c7ea0347def6a[var_349ee6f8c30659f1];

  if(var_49255a1f4a4e4a18) {
    offset_struct = var_49255a1f4a4e4a18["instance_offset"];

    if(offset_struct) {
      return (original_origin + offset_struct.origin);
    }
  }

  return original_origin;
}