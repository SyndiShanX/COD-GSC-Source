/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_53d999e26576a580.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\talking_gun.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_3c8ea7f78632414c;
#using script_3ceee332bf1eaf4b;
#using script_400030cfadc03f31;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\mp\br\gametypes\br_quest_util.gsc;
#using scripts\mp\br\gametypes\br_analytics.gsc;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\challenges;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;

#namespace namespace_5c4d20478f7c27fb;

function function_4e9e312232df58ab(ref) {
  players = self.playerparticipants;

  foreach(player in players) {
    player function_e8ab3983ca03f37b(ref);
  }
}

function function_eb1ba17bd8151ce6() {
  players = self.playerparticipants;

  foreach(player in players) {
    player function_9f77cccca136d836();
  }
}

function function_e8ab3983ca03f37b(ref) {
  assert(isPlayer(self));
  index = level.var_24ce2fa3f4e798ce.var_cbd7f4e8feb34f18[ref];

  if(isDefined(index)) {
    self setclientomnvar("ui_br_objective_index", index);
  }
}

function function_9f77cccca136d836() {
  assert(isPlayer(self));
  self setclientomnvar("ui_br_objective_index", 0);
}

function function_951f899c3ca23364(value, value2) {
  players = self.playerparticipants;

  foreach(player in players) {
    player function_525a0dd5ce55a274(value, value2);
  }
}

function function_525a0dd5ce55a274(value, value2) {
  assert(isPlayer(self));
  self setclientomnvar("ui_br_objective_param", value);

  if(isDefined(value2)) {
    assert(isDefined(value), "<dev string:x24>");
    self setclientomnvar("ui_br_objective_extraParam", value2);
  }
}

function function_87a015bf03f9d1f6(objectiveidnum) {
  players = self.playerparticipants;

  foreach(player in players) {
    if(!filtercondition_isdead(player) && !filtercondition_ingulag(player)) {
      objective_addclienttomask(objectiveidnum, player);
    }
  }
}

function function_2a1bc1efcfd981da(splash_key, params, splashlistoverride) {
  assert(isDefined(splash_key), "<dev string:x66>");
  players = self.playerparticipants;
  displaysplashtoplayers(players, splash_key, params, splashlistoverride);
}

function displaysplashtoplayers(players, splash_key, params, splashlistoverride) {
  assert(isDefined(splash_key), "<dev string:xa1>");

  if(isDefined(level.br_ending)) {
    return;
  }

  foreach(player in players) {
    if(isbot(player)) {
      continue;
    }

    if(filtercondition_ingulag(player)) {
      continue;
    }

    if(isDefined(params)) {
      if(isDefined(params.excludedplayers)) {
        if(arraycontains(params.excludedplayers, player)) {
          continue;
        }
      }
    }

    displayplayersplash(player, splash_key, params, splashlistoverride);
  }
}

function displayplayersplash(player, splash_key, params, splashlistoverride) {
  assert(isDefined(splash_key), "<dev string:xd3>" + player.name);

  if(isDefined(params) && isDefined(params.packedbits)) {
    player thread hud_message::showsplash(splash_key, params.packedbits, undefined, undefined, undefined, splashlistoverride);
    return;
  }

  if(isDefined(params) && isDefined(params.intvar)) {
    player thread hud_message::showsplash(splash_key, params.intvar, undefined, undefined, undefined, splashlistoverride);
    return;
  }

  if(isDefined(params) && isDefined(params.playerforplayercard)) {
    player thread hud_message::showsplash(splash_key, undefined, params.playerforplayercard, undefined, undefined, splashlistoverride);
    return;
  }

  player thread hud_message::showsplash(splash_key, undefined, undefined, undefined, undefined, splashlistoverride);
}

function function_479a733299fbbd24(state, missionref, player_ref = self.var_ca369031b554da2f) {
  players = self.playerparticipants;
  var_39520877e3384490 = level.var_24ce2fa3f4e798ce.var_cbd7f4e8feb34f18[missionref];

  if(!isDefined(var_39520877e3384490)) {
    return;
  }

  foreach(player in players) {
    player function_6c425c5fbea68743(player_ref, state, var_39520877e3384490);
  }
}

function private function_6c425c5fbea68743(player_ref, state, var_39520877e3384490) {
  player = player_ref getentitynumber();

  if(!isDefined(state)) {
    state = 0;
  }

  if(!isDefined(player)) {
    player = 0;
  }

  if(!isDefined(var_39520877e3384490)) {
    var_39520877e3384490 = 0;
  }

  value = 0;
  value = var_39520877e3384490 << 12 | player << 4 | state;
  self setclientomnvar("ui_br_expanded_obit_message", value);
}

function function_f255dbc3d969ce02(var_6178022a28917e8, var_35c89d4651d37b38) {
  level endon(#"game_ended");
  eventduration = var_6178022a28917e8;
  self.eventendtime = gettime() + eventduration * 1000;
  setomnvar("ui_publicevent_timer_type", var_35c89d4651d37b38);
  setomnvar("ui_publicevent_timer", self.eventendtime);
  setomnvar("ui_minimap_pulse", 1);
  wait var_6178022a28917e8;
  function_f24cad5d113f4f52();
}

function function_f24cad5d113f4f52() {
  setomnvar("ui_minimap_pulse", 0);
  setomnvar("ui_publicevent_timer_type", 0);
}

function function_3fbbc67df36be7bb(time, animbuffer = 0) {
  self.totaltime = time + animbuffer;
  players = self.playerparticipants;

  foreach(player in players) {
    player setclientomnvar("ui_br_objective_duration_time", self.totaltime * 1000);
  }

  self.missionstarttime = gettime();
  self.missiontime = self.missionstarttime + self.totaltime * 1000;
  function_a21d0af31443edfc();
}

function function_3a67c27d33cb206c(time) {
  self.missiontime += time * 1000;
  currenttime = gettime();
  elapsed = currenttime - self.missionstarttime;
  newtime = self.totaltime * 1000 - elapsed + time * 1000;
  players = self.playerparticipants;

  foreach(player in players) {
    player setclientomnvar("ui_br_objective_duration_time", newtime);
  }

  function_a21d0af31443edfc();
}

function function_cf8dc263065eabc9(time) {
  if(self.missiontime - gettime() <= 1000) {
    return;
  }

  if(self.missiontime - gettime() - time * 1000 <= 0) {
    self.missiontime = gettime() + 1000;
  } else {
    self.missiontime -= time * 1000;
  }

  function_a21d0af31443edfc();
}

function function_a21d0af31443edfc() {
  players = self.playerparticipants;

  foreach(player in players) {
    player setclientomnvar("ui_br_objective_countdown_timer", self.missiontime);
  }

  thread function_ba413f6e6e9fa43f();
}

function private function_ba413f6e6e9fa43f() {
  self notify(#"hash_712bc7b5bc2fdeb7");
  self endon(#"game_ended");
  self endon(#"hash_712bc7b5bc2fdeb7");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  waittime = (self.missiontime - gettime()) / 1000;

  if(waittime < 0) {
    self.missiontime = gettime() + 1000;
    waittime = (self.missiontime - gettime()) / 1000;
  }

  if(waittime > 0) {
    wait waittime;
  }

  function_2e7f4d3e5e1e3921(self, "BRTimerExpired");
}

function function_f8419d4926b6e433(tablet) {
  if(!(isDefined(tablet) && isDefined(tablet.type))) {
    return;
  }

  tablet setscriptablepartstate(tablet.type, "visible");
  level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675[level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675.size] = tablet;
  tablet function_b33edaa05b154b90(1);
  ref = tablet.associatedactivityinstance.varianttag;
  level callback::callback(#"hash_647c235e4e300eb1", {
    #ref: ref, #tablet: tablet
  });
}

function function_6bffa5b640e96072(tablet) {
  if(!(isDefined(tablet) && isDefined(tablet.type))) {
    return;
  }

  level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675 = arrayremove(level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675, tablet);
  tablet function_b33edaa05b154b90(0);
  tablet notify(#"hash_f76e8f0decafb0e4");
  ref = tablet.associatedactivityinstance.varianttag;
  level callback::callback(#"hash_8e122b28ddf02a0", {
    #ref: ref, #tablet: tablet
  });
  pickups::loothide(tablet);
}

function function_b33edaa05b154b90(var_30a628ba295efa7c) {
  activityinstance = self.var_edc89ff04fe6a343.activityinstance;

  if(!activity_instance_common::isactivityinstance(activityinstance)) {
    return;
  }

  if(var_30a628ba295efa7c) {
    activity_common::function_d630366b03a83c40(activityinstance);
    return;
  }

  activity_common::function_15af4039c83423a6(activityinstance);
}

function function_68f2ccbc07be54d(dist, var_e33007e788481556 = level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675, activitytype) {
  if(!isarray(var_e33007e788481556)) {
    return;
  }

  var_e33007e788481556 = sortbydistancecullbyradius(var_e33007e788481556, self.origin, dist);

  foreach(tablet in var_e33007e788481556) {
    if(tablet == self) {
      continue;
    }

    if(activitytype && activitytype != activity_instance_common::getactivitytype(tablet.var_edc89ff04fe6a343.activityinstance)) {
      continue;
    }

    return tablet;
  }
}

function function_62fbf778fbab9c2b(dist2d, var_e33007e788481556, activitytype) {
  if(!isDefined(dist2d) || dist2d <= 0) {
    return;
  }

  if(!isDefined(var_e33007e788481556)) {
    var_e33007e788481556 = level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675;
  }

  if(!isarray(var_e33007e788481556)) {
    return;
  }

  dist2dsquared = dist2d * dist2d;

  foreach(tablet in var_e33007e788481556) {
    if(tablet == self) {
      continue;
    }

    if(activitytype && activitytype != activity_instance_common::getactivitytype(tablet.var_edc89ff04fe6a343.activityinstance)) {
      continue;
    }

    if(distance2dsquared(self.origin, tablet.origin) <= dist2dsquared) {
      return tablet;
    }
  }
}

function function_1ae755867d59c68(dist, var_e33007e788481556) {
  nearbytablet = function_68f2ccbc07be54d(dist, var_e33007e788481556);
  return isDefined(nearbytablet);
}

function function_34071c53dfc789e6(dist) {
  nearbytablet = function_68f2ccbc07be54d(dist, level.var_24ce2fa3f4e798ce.activetablets);
  return isDefined(nearbytablet);
}

function function_ca55fe718632b570(type, nocircle) {
  if(nocircle) {
    if(type.mincircle <= 0) {
      return 1;
    } else {
      return 0;
    }
  }

  if(level.br_circle.circleindex < type.mincircle) {
    return 0;
  }

  if(level.br_circle.circleindex > type.maxcircle && type.maxcircle != -1) {
    return -1;
  }

  return 1;
}

function function_dc401ee9c856c395(type) {
  if(level.br_circle.circleindex == type.mincircle) {
    return type.var_9b0f065779b5af30;
  }

  return -1;
}

function function_79f1eba39959ffed(activity, filter) {
  if(!isDefined(level.var_24ce2fa3f4e798ce.defaultfilter)) {
    level.var_24ce2fa3f4e798ce.defaultfilter = [ &filtercondition_isdead, &filtercondition_ingulag];
  }

  if(!isDefined(filter)) {
    filter = level.var_24ce2fa3f4e798ce.defaultfilter;
  }

  players = self.playerparticipants;

  foreach(player in players) {
    if(_validateplayer(player, filter)) {
      return true;
    }
  }

  return false;
}

function private _validateplayer(player, filter) {
  foreach(condition in filter) {
    if([[condition]](player)) {
      return false;
    }
  }

  return true;
}

function filtercondition_isdead(player) {
  return br_public::isplayerdead(player);
}

function filtercondition_iseliminated(player) {
  return br_public::function_5a91d8c6c620f983(player);
}

function filtercondition_ingulag(player) {
  return player.jailed || player.gulagarena || player.gulag;
}

function function_d0dded8c467ac5dd(params) {
  if(self.state != "Active") {
    return;
  }

  player_list = activity_instance_common::function_4225efca86f0dea9(self);

  if(player_list.size == 0 || !function_79f1eba39959ffed(self)) {
    activity_instance_common::endactivity(self, 0);
  }
}

function function_7ffcc3c218aece5c(params) {
  team = self.team;
  idx = self.squadindex ?? team;
  callback::callback(#"hash_5da51e054f563a20", {
    #index: idx, #task: self
  });
  numteamplayers = 0;
  islegendarycontract = istrue(self.islegendarycontract);
  self.var_c79d572823fbd9a9 = function_95b5e800a753f909();
  activityindex = level.var_24ce2fa3f4e798ce.var_60a8822c8b45732e[self.varianttag];
  players = activity_instance_common::function_4225efca86f0dea9(self);

  foreach(friendlyplayer in players) {
    if(!self.var_6671f943688540cb) {
      challenges::function_7bc79aeb658f2606(friendlyplayer, activityindex, self.var_ca369031b554da2f);
    }

    talking_gun::talkinggun_event(friendlyplayer, #"contract_start");
  }

  if(utility::issharedfuncdefined(#"gametype", #"setactivecontractstatusomnvar")) {
    utility::callsharedfunc(#"gametype", #"setactivecontractstatusomnvar", team);
  }

  instanceholder = spawnStruct();
  instanceholder.type = spawnStruct();
  instanceholder.type.ref = self.varianttag;
  instanceholder.tablet = self.tablet;

  if(isDefined(self.tablet)) {
    instanceholder.missionid = string(self.tablet.index);
    instanceholder.distance = params.distance;
    br_analytics::branalytics_missionstart(instanceholder, self.var_ca369031b554da2f);
    return;
  }

  if(isDefined(self.traincar)) {
    if(!isDefined(level.var_86ddf2b3dd523151)) {
      level.var_86ddf2b3dd523151 = 0;
    }

    self.var_651ef387b8208f30 = level.var_86ddf2b3dd523151;
    level.var_86ddf2b3dd523151++;
    instanceholder.missionid = "train_recon_" + self.var_651ef387b8208f30;
    instanceholder.distance = params.distance;
    br_analytics::branalytics_missionstart(instanceholder, self.var_ca369031b554da2f);
  }
}

function endcontract(success, rewards, endstate, var_7dcfa778765f05d1, var_8b55d0911674b2ba, var_40b965a332bf5634, var_13624218cd8b0cb6) {
  team = self.team;
  idx = self.squadindex ?? team;
  callback::callback(#"hash_4db98ff8a0b15541", {
    #success: istrue(success), #index: idx, #task: self
  });
  numteamplayers = 0;
  islegendarycontract = istrue(self.islegendarycontract);

  if(utility::issharedfuncdefined(#"gametype", #"setactivecontractstatusomnvar")) {
    utility::callsharedfunc(#"gametype", #"setactivecontractstatusomnvar", team);
  }

  players = activity_instance_common::function_4225efca86f0dea9(self);
  activityindex = level.var_24ce2fa3f4e798ce.var_60a8822c8b45732e[self.varianttag];

  if(success) {
    numteamplayers = players.size;

    foreach(player in players) {
      player setclientomnvar("ui_br_objective_duration_time", 0);

      if(!isDefined(player.brmissionscompleted)) {
        player.brmissionscompleted = 0;
      }

      player.brmissionscompleted++;

      if(level.var_4d2ffb649fcef6ea) {
        if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
          if(isDefined(player.leaderboarddata["objectivesCompleted"])) {
            player.leaderboarddata["objectivesCompleted"] = player.leaderboarddata["objectivesCompleted"] + 1;
          }

          if(isDefined(level.leaderboardfunc["objectivesCompleted"])) {
            [[level.leaderboardfunc["objectivesCompleted"]]](player, 1);
          }

          assert(isint(1) || isfloat(1), "<dev string:x10a>");

          if(isDefined(player.pers["objectivesCompleted"])) {
            player.pers["objectivesCompleted"] = player.pers["objectivesCompleted"] + 1;
          }
        }

        player br_public::updatebrscoreboardstat("missionsCompleted", player.pers["objectivesCompleted"]);
      } else {
        player br_public::updatebrscoreboardstat("missionsCompleted", player.brmissionscompleted);
      }

      if(!isDefined(player.var_1cb9bb9f1476cdd4)) {
        player.var_1cb9bb9f1476cdd4 = [];
      }

      if(!arraycontains(player.var_1cb9bb9f1476cdd4, self.varianttag)) {
        player.var_1cb9bb9f1476cdd4[player.var_1cb9bb9f1476cdd4.size] = self.varianttag;
      }

      challenges::function_84e8396c49d7b89d(player, activityindex, 1, 1, self.startingpoi, self.varianttag, undefined, islegendarycontract, self.var_c79d572823fbd9a9);
    }

    if(!isDefined(level.var_24ce2fa3f4e798ce.var_eadfe43e300095f8[idx])) {
      level.var_24ce2fa3f4e798ce.var_eadfe43e300095f8[idx] = 0;
    }

    level.var_24ce2fa3f4e798ce.var_eadfe43e300095f8[idx]++;

    if(self.var_332f929de1894b2b.var_4659f1b281908048.var_e86b89671e4fd9a7 && !self.Poached) {
      if(!isDefined(var_40b965a332bf5634)) {
        var_40b965a332bf5634 = function_396e4d818e829921(self.var_ca369031b554da2f);
      }

      if(!isDefined(var_13624218cd8b0cb6)) {
        var_13624218cd8b0cb6 = (0, 0, 0);
      }

      info = spawnStruct();
      info.origin = var_40b965a332bf5634;
      info.angles = var_13624218cd8b0cb6;
      info.activity = self;
      info.crateinfo = self.var_332f929de1894b2b.var_4659f1b281908048;
      function_68426c67d3320967(self.var_ca369031b554da2f, info);
    }

    if(utility::issharedfuncdefined(#"gametype", #"givecontractadditionalrewards")) {
      utility::callsharedfunc(#"gametype", #"givecontractadditionalrewards", team, self);
    }

    callback::callback(#"hash_de2a1126daab1985", {
      #contract: self, #players: players
    });
  } else {
    foreach(player in players) {
      player setclientomnvar("ui_br_objective_duration_time", 0);
      challenges::function_84e8396c49d7b89d(player, activityindex, 0, 1, undefined, self.varianttag, undefined, islegendarycontract, self.var_c79d572823fbd9a9);
    }

    if(isDefined(var_7dcfa778765f05d1)) {
      var_44eabfaaeeccd596 = isDefined(var_8b55d0911674b2ba) ? teams::getsquadmates(var_7dcfa778765f05d1, var_8b55d0911674b2ba) : teams::getteamdata(var_7dcfa778765f05d1, "players");

      foreach(var_1cf12352269e9a61 in var_44eabfaaeeccd596) {
        challenges::function_84e8396c49d7b89d(var_1cf12352269e9a61, activityindex, 1, 2, undefined, self.varianttag, undefined, islegendarycontract, self.var_c79d572823fbd9a9);
      }
    }
  }

  instanceholder = spawnStruct();
  instanceholder.questcategory = self.varianttag;
  questtier = br_quest_util::getquestrewardtier(team);
  instanceholder.islegendarycontract = self.islegendarycontract;

  if(success) {
    instanceholder.result = "success";
  } else {
    instanceholder.result = "failure";
  }

  if(isDefined(self.tablet)) {
    instanceholder.missionid = string(self.tablet.index);
    instanceholder.endstate = endstate;

    if(!isDefined(rewards)) {
      rewards = [];
    }

    br_analytics::branalytics_missionend(instanceholder, questtier, rewards, numteamplayers);
    return;
  }

  if(isDefined(self.traincar)) {
    instanceholder.missionid = "train_recon_" + self.var_651ef387b8208f30;
    instanceholder.endstate = endstate;

    if(!isDefined(rewards)) {
      rewards = [];
    }

    br_analytics::branalytics_missionend(instanceholder, questtier, rewards, numteamplayers);
  }
}

function function_95b5e800a753f909() {
  if(self.varianttag) {
    contractbundle = getscriptbundle("contract:" + self.varianttag);
    return istrue(contractbundle.var_c79d572823fbd9a9);
  }

  return false;
}

function function_333e692c891758bb(playerarray, statname, amount = 1) {
  if(!playerarray) {
    return;
  }

  if(isPlayer(playerarray)) {
    playerarray = [playerarray];
  }

  foreach(player in playerarray) {
    if(!isDefined(player.endmatchstats[statname])) {
      player.endmatchstats[statname] = 0;
    }

    player.endmatchstats[statname] += amount;
  }
}

function function_381d1d8f56715c32(team, statname, amount = 1) {
  teamplayers = teams::getteamdata(team, "players");
  function_333e692c891758bb(teamplayers, statname, amount);
}

function function_501ceea91ee698e7(attacker) {
  if(isPlayer(attacker)) {
    return attacker;
  }

  if(isPlayer(attacker.owner)) {
    return attacker.owner;
  }
}

function function_73a69a713bac3359(activitymoment, relevantinfostruct) {
  foreach(activityinstance in level.activities.instances) {
    if(isDefined(activityinstance)) {
      function_2e7f4d3e5e1e3921(activityinstance, activitymoment, relevantinfostruct);
    }
  }
}

function function_e6250fc87b2e5e72(activitymoment, relevantinfostruct) {
  foreach(activityinstance in level.var_24ce2fa3f4e798ce.var_cc0e4315eede2fec) {
    if(isDefined(activityinstance)) {
      function_2e7f4d3e5e1e3921(activityinstance, activitymoment, relevantinfostruct);
    }
  }
}

function function_59e94911ee8444c3(player, activitymoment, relevantinfostruct) {
  var_ccc91d79bfa22c3a = activity_participation::function_e8eabd79cc49540e(player);

  foreach(instanceid, instanceinfostruct in var_ccc91d79bfa22c3a) {
    activityinstance = level.activities.instances[instanceid];

    if(isDefined(activityinstance) && activityinstance.state == "Active") {
      function_2e7f4d3e5e1e3921(activityinstance, activitymoment, relevantinfostruct);
    }
  }
}

function function_2e7f4d3e5e1e3921(activityinstance, activitymoment, relevantinfostruct = spawnStruct()) {
  if(!isDefined(relevantinfostruct.playerlist)) {
    relevantinfostruct.playerlist = activityinstance.playerparticipants;
  }

  activitytype = activityinstance.type;
  activityinstance function_4f0e8ca0454dacd5(level.activities.types[activitytype], activitymoment, relevantinfostruct);
}

function private function_4f0e8ca0454dacd5(activitymomentcallbackcontainer, activitymoment, relevantinfostruct) {
  var_3d3beb3c212d444d = isDefined(activitymomentcallbackcontainer.activitymomentcallbacks[activitymoment]) && activitymomentcallbackcontainer.activitymomentcallbacks[activitymoment].size > 0;

  if(var_3d3beb3c212d444d) {
    foreach(callback in activitymomentcallbackcontainer.activitymomentcallbacks[activitymoment]) {
      self thread[[callback]](relevantinfostruct);
    }
  }
}

function function_97dba697e6d63daf(var_221d9b8619091f18) {
  customproperties = namespace_9085ae059032a84f::function_9129cd8075c85c09(getscriptbundle(var_221d9b8619091f18));
  return customproperties.var_a850bc76b747aa84;
}

function function_28ad214e28d6ee27(type) {
  foreach(activityinstance in level.activities.instances) {
    if(activity_instance_common::getactivitytype(activityinstance) == type && activity_instance_common::getactivitystate(activityinstance) == "Active") {
      return true;
    }
  }

  return false;
}

function function_7b6b75418552ad07(activity_instance, string) {
  if(!getdvarint(@ "hash_7a0d79ddfa39c643", 1)) {
    return;
  }

  logstring("[" + activity_instance_common::getactivitytype(activity_instance) + "] [" + activity_instance.varianttag + ":" + activity_instance.id + "] " + string);
}

function function_28cfe75da788438f(activity_type, string) {
  if(!getdvarint(@ "hash_7a0d79ddfa39c643", 1)) {
    return;
  }

  logstring("[" + activity_type + "] " + string);
}

function function_3f7de03328463b48(activity_instance, agent) {
  if(!activity_instance.var_332f929de1894b2b.lootsettings) {
    return;
  }

  foreach(setting in activity_instance.var_332f929de1894b2b.lootsettings) {
    if(issubstr(agent.agent_type, setting.aitype)) {
      return {
        #count: setting.count, #lootlist: setting.lootlist
      };
    }
  }
}

function function_ea8a208a766d0524(requestid, activity_instance, agent, spawndata) {
  dropdata = function_3f7de03328463b48(activity_instance, agent);
  agent.var_50e1da833a37c346 = "itemspawnlist:" + dropdata.lootlist;
  agent.var_5e76e05112324d92 = dropdata.count;
}

function function_3b8688dc02095a80(origin, paramstruct, var_458d52ae9f05f285) {
  assert(paramstruct.locmaxdist > 0, "<dev string:x130>");
  assert(paramstruct.var_adc4e9b877bcfb5 >= 0, "<dev string:x152>");
  assert(paramstruct.var_15799891fdae502f >= 0, "<dev string:x185>");
  assert(paramstruct.var_540b35ff024488bc >= 0, "<dev string:x1b8>");
  bestnode = undefined;
  var_17e3128928408199 = paramstruct.locmaxdist * paramstruct.locmaxdist;
  playerspeed = getdvarint(@ "g_speed", 190);
  var_8100588660eb2cf7 = paramstruct.locmaxdist * paramstruct.locmaxdist;
  var_6eaff8c4ae3ca876 = paramstruct.var_adc4e9b877bcfb5 * paramstruct.var_adc4e9b877bcfb5;
  var_286b7a76a475f794 = paramstruct.var_15799891fdae502f * paramstruct.var_15799891fdae502f;
  var_baa7342c2419df11 = br_circle_util::function_472c93858e491e0a(origin);
  var_b5eefdf655fda772 = br_circle_util::function_b880c0f9998fdd69(var_baa7342c2419df11);

  foreach(node in var_458d52ae9f05f285) {
    distsquared = distance2dsquared(node.origin, origin);

    if(distsquared > var_8100588660eb2cf7) {
      continue;
    }

    if(node.activity_instance) {
      continue;
    }

    if(!level.br_circle_disabled) {
      var_e34b2a712c85d8c6 = 0;

      if(!isDefined(node.circletimeline) || !isDefined(node.var_b77210c587c94ed6)) {
        var_c8f52e077a73a45d = br_circle_util::function_472c93858e491e0a(node.origin);
        var_e34b2a712c85d8c6 = br_circle_util::function_b880c0f9998fdd69(var_c8f52e077a73a45d);
        node.circletimeline = var_c8f52e077a73a45d;
        node.var_b77210c587c94ed6 = var_e34b2a712c85d8c6;
      } else {
        var_c8f52e077a73a45d = node.circletimeline;
        var_e34b2a712c85d8c6 = node.var_b77210c587c94ed6;
      }

      if(var_e34b2a712c85d8c6 < var_b5eefdf655fda772) {
        continue;
      }

      traveltime = sqrt(distsquared / playerspeed * playerspeed);
      var_e34b2a712c85d8c6 -= traveltime;

      if(var_e34b2a712c85d8c6 < paramstruct.var_540b35ff024488bc) {
        continue;
      }
    }

    var_6208485609110f3f = 0;

    if(distsquared < var_286b7a76a475f794) {
      var_6208485609110f3f = var_286b7a76a475f794 - distsquared;
    } else if(distsquared > var_6eaff8c4ae3ca876) {
      var_6208485609110f3f = distsquared - var_6eaff8c4ae3ca876;
    }

    if(var_6208485609110f3f < var_17e3128928408199) {
      var_17e3128928408199 = var_6208485609110f3f;
      bestnode = node;

      if(var_6208485609110f3f <= 0) {
        break;
      }
    }
  }

  return bestnode;
}

function function_68426c67d3320967(player, info) {
  origin = info.origin;
  angles = info.angles;
  team = player.team;
  activity = info.activity;
  crateinfo = info.crateinfo;

  if(!isDefined(origin)) {
    origin = function_396e4d818e829921(player);
  }

  forward = anglesToForward(angles);
  rotationangle = randomfloatrange(0, 360);
  offset = rotatepointaroundvector((0, 0, 1), forward, rotationangle) + (0, 200, 0);
  drop_point = isnavmeshloaded() ? getclosestpointonnavmesh(origin + offset) : origin + offset;
  crate = airdrop::dropcrate(undefined, team, "legendary_supply_drop", drop_point + (0, 0, 4096), (0, randomfloat(360), 0), drop_point);
  crate.source = "contract_activity";
  crate.activity = activity;
  crate.skipminimapicon = 1;
  crate.crateinfo = crateinfo;
  id = objidpoolmanager::requestobjectiveid(1);

  if(id > -1) {
    crate setscriptablepartstate("objective_map", "hidden");
    objidpoolmanager::objective_add_objective(id, "current", crate.origin, crateinfo.var_f1f28456ef3dc515);
    objective_addalltomask(id);
    objective_showtoplayersinmask(id);
    objective_setbackground(id, 1);
    objective_onentity(id, crate);
    objective_setzoffset(id, 75);
    objective_setdescription(id, crateinfo.var_4ce09d3d5e1b980b);
    function_ac9886e0e2860e18(id, crateinfo.var_2cd124b67bccf58b, crateinfo.var_173904fc5ec06aee);
    function_44a344c68a68f28d(id, 1);
    function_461834c350793158(id, 1);
    crate.scriptedobjid = id;

    foreach(teammate in player::getteamarray(player.team)) {
      if(teammate player::isreallyalive() && !teammate br_public::isplayerinorgoingtogulag()) {
        teammate calloutmarkerping::function_5d7b7302e94b97c2(crate.scriptedobjid);
        break;
      }
    }

    if(!level.br_circle_disabled) {
      crate thread function_645bd791761c683b(drop_point);
    }
  }
}

function function_eb40fb73f72cb41e(crate) {
  level endon(#"game_ended");

  while(isDefined(crate)) {
    waitframe();
  }

  crate notify(#"hash_a7b8bbb619a780da");
}

function function_645bd791761c683b(origin) {
  self notify(#"hash_c0a3f46fd168a35a");
  self endon(#"hash_c0a3f46fd168a35a");
  level endon(#"game_ended");
  self endon(#"hash_a7b8bbb619a780da");
  self endon(#"death");
  var_49ce31029f4370f1 = br_circle_util::gettimetilldangerforpoint(origin);

  while(level utility::waittill_notify_or_timeout_return("br_circle_relocation", var_49ce31029f4370f1) != "timeout") {}

  if(isDefined(self.scriptedobjid)) {
    objidpoolmanager::update_objective_state(self.scriptedobjid, "active");
  }
}

function function_af273cd97b41f6f0(player) {
  var_f67995529827f79 = common_cache::function_73fc13f2febd3a2(self.crateinfo.var_7a140188db547e4a);

  if(isDefined(var_f67995529827f79.spawnlistname) && isDefined(var_f67995529827f79.spawncount)) {
    var_d22cf77a781bb725 = var_f67995529827f79.spawnlistname;
    spawncount = var_f67995529827f79.spawncount;
    spawnoptions = common_item::function_b5f9898fe07a29f9(self);

    if(!isDefined(spawnoptions.ignoreents)) {
      spawnoptions.ignoreents = [];
    }

    spawnoptions.ignoreents[spawnoptions.ignoreents.size] = self;
    common_item::function_38cde6a6acb68ea6(var_d22cf77a781bb725, spawncount, spawnoptions);
  }

  player thread points::doscoreevent(#"br_cacheopen_epic");
  player playsoundtoplayer("uin_wz2_loot_container_open_epic", player);
}

function function_396e4d818e829921(targetplayer) {
  team = targetplayer.team;

  if(targetplayer player::isreallyalive() && !targetplayer br_public::isplayerinorgoingtogulag()) {
    return targetplayer.origin;
  } else {
    foreach(player in player::getteamarray(team)) {
      if(player player::isreallyalive() && !player br_public::isplayerinorgoingtogulag()) {
        return player.origin;
      }
    }
  }

  logprint("ERROR: " + self.varianttag + " activity variant called the reward crate function, did not pass a drop location in, and has no valid players to drop on. Defaulting to world origin");
  return (0, 0, 0);
}