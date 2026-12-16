/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_dev_tests.gsc
****************************************************/

#using scripts\mp\br\gametypes\br_gulag.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\br\gametypes\br_dev.gsc;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\mp\br\gametypes\br_supply_drops_common.gsc;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_2ad7dff7e51218da;
#using script_2bf5529af94c9a0;
#using scripts\mp\br\gametypes\br_gametype_resurgence.gsc;
#using scripts\mp\br\gametypes\br_vehicles.gsc;
#using scripts\mp\br\gametypes\br_rewards.gsc;
#using script_353e34c229ca1589;
#using scripts\mp\currency.gsc;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_utility.gsc;
#using scripts\mp\br\gametypes\br_c130.gsc;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\common\equipment\molotov.gsc;
#using scripts\mp\loot\common_item_database.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_infils_legacy.gsc;
#using script_6995a3eb7d571a9f;
#using scripts\mp\br\gametypes\br_spectate.gsc;
#using scripts\mp\airdrop_loadout_crate.gsc;
#using scripts\mp\br\gametypes\br_functional_poi.gsc;
#using script_762e73cd6088bff;
#using scripts\mp\br\gametypes\br_plunder.gsc;
#using scripts\common\callbacks;
#using scripts\common\gasmask;
#using scripts\common\scriptable;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_occupancy;
#using scripts\common\weapon;
#using scripts\mp\armor;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\javelin;
#using scripts\mp\juggernaut;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_redeploy_token;
#using scripts\mp\playerlogic;
#using scripts\mp\supers;
#using scripts\mp\weapons;

#namespace namespace_d683a5cbc45d2640;

function init() {
  setdvarifuninitialized(@ "hash_87e38fca685cec1d", 1);

  if(getdvarint(@ "hash_87e38fca685cec1d", 0)) {
    br_dev::registerhandlecommand(&function_ff5993a5400894bf);
    thread br_dev::commandwatcher(@ "hash_97cda940cb7bd182", &br_dev::handlecommand);
  }
}

function function_ff5993a5400894bf(command, args) {
  switch (command) {
    case #"hash_fa50c0f6bd8302a2":
      thread devscriptedtests(args);
      break;
    default:
      break;
  }
}

function devscriptedtests(args) {
  level notify(#"devscriptedtests");
  level endon(#"devscriptedtests");
  host = gethost(args);

  if(!isDefined(host)) {
    return;
  }

  function_1c69928a0e3a0a1f();
  function_8a31807bf0b43364();
  resetplayers();
  resetcircles();
  [hostteammates, enemyteammates] = spawnteams(args);
  function_7237c3fd646bce26();
  host iprintlnbold("Test ready");
  host setclientomnvar("ui_br_infiled", 1);
  wait 2;
  runtests(args, host, hostteammates, enemyteammates);
}

function getspawnlocations() {
  if(game_utility::isdonetskmap()) {
    spawnlocations = [br::createspawnlocation((-21500, 46200, -300), 0, 6000), br::createspawnlocation((51000, -39000, 1401), 0, 4000), br::createspawnlocation((32000, 40000, 767), 0, 5500), br::createspawnlocation((23000, -15000, -158), 0, 6000)];
    return spawnlocations;
  }

  if(game_utility::function_d2460960855e0301()) {
    spawnlocations = [br::createspawnlocation((26889.1, -30035.3, 3497.65), 0, 6000), br::createspawnlocation((37200, 30506.6, 1760.46), 0, 4000), br::createspawnlocation((-29611.7, 35197, 1376.12), 0, 5500), br::createspawnlocation((-24496.6, -27294.2, 1700.23), 0, 6000)];
    return spawnlocations;
  }

  if(issubstr(level.mapname, "avalon")) {
    spawnlocations = [br::createspawnlocation((165, -250, 538), 0, 6000), br::createspawnlocation((51248, -35152, 2171), 0, 4000), br::createspawnlocation((14164, 45349, 710), 0, 5500), br::createspawnlocation((-37282, -39099, 943), 0, 6000)];
    return spawnlocations;
  }
}

function function_1c69928a0e3a0a1f() {
  if(level.usegulag) {
    foreach(arena in level.gulag.arenas) {
      arena.matches = [];
    }

    level.gulag.arenas = sortbydistance(level.gulag.arenas, level.mapcorners[0].origin);
    level.gulag.maxuses = -1;
    level.gulag.timelimit = 15;
    setDvar(@ "scr_br_fc_overtime", 15);
    setDvar(@ "hash_e5f703a38f6e8043", 95);
    setDvar(@ "hash_8bdee07fa09e810a", -1);
    setDvar(@ "hash_e43719f8cb449c07", 0);
    setDvar(@ "hash_98b297a8680cbdc2", 0);

    if(isDefined(level.gulag) && level.gulag.shutdown) {
      foreach(arena in level.gulag.arenas) {
        arena.shutdown = undefined;
      }

      level.gulag.shutdown = undefined;
    }
  }
}

function function_8a31807bf0b43364() {
  flags::gameflagset("prematch_done");
  flags::gameflagset("prematch_fade_done");
  level notify(#"prematch_over");
  level notify(#"hash_fe9bf143a3491002");
  level notify(#"hash_4529be4c6b38f040");
  setomnvar("ui_prematch_period", 0);
  setomnvar("scriptable_loot_hide", 0);
  setomnvarforallclients("ui_round_end_reason", 0);
  setomnvarforallclients("ui_round_end_title", 0);
  setomnvarforallclients("post_game_state", 0);
  setomnvarforallclients("ui_br_squad_eliminated_active", 0);
  setomnvarforallclients("ui_br_bink_overlay_state", 0);
  level.maxteamsize = getmatchrulesdata("commonOption", "teamSize");
  level.br_prematchstarted = 1;
  level.teammaxfill = 1;
  level.disablespawning = 0;
  level.ignorescoring = 0;
  level.allowprematchdamage = 1;
  level.ingraceperiod = 0;
  level.var_342e7eb825a2d111 = undefined;
  level.prematchendtime = gettime();
  level.recordfinalkillcam = 1;
  level.disableweaponstats = 0;
  level.disablestattracking = 0;
  level.prematchaddkillfunc = undefined;
  level.var_9b3243830eeafdbd = 0;
  level.skipprematchdropspawn = 1;
  level.var_744174a9226033f4 = 0;
  setDvar(@ "bot_disableallai", 1);
  setDvar(@ "br_minplayers", 150);
  setDvar(@ "live_lobby_minplayers_start", 150);
  setDvar(@ "hash_2c879521333c4987", 0);
  setDvar(@ "live_lobby_max_time", 0);
  setDvar(@ "hash_4ce07ca6680c1333", 0);
  level.var_457bd5d6ab350c1b = level.maxteamsize;
  level.br_debugsolotest = 0;
  level.var_52ec0ab267f26a6e = 1;
  function_81b07c1b6f550d9a();
  flags::gameflagset("prematch_fade_done");
}

function resetplayers() {
  foreach(player in level.players) {
    if(player isplayerheadless()) {
      player allowmovement(0);
      player allowfire(0);
      player allowmelee(0);
    }

    player function_b1cdc0bf7635456c(undefined);
    player br_gulag::setplayervargulag(0);
    player.jailed = undefined;
    player.gulagarena = undefined;
    player.wasingulag = undefined;
    player.playertospectate = undefined;
    player.nextplayertospectate = undefined;
    player.gulagloser = undefined;
    player.gulaguses = undefined;
    player.longgulagstream = undefined;
    player.gulagholding = undefined;
    player.var_7c3c15d7e28575d = undefined;
    player.spawnprotection = 0;
    player.var_b4300d21ff2d6a8e = 0;
    player.var_c19506b543ae5021 = 0;
    player.spectators = [];
    player notify(#"gulag_end");
    player notify(#"gulag_auto_win");
    player notify(#"last_stand_enter");
    player laststand::exit("last_stand_self_revive");

    if(player getstance() != "stand") {
      player setstance("stand");
    }

    player.health = player.maxhealth;
    player armor::setarmorhealth(150, 1, 1);
    player setallstreamloaddist(0);
    player.setspawnpoint = undefined;
    optparams = spawnStruct();
    optparams.var_ed31556d870d3532 = 0;
    player br_gulag::playerrespawngulagcleanup(optparams);

    if(isDefined(level.gulag)) {
      player br_gulag::playergulagarenaready();
    }

    player br_spectate::playerclearspectatekillchainsystem();
    player.var_ad882e8f12cd3d2a = 0;

    if(hasomnvar("ui_resurgenceRespawnTimer")) {
      player br_gametype_resurgence::function_e9f3e6b5a7d226b0();
      player br_gametype_resurgence::function_6f6222b4837d3c31(0);
      player br_gametype_resurgence::function_dd217918caad1c89(undefined);
    }

    player.pers["controllerFreezeStack"] = 0;
    player.pers["controllerFreezeDebug"] = [];
    player freezecontrols(0);
    player.controlsfrozen = 0;
    player setclientdvar(@ "ui_opensummary", 0);
  }
}

function function_7237c3fd646bce26() {
  foreach(player in level.players) {
    player.respawningfromtoken = 0;
  }
}

function resetcircles() {
  if(isDefined(level.br_circle.safecircleent)) {
    level.br_circle.dangercircleui.hidden = 1;
    level.br_circle.dangercircleent.hidden = 1;
    level.br_circle.safecircleui.hidden = 1;
    level.br_circle.safecircleent.hidden = 1;
    level notify(#"update_circle_hide");
  }
}

function spawnteams(args) {
  host = gethost(args);
  spawnlocations = getspawnlocations();

  if(!isDefined(level.devspectateloc)) {
    level.devspectateloc = [];
  }

  var_fcb790562cbb9d64 = level.var_457bd5d6ab350c1b - 1;
  count = 0;
  level.var_222d71e5d7a99338 = [];

  for(i = 0; i < level.teamnamelist.size; i++) {
    team = level.teamnamelist[i];

    if(team != host.team) {
      level.var_222d71e5d7a99338[count] = team;
      count++;

      if(count >= var_fcb790562cbb9d64) {
        break;
      }
    }
  }

  reviveteam(host, host.team);

  for(i = 0; i < var_fcb790562cbb9d64; i++) {
    reviveteam(host, level.var_222d71e5d7a99338[i]);
  }

  level.var_66e7caf51a5ae03e = getteamspawnbots(host, host.team);
  level.var_d4f9f81e7fea9b3 = [];

  for(i = 0; i < var_fcb790562cbb9d64; i++) {
    level.var_d4f9f81e7fea9b3[i] = getteamspawnbots(host, level.var_222d71e5d7a99338[i]);
  }

  for(i = 0; i < level.var_66e7caf51a5ae03e.size; i++) {
    player1 = level.var_66e7caf51a5ae03e[i];
    spawnorigin = player1.origin;

    if(isDefined(spawnlocations)) {
      spawnorigin = spawnlocations[i].origin;
    }

    player1 playerteleporttoloc(spawnorigin, 0);

    for(slotindex = 0; slotindex < var_fcb790562cbb9d64; slotindex++) {
      nextplayer = level.var_d4f9f81e7fea9b3[slotindex][i];
      nextplayer playerteleporttoloc(spawnorigin, slotindex + 1);
    }
  }

  level.disablespawning = 1;
  totalplayers = game_utility_mp::getlivingplayers();
  level.totalplayers = totalplayers.size;
  return [level.var_66e7caf51a5ae03e, level.var_d4f9f81e7fea9b3];
}

function playerteleporttoloc(spawnorigin, posindex) {
  if(self isplayerheadless()) {
    self allowmovement(0);
    self allowfire(0);
    self allowmelee(0);
  }

  entnum = self getentitynumber();

  if(isDefined(level.devspectateloc[entnum])) {
    spawnorigin = level.devspectateloc[entnum];
  } else {
    dir = anglesToForward((0, 0, 0));
    spawnorigin += dir * posindex * 50;
    spawnorigin = getgroundposition(spawnorigin, 15, 100);
  }

  self setOrigin(spawnorigin);
  self setplayerangles((0, 0, 0));
  self setvelocity((0, 0, 0));

  if(!isDefined(level.devspectateloc[entnum])) {
    level.devspectateloc[entnum] = spawnorigin;
  }
}

function reviveteam(host, team) {
  teammates = level.teamdata[team]["players"];
  revivedplayers = 0;

  foreach(player in teammates) {
    if(!isalive(player) || player.sessionstate != "playing") {
      entnum = player getentitynumber();

      if(isDefined(level.devspectateloc[entnum])) {
        player.forcespawnangles = (0, 0, 0);
        player.forcespawnorigin = level.devspectateloc[entnum];
      } else {
        player.forcespawnangles = player.angles;
        player.forcespawnorigin = player.origin;
      }

      player spawnclientdevtest(0);
      revivedplayers = 1;
    }

    if(player.br_iseliminated) {
      br_utility::unmarkplayeraseliminated(player);
    }
  }

  if(revivedplayers) {
    host iprintlnbold("Reviving Team: " + team);
    wait 1;
  }
}

function getteamspawnbots(host, team) {
  numtospawn = 0;

  if(level.teamdata[team]["teamCount"] < level.maxteamsize) {
    numtospawn = level.maxteamsize - level.teamdata[team]["teamCount"];
  }

  if(numtospawn > 0) {
    level.modespawnclient = &spawnclientdevtest;
    addbots(numtospawn, team);
    host iprintlnbold("Spawning Team: " + team);
    timeout = gettime() + 10000;

    while(gettime() < timeout && level.teamdata[team]["aliveCount"] < level.maxteamsize) {
      waitframe();
    }

    level.modespawnclient = &br::spawnclientbr;
  }

  assert(level.teamdata[team]["<dev string:x24>"].size == level.maxteamsize);
  return level.teamdata[team]["alivePlayers"];
}

function botcallback() {
  team = self.bot_team;
  players = level.teamdata[team]["players"];

  for(i = 0; i < level.maxteamsize; i++) {
    validindex = 1;

    foreach(player in players) {
      if(self == player) {
        continue;
      }

      if(player.sessionuimemberindex == i) {
        validindex = 0;
        break;
      }
    }

    if(validindex) {
      self.sessionuimemberindex = i;
      break;
    }
  }
}

function addbots(numbots, team = "autoassign") {
  level thread[[level.bot_funcs["bots_spawn"]]](numbots, team, &botcallback);

  if(level.matchmakingmatch) {
    setmatchdata("hasBots", 1);
  }
}

function spawnclientdevtest(revivespawn) {
  self.class = br::pickprematchrandomloadout();
  self.pers["class"] = self.class;
  playerlogic::spawnplayer(undefined, 0);
  self freezecontrols(1);
  waitframe();
  self skydive_setdeploymentstatus(0);
  self skydive_setbasejumpingstatus(0);
  waitforstreaming = !self isplayerheadless();

  if(waitforstreaming) {
    while(isalive(self) && isDefined(self.weaponlist) && !self hasloadedviewweapons(self.weaponlist)) {
      waitframe();
    }
  }

  self notify(#"brwaitandspawnclientcomplete");
  self.waitingtospawn = 0;
  self freezecontrols(0);
}

function function_fadeda522c33fd89(player, damage) {
  while(true) {
    if(gasmask::function_a062bf98847b605a(player)) {
      player gasmask::processdamage(damage);
      wait 1;
      continue;
    }

    break;
  }
}

function function_272854c4fbdc76fa(weapfull) {
  weapnew = weapon::getweaponrootname(weapfull);

  if(!weapon::function_56e69ba2c15e84a1(weapnew)) {
    level.weaponmapdata[weapnew] = spawnStruct();
    level.weaponmapdata[weapnew].assetname = weapfull;
    level.weaponmapdata[weapnew].group = "weapon_assault";
  }

  var_dd2db255da3902ac = weapon::buildweapon(weapnew);

  if(self hasweapon(var_dd2db255da3902ac)) {
    inventory_utility::_takeweapon(var_dd2db255da3902ac);
  }

  self giveweapon(var_dd2db255da3902ac);
  return var_dd2db255da3902ac;
}

function function_e29ff97063325857() {
  level.br_debugsolotest = 1;
  level.var_52ec0ab267f26a6e = 0;
}

function function_b1cdc0bf7635456c(value) {
  self.br_infilstarted = value;
}

function disconnectbot(botplayer) {
  if(!botplayer) {
    return;
  }

  assert(isbot(botplayer));
  kick(botplayer getentitynumber(), &"exe/playerkicked_bot_balance");
}

function function_c1fce28842b12ea(victim, var_111a328d1682630a, amount = 50) {
  enemy = var_111a328d1682630a;

  if(isarray(var_111a328d1682630a)) {
    enemy = getnearbyaliveplayer(victim.origin, var_111a328d1682630a);
  }

  victim dodamage(amount, enemy.origin, enemy, undefined, "MOD_EXPLOSIVE", enemy getcurrentprimaryweapon());
  return enemy;
}

function function_c422639df6615578(victim, var_111a328d1682630a, timedelay) {
  if(!victim) {
    return;
  }

  if(!isDefined(timedelay)) {
    timedelay = 1;
  }

  if(!isDefined(victim.perks["specialty_pistoldeath"])) {
    victim perk::giveperk("specialty_pistoldeath");
  }

  enemy = var_111a328d1682630a;

  if(isarray(var_111a328d1682630a)) {
    enemy = getnearbyaliveplayer(victim.origin, var_111a328d1682630a);
  }

  victim dodamage(500, enemy.origin, enemy, undefined, "MOD_EXPLOSIVE", enemy getcurrentprimaryweapon());
  wait timedelay;

  while(isalive(victim)) {
    victim dodamage(500, enemy.origin, enemy, undefined, "MOD_EXPLOSIVE", enemy getcurrentprimaryweapon());
    waitframe();
  }

  return enemy;
}

function killplayer(victim, var_111a328d1682630a) {
  enemy = var_111a328d1682630a;

  if(isarray(var_111a328d1682630a)) {
    enemy = getnearbyaliveplayer(victim.origin, var_111a328d1682630a);
  }

  victim dodamage(500, enemy.origin, enemy, undefined, "MOD_EXPLOSIVE", enemy getcurrentprimaryweapon());
  wait 1;

  while(isalive(victim)) {
    victim dodamage(500, enemy.origin, enemy, undefined, "MOD_EXPLOSIVE", enemy getcurrentprimaryweapon());
    waitframe();
  }

  return enemy;
}

function killplayerinstant(victim, var_111a328d1682630a, keeplaststand) {
  enemy = var_111a328d1682630a;

  if(isarray(var_111a328d1682630a)) {
    enemy = getnearbyaliveplayer(victim.origin, var_111a328d1682630a);
  }

  if(!isDefined(enemy)) {
    enemy = victim;
  }

  if(!keeplaststand && isDefined(victim.perks["specialty_pistoldeath"])) {
    victim perk::removeperk("specialty_pistoldeath");
  }

  while(isalive(victim)) {
    victim dodamage(500, enemy.origin, enemy, undefined, "MOD_EXPLOSIVE", enemy getcurrentprimaryweapon());

    if(!isalive(victim)) {
      break;
    }

    waitframe();
  }

  return enemy;
}

function putinlaststand(player, var_111a328d1682630a) {
  enemy = var_111a328d1682630a;

  if(isarray(var_111a328d1682630a)) {
    enemy = getnearbyaliveplayer(player.origin, var_111a328d1682630a);
  }

  if(!isDefined(enemy)) {
    enemy = player;
  }

  if(!isDefined(player.perks["specialty_pistoldeath"])) {
    player perk::giveperk("specialty_pistoldeath");
  }

  while(!player.inlaststand) {
    player dodamage(30, enemy.origin, enemy, undefined, "MOD_EXPLOSIVE", enemy getcurrentprimaryweapon());
    wait 0.1;
  }

  return enemy;
}

function function_990e587147e3db02(player) {
  inflictor = undefined;

  if(isDefined(player.laststandattacker)) {
    inflictor = player.laststandattacker;
  } else if(isDefined(player.laststanddowneddata) && isDefined(player.laststanddowneddata.attacker)) {
    inflictor = player.laststanddowneddata.attacker;
  } else {
    inflictor = player;
  }

  player dodamage(player.health + 1000, player.origin, player, inflictor, "MOD_TRIGGER_HURT", makeweapon(level.laststandweapon), "none");
}

function scriptcircleat(safeorigin, saferadius, dangerorigin, dangerradius) {
  if(!isDefined(level.br_circle.safecircleent)) {
    thread br_circle::runcircles(1);
    level.br_circle thread br_circle::circledamagetick();
  }

  waitframe();
  level notify(#"circlepeekcleanup");
  circleindex = 0;
  level.br_circle.starttime = gettime();
  level.br_circle.circleindex = circleindex;
  var_b2827c0c6de965f2 = circleindex == level.br_level.br_circleclosetimes.size - 1;
  setomnvar("ui_br_circle_num", circleindex + 1);
  level.br_level.br_circleradii = [dangerradius, saferadius];
  var_bc0fc2a438ccdb67 = (safeorigin[0], safeorigin[1], saferadius);
  level.br_circle.centertarget = var_bc0fc2a438ccdb67;
  level.br_circle.safecircleent.origin = var_bc0fc2a438ccdb67;
  level.br_circle.dangercircleui.hidden = 0;
  level.br_circle.dangercircleent.hidden = 0;
  level.br_circle.safecircleui.hidden = 0;
  level.br_circle.safecircleent.hidden = 0;
  level notify(#"update_circle_hide");
  level.br_circle.safecircleui.origin = level.br_circle.safecircleent.origin;
  level.br_circle.dangercircleui.origin = (dangerorigin[0], dangerorigin[1], dangerradius);
  br_circle::setstaticuicircles(999, level.br_circle.safecircleui, level.br_circle.dangercircleui, var_b2827c0c6de965f2);
  level notify(#"br_circle_set");
  waitframe();
  level notify(#"br_circle_started");
  level.br_circle.dangercircleent brcirclemoveTo(dangerorigin[0], dangerorigin[1], dangerradius, 1);
  level notify(#"hash_c5b02a04adb4ecce");
}

function setnumteams(args, numteams) {
  if(numteams <= 0) {
    return;
  }

  level.var_457bd5d6ab350c1b = numteams;
  return spawnteams(args);
}

function function_2610bdbc76709973(player) {
  while(!player isspectatingplayer() || player player::isinkillcam()) {
    waitframe();
  }
}

function function_5aabcb7460bfd4b5(player) {
  while(player.sessionstate != "spectator" && player.killcam != 1) {
    waitframe();
  }
}

function function_3c936eb573b412c0(player) {
  while(player.sessionstate == "dead" || player.sessionstate != "spectator" || player.killcam == 1) {
    waitframe();
  }
}

function function_4a2850a247fe47c9(player) {
  player endon(#"hash_ed25060c573844a0");
  level waittill(#"forever");
}

function function_fe9666e7527f1c03(player) {
  while(!isalive(player) && player.sessionstate != "playing") {
    waitframe();
  }
}

function function_40f98be3db373c08(player) {
  player setOrigin(br_public::droptogroundmultitrace(player.origin));
  player setvelocity((0, 0, 0));
}

function getnearbyaliveplayer(org, players) {
  players = function_5713d46873b29625(players);
  players = sortbydistance(players, org);

  if(isalive(players[0])) {
    dist = distance2dsquared(org, players[0].origin);

    if(dist < 40000) {
      return players[0];
    }
  }

  aliveplayer = undefined;

  for(i = 1; i < players.size; i++) {
    player = players[i];

    if(isalive(player)) {
      aliveplayer = player;
      break;
    }
  }

  return aliveplayer;
}

function argshave(args, token) {
  foreach(arg in args) {
    if(arg == token) {
      return true;
    }
  }

  return false;
}

function gethost(args) {
  var_7237854e3be197ca = level.devspectatetesthost;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  host = gamelogic_mp::gethostplayer();

  if(argshave(args, "clientHost")) {
    foreach(player in level.players) {
      if(!isai(player) && !player isplayerheadless() && (!isDefined(host) || player != host)) {
        host = player;
        break;
      }
    }
  } else if(!isDefined(host)) {
    foreach(player in level.players) {
      if(!isai(player) && !player isplayerheadless()) {
        level.devspectatetesthost = player;
        host = player;
        break;
      }
    }
  } else {
    level.maxteamsize = 3;
  }

  if(!isDefined(level.devspectatetesthost)) {
    level.devspectatetesthost = host;
  }

  return host;
}

function function_ffc7663a2890937d(host, hostteammates, enemyteammates) {
  if(!level.enemy1 || !level.enemy2 || !level.enemy3 || !level.var_e9cc371400fe5a1e || !level.enemya || !level.enemyb || !level.enemyc || !level.var_e9cc071400fdf08e || !level.friendly1 || !level.friendly2 || !level.var_18989cc3650ea6da) {
    level.enemy1 = enemyteammates[0][0];
    level.enemy2 = enemyteammates[0][1];
    level.enemy3 = enemyteammates[0][2];
    level.var_e9cc371400fe5a1e = enemyteammates[0][3];
    level.enemya = enemyteammates[1][0];
    level.enemyb = enemyteammates[1][1];
    level.enemyc = enemyteammates[1][2];
    level.var_e9cc071400fdf08e = enemyteammates[1][3];
    level.friendly1 = hostteammates[1];
    level.friendly2 = hostteammates[2];
    level.var_18989cc3650ea6da = hostteammates[3];

    if(level.friendly1 == host) {
      level.friendly1 = hostteammates[0];
    } else if(level.friendly2 == host) {
      level.friendly2 = hostteammates[0];
    } else if(level.var_18989cc3650ea6da == host) {
      level.var_18989cc3650ea6da = hostteammates[0];
    }
  }

  return [level.enemy1, level.enemy2, level.enemy3, level.var_e9cc371400fe5a1e, level.enemya, level.enemyb, level.enemyc, level.var_e9cc071400fdf08e, level.friendly1, level.friendly2, level.var_18989cc3650ea6da];
}

function playerstartrecondronewait() {
  pickupent = spawnStruct();
  pickupent.scriptablename = "brloot_killstreak_recondrone";
  pickupent.count = 1;
  br_pickups::takesuperpickup(pickupent);
  wait 1;
  superweapon = makeweapon(%"super_default_mp");
  supers_mp::trysuperusebegin(superweapon);

  while(self getcurrentprimaryweapon().basename != "ks_remote_drone_mp") {
    waitframe();
  }
}

function function_5e6fc806ffc84fac() {
  item = function_a78f474632a75e4c(self, %"brloot_super_jammer");
  common_item::function_22b9c8f7c5be4264(item, "brloot_super_jammer", "visible", self, 0, "brloot_super_reinforcement_flare");

  if(isbot(self)) {
    self botpressbutton("special");
  }
}

function waitandsuicide(delaytime, player) {
  wait delaytime;
  player suicide();
}

function onprematchstarted2() {
  level notify(#"hash_7a7fb8312719e489");
  level thread onprematchfadedone2();
  c130pathstruct = undefined;

  if(!level.br_infils_disabled) {
    c130pathstruct = br_c130::createtestc130path();
  }

  waitframe();
  level.br_c130spawndone = 0;
  level.br_latejoininfilready = 0;
  br_infils_legacy::beginbrc130playeraniminfilsequence(c130pathstruct, "player");
  level thread br_c130::waittoplayinfildialog();
  level notify(#"hash_c5b02a04adb4ecce");
}

function onprematchfadedone2() {
  var_2b28773d42df7c0c = 1.4;
  level endon(#"hash_7a7fb8312719e489");

  if(!isDefined(level.spectatetestonprematchfadedone)) {
    level.spectatetestonprematchfadedone = 1;
    return;
  }

  flags::gameflagwait("prematch_fade_done");
  level thread br::resetalldoors(var_2b28773d42df7c0c * 1.5);
  level thread calloutmarkerping::function_e2222b6148ff1148(1);
  level thread br_vehicles::brvehicleonprematchstarted();
  level thread br_functional_poi::onprematchdone();
  br::cleanupmolotovs();
  br_vehicles::emptyallvehicles();

  foreach(player in level.players) {
    player br::setplayerprematchallows();
    player thread br_pickups::resetplayerinventory();

    if(player.hasspawned) {
      player thread weapons::deleteplacedequipment();
    }
  }

  level.freefallstartcb = &br::freefallstartfunc;

  foreach(player in level.players) {
    if(isDefined(player.burninginfo)) {
      player molotov::molotov_clear_burning();
    }

    player javelin::javelin_forceclear();
  }

  level notify(#"prematch_cleanup");
  callback::callback(#"prematch_cleanup", {});
  flags::gameflagset("prematch_cleanup_done");

  if(!level.br_circle_disabled) {
    level thread br_circle::runcircles(1);
  }
}

function function_a78f474632a75e4c(player, scriptablename, spawnpos = player.origin + anglesToForward(player.angles) * 100 + (0, 0, 12)) {
  initialcount = 0;

  if(isDefined(level.br_pickups.counts[scriptablename])) {
    initialcount = level.br_pickups.counts[scriptablename];
  }

  spawnoptions = namespace_9d8e359c3b1041e5::function_39104c6ed6c82786(spawnpos);
  item = namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc(scriptablename, initialcount, spawnoptions);

  if(br_pickups::isquesttablet(scriptablename)) {
    br_contract_manager::function_a0e70de0d9b56fb0(item, scriptablename);
  }

  if(isDefined(item)) {
    contents = trace::create_contents(0, 1, 0, 0, 0, 1, 1, 0, 0);
    ignorelist = [];
    caststart = item.origin + (0, 0, 50);
    castend = caststart + (0, 0, -200);
    traceresult = trace::ray_trace(caststart, castend, ignorelist, contents);

    if(isDefined(traceresult["entity"]) && traceresult["entity"].targetname == "train_wz") {
      trainent = traceresult["entity"];
      localorigin = rotatevectorinverted(item.origin - trainent.origin, trainent.angles);
      localangles = combineangles(invertangles(trainent.angles), item.angles);
      item utility::scriptable_setparententity(trainent, localorigin, localangles);
    }
  }

  return item;
}

function function_4d4a963ca2d1c484(args, host, hostteammates, enemyteammates) {
  if(argshave(args, "killchain")) {
    for(playertospectate = host br_spectate::playergetspectatingplayer(); !isDefined(playertospectate); playertospectate = host br_spectate::playergetspectatingplayer()) {
      waitframe();
    }

    killplayer(playertospectate, enemyteammates[0]);
    br_spectate::waittillspectating(host);
    wait 3;
  }

  if(argshave(args, "killchain")) {
    for(playertospectate = host br_spectate::playergetspectatingplayer(); !isDefined(playertospectate); playertospectate = host br_spectate::playergetspectatingplayer()) {
      waitframe();
    }

    killplayer(playertospectate, enemyteammates[0]);
    br_spectate::waittillspectating(host);
    wait 3;
  }

  if(argshave(args, "killchain")) {
    for(playertospectate = host br_spectate::playergetspectatingplayer(); !isDefined(playertospectate); playertospectate = host br_spectate::playergetspectatingplayer()) {
      waitframe();
    }

    killplayer(playertospectate, enemyteammates[1]);
    br_spectate::waittillspectating(host);
    wait 3;
  }

  if(argshave(args, "killchain")) {
    for(playertospectate = host br_spectate::playergetspectatingplayer(); !isDefined(playertospectate); playertospectate = host br_spectate::playergetspectatingplayer()) {
      waitframe();
    }

    killplayer(playertospectate, enemyteammates[1]);
    br_spectate::waittillspectating(host);
    wait 3;
  }

  if(argshave(args, "killchain")) {
    for(playertospectate = host br_spectate::playergetspectatingplayer(); !isDefined(playertospectate); playertospectate = host br_spectate::playergetspectatingplayer()) {
      waitframe();
    }

    killplayer(playertospectate, enemyteammates[1]);
    br_spectate::waittillspectating(host);
    wait 3;
  }
}

function function_84ad518c0fbcd5d5(args, host, hostteammates, enemyteammates) {
  if(argshave(args, "gulag1")) {
    foreach(player in hostteammates) {
      if(player != host) {
        player function_b1cdc0bf7635456c(1);
        killplayer(player, enemyteammates[0]);
      }
    }

    wait 10;
    killplayer(host, enemyteammates[0]);
  }

  if(argshave(args, "gulag2") || argshave(args, "gulag3")) {
    killplayer(host, enemyteammates[0]);
    host waittill(#"killcam_ended");
    wait 2;

    foreach(player in hostteammates) {
      if(player != host) {
        player function_b1cdc0bf7635456c(1);
        killplayer(player, enemyteammates[0]);
      }
    }

    while(!isDefined(host getspectatingplayer())) {
      waitframe();
    }

    friendly = host getspectatingplayer();
    friendly function_b1cdc0bf7635456c(1);
    wait 1;

    foreach(player in enemyteammates[0]) {
      player function_b1cdc0bf7635456c(1);
      killplayer(player, enemyteammates[1]);
    }

    while(!friendly.gulagarena) {
      waitframe();
    }

    wait 10;

    if(argshave(args, "gulag2")) {
      setspawnpoint = spawnStruct();
      setspawnpoint.playerspawnpos = (26474, -16709, -162);
      setspawnpoint.playerspawnangles = (85, 135, 0);
      friendly.setspawnpoint = setspawnpoint;

      foreach(player in enemyteammates[0]) {
        if(player.gulagarena) {
          player function_b1cdc0bf7635456c(1);
          killplayer(player, enemyteammates[1]);
          break;
        }
      }

      while(!friendly islinked()) {
        waitframe();
      }

      while(friendly islinked()) {
        waitframe();
      }

      waitframe();
      playerangles = friendly getplayerangles();
      friendly setplayerangles((85, playerangles[1], 0));
    } else {
      killplayer(friendly, enemyteammates[1]);
    }
  }

  if(argshave(args, "gulag4")) {
    host function_b1cdc0bf7635456c(1);
    enemy = killplayer(host, enemyteammates[0]);
    enemy function_b1cdc0bf7635456c(1);
    killplayer(enemy, hostteammates);
  }

  if(argshave(args, "gulaggulag")) {
    first = getdvarint(@ "hash_ad0ddaf795b2ef1a", 0);
    second = getdvarint(@ "hash_ad0dd9f795b2ece7", 5);
    setDvar(@ "hash_e5f703a38f6e8043", 9999);
    setDvar(@ "hash_8bdee07fa09e810a", first);
    host function_b1cdc0bf7635456c(1);
    enemy = killplayer(host, enemyteammates[0]);
    setDvar(@ "hash_8bdee07fa09e810a", second);

    foreach(player in hostteammates) {
      if(player != host) {
        player function_b1cdc0bf7635456c(1);
        killplayer(player, enemyteammates[0]);
      }
    }

    setDvar(@ "hash_8bdee07fa09e810a", first);
    enemy function_b1cdc0bf7635456c(1);
    killplayer(enemy, enemyteammates[1]);

    while(!host.gulagarena && !enemy.gulagarena) {
      waitframe();
    }

    wait 10;
    killplayer(host, enemy);
    setDvar(@ "hash_e5f703a38f6e8043", 90);
  }

  if(argshave(args, "gulag5") || argshave(args, "gulag6")) {
    nothost = undefined;

    foreach(player in hostteammates) {
      if(!isDefined(nothost) && player != host) {
        nothost = player;
        continue;
      }

      killplayer(player, enemyteammates[0]);
      br_spectate::waittillspectating(player);
    }

    nothost function_b1cdc0bf7635456c(1);

    if(argshave(args, "gulag6")) {
      setDvar(@ "hash_e5f703a38f6e8043", 9999);
      first = getdvarint(@ "hash_ad0ddaf795b2ef1a", 5);
      setDvar(@ "hash_8bdee07fa09e810a", first);
      nothost.longgulagstream = 1;
    }

    killplayer(nothost, enemyteammates[0]);
  }

  if(argshave(args, "gulag7")) {
    killplayer(host, enemyteammates[0]);
    host waittill(#"killcam_ended");
    wait 2;
    gulagplayer = undefined;

    foreach(player in hostteammates) {
      if(player != host) {
        player function_b1cdc0bf7635456c(1);
        gulagplayer = player;
        gulagplayer br_gulag::initplayerjail();
        break;
      }
    }

    while(!isDefined(host getspectatingplayer())) {
      waitframe();
    }

    wait 1;
    gulagenemy = undefined;

    foreach(player in enemyteammates[0]) {
      player function_b1cdc0bf7635456c(1);
      gulagenemy = player;
      killplayer(player, enemyteammates[1]);
      break;
    }

    while(!gulagplayer.gulagarena && !gulagenemy.gulagarena) {
      waitframe();
    }

    wait 10;
    setDvar(@ "hash_e43719f8cb449c07", 1);
    killplayer(gulagenemy, gulagplayer);

    while(host getspectatingplayer() != gulagplayer) {
      println("<dev string:x31>");
      wait 1;
    }

    wait 10;
    setDvar(@ "hash_e43719f8cb449c07", 0);
  }

  if(argshave(args, "gulag8")) {
    level.gulag.timelimit = 3;
    setDvar(@ "scr_br_fc_overtime", 3);
    setDvar(@ "hash_e5f703a38f6e8043", -1);
    killplayer(host, enemyteammates[0]);
    host waittill(#"killcam_ended");
    wait 2;
    gulagplayer = undefined;

    foreach(player in hostteammates) {
      if(player != host) {
        player function_b1cdc0bf7635456c(1);
        gulagplayer = player;
        gulagplayer br_gulag::initplayerjail();
        break;
      }
    }

    while(!isDefined(host getspectatingplayer())) {
      waitframe();
    }

    while(host getspectatingplayer() != gulagplayer) {
      iprintlnbold("Switch to spectating gulag player");
      waitframe();
    }

    wait 1;
    gulagenemy = undefined;

    foreach(player in enemyteammates[0]) {
      player function_b1cdc0bf7635456c(1);
      gulagenemy = player;
      killplayer(player, enemyteammates[1]);
      break;
    }
  }

  if(argshave(args, "gulag9")) {
    host function_b1cdc0bf7635456c(1);
    enemy = killplayer(host, enemyteammates[0]);
    enemy function_b1cdc0bf7635456c(1);
    killplayer(enemy, hostteammates);

    foreach(player in hostteammates) {
      if(player != host) {
        killplayer(player, enemyteammates[0]);
      }
    }

    foreach(player in enemyteammates[0]) {
      if(player != enemy) {
        killplayer(player, enemyteammates[1]);
      }
    }

    while(!host.gulagarena) {
      waitframe();
    }

    wait 10;
    setDvar(@ "hash_e43719f8cb449c07", 1);
    setDvar(@ "hash_2c879521333c4987", 3);
    killplayer(host, enemy);
    wait 9;
    setDvar(@ "hash_e43719f8cb449c07", 0);
    setDvar(@ "hash_2c879521333c4987", 0);
  }

  if(argshave(args, "gulag10")) {
    var_30d66a3a0ddc4e9 = enemyteammates[0][0];
    var_30d66a3a0ddc4e9 function_b1cdc0bf7635456c(1);
    killplayer(var_30d66a3a0ddc4e9, enemyteammates[1]);
    var_30d63a3a0ddbe50 = enemyteammates[1][0];
    var_30d63a3a0ddbe50 function_b1cdc0bf7635456c(1);
    killplayer(var_30d63a3a0ddbe50, enemyteammates[0]);
    wait 1;
    var_308fea3a0d8ea5a = host;
    var_308fea3a0d8ea5a function_b1cdc0bf7635456c(1);
    killplayer(var_308fea3a0d8ea5a, enemyteammates[0]);
    var_308fda3a0d8e827 = enemyteammates[0][1];
    var_308fda3a0d8e827 function_b1cdc0bf7635456c(1);
    killplayer(var_308fda3a0d8e827, enemyteammates[1]);

    while(!var_30d66a3a0ddc4e9.gulagarena || !var_30d63a3a0ddbe50.gulagarena || !var_308fea3a0d8ea5a.jailed || !var_308fda3a0d8e827.jailed) {
      waitframe();
    }

    setDvar(@ "hash_98b297a8680cbdc2", 1);
    playerc = enemyteammates[1][1];
    playerc function_b1cdc0bf7635456c(1);
    killplayer(playerc, enemyteammates[0]);
    wait 1;

    while(playerc.gulagloading) {
      waitframe();
    }

    br_gulag::shutdowngulag("circle_index", 0);
    wait 1;
    disconnectbot(playerc);
    wait 3;
    setDvar(@ "hash_98b297a8680cbdc2", 0);
  }

  if(argshave(args, "gulag11")) {
    host function_b1cdc0bf7635456c(1);
    putinlaststand(host, enemyteammates[1]);
    wait 1;
    br_gulag::shutdowngulag("circle_index", 0);
    wait 1;
    host laststand::exit("last_stand_self_revive");
    wait 10;
    killplayer(host, enemyteammates[0]);
  }

  if(argshave(args, "reconGulag1")) {
    setDvar(@ "br_minplayers", 9);
    wait 5;
    enemy1 = enemyteammates[0][0];
    enemy2 = enemyteammates[1][0];
    disconnectbot(enemyteammates[0][2]);
    disconnectbot(enemyteammates[0][1]);
    disconnectbot(enemyteammates[1][2]);
    disconnectbot(enemyteammates[1][1]);
    disconnectbot(hostteammates[2]);
    disconnectbot(hostteammates[1]);
    wait 1;
    host playerstartrecondronewait();
    enemy1 function_b1cdc0bf7635456c(1);
    killplayerinstant(enemy1, enemy2);
    wait 7;
    host function_b1cdc0bf7635456c(1);

    if(!isDefined(host.perks["specialty_pistoldeath"])) {
      host perk::giveperk("specialty_pistoldeath");
    }

    killplayerinstant(host, enemy2, 1);

    while(!host.gulagarena) {
      waitframe();
    }

    wait 10;
    killplayerinstant(enemy1, host);
  }

  if(argshave(args, "reconGulag2")) {
    enemy1 = enemyteammates[0][0];
    enemy2 = enemyteammates[0][1];
    friendly1 = hostteammates[1];
    friendly2 = hostteammates[2];

    if(friendly1 == host) {
      friendly1 = hostteammates[0];
    } else if(friendly2 == host) {
      friendly2 = hostteammates[0];
    }

    disconnectbot(enemyteammates[0][2]);
    disconnectbot(enemyteammates[1][2]);
    disconnectbot(enemyteammates[1][1]);
    disconnectbot(enemyteammates[1][0]);
    killplayerinstant(friendly2, enemy1);
    wait 1;
    friendly1 playerstartrecondronewait();
    wait 2;
    killplayerinstant(host, enemy1);
    host waittill(#"killcam_ended");
    wait 3;
    enemy2 function_b1cdc0bf7635456c(1);
    killplayerinstant(enemy2, friendly1);
    friendly1 function_b1cdc0bf7635456c(1);

    if(!isDefined(friendly1.perks["specialty_pistoldeath"])) {
      friendly1 perk::giveperk("specialty_pistoldeath");
    }

    killplayerinstant(friendly1, enemy1, 1);

    while(!friendly1.gulagarena) {
      waitframe();
    }

    wait 10;
    killplayerinstant(friendly1, enemy2);
  }

  if(argshave(args, "gulagqueue")) {
    arena = getdvarint(@ "hash_ad0ddaf795b2ef1a", 0);
    setDvar(@ "hash_8bdee07fa09e810a", arena);
    setDvar(@ "hash_8be34599dfa102b8", 30);
    setDvar(@ "scr_br_fc_overtime", 9999);
    setDvar(@ "hash_e5f703a38f6e8043", 9999);
    setDvar(@ "scr_br_fc_flag_capture_time", 300);
    enemyteammates[0][0] function_b1cdc0bf7635456c(1);
    killplayer(enemyteammates[0][0], enemyteammates[1]);
    enemyteammates[1][0] function_b1cdc0bf7635456c(1);
    killplayer(enemyteammates[1][0], enemyteammates[0]);
    wait 1;
    enemyteammates[0][1] function_b1cdc0bf7635456c(1);
    killplayer(enemyteammates[0][1], enemyteammates[1]);
    enemyteammates[1][1] function_b1cdc0bf7635456c(1);
    killplayer(enemyteammates[1][1], enemyteammates[0]);
    wait 1;
    hostteammates[1] function_b1cdc0bf7635456c(1);
    killplayer(hostteammates[1], enemyteammates[1]);
    enemyteammates[0][2] function_b1cdc0bf7635456c(1);
    killplayer(enemyteammates[0][2], enemyteammates[1]);
    wait 1;
    host function_b1cdc0bf7635456c(1);
    killplayer(host, enemyteammates[1]);
    enemyteammates[1][2] function_b1cdc0bf7635456c(1);
    killplayer(enemyteammates[1][2], host);
  }

  if(argshave(args, "gulag_die_same_frame")) {
    host function_b1cdc0bf7635456c(1);
    enemy = killplayer(host, enemyteammates[0]);
    enemy function_b1cdc0bf7635456c(1);
    killplayer(enemy, hostteammates);

    while(!enemy.gulagarena) {
      waitframe();
    }

    wait 10;
    host dodamage(500, enemy.origin, enemy, undefined, "MOD_RIFLE_BULLET", enemy getcurrentprimaryweapon());
    enemy dodamage(500, host.origin, host, undefined, "MOD_RIFLE_BULLET", host getcurrentprimaryweapon());
    host dodamage(500, enemy.origin, enemy, undefined, "MOD_RIFLE_BULLET", enemy getcurrentprimaryweapon());
    enemy dodamage(500, host.origin, host, undefined, "MOD_RIFLE_BULLET", host getcurrentprimaryweapon());
  }

  if(argshave(args, "gulag_spectated_player")) {
    function_e29ff97063325857();
    enemy1 = enemyteammates[0][0];
    enemy2 = enemyteammates[1][0];
    friendly1 = hostteammates[1];
    friendly2 = hostteammates[2];

    if(friendly1 == host) {
      friendly1 = hostteammates[0];
    } else if(friendly2 == host) {
      friendly2 = hostteammates[0];
    }

    disconnectbot(enemyteammates[0][2]);
    disconnectbot(enemyteammates[0][1]);
    disconnectbot(enemyteammates[1][2]);
    disconnectbot(enemyteammates[1][1]);
    disconnectbot(hostteammates[2]);
    disconnectbot(hostteammates[1]);
    killplayer(host, enemy1);
    br_spectate::waittillspectating(host);
    wait 2;
    enemy = host br_spectate::playergetspectatingplayer();
    assert(enemy == enemy1);
    enemy1 function_b1cdc0bf7635456c(1);
    killplayer(enemy1, enemy2);
    br_spectate::waittillspectating(host);
    wait 2;
    enemy = host br_spectate::playergetspectatingplayer();
    assert(enemy == enemy2);
  }

  if(argshave(args, "gulag_buyback")) {
    enemy1 = enemyteammates[0][0];
    enemy2 = enemyteammates[1][0];
    friendly1 = hostteammates[1];
    friendly2 = hostteammates[2];

    if(friendly1 == host) {
      friendly1 = hostteammates[0];
    } else if(friendly2 == host) {
      friendly2 = hostteammates[0];
    }

    disconnectbot(friendly2);
    enemy1 function_b1cdc0bf7635456c(1);
    killplayer(enemy1, friendly1);
    friendly1 function_b1cdc0bf7635456c(1);
    killplayer(friendly1, enemy2);

    while(!friendly1.gulagarena) {
      waitframe();
    }

    wait 12;
    killplayer(friendly1, enemy1);
    host iprintlnbold("Gulag Done");
    wait getdvarint(@ "hash_b5628a6bd327384a", 3);
    host currency::add_currency_amount("cash", 300);
    host thread[[level.var_952b959a42f49b29]](0);
  }
}

function function_c751dff3bd2d2dfe(args, host, hostteammates, enemyteammates) {
  if(argshave(args, "killcam1") || argshave(args, "killchain") || argshave(args, "disconnect1") || argshave(args, "disconnect2") || argshave(args, "disconnect3")) {
    killplayer(host, enemyteammates[0]);

    if(argshave(args, "disconnect2")) {
      while(host.sessionstate != "intermission") {
        waitframe();
      }

      while(host.sessionstate == "intermission") {
        waitframe();
      }
    } else if(argshave(args, "disconnect3")) {
      while(host.sessionstate != "intermission") {
        waitframe();
      }

      wait 0.5;
    } else {
      br_spectate::waittillspectating(host);
      wait 3;

      if(argshave(args, "disconnect1")) {
        host iprintlnbold("Waiting");
        wait 10;
      }
    }
  }

  if(argshave(args, "disconnect1") || argshave(args, "disconnect2") || argshave(args, "disconnect3")) {
    playertospectate = host br_spectate::playergetspectatingplayer();
    disconnectbot(playertospectate);
  }

  if(argshave(args, "killkill")) {
    enemy = enemyteammates[0][0];

    foreach(player in hostteammates) {
      if(player != host) {
        killplayer(player, enemy);
      }
    }

    killplayer(enemy, host);
    wait 10;
    killplayer(host, enemy);
  }

  if(argshave(args, "killcam2")) {
    enemy = killplayer(host, enemyteammates[0]);
    wait 3;
    killplayer(host.nextplayertospectate, enemyteammates[0]);
  }

  if(argshave(args, "killcam3")) {
    friendly1 = hostteammates[1];
    friendly2 = hostteammates[2];
    enemy1 = enemyteammates[0][0];
    enemy2 = enemyteammates[1][0];

    if(friendly1 == host) {
      friendly1 = hostteammates[0];
    } else if(friendly2 == host) {
      friendly2 = hostteammates[0];
    }

    host function_b1cdc0bf7635456c(1);
    killplayer(host, enemy1);
    wait 4;
    killplayer(enemy1, friendly1);
  }

  if(argshave(args, "twooneframe")) {
    foreach(player in hostteammates) {
      if(player != host) {
        killplayer(player, enemyteammates[0]);
        break;
      }
    }

    wait 5;

    foreach(player in hostteammates) {
      if(isalive(player)) {
        killplayerinstant(player, enemyteammates[0]);
      }
    }
  }

  if(argshave(args, "suicide")) {
    foreach(player in hostteammates) {
      if(player != host) {
        killplayer(player, enemyteammates[0]);
      }
    }

    wait 5;

    if(isDefined(host.perks["specialty_pistoldeath"])) {
      host perk::removeperk("specialty_pistoldeath");
    }

    host suicide();
  }

  if(argshave(args, "team")) {
    foreach(player in hostteammates) {
      if(player != host) {
        killplayerinstant(player, enemyteammates[0]);
      }
    }
  }

  if(argshave(args, "team_kill1")) {
    foreach(player in hostteammates) {
      player function_b1cdc0bf7635456c(1);

      if(!player br_public::hasrespawntoken()) {
        player namespace_2afd1329f38a0c5e::function_190ce3e2e0f50a8a();
      }
    }

    [enemy1, enemy2, enemy3, var_e9cc371400fe5a1e, enemya, enemyb, enemyc, var_e9cc071400fdf08e, friendly1, friendly2, var_18989cc3650ea6da] = function_ffc7663a2890937d(host, hostteammates, enemyteammates);
    function_c422639df6615578(host, enemyteammates[0]);
    function_2610bdbc76709973(host);
    player1 = host getspectatingplayer();
    player2 = undefined;
    var_10f53f41c4b87d6c = undefined;

    foreach(teammate in hostteammates) {
      if(teammate == host) {
        continue;
      }

      if(!player2 && teammate != player1) {
        player2 = teammate;
        continue;
      }

      if(!var_10f53f41c4b87d6c && teammate != player2 && teammate != player1) {
        var_10f53f41c4b87d6c = teammate;
      }
    }

    if(player2 br_public::hasrespawntoken()) {
      player2 namespace_2afd1329f38a0c5e::function_16ab0a48337237ef(1);
    }

    wait 5;
    function_c422639df6615578(player1, enemyteammates[0]);
    wait getdvarint(@ "hash_f9c33af9782cfaa", 2);
    function_c422639df6615578(player2, enemyteammates[0]);
    wait getdvarint(@ "hash_f9c33af9782cfaa", 2);
    function_c422639df6615578(var_10f53f41c4b87d6c, enemyteammates[0]);
  }

  if(argshave(args, "team_kill2")) {
    foreach(player in hostteammates) {
      player function_b1cdc0bf7635456c(1);

      if(!player br_public::hasrespawntoken()) {
        player namespace_2afd1329f38a0c5e::function_190ce3e2e0f50a8a();
      }
    }

    [enemy1, enemy2, enemy3, var_e9cc371400fe5a1e, enemya, enemyb, enemyc, var_e9cc071400fdf08e, friendly1, friendly2, var_18989cc3650ea6da] = function_ffc7663a2890937d(host, hostteammates, enemyteammates);
    function_c422639df6615578(friendly1, enemyteammates[0]);
    wait getdvarint(@ "hash_d755832a34af1808", 1);
    function_c422639df6615578(host, enemyteammates[0]);
    wait getdvarint(@ "hash_d755832a34af1808", 1);
    function_c422639df6615578(friendly2, enemyteammates[0]);
    wait getdvarint(@ "hash_d755832a34af1808", 1);
    function_c422639df6615578(var_18989cc3650ea6da, enemyteammates[0]);
  }

  if(argshave(args, "team_kill3")) {
    foreach(player in hostteammates) {
      player function_b1cdc0bf7635456c(1);

      if(!player br_public::hasrespawntoken()) {
        player namespace_2afd1329f38a0c5e::function_190ce3e2e0f50a8a();
      }
    }

    [enemy1, enemy2, enemy3, var_e9cc371400fe5a1e, enemya, enemyb, enemyc, var_e9cc071400fdf08e, friendly1, friendly2, var_18989cc3650ea6da] = function_ffc7663a2890937d(host, hostteammates, enemyteammates);
    function_c422639df6615578(friendly1, enemyteammates[0]);
    function_2610bdbc76709973(friendly1);
    wait 1;
    function_c422639df6615578(host, enemyteammates[0]);
    function_2610bdbc76709973(host);
    wait 1;
    function_c422639df6615578(friendly2, enemyteammates[0]);
    function_2610bdbc76709973(friendly2);
    wait 1;
    function_c422639df6615578(var_18989cc3650ea6da, enemyteammates[0]);
    function_2610bdbc76709973(var_18989cc3650ea6da);
    wait 1;

    while(!isalive(friendly1)) {
      waitframe();
    }

    while(!friendly1 isonground()) {
      waitframe();
    }

    function_c422639df6615578(friendly1, enemyteammates[0]);
  }

  if(argshave(args, "team_kill4")) {
    foreach(player in hostteammates) {
      player function_b1cdc0bf7635456c(1);

      if(player br_public::hasrespawntoken()) {
        player namespace_2afd1329f38a0c5e::function_16ab0a48337237ef(1);
      }
    }

    [enemy1, enemy2, enemy3, var_e9cc371400fe5a1e, enemya, enemyb, enemyc, var_e9cc071400fdf08e, friendly1, friendly2, var_18989cc3650ea6da] = function_ffc7663a2890937d(host, hostteammates, enemyteammates);
    function_c422639df6615578(friendly1, enemyteammates[0]);
    wait getdvarint(@ "hash_4027b1d1dd124bf4", 1);
    function_c422639df6615578(var_18989cc3650ea6da, enemyteammates[0]);
    wait getdvarint(@ "hash_4027b1d1dd124bf4", 1);
    function_c422639df6615578(friendly2, enemyteammates[0]);
    wait getdvarint(@ "hash_4027b1d1dd124bf4", 1);
    function_c422639df6615578(host, enemyteammates[0]);
  }

  if(argshave(args, "team_kill5")) {
    foreach(player in hostteammates) {
      player function_b1cdc0bf7635456c(1);

      if(!player br_public::hasrespawntoken()) {
        player namespace_2afd1329f38a0c5e::function_190ce3e2e0f50a8a();
      }
    }

    delay = level.respawndelay;
    level.respawndelay = 5;
    [enemy1, enemy2, enemy3, var_e9cc371400fe5a1e, enemya, enemyb, enemyc, var_e9cc071400fdf08e, friendly1, friendly2, var_18989cc3650ea6da] = function_ffc7663a2890937d(host, hostteammates, enemyteammates);
    playerspectating = host;
    var_1221a70ea074edbb = var_18989cc3650ea6da;

    if(getdvarint(@ "hash_4ed470f672284683", 0)) {
      playerspectating = var_18989cc3650ea6da;
      var_1221a70ea074edbb = host;
    }

    function_c422639df6615578(friendly2, enemyteammates[0]);
    function_c422639df6615578(friendly1, enemyteammates[0]);
    function_c422639df6615578(playerspectating, enemyteammates[0]);
    function_fe9666e7527f1c03(playerspectating);
    wait 1;
    function_40f98be3db373c08(playerspectating);
    wait 1;
    function_fe9666e7527f1c03(friendly1);
    wait 1;
    function_40f98be3db373c08(friendly1);
    wait 1;
    function_fe9666e7527f1c03(friendly2);
    wait 1;
    function_40f98be3db373c08(friendly2);
    wait 1;
    function_c422639df6615578(friendly2, enemyteammates[0]);
    function_c422639df6615578(friendly1, enemyteammates[0]);
    function_c422639df6615578(playerspectating, enemyteammates[0]);
    function_2610bdbc76709973(playerspectating);
    function_2610bdbc76709973(friendly1);
    function_2610bdbc76709973(friendly2);
    wait 4;
    function_c422639df6615578(var_1221a70ea074edbb, enemyteammates[0]);
    function_fe9666e7527f1c03(var_1221a70ea074edbb);
    function_40f98be3db373c08(var_1221a70ea074edbb);
    wait 4;
    function_c422639df6615578(var_1221a70ea074edbb, enemyteammates[0]);
    level.respawndelay = delay;
  }

  if(argshave(args, "team_kill6")) {
    if(hasomnvar("ui_resurgenceRespawnTimer")) {
      foreach(player in hostteammates) {
        player function_b1cdc0bf7635456c(1);

        if(player br_public::hasrespawntoken()) {
          player namespace_2afd1329f38a0c5e::function_16ab0a48337237ef(1);
        }
      }
    }

    [enemy1, enemy2, enemy3, var_e9cc371400fe5a1e, enemya, enemyb, enemyc, var_e9cc071400fdf08e, friendly1, friendly2, var_18989cc3650ea6da] = function_ffc7663a2890937d(host, hostteammates, enemyteammates);
    disconnectbot(friendly2);
    disconnectbot(var_18989cc3650ea6da);
    playerspectating = host;
    var_1221a70ea074edbb = friendly1;

    if(getdvarint(@ "hash_4ed470f672284683", 0)) {
      playerspectating = friendly1;
      var_1221a70ea074edbb = host;
    }

    function_c422639df6615578(playerspectating, enemyteammates[0]);
    function_2610bdbc76709973(playerspectating);
    wait 5;
    function_c422639df6615578(var_1221a70ea074edbb, enemyteammates[0]);
  }

  if(argshave(args, "team_kill7")) {
    foreach(player in hostteammates) {
      player function_b1cdc0bf7635456c(1);

      if(player br_public::hasrespawntoken()) {
        player namespace_2afd1329f38a0c5e::function_16ab0a48337237ef(1);
      }
    }

    [enemy1, enemy2, enemy3, var_e9cc371400fe5a1e, enemya, enemyb, enemyc, var_e9cc071400fdf08e, friendly1, friendly2, var_18989cc3650ea6da] = function_ffc7663a2890937d(host, hostteammates, enemyteammates);
    function_c422639df6615578(host, enemyteammates[0]);
    function_2610bdbc76709973(host);
    wait getdvarint(@ "hash_4027b1d1dd124bf4", 5);
    function_c422639df6615578(friendly1, enemyteammates[0]);
    wait getdvarint(@ "hash_4027b1d1dd124bf4", 5);
    function_c422639df6615578(friendly2, enemyteammates[0]);
    wait getdvarint(@ "hash_4027b1d1dd124bf4", 5);
    function_c422639df6615578(var_18989cc3650ea6da, enemyteammates[0]);
    wait getdvarint(@ "hash_4027b1d1dd124bf4", 5);
    function_2610bdbc76709973(host);
    player1 = host getspectatingplayer();
    putinlaststand(player1, host);
    wait 3;
    function_990e587147e3db02(player1);
  }

  if(argshave(args, "team_kill8")) {
    foreach(player in hostteammates) {
      player function_b1cdc0bf7635456c(1);

      if(!player br_public::hasrespawntoken()) {
        player namespace_2afd1329f38a0c5e::function_190ce3e2e0f50a8a();
      }
    }

    [enemy1, enemy2, enemy3, var_e9cc371400fe5a1e, enemya, enemyb, enemyc, var_e9cc071400fdf08e, friendly1, friendly2, var_18989cc3650ea6da] = function_ffc7663a2890937d(host, hostteammates, enemyteammates);
    function_c422639df6615578(friendly1, enemyteammates[0]);
    function_c422639df6615578(friendly2, enemyteammates[0]);
    thread function_c422639df6615578(var_18989cc3650ea6da, enemyteammates[0]);
    wait 1;
    function_c422639df6615578(host, enemyteammates[0]);
  }

  if(argshave(args, "team_kill9")) {
    logstring("SPECTATE DEBUG: ------------------------------------------------------------------------------");
    logstring("SPECTATE DEBUG: Scripted Test Start");

    foreach(player in hostteammates) {
      player function_b1cdc0bf7635456c(1);

      if(!player br_public::hasrespawntoken()) {
        player namespace_2afd1329f38a0c5e::function_190ce3e2e0f50a8a();
      }
    }

    [enemy1, enemy2, enemy3, var_e9cc371400fe5a1e, enemya, enemyb, enemyc, var_e9cc071400fdf08e, friendly1, friendly2, var_18989cc3650ea6da] = function_ffc7663a2890937d(host, hostteammates, enemyteammates);
    friendly1 namespace_2afd1329f38a0c5e::function_16ab0a48337237ef(1);
    var_18989cc3650ea6da namespace_2afd1329f38a0c5e::function_16ab0a48337237ef(1);
    friendly1.testname = "JKozmaryRVN";
    friendly2.testname = "JWohlerRVN";
    var_18989cc3650ea6da.testname = "JFisch2RVN";
    host.testname = "FrancescoRVN";
    setDvar(@ "hash_9465918bde5118eb", 1);
    function_c422639df6615578(friendly1, enemyteammates[0]);
    br_spectate::waittillspectating(friendly1);
    wait 2;
    setDvar(@ "hash_9465918bde5118eb", 0);
    function_c422639df6615578(friendly2, enemyteammates[0]);
    function_5aabcb7460bfd4b5(friendly2);
    wait 1;
    setDvar(@ "hash_9465918bde5118eb", 0);
    function_c422639df6615578(var_18989cc3650ea6da, enemyteammates[0]);
    wait getdvarfloat(@ "hash_d755832a34af1808", 1);
    setDvar(@ "hash_9465918bde5118eb", 0);
    function_c422639df6615578(host, enemyteammates[0]);
    wait getdvarfloat(@ "hash_4027afd1dd12478e", 1);
    var_18989cc3650ea6da notify(#"abort_killcam");
    function_4a2850a247fe47c9(friendly2);
    friendly2 notify(#"abort_killcam");
    deregisterdvar(@ "hash_9465918bde5118eb");
  }

  if(argshave(args, "team_kill_10")) {
    logstring("SPECTATE DEBUG: ------------------------------------------------------------------------------");
    logstring("SPECTATE DEBUG: Scripted Test Start");

    foreach(player in hostteammates) {
      player function_b1cdc0bf7635456c(1);

      if(!player br_public::hasrespawntoken()) {
        player namespace_2afd1329f38a0c5e::function_190ce3e2e0f50a8a();
      }
    }

    [enemy1, enemy2, enemy3, var_e9cc371400fe5a1e, enemya, enemyb, enemyc, var_e9cc071400fdf08e, friendly1, friendly2, var_18989cc3650ea6da] = function_ffc7663a2890937d(host, hostteammates, enemyteammates);
    Jordan = friendly1;
    var_d29d13d5117d415d = friendly2;
    var_14ee11e2601d51a5 = var_18989cc3650ea6da;
    francesco = host;
    Jordan namespace_2afd1329f38a0c5e::function_16ab0a48337237ef(1);
    var_14ee11e2601d51a5 namespace_2afd1329f38a0c5e::function_16ab0a48337237ef(1);
    Jordan.testname = "JKozmaryRVN";
    var_d29d13d5117d415d.testname = "JWohlerRVN";
    var_14ee11e2601d51a5.testname = "JFisch2RVN";
    francesco.testname = "FrancescoRVN";
    setDvar(@ "hash_9465918bde5118eb", 1);
    function_c422639df6615578(Jordan, enemyteammates[0]);
    br_spectate::waittillspectating(Jordan);
    wait 2;
    setDvar(@ "hash_9465918bde5118eb", 0);
    function_c422639df6615578(var_d29d13d5117d415d, enemyteammates[0], 0.1);
    wait getdvarfloat(@ "hash_4027ded1dd12aeeb", 5);
    setDvar(@ "hash_9465918bde5118eb", 0);
    thread function_c422639df6615578(var_14ee11e2601d51a5, enemyteammates[0], 0.1);
    wait getdvarfloat(@ "hash_d755832a34af1808", 2.1);
    setDvar(@ "hash_9465918bde5118eb", 0);
    thread function_c422639df6615578(francesco, enemyteammates[0], 0.1);
    wait getdvarfloat(@ "hash_4027afd1dd12478e", 1.5);
    var_14ee11e2601d51a5 notify(#"abort_killcam");
    function_4a2850a247fe47c9(var_d29d13d5117d415d);
    var_d29d13d5117d415d notify(#"abort_killcam");
    deregisterdvar(@ "hash_9465918bde5118eb");
  }

  if(argshave(args, "team_kill_11")) {
    logstring("SPECTATE DEBUG: ------------------------------------------------------------------------------");
    logstring("SPECTATE DEBUG: Scripted Test Start");

    foreach(player in hostteammates) {
      player function_b1cdc0bf7635456c(1);

      if(!player br_public::hasrespawntoken()) {
        player namespace_2afd1329f38a0c5e::function_190ce3e2e0f50a8a();
      }
    }

    [enemy1, enemy2, enemy3, var_e9cc371400fe5a1e, enemya, enemyb, enemyc, var_e9cc071400fdf08e, friendly1, friendly2, var_18989cc3650ea6da] = function_ffc7663a2890937d(host, hostteammates, enemyteammates);
    friendly1 namespace_2afd1329f38a0c5e::function_16ab0a48337237ef(1);
    friendly2 namespace_2afd1329f38a0c5e::function_16ab0a48337237ef(1);
    friendly1.testname = "Dead1";
    friendly2.testname = "Dead2";
    var_18989cc3650ea6da.testname = "Respawner";
    host.testname = "Host";
    setDvar(@ "hash_9465918bde5118eb", 1);
    thread function_c422639df6615578(friendly1, enemyteammates[0]);
    thread function_c422639df6615578(friendly2, enemyteammates[0]);
    function_3c936eb573b412c0(friendly1);
    function_3c936eb573b412c0(friendly2);
    wait 1;
    setDvar(@ "hash_e43719f8cb449c07", 1);
    setDvar(@ "hash_9465918bde5118eb", 0);
    thread function_c422639df6615578(var_18989cc3650ea6da, enemyteammates[0], 0.1);
    wait getdvarfloat(@ "hash_d755832a34af1808", 1.5);
    function_c422639df6615578(host, enemyteammates[0], 0.1);
    function_5aabcb7460bfd4b5(host);
    host notify(#"abort_killcam");
    wait getdvarfloat(@ "hash_4027afd1dd12478e", 4);
    setDvar(@ "hash_e43719f8cb449c07", 0);
    deregisterdvar(@ "hash_9465918bde5118eb");
  }

  if(argshave(args, "team_kill_disconnect1")) {
    foreach(player in hostteammates) {
      player function_b1cdc0bf7635456c(1);

      if(!player br_public::hasrespawntoken()) {
        player namespace_2afd1329f38a0c5e::function_190ce3e2e0f50a8a();
      }
    }

    [enemy1, enemy2, enemy3, var_e9cc371400fe5a1e, enemya, enemyb, enemyc, var_e9cc071400fdf08e, friendly1, friendly2, var_18989cc3650ea6da] = function_ffc7663a2890937d(host, hostteammates, enemyteammates);
    disconnectbot(friendly1);
    wait getdvarint(@ "hash_4027ded1dd12aeeb", 1);
    killplayerinstant(host, enemyteammates[0]);
    wait getdvarint(@ "hash_4027ded1dd12aeeb", 1);
    disconnectbot(friendly2);
    wait getdvarint(@ "hash_4027ded1dd12aeeb", 1);
    disconnectbot(var_18989cc3650ea6da);
  }

  if(argshave(args, "team_kill_disconnect2")) {
    foreach(player in hostteammates) {
      player function_b1cdc0bf7635456c(1);

      if(!player br_public::hasrespawntoken()) {
        player namespace_2afd1329f38a0c5e::function_190ce3e2e0f50a8a();
      }
    }

    [enemy1, enemy2, enemy3, var_e9cc371400fe5a1e, enemya, enemyb, enemyc, var_e9cc071400fdf08e, friendly1, friendly2, var_18989cc3650ea6da] = function_ffc7663a2890937d(host, hostteammates, enemyteammates);
    function_c422639df6615578(host, enemyteammates[0]);
    function_2610bdbc76709973(host);
    player1 = host getspectatingplayer();
    player2 = undefined;
    var_10f53f41c4b87d6c = undefined;

    foreach(teammate in hostteammates) {
      if(teammate == host) {
        continue;
      }

      if(!player2 && teammate != player1) {
        player2 = teammate;
        continue;
      }

      if(!var_10f53f41c4b87d6c && teammate != player2 && teammate != player1) {
        var_10f53f41c4b87d6c = teammate;
      }
    }

    disconnectbot(player1);
    wait getdvarint(@ "hash_4027dfd1dd12b11e", 4);
    disconnectbot(player2);
    wait getdvarint(@ "hash_4027dfd1dd12b11e", 4);
    disconnectbot(var_10f53f41c4b87d6c);
  }

  if(argshave(args, "team_disconnect1")) {
    foreach(player in hostteammates) {
      player function_b1cdc0bf7635456c(1);

      if(player br_public::hasrespawntoken()) {
        player namespace_2afd1329f38a0c5e::function_16ab0a48337237ef(1);
      }
    }

    [enemy1, enemy2, enemy3, var_e9cc371400fe5a1e, enemya, enemyb, enemyc, var_e9cc071400fdf08e, friendly1, friendly2, var_18989cc3650ea6da] = function_ffc7663a2890937d(host, hostteammates, enemyteammates);
    killplayerinstant(host, enemyteammates[0]);
    function_2610bdbc76709973(host);
    count = 7;

    while(count > 0) {
      while(!host getspectatingplayer()) {
        waitframe();
      }

      bot = host getspectatingplayer();
      wait getdvarint(@ "hash_4027e0d1dd12b351", 3);
      disconnectbot(bot);
      count--;
      setomnvarforallclients("ui_round_end_reason", 0);
      setomnvarforallclients("ui_round_end_title", 0);
      setomnvarforallclients("post_game_state", 0);
      setomnvarforallclients("ui_br_squad_eliminated_active", 0);
    }
  }

  if(argshave(args, "moving")) {
    killplayerinstant(host, enemyteammates[0]);

    while(!isDefined(host.playertospectate)) {
      waitframe();
    }

    player = host.playertospectate;
    dir = anglesToForward(player.angles);
    amount = getdvarint(@ "testforward", 5);

    for(spectatingplayer = host getspectatingplayer(); !isDefined(spectatingplayer); spectatingplayer = host getspectatingplayer()) {
      nextorg = player.origin + dir * amount;
      player setOrigin(nextorg);
      waitframe();
    }
  }

  if(argshave(args, "deathWater")) {
    host setOrigin((28252, -32627, -415));
  }

  if(argshave(args, "disconnectswitch1")) {
    killplayerinstant(host, enemyteammates[0]);
    br_spectate::waittillspectating(host);
    friendly = host br_spectate::playergetspectatingplayer();

    while(!host buttonPressed("BUTTON_RSHLDR")) {
      waitframe();
    }

    friendly2 = undefined;

    foreach(player in hostteammates) {
      if(player != host && player != friendly) {
        friendly2 = player;
        break;
      }
    }

    wait 0.5;
    disconnectbot(friendly2);
  }

  if(argshave(args, "disconnectswitch2")) {
    killplayerinstant(host, enemyteammates[0]);
    br_spectate::waittillspectating(host);
    friendly = host br_spectate::playergetspectatingplayer();

    while(!host buttonPressed("BUTTON_RSHLDR")) {
      waitframe();
    }

    wait 0.5;
    disconnectbot(friendly);
  }

  if(argshave(args, "endspectate")) {
    level.br_infils_disabled = 1;

    setdevdvar(@ "hash_7a1447160ba151fe", 1);

    setDvar(@ "br_minplayers", 2);
    level.gulag.maxuses = 0;
    wait 1;
    killplayerinstant(host, enemyteammates[0]);
    br_spectate::waittillspectating(host);
    wait 2;

    foreach(player in hostteammates) {
      if(player != host) {
        killplayerinstant(player, enemyteammates[0]);
      }
    }

    br_spectate::waittillspectating(host);
    wait 2;
    enemy = host br_spectate::playergetspectatingplayer();
    killplayerinstant(enemy, enemyteammates[1]);
    br_spectate::waittillspectating(host);
    wait 2;
    enemy = host br_spectate::playergetspectatingplayer();
    killplayerinstant(enemy, enemyteammates[1]);
    br_spectate::waittillspectating(host);
    wait 2;
    enemy = host br_spectate::playergetspectatingplayer();
    killplayerinstant(enemy, enemyteammates[1]);
    br_spectate::waittillspectating(host);
    wait 2;
  }

  if(argshave(args, "teamwipe1")) {
    setDvar(@ "hash_2c879521333c4987", 5);

    foreach(player in hostteammates) {
      if(player != host) {
        killplayerinstant(player, enemyteammates[0]);
      }
    }

    wait getdvarfloat(@ "test_teamwipe", 5);
    enemy = killplayerinstant(host, enemyteammates[0]);
    wait getdvarfloat(@ "hash_1f5ea86d19b61851", 13);
    killplayerinstant(enemy, enemyteammates[1]);
  }

  if(argshave(args, "deathswitch1")) {
    setDvar(@ "hash_2c879521333c4987", 5);
    killplayerinstant(host, enemyteammates[0]);
    br_spectate::waittillspectating(host);
    friendly = host br_spectate::playergetspectatingplayer();

    while(!host buttonPressed("BUTTON_RSHLDR")) {
      waitframe();
    }

    friendly2 = undefined;

    foreach(player in hostteammates) {
      if(player != host && player != friendly) {
        friendly2 = player;
        break;
      }
    }

    wait 0.5;
    killplayerinstant(friendly2, enemyteammates[0]);
  }

  if(argshave(args, "killall")) {
    level.overrideingraceperiod = 1;
    lastplayer = hostteammates[1];

    foreach(player in hostteammates) {
      if(player != lastplayer) {
        killplayerinstant(player, enemyteammates[0]);
      }
    }

    foreach(player in enemyteammates[0]) {
      killplayerinstant(player, enemyteammates[1]);
    }

    foreach(player in enemyteammates[1]) {
      killplayerinstant(player, enemyteammates[0]);
    }

    wait 10;
    disconnectbot(lastplayer);
    level.overrideingraceperiod = undefined;
  }

  if(argshave(args, "moneykill")) {
    foreach(player in hostteammates) {
      if(player != host) {
        player br_plunder::playersetplundercount(45);
        player function_b1cdc0bf7635456c(1);
        killplayerinstant(player, enemyteammates[0]);
      }
    }

    wait 5;
    killplayerinstant(host, enemyteammates[0]);
  }

  if(argshave(args, "teamwipe2")) {
    killplayerinstant(host, enemyteammates[0]);
    host waittill(#"killcam_ended");
    wait 2;
    count = 0;

    foreach(player in hostteammates) {
      if(player != host) {
        if(count > 0) {
          player br_plunder::playersetplundercount(45);
          player function_b1cdc0bf7635456c(1);
        }

        killplayerinstant(player, enemyteammates[1]);
        count++;
        wait 5;
      }
    }
  }

  if(argshave(args, "infilDeath")) {
    thread waitandsuicide(getdvarint(@ "test_suicide", 1), hostteammates[1]);
    onprematchstarted2();
    level waittill(#"br_c130_left_bounds");
    wait 2;
    hostteammates[2] function_b1cdc0bf7635456c(0);
    killplayerinstant(hostteammates[2], enemyteammates[0]);
    wait 10;
    host function_b1cdc0bf7635456c(0);
    killplayerinstant(host, enemyteammates[0]);
  }

  if(argshave(args, "endGameTwoDie")) {
    setDvar(@ "br_minplayers", 8);
    wait 5;
    br_gulag::shutdowngulag("circle_index", 0);
    enemy1 = enemyteammates[0][0];
    friendly1 = hostteammates[1];
    friendly2 = hostteammates[2];

    if(friendly1 == host) {
      friendly1 = hostteammates[0];
    } else if(friendly2 == host) {
      friendly2 = hostteammates[0];
    }

    killplayerinstant(enemyteammates[0][2], host);
    killplayerinstant(enemyteammates[0][1], host);
    killplayerinstant(enemyteammates[1][2], host);
    killplayerinstant(enemyteammates[1][1], host);
    killplayerinstant(enemyteammates[1][0], host);
    killplayerinstant(friendly1, enemy1);
    killplayerinstant(friendly2, enemy1);
    wait 3;
    host juggernaut::jugg_makejuggernaut(juggernaut::function_7a7d89de25fa010c(level.streakglobals.streakbundles["juggernaut"]));
    wait 3;
    enemy1 dodamage(999, enemy1.origin, enemy1, undefined, "MOD_TRIGGER_HURT", "danger_circle_br");

    while(isalive(host)) {
      host dodamage(999, host.origin, host, undefined, "MOD_TRIGGER_HURT", "danger_circle_br");
      waitframe();
    }
  }

  if(argshave(args, "interrogateKill")) {
    enemy1 = enemyteammates[0][0];
    enemy2 = enemyteammates[0][1];
    friendly1 = hostteammates[1];
    friendly2 = hostteammates[2];

    if(friendly1 == host) {
      friendly1 = hostteammates[0];
    } else if(friendly2 == host) {
      friendly2 = hostteammates[0];
    }

    putinlaststand(enemy1, host);

    while(!host.var_a4b2552b9d71144f) {
      waitframe();
    }

    wait getdvarfloat(@ "test_wait", 3.5);
    killplayerinstant(enemy1, friendly1);
  }

  if(argshave(args, "final_killcam_self_revive")) {
    enemy1 = enemyteammates[0][0];
    enemy2 = enemyteammates[0][1];
    enemy3 = enemyteammates[0][2];
    enemya = enemyteammates[1][0];
    enemyb = enemyteammates[1][1];
    enemyc = enemyteammates[1][2];

    if(friendly1 == host) {
      friendly1 = hostteammates[0];
    } else if(friendly2 == host) {
      friendly2 = hostteammates[0];
    }

    disconnectbot(enemya);
    disconnectbot(enemyb);
    disconnectbot(enemyc);
    disconnectbot(enemy3);
    enemy1 laststand::function_a2e03a85015b1897();
    enemy2 laststand::function_a2e03a85015b1897();
    host function_b1cdc0bf7635456c(1);

    br_dev::function_2f082157f2412a77();
  }

  if(argshave(args, "spectate_death_respawn2")) {
    function_e29ff97063325857();

    foreach(player in level.players) {
      player.br_infilstarted = 1;
    }

    var_29ba4bfe2e909e74 = enemyteammates[0][0];
    var_29ba4efe2e90a50d = enemyteammates[0][1];
    var_29ba4dfe2e90a2da = enemyteammates[0][2];
    var_29acbbfe2e814d3f = enemyteammates[1][0];
    var_29acbcfe2e814f72 = enemyteammates[1][1];
    var_29acbdfe2e8151a5 = enemyteammates[1][2];
    friendly1 = hostteammates[1];
    friendly2 = hostteammates[2];

    if(friendly1 == host) {
      friendly1 = hostteammates[0];
    } else if(friendly2 == host) {
      friendly2 = hostteammates[0];
    }

    disconnectbot(friendly1);
    disconnectbot(friendly2);
    disconnectbot(var_29ba4bfe2e909e74);
    disconnectbot(var_29ba4efe2e90a50d);
    disconnectbot(var_29acbbfe2e814d3f);
    disconnectbot(var_29acbcfe2e814f72);
    killplayer(host, var_29ba4dfe2e90a2da);
    br_spectate::waittillspectating(host);

    foreach(player in level.players) {
      if(isalive(player)) {
        player br_plunder::playerplunderpickup(500);
      }
    }

    wait 10;
    playerspectating = host br_spectate::playergetspectatingplayer();
    killer = var_29ba4dfe2e90a2da;

    if(playerspectating == killer) {
      killer = var_29acbdfe2e8151a5;
    }

    killplayer(playerspectating, killer);
    wait getdvarfloat(@ "scr_test_wait", 5);
    disconnectbot(playerspectating);
  }

  if(argshave(args, "spectate_death_respawn3")) {
    function_e29ff97063325857();

    foreach(player in level.players) {
      player.br_infilstarted = 1;
    }

    var_29ba4bfe2e909e74 = enemyteammates[0][0];
    var_29ba4efe2e90a50d = enemyteammates[0][1];
    var_29ba4dfe2e90a2da = enemyteammates[0][2];
    var_29acbbfe2e814d3f = enemyteammates[1][0];
    var_29acbcfe2e814f72 = enemyteammates[1][1];
    var_29acbdfe2e8151a5 = enemyteammates[1][2];
    friendly1 = hostteammates[1];
    friendly2 = hostteammates[2];

    if(friendly1 == host) {
      friendly1 = hostteammates[0];
    } else if(friendly2 == host) {
      friendly2 = hostteammates[0];
    }

    disconnectbot(friendly1);
    disconnectbot(friendly2);
    disconnectbot(var_29ba4bfe2e909e74);
    disconnectbot(var_29ba4efe2e90a50d);
    disconnectbot(var_29acbbfe2e814d3f);
    disconnectbot(var_29acbcfe2e814f72);
    host.br_infilstarted = 0;
    host.respawndelay = 1000000;
    killplayer(host, var_29ba4dfe2e90a2da);
    br_spectate::waittillspectating(host);
    wait 10;
    playerspectating = host br_spectate::playergetspectatingplayer();
    killer = var_29ba4dfe2e90a2da;

    if(playerspectating == killer) {
      killer = var_29acbdfe2e8151a5;
    }

    killplayer(playerspectating, killer);
    wait getdvarfloat(@ "scr_test_wait", 10);
    disconnectbot(playerspectating);
  }

  if(argshave(args, "spectate_death_matchend")) {
    foreach(player in level.players) {
      player.br_infilstarted = 1;
    }

    var_29ba4bfe2e909e74 = enemyteammates[0][0];
    var_29ba4efe2e90a50d = enemyteammates[0][1];
    var_29ba4dfe2e90a2da = enemyteammates[0][2];
    var_29acbbfe2e814d3f = enemyteammates[1][0];
    var_29acbcfe2e814f72 = enemyteammates[1][1];
    var_29acbdfe2e8151a5 = enemyteammates[1][2];
    friendly1 = hostteammates[1];
    friendly2 = hostteammates[2];

    if(friendly1 == host) {
      friendly1 = hostteammates[0];
    } else if(friendly2 == host) {
      friendly2 = hostteammates[0];
    }

    disconnectbot(friendly1);
    disconnectbot(friendly2);
    disconnectbot(var_29ba4bfe2e909e74);
    disconnectbot(var_29ba4efe2e90a50d);
    disconnectbot(var_29acbbfe2e814d3f);
    disconnectbot(var_29acbcfe2e814f72);
    killplayer(host, var_29ba4dfe2e90a2da);
    br_spectate::waittillspectating(host);

    foreach(player in level.players) {
      if(isalive(player)) {
        player br_plunder::playerplunderpickup(500);
      }
    }

    wait getdvarfloat(@ "scr_test_wait", 10);
    playerspectating = host br_spectate::playergetspectatingplayer();
    playerspectating.br_infilstarted = 0;
    killer = var_29ba4dfe2e90a2da;

    if(playerspectating == killer) {
      killer = var_29acbdfe2e8151a5;
    }

    killplayer(playerspectating, killer);
  }

  if(argshave(args, "killcam_downed")) {
    enemy1 = enemyteammates[0][0];
    enemy2 = enemyteammates[0][1];
    enemy3 = enemyteammates[0][2];
    enemya = enemyteammates[1][0];
    enemyb = enemyteammates[1][1];
    enemyc = enemyteammates[1][2];
    host laststand::function_a2e03a85015b1897();
    wait 2;
    var_3445a65a3f5aa8c4 = anglesToForward(host.angles);
    var_7725183a3f7b4ecf = host.origin + var_3445a65a3f5aa8c4 * 100;
    enemy1 setOrigin(var_7725183a3f7b4ecf);
    enemy1 setplayerangles((0, host.angles[1] + 180, 0));
    wait 2;
    putinlaststand(host, enemy1);
    wait getdvarint(@ "scr_test_wait", 8);
    killplayer(host, enemy1);
  }

  if(argshave(args, "damage_host")) {
    enemy1 = enemyteammates[0][0];
    wait getdvarint(@ "scr_test_wait", 3);
    function_c1fce28842b12ea(host, enemy1);
  }

  if(argshave(args, "death_disconnect")) {
    killplayer(host, enemyteammates[0]);
    br_spectate::waittillspectating(host);
    wait 3;
    playertospectate = host br_spectate::playergetspectatingplayer();
    killplayer(playertospectate, enemyteammates[0]);

    while(!isDefined(host.playertospectate)) {
      waitframe();
    }

    waitframe();
    playertospectate = host.playertospectate;
    disconnectbot(playertospectate);
  }

  if(argshave(args, "afk_disconnect")) {
    foreach(player in level.players) {
      player.br_infilstarted = 1;
    }

    var_29ba4bfe2e909e74 = enemyteammates[0][0];
    var_29ba4efe2e90a50d = enemyteammates[0][1];
    var_29ba4dfe2e90a2da = enemyteammates[0][2];
    var_29acbbfe2e814d3f = enemyteammates[1][0];
    var_29acbcfe2e814f72 = enemyteammates[1][1];
    friendly1 = hostteammates[1];
    friendly2 = hostteammates[2];

    if(friendly1 == host) {
      friendly1 = hostteammates[0];
    } else if(friendly2 == host) {
      friendly2 = hostteammates[0];
    }

    disconnectbot(friendly1);
    disconnectbot(friendly2);
    disconnectbot(var_29ba4bfe2e909e74);
    disconnectbot(var_29ba4efe2e90a50d);
    disconnectbot(var_29acbbfe2e814d3f);
    disconnectbot(var_29acbcfe2e814f72);
    killplayer(host, var_29ba4dfe2e90a2da);
    br_spectate::waittillspectating(host);

    foreach(player in level.players) {
      if(isalive(player)) {
        player br_plunder::playerplunderpickup(500);
      }
    }

    wait 10;
    playerspectating = host br_spectate::playergetspectatingplayer();
    kick(playerspectating getentitynumber(), &"exe/playerkicked_inactive", 1);
  }

  if(argshave(args, "spectate_death_respawn")) {
    foreach(player in level.players) {
      player.br_infilstarted = 1;
    }

    var_29ba4bfe2e909e74 = enemyteammates[0][0];
    var_29ba4efe2e90a50d = enemyteammates[0][1];
    var_29ba4dfe2e90a2da = enemyteammates[0][2];
    var_29acbbfe2e814d3f = enemyteammates[1][0];
    var_29acbcfe2e814f72 = enemyteammates[1][1];
    var_29acbdfe2e8151a5 = enemyteammates[1][2];
    friendly1 = hostteammates[1];
    friendly2 = hostteammates[2];

    if(friendly1 == host) {
      friendly1 = hostteammates[0];
    } else if(friendly2 == host) {
      friendly2 = hostteammates[0];
    }

    disconnectbot(friendly1);
    disconnectbot(friendly2);
    disconnectbot(var_29ba4bfe2e909e74);
    disconnectbot(var_29ba4efe2e90a50d);
    disconnectbot(var_29acbbfe2e814d3f);
    disconnectbot(var_29acbcfe2e814f72);
    killplayer(host, var_29ba4dfe2e90a2da);
    br_spectate::waittillspectating(host);

    foreach(player in level.players) {
      if(isalive(player)) {
        player br_plunder::playerplunderpickup(500);
      }
    }

    wait 10;
    playerspectating = host br_spectate::playergetspectatingplayer();
    killer = var_29ba4dfe2e90a2da;

    if(playerspectating == killer) {
      killer = var_29acbdfe2e8151a5;
    }

    killplayer(playerspectating, killer);

    br_dev::function_2f082157f2412a77();
  }

  if(argshave(args, "death_no_laststand")) {
    var_29ba4bfe2e909e74 = enemyteammates[0][0];
    var_29ba4efe2e90a50d = enemyteammates[0][1];
    var_29ba4dfe2e90a2da = enemyteammates[0][2];
    var_29acbbfe2e814d3f = enemyteammates[1][0];
    var_29acbcfe2e814f72 = enemyteammates[1][1];
    var_29acbdfe2e8151a5 = enemyteammates[1][2];
    friendly1 = hostteammates[1];
    friendly2 = hostteammates[2];

    if(friendly1 == host) {
      friendly1 = hostteammates[0];
    } else if(friendly2 == host) {
      friendly2 = hostteammates[0];
    }

    disconnectbot(friendly1);
    disconnectbot(friendly2);
    disconnectbot(var_29ba4efe2e90a50d);
    disconnectbot(var_29ba4dfe2e90a2da);
    disconnectbot(var_29acbcfe2e814f72);
    disconnectbot(var_29acbdfe2e8151a5);

    if(isDefined(var_29ba4bfe2e909e74.perks["specialty_pistoldeath"])) {
      var_29ba4bfe2e909e74 perk::removeperk("specialty_pistoldeath");
    }

    if(isDefined(var_29acbbfe2e814d3f.perks["specialty_pistoldeath"])) {
      var_29acbbfe2e814d3f perk::removeperk("specialty_pistoldeath");
    }
  }

  if(argshave(args, "disconnect_all")) {
    function_e29ff97063325857();
    var_29ba4bfe2e909e74 = enemyteammates[0][0];
    var_29ba4efe2e90a50d = enemyteammates[0][1];
    var_29ba4dfe2e90a2da = enemyteammates[0][2];
    var_29acbbfe2e814d3f = enemyteammates[1][0];
    var_29acbcfe2e814f72 = enemyteammates[1][1];
    var_29acbdfe2e8151a5 = enemyteammates[1][2];
    friendly1 = hostteammates[1];
    friendly2 = hostteammates[2];

    if(friendly1 == host) {
      friendly1 = hostteammates[0];
    } else if(friendly2 == host) {
      friendly2 = hostteammates[0];
    }

    disconnectbot(friendly1);
    disconnectbot(friendly2);
    disconnectbot(var_29ba4bfe2e909e74);
    disconnectbot(var_29ba4efe2e90a50d);
    disconnectbot(var_29ba4dfe2e90a2da);
    disconnectbot(var_29acbbfe2e814d3f);
    disconnectbot(var_29acbcfe2e814f72);
    disconnectbot(var_29acbdfe2e8151a5);
  }
}

function function_ab2671bde8c34095(args, host, hostteammates, enemyteammates) {
  if(argshave(args, "buybackAll")) {
    enemy1 = enemyteammates[0][0];
    enemy2 = enemyteammates[0][1];
    friendly1 = hostteammates[0];

    if(friendly1 == host) {
      friendly1 = hostteammates[1];
    }

    friendly2 = hostteammates[2];

    if(friendly2 == host) {
      friendly2 = hostteammates[1];
    }

    killplayerinstant(friendly1, enemy1);
    killplayerinstant(friendly2, enemy1);
    host thread[[level.var_952b959a42f49b29]](0);
  }

  if(argshave(args, "buyback1")) {
    scriptcircleat(host.origin, 500);
    setDvar(@ "hash_e5f703a38f6e8043", -1);
    playera = host;
    playera function_b1cdc0bf7635456c(1);
    killplayer(playera, enemyteammates[1]);
    enemya = enemyteammates[1][0];
    enemya function_b1cdc0bf7635456c(1);
    killplayer(enemya, enemyteammates[1]);

    while(!playera.gulagarena) {
      waitframe();
    }

    wait 10;
    killplayerinstant(playera, []);

    while(!isDefined(playera getspectatingplayer())) {
      waitframe();
    }

    playerb = playera getspectatingplayer();
    playerb function_b1cdc0bf7635456c(1);
    playerc = undefined;

    foreach(player in hostteammates) {
      if(player != playera && player != playerb) {
        playerc = player;
        break;
      }
    }

    playerc br_plunder::playersetplundercount(45);
    killplayer(playerb, enemyteammates[1]);

    while(!playerb.jailed) {
      waitframe();
    }

    while(!isDefined(playera getspectatingplayer()) || playera getspectatingplayer() != playerb) {
      waitframe();
    }

    enemyb = enemyteammates[1][1];
    enemyb function_b1cdc0bf7635456c(1);
    killplayer(enemyb, enemyteammates[1]);

    while(!playerb.gulagarena) {
      waitframe();
    }

    wait 10;
    setDvar(@ "hash_2c879521333c4987", 3);
    killplayerinstant(playerb, []);
    playerc br_pickups::addrespawntoken(1);
    playera thread br_gulag::playergulagautowin("devtest", playerc, 0);
  }

  if(argshave(args, "jailbreakRespawn")) {
    enemy1 = enemyteammates[0][0];
    enemy2 = enemyteammates[0][1];
    friendly1 = hostteammates[0];

    if(friendly1 == host) {
      friendly1 = hostteammates[1];
    }

    friendly2 = hostteammates[2];

    if(friendly2 == host) {
      friendly2 = hostteammates[1];
    }

    friendly2 function_b1cdc0bf7635456c(1);
    killplayer(host, enemyteammates[1]);
    killplayer(friendly1, enemyteammates[1]);
    killplayer(friendly2, enemyteammates[0]);
    wait getdvarint(@ "hash_3a9d33277e079f99", 10);
    setDvar(@ "scr_br_pe_jailbreak_duration", 0.1);
    eventdata = level.br_pe_data[3];
    eventdata.active = 1;
    br_publicevents::activateevent(eventdata);
  }
}

function function_c38f6bf9d90a8c25(args, host, hostteammates, enemyteammates) {
  if(argshave(args, "heli1") || argshave(args, "heli2")) {
    friendly = undefined;

    foreach(player in hostteammates) {
      if(player != host) {
        if(!isDefined(friendly)) {
          friendly = player;
          continue;
        }

        killplayerinstant(player, enemyteammates[0]);
      }
    }

    wait 1;
    killplayerinstant(host, enemyteammates[0]);
    br_spectate::waittillspectating(host);
    wait 1;
    keys = getarraykeys(level.vehicle.instances[%"hash_6ecc4b72654c75a5"]);
    heli = level.vehicle.instances[%"hash_6ecc4b72654c75a5"][keys[0]];
    instance = heli getlinkedscriptableinstance();
    friendly setOrigin(heli.origin);
    wait 1;
    vehicle_interact::scriptable_used(instance, "single", "vehicle_use", friendly, 0);

    if(argshave(args, "heli2")) {
      wait 3;
      disconnectbot(friendly);
    }
  }

  if(argshave(args, "heli3")) {
    enemy1 = enemyteammates[0][0];
    enemy2 = enemyteammates[0][1];
    enemy3 = enemyteammates[0][2];

    if(!level.vehicle.instances[%"hash_6ecc4b72654c75a5"] || level.vehicle.instances[%"hash_6ecc4b72654c75a5"].size == 0) {
      data = vehicle_occupancy::get_data("veh_sat_mil_light_heli_wz");
      data.origin = (1500, 0, -400);
      level.var_771529fd83ae4642 = vehicle::spawn("veh_sat_mil_light_heli_wz", data);

      if(isDefined(level.var_771529fd83ae4642) && level.var_771529fd83ae4642 vehicle::ishelicopter()) {
        level.var_771529fd83ae4642 vehicle_occupancy::function_474d87fe62493d22();
      }
    }

    if(!level.var_771529fd83ae4642) {
      keys = getarraykeys(level.vehicle.instances[%"hash_6ecc4b72654c75a5"]);
      level.var_771529fd83ae4642 = level.vehicle.instances[%"hash_6ecc4b72654c75a5"][keys[0]];
    }

    instance = level.var_771529fd83ae4642 getlinkedscriptableinstance();
    enemy = enemy1;

    while(true) {
      enemy setOrigin(level.var_771529fd83ae4642.origin);
      vehicle_interact::scriptable_used(instance, "single", "vehicle_use", enemy, 0);
      wait getdvarfloat(@ "hash_f2c67a67203193a3", 3);
      vehicle_occupancy::exit(level.var_771529fd83ae4642, "driver", enemy);

      if(enemy == enemy1) {
        enemy = enemy2;
      } else if(enemy == enemy2) {
        enemy = enemy3;
      } else {
        enemy = enemy1;

        while(getdvarint(@ "hash_c5827ed2a93031b0", 1)) {
          waitframe();
        }

        setDvar(@ "hash_c5827ed2a93031b0", 1);
      }

      wait getdvarfloat(@ "hash_f2c67b67203195d6", 0.1);
    }
  }

  if(argshave(args, "heli4")) {
    enemy1 = enemyteammates[0][0];
    function_b1cdc0bf7635456c(enemy1);

    if(level.var_771529fd83ae4642) {
      level.var_771529fd83ae4642 delete();
      level.vehicle.instances[%"hash_6ecc4b72654c75a5"] = [];
    }

    wait 1;

    if(!level.vehicle.instances[%"hash_6ecc4b72654c75a5"] || level.vehicle.instances[%"hash_6ecc4b72654c75a5"].size == 0) {
      data = vehicle_occupancy::get_data("veh_sat_mil_light_heli_wz");

      if(level.mapname == "mp_saw_avalon") {
        data.origin = (425.981, 109.709, 480);
      } else {
        data.origin = (1500, 0, -470);
      }

      level.var_771529fd83ae4642 = vehicle::spawn("veh_sat_mil_light_heli_wz", data);

      if(isDefined(level.var_771529fd83ae4642) && level.var_771529fd83ae4642 vehicle::ishelicopter()) {
        level.var_771529fd83ae4642 vehicle_occupancy::function_474d87fe62493d22();
      }
    }

    if(!level.var_771529fd83ae4642) {
      keys = getarraykeys(level.vehicle.instances[%"hash_6ecc4b72654c75a5"]);
      level.var_771529fd83ae4642 = level.vehicle.instances[%"hash_6ecc4b72654c75a5"][keys[0]];
    }

    if(level.mapname == "mp_saw_avalon") {
      level.var_771529fd83ae4642 vehicle_teleport((425.981, 109.709, 520), (0, 0, 0));
    }

    instance = level.var_771529fd83ae4642 getlinkedscriptableinstance();
    enemy1 setOrigin(level.var_771529fd83ae4642.origin);
    vehicle_interact::scriptable_used(instance, "single", "vehicle_use", enemy1, 0);
    wait getdvarfloat(@ "hash_1c2026cbcd167a87", 4);
    vehicle_occupancy::exit(level.var_771529fd83ae4642, "driver", enemy1);
    wait getdvarfloat(@ "hash_1c2027cbcd167cba", 1);
    putinlaststand(enemy1, host);
    wait getdvarfloat(@ "hash_1c2028cbcd167eed", 2);
    function_990e587147e3db02(enemy1);
  }

  if(argshave(args, "heli5")) {
    enemy1 = enemyteammates[0][0];
    function_b1cdc0bf7635456c(enemy1);

    if(level.var_771529fd83ae4642) {
      level.var_771529fd83ae4642 delete();
      level.vehicle.instances[%"hash_6ecc4b72654c75a5"] = [];
    }

    wait 1;

    if(!level.vehicle.instances[%"hash_6ecc4b72654c75a5"] || level.vehicle.instances[%"hash_6ecc4b72654c75a5"].size == 0) {
      data = vehicle_occupancy::get_data("veh_sat_mil_light_heli_wz");

      if(level.mapname == "mp_saw_avalon") {
        data.origin = (425.981, 109.709, 480);
      } else {
        data.origin = (1500, 0, -470);
      }

      level.var_771529fd83ae4642 = vehicle::spawn("veh_sat_mil_light_heli_wz", data);

      if(isDefined(level.var_771529fd83ae4642) && level.var_771529fd83ae4642 vehicle::ishelicopter()) {
        level.var_771529fd83ae4642 vehicle_occupancy::function_474d87fe62493d22();
      }
    }

    if(!level.var_771529fd83ae4642) {
      keys = getarraykeys(level.vehicle.instances[%"hash_6ecc4b72654c75a5"]);
      level.var_771529fd83ae4642 = level.vehicle.instances[%"hash_6ecc4b72654c75a5"][keys[0]];
    }

    if(level.mapname == "mp_saw_avalon") {
      level.var_771529fd83ae4642 vehicle_teleport((425.981, 109.709, 520), (0, 0, 0));
    }

    instance = level.var_771529fd83ae4642 getlinkedscriptableinstance();
    enemy1 setOrigin(level.var_771529fd83ae4642.origin);
    vehicle_interact::scriptable_used(instance, "single", "vehicle_use", enemy1, 0);
  }

  if(argshave(args, "riotBackSeat")) {
    enemy1 = enemyteammates[0][0];
    enemy2 = enemyteammates[0][1];
    friendly1 = hostteammates[1];
    friendly2 = hostteammates[2];

    if(friendly1 == host) {
      friendly1 = hostteammates[0];
    } else if(friendly2 == host) {
      friendly2 = hostteammates[0];
    }

    if(!isDefined(level.var_d55c2a043e422c49)) {
      seatid = undefined;
      spawndata = spawnStruct();
      spawndata.origin = (250, -1900, 130);
      spawndata.angles = (0, 0, 0);
      spawndata.spawntype = "DEVGUI";
      level.var_d55c2a043e422c49 = vehicle::spawn("veh9_jltv", spawndata);
      wait 1;
      thread vehicle_occupancy::enter(level.var_d55c2a043e422c49, "driver", friendly1, undefined, 1);
      thread vehicle_occupancy::enter(level.var_d55c2a043e422c49, "front_right", friendly2, undefined, 1);
    }

    setomnvar("scriptable_loot_hide", 0);
    host takeallweapons();
    host function_272854c4fbdc76fa("iw9_me_riotshield_mp");
    host function_272854c4fbdc76fa("iw9_me_tonfa_mp");
  }
}

function function_86de051ee8fd4e95(args, host, hostteammates, enemyteammates) {
  if(argshave(args, "squadwidget")) {
    setDvar(@ "hash_e5f703a38f6e8043", 9999);
    setDvar(@ "hash_2c879521333c4987", 3);

    foreach(player in hostteammates) {
      if(player != host) {
        disconnectbot(player);
      }
    }

    wait 5;
    enemy1 = enemyteammates[0][0];
    enemy2 = enemyteammates[0][1];
    enemy1 function_b1cdc0bf7635456c(1);
    killplayerinstant(enemy1, host);
    wait getdvarfloat(@ "test_squadwidget", 4);
    killplayerinstant(host, enemy2);
  }

  if(argshave(args, "ui_squad_widget_test")) {
    wait 2;
    enemy1 = enemyteammates[0][0];
    friendly1 = hostteammates[1];
    friendly2 = hostteammates[2];
    enemy1 function_b1cdc0bf7635456c(1);
    friendly1 function_b1cdc0bf7635456c(1);
    friendly2 function_b1cdc0bf7635456c(1);
    armorbundlename = common_item_database::function_a4f0a21951180013(level.armorref ?? "equip_armorplate");
    armorbundle = getscriptbundle(armorbundlename);
    var_cf6ff5e826b066d9 = armorbundle.scriptable;

    for(i = 0; i < 7; i++) {
      var_c986cdca8d88b689 = spawnStruct();
      var_c986cdca8d88b689.type = var_cf6ff5e826b066d9;
      var_c986cdca8d88b689.count = common_item::function_ea3b3088d82fd357(armorbundle);
      var_c986cdca8d88b689.fromcache = 0;
      friendly1 common_item::function_96119bed8ab4c5d9(var_c986cdca8d88b689, 0);
      var_c986caca8d88aff0 = spawnStruct();
      var_c986caca8d88aff0.type = var_cf6ff5e826b066d9;
      var_c986caca8d88aff0.count = common_item::function_ea3b3088d82fd357(armorbundle);
      var_c986caca8d88aff0.fromcache = 0;
      friendly2 common_item::function_96119bed8ab4c5d9(var_c986caca8d88aff0, 0);
      var_c986cbca8d88b223 = spawnStruct();
      var_c986cbca8d88b223.type = var_cf6ff5e826b066d9;
      var_c986cbca8d88b223.count = common_item::function_ea3b3088d82fd357(armorbundle);
      var_c986cbca8d88b223.fromcache = 0;
      host common_item::function_96119bed8ab4c5d9(var_c986cbca8d88b223, 0);
      wait 0.5;
    }

    var_881c921f8d19e928 = common_item_database::function_a4f0a21951180013("wz_consumable_gas_mask");
    var_775d1928588a93a3 = getscriptbundle(var_881c921f8d19e928);
    var_b0e9bbff56ef4bf7 = var_775d1928588a93a3.scriptable;
    var_5c8c1a46449b463c = spawnStruct();
    var_5c8c1a46449b463c.type = var_b0e9bbff56ef4bf7;
    var_5c8c1a46449b463c.count = common_item::function_ea3b3088d82fd357(var_775d1928588a93a3);
    var_5c8c1a46449b463c.fromcache = 0;
    var_e0cf6f42bf89c969 = common_item_database::function_a4f0a21951180013("wz_consumable_gas_mask_durable");
    var_e9a4e4a3a8d489e2 = getscriptbundle(var_e0cf6f42bf89c969);
    var_bf840e36872efada = var_e9a4e4a3a8d489e2.scriptable;
    var_606ad5dfc147d93b = spawnStruct();
    var_606ad5dfc147d93b.type = var_bf840e36872efada;
    var_606ad5dfc147d93b.count = common_item::function_ea3b3088d82fd357(var_e9a4e4a3a8d489e2);
    var_606ad5dfc147d93b.fromcache = 0;
    friendly1 common_item::function_96119bed8ab4c5d9(var_5c8c1a46449b463c, 0);
    friendly2 common_item::function_96119bed8ab4c5d9(var_606ad5dfc147d93b, 0);
    wait 1;
    friendly1 killstreaks::awardkillstreak("uav", "other");
    friendly2 killstreaks::awardkillstreak("precision_airstrike", "other");
    wait 1;
    friendly1 br_pickups::addrespawntoken(1);
    friendly2 br_pickups::addrespawntoken(1);
    host br_pickups::addrespawntoken(1);
    wait 1;
    friendly1 br_pickups::function_bddc9eed420437d8(1);
    friendly2 br_pickups::function_bddc9eed420437d8(1);
    host br_pickups::function_bddc9eed420437d8(1);
  }

  if(argshave(args, "ui_gas_mask_test")) {
    wait 1;
    var_881c921f8d19e928 = common_item_database::function_a4f0a21951180013("wz_consumable_gas_mask");
    var_775d1928588a93a3 = getscriptbundle(var_881c921f8d19e928);
    var_b0e9bbff56ef4bf7 = var_775d1928588a93a3.scriptable;
    var_5c8c1a46449b463c = spawnStruct();
    var_5c8c1a46449b463c.type = var_b0e9bbff56ef4bf7;
    var_5c8c1a46449b463c.count = common_item::function_ea3b3088d82fd357(var_775d1928588a93a3);
    var_5c8c1a46449b463c.fromcache = 0;
    host common_item::function_96119bed8ab4c5d9(var_5c8c1a46449b463c, 0);
    wait 1;
    thread function_fadeda522c33fd89(host, 15);
  }

  if(argshave(args, "ui_killstreak_test")) {
    wait 1;
    var_b8056a63507f786c = ["uav", "scrambler_drone_guard", "directional_uav", "precision_airstrike", "toma_strike", "airdrop", "supply_sweep", "napalm_strike", "sentry_gun"];

    for(i = 0; i < var_b8056a63507f786c.size; i++) {
      host br_pickups::forcegivekillstreak(var_b8056a63507f786c[i], 1, 0, 0, 0);
      host killstreaks::updatekillstreakuislots();
      wait 1;
      host killstreaks::dokillstreakaction(undefined, 1);
      wait 2;
    }
  }

  if(argshave(args, "ui_perks_killcam_test")) {
    var_c87fd2bc27d7547a = ["specialty_awareness", "specialty_brawler", "specialty_engineer_bongo", "specialty_iron_lungs", "specialty_looter", "specialty_medic_bongo", "specialty_mobility", "specialty_outlander_bongo", "specialty_paranoia", "specialty_reinforced", "specialty_skulker", "specialty_squad_link"];

    for(i = 0; i < var_c87fd2bc27d7547a.size; i++) {
      perkbundlename = common_item_database::function_a4f0a21951180013(var_c87fd2bc27d7547a[i]);
      perkbundle = getscriptbundle(perkbundlename);
      var_29e50fb1762fee62 = perkbundle.scriptable;
      perkstruct = spawnStruct();
      perkstruct.type = var_29e50fb1762fee62;
      perkstruct.count = common_item::function_ea3b3088d82fd357(perkbundle);
      perkstruct.fromcache = 0;
      enemyteammates[0][0] common_item::function_96119bed8ab4c5d9(perkstruct, 0);
    }

    wait 5;
    killplayerinstant(host, enemyteammates[0][0]);
  }

  if(argshave(args, "ui_spectate_squadmate_in_gulag")) {
    killplayer(host, enemyteammates[0]);
    host waittill(#"killcam_ended");
    wait 2;
    gulagplayer = undefined;

    foreach(player in hostteammates) {
      if(player != host) {
        player function_b1cdc0bf7635456c(1);
        gulagplayer = player;
        gulagplayer br_gulag::initplayerjail();
        break;
      }
    }

    while(!isDefined(host getspectatingplayer())) {
      waitframe();
    }

    while(host getspectatingplayer() != gulagplayer) {
      iprintlnbold("Switch to spectating gulag player");
      waitframe();
    }

    wait 1;

    foreach(player in enemyteammates[0]) {
      player function_b1cdc0bf7635456c(1);
      killplayer(player, enemyteammates[1]);
      break;
    }
  }
}

function function_e43e4abd3b4dac5d(args, host, hostteammates, enemyteammates) {
  if(argshave(args, "infiniteLoot")) {
    setomnvar("scriptable_loot_hide", 0);
    startorigin = host.origin;
    startangles = host.angles;
    curxoffset = 0;
    curyoffset = 0;

    for(var_93bebb5a429957b5 = 0; true; var_93bebb5a429957b5 = 0) {
      spawnoptions = namespace_9d8e359c3b1041e5::function_39104c6ed6c82786(startorigin + (curxoffset, curyoffset, 0), startangles);
      namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc("brloot_self_revive", 1, spawnoptions);
      var_93bebb5a429957b5++;
      curxoffset += 10;

      if(curxoffset > 5000) {
        curxoffset = 0;
        curyoffset += 10;

        if(curyoffset > 100) {
          curyoffset = 0;
        }
      }

      if(var_93bebb5a429957b5 > 8) {
        waitframe();
      }
    }
  }
}

function function_66e78dcc80d16186(args, host, hostteammates, enemyteammates) {
  if(argshave(args, "endGameTeam")) {
    level.br_infils_disabled = 1;
    setDvar(@ "br_minplayers", 8);
    wait 5;
    br_gulag::shutdowngulag("circle_index", 0);
    enemy1 = enemyteammates[0][0];
    enemy2 = enemyteammates[0][1];
    friendly1 = hostteammates[1];
    friendly2 = hostteammates[2];

    if(friendly1 == host) {
      friendly1 = hostteammates[0];
    } else if(friendly2 == host) {
      friendly2 = hostteammates[0];
    }

    killplayerinstant(enemy2, host);
    wait 1;
    killplayerinstant(friendly1, enemy1);
    wait 1;
    killplayerinstant(friendly2, enemy1);
    wait 1;
    killplayerinstant(host, enemy1);
  }
}

function function_3ce1139b400d0061(args, host, hostteammates, enemyteammates) {
  if(argshave(args, "bot_uav_test")) {
    setDvar(@ "bot_disableallai", 0);
    setDvar(@ "bot_disableattack", 1);
    setDvar(@ "hash_12d23346fbacee91", 1);
    enemy1 = enemyteammates[0][0];
    enemy2 = enemyteammates[0][1];
    enemy3 = enemyteammates[0][2];
    enemya = enemyteammates[1][0];
    enemyb = enemyteammates[1][1];
    enemyc = enemyteammates[1][2];
    friendly1 = hostteammates[1];
    friendly2 = hostteammates[2];

    if(friendly1 == host) {
      friendly1 = hostteammates[0];
    } else if(friendly2 == host) {
      friendly2 = hostteammates[0];
    }

    foreach(team in level.teamnamelist) {
      setteamradar(team, 0);
      setteamradarstrength(team, 0);
    }

    wait 2;
    var_5d2d834a7843c6df = enemy1;
    var_5d2d834a7843c6df killstreaks::awardkillstreak("uav", "other", undefined, undefined, undefined, 1);
    var_5d2d834a7843c6df killstreaks::updatekillstreakuislots();
    wait 1;
    var_5d2d834a7843c6df killstreaks::dokillstreakaction(undefined, 1);
    wait 2;
    killplayer(enemya, friendly1);
  }

  if(argshave(args, "supply_drop")) {
    dir = anglesToForward(host.angles);
    origin = host.origin + dir * 1000;
    br_supply_drops_common::function_fe46eb5b8c73096a(origin, "br_loadout_drop");
  }

  if(argshave(args, "loadout_in_gas")) {
    saferadius = getdvarint(@ "testforward", 1000);
    dangerradius = saferadius + 1000;
    dir = anglesToForward(host.angles);
    amount = dangerradius + level.var_ea96217a33eb6457 + 500;
    origin = host.origin + dir * amount;
    thread airdrop_loadout_crate::spawnLoadoutCrate(host, origin, 4);
    level thread br_rewards::managedropbags();
    wait 10;
    scriptcircleat(host.origin, saferadius, host.origin, dangerradius);
  }

  if(argshave(args, "supply_drop_in_gas")) {
    saferadius = getdvarint(@ "testforward", 1000);
    dangerradius = saferadius + 1000;
    dir = anglesToForward(host.angles);
    amount = dangerradius + level.var_ea96217a33eb6457 + 500;
    origin = host.origin + dir * amount;
    br_supply_drops_common::function_fe46eb5b8c73096a(origin, "br_loadout_drop");
    wait 10;
    scriptcircleat(host.origin, saferadius, host.origin, dangerradius);
  }

  if(argshave(args, "cold_blooded")) {
    foreach(team in level.teamnamelist) {
      setteamradar(team, 0);
      setteamradarstrength(team, 0);
    }

    if(getdvarint(@ "hash_38b7ac25303d6cdc", 1) == 1) {
      host perk::giveperk("specialty_coldblooded");
    }

    setDvar(@ "bot_disableallai", 0);
    setDvar(@ "bot_disableattack", 1);
    setDvar(@ "hash_12d23346fbacee91", 1);
    var_32703df3f93ad647 = function_628bac9faa9d1e86(enemyteammates[0], host.origin);
    var_d136b5d67066ef1d = var_32703df3f93ad647[0];
    disconnectbot(var_32703df3f93ad647[2]);
    disconnectbot(var_32703df3f93ad647[1]);
    disconnectbot(enemyteammates[1][0]);
    disconnectbot(enemyteammates[1][1]);
    disconnectbot(enemyteammates[1][2]);
    wait 2;
    var_d136b5d67066ef1d function_5e6fc806ffc84fac();
  }

  if(argshave(args, "bounty_disconnect")) {
    function_e29ff97063325857();
    enemy1 = enemyteammates[0][0];
    enemy2 = enemyteammates[0][1];
    enemy3 = enemyteammates[0][2];
    enemya = enemyteammates[1][0];
    enemyb = enemyteammates[1][1];
    enemyc = enemyteammates[1][2];
    friendly1 = hostteammates[1];
    friendly2 = hostteammates[2];

    if(friendly1 == host) {
      friendly1 = hostteammates[0];
    } else if(friendly2 == host) {
      friendly2 = hostteammates[0];
    }

    disconnectbot(enemya);
    disconnectbot(enemyb);
    disconnectbot(enemyc);
    item = function_a78f474632a75e4c(enemy1, %"brloot_master_assassination_tablet");
    wait 1;
    scriptable::scriptable_engineused(item, "brloot_master_assassination_tablet", "visible", enemy1, 0);
    wait 5;
    disconnectbot(enemy1);
    wait 1;
    disconnectbot(enemy2);
    wait 1;
    disconnectbot(enemy3);
  }

  if(argshave(args, "vip_disconnect")) {
    function_e29ff97063325857();
    enemy1 = enemyteammates[0][0];
    item = function_a78f474632a75e4c(enemy1, %"brloot_vip_tablet");
    wait 1;
    scriptable::scriptable_engineused(item, "brloot_vip_tablet", "visible", enemy1, 0);
    wait 5;
    disconnectbot(enemy1);
  }

  if(argshave(args, "point_turret_spawn")) {
    function_e29ff97063325857();
    numtospawn = 300;
    origin = host.origin + (500, 0, 0);

    for(i = 0; i < 300; i++) {
      angles = host getplayerangles();
      velocity = anglesToForward(angles) * getdvarint(@ "hash_cc4d7d47d89672a3", 300);
      var_6f52b311a125f260 = host launchgrenade("sat_mini_sentry_wz", origin, velocity, 0);
      origin += anglesToForward(angles) * 15;
      wait 0.2;
    }
  }

  if(argshave(args, "point_turret_enemy")) {
    function_e29ff97063325857();
    enemy1 = enemyteammates[0][0];
    enemy2 = enemyteammates[0][1];
    enemy3 = enemyteammates[0][2];
    enemya = enemyteammates[1][0];
    enemyb = enemyteammates[1][1];
    enemyc = enemyteammates[1][2];
    friendly1 = hostteammates[1];
    friendly2 = hostteammates[2];

    if(friendly1 == host) {
      friendly1 = hostteammates[0];
    } else if(friendly2 == host) {
      friendly2 = hostteammates[0];
    }

    origin = enemy1.origin + (500, 0, 50);
    angles = host getplayerangles();
    velocity = anglesToForward(angles) * getdvarint(@ "hash_cc4d7d47d89672a3", 300);
    var_6f52b311a125f260 = enemy1 launchgrenade("sat_mini_sentry_wz", origin, velocity, 0);
  }

  if(argshave(args, "enemy_hkd")) {
    function_e29ff97063325857();
    enemy1 = enemyteammates[0][0];
    enemy2 = enemyteammates[0][1];
    enemy3 = enemyteammates[0][2];
    enemya = enemyteammates[1][0];
    enemyb = enemyteammates[1][1];
    enemyc = enemyteammates[1][2];
    friendly1 = hostteammates[1];
    friendly2 = hostteammates[2];

    if(friendly1 == host) {
      friendly1 = hostteammates[0];
    } else if(friendly2 == host) {
      friendly2 = hostteammates[0];
    }

    disconnectbot(enemya);
    disconnectbot(enemyb);
    disconnectbot(enemyc);
    friendly1 setOrigin((9000, 9000, -400));
    friendly2 setOrigin((9000, 9000, -400));
    enemy1 killstreaks::awardkillstreak("ground_drone_unit", "other", undefined, undefined, undefined, 1);
    enemy1 killstreaks::updatekillstreakuislots();
    enemy2 killstreaks::awardkillstreak("ground_drone_unit", "other", undefined, undefined, undefined, 1);
    enemy2 killstreaks::updatekillstreakuislots();
    wait 1;
    enemy1 killstreaks::dokillstreakaction(undefined, 1);
    enemy2 killstreaks::dokillstreakaction(undefined, 1);
    host waittill(#"last_stand_enter");
    wait 2;
    killplayerinstant(host, enemy3);
  }
}

function runtests(args, host, hostteammates, enemyteammates) {
  thread function_c751dff3bd2d2dfe(args, host, hostteammates, enemyteammates);
  thread function_4d4a963ca2d1c484(args, host, hostteammates, enemyteammates);
  thread function_84ad518c0fbcd5d5(args, host, hostteammates, enemyteammates);
  thread function_ab2671bde8c34095(args, host, hostteammates, enemyteammates);
  thread function_c38f6bf9d90a8c25(args, host, hostteammates, enemyteammates);
  thread function_86de051ee8fd4e95(args, host, hostteammates, enemyteammates);
  thread function_66e78dcc80d16186(args, host, hostteammates, enemyteammates);
  thread function_3ce1139b400d0061(args, host, hostteammates, enemyteammates);
}