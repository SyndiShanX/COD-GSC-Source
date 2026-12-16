/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2e781d07aab11f1f.gsc
**********************************************/

#using script_11083f13727030d8;
#using script_353e34c229ca1589;
#using script_44cd18225e55c2ac;
#using script_5ad24b30e5045cbe;
#using script_734dce84c468439b;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\game_utility;
#using scripts\common\utility;
#using scripts\mp\agents\agent_utility;
#using scripts\mp\class;
#using scripts\mp\damage;
#using scripts\mp\dev;
#using scripts\mp\gametypes\common;
#using scripts\mp\hostmigration;
#using scripts\mp\matchrecording;
#using scripts\mp\mp_agent_damage;
#using scripts\mp\playerlogic;
#using scripts\mp\spawnlogic;
#using scripts\mp\teams;
#using scripts\mp\weapons;

#namespace globallogic;

function init() {
  class::init();
  level.leanthread = getdvarint(@ "scr_runlean_playerthread_count", 0) == 1;
  level.script = tolower(getDvar(@ "g_mapname"));
  level.gametype = getgametypenamekey();
  level.codcasterenabled = iscodcasterenabled();
  level.systemlink = getdvarint(@ "systemlink", 0) == 1;
  level.splitscreen = issplitscreen();
  level.onlinegame = getdvarint(@ "onlinegame");
  level.rankedmatch = level.onlinegame && !getdvarint(@ "xblive_privatematch") || getdvarint(@ "force_ranking");
  level.matchmakingmatch = level.onlinegame && !getdvarint(@ "xblive_privatematch");
  level.playerxpenabled = level.matchmakingmatch || getdvarint(@ "force_challenges");
  level.weaponxpenabled = level.playerxpenabled;
  level.challengesallowed = level.playerxpenabled || getdvarint(@ "force_challenges");
  level.enforceantiboosting = level.playerxpenabled || level.weaponxpenabled || level.challengesallowed;
  level.onlinestatsenabled = 0;
  level.var_cc0c7bf608489ed8 = level.rankedmatch;
  level.leagueplaymatch = getdvarint(@ "online_matchmaking_is_league_play");
  level.var_309e3d9dac389de6 = getdvarint(@ "online_matchmaking_is_league_play_br");
  level.var_29b966035bd23252 = level.gametypebundle.var_482de5aa696344bc;
  level.var_1ca6e1d1e2be7825 = level.gametypebundle.var_1a8bcc88ca747a7a;
  level.starttimeutcseconds = getsystemtime();
  level.disablespawncamera = 1;
  stats::setplayerdatagroups();
  level callback::add(#"register_team_data", &function_fed950ba91b95eca);
  level.teambased = 0;
  println("<dev string:x24>" + gettime());
  level.objectivebased = 0;
  level.endgameontimelimit = 1;
  level.showingfinalkillcam = 0;
  level.tispawndelay = getdvarint(@ "scr_tispawndelay", 5);
  level.halftimetype = "halftime";
  level.lastscorestatustime = 0;
  level.waswinning = "none";
  level.lastslowprocessframe = 0;
  level.postroundtime = 4.5;
  level.var_73901a2668e61a98 = [];

  if(utility::issharedfuncdefined(#"seasonalevents", #"init")) {
    level utility::callsharedfunc(#"seasonalevents", #"init");
  }

  registerdvars();

  if(getdvarint(@ "hash_ff213c5a6a5e05e4", 0) == 1) {
    thread function_58cb0ace0cb9d3bb();
  }

  class::function_3ffe6bf4c4104c66();
}

function endmatchonhostdisconnect() {
  level endon(#"game_ended");

  for(;;) {
    level waittill(#"connected", player);

    if(player ishost()) {
      host = player;
      break;
    }
  }

  host waittill(#"disconnect");
  thread namespace_2c0a06b7d96890b6::endgame("draw", game["end_reason"]["host_ended_game"]);
}

function function_58cb0ace0cb9d3bb() {
  wait 1;

  while(level.players.size < 1) {
    wait 0.5;
  }

  wait 0.5;
  level notify(#"game_ended");
  exitlevel();
}

function registerdvars() {
  if(getdvarint(@ "hash_e6afce2cf5cf7515") != 1) {
    setomnvar("ui_nuke_end_milliseconds", 0);
  }

  setDvar(@ "scr_force_team", "allies");
  setDvar(@ "ui_danger_team", "");
  setDvar(@ "ui_inhostmigration", 0);
  setDvar(@ "compassmaxrange", 1750);
  var_af7b684de166577d = getdvarint(@ "hash_ff21d0d18916f3a1", 0);

  switch (var_af7b684de166577d) {
    case 0:
    case 2:
    case 3:
      level.forcethirdperson = 0;
      break;
    case 1:
      level.forcethirdperson = 1;
      break;
  }

  registerfalldamagedvars();
  function_e4725b747d6d9d69();
}

function registerfalldamagedvars() {
  if(game_utility_mp::function_166654fc96d0736a()) {
    setDvar(@ "bg_falldamageminheight", getdvarint(@ "hash_94069a337a93a89b", 225));
    setDvar(@ "bg_falldamagemaxheight", getdvarint(@ "hash_d11490616a51a529", 560));
    setDvar(@ "bg_softlandingminheight", getdvarint(@ "hash_99d9497632f068ba", 225));
    setDvar(@ "bg_softlandingmaxheight", getdvarint(@ "hash_93f558c7badc14dc", 560));
    return;
  }

  setDvar(@ "bg_falldamageminheight", getdvarint(@ "hash_4d470a3b2b80b664", 225));
  setDvar(@ "bg_falldamagemaxheight", getdvarint(@ "hash_10826d4cf35bf8d2", 375));
  setDvar(@ "bg_softlandingminheight", getdvarint(@ "hash_7b1fae09721b4bb", 225));
  setDvar(@ "bg_softlandingmaxheight", getdvarint(@ "hash_b79b68895c651349", 375));
}

function function_e4725b747d6d9d69() {
  setDvar(@ "lui_show_turret_overheat", 1);
  setDvar(@ "bg_turretoverheatreset", 1);
}

function setupcallbacks() {
  setdefaultcallbacks();
  common::setupcommoncallbacks();
  level.getspawnpoint = &utility::empty_init_func;
  level.onspawnplayer = &common::onspawnplayercommon;
  level.onplayerkilledcommon = &common::onplayerkilledcommon;
  level.onrespawndelay = &utility::empty_init_func;
  level.ontimelimit = &namespace_2c0a06b7d96890b6::default_ontimelimit;
  level.onhalftime = &namespace_2c0a06b7d96890b6::default_onhalftime;
  level.ondeadevent = &namespace_2c0a06b7d96890b6::default_ondeadevent;
  level.ononeleftevent = &namespace_2c0a06b7d96890b6::default_ononeleftevent;
  level.onprecachegametype = &utility::empty_init_func;
  level.onstartgametype = &onstartgametype;
  level.onplayerkilled = &utility::empty_init_func;

  if(!game_utility_mp::lpcfeaturegated()) {
    level.matchrecording_init = &matchrecording::init;
  }

  level.weaponmapfunc = &weapon::mapweapon;
  level.initagentscriptvariables = &agent_utility::initagentscriptvariables;
  level.setagentteam = &agent_utility::set_agent_team;
  level.agentvalidateattacker = &damage::_validateattacker;
  level.agentfunc = &agent_utility::agentfunc;
  level.addtocharactersarray = &namespace_e4660467b9c59405::addtocharactersarray;
  level.prematchallowfunc = &playerlogic::playerprematchallow;
  level.updategameevents = &namespace_2c0a06b7d96890b6::updategameevents;
  level.updatetimerpausedness = &namespace_2c0a06b7d96890b6::updatetimerpausedness;
  level.matchstarttimer = &namespace_2c0a06b7d96890b6::matchstarttimer;
  level.var_871c7d9fbeeb5187 = &namespace_2c0a06b7d96890b6::function_871c7d9fbeeb5187;

  if(getbuildversion() != "SHIP") {
    level.devinit = &dev_mp::init;
  }

  mp_agent_damage::register_ai_damage_callbacks();
}

function setdefaultcallbacks() {
  level.callbackstartgametype = &namespace_2c0a06b7d96890b6::callback_startgametype;
  level.callbackplayeractive = &playerlogic::callback_playeractive;
  level.callbackplayerconnect = &playerlogic::callback_playerconnect;
  level.callbackplayerdisconnect = &playerlogic::callback_playerdisconnect;
  level.callbackplayerdamage = &damage::callback_playerdamage;
  level.callbackplayerdamageeffects = &damage_effects::function_fc1da0746e9f5564;
  level.callbackplayerimpaled = &damage::callback_playerimpaled;
  level.var_8f62eac141f8bdb6 = &damage::function_42649d6d0a964fbd;
  level.callbackplayerkilled = &damage::callback_playerkilled;
  level.callbackplayerlaststand = &damage::callback_playerlaststand;
  level.callbackplayermigrated = &playerlogic::callback_playermigrated;
  level.var_c6a23d27f33a948c = &weapons::function_6831567befa159a1;
  level.callbackhostmigration = &hostmigration::callback_hostmigration;
  level.callbackfinishweaponchange = &weapons::callback_finishweaponchange;
  level.callbackspawnpointprecalc = &spawnlogic::codecallbackhandler_spawnpointprecalc;
  level.callbackspawnpointscore = &spawnlogic::codecallbackhandler_spawnpointscore;
  level.callbackspawnpointcritscore = &spawnlogic::codecallbackhandler_spawnpointcritscore;
  level.var_4524771918fe585f = &playerlogic::function_a13bdc93b39dfa3a;
  level.var_880cfcfec57ca836 = &playerlogic::function_eb57164fee20f297;
  level.var_16eab40d8f2ae445 = &playerlogic::function_b69d00f730747014;
  callback::add(#"hash_bfe74b2130bdd498", &playerlogic::function_d748b5fff3953d0c);
}

function private function_fed950ba91b95eca(params) {
  level.teamnamelist = ["axis", "allies", "team_two_hundred"];
  teams::initteamdata("allies");
  teams::initteamdata("team_two_hundred");
}

function onstartgametype() {
  if(getdvarint(@ "hash_742caa13b3c2e685")) {
    return;
  }

  spawnlogic::setactivespawnlogic(#"default");
  spawnlogic::function_6dbabb72223a4bca();
  spawnlogic::function_9bd2654564d3372d(#"start", #"start_attackers", "mp_tdm_spawn_allies_start", game["attackers"]);
  spawnlogic::function_9bd2654564d3372d(#"start", #"start_defenders", "mp_tdm_spawn_axis_start", game["defenders"], 1);
  spawnlogic::function_17e08e497a9b4136(#"primary", #"primary", "mp_tdm_spawn");
  spawnlogic::finalizemap();
}

function debugline(start, end) {
  for(i = 0; i < 50; i++) {
    line(start, end);
    wait 0.05;
  }
}

# /