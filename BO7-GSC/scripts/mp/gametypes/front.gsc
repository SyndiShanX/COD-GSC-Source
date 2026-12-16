/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\front.gsc
******************************************/

#using script_26f5997b01261edd;
#using script_353e34c229ca1589;
#using script_3c8ea7f78632414c;
#using script_49e4a4c208f44b76;
#using script_596b87215f1ff115;
#using script_7af4b8f37e520205;
#using scripts\mp\challenges;
#using scripts\mp\gameobjects;
#using scripts\mp\gamescore;
#using scripts\mp\gametypes\common;
#using scripts\mp\globallogic;
#using scripts\mp\rank;
#using scripts\mp\spawnlogic;

#namespace front;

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
  level.teambased = 1;
  level.onstartgametype = &onstartgametype;
  level.onplayerconnect = &onplayerconnect;
  level.getspawnpoint = &getspawnpoint;
  level.onnormaldeath = &onnormaldeath;
  level.modeonspawnplayer = &onspawnplayer;
  game["dialog"]["gametype"] = "frontline";

  if(getdvarint(@ "scr_diehard")) {
    game["dialog"]["gametype"] = "dh_" + game["dialog"]["gametype"];
  } else if(dvars::function_13909a5327c395b9("promode")) {
    game["dialog"]["gametype"] = game["dialog"]["gametype"] + "_pro";
  }

  game["strings"]["overtime_hint"] = &"mp/first_blood";
  thread spawnzonefx();
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
  setdynamicdvar(@ "hash_3e97c6567fefc5bd", getmatchrulesdata("frontData", "enemyBaseKillReveal"));
  setdynamicdvar(@ "hash_49f985623f33a0c9", getmatchrulesdata("frontData", "friendlyBaseScore"));
  setdynamicdvar(@ "hash_d6b034d5a365754d", getmatchrulesdata("frontData", "midfieldScore"));
  setdynamicdvar(@ "hash_95adf40e176fdeca", getmatchrulesdata("frontData", "enemyBaseScore"));
  setdynamicdvar(@ "hash_1686370aa066325", 0);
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
    game_utility_mp::setobjectivetext(entry, &"objectives/front");

    if(level.splitscreen) {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/front");
    } else {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/front_score");
    }

    game_utility_mp::setobjectivehinttext(entry, &"objectives/front_hint");
  }

  level.iconkill3d = "waypoint_capture_kill";
  level.iconkill2d = "waypoint_capture_kill";
  initspawns();
  base_setupvfx();
  thread setupbaseareabrushes();
  level.disablebuddyspawn = 1;

  thread function_c3aa60069c286a46();
}

function updategametypedvars() {
  common::updatecommongametypedvars();
  level.enemybasekillreveal = dvars::dvarfloatvalue("enemyBaseKillReveal", 5, 0, 60);
  level.friendlybasescore = dvars::dvarintvalue("friendlyBaseScore", 1, 0, 25);
  level.midfieldscore = dvars::dvarintvalue("midfieldScore", 2, 0, 25);
  level.enemybasescore = dvars::dvarintvalue("enemyBaseScore", 1, 0, 25);
}

function initspawns() {
  spawnlogic::function_6dbabb72223a4bca();
  spawnlogic::setactivespawnlogic(#"default");
  spawnkey = spawnlogic::function_d5c160a4110b573e();

  if(spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
    spawnlogic::function_3a25709674572ad6(#"start", #"start_attackers", spawnkey, spawnlogic::function_61ba521db28762a7(), game["attackers"]);
    spawnlogic::function_3a25709674572ad6(#"start", #"start_defenders", spawnkey, spawnlogic::function_3a5e3efa19e5df47(), game["defenders"]);
    spawnlogic::function_3a25709674572ad6(#"primary", #"primary_attackers", spawnkey, "attacker", game["attackers"]);
    spawnlogic::function_3a25709674572ad6(#"primary", #"primary_defenders", spawnkey, "defender", game["defenders"]);
  } else if(spawnlogic::function_5cf82e30c52a895d("tdm")) {
    spawnlogic::function_3a25709674572ad6(#"start", #"start_attackers", "tdm", spawnlogic::function_61ba521db28762a7(), game["attackers"]);
    spawnlogic::function_3a25709674572ad6(#"start", #"start_defenders", "tdm", spawnlogic::function_3a5e3efa19e5df47(), game["defenders"]);
    spawnlogic::function_3a25709674572ad6(#"primary", #"primary_attackers", "tdm", spawnlogic::function_61ba521db28762a7(), game["attackers"]);
    spawnlogic::function_3a25709674572ad6(#"primary", #"primary_defenders", "tdm", spawnlogic::function_3a5e3efa19e5df47(), game["defenders"]);
  } else {
    spawnlogic::function_6dbabb72223a4bca();
    spawnlogic::addspawnpointslegacy("allies", "mp_front_spawn_allies");
    spawnlogic::addspawnpointslegacy("axis", "mp_front_spawn_axis");
    spawnlogic::setactivespawnlogic(#"default");
    spawnlogic::registerspawnset("allies", "mp_front_spawn_allies");
    spawnlogic::registerspawnset("axis", "mp_front_spawn_axis");
    level.frontlinespawnsets = [];
    level.frontlinespawnsets["allies"] = "allies";
    level.frontlinespawnsets["axis"] = "axis";
  }

  spawnlogic::finalizemap();
}

function onspawnplayer(revivespawn) {
  if(isPlayer(self)) {
    self.inenemybase = 0;
    self.infriendlybase = 0;
    self.outlinetime = 0;

    if(isDefined(self.outlineid)) {
      outline::outlinedisable(self.outlineid, self);
    }

    self.useoutline = 0;
    self.outlineid = undefined;
    thread friendlybasewatcher();
    thread enemybasewatcher();

    foreach(zone in level.zones) {
      zone showbaseeffecttoplayer(self);
    }
  }
}

function getspawnpoint() {
  return spawnlogic::function_3f9d5fcfb93d4190(self);
}

function onnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  common::oncommonnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon);
  givescore = 0;

  if(victim.infriendlybase || attacker.inenemybase) {
    attacker thread points::function_aa3f27bc29d005fc(#"hash_32c83db6a9b8dd6", objweapon);
    givescore = level.enemybasescore;
  } else if(attacker.infriendlybase || victim.inenemybase) {
    attacker thread points::function_aa3f27bc29d005fc(#"hash_537f763990ad6bf3", objweapon);
    givescore = level.friendlybasescore;
  } else {
    attacker thread points::function_aa3f27bc29d005fc(#"hash_4c4afed94af7fd08", objweapon);
    givescore = level.midfieldscore;
  }

  targetscore = game["teamScores"][attacker.pers["team"]] + givescore;
  hitscorelimit = targetscore >= level.roundscorelimit;

  if(hitscorelimit && level.roundscorelimit != 0) {
    givescore = level.roundscorelimit - game["teamScores"][attacker.pers["team"]];
  }

  if(givescore > 0) {
    gamescore::giveteamscoreforobjective(attacker.pers["team"], givescore, 0);
    attacker thread rank::scoreeventpopup(hashcat(#"teamscore_notify_", givescore));
  }
}

function function_fd4bb688dc587251(killcount, var_bda53394c108f2e) {
  assert(killcount > 1);

  if(!isDefined(self.var_eebd3151e89e5baa)) {
    self.var_eebd3151e89e5baa = [];
  }

  if(!isDefined(self.var_eebd3151e89e5baa[var_bda53394c108f2e])) {
    self.var_eebd3151e89e5baa[var_bda53394c108f2e] = killcount;
  }

  if(killcount < self.var_eebd3151e89e5baa[var_bda53394c108f2e]) {
    return;
  }

  attackername = self.name;
  self notify(#"hash_40c655e6c22c9a80");
  self endon(#"hash_40c655e6c22c9a80");
  self endon(#"disconnect");
  waitframe();
  self.var_eebd3151e89e5baa[var_bda53394c108f2e] = killcount;
  logstring("Front_ReportKillstreakMultiKill " + attackername);
  challenges::function_d606050d53007ca7(self);
  self.var_eebd3151e89e5baa[var_bda53394c108f2e] = 0;
}

function enemybasekillreveal() {
  level endon(#"game_ended");
  self endon(#"death");
  self notify(#"enemybasekillreveal");
  self endon(#"enemybasekillreveal");

  if(isDefined(self.basekilloutlineid)) {
    outline::outlinedisable(self.basekilloutlineid, self);
  }

  self.basekilloutlineid = outline::outlineenableforteam(self, team_utility::getotherteam(self.team), "outline_nodepth_orange", "perk");

  if(!isbot(self)) {
    outline::_hudoutlineviewmodelenable("outline_nodepth_orange", 0);
  }

  self sethudtutorialmessage(&"mp/front_revealed", 1);
  wait level.enemybasekillreveal;
  outline::outlinedisable(self.basekilloutlineid, self);
  outline::_hudoutlineviewmodeldisable();
  self clearhudtutorialmessage(0);
}

function setupbases() {
  level.zones = [];

  if(game["switchedsides"]) {
    level.allieszone = getEntArray("frontline_zone_allies", #targetname);

    foreach(zone in level.allieszone) {
      zone.team = "axis";
      zone thread friendlybasewatcher();
      zone thread enemybasewatcher();
      zone thread enemybasekillstreakwatcher();
    }

    thread setupvisuals(level.allieszone[0]);
    level.zones[level.zones.size] = level.allieszone[0];
    level.axiszone = getEntArray("frontline_zone_axis", #targetname);

    if(level.mapname == "mp_junk") {
      var_3a8ea90b4de7eff5 = spawn("trigger_radius", (-1410, -2080, 240), 0, 1000, 600);
      level.axiszone[level.axiszone.size] = var_3a8ea90b4de7eff5;
    }

    foreach(zone in level.axiszone) {
      zone.team = "allies";
      zone thread friendlybasewatcher();
      zone thread enemybasewatcher();
      zone thread enemybasekillstreakwatcher();
    }

    thread setupvisuals(level.axiszone[0]);
    level.zones[level.zones.size] = level.axiszone[0];
    return;
  }

  level.allieszone = getEntArray("frontline_zone_allies", #targetname);

  foreach(zone in level.allieszone) {
    zone.team = "allies";
    zone thread friendlybasewatcher();
    zone thread enemybasewatcher();
    zone thread enemybasekillstreakwatcher();
  }

  thread setupvisuals(level.allieszone[0]);
  level.zones[level.zones.size] = level.allieszone[0];
  level.axiszone = getEntArray("frontline_zone_axis", #targetname);

  if(level.mapname == "mp_junk") {
    var_3a8ea90b4de7eff5 = spawn("trigger_radius", (-1410, -2080, 240), 0, 1000, 600);
    level.axiszone[level.axiszone.size] = var_3a8ea90b4de7eff5;
  }

  foreach(zone in level.axiszone) {
    zone.team = "axis";
    zone thread friendlybasewatcher();
    zone thread enemybasewatcher();
    zone thread enemybasekillstreakwatcher();
  }

  thread setupvisuals(level.axiszone[0]);
  level.zones[level.zones.size] = level.axiszone[0];
}

function setupvisuals(zone) {
  assert(isDefined(zone));
  visuals = [];
  visuals[0] = zone;

  if(isDefined(zone.target)) {
    othervisuals = getEntArray(zone.target, #targetname);

    for(j = 0; j < othervisuals.size; j++) {
      visuals[visuals.size] = othervisuals[j];
    }
  }

  visuals = mappatchborders(visuals, zone.target);
  zone.visuals = visuals;
}

function mappatchborders(visuals, targetname) {
  if(level.mapname == "mp_parkour" && targetname == "front_vis_axis") {
    ent1 = spawn("script_origin", (-1088, -1504, 136));
    ent1.angles = (0, 180, 0);
    ent1.targetname = targetname;
    visuals[visuals.size] = ent1;
    ent2 = spawn("script_origin", (-1088, -1440, 136));
    ent2.angles = (0, 180, 0);
    ent1.targetname = targetname;
    visuals[visuals.size] = ent2;
  }

  return visuals;
}

function friendlybasewatcher() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  while(true) {
    self waittill(#"trigger", player);

    if(!isPlayer(player)) {
      continue;
    }

    if(player.team != self.team) {
      continue;
    }

    if(player.infriendlybase) {
      continue;
    }

    player thread friendlybasetriggerwatcher(self);
  }
}

function friendlybasetriggerwatcher(trigger) {
  self notify(#"hash_79d59bf504382ff6");
  self endon(#"hash_79d59bf504382ff6");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(game["switchedsides"]) {
    if(self.team == "allies") {
      triggers = level.axiszone;
    } else {
      triggers = level.allieszone;
    }
  } else if(self.team == "allies") {
    triggers = level.allieszone;
  } else {
    triggers = level.axiszone;
  }

  while(true) {
    self.infriendlybase = 0;

    foreach(trigger in triggers) {
      if(self istouching(trigger)) {
        self.infriendlybase = 1;
        break;
      }
    }

    if(!self.infriendlybase) {
      if(self.spawnprotection) {
        common::function_6b65663570bf5d41();
      }

      break;
    }

    waitframe();
  }
}

function enemybasewatcher() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"trigger", player);

    if(player.team == self.team) {
      continue;
    }

    if(isalive(player) && isDefined(player.sessionstate) && player.sessionstate != "spectator" || playercontrolledstreak(player)) {
      player.inenemybase = 1;
      player thread enemybasetriggerwatcher(self);
    }
  }
}

function enemybasetriggerwatcher(trigger) {
  self endon(#"death");
  level endon(#"game_ended");

  if(self.useoutline) {
    return;
  }

  while(true) {
    if(isDefined(self) && self istouching(trigger)) {
      if(!self.useoutline) {
        thread enableenemybaseoutline();
      }
    } else {
      self.useoutline = 0;
      self.inenemybase = 0;
      thread disableenemybaseoutline();
      break;
    }

    waitframe();
  }
}

function enableenemybaseoutline() {
  self.useoutline = 1;
  self.outlinetime = gettime();
  self.outlineid = outline::outlineenableforteam(self, team_utility::getotherteam(self.team), "outline_nodepth_orange", "perk");

  if(!isbot(self)) {
    if(isPlayer(self)) {
      outline::_hudoutlineviewmodelenable("outline_nodepth_orange", 0);
    }
  }
}

function disableenemybaseoutline() {
  self.useoutline = 0;
  outline::outlinedisable(self.outlineid, self);
  self.outlineid = undefined;

  if(!isbot(self) && isPlayer(self)) {
    outline::_hudoutlineviewmodeldisable();
  }
}

function enemybasekillstreakwatcher() {
  level endon(#"game_ended");

  while(true) {
    if(level.turrets.size > 0) {
      foreach(turret in level.turrets) {
        handleoutlinesforstreaks(turret);
      }
    }

    wait 0.1;
  }
}

function handleoutlinesforstreaks(streak) {
  if(streak.owner.team == self.team) {
    return;
  }

  if(streak istouching(self)) {
    if(!isDefined(streak.outlineid)) {
      streak.outlineid = outline::outlineenableforteam(streak, self.team, "outline_nodepth_orange", "lowest");
    }

    return;
  }

  if(isDefined(streak.outlineid)) {
    outline::outlinedisable(streak.outlineid, streak);
    streak.outlineid = undefined;
  }
}

function playercontrolledstreak(player) {
  if(isDefined(player.streakname)) {
    return false;
  }

  return false;
}

function showbaseeffecttoplayer(player) {
  zoneteam = self.team;
  effect = undefined;
  var_abba105b81f7f91 = player.team;

  if(!isDefined(var_abba105b81f7f91)) {
    var_abba105b81f7f91 = "allies";
  }

  iscodcaster = player iscodcaster();

  if(iscodcaster) {
    var_abba105b81f7f91 = player getcodcasterteam();
  } else if(var_abba105b81f7f91 == "spectator") {
    var_abba105b81f7f91 = "allies";
  }

  friendlyfx = level.basefxid["friendly"];
  enemyfx = level.basefxid["enemy"];

  if(var_abba105b81f7f91 == zoneteam) {
    showfxarray(self._baseeffectfriendly, player);
    hidefxarray(self._baseeffectenemy, player);
    return;
  }

  showfxarray(self._baseeffectenemy, player);
  hidefxarray(self._baseeffectfriendly, player);
}

function showfxarray(array, player) {
  for(i = 0; i < array.size; i++) {
    array[i] showtoplayer(player);
  }
}

function hidefxarray(array, player) {
  for(i = 0; i < array.size; i++) {
    array[i] hidefromplayer(player);
  }
}

function spawnfxarray() {
  self._baseeffectfriendly = [];
  self._baseeffectenemy = [];

  for(i = 1; i < self.visuals.size; i++) {
    fxfwd = anglesToForward(self.visuals[i].angles);
    self._baseeffectfriendly[self._baseeffectfriendly.size] = spawnfx(level.basefxid["friendly"], self.visuals[i].origin, fxfwd);
    self._baseeffectfriendly[self._baseeffectfriendly.size - 1] setfxkilldefondelete();
    triggerfx(self._baseeffectfriendly[self._baseeffectfriendly.size - 1]);
  }

  for(i = 1; i < self.visuals.size; i++) {
    fxfwd = anglesToForward(self.visuals[i].angles);
    self._baseeffectenemy[self._baseeffectenemy.size] = spawnfx(level.basefxid["enemy"], self.visuals[i].origin, fxfwd);
    self._baseeffectenemy[self._baseeffectenemy.size - 1] setfxkilldefondelete();
    triggerfx(self._baseeffectenemy[self._baseeffectenemy.size - 1]);
  }
}

function base_setupvfx() {
  level.basefxid["friendly"] = loadfxasset("vfx_core_mp_front_border_cyan");
  level.basefxid["enemy"] = loadfxasset("vfx_core_mp_front_border_orng");
}

function spawnzonefx() {
  waitframe();

  foreach(zone in level.zones) {
    zone spawnfxarray();
  }
}

function onplayerconnect(player) {
  foreach(zone in level.zones) {
    zone showbaseeffecttoplayer(player);
  }
}

function setupbaseareabrushes() {
  var_2a97396288057297 = getbasearray("front_zone_visual_allies_contest");
  var_d97a9dfee765e986 = getbasearray("front_zone_visual_axis_contest");
  var_7e1f588704776b59 = getbasearray("front_zone_visual_allies_friend");
  var_74a08a79ed524148 = getbasearray("front_zone_visual_axis_friend");
  var_6d7782697dcaf0cc = getbasearray("front_zone_visual_allies_enemy");
  var_8a837e89a3f1179d = getbasearray("front_zone_visual_axis_enemy");
  hidebasebrushes(var_2a97396288057297);
  hidebasebrushes(var_d97a9dfee765e986);
  hidebasebrushes(var_7e1f588704776b59);
  hidebasebrushes(var_74a08a79ed524148);
  hidebasebrushes(var_6d7782697dcaf0cc);
  hidebasebrushes(var_8a837e89a3f1179d);
}

function hidebasebrushes(brush) {
  if(isDefined(brush)) {
    for(index = 0; index < brush.size; index++) {
      brush[index] hide();
    }
  }
}

function getbasearray(targetname) {
  zones = getEntArray(targetname, #targetname);

  if(!isDefined(zones) || zones.size == 0) {
    return;
  }

  return zones;
}

function function_c3aa60069c286a46() {
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_46a6b424af6acbc2") != 0) {
      gamescore::giveteamscoreforobjective("<dev string:x24>", getdvarint(@ "hash_46a6b424af6acbc2"), 0);
      break;
    } else if(getdvarint(@ "hash_86e14326e43c0115") != 0) {
      gamescore::giveteamscoreforobjective("<dev string:x2b>", getdvarint(@ "hash_86e14326e43c0115"), 0);
      break;
    }

    wait 1;
  }

  setdevdvar(@ "hash_46a6b424af6acbc2", 0);
  setdevdvar(@ "hash_86e14326e43c0115", 0);
  thread function_c3aa60069c286a46();
}

# /