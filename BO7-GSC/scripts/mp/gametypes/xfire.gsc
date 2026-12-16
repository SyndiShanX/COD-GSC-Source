/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\xfire.gsc
******************************************/

#using script_194f8050b4a6d3a1;
#using script_26f5997b01261edd;
#using script_2d110487966779fc;
#using script_30a611dc97bb45c;
#using script_353e34c229ca1589;
#using script_3bdadfff7554ceba;
#using script_3c8ea7f78632414c;
#using script_44d041e3f6378fc4;
#using script_49ad4836e54c2e6b;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_596b87215f1ff115;
#using script_5ad24b30e5045cbe;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\bots\bots;
#using scripts\mp\damage;
#using scripts\mp\events;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\arena;
#using scripts\mp\gametypes\bradley_spawner;
#using scripts\mp\gametypes\common;
#using scripts\mp\gametypes\obj_dom;
#using scripts\mp\globallogic;
#using scripts\mp\hud_message;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\spawnlogic;
#using scripts\mp\spectating;

#namespace xfire;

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
  level.ontimelimit = &ontimelimit;
  level.teambased = 1;
  level.onstartgametype = &onstartgametype;
  level.getspawnpoint = &getspawnpoint;
  level.onnormaldeath = &onnormaldeath;
  level.onplayerkilled = &onplayerkilled;
  level.modeonspawnplayer = &onspawnplayer;
  level.onplayerconnect = &onplayerconnect;
  level.ontimelimitot = &ontimelimitot;
  level.checkforlaststandwipe = &function_ef9ae9cfec94a6e3;
  level.objectivebased = 1;
  level.overridetimelimitclock = 15;

  if(!getdvarint(@ "hash_d398d397afae6d0", 0)) {
    level.allowlatecomers = 0;
  }

  game["dialog"]["gametype"] = "dx_mp_mcut_mode_t141_name";

  if(game_utility::function_d3f8957534dc62af()) {
    game["dialog"]["gametype"] = "hc_" + game["dialog"]["gametype"];
  } else if(level.forcethirdperson) {
    game["dialog"]["gametype"] = "thirdp_" + game["dialog"]["gametype"];
  }

  game["dialog"]["boost"] = "iw9_mtdm_mode_uktl_bost";
  game["dialog"]["offense_obj"] = "iw9_mtdm_mode_uktl_bost";
  game["dialog"]["defense_obj"] = "iw9_mtdm_mode_uktl_bost";
  game["dialog"]["team_eliminated"] = "dx_mp_mcut_mode_t141_telm";
  hud_message::function_e369cd82a03687e0();

  if(game_utility_mp::matchmakinggame()) {
    level.shouldgamelobbyremainintact = &shouldgamelobbyremainintact;
  }

  level thread outlinemultiteam();
  namespace_a60e6d7e4e2fbfbf::function_9c34b2b20eea4249(3);
  namespace_a60e6d7e4e2fbfbf::function_654398669848ca76(["allies", "axis", "team_three"]);
  level.var_6e5750bc280a95dc = 0;
  level.var_d30790bd1daefad5 = 0;
  level.var_c9c131a041796786 = 0;
  setomnvar("ui_cutthroat_num_reviving_team_1", 0);
  setomnvar("ui_cutthroat_num_reviving_team_2", 0);
  setomnvar("ui_cutthroat_num_reviving_team_3", 0);
  level.var_4e8e29cfe8ef37d7 = 0;
  level.var_1d69db637f5dd116 = 0;
  level.var_3b80f5dc06da38e5 = 0;
  setomnvar("ui_cutthroat_num_downed_team_1", 0);
  setomnvar("ui_cutthroat_num_downed_team_2", 0);
  setomnvar("ui_cutthroat_num_downed_team_3", 0);
  callback::add(#"player_laststand", &function_e0893a969443e61d);
  callback::add(#"player_laststand_exit", &function_a6c97d841e5c9801);
  callback::add(#"hash_10f8de150ae73452", &function_efd2167e7472f820);
  callback::add(#"hash_bca297ef8a461ca2", &function_4adc8ecb32cc78c1);
}

function onplayerconnect(player) {
  disconnect_event_aggregator::registerondisconnecteventcallback(&onplayerdisconnect);
}

function onplayerdisconnect(player) {}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
  setdynamicdvar(@ "scr_war_promode", 0);
  setdynamicdvar(@ "hash_9ad50234c5ffaf1d", getmatchrulesdata("arenaData", "winCondition"));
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

  setupwaypointicons();
  seticonnames();
  thread arena::waittooverridegraceperiod();
  bradley_spawner::inittankspawns();
  level thread spawngameendflagzone(1);

  if(false) {
    function_3d2f6adc4704da26();
  }
}

function updategametypedvars() {
  common::updatecommongametypedvars();
  level.overtimeflag = dvars::dvarfloatvalue("overtimeFlag", 10, 0, 30);

  if(level.overtimeflag > 0) {
    level.ontimelimitgraceperiod = level.overtimeflag;
    level.currenttimelimitdelay = 0;
    level.canprocessot = 1;
  }

  level.wincondition = dvars::dvarintvalue("winCondition", 1, 0, 2);
  setomnvar("ui_wincondition", level.wincondition);
  level.objmodifier = dvars::dvarintvalue("objModifier", 0, 0, 4);
  level.flagcapturetime = dvars::dvarfloatvalue("flagCaptureTime", 3, 0, 30);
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

  if(!isDefined(level.var_cb02295cc7eccd8c)) {
    level.var_cb02295cc7eccd8c = [];
  }

  if(!isDefined(level.var_cb02295cc7eccd8c[spawnteam])) {
    level.var_cb02295cc7eccd8c[spawnteam] = [];
  }

  var_cbbf9aff678155d2 = level.teamnamelist;

  for(i = 0; i < game["roundsPlayed"]; i++) {
    var_cbbf9aff678155d2[var_cbbf9aff678155d2.size] = var_cbbf9aff678155d2[0];
    var_cbbf9aff678155d2 = utility::array_slice(var_cbbf9aff678155d2, 1, level.teamnamelist.size + 1);
  }

  teams_key = [];

  foreach(index, team in level.teamnamelist) {
    teams_key[team] = var_cbbf9aff678155d2[index];
  }

  spawns = getspawnarray("mp_xfire_spawn_" + teams_key[spawnteam] + "_start");

  foreach(spawner in spawns) {
    if(isDefined(level.var_cb02295cc7eccd8c[spawnteam][spawner.index])) {
      continue;
    }

    level.var_cb02295cc7eccd8c[spawnteam][spawner.index] = spawner;
    return spawner;
  }

  return utility::array_random(spawns);
}

function spawngameendflagzone(ispreview) {
  arenaflag = getEntArray("flag_xfire", #targetname);
  var_e1a7bc69e6f0955 = randomint(arenaflag.size);
  gamelogic_mp::setwaypointiconinfo("icon_waypoint_locked", 0, "neutral", "MP_INGAME_ONLY/OBJ_LOCKED_CAPS", "icon_waypoint_locked", 0, undefined);
  gamelogic_mp::setwaypointiconinfo("icon_waypoint_ot", 0, "neutral", "MP_INGAME_ONLY/OBJ_OTFLAGLOC_CAPS", "icon_waypoint_overtime", 0);

  if(!isDefined(arenaflag[var_e1a7bc69e6f0955])) {
    assertmsg("<dev string:x24>");
    return;
  }

  level.arenaflag = arenaflag[var_e1a7bc69e6f0955];
  trigger = arenaflag[var_e1a7bc69e6f0955];

  if(isDefined(trigger.target)) {
    visuals[0] = getEnt(trigger.target, #targetname);
  } else {
    visuals[0] = spawn("script_model", trigger.origin);
    visuals[0].angles = trigger.angles;
  }

  trigger.objectivekey = "_a";
  trigger.iconname = "_a";
  arenaflag = obj_dom::setupobjective(trigger, "neutral", undefined, 1);
  arenaflag.iconname = "";
  arenaflag.onuse = &function_dcda5232cc5c9423;
  arenaflag.onbeginuse = &arena::arenaflag_onusebegin;
  arenaflag.onenduse = &arena::arenaflag_onuseend;
  arenaflag.onuseupdate = &arena::arenaflag_onuseupdate;
  arenaflag.oncontested = &arena::arenaflag_oncontested;
  arenaflag.onuncontested = &arena::arenaflag_onuncontested;
  arenaflag.isarena = 1;
  arenaflag gameobjects::pinobjiconontriggertouch();
  arenaflag.id = "domFlag";
  arenaflag.scriptable delete();
  arenaflag gameobjects::setcapturebehavior("persistent");
  arenaflag.ignorestomp = 1;
  level.objectives[arenaflag.objectivekey] = arenaflag;
  level.arenaflag = arenaflag;
  level thread function_4795458aff7815ea();

  if(ispreview) {
    wait 0.1;
    level.arenaflag gameobjects::requestid(1, 1, undefined, 0, 0);
    level.arenaflag.visibleteam = "any";
    level.arenaflag gameobjects::setobjectivestatusicons("icon_waypoint_locked");
    level.arenaflag gameobjects::enableobject();
    level.arenaflag gameobjects::allowuse("none");
    level.arenaflag.flagmodel show();
    return;
  }

  level.arenaflag gameobjects::requestid(1, 1, undefined, 0, 0);
  level.arenaflag arena::disableotflag();
}

function function_4795458aff7815ea() {
  flags::gameflagwait("prematch_done");
  level.arenaflag thread gameobjects::function_d7321ef757ecefd7(dvars::getwatcheddvar("timeLimit"));
}

function function_754478e7b9618684() {
  while(!flags::gameflag("prematch_done")) {
    waitframe();
  }

  level.arenaflag.iconname = "_a";
  level thread arena::shouldplayerovertimedialog();
  level thread arena::showflagoutline();
  level.arenaflag gameobjects::setobjectivestatusicons(level.iconneutral);
  level.arenaflag gameobjects::allowuse("enemy");
  level notify(#"hash_3dd1e7a1e99256c8");
  level.arenaflag.flagmodel playSound("jup_shared_zone_spawned");
  level callback::callback(#"music_event", {
    #event_type: #"overtime"});
}

function function_dcda5232cc5c9423(credit_player) {
  level.canprocessot = 1;
  team = credit_player.pers["team"];
  oldteam = gameobjects::getownerteam();
  otherteam1 = team_utility::getotherteam(team);
  otherteam2 = team_utility::getenemyteams(team)[1];
  objidpoolmanager::objective_set_progress(self.objidnum, 0);
  objidpoolmanager::objective_show_progress(self.objidnum, 0);
  self.capturetime = gettime();
  self.neutralized = 0;
  dialog::statusdialog("lost" + self.objectivekey, otherteam1);
  dialog::statusdialog("lost" + self.objectivekey, otherteam2);
  dialog::statusdialog("secured" + self.objectivekey, team);
  thread print::printandsoundoneveryone(team, otherteam1, undefined, undefined, "mp_dom_flag_captured", "mp_dom_flag_lost", credit_player);
  thread print::printandsoundoneveryone(team, otherteam2, undefined, undefined, "mp_dom_flag_captured", "mp_dom_flag_lost", credit_player);
  obj_dom::dompoint_setcaptured(team, credit_player);

  if(!self.neutralized) {
    if(isDefined(level.onobjectivecomplete)) {
      [[level.onobjectivecomplete]]("dompoint", self.objectivekey, credit_player, team, oldteam, self);
    }

    self.firstcapture = 0;
  }

  game["dialog"]["round_success"] = "gamestate_win_capture";
  game["dialog"]["round_failure"] = "gamestate_lost_capture";
  level thread gamelogic_mp::endgame(team, game["end_reason"]["arena_otflag_completed"], game["end_reason"]["arena_otflag_failed"]);
}

function onspawnplayer(revivespawn) {
  hud_message::function_ef4318a0090caa0f(#"kill");
  thread onspawnfinished();

  if(getdvarint(@ "hash_d398d397afae6d0", 0) && game["roundsPlayed"] == 0) {
    level thread function_2c1290dd9f35cbf(self.pers["team"]);
  }
}

function onspawnfinished() {
  self endon(#"death_or_disconnect");
  thread damagewatcher();
  wait 0.1;
  self.hasarenaspawned = 1;
  wait 0.15;

  if(!flags::gameflag("prematch_done") && game["roundsPlayed"] == 0) {
    if(level.overtimeflag > 0 && isDefined(level.matchcountdowntime) && level.matchcountdowntime > 5) {
      if(!self issplitscreenplayer() || self issplitscreenplayerprimary()) {
        dialog::leaderdialogonplayer("obj_indepth", "introboost");
      }
    }

    level utility::waittill_any("prematch_done", "removeArenaOutlines");
  }

  self setclientomnvar("ui_player_notify_loadout", 1);
}

function damagewatcher() {
  self notify(#"hash_dfd3548992b59d9e");
  self endon(#"hash_dfd3548992b59d9e");
  level endon(#"game_ended");
  self endon(#"disconnect");
  self.totaldamagetaken = 0;
}

function function_2c1290dd9f35cbf(playerteam) {
  if(level.var_fcde802b49ec9e9b) {
    return;
  }

  level.var_fcde802b49ec9e9b = 1;

  foreach(team in ["allies", "axis", "team_three"]) {
    count = 3;

    if(team == playerteam) {
      count = 2;
    }

    level thread bots::spawn_bots(count, team);
  }
}

function outlinemultiteam() {
  while(!isDefined(level.players)) {
    waitframe();
  }

  while(!flags::gameflag("prematch_done")) {
    foreach(player in level.players) {
      foreach(other in level.players) {
        if(player.pers["team"] == other.pers["team"]) {
          continue;
        }

        player hudoutlineenableforclient(other, "outline_nodepth_orange");
      }
    }

    wait 0.5;
  }

  foreach(player in level.players) {
    player hudoutlinedisable();
  }
}

function onnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  common::oncommonnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon);
}

function onplayerkilled(einflictor, attacker, idamage, smeansofdeath, objweapon, vdir, shitloc, psoffsettime, deathanimduration, lifeid) {
  attackerplayers = teams::getteamdata(attacker.pers["team"], "players");
  victimplayers = teams::getteamdata(self.pers["team"], "players");

  foreach(player in victimplayers) {
    if(self == player) {
      continue;
    }

    if(player::isreallyalive(player) && !player.inlaststand) {
      return;
    }
  }

  thread checkallowspectating(self.pers["team"]);

  if(level.var_d047d06c40c582a5) {
    return;
  }

  level.var_d047d06c40c582a5 = 1;

  foreach(player in attackerplayers) {
    player dialog::leaderdialogonplayer("team_eliminated");
  }
}

function checkallowspectating(eliminatedteam) {
  level.spectateoverride[eliminatedteam].allowenemyspectate = 1;
  spectating::updatespectatesettings();
}

function function_ef9ae9cfec94a6e3(victim, islaststanddeath) {
  if(isDefined(level.var_f68f6de1fb555c81)) {
    return 0;
  }

  level.var_f68f6de1fb555c81 = 1;
  var_3e6fac9889bb0679 = [];
  killedvictim = 0;
  var_ce91be58a32283ac = [];
  var_8585a2af43d8149d = [];

  foreach(entry in level.teamnamelist) {
    var_4de07b1b1d430047 = 1;
    var_3e6fac9889bb0679 = [];
    var_12e379a62ae10c55 = 0;

    foreach(player in level.teamdata[entry]["alivePlayers"]) {
      if(islaststanddeath && isDefined(victim) && victim == player) {
        var_12e379a62ae10c55 = 1;
        continue;
      }

      isinlaststand = player.inlaststand || isDefined(victim) && victim == player;

      if(isinlaststand) {
        var_3e6fac9889bb0679[var_3e6fac9889bb0679.size] = player;
        continue;
      }

      var_4de07b1b1d430047 = 0;
      break;
    }

    if(var_4de07b1b1d430047 && (var_3e6fac9889bb0679.size > 0 || islaststanddeath && var_12e379a62ae10c55)) {
      attackers = [];

      foreach(var_2f2e3e7373fe30f6 in var_3e6fac9889bb0679) {
        if(isDefined(var_2f2e3e7373fe30f6.laststandattacker) && !arraycontains(attackers, var_2f2e3e7373fe30f6.laststandattacker)) {
          var_2f2e3e7373fe30f6.laststandattacker.wipeweapon = var_2f2e3e7373fe30f6.var_a54cf862f580156;
          attackers[attackers.size] = var_2f2e3e7373fe30f6.laststandattacker;
        }

        if(isDefined(victim) && victim == var_2f2e3e7373fe30f6) {
          killedvictim = 1;
        }

        var_2f2e3e7373fe30f6 notify(#"squad_wipe_death");
        var_2f2e3e7373fe30f6.squadwiped = 1;
        var_2f2e3e7373fe30f6 damage::_suicide(0);
      }

      if(islaststanddeath && isDefined(victim) && isDefined(victim.laststandattacker) && !arraycontains(attackers, victim.laststandattacker)) {
        attackers[attackers.size] = victim.laststandattacker;
      }

      foreach(attacker in attackers) {
        if(isDefined(attacker.team) && !isDefined(var_8585a2af43d8149d[attacker.team])) {
          var_8585a2af43d8149d[attacker.team] = 1;
          attackerteammates = level.teamdata[attacker.team]["alivePlayers"];

          foreach(attackerteammate in attackerteammates) {
            attackerteammate thread events::killeventtextpopup(#"team_wiped", 0);
            attackerteammate thread points::doscoreevent(#"team_wiped", attackerteammate.wipeweapon);
          }

          wipeweapon = self.var_a54cf862f580156;

          if(!isDefined(wipeweapon)) {
            if(isDefined(victim) && isDefined(victim.laststandattacker)) {
              wipeweapon = victim.laststandattacker.currentweapon;
            } else {
              wipeweapon = attacker.currentweapon;
            }
          }
        }

        attacker.wipeweapon = undefined;

        if(!isDefined(var_ce91be58a32283ac[attacker.team]) && !damage::function_193057578506a224()) {}
      }

      callback::callback(#"on_squad_wiped", {
        #attackers: attackers
      });
    }
  }

  level.var_f68f6de1fb555c81 = undefined;
  return killedvictim;
}

function ontimelimit() {
  if(level.gameended) {
    return;
  }

  updatetournamentroundtime(gamelogic_mp::gettimeremaining(), 3);

  if(arena::function_46ca224400b02341()) {
    if(level.var_58ca4c57804f591b != "neutral") {
      level thread gamelogic_mp::endgame(level.var_58ca4c57804f591b, game["end_reason"]["ko_flag_win"], game["end_reason"]["ko_flag_loss"]);
    } else if(level.wincondition == 1) {
      arena::checkliveswinner();
    } else if(level.wincondition == 2) {
      checkhealthwinner();
    } else {
      checkhealthwinner();
    }

    return;
  }

  if(level.wincondition == 1) {
    arena::checkliveswinner();
    return;
  }

  if(level.wincondition == 2) {
    checkhealthwinner();
    return;
  }

  checkhealthwinner();
}

function checkhealthwinner() {
  winningteam = getwinningteam();

  if(isDefined(winningteam)) {
    game["dialog"]["round_success"] = "gamestate_win_health";
    game["dialog"]["round_failure"] = "gamestate_lost_health";
    thread arena_endgame(winningteam, game["end_reason"]["arena_time_health_win"], game["end_reason"]["arena_time_health_loss"]);
    return;
  }

  if(game_utility_mp::matchmakinggame()) {
    if(isintournament()) {
      game["canScoreOnTie"] = 1;

      if(game["finalRound"] == 1) {
        game["canScoreOnTie"] = 0;

        if(!isDefined(game["roundsTied"])) {
          game["roundsTied"] = 1;
        } else {
          game["roundsTied"]++;
        }

        if(game["roundsTied"] >= 2) {
          betterteam = gamelogic_mp::getbetterteam();
          thread gamelogic_mp::endgame(betterteam, game["end_reason"]["arena_tournament_tie_win"], game["end_reason"]["arena_tournament_tie_loss"]);
        } else {
          thread arena_endgame("tie", game["end_reason"]["time_limit_reached"]);
        }
      } else {
        thread arena_endgame("tie", game["end_reason"]["cyber_tie"]);
      }
    } else {
      if(!isDefined(game["roundsTied"])) {
        game["roundsTied"] = 1;
      } else {
        game["roundsTied"]++;
      }

      game["canScoreOnTie"] = game["roundsTied"] >= 2;

      if(game["canScoreOnTie"]) {
        thread arena_endgame("tie", game["end_reason"]["cyber_tie"]);
      } else {
        thread arena_endgame("tie", game["end_reason"]["time_limit_reached"]);
      }
    }

    return;
  }

  thread arena_endgame("tie", game["end_reason"]["time_limit_reached"]);
}

function getwinningteam() {
  teams = level.teamnamelist;
  teams = arraysort(teams, undefined, &function_c2668935976f374a);
  var_7572456b3d52cf9a = function_46b1987cf649fece();

  if(var_7572456b3d52cf9a[teams[0]] == var_7572456b3d52cf9a[teams[1]]) {
    return;
  }

  return teams[0];
}

function function_c2668935976f374a(left, right) {
  var_7572456b3d52cf9a = function_46b1987cf649fece();
  return var_7572456b3d52cf9a[left] >= var_7572456b3d52cf9a[right];
}

function function_46b1987cf649fece() {
  var_7572456b3d52cf9a = [];
  var_7572456b3d52cf9a["axis"] = level.axishealth;
  var_7572456b3d52cf9a["allies"] = level.allieshealth;
  var_7572456b3d52cf9a["team_three"] = level.var_153e3cbbcdc91e6f;
  return var_7572456b3d52cf9a;
}

function arena_endgame(winningteam, endreasontext, endreasontextloss, nukedetonated, var_de9b655923cddf60) {
  if(winningteam != "tie") {
    game["roundsTied"] = 0;
  }

  thread gamelogic_mp::endgame(winningteam, endreasontext, endreasontextloss, nukedetonated, var_de9b655923cddf60);
}

function ontimelimitot() {
  level thread function_754478e7b9618684();
}

function function_3d2f6adc4704da26() {
  wait 5;
  ents = getEntArray("<dev string:x44>", #script_noteworthy);

  foreach(ent in ents) {
    thread debug::drawsphere(ent.origin, 64, 1000, (0, 1, 0));
  }

  ents = getEntArray("<dev string:x4f>", #script_noteworthy);

  foreach(ent in ents) {
    thread debug::drawsphere(ent.origin, 64, 1000, (0, 1, 0));
  }

  structs = utility::getStructArray("<dev string:x44>", "<dev string:x62>");

  foreach(struct in structs) {
    thread debug::drawsphere(struct.origin, 64, 1000, (0, 1, 0));
  }

  structs = utility::getStructArray("<dev string:x4f>", "<dev string:x62>");

  foreach(struct in structs) {
    thread debug::drawsphere(struct.origin, 64, 1000, (0, 1, 0));
  }
}

function shouldgamelobbyremainintact() {
  axisscore = int(game["teamScores"]["axis"]);
  alliesscore = int(game["teamScores"]["allies"]);
  differential = axisscore - alliesscore;
  return differential < 10;
}

function seticonnames() {
  level.iconcaptureendzone = "waypoint_capture_endzone";
  level.icondefendendzone = "waypoint_defend_endzone";
  level.iconcontestendzone = "waypoint_contesting_endzone";
  level.icontakingendzone = "waypoint_taking_endzone";
  level.iconlosingendzone = "waypoint_losing_endzone";
  level.iconneutral = "waypoint_captureneutral";
  level.iconcapture = "waypoint_capture";
  level.icondefend = "waypoint_defend";
  level.iconcontested = "waypoint_contested";
  level.icontaking = "waypoint_taking";
  level.iconlosing = "waypoint_losing";
  level.icondefending = "waypoint_defending";
  level.iconescort = "waypoint_escort_flag";
  level.iconkill = "waypoint_ctf_kill";
  level.iconcaptureflag = "waypoint_take_flag";
  level.icondefendflag = "waypoint_defend_flag";
  level.iconreturnflag = "waypoint_recover_flag";
  level.mlgiconemptyflag = "waypoint_mlg_empty_flag";
  level.mlgiconfullflag = "waypoint_mlg_full_flag";
  level.icontarget = "waypoint_target";
}

function setupwaypointicons() {
  gamelogic_mp::setwaypointiconinfo("waypoint_taking_endzone", 0, "friendly", "MP_INGAME_ONLY/OBJ_TAKING_CAPS", "icon_waypoint_flag", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_losing_endzone", 0, "enemy", "MP_INGAME_ONLY/OBJ_LOSING_CAPS", "icon_waypoint_flag", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_contesting_endzone", 0, "contest", "MP_INGAME_ONLY/OBJ_CONTESTED_CAPS", "icon_waypoint_flag", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_capture_endzone", 0, "enemy", "MP_INGAME_ONLY/OBJ_CAPTURE_CAPS", "icon_waypoint_flag", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_defend_endzone", 0, "friendly", "MP_INGAME_ONLY/OBJ_DEFEND_CAPS", "icon_waypoint_flag", 0);
  gamelogic_mp::setwaypointiconinfo("icon_waypoint_dom_a", 0, "friendly", "MP_INGAME_ONLY/OBJ_CAPTURE_CAPS", "icon_waypoint_overtime", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_taking_a", 0, "friendly", "MP_INGAME_ONLY/OBJ_TAKING_CAPS", "icon_waypoint_overtime", 1);
  gamelogic_mp::setwaypointiconinfo("waypoint_capture_a", 0, "enemy", "MP_INGAME_ONLY/OBJ_CAPTURE_CAPS", "icon_waypoint_overtime", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_defend_a", 0, "friendly", "MP_INGAME_ONLY/OBJ_DEFEND_CAPS", "icon_waypoint_overtime", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_defending_a", 0, "friendly", "MP_INGAME_ONLY/OBJ_DEFENDING_CAPS", "icon_waypoint_overtime", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_blocking_a", 0, "friendly", "MP_INGAME_ONLY/OBJ_BLOCKING_CAPS", "icon_waypoint_overtime", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_blocked_a", 0, "friendly", "MP_INGAME_ONLY/OBJ_BLOCKED_CAPS", "icon_waypoint_overtime", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_losing_a", 0, "enemy", "MP_INGAME_ONLY/OBJ_LOSING_CAPS", "icon_waypoint_overtime", 1);
  gamelogic_mp::setwaypointiconinfo("waypoint_captureneutral_a", 0, "neutral", "MP_INGAME_ONLY/OBJ_CAPTURE_CAPS", "icon_waypoint_overtime", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_contested_a", 0, "contest", "MP_INGAME_ONLY/OBJ_CONTESTED_CAPS", "icon_waypoint_overtime", 1);
  gamelogic_mp::setwaypointiconinfo("waypoint_dom_target_a", 0, "neutral", "MP_INGAME_ONLY/OBJ_TARGET_CAPS", "icon_waypoint_overtime", 0);
  gamelogic_mp::setwaypointiconinfo("icon_waypoint_target_a", 0, "neutral", "MP_INGAME_ONLY/OBJ_TARGET_CAPS", "icon_waypoint_overtime", 0);
  gamelogic_mp::setwaypointiconinfo("icon_waypoint_ot_a", 1, "neutral", "MP_INGAME_ONLY/OBJ_OTFLAGLOC_CAPS", "icon_waypoint_overtime", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_dogtags", 1, "enemy", "", "ui_icon_minimap_tags", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_dogtags_friendly", 1, "friendly", "", "ui_icon_minimap_tags", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_ctf_kill", 2, "enemy", "MP_INGAME_ONLY/OBJ_KILL_CAPS", "icon_waypoint_kill", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_recover_flag", 0, "neutral", "MP_INGAME_ONLY/OBJ_RECOVER_CAPS", "icon_waypoint_flag", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_escort_flag", 2, "friendly", "MP_INGAME_ONLY/OBJ_DEFEND_CAPS", "icon_waypoint_flag", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_take_flag", 0, "neutral", "MP_INGAME_ONLY/OBJ_TAKE_CAPS", "icon_waypoint_flag", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_defend_flag", 0, "friendly", "MP_INGAME_ONLY/OBJ_DEFEND_CAPS", "icon_waypoint_flag", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_target", 0, "neutral", "MP_INGAME_ONLY/OBJ_TARGET_CAPS", "icon_waypoint_locked", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_mlg_empty_flag", 0, "friendly", "MP_INGAME_ONLY/OBJ_DEFEND_CAPS", "codcaster_icon_waypoint_ctf_empty", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_mlg_full_flag", 0, "friendly", "MP_INGAME_ONLY/OBJ_DEFEND_CAPS", "codcaster_icon_waypoint_ctf_full", 0);
}

function private function_e0893a969443e61d(params) {
  setcutthroatdownomnvar(self.team, 1);
  self setclientomnvar("ui_cutthroat_player_state", 1);
}

function private function_a6c97d841e5c9801(params) {
  if(!isDefined(self)) {
    return;
  }

  var_856110657494c104 = self getclientomnvar("ui_cutthroat_player_state");

  if(var_856110657494c104 == 1) {
    setcutthroatdownomnvar(self.team, -1);
  } else if(var_856110657494c104 == 2) {
    setcutthroatrevivingomnvar(self.team, -1);
  }

  if(params.revived) {
    self setclientomnvar("ui_cutthroat_player_state", 0);
    return;
  }

  self setclientomnvar("ui_cutthroat_player_state", 3);
}

function private function_efd2167e7472f820(params) {
  var_856110657494c104 = self getclientomnvar("ui_cutthroat_player_state");

  if(var_856110657494c104 != 2) {
    self setclientomnvar("ui_cutthroat_player_state", 2);
    setcutthroatrevivingomnvar(self.team, 1);
    setcutthroatdownomnvar(self.team, -1);
  }
}

function private function_4adc8ecb32cc78c1(params) {
  var_856110657494c104 = self getclientomnvar("ui_cutthroat_player_state");

  if(var_856110657494c104 == 2) {
    setcutthroatrevivingomnvar(self.team, -1);

    if(params.result == "use_hold_think_fail") {
      self setclientomnvar("ui_cutthroat_player_state", 1);
      setcutthroatdownomnvar(self.team, 1);
      return;
    }

    if(params.revived) {
      self setclientomnvar("ui_cutthroat_player_state", 0);
      return;
    }

    self setclientomnvar("ui_cutthroat_player_state", 3);
  }
}

function private setcutthroatdownomnvar(team, changeval) {
  if(team == "axis") {
    level.var_4e8e29cfe8ef37d7 += changeval;
    setomnvar("ui_cutthroat_num_downed_team_1", level.var_4e8e29cfe8ef37d7);
    return;
  }

  if(team == "allies") {
    level.var_1d69db637f5dd116 += changeval;
    setomnvar("ui_cutthroat_num_downed_team_2", level.var_1d69db637f5dd116);
    return;
  }

  if(team == "team_three") {
    level.var_3b80f5dc06da38e5 += changeval;
    setomnvar("ui_cutthroat_num_downed_team_3", level.var_3b80f5dc06da38e5);
    return;
  }

  hud_message::showerrormessage("setCutthroatDownOmnvar: invalid team" + self.team + " passed through");
}

function private setcutthroatrevivingomnvar(team, changeval) {
  if(team == "axis") {
    level.var_6e5750bc280a95dc += changeval;
    setomnvar("ui_cutthroat_num_reviving_team_1", level.var_6e5750bc280a95dc);
    return;
  }

  if(team == "allies") {
    level.var_d30790bd1daefad5 += changeval;
    setomnvar("ui_cutthroat_num_reviving_team_2", level.var_d30790bd1daefad5);
    return;
  }

  if(team == "team_three") {
    level.var_c9c131a041796786 += changeval;
    setomnvar("ui_cutthroat_num_reviving_team_3", level.var_c9c131a041796786);
    return;
  }

  hud_message::showerrormessage("setCutthroatRevivingOmnvar : invalid team" + self.team + " passed through");
}