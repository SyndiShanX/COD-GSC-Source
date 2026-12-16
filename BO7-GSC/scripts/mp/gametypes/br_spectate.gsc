/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_spectate.gsc
************************************************/

#using script_16ea1b94f0f381b3;
#using script_21c19cfc7139d773;
#using script_26ccbfe3954cacf4;
#using script_5bc60484d17fa95c;
#using scripts\common\script;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\bots\bots_gametype_super_shared;
#using scripts\mp\flags;
#using scripts\mp\gametypes\br_gametypes;
#using scripts\mp\gametypes\br_gulag;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\gametypes\br_spawnrespawn;
#using scripts\mp\gametypes\br_twotwo_gulag;
#using scripts\mp\loot\common_item_redeploy_token;
#using scripts\mp\playerlogic;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\lower_message;
#using scripts\mp\utility\lui_game_event_aggregator;
#using scripts\mp\utility\player;
#using scripts\mp\utility\team_utility;
#using scripts\mp\utility\teams;

#namespace br_spectate;

function spectate_init() {
  lui_game_event_aggregator::registeronluieventcallback(&function_4cd177d9c1251d54);
  level.var_f60e4d1d3340da00 = trace::create_contents(0, 1, 1, 1, 0, 0, 1, 1, 0, 0, 0, 1);
  level.var_4e15f625dca7ae4 = trace::create_contents(0, 1, 1, 1, 0, 0, 1, 0, 0, 0, 0, 1);
}

function initplayer() {
  playerclearspectatekillchainsystem();
}

function function_eb549f5bc7846054(defaultval) {
  skipbot = defaultval;

  skipbot = getdvarint(@ "hash_4ce07ca6680c1333", skipbot);

  return skipbot;
}

function function_f60269abe1b22d3c() {
  if(utility::issharedfuncdefined(#"gametype", #"hash_a4eabcdb5f3aac07")) {
    return utility::getsharedfunc(#"gametype", #"hash_a4eabcdb5f3aac07");
  }
}

function getbestspectatecandidate(victim, attacker, var_64f5eb8ec3abbe7b, var_aca6ea91e0117adf) {
  playertospectate = undefined;
  var_9af526209faf87b7 = function_eb549f5bc7846054(1);
  var_4684bb6938a2a4dc = function_f60269abe1b22d3c();

  if(utility::issharedfuncdefined(#"gametype", #"getbestspectatecandidate")) {
    playertospectate = utility::callsharedfunc(#"gametype", #"getbestspectatecandidate", victim, attacker);

    if(isvalidspectatetarget(playertospectate, var_4684bb6938a2a4dc)) {
      return playertospectate;
    }
  }

  if(victim.gulag && namespace_a8afdcd7738e364e::function_373b8665fd6de550() && !var_64f5eb8ec3abbe7b) {
    arenateammate = br_twotwo_gulag::function_c92e709d1093b140(victim);

    if(isbot(arenateammate) && var_9af526209faf87b7) {
      arenateammate = undefined;
    }

    if(isvalidspectatetarget(arenateammate, var_4684bb6938a2a4dc)) {
      return arenateammate;
    }
  }

  if(isDefined(victim.nextplayertospectate) && isvalidspectatetarget(victim.nextplayertospectate, var_4684bb6938a2a4dc)) {
    playertospectate = victim.nextplayertospectate;
    victim.nextplayertospectate = undefined;
  }

  if(!isvalidspectatetarget(playertospectate, var_4684bb6938a2a4dc)) {
    playertospectate = victim br_spawnrespawn::playergetbestrespawnteammate(undefined, undefined, 1, var_9af526209faf87b7);
  }

  if(!isvalidspectatetarget(playertospectate, var_4684bb6938a2a4dc) && isDefined(victim.team)) {
    friendlies = teams::getfriendlyplayers(victim.team);
    playertospectate = function_6b01b638404dd110(victim, friendlies, var_aca6ea91e0117adf);
  }

  if(!isvalidspectatetarget(playertospectate, var_4684bb6938a2a4dc) && isPlayer(attacker)) {
    attackerteam = attacker.team;
    victimteam = victim.team;

    if(!(isDefined(attackerteam) && isDefined(victimteam)) || attackerteam != victimteam) {
      if(isalive(attacker) && !attacker.gulag && !attacker.inlaststand && (!isbot(attacker) || !var_9af526209faf87b7)) {
        playertospectate = attacker;
      } else if(isDefined(attackerteam)) {
        teammates = teams::getfriendlyplayers(attackerteam);
        playertospectate = function_6b01b638404dd110(victim, teammates);
      }
    }
  }

  if(!isvalidspectatetarget(playertospectate, var_4684bb6938a2a4dc) && isPlayer(attacker) && attacker != victim) {
    playertospectate = getnextspectatecandidatefromchain(attacker);
  }

  if(!isvalidspectatetarget(playertospectate, var_4684bb6938a2a4dc)) {
    playertospectate = function_6b01b638404dd110(victim, level.players);
  }

  if(!isvalidspectatetarget(playertospectate, var_4684bb6938a2a4dc)) {
    playertospectate = function_308b65a4f0831abb(victim);
  }

  if(!isvalidspectatetarget(playertospectate, var_4684bb6938a2a4dc) && level.players.size > 1 && !level.gameended && !level.var_c0a7fb1318a30c82) {
    numeliminated = 0;

    foreach(player in level.players) {
      if(!isDefined(player)) {
        continue;
      }

      if(player.br_iseliminated && player isconnected()) {
        numeliminated++;
      }
    }

    if(numeliminated != level.players.size && !level.var_342e7eb825a2d111) {
      script::demoforcesre("getBestSpectateCandidate - no valid player found among " + level.players.size + " players with " + numeliminated + " eliminated players");
    }
  }

  if(isvalidspectatetarget(playertospectate, var_4684bb6938a2a4dc)) {
    return playertospectate;
  }
}

function function_308b65a4f0831abb(victim) {
  var_f0fb703a8085c806 = undefined;

  foreach(bot in level.players) {
    if(bot != victim && function_8d5b6d1d98d8d289(bot)) {
      if(!bot manager::function_5c79ebe77f7d0528()) {
        return bot;
      }

      if(!isDefined(var_f0fb703a8085c806)) {
        var_f0fb703a8085c806 = bot;
      }
    }
  }

  return var_f0fb703a8085c806;
}

function function_8d5b6d1d98d8d289(player) {
  if(!isDefined(player)) {
    return false;
  }

  if(player manager::isuibot()) {
    return false;
  }

  if(!bots_gametype_super_shared::isaliveplayer(player)) {
    return false;
  }

  if(player.var_6ad77d9f45892e2f) {
    return false;
  }

  return !player.br_iseliminated;
}

function getnextspectatecandidatefromchain(player) {
  var_4684bb6938a2a4dc = function_f60269abe1b22d3c();
  playerschecked = [];
  var_9af526209faf87b7 = function_eb549f5bc7846054(1);
  count = 0;

  for(candidate = player; isDefined(candidate) && (var_9af526209faf87b7 && isbot(candidate) || !isvalidspectatetarget(candidate, var_4684bb6938a2a4dc)); candidate = candidate playergetspectatingplayer()) {
    count++;
    entnum = candidate getentitynumber();

    if(count >= 150 || isDefined(playerschecked[entnum])) {
      return;
    }

    playerschecked[entnum] = candidate;
  }

  return candidate;
}

function function_6b01b638404dd110(victim, players, var_aca6ea91e0117adf) {
  var_9af526209faf87b7 = function_eb549f5bc7846054(1);
  playertospectate = undefined;
  candidates = [];
  var_8d06be174b4a0d0d = [];
  var_8d06bb174b4a0674 = [];
  var_4684bb6938a2a4dc = function_f60269abe1b22d3c();

  foreach(player in players) {
    if(!isDefined(player) || var_9af526209faf87b7 && isbot(player) || !isvalidspectatetarget(player, var_4684bb6938a2a4dc) || var_aca6ea91e0117adf && player == victim) {
      continue;
    }

    if(player.gulag) {
      var_8d06be174b4a0d0d[var_8d06be174b4a0d0d.size] = player;
      continue;
    }

    if(player.inlaststand) {
      var_8d06bb174b4a0674[var_8d06bb174b4a0674.size] = player;
      continue;
    }

    candidates[candidates.size] = player;
  }

  if(candidates.size > 0) {
    randomindex = randomint(candidates.size);
    playertospectate = candidates[randomindex];
  }

  if(!isDefined(playertospectate) && var_8d06be174b4a0d0d.size > 0) {
    randomindex = randomint(var_8d06be174b4a0d0d.size);
    playertospectate = var_8d06be174b4a0d0d[randomindex];
  }

  if(!isDefined(playertospectate) && var_8d06bb174b4a0674.size > 0) {
    randomindex = randomint(var_8d06bb174b4a0674.size);
    playertospectate = var_8d06bb174b4a0674[randomindex];
  }

  return playertospectate;
}

function isvalidspectatetarget(player, var_4684bb6938a2a4dc) {
  if(isDefined(var_4684bb6938a2a4dc)) {
    return [[var_4684bb6938a2a4dc]](player);
  }

  if(!isDefined(player)) {
    return 0;
  }

  if(player.br_iseliminated) {
    return 0;
  }

  if(player.extracted || player.var_8ef52d653dbeb62e) {
    return 0;
  }

  if(player.disconnecting) {
    return 0;
  }

  if(!isalive(player) && (!player.gulag || player.gulagarena && !player br_public::function_200f54779296445e() || player.var_855c83138cd38a46) && (!function_92ff0a112732e783(player) || !getdvarint(@ "hash_3b1f3bc20658aba1", 0) && player.var_ad882e8f12cd3d2a > 0)) {
    return 0;
  }

  return 1;
}

function function_bbd17501369f5227(point) {
  result = trace::ray_trace(point + (0, 0, 15), point + (0, 0, 100), [], level.var_f60e4d1d3340da00);

  if(result["fraction"] == 0) {
    result = trace::ray_trace(point + (0, 0, 15), point + (0, 0, 100), [], level.var_4e15f625dca7ae4);
  }

  position = result["position"];

  if(result["fraction"] < 1) {
    position -= (0, 0, 1);
  }

  return position;
}

function spawnintermissionatplayer(player) {
  spawnpoint = spawnStruct();

  if(isDefined(player) && isDefined(player.spectatepoint)) {
    spawnpoint = player.spectatepoint;
    player.spectatepoint = undefined;
  } else if(isDefined(player)) {
    spawnpoint.origin = function_bbd17501369f5227(player.origin);
    spawnpoint.angles = player.angles;
  } else {
    spawnpoint.origin = function_bbd17501369f5227(self.origin);
    spawnpoint.angles = self.angles;
  }

  playerlogic::spawnintermission(spawnpoint, undefined, 0);
  self.intermissionfrozen = 1;
}

function private deletecamonleave(camera) {
  self notify(#"hash_b26b47f47bc394bb");
  self endon(#"hash_b26b47f47bc394bb");
  team = self.team;

  if(!isDefined(team)) {
    return;
  }

  self waittill(#"disconnect");

  if(level.teamdata[team]["players"].size > 0) {
    return;
  }

  if(isDefined(level.var_edb349a0183d32de[team])) {
    level.var_edb349a0183d32de[team] delete();
    level.var_edb349a0183d32de[team] = undefined;
  }
}

function function_e0f574e347de642f(var_349acf3cccd1fbca) {
  if(!isDefined(level.var_edb349a0183d32de)) {
    level.var_edb349a0183d32de = [];
  }

  cament = undefined;

  if(isDefined(level.var_edb349a0183d32de[self.team])) {
    cament = level.var_edb349a0183d32de[self.team];
  } else {
    cament = spawn("script_model", self.origin + (0, 0, 50));
    cament setModel("tag_origin");
    cament.angles = self.angles;
    level.var_edb349a0183d32de[self.team] = cament;
  }

  if(player::isreallyalive(self)) {
    self cameralinkTo(cament, "tag_origin");
  }

  players = level.teamdata[self.team]["players"];

  if(players.size > 0) {
    foreach(player in players) {
      if(isDefined(player)) {
        if(var_349acf3cccd1fbca && (!player::isreallyalive(player) || isDefined(player) && player.extracted) && !utility::callsharedfunc(#"hash_97265276bf6710bd", #"ispleading", player)) {
          player cameralinkTo(cament, "tag_origin");
        }

        player thread deletecamonleave(cament);
      }
    }

    return;
  }

  thread deletecamonleave(cament);
}

function spawnspectator(deathdata, finaldeath, skipoverlay) {
  self endon(#"gulag_auto_win");

  if(br_public::istutorial()) {
    return;
  }

  if(utility::callsharedfunc(#"gametype", #"hash_c2dfd8ff5ef46afb")) {
    return;
  }

  if(self.squadwiped && level.var_b05cefe0c59dde7f) {
    self.br_spectatorinitialized = 1;
    self notify(#"br_spectatorInitialized");
    return;
  }

  victim = self;
  victim spawnintermissionatplayer(victim);
  thread br_gulag::playerspawningasspectator();

  if(!skipoverlay) {
    victim thread triggereliminatedoverlay();
  }

  attacker = undefined;

  if(isDefined(deathdata)) {
    attacker = deathdata.attacker;
  }

  if(br_gametypes::isfeaturedisabled(#"teamSpectate")) {
    return;
  }

  playertospectate = getbestspectatecandidate(victim, attacker);

  if(isDefined(playertospectate)) {
    assignspectatortospectateplayer(victim, playertospectate);
  } else {
    logstring("[ spawnSpectator ] spectator not found for player:" + victim.name + " ... this player will not be set to out-of-gulag in forcePlayerSpectateTarget()");
  }

  if(!victim.br_spectatorinitialized) {
    victim notify(#"br_spectatorInitialized");
    victim.br_spectatorinitialized = 1;
  }

  if(isDefined(level.var_5e5ae35d1b932ce)) {
    victim[[level.var_5e5ae35d1b932ce]](1);
  }
}

function function_2c588bd77c1f5270() {
  player = self;
  canplayerspectategulag = undefined;

  if(namespace_a8afdcd7738e364e::function_3d1f225aa0b4d926("canPlayerSpectateGulag")) {
    canplayerspectategulag = namespace_a8afdcd7738e364e::function_2af099d01df1a89c("canPlayerSpectateGulag");
  }

  if(canplayerspectategulag) {
    var_45eb56c9ef8c83a2 = undefined;

    if(namespace_a8afdcd7738e364e::function_3d1f225aa0b4d926("shouldPlayerSpectateGulag")) {
      var_45eb56c9ef8c83a2 = namespace_a8afdcd7738e364e::function_2af099d01df1a89c("shouldPlayerSpectateGulag");

      if(var_45eb56c9ef8c83a2) {
        if(namespace_a8afdcd7738e364e::function_3d1f225aa0b4d926("gulagSpectatorWatchMatchOver")) {
          namespace_a8afdcd7738e364e::function_2af099d01df1a89c("gulagSpectatorWatchMatchOver");
        }
      }
    }
  }
}

function triggereliminatedoverlay() {
  self endon(#"disconnect");
  self endon(#"br_team_fully_eliminated");
  livingteammates = [];

  if(team_utility::isgameplayteam(self.team)) {
    livingteammates = teams::getfriendlyplayers(self.team, 1);
  }

  if(livingteammates.size > 0) {
    canshow = utility::callsharedfunc(#"gametype", #"hash_787878f1f37fb59c") ?? 1;

    if(canshow) {
      thread setbuybackpingmessage();
      thread function_a0601414e078f206();
      wait 0.25;
      self setclientomnvar("ui_br_end_game_splash_type", 5);
      wait 1;
      self setclientomnvar("ui_br_end_game_splash_type", 0);
    }

    return;
  }

  self setclientomnvar("ui_requestRedeployButton_state", -1);
}

function function_a0601414e078f206() {
  utility::waittill_any_return("disconnect", "br_team_fully_eliminated", "started_spawnPlayer", "gulag_auto_win");

  if(isDefined(self)) {
    self setclientomnvar("ui_requestRedeployButton_state", -1);
    lower_message::setlowermessageomnvar("clear_lower_msg");
  }
}

function setbuybackpingmessage() {
  self endon(#"disconnect");
  self endon(#"br_team_fully_eliminated");
  self endon(#"started_spawnplayer");
  self endon(#"gulag_auto_win");

  if(!br_gametypes::isfeatureenabled(#"hash_7a655b41b7ab5262")) {
    if(!level.br_plunder_enabled || level.var_b05cefe0c59dde7f) {
      return;
    }
  }

  if(game_utility::getgametype() != "plunder") {
    waittillspectating(self);

    if(br_public::isrespawningfromtoken(self)) {
      return;
    }

    var_b285089c38aa0cc4 = getdvarint(@ "hash_fd0a280901f0aa8c", 10);
    lower_message::setlowermessageomnvar("br_ping_nearest_supply");
    self setclientomnvar("ui_requestRedeployButton_state", 0);

    while(true) {
      waittillframeend();

      if(self.playertospectate.gulag || !br_public::iseligibleforteamrevive()) {
        lower_message::setlowermessageomnvar("clear_lower_msg");
        self setclientomnvar("ui_requestRedeployButton_state", -1);
        utility::waittill_any_return("br_spectator_end_forced_spectator", "playertospectate_set", "spectating_cycle", "spectated_player_wins_gulag", "br_gulag_in_gulag_changed");
        continue;
      }

      lower_message::setlowermessageomnvar("br_ping_nearest_supply");
      self setclientomnvar("ui_requestRedeployButton_state", 0);
      msg = utility::waittill_any_return("buybackRequested", "br_spectator_end_forced_spectator", "playertospectate_set", "spectating_cycle", "death");

      if(msg == "buybackRequested") {
        lower_message::setlowermessageomnvar("clear_lower_msg");
        endtime = gettime() + var_b285089c38aa0cc4 * 1000;
        self setclientomnvar("ui_requestRedeployButton_state", int(max(endtime, 0)));

        foreach(teammate in level.teamdata[self.team]["alivePlayers"]) {
          if(!isDefined(teammate)) {
            continue;
          }

          if(teammate != self && !teammate.gulag) {
            teammate namespace_a815064a7da3b72f::ftue_triggertip("br_ftue_buyback");
          }
        }

        wait var_b285089c38aa0cc4;
      }
    }
  }
}

function playerclearspectatekillchainsystem() {
  self.prestreamingspectatetarget = undefined;
  self.nextplayertospectate = undefined;
  function_a5f457d39083c7c0(undefined);

  if(self.intermissionfrozen) {
    if(!getdvarint(@ "hash_8117734e3e0f8be5", 0)) {
      player::_freezecontrols(0, undefined, "spawnIntermission");
    }

    self.intermissionfrozen = undefined;
  }

  self setclientomnvar("ui_show_spectateHud", -1);
  self notify(#"hash_af35ef2135d18b5f");
  self notify(#"hash_894098e2406f3857");
}

function playerspawnintermissionifneeded() {
  player = self;

  if(player.sessionstate != "intermission") {
    var_909f7aa22da800b4 = player playergetspectatingplayer();

    if(isDefined(var_909f7aa22da800b4) && var_909f7aa22da800b4.wasingulag) {
      player br_gulag::playersetwasingulag(1);
      level notify(#"update_circle_hide");
    }

    player spawnintermissionatplayer(var_909f7aa22da800b4);
  }
}

function forceplayerspectatetarget(playertospectate) {
  if(level.brspawnplayersending) {
    return;
  }

  player = self;
  level endon(#"hash_bcd7948d1417bc21");
  player endon(#"disconnect");
  player notify(#"hash_af35ef2135d18b5f");
  player endon(#"hash_af35ef2135d18b5f");
  player.prestreamingspectatetarget = 1;
  function_650acbf80e2026a1(player, "forcePlayerSpectateTarget1 - playerToSpectate = ", playertospectate);
  player playerspawnintermissionifneeded();

  if(!isPlayer(playertospectate) || !isalive(playertospectate) && !isDefined(playertospectate.streampoint)) {
    if(level.gameended || level.players.size == 1) {
      player setclientomnvar("ui_show_spectateHud", player getentitynumber());
      player.prestreamingspectatetarget = undefined;
      return;
    }

    playertospectate = getbestspectatecandidate(player);

    if(!isDefined(playertospectate)) {
      player setclientomnvar("ui_show_spectateHud", player getentitynumber());
      player.prestreamingspectatetarget = undefined;
      return;
    }
  }

  playertospectate endon(#"disconnect");
  spectatetargetentnum = playertospectate getentitynumber();
  player function_a5f457d39083c7c0(playertospectate);
  player setclientomnvar("ui_show_spectateHud", spectatetargetentnum);
  player setadditionalstreamloaddist(0);
  streamorigin = playertospectate.origin;

  if(isDefined(playertospectate.streampoint)) {
    streamorigin = playertospectate.streampoint.origin;
    player setadditionalstreamposuntilcleared(streamorigin);
  } else {
    player setadditionalstreamposuntilcleared(streamorigin, 0, playertospectate);
  }

  player loadcustomizationplayerview(playertospectate);
  weapons = playertospectate getweaponslistprimaries();
  player loadweaponsforplayer(weapons, 1);
  waitframe();
  var_5a98e4e186c5e740 = getdvarint(@ "hash_8f060c92b126a91b", 2500);
  var_c62f8cc73278cdcd = getdvarint(@ "hash_ceb0792519b8eea2", 500);
  var_ab077b2546a5468e = getdvarint(@ "hash_ff561f8c33f431ba", 9000);
  nextpositionupdate = gettime() + var_c62f8cc73278cdcd;
  timeout = gettime() + var_ab077b2546a5468e;

  while(isDefined(player) && (!player isadditionalstreamposready() || isDefined(playertospectate) && !player hasloadedcustomizationplayerview(playertospectate) || !player hasloadedviewweapons(weapons)) && gettime() < timeout) {
    if(isDefined(playertospectate) && !isDefined(playertospectate.streampoint) && gettime() > nextpositionupdate) {
      distsq = distance2dsquared(playertospectate.origin, streamorigin);

      if(!isDefined(distsq)) {
        if(!isDefined(streamorigin)) {
          logstring("Log this in IW9-428811: streamOrigin was undefined");
        } else if(!isDefined(playertospectate.origin)) {
          logstring("Log this in IW9-428811: playerToSpectate.origin was undefined");
        } else {
          logstring("Log this in IW9-428811: Inputs were defined. Error exists in BGScr_Distance2DSquared. Inputs: " + playertospectate.origin + " and " + streamorigin);
        }
      }

      if(distsq > var_5a98e4e186c5e740) {
        streamorigin = playertospectate.origin;
        player setadditionalstreamposuntilcleared(streamorigin, 0, playertospectate);
        nextpositionupdate = gettime() + var_c62f8cc73278cdcd;
      }
    }

    if(isDefined(level.brwinnerscircle) && [[level.brwinnerscircle.var_41b10fd9fb1a88d3]](player)) {
      player setclientomnvar("ui_show_spectateHud", -1);
      player clearadditionalstreampos();
      player.prestreamingspectatetarget = undefined;
      return;
    }

    waitframe();
  }

  function_650acbf80e2026a1(player, "forcePlayerSpectateTarget2 - playerToSpectate = ", playertospectate);

  debugwaittime = getdvarfloat(@ "hash_2c879521333c4987", 0);

  if(debugwaittime > 0) {
    wait debugwaittime;
  }

  var_c044f1d106e95c6c = getdvarint(@ "hash_ceb0792519b8eea2", 2000);
  timeout = gettime() + var_ab077b2546a5468e;
  var_7ae62165182c2ce6 = 0;

  while((isDefined(playertospectate.streampoint) || !isalive(playertospectate) || playertospectate.gulag && !playertospectate.jailed) && gettime() < timeout) {
    if(gettime() > var_7ae62165182c2ce6) {
      player setadditionalstreamposuntilcleared(streamorigin);
      var_7ae62165182c2ce6 = gettime() + var_c044f1d106e95c6c;
    }

    waitframe();
  }

  function_650acbf80e2026a1(player, "forcePlayerSpectateTarget3 - playerToSpectate = ", playertospectate);

  if(isDefined(playertospectate)) {
    player playerforcespectatorclientwait(playertospectate);
  }

  player thread playermonitorspectatorcycle();
  player clearadditionalstreampos();

  if(player.wasingulag) {
    player br_gulag::playersetwasingulag(0);
    level notify(#"update_circle_hide");
  }

  self notify(#"force_spectate_done");
  function_650acbf80e2026a1(player, "forcePlayerSpectateTargetDone - playerToSpectate = ", playertospectate);
}

function function_63784c69e96a161c() {
  self endon(#"disconnect");
  self endon(#"hash_ab0234dbcc755765");
  var_7c72b28cca2850d2 = getdvarfloat(@ "hash_62ec5192ac74d3f4", 9);

  if(var_7c72b28cca2850d2 <= 0) {
    return;
  }

  wait var_7c72b28cca2850d2;
  thread br_spawnrespawn::playercinematicfadeout();
}

function playerforcespectatorclientwait(playertospectate) {
  player = self;
  function_650acbf80e2026a1(player, "playerForceSpectatorClientWait - playerToSpectate = ", playertospectate);

  if(isDefined(playertospectate) && !playertospectate br_spawnrespawn::playeriscinematicblacklayeron()) {
    player thread br_spawnrespawn::playercinematicfadeout();
  } else if(!player br_spawnrespawn::playeriscinematicblacklayeron()) {
    player br_spawnrespawn::playercinematicfadein();
    player thread function_63784c69e96a161c();
    wait 0.5;
  }

  function_650acbf80e2026a1(player, "playerForceSpectatorClientWait2 - playerToSpectate = ", playertospectate);

  if(player.intermissionfrozen) {
    if(!getdvarint(@ "hash_8117734e3e0f8be5", 0)) {
      player player::_freezecontrols(0, undefined, "spawnIntermission");
    }

    player.intermissionfrozen = undefined;
  }

  var_4684bb6938a2a4dc = function_f60269abe1b22d3c();
  spectatetargetentnum = undefined;

  if(isDefined(playertospectate)) {
    spectatetargetentnum = playertospectate getentitynumber();
    player player::updatesessionstate("spectator");
    player.forcespectatorclient = spectatetargetentnum;

    if(player.intermissionfrozen) {
      player player::_freezecontrols(0, undefined, "spawnIntermission");
      player.intermissionfrozen = undefined;
    }

    player setallstreamloaddist(0);
    player setclientomnvar("ui_show_spectateHud", -1);
    var_1de9893345dfa786 = player getspectatingplayer();

    while(!isDefined(var_1de9893345dfa786) || spectatetargetentnum != var_1de9893345dfa786 getentitynumber()) {
      waitframe();
      var_1de9893345dfa786 = player getspectatingplayer();

      if(!isDefined(playertospectate) || !isvalidspectatetarget(playertospectate, var_4684bb6938a2a4dc)) {
        break;
      }
    }

    function_650acbf80e2026a1(player, "playerForceSpectatorClientWaitDone- playerToSpectate = ", playertospectate);
  }

  player notify(#"br_spectator_end_forced_spectator");
  player.forcespectatorclient = -1;

  if(isDefined(playertospectate) && isvalidspectatetarget(playertospectate, var_4684bb6938a2a4dc)) {
    player spectateclientnum(spectatetargetentnum, 1);
  }

  player.prestreamingspectatetarget = undefined;
}

function function_4cd177d9c1251d54(channel, otherclientnum) {
  player = self;

  if(!isDefined(otherclientnum)) {
    return;
  }

  if(channel == "br_spectate_player") {
    var_4684bb6938a2a4dc = function_f60269abe1b22d3c();
    otherplayer = playerlogic::getplayerfromclientnum(otherclientnum);

    if(isvalidspectatetarget(otherplayer, var_4684bb6938a2a4dc)) {
      player spectateclientnum(otherclientnum, 1);
    }
  }
}

function assignspectatortospectateplayer(spectator, playertospectate) {
  function_650acbf80e2026a1(spectator, "assignSpectatorToSpectatePlayer - playerToSpectate = ", playertospectate);

  if(getdvarint(@ "hash_5df0fed95481409d", 1)) {
    spectator player::_freezecontrols(0, undefined, "spawnIntermission");
  }

  result = utility::callsharedfunc(#"gametype", #"assignspectatortospectateplayer", spectator, playertospectate);

  if(result) {
    return;
  }

  assert(isDefined(playertospectate) || level.players.size == 1 || level.gameended);
  spectator allowspectateteam("freelook", 0);
  spectator allowspectateteam("none", 0);
  spectator allowspectateallteams(getdvarint(@ "hash_87720d5ec286812b", 0));

  if(level.teambased && isDefined(playertospectate)) {
    spectator allowspectateteam(playertospectate.team, 1);
  }

  spectator thread forceplayerspectatetarget(playertospectate);
  self notify(#"playertospectate_set");
}

function playermonitorspectatorcycle() {
  self notify(#"hash_894098e2406f3857");
  self endon(#"hash_894098e2406f3857");
  self endon(#"hash_af35ef2135d18b5f");
  self endon(#"disconnect");
  self endon(#"started_spawnplayer");
  self endon(#"hash_7cd77e66a41b805c");
  var_4684bb6938a2a4dc = function_f60269abe1b22d3c();

  while(true) {
    self waittill(#"spectating_cycle_start", playertospectate);

    if(!isDefined(playertospectate)) {
      continue;
    }

    if(self.gulagarena && !self.var_7c3c15d7e28575d && namespace_a8afdcd7738e364e::function_373b8665fd6de550()) {
      spectatingplayer = self getspectatingplayer();

      if(isDefined(spectatingplayer)) {
        self.forcespectatorclient = spectatingplayer getentitynumber();
        continue;
      }
    }

    if(playertospectate br_spawnrespawn::playeriscinematicblacklayeron()) {
      br_spawnrespawn::playercinematicfadein();
    }

    success = playerwaittillspectatecycle(playertospectate);
    testplayer = self getspectatingplayer();

    if(!success || !isDefined(testplayer)) {
      stopspectateplayer(self getentitynumber(), 1);

      if(isvalidspectatetarget(self.playertospectate, var_4684bb6938a2a4dc)) {
        playerforcespectatorclientwait(self.playertospectate);
      } else {
        playertospectate = getbestspectatecandidate(self);

        if(isDefined(playertospectate)) {
          if(!playertospectate br_spawnrespawn::playeriscinematicblacklayeron()) {
            thread br_spawnrespawn::playercinematicfadeout();
          }

          assignspectatortospectateplayer(self, playertospectate);
        }
      }

      continue;
    }

    function_a5f457d39083c7c0(playertospectate);

    if(testplayer != playertospectate) {
      function_a5f457d39083c7c0(testplayer);
    }

    if(self.playertospectate br_spawnrespawn::playeriscinematicblacklayeron()) {
      if(!br_spawnrespawn::playeriscinematicblacklayeron()) {
        br_spawnrespawn::playercinematicfadein();
      }

      continue;
    }

    thread br_spawnrespawn::playercinematicfadeout();
  }
}

function playerwaittillspectatecycle(playertospectate) {
  playertospectate endon(#"death_or_disconnect");
  self waittill(#"spectating_cycle");
  return true;
}

function playergetspectatingplayer() {
  if(!self.spectatekillcam) {
    spectatingplayer = self getspectatingplayer();
    var_7237854e3be197ca = spectatingplayer;

    if(isDefined(var_7237854e3be197ca)) {
      return var_7237854e3be197ca;
    }
  }

  var_7237854e3be197ca = self.nextplayertospectate;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  var_7237854e3be197ca = self.playertospectate;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }
}

function function_a5f457d39083c7c0(playertospectate) {
  self endon(#"disconnect");

  if(self.playertospectate == playertospectate) {
    return;
  }

  if(playertospectate == self) {
    return;
  }

  if(isDefined(self.playertospectate)) {
    self.playertospectate function_1450227f6667863c(self);
  }

  self.playertospectate = playertospectate;

  if(isDefined(playertospectate)) {
    playertospectate function_d0bceea04164146b(self);
  }
}

function function_d0bceea04164146b(spectator) {
  if(!isDefined(spectator)) {
    return;
  }

  if(!isDefined(self.spectators)) {
    self.spectators = [];
  }

  self.spectators[self.spectators.size] = spectator;
}

function function_1450227f6667863c(spectator) {
  if(!isDefined(spectator)) {
    return;
  }

  if(isDefined(self.spectators) && self.spectators.size > 0) {
    self.spectators = arrayremove(self.spectators, spectator);
  }
}

function function_a4859c8e69b83edf(timeout, finishfade) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  br_spawnrespawn::function_1d2f70d591e967bc();
  utility::waittill_any_timeout(timeout, finishfade);
  br_spawnrespawn::function_24b79e9319c6f02f();
}

function function_ff10813f2a7bd19c() {
  player = self;
  playerlist = [];
  spectators = player getexclusivespectators();

  if(spectators.size > 0) {
    foreach(viewer in spectators) {
      if(!isDefined(viewer.team)) {
        continue;
      }

      if(viewer.team == "spectator" || viewer.team == "codcaster") {
        playerlist[playerlist.size] = viewer;
      }
    }
  }

  return playerlist;
}

function getspectatorsofplayer(targetplayer) {
  var_24c072dfc6ed92d7 = [];

  if(isDefined(targetplayer) && isDefined(level)) {
    var_4684bb6938a2a4dc = function_f60269abe1b22d3c();
    var_cc98c68b40315264 = getdvarint(@ "hash_4a1041cd63914aa2", 1);

    if(var_cc98c68b40315264) {
      var_832b0b8496f87b75 = [];

      foreach(spectator in targetplayer.spectators) {
        if(!isDefined(spectator)) {
          var_832b0b8496f87b75[var_832b0b8496f87b75.size] = spectator;
          continue;
        }

        if(isvalidspectatetarget(spectator, var_4684bb6938a2a4dc)) {
          var_832b0b8496f87b75[var_832b0b8496f87b75.size] = spectator;
          continue;
        }

        if(!spectator.br_spectatorinitialized) {
          var_832b0b8496f87b75[var_832b0b8496f87b75.size] = spectator;
          continue;
        }

        spectatingplayer = spectator playergetspectatingplayer();

        if(!isDefined(spectatingplayer)) {
          continue;
        }

        if(spectatingplayer == targetplayer) {
          var_24c072dfc6ed92d7[var_24c072dfc6ed92d7.size] = spectator;
          continue;
        }

        var_832b0b8496f87b75[var_832b0b8496f87b75.size] = spectator;
      }

      foreach(var_7a4e81198a5b9fce in var_832b0b8496f87b75) {
        targetplayer.spectators = arrayremove(targetplayer.spectators, var_7a4e81198a5b9fce);
      }
    } else {
      foreach(player in level.players) {
        if(!isDefined(player)) {
          continue;
        }

        if(isvalidspectatetarget(player, var_4684bb6938a2a4dc)) {
          continue;
        }

        if(!player.br_spectatorinitialized) {
          continue;
        }

        spectatingplayer = player playergetspectatingplayer();

        if(!isDefined(spectatingplayer)) {
          continue;
        }

        if(spectatingplayer == targetplayer) {
          var_24c072dfc6ed92d7[var_24c072dfc6ed92d7.size] = player;
        }
      }
    }
  }

  return var_24c072dfc6ed92d7;
}

function private function_fcd75202904ceb5f(team) {
  players = teams::getteamdata(team, "players");

  foreach(player in players) {
    if(isalive(player)) {
      continue;
    }

    if(player namespace_2afd1329f38a0c5e::function_6932ae7663f88c8e() && player.var_ad882e8f12cd3d2a > 0) {
      return true;
    }
  }

  return false;
}

function private function_46aca900adac5d60(team) {
  players = teams::getteamdata(team, "players");

  foreach(player in players) {
    if(isalive(player) || isvalidspectatetarget(player)) {
      return false;
    }
  }

  return true;
}

function private function_bc0b1042d7bd6093(player) {
  return player.var_ad882e8f12cd3d2a > 0;
}

function function_bdad21149533089f(playertospectate) {
  self endon(#"disconnect");
  playertospectate endon(#"disconnect");

  while(player::isinkillcam()) {
    waitframe();
  }

  assignspectatortospectateplayer(self, playertospectate);
}

function function_716fddf4830ea0cb(playertospectate) {
  playertospectate endon(#"disconnect");

  while(!isalive(playertospectate)) {
    waitframe();
  }

  players = teams::getteamdata(playertospectate.team, "players");

  foreach(player in players) {
    if(!isalive(player) && player != playertospectate) {
      player thread function_bdad21149533089f(playertospectate);
    }
  }
}

function migratespectators(victim, attacker, wasdeath) {
  if(!flags::gameflag("prematch_done")) {
    return;
  }

  if(utility::callsharedfunc(#"gametype", #"hash_57d3aeb33dfd0b1e")) {
    return;
  }

  function_650acbf80e2026a1(victim, "migrateSpectators - start - wasDeath = " + wasdeath + ", attacker = ", attacker);

  if(getdvarint(@ "hash_64e79dc58b74c186", 1) && function_fcd75202904ceb5f(victim.team) && function_46aca900adac5d60(victim.team)) {
    function_650acbf80e2026a1(victim, "migrateSpectators - anyPlayersInRespawnTokenDelay and isTeamInvalidToSpectate, wasDeath = " + wasdeath);

    if(!wasdeath) {
      victim setspectatedefaults(function_bbd17501369f5227(victim.origin), victim.angles);
    }

    victimspectators = getspectatorsofplayer(victim);

    foreach(spectator in victimspectators) {
      spectator setspectatedefaults(function_bbd17501369f5227(victim.origin), victim.angles);
    }

    utility::callsharedfunc(#"gametype", #"hash_7441ed4c82dce578", victim, attacker, wasdeath);
    return;
  }

  if(wasdeath && function_92ff0a112732e783(victim) && (!getdvarint(@ "hash_64e79dc58b74c186", 1) || !function_fcd75202904ceb5f(victim.team)) || victim br_public::function_200f54779296445e()) {
    function_650acbf80e2026a1(victim, "migrateSpectators - isRespawningFromRespawnToken, wasDeath = " + wasdeath);
    victimspectators = getspectatorsofplayer(victim);

    foreach(spectator in victimspectators) {
      if(getdvarint(@ "hash_64e79dc58b74c186", 1) || getdvarint(@ "hash_3b1f3bc20658aba1", 0)) {
        spectator setspectatedefaults(function_bbd17501369f5227(victim.origin), victim.angles);
        continue;
      }

      spectator thread playerlogic::spawnspectator(function_bbd17501369f5227(victim.origin), victim.angles);
    }

    return;
  }

  var_4684bb6938a2a4dc = function_f60269abe1b22d3c();
  playertospectate = getbestspectatecandidate(victim, attacker, undefined, 1);

  if(!getdvarint(@ "hash_3b1f3bc20658aba1", 0) && !getdvarint(@ "hash_64e79dc58b74c186", 1) && playertospectate.team != victim.team && function_fcd75202904ceb5f(victim.team)) {
    function_650acbf80e2026a1(victim, "migrateSpectators - token delay with not correct team, wasDeath = " + wasdeath);
    victimspectators = getspectatorsofplayer(victim);

    foreach(spectator in victimspectators) {
      spectator thread playerlogic::spawnspectator(function_bbd17501369f5227(victim.origin), victim.angles);
    }

    return;
  }

  if(wasdeath && !victim.gulag) {
    victim.nextplayertospectate = playertospectate;
  }

  if(!isvalidspectatetarget(playertospectate, var_4684bb6938a2a4dc)) {
    function_650acbf80e2026a1(victim, "migrateSpectators - isValidSpectateTarget, wasDeath = " + wasdeath);

    if(level.var_b05cefe0c59dde7f && getdvarint(@ "hash_9204e47e241583a1", 1) == 1) {
      if(isDefined(victim) && isDefined(victim.team)) {
        players = level.teamdata[victim.team]["players"];

        if(players.size > 0) {
          foreach(player in players) {
            if(isvalidspectatetarget(player, var_4684bb6938a2a4dc)) {
              updateexistingspectatorsofvictim(victim, player);
              return;
            }
          }
        }

        victim function_e0f574e347de642f(1);
      }
    }

    return;
  }

  updateexistingspectatorsofvictim(victim, playertospectate);
}

function updateexistingspectatorsofvictim(victim, playertospectate) {
  victimspectators = getspectatorsofplayer(victim);

  foreach(spectator in victimspectators) {
    function_650acbf80e2026a1(spectator, "updateExistingSpectatorsOfVictim - playerToSpectate = ", playertospectate);

    if(namespace_a8afdcd7738e364e::function_373b8665fd6de550() && spectator.gulagarena) {
      var_947d9cc95437eac2 = getbestspectatecandidate(spectator, undefined, 1);

      if(isDefined(var_947d9cc95437eac2) && spectator.team == var_947d9cc95437eac2.team) {
        assignspectatortospectateplayer(spectator, var_947d9cc95437eac2);
        continue;
      }
    }

    if(isDefined(playertospectate) && victim.team == spectator.team && playertospectate.team != victim.team && isDefined(victim.streampoint)) {
      assignspectatortospectateplayer(spectator, victim);
      continue;
    }

    if(isDefined(spectator.nextplayertospectate)) {
      spectator.nextplayertospectate = playertospectate;
      continue;
    }

    assignspectatortospectateplayer(spectator, playertospectate);
  }
}

function waittillspectating(player) {
  while(player.sessionstate != "intermission") {
    waitframe();
  }

  while(player.sessionstate == "intermission") {
    waitframe();
  }

  while(player.sessionstate != "spectator") {
    waitframe();
  }
}

function function_92ff0a112732e783(player) {
  return isDefined(player) && (player br_public::hasrespawntoken() && !namespace_9d8e359c3b1041e5::respawntokendisabledsharedfunc() || player.respawningfromtoken);
}

function function_8f4a7afb87136937(winner) {
  spectators = getspectatorsofplayer(winner);

  foreach(spectator in spectators) {
    if(isalliedsentient(spectator, winner)) {
      spectator notify(#"spectated_player_wins_gulag");
    }
  }
}

function function_dfc58be5f4bd9aae() {
  spectators = getspectatorsofplayer(self);

  foreach(spectator in spectators) {
    spectator setspectatedefaults(function_bbd17501369f5227(self.origin), self.angles);
  }
}

function function_650acbf80e2026a1(player, msg, player2) {
  if(getdvarint(@ "hash_7e850dd9a35660d2", 1)) {
    name = player.testname ?? player.name;
    str = "SPECTATE DEBUG: " + gettime() + " - " + name + " - " + player.team + " - " + msg;

    if(player2) {
      name2 = player2.testname ?? player2.name;
      str += name2 + " - " + player2.team;
    }

    logstring(str);
  }
}