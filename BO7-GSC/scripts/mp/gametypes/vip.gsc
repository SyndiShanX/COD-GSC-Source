/****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\vip.gsc
****************************************/

#using script_11083f13727030d8;
#using script_131951e8903647df;
#using script_194f8050b4a6d3a1;
#using script_2bf5529af94c9a0;
#using script_2d110487966779fc;
#using script_353e34c229ca1589;
#using script_3c8ea7f78632414c;
#using script_49e4a4c208f44b76;
#using scripts\mp\common\equipment\smoke_grenade.gsc;
#using script_596b87215f1ff115;
#using script_6276e85e5a96fa38;
#using script_7af4b8f37e520205;
#using script_7cbfe210db707399;
#using scripts\common\telemetry_utils;
#using scripts\common\trace;
#using scripts\mp\agents\agent_common;
#using scripts\mp\agents\agent_utility;
#using scripts\mp\analyticslog;
#using scripts\mp\bots\bots_util;
#using scripts\mp\events;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\common;
#using scripts\mp\gametypes\obj_dom;
#using scripts\mp\gametypes\sd;
#using scripts\mp\globallogic;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\persistence;
#using scripts\mp\rank;
#using scripts\mp\spawnlogic;
#using scripts\mp\spectating;

#namespace vip;

function main() {
  if(getDvar(@ "g_mapname") == "mp_background") {
    return;
  }

  globallogic::init();
  globallogic::setupcallbacks();
  allowed[0] = game_utility::getgametype();
  allowed[1] = "sd";
  allowed[2] = "bombzone";
  allowed[3] = "dom";
  gameobjects::main(allowed);
  level.initializematchrules = &initializematchrules;
  [[level.initializematchrules]]();
  level thread game_utility_mp::reinitializematchrulesonmigration();
  level.teambased = 1;
  level.objectivebased = 1;
  updategametypedvars();
  level.onstartgametype = &onstartgametype;
  level.getspawnpoint = &getspawnpoint;
  level.modeonspawnplayer = &onspawnplayer;
  level.onnormaldeath = &onnormaldeath;
  level.onplayerkilled = &onplayerkilled;
  level.ondeadevent = &ondeadevent;
  game["dialog"]["gametype"] = "gametype_defender";
  game["dialog"]["offense_obj"] = "hint_killall";
  game["dialog"]["defense_obj"] = "hint_killall";
  level._effect["vfx_smk_signal"] = loadfxasset("vfx_requests_mp_gameplay_smoke_signal");
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
  setdynamicdvar(@ "hash_274247f977c3cf99", 0);
}

function updategametypedvars() {
  common::updatecommongametypedvars();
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

  game_utility_mp::setobjectivetext("allies", &"objectives/vip");
  game_utility_mp::setobjectivetext("axis", &"objectives/vip");

  if(level.splitscreen) {
    game_utility_mp::setobjectivescoretext("allies", &"objectives/vip");
    game_utility_mp::setobjectivescoretext("axis", &"objectives/vip");
  } else {
    game_utility_mp::setobjectivescoretext("allies", &"objectives/vip_score");
    game_utility_mp::setobjectivescoretext("axis", &"objectives/vip_score");
  }

  game_utility_mp::setobjectivehinttext("allies", &"objectives/vip_hint");
  game_utility_mp::setobjectivehinttext("axis", &"objectives/vip_hint");
  initspawns();
  level.hostagestates = [];
  level.hostagecarrystates = [];
  seticonnames();
  thread waittoprocess();
  level thread votimeendingsoon();
}

function waittoprocess() {
  level endon(#"game_end");
  level endon(#"hash_c54267f31e922ac");
  level thread extractionzone();
  level thread spawnvip();
  level thread createthreatbiasgroups();
  flags::gameflagwait("prematch_done");
  flags::gameflagwait("graceperiod_done");
  self notify(#"hash_eb4727f6aa52e7f8");
}

function initspawns() {
  spawnlogic::function_6dbabb72223a4bca();
  spawnlogic::addstartspawnpoints("mp_sd_spawn_attacker");
  spawnlogic::addstartspawnpoints("mp_sd_spawn_defender");
  spawnlogic::finalizemap();
}

function getspawnpoint() {
  spawnpointname = "mp_sd_spawn_defender";

  if(self.pers["team"] == game["attackers"]) {
    spawnpointname = "mp_sd_spawn_attacker";
  }

  spawnpoints = spawnlogic::getspawnpointarray(spawnpointname);
  assert(spawnpoints.size);
  spawnpoint = spawnlogic::getspawnpoint_startspawn(spawnpoints);
  return spawnpoint;
}

function seticonnames() {
  level.iconrecover = "waypoint_recover_vip";
  level.iconescort = "waypoint_escort_vip";
  level.iconextract = "waypoint_extract_vip";
  level.icontakingextract = "waypoint_taking_extract";
  level.iconlosingextract = "waypoint_losing_extract";
  level.iconcontestingextract = "waypoint_contesting_extract";
  level.icondefendextract = "waypoint_defend_extract";
  level.iconcaptureextract = "waypoint_capture_extract";
  level.iconstoppingextract = "waypoint_stopping_extract";
}

function onspawnplayer(revivespawn) {
  self.isvip = 0;
  self.usingobj = undefined;
  level notify(#"spawned_player");
  hud_message::function_ef4318a0090caa0f(#"hide_match_hint");
  self setthreatbiasgroup(self.team);
  thread updatematchstatushintonspawn();

  if(isDefined(level.vip)) {
    level.vip.trigger enableplayeruse(self);
  }
}

function onnormaldeath(victim, attacker, lifeid, smeansofdeath, objweapon, iskillstreakweapon) {
  score = rank::getscoreinfovalue(#"kill");
  assert(isDefined(score));

  if(isDefined(victim.isvip) && victim.isvip) {
    level thread vip_endgame(game["attackers"], &"mp_eliminated_vip");
    attacker.finalkill = 1;
  }
}

function onplayerkilled(einflictor, attacker, idamage, smeansofdeath, objweapon, vdir, shitloc, psoffsettime, deathanimduration, killid) {
  thread checkallowspectating();
}

function ontimelimit() {
  if(game["status"] == "overtime") {
    winner = "forfeit";
  } else if(game["teamScores"]["allies"] == game["teamScores"]["axis"]) {
    winner = "overtime";
  } else if(game["teamScores"]["axis"] > game["teamScores"]["allies"]) {
    winner = "axis";
  } else {
    winner = "allies";
  }

  thread gamelogic_mp::endgame(winner, game["end_reason"]["time_limit_reached"]);
}

function checkallowspectating() {
  waitframe();
  update = 0;

  if(!teams::getteamdata(game["attackers"], "aliveCount")) {
    level.spectateoverride[game["attackers"]].allowenemyspectate = 1;
    update = 1;
  }

  if(!teams::getteamdata(game["defenders"], "aliveCount")) {
    level.spectateoverride[game["defenders"]].allowenemyspectate = 1;
    update = 1;
  }

  if(update) {
    spectating::updatespectatesettings();
  }
}

function ondeadevent(team) {
  if(team == game["attackers"]) {
    level thread vip_endgame(game["defenders"], game["end_reason"]["mp_faction_eliminated"]);
    return;
  }

  if(team == game["defenders"]) {
    level thread vip_endgame(game["attackers"], game["end_reason"]["mp_faction_eliminated"]);
  }
}

function vip_endgame(winningteam, endreasontext) {
  thread gamelogic_mp::endgame(winningteam, endreasontext);
}

function extractionzone() {
  triggers = getEntArray("bombzone", #targetname);
  triggers = sd::removebombzonec(triggers);
  level.objectives = [];
  var_ffc200ede6a77a7f = game["attackers"];

  foreach(trigger in triggers) {
    visuals[0] = spawn("script_model", trigger.origin);
    visuals[0].angles = (0, 270, 0);
    visuals[0].team = var_ffc200ede6a77a7f;
    visuals[0].visibleteam = "any";
    visuals[0].ownerteam = var_ffc200ede6a77a7f;
    visuals[0].type = "";
    exfilgoaltrigger = spawn("trigger_radius", trigger.origin, 0, 120, 80);
    exfilgoaltrigger.team = var_ffc200ede6a77a7f;
    contentoverride = trace::create_contents(0, 1, 1, 0, 0, 1, 1);
    ignoreents = [];
    trace = trace::ray_trace(visuals[0].origin + (0, 0, 20), visuals[0].origin - (0, 0, 4000), ignoreents, contentoverride, 0);

    if(isPlayer(trace["entity"])) {
      trace["entity"] = undefined;
    }

    if(isDefined(trace)) {
      tempangle = randomfloat(360);
      droporigin = trace["position"];

      if(isDefined(self.visualgroundoffset)) {
        droporigin += self.visualgroundoffset;
      }

      forward = (cos(tempangle), sin(tempangle), 0);
      forward = vectorNormalize(forward - trace["normal"] * vectordot(forward, trace["normal"]));
      visuals[0].origin = droporigin;
      visuals[0] setModel("cop_marker_scriptable");
      visuals[0] setscriptablepartstate("marker", "red");
      visuals[0] playLoopSound("mp_flare_burn_lp");
    }

    level.flagcapturetime = 0.05;

    if(isDefined(exfilgoaltrigger.objectivekey)) {
      objectivekey = exfilgoaltrigger.objectivekey;
    } else {
      objectivekey = exfilgoaltrigger.script_label;
    }

    if(isDefined(exfilgoaltrigger.iconname)) {
      iconname = exfilgoaltrigger.iconname;
    } else {
      iconname = exfilgoaltrigger.script_label;
    }

    exfilgoaltrigger = gameobjects::createuseobject(var_ffc200ede6a77a7f, exfilgoaltrigger, visuals, (0, 0, 100));
    exfilgoaltrigger.team = var_ffc200ede6a77a7f;
    exfilgoaltrigger.ownerteam = game["defenders"];
    exfilgoaltrigger.ownerteamcaps = 1;
    exfilgoaltrigger.origin = exfilgoaltrigger.curorigin;
    exfilgoaltrigger gameobjects::allowuse("enemy");
    exfilgoaltrigger gameobjects::cancontestclaim(1);
    exfilgoaltrigger gameobjects::setusetime(level.flagcapturetime);
    exfilgoaltrigger.onuse = &extractzone_onuse;
    exfilgoaltrigger.onbeginuse = &extractzone_onusebegin;
    exfilgoaltrigger.onenduse = &extractzone_onuseend;
    exfilgoaltrigger.oncontested = &extractzone_oncontested;
    exfilgoaltrigger.onuncontested = &extractzone_onuncontested;
    exfilgoaltrigger gameobjects::pinobjiconontriggertouch();
    exfilgoaltrigger.id = "domFlag";
    exfilgoaltrigger.extractionactive = 0;
    exfilgoaltrigger gameobjects::setcapturebehavior("normal");
    exfilgoaltrigger.objectivekey = objectivekey;
    exfilgoaltrigger.iconname = iconname;
    exfilgoaltrigger gameobjects::setvisibleteam("any");
    exfilgoaltrigger.stompprogressreward = &extractzone_stompprogressreward;
    exfilgoaltrigger.nousebar = 1;
    exfilgoaltrigger.id = "domFlag";
    exfilgoaltrigger.claimgracetime = level.flagcapturetime * 1000;
    exfilgoaltrigger gameobjects::setobjectivestatusicons(level.icondefendextract, level.iconcaptureextract);
    waitframe();
  }

  entities = getEntArray();

  foreach(entity in entities) {
    var_3b94f5ad6ab4ac53 = entity.script_gameobjectname;

    if(isDefined(var_3b94f5ad6ab4ac53)) {
      if(var_3b94f5ad6ab4ac53 == "bombzone") {
        entity delete();
      }
    }
  }
}

function extractzone_onusebegin(player) {
  player.iscapturing = 1;
  level.canprocessot = 0;
  ownerteam = gameobjects::getownerteam();
  self.neutralizing = level.flagneutralization && ownerteam != "neutral";

  if(!self.neutralized) {
    self.didstatusnotify = 0;
  }

  if(level.capturedecay) {
    thread gameobjects::useobjectdecay(player.team);
  }

  self.prevownerteam = team_utility::getotherteam(player.team);
  obj_dom::updateflagcapturestate(player.team);

  if(ownerteam == game["attackers"]) {
    gameobjects::setobjectivestatusicons(level.iconstoppingextract, level.iconlosingextract);
    return;
  }

  gameobjects::setobjectivestatusicons(level.iconlosingextract, level.icontakingextract);
}

function extractzone_onuseend(team, player, success) {
  level.canprocessot = 1;

  if(success) {
    objidpoolmanager::objective_show_progress(self.objidnum, 0);
  }

  if(isPlayer(player)) {
    player.iscapturing = 0;
    player setclientomnvar("ui_objective_pinned_text_param", 0);
  }

  if(!success) {
    self.neutralized = 0;
    ownerteam = gameobjects::getownerteam();

    if(ownerteam == game["attackers"]) {
      if(self.extractionactive) {
        gameobjects::setobjectivestatusicons("icon_waypoint_active_exfil", "icon_waypoint_prevent_exfil");
      } else {
        gameobjects::setobjectivestatusicons("icon_waypoint_waitfor_exfil", "icon_waypoint_prevent_exfil");
      }

      return;
    }

    gameobjects::setobjectivestatusicons(level.icondefendextract, level.iconcaptureextract);
  }
}

function extractzone_onuse(credit_player) {
  level.canprocessot = 1;
  team = credit_player.team;
  oldteam = gameobjects::getownerteam();
  self.capturetime = gettime();
  self.neutralized = 0;
  extractzone_setcaptured(team, credit_player);

  if(!self.neutralized) {
    if(isDefined(level.onobjectivecomplete)) {
      [[level.onobjectivecomplete]]("dompoint", self.objectivekey, credit_player, team, oldteam, self);
    }
  }

  if(team == game["attackers"]) {
    playFXOnTag(level._effect["vfx_smk_signal"], self.visuals[0], "tag_origin");
    playannouncerbattlechatter(team, "extract_littlebird_start_a_friendly", 20);
    credit_player vipextract(self);
    return;
  }

  stopFXOnTag(level._effect["vfx_smk_signal"], self.visuals[0], "tag_origin");
  self.extractionactive = 0;
}

function extractzone_oncontested() {
  gameobjects::setobjectivestatusicons(level.iconcontestingextract);
  objidpoolmanager::objective_set_progress_team(self.objidnum, undefined);
}

function extractzone_onuncontested(lastclaimteam) {
  if(self.ownerteam == game["attackers"]) {
    if(self.extractionactive) {
      gameobjects::setobjectivestatusicons("icon_waypoint_active_exfil", "icon_waypoint_prevent_exfil");
    } else {
      gameobjects::setobjectivestatusicons("icon_waypoint_waitfor_exfil", "icon_waypoint_prevent_exfil");
    }

    return;
  }

  gameobjects::setobjectivestatusicons(level.icondefendextract, level.iconcaptureextract);
}

function extractzone_setcaptured(team, credit_player) {
  gameobjects::setownerteam(team);

  if(self.ownerteam == game["attackers"]) {
    gameobjects::setusetime(5);
    gameobjects::setobjectivestatusicons("icon_waypoint_waitfor_exfil", "icon_waypoint_prevent_exfil");
  } else {
    gameobjects::setusetime(0.05);
    gameobjects::setobjectivestatusicons(level.icondefendextract, level.iconcaptureextract);

    foreach(heli in self.choppers) {
      heli notify(#"bugout");
      heli notify(#"hash_98bcf0401001ea22");
      arrayremove(self.choppers, heli);
      self.choppers = [];
      heli thread br_extract_chopper::littlebirdleave();
    }

    playannouncerbattlechatter(game["attackers"], "extract_littlebird_leaving_a_friendly", 10);
  }

  self notify(#"capture", credit_player);
  self notify(#"assault", credit_player);
  self.neutralized = 0;

  if(self.touchlist[team].size == 0) {
    self.touchlist = self.oldtouchlist;
  }

  thread giveflagcapturexp(self.touchlist[team], credit_player);
  analyticslog::logevent_gameobject(self.analyticslogtype, self.analyticslogid, self.visuals[0].origin, -1, "captured_" + team);
}

function extractzone_stompprogressreward(player) {
  player events::function_a7d373228760063b();
}

function getcapturetype() {
  capturetype = "normal";

  if(level.capturetype == 2) {
    capturetype = "neutralize";
  } else if(level.capturetype == 3) {
    capturetype = "persistent";
  }

  return capturetype;
}

function giveflagcapturexp(touchlist, credit_player) {
  level endon(#"game_ended");
  first_player = credit_player;

  if(isDefined(first_player.owner)) {
    first_player = first_player.owner;
  }

  level.lastcaptime = gettime();

  if(isPlayer(first_player)) {
    level thread hud_util::teamplayercardsplash("callout_securedposition", first_player);
    telemetry_data = spawnStruct();
    telemetry_data.player = first_player;
    telemetry_data.eventname = "capture";
    telemetry_data.position = first_player.origin;
    telemetry_utils::function_af2d366f9522f76f("callback_on_game_event", telemetry_data);
  }

  players_touching = getarraykeys(touchlist);

  for(index = 0; index < players_touching.size; index++) {
    player = touchlist[players_touching[index]].player;

    if(isDefined(player.owner)) {
      player = player.owner;
    }

    if(!isPlayer(player)) {
      continue;
    }

    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
      if(isDefined(player.leaderboarddata["captures"])) {
        player.leaderboarddata["captures"] = player.leaderboarddata["captures"] + 1;
      }

      if(isDefined(level.leaderboardfunc["captures"])) {
        [[level.leaderboardfunc["captures"]]](player, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:x24>");

      if(isDefined(player.pers["captures"])) {
        player.pers["captures"] = player.pers["captures"] + 1;
      }
    }

    player persistence::statsetchild("round", "captures", player.pers["captures"]);
    player stats::setextrascore0(player.pers["captures"], "captures");
    player thread points::doscoreevent(#"mode_dom_secure");
    player thread smoke_grenade::function_99543ad5d551cdb5();
    wait 0.05;
  }
}

function vipextract(var_a7bb9936035ae631) {
  heli = br_extract_chopper::spawnextractchopper(var_a7bb9936035ae631, var_a7bb9936035ae631.origin);

  if(!isDefined(var_a7bb9936035ae631.choppers)) {
    var_a7bb9936035ae631.choppers = [];
  }

  var_a7bb9936035ae631.choppers[var_a7bb9936035ae631.choppers.size] = heli;
  self iprintlnbold("Extraction copter en route!");
  heli.extractzone = var_a7bb9936035ae631;
  heli.extractteam = self.team;
  var_a7bb9936035ae631.curorigin = var_a7bb9936035ae631.origin;
  var_a7bb9936035ae631.offset3d = (0, 0, 30);
  var_a7bb9936035ae631 thread extracttriggerwatcher(heli);
}

function extracttriggerwatcher(heli) {
  level endon(#"game_ended");
  heli endon(#"bugout");
  heli waittill(#"hash_98bcf0401001ea22");
  self.extractionactive = 1;
  playannouncerbattlechatter(heli.extractteam, "extract_littlebird_close_a_friendly", 10);

  if(self.stalemate) {
    gameobjects::setobjectivestatusicons(level.iconcontestingextract);
  } else {
    gameobjects::setobjectivestatusicons("icon_waypoint_active_exfil", "icon_waypoint_prevent_exfil");
  }

  while(true) {
    self.trigger waittill(#"trigger", player);

    if(!self.stalemate) {
      if(player.isagentvip && self.numtouching[game["defenders"]] == 0) {
        level thread vip_endgame(player.team, game["end_reason"]["objective_completed"]);
        break;
      }

      if(player.team == self.team && isDefined(player.carryobject)) {
        level thread vip_endgame(player.team, game["end_reason"]["objective_completed"]);
        break;
      }
    }
  }
}

function createthreatbiasgroups() {
  waitframe();
  createthreatbiasgroup("vip");

  foreach(team in level.teamnamelist) {
    createthreatbiasgroup(team);
    setignoremegroup(team, "vip");
  }
}

function spawnvip() {
  level endon(#"game_ended");
  wait 2;
  bombtrigger = getEnt("sd_bomb_pickup_trig", #targetname);
  agent = undefined;
  spawnloc = undefined;
  level.allowhvtspawn = 1;

  while(!isDefined(agent)) {
    agent = agent_common::connectnewagent("player", game["attackers"]);

    if(isDefined(agent)) {
      spawnloc = bombtrigger.origin;
      bombtrigger delete();
      agent thread[[agent agent_utility::agentfunc("spawn")]](spawnloc, (0, 0, 0));
      nearestnode = agent getnearestnode();
      agent setOrigin(nearestnode.origin);
      agent.team = game["attackers"];
      agent namespace_c54aa8935cdfac9f::bot_set_difficulty("recruit");
      agent.outlineid = outline::outlineenableforteam(agent, agent.team, "outline_nodepth_green", "lowest");
      agent.nocorpse = 1;
      agent.isdowned = 0;
      agent.isagentvip = 1;
      trigger = spawn("script_model", agent.origin + (0, 0, 30));
      trigger.team = game["attackers"];
      trigger.destination = agent.origin;
      trigger linkTo(agent);
      trigger usability::maketeamusable(trigger.team);
      trigger setHintString(&"mp/hold_to_escort_vip");
      trigger setusepriority(-4);
      agent.trigger = trigger;
      agent.ownerteam = trigger.team;
      agent.interactteam = "friendly";
      agent.requireslos = 1;
      agent.exclusiveuse = 0;
      agent.curprogress = 0;
      agent.usetime = 0;
      agent.userate = 1;
      agent.id = "care_package";
      agent.skiptouching = 1;
      agent.onuse = &agent_onuse;
      agent thread gameobjects::useobjectusethink();
      agent.trackedobject = agent gameobjects::createtrackedobject(agent, (0, 0, 70));
      agent.trackedobject.objidpingfriendly = 0;
      agent.trackedobject.objidpingenemy = 0;
      agent.trackedobject.objpingdelay = 0.05;
      agent.trackedobject.visibleteam = "friendly";
      agent.invulnerable = 1;
      agent.trackedobject gameobjects::setobjectivestatusicons(level.iconescort);
      continue;
    }

    waitframe();
  }

  agent setthreatbiasgroup("vip");
  agent thread hvtclearmove(spawnloc);
  agent thread hvtdeathwatcher();
  agent takeallweapons();
  waitframe();
  agent inventory_utility::_giveweapon(level.defaultfist, undefined, undefined, 1);
  level.vip = agent;
}

function hvtclearmove(spawnloc) {
  self botsetscriptgoal(spawnloc, 20, "critical");
  result = bots_util::bot_waittill_goal_or_fail();

  while(!isDefined(self.tetherplayer)) {
    self botsetflag("disable_movement", 1);
    wait 0.1;
  }
}

function agent_onuse(player) {
  print::printboldonteam("HVT is following " + player.name, player.team);
  self.following = 1;
  self.usetime = 1000;
  thread followplayer(player);
  player thread watchownerdeath(self);
  self.trigger usability::maketeamusable(self.team);
  self.trigger disableplayeruse(player);
}

function followplayer(player) {
  self endon(#"game_ended");
  self.tetherplayer = player;
  level.tetherplayer = player;
  self botsetflag("disable_movement", 0);
  level thread hud_message::updatematchstatushintforallplayers(player.team, #"hash_7c5e5378dcffb576", #"hash_bbdf8aad0bdf996b", level.tetherplayer, #"hash_1ac2d8fcdcdfeb9d");

  while(isDefined(self.tetherplayer)) {
    var_704274961df76f2a = self.tetherplayer getstance();
    self botsetstance(var_704274961df76f2a);

    if(self.tetherplayer issprinting()) {
      self botsetflag("cautious", 0);
      self botsetflag("force_sprint", 1);
    } else {
      self botsetflag("force_sprint", 0);
      self botsetflag("cautious", 1);
    }

    if(distance2dsquared(self.tetherplayer.origin, self.origin) < 10000) {
      level.vipdist = distance2dsquared(self.tetherplayer.origin, self.origin);
    } else if(distance2dsquared(self.tetherplayer.origin, self.origin) > 10000) {
      level.vipdist = distance2dsquared(self.tetherplayer.origin, self.origin);
      goalnode = self getclosestreachablepointonnavmesh(self.tetherplayer.origin);

      sphere(goalnode, 32, (0, 1, 0), 1, 50);

      if(isDefined(goalnode)) {
        self botsetpathingstyle("sneak");
        self botsetscriptgoal(goalnode, 32, "tactical");
        pathresult = bots_util::bot_waittill_goal_or_fail(3);

        if(pathresult == "goal") {}
      }
    }

    wait 0.15;
  }

  level.tetherplayer = undefined;
}

function watchownerdeath(vip) {
  self endon(#"game_ended");
  vip endon(#"hash_e20cd0b7105f22e5");
  self waittill(#"death");
  vip.following = 0;
  vip.usetime = 0;
  vip.tetherplayer = undefined;
  level.tetherplayer = undefined;
  level thread hud_message::updatematchstatushintforallplayers(vip.team, #"hash_50d4e7ac715c6b08", #"hash_bbdf8aad0bdf996b");
}

function hvtdeathwatcher() {
  self endon(#"game_ended");
  self endon(#"hash_a02eac1df24f3919");
  self waittill(#"death");
  self.trackedobject gameobjects::releaseid();
  self.trigger usability::setallunusable();
  level.hostages[0] = spawnhostage(self.origin, self.team, 1);
  level.hostages[0].outlineid = outline::outlineenableforteam(level.hostages[0].body, level.hostages[0].team, "outline_nodepth_cyan", "killstreak_personal");
}

function updatematchstatushintonspawn() {
  level endon(#"game_ended");
  level flags::gameflagwait("prematch_done");

  if(!isDefined(self)) {
    return;
  }

  if(isDefined(level.vip)) {
    if(isDefined(level.tetherplayer)) {
      if(level.tetherplayer.team == self.team) {
        if(level.tetherplayer == self) {
          hud_message::function_ef4318a0090caa0f(#"hash_1ac2d8fcdcdfeb9d");
        } else {
          hud_message::function_ef4318a0090caa0f(#"hash_7c5e5378dcffb576");
        }
      } else {
        hud_message::function_ef4318a0090caa0f(#"hash_bbdf8aad0bdf996b");
      }
    } else if(level.vip.team == self.team) {
      hud_message::function_ef4318a0090caa0f(#"hash_50d4e7ac715c6b08");
    } else {
      hud_message::function_ef4318a0090caa0f(#"hash_bbdf8aad0bdf996b");
    }

    return;
  }

  if(isDefined(level.hostagecarrier)) {
    if(level.hostagecarrier.team == self.team) {
      if(level.hostagecarrier == self) {
        hud_message::function_ef4318a0090caa0f(#"hash_867e47f69bcfdd88");
      } else {
        hud_message::function_ef4318a0090caa0f(#"hash_7c5e5378dcffb576");
      }
    } else {
      hud_message::function_ef4318a0090caa0f(#"hash_bbdf8aad0bdf996b");
    }

    return;
  }

  if(level.hostages[0].team == self.team) {
    hud_message::function_ef4318a0090caa0f(#"hash_50d4e7ac715c6b08");
    return;
  }

  hud_message::function_ef4318a0090caa0f(#"hash_bbdf8aad0bdf996b");
}

function playannouncerbattlechatter(team, soundname, suffix) {
  level endon(#"game_ended");
  faction = "ustl";
  soundalias = "dx_mpa_" + faction + "_" + soundname + "_" + suffix;

  if(soundexists(soundalias)) {
    foreach(player in level.players) {
      if(player.team == team) {
        player queuedialogforplayer(#"queue1", soundalias, soundname, 2);
      }
    }
  }
}

function votimeendingsoon() {
  level endon(#"game_ended");
  level waittill(#"match_ending_very_soon");
  playannouncerbattlechatter(game["attackers"], "extract_littlebird_leaving_soon_a_friendly", 10);
}

function spawnhostage(spawnpt, var_50cc15233bf656e4, showicon = 1) {
  if(game_utility::getgametype() == "vip") {
    var_50cc15233bf656e4 = game["attackers"];
    var_24ee58da36249a14 = "body_opforce_london_terrorist_1_2";
    var_74647ed34c67176f = "head_male_bc_03";
  } else {
    var_50cc15233bf656e4 = "neutral";
    var_24ee58da36249a14 = "body_mp_western_fireteam_west_ar_1_1_lod1";
    var_74647ed34c67176f = "head_mp_western_fireteam_west_ar_1_1";
  }

  hostage = spawn("script_model", spawnpt);
  var_a90f1d0faec3817e = spawn("script_model", spawnpt);
  var_5b5c2ef9c6a81b89 = spawn("script_model", spawnpt);
  var_a90f1d0faec3817e setModel(var_24ee58da36249a14);
  var_5b5c2ef9c6a81b89 setModel(var_74647ed34c67176f);
  var_5b5c2ef9c6a81b89 linkTo(var_a90f1d0faec3817e, "j_neck", (-9, 1, 0), (0, 0, 0));
  var_a90f1d0faec3817e linkTo(hostage, "", (0, 0, -48), (0, 0, 0));
  trigger = spawn("script_model", spawnpt);
  trigger.team = var_50cc15233bf656e4;
  trigger.destination = spawnpt;
  hostage.trigger = trigger;
  trigger linkTo(hostage);
  hostage.trigger makeusable();
  hostage.body = var_a90f1d0faec3817e;
  hostage.head = var_5b5c2ef9c6a81b89;
  hostage = drophostage(undefined, hostage, spawnpt, 1);
  hostage.teamscored["allies"] = 0;
  hostage.teamscored["axis"] = 0;
  hostage.wasindent = 0;
  hostage.requireslos = 1;
  hostage.setdropped = &drophostage;
  hostage.team = var_50cc15233bf656e4;
  hostage.usehostagedrop = 1;
  hostage.ownerteam = var_50cc15233bf656e4;
  hostage.interactteam = var_50cc15233bf656e4 == "neutral" ? "any" : "friendly";
  hostage.exclusiveuse = 0;
  hostage.curprogress = 0;
  hostage.usetime = game_utility::getgametype() == "cmd" ? 500 : 0;
  hostage.userate = 1;
  hostage.id = "care_package";
  hostage.skiptouching = 1;
  hostage thread gameobjects::useobjectusethink();
  attachobj = spawn("script_model", spawnpt);
  attachobj linkTo(hostage);
  hostage.attachobj = attachobj;

  if(var_50cc15233bf656e4 == "neutral") {
    var_9128fc0e0ed1d40b = "any";
    visibleteam = "any";
  } else {
    var_9128fc0e0ed1d40b = "friendly";
    visibleteam = "friendly";
  }

  if(game_utility::getgametype() != "cmd" && showicon) {
    hostage.trackedobject = hostage gameobjects::createtrackedobject(attachobj, (0, 0, 0));
    hostage.trackedobject.objidpingfriendly = 0;
    hostage.trackedobject.objidpingenemy = 1;
    hostage.trackedobject.objpingdelay = 2;
    hostage.trackedobject gameobjects::allowcarry(var_9128fc0e0ed1d40b);
    hostage.trackedobject gameobjects::setownerteam(hostage.ownerteam);
    hostage.trackedobject gameobjects::setobjectivestatusicons(level.iconrecover, level.iconrecover);
    hostage.trackedobject.cancontestclaim = 1;
    hostage.trackedobject.stalemate = 0;
    hostage.trackedobject.wasstalemate = 1;
    hostage.trackedobject gameobjects::setvisibleteam(visibleteam);
  }

  if(isDefined(hostage.trackedobject)) {
    hostage.trackedobject gameobjects::allowcarry(var_50cc15233bf656e4);
    hostage.trackedobject gameobjects::setownerteam(var_50cc15233bf656e4);
    hostage.trackedobject gameobjects::setobjectivestatusicons(level.iconrecover, level.iconrecover);

    if(game_utility::getgametype() == "btm" || game_utility::getgametype() == "arm" || game_utility::getgametype() == "conflict") {
      hostage.trackedobject.cancontestclaim = 1;
      hostage.trackedobject.stalemate = 0;
      hostage.trackedobject.wasstalemate = 1;
    }

    hostage.trackedobject gameobjects::setvisibleteam(visibleteam);
  }

  return hostage;
}

function drophostage(player, hostage, position, spawndrop, waittime) {
  self notify(#"gameobject_deleted");

  if(!isDefined(player)) {
    player = self.carrier;
  }

  if(!isDefined(position)) {
    position = self.curorigin;
  }

  if(!isDefined(hostage)) {
    hostage = self;
  }

  hostage notify(#"dropped");

  if(isDefined(hostage.trackedobject)) {
    hostage.trackedobject.carrier = hostage.attachobj;
    hostage.trackedobject gameobjects::setobjectivestatusicons(level.iconrecover, level.iconrecover);

    if(game_utility::getgametype() != "cmd" && game_utility::getgametype() != "btm" || game_utility::getgametype() == "arm" || game_utility::getgametype() == "conflict") {}
  }

  if(isDefined(level.hostagegoalent)) {
    level.hostagegoalent gameobjects::setvisibleteam("none");
    level.hostagegoalent gameobjects::releaseid();
  }

  if(game_utility::getgametype() == "btm" && isDefined(level.vipextractzones)) {
    level.vipextractzones[player.team].goalent gameobjects::setvisibleteam("none");
  }

  hostage.carried = 0;
  droppt = position;
  hostage unlink();
  droppt = isnavmeshloaded() ? getclosestpointonnavmesh(position) : position;
  hostage.origin = getphysicspointaboutnavmesh(droppt) + (0, 0, 2);
  hostage.angles = (0, hostage.angles[1], 0);

  if(!isDefined(spawndrop) && isDefined(hostage.useobj)) {
    hostage.useobj.origin = hostage.origin;
  }

  if(isDefined(player)) {
    player.carryobject = undefined;

    foreach(hstg in level.hostages) {
      if(hstg != hostage) {
        hstg enableplayeruse(player);
      }
    }
  }

  if(isDefined(hostage.wmhostage)) {
    hostage.wmhostage unlink();
    hostage.wmhostage.head delete();
    hostage.wmhostage delete();
    hostage.wmhostage = undefined;
  }

  if(isDefined(waittime)) {
    wait waittime;
  }

  if(isDefined(player) && isDefined(player.hostagecarried)) {
    player.hostagecarried.body show();
    player.hostagecarried.head show();
    player.hostagecarried = undefined;
  } else {
    hostage.body show();
    hostage.head show();
  }

  hostage.trigger makeusable();

  if(isDefined(waittime)) {}

  level.hostagecarrier = undefined;

  if(game_utility::getgametype() == "vip") {
    foreach(player in level.players) {
      if(player.team != hostage.trigger.team) {
        hostage.trigger disableplayeruse(player);
        hostage.trigger hidefromplayer(player);
      }
    }

    hostage.trigger setHintString(&"mp/hold_to_pickup_vip");
    level thread hud_message::updatematchstatushintforallplayers(hostage.team, #"hash_50d4e7ac715c6b08", #"hash_bbdf8aad0bdf996b");
  } else if(game_utility::getgametype() == "btm") {
    hostage.trigger setHintString(&"mp/hold_to_pickup_vip");
    level thread hud_message::updatematchstatushintforallplayers(hostage.team, #"hash_50d4e7ac715c6b08", #"hash_bbdf8aad0bdf996b");
  } else {
    hostage.trigger setHintString(&"mp/hold_to_pickup_hostage");
  }

  hostage setusepriority(-4);

  if(isDefined(hostage.curobjid)) {
    objective_setownerteam(hostage.curobjid, "neutral");
  }

  if(isDefined(hostage.body)) {
    hostage.body linkTo(hostage, "", (0, 0, 0), (0, 0, 0));
    hostage.body scriptmodelplayanimdeltamotion("hm_grnd_civ_react02_idle07");
  }

  return hostage;
}

function getphysicspointaboutnavmesh(pt) {
  contents = trace::create_contents(undefined, 1, 1, undefined, undefined, undefined, undefined);
  var_51967c121bcf18a3 = physics_raycast(pt + (0, 0, 48), pt - (0, 0, 48), contents, undefined, 0, "physicsquery_closest");
  hit = var_51967c121bcf18a3.size > 0;

  if(hit) {
    hitpos = var_51967c121bcf18a3[0]["position"];
    return hitpos;
  }

  return pt;
}