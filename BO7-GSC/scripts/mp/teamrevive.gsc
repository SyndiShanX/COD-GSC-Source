/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\teamrevive.gsc
**************************************/

#using script_11083f13727030d8;
#using script_14d76aa023628152;
#using scripts\mp\overlord.gsc;
#using script_194f8050b4a6d3a1;
#using script_1b633080ceb74fc3;
#using scripts\mp\talking_gun.gsc;
#using script_26f5997b01261edd;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_353e34c229ca1589;
#using script_3c8ea7f78632414c;
#using script_49ad4836e54c2e6b;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_596b87215f1ff115;
#using script_60e83c26eb0cc317;
#using scripts\mp\squads.gsc;
#using scripts\mp\quickprompt.gsc;
#using script_6995a3eb7d571a9f;
#using script_d661692006989e6;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\math;
#using scripts\common\script;
#using scripts\common\scriptable;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_collision;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\analyticslog;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\challenges;
#using scripts\mp\class;
#using scripts\mp\events;
#using scripts\mp\gameobjects;
#using scripts\mp\hud_message;
#using scripts\mp\laststand;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\operator;
#using scripts\mp\persistence;
#using scripts\mp\playerlogic;
#using scripts\mp\rank;
#using scripts\mp\team_assimilation;

#namespace teamrevive;

function init() {
  level.laststand = getmatchrulesdata("commonOption", "lastStand");
  setomnvar("ui_last_stand_type", level.laststand);

  if(!game_utility_mp::isteamreviveenabled()) {
    return;
  }

  level.var_95ef88532b685117 = getdvarint(@ "hash_aa7dbb144027705f", 0) == 1;
  level.onteamchangedeath = &onteamchangedeath;
  level.revivetriggers = [];
  level.numlifelimited = game_utility_mp::getgametypenumlives();
  level.disablespawncamera = 1;

  if(isusingmatchrulesdata()) {
    level.teamrevivetime = getmatchrulesdata("commonOption", "teamReviveTime");
    level.teamrevivetimeout = getmatchrulesdata("commonOption", "teamReviveTimeout");
    level.numrevives = getmatchrulesdata("commonOption", "numRevives");
  }

  if(!isDefined(level.teamrevivetime)) {
    level.teamrevivetime = 3;
  }

  if(!isDefined(level.teamrevivetimeout)) {
    level.teamrevivetimeout = 0;
  }

  if(!isDefined(level.numrevives)) {
    level.numrevives = 0;
  }

  if(team_assimilation::function_8fe74e094005f15d()) {
    callback::add(#"player_assimilated", &function_9e57e3b4299b289e);
  }

  if(function_aa67f4bb9b1d977b()) {
    level.var_845945cc634336e8 = [];
    callback::add(#"register_team_data", &function_cb3d64df0ba86959);
    join_team_aggregator::registeronplayerjointeamcallback(&onplayerjoinedteam);
    setomnvar("ui_num_reviving_allies", 0);
    setomnvar("ui_num_reviving_axis", 0);
  }

  scriptable::scriptable_addusedcallbackbypart("cyber_revive_icon", &function_6036ecefbef406f8);
  scriptable::scriptable_addusedcallbackbypart("cyber_revive_icon_enemy", &function_b27046b72dfedae6);

  level thread function_b8f447eddafee930();

  level.var_757ea7fb07fc1fb4 = getdvarint(@ "hash_17d47f58328fab78", 0);
  level.var_2dbe33d9455ef2ed = getdvarint(@ "hash_522e7b9fccb7fbc9", 0);
}

function function_cb3d64df0ba86959(params) {
  foreach(team in level.teamnamelist) {
    level.var_845945cc634336e8[team] = 0;
  }
}

function onplayerjoinedteam(player) {
  if(!team_utility::isgameplayteam(player.team)) {
    return;
  }

  player setclientomnvar("ui_num_reviving_friendly", level.var_845945cc634336e8[player.team]);
  enemyteam = team_utility::getotherteam(player.team);

  if(isDefined(enemyteam)) {
    player setclientomnvar("ui_num_reviving_enemy", level.var_845945cc634336e8[enemyteam]);
  }
}

function function_9e57e3b4299b289e(params) {
  thread function_5abacedf985ed919();
}

function private function_5abacedf985ed919() {
  self.var_3ded14e19d81ef7e = 1;
  waitframe();
  waittillframeend();

  if(isDefined(self)) {
    self.var_3ded14e19d81ef7e = undefined;
  }
}

function private onteamchangedeath(player) {}

function function_d3bd4c1c29588c90() {
  return level.numrevives < 255;
}

function spawnrevivetrigger(victim, attacker, meansofdeath) {
  level endon(#"game_ended");
  victim endon(#"spawned");
  victim endon(#"disconnect");
  reviveorg = victim.origin;

  if(function_d3bd4c1c29588c90() && victim.revivecount >= level.numrevives) {
    return;
  }

  victim.pers["useNVG"] = 0;

  if(victim isnightvisionon()) {
    victim.pers["useNVG"] = 1;
  }

  shouldspawnrevivetrigger = !(isDefined(attacker) && isDefined(attacker.classname)) || attacker.classname != "trigger_hurt";

  if(shouldspawnrevivetrigger && level.numlifelimited) {
    waitframe();
    shouldspawnrevivetrigger = !player::isreallyalive(victim) && !victim.inlaststand && !victim.switching_teams;

    if(level.var_a629e0989043efd8) {
      level thread br_public::brleaderdialogteam("mission_teammate_down", victim.team, 1);
    } else {
      shouldspawnrevivetrigger = shouldspawnrevivetrigger && !victim playerlogic::mayspawn();
    }
  }

  timeleft = level.teamrevivetimeout;

  if(isDefined(timeleft) && timeleft != 0) {
    victim.teamrevivetimeout = timeleft;
  }

  if(victim utility::isusingremote()) {
    victim.revivetriggerblockedinremote = 1;
    victim waittill(#"stopped_using_remote");
    victim.revivetriggeravailable = 1;
  } else {
    victim.revivetriggeravailable = 1;
    waittime = getmatchrulesdata("commonOption", "teamReviveSpawnDelay");

    if(waittime > 0) {
      wait waittime;
    }
  }

  if(!shouldspawnrevivetrigger) {
    return;
  }

  if(victim callback::response(1, #"hash_22f10ed00278cf01", {})) {
    return;
  }

  if(isagent(victim) || !isDefined(victim)) {
    return;
  } else {
    if(!isDefined(victim.revive_chosenclass)) {
      victim.revive_chosenclass = victim.class;
    }

    struct = victim class::loadout_getorbuildclassstruct(victim.revive_chosenclass);
    playerassets = victim playerlogic::getplayerassets(struct);
    victim playerlogic::loadplayerassets([playerassets], 1);
  }

  if(isagent(attacker)) {
    attacker = attacker.owner;
  }

  reviveorg = victim.origin + (0, 0, 20);
  icon = spawnscriptable("cyber_revive_icon", reviveorg);
  victim thread addtriggerdeathicon(icon, victim, victim.team);
  victim.revive = icon;
  icon.victim = victim;
  icon.curorigin = reviveorg;
  icon.deadplayer = victim;
  icon.owner = victim;
  icon.ownerteam = victim.team;
  icon.curprogress = 0;
  icon.id = "laststand_reviver";
  icon.var_47c6dbcf301dc9fe = 1;
  icon.waitforweapononuse = 0;
  icon.interactteam = "friendly";
  icon.resetprogress = 0;
  icon.defaultusetime = level.teamrevivetime;
  icon.userate = 1;
  icon.exclusiveuse = 0;
  icon.exclusiveclaim = 1;
  icon.skiptouching = 1;
  icon.skipminimapids = 1;
  icon.useweapon = makeweapon(level.var_99884af80074e803 ?? "teammate_revive_stim_mp");
  icon.var_6cb27191eb565540 = 14400;
  victim player::function_872ddf4ab418a5d5("ping_me_kbm", "ping", &function_d5e3657ee5475ef3, icon, ["trigger_removed"], "kbm_only", 2);
  victim player::function_872ddf4ab418a5d5("ping_me_gamepad", "actionslot 1", &function_d5e3657ee5475ef3, icon, ["trigger_removed"], "gamepad_only", 2);
  icon utility::scriptable_setparententity(victim, (0, 0, 20));
  icon gameobjects::setusetime(level.teamrevivetime);
  icon function_24fb1eed70f2d08f(victim.team, function_d3bd4c1c29588c90());
  icon.onbeginuse = &revivetriggerholdonusebegin;
  icon.onuse = &revivetriggerholdonuse;
  icon.onenduse = &revivetriggerholdonuseend;
  icon.cantuse = &revivetriggeroncantuse;
  icon.var_6cb27191eb565540 = 65536;

  if(isDefined(attacker)) {
    icon.attacker = attacker;
    icon.attackerteam = attacker.team;
  }

  level.revivetriggers[victim.guid] = icon;
  level.laststandreviveents[icon.index] = icon;
  victim.forcespawnorigin = reviveorg;
  victim.forcespawnangles = victim.angles;
  victim thread revivetriggerteamupdater(icon);
  victim thread revivetriggerspectateteamupdater(icon);
  victim thread function_90d6615caeba1c60(icon);

  if(victim.teamrevivetimeout) {
    victim thread revivetimeoutthink(timeleft);
  }

  victim player::setbeingrevivedinternal(0);

  if(level.numlifelimited) {
    victim.statusicon = "hud_status_revive_wh";
  }

  params = {
    #icon: icon
  };
  victim callback::callback(#"hash_874cbc15ae14d7c9", params);

  victim thread selfrevive();
}

function private function_d5e3657ee5475ef3(icon) {
  if(!isDefined(self.var_dee31dc690918fe0)) {
    self.var_dee31dc690918fe0 = calloutmarkerping::function_5d7b7302e94b97c2(icon.objidnum, icon.origin);
    return;
  }

  calloutmarkerping::function_7c0ee9d4b604e6d6(self.var_dee31dc690918fe0);
  self.var_dee31dc690918fe0 = undefined;
}

function function_349627f9ac591a28(deadplayer, otherplayer) {
  return deadplayer.team === otherplayer.team;
}

function canrevive(deadplayer, otherplayer) {
  func = deadplayer.var_a5c4b184cb3f4e67 ?? &function_349627f9ac591a28;
  return [[func]](deadplayer, otherplayer);
}

function private function_24fb1eed70f2d08f(team, limitedrevives, var_c369ce114b2d3a7d) {
  if(!isDefined(self)) {
    return;
  }

  self.ownerteam = team;

  if(level.var_7fe4ad01224b8c00 && squad_utility::issquadmode() && isDefined(self.objidnum)) {
    objidpoolmanager::objective_playermask_hidefromall(self.objidnum);
  }

  var_a5c4b184cb3f4e67 = self.victim.var_a5c4b184cb3f4e67 ?? &function_349627f9ac591a28;

  foreach(player in level.players) {
    if([[var_a5c4b184cb3f4e67]](self.victim, player)) {
      if(level.var_7fe4ad01224b8c00 && squad_utility::issquadmode()) {
        if(squad_utility::function_6a77a8d0f8eb25b5(self.victim, player)) {
          if(isDefined(self.objidnum)) {
            objidpoolmanager::objective_playermask_addshowplayer(self.objidnum, player);
          }

          self enablescriptablepartplayeruse("cyber_revive_icon", player);
          self disablescriptablepartplayeruse("cyber_revive_icon_enemy", player);
        } else {
          if(isDefined(self.objidnum)) {
            objidpoolmanager::objective_playermask_hidefrom(self.objidnum, player);
          }

          self disablescriptablepartplayeruse("cyber_revive_icon", player);
          self disablescriptablepartplayeruse("cyber_revive_icon_enemy", player);
        }
      } else if(player == var_c369ce114b2d3a7d) {
        thread function_8d308243dce05efd(var_c369ce114b2d3a7d);
      } else {
        if(isDefined(self.objidnum) && player.team == team) {
          if(squad_utility::function_6a77a8d0f8eb25b5(self.victim, player) || level.var_57e7ae44ad961329) {
            objidpoolmanager::objective_playermask_addshowplayer(self.objidnum, player);
          }
        }

        if(player.team == team) {
          self enablescriptablepartplayeruse("cyber_revive_icon", player);
          self disablescriptablepartplayeruse("cyber_revive_icon_enemy", player);
        } else {
          self disablescriptablepartplayeruse("cyber_revive_icon", player);
          self enablescriptablepartplayeruse("cyber_revive_icon_enemy", player);
        }
      }

      continue;
    }

    if(isDefined(self.objidnum)) {
      objidpoolmanager::objective_playermask_hidefrom(self.objidnum, player);
    }

    self disablescriptablepartplayeruse("cyber_revive_icon", player);
    self disablescriptablepartplayeruse("cyber_revive_icon_enemy", player);
  }
}

function private function_8d308243dce05efd(player) {
  if(!(isDefined(player) && isDefined(self) && isDefined(self.deadplayer))) {
    return;
  }

  self.deadplayer endon(#"trigger_removed");
  self endon(#"death");
  level endon(#"game_ended");

  if(isDefined(self.objidnum)) {
    objidpoolmanager::objective_playermask_hidefrom(self.objidnum, player);
  }

  self disablescriptablepartplayeruse("cyber_revive_icon", player);
  self disablescriptablepartplayeruse("cyber_revive_icon_enemy", player);
  wait getdvarfloat(@ "hash_5562e729a78adfc4", 0.5);

  if(!(isDefined(player) && isDefined(self) && isDefined(self.deadplayer))) {
    return;
  }

  if(isDefined(self.objidnum) && player.team == self.ownerteam) {
    objidpoolmanager::objective_playermask_addshowplayer(self.objidnum, player);
  }

  if(player.team == self.ownerteam) {
    self enablescriptablepartplayeruse("cyber_revive_icon", player);
    self disablescriptablepartplayeruse("cyber_revive_icon_enemy", player);
    return;
  }

  self disablescriptablepartplayeruse("cyber_revive_icon", player);
  self enablescriptablepartplayeruse("cyber_revive_icon_enemy", player);
}

function private revivetimeoutthink(timeleft) {
  if(timeleft == 0) {
    return;
  }

  self endon(#"death_or_disconnect");
  self endon(#"trigger_removed");
  self endon(#"spawned");
  self endon(#"team_eliminated");
  level endon(#"game_ended");
  overlord::playevent("squad_revive", teams::getsquadmates(self.team, self.sessionsquadid, 1));

  while(true) {
    waitframe();
    timeleftmax = timeleft;

    if(!player::getbeingrevivedinternal()) {
      timeleft -= level.framedurationseconds;
      self.timelefttospawnaction = timeleft;
      self setclientomnvar("ui_securing_progress", min(timeleft / timeleftmax, 0.01));
      self setclientomnvar("ui_securing", 0);
    }

    if(level.teamdata[self.team]["aliveCount"] > 0) {
      time = int(gettime() + timeleft * 1000);
      lower_message::setlowermessageomnvar("spawn_revive_wait", time);
      function_2e892fdf523b3656(self, self.team, time);
    }

    if(self.eliminated) {
      thread removetrigger(self.guid, 1);
      self.timelefttospawnaction = 0;
      return;
    }

    if(timeleft <= level.framedurationseconds) {
      thread removetrigger(self.guid, 1, 1);

      if(game_utility::getgametype() == "arm" || game_utility::getgametype() == "conflict" || isbrgamemode() && level.var_a629e0989043efd8) {
        lower_message::setlowermessageomnvar("player_eliminated");
        thread playerlogic::removespawnmessageshortly(3);
      } else {
        lower_message::setlowermessageomnvar("spawn_next_round");
        thread playerlogic::removespawnmessageshortly(3);
      }

      self.timelefttospawnaction = 0;
      break;
    }

    if(self.beingrallyrespawned) {
      thread removetrigger(self.guid, 1);
      lower_message::setlowermessageomnvar("clear_lower_msg");
      break;
    }
  }

  overlord::playevent("squad_mate_eliminated", teams::getsquadmates(self.team, self.sessionsquadid, 1));
}

function private function_2e892fdf523b3656(player, team, time, squadmemberindex) {
  if(isDefined(team) && player.sessionuimemberindex > -1 && player.sessionuimemberindex < squads::function_bbd7c5f24d46f0c4()) {
    foreach(teammember in level.teamdata[team]["players"]) {
      teammember setclientomnvar("ui_cyber_revive_timeout_squad_index_" + player.sessionuimemberindex, time);
    }
  }
}

function function_e0b166703b9fff08(var_5a675fd60cf44fab) {
  if(!isDefined(level.revivetriggers)) {
    return;
  }

  foreach(guid, trigger in level.revivetriggers) {
    if(isDefined(trigger)) {
      if(isDefined(var_5a675fd60cf44fab)) {
        if(arraycontains(var_5a675fd60cf44fab, trigger.ownerteam)) {
          trigger.victim removetrigger(guid);
        }

        continue;
      }

      trigger.victim removetrigger(guid);
    }
  }

  level.revivetriggers = undefined;
}

function removetrigger(guid, notifyattacker, var_28bec7282789e464, team = self.team, squadmemberindex) {
  if(isDefined(self.statusicon)) {
    self.statusicon = "";
  }

  function_2e892fdf523b3656(self, team, 0, squadmemberindex);
  self.revivetriggeravailable = undefined;
  self notify(#"trigger_removed");

  if(isDefined(guid) && isDefined(level.revivetriggers[guid])) {
    scriptable = level.revivetriggers[guid];

    if(isDefined(scriptable.objidnum)) {
      objidpoolmanager::returnobjectiveid(scriptable.objidnum);
    }

    if(isDefined(scriptable.reviver)) {
      scriptable notify(#"disabled");
      waitframe();
    }

    level.revivetriggers[guid] = undefined;
    level.laststandreviveents[scriptable.index] = undefined;
    scriptable notify(#"death");
    scriptable freescriptable();

    if(isDefined(var_28bec7282789e464)) {
      self.forcespawnorigin = undefined;
      self.forcespawnangles = undefined;
    }
  }

  callback::callback(#"hash_b3506c95e28fc6c9");
}

function relocatetrigger(pos) {
  org = pos + (0, 0, 5);
  icon = level.revivetriggers[self.guid];
  icon.destination = org;
  icon.curorigin = org;
  icon.origin = org;
  self.forcespawnorigin = org;
}

function private function_90d6615caeba1c60(icon) {
  level endon(#"game_ended");
  self endon(#"trigger_removed");
  icon endon(#"death");
  team = self.team;

  while(true) {
    utility::waittill_any("joined_team", "refresh_revives");

    if(!isDefined(icon)) {
      return;
    }

    icon function_24fb1eed70f2d08f(team, function_d3bd4c1c29588c90());
  }
}

function private revivetriggerteamupdater(revivetrigger) {
  level endon(#"game_ended");
  self endon(#"trigger_removed");
  revivetrigger endon(#"death");
  team = self.team;
  squadmemberindex = self.sessionuimemberindex;
  guid = self.guid;

  while(true) {
    utility::waittill_any("disconnect", "spawned");
    thread removetrigger(guid, 1, 1, team, squadmemberindex);
  }
}

function private revivetriggerspectateteamupdater(revivetrigger) {
  level endon(#"game_ended");
  self endon(#"trigger_removed");
  revivetrigger endon(#"death");

  while(true) {
    self waittill(#"joined_spectators");

    if(self.team == "spectator") {
      thread removetrigger(self.guid, 1, 1);
    }
  }
}

function private onrevivepickupevent(event, victim) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  while(!isDefined(self.pers)) {
    waitframe();
  }

  points = rank::getscoreinfovalue(event);

  if(isDefined(victim) && victim.suicidespawndelay) {
    points = 0;
  }

  if(isDefined(victim) && self.team == victim.team) {
    thread points::doscoreevent(event, undefined, points);
  }
}

function private lifelimitedallyonuse(player) {
  if(isDefined(level.var_3df1794b22c65c8a)) {
    level thread[[level.var_3df1794b22c65c8a]](player);
  } else if(isDefined(player.pers["rescues"])) {
    player.pers["rescues"]++;
    player persistence::statsetchild("round", "rescues", player.pers["rescues"]);

    switch (game_utility::getgametype()) {
      case #"hash_53825b446469ac4c":
      case #"hash_eb5e5f470e0c1dc2":
      case #"hash_fa37b7f6bd6f6cbf":
        player stats::setextrascore1(player.pers["rescues"], "rescues");
        break;
    }
  }

  skipplayers = [];
  skipplayers[skipplayers.size] = self.victim;

  if(isDefined(self.victim)) {
    self.victim thread rank::scoreeventpopup(#"revived");
    self.victim dialog::leaderdialogonplayer("revived");

    if(!level.gameended) {
      self.victim player::_freezecontrols(0, undefined, "teamRevive");

      if(self.laststanding) {
        if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
          if(isDefined(self.leaderboarddata["clutchRevives"])) {
            self.leaderboarddata["clutchRevives"] = self.leaderboarddata["clutchRevives"] + 1;
          }

          if(isDefined(level.leaderboardfunc["clutchRevives"])) {
            [[level.leaderboardfunc["clutchRevives"]]](self, 1);
          }

          assert(isint(1) || isfloat(1), "<dev string:x24>");

          if(isDefined(self.pers["clutchRevives"])) {
            self.pers["clutchRevives"] = self.pers["clutchRevives"] + 1;
          }
        }
      }

      finishrevive(self.victim);
    }

    self.victim.revivetriggeravailable = undefined;
    self.victim.statusicon = "";
  }

  var_6cdf8e20abcf664b = level.var_c1ccd70f708422ff ?? #"reviver";
  player thread onrevivepickupevent(var_6cdf8e20abcf664b, self.victim);

  if(!isDefined(player.rescuedplayers)) {
    player.rescuedplayers = [];
  }

  player.rescuedplayers[self.victim.guid] = 1;
  events::revivedplayer(player, self.victim);
  self.victim killstreaks::function_4b223c4d7427bbfd();
  self.victim callback::callback(#"hash_afe709e7ef02dc80", {
    #reviver: player
  });

  if(isDefined(self.deadplayer)) {
    self.victim.var_122958d6fecd1e00 = undefined;
  }
}

function private finishrevive(player) {
  level.var_95ef88532b685117 = getdvarint(@ "hash_aa7dbb144027705f", 0) == 1;

  if(level.var_95ef88532b685117 && player super_stimpistol::function_b72d883872f352c4()) {
    player thread laststand::enter();
    return;
  }

  player player::setbeingrevivedinternal(0);
  player thread respawn();
}

function private lifelimitedenemyonuse(player) {
  if(isDefined(self.victim)) {
    self.victim thread hud_message::showsplash("sr_eliminated");
  }

  skipplayers = [];
  skipplayers[skipplayers.size] = self.victim;
  hud_message::notifyteam("sr_ally_eliminated", "sr_enemy_eliminated", self.victim.team, skipplayers);

  if(isDefined(self.victim)) {
    if(!level.gameended) {
      self.victim lower_message::setlowermessageomnvar("spawn_next_round");
      self.victim thread playerlogic::removespawnmessageshortly(3);
    }

    self.victim.revivetriggeravailable = undefined;
    self.victim.statusicon = "hud_status_dead";
  }

  if(isDefined(self.attacker) && self.attacker != player) {
    self.attacker thread onrevivepickupevent(#"kill_confirmed");
  }

  player thread onrevivepickupevent(#"kill_confirmed");
  player dialog::leaderdialogonplayer("kill_confirmed");
}

function respawn() {
  callback::callback(#"hash_a99ec23265172e7b", {});

  if(isDefined(level.var_b0c9362b57570972)) {
    self[[level.var_b0c9362b57570972]]();
    return;
  }

  self.alreadyaddedtoalivecount = 1;
  playerlogic::incrementalivecount(self.team, 1, "teamrevive");
  thread playerlogic::waittillcanspawnclient(1);
}

function revivetriggerholdonuse(player) {
  if(isDefined(player.owner)) {
    player = player.owner;
  }

  if(player.pers["team"] == self.ownerteam || self.var_a2940755dad79c43 || self.victim.var_a2940755dad79c43) {
    if(isDefined(self.victim) && isDefined(self.victim.body) && !self.victim.liveragdoll) {
      self.victim.body delete();
    }

    if(getxhash(game_utility::getgametype()) == #"ko") {
      self.victim playsoundtoteam("jup_shared_team_revived", player.team);
    }

    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
      if(isDefined(player.leaderboarddata["denied"])) {
        player.leaderboarddata["denied"] = player.leaderboarddata["denied"] + 1;
      }

      if(isDefined(level.leaderboardfunc["denied"])) {
        [[level.leaderboardfunc["denied"]]](player, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:x24>");

      if(isDefined(player.pers["denied"])) {
        player.pers["denied"] = player.pers["denied"] + 1;
      }
    }

    player persistence::statsetchild("round", "denied", player.pers["denied"]);
    lifelimitedallyonuse(player);
  } else if(level.numlifelimited) {
    lifelimitedenemyonuse(player);
    player lower_message::setlowermessageomnvar("spawn_next_round");
  }

  self.victim thread laststand::function_cff5610aef553b5e();
  challenges::function_680ad335e620f62c(player, self.victim);
  player setclientomnvar("ui_securing", 0);
  player setclientomnvar("ui_securing_progress", 0.01);
  player.ui_securing = undefined;
  self.victim thread removetrigger(self.victim.guid);
}

function private function_b27046b72dfedae6(instance, part, state, player, bautouse, usestring) {
  if(!isDefined(instance.deadplayer)) {
    return;
  }

  result = function_6036ecefbef406f8(instance, part, state, player, bautouse, usestring, 1);

  if(result == 1 || result == 2) {
    instance.deadplayer.var_122958d6fecd1e00 = 1;
  }
}

function function_6036ecefbef406f8(instance, part, state, player, bautouse, usestring, var_33b7e0ff93f603b9) {
  if(!(isDefined(instance) && isDefined(instance.deadplayer) && isDefined(player))) {
    return 0;
  }

  if(!player isonground()) {
    if(!(instance.var_47c6dbcf301dc9fe && player isswimming())) {
      return 0;
    }
  }

  if(player isdiving()) {
    return 0;
  }

  if(!trace::ray_trace_detail_passed(player getEye(), instance.origin, [player, instance.deadplayer], trace::create_contents(1, 0, 0, 0, 0, 1))) {
    player hud_message::showerrormessage(%"mp/revive_blocked");
    return 0;
  }

  instance.deadplayer.var_122958d6fecd1e00 = undefined;
  var_f044f2f1e4f710f = player getcurrentweapon().basenamehash == level.var_19a48e23e837ab98;

  if(var_f044f2f1e4f710f && player isswitchingweapon()) {
    while(var_f044f2f1e4f710f && player isswitchingweapon() && (player useButtonPressed(1) || player.toggleuse || player.var_a23b8d33c27291e9)) {
      waitframe();
      var_f044f2f1e4f710f = player getcurrentweapon().basenamehash == level.var_19a48e23e837ab98;
    }

    if(!player isonground()) {
      if(!(instance.var_47c6dbcf301dc9fe && player isswimming())) {
        return 0;
      }
    }

    if(player isdiving()) {
      return 0;
    }

    if(!player useButtonPressed(1) && !player.toggleuse && !player.var_a23b8d33c27291e9) {
      return 0;
    }
  }

  if(var_f044f2f1e4f710f) {
    if(!player utility::callsharedfunc(#"hash_f83d1f091b9a1e8e", #"hash_c6d5e8291138d06f", instance.deadplayer)) {
      return 0;
    }

    instance revivetriggerholdonuse(player);
    return 2;
  }

  player laststand::function_337aa8851af4f236(instance.deadplayer);
  instance.id = var_33b7e0ff93f603b9 ? "plea_for_help_reviving" : "laststand_reviver";
  instance thread gameobjects::useholdloop(player);
  return 1;
}

function revivetriggerholdonusebegin(player, ignoreallows) {
  thread team_revive_sfx(player);
  deadplayer = self.deadplayer;

  if(!deadplayer super_stimpistol::function_b72d883872f352c4()) {
    player thread function_9aa67ac84cd92dc7(deadplayer.origin);
  }

  if(function_aa67f4bb9b1d977b()) {
    level.var_845945cc634336e8[deadplayer.team]++;

    if(deadplayer.team == "allies") {
      setomnvar("ui_num_reviving_allies", level.var_845945cc634336e8[deadplayer.team]);
    } else if(deadplayer.team == "axis") {
      setomnvar("ui_num_reviving_axis", level.var_845945cc634336e8[deadplayer.team]);
    }

    var_fab64ccfab4ae403 = game_utility_mp::function_4b15b7eb1dc364e7(deadplayer.team);

    foreach(participant in var_fab64ccfab4ae403) {
      participant setclientomnvar("ui_num_reviving_friendly", level.var_845945cc634336e8[participant.team]);
      enemyteam = team_utility::getotherteam(participant.team);

      if(isDefined(enemyteam)) {
        participant setclientomnvar("ui_num_reviving_enemy", level.var_845945cc634336e8[enemyteam]);
      }
    }
  }

  if(isDefined(player.perks["specialty_medic"])) {
    self.usetime *= 0.5;
  } else if(isDefined(player.perks["specialty_25_percent_faster_revive"])) {
    self.usetime *= 0.75;
  }

  self setscriptablepartstate("cyber_revive_icon", "unusable");
  self setscriptablepartstate("cyber_revive_icon_enemy", "unusable");
  deadplayer.reviver = player;
  self.reviver = player;
  deadplayer player::setbeingrevivedinternal(1);
  var_a60a58ea35324099 = deadplayer super_stimpistol::function_b72d883872f352c4();
  self.reviver setlaststandreviving(1, var_a60a58ea35324099);
  level thread battlechatter_mp::trysaylocalsound(player, #"bc_status_action_reviving");

  if(!ignoreallows && !var_a60a58ea35324099) {
    player thread allowedwhilereviving(0);
  }

  deadplayer player::printspawnmessage("teamrevive::reviveTriggerHoldOnUseBegin() Killcam SKIPPED");
  deadplayer notify(#"abort_killcam");
  deadplayer.cancelkillcam = 1;
  deadplayer player::_freezecontrols(1, undefined, "teamRevive");

  if(isDefined(self.objidnum)) {
    objidpoolmanager::update_objective_icon(self.objidnum, "hud_icon_cyber_reviving");
  }

  thread function_a1c91f51e303cf7f(deadplayer, player);
}

function private function_a1c91f51e303cf7f(deadplayer, reviver) {
  deadplayer endon(#"disconnect");
  cameradata = getrevivecameradata(deadplayer, reviver);
  camerapos = cameradata.origin;
  cameraang = cameradata.angles;
  deadplayer.forcespawnangles = (0, cameraang[1], 0);
  waitframe();
  deadplayer.forcespectatorclient = deadplayer getentitynumber();
  waitframe();
  cameraent = utility::spawn_model("tag_origin", camerapos, cameraang);
  deadplayer.revivecameraent = cameraent;
  deadplayer cameralinkTo(cameraent, "tag_origin", 1);

  if(!player::isreallyalive(deadplayer)) {
    deadplayer thread revivecamerapullin();
  }

  if(deadplayer.pers["useNVG"]) {
    deadplayer thread applynvgforrevive();
  }

  deadplayer thread runslamzoomonspawn();
}

function function_9aa67ac84cd92dc7(target) {
  if(!isPlayer(self) || !isDefined(target)) {
    return;
  }

  if(getdvarint(@ "hash_72771711644c3f78", 1) == 0 || level.gametypebundle.var_b5e815019d036f70 == 1) {
    return;
  }

  if(self isswimming()) {
    return;
  }

  if(isDefined(self.lerp_rig)) {
    self.lerp_rig delete();
  }

  startangles = self getplayerangles();
  newangles = vectortoangles(vectorNormalize(target - self getEye()));
  newangles *= (0, 1, 0);
  lerp_rig = spawn("script_model", self.origin);
  lerp_rig.angles = startangles * (0, 1, 1);
  lerp_rig setModel("tag_origin");
  lerp_rig rotateTo(newangles, 0.4, 0.05);
  lerp_rig thread function_3e50732800861b72(self);
  self.lerp_rig = lerp_rig;
  vectortotarget = target - self getEye();
  var_3ebdb87d5144e05d = (target - self getEye()) * (1, 1, 0);

  if(length(var_3ebdb87d5144e05d) == 0) {
    var_3ebdb87d5144e05d = (1, 1, 0);
  }

  var_3e7b55014ad4df54 = math::anglebetweenvectors(var_3ebdb87d5144e05d, vectortotarget);
  mover = self getmovingplatformparent();

  if(isDefined(mover)) {
    vehicle_occupancy::function_d95c5411816227d7(self, mover);
    lerp_rig linkTo(mover);
  }

  if(self isragdoll()) {
    self stopliveragdoll();
  }

  self playerlinktodelta(lerp_rig, "", 1, 30, 30, -1 * var_3e7b55014ad4df54 + 30, var_3e7b55014ad4df54 + 30, 0, 0, 0, 1, 0, 0.3, 0.3);

  if(isDefined(mover)) {
    thread function_1e52bf2ff0c3c4c5(mover);
  } else {
    thread function_3db1fc6283711522(target);
    thread function_6a85974e20d326c1();
  }

  thread function_b49d8b3bc56c767b();
}

function function_1e52bf2ff0c3c4c5(mover) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_915d820c032fdda2");
  contents = physics_createcontents(["physicscontents_item", "physicscontents_glass", "physicscontents_vehicle", "physicscontents_vehicleclip", "physicscontents_playerclip"]);

  while(isDefined(self) && isDefined(self.origin)) {
    ignore = [];

    if(isDefined(mover)) {
      ignore[ignore.size] = mover;
      parent = mover getlinkedparent();

      if(isDefined(parent)) {
        ignore[ignore.size] = parent;
        var_e4ddca2895d03fe0 = parent getlinkedchildren();

        if(isDefined(var_e4ddca2895d03fe0)) {
          ignore = arraycombineunique(ignore, var_e4ddca2895d03fe0);
        }
      }

      if(isDefined(mover.linked_model)) {
        ignore[ignore.size] = mover.linked_model;
      }

      ignore = arraycombineunique(ignore, mover getlinkedchildren());
    }

    if(!trace::player_trace_passed(self.origin, self.origin, (0, 0, 0), ignore, contents, 10)) {
      self.var_3ded14e19d81ef7e = 1;
      return;
    }

    waitframe();
  }
}

function function_6a85974e20d326c1() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_915d820c032fdda2");

  while(true) {
    self waittill(#"touch", vehicle);

    if(isDefined(vehicle) && vehicle vehicle::is_vehicle() && vehicle_collision::get_speed(vehicle) > 1 && vehicle::function_8266feb1ae1c46bd(vehicle, self)) {
      self.var_3ded14e19d81ef7e = 1;
      return;
    }
  }
}

function private function_b49d8b3bc56c767b() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_915d820c032fdda2");
  self waittill(#"hash_6241d0b28f4796eb");
  self.var_3ded14e19d81ef7e = 1;
}

function private function_3db1fc6283711522(target) {
  self endon(#"death");
  self endon(#"disconnect");
  self endon(#"hash_915d820c032fdda2");

  if(!getdvarint(@ "hash_4e3b17ea9fda1521", 1)) {
    return;
  }

  radius = 30;
  radiussq = radius * radius;

  while(isDefined(self.lerp_rig) && distance2dsquared(target, self.origin) > radiussq) {
    dir = vectornormalize2(target - self.origin);
    step = 3;
    nextpos = self.lerp_rig.origin + dir * step;
    halfsize = self getboundshalfsize();
    radius = halfsize[0];
    height = max(radius * 2, 2 * halfsize[2]);

    if(capsuletracepassed(nextpos + (0, 0, 1), radius, height, self, 0, 0)) {
      self.lerp_rig.origin = nextpos;
    }

    waitframe();
  }
}

function function_3e50732800861b72(player) {
  self endon(#"death");
  player waittill(#"disconnect");

  if(isDefined(self)) {
    self delete();
  }
}

function function_578cb5a940497b93() {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(self.lerp_rig)) {
    return;
  }

  if(getdvarint(@ "hash_72771711644c3f78", 1) == 0 || level.gametypebundle.var_b5e815019d036f70 == 1) {
    return;
  }

  self notify(#"hash_915d820c032fdda2");
  self unlink();
  player::_refreshfreezecontrols();
  mover = self.lerp_rig getlinkedparent();
  self.lerp_rig delete();
  vehicle_occupancy::function_1ad9f175c154a56e(self, mover);
}

function private team_revive_sfx(player) {
  if(!isDefined(player.revive_sfx)) {
    player.revive_sfx = spawn("script_origin", player.origin);
    player.revive_sfx.targetname = "team_revive_sfx";
    player.revive_sfx linkTo(player);
    player.revive_sfx playLoopSound("eqp_revive_use_lp");
    player utility::waittill_any("stop_revive_sfx", "enter_live_ragdoll", "death_or_disconnect");
    player.revive_sfx stoploopsound("eqp_revive_use_lp", 1);
    player.revive_sfx playSound("eqp_revive_use_end");
    player.revive_sfx delete();
  }
}

function revivetriggerholdonuseend(team, reviver, success, ignoreallows) {
  reviver notify(#"stop_revive_sfx");
  self.reviver setlaststandreviving(0);
  self.reviver = undefined;
  reviver function_578cb5a940497b93();

  if(reviver) {
    reviver.var_3ded14e19d81ef7e = undefined;
    reviver laststand::function_cced0113fddd8e8d(self.deadplayer);
  }

  if(self.deadplayer) {
    deadplayer = self.deadplayer;
    deadplayer.var_3ded14e19d81ef7e = undefined;

    if(function_aa67f4bb9b1d977b()) {
      level.var_845945cc634336e8[deadplayer.team]--;

      if(level.var_845945cc634336e8[deadplayer.team] < 0) {
        level.var_845945cc634336e8[deadplayer.team] = 0;
      }

      if(deadplayer.team == "allies") {
        setomnvar("ui_num_reviving_allies", level.var_845945cc634336e8[deadplayer.team]);
      } else if(deadplayer.team == "axis") {
        setomnvar("ui_num_reviving_axis", level.var_845945cc634336e8[deadplayer.team]);
      }

      var_fab64ccfab4ae403 = game_utility_mp::function_4b15b7eb1dc364e7(deadplayer.team);

      foreach(player in var_fab64ccfab4ae403) {
        player setclientomnvar("ui_num_reviving_friendly", level.var_845945cc634336e8[player.team]);
        enemyteam = team_utility::getotherteam(player.team);

        if(isDefined(enemyteam)) {
          player setclientomnvar("ui_num_reviving_enemy", level.var_845945cc634336e8[enemyteam]);
        }
      }
    }

    defaultusetime = self.defaultusetime;
    gameobjects::setusetime(defaultusetime);
    deadplayer.forcespectatorclient = -1;

    if(success) {
      if(!isDefined(deadplayer.revivecount)) {
        deadplayer.revivecount = 1;
      } else {
        deadplayer.revivecount++;
      }

      if(function_d3bd4c1c29588c90()) {
        deadplayer hud_message::showerrormessage(%"mp/num_revives_left", level.numrevives - deadplayer.revivecount);
      }

      healthvalue = int(getmatchrulesdata("commonOption", "teamReviveHealth"));
      overridehealth = dvars::getwatcheddvar("teamReviveHealth");
      healthvalue = overridehealth ?? healthvalue;
      analyticslog::logevent_playerhealed(deadplayer, healthvalue, reviver);

      if(isDefined(level.var_77124f00104ce287) && isbrgamemode()) {
        deadplayer thread[[level.var_77124f00104ce287]]();
      }

      deadplayer playsoundtoteam("npc_breath_revive", deadplayer.team, deadplayer, deadplayer);
      deadplayer clearsoundsubmix("iw9_mp_dmz_exfil_fadeout", 1);
      deadplayer thread function_5db3e34a4115ee3d();
      deadplayer setclientomnvar("ui_reviver_id", -1);
      deadplayer setclientomnvar("ui_securing", 0);

      if(quickprompt::function_a253620b369915ec() && reviver != deadplayer) {
        deadplayer thread quickprompt::function_b2ba1b35da6568d6(2);
      }
    } else {
      deadplayer player::setbeingrevivedinternal(0);
      self setscriptablepartstate("cyber_revive_icon", "usable");
      self setscriptablepartstate("cyber_revive_icon_enemy", "usable");
      function_24fb1eed70f2d08f(deadplayer.team, function_d3bd4c1c29588c90(), reviver);
      objidnum = self.objidnum;

      if(isDefined(objidnum)) {
        objidpoolmanager::objective_show_progress(objidnum, 0);
        objidpoolmanager::update_objective_icon(objidnum, "hud_icon_revive_cyber");
      }

      deadplayer player::_freezecontrols(0, undefined, "teamRevive");
      deadplayer player::updatesessionstate("spectator");

      if(isDefined(deadplayer.revivecameraent)) {
        deadplayer cameraunlink();
        deadplayer.revivecameraent delete();
      }

      if(isDefined(deadplayer.team) && deadplayer.team != "spectator") {
        deadplayer allowspectateteam(deadplayer.team, 1);

        foreach(entry in level.teamnamelist) {
          if(entry != deadplayer.team) {
            deadplayer allowspectateteam(entry, 0);
          }
        }

        if(reviver) {
          deadplayer spectateclientnum(reviver getentitynumber(), 1);
        }
      }
    }
  }

  if(!ignoreallows) {
    reviver thread allowedwhilereviving(1);
  }

  if(isPlayer(reviver)) {
    reviver setclientomnvar("ui_securing", 0);
    reviver setclientomnvar("ui_securing_progress", 0.01);
    reviver.ui_securing = undefined;
    reviver lower_message::setlowermessageomnvar("clear_lower_msg");
  }

  if(success) {
    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(reviver))) {
      if(isDefined(reviver.leaderboarddata["revives"])) {
        reviver.leaderboarddata["revives"] = reviver.leaderboarddata["revives"] + 1;
      }

      if(isDefined(level.leaderboardfunc["revives"])) {
        [[level.leaderboardfunc["revives"]]](reviver, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:x24>");

      if(isDefined(reviver.pers["revives"])) {
        reviver.pers["revives"] = reviver.pers["revives"] + 1;
      }
    }

    if(reviver.laststanding) {
      if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(reviver))) {
        if(isDefined(reviver.leaderboarddata["clutchRevives"])) {
          reviver.leaderboarddata["clutchRevives"] = reviver.leaderboarddata["clutchRevives"] + 1;
        }

        if(isDefined(level.leaderboardfunc["clutchRevives"])) {
          [[level.leaderboardfunc["clutchRevives"]]](reviver, 1);
        }

        assert(isint(1) || isfloat(1), "<dev string:x24>");

        if(isDefined(reviver.pers["clutchRevives"])) {
          reviver.pers["clutchRevives"] = reviver.pers["clutchRevives"] + 1;
        }
      }
    }

    reviver thread talking_gun::function_4fa73e5b1fa9defb(reviver);

    if(isDefined(self.deadplayer)) {
      self.deadplayer thread talking_gun::function_4fa7335b1fa9c6ca(self.deadplayer);
    }
  }
}

function private revivetriggeroncantuse(player) {
  player hud_message::showerrormessage(%"mp/player_already_being_revived");
}

function private getrevivecameradata(deadplayer, reviver) {
  promptpos = level.revivetriggers[deadplayer.guid].curorigin;

  if(isDefined(deadplayer) && isDefined(deadplayer.origin)) {
    promptpos = deadplayer.origin;
  }

  corpsepos = promptpos;
  fwd = vectorNormalize(reviver.origin - corpsepos);
  radius = 2;
  angstep = 30;
  maxsteps = 360 / angstep;
  failcount = 1;
  usepos = 1;
  cameradist = 200;
  baseang = generateaxisanglesfromforwardvector(fwd, (0, 0, 1));
  firstrun = 0;
  testvec = undefined;
  cameraposition = corpsepos;
  content = trace::create_contents(0, 1, 1, 1, 1, 1, 1, 0, 1, 0, 1);

  while(failcount < maxsteps) {
    if(firstrun) {
      firstrun = 0;
      testvec = anglesToForward(baseang);
    } else {
      testvec = anglesToForward(baseang + (0, (usepos ? angstep : angstep * -1) * failcount, 0));
      usepos = !usepos;

      if(usepos == 1) {
        failcount++;
      }
    }

    startpos = corpsepos + (0, 0, 12);
    endpos = corpsepos + testvec * cameradist + (0, 0, 100);
    ignorearray = [];
    ignorearray[0] = deadplayer;
    ignorearray[1] = reviver;
    trace = trace::sphere_trace(startpos, endpos, radius, ignorearray, content);
    finalpos = trace["position"];

    if(trace["fraction"] < 1) {
      finalpos += testvec * radius;
    }

    if(trace["fraction"] > 0.99) {
      cameraposition = finalpos;
      break;
    }
  }

  cameradata = spawnStruct();
  cameradata.origin = cameraposition;
  tocorpse = vectorNormalize(corpsepos - cameraposition);
  cameradata.angles = vectortoangles(tocorpse);
  return cameradata;
}

function private revivecamerapullin(cameraent) {
  initialpos = self.revivecameraent.origin + anglesToForward(self.revivecameraent.angles) * 3;
  var_851b5443f2678045 = self.revivecameraent.origin + anglesToForward(self.revivecameraent.angles) * 50;
  var_9c227a55d64616ce = trace::sphere_trace(initialpos, var_851b5443f2678045, 2, undefined)["position"];
  duration = level.revivetriggers[self.guid].usetime / 1000;
  self.revivecameraent moveTo(var_9c227a55d64616ce, duration, duration * 0.3, duration * 0.3);
}

function private applynvgforrevive() {
  self notify(#"hash_26516858971dc306");
  self endon(#"hash_26516858971dc306");
  wait 1;

  if(!isDefined(self)) {
    return;
  }

  self nightvisionviewon(1);
}

function private allowedwhilereviving(isallowed) {
  if(!isallowed) {
    val::set("reviving", "fire", 0);
    val::set("reviving", "melee", 0);
    val::set("reviving", "allow_jump", 0);
    val::set("reviving", "gesture", 0);
    val::set("reviving", "offhand_weapons", 0);
    val::set("reviving", "stance_change", 0);
    return;
  }

  val::reset_all("reviving");
}

function private function_5db3e34a4115ee3d() {
  self endon(#"death_or_disconnect");
  wait 0.15;
  self.deathsdoorsfx = 0;
  self playlocalsound(operator::isfemale() ? "Fem_breathing_better" : "breathing_better");
  self stoplocalsound("deaths_door_in");
  damage_effects::function_e8cba6f10a4635e9();
  self setentitysoundcontext("atmosphere", "");
  self enableplayerbreathsystem(1);
}

function private addtriggerdeathicon(icon, dyingplayer, team) {
  dyingplayer endon(#"spawned_player");
  dyingplayer endon(#"disconnect");

  if(!level.teambased) {
    return;
  }

  script::waittillslowprocessallowed();

  if(!isDefined(icon)) {
    return;
  }

  if(!(isDefined(self) && isDefined(dyingplayer))) {
    return;
  }

  if(getdvarint(@ "ui_hud_showdeathicons", 1) == 0) {
    return;
  }

  if(!isDefined(team) || team == "spectator") {
    return;
  }

  assert(team_utility::isgameplayteam(team));
  objid = icon objidpoolmanager::createobjective("hud_icon_revive_cyber");
  objidpoolmanager::update_objective_position(objid, icon.origin);
  objidpoolmanager::update_objective_state(objid, "current");
  objidpoolmanager::objective_playermask_hidefromall(objid);

  if(squad_utility::issquadmode()) {
    squadmembers = dyingplayer squad_utility::getsquadmembers(dyingplayer.team);

    foreach(player in squadmembers) {
      objidpoolmanager::objective_playermask_addshowplayer(objid, player);
    }
  } else {
    objidpoolmanager::objective_teammask_single(objid, team);
  }

  objidpoolmanager::function_586b631e7bbb592a(objid, 0);
  objidpoolmanager::objective_set_play_intro(objid, 0);
  objidpoolmanager::objective_set_play_outro(objid, 0);
  objidpoolmanager::objective_show_progress(objid, 0);
  objidpoolmanager::function_8aca17b6b24b886e(objid, 14);
  objective_sethideelevation(objid, 1);
  icon.objidnum = objid;
  objective_onentity(objid, self);
  objective_setzoffset(objid, 20);

  if(level.var_757ea7fb07fc1fb4 > 0) {
    objidpoolmanager::function_de3fb937d4f45f38(objid, level.var_757ea7fb07fc1fb4, level.var_2dbe33d9455ef2ed);
  }
}

function private runslamzoomonspawn() {
  self notify(#"hash_e21165429150c990");
  self endon(#"hash_e21165429150c990");
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(!player::isreallyalive(self)) {
    self waittill(#"spawned_player");
  }

  targetpos = self getEye();
  targetangles = self.angles;

  if(!isDefined(self)) {
    return;
  }

  if(isDefined(self.revivecameraent)) {
    self cameralinkTo(self.revivecameraent, "tag_origin", 1);
    self.revivecameraent moveTo(targetpos, 0.25, 0.1, 0.1);
    self.revivecameraent rotateTo(targetangles, 0.25, 0.1, 0.1);
  }

  wait 0.25;

  if(!isDefined(self)) {
    return;
  }

  self visionsetnakedforplayer("", 0.1);

  if(self.var_b4f3321870f4a286) {
    self setcamerathirdperson(1);
    self.var_b4f3321870f4a286 = undefined;
  }

  self cameraunlink();

  if(isDefined(self.revivecameraent)) {
    self.revivecameraent delete();
  }

  wait 0.5;

  if(!isDefined(self)) {
    return;
  }

  if(!quickprompt::function_a253620b369915ec()) {
    level thread battlechatter_mp::trysaylocalsound(self, #"bc_status_player_revived", 1.25);
  }
}

function hasrevivetrigger(player) {
  if(isDefined(player.guid) && isDefined(level.revivetriggers[player.guid])) {
    return true;
  }

  return false;
}

function private function_aa67f4bb9b1d977b() {
  return isDefined(level.gametypebundle) && level.gametypebundle.var_aa67f4bb9b1d977b;
}

function function_3d55f641f566733f() {
  if(!isDefined(level.revivetriggers)) {
    return;
  }

  foreach(revivetrigger in level.revivetriggers) {
    if(revivetrigger.owner.team != self.team) {
      continue;
    }

    if(revivetrigger.owner == self) {
      return revivetrigger;
    }
  }
}

function private selfrevive() {
  level endon(#"game_ended");
  self notify(#"hash_99e3bf9826109459");
  self endon(#"hash_99e3bf9826109459");
  self endon(#"disconnect");

  while(true) {
    if(hasrevivetrigger(self)) {
      break;
    }

    wait 1;
  }

  while(hasrevivetrigger(self)) {
    if(getdvarint(@ "hash_d475fd19488b5a6d", 0) == 1) {
      wait 1;
      spectatingplayer = self getspectatingplayer();

      foreach(player in level.players) {
        if(isDefined(spectatingplayer)) {
          if(player.team == self.team && isbot(player) && spectatingplayer == player) {
            player setOrigin(level.revivetriggers[self.guid].origin + (utility::cointoss() ? randomfloatrange(12, 24) : randomfloatrange(12, 24) * -1, utility::cointoss() ? randomfloatrange(12, 24) : randomfloatrange(12, 24) * -1, 18));
            self.reviver = player;
            wait 0.5;
            break;
          }

          continue;
        }

        if(player.team == self.team && isbot(player)) {
          player setOrigin(level.revivetriggers[self.guid].origin + (utility::cointoss() ? randomfloatrange(12, 24) : randomfloatrange(12, 24) * -1, utility::cointoss() ? randomfloatrange(12, 24) : randomfloatrange(12, 24) * -1, 18));
          self.reviver = player;
          wait 0.5;
          break;
        }
      }

      if(isDefined(self.reviver)) {
        presstime = level.revivetriggers[self.guid].usetime / 1000 + 1;
        self.reviver botpressbutton("<dev string:x4a>", presstime);
        wait presstime + 0.5;

        if(isDefined(level.revivetriggers[self.guid])) {
          self.reviver botpressbutton("<dev string:x4a>", presstime);
        }

        setdevdvar(@ "hash_d475fd19488b5a6d", 0);
        break;
      }
    } else if(getdvarint(@ "hash_d475fd19488b5a6d", 0) == 2) {
      foreach(player in level.players) {
        if(player ishost() && isDefined(level.revivetriggers[player.guid])) {
          level.revivetriggers[player.guid] revivetriggerholdonuse(player);
          setdevdvar(@ "hash_d475fd19488b5a6d", 0);
          break;
        }
      }
    }

    wait 1;
  }
}

function private function_b8f447eddafee930() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  while(true) {
    if(getdvarint(@ "hash_5265ad42b410556f", 0) == 1) {
      foreach(revivetrigger in level.revivetriggers) {
        foreach(player in level.players) {
          if(isbot(player) && isalive(player) && player.team == revivetrigger.ownerteam) {
            forward = anglesToForward(player.angles);
            finalposition = utility::drop_to_ground(revivetrigger.deadplayer.origin) - forward * 60;
            player setOrigin(finalposition);
            player botlookatpoint(utility::drop_to_ground(revivetrigger.deadplayer.origin), 10, "<dev string:x4e>");
            player botsetflag("<dev string:x5c>", 1);
            player botsetflag("<dev string:x6d>", 1);
            reviver = player;
            break;
          }
        }

        wait 1;

        if(isDefined(reviver)) {
          reviver.var_a23b8d33c27291e9 = 1;
          function_6036ecefbef406f8(revivetrigger, undefined, undefined, reviver);
          reviver botsetflag("<dev string:x6d>", 0);
        }
      }

      setdevdvar(@ "hash_5265ad42b410556f", 0);
    }

    wait 1;
  }
}

# /