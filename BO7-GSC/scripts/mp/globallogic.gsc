/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\globallogic.gsc
**************************************/

#using script_11083f13727030d8;
#using scripts\mp\interaction.gsc;
#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_5ad24b30e5045cbe;
#using script_734dce84c468439b;
#using scripts\common\callbacks;
#using scripts\common\damage;
#using scripts\common\damage_effects;
#using scripts\common\game_utility;
#using scripts\common\utility;
#using scripts\mp\agents\agent_utility;
#using scripts\mp\class;
#using scripts\mp\damage;
#using scripts\mp\dev;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gamestaterestore;
#using scripts\mp\gametypes\common;
#using scripts\mp\hostmigration;
#using scripts\mp\matchrecording;
#using scripts\mp\mp_agent_damage;
#using scripts\mp\playerlogic;
#using scripts\mp\spawnlogic;
#using scripts\mp\weapons;

#namespace globallogic;

function init() {
  class::init();
  println("<dev string:x24>");

  if(getdvarint(@ "hash_7dfc9d99d9c1ff2f", 0) == 1) {
    println("<dev string:x2f>");
    gamestaterestore::function_1be32ecf97c6b7ee();

    if(isDefined(game["gameStateRestore"]) && game["gameStateRestore"].gametime == 0) {
      game["gameStateRestore"].enabled = 0;
    }

    gamestaterestore::setupcallbacks();
  }

  level.leanthread = getdvarint(@ "scr_runlean_playerthread_count", 0) == 1;
  level.script = tolower(getDvar(@ "g_mapname"));
  level.gametype = game_utility::getgametype();
  level.systemlink = getdvarint(@ "systemlink", 0) == 1;
  level.var_ac98e7cc4b10cb11 = level.gamemodebundle.var_ac98e7cc4b10cb11;
  level.var_47dc93bc4166ba18 = level.gamemodebundle.var_47dc93bc4166ba18;

  if(level.var_ac98e7cc4b10cb11) {
    level.var_ac98e7cc4b10cb11 = !getmatchrulesdata("commonOption", "disableOverclocks");
  }

  level.codcasterenabled = iscodcasterenabled();
  level.playermaxhealth = getdvarint(@ "scr_player_maxhealth");
  level.splitscreen = issplitscreen();
  level.onlinegame = getdvarint(@ "onlinegame");
  level.forcerankxp = getdvarint(@ "force_ranking", 0) == 1;
  level.rankedmatch = level.onlinegame && !getdvarint(@ "xblive_privatematch") || level.forcerankxp;
  level.matchmakingmatch = level.onlinegame && !getdvarint(@ "xblive_privatematch");
  level.playerxpenabled = level.matchmakingmatch || getdvarint(@ "force_challenges");
  level.weaponxpenabled = level.playerxpenabled;
  level.challengesallowed = level.playerxpenabled || getdvarint(@ "force_challenges");
  level.enforceantiboosting = level.playerxpenabled || level.weaponxpenabled || level.challengesallowed;
  level.onlinestatsenabled = level.rankedmatch && !level.gametypebundle.var_119fa79f106f9634;
  level.var_42440e0ca1525e31 = level.gametypebundle.var_119fa79f106f9634;
  level.leagueplaymatch = level.rankedmatch && getdvarint(@ "online_matchmaking_is_league_play");

  level.leagueplaymatch = level.leagueplaymatch || getdvarint(@ "hash_f1019c56562ddb4c", 0);

  level.var_309e3d9dac389de6 = level.rankedmatch && getdvarint(@ "online_matchmaking_is_league_play_br");
  level.var_7f85d8c232d790ed = level.var_309e3d9dac389de6 && game_utility::getgametype() == "resurgence";
  level.var_29b966035bd23252 = level.gametypebundle.var_482de5aa696344bc;
  level.var_1ca6e1d1e2be7825 = level.gametypebundle.var_1a8bcc88ca747a7a;
  level.starttimeutcseconds = getsystemtime();
  stats::setplayerdatagroups();
  level.teambased = 0;
  println("<dev string:x5a>" + gettime());
  level.objectivebased = 0;
  level.endgameontimelimit = 1;
  level.showingfinalkillcam = 0;
  level.tispawndelay = getdvarint(@ "scr_tispawndelay", 5);
  level.halftimetype = "halftime";
  level.lastscorestatustime = 0;
  level.waswinning = "none";
  level.lastslowprocessframe = 0;
  level.postroundtime = 4.5;
  registerdvars();

  if(getdvarint(@ "hash_ff213c5a6a5e05e4", 0) == 1) {
    thread function_58cb0ace0cb9d3bb();
  }

  class::function_3ffe6bf4c4104c66();
  class::function_1e64c4417c67cfa4();
  level interaction::init_interaction();

  if(utility::issharedfuncdefined(#"seasonalevents", #"init")) {
    level utility::callsharedfunc(#"seasonalevents", #"init");
  }

  level notify(#"hash_d4f457172265279c");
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
  thread gamelogic_mp::endgame("draw", game["end_reason"]["host_ended_game"]);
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

  setDvar(@ "ui_danger_team", "");
  setDvar(@ "ui_inhostmigration", 0);
  var_5f283f68b23c4c3a = 1750;
  var_f0ad92c8d266fe75 = level.gamemodebundle.minimapmaxrange;

  if(var_f0ad92c8d266fe75 > 0) {
    var_5f283f68b23c4c3a = var_f0ad92c8d266fe75;
  }

  setDvar(@ "compassmaxrange", var_5f283f68b23c4c3a);
  setDvar(@ "hash_687f6fe472201df1", 1);
  setDvar(@ "hash_4e5b353bf84974a9", 1);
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
    if(getdvarint(@ "bg_bristotallynormal", 0)) {
      setDvar(@ "bg_falldamageminheight", 100000000);
      setDvar(@ "bg_falldamagemaxheight", 100000001);
      setDvar(@ "bg_softlandingminheight", 100000000);
      setDvar(@ "bg_softlandingmaxheight", 100000001);
    } else {
      setDvar(@ "bg_falldamageminheight", getdvarint(@ "hash_94069a337a93a89b", 225));
      setDvar(@ "bg_falldamagemaxheight", getdvarint(@ "hash_d11490616a51a529", 560));
      setDvar(@ "bg_softlandingminheight", getdvarint(@ "hash_99d9497632f068ba", 225));
      setDvar(@ "bg_softlandingmaxheight", getdvarint(@ "hash_93f558c7badc14dc", 560));
    }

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

function private Do_Nothing(params) {}

function setupcallbacks() {
  setdefaultcallbacks();
  common::setupcommoncallbacks();
  level.getspawnpoint = &utility::empty_init_func;
  level.onspawnplayer = &common::onspawnplayercommon;
  level.onplayerkilledcommon = &common::onplayerkilledcommon;
  level.onrespawndelay = &utility::empty_init_func;
  level.ontimelimit = &gamelogic_mp::default_ontimelimit;
  level.onhalftime = &gamelogic_mp::default_onhalftime;
  level.ondeadevent = &gamelogic_mp::default_ondeadevent;
  level.ononeleftevent = &gamelogic_mp::default_ononeleftevent;
  level.onprecachegametype = &utility::empty_init_func;
  level.onstartgametype = &utility::empty_init_func;
  level.onplayerkilled = &utility::empty_init_func;

  if(!game_utility_mp::lpcfeaturegated()) {
    level.matchrecording_init = &matchrecording::init;
  }

  level.weaponmapfunc = &weapon::mapweapon;
  level.initagentscriptvariables = &agent_utility::initagentscriptvariables;
  level.setagentteam = &agent_utility::set_agent_team;
  level.agentvalidateattacker = &damage::_validateattacker;
  level.agentfunc = &agent_utility::agentfunc;
  level.var_1d67c3e48637c5d6 = &agent_utility::function_1d67c3e48637c5d6;
  level.addtocharactersarray = &namespace_e4660467b9c59405::addtocharactersarray;

  if(level.gametypebundle.noprematch) {
    level.prematchallowfunc = &Do_Nothing;
  } else {
    level.prematchallowfunc = &playerlogic::playerprematchallow;
  }

  level.updategameevents = &gamelogic_mp::updategameevents;
  level.updatetimerpausedness = &gamelogic_mp::updatetimerpausedness;
  level.matchstarttimer = &gamelogic_mp::matchstarttimer;
  level.spawnintermission = &gamelogic_mp::spawnintermission_default;
  level.var_871c7d9fbeeb5187 = &gamelogic_mp::function_871c7d9fbeeb5187;

  if(getbuildversion() != "SHIP") {
    level.devinit = &dev_mp::init;
  }

  mp_agent_damage::register_ai_damage_callbacks();
}

function setdefaultcallbacks() {
  level.callbackstartgametype = &gamelogic_mp::callback_startgametype;
  level.callbackplayeractive = &playerlogic::callback_playeractive;
  level.callbackplayerconnect = &playerlogic::callback_playerconnect;
  level.callbackplayerdisconnect = &playerlogic::callback_playerdisconnect;
  level.callbackplayerdamage = &damage::callback_playerdamage;
  level.callbackplayerdamagescore = &damage::function_7ffeb93e7e0f17f8;
  level.callbackplayerdamageeffects = &damage_effects::function_fc1da0746e9f5564;
  level.callbackplayerimpaled = &damage::callback_playerimpaled;
  level.var_8f62eac141f8bdb6 = &damage::function_42649d6d0a964fbd;
  level.callbackplayerkilled = &damage::callback_playerkilled;
  level.callbackplayerlaststand = &damage::callback_playerlaststand;
  level.callbackplayermigrated = &playerlogic::callback_playermigrated;
  level.callbackhostmigration = &hostmigration::callback_hostmigration;
  level.var_c6a23d27f33a948c = &weapons::function_6831567befa159a1;
  level.callbackfinishweaponchange = &weapons::callback_finishweaponchange;
  level.callbackspawnpointprecalc = &spawnlogic::codecallbackhandler_spawnpointprecalc;
  level.callbackspawnpointscore = &spawnlogic::codecallbackhandler_spawnpointscore;
  level.callbackspawnpointcritscore = &spawnlogic::codecallbackhandler_spawnpointcritscore;
  level.var_4524771918fe585f = &playerlogic::function_a13bdc93b39dfa3a;
  level.var_880cfcfec57ca836 = &playerlogic::function_eb57164fee20f297;
  level.var_16eab40d8f2ae445 = &playerlogic::function_b69d00f730747014;
  callback::add(#"hash_bfe74b2130bdd498", &playerlogic::function_d748b5fff3953d0c);
}

function debugline(start, end) {
  for(i = 0; i < 50; i++) {
    line(start, end);
    wait 0.05;
  }
}

function event_handler[event_c91584356d5d4265] function_a8aa6906b5ff9d68() {
  if(flags::gameflagexists("prematch_started") && flags::gameflagexists("prematch_done")) {
    if(flags::gameflag("prematch_done")) {
      function_a3c0c640dcc68f63(#"hash_f72e90bffc0cd444", #"hash_1223116afe08f4a9");
    } else if(flags::gameflag("prematch_started")) {
      function_a3c0c640dcc68f63(#"hash_f72e90bffc0cd444", #"hash_9594f2e07a51c046");
    } else {
      function_a3c0c640dcc68f63(#"hash_f72e90bffc0cd444", #"Not Started");
    }
  }

  function_a3c0c640dcc68f63(#"hash_70dc2ff233910ed6", game_utility_mp::function_43d0b7eee27d70d() ?? #"undefined");
  function_a3c0c640dcc68f63(#"hash_9a6c33bd4ddc8690", level.var_babeef910c65a469.size ?? 0);
}