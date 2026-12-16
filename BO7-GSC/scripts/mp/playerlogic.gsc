/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\playerlogic.gsc
**************************************/

#using script_11083f13727030d8;
#using script_16703a7a81b5d957;
#using script_194f8050b4a6d3a1;
#using script_1ade2fa7cae9593d;
#using script_1eb8127cd5f2800f;
#using script_21a04df18edbd7c9;
#using script_26ccbfe3954cacf4;
#using script_26f5997b01261edd;
#using script_2b51dca51198db31;
#using script_2ca476d6cde2b048;
#using script_353e34c229ca1589;
#using script_3cb3908b3094b567;
#using script_405f357b051e0bc8;
#using script_44d041e3f6378fc4;
#using script_49ad4836e54c2e6b;
#using script_49e4a4c208f44b76;
#using script_4ee44c794c53009e;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_596b87215f1ff115;
#using script_5ad24b30e5045cbe;
#using script_607ef68f7eca6183;
#using script_6276e85e5a96fa38;
#using script_629fd7d4479d556d;
#using script_6549c4611bbb9960;
#using scripts\mp\squads.gsc;
#using script_6995a3eb7d571a9f;
#using script_72af5a878a9d3397;
#using script_7b1e082b2533e255;
#using script_7cab86232cdd30ba;
#using script_96c87e3da36868b;
#using script_d661692006989e6;
#using scripts\mp\personal_bests.gsc;
#using scripts\common\battle_tracks;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\game_utility;
#using scripts\common\math;
#using scripts\common\progression_utility;
#using scripts\common\script;
#using scripts\common\telemetry_utils;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\accolades;
#using scripts\mp\analyticslog;
#using scripts\mp\armor;
#using scripts\mp\bots\bots;
#using scripts\mp\challenges;
#using scripts\mp\class;
#using scripts\mp\codcasterclientmatchdata;
#using scripts\mp\damage;
#using scripts\mp\equipment;
#using scripts\mp\events;
#using scripts\mp\flags;
#using scripts\mp\flashpoint;
#using scripts\mp\gamelogic;
#using scripts\mp\gamescore;
#using scripts\mp\gamestaterestore;
#using scripts\mp\gametypes\common;
#using scripts\mp\hostmigration;
#using scripts\mp\hud_message;
#using scripts\mp\laststand;
#using scripts\mp\meatshield;
#using scripts\mp\menus;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\operator;
#using scripts\mp\outline;
#using scripts\mp\outofbounds;
#using scripts\mp\persistence;
#using scripts\mp\playerachievements;
#using scripts\mp\playerhealth;
#using scripts\mp\playerstats_interface;
#using scripts\mp\spawncamera;
#using scripts\mp\spawnlogic;
#using scripts\mp\spawnscoring;
#using scripts\mp\spawnselection;
#using scripts\mp\spectating;
#using scripts\mp\supers;
#using scripts\mp\teams;

#namespace playerlogic;

function init() {
  setdvarifuninitialized(@ "hash_7e566b784feece7f", 1);
  ui::lui_registercallback("versus_done", &function_196e0151616871c5);
  ui::lui_registercallback("skip_bink_input", &function_5d4463fb0290865e);
  ui::lui_registercallback("bink_complete", &function_5937b5e3d0c453e);

  if(!isDefined(level.var_791076e7de107dc2)) {
    level.var_791076e7de107dc2 = "waiting_to_spawn";
  }

  setdvarifuninitialized(@ "hash_2465f6d6178ab408", 0);
}

function private function_196e0151616871c5(param) {
  self.versusdone = 1;
  utility::ent_flag_set("loading_done");
}

function private function_5937b5e3d0c453e(param) {
  var_cf57dbdaf36ef880 = " player " + self getentitynumber() + ":" + (self.name ?? "<unknown>");

  if(isDefined(self.var_f8e3ddb304fc7caf) && isxhashasset(param) && getxhashasset(self.var_f8e3ddb304fc7caf) == param) {
    function_d768bf3c1401c6f3(self.var_f8e3ddb304fc7caf, "LUI_EVENT " + "bink_complete" + "_" + self.var_f8e3ddb304fc7caf + var_cf57dbdaf36ef880);
    utility::ent_flag_set("bink_complete" + "_" + self.var_f8e3ddb304fc7caf);
  } else {
    function_d768bf3c1401c6f3(undefined, "LUI_EVENT " + "bink_complete" + var_cf57dbdaf36ef880);
    utility::ent_flag_set("bink_complete");
  }

  self notify(#"bink_complete", param);
  level notify(#"bink_complete", param);
}

function private function_5d4463fb0290865e(param) {
  utility::ent_flag_set("skip_bink_input");
}

function function_d768bf3c1401c6f3(var_58bb242dbcd8b7e1, msg) {
  if(!getdvarint(@ "hash_7e566b784feece7f", 0)) {
    return;
  }

  if(isPlayer(self)) {
    squadid = "" + (self.sessionsquadid ?? "<unknown>");
  } else {
    squadid = "" + (self.index ?? "<unknown>");
  }

  prefix = "[" + (var_58bb242dbcd8b7e1 ?? "LOAD") + "] ";
  logstring("[CINEMATICS] Squad " + squadid + ": " + prefix + msg);
}

function function_99a4f33758d5e5ba(var_7e0d24a9bb7c209a) {
  if(!isxhashasset(var_7e0d24a9bb7c209a)) {
    return false;
  }

  mapinfo = getactivemapinfobundle();

  if(mapinfo.var_27ceb9081ce7fe53 == var_7e0d24a9bb7c209a) {
    return true;
  }

  if(mapinfo.var_3b3d5e9c999d96ec == var_7e0d24a9bb7c209a) {
    return true;
  }

  return false;
}

function timeuntilwavespawn(minimumwait) {
  if(!self.hasspawned) {
    return 0;
  }

  earliestspawntime = gettime() + minimumwait * 1000;
  lastwavetime = level.lastwave[self.pers["team"]];
  wavedelay = level.wavedelay[self.pers["team"]] * 1000;
  numwavespassedearliestspawntime = (earliestspawntime - lastwavetime) / wavedelay;
  numwaves = ceil(numwavespassedearliestspawntime);
  timeofspawn = lastwavetime + numwaves * wavedelay;

  if(!level.var_781155795b397ccb && isDefined(self.respawntimerstarttime)) {
    if(self.respawntimerstarttime < lastwavetime) {
      return 0;
    }
  }

  if(isDefined(self.wavespawnindex)) {
    timeofspawn += 50 * self.wavespawnindex;
  }

  return (timeofspawn - gettime()) / 1000;
}

function teamkilldelay() {
  teamkills = self.pers["teamkills"];

  if(!isDefined(teamkills) || level.maxallowedteamkills < 0 || teamkills <= level.maxallowedteamkills) {
    return 0;
  }

  exceeded = teamkills - level.maxallowedteamkills;
  return getdvarfloat(@ "scr_team_teamkillspawndelay", 0) * (game_utility::function_7cceeebf2891ed68() ? 1 : exceeded);
}

function timeuntilspawn(includeteamkilldelay) {
  if(level.ingraceperiod && !self.hasspawned || level.gameended) {
    return 0;
  }

  respawndelay = 0;

  if(self.hasspawned) {
    result = self[[level.onrespawndelay]]();

    if(isDefined(result)) {
      respawndelay = result;
    } else {
      respawndelay = getmatchrulesdata("commonOption", "respawnDelay");
    }

    currenttime = gettime();

    if(level.var_45eb883b93d0a11[self.team] > currenttime) {
      var_22c7199ec41706e0 = (level.var_45eb883b93d0a11[self.team] - currenttime) * 0.001;
      respawndelay = max(respawndelay, var_22c7199ec41706e0);
    }

    if(includeteamkilldelay && isDefined(self.pers["teamKillPunish"]) && self.pers["teamKillPunish"]) {
      respawndelay += teamkilldelay();
    }

    if(isDefined(self.suicidespawndelay)) {
      respawndelay += getmatchrulesdata("commonOption", "suicideSpawnDelay");
    }

    if(isDefined(self.respawntimerstarttime) && !isDefined(level.spawndelay)) {
      timealreadypassed = (currenttime - self.respawntimerstarttime) / 1000;
      respawndelay -= timealreadypassed;

      if(respawndelay < 0) {
        respawndelay = 0;
      }
    }
  }

  wavebased = getmatchrulesdata("commonOption", "waveRespawnDelay") > 0;

  if(wavebased) {
    respawndelay = timeuntilwavespawn(respawndelay);
  }

  if(level.ingraceperiod && !self.hasspawned || level.gameended) {
    respawndelay = 0;
  } else if(getdvarint(@ "hash_4ac8d16ce8dd74fd", 0) == 1) {
    respawndelay = 999;
  }

  if(!isDefined(self.initialrespawndelay)) {
    self.initialrespawndelay = respawndelay;
  }

  return respawndelay;
}

function mayspawn(revivespawn = 0) {
  if(level.nukeinfo.gameover) {
    return false;
  }

  if(level.disablespawning) {
    if(!istestclient(self)) {
      return false;
    }
  }

  if(isDefined(level.disablespawningforplayerfunc) && [[level.disablespawningforplayerfunc]](self, revivespawn)) {
    return false;
  }

  if(game_utility_mp::getgametypenumlives()) {
    if(level.teambased && isDefined(level.teamswithplayers) && level.teamswithplayers.size == 1) {
      return true;
    }

    if(self.pers["teamKillPunish"]) {
      var_6a6d0e98f43a31d3 = game_utility::getgametype() == "cdl_control";
      var_94c536d7acd7b978 = getdvarint(@ "hash_8568a599205cb922", 0);

      if(var_6a6d0e98f43a31d3 && var_94c536d7acd7b978) {
        return false;
      }

      if(!var_6a6d0e98f43a31d3) {
        return false;
      }
    }

    if(game_utility_mp::gamehasstarted()) {
      if(self.pers["lives"] <= 0) {
        return false;
      }

      if(level.ingraceperiod && !self.hasspawned) {
        return true;
      }

      if(!level.ingraceperiod && !self.hasspawned && isDefined(level.allowlatecomers) && !level.allowlatecomers) {
        if(isDefined(self.siegelatecomer) && !self.siegelatecomer) {
          return true;
        }

        if(istestclient(self) || isbot(self)) {
          return true;
        }

        return false;
      }
    }
  }

  if(level.var_dbeaf99627787f48 && level.teamdata[self.team]["noRespawns"]) {
    return false;
  }

  return true;
}

function spawnclient(revivespawn) {
  function_164bad72d3d50876("spawnClient");
  self endon(#"becameSpectator", #"disconnect");

  if(isbot(self) && bots_util::function_deef484b5b3a3977()) {
    self._blackboard = self getaiblackboard();
  }

  if(isDefined(level.modespawnclient)) {
    self[[level.modespawnclient]](revivespawn);
    return;
  }

  if(isDefined(self.pers["next_round_class"]) && !self.hasspawned) {
    self.class = self.pers["next_round_class"];
  }

  assert(isDefined(self.team));
  assert(class::isvalidclass(self.class));

  if(self.waitingtospawn) {
    return;
  }

  self.waitingtospawn = 1;

  if(self.waitingtoselectclass) {
    self waittill(#"hash_18d39249f0d87711");
  }

  if(!level.var_b6910295c145f7c) {
    if(level.agentarray && !level.var_f334a2aa4deb0aeb) {
      waitframe();
    }

    waitframe();
    level.var_b6910295c145f7c = 1;
  }

  if(getdvarint(@ "hash_8810ee632d53e9d7", 0)) {
    var_65f73961ed042ad7 = getdvarint(@ "hash_7efd459d8899b573", 0);

    if(var_65f73961ed042ad7 > 0) {
      startdelay = gettime();

      while(!self function_4ba64d2ee6bcafd2() && gettime() - startdelay < var_65f73961ed042ad7) {
        waitframe();
      }
    }
  }

  println("<dev string:x24>" + self.name + "<dev string:x55>" + self.class);

  if(!mayspawn(revivespawn)) {
    self.waitingtospawn = 0;
    waitframe();
    currentorigin = self.origin;
    currentangles = self.angles;
    self notify(#"attempted_spawn");

    if(isDefined(level.var_881bfe4c4340df0c)) {
      var_bc433651808bafa5 = [[level.var_881bfe4c4340df0c]](self);
    } else if(self.pers["teamKillPunish"]) {
      self.pers["teamkills"] = max(self.pers["teamkills"] - 1, 0);
      lower_message::setlowermessageomnvar("no_friendly_fire");

      if(!self.hasspawned && self.pers["teamkills"] <= level.maxallowedteamkills) {
        self.pers["teamKillPunish"] = 0;
      }
    } else if((game_utility_mp::isroundbased() || game_utility_mp::getgametypenumlives() != 0) && game["finalRound"] == 0 || level.disablespawning) {
      var_bc433651808bafa5 = undefined;

      if(game_utility::getgametype() != "arena" && isDefined(self.tagavailable) && self.tagavailable) {
        lower_message::setlowermessageomnvar("spawn_tag_wait");
      } else if(self.revivetriggerblockedinremote && level.teamdata[self.team]["aliveCount"] > 0) {
        lower_message::setlowermessageomnvar("spawn_revive_wait_notimer");
      } else if(self.revivetriggeravailable) {
        if(isDefined(self.timeuntilbleedout)) {
          if(isDefined(self.rallypoint)) {
            lower_message::setlowermessageomnvar("rally_point", int(gettime() + self.timeuntilbleedout * 1000));
          } else if(!self.eliminated) {
            lower_message::setlowermessageomnvar("spawn_revive_wait_bleedout", int(gettime() + self.timeuntilbleedout * 1000));
          }
        } else if(level.teamdata[self.team]["aliveCount"] > 0) {
          lower_message::setlowermessageomnvar("spawn_revive_wait_notimer");
        } else {
          lower_message::setlowermessageomnvar("spawn_next_round");
        }
      } else if(game_utility::getgametype() == "siege") {
        lower_message::setlowermessageomnvar("spawn_point_capture_wait");
        var_bc433651808bafa5 = 10;
      } else if(level.exfilstarted) {
        lower_message::setlowermessageomnvar("exfil_eliminated");
      } else if(game_utility_mp::isroundbased() && !level.var_dbeaf99627787f48) {
        lower_message::setlowermessageomnvar("spawn_next_round");
      } else if(game_utility::getgametype() == "oic" && game_utility_mp::matchmakinggame()) {
        lower_message::setlowermessageomnvar("player_eliminated_oic");
        var_bc433651808bafa5 = 30;
      } else {
        lower_message::setlowermessageomnvar("player_eliminated");
        var_bc433651808bafa5 = 10;
      }

      if(!isDefined(self.revivetriggeravailable)) {
        thread removespawnmessageshortly(var_bc433651808bafa5 ?? 6);
      }
    }

    if(self.sessionstate != "spectator") {
      currentorigin += (0, 0, 60);
    }

    if(utility::isusingremote()) {
      self.spawningafterremotedeath = 1;
      self.deathposition = self.origin;
      self waittill(#"stopped_using_remote");
    }

    if(!level.nukeinfo.gameover) {
      thread spawnspectator(currentorigin, currentangles);
    }

    return;
  } else if((level.var_e7315dbe948883a1 || self.var_366c31f5c019b38) && isDefined(level.forceteamassignmentoverride)) {
    params = {
      #firstconnect: 0, #var_1ead9a7bba0de706: self.team
    };
    var_7c9d8af9cc2cc5e9 = self[[level.forceteamassignmentoverride]](params);
    menus::addtoteam(var_7c9d8af9cc2cc5e9);
    self.var_366c31f5c019b38 = undefined;
  }

  var_4ac1ef985bb2025a = (level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) && game["eliminated"][self.team];

  if(var_4ac1ef985bb2025a) {
    spectating::setspectatepermissions();
    thread spawnspectator(self.origin + (0, 0, 60), self.angles);
  } else {
    waitandspawnclient(revivespawn);
  }

  if(isDefined(self)) {
    self.waitingtospawn = 0;
  }
}

function waittillcanspawnclient(revivespawn) {
  self endon(#"started_spawnplayer");
  self endon(#"disconnect");

  while(true) {
    waitframe();

    if(self.team == "spectator" || self.team == "codcaster") {
      return;
    }

    if(isDefined(self) && (self.sessionstate == "spectator" || !player::isreallyalive(self))) {
      if(revivespawn) {
        self.pers["teamKillPunish"] = 0;
      }

      self.pers["lives"] = 1;
      thread spawnclient(revivespawn);
      continue;
    }

    return;
  }
}

function waitandspawnclient(revivespawn) {
  function_164bad72d3d50876("playerlogic::waitAndSpawnClient");
  self endon(#"disconnect");
  self endon(#"end_respawn");
  level endon(#"game_ended");
  self notify(#"attempted_spawn");
  println("<dev string:x5e>" + self.name);

  if(isDefined(level.prewaitandspawnclient)) {
    [[level.prewaitandspawnclient]](revivespawn);
  }

  waitforremoteend();
  spawnedasspectator = 0;

  if(self.pers["teamKillPunish"]) {
    teamkilldelay = teamkilldelay();

    if(teamkilldelay > 0) {
      lower_message::setlowermessageomnvar("no_friendly_fire_timer", int(gettime() + teamkilldelay * 1000));
      thread respawn_asspectator(self.origin + (0, 0, 60), self.angles);
      spawnedasspectator = 1;
      wait teamkilldelay;
      lower_message::setlowermessageomnvar("clear_lower_msg");
      self.respawntimerstarttime = gettime();
    }

    self.pers["teamKillPunish"] = 0;
  } else if(teamkilldelay()) {
    self.pers["teamkills"] = max(self.pers["teamkills"] - 1, 0);
  }

  if(!isDefined(self.wavespawnindex) && isDefined(level.waveplayerspawnindex[self.team])) {
    self.wavespawnindex = level.waveplayerspawnindex[self.team];
    level.waveplayerspawnindex[self.team]++;
  }

  if(isDefined(self.setspawnpoint) && !tivalidationcheck()) {
    spawnpoint_clearspawnpoint(1);
  }

  timeuntilspawn = timeuntilspawn(0);
  var_293f3ba6bdf4b868 = 0;

  if(!level.disablespawncamera) {
    var_293f3ba6bdf4b868 = level.snaptospawncamera ? 1.25 : 2;
  }

  if(level.usespawnselection) {
    var_293f3ba6bdf4b868 = 0.5;
  }

  if(level.ingraceperiod && !self.hasspawned || level.gameended) {
    var_293f3ba6bdf4b868 = 0;
    timeuntilspawn = 0;
  }

  var_a888b44452259c15 = 0;

  if(game_utility_mp::getbasegametype() == "hq" && isDefined(level.zone) && level.zone.ownerteam == self.team) {
    var_a888b44452259c15 = 1;
  }

  wavebased = getmatchrulesdata("commonOption", "waveRespawnDelay") > 0;

  if(!wavebased && !self.skippedkillcam && isDefined(self.killcamwatchtime) && !var_a888b44452259c15) {
    if(isDefined(self.initialrespawndelay)) {
      timeuntilspawn = max(self.initialrespawndelay - self.killcamwatchtime, 0);
    } else {
      timeuntilspawn = max(timeuntilspawn - self.killcamwatchtime, 0);
    }

    self.killcamwatchtime = undefined;
  }

  if(wavebased) {
    if(isDefined(level.var_206a18d74f85474f)) {
      self thread[[level.var_206a18d74f85474f]](timeuntilspawn);
    }
  }

  if(isDefined(self.var_1e503ec3975df6f0)) {
    timeuntilspawn = self.var_1e503ec3975df6f0;
    self.var_1e503ec3975df6f0 = undefined;
  } else {
    timeuntilspawn = max(timeuntilspawn, var_293f3ba6bdf4b868);
  }

  spawn_offset = (0, 0, 60);
  pastprematch = istrue(flags::gameflag("prematch_done"));
  caninfil = flags::gameflag("infil_will_run") && !flags::gameflag("infil_started");

  if(level.var_693302e6ea51684f) {
    if(!caninfil && !pastprematch && (!isDefined(level.var_5092ad40df5693fd) || [[level.var_5092ad40df5693fd]]())) {
      self clearpredictedstreampos();
      thread function_3f52a37e5d71e62b(getdvarint(@ "hash_41c2228192c27e59", 1));
    }
  } else if((game_utility::getgametype() == "arm" || game_utility::getgametype() == "conflict") && !caninfil && !pastprematch) {
    camerapositions = [[level.var_5fb58f5bb9552416]](self.team);
    streamorigin = streamhint::playerstreamhintlocation(camerapositions.startorigin);
    thread setuipregamefadeup();
    streamhint::playerwaittillstreamhintcomplete();
    cament = spawn("script_model", camerapositions.startorigin);
    cament setModel("tag_origin");
    cament.angles = camerapositions.startangles;
    self cameralinkTo(cament, "tag_origin");
    cament moveTo(camerapositions.endorigin, 18);
    cament rotateTo(camerapositions.endangles, 18);
    flags::gameflagset("prematch_countdown");
    pastprematch = 1;
    self cameraunlink();
  }

  if(spawncamera::function_7e5668ce5be4b48e() && timeuntilspawn > 0) {
    var_3f68a49b8039ced = 1;

    if(level.swaptospawncameraifallteammatesdead) {
      var_3f68a49b8039ced = teams::getteamcount(self.team, 1) > 0;
    }

    if(level.minimumtimetospectateteammates > 0 && timeuntilspawn > level.minimumtimetospectateteammates && var_3f68a49b8039ced) {
      var_fd6ce7f45ecdba9b = int(gettime() + timeuntilspawn * 1000);

      if(timeuntilspawn > level.var_4db02543c3b06914) {
        lower_message::setlowermessageomnvar(level.var_791076e7de107dc2, var_fd6ce7f45ecdba9b);
      }

      thread respawn_asspectator(self.origin + spawn_offset, self.angles);
      spawnedasspectator = 1;
      faded = 0;
      value = utility::waittill_any_timeout_no_endon_death(timeuntilspawn - level.durationtoshowspawncamera, "force_spawn", "no_teammates_alive");

      if(isDefined(value)) {
        if(value == "force_spawn") {
          timeuntilspawn = 0;
        } else if(value == "no_teammates_alive" && level.swaptospawncameraifallteammatesdead) {
          level game_utility::fadetoblackforplayerkeepui(self, 1, 0);
          faded = 1;
        }
      }

      if(timeuntilspawn > 0) {
        thread spawncamera::startspawncamera(0.5, 0.5, 0.5, faded);
      }

      timeuntilspawn = (var_fd6ce7f45ecdba9b - gettime()) / 1000;
    } else if(getdvarint(@ "hash_f011125b6f888598", 1) == 1) {
      thread spawncamera::startspawncamera(0, 0.1, 0.5);
    } else {
      thread spawncamera::startspawncamera();
    }
  }

  if(level.usespawnselection) {
    if(!spawnlogic::shoulduseteamstartspawn()) {
      spawnselection::waitforspawnselection(timeuntilspawn, !pastprematch);
    }
  } else {
    if(isDefined(self.setspawnpoint) && !self.var_9d8a3645acc6a4d9) {
      var_e9e03128014fd70d = 0;

      if(utility::issharedfuncdefined(#"tac_insert", #"respawn")) {
        var_e9e03128014fd70d = self[[utility::getsharedfunc(#"tac_insert", #"respawn")]]();
      }

      spawnedasspectator = 1;

      if(isDefined(self.ti_timer)) {
        timeuntilspawn = max(var_293f3ba6bdf4b868, timeuntilspawn - var_e9e03128014fd70d);
        self setspectatedefaults(self.origin + spawn_offset, self.angles);
        spectating::setspectatepermissions();
      }
    }

    if(timeuntilspawn > 0) {
      var_f6b4ae41c88a53b3 = level.var_791076e7de107dc2;

      if(game_utility_mp::getbasegametype() == "hq") {
        if(isDefined(level.zone)) {
          if(level.zone.ownerteam == self.team) {
            dialog::leaderdialogonplayer("hp_dead");
            var_f6b4ae41c88a53b3 = "waiting_for_hq";

            if(isDefined(self.suicidespawndelay)) {
              timeuntilspawn -= getmatchrulesdata("commonOption", "suicideSpawnDelay");
              timeuntilspawn = max(0, timeuntilspawn);
            }
          } else if(isDefined(self.suicidespawndelay) && getmatchrulesdata("commonOption", "suicideSpawnDelay") > 0 && level.zone.ownerteam == "neutral") {
            var_f6b4ae41c88a53b3 = "waiting_suicide_delay";
            self.suicidespawndelay = undefined;
          }
        }
      } else if(isDefined(self.suicidespawndelay) && getmatchrulesdata("commonOption", "suicideSpawnDelay") > 0) {
        var_f6b4ae41c88a53b3 = "waiting_suicide_delay";
        self.suicidespawndelay = undefined;
      }

      if(timeuntilspawn > level.var_4db02543c3b06914) {
        lower_message::setlowermessageomnvar(var_f6b4ae41c88a53b3, int(gettime() + timeuntilspawn * 1000));
      }

      if(getdvarint(@ "hash_f011125b6f888598", 1) == 1 && self.inspawncamera && game_utility::getgametype() == "gwtdm") {} else {
        if(isDefined(level.var_7472a836e89dda97)) {
          self thread[[level.var_7472a836e89dda97]](timeuntilspawn);
        } else if(!spawnedasspectator) {
          thread respawn_asspectator(self.origin + spawn_offset, self.angles);
        }

        spawnedasspectator = 1;
      }

      if(self.var_e95cd0c15f8374cb) {
        waitframe();
      } else {
        utility::waittill_any_timeout_no_endon_death(timeuntilspawn, "force_spawn");
      }

      if(!self.waitingtoselectclass) {
        self notify(#"stop_wait_safe_spawn_button");
      }
    }
  }

  if(!isbot(self) && needsbuttontorespawn()) {
    if(function_ee42f75b665e506d()) {
      if(self.hasspawned) {
        function_7928d05cbb8d8374();
      }
    } else {
      if(!self.waitingtoselectclass) {
        lower_message::setlowermessageomnvar("press_to_spawn");
      }

      if(!spawnedasspectator) {
        thread respawn_asspectator(self.origin + spawn_offset, self.angles);
      }

      spawnedasspectator = 1;
      waitrespawnbutton();
    }
  }

  if(!level.disablespawncamera || game_utility::getgametype() == "arm" || game_utility::getgametype() == "conflict") {
    thread spawncamera::endspawncamera();
  }

  waitclassselected();

  if(isbot(self)) {
    if(!bots::bot_is_ready_to_spawn()) {
      self waittill(#"hash_df28b3ea97310afa");
    }

    spawnlogic::function_11b5562082e3b940(self);
  }

  if(utility::issharedfuncdefined(#"instanceinventory", #"inventoryisvalid")) {
    while(!level.var_8671749938fb45db && !utility::callsharedfunc(#"instanceinventory", #"inventoryisvalid", self)) {
      waitframe();
    }
  }

  self.waitingtospawn = 0;
  lower_message::setlowermessageomnvar("clear_lower_msg");
  self.wavespawnindex = undefined;
  thread spawnplayer(undefined, revivespawn);
}

function function_b81aa08420416b47() {
  var_7237854e3be197ca = level.var_12b7786bc54c0097;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  var_12b7786bc54c0097 = level.gametypebundle.var_4ee1a78d9606aad6 || isDefined(level.gametypebundle.var_5c4544fbd39f2bc3);

  if(var_12b7786bc54c0097 && getdvarint(@ "hash_fb3f53875a017bbb", 0) > 0) {
    var_12b7786bc54c0097 = 0;
  }

  level.var_12b7786bc54c0097 = var_12b7786bc54c0097;
  return var_12b7786bc54c0097;
}

function function_17bffb98a94b1e2b() {
  if(!function_b81aa08420416b47()) {
    return;
  }

  var_f2ff03344c016cf4 = level.gametypebundle.var_5c4544fbd39f2bc3;
  var_92a7f93304544977 = 0;
  waittillframeend();

  do {
    if(level.gametypebundle.var_4ee1a78d9606aad6) {
      while(level.var_28b0b95d6825011 == function_8fc063681724727f()) {
        waitframe();
        waittillframeend();
      }
    }

    if((var_f2ff03344c016cf4 ?? 0) <= 0) {
      var_92a7f93304544977 = 1;
      continue;
    }

    currentframe = function_8fc063681724727f();
    var_f065f333e6f49f76 = level.var_db04c0739d9ee86d[currentframe];
    level.var_db04c0739d9ee86d = [];
    level.var_db04c0739d9ee86d[currentframe] = var_f065f333e6f49f76;

    if((var_f065f333e6f49f76 ?? 0) >= var_f2ff03344c016cf4) {
      waitframe();
      waittillframeend();
      continue;
    }

    var_92a7f93304544977 = 1;
  }
  while(!var_92a7f93304544977);
}

function function_3f52a37e5d71e62b(mintime) {
  self endon(#"death_or_disconnect");
  self waittill(#"spawned_player");
  self setclientomnvar("ui_world_fade", 1);
  starttime = gettime();
  streamhint::playerstreamhintlocation(self getEye());
  self waittill(#"playerprestreamcomplete");
  self clearpredictedstreampos();

  if(isDefined(mintime)) {
    timepassed = (gettime() - starttime) / 1000;

    if(timepassed < mintime) {
      wait mintime - timepassed;
    }
  }

  var_6d1c3057335c2b69 = 0.5;

  if(var_6d1c3057335c2b69 > 0) {
    var_bbb8bb827b4d548b = 1;
    framecount = var_6d1c3057335c2b69 / level.framedurationseconds;
    var_fb561b1f5305f2a0 = 1 / framecount;
    currentframe = 0;

    while(currentframe < framecount) {
      currentframe++;
      var_bbb8bb827b4d548b -= var_fb561b1f5305f2a0;
      var_bbb8bb827b4d548b = clamp(var_bbb8bb827b4d548b, 0, 1);
      self setclientomnvar("ui_world_fade", var_bbb8bb827b4d548b);
      waitframe();
    }
  }

  self setclientomnvar("ui_world_fade", 0);
}

function waitforremoteend() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(utility::isusingremote()) {
    self.spawningafterremotedeath = 1;
    self.deathposition = self.origin;
    self waittill(#"stopped_using_remote");

    if(level.nukeinfo.gameover) {
      return;
    }
  }
}

function shouldwaitforsquadspawn() {
  return false;
}

function queueclientforsquadspawn() {
  while(!level.squaddata[self.team][self.sessionsquadid].isfull && !level.squaddata[self.team][self.sessionsquadid].isstale) {
    waitframe();
  }
}

function waitclassselected() {
  function_164bad72d3d50876("playerlogic::waitClassSelected start");

  while(self.waitingtoselectclass) {
    waitframe();
  }

  function_164bad72d3d50876("playerlogic::waitClassSelected end");
}

function needsbuttontorespawn() {
  if(self.var_14955bc056bab547) {
    return false;
  }

  if(flags::gameflag("infil_will_run") && !flags::gameflag("prematch_done")) {
    return false;
  }

  if(function_ee42f75b665e506d()) {
    return true;
  }

  if(getmatchrulesdata("commonOption", "forceRespawn") != 0) {
    return false;
  }

  if(!self.hasspawned) {
    return false;
  }

  wavebased = dvars::function_13909a5327c395b9("waverespawndelay") > 0;

  if(wavebased) {
    return false;
  }

  if(self.wantsafespawn) {
    return false;
  }

  return true;
}

function waitrespawnbutton() {
  self endon(#"disconnect");
  self endon(#"end_respawn");

  while(true) {
    if(self useButtonPressed()) {
      break;
    }

    wait 0.05;
  }
}

function function_3765e79e200dd60f() {
  if(isPlayer(self) && self function_a174861f8b1a5880()) {
    if(!self.usepressed && self useButtonPressed()) {
      self.usepressed = 1;
      self.toggleuse = !self.toggleuse;
      return;
    }

    if(self.usepressed && !self useButtonPressed()) {
      self.usepressed = 0;
    }
  }
}

function function_ee42f75b665e506d() {
  if(game_utility::function_a43ada404e8c591f() && !isbot(self) && !self isplayerheadless()) {
    return true;
  }

  return false;
}

function function_7928d05cbb8d8374() {
  self openmenu("Shop");
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_d2bd141a0077e2dc"][#"hash_a15f6baadf2003f7"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](0, undefined, undefined, self);
  }

  function_7af889ba87a4fbc5();
}

function function_7af889ba87a4fbc5() {
  self endon(#"disconnect");
  self endon(#"end_respawn");
  self endon(#"buy_menu_close");
  self endon(#"game_ended");

  while(true) {
    wait game_utility_mp::matchmakinggame() ? 10 : 20;
    break;
  }
}

function removespawnmessageshortly(delay) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  waittillframeend();
  self endon(#"end_respawn");
  wait delay;
  lower_message::setlowermessageomnvar("clear_lower_msg");
}

function tivalidationcheck() {
  if(!isDefined(self.setspawnpoint)) {
    return false;
  }

  if(isDefined(level.canspawnontacinsert) && ![[level.canspawnontacinsert]](self)) {
    return false;
  }

  carepackages = getEntArray("care_package", #targetname);

  foreach(package in carepackages) {
    if(distancesquared(package.origin, self.setspawnpoint.playerspawnpos) > 4096) {
      continue;
    }

    if(isDefined(package.owner)) {
      hud_message::showsplash("destroyed_insertion", undefined, package.owner);
    }

    spawnpoint_clearspawnpoint();
    return false;
  }

  radiusvector = (30, 30, 80);
  aabbmin = self.setspawnpoint.playerspawnpos - radiusvector;
  aabbmax = self.setspawnpoint.playerspawnpos + radiusvector;
  contents = physics_createcontents(["physicscontents_vehicle"]);
  ignorelist = [];
  vehicles = physics_aabbbroadphasequery(aabbmin, aabbmax, contents, ignorelist);

  if(isDefined(vehicles) && vehicles.size > 0) {
    fakevehicle = 1;

    foreach(vehicle in vehicles) {
      fake = vehicle.code_classname == "scriptable" || vehicle.code_classname == "worldspawn";

      if(!fake) {
        fakevehicle = 0;
        break;
      }
    }

    if(!fakevehicle) {
      return false;
    }
  }

  startpos = self.setspawnpoint.playerspawnpos + (0, 0, 60);
  endpos = self.setspawnpoint.playerspawnpos + (0, 0, 1);
  ignoreents = [];
  ignoreents[0] = self;
  ignoreents[1] = self.setspawnpoint;
  contentoverride = physics_createcontents(["physicscontents_playerclip", "physicscontents_characterproxy", "physicscontents_glass"]);

  if(!trace::ray_trace_passed(startpos, endpos, ignoreents, contentoverride)) {
    return false;
  }

  tracestartpos = self.setspawnpoint.playerspawnpos + (0, 0, 1);
  traceendpos = playerphysicstrace(tracestartpos, self.setspawnpoint.playerspawnpos + (0, 0, -16));

  if(tracestartpos[2] == traceendpos[2]) {
    return false;
  }

  return true;
}

function revivespawnvalidationcheck() {
  if(!isDefined(self.forcespawnorigin)) {
    return 0;
  }

  var_73f86b53e7f5451a = spawnStruct();
  var_73f86b53e7f5451a.spawnposition = self.forcespawnorigin;
  var_73f86b53e7f5451a.isvalidpos = 1;
  ignoreents = [];
  ignoreents[0] = self;
  contentoverride = trace::create_contents(1, 1, 1, 0, 0, 1, 1);

  if(!trace::ray_trace_passed(self.forcespawnorigin + (0, 0, 60), self.forcespawnorigin, ignoreents, contentoverride)) {
    var_73f86b53e7f5451a.isvalidpos = 0;
    return var_73f86b53e7f5451a;
  }

  forward = anglesToForward(self.angles);
  delta = vectorNormalize(forward) * 5;

  if(!trace::ray_trace_passed(self.forcespawnorigin + delta, self.forcespawnorigin + delta - (0, 0, 16), ignoreents, contentoverride)) {
    var_73f86b53e7f5451a.isvalidpos = 0;
    return var_73f86b53e7f5451a;
  }

  tracestartpos = self.forcespawnorigin + (0, 0, 1);
  traceendpos = playerphysicstrace(tracestartpos, self.forcespawnorigin + (0, 0, -16));

  if(tracestartpos[2] == traceendpos[2]) {
    var_73f86b53e7f5451a.isvalidpos = 0;
    return var_73f86b53e7f5451a;
  } else {
    var_73f86b53e7f5451a.spawnposition = traceendpos;
    var_73f86b53e7f5451a.isvalidpos = 0;
  }

  if(self.faux_spawn_stance == "prone") {
    self.faux_spawn_stance = "prone";
  } else {
    self.faux_spawn_stance = "crouch";
  }

  var_73f86b53e7f5451a.isvalidpos = 1;
  return var_73f86b53e7f5451a;
}

function spawningclientthisframereset() {
  self notify(#"hash_52c0072834703d23");
  self endon(#"hash_52c0072834703d23");
  waitframe();
  level.numplayerswaitingtospawn--;
}

function getplayerassets(classstruct) {
  assets = {
    #tertiaryweapon: classstruct.var_441e64c50e9d846a, #secondaryweapon: classstruct.loadoutsecondaryfullname, #primaryweapon: classstruct.loadoutprimaryfullname
  };

  if(assets.primaryweapon == "none") {
    assets.primaryweapon = undefined;
  }

  if(assets.secondaryweapon == "none") {
    assets.secondaryweapon = undefined;
  }

  if(assets.tertiaryweapon == "none") {
    assets.tertiaryweapon = undefined;
  }

  if(isDefined(classstruct.operatorskin)) {
    assets.operatorskin = classstruct.operatorskin;
    assets.body = operator::function_4e6b11f7340acc24(classstruct.operatorskin);
    assets.head = operator::function_115f78fb5f506daa(classstruct.operatorskin);
  } else {
    customization = operator::getoperatorcustomization();
    assets.operatorskin = self.operatorcustomization.skinref;
    assets.body = customization[0];
    assets.head = customization[1];
  }

  return assets;
}

function loadplayerassets(assetsarray, highpriority, var_3d108eb75be0d19a) {
  weaponassets = [];
  var_e73dbb9102f83922 = [];

  foreach(assets in assetsarray) {
    if(isDefined(assets.primaryweapon)) {
      weaponassets[weaponassets.size] = assets.primaryweapon;
    }

    if(isDefined(assets.secondaryweapon)) {
      weaponassets[weaponassets.size] = assets.secondaryweapon;
    }

    if(isDefined(assets.tertiaryweapon)) {
      weaponassets[weaponassets.size] = assets.tertiaryweapon;
    }

    if(!var_3d108eb75be0d19a) {
      if(assets.operatorskin == "") {
        var_e73dbb9102f83922[var_e73dbb9102f83922.size] = assets;
        continue;
      }

      self function_d8a8c316c2436b4b(assets.operatorskin, highpriority);
    }
  }

  foreach(asset in var_e73dbb9102f83922) {
    script::demoforcesre("loadPlayerAssets failed due to wrong asset data. asset body : " + getxhashhexname(assets.body) + ". asset head " + getxhashhexname(assets.head));
  }

  if(weaponassets.size > 0) {
    self loadweaponsforplayer(weaponassets, highpriority);
  }
}

function allplayershaveassetsloaded(assets) {
  weaponassets = [];

  if(isDefined(assets.primaryweapon)) {
    weaponassets[weaponassets.size] = assets.primaryweapon;
  }

  if(isDefined(assets.secondaryweapon)) {
    weaponassets[weaponassets.size] = assets.secondaryweapon;
  }

  if(isDefined(assets.tertiaryweapon)) {
    weaponassets[weaponassets.size] = assets.tertiaryweapon;
  }

  if(!self hasloadedviewweapons(weaponassets)) {
    return false;
  }

  if(!self function_16495e02aff8ee53(assets.operatorskin)) {
    return false;
  }

  return true;
}

function getspawnpoint() {
  spawnpoint = undefined;
  spawnorigin = undefined;
  spawnangles = undefined;
  forceangles = undefined;
  self.ti_spawn = 0;

  if(getdvarint(@ "hash_3f36284b49b3d7a", 0) != 0) {
    if(isbrgamemode()) {
      spawnarray = getspawnarray("mp_dm_spawn_start");

      if(spawnarray.size == 0) {
        spawnarray = getspawnarray("mp_tdm_spawn_allies_start");
      }
    } else if(spawnlogic::function_5cf82e30c52a895d("tdm")) {
      spawnarray = spawnlogic::function_491fcfcdc1232e11("tdm", spawnlogic::function_61ba521db28762a7());

      if(spawnarray.size == 0) {
        spawnarray = getspawnarray("mp_tdm_spawn_allies_start");
      }
    } else {
      spawnarray = getspawnarray("mp_tdm_spawn_allies_start");
    }

    spawnpoint = spawnarray[0];
    spawnorigin = getgroundposition(spawnpoint.origin, 15);
    spawnangles = spawnpoint.angles;
  } else if(isDefined(self.forcespawnorigin)) {
    var_73f86b53e7f5451a = revivespawnvalidationcheck();

    if(!var_73f86b53e7f5451a.isvalidpos && isDefined(self.prevrevivepos) && !isDefined(self.rallypoint)) {
      spawnorigin = self.prevrevivepos;
    } else {
      spawnorigin = self.forcespawnorigin;
      self.forcespawnorigin = undefined;
    }

    if(isDefined(self.forcespawnangles)) {
      spawnangles = self.forcespawnangles;
      self.forcespawnangles = undefined;
    } else {
      spawnangles = (0, randomfloatrange(0, 360), 0);
    }

    if(isDefined(self.reviver)) {
      if(self.liveragdoll) {
        vehicles = vehicle_getarrayinradius(spawnorigin, 500);

        foreach(vehicle in vehicles) {
          if(vehicle vehicle_occupancy::function_6b3a6137e14e34e2(spawnorigin)) {
            exit = vehicle_occupancy::function_7ce9972f31ab138b(self, vehicle, spawnorigin);

            if(isDefined(exit.origin)) {
              spawnorigin = exit.origin;
            }

            break;
          }
        }
      } else if(positionwouldtelefrag(spawnorigin) || !var_73f86b53e7f5451a.isvalidpos) {
        spawnpoint = spawnscoring::findteammatebuddyspawn(self.reviver);
        self.reviver = undefined;

        if(isDefined(spawnpoint)) {
          spawnorigin = spawnpoint.origin;
          spawnangles = spawnpoint.angles;
        }
      } else {
        spawnorigin = var_73f86b53e7f5451a.spawnposition;
      }
    }
  } else if(level.usespawnselection && self[[level.var_e91f2ef9c58faa7c]]() && flags::gameflag("prematch_done")) {
    spawnpoint = spawnselection::getspawnpoint();
    assert(isDefined(spawnpoint), "<dev string:x80>");
    assert(isDefined(spawnpoint.origin));
    assert(isDefined(spawnpoint.angles));
    spawnorigin = spawnpoint.origin;
    spawnangles = spawnpoint.angles;
  } else if(getdvarint(@ "hash_3542e3e8d2b9907f", 0) == 1) {
    deg = randomintrange(0, 360);
    radius = randomintrange(1000, 7500);
    center = (0, 0, 100);
    x = cos(deg);
    x *= radius;
    y = sin(deg);
    y *= radius;
    x += center[0];
    y += center[1];
    z = center[2];
    println("<dev string:xb9>" + x + "<dev string:xc8>" + y + "<dev string:xcd>" + z);
    spawnpoint = spawnStruct();
    spawnpoint.origin = getclosestpointonnavmesh((x, y, z), undefined);
    spawnpoint.lastspawntime = gettime();
    spawnpoint.angles = (0, randomfloatrange(0, 360), 0);
    spawnpoint.index = 0;
    spawnorigin = spawnpoint.origin;
    spawnangles = spawnpoint.angles;
  } else {
    spawnpoint = self[[level.getspawnpoint]]();
    assert(isDefined(spawnpoint), "<dev string:xd2>");
    assert(isDefined(spawnpoint.origin));
    assert(isDefined(spawnpoint.angles));
    spawnorigin = spawnpoint.origin;
    spawnangles = spawnpoint.angles;
    forceangles = spawnpoint.forceangles;
  }

  if(isDefined(self.setspawnpoint)) {
    if(self.var_9d8a3645acc6a4d9) {
      spawnpoint_clearspawnpoint(0, 0, 1);
    } else {
      if(!level.usespawnselection) {
        self.ti_spawn = 1;
      }

      if(self.ti_spawn) {
        spawnpoint = self.setspawnpoint;

        if(!self.setspawnpoint.notti) {
          if(level.isgroundwarinfected && level.var_f49e119ce25800d3 && level.mapname != "mp_aniyah") {
            self.movedtoinfected = undefined;
            parachutespawn = level.alwaysdoskyspawnontacinsert ? 1 : istrue(self.setspawnpoint.issuper);

            if(parachutespawn) {
              self.setspawnpoint.playerspawnpos += (0, 0, level.infectparachuteheightoffset);
              heightclamp = getdvarint(@ "hash_492618a75e1c0035", 0);

              if(heightclamp > 0) {
                if(self.setspawnpoint.playerspawnpos[2] > heightclamp) {
                  self.setspawnpoint.playerspawnpos = (self.setspawnpoint.playerspawnpos[0], self.setspawnpoint.playerspawnpos[1], heightclamp);
                }
              }

              self.isparachutespawning = 1;
            }
          }

          self.ti_spawn = 1;
          self playlocalsound("tactical_spawn");

          if(level.teambased) {
            foreach(entry in level.teamnamelist) {
              if(entry != self.team) {
                self playsoundtoteam("tactical_spawn", entry);
              }
            }
          } else {
            self playSound("tactical_spawn");
          }
        }

        foreach(tank in level.ugvs) {
          if(distancesquared(tank.origin, spawnpoint.playerspawnpos) < 1024) {
            tank notify(#"damage", 5000, tank.owner, (0, 0, 0), (0, 0, 0), "MOD_EXPLOSIVE", "", "", "", undefined, makeweapon("killstreak_jammer_mp"));
          }
        }

        assert(isDefined(spawnpoint.playerspawnpos));
        assert(isDefined(spawnpoint.angles));
        var_f108595a7ecc1898 = 0;

        if(isDefined(level.sharedfuncs[#"tac_insert"][#"canspawn"])) {
          var_f108595a7ecc1898 = utility::callsharedfunc(#"tac_insert", #"canspawn", self.setspawnpoint.playerspawnpos);
        }

        if(var_f108595a7ecc1898) {
          spawnorigin = self.setspawnpoint.playerspawnpos;
          spawnangles = self.setspawnpoint.playerspawnangles;
          self.var_2f4095841cd45bab = gettime();
          var_235d2b5a070622ce = 1;

          if(isDefined(level.sharedfuncs[#"tac_insert"][#"hash_3a8e8197efa33bc1"])) {
            var_235d2b5a070622ce = utility::callsharedfunc(#"tac_insert", #"hash_3a8e8197efa33bc1");
          }

          self.var_61e17fe9b183ff1c = var_235d2b5a070622ce;
        } else {
          var_9528598ac3ec9a9c = getnodesinradiussorted(self.setspawnpoint.playerspawnpos, 512, 0, 64, "path");

          foreach(node in var_9528598ac3ec9a9c) {
            position = node.origin + (0, 0, 3);

            if(canspawn(position, self)) {
              spawnorigin = position;
              spawnangles = node.angles;
              break;
            }
          }
        }

        spawnpoint_clearspawnpoint(0, 1);
        spawnpoint = undefined;
      }
    }
  }

  if(level.var_c0dd81d8b3b40fed && spawnorigin && !function_3fe6f281aeceb6b2(spawnorigin)) {
    if(!level.var_ecc9a5fdfad46e14 || level.var_ecc9a5fdfad46e14 && spawnlogic::shoulduseteamstartspawn()) {
      radius = self function_e41b19f339e20300();
      spawnorigin = getgroundposition(spawnorigin, radius, 1000, 200);
    }
  }

  if(isPlayer(self) && !isbot(self) && getdvarint(@ "hash_2465f6d6178ab408", 0)) {
    spawnorigin = self.lastdeathpos ?? spawnorigin;
    spawnangles = self.lastdeathangles ?? spawnangles;
    forceangles = 0;

    if(getdvarint(@ "hash_2465f6d6178ab408") > 1 && self.lastdeathpos) {
      leftdir = anglestoleft(spawnangles);
      spawnorigin += leftdir * 50;
    }
  }

  spawndata = {
    #spawnorigin: spawnorigin, #spawnpoint: spawnpoint
  };

  if(!isDefined(spawnangles)) {
    spawnangles = (0, 0, 0);
  }

  if(forceangles) {
    spawndata.spawnangles = spawnangles;
    spawndata.forceangles = 1;
  } else {
    spawndata.spawnangles = (0, spawnangles[1], 0);
  }

  return spawndata;
}

function function_3fe6f281aeceb6b2(spawnorigin) {
  var_eb79fc24ecc22de1 = physics_createcontents(["physicscontents_water"]);
  var_66e096c8a8777bd9 = spawnorigin + (0, 0, 100);
  var_28e54bd9781542c8 = spawnorigin - (0, 0, 100);
  var_dda56a1b48dc2bb9 = trace::ray_trace(var_66e096c8a8777bd9, var_28e54bd9781542c8, undefined, var_eb79fc24ecc22de1);
  return var_dda56a1b48dc2bb9["hittype"] != "hittype_none";
}

function function_49df7b3b8b7a279f() {
  self endon(#"disconnect");
  var_e3f9badd2a488b16 = [2: @ "hash_b634ea478e1daedb", @ "hash_69467fcb5c998358", 0: @ "hash_aaff82c73940d37d"];

  while(true) {
    self waittill(#"hash_373c91684f2549d", var_90f2bbbd68568363);

    if(var_90f2bbbd68568363 < 0 || var_90f2bbbd68568363 >= var_e3f9badd2a488b16.size) {
      logstring("** BAD LOADOUT ** " + self.name + " Called with invalid badLoadoutType " + var_90f2bbbd68568363);
      continue;
    }

    logstring("** BAD LOADOUT ** " + self.name + " failed loadout verification.");
    var_64efc1f11997fc2a = getdvarint(var_e3f9badd2a488b16[var_90f2bbbd68568363], 0);
    script::function_789a02669a1a12e9(@ "hash_a423522f752bd1f6", "monitorSecureLoadoutsErrors: sloadouts_badloadout on " + (self.name ?? "<undefined>") + " with enforcementLevel " + (var_64efc1f11997fc2a ?? "<undefined>"));

    if(isDefined(self.pers["class"])) {
      class::loadout_emptycacheofloadout(self.pers["class"]);
    }

    if(var_64efc1f11997fc2a & 4) {
      kick(self getentitynumber(), &"hash_275a12071058303b");
    }

    if(var_64efc1f11997fc2a & 2) {
      self kill();
    }

    if(var_64efc1f11997fc2a & 1) {
      script::function_789a02669a1a12e9(@ "hash_a423522f752bd1f6", "monitorSecureLoadoutsErrors: Setting self.pers[ 'forceDefaultLoadouts' ] to true and calling menus::onClassChoiceCallback( 1, true, true )");
      self.pers["forceDefaultLoadouts"] = 1;
      menus::onclasschoicecallback(1, 1, 1);
      self.pers["forceDefaultLoadouts"] = 0;
    }
  }
}

function private function_4624b982c75a6e90() {
  if(!isDefined(self.operatorcustomization)) {
    operator::createoperatorcustomization();
  }

  teams::setcharactermodels(self.operatorcustomization.defaultbody, self.operatorcustomization.defaulthead, self.operatorcustomization.defaultvm);
  player::_setsuit(utility::function_f825237e0eda5adf());
  self giveweapon(level.defaultfist);
  self switchtoweaponimmediate(level.defaultfist);
}

function spawnplayer(fauxspawn = 0, revivespawn = 0) {
  function_164bad72d3d50876("playerlogic::spawnplayer");
  self endon(#"disconnect");
  self endon(#"joined_spectators");
  self notify(#"spawned");
  self notify(#"end_respawn");
  self notify(#"started_spawnplayer");
  self allowwallrun(0);

  if(self.team == "codcaster") {
    return;
  }

  if(game_utility_mp::teamhasinfil(self.team) && !flags::gameflag("infil_started") && !isDefined(level.bypassclasschoicefunc)) {
    if(getdvarint(@ "hash_206a763969420ce0", 0) == 1 && isbrgamemode() && game_utility::getgametype() != "dmz" && game_utility::getgametype() != "plunder" && game_utility::getgametype() != "sandbox") {
      hasinfil = game_utility_mp::teamhasinfil(self.team);
      started = flags::gameflag("infil_started");
      bypass = isDefined(level.bypassclasschoicefunc);
      script::demoforcesre("spawnPlayer()" + self.name + " ui_open_menu_from_script = UI_MENU_LOADOUT_MENU, hasInfil = " + hasinfil + " infil_started = " + started + "bypassClassChoiceFunc = " + bypass);
    }

    if(!self.var_c7ad15df404c5ded) {
      self setclientomnvar("ui_open_menu_from_script", 2);
    }
  } else if((!isDefined(game_utility_mp::function_43d0b7eee27d70d(self)) || game_utility_mp::function_43d0b7eee27d70d(self) != "playing") && !self.var_ee74e8eed7f0fe09) {
    self setclientomnvar("ui_open_menu_from_script", -1);
  }

  if(self function_5c766d1d0140b86("ui_combat_report_num_attackers")) {
    self setclientomnvar("ui_combat_report_num_attackers", 0);
  }

  self.lastkillsplash = undefined;
  self.spawnedasspectator = undefined;
  self.scorestreakvariantattackerinfo = undefined;
  self.cratemantle = undefined;
  self.var_45ab03788f1a0a4d = undefined;

  if(getmatchrulesdata("commonOption", "radarAlwaysOn") > 1) {
    level thread uav::function_76ded778d105259d(self);
  }

  level operator::function_d846e5ddf3fe819();

  if(!isDefined(level.var_5931b7e101986e80)) {
    level.var_5931b7e101986e80 = (level.gametypebundle.var_5c4544fbd39f2bc3 ?? 0) <= 0;
  }

  if(level.var_5931b7e101986e80) {
    if(self.waitingtospawnamortize) {
      return;
    }

    if(getdvarint(@ "hash_c4849d6a757e0b64", 0) != 0) {
      self.waitingtospawnamortize = 1;
      numplayerswaitingtospawn = getdvarint(@ "hash_c4849d6a757e0b64", 0);
      wait level.framedurationseconds * numplayerswaitingtospawn;
      self.waitingtospawnamortize = 0;
    }

    level.numplayerswaitingtospawn++;

    if(level.numplayerswaitingtospawn > 1) {
      println("<dev string:x10b>");
      self.waitingtospawnamortize = 1;
      wait level.framedurationseconds * (level.numplayerswaitingtospawn - 1);
    }
  }

  if(teams::getteamdata(self.team, "noRespawns") == 1 && !revivespawn) {
    if(!isDefined(self.lastdeathtime)) {
      return;
    } else if(level.var_c6b02af9c0f45ca2[self.team] < self.lastdeathtime) {
      return;
    }
  }

  self.spawninginprogress = 1;
  var_4e8cbc900699220 = gamelogic_mp::function_8f165bf1d7e138c4(revivespawn);
  var_5d807c12a88ad75 = 0;

  if(var_4e8cbc900699220) {
    var_5d807c12a88ad75 = gamelogic_mp::function_323a8653c264b72f();

    if(var_5d807c12a88ad75) {
      var_4e8cbc900699220 = 0;
    }
  }

  if(var_4e8cbc900699220) {
    if(!class::isvalidclass(self.class)) {
      self.class = self.pers["class"] ?? "default1";
    }

    if(!isDefined(self.pers["copiedClass"])) {
      script::function_789a02669a1a12e9(@ "hash_a423522f752bd1f6", "spawnPlayer: shouldgiveloadout - not copiedClass - self.class is " + (self.class ?? "<undefined>"));
      loadoutstruct = class::preloadandqueueclass(self.class, 1);
    } else {
      script::function_789a02669a1a12e9(@ "hash_a423522f752bd1f6", "spawnPlayer: shouldgiveloadout - copiedClass - self.class is " + (self.class ?? "<undefined>") + ", self.pers[ 'lastKiller' ] is " + (self.pers["lastKiller"] ?? "<undefined>"));
      classstruct = class::loadout_getorbuildclassstruct(self.class);
      class::loadout_fixcopiedclassstruct(self.pers["copiedClass"], classstruct);

      if(isDefined(self.pers["lastKiller"])) {
        logloadoutcopy(self.pers["lastKiller"]);
        self.pers["lastKiller"] = undefined;
      }

      class::preloadandqueueclassstruct(self.pers["copiedClass"], 1);
      loadoutstruct = self.pers["copiedClass"];
      self.pers["copiedClass"] = undefined;
    }
  }

  if(level.var_5931b7e101986e80) {
    thread spawningclientthisframereset();
    self.waitingtospawnamortize = 0;
  }

  function_17bffb98a94b1e2b();
  self.validspawn = 0;
  thread validatespawn();
  self.spawndata = getspawnpoint();
  profilestart();
  spawnstarttime = gettime();

  if(!isDefined(level.var_96bcabbf9556147)) {
    level.var_96bcabbf9556147 = spawnstarttime;
  }

  level.var_96bcabbf9556147 = level.var_96bcabbf9556147 <= spawnstarttime ? spawnstarttime : level.var_96bcabbf9556147;
  setspawnvariables();

  if(!getdvarint(@ "force_ranking") && !level.istrainingcourse) {
    assert(level.teambased && (game_utility_mp::denysystemicteamchoice() || self.sessionteam == self.team) || !level.teambased && self.sessionteam == "<dev string:x134>");
  }

  hadspawned = self.hasspawned;
  self.suicidespawndelay = undefined;
  function_b2741fbfac0c8b8c(0);
  self sethidenameplate(0);
  self setentityhudoutlinedata(2, self.team);

  if(!fauxspawn) {
    self.killsthislife = [];

    if(!self.inspawncamera) {
      player::updatesessionstate("playing");
    }

    player::clearkillcamstate(self.spawndata.forceangles);
    self.cancelkillcam = undefined;

    if(self.liveragdoll) {
      println("<dev string:x139>" + gettime() + "<dev string:x13c>" + self.name + "<dev string:x13f>" + self.health);
    }

    self.maxhealth = int(getmatchrulesdata("commonOption", "maxHealth"));

    if(revivespawn) {
      health = int(getmatchrulesdata("commonOption", "teamReviveHealth"));
      overridehealth = dvars::getwatcheddvar("teamReviveHealth");
      health = overridehealth ?? health;

      if(!isDefined(health)) {
        self.health = getdvarint(@ "hash_a8543004b97470b5", 50);
      } else {
        self.health = health;
      }

      thread notifyreviveregen();
    } else {
      self.health = self.maxhealth;
    }

    if(self.friendlyfiredeath) {
      self.friendlyfiredeath = undefined;
      thread common::ffmessageonspawn();
    }

    self.friendlydamage = undefined;
    self.spawntime = gettime();
    self.wasti = self.ti_spawn;
    self.damagedplayers = [];
    self.objectivescaler = 1;
    self.shieldbullethits = 0;
    self.recentshieldxp = 0;
    self.switching_teams = undefined;
    self.respawntimerstarttime = undefined;
    self.initialrespawndelay = undefined;
    self.lastgastouchtime = undefined;
    self.lastsnapshotgrenadetime = undefined;
    self.var_9ae31e49bba9af9a = undefined;
    self.lastinsmoketime = undefined;
    self.lastburntime = undefined;
    self.lasttimedamaged = undefined;
    self.var_c8e77c8b66f05eaa = undefined;
    self.var_d15047abc75b9fb7 = undefined;
    self.weaponslotblocked = undefined;
    self.var_4f8bc414b5378af = undefined;
    self.var_1030b877096cfad2 = undefined;
    self.var_b4300d21ff2d6a8e = !issimulationplayer(self) && level.spawnprotectiontimer > 0;
    self.var_c19506b543ae5021 = !issimulationplayer(self) && level.var_44d02731194e3f49 > 0;
    self.var_13e00284b1601b70 = undefined;
    self.br_spectatorinitialized = undefined;

    if(!isDefined(self.pers["agentsKillstreakCount"])) {
      self.pers["agentsKillstreakCount"] = 0;
    }

    if(isDefined(self.stuckbygrenade) && self.stuckbygrenade.stuckenemyentity == self) {
      self.stuckbygrenade.stuckenemyentity = undefined;
    }

    self.stuckbygrenade = undefined;
    self.stuckbygrenadeowner = undefined;
    self.lifeid = 0;

    if(getdvarint(@ "hash_7dfc9d99d9c1ff2f", 0) == 1) {
      if(isDefined(game["gameStateRestore"]) && game["gameStateRestore"].enabled) {
        self.pers["deaths"] = gamestaterestore::getlifeid(self.name);
      }
    }

    if(isDefined(self.pers["deaths"])) {
      self.lifeid = self.pers["deaths"];
    }

    damage_utility::cleardamagemodifiers();
    namespace_2be4972bbff8c613::clearkillcamomnvars();

    if(!flags::gameflag("prematch_done")) {
      thread function_1243baf9662a3d80();
    }

    player::function_28363dff0f011241();
  }

  self.movespeedscaler = 1;

  if(common::function_8ff835bf23198a0("moveSpeedScaler")) {
    common::function_d85a92c557ea5a52("moveSpeedScaler");
  }

  if(!fauxspawn) {
    self.avoidkillstreakonspawntimer = level.spawnprotectiontimer;
    var_8f459b453406e6dd = self.pers["lives"];

    if(var_8f459b453406e6dd == game_utility_mp::getgametypenumlives() && game_utility_mp::getbasegametype() != "control") {
      addtolivescount();
    }

    if(var_8f459b453406e6dd) {
      if(game_utility_mp::getbasegametype() != "control") {
        if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
          if(isDefined(self.leaderboarddata["lives"])) {
            self.leaderboarddata["lives"] = self.leaderboarddata["lives"] + -1;
          }

          if(isDefined(level.leaderboardfunc["lives"])) {
            [[level.leaderboardfunc["lives"]]](self, -1);
          }

          assert(isint(-1) || isfloat(-1), "<dev string:x198>");

          if(isDefined(self.pers["lives"])) {
            self.pers["lives"] = self.pers["lives"] + -1;
          }
        }
      }
    }

    if(!self.gulag && !self.respawningfromtoken && !self.respawningbr && !self.var_99785ac1853ef492) {
      addtoalivecount("spawnPlayer");
    }

    if(!hadspawned || game_utility_mp::gamehasstarted() || game_utility_mp::gamehasstarted() && level.ingraceperiod && self.hasdonecombat) {
      var_f4e8af738fb465ed = 1;

      if(!level.suicideteamkilllowerslives && self.uncounteddeath) {
        if(game_utility_mp::getbasegametype() == "control") {
          var_f4e8af738fb465ed = 0;
        }
      } else if(level.var_1006ea76c66f444) {
        var_f4e8af738fb465ed = 0;
      }

      if(var_f4e8af738fb465ed) {
        removefromlivescount();
      }
    }

    if(!self.wasaliveatmatchstart) {
      var_6af4cb8943374697 = 20;

      if(game_utility_mp::gettimelimit() > 0 && var_6af4cb8943374697 < game_utility_mp::gettimelimit() / 4) {
        var_6af4cb8943374697 = game_utility_mp::gettimelimit() / 4;
      }

      if(level.ingraceperiod || game_utility::gettimepassed() < var_6af4cb8943374697 * 1000) {
        self.wasaliveatmatchstart = 1;
      }
    }
  }

  callback::callback("onPlayerSpawn", {
    #player: self
  });

  if(isDefined(self.spawndata.spawnpoint)) {
    if(!self.shouldgetnewspawnpoint) {
      spawnlogic::finalizespawnpointchoice(self.spawndata.spawnpoint);
    }

    self.lastspawntime = gettime();
  } else if(!isDefined(self.faux_spawn_infected)) {
    self.lastspawntime = gettime();
  }

  self.spawnpos = self.spawndata.spawnorigin;
  self.var_af6d8f2a60e3cf4a = self.spawndata.spawnpoint.evaluationid;
  self.lifetimedamage = 0;
  self.var_52134643987847ec = 0;
  spectating::setspectatepermissions();

  if(self.liveragdoll) {
    self sethidenameplate(0);
    self.healthregendisabled = 0;
    self.liveragdoll = 0;
    stopspectateplayer(self getentitynumber(), 1, 0);
    player::updatesessionstate("playing");
    player_utility::function_b54a1e23734ef07();
    player_utility::function_4688d689820ff1ed("playerlogic::spawnPlayer()");
    self function_53d446e6e6a7f1ac(0);
    self function_715e8b27564eeece(0);
    self stopliveragdoll();
    player::_freezecontrols(0, undefined, "liveRagdoll");
    class::setthirdpersonview();
  } else {
    if(isDefined(self.var_52451a3506366553)) {
      self function_8f78218d9160cb4d(self.spawndata.spawnorigin, self.spawndata.spawnangles[1], self.var_52451a3506366553);
    } else {
      self spawn(self.spawndata.spawnorigin, self.spawndata.spawnangles);
    }

    if(self.spawndata.forceangles) {
      playerangles = self.spawndata.spawnangles;
    } else {
      playerangles = (0, self.spawndata.spawnangles[1], 0);
    }

    self setplayerangles(playerangles, 1);

    player::printspawnmessage("<dev string:x1be>" + self.spawndata.spawnorigin);

    if(getdvarint(@ "hash_c9c26bc31266dadb", 0) == 1) {
      outline::hudoutline_add_channel_internal("eagle_eye_enemy", 10, "outline_nodepth_red");
    }
  }

  self.combatinstances = [];

  if(!self.inspawncamera) {
    self.var_52451a3506366553 = undefined;
    self.platformoffset = undefined;
  }

  if(!isDefined(level.lastspawnpos)) {
    level.lastspawnpos = [];
  }

  level.lastspawnpos[self.team] = self.spawndata.spawnorigin;
  self.death_timer_length = 1023;

  if((fauxspawn || revivespawn) && isDefined(self.faux_spawn_stance)) {
    self setstance(self.faux_spawn_stance);
    self.faux_spawn_stance = undefined;
  }

  if(isai(self)) {
    player::_freezecontrols(1, undefined, "spawn");
  }

  self motionblurhqenable();

  if(getdvarint(@ "hash_204f67bbaa6705ea", 0) && getdvarint(@ "hash_35f4e6208a21198a", 1)) {
    self function_76025bf1685180e2(1);
  }

  if(!fauxspawn) {
    self painvisionon();
  }

  game_utility_mp::canparachutebecut(self);
  var_b34c8cbb8fd348 = !fauxspawn || self.faux_spawn_infected;
  [[level.onspawnplayer]](revivespawn);

  if(!isDefined(level.var_5092ad40df5693fd) || [[level.var_5092ad40df5693fd]]()) {
    self clearpredictedstreampos();
  }

  if(var_b34c8cbb8fd348) {
    if(isai(self)) {
      bots::bot_player_spawned();
    }

    if(isDefined(level.matchrecording_logevent)) {
      [[level.matchrecording_logevent]](self.clientid, self.team, "SPAWN", self.spawnpos[0], self.spawnpos[1], self.spawntime);
    }

    if(!isai(self) && !(isbrgamemode() && level.gametypebundle.var_4e6fb01eb6514cdc)) {
      thread totaldisttracking(self.spawndata.spawnorigin);
    }
  }

  if(!fauxspawn) {
    telemetry_utils::function_af2d366f9522f76f("callback_on_player_spawned", self);
    callback::callback("onPlayerSpawn_destroyEquipment");
    self.matchdatalifeindex = -1;

    if(telemetry_utils::is_valid_client(self)) {
      self.matchdatalifeindex = game["life_count"];
      game["life_count"]++;
    }

    self.lastmatchdatakillstreakindex = -1;

    if(getdvarint(@ "online_matchdata_enabled") != 0) {
      setmatchdata("lifeCount", game["life_count"]);
    }
  }

  if(isDefined(self.selectedspawnarea)) {
    analyticslog::logevent_spawnselectionchoice(self, self.selectedspawnarea);
  }

  equipment_mp::clearallequipment();
  assert(class::isvalidclass(self.class));
  class::setclass(self.class);

  if(isDefined(level.custom_giveloadout)) {
    self[[level.custom_giveloadout]](fauxspawn, revivespawn);
  } else if(var_4e8cbc900699220) {
    if(self.var_97174dbd51b73ea5) {
      var_32dbca3143d9c4a5 = level.sharedfuncs[#"tac_insert"][#"hash_1cd8856916e83d3f"];

      if(isDefined(var_32dbca3143d9c4a5)) {
        self thread[[var_32dbca3143d9c4a5]](revivespawn);
      }
    } else {
      class::giveloadout(self.team, self.class, undefined, undefined, revivespawn, undefined, undefined, undefined, {
        #var_69a82d773209c8e0: 1
      });
    }

    if(!isbrgamemode()) {
      if(!isDefined(self.perks["specialty_overcharge_field_upgrade"])) {
        supers_mp::function_7d55dcbfe177d86f(0);
        self.overclockcharge = undefined;
      }
    }

    if(isDefined(self.perks["specialty_survivor"])) {
      self.var_300ce019f5fb0cb0 = 0;
    }
  }

  if(getomnvar("ui_prematch_period")) {
    thread showgamemodeobjectivetext();
    thread function_7376357a50f8c839();

    if(isbrgamemode()) {
      thread function_ccdd146f3e6e3c82();
    }
  }

  if(!game["isLaunchChunk"]) {
    thread logstartingloadout();

    if(level.codcasterenabled && !self iscodcaster()) {
      thread function_23bd7fea624acc6f(self);
    }
  }

  if(game["roundsPlayed"] > 0) {
    if(!self.classrefreshed) {
      if(isDefined(self.class_num)) {
        self.classrefreshed = 1;
      }
    }
  }

  if(level.forcethirdperson) {
    player::setthirdpersondof(1);
  }

  if(isai(self)) {
    player::_freezecontrols(0, undefined, "spawn");
  }

  if(game["inLiveLobby"] || isbrgamemode() && !flags::gameflag("prematch_done")) {} else if(!flags::gameflag("prematch_done")) {
    allowprematchlook(self);
  } else {
    force = !self.hasspawned;
    player::_freezecontrols(0, force, "spawn");
    player::_freezelookcontrols(0, force);
  }

  if(!self.hasspawned) {
    gamelogic_mp::updatematchhasmorethan1playeromnvaronplayersfirstspawn();
    callback::callback(#"hash_6cd8138b7ddba849", {});
  }

  if(isDefined(self.pers["hasEarnedHardlineStreak"]) && self.pers["hasEarnedHardlineStreak"] == 0) {
    killstreaks::givestreakpoints(#"perk_package_activate", 3, 0);
  }

  self.hasspawned = 1;
  self.pers["hasSpawned"] = 1;
  profilestop();

  if(level.gametypebundle.var_5c4544fbd39f2bc3 > 0) {
    currentframe = function_8fc063681724727f();

    if(!isDefined(level.var_db04c0739d9ee86d[currentframe])) {
      level.var_db04c0739d9ee86d[currentframe] = 0;
    }

    level.var_db04c0739d9ee86d[currentframe]++;
    level.var_a97ce32d4d2a2f7a = currentframe;
  }

  waittillframeend();
  self.spawningafterremotedeath = undefined;
  self.delayedspawnedplayernotify = undefined;

  if(!level.disablespawncamera && isDefined(self.spawncameraent) || level.disablespawncamera && isDefined(self.spawncameraent) && (game_utility::getgametype() == "arm" || game_utility::getgametype() == "conflict")) {
    self.wasrevivespawn = revivespawn;
    self.delayedspawnedplayernotify = 1;
    self notify(#"hash_f0c57d91daecad44");
  }

  if(self.var_97174dbd51b73ea5) {
    self.wasrevivespawn = revivespawn;
    self.delayedspawnedplayernotify = 1;
    self notify(#"hash_4d0be4e33ca5350e");
  }

  if(!self.delayedspawnedplayernotify) {
    self notify(#"spawned_player");
    level notify(#"player_spawned", self, revivespawn);
    thread setspawnnotifyomnvar();
  }

  if(game_utility_mp::function_43d0b7eee27d70d(self) == "postgame") {
    assert(!level.intermission);
    gamelogic_mp::freezeplayerforroundend();
  }

  if((level.var_98dc8a7195ec7c4b ?? analyticslog::function_c0d649dd2c6fbce5()) && !fauxspawn) {
    if(analyticslog::analyticsdoesspawndataexist()) {
      level.spawncount += 1;
    } else {
      analyticslog::analyticsinitspawndata();
    }

    if(analyticslog::analyticssend_shouldsenddata(level.spawncount)) {
      if(isDefined(level.spawnglobals.spawnpointslist)) {
        analyticslog::analyticssend_spawnfactors(self, self.spawnpointslist, level.spawncount, self.spawndata.spawnpoint);
        analyticslog::analyticssend_spawntype(self.spawndata.spawnpoint.origin, self.team, self.lifeid, level.spawncount);
        analyticslog::analyticssend_spawnplayerdetails(self, self.spawndata.spawnpoint.origin, level.spawncount);
      }
    }

    self.lastspawnpoint = self.spawndata.spawnpoint;
  }

  if(!self.delayedspawnedplayernotify) {
    self.spawndata = undefined;
  }

  if(!isDefined(self.revive_chosenclass)) {
    thread class::updateinstantclassswapallowed();
  }

  if(game_utility_mp::function_4818e8dcc8c3ec96()) {
    self skydive_setbasejumpingstatus(1);
    self skydive_setdeploymentstatus(1);
  }

  player::setwind("1");
  self.spawninginprogress = 0;
  self.validspawn = 1;
  self notify(#"validate_spawn");

  if(self.var_78eccdb92a3a3896) {
    level thread game_utility::fadetoblackforplayerkeepui(self, 0, 0);
  }

  function_fab4eaf372554994(self);

  if(self.visibilitymode.darkbackgroundvalue) {
    utility::callsharedfunc(#"fullscreenfx", #"hash_382df7654f0561bd", {
      #postfxbundlename: % "cer_vismode_nosaturation"}, 1, 1);
  }

  if(!self.delayedspawnedplayernotify) {
    callback::callback(#"player_spawned", {
      #player: self, #revivespawn: revivespawn
    });
  }

  if(var_5d807c12a88ad75) {
    function_4624b982c75a6e90();
  }

  if(isautopilot(self) || self.pers[#"hash_1d057e7863454d0e"]) {
    level thread game_utility::fadetoblackforplayer(self, 0, 0);
    level thread game_utility::fadetoblackforplayerkeepui(self, 0, 0);
  }
}

function function_b2741fbfac0c8b8c(active) {
  self.fauxdead = active ? 1 : undefined;
  function_748b4335a908f089(istrue(active));
}

function function_748b4335a908f089(value) {
  if(value) {
    self.game_extrainfo |= 4096;
    return;
  }

  self.game_extrainfo &= ~4096;
}

function function_1243baf9662a3d80() {
  self notify(#"hash_b22ea369111eda63");
  self endon(#"hash_b22ea369111eda63");
  self endon(#"disconnect");
  flags::gameflagwait("prematch_done");
  self.var_b73925ccb5007bd8 = gettime();
}

function validatespawn() {
  self endon(#"disconnect");
  utility::waittill_any_timeout(1, "validate_spawn");

  if(!self.validspawn) {
    self.var_db6c8fd1b019f9b9 = #"timeout";
    kick(self getentitynumber(), &"exe/playerkicked");
  }
}

function function_c9e59c8ceebcab38() {
  return istrue(self.var_ac5db97304e5c267);
}

function enableoutline() {
  thread function_7291c0e817c418d4();
  thread function_470cb1856206b475();
}

function function_7291c0e817c418d4() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(!isDefined(self)) {
    return;
  }

  self.var_634290e8f865d746 = [];
  var_53815581e0ba5aa6 = spawnStruct();
  self.wasdriver = 0;
  self.isdriver = 0;
  thread isvehicledriver();
  outlinedenemies = [];

  while(true) {
    if(!self tagexists("tag_eye")) {
      waitframe();
      continue;
    }

    if(function_c9e59c8ceebcab38()) {
      waitframe();
      continue;
    }

    enemies = self getsightedplayers();

    if(!isDefined(enemies)) {
      continue;
    }

    for(i = 0; i < outlinedenemies.size; i++) {
      var_fee89c2a9b236735 = 0;
      var_cbc0493bff83382b = outlinedenemies[i];

      foreach(localenemy in enemies) {
        if(var_cbc0493bff83382b == localenemy) {
          var_fee89c2a9b236735 = 1;
          break;
        }
      }

      if(!var_fee89c2a9b236735) {
        if(isent(var_cbc0493bff83382b)) {
          var_cbc0493bff83382b outline::function_a232cd494502454d(self, "target acquisition transparent", 1);
          var_cbc0493bff83382b outline::function_a232cd494502454d(self, "target acquisition", 1);
        }

        outlinedenemies[i] = undefined;
      }
    }

    outlinedenemies = function_5713d46873b29625(outlinedenemies);

    if(self.isdriver) {
      if(!self.wasdriver) {
        foreach(localenemy in enemies) {
          localenemy outline::function_a232cd494502454d(self, "target acquisition", 1);
        }

        self.wasdriver = 1;
      }

      waitframe();
      continue;
    }

    function_a2cae108f3853cc1(var_53815581e0ba5aa6);
    var_ff38de2209af3a3d = isbrgamemode();

    foreach(localenemy in enemies) {
      if(var_ff38de2209af3a3d) {
        if(isDefined(localenemy.haslanded) && !localenemy.haslanded) {
          continue;
        }
      }

      if(isDefined(self.var_634290e8f865d746[localenemy.clientid])) {
        self.var_634290e8f865d746[localenemy.clientid].visible = 1;
      } else {
        self.var_634290e8f865d746[localenemy.clientid] = spawnStruct();
        self.var_634290e8f865d746[localenemy.clientid].enemyentity = localenemy;
        self.var_634290e8f865d746[localenemy.clientid].finishtimer = 0;
        thread function_56a24b40fbccbaa1(localenemy);
      }

      enable_outline = 0;
      viewpos = localenemy gettagorigin("j_spinelower") - self gettagorigin("tag_eye");
      disttoplayer = length(viewpos);

      if(self.var_634290e8f865d746[localenemy.clientid].finishtimer) {
        if(disttoplayer < var_53815581e0ba5aa6.maxdist && disttoplayer > getdvarfloat(@ "hash_1adfe2e839bc58a6")) {
          angle = math::anglebetweenvectors(viewpos, anglesToForward(self getplayerangles()));

          if(angle < var_53815581e0ba5aa6.maxangle) {
            enable_outline = 1;
          }
        }
      }

      var_ae7252a7c66ff7ce = !isbot(self) ? getdvarint(@ "hash_87485eca39b418a6", 1) == 1 && self function_57413eeef54cb2cd() : 1;

      if(var_ae7252a7c66ff7ce && enable_outline) {
        localenemy outline::function_a232cd494502454d(self, "target acquisition transparent", 1);
        localenemy outline::hudoutline_enable_internal(self, "target acquisition");
      } else {
        localenemy outline::function_a232cd494502454d(self, "target acquisition", 1);
        localenemy outline::hudoutline_enable_internal(self, "target acquisition transparent");
      }

      var_d069cb9629a4bf44 = 0;

      foreach(var_3be30283560a7bc0 in outlinedenemies) {
        if(var_3be30283560a7bc0 == localenemy) {
          var_d069cb9629a4bf44 = 1;
          break;
        }
      }

      if(!var_d069cb9629a4bf44) {
        outlinedenemies[outlinedenemies.size] = localenemy;
      }
    }

    timersarraykeys = getarraykeys(self.var_634290e8f865d746);

    foreach(var_9cad7b3e3b16ee05 in timersarraykeys) {
      if(isDefined(self.var_634290e8f865d746[var_9cad7b3e3b16ee05].visible) && !self.var_634290e8f865d746[var_9cad7b3e3b16ee05].visible) {
        self.var_634290e8f865d746[var_9cad7b3e3b16ee05].enemyentity notify("out_of_sight_" + self.clientid);
        self.var_634290e8f865d746[var_9cad7b3e3b16ee05] = undefined;
        continue;
      }

      self.var_634290e8f865d746[var_9cad7b3e3b16ee05].visible = 0;
    }

    waitframe();
  }
}

function function_6ea87ad28b31cae1() {
  teammates = teams::getteamdata(self.team, "players");

  foreach(player in teammates) {
    if(player == self) {
      continue;
    }

    player outline::function_a232cd494502454d(self, "teammate outlines", 1);
  }
}

function function_470cb1856206b475() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(!isDefined(self)) {
    return;
  }

  maxdistance = getdvarfloat(@ "hash_dde5893bef72aafa", 4000);

  while(true) {
    if(!self tagexists("tag_eye")) {
      waitframe();
      continue;
    }

    teammates = teams::getteamdata(self.team, "players");

    foreach(player in teammates) {
      if(!isDefined(player) || player == self) {
        continue;
      }

      if(!isDefined(player gettagorigin("j_spinelower", 1))) {
        continue;
      }

      viewpos = player gettagorigin("j_spinelower") - self gettagorigin("tag_eye");
      disttoplayer = length(viewpos);

      if(getdvarint(@ "hash_e52b5e6aa3bc54b1", 1) == 1 && disttoplayer < maxdistance && self function_1b85550aef30c475()) {
        player outline::hudoutline_enable_internal(self, "teammate outlines");
        continue;
      }

      player outline::function_a232cd494502454d(self, "teammate outlines", 1);
    }

    waitframe();
  }
}

function isvehicledriver() {
  self endon(#"death_or_disconnect");

  while(true) {
    message = utility::waittill_any_timeout(1, "vehicle_enter", "vehicle_change_seat", "vehicle_exit");

    if(self.wasdriver && message == "vehicle_exit") {
      self.wasdriver = 0;
      self.isdriver = 0;
      continue;
    }

    if(message == "vehicle_enter") {
      self.isdriver = vehicle_occupancy::function_3080323254ba6900(self);
      continue;
    }

    if(message == "vehicle_change_seat") {
      self.wasdriver = self.isdriver;
      self.isdriver = vehicle_occupancy::function_3080323254ba6900(self);
    }
  }
}

function function_56a24b40fbccbaa1(localenemy) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  localenemy endon(#"death_or_disconnect");
  localenemy endon("out_of_sight_" + self.clientid);
  wait getdvarfloat(@ "hash_babf297f40ef9792", 1.5);
  self.var_634290e8f865d746[localenemy.clientid].finishtimer = 1;
}

function function_a2cae108f3853cc1(var_53815581e0ba5aa6) {
  isads = self playerads() > 0.5;
  var_26e23e177510df89 = self function_17fdc69f02da1f1d();
  var_53815581e0ba5aa6.minangle = getdvarfloat(@ "hash_82bf79a286a47409", 1);

  if(isads && isDefined(var_26e23e177510df89) && var_26e23e177510df89 < 6) {
    var_fd767c460577493b = getdvarfloat(@ "hash_9166b379c429ca44");
    var_bbd4f1546efbf36a = getdvarfloat(@ "hash_b04f78259746bfaa", 7);
    var_53815581e0ba5aa6.maxdist = var_fd767c460577493b * (1 + getdvarfloat(@ "hash_bd6366aa8fdd2c54", 0.35 * var_26e23e177510df89));
    var_53815581e0ba5aa6.maxangle = var_bbd4f1546efbf36a;

    if(var_26e23e177510df89 > 0) {
      var_53815581e0ba5aa6.maxangle -= 1 + var_26e23e177510df89 * 0.7;
    }

    return;
  }

  var_53815581e0ba5aa6.maxdist = getdvarfloat(@ "hash_d9a3414a981b1b5a");
  var_53815581e0ba5aa6.maxangle = getdvarfloat(@ "hash_7544939a6ec22268", 12);
}

function logloadoutcopy(killer) {
  if(isDefined(killer)) {
    self dlog_recordplayerevent("dlog_event_loadout_copy", ["receiver_player_client_id", self.clientid, "receiver_gamertag", self.name, "giver_player_client_id", killer.clientid, "giver_gamertag", killer.name]);
  }
}

function logstartingloadout() {
  if(flags::gameflag("prematch_done")) {
    return;
  }

  if(!isDefined(self.curclass)) {
    return;
  }

  if(self.curclass == "juggernaut") {
    return;
  }

  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  class::function_cc134deb92601b32(self.classstruct);
  flags::gameflagwait("prematch_done");

  if(isDefined(level.var_b4168e1409511b77)) {
    throttle::throttle_wait_in_queue(level.var_b4168e1409511b77, self);
  }

  class::loadout_lognewlygivenloadout(self.globalstruct, self.classstruct, self.curclass);
}

function notifyreviveregen() {
  self endon(#"disconnect");
  self waittill(#"spawned_player");
  waitframe();
  playerhealth::forcehealthregen(self, 1);
}

function setspawnnotifyomnvar() {
  self endon(#"disconnect");
  waitframe();
  self setclientomnvar("ui_player_spawned_notify", gettime());
}

function playerprematchallow(allow) {
  if(!allow) {
    val::set("prematch", "allow_movement", 0);
    val::set("prematch", "fire", 0);
    val::set("prematch", "offhand_weapons", 0);
    val::set("prematch", "offhand_primary_weapons", 0);
    val::set("prematch", "offhand_secondary_weapons", 0);
    val::set("prematch", "force_enable_offhand_sprays", 1);
    val::set("prematch", "supers", 0);
    val::set("prematch", "allow_jump", 0);
    val::set("prematch", "melee", 0);
    val::set("prematch", "sprint", 0);
    val::set("prematch", "killstreaks", 0);
    val::set("prematch", "usability", 0);
    val::set("prematch", "allow_meleegrapple", 0);
    val::set("prematch", "allow_throwweapon", 0);

    if(level.var_6673aa86c64b71b) {
      player::_freezelookcontrols(1);
    }

    if(!level.disablemount) {
      val::set("prematch_mount", "mount_top", 0);
      val::set("prematch_mount", "mount_side", 0);
    }

    if(level.var_30f4ed96883cd0b8) {
      val::set("prematch", "weapon_switch", 0);
    }

    return;
  }

  val::reset_all("prematch");

  if(!level.disablemount) {
    val::reset_all("prematch_mount");
  }

  if(level.var_6673aa86c64b71b) {
    player::_freezelookcontrols(0);
  }

  self notify(#"hash_193e233f169e993f");
}

function allowprematchlook(player) {
  player[[level.prematchallowfunc]](0);
  player.prematchlook = 1;
}

function clearprematchlook(player) {
  if(player.prematchlook && !level.gameended) {
    player[[level.prematchallowfunc]](1);
    player.prematchlook = undefined;
  }
}

function waitforversusmenudone() {
  level endon(#"prematch_over");
  self endon(#"versus_menu_done");

  for(;;) {
    self waittill(#"luinotifyserver", result, value);

    if(result == "versus_done") {
      self notify(#"versus_menu_done");
    }
  }
}

function function_5b6c338ab843939f() {
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"player"][#"hash_2d419a6536e7a794"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]]();
  }

  var_8d825f0657a9c427 = armor::function_22290101992e4874();
  var_8321281b798aa509 = 0;

  if(utility::issharedfuncdefined(#"backpack", #"gettotalitemcountinbag")) {
    lootid = loot::function_d3e3bcaea591a6a2("brloot_armor_plate");
    var_8321281b798aa509 = [[utility::getsharedfunc(#"backpack", #"gettotalitemcountinbag")]](lootid);
  }

  var_84abc69dc7f8968d = var_8d825f0657a9c427 + var_8321281b798aa509;
  codcasterclientmatchdata::function_ee35d29284860183(20, var_84abc69dc7f8968d);
  var_a7ad91e89a3dde85 = 0;

  if(isDefined(self.gasmaskhealth) && isDefined(self.gasmaskmaxhealth)) {
    var_a7ad91e89a3dde85 = (self.gasmaskhealth + 1) / self.gasmaskmaxhealth;
  }

  codcasterclientmatchdata::function_ee35d29284860183(21, var_a7ad91e89a3dde85);
  hasselfrevivetoken = laststand::hasselfrevivetoken();
  codcasterclientmatchdata::function_ee35d29284860183(22, hasselfrevivetoken);
}

function function_23bd7fea624acc6f(player) {
  player endon(#"death_or_disconnect");

  for(;;) {
    if(isDefined(player.primaryweaponobj) && !(player.primaryweaponobj === player.var_709577f800a50e3b)) {
      player setclientweaponinfo(0, getcompleteweaponname(player.primaryweaponobj));
      player.var_709577f800a50e3b = player.primaryweaponobj;
    }

    if(isDefined(player.secondaryweaponobj) && !(player.secondaryweaponobj === player.var_d0dcd97d91a4a748)) {
      player setclientweaponinfo(1, getcompleteweaponname(player.secondaryweaponobj));
      player.var_d0dcd97d91a4a748 = player.secondaryweaponobj;
    }

    player updatemlgammoinfo();
    player updatecurrentweapon();
    player function_5b6c338ab843939f();
    wait 0.05;
  }
}

function function_1c192fb84f87316d() {
  var_9ebd5d8856246063 = utility::getStructArray("camera_intro", "targetname");

  if(!isDefined(var_9ebd5d8856246063) || var_9ebd5d8856246063.size == 0) {
    var_9ebd5d8856246063 = [];
    var_9ebd5d8856246063[0] = spawnStruct();
    var_9ebd5d8856246063[0].origin = (0, 0, 0);
    var_9ebd5d8856246063[0].angles = (0, 0, 0);
  }

  mapname = game_utility::getmapname();

  switch (mapname) {
    case #"hash_a62df42a13dad323":
      var_9ebd5d8856246063[0].origin = (1606.95, 2238.61, 958.77);
      var_9ebd5d8856246063[0].angles = (17, 215, -4.14);
      break;
    case #"hash_81c63d549bea3339":
      var_9ebd5d8856246063[0].origin = (310, -627, 279);
      var_9ebd5d8856246063[0].angles = (4, 196, 0);
      break;
    case #"hash_8eb456b9e1d842c7":
      var_9ebd5d8856246063[0].origin = (1867, -2487, 664);
      var_9ebd5d8856246063[0].angles = (15, 118, 0);
      break;
    case #"hash_9c2fdccb75b37f7e":
      var_9ebd5d8856246063[0].origin = (-856, 2771, 1030);
      var_9ebd5d8856246063[0].angles = (18, 313, 0);
      break;
    case #"hash_a8186a9f8bd241d6":
      var_9ebd5d8856246063[0].origin = (691, -536, 223);
      var_9ebd5d8856246063[0].angles = (9, 159, 0);
      var_9ebd5d8856246063[1] = spawnStruct();
      var_9ebd5d8856246063[1].origin = (428, 508, 14);
      var_9ebd5d8856246063[1].angles = (0, 182, 0);
      break;
    case #"hash_d369b0ca801c4b63":
      var_9ebd5d8856246063[0].origin = (1260, 203, 239);
      var_9ebd5d8856246063[0].angles = (15, 189, 0);
      var_9ebd5d8856246063[1] = spawnStruct();
      var_9ebd5d8856246063[1].origin = (-582, -154, 64);
      var_9ebd5d8856246063[1].angles = (0, 137, 0);
      break;
    case #"hash_89cd8aae588a4328":
      var_9ebd5d8856246063[0].origin = (2446, 19, 377);
      var_9ebd5d8856246063[0].angles = (24, 178, 0);
      var_9ebd5d8856246063[1] = spawnStruct();
      var_9ebd5d8856246063[1].origin = (435, 11, 15);
      var_9ebd5d8856246063[1].angles = (0, 0, 0);
      break;
    case #"hash_51f2bb9a988ac56a":
      var_9ebd5d8856246063[0].origin = (254, 1651, 353);
      var_9ebd5d8856246063[0].angles = (10, 253, 0);
      var_9ebd5d8856246063[1] = spawnStruct();
      var_9ebd5d8856246063[1].origin = (231, -1024, 37);
      var_9ebd5d8856246063[1].angles = (353, 89, 0);
      break;
    case #"hash_a11e6e81ea219453":
    case #"hash_ce2681671c034722":
      var_9ebd5d8856246063[0].origin = (-36200, -25850, 2000);
      var_9ebd5d8856246063[0].angles = (25, 70, 0);
      break;
    case #"hash_5586b38644ed9b26":
      var_9ebd5d8856246063[0].origin = (-8982.57, -51049.3, 2653.06);
      var_9ebd5d8856246063[0].angles = (14, 59, 0);
      break;
  }

  return var_9ebd5d8856246063;
}

function spawnspectatormapcam(cameraoverride) {
  var_b37687b20ada7bbf = 6;
  var_45d1c75d0359d386 = 4;
  var_c3e665445ce41afc = 4;
  var_6eb3c9ab18f19809 = 0;
  self endon(#"disconnect");

  if(isai(self)) {
    return;
  }

  if(level.splitscreen || self issplitscreenplayer()) {
    self setclientdvars(@ "cg_fovscale", "0.65");
  } else {
    self setclientdvars(@ "cg_fovscale", "1");
  }

  self setclientomnvar("ui_mapshot_camera", 1);
  self lerpfovbypreset("mapflyover");
  var_9ebd5d8856246063 = function_1c192fb84f87316d();

  if(var_9ebd5d8856246063.size == 0 || flags::gameflag("infil_will_run")) {
    self visionsetfadetoblackforplayer("", 0.75);
    return;
  }

  var_67e2060d64615ca7 = undefined;
  endpoint = undefined;
  var_c213e04cb176f44f = undefined;
  setspawnvariables();
  lower_message::setlowermessageomnvar("clear_lower_msg");
  player::updatesessionstate("spectator");
  self.pers["team"] = "spectator";
  self.team = "spectator";
  player::clearkillcamstate();
  self.friendlydamage = undefined;
  resetuidvarsonspectate();

  foreach(entry in level.teamnamelist) {
    self allowspectateteam(entry, 0);
  }

  self allowspectateteam("freelook", 0);
  self allowspectateteam("none", 0);

  if(isDefined(var_9ebd5d8856246063) && var_9ebd5d8856246063.size > 1 && !var_6eb3c9ab18f19809) {
    var_41322d1ff0c48d21 = randomintrange(0, var_9ebd5d8856246063.size - 1);
    var_67e2060d64615ca7 = var_9ebd5d8856246063[var_41322d1ff0c48d21];
  } else if(isDefined(var_9ebd5d8856246063)) {
    var_67e2060d64615ca7 = var_9ebd5d8856246063[0];

    if(var_6eb3c9ab18f19809) {
      var_c213e04cb176f44f = var_9ebd5d8856246063[1];
    }
  } else {
    assertmsg("<dev string:x1ec>");
  }

  var_67e2060d64615ca7.fil = 1;
  player::_freezecontrols(1, undefined, "spectatorMapCam");
  self setspectatedefaults(var_67e2060d64615ca7.origin, var_67e2060d64615ca7.angles);
  self spawn(var_67e2060d64615ca7.origin, var_67e2060d64615ca7.angles);
  player::printspawnmessage("playerlogic::spawnSpectatorMapCam() !!!CODE SPAWN!!! @" + var_67e2060d64615ca7.origin);
  var_b39c953c4add67ea = spawn("script_model", var_67e2060d64615ca7.origin);
  var_b39c953c4add67ea setModel("tag_origin");
  var_b39c953c4add67ea.angles = var_67e2060d64615ca7.angles;
  var_66bafc3b57259650 = undefined;

  if(var_6eb3c9ab18f19809) {
    var_66bafc3b57259650 = spawn("script_model", var_c213e04cb176f44f.origin);
    var_66bafc3b57259650 setModel("tag_origin");
    var_66bafc3b57259650.angles = var_c213e04cb176f44f.angles;
  }

  thread waitforversusmenudone();

  if(cameraoverride == 99) {
    result = "debug";
    println("<dev string:x206>");
  } else if(flags::gameflag("prematch_done")) {
    result = "prematch_over";
  } else if(self.versusdone) {
    result = "versus_menu_done";
  } else {
    result = utility::waittill_any_timeout(2, "versus_menu_done", "prematch_over");
  }

  if(result == "timeout") {
    if(flags::gameflag("prematch_done")) {
      result = "prematch_over";
    } else {
      result = "versus_menu_done";
    }
  }

  if(result == "prematch_over") {
    self visionsetfadetoblackforplayer("", 0.75);
    return;
  }

  if(self issplitscreenplayer() && self issplitscreenplayerprimary()) {
    otherplayer = self getothersplitscreenplayer();
    otherplayer notify(#"versus_menu_done");
    waitframe();
  }

  self cameralinkTo(var_b39c953c4add67ea, "tag_origin", 1);
  self notify(#"hash_9444ed845fd6c055");

  switch (level.mapname) {
    case #"hash_7ac8036cc19377e5":
      var_b39c953c4add67ea scriptmodelplayanimdeltamotion("iw7_mp_intro_camera_parkour");
      self visionsetfadetoblackforplayer("", 0.75);
      self playlocalsound("mp_camera_intro_whoosh");
      wait var_b37687b20ada7bbf - 0.25;
      return;
    default:
      break;
  }

  wait 0.25;
  self visionsetfadetoblackforplayer("", 0.75);
  self playlocalsound("mp_camera_intro_whoosh");
  curpoint = var_67e2060d64615ca7;
  endpoint[0] = spawnStruct();

  if(isDefined(var_67e2060d64615ca7.target)) {
    endpoint[0] = utility::getStruct(var_67e2060d64615ca7.target, "targetname");
  } else {
    endpoint[0].origin = (0, 0, 0);
    endpoint[0].angles = (0, 0, 0);
  }

  switch (level.mapname) {
    case #"hash_a62df42a13dad323":
      endpoint[0].origin = (1925, -857, 1033);
      endpoint[0].angles = (362, 127, 0);
      break;
    case #"hash_81c63d549bea3339":
      endpoint[0].origin = (-399, -1457, 667);
      endpoint[0].angles = (15, 57, 0);
      break;
    case #"hash_8eb456b9e1d842c7":
      endpoint[0].origin = (1422, 2073, 464);
      endpoint[0].angles = (6, 236, 0);
      break;
    case #"hash_9c2fdccb75b37f7e":
      endpoint[0].origin = (1559, 1586, 1030);
      endpoint[0].angles = (30, 234, 0);
      break;
    case #"hash_a8186a9f8bd241d6":
      endpoint[0].origin = (921, 300, 223);
      endpoint[0].angles = (8, 202, 0);
      endpoint[1] = spawnStruct();
      endpoint[1].origin = (415, 372, 14);
      endpoint[1].angles = (3, 179, 0);
      break;
    case #"hash_d369b0ca801c4b63":
      endpoint[0].origin = (714, 440, 167);
      endpoint[0].angles = (13, 205, 0);
      endpoint[1] = spawnStruct();
      endpoint[1].origin = (-859, -349, 75);
      endpoint[1].angles = (7, 104, 0);
      break;
    case #"hash_89cd8aae588a4328":
      endpoint[0].origin = (1952, 354, 77);
      endpoint[0].angles = (6, 208, 0);
      endpoint[1] = spawnStruct();
      endpoint[1].origin = (906, 9, 15);
      endpoint[1].angles = (0, 0, 0);
      var_6eb3c9ab18f19809 = 1;
      break;
    case #"hash_51f2bb9a988ac56a":
      endpoint[0].origin = (-1332, 483, 252);
      endpoint[0].angles = (11, 313, 0);
      endpoint[1] = spawnStruct();
      endpoint[1].origin = (65, -547, 351);
      endpoint[1].angles = (16, 83, 0);
      break;
    case #"hash_a11e6e81ea219453":
    case #"hash_ce2681671c034722":
      endpoint[0].origin = (-30200, -23550, 2000);
      endpoint[0].angles = (25, 150, 0);
      break;
    case #"hash_5586b38644ed9b26":
      endpoint[0].origin = (6444.48, -46895.7, 2653.06);
      endpoint[0].angles = (16, 117, 0);
      break;
  }

  totaldistance = 0;

  while(true) {
    if(isDefined(curpoint.speedadjust)) {
      speedadjustment = 1 / curpoint.speedadjust;
      nodedistance = speedadjustment * distance(curpoint.origin, endpoint[0].origin);
    } else {
      nodedistance = distance(curpoint.origin, endpoint[0].origin);
    }

    totaldistance += nodedistance;
    curpoint.distancetotarg = nodedistance;
    curpoint = endpoint[0];

    if(isDefined(curpoint.target)) {
      endpoint[0] = utility::getStruct(curpoint.target, "targetname");
      continue;
    }

    break;
  }

  curpoint.eol = 1;
  curpoint = var_67e2060d64615ca7;

  if(isDefined(var_67e2060d64615ca7.target)) {
    endpoint[0] = utility::getStruct(var_67e2060d64615ca7.target, "targetname");
  } else {
    endpoint[0].origin = (0, 0, 0);
    endpoint[0].angles = (0, 0, 0);
  }

  if(totaldistance > 0) {
    while(true) {
      var_ee0afab2957428bf = curpoint.distancetotarg / totaldistance;
      timetomove = var_6eb3c9ab18f19809 ? var_ee0afab2957428bf * var_45d1c75d0359d386 : var_ee0afab2957428bf * var_b37687b20ada7bbf;

      if(isDefined(endpoint[0].eol)) {
        decel = timetomove / 2;
      } else {
        decel = 0;
      }

      if(isDefined(curpoint.fil)) {
        accel = timetomove / 2;
      } else {
        accel = 0;
      }

      var_b39c953c4add67ea moveTo(endpoint[0].origin, timetomove, accel, decel);
      var_b39c953c4add67ea rotateTo(endpoint[0].angles, timetomove, accel, decel);

      if(isDefined(endpoint[0].eol)) {
        halftime = int(timetomove / 2);
        wait halftime;
        wait halftime;
      } else {
        wait timetomove;
      }

      curpoint = endpoint[0];

      if(isDefined(curpoint.target)) {
        endpoint[0] = utility::getStruct(curpoint.target, "targetname");
        continue;
      }

      break;
    }
  }

  if(var_6eb3c9ab18f19809) {
    totaldistance = 0;
    var_7ad93c516d084e10 = var_c213e04cb176f44f;
    self spawn(var_c213e04cb176f44f.origin, var_c213e04cb176f44f.angles);
    self cameralinkTo(var_66bafc3b57259650, "tag_origin", 1);
    wait 0.25;
    self visionsetfadetoblackforplayer("", 0.75);
    self playlocalsound("mp_camera_intro_whoosh");

    while(true) {
      if(isDefined(var_7ad93c516d084e10.speedadjust)) {
        speedadjustment = 1 / var_7ad93c516d084e10.speedadjust;
        nodedistance = speedadjustment * distance(var_7ad93c516d084e10.origin, endpoint[1].origin);
      } else {
        nodedistance = distance(var_7ad93c516d084e10.origin, endpoint[1].origin);
      }

      totaldistance += nodedistance;
      var_7ad93c516d084e10.distancetotarg = nodedistance;

      if(isDefined(var_7ad93c516d084e10.target)) {
        endpoint[1] = utility::getStruct(curpoint.target, "targetname");
        continue;
      }

      break;
    }

    var_7ad93c516d084e10.eol = 1;
    var_7ad93c516d084e10.fil = 1;
    endpoint[1].eol = 1;

    while(true) {
      var_ee0afab2957428bf = var_7ad93c516d084e10.distancetotarg / totaldistance;
      timetomove = var_6eb3c9ab18f19809 ? var_ee0afab2957428bf * var_c3e665445ce41afc : var_ee0afab2957428bf * var_b37687b20ada7bbf;

      if(isDefined(endpoint[1].eol)) {
        decel = timetomove / 2;
      } else {
        decel = 0;
      }

      if(isDefined(var_7ad93c516d084e10.fil)) {
        accel = timetomove / 2;
      } else {
        accel = 0;
      }

      var_66bafc3b57259650 moveTo(endpoint[1].origin, timetomove, accel, decel);
      var_66bafc3b57259650 rotateTo(endpoint[1].angles, timetomove, accel, decel);

      if(isDefined(endpoint[1].eol)) {
        halftime = int(timetomove / 2);
        wait halftime;
        wait halftime;
      } else {
        wait timetomove;
      }

      var_7ad93c516d084e10 = endpoint[1];

      if(isDefined(var_7ad93c516d084e10.target)) {
        endpoint[1] = utility::getStruct(var_7ad93c516d084e10.target, "targetname");
        continue;
      }

      break;
    }
  }

  player::_freezecontrols(0, undefined, "spectatorMapCam");
  self.startcament = var_b39c953c4add67ea;
  self setclientomnvar("ui_mapshot_camera", 0);
}

function spawnspectator(origin, angles, gameended) {
  self notify(#"spawned");
  self notify(#"end_respawn");
  self notify(#"joined_spectators");
  level notify(#"joined_spectators", self);
  self.spawnedasspectator = 1;
  self.waitingtospawnamortize = 0;
  self.waitingtospawn = 0;

  if(isDefined(self.deathspectatepos)) {
    origin = self.deathspectatepos;
    angles = vectortoangles(self.origin - self.deathspectatepos);
  }

  if(isDefined(self.startcament) && !isDefined(origin)) {
    origin = self.startcament.origin;
    angles = self.startcament.angles;
    self.startcament delete();
  }

  if(isDefined(self.team)) {
    teams::validatealivecount("spectator", self.team, self, "spawnSpectator");
  }

  in_spawnspectator(origin, angles, gameended);
  thread callback::callback(#"hash_cf8e2b764bcea899");
}

function respawn_asspectator(origin, angles) {
  if(isDefined(self.deathspectatepos)) {
    origin = self.deathspectatepos;

    if(isDefined(self.deathspectateangles)) {
      angles = self.deathspectateangles;
    } else {
      angles = vectortoangles(self.origin - self.deathspectatepos);
    }
  }

  in_spawnspectator(origin, angles);
}

function in_spawnspectator(origin, angles, gameended) {
  setspawnvariables();
  var_1e074d485eb927a7 = self.pers["team"];

  if(isDefined(var_1e074d485eb927a7) && (var_1e074d485eb927a7 == "spectator" || var_1e074d485eb927a7 == "codcaster") && !level.gameended) {
    lower_message::setlowermessageomnvar("clear_lower_msg");
  }

  self.var_f180f5a67f79ba56 = 1;
  class::loadout_clearperks();
  player::updatesessionstate("spectator");
  player::clearkillcamstate();
  self.friendlydamage = undefined;
  self.var_f180f5a67f79ba56 = undefined;
  resetuidvarsonspectate();
  spectating::setspectatepermissions();
  onspawnspectator(origin, angles, gameended);

  if(level.teambased && !level.splitscreen && !self issplitscreenplayer()) {
    player::setdof_spectator();
  }
}

function getplayerfromclientnum(clientnum) {
  if(clientnum < 0) {
    return;
  }

  for(i = 0; i < level.players.size; i++) {
    if(level.players[i] getentitynumber() == clientnum) {
      return level.players[i];
    }
  }
}

function onspawnspectator(origin, angles, gameended) {
  if(isDefined(origin) && isDefined(angles)) {
    self setspectatedefaults(origin, angles);
    self spawn(origin, angles);
    player::printspawnmessage("playerlogic::onSpawnSpectator() !!!CODE SPAWN!!! @" + origin);
    return;
  }

  spawnpoint = getspectatepoint();

  if(level.usespawnselection) {
    if(level.usestaticspawnselectioncamera) {
      spawnpoint = spawnselection::getstaticcameraposition(self.sessionteam);
    } else if(self.sessionteam == "allies") {
      ref = "gw_fob_alliesHQ";
      spawnpoint = level.spawncameras[ref]["allies"];
    } else if(self.sessionteam == "axis") {
      ref = "gw_fob_axisHQ";
      spawnpoint = level.spawncameras[ref]["axis"];
    }
  }

  var_b98bba65a2a3a72 = 8;

  if(isDefined(level.camerapos) && level.camerapos.size) {
    for(i = 0; i < level.camerahighestindex + 1 && i < var_b98bba65a2a3a72; i++) {
      if(!(isDefined(level.camerapos[i]) && isDefined(level.cameraang[i]))) {
        continue;
      }

      self setmlgcameradefaults(i, level.camerapos[i], level.cameraang[i]);
      level.cameramapobjs[i].origin = level.camerapos[i];
      level.numbermapobjs[i].origin = level.camerapos[i];
      level.cameramapobjs[i].angles = level.cameraang[i];
      level.numbermapobjs[i].angles = level.cameraang[i];
    }
  } else {
    for(i = 0; i < var_b98bba65a2a3a72; i++) {
      self setmlgcameradefaults(i, spawnpoint.origin, spawnpoint.angles);
    }
  }

  self setspectatedefaults(spawnpoint.origin, spawnpoint.angles);

  if(isDefined(gameended)) {
    self allowspectateteam("freelook", 1);
    self allowspectateteam("none", 1);
  }

  if(game_utility_mp::isgroundwarcoremode() && !self.hasspawned) {
    self function_e19ccf4da1a61ba7(spawnpoint.origin);
  }

  self spawn(spawnpoint.origin, spawnpoint.angles);
  player::printspawnmessage("playerlogic::onSpawnSpectator() !!!CODE SPAWN!!! @" + spawnpoint.origin);
}

function getspectatepoint() {
  if(game_utility::getgametype() == "gwtdm" && isDefined(level.spawncameras["default"])) {
    return level.spawncameras["default"][self.sessionteam];
  }

  if(game_utility::getgametype() == "brtdm") {
    return level.brtdm_config.spectatepoint;
  }

  if(level.var_49876561ccb7f1db && level.var_49876561ccb7f1db[self.team ?? self.sessionteam]) {
    return level.var_49876561ccb7f1db[self.team ?? self.sessionteam];
  }

  if(!isDefined(level.var_bbbbf0bb846fd456)) {
    spawnpoints = getEntArray("mp_global_intermission", #classname);
    assert(spawnpoints.size, "<dev string:x213>");
    validspawnpoints = [];

    if(namespace_6c750c29e7368686::is_enabled()) {
      foreach(point in spawnpoints) {
        if(!isDefined(point.script_noteworthy)) {
          spawnpoints = arrayremove(spawnpoints, point);
        }
      }
    }

    if(isDefined(game_utility::getlocaleid())) {
      if(level.localeid == "locale_6") {
        spawnpoint = spawn("script_origin", (25642, -26550, 1818));
        spawnpoint.targetname = "getSpectatePoint";
        spawnpoint.script_noteworthy = level.localeid;
        spawnpoint.angles = (14, 101, 0);
        spawnpoints[spawnpoints.size] = spawnpoint;
      } else if(level.localeid == "locale_3") {
        spawnpoint = spawn("script_origin", (34440, -18522, 995));
        spawnpoint.targetname = "getSpectatePoint";
        spawnpoint.script_noteworthy = level.localeid;
        spawnpoint.angles = (10, 281, 0);
        spawnpoints[spawnpoints.size] = spawnpoint;
      } else if(level.localeid == "locale_deadtown" || level.localeid == "locale_deadtown2" || level.localeid == "locale_deadtown3") {
        spawnpoint = spawn("script_origin", (-34210, -37830, 9200));
        spawnpoint.targetname = "getSpectatePoint";
        spawnpoint.script_noteworthy = level.localeid;
        spawnpoint.angles = (36, 138, 0);
        spawnpoints[spawnpoints.size] = spawnpoint;
      } else if(level.localeid == "locale_farmland" || level.localeid == "locale_farmland2") {
        spawnpoint = spawn("script_origin", (-33600, -45460, 9000));
        spawnpoint.targetname = "getSpectatePoint";
        spawnpoint.script_noteworthy = level.localeid;
        spawnpoint.angles = (36, 17, 0);
        spawnpoints[spawnpoints.size] = spawnpoint;
      } else if(level.localeid == "locale_entertainment1") {
        spawnpoint = spawn("script_origin", (23310, -37300, 12325));
        spawnpoint.targetname = "getSpectatePoint";
        spawnpoint.script_noteworthy = level.localeid;
        spawnpoint.angles = (52, 160, 0);
        spawnpoints[spawnpoints.size] = spawnpoint;
      }

      foreach(spawnpoint in spawnpoints) {
        if(spawnpoint.script_noteworthy == level.localeid) {
          validspawnpoints[validspawnpoints.size] = spawnpoint;
          continue;
        }

        spawnpoint delete();
      }
    } else {
      foreach(spawnpoint in spawnpoints) {
        if(!isDefined(spawnpoint.script_noteworthy) || !issubstr(spawnpoint.script_noteworthy, "locale")) {
          validspawnpoints[validspawnpoints.size] = spawnpoint;
          continue;
        }

        spawnpoint delete();
      }
    }

    if(validspawnpoints.size == 0) {
      assert(validspawnpoints.size, "<dev string:x240>");
      spawnpoint = spawn("script_origin", (0, 0, 0));
      spawnpoint.targetname = "getSpectatePoint";
      spawnpoint.angles = (0, 0, 0);
      validspawnpoints[validspawnpoints.size] = spawnpoint;
    }

    level.var_bbbbf0bb846fd456 = validspawnpoints;
  }

  spawnpoint = spawnlogic::getspawnpoint_random(level.var_bbbbf0bb846fd456);
  return spawnpoint;
}

function spawnintermission(spawnpoint, sessionstate, everyonehearseveryone) {
  self endon(#"disconnect");
  self notify(#"spawned");
  self notify(#"end_respawn");

  if(!isDefined(sessionstate)) {
    sessionstate = "intermission";
  }

  if(!isDefined(everyonehearseveryone)) {
    everyonehearseveryone = 1;
  }

  setspawnvariables();
  lower_message::setlowermessageomnvar("clear_lower_msg");
  lower_message::clearlowermessages();

  if(!getdvarint(@ "hash_8117734e3e0f8be5", 0)) {
    player::_freezecontrols(1, undefined, "spawnIntermission");
  }

  if(everyonehearseveryone) {
    self setclientdvar(@ "cg_everyonehearseveryone", 1);
  }

  if(isDefined(level.finalkillcam_winner) && level.finalkillcam_winner != "none" && isDefined(level.match_end_delay) && game_utility_mp::waslastround() && !level.doing_winners_circle) {
    wait level.match_end_delay;
  }

  if(isDefined(level.spawnintermissiondelayseconds)) {
    wait level.spawnintermissiondelayseconds;
  }

  if(!isDefined(spawnpoint)) {
    if(!isDefined(level.localeid)) {
      if(level.var_e35ab30242703f86.size) {
        spawnpoints = level.var_e35ab30242703f86;
      } else {
        spawnpoints = getEntArray("mp_global_intermission", #classname);
      }

      spawnpoints = spawnscoring::checkdynamicspawns(spawnpoints);
      assert(spawnpoints.size, "<dev string:x213>");

      if(namespace_6c750c29e7368686::is_enabled()) {
        foreach(point in spawnpoints) {
          if(!isDefined(point.script_noteworthy)) {
            spawnpoints = arrayremove(spawnpoints, point);
          }
        }
      }

      if(level.var_b7013d9ccd1b171a) {
        spawnpoint = utility::array_random(spawnpoints);
      } else {
        spawnpoint = spawnpoints[0];
      }
    } else {
      spawnpoint = getspectatepoint();
    }
  }

  if(isDefined(level.var_a190593393675f2f)) {
    self[[level.var_a190593393675f2f]](spawnpoint);
  }

  if(!level.doing_winners_circle) {
    player::updatesessionstate(sessionstate);
  }

  player::clearkillcamstate();
  self.friendlydamage = undefined;

  if(!isDefined(level.custom_ending)) {
    self spawn(spawnpoint.origin, spawnpoint.angles);
    player::printspawnmessage("playerlogic::spawnIntermission() !!!CODE SPAWN!!! @" + spawnpoint.origin);
    player::setdof_spectator();
  }

  if(!getdvarint(@ "hash_8117734e3e0f8be5", 0)) {
    player::_freezecontrols(1, undefined, "spawnIntermission");
  }
}

function spawnendofgame() {
  if(isDefined(level.modespawnendofgame) && self[[level.modespawnendofgame]]()) {
    return;
  }

  if(isDefined(level.custom_ending) && game_utility_mp::waslastround()) {
    level notify(#"hash_5cc44a5ee24618bf");
  }

  if(!self.controlsfrozen) {
    player::_freezecontrols(1, undefined, "spawnEndOfGame");
  }

  if(level.doing_winners_circle) {
    self notify(#"spawned");
    player::clearkillcamstate();
    return;
  }

  spawnspectator();
}

function setspawnvariables() {
  shellshock_utility_cpmp::_stopshellshock();
  self stoprumble("damage_heavy");
  self.deathposition = undefined;
  self.var_6db12e4862ea2427 = 0;
}

function function_6721fb96f1931666(player) {
  if(!isPlayer(player) || isbot(player)) {
    return;
  }

  weapon_accuracy = 0;
  totalshots = player.pers["shotsFired"];
  totalhits = player.pers["shotsHit"];

  if(isDefined(totalhits) && totalshots > 0) {
    weapon_accuracy = float(totalhits / totalshots * 100);
  }

  xp_at_start = 0;

  if(isDefined(player.pers["telemetry"].xp_at_start)) {
    xp_at_start = player.pers["telemetry"].xp_at_start;
  }

  xp_at_end = 0;

  if(player game_utility_mp::rankingenabled()) {
    xp_at_end = player.pers["rankxp"];
  }

  playerstats = spawnStruct();
  playerstats.time_in_match = gettime() - player.connecttime;
  playerstats.kills = player.pers["kills"];
  playerstats.deaths = player.pers["deaths"];
  playerstats.headshots = player.pers["headshots"];
  playerstats.xp_earned = xp_at_end - xp_at_start;
  playerstats.accuracy = weapon_accuracy;
  playerstats.xuid = player getxuid();
  playerstats.winner = player.pers["match_outcome"] == "win";
  playerstats.team = getcodeteamindex(isDefined(player.pers["team"]) ? player.pers["team"] : "none");
  return playerstats;
}

function callback_playerdisconnect(reason) {
  if(!isDefined(self.connected)) {
    return;
  }

  self.disconnecting = 1;
  isbotplayer = isbot(self);
  isuibot = manager::isuibot();

  if(!isuibot) {
    setomnvar("ui_infofeed_connection_player", self getentitynumber());
    setomnvar("ui_infofeed_connection_status", 0);
    setomnvar("ui_infofeed_connection_notify", gettime());
  }

  playerstats = function_6721fb96f1931666(self);

  if(isDefined(playerstats)) {
    self function_86664f2af70d102e(playerstats);
  }

  if(!isuibot && getdvarint(@ "online_matchdata_enabled") != 0) {
    playercountleft = getmatchdata("commonMatchData", "player_count_left");
    playercountleft++;
    setmatchdata("commonMatchData", "player_count_left", playercountleft);
  }

  result = undefined;

  if(!isbotplayer && (isbrgamemode() || isDefined(level.modeplayerkilledspawn))) {
    if(self.pers["hasDoneAnyCombat"] || self.pers["participation"]) {
      result = "eliminated";
    }

    if(level.modeplayerkilledspawn) {
      result = "eliminated";
    }

    if(level.var_c7696bc1e0d0289e && self isinexecutionvictim() && isalive(self)) {
      attacker = self getexecutionpartner();
      var_23646deaadab01d3 = self.health;

      if(damage::shouldrecorddamagestats(self)) {
        if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(attacker))) {
          if(isDefined(attacker.leaderboarddata["damage"])) {
            attacker.leaderboarddata["damage"] = attacker.leaderboarddata["damage"] + var_23646deaadab01d3;
          }

          if(isDefined(level.leaderboardfunc["damage"])) {
            [[level.leaderboardfunc["damage"]]](attacker, var_23646deaadab01d3);
          }

          assert(isint(var_23646deaadab01d3) || isfloat(var_23646deaadab01d3), "<dev string:x198>");

          if(isDefined(attacker.pers["damage"])) {
            attacker.pers["damage"] = attacker.pers["damage"] + var_23646deaadab01d3;
          }
        }

        if(!isDefined(attacker.damagethisround)) {
          attacker.damagethisround = var_23646deaadab01d3;
        } else {
          attacker.damagethisround += var_23646deaadab01d3;
        }
      } else if(isDefined(level.onattackerdamagenottracked)) {
        attacker[[level.onattackerdamagenottracked]](var_23646deaadab01d3);
      }

      var_32dbca3143d9c4a5 = level.sharedfuncs[#"br"][#"hash_ccc082092db526b8"];

      if(isDefined(var_32dbca3143d9c4a5)) {
        attacker[[var_32dbca3143d9c4a5]]("damageDealt", attacker.pers["damage"]);
      }

      self kill(self.origin, attacker, attacker, "MOD_EXECUTION");
      self notify(#"disconnect");
    }
  }

  if(isDefined(level.endgamewinner)) {
    result = level.endgamewinner;
  }

  disconnect_event_aggregator::function_c57c9f42e530d106(self);

  if(isDefined(result)) {
    game_utility::stopkeyearning(result);
  }

  if(killstreak::iscontrollingproxyagent()) {
    self restorecontrolagent();
  }

  if(!isuibot) {
    telemetrydata = spawnStruct();
    telemetrydata.player = self;
    telemetrydata.disconnectreason = reason;

    if(isbrgamemode()) {
      if(!isDefined(self.pers["match_outcome"])) {
        var_16925f8a393cac3e = isDefined(result) && self.team == result;

        if(var_16925f8a393cac3e) {
          self.pers["match_outcome"] = "win";
        } else {
          self.pers["match_outcome"] = "loss";
        }
      }
    }

    telemetry_utils::function_af2d366f9522f76f("callback_on_player_disconnect", telemetrydata);
  }

  removeplayerondisconnect();
  namespace_e4660467b9c59405::removefromparticipantsarray();
  namespace_e4660467b9c59405::removefromcharactersarray();
  player_utility::removefromdismembermentlist();
  function_7531e9c14a2a5653(self, reason);

  if(!level.teambased) {
    game["roundsWon"][self.guid] = undefined;
  }

  if(level.splitscreen) {
    players = level.players;

    if(players.size <= 1) {
      level thread gamelogic_mp::forceend();
    }
  }

  if(!isbotplayer && isDefined(self.kills) && isDefined(self.deaths)) {
    var_9acfc5169ae0e036 = getdvarint(@ "hash_9e2f598909a3fc6e", 0);

    if(game_utility::getgametype() == "arena" && self.pers["telemetry"].var_66d40dcc3e2ce088 > 1) {
      if(!isDefined(self.arenadamage)) {
        return;
      }

      damage = self.arenadamage;
      println("<dev string:x25f>" + damage);

      if(isDefined(level.var_871c7d9fbeeb5187)) {
        self[[level.var_871c7d9fbeeb5187]](self, self.clientid, damage);
      } else {
        gamelogic_mp::function_871c7d9fbeeb5187(self, self.clientid, damage);
      }
    } else if(self.pers["telemetry"].var_66d40dcc3e2ce088 >= var_9acfc5169ae0e036 && self.timeplayed["total"] > 0) {
      timeplayed = self.timeplayed["total"] / 60;

      if(timeplayed == 0) {
        timeplayed = 1;
      }

      kd = (self.kills - self.deaths) / timeplayed;
      println("<dev string:x25f>" + self.kills + "<dev string:x267>" + self.deaths + "<dev string:x26b>" + kd);

      if(isDefined(level.var_871c7d9fbeeb5187)) {
        self[[level.var_871c7d9fbeeb5187]](self, self.clientid, kd);
      } else {
        gamelogic_mp::function_871c7d9fbeeb5187(self, self.clientid, kd);
      }
    }
  } else {
    println("<dev string:x26f>");
  }

  lpselfnum = self getentitynumber();
  lpguid = self.guid;
  logprint("Q;" + lpguid + ";" + lpselfnum + ";" + self.name + "\n");

  if(analyticsstreamerislogfilestreamingenabled()) {
    analyticsstreamerlogfilewritetobuffer("Q;" + lpguid + ";" + lpselfnum + ";" + self.name + "\n");
  }

  thread events::disconnected();

  if(level.gameended) {
    gamescore::removedisconnectedplayerfromplacement();
  }

  if(isDefined(self.team)) {
    removefromteamcount();

    if(arraycontains(level.teamdata[self.team]["alivePlayers"], self)) {
      removefromalivecount(1, "disconnect", 0);
      teams::validatealivecount("disconnect", self.team, self, "Callback_PlayerDisconnect");
    }

    if(isDefined(self.sessionsquadid) && isDefined(self.team) && isDefined(level.squaddata[self.team][self.sessionsquadid])) {
      squads::leavesquad(self.team, self.sessionsquadid);
    }
  }

  weapon_utility::clearlockedonondisconnect(self);
  level thread[[level.updategameevents]]();
  rejoin_utility::rejoin_ondisconnect(reason);
  disconnect_event_aggregator::rundisconnectcallbacks(self);
  gamelogic_mp::updatematchhasmorethan1playeromnvaronplayerdisconnect();

  if(!isbotplayer) {
    utility::trycall(level.matchdata_logplayerdata, reason);

    if(!gamelogic_mp::function_45db3a140da5f4b1(self)) {
      level thread endemptygamewatcher();
    }
  }

  game_utility::function_f3b8c430e6514f98(0);
}

function endemptygamewatcher() {
  level notify(#"hash_fe2f9078dfc724ef");
  level endon(#"hash_fe2f9078dfc724ef");
  println("<dev string:x296>");
  var_aa74dc1c83b9336c = getdvarfloat(@ "hash_36c64acc6ca5e510", 30);
  wait var_aa74dc1c83b9336c;

  if(gamelogic_mp::function_45db3a140da5f4b1()) {
    println("<dev string:x2ce>");
    return;
  }

  if(isbrgamemode() && getdvarint(@ "hash_e709033afed344c5", 1) == 1 && level.br_prematchstarted) {
    gamelogic_mp::sendendofmatchdata();
  }

  endgamemethod = -2;
  reason = "Force end game, last human player disconnected";
  logstring("[KEY_MOMENT] ForceEndGame. endGameMethod=" + endgamemethod + " reason=" + reason);
  namespace_ddca46d216b096e2::debuglogforceendgame(endgamemethod);

  if(isDefined(level.var_59b27686ba033588)) {
    thread[[level.var_59b27686ba033588]]("none", game["end_reason"]["host_ended_game"]);
    return;
  }

  thread gamelogic_mp::endgame("none", game["end_reason"]["host_ended_game"]);
}

function removeplayerondisconnect() {
  found = 0;

  for(entry = 0; entry < level.players.size; entry++) {
    if(level.players[entry] == self) {
      found = 1;

      while(entry < level.players.size - 1) {
        level.players[entry] = level.players[entry + 1];
        assert(level.players[entry] != self);
        entry++;
      }

      level.players[entry] = undefined;
      break;
    }
  }

  level.playersbyentitynumber[self getentitynumber()] = undefined;
  assert(found);
}

function initclientdvarssplitscreenspecific() {
  if(level.splitscreen || self issplitscreenplayer()) {
    self setclientdvars(@ "cg_fovscale", "0.75");
    setDvar(@ "hash_d18838f3e4b65d16", 0);
    return;
  }

  self setclientdvars(@ "cg_fovscale", "1");
}

function initclientdvars() {
  if(getdvarint(@ "hash_e8ed2e7086fa6182")) {
    self function_a565dafac620d68e("hw_kuwahara");
  }

  setDvar(@ "cg_drawcrosshair", 1);
  setDvar(@ "cg_drawcrosshairnames", 1);

  if(game_utility::function_ae97372c83da7acc()) {
    setDvar(@ "cg_drawcrosshair", 0);
    setDvar(@ "cg_drawcrosshairnames", 1);
  }

  if(isDefined(level.alwaysdrawfriendlynames) && level.alwaysdrawfriendlynames) {
    setDvar(@ "cg_drawfriendlynamesalways", 1);
  } else {
    setDvar(@ "cg_drawfriendlynamesalways", 0);
  }

  self setclientdvars(@ "cg_drawspectatormessages", 1);
  initclientdvarssplitscreenspecific();

  if(game_utility_mp::getgametypenumlives()) {
    if(level.teambased) {
      self setclientdvars(@ "cg_deadchatwithdead", 0, @ "cg_deadchatwithteam", 1, @ "cg_deadhearteamliving", 1, @ "cg_deadhearallliving", 0);
    } else {
      self setclientdvars(@ "cg_deadchatwithdead", 1, @ "cg_deadchatwithteam", 0, @ "cg_deadhearteamliving", 0, @ "cg_deadhearallliving", 0);
    }
  } else {
    self setclientdvars(@ "cg_deadchatwithdead", 0, @ "cg_deadchatwithteam", 1, @ "cg_deadhearteamliving", 1, @ "cg_deadhearallliving", 0);
  }

  if(level.teambased) {
    self setclientdvars(@ "cg_everyonehearseveryone", 0);
  }

  self setclientdvar(@ "voice_proximity_enemy_client", 1);

  if(!level.prematchstarted && level.gametypebundle.var_f4153a316844f5b2) {
    self setclientdvar(@ "voice_proximity_enemy_client", 0);
  }

  self setclientdvar(@ "cg_fov", 65);
  self setclientdvar(@ "cg_disable_user_fov", 0);

  if(getdvarint(@ "hash_8662c4d785d46fd6")) {
    for(i = 0; i < 6; i++) {
      self setclientdvar(hashcat(@ "hash_3dd1dde9508849d5", string(i)), "");
    }

    self.hitlocinited = 1;
  }
}

function connect_validateplayerteam() {
  if(!isDefined(self)) {
    return;
  }

  forceteam = getDvar(@ "scr_force_team", "");

  if(self.sessionteam == "none" && game_utility_mp::matchmakinggame() && level.teambased && !isbot(self) && !istestclient(self) && !self iscodcaster() && !level.gametypebundle.var_f5242bb1aa8222f8 && !team_utility::isgameplayteam(forceteam)) {
    println("<dev string:x308>");
    wait 1.5;
    kick(self getentitynumber(), &"exe/playerkicked_invalidteam");
  }
}

function queueconnectednotify() {
  for(;;) {
    if(!isDefined(level.players_waiting_for_callback)) {
      waitframe();
      continue;
    }

    break;
  }

  for(;;) {
    for(i = 0; i < level.players_waiting_for_callback.size; i++) {
      player = level.players_waiting_for_callback[i];

      if(isDefined(player)) {
        level notify(#"connected", player);
        player notify(#"connected_continue");
        level.players_waiting_for_callback[i] = undefined;
        break;
      }
    }

    temparray = function_5713d46873b29625(level.players_waiting_for_callback);
    level.players_waiting_for_callback = temparray;
    waitframe();
  }
}

function initsegmentstats() {
  level endon(#"game_ended");
  level thread recordplayersegmentdata();

  while(true) {
    level waittill(#"connected", player);
    level thread createplayersegmentstats(player);
  }
}

function recordplayersegmentdata() {
  level endon(#"game_ended");
  flags::gameflagwait("prematch_done");
  wait 4;
  var_bb83ea67c648abba = 5;

  while(true) {
    processedplayers = 0;
    wait 1;
    players = level.players;

    foreach(player in players) {
      if(!isDefined(player)) {
        continue;
      }

      if(player.canrecordsegmentstats) {
        player thread updateplayersegmentdata();
      }

      processedplayers++;
      processedplayers %= var_bb83ea67c648abba;

      if(processedplayers == 0) {
        waitframe();
      }
    }
  }
}

function createplayersegmentstats(player) {
  player endon(#"disconnect");
  player waittill(#"spawned_player");

  if(!isDefined(player.pers["distanceTotal"])) {
    player.pers["distanceTotal"] = 0;
  }

  if(!isDefined(player.pers["movingTotal"])) {
    player.pers["movingTotal"] = 0;
  }

  if(!isDefined(player.pers["movementUpdateCount"])) {
    player.pers["movementUpdateCount"] = 0;
  }

  player.savedsegmentposition = player.origin;
  player.positionptm = player.origin;
  player.canrecordsegmentstats = 1;
}

function function_f7c2c4a64d5b928() {
  self.pers["movementUpdateCount"] = 0;
  self.pers["distanceTotal"] = 0;
  self.pers["movingTotal"] = 0;
  self.savedsegmentposition = undefined;
  self.positionptm = undefined;
  self.haslanded = 0;
  function_6ea87ad28b31cae1();
}

function function_f4c385c8fd5c2e8f() {
  level endon(#"game_ended");
  flags::gameflagwait("prematch_done");
  wait 4;

  while(!isDefined(level.players) || level.players.size < 1) {
    waitframe();
  }

  foreach(player in level.players) {
    if(player.canrecordsegmentstats) {
      player function_f7c2c4a64d5b928();
    }
  }
}

function updateplayersegmentdata() {
  self endon(#"disconnect");

  if(!isDefined(self.savedsegmentposition)) {
    self.savedsegmentposition = self.origin;
    self.positionptm = self.origin;
  }

  if(utility::isusingremote()) {
    self waittill(#"stopped_using_remote");
    self.savedsegmentposition = self.origin;
    self.positionptm = self.origin;
    return;
  }

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
    if(isDefined(self.leaderboarddata["movementUpdateCount"])) {
      self.leaderboarddata["movementUpdateCount"] = self.leaderboarddata["movementUpdateCount"] + 1;
    }

    if(isDefined(level.leaderboardfunc["movementUpdateCount"])) {
      [[level.leaderboardfunc["movementUpdateCount"]]](self, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:x198>");

    if(isDefined(self.pers["movementUpdateCount"])) {
      self.pers["movementUpdateCount"] = self.pers["movementUpdateCount"] + 1;
    }
  }

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
    if(isDefined(self.leaderboarddata["distanceTotal"])) {
      self.leaderboarddata["distanceTotal"] = self.leaderboarddata["distanceTotal"] + distance2d(self.savedsegmentposition, self.origin);
    }

    if(isDefined(level.leaderboardfunc["distanceTotal"])) {
      [[level.leaderboardfunc["distanceTotal"]]](self, distance2d(self.savedsegmentposition, self.origin));
    }

    assert(isint(distance2d(self.savedsegmentposition, self.origin)) || isfloat(distance2d(self.savedsegmentposition, self.origin)), "<dev string:x198>");

    if(isDefined(self.pers["distanceTotal"])) {
      self.pers["distanceTotal"] = self.pers["distanceTotal"] + distance2d(self.savedsegmentposition, self.origin);
    }
  }

  self.savedsegmentposition = self.origin;

  if(self.pers["movementUpdateCount"] % 5 == 0) {
    distancetraveled = distance2d(self.positionptm, self.origin);
    self.positionptm = self.origin;

    if(distancetraveled > 16) {
      if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
        if(isDefined(self.leaderboarddata["movingTotal"])) {
          self.leaderboarddata["movingTotal"] = self.leaderboarddata["movingTotal"] + 1;
        }

        if(isDefined(level.leaderboardfunc["movingTotal"])) {
          [[level.leaderboardfunc["movingTotal"]]](self, 1);
        }

        assert(isint(1) || isfloat(1), "<dev string:x198>");

        if(isDefined(self.pers["movingTotal"])) {
          self.pers["movingTotal"] = self.pers["movingTotal"] + 1;
        }
      }
    }
  }
}

function function_9d76ec8c8a33a47c() {
  if(level.splitscreen || isDefined(self.pers["<dev string:x333>"])) {
    return;
  }

  var_2fd5d183329d890 = 0;
  var_10a0ae80a78e1b0e = getmatchrulesdata("<dev string:x339>", "<dev string:x346>");

  if(var_10a0ae80a78e1b0e > 0) {
    if(isDefined(level.starttime)) {
      timepassed = (gettime() - level.starttime) / 1000;

      if(timepassed <= var_10a0ae80a78e1b0e) {
        var_2fd5d183329d890 = 1;
      }
    } else {
      var_2fd5d183329d890 = 1;
    }
  }

  if(!var_2fd5d183329d890) {
    iprintln(&"mp/connected", self);
  }
}

function shouldshowwidemapshot(normalizedtimepassed) {
  if(level.var_693302e6ea51684f || getdvarint(@ "scr_shoulddisablemapflyin", 1)) {
    return false;
  }

  return !isbrgamemode() && normalizedtimepassed < level.prematchperiod && !self.btestclient && !flags::gameflag("infil_will_run");
}

function setuipregamefadeup(waitmsg, messagelistener, keepui) {
  self endon(#"disconnect");

  if(keepui) {
    game_utility::fadetoblackforplayerkeepui(self, 1, 0);
  } else {
    game_utility::fadetoblackforplayer(self, 1, 0);
  }

  if((flags::gameflag("infil_will_run") || flags::gameflag("loadout_will_run")) && !flags::gameflag("prematch_done")) {
    thread function_70f5e0a0db89d386(keepui);
  }

  starttime = gettime();

  if(isDefined(messagelistener) && isDefined(waitmsg)) {
    messagelistener waittill(waitmsg);
  }

  streamhint::playerwaittillstreamhintcomplete();
  namespace_6c750c29e7368686::function_fd32c02a56ebd02d(self);
  mintime = getdvarfloat(@ "hash_d91436487f90e63c", level.gametypebundle.var_c967b6c085dda42f ?? 0);

  if(mintime > 0) {
    waited = (gettime() - starttime) / 1000;

    if(waited < mintime) {
      wait mintime - waited;
    }
  }

  fadetime = getdvarfloat(@ "hash_1b65b5ed4995fe92", level.gametypebundle.var_b2d6d9133c9d8f6b ?? 0.5);
  level utility::flag_set("pregame_fadeup_begin");

  if(keepui) {
    game_utility::fadetoblackforplayerkeepui(self, 0, fadetime);
    return;
  }

  game_utility::fadetoblackforplayer(self, 0, fadetime);
}

function function_70f5e0a0db89d386(keepui) {
  self endon(#"disconnect");
  level endon(#"hash_b1e2f5600e4e8b88");
  level waittill(#"hash_bd6935872ca1b8ee");
  spawnpoints = getEntArray("mp_global_intermission", #classname);

  if(spawnpoints.size > 0) {
    intermissionspawn = function_47c86977a18df38b(spawnpoints, self.origin);

    if(isDefined(intermissionspawn)) {
      cameraentity = spawn("script_model", intermissionspawn.origin);

      if(isDefined(cameraentity)) {
        cameraentity setModel("tag_origin");
        cameraentity.angles = intermissionspawn.angles;
        cameraentity.data = intermissionspawn;
        self cameralinkTo(cameraentity, "tag_origin", 1, 1);
      } else {
        assert(isDefined(cameraentity), "<dev string:x35c>");
      }
    } else {
      assert(isDefined(intermissionspawn), "<dev string:x38a>");
    }
  } else {
    assert(spawnpoints.size, "<dev string:x213>");
  }

  if(keepui) {
    game_utility::fadetoblackforplayerkeepui(self, 0, 0.5);
    return;
  }

  game_utility::fadetoblackforplayer(self, 0, 0.5);
}

function callback_playeractive() {
  self.pers["streamSyncComplete"] = 1;
  self notify(#"player_active");
  utility::ent_flag_set("player_active");

  if(team_utility::isgameplayteam(self.team) && !self.var_968376be0223dc14) {
    customization = operator::getoperatorcustomization();
    operator::function_44f7d464da13e4f6(self.operatorcustomization.operatorref, self.operatorcustomization.skinref);
    viewmodelname = self getcustomizationviewmodel();
    self setviewmodel(viewmodelname);
  }

  game_utility::function_f3b8c430e6514f98(1);
  self clearpredictedstreampos();

  if(!isbrgamemode()) {
    self clearadditionalstreampos();
  }
}

function getmaxnumplayerslogging() {
  if(!isbrgamemode()) {
    return 30;
  }

  return 200;
}

function function_a0847adf20d57f84(origin, angles) {
  cament = spawn("script_model", origin);
  cament setModel("tag_origin");
  cament.angles = angles;
  player::updatesessionstate("spectator");
  self cameralinkTo(cament, "tag_origin");
  utility::waittill_any("death_or_disconnect", "spawned_player");
  cament delete();
}

function function_164bad72d3d50876(text) {
  logstring("*****DEBUG***** " + self.name + ":" + text);
}

function callback_playerconnect() {
  self.versusdone = 0;
  function_164bad72d3d50876("connected");
  self.statusicon = "hud_status_connecting";
  self waittill(#"begin");
  self.statusicon = "";
  self.loadoutdata = level.loadoutdata;
  self.connecttime = gettime();
  utility::function_d43a7e1cc86b52b0();
  thread callback::callback(#"hash_672013bc979004c2", {});

  if(isai(self) || getdvarint(@ "unattended", 0) == 1) {
    callback_playeractive();
  }

  dospawnspectator = 1;

  if(isDefined(level.onplayerconnectstream)) {
    profilestart();
    dospawnspectator = self thread[[level.onplayerconnectstream]]();
    profilestop();
  }

  thread function_93974da1b47d69f();

  if(spawncamera::function_7e5668ce5be4b48e() && isDefined(self.sessionteam) && team_utility::isgameplayteam(self.sessionteam)) {
    spawncamera::function_769148f8af5f7546();
  }

  self visionsetfadetoblackforplayer("bw", 0);
  normalizedtimepassed = game_utility::gettimepassed() / 1000 + 6;
  params = {
    #messagelistener: self, #keepui: 0, #waitmsg: "connected_continue"};

  if(isDefined(level.var_376a6cf0ec67d7d0)) {
    params = self[[level.var_376a6cf0ec67d7d0]](params);
  }

  if(game["roundsPlayed"] > 0 && isDefined(level.var_7cb9fe30089f39e0)) {
    params = self[[level.var_7cb9fe30089f39e0]](params);
  }

  if(!isDefined(self.pers["streamSyncComplete"]) && shouldshowwidemapshot(normalizedtimepassed)) {
    var_9ebd5d8856246063 = function_1c192fb84f87316d();
    streamhint::playerstreamhintlocation(var_9ebd5d8856246063[0].origin);
    params.waitmsg = "player_active";
  }

  if(!level.gametypebundle.var_17c42b34bb63e935) {
    thread setuipregamefadeup(params.waitmsg, params.messagelistener, params.keepui);
  }

  level.players_waiting_for_callback[level.players_waiting_for_callback.size] = self;
  self waittill(#"connected_continue");
  self.connected = 1;

  if(!isDefined(level.uniqueplayersconnected)) {
    level.uniqueplayersconnected = 1;
  } else {
    level.uniqueplayersconnected++;
  }

  self setclientomnvar("ui_scoreboard_freeze", 0);

  if(self ishost()) {
    level.player = self;
  }

  function_9d76ec8c8a33a47c();

  self.usingonlinedataoffline = self isusingonlinedataoffline();
  initclientdvars();
  initplayerstats();
  thread function_49df7b3b8b7a279f();
  accolades::applyaccoladestructtoplayerpers();

  if(getdvarint(@ "hash_e6afce2cf5cf7515") == 1) {
    level waittill(#"eternity");
  }

  self.guid = player::getuniqueid();
  firstconnect = 0;
  isuibot = manager::isuibot();

  if(!isDefined(self.pers["clientid"])) {
    firstconnect = 1;
    self.pers["clientid"] = game["clientid"];

    if(!isuibot) {
      game["clientid"]++;
      maxplayers = getmaxnumplayerslogging();

      if(game["clientid"] >= maxplayers) {
        game["clientid"] = maxplayers - 1;
        self.pers["clientid"] = maxplayers - 1;
      }

      setomnvar("ui_infofeed_connection_player", self getentitynumber());
      setomnvar("ui_infofeed_connection_status", 1);
      setomnvar("ui_infofeed_connection_notify", gettime());
    }

    self.pers["matchdataWeaponStats"] = [];
    self.pers["matchdataScoreEventCounts"] = [];
    self.pers["xpAtLastDeath"] = 0;
    self.pers["scoreAtLastDeath"] = 0;
    self.pers["weaponStats"] = [];

    if(isbrgamemode()) {
      var_a0a7729a6a2969e9 = getdvarint(@ "hash_ed901443dea302d4", 0);

      if(var_a0a7729a6a2969e9 > 0) {
        thread function_1ce1d94092b605f4(var_a0a7729a6a2969e9);
        playerachievements::getstate(self, var_a0a7729a6a2969e9);
      }
    }
  }

  codcasterclientmatchdata::function_d0c3d53ea5c5f1b2();

  if(!isuibot) {
    println("<dev string:x3b3>" + self.name + "<dev string:x3bf>" + self.pers["<dev string:x3dc>"]);
  }

  if(level.flashpointactive) {
    thread flashpoint::flashpoint_trackplayerevents(self);
  }

  if(firstconnect) {
    persistence::statsetchildbuffered("round", "timePlayed", 0, 1);
    self setplayerdata("common", "round", "totalXp", 0);
    game_utility::startkeyearning();

    if(!isDefined(game["uniquePlayerCount"])) {
      game["uniquePlayerCount"] = 1;
    } else {
      game["uniquePlayerCount"]++;
    }

    thread callback::callback(#"hash_a6ce7658bd597d60", {});
  }

  self.clientid = self.pers["clientid"];
  self.pers["teamKillPunish"] = 0;
  logprint("J;" + self.guid + ";" + self getentitynumber() + ";" + self.name + "\n");

  if(analyticsstreamerislogfilestreamingenabled()) {
    analyticsstreamerlogfilewritetobuffer("J;" + self.guid + ";" + self getentitynumber() + ";" + self.name + "\n");
  }

  self logstatmatchguid();

  if(getdvarint(@ "online_matchdata_enabled") != 0) {
    if(firstconnect && !isuibot) {
      playercount = getmatchdata("commonMatchData", "player_count");
      playercount++;
      setmatchdata("commonMatchData", "player_count", playercount);
    }

    if(isbot(self) || istestclient(self) || isai(self)) {
      connectedbot = 1;
    } else {
      connectedbot = 0;
    }

    if(game_utility_mp::matchmakinggame() && !game_utility_mp::denysystemicteamchoice() && !connectedbot) {
      println("<dev string:x3e5>" + gettime());
      println("<dev string:x3f9>" + getdvarint(@ "hash_ff213c5a6a5e05e4", 0));
      println("<dev string:x40f>" + istrue(level.multiteambased));
      println("<dev string:x426>" + istrue(level.teambased));
      println("<dev string:x438>" + self.sessionteam);

      assert(getdvarint(@ "hash_ff213c5a6a5e05e4", 0) == 1 || level.multiteambased || level.teambased && (team_utility::isgameplayteam(self.sessionteam) || isdevmap()) || !level.teambased && self.sessionteam == "<dev string:x134>" || level.gametypebundle.var_f5242bb1aa8222f8 && self.sessionteam == "<dev string:x134>");
    }
  }

  if(firstconnect && !isuibot) {
    telemetry_utils::function_af2d366f9522f76f("callback_on_player_first_connect", self);

    if(function_a114ccb7faef09e1(self)) {
      self.pers["streaming"] = 1;
    }
  }

  telemetry_utils::function_af2d366f9522f76f("callback_on_player_connect", self);

  if(level.uniqueplayersconnected <= getmaxnumplayerslogging()) {
    if(firstconnect && !isuibot && isDefined(level.matchrecording_logeventplayername)) {
      [[level.matchrecording_logeventplayername]](self.clientid, self.team, self.name);
    }
  }

  if(firstconnect) {
    rejoin_utility::function_15fb2aded9cc3a03();
  }

  if(!level.teambased) {
    game["roundsWon"][self.guid] = 0;
  }

  if(!isDefined(self.pers["cur_kill_streak"])) {
    self.pers["cur_kill_streak"] = 0;
  }

  if(!isDefined(self.pers["cur_death_streak"])) {
    self.pers["cur_death_streak"] = 0;
  }

  if(!isDefined(self.pers["killstreaks_earned"])) {
    self.pers["killstreaks_earned"] = 0;
  }

  if(level.onlinestatsenabled) {
    self.bestlifetimekillstreak = playerstats_interface::getplayerstat("bestStats", "killStreak");
  }

  self.lastgrenadesuicidetime = -1;
  self.hasspawned = 0;
  self.waitingtospawn = 0;
  self.wantsafespawn = 0;
  self.wasaliveatmatchstart = 0;
  self.movespeedscaler = 1;

  if(common::function_8ff835bf23198a0("moveSpeedScaler")) {
    common::function_d85a92c557ea5a52("moveSpeedScaler");
  }

  self.objectivescaler = 1;
  self.killcountthislife = 0;
  resetuidvarsonconnect();
  self.lifeid = 0;

  if(isDefined(self.pers["deaths"])) {
    self.lifeid = self.pers["deaths"];
  }

  waittillframeend();

  foreach(player in level.players) {
    assert(player != self);
  }

  level.players[level.players.size] = self;
  level.playersbyentitynumber[self getentitynumber()] = self;
  namespace_e4660467b9c59405::addtoparticipantsarray();
  namespace_e4660467b9c59405::addtocharactersarray();
  player_utility::addtodismembermentlist();

  if(game_utility_mp::function_43d0b7eee27d70d(self) == "postgame") {
    self.connectedpostgame = 1;
    self setclientdvars(@ "cg_drawspectatormessages", 0);
    self visionsetfadetoblackforplayer("", 0.25);
    var_ec3555220d1eb3bc = getdvarint(@ "hash_1460bb86622c3fba", 1);

    if(firstconnect && var_ec3555220d1eb3bc == 1) {
      menus::bypassclasschoice();
    }

    spawnintermission();

    if(firstconnect && var_ec3555220d1eb3bc == 2) {
      menus::bypassclasschoice();
    }

    self.pers[#"hash_8434265d61ebdad3"] = 1;
    return;
  }

  if(self.pers[#"hash_8434265d61ebdad3"]) {
    firstconnect = 1;
    self.pers[#"hash_8434265d61ebdad3"] = undefined;
  }

  if(firstconnect && !isuibot && (game_utility::gettimepassed() >= 60000 || game["roundsPlayed"] > 0)) {
    self.joinedinprogress = 1;
  }

  if(getdvarint(@ "hash_a91f736779a57bef")) {
    self.pers["<dev string:x44b>"] = "<dev string:x451>";
    self.class = "<dev string:x451>";

    if(self.sessionteam != "<dev string:x452>" && self.sessionteam != "<dev string:x45c>") {
      self.pers["<dev string:x466>"] = self.sessionteam;
    }

    self.team = "<dev string:x46b>";
  }

  if(isai(self)) {
    thread bots::bot_think();
  }

  level endon(#"game_ended");

  if(isDefined(level.hostmigrationtimer)) {
    thread hostmigration::hostmigrationtimerthink();
  }

  if(isDefined(level.onplayerconnectaudioinit)) {
    [[level.onplayerconnectaudioinit]]();
  }

  if(getcodegate(#"hash_d8bf19b3daff8a30")) {
    if(namespace_f7e5bc4fc266882::function_ba46581a84b1edac()) {
      self.loadoutdata = namespace_f7e5bc4fc266882::function_1f8e46a325f962ce();
    }
  }

  thread vehicle_interact::function_f3db94c7cb6b6461(self);
  thread battle_tracks::function_4d496ad4a720fdd5(self);
  thread vehicle_interact::function_bba2522f3d5de6e9(self);
  meatshield::meatshield_initplayer();
  thread perkfunctions::markedentities_think();

  if(firstconnect) {
    function_164bad72d3d50876("first connect");
    normalizedtimepassed = game_utility::gettimepassed() / 1000 + 6;

    if(shouldshowwidemapshot(normalizedtimepassed)) {
      streamhint::playerwaittillstreamhintcomplete();
      spawnspectatormapcam();
      self lerpfovbypreset("default");
      self setclientomnvar("ui_mapshot_camera", 0);
      initclientdvarssplitscreenspecific();
      self.pers["team"] = "";
      self.team = "free";
    } else {
      self visionsetfadetoblackforplayer("", 0.5);
    }

    connect_validateplayerteam();

    if(!isuibot && isPlayer(self) && isbrgamemode() && isDefined(self.clientid)) {
      dlog_recordevent("dlog_event_br_player_connect", ["player_id", self.clientid, "player_name", self.name, "connect_time", int(gettime() / 1000)]);
    }

    if(self iscodcaster()) {
      thread menus::function_c01531e8bc7f1011();
    } else if((isintournament() || game_utility_mp::privatematch()) && (self.sessionteam == "spectator" || self.sessionteam == "codcaster")) {
      self.pers["team"] = self.sessionteam;
      self.team = self.sessionteam;
      thread spawnspectator();
    } else if((game_utility_mp::matchmakinggame() || game_utility_mp::lobbyteamselectenabled()) && self.sessionteam != "none") {
      if(dospawnspectator) {
        thread spawnspectator();
      }

      gametype = game_utility::getgametype();

      if((gametype == "dmz" || gametype == "plunder" || gametype == "risk") && getdvarint(@ "scr_br_manual_team_assignment", 0) == 1) {
        thread teams::persistantgametypeteamassign();
      } else {
        thread menus::setteam(self.sessionteam, firstconnect);
      }

      if(!flags::gameflag("infil_will_run") && !flags::gameflag("loadout_will_run") && getdvarint(@ "hash_7958073a99a0d67e", 1) == 1 && game_utility::getgametype() == "gwtdm") {
        thread spawncamera::startspawncamera();
      } else if((game_utility::getgametype() == "arm" || game_utility::getgametype() == "conflict") && level.var_693302e6ea51684f) {
        if(isDefined(level.spawnselectionlocations) && isDefined(level.var_76c4dc73f6b30344[self.team])) {
          streampos = level.spawnselectionlocations[level.var_76c4dc73f6b30344[self.team]][self.team].origin;
          thread streamhint::playerstreamhintlocation(streampos, 0, undefined, undefined, -1);
        }
      }

      if(game_utility_mp::allowclasschoice() || game_utility_mp::showfakeloadout() && !isai(self)) {
        if(getdvarint(@ "hash_206a763969420ce0", 0) == 1 && isbrgamemode() && game_utility::getgametype() != "dmz" && game_utility::getgametype() != "plunder" && game_utility::getgametype() != "sandbox") {
          classchoicefunc = isDefined(level.allowclasschoicefunc) && self[[level.allowclasschoicefunc]]();
          script::demoforcesre("Callback_PlayerConnect() elseif MMG " + self.name + " ui_open_menu_from_script = 2, allowClassChoiceFunc = " + classchoicefunc);
        }

        if(!self.var_c7ad15df404c5ded && getdvarint(@ "hash_89556297eaab6b6a", 0) == 0) {
          self setclientomnvar("ui_open_menu_from_script", 2);
        }
      }

      if(!game_utility_mp::runleanthreadmode() && game_utility_mp::matchmakinggame() && !getdvarint(@ "hash_9b383028dfd6542d", 0)) {
        thread kickifdontspawn();
      }

      clearpinnedobjectives();
      return;
    } else {
      if(getdvarint(@ "hash_c90bde85e15978ef", 0) == 1 && !game["<dev string:x470>"] && !game_utility_mp::matchmakinggame() && !game_utility_mp::denysystemicteamchoice() && game_utility_mp::doesmodesupportplayerteamchoice()) {
        menus::menuspectator();
        menus::beginteamchoice();
        function_164bad72d3d50876("<dev string:x452>");
        return;
      }

      if(dospawnspectator) {
        thread spawnspectator();
      }

      menus::autoassign(firstconnect);

      if(!flags::gameflag("infil_will_run") && getdvarint(@ "hash_7958073a99a0d67e", 1) == 1 && game_utility::getgametype() == "gwtdm") {
        thread spawncamera::startspawncamera();
      } else if((game_utility::getgametype() == "arm" || game_utility::getgametype() == "conflict") && level.var_693302e6ea51684f) {
        if(isDefined(level.spawnselectionlocations) && isDefined(level.var_76c4dc73f6b30344[self.team])) {
          streampos = level.spawnselectionlocations[level.var_76c4dc73f6b30344[self.team]][self.team].origin;
          thread streamhint::playerstreamhintlocation(streampos, 0, undefined, undefined, -1);
        }
      }

      if(game_utility_mp::allowclasschoice() || game_utility_mp::showfakeloadout() && !isai(self)) {
        if(getdvarint(@ "hash_206a763969420ce0", 0) == 1 && isbrgamemode() && game_utility::getgametype() != "dmz" && game_utility::getgametype() != "plunder" && game_utility::getgametype() != "sandbox") {
          classchoicefunc = isDefined(level.allowclasschoicefunc) && self[[level.allowclasschoicefunc]]();
          script::demoforcesre("Callback_PlayerConnect() else " + self.name + " ui_open_menu_from_script = 2, allowClassChoiceFunc = " + classchoicefunc);
        }

        if(!self.var_c7ad15df404c5ded && getdvarint(@ "hash_89556297eaab6b6a", 0) == 0) {
          self setclientomnvar("ui_open_menu_from_script", 2);
        }
      }

      if(!game_utility_mp::runleanthreadmode() && game_utility_mp::matchmakinggame()) {
        thread kickifdontspawn();
      }

      clearpinnedobjectives();
      return;
    }
  } else {
    function_164bad72d3d50876("subsequent connect");
    self visionsetfadetoblackforplayer("", 0.5);
    connect_validateplayerteam();
    playerteam = self.pers["team"];

    if(level.teambased && game_utility_mp::matchmakinggame() && !isbot(self) && !istestclient(self) && !self iscodcaster() && getdvarint(@ "team_consistency_fix")) {
      playerteam = self.sessionteam;
    }

    if(isDefined(level.forceteamassignmentoverride)) {
      params = {
        #firstconnect: firstconnect, #var_1ead9a7bba0de706: playerteam
      };
      playerteam = self[[level.forceteamassignmentoverride]](params);
    }

    menus::addtoteam(playerteam, 1);
    thread squads::setsquad(playerteam);

    if(self iscodcaster()) {
      thread spawnspectator();
      clearpinnedobjectives();
      return;
    }

    if(class::isvalidclass(self.pers["class"]) && playerteam != "spectator") {
      function_164bad72d3d50876("has class and is spawning");
      thread spawnclient();
      clearpinnedobjectives();
      return;
    }

    if(class::isvalidclass(self.pers["class"])) {
      function_164bad72d3d50876("has class and NOT is spawning");
    } else {
      function_164bad72d3d50876("NO class and NOT is spawning");
    }

    if(playerteam == "spectator") {
      function_164bad72d3d50876("playerTeam spectator and NOT is spawning");
    } else {
      function_164bad72d3d50876("playerTeam not spectator and NOT is spawning");
    }

    thread spawnspectator();

    if(self.pers["team"] == "spectator") {
      if(game_utility_mp::doesmodesupportplayerteamchoice() && !self.pers["playerChoseSpectatorTeam"]) {
        menus::beginteamchoice();
      }
    } else {
      menus::beginclasschoice();
    }
  }

  clearpinnedobjectives();
}

function function_93974da1b47d69f() {
  projectname = getprojectname();

  if(projectname == "JUP") {
    if(isDefined(self)) {
      self setsoundsubmix("jup_global_ingame", 0.05);

      if(game_utility::getgametype() != "ob") {
        self setsoundsubmix("jup_global_mp", 0.05);

        if(level.snowballfight) {
          self setsoundsubmix("jup_mp_snowball", 0.05);
        }
      }

      if(!isDefined(game_utility::getmapname()) || game_utility::getmapname() == "mp_jup_bigmap" || game_utility::islargemap()) {
        return;
      }
    }
  }
}

function callback_playermigrated() {
  println("<dev string:x47e>" + self.name + "<dev string:x486>" + gettime());

  if(isDefined(self.connected) && self.connected) {
    game_utility_mp::updateobjectivetext();
  }

  if(self ishost()) {
    initclientdvarssplitscreenspecific();
  }

  humanplayercount = function_6983bfc77f3edf01();

  if(!isbot(self) && !istestclient(self)) {
    level.hostmigrationreturnedplayercount++;

    if(level.hostmigrationreturnedplayercount >= humanplayercount * 2 / 3) {
      println("<dev string:x4a3>");
      level notify(#"hostmigration_enoughplayers");
    }
  }
}

function function_6983bfc77f3edf01() {
  humanplayercount = 0;

  foreach(player in level.players) {
    if(!isbot(player) && !istestclient(player) && !player isplayerheadless()) {
      humanplayercount++;
    }
  }

  return humanplayercount;
}

function function_a13bdc93b39dfa3a() {
  println("<dev string:x4d0>" + self.guid + "<dev string:x4ff>" + self getentitynumber() + "<dev string:x4ff>" + self.name + "<dev string:x501>");
  thread rejoin_utility::function_ac16d309f31e42a();
}

function function_eb57164fee20f297(reason) {
  if(!isDefined(self.connected)) {
    return;
  }

  println("<dev string:x503>" + self.guid + "<dev string:x4ff>" + self getentitynumber() + "<dev string:x4ff>" + self.name + "<dev string:x4ff>" + reason + "<dev string:x501>");
  rejoin_utility::rejoin_ondisconnect(reason, 1);
  disconnect_event_aggregator::function_589bed54937d9441(self);
  game_utility::function_f3b8c430e6514f98(0);
}

function function_b69d00f730747014(achievementid, progressdata) {
  rejoin_utility::function_ad8206146833a442(achievementid, progressdata);
  common::function_34d520dd8ca5ec48(achievementid, progressdata);
  personal_bests::function_d706af903e23c561(achievementid, progressdata);
  player_progression_achievements::function_f9c086937d2a8eb2(achievementid, progressdata);
  utility::callsharedfunc(#"leagueplay", #"hash_ccd8bef4e302e3ce", achievementid, progressdata);
  utility::callsharedfunc(#"biometricscan", #"hash_86e51a6d5eee9268", achievementid, progressdata);
  utility::callsharedfunc(#"hash_ef1f508dbe73e0f9", #"hash_8f8d14a0a9d71e36", achievementid, progressdata);
  callback::callback(#"hash_22fdd0c3eb081084", {
    #progressdata: progressdata, #achievementid: achievementid, #player: self
  });
}

function function_d748b5fff3953d0c(params) {
  switch (params.messagetype ?? -1) {
    case 1:
      callback::callback(#"hash_66c054d5a487b8bf", params);
      break;
    case 3:
      callback::callback(#"hash_1c25ef6c3ca298", params);
      break;
    case 4:
      callback::callback(#"hash_8bf7ff85041541f4", params);
      break;
  }
}

function addlevelstoexperience(experience, levels) {
  rank = progression_utility::getrankforxp(experience);
  minxp = progression_utility::getrankinfominxp(rank);
  var_fce737ffcd4eb4e4 = progression_utility::getrankinfoxpamt(rank);
  rank += (experience - minxp) / var_fce737ffcd4eb4e4;
  rank += levels;

  if(rank < 0) {
    rank = 0;
    var_88dab4837c0fa964 = 0;
  } else if(rank >= level.maxrank + 1) {
    rank = level.maxrank;
    var_88dab4837c0fa964 = 1;
  } else {
    var_88dab4837c0fa964 = rank - floor(rank);
    rank = int(floor(rank));
  }

  minxp = progression_utility::getrankinfominxp(rank);
  var_fce737ffcd4eb4e4 = progression_utility::getrankinfoxpamt(rank);
  return int(var_88dab4837c0fa964 * var_fce737ffcd4eb4e4) + minxp;
}

function forcespawn() {
  self endon(#"death_or_disconnect");
  self endon(#"spawned");
  wait 60;

  if(self.hasspawned) {
    return;
  }

  if(self.pers["team"] == "spectator" || self.pers["team"] == "codcaster") {
    return;
  }

  if(!class::isvalidclass(self.pers["class"])) {
    self.pers["class"] = "CLASS/CUSTOM1";
    self.class = self.pers["class"];
  }

  thread spawnclient();
}

function kickifdontspawn() {
  if(getdvarint(@ "debug_stopafkcheck", 0) == 1) {
    return;
  }

  if(self.spawnedasspectator && !mayspawn()) {
    return;
  }

  self endon(#"death_or_disconnect");
  self endon(#"spawned");
  self endon(#"attempted_spawn");
  wait_time = getdvarfloat(@ "scr_kick_time", 90);
  min_time = getdvarfloat(@ "scr_kick_mintime", 45);
  var_34ed571137d0025c = getdvarfloat(@ "hash_ebb6b541d00c0665", 120);
  starttime = gettime();

  if(self ishost()) {
    kickwait(var_34ed571137d0025c);
  } else {
    kickwait(wait_time);
  }

  timepassed = (gettime() - starttime) / 1000;

  if(timepassed < wait_time - 0.1 && timepassed < min_time) {
    return;
  }

  if(self.hasspawned) {
    return;
  }

  if(self.pers["team"] == "spectator" || self.pers["team"] == "codcaster") {
    return;
  }

  if(self.spawnedasspectator) {
    return;
  }

  kick(self getentitynumber(), &"exe/playerkicked_inactive", 1);
  level thread[[level.updategameevents]]();
}

function kickwait(waittime) {
  level endon(#"game_ended");
  hostmigration::waitlongdurationwithhostmigrationpause(waittime);
}

function monitorvotekick() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self.votestokick = 0;

  while(self.votestokick < 2) {
    self waittill(#"hash_6e463fdeee2553a2");
    self.votestokick++;
  }

  kick(self getentitynumber(), &"exe/playerkicked_teamkills");
}

function fakevote() {
  wait 1;
  self notify(#"hash_6e463fdeee2553a2");
  wait 3;
  self notify(#"hash_6e463fdeee2553a2");
  wait 2;
  self notify(#"hash_6e463fdeee2553a2");
}

function function_9b598f56f6e13afe() {
  if(getdvarint(@ "hash_62aef0bf73b3a0f", 0) == 0) {
    return 2;
  }

  idealnexttime = gettime() + 2000;

  if(level.var_9704616513dd2a63 < idealnexttime) {
    level.var_9704616513dd2a63 = idealnexttime;
  }

  timeout = (level.var_9704616513dd2a63 - gettime()) * 0.001;
  level.var_9704616513dd2a63 += level.frameduration;
  return timeout;
}

function totaldisttracking(spawnorigin) {
  self notify(#"hash_e64585d812fe89ca");
  self endon(#"hash_e64585d812fe89ca");
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"spawned");
  self endon(#"hash_bf9e476bbaabf508");
  self.var_11fdb6c972ee0ba9 = spawnorigin;

  if(!isDefined(level.var_916baba1930e54af)) {
    if(isbrgamemode()) {
      level.var_916baba1930e54af = getdvarint(@ "hash_a1f0eac17092b910", 240);
    } else {
      level.var_916baba1930e54af = getdvarint(@ "hash_35effe41515eb6d1", 120);
    }
  }

  if(!isDefined(level.var_6f755660e315d1ee)) {
    level.var_6f755660e315d1ee = getdvarfloat(@ "hash_dbca7dad12fdb6df", 100);
  }

  if(!isDefined(level.var_7cde453f4f476997)) {
    level.var_7cde453f4f476997 = getdvarint(@ "hash_25b5baf9db6af062", 3000);
  }

  if(!isDefined(level.var_9306fa36fee119c8)) {
    level.var_9306fa36fee119c8 = utility::function_edc4cc03e9e60b3e(@ "hash_b4a5f052be8479f8", 300, level.gametypebundle.var_a206b7075a54b924);
  }

  if(!isDefined(level.var_9704616513dd2a63)) {
    level.var_9704616513dd2a63 = gettime() + 2000;
  }

  if(!isDefined(level.var_20ae801d59f03ed0)) {
    level.var_20ae801d59f03ed0 = function_558b081106d8c6e8();
  }

  if(level.leagueplaymatch) {
    level.var_9306fa36fee119c8 = 50;
  }

  if(!flags::gameflag("prematch_done")) {
    flags::gameflagwait("prematch_done");
    self.var_11fdb6c972ee0ba9 = self.origin;
  }

  if(!isDefined(self.pers["totalDistTraveled"])) {
    self.pers["totalDistTraveled"] = 0;
  }

  if(!isDefined(self.pers["totalDistTraveledAFK"])) {
    self.pers["totalDistTraveledAFK"] = 0;
  }

  childthread function_17ad02ee25a30eed();

  while(true) {
    wait function_9b598f56f6e13afe();

    if(level.var_cd610bf5eb732b79) {
      throttle::throttle_wait_in_queue(level.var_cd610bf5eb732b79, self);
    }

    function_19b427d151411760();
  }
}

function private function_19b427d151411760() {
  if(self.ignoreafkcheck || self.var_5875cc527b6de6cd) {
    return;
  }

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
    if(isDefined(self.leaderboarddata["averageAltitude"])) {
      self.leaderboarddata["averageAltitude"] = self.leaderboarddata["averageAltitude"] + self.origin[2];
    }

    if(isDefined(level.leaderboardfunc["averageAltitude"])) {
      [[level.leaderboardfunc["averageAltitude"]]](self, self.origin[2]);
    }

    assert(isint(self.origin[2]) || isfloat(self.origin[2]), "<dev string:x198>");

    if(isDefined(self.pers["averageAltitude"])) {
      self.pers["averageAltitude"] = self.pers["averageAltitude"] + self.origin[2];
    }
  }

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
    if(isDefined(self.leaderboarddata["averageAltitudeCount"])) {
      self.leaderboarddata["averageAltitudeCount"] = self.leaderboarddata["averageAltitudeCount"] + 1;
    }

    if(isDefined(level.leaderboardfunc["averageAltitudeCount"])) {
      [[level.leaderboardfunc["averageAltitudeCount"]]](self, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:x198>");

    if(isDefined(self.pers["averageAltitudeCount"])) {
      self.pers["averageAltitudeCount"] = self.pers["averageAltitudeCount"] + 1;
    }
  }

  if(level.var_20ae801d59f03ed0 && self.pers["distTrackingPassedOrResetTime"]) {
    var_f3b3b1290dddec17 = namespace_60583ab69efea94::function_a10af3f5e26c28da();

    if(var_f3b3b1290dddec17 - self.pers["distTrackingPassedOrResetTime"] > level.var_916baba1930e54af) {
      self.pers["distTrackingPassed"] = 0;
      self.pers["totalDistTraveledAFK"] = 0;
      self.var_c38ca5641e393f49 = undefined;
    }
  }

  if(!isDefined(self.var_11fdb6c972ee0ba9)) {
    self.var_11fdb6c972ee0ba9 = self.origin;
  }

  dist = distance(self.var_11fdb6c972ee0ba9, self.origin);

  if(dist <= level.var_6f755660e315d1ee) {
    return;
  }

  self.var_11fdb6c972ee0ba9 = self.origin;

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
    if(isDefined(self.leaderboarddata["totalDistTraveled"])) {
      self.leaderboarddata["totalDistTraveled"] = self.leaderboarddata["totalDistTraveled"] + dist;
    }

    if(isDefined(level.leaderboardfunc["totalDistTraveled"])) {
      [[level.leaderboardfunc["totalDistTraveled"]]](self, dist);
    }

    assert(isint(dist) || isfloat(dist), "<dev string:x198>");

    if(isDefined(self.pers["totalDistTraveled"])) {
      self.pers["totalDistTraveled"] = self.pers["totalDistTraveled"] + dist;
    }
  }

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
    if(isDefined(self.leaderboarddata["totalDistTraveledAFK"])) {
      self.leaderboarddata["totalDistTraveledAFK"] = self.leaderboarddata["totalDistTraveledAFK"] + dist;
    }

    if(isDefined(level.leaderboardfunc["totalDistTraveledAFK"])) {
      [[level.leaderboardfunc["totalDistTraveledAFK"]]](self, dist);
    }

    assert(isint(dist) || isfloat(dist), "<dev string:x198>");

    if(isDefined(self.pers["totalDistTraveledAFK"])) {
      self.pers["totalDistTraveledAFK"] = self.pers["totalDistTraveledAFK"] + dist;
    }
  }

  if(self.vehicle) {
    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
      if(isDefined(self.leaderboarddata["distanceTraveledInVehicle"])) {
        self.leaderboarddata["distanceTraveledInVehicle"] = self.leaderboarddata["distanceTraveledInVehicle"] + dist;
      }

      if(isDefined(level.leaderboardfunc["distanceTraveledInVehicle"])) {
        [[level.leaderboardfunc["distanceTraveledInVehicle"]]](self, dist);
      }

      assert(isint(dist) || isfloat(dist), "<dev string:x198>");

      if(isDefined(self.pers["distanceTraveledInVehicle"])) {
        self.pers["distanceTraveledInVehicle"] = self.pers["distanceTraveledInVehicle"] + dist;
      }
    }
  }

  if(self.pers["totalDistTraveledAFK"] > level.var_9306fa36fee119c8) {
    playerhasmoved();
    return;
  }

  self.var_186c72a9d88370e7 = gettime() + level.var_7cde453f4f476997;
}

function private function_17ad02ee25a30eed() {
  isdriver = 0;

  for(wasdriver = 0; true; wasdriver = isdriver) {
    message = utility::waittill_any_return("vehicle_enter", "vehicle_change_seat", "vehicle_exit", "afk_tracking_resume", "death");

    if(message == "death") {
      function_19b427d151411760();
      continue;
    }

    if(message == "afk_tracking_resume") {
      self.var_11fdb6c972ee0ba9 = self.origin;
      continue;
    }

    var_2e0dc2a26ca862c5 = self.lastvehicleseatchangetime;

    if(message == "vehicle_enter") {
      isdriver = vehicle_occupancy::function_3080323254ba6900(self);
      self.lastvehicleseatchangetime = gettime();
    }

    if(message == "vehicle_change_seat") {
      isdriver = vehicle_occupancy::function_3080323254ba6900(self);
      self.lastvehicleseatchangetime = gettime();
    }

    if(wasdriver != isdriver || message == "vehicle_exit") {
      if(var_2e0dc2a26ca862c5) {
        time = (gettime() - var_2e0dc2a26ca862c5) / 1000;

        if(wasdriver) {
          if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
            if(isDefined(self.leaderboarddata["timeSpentAsDriver"])) {
              self.leaderboarddata["timeSpentAsDriver"] = self.leaderboarddata["timeSpentAsDriver"] + time;
            }

            if(isDefined(level.leaderboardfunc["timeSpentAsDriver"])) {
              [[level.leaderboardfunc["timeSpentAsDriver"]]](self, time);
            }

            assert(isint(time) || isfloat(time), "<dev string:x198>");

            if(isDefined(self.pers["timeSpentAsDriver"])) {
              self.pers["timeSpentAsDriver"] = self.pers["timeSpentAsDriver"] + time;
            }
          }

          continue;
        }

        if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
          if(isDefined(self.leaderboarddata["timeSpentAsPassenger"])) {
            self.leaderboarddata["timeSpentAsPassenger"] = self.leaderboarddata["timeSpentAsPassenger"] + time;
          }

          if(isDefined(level.leaderboardfunc["timeSpentAsPassenger"])) {
            [[level.leaderboardfunc["timeSpentAsPassenger"]]](self, time);
          }

          assert(isint(time) || isfloat(time), "<dev string:x198>");

          if(isDefined(self.pers["timeSpentAsPassenger"])) {
            self.pers["timeSpentAsPassenger"] = self.pers["timeSpentAsPassenger"] + time;
          }
        }
      }
    }
  }
}

function playerhasmoved() {
  self.pers["distTrackingPassed"] = 1;
  self.pers["totalDistTraveledAFK"] = 0;
  self.pers["distTrackingPassedOrResetTime"] = namespace_60583ab69efea94::function_a10af3f5e26c28da();
  self.var_186c72a9d88370e7 = undefined;
}

function initleanplayerstats() {
  if(!isDefined(self.pers["deaths"])) {
    if(!isDefined(self.pers["deaths"])) {
      self.pers["deaths"] = 0;
    }

    persistence::statsetchild("round", "deaths", 0);
  }

  self.deaths = self.pers["deaths"];
  stats::initleaderboardstat("deaths");

  if(!isDefined(self.pers["score"])) {
    if(!isDefined(self.pers["score"])) {
      self.pers["score"] = 0;
    }

    persistence::statsetchild("round", "score", 0);
  }

  self.score = self.pers["score"];
  stats::initleaderboardstat("score");

  if(!isDefined(self.pers["kills"])) {
    if(!isDefined(self.pers["kills"])) {
      self.pers["kills"] = 0;
    }

    persistence::statsetchild("round", "kills", 0);
  }

  self.kills = self.pers["kills"];
  stats::initleaderboardstat("kills");
}

function initplayerstats() {
  if(utility::issharedfuncdefined(#"player", #"hash_d89fce013242f931")) {
    self[[utility::getsharedfunc(#"player", #"hash_d89fce013242f931")]]();
  }

  persistence::initbufferedstats();

  if(!isDefined(self.leaderboarddata)) {
    self.leaderboarddata = [];
  }

  initleanplayerstats();

  if(!isDefined(self.pers["objectivescore"])) {
    if(!isDefined(self.pers["objectivescore"])) {
      self.pers["objectivescore"] = 0;
    }

    if(level.gamemodebundle.var_ef398d9e813bb617) {
      self setplayerdata(level.var_6f9b00680ed002d8, "objectivescore", 0);
      stats::initleaderboardstat("objectivescore");
    }
  }

  self.objectivescore = self.pers["objectivescore"];

  if(!isDefined(self.pers["shortestLife"])) {
    self.pers["shortestLife"] = 0;
  }

  if(!isDefined(self.pers["longestLife"])) {
    self.pers["longestLife"] = 0;
  }

  if(!isDefined(self.pers["suicides"])) {
    self.pers["suicides"] = 0;
  }

  stats::initleaderboardstat("suicides");

  if(!isDefined(self.pers["headshots"])) {
    self.pers["headshots"] = 0;
  }

  stats::initleaderboardstat("headshots");

  if(!isDefined(self.pers["executions"])) {
    self.pers["executions"] = 0;
  }

  if(!isDefined(self.pers["assists"])) {
    if(!isDefined(self.pers["assists"])) {
      self.pers["assists"] = 0;
    }

    persistence::statsetchild("round", "assists", 0);
  }

  self.assists = self.pers["assists"];
  stats::initleaderboardstat("assists");

  if(!isDefined(self.pers["captures"])) {
    if(!isDefined(self.pers["captures"])) {
      self.pers["captures"] = 0;
    }

    persistence::statsetchild("round", "captures", 0);
  }

  stats::initleaderboardstat("captures", &challenges::function_a3678ff124a05f01);

  if(!isDefined(self.pers["returns"])) {
    if(!isDefined(self.pers["returns"])) {
      self.pers["returns"] = 0;
    }

    persistence::statsetchild("round", "returns", 0);
  }

  stats::initleaderboardstat("returns");

  if(!isDefined(self.pers["defends"])) {
    if(!isDefined(self.pers["defends"])) {
      self.pers["defends"] = 0;
    }

    persistence::statsetchild("round", "defends", 0);
  }

  stats::initleaderboardstat("defends");

  if(!isDefined(self.pers["plants"])) {
    if(!isDefined(self.pers["plants"])) {
      self.pers["plants"] = 0;
    }

    persistence::statsetchild("round", "plants", 0);
  }

  stats::initleaderboardstat("plants");

  if(!isDefined(self.pers["defuses"])) {
    if(!isDefined(self.pers["defuses"])) {
      self.pers["defuses"] = 0;
    }

    persistence::statsetchild("round", "defuses", 0);
  }

  stats::initleaderboardstat("defuses");

  if(!isDefined(self.pers["destructions"])) {
    if(!isDefined(self.pers["destructions"])) {
      self.pers["destructions"] = 0;
    }

    persistence::statsetchild("round", "destructions", 0);
  }

  stats::initleaderboardstat("destructions");

  if(!isDefined(self.pers["confirmed"])) {
    if(!isDefined(self.pers["confirmed"])) {
      self.pers["confirmed"] = 0;
    }

    persistence::statsetchild("round", "confirmed", 0);
  }

  stats::initleaderboardstat("confirmed", &challenges::function_a692499a9fdb1cd9);

  if(!isDefined(self.pers["denied"])) {
    if(!isDefined(self.pers["denied"])) {
      self.pers["denied"] = 0;
    }

    persistence::statsetchild("round", "denied", 0);
  }

  stats::initleaderboardstat("denied");

  if(!isDefined(self.pers["rescues"])) {
    if(!isDefined(self.pers["rescues"])) {
      self.pers["rescues"] = 0;
    }

    persistence::statsetchild("round", "rescues", 0);
  }

  stats::initleaderboardstat("rescues");

  if(!isDefined(self.pers["touchdowns"])) {
    if(!isDefined(self.pers["touchdowns"])) {
      self.pers["touchdowns"] = 0;
    }

    persistence::statsetchild("round", "touchdowns", 0);
  }

  stats::initleaderboardstat("touchdowns");

  if(!isDefined(self.pers["fieldgoals"])) {
    if(!isDefined(self.pers["fieldgoals"])) {
      self.pers["fieldgoals"] = 0;
    }

    persistence::statsetchild("round", "fieldgoals", 0);
  }

  stats::initleaderboardstat("fieldgoals");

  if(!isDefined(self.pers["killChains"])) {
    if(!isDefined(self.pers["killChains"])) {
      self.pers["killChains"] = 0;
    }

    persistence::statsetchild("round", "killChains", 0);
  }

  stats::initleaderboardstat("killChains");

  if(!isDefined(self.pers["killsAsSurvivor"])) {
    if(!isDefined(self.pers["killsAsSurvivor"])) {
      self.pers["killsAsSurvivor"] = 0;
    }

    persistence::statsetchild("round", "killsAsSurvivor", 0);
  }

  stats::initleaderboardstat("killsAsSurvivor");

  if(!isDefined(self.pers["killsAsInfected"])) {
    if(!isDefined(self.pers["killsAsInfected"])) {
      self.pers["killsAsInfected"] = 0;
    }

    persistence::statsetchild("round", "killsAsInfected", 0);
  }

  stats::initleaderboardstat("killsAsInfected");

  if(!isDefined(self.pers["teamkills"])) {
    if(!isDefined(self.pers["teamkills"])) {
      self.pers["teamkills"] = 0;
    }
  }

  stats::initleaderboardstat("teamkills");

  if(!isDefined(self.pers["teamdamage"])) {
    if(!isDefined(self.pers["teamdamage"])) {
      self.pers["teamdamage"] = 0;
    }
  }

  if(!isDefined(self.pers["extrascore0"])) {
    if(!isDefined(self.pers["extrascore0"])) {
      self.pers["extrascore0"] = 0;
    }
  }

  stats::initleaderboardstat("extrascore0");

  if(!isDefined(self.pers["extrascore1"])) {
    if(!isDefined(self.pers["extrascore1"])) {
      self.pers["extrascore1"] = 0;
    }
  }

  stats::initleaderboardstat("extrascore1");

  if(!isDefined(self.pers["extrascore2"])) {
    if(!isDefined(self.pers["extrascore2"])) {
      self.pers["extrascore2"] = 0;
    }
  }

  stats::initleaderboardstat("extrascore2");

  if(!isDefined(self.pers["extrascore3"])) {
    if(!isDefined(self.pers["extrascore3"])) {
      self.pers["extrascore3"] = 0;
    }
  }

  stats::initleaderboardstat("extrascore3");

  if(!isDefined(self.pers["extrascore4"])) {
    if(!isDefined(self.pers["extrascore4"])) {
      self.pers["extrascore4"] = 0;
    }
  }

  stats::initleaderboardstat("extrascore4");

  if(!isDefined(self.pers["extrascore5"])) {
    if(!isDefined(self.pers["extrascore5"])) {
      self.pers["extrascore5"] = 0;
    }
  }

  stats::initleaderboardstat("extrascore5");

  if(!isDefined(self.pers["stabs"])) {
    if(!isDefined(self.pers["stabs"])) {
      self.pers["stabs"] = 0;
    }

    persistence::statsetchild("round", "stabs", 0);
  }

  stats::initleaderboardstat("stabs");

  if(!isDefined(self.pers["setbacks"])) {
    if(!isDefined(self.pers["setbacks"])) {
      self.pers["setbacks"] = 0;
    }

    persistence::statsetchild("round", "setbacks", 0);
  }

  stats::initleaderboardstat("setbacks");

  if(!isDefined(self.pers["objTime"])) {
    if(!isDefined(self.pers["objTime"])) {
      self.pers["objTime"] = 0;
    }

    persistence::statsetchild("round", "objTime", 0);
  }

  stats::initleaderboardstat("objTime");

  if(!isDefined(self.pers["gamemodeScore"])) {
    if(!isDefined(self.pers["gamemodeScore"])) {
      self.pers["gamemodeScore"] = 0;
    }

    persistence::statsetchild("round", "gamemodeScore", 0);
  }

  stats::initleaderboardstat("gamemodeScore");

  if(!isDefined(self.pers["damage"])) {
    if(!isDefined(self.pers["damage"])) {
      self.pers["damage"] = 0;
    }

    persistence::statsetchild("round", "damage", 0);
  }

  if(!isDefined(self.pers["damageTaken"])) {
    if(!isDefined(self.pers["damageTaken"])) {
      self.pers["damageTaken"] = 0;
    }
  }

  stats::initleaderboardstat("damage", &challenges::function_cc68cea76d430189);

  if(!isDefined(self.pers["supersEarned"])) {
    self.pers["supersEarned"] = 0;
  }

  stats::initleaderboardstat("supersEarned");

  if(!isDefined(self.pers["downs"])) {
    if(!isDefined(self.pers["downs"])) {
      self.pers["downs"] = 0;
    }

    persistence::statsetchild("round", "downs", 0);
  }

  stats::initleaderboardstat("downs");

  if(!isDefined(self.pers["contracts"])) {
    if(!isDefined(self.pers["contracts"])) {
      self.pers["contracts"] = 0;
    }
  }

  stats::initleaderboardstat("contracts");

  if(!isDefined(self.pers["cur_kill_streak"])) {
    if(!isDefined(self.pers["cur_kill_streak"])) {
      self.pers["cur_kill_streak"] = 0;
    }
  }

  stats::initleaderboardstat("cur_kill_streak");

  if(!isDefined(self.pers["killstreaks_earned"])) {
    if(!isDefined(self.pers["killstreaks_earned"])) {
      self.pers["killstreaks_earned"] = 0;
    }
  }

  stats::initleaderboardstat("killstreaks_earned");

  if(!isDefined(self.pers["survived_rounds"])) {
    if(!isDefined(self.pers["survived_rounds"])) {
      self.pers["survived_rounds"] = 0;
    }
  }

  stats::initleaderboardstat("survived_rounds");

  if(!isDefined(self.pers["gold_secure"])) {
    if(!isDefined(self.pers["gold_secure"])) {
      self.pers["gold_secure"] = 0;
    }
  }

  stats::initleaderboardstat("gold_secure");

  if(!isDefined(self.pers["gold_collected"])) {
    if(!isDefined(self.pers["gold_collected"])) {
      self.pers["gold_collected"] = 0;
    }
  }

  stats::initleaderboardstat("gold_collected");

  if(!isDefined(self.pers["objective_kills"])) {
    if(!isDefined(self.pers["objective_kills"])) {
      self.pers["objective_kills"] = 0;
    }
  }

  stats::initleaderboardstat("objective_kills");

  if(!self.pers["cookie_collected"]) {
    if(!isDefined(self.pers["cookie_collected"])) {
      self.pers["cookie_collected"] = 0;
    }
  }

  stats::initleaderboardstat("cookie_collected");

  if(!self.pers["cookie_deposited"]) {
    if(!isDefined(self.pers["cookie_deposited"])) {
      self.pers["cookie_deposited"] = 0;
    }
  }

  stats::initleaderboardstat("cookie_deposited");

  if(!self.pers["objective_kills"]) {
    if(!isDefined(self.pers["objective_kills"])) {
      self.pers["objective_kills"] = 0;
    }
  }

  stats::initleaderboardstat("objective_kills");

  if(!isDefined(self.pers["objectives_completed"])) {
    if(!isDefined(self.pers["objectives_completed"])) {
      self.pers["objectives_completed"] = 0;
    }
  }

  stats::initleaderboardstat("objectives_completed");

  if(!isDefined(self.pers["top_squad_kills"])) {
    if(!isDefined(self.pers["top_squad_kills"])) {
      self.pers["top_squad_kills"] = 0;
    }
  }

  stats::initleaderboardstat("top_squad_kills");

  if(!isDefined(self.pers["supplies_retrieved"])) {
    if(!isDefined(self.pers["supplies_retrieved"])) {
      self.pers["supplies_retrieved"] = 0;
    }
  }

  stats::initleaderboardstat("supplies_retrieved");

  if(!isDefined(self.pers["combo_score"])) {
    if(!isDefined(self.pers["combo_score"])) {
      self.pers["combo_score"] = 0;
    }
  }

  stats::initleaderboardstat("combo_score");

  if(!isDefined(self.pers["combo_high_score"])) {
    if(!isDefined(self.pers["combo_high_score"])) {
      self.pers["combo_high_score"] = 0;
    }
  }

  stats::initleaderboardstat("combo_high_score");

  if(!isDefined(self.pers["combo_action_count"])) {
    if(!isDefined(self.pers["combo_action_count"])) {
      self.pers["combo_action_count"] = 0;
    }
  }

  stats::initleaderboardstat("combo_action_count");

  if(!isDefined(self.pers["combo_heat_time"])) {
    if(!isDefined(self.pers["combo_heat_time"])) {
      self.pers["combo_heat_time"] = 0;
    }
  }

  stats::initleaderboardstat("combo_heat_time");

  if(!isDefined(self.pers["overcharge_count"])) {
    if(!isDefined(self.pers["overcharge_count"])) {
      self.pers["overcharge_count"] = 0;
    }
  }

  stats::initleaderboardstat("overcharge_count");

  if(!isDefined(self.pers["sabattack_obj_kill_count"])) {
    if(!isDefined(self.pers["sabattack_obj_kill_count"])) {
      self.pers["sabattack_obj_kill_count"] = 0;
    }
  }

  stats::initleaderboardstat("sabattack_obj_kill_count");

  if(!isDefined(self.pers["prop_obj_time"])) {
    self.pers["prop_obj_time"] = 0;
  }

  stats::initleaderboardstat("prop_obj_time");

  if(!isDefined(self.pers["prop_survived"])) {
    self.pers["prop_survived"] = 0;
  }

  stats::initleaderboardstat("prop_survived");

  if(!isDefined(self.pers["prop_decoys_destroyed"])) {
    self.pers["prop_decoys_destroyed"] = 0;
  }

  stats::initleaderboardstat("prop_decoys_destroyed");

  if(!isDefined(self.pers["time"])) {
    if(!isDefined(self.pers["time"])) {
      self.pers["time"] = 0;
    }
  }

  stats::initleaderboardstat("time");

  if(!isDefined(self.pers["escortEnt_kills"])) {
    self.pers["escortEnt_kills"] = 0;
  }

  stats::initleaderboardstat("escortEnt_kills");

  if(!isDefined(self.pers["placement"])) {
    if(!isDefined(self.pers["placement"])) {
      self.pers["placement"] = 0;
    }
  }

  stats::initleaderboardstat("placement");

  if(!isDefined(self.pers["wins"])) {
    self.pers["wins"] = 0;
  }

  stats::initleaderboardstat("wins");

  if(!isDefined(self.pers["losses"])) {
    self.pers["losses"] = 0;
  }

  stats::initleaderboardstat("losses");

  if(!isDefined(self.pers["topFive"])) {
    self.pers["topFive"] = 0;
  }

  stats::initleaderboardstat("topFive");

  if(!isDefined(self.pers["topTen"])) {
    self.pers["topTen"] = 0;
  }

  stats::initleaderboardstat("topTen");

  if(!isDefined(self.pers["topTwentyFive"])) {
    self.pers["topTwentyFive"] = 0;
  }

  stats::initleaderboardstat("topTwentyFive");

  if(!isDefined(self.pers["gamesPlayed"])) {
    self.pers["gamesPlayed"] = 0;
  }

  stats::initleaderboardstat("gamesPlayed");

  if(!isDefined(self.pers["cash"])) {
    self.pers["cash"] = 0;
  }

  stats::initleaderboardstat("cash");

  if(!isDefined(self.pers["eliteStarted"])) {
    self.pers["eliteStarted"] = 0;
  }

  stats::initleaderboardstat("eliteStarted");

  if(!isDefined(self.pers["eliteCompleted"])) {
    self.pers["eliteCompleted"] = 0;
  }

  stats::initleaderboardstat("eliteCompleted");

  if(!isDefined(self.pers["eliteBlocked"])) {
    self.pers["eliteBlocked"] = 0;
  }

  stats::initleaderboardstat("eliteBlocked");

  if(!isDefined(self.pers["secondaryVictories"])) {
    self.pers["secondaryVictories"] = 0;
  }

  stats::initleaderboardstat("secondaryVictories");

  if(!isDefined(self.pers["weaponCaseExfils"])) {
    self.pers["weaponCaseExfils"] = 0;
  }

  stats::initleaderboardstat("weaponCaseExfils");

  if(!isDefined(self.pers["weaponCaseWins"])) {
    self.pers["weaponCaseWins"] = 0;
  }

  stats::initleaderboardstat("weaponCaseWins");

  if(!isDefined(self.pers["contribution"])) {
    self.pers["contribution"] = 0;
  }

  stats::initleaderboardstat("contribution");

  if(!isDefined(self.pers["kioskRevives"])) {
    self.pers["kioskRevives"] = 0;
  }

  stats::initleaderboardstat("kioskRevives");

  if(!isDefined(self.pers["goals"])) {
    self.pers["goals"] = 0;
  }

  stats::initleaderboardstat("goals");

  if(!isDefined(self.pers["segmentCaptures"])) {
    if(!isDefined(self.pers["segmentCaptures"])) {
      self.pers["segmentCaptures"] = 0;
    }

    persistence::statsetchild("round", "segmentCaptures", 0);
  }

  stats::initleaderboardstat("segmentCaptures");

  if(!isDefined(self.pers["highestMultikill"])) {
    self.pers["highestMultikill"] = 0;
  }

  if(!isDefined(self.pers["untradedDeaths"])) {
    self.pers["untradedDeaths"] = 0;
  }

  if(!isDefined(self.pers["tradedKills"])) {
    self.pers["tradedKills"] = 0;
  }

  if(!isDefined(self.pers["tradedDeaths"])) {
    self.pers["tradedDeaths"] = 0;
  }

  if(!isDefined(self.pers["wallbangs"])) {
    self.pers["wallbangs"] = 0;
  }

  if(!isDefined(self.pers["wallbangsdamage"])) {
    self.pers["wallbangsdamage"] = 0;
  }

  if(!isDefined(self.pers["hvtKills"])) {
    self.pers["hvtKills"] = 0;
  }

  stats::initleaderboardstat("hvtKills");

  if(!isDefined(self.pers["zombieDeaths"])) {
    self.pers["zombieDeaths"] = 0;
  }

  if(!isDefined(self.pers["stolenCarePackages"])) {
    self.pers["stolenCarePackages"] = 0;
  }

  if(!isDefined(self.pers["reportedStolenCarePackages"])) {
    self.pers["reportedStolenCarePackages"] = 0;
  }

  if(!isDefined(self.pers["enemiesCrushedByCarePackages"])) {
    self.pers["enemiesCrushedByCarePackages"] = 0;
  }

  if(!isDefined(self.pers["teamKillPunish"])) {
    self.pers["teamKillPunish"] = 0;
  }

  if(!isDefined(self.pers["longestStreak"])) {
    self.pers["longestStreak"] = 0;
  }

  stats::initleaderboardstat("longestStreak");

  if(!isDefined(self.pers["bonusScore"])) {
    self.pers["bonusScore"] = 0;
  }

  self.pers["lives"] = game_utility_mp::getgametypenumlives();
  persistence::statsetchild("round", "killStreak", 0);
  persistence::statsetchild("round", "loss", 0);
  persistence::statsetchild("round", "win", 0);
  persistence::statsetchild("round", "scoreboardType", "none");
  stats::initleaderboardstat("killStreak");
  stats::initleaderboardstat("loss");
  stats::initleaderboardstat("win");
}

function addtoteamcount(addlives) {
  assert(isPlayer(self));
  assert(isDefined(self.team));
  assert(isDefined(self.pers["<dev string:x466>"]));
  assert(self.team == self.pers["<dev string:x466>"]);
  thread teams::addplayertoteam(self, self.team, addlives);
  [[level.updategameevents]]();
}

function removefromteamcount() {
  assert(isPlayer(self));
  assert(isDefined(self.team));
  assert(isDefined(self.pers["<dev string:x466>"]));
  assert(self.team == self.pers["<dev string:x466>"]);
  teams::removeplayerfromteam(self, self.team);
}

function addtoalivecount(context, var_901b91bb37898aba = 0) {
  assert(isPlayer(self));
  teamadding = self.team;

  if(!(isDefined(self.alreadyaddedtoalivecount) && self.alreadyaddedtoalivecount)) {
    teams::modifyteamdata(teamadding, "hasSpawned", 1);
    incrementalivecount(teamadding, undefined, context);
  }

  self.alreadyaddedtoalivecount = undefined;

  if(var_901b91bb37898aba) {
    return;
  }

  alivecounttotal = 0;

  foreach(entry in level.teamnamelist) {
    alivecounttotal += teams::getteamdata(entry, "aliveCount");
  }

  if(alivecounttotal > level.maxplayercount) {
    level.maxplayercount = alivecounttotal;
  }
}

function incrementalivecount(teamadding, var_68e08a7602d95dd9, context) {
  teams::addtoteamlives(self, teamadding, var_68e08a7602d95dd9, context);
  [[level.updategameevents]]();
}

function removefromalivecount(disconnected, context, var_9eeb864f3ff429f0) {
  assert(isPlayer(self));
  lives = self.pers["lives"];
  var_68e08a7602d95dd9 = game_utility_mp::getgametypenumlives() != 0 && lives == 0 && !level.skipplaybodycountsound && !self.skipplaybodycountsound;
  self notify(#"remove_from_alive_count");
  var_f592219b5a2e310c = self.switching_teams && self.joining_team == self.team ? self.leaving_team : self.team;

  if(isDefined(disconnected) && game_utility_mp::getbasegametype() != "control") {
    removeallfromlivescount();

    if(self.gulag) {
      level.var_bb25c34ae28e413f--;
    }
  } else if(isDefined(self.switching_teams)) {
    if(!level.ingraceperiod || self.hasdonecombat) {
      teams::modifyteamdata(var_f592219b5a2e310c, "hasSpawned", -1);

      if(lives && game_utility_mp::getbasegametype() != "control") {
        self.pers["lives"]--;
      }
    }
  }

  decrementalivecount(var_f592219b5a2e310c, var_68e08a7602d95dd9, context, var_9eeb864f3ff429f0);
}

function function_f50f2e6bc47756b7(team, player) {
  if(!isarray(level.teamdata[team]["alivePlayers"])) {
    return 0;
  }

  return arraycontains(level.teamdata[team]["alivePlayers"], player);
}

function decrementalivecount(var_f592219b5a2e310c, var_68e08a7602d95dd9, context, var_9eeb864f3ff429f0 = 1) {
  teams::removefromteamlives(self, var_f592219b5a2e310c, var_68e08a7602d95dd9, context);

  if(var_9eeb864f3ff429f0) {
    [[level.updategameevents]]();
  }
}

function addtolivescount() {
  assert(isPlayer(self));
  teams::modifyteamdata(self.team, "livesCount", self.pers["lives"]);
}

function removefromlivescount() {
  assert(isPlayer(self));
  teams::setteamdata(self.team, "livesCount", int(max(0, teams::getteamdata(self.team, "livesCount") - 1)));
}

function removeallfromlivescount() {
  assert(isPlayer(self));
  teams::setteamdata(self.team, "livesCount", int(max(0, teams::getteamdata(self.team, "livesCount") - self.pers["lives"])));
}

function resetuiomnvarscommon() {
  if(isDefined(level.resetuiomnvargamemode)) {
    [[level.resetuiomnvargamemode]]();
  }

  self setclientomnvar("ui_objective_pinned_text_param", 0);
  self setclientomnvar("ui_securing", 0);
  self setclientomnvar("ui_reviver_id", -1);
  self setclientomnvar("ui_killcam_end_milliseconds", 0);
  self setclientomnvar("ui_edge_glow", 0);
  self setclientomnvar("ui_life_kill_count", 0);
}

function resetuidvarsonconnect() {
  resetuiomnvarscommon();
  self setclientdvar(@ "ui_eyes_on_end_milliseconds", 0);
  hud_message::function_ef4318a0090caa0f(#"hide_match_hint");

  if(!self.var_b660cc1baffd76e8) {
    self setclientomnvar("post_game_state", 0);
  }

  if(flags::gameflag("prematch_done")) {
    self setclientomnvar("ui_match_in_progress", 1);
    return;
  }

  self setclientomnvar("ui_match_in_progress", 0);
}

function resetuidvarsonspectate() {
  resetuiomnvarscommon();
  self setclientdvar(@ "ui_eyes_on_end_milliseconds", 0);
}

function clearpinnedobjectives() {
  if(isbot(self)) {
    return;
  }

  if(isDefined(level.objectives)) {
    foreach(objective in level.objectives) {
      if(isDefined(objective.objidnum)) {
        objidpoolmanager::objective_unpin_player(objective.objidnum, self, objective.showoncompass);
      }
    }
  }

  if(isDefined(level.uncapturableobjectives)) {
    foreach(objective in level.uncapturableobjectives) {
      if(isDefined(objective.objidnum)) {
        objidpoolmanager::objective_unpin_player(objective.objidnum, self, objective.showoncompass);
      }
    }
  }
}

function showgamemodeobjectivetext() {
  if(self.hasspawned) {
    return;
  }

  if(!showmatchhint()) {
    return;
  }

  if(flags::gameflag("prematch_done")) {
    return;
  }

  flags::gameflagwait("prematch_done");
  self endon(#"disconnect");
  wait 1;

  if(!isDefined(self)) {
    return;
  }

  if(!isDefined(self.pers["team"])) {
    return;
  }

  player_team = self.pers["team"];
  hintmessage = game_utility_mp::getobjectivehinttext(player_team);

  if(isDefined(hintmessage)) {
    idx = 0;

    if(game["defenders"] == player_team) {
      idx = 1;
    }

    self setclientomnvar("ui_objective_text", idx);
    wait 6;
    self setclientomnvar("ui_objective_text", -1);
  }
}

function function_7376357a50f8c839() {
  self notify(#"hash_b390e807b97e629a");
  self endon(#"hash_b390e807b97e629a");
  flags::gameflagwait("prematch_done");
  damage_effects::onexitdeathsdoor(0);
}

function function_ccdd146f3e6e3c82() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  flags::gameflagwait("prematch_fade_done");

  if(outofbounds::isoob(self)) {
    self.var_65c6b1940f2e9d1f = 1;
  }
}

function showmatchhint() {
  gametype = game_utility::getgametype();

  switch (gametype) {
    case #"hash_5ff8e011d5b9d1c8":
      if(isDefined(game["roundsPlayed"]) && game["roundsPlayed"] > 0) {
        return false;
      }

      break;
    default:
      break;
  }

  return true;
}

function trydisableminimap() {
  if(isbrgamemode() && game["inLiveLobby"]) {
    return;
  }

  if(player::alwaysshowminimap()) {
    return;
  }

  if(!self.showuavminimaponspawn && !isDefined(self.perks["specialty_always_minimap"])) {
    player::hideminimap(1);
  }

  self.showuavminimaponspawn = 0;

  level.var_95e3820147b0c696 = 0;
}

function managerespawnfade(var_e112bbd4603b3430, var_6d1c3057335c2b69) {
  self endon(#"disconnect");

  if(self.respawnfade) {
    return;
  }

  self.respawnfade = 1;
  self notify(#"hash_cd887b0b6288d8cc");

  if(!isDefined(var_e112bbd4603b3430)) {
    var_e112bbd4603b3430 = 0;
  }

  fadeduration = var_e112bbd4603b3430;

  if(fadeduration > 0) {
    var_bbb8bb827b4d548b = 0;
    framecount = fadeduration / level.framedurationseconds;
    var_fb561b1f5305f2a0 = 1 / framecount;
    currentframe = 0;

    while(currentframe < framecount) {
      currentframe++;
      var_bbb8bb827b4d548b += var_fb561b1f5305f2a0;
      var_bbb8bb827b4d548b = clamp(var_bbb8bb827b4d548b, 0, 1);
      self setclientomnvar("ui_world_fade", var_bbb8bb827b4d548b);
      waitframe();
    }
  } else {
    self setclientomnvar("ui_world_fade", 1);
  }

  self notify(#"fadedown_complete");
  restorehud = 0;

  if(!player::isreallyalive(self)) {
    self waittill(#"spawned_player");
    restorehud = 1;
  }

  flags::gameflagwait("prematch_done");

  if(restorehud) {
    utility::hidehudenable();
  }

  wait 2;
  self notify(#"fadeUp_start");

  if(!isDefined(var_6d1c3057335c2b69)) {
    var_6d1c3057335c2b69 = 0;
  }

  fadeduration = var_6d1c3057335c2b69;

  if(fadeduration > 0) {
    var_bbb8bb827b4d548b = 1;
    framecount = fadeduration / level.framedurationseconds;
    var_fb561b1f5305f2a0 = 1 / framecount;
    currentframe = 0;

    while(currentframe < framecount) {
      currentframe++;
      var_bbb8bb827b4d548b -= var_fb561b1f5305f2a0;
      var_bbb8bb827b4d548b = clamp(var_bbb8bb827b4d548b, 0, 1);
      self setclientomnvar("ui_world_fade", var_bbb8bb827b4d548b);
      waitframe();
    }
  } else {
    self setclientomnvar("ui_world_fade", 0);
  }

  if(restorehud) {
    utility::hidehuddisable();
  }

  self.respawnfade = undefined;
  self notify(#"hash_611f653c65c17308");
}

function function_558b081106d8c6e8() {
  if(isDefined(level.var_d0594eb464c4d6ee)) {
    return [[level.var_d0594eb464c4d6ee]]();
  }

  return 1;
}

function private function_1ce1d94092b605f4(var_a0a7729a6a2969e9) {
  self endon(#"disconnect");
  self waittillmatch(#"challengeprogress", var_a0a7729a6a2969e9);
  challenges::initgameflags(var_a0a7729a6a2969e9);

  if(challenges::function_7e5184c2a3117516(#"game_flags_user", #"has_premium")) {
    println("<dev string:x538>");
  }

  if(challenges::function_7e5184c2a3117516(#"game_flags_user", #"has_battlepass")) {
    println("<dev string:x55f>");
  }

  if(challenges::function_7e5184c2a3117516(#"game_flags_user", #"has_blackcell")) {
    println("<dev string:x58c>");
  }

  if(challenges::function_7e5184c2a3117516(#"hash_4a7f024e87253788", #"hash_cbddf4cbba197f26")) {
    println("<dev string:x5b8>");
    challenges::function_79cc4302a65cff47(#"hash_4a7f024e87253788", #"hash_cbddf4cbba197f26");
  }
}

function function_85ec963075a77a92() {
  if(level.gameended) {
    return;
  }

  self endon(#"disconnect");
  self endon(#"spawned_player");
  self endon(#"hash_4a0590e04aac48c9");
  level endon(#"game_ended");
  self.currentspectatetarget = undefined;
  self.var_993ed3af20851563 = undefined;
  self.var_78eccdb92a3a3896 = undefined;

  thread debugcommands();

  while(true) {
    self waittill(#"spectating_cycle_start", playertospectate);

    if(self.spectatekillcam || self.var_6db12e4862ea2427) {
      level thread game_utility::fadetoblackforplayerkeepui(self, 0, 0);
      continue;
    }

    if(isDefined(playertospectate)) {
      if(!isDefined(self.var_78eccdb92a3a3896)) {
        function_b399929b69e34ba0(1);
        thread removespectateblackonspawn();
        thread function_deac50631b68263d();
      }

      if(!player::isreallyalive(playertospectate)) {
        function_b399929b69e34ba0(1);
        continue;
      }

      thread removespectateblackonspectatecycle(playertospectate);
    }
  }
}

function removespectateblackonspectatecycle(playertospectate) {
  self endon(#"disconnect");
  self endon(#"spawned_player");
  self endon(#"hash_4a0590e04aac48c9");
  level endon(#"game_ended");
  playertospectate endon(#"death_or_disconnect");
  self notify(#"hash_e204e08e08abcc47");
  self endon(#"hash_e204e08e08abcc47");
  self.currentspectatetarget = playertospectate;
  self waittill(#"spectating_cycle");

  if(!isDefined(self.var_993ed3af20851563)) {
    level thread game_utility::fadetoblackforplayerkeepui(self, 0, 0.25);
  }

  self.currentspectatetarget = undefined;
  self.var_993ed3af20851563 = playertospectate;
  thread watchforcurrentspectateclientdeathordisconnect();
}

function watchforcurrentspectateclientdeathordisconnect() {
  self endon(#"disconnect");
  self endon(#"spawned_player");
  self endon(#"hash_4a0590e04aac48c9");
  level endon(#"game_ended");
  self notify(#"hash_b5f908cba52a51fd");
  self endon(#"hash_b5f908cba52a51fd");
  self.var_993ed3af20851563 waittill(#"death_or_disconnect");
  function_b399929b69e34ba0(0);
  params = spawnStruct();
  params.spectatingplayer = self;
  level callback::callback("spectating_target_death_or_disconnect", params);
}

function function_b399929b69e34ba0(instant) {
  self.currentspectatetarget = undefined;
  self.var_993ed3af20851563 = undefined;
  self.var_78eccdb92a3a3896 = 1;
  fadeduration = instant ? 0 : 1;
  level thread game_utility::fadetoblackforplayerkeepui(self, 1, fadeduration);
}

function removespectateblackonspawn() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self notify(#"hash_92513d0f7a3ab77");
  self endon(#"hash_92513d0f7a3ab77");
  self waittill(#"spawned_player");
  level thread game_utility::fadetoblackforplayerkeepui(self, 0, 0);
}

function function_deac50631b68263d() {
  self endon(#"disconnect");
  level waittill(#"game_ended");
  level thread game_utility::fadetoblackforplayerkeepui(self, 0, 0);
}

function function_19dd880fb6bc11a2() {
  if(getdvarint(@ "scr_globalautopilot", 0) == 1 || getdvarint(@ "hash_636cff6350e5f626", 0) == 1) {
    level callback::add(#"player_spawned", &function_1aea56e25cfb40f8);
  }

  if(getdvarint(@ "scr_globalautopilot", 0) == 1) {
    setdvarifuninitialized(@ "hash_876e1130767adf57", 30);
  }
}

function private function_1aea56e25cfb40f8(params) {
  if(self.var_f188ea8f251285a0 == 0) {
    return;
  }

  if(getdvarint(@ "scr_globalautopilot", 0) == 1 || self isplayerheadless() && getdvarint(@ "hash_636cff6350e5f626", 0) == 1) {
    self function_ffb0711adb6d8d0d();
  }
}

function spawnpoint_setspawnpoint(pos, angles, overrideent, isti, var_18b7235092c7464) {
  spawnpoint_clearspawnpoint();
  spawnpoint = undefined;

  if(isDefined(overrideent)) {
    spawnpoint = overrideent;
  } else {
    spawnpoint = spawn("script_model", pos);
  }

  spawnpoint.playerspawnpos = pos;
  spawnpoint.playerspawnangles = angles;
  spawnpoint.notti = !isti;
  spawnpoint.issuper = istrue(overrideent.issuper);
  spawnpoint.var_18b7235092c7464 = var_18b7235092c7464;

  if(var_18b7235092c7464) {
    zoffset = getdvarint(@ "hash_aae1c46aed802dea", 30);
    spawnpoint.playerspawnpos += (0, 0, zoffset * -1);
  }

  self.setspawnpoint = spawnpoint;
}

function spawnpoint_clearspawnpoint(wasdestroyed, var_5644e579357ab063, hidefeedback) {
  if(isDefined(self.setspawnpoint)) {
    if(self.setspawnpoint.notti) {
      self.setspawnpoint delete();
      return;
    }

    if(utility::issharedfuncdefined(#"tac_insert", #"destroy")) {
      self.setspawnpoint[[utility::getsharedfunc(#"tac_insert", #"destroy")]](wasdestroyed, var_5644e579357ab063, hidefeedback);
    }
  }
}

function function_8d15c151f143de4e(ent, isti) {
  if(!isDefined(ent)) {
    self notify(#"hash_28a7bf6591914550");
    return;
  }

  spawnpoint = ent;
  spawnpoint.playerspawnpos = ent.origin;
  spawnpoint.playerspawnangles = ent.angles;
  spawnpoint.notti = !isti;
  spawnpoint.issuper = istrue(ent.issuper);
  self.setspawnpoint = spawnpoint;
}

function debugcommands() {
  while(true) {
    if(getdvarint(@ "hash_ebeff7f31e599ecb", 0) != 0) {
      setDvar(@ "hash_ebeff7f31e599ecb", 0);

      if(isDefined(self.currentspectatetarget)) {
        self.currentspectatetarget damage::_suicide();
      }
    }

    if(getdvarint(@ "hash_1bc12e3cf57a5f09", 0) != 0) {
      setDvar(@ "hash_1bc12e3cf57a5f09", 0);

      if(isDefined(self.var_993ed3af20851563)) {
        self.var_993ed3af20851563 damage::_suicide();
      }
    }

    waitframe();
  }
}

# /