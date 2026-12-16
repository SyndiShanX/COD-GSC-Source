/***************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\analyticslog.gsc
***************************************/

#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\common\script;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\matchdata;
#using scripts\mp\rank;
#using scripts\mp\weaponrank;

#namespace analyticslog;

function init() {
  setdvarifuninitialized(@ "hash_c8944dc52325691f", 0);
  setdvarifuninitialized(@ "enable_analytics_spawn_log", 0);
  level.analyticslog = {
    #nextdeathid: 0, #nextobjectid: 0, #nextplayerid: 0
  };

  if(!analyticsactive()) {
    return;
  }

  thread watchforconnectedplayers();

  if(level.var_dc61a9eb0da4d624 ?? function_f432eaae9387e0e4()) {
    thread logmatchtags();
    thread logallplayerposthink();
    thread logevent_minimapcorners();
  }
}

function function_f432eaae9387e0e4() {
  if(!isDefined(level.var_dc61a9eb0da4d624)) {
    level.var_dc61a9eb0da4d624 = getdvarint(@ "hash_c8944dc52325691f") == 1;
  }

  return level.var_dc61a9eb0da4d624;
}

function function_c0d649dd2c6fbce5() {
  if(!isDefined(level.var_98dc8a7195ec7c4b)) {
    level.var_98dc8a7195ec7c4b = getdvarint(@ "enable_analytics_spawn_log") == 1;
  }

  return level.var_98dc8a7195ec7c4b;
}

function private analyticsactive() {
  if(level.var_98dc8a7195ec7c4b ?? function_c0d649dd2c6fbce5()) {
    return true;
  }

  if(level.var_dc61a9eb0da4d624 ?? function_f432eaae9387e0e4()) {
    return true;
  }

  return false;
}

function getuniqueobjectid() {
  id = level.analyticslog.nextobjectid;
  level.analyticslog.nextobjectid++;
  return id;
}

function cacheplayeraction(actionbit) {
  if(!isDefined(self.analyticslog.cachedactions)) {
    self.analyticslog.cachedactions = 0;
  }

  self.analyticslog.cachedactions |= actionbit;
}

function watchforconnectedplayers() {
  if(!analyticsactive()) {
    return;
  }

  while(true) {
    level waittill(#"connected", player);
    player logevent_playerconnected();
    player thread watchforbasicplayerevents();
    player thread watchforplayermovementevents();
    player thread watchforusermessageevents();
  }
}

function watchforbasicplayerevents() {
  self endon(#"disconnect");

  if(!(level.var_dc61a9eb0da4d624 ?? function_f432eaae9387e0e4())) {
    return;
  }

  while(true) {
    notifyvalue = utility::waittill_any_return_no_endon_death("adjustedStance", "jumped", "weapon_fired", "reload_start", "spawned_player");

    if(notifyvalue == "adjustedStance") {
      checkstancestatus();
      continue;
    }

    if(notifyvalue == "jumped") {
      cacheplayeraction(4);
      continue;
    }

    if(notifyvalue == "weapon_fired") {
      cacheplayeraction(8);
      continue;
    }

    if(notifyvalue == "reload_start") {
      cacheplayeraction(16);
      continue;
    }

    if(notifyvalue == "spawned_player") {
      thread logevent_playerspawn();
      thread logevent_spawnpointupdate();
    }
  }
}

function watchforplayermovementevents() {
  self endon(#"disconnect");

  if(!(level.var_dc61a9eb0da4d624 ?? function_f432eaae9387e0e4())) {
    return;
  }

  while(true) {
    notifyvalue = utility::waittill_any_return_no_endon_death("doubleJumpBegin", "doubleJumpEnd", "sprint_slide_begin");

    if(notifyvalue == "doubleJumpBegin") {
      cacheplayeraction(64);
      continue;
    }

    if(notifyvalue == "doubleJumpEnd") {
      cacheplayeraction(128);
      continue;
    }

    if(notifyvalue == "sprint_slide_begin") {
      cacheplayeraction(256);
    }
  }
}

function watchforusermessageevents() {
  self endon(#"disconnect");

  if(isai(self)) {
    return;
  }

  if(getdvarint(@ "scr_playtest", 0) == 0) {
    return;
  }

  self notifyonplayercommand("log_user_event_start", "+actionslot 3");
  self notifyonplayercommand("log_user_event_end", "-actionslot 3");
  self notifyonplayercommand("log_user_event_generic_event", "+gostand");

  while(true) {
    self waittill(#"log_user_event_start");
    notification = utility::waittill_any_return("log_user_event_end", "log_user_event_generic_event");

    if(notification == "log_user_event_generic_event") {
      self iprintlnbold("Event Logged");
      logevent_message(self.name, self.origin, "Generic User Event");
    }
  }
}

function checkstancestatus() {
  stance = self getstance();

  if(stance == "prone") {
    cacheplayeraction(1);
    return;
  }

  if(stance == "crouch") {
    cacheplayeraction(2);
  }
}

function logallplayerposthink() {
  if(!(level.var_dc61a9eb0da4d624 ?? function_f432eaae9387e0e4())) {
    return;
  }

  while(true) {
    timestart = gettime();
    players = level.players;

    foreach(player in players) {
      if(!shouldplayerlogevents(player)) {
        continue;
      }

      if(player::isreallyalive(player)) {
        player logevent_path();
        player logevent_scoreupdate();
        waitframe();
      }
    }

    wait max(0.05, 1.5 - (gettime() - timestart) / 1000);
  }
}

function function_e5f7408aa3efeea2() {
  level endon(#"game_ended");

  if(getdvarint(@ "online_breadcrumbing_enabled", 1) == 0) {
    return;
  }

  if(isbrgamemode()) {
    breadcrumbfrequencyseconds = getdvarfloat(@ "hash_ba383358560f9c35", 5);
    var_3af48ac029cc2296 = getdvarint(@ "hash_4bf88114393d1628", 1);
  } else {
    breadcrumbfrequencyseconds = getdvarfloat(@ "hash_4d8947327cb14838", 2);
    var_3af48ac029cc2296 = getdvarint(@ "hash_9361b1490151da6f", 2);
  }

  flags::gameflagwait("prematch_done");
  thread breadcrumbLogger(breadcrumbfrequencyseconds, var_3af48ac029cc2296, 0, "breadcrumbLogger");

  if(getdvarint(@ "hash_a5a900a29bfd4fe6", 1) == 0) {
    return;
  }

  if(!isbrgamemode() && !isdmzgamemode()) {
    var_4cf9d77e362e67dc = getdvarfloat(@ "hash_26be4c6690495f95", 0.05);
    thread breadcrumbLogger(var_4cf9d77e362e67dc, var_3af48ac029cc2296, 1, "breadcrumbLogger_archive");
  }
}

function breadcrumbLogger(breadcrumbfrequencyseconds, var_3af48ac029cc2296, var_876493261ef79599, var_a50225c2d4dab66e) {
  var_a0ebb5e2a4f0427a = var_876493261ef79599 && getdvarint(@ "hash_9a0abe58f8388121") != 0;
  var_a0ebb5e2a4f0427a |= !var_876493261ef79599 && getdvarint(@ "hash_ce3ab5c8281b4fd6") != 0;
  var_2dea65ef552f3040 = throttle::function_ac02df3f2e81cbab(var_a50225c2d4dab66e, var_3af48ac029cc2296, undefined, breadcrumbfrequencyseconds);

  while(true) {
    throttle::function_706ed379a3746335(var_2dea65ef552f3040);

    if(!game["isLaunchChunk"]) {
      foreach(player in level.players) {
        throttle::function_1302aa73badc74f0(var_2dea65ef552f3040);
        function_89840c33c75942c5(player, var_876493261ef79599, var_a0ebb5e2a4f0427a);
      }
    }
  }
}

function private function_89840c33c75942c5(player, var_876493261ef79599, var_a0ebb5e2a4f0427a) {
  if(!isDefined(player)) {
    return;
  }

  if(!isDefined(player.team)) {
    return;
  }

  if(player.team == "spectator") {
    return;
  }

  if(player.sessionstate != "playing") {
    return;
  }

  if(!player::isreallyalive(player)) {
    return;
  }

  if(!var_a0ebb5e2a4f0427a && isai(player)) {
    return;
  }

  persstat = player.pers["telemetry"];

  if(!(isDefined(persstat) && isDefined(persstat.life) && isDefined(persstat.life.life_index))) {
    return;
  }

  msfrommatchstart = matchdata::gettimefrommatchstart(gettime());
  player recordbreadcrumbdataforplayer(msfrommatchstart, var_876493261ef79599, persstat.life.life_index);
}

function getpathactionvalue() {
  actions = self.analyticslog.cachedactions ?? 0;

  if(self iswallrunning()) {
    actions |= 32;
  }

  return actions;
}

function clearpathactionvalue() {
  self.analyticslog.cachedactions = 0;
  checkstancestatus();
}

function buildkilldeathactionvalue() {
  actionvalue = 0;
  stance = self getstance();

  if(stance == "prone") {
    actionvalue |= 1;
  } else if(stance == "crouch") {
    actionvalue |= 2;
  }

  if(self isjumping()) {
    actionvalue |= 4;
  }

  if(isDefined(self.lastshotfiredtime) && gettime() - self.lastshotfiredtime < 500) {
    actionvalue |= 8;
  }

  if(self isreloading()) {
    actionvalue |= 16;
  }

  return actionvalue;
}

function buildloadoutstring() {
  loadoutstring = "archetype=" + self.loadoutarchetype + ";" + "powerPrimary=" + self.loadoutequipmentprimary + ";" + "powerSecondary=" + self.loadoutequipmentsecondary + ";" + "weaponPrimary\t =" + self.primaryweapon + ";" + "weaponSecondary =" + self.secondaryweapon + ";";
  return loadoutstring;
}

function buildspawnpointstatestring(spawnpoint) {
  output = "";

  if(isDefined(spawnpoint.lastbucket)) {
    if(isDefined(spawnpoint.lastbucket["allies"])) {
      output += "alliesBucket=" + spawnpoint.lastbucket["allies"] + ";";
    }

    if(isDefined(spawnpoint.lastbucket["axis"])) {
      output += "axisBucket=" + spawnpoint.lastbucket["axis"] + ";";
    }
  }

  return output;
}

function logevent_path() {
  if(!shouldplayerlogevents(self)) {
    return;
  }

  var_2acad36bc55a854f = anglesToForward(self getplayerangles());
  dlog_recordevent("gamemp_" + "path", ["playerid", self.analyticslog.playerid, "x", self.origin[0], "y", self.origin[1], "z", self.origin[2], "gun_orientx", var_2acad36bc55a854f[0], "gun_orienty", var_2acad36bc55a854f[1], "gun_orientz", var_2acad36bc55a854f[2], "action", getpathactionvalue(), "health", getsantizedhealth()]);
  clearpathactionvalue();
}

function logevent_playerspawn() {
  if(!shouldplayerlogevents(self)) {
    return;
  }

  var_a289a6da2910cb2d = isDefined(self.lastspawnpoint) && self.lastspawnpoint.buddyspawn;
  playerforward = anglesToForward(self.angles);
  dlog_recordevent("gamemp_" + "spawn_in", ["playerid", self.analyticslog.playerid, "x", self.origin[0], "y", self.origin[1], "z", self.origin[2], "orientx", playerforward[0], "orienty", playerforward[1], "orientz", playerforward[2], "loadout", buildloadoutstring(), "type", var_a289a6da2910cb2d ? "Buddy" : "Normal", "team", self.team]);
}

function logevent_playerconnected() {
  if(!analyticsactive()) {
    return;
  }

  if(!isDefined(self.analyticslog)) {
    self.analyticslog = spawnStruct();
  }

  self.analyticslog.playerid = level.analyticslog.nextplayerid;
  level.analyticslog.nextplayerid++;

  if(!(level.var_dc61a9eb0da4d624 ?? function_f432eaae9387e0e4())) {
    return;
  }

  super = undefined;

  if(isDefined(self.changedarchetypeinfo)) {
    super = self.changedarchetypeinfo.super;
  } else {
    super = self getplayerdata(level.loadoutsgroup, "squadMembers", "archetypeSuper");
  }

  xuid = self getxuid();
  dlog_recordevent("gamemp_" + "player_connect", ["playerid", self.analyticslog.playerid, "player_name", self.name, "player_xuid", xuid, "player_super_name", super]);
}

function logevent_playerdeath(attacker, meansofdeath, weaponname) {
  if(!shouldplayerlogevents(self) || !isPlayer(self)) {
    return;
  }

  var_2acad36bc55a854f = anglesToForward(self getplayerangles());
  var_5513e1f8816d0168 = -1;
  attackerposx = 0;
  attackerposy = 0;
  attackerposz = 0;
  var_921dd116169ca21b = 0;
  var_921dd016169c9fe8 = 0;
  var_921dd316169ca681 = 0;
  attackerteam = "s";
  attackerlifeid = 0;

  if(isPlayer(attacker)) {
    var_5513e1f8816d0168 = attacker.analyticslog.playerid;

    if(isDefined(attacker.team)) {
      if(attacker.team == "axis") {
        attackerteam = "a";
      } else {
        attackerteam = "l";
      }
    }

    if(isDefined(attacker.origin)) {
      attackerposx = attacker.origin[0];
      attackerposy = attacker.origin[1];
      attackerposz = attacker.origin[2];
    }

    if(isDefined(attacker.lifeid)) {
      attackerlifeid = attacker.lifeid;
    }

    var_bb75ce97e94e0801 = anglesToForward(attacker getplayerangles());

    if(isDefined(var_bb75ce97e94e0801)) {
      var_921dd116169ca21b = var_bb75ce97e94e0801[0];
      var_921dd016169c9fe8 = var_bb75ce97e94e0801[1];
      var_921dd316169ca681 = var_bb75ce97e94e0801[2];
    }
  }

  deathid = level.analyticslog.nextdeathid;
  level.analyticslog.nextdeathid++;

  if(!isDefined(weaponname)) {
    weaponname = "None";
  }

  victimteam = "s";

  if(self.team == "axis") {
    victimteam = "a";
  } else {
    victimteam = "l";
  }

  dlog_recordevent("gamemp_" + "death", ["playerid", self.analyticslog.playerid, "x", self.origin[0], "y", self.origin[1], "z", self.origin[2], "gun_orientx", var_2acad36bc55a854f[0], "gun_orienty", var_2acad36bc55a854f[1], "gun_orientz", var_2acad36bc55a854f[2], "weapon", weaponname, "mean_of_death", meansofdeath ?? "None", "attackerid", var_5513e1f8816d0168, "action", buildkilldeathactionvalue(), "server_death_id", deathid, "victim_life_index", self.lifeid, "attacker_life_index", attackerlifeid, "victim_team", victimteam, "attacker_team", attackerteam, "attacker_pos_x", attackerposx, "attacker_pos_y", attackerposy, "attacker_pos_z", attackerposz, "attacker_gun_orientx", var_921dd116169ca21b, "attacker_gun_orienty", var_921dd016169c9fe8, "attacker_gun_orientz", var_921dd316169ca681, "victim_weapon", self.primaryweapon]);

  if(getdvarint(@ "mount_bb_analytics")) {
    attackermounttype = "NO_ATTACKER";

    if(isPlayer(attacker)) {
      attackermounttype = attacker playermounttype();
    }

    victimmounttype = self playermounttype();
    dlog_recordevent("dlog_event_gamemp_death_mount", ["playerid", self.analyticslog.playerid, "x", self.origin[0], "y", self.origin[1], "z", self.origin[2], "gun_orientx", var_2acad36bc55a854f[0], "gun_orienty", var_2acad36bc55a854f[1], "gun_orientz", var_2acad36bc55a854f[2], "weapon", weaponname, "mean_of_death", meansofdeath ?? "None", "attackerid", var_5513e1f8816d0168, "action", buildkilldeathactionvalue(), "server_death_id", deathid, "victim_life_index", self.lifeid, "attacker_life_index", attackerlifeid, "victim_team", victimteam, "attacker_team", attackerteam, "attacker_pos_x", attackerposx, "attacker_pos_y", attackerposy, "attacker_pos_z", attackerposz, "attacker_gun_orientx", var_921dd116169ca21b, "attacker_gun_orienty", var_921dd016169c9fe8, "attacker_gun_orientz", var_921dd316169ca681, "victim_weapon", self.primaryweapon, "attacker_mount_type", attackermounttype, "victim_mount_type", victimmounttype]);
  }

  if(isexplosivedamagemod(meansofdeath)) {
    logevent_explosion(weaponname ?? "generic", self.origin, attacker, 1);
  }

  if(isDefined(self.attackers)) {
    foreach(assister in self.attackers) {
      if(isPlayer(assister) && assister != attacker) {
        logevent_assist(assister.analyticslog.playerid, deathid, weaponname);
      }
    }
  }
}

function logevent_playerkill(victim, meansofdeath, weaponname) {
  if(!shouldplayerlogevents(self)) {
    return;
  }

  var_2acad36bc55a854f = anglesToForward(self getplayerangles());
  dlog_recordevent("gamemp_" + "kill", ["playerid", self.analyticslog.playerid, "x", self.origin[0], "y", self.origin[1], "z", self.origin[2], "gun_orientx", var_2acad36bc55a854f[0], "gun_orienty", var_2acad36bc55a854f[1], "gun_orientz", var_2acad36bc55a854f[2], "weapon", weaponname ?? "None", "mean_of_kill", meansofdeath ?? "None", "victimid", isPlayer(victim) ? victim.analyticslog.playerid : "-1", "action", buildkilldeathactionvalue(), "attacker_health", getsantizedhealth(), "victim_pixel_count", 0]);
}

function logevent_explosion(type, center, var_389db3e15bd2ea92, duration, direction) {
  if(!(level.var_dc61a9eb0da4d624 ?? function_f432eaae9387e0e4())) {
    return;
  }

  if(!isDefined(direction)) {
    direction = (1, 0, 0);
  }

  dlog_recordevent("gamemp_" + "explosion", ["playerid", var_389db3e15bd2ea92.analyticslog.playerid, "x", center[0], "y", center[1], "z", center[2], "orientx", direction[0], "orienty", direction[1], "orientz", direction[2], "duration", duration, "type", type]);
}

function logevent_spawnpointupdate() {
  if(!(level.var_dc61a9eb0da4d624 ?? function_f432eaae9387e0e4())) {
    return;
  }

  if(!isDefined(level.spawnpoints)) {
    return;
  }

  foreach(spawnpoint in level.spawnpoints) {
    dlog_recordevent("gamemp_" + "spawn_point", ["x", spawnpoint.origin[0], "y", spawnpoint.origin[1], "z", spawnpoint.origin[2], "allies_score", spawnpoint.lastscore["allies"] ?? 0, "axis_score", spawnpoint.lastscore["axis"] ?? 0, "allies_max_score", spawnpoint.totalpossiblescore ?? 0, "axis_max_score", spawnpoint.totalpossiblescore ?? 0, "state", buildspawnpointstatestring(spawnpoint)]);
  }
}

function logevent_frontlineupdate(startpos, endpos, alliescenter, axiscenter, ison) {
  if(!(level.var_dc61a9eb0da4d624 ?? function_f432eaae9387e0e4())) {
    return;
  }

  dlog_recordevent("gamemp_" + "front_line", ["startx", startpos[0], "starty", startpos[1], "endx", endpos[0], "endy", endpos[1], "axis_centerx", axiscenter[0], "axis_centery", axiscenter[1], "allies_centerx", alliescenter[0], "allies_centery", alliescenter[1], "state", ison]);
}

function logevent_gameobject(type, uniqueid, pos, ownerid, state) {
  if(!(level.var_dc61a9eb0da4d624 ?? function_f432eaae9387e0e4())) {
    return;
  }

  dlog_recordevent("gamemp_" + "object", ["uniqueid", uniqueid, "x", pos[0], "y", pos[1], "z", pos[2], "ownerid", ownerid, "type", type, "state", state]);
}

function logevent_message(ownerid, pos, message) {
  if(!(level.var_dc61a9eb0da4d624 ?? function_f432eaae9387e0e4())) {
    return;
  }

  dlog_recordevent("gamemp_" + "message", ["ownerid", ownerid, "x", pos[0], "y", pos[1], "z", pos[2], "message", message]);
}

function logevent_tag(message) {
  if(!(level.var_dc61a9eb0da4d624 ?? function_f432eaae9387e0e4())) {
    return;
  }

  bbprint("gamemp_" + "matchtags", "message %s", message);
}

function logevent_powerused(powername, state) {
  if(!shouldplayerlogevents(self)) {
    return;
  }

  playerforward = anglesToForward(self.angles);
  dlog_recordevent("gamemp_" + "power", ["ownerid", self.analyticslog.playerid, "x", self.origin[0], "y", self.origin[1], "z", self.origin[2], "orientx", playerforward[0], "orienty", playerforward[1], "orientz", playerforward[2], "type", powername, "state", state]);
}

function logevent_scoreupdate() {
  if(!shouldplayerlogevents(self)) {
    return;
  }

  dlog_recordevent("gamemp_" + "scoreboard", ["ownerid", self.analyticslog.playerid, "score", self.score]);
}

function logevent_minimapcorners() {
  if(!(level.var_dc61a9eb0da4d624 ?? function_f432eaae9387e0e4())) {
    return;
  }

  corners = getEntArray("minimap_corner", #targetname);

  if(!isDefined(corners) || corners.size != 2) {
    return;
  }

  dlog_recordevent("gamemp_" + "map", ["cornera_x", corners[0].origin[0], "cornera_y", corners[0].origin[1], "cornerb_x", corners[1].origin[0], "cornerb_y", corners[1].origin[1], "north", getnorthyaw()]);
}

function logevent_assist(playerid, deathid, weapon) {
  if(!(level.var_dc61a9eb0da4d624 ?? function_f432eaae9387e0e4())) {
    return;
  }

  dlog_recordevent("gamemp_" + "assists", ["playerid", playerid, "server_death_id", deathid, "weapon", weapon]);
}

function getsantizedhealth() {
  return int(clamp(self.health, 0, 100000));
}

function shouldplayerlogevents(player) {
  if(!(level.var_dc61a9eb0da4d624 ?? function_f432eaae9387e0e4())) {
    return false;
  }

  if(!isDefined(player.team) || player.team == "spectator" || player.sessionstate != "playing" && player.sessionstate != "dead") {
    return false;
  }

  return true;
}

function logmatchtags() {
  dvartag = getDvar(@ "scr_analytics_tag", "");

  if(dvartag != "") {
    logevent_tag(dvartag);
  }

  if(game_utility_mp::matchmakinggame()) {
    logevent_tag("OnlineMatch");
    return;
  }

  if(getdvarint(@ "xblive_privatematch")) {
    logevent_tag("PrivateMatch");
    return;
  }

  if(!getdvarint(@ "onlinegame")) {
    logevent_tag("OfflineMatch");
  }
}

function logevent_superended(super_name, time_to_use, num_hits, num_kills) {
  if(!(level.var_dc61a9eb0da4d624 ?? function_f432eaae9387e0e4())) {
    return;
  }

  player_id = self.analyticslog.playerid ?? -1;
  dlog_recordevent("analytics_mp_supers", ["super_name", super_name, "time_to_use", time_to_use, "num_hits", num_hits, "num_kills", num_kills, "player_id", player_id]);
}

function logevent_superearned(match_time) {
  if(!(level.var_dc61a9eb0da4d624 ?? function_f432eaae9387e0e4())) {
    return;
  }

  player_id = self.analyticslog.playerid ?? -1;
  dlog_recordevent("analytics_mp_super_earned", ["match_time", match_time, "player_id", player_id]);
}

function logevent_awardgained(award_message) {
  if(!(level.var_dc61a9eb0da4d624 ?? function_f432eaae9387e0e4())) {
    return;
  }

  if(isxhash(award_message)) {
    award_message = getxhashhexname(award_message);
  }

  dlog_recordevent("analytics_mp_awards", ["award_message", award_message]);
}

function logevent_giveplayerxp(current_prestige, current_level, xp_gained, source) {
  if(!(level.var_dc61a9eb0da4d624 ?? function_f432eaae9387e0e4())) {
    return;
  }

  player_id = self.analyticslog.playerid ?? -1;
  dlog_recordevent("analytics_mp_player_xp", ["current_prestige", current_prestige, "current_level", current_level, "xp_gained", xp_gained, "xp_source", source, "player_id", player_id]);
}

function logevent_givempweaponxp(objweapon, current_prestige, current_level, xp_gained, source) {
  if(!(level.var_dc61a9eb0da4d624 ?? function_f432eaae9387e0e4())) {
    return;
  }

  player_id = self.analyticslog.playerid ?? -1;
  weapon_name = getcompleteweaponname(objweapon);
  dlog_recordevent("analytics_mp_weapon_xp", ["weapon", weapon_name, "current_prestige", current_prestige, "current_level", current_level, "xp_gained", xp_gained, "xp_source", source, "player_id", player_id]);
}

function logevent_sendplayerindexdata() {
  if(!(level.var_dc61a9eb0da4d624 ?? function_f432eaae9387e0e4())) {
    return;
  }

  var_12cacf76017cc233 = [];
  var_ed33290ff0441332 = [];
  playercount = 0;

  for(playercount = 0; playercount < 12; playercount++) {
    var_12cacf76017cc233[playercount] = 0;
    var_ed33290ff0441332[playercount] = "";
  }

  playercount = 0;

  foreach(player in level.players) {
    if(!isai(player)) {
      var_12cacf76017cc233[playercount] = player.analyticslog.playerid;
      var_ed33290ff0441332[playercount] = player getxuid();
    }

    playercount += 1;
  }

  dlog_recordevent("analytics_match_player_index_init", ["player1_index", var_12cacf76017cc233[0], "player1_xuid", var_ed33290ff0441332[0], "player2_index", var_12cacf76017cc233[1], "player2_xuid", var_ed33290ff0441332[1], "player3_index", var_12cacf76017cc233[2], "player3_xuid", var_ed33290ff0441332[2], "player4_index", var_12cacf76017cc233[3], "player4_xuid", var_ed33290ff0441332[3], "player5_index", var_12cacf76017cc233[4], "player5_xuid", var_ed33290ff0441332[4], "player6_index", var_12cacf76017cc233[5], "player6_xuid", var_ed33290ff0441332[5], "player7_index", var_12cacf76017cc233[6], "player7_xuid", var_ed33290ff0441332[6], "player8_index", var_12cacf76017cc233[7], "player8_xuid", var_ed33290ff0441332[7], "player9_index", var_12cacf76017cc233[8], "player9_xuid", var_ed33290ff0441332[8], "player10_index", var_12cacf76017cc233[9], "player10_xuid", var_ed33290ff0441332[9], "player11_index", var_12cacf76017cc233[10], "player11_xuid", var_ed33290ff0441332[10], "player12_index", var_12cacf76017cc233[11], "player12_xuid", var_ed33290ff0441332[11]]);
}

function analyticsstorespawndata() {
  if(isDefined(level.spawncount) && isDefined(level.spawnidstobeinstrumented) && isDefined(level.nextspawntobeinstrumented)) {
    game["spawnCount"] = level.spawncount;
    game["spawnIdsToBeInstrumented"] = level.spawnidstobeinstrumented;
    game["nextSpawnToBeInstrumented"] = level.nextspawntobeinstrumented;
  }
}

function analyticsdoesspawndataexist() {
  if(isDefined(level.spawncount) && isDefined(level.spawnidstobeinstrumented) && isDefined(level.nextspawntobeinstrumented)) {
    return true;
  }

  return false;
}

function analyticsinitspawndata() {
  spawncount = game["spawnCount"];
  var_b0df45e1fb709e56 = game["spawnIdsToBeInstrumented"];
  nextspawntobeinstrumented = game["nextSpawnToBeInstrumented"];

  if(isDefined(spawncount) && isDefined(var_b0df45e1fb709e56) && isDefined(nextspawntobeinstrumented)) {
    level.spawncount = spawncount;
    level.spawnidstobeinstrumented = var_b0df45e1fb709e56;
    level.nextspawntobeinstrumented = nextspawntobeinstrumented;
    return;
  }

  level.spawncount = 0;
  level.spawnidstobeinstrumented = [];
  level.nextspawntobeinstrumented = 0;
  var_80558676e20a994a = getdvarint(@ "analytics_spawn_event_log_count");
  var_a9f31848a3cb790a = level.gametypebundle.var_c310b5ae5045ecbe;
  var_92e65dc8b46f62e4 = [];

  for(var_9f51ef6785a082e0 = 0; var_9f51ef6785a082e0 < var_80558676e20a994a; var_9f51ef6785a082e0++) {
    var_bbf68eeb61640fd7 = randomintrange(20, var_a9f31848a3cb790a);

    if(isDefined(var_92e65dc8b46f62e4[var_bbf68eeb61640fd7])) {
      level.spawnidstobeinstrumented[var_9f51ef6785a082e0] = -1;
      continue;
    }

    var_92e65dc8b46f62e4[var_bbf68eeb61640fd7] = 1;
    level.spawnidstobeinstrumented[var_9f51ef6785a082e0] = var_bbf68eeb61640fd7;
  }

  level.spawnidstobeinstrumented = arraysort(level.spawnidstobeinstrumented);
}

function analyticssend_shouldsenddata(spawnid) {
  if(isDefined(level.nextspawntobeinstrumented) && isDefined(level.spawnidstobeinstrumented)) {
    if(level.nextspawntobeinstrumented < level.spawnidstobeinstrumented.size) {
      if(level.spawnidstobeinstrumented[level.nextspawntobeinstrumented] == -1) {
        level.nextspawntobeinstrumented++;
      }

      if(level.spawnidstobeinstrumented[level.nextspawntobeinstrumented] == spawnid) {
        level.nextspawntobeinstrumented++;
        return true;
      }
    }
  }

  return false;
}

function analyticssend_spawntype(spawn_pos, team_name, life_index, spawnid) {
  frontlineinfo = getglobalfrontlineinfo();
  frontline_midpoint = frontlineinfo.midpoint;
  frontline_midpoint_x = 0;
  frontline_midpoint_y = 0;
  frontline_midpoint_z = 0;

  if(isDefined(frontline_midpoint)) {
    frontline_midpoint_x = frontline_midpoint[0];
    frontline_midpoint_y = frontline_midpoint[1];
    frontline_midpoint_z = frontline_midpoint[2];
  }

  frontline_angle = 0;

  if(isDefined(frontlineinfo.teamdiffyaw)) {
    frontline_angle = frontlineinfo.teamdiffyaw;
  }

  var_9186b4b42b357c57 = frontlineinfo.isactive[team_name];
  var_d788db91203b6eb1 = 0;

  if(isDefined(frontlineinfo.disabledreason[team_name])) {
    var_d788db91203b6eb1 = frontlineinfo.disabledreason[team_name];
  }

  var_d02658776936ccb9 = level.spawnglobals.logicvariantid;
  buddyspawnid = 0;

  if(isDefined(level.spawnglobals.buddyplayerid)) {
    buddyspawnid = level.spawnglobals.buddyplayerid;
    level.spawnglobals.buddyplayerid = 0;
  }

  bbreportspawntypes(frontline_midpoint_x, frontline_midpoint_y, frontline_midpoint_z, frontline_angle, spawnid, var_9186b4b42b357c57, var_d788db91203b6eb1, life_index, var_d02658776936ccb9, buddyspawnid);
}

function analyticssend_spawnplayerdetails(spawnplayer, spawnorigin, spawnid) {
  foreach(player in level.players) {
    if(player::isreallyalive(player)) {
      player_orientation = player getplayerangles();
      player_yaw = vectortoyaw(player_orientation);
      player_position_x = player.origin[0];
      player_position_y = player.origin[1];
      player_position_z = player.origin[2];
      var_2eb4cdb2ea073f23 = 0;

      if(player == spawnplayer) {
        var_2eb4cdb2ea073f23 = 1;
      }

      var_d511a8a731f4e701 = 0;

      if(spawnplayer.lastattacker == player) {
        var_d511a8a731f4e701 = 1;
      }

      player_team = 0;

      if(player.team == "axis") {
        player_team = 1;
      } else if(player.team == "allies") {
        player_team = 2;
      }

      player_id = 0;

      if(isDefined(player.analyticslog.playerid)) {
        player_id = player.analyticslog.playerid;
      }

      bbreportspawnplayerdetails(spawnid, player_yaw, player_position_x, player_position_y, player_position_z, player_id, player_team, var_2eb4cdb2ea073f23, var_d511a8a731f4e701);
    }
  }
}

function analyticssend_spawnfactors(spawnplayer, spawnpointlist, spawn_id, var_2376ce5a5a941037) {
  println("<dev string:x24>");

  foreach(spawnpoint in level.spawnglobals.spawnpointslist) {
    totalscore = spawnpoint.totalscore;
    allyaveragedist = spawnpoint.analytics.allyaveragedist;
    enemyaveragedist = spawnpoint.analytics.enemyaveragedist;
    timesincelastspawn = spawnpoint.analytics.timesincelastspawn;
    islastspawnpoint = 0;

    if(spawnplayer.lastspawnpoint == spawnpoint) {
      islastspawnpoint = 1;
    }

    var_cf00d1745fa12a42 = 0;

    if(var_2376ce5a5a941037 == spawnpoint) {
      var_cf00d1745fa12a42 = 1;
    }

    maxenemysightfraction = spawnpoint.analytics.maxenemysightfraction;
    randomscore = spawnpoint.analytics.randomscore;
    spawnusedbyenemies = spawnpoint.analytics.spawnusedbyenemies;
    lastspawnteam = 0;

    if(spawnpoint.lastspawnteam == "axis") {
      lastspawnteam = 1;
    } else if(spawnpoint.lastspawnteam == "allies") {
      lastspawnteam = 2;
    }

    lastspawntime = spawnpoint.lastspawntime;
    maxjumpingenemysightfraction = spawnpoint.analytics.maxjumpingenemysightfraction;
    spawnpointid = 0;

    if(spawnpoint.index <= 1023) {
      spawnpointid = spawnpoint.index;
    }

    spawn_type = 0;

    if(isDefined(spawnpoint.analytics) && isDefined(spawnpoint.analytics.spawntype)) {
      spawn_type = spawnpoint.analytics.spawntype;
    }

    var_45fc662a2debd38a = 0;

    if(isDefined(spawnpoint.badspawnreason)) {
      var_45fc662a2debd38a = spawnpoint.badspawnreason;
    }

    bbreportspawnfactors(2, totalscore, maxenemysightfraction, maxjumpingenemysightfraction, randomscore, spawn_id, allyaveragedist, enemyaveragedist, var_cf00d1745fa12a42, islastspawnpoint, lastspawnteam, spawnpointid, spawnusedbyenemies, timesincelastspawn, spawn_type, var_45fc662a2debd38a);
  }
}

function logevent_nvgtoggled(game_time, player_life_index, pos, enabled, duration, disable_reason) {
  if(!(level.var_dc61a9eb0da4d624 ?? function_f432eaae9387e0e4())) {
    return;
  }

  player_id = self.analyticslog.playerid ?? -1;
  dlog_recordevent("dlog_event_gamemp_nvg_toggle", ["playerid", player_id, "game_time", game_time, "player_life_index", player_life_index, "x", pos[0], "y", pos[1], "z", pos[2], "enabled", enabled, "duration", duration, "disable_reason", disable_reason]);
}

function getglobalfrontlineinfo() {
  if(!isDefined(level.frontlineinfo)) {
    level.frontlineinfo = spawnStruct();
    level.frontlineinfo.isactive = [];
    level.frontlineinfo.isactive["allies"] = 0;
    level.frontlineinfo.isactive["axis"] = 0;
    level.frontlineinfo.uptime = 0;
    level.frontlineinfo.downtime = 0;
  }

  return level.frontlineinfo;
}

function logevent_playerhealed(player, amount, reviver) {
  wasrevived = isDefined(reviver);

  if(!wasrevived) {
    reviver = player;
  }

  life_index = player.pers["telemetry"].life.life_index ?? -1;
  player dlog_recordplayerevent("dlog_event_player_heal", ["reviver", reviver, "player_life_index", life_index, "pos_x", player.origin[0], "pos_y", player.origin[1], "pos_z", player.origin[2], "heal_ammount", amount ?? 0, "was_revived", wasrevived]);
}

function logevent_fieldupgradeearned(player, refid) {
  life_index = player.pers["telemetry"].life.life_index ?? -1;
  player dlog_recordplayerevent("dlog_event_player_field_upgrade_earned", ["player_life_index", life_index, "pos_x", player.origin[0], "pos_y", player.origin[1], "pos_z", player.origin[2], "field_upgrade_index", refid ?? 0]);
}

function logevent_fieldupgradeactivated(player, refid) {
  life_index = player.pers["telemetry"].life.life_index ?? -1;
  player dlog_recordplayerevent("dlog_event_player_field_upgrade_activated", ["player_life_index", life_index, "pos_x", player.origin[0], "pos_y", player.origin[1], "pos_z", player.origin[2], "field_upgrade_index", refid ?? 0]);
}

function logevent_fieldupgradeexpired(player, refid, efficacy, wasdestroyed) {
  if(!isDefined(player)) {
    return;
  }

  life_index = player.pers["telemetry"].life.life_index ?? -1;
  player dlog_recordplayerevent("dlog_event_player_field_upgrade_expired", ["player_life_index", life_index, "pos_x", player.origin[0], "pos_y", player.origin[1], "pos_z", player.origin[2], "field_upgrade_index", refid ?? 0, "efficacy", efficacy ?? 0, "was_destroyed", wasdestroyed]);
}

function private function_ffb41631141fb393() {
  if(!isDefined(level.gametypebundle.var_3921452dd514b6ef)) {
    level.gametypebundle.var_3921452dd514b6ef = #"nowait";
  }

  switch (level.gametypebundle.var_3921452dd514b6ef) {
    case #"nowait":
      return;
    case #"slowprocessing":
    default:
      script::waittillslowprocessallowed(1, 1);
      return;
  }
}

function logevent_killstreakavailable(player, lifeid, killstreakname, pickedup, matchtime, playerpos) {
  player endon(#"disconnect");
  function_ffb41631141fb393();

  if(!isDefined(player)) {
    return;
  }

  streaktype = "Killstreaks";

  if(player.scorestreaktype) {
    streaktype = "Points";
  }

  if(!isDefined(player.pers["telemetry"].var_965ef585cb4d96cc[killstreakname])) {
    player.pers["telemetry"].var_965ef585cb4d96cc[killstreakname] = matchtime;
  }

  player dlog_recordplayerevent("dlog_event_kill_streak_available", ["lifeindex", lifeid, "killstreak_name", killstreakname, "killstreak_pickedup", pickedup, "time_msfrommatchstart", matchtime, "playerposx", playerpos[0], "playerposy", playerpos[1], "playerposz", playerpos[2], "streak_type", getxhash(streaktype)]);
}

function logevent_killstreakactivated(player, lifeid, killstreakname, pickedup, matchtime, playerpos) {
  streaktype = "Killstreaks";

  if(player.scorestreaktype) {
    streaktype = "Points";
  }

  if(!isDefined(player.pers["telemetry"].var_5e3c149e52083bdb)) {
    player.pers["telemetry"].var_5e3c149e52083bdb = 0;
  }

  player.pers["telemetry"].var_5e3c149e52083bdb++;
  player dlog_recordplayerevent("dlog_event_kill_streak_activated", ["lifeindex", lifeid, "killstreak_name", killstreakname, "killstreak_pickedup", pickedup, "time_msfrommatchstart", matchtime, "playerposx", playerpos[0], "playerposy", playerpos[1], "playerposz", playerpos[2], "streak_type", getxhash(streaktype)]);
}

function logevent_killstreakexpired(params) {
  if(!isDefined(params.owner)) {
    return;
  }

  var_1bddc0aa62532c4c = params.owner.pers["telemetry"].var_965ef585cb4d96cc[params.streakname] ?? 0;
  var_37229d67f89a1a42 = matchdata::gettimefrommatchstart(params.matchtime);
  is_ranked = level.leagueplaymatch || level.var_309e3d9dac389de6;
  prestige_level = params.owner rank::getprestigelevel();
  streaktype = params.owner.scorestreaktype ? "Points" : "Killstreaks";
  var_ccdb933ff307278d = params.owner.pers["reportedStolenCarePackages"];
  var_a9b5e26ebaca6cc8 = params.owner.pers["stolenCarePackages"];
  var_e9f4f9f319365dc0 = var_a9b5e26ebaca6cc8 - var_ccdb933ff307278d;

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(params.owner))) {
    if(isDefined(params.owner.leaderboarddata["reportedStolenCarePackages"])) {
      params.owner.leaderboarddata["reportedStolenCarePackages"] = params.owner.leaderboarddata["reportedStolenCarePackages"] + var_e9f4f9f319365dc0;
    }

    if(isDefined(level.leaderboardfunc["reportedStolenCarePackages"])) {
      [[level.leaderboardfunc["reportedStolenCarePackages"]]](params.owner, var_e9f4f9f319365dc0);
    }

    assert(isint(var_e9f4f9f319365dc0) || isfloat(var_e9f4f9f319365dc0), "<dev string:x35>");

    if(isDefined(params.owner.pers["reportedStolenCarePackages"])) {
      params.owner.pers["reportedStolenCarePackages"] = params.owner.pers["reportedStolenCarePackages"] + var_e9f4f9f319365dc0;
    }
  }

  var_da6175121f0769cb = params.owner dlog_recordplayerevent("dlog_event_kill_streak_expired", ["lifeindex", params.streakmatchlifeid ?? -1, "killstreak_name", params.streakname, "killstreak_pro_asset_type", params.var_f088013d20169bf3, "killstreak_pickedup", params.pickedup, "stolen_care_packages", var_e9f4f9f319365dc0, "expiration_thru_death", params.expiredbydeath, "shots", params.shotsfired, "hits", params.hits, "kills", params.kills, "grenade_kills", params.grenadeKills, "restocks", params.RESTOCKS, "debuff_kills", params.debuffkills, "debuff_assists", params.debuffAssists, "destructions", params.destructions, "score", params.score, "time_first_available_from_match_start_ms", var_1bddc0aa62532c4c, "time_msfrommatchstart", var_37229d67f89a1a42, "playerposx", params.playerpos[0], "playerposy", params.playerpos[1], "playerposz", params.playerpos[2], "streak_type", getxhash(streaktype), "streak_source", params.source, "current_season", getdvarint(@ "current_season", -1), "is_ranked", is_ranked, "prestige_level", prestige_level]);

  if(isDefined(params.owner.pers["telemetry"].kill_streak_expired_count) && var_da6175121f0769cb) {
    params.owner.pers["telemetry"].kill_streak_expired_count++;
  }
}

function logevent_xpearned(player, playerxp, weaponname, weaponxp, type) {
  life_index = player.pers["telemetry"].life.life_index ?? -1;
  player dlog_recordplayerevent("dlog_event_player_xp_earned", ["player_life_index", life_index, "player_xp_earned", playerxp, "weapon_s", weaponname, "weapon_xp_earned", weaponxp, "xp_event", type]);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"analytics"][#"hash_357c523e0ebb1d87"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](playerxp, weaponxp, life_index, weaponname, player, type);
  }
}

function function_3190677b621bf46d(objweapon, var_630aafe344656611) {
  if(isbrgamemode()) {
    return;
  }

  assert(isPlayer(self));
  player = self;
  player dlog_recordplayerevent("dlog_event_player_xp_earned_debug", ["event_time_utc", getsystemtime(), "event_time_game", gettime(), "type", var_630aafe344656611.type, "xp_scale_event_global", game_utility::function_2616809fffa8657f(), "xp_scale_event_game_mode", game_utility::function_9bfaf55b1b68d20d(), "xp_scale_event_playlist", game_utility::function_1312a7e835f15b66(), "bp_xp_override", var_630aafe344656611.bp_xp_override, "bp_xp_party_skin_bonus", var_630aafe344656611.bp_xp_party_skin_bonus, "bp_xp_party_up_bonus", var_630aafe344656611.bp_xp_party_up_bonus, "bp_xp_scale_event", var_630aafe344656611.bp_xp_scale_event, "clan_xp", var_630aafe344656611.clan_xp, "clan_xp_scale_event", var_630aafe344656611.clan_xp_scale_event, "operator_id", var_630aafe344656611.operator_id, "operator_xp", var_630aafe344656611.operator_xp, "operator_xp_scale", var_630aafe344656611.operator_xp_scale, "operator_xp_scale_event", var_630aafe344656611.operator_xp_scale_event, "player_xp", var_630aafe344656611.player_xp, "player_xp_previous", var_630aafe344656611.player_xp_previous, "player_xp_current", var_630aafe344656611.player_xp_current, "player_xp_match", player.pers["rankXpEarnedThisMatch"], "player_xp_scale_event", var_630aafe344656611.player_xp_scale_event, "player_xp_scale_player", player rank::getrankxpmultiplier(), "player_xp_scale_global", rank::getglobalrankxpmultiplier(), "player_xp_scale_team", rank::getteamrankxpmultiplier(player.team), "player_xp_scale_platform", player rank::getplatformrankxpmultiplier(), "player_xp_party_skin_bonus", var_630aafe344656611.player_xp_party_skin_bonus, "player_xp_party_up_bonus", var_630aafe344656611.player_xp_party_up_bonus, "weapon", var_630aafe344656611.weapon, "weapon_loot_id", var_630aafe344656611.weapon_loot_id, "weapon_xp", var_630aafe344656611.weapon_xp, "weapon_xp_scale_player", player weaponrank::getweaponrankxpmultiplier(), "weapon_xp_scale_global", weaponrank::getglobalweaponrankxpmultiplier(), "weapon_xp_scale_gametype", weaponrank::getgametypeweaponxpmultiplier(), "weapon_xp_scale_platform", player weaponrank::getplatformweaponrankxpmultiplier(), "weapon_xp_scale_armory", 1, "weapon_xp_scale_event", var_630aafe344656611.weapon_xp_scale_event, "weapon_xp_party_skin_bonus", var_630aafe344656611.weapon_xp_party_skin_bonus, "weapon_xp_party_up_bonus", var_630aafe344656611.weapon_xp_party_up_bonus]);
}

function function_25e913aaba54fcef(player, var_3ddc5e846b0f6b51, var_f24165794ba63f9f) {
  player dlog_recordplayerevent("dlog_event_xp_dynamic_reduction", ["match_time_ms", gettime(), "rank_xp_earned", player.pers["rankXpEarnedThisMatch"] ?? 0, "rank_xp_projected", var_3ddc5e846b0f6b51, "weapon_xp_earned", player.pers["weaponXpEarnedThisMatch"] ?? 0, "weapon_xp_projected", var_f24165794ba63f9f]);
}

function logevent_spawnselectionchoice(player, selection) {
  life_index = player.pers["telemetry"].life.life_index ?? -1;
  player dlog_recordplayerevent("dlog_event_player_spawnselection_choice", ["player_life_index", life_index, "selection", selection]);
}

function logevent_challengeitemunlocked(player, itemunlockref, itemtype, itemid) {
  player dlog_recordplayerevent("dlog_event_player_challenge_item_unlocked", ["item_unlock_ref", itemunlockref, "item_type", itemtype, "item_id", itemid]);
}

function logevent_interrogation(var_e44bf6ef10e67245, victimid, playersquadsize, var_4764e35cb17336ec, interrogationduration, endreason) {
  dlog_recordevent("dlog_event_player_interrogation_complete", ["player_interrogator", var_e44bf6ef10e67245, "player_victim", victimid, "player_squad_size", playersquadsize, "player_squad_equipment", var_4764e35cb17336ec, "player_interrogation_duration", interrogationduration, "end_reason", endreason]);
}

function function_89f9be132e3bd721(player) {
  if(!isDefined(player)) {
    return;
  }

  player dlog_recordplayerevent("dlog_event_mp_exceeded_team_max_error", ["player_xuid", player getxuid(), "is_host", player ishost()]);
}