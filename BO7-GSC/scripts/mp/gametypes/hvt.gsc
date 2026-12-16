/****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\hvt.gsc
****************************************/

#using script_11083f13727030d8;
#using script_194f8050b4a6d3a1;
#using script_26f5997b01261edd;
#using script_2b51dca51198db31;
#using script_2ca476d6cde2b048;
#using script_353e34c229ca1589;
#using script_37a945f9ae16cee7;
#using script_3c8ea7f78632414c;
#using script_49ad4836e54c2e6b;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_596b87215f1ff115;
#using script_7af4b8f37e520205;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\armor;
#using scripts\mp\damage;
#using scripts\mp\entityheadicons;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\gamescore;
#using scripts\mp\gametypes\common;
#using scripts\mp\globallogic;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\spawnlogic;

#namespace hvt;

function main() {
  if(getDvar(@ "g_mapname") == "mp_background") {
    return;
  }

  globallogic::init();
  globallogic::setupcallbacks();
  allowed[0] = game_utility::getgametype();
  gameobjects::main(allowed);
  setDvar(@ "scr_br_plate_carrier_start_level", 3);
  level.armoronweaponswitchlongpress = 1;
  level.initializematchrules = &initializematchrules;
  [[level.initializematchrules]]();
  level thread game_utility_mp::reinitializematchrulesonmigration();
  updategametypedvars();
  callback::add(#"player_disconnect", &onplayerdisconnect);
  callback::add(#"player_spawned", &onplayerspawned);
  callback::add(#"player_death", &onplayerkilled);
  callback::add(#"hash_8a9074faaf7b732f", &onplayerrevived);
  callback::add(#"player_damaged", &onplayerdamaged);
  callback::add(#"hash_5e4c0033a7bbd7f", &function_548f63b6a329f695);
  level.teambased = 1;
  level.onstartgametype = &onstartgametype;
  level.getspawnpoint = &getspawnpoint;
  level.modelaststandallowed = &modelaststandallowed;
  level.modeonlaststandfunc = &function_125c804510c1599;
  level.modeonexitlaststandfunc = &function_4350f41bc6c5eb39;
  level.var_40d8cae54a6dee6a = &function_43b1290eb3e89c2c;
  level.var_c4a835bb7120c6a0 = &function_1e88dd003e88d764;
  level.gamemodemaydropweapon = &function_a229e03864cfe8d6;
  level.var_89173a04bb110bf3 = &function_7a93eb5505da6cac;
  level.var_4c0febb86a7c172e = &function_cb7f21eed6db2300;
  level.disablebuddyspawn = 1;
  level.var_65b5e8139a5aee5b = [];
  level.var_65b5e8139a5aee5b["allies"] = 0;
  level.var_65b5e8139a5aee5b["axis"] = 0;
  level.var_55bbdddfcf3fe14c = 1;
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
  level.var_3e1f75796cb3a708 = getmatchrulesdata("hvtData", "hvtSpawnArmorPlates");
  level.hvtspawnarmor = getmatchrulesdata("hvtData", "hvtSpawnArmor");
}

function updategametypedvars() {
  common::updatecommongametypedvars();
  level.hvtnumhvtperteam = getmatchrulesdata("bountyData", "hvtsPerTeam") ?? dvars::dvarintvalue("hvtNumHVTPerTeam", 1, 1, 7);
  level.hvtpointsperhvtkilled = getmatchrulesdata("bountyData", "pointsPerHVTKill") ?? dvars::dvarintvalue("hvtPointsPerHVTKilled", 5, 0, 15);
  level.hvtpointsperkillashvt = getmatchrulesdata("hvtData", "hvtPointsPerKillAsHVT") ?? dvars::dvarintvalue("hvtPointsPerKillAsHVT", 3, 0, 15);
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
    game_utility_mp::setobjectivetext(entry, &"objectives/hvt");

    if(level.splitscreen) {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/hvt");
    } else {
      game_utility_mp::setobjectivescoretext(entry, &"hash_57495d6d125585fa");
    }

    game_utility_mp::setobjectivehinttext(entry, &"hash_56c216ec0fca58d1");
  }

  initspawns();
  setomnvar("allies_hvt_last_stand", 0);
  setomnvar("axis_hvt_last_stand", 0);
}

function initspawns() {
  spawnlogic::function_6dbabb72223a4bca();
  spawnlogic::setactivespawnlogic(#"default");
  spawnkey = spawnlogic::function_d5c160a4110b573e();

  if(spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
    spawnlogic::function_3cdbb94b81729d5f(spawnkey);
  } else {
    spawnlogic::function_9bd2654564d3372d(#"start", #"start_attackers", "mp_tdm_spawn_allies_start", game["attackers"]);
    spawnlogic::function_9bd2654564d3372d(#"start", #"start_defenders", "mp_tdm_spawn_axis_start", game["defenders"]);
    spawnlogic::function_17e08e497a9b4136(#"primary", #"primary", "mp_tdm_spawn");
    spawnlogic::function_17e08e497a9b4136(#"fallback", #"fallback", "mp_tdm_spawn_secondary", 1);
  }

  spawnlogic::finalizemap();
}

function getspawnpoint() {
  return spawnlogic::function_3f9d5fcfb93d4190(self);
}

function private function_bba0f405c611038e() {
  self notify(#"hash_9289ae978d92a720");
  self endon(#"hash_9289ae978d92a720");
  self endon(#"disconnect");
  wait 3;

  if(isDefined(self)) {
    self.var_9bae56234ac6f96a = undefined;
  }
}

function onplayerdamaged(data) {
  victim = data.victim;
  attacker = data.eattacker;

  if(victim != attacker) {
    if(victim.ishvt) {
      if(player::isinlaststand(victim)) {
        attacker.var_9bae56234ac6f96a = 1;
        attacker thread function_bba0f405c611038e();
      } else {
        cooldown = 20000;

        if(!victim.var_4ff8306fab04a552) {
          cooldown = 0;
        }

        excludelist = [data.victim];
        dialog::statusdialog("hvt_damaged_friendly", victim.team, undefined, excludelist, undefined, cooldown);
      }

      victim.var_4ff8306fab04a552 = 1;
    }
  }
}

function onplayerkilled(deathdata) {
  victim = deathdata.victim;
  einflictor = deathdata.inflictor;
  attacker = deathdata.attacker;
  smeansofdeath = deathdata.meansofdeath;
  objweapon = deathdata.objweapon;
  iskillstreakweapon = deathdata.iskillstreakweapon;
  issuicide = victim damage::issuicide(einflictor, attacker, smeansofdeath, objweapon);

  if(issuicide) {
    victim.var_46f90c843fe2dd22 = 1;
  }

  if(level.friendlyfire) {
    if(attacker != victim && attacker.team == victim.team) {
      return;
    }
  }

  if(victim.ishvt) {
    victim function_eac57ae34f36f457(attacker, iskillstreakweapon);
  } else if(attacker.ishvt) {
    attacker points::doscoreevent(#"hvt_kill_as");

    if(attacker.killcountthislife == 5) {
      attacker thread points::doscoreevent(#"hash_ddb446a223d7d8c7");
    }

    teamscore = iskillstreakweapon ? 1 : level.hvtpointsperkillashvt;
    gamescore::giveteamscoreforobjective(attacker.team, teamscore);
    totalpoints = attacker getclientomnvar("ui_hvt_earned_points") + teamscore;
    attacker setclientomnvar("ui_hvt_earned_points", totalpoints);

    if(isDefined(victim.attackers)) {
      foreach(player in victim.attackers) {
        if(player == attacker || player == victim) {
          continue;
        }

        player points::doscoreevent(#"hvt_kill_assist");
      }
    }
  } else if(!issuicide) {
    gamescore::giveteamscoreforobjective(attacker.team, 1);

    foreach(player in teams::getteamdata(attacker.team, "players")) {
      if(!player.ishvt) {
        continue;
      }

      if(utility::function_92fc197c20834b39(player, attacker.origin, 394)) {
        attacker thread points::doscoreevent(#"hash_6024b517dee12974");
        attacker stats::setextrascore2(attacker.pers["extrascore2"] + 1, "hvtDefends");
      }
    }
  }

  if(!(attacker.ishvt || issuicide) && victim.var_9bae56234ac6f96a && function_a8daead954baed9a(attacker.team) > 0) {
    victim.var_9bae56234ac6f96a = undefined;
    attacker thread points::doscoreevent(#"saved_hvt");
  }
}

function function_548f63b6a329f695(deathdata) {
  if(deathdata.victim.ishvt && deathdata.victim != deathdata.attacker) {
    deathdata.attacker thread points::doscoreevent(#"hvt_kill");
  }
}

function function_1e88dd003e88d764(deathdata) {
  if(deathdata.victim.ishvt) {
    deathdata.attacker thread points::doscoreevent(#"killed_hvt");
    return true;
  }

  return false;
}

function function_eac57ae34f36f457(attacker, iskillstreakweapon) {
  enemyteam = team_utility::getotherteam(self.team);
  namespace_26d230c726563961::function_e319dc8e16c85fcb(#"hvt_ally_killed", teams::getteamdata(self.team, "players"));
  namespace_26d230c726563961::function_e319dc8e16c85fcb(#"hvt_enemy_killed", teams::getteamdata(enemyteam, "players"));
  excludelist = [self];
  dialog::statusdialog("hvt_friendly_eliminated", self.team, undefined, excludelist);
  dialog::statusdialog("hvt_enemy_eliminated", enemyteam);

  if(player_utility::playersareenemies(self, attacker)) {
    if(isDefined(self.attackers)) {
      foreach(player in self.attackers) {
        if(player == attacker || !player_utility::playersareenemies(player, self)) {
          continue;
        }

        player thread points::doscoreevent(#"hash_fd3eb0cb2e45667e");
      }
    }

    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(attacker))) {
      if(isDefined(attacker.leaderboarddata["hvtKills"])) {
        attacker.leaderboarddata["hvtKills"] = attacker.leaderboarddata["hvtKills"] + 1;
      }

      if(isDefined(level.leaderboardfunc["hvtKills"])) {
        [[level.leaderboardfunc["hvtKills"]]](attacker, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:x24>");

      if(isDefined(attacker.pers["hvtKills"])) {
        attacker.pers["hvtKills"] = attacker.pers["hvtKills"] + 1;
      }
    }

    attacker stats::setextrascore0(attacker.pers["extrascore0"] + 1, "hvtKills");
    attacker hud_message::showsplash("hvt_player_killed", level.hvtpointsperhvtkilled);
  }

  if(self === attacker && player::isinlaststand(self)) {
    if(isDefined(self.laststandattacker)) {
      self.laststandattacker thread points::doscoreevent(#"hvt_kill");
    }
  }

  teamscore = iskillstreakweapon ? 1 : level.hvtpointsperhvtkilled;
  gamescore::giveteamscoreforobjective(enemyteam, teamscore);
  totalpoints = attacker getclientomnvar("ui_hvt_earned_points") + teamscore;
  attacker setclientomnvar("ui_hvt_earned_points", totalpoints);
  function_eea91a2207ea89d7();
  self.var_46f90c843fe2dd22 = 1;
}

function ontimelimit() {
  winner = gamescore::gethighestscoringteam();
  thread gamelogic_mp::endgame(winner, game["end_reason"]["time_limit_reached"]);
}

function onplayerspawned(spawndata) {
  println("<dev string:x4a>" + self.name + "<dev string:x60>" + self.origin);

  foreach(p in teams::getteamdata(self.team, "players")) {
    if(p != self && isDefined(p.objidnumfriend)) {
      objective_addclienttomask(p.objidnumfriend, self);
    }
  }

  if(function_9d547a1dfca94392(self.team)) {
    if(self.var_46f90c843fe2dd22) {
      self.var_46f90c843fe2dd22 = undefined;
      return;
    }

    thread becomehvt();
  }
}

function onplayerdisconnect(params) {
  if(self.ishvt) {
    function_eea91a2207ea89d7(1);
  }
}

function modelaststandallowed(einflictor, attacker, idamage, smeansofdeath, objweapon, vdir, shitloc, psoffsettime, deathanimduration) {
  if(self.ishvt) {
    return 1;
  } else if(player::function_73fe5f51164eb3ca(self)) {
    if(damage_utility::isheadshot(shitloc, smeansofdeath, attacker)) {
      return player::function_77ae038c7dbd566("headshot");
    } else if(smeansofdeath == "MOD_FIRE") {
      return player::function_77ae038c7dbd566("fire");
    } else if(smeansofdeath == "MOD_MELEE") {
      return player::function_77ae038c7dbd566("melee");
    } else if(isexplosivedamagemod(smeansofdeath)) {
      return player::function_77ae038c7dbd566("explosive");
    } else if(attacker.classname == "trigger_hurt" || attacker.classname == "worldspawn") {
      return player::function_77ae038c7dbd566("world");
    }

    return 1;
  }

  return 0;
}

function function_125c804510c1599() {
  if(self.ishvt) {
    if(self.team == "allies") {
      setomnvar("allies_hvt_last_stand", 1);
    } else {
      setomnvar("axis_hvt_last_stand", 1);
    }

    function_756bfbda6a656ee2(self.objidnumfriend, level.gametypebundle.reviveicon ?? "ui_icon_waypoint_revive", &"mp_ingame_only/obj_revive");
    namespace_26d230c726563961::function_e319dc8e16c85fcb(#"hvt_ally_downed", teams::getteamdata(self.team, "players"));
    function_756bfbda6a656ee2(self.objidnumenemy, "ui_icon_waypoint_finish", &"mp_ingame_only/obj_finish");
    enemyteam = team_utility::getotherteam(self.team);
    namespace_26d230c726563961::function_e319dc8e16c85fcb(#"hvt_enemy_downed", teams::getteamdata(enemyteam, "players"));

    if(player_utility::playersareenemies(self.laststandattacker, self)) {
      self.laststandattacker points::doscoreevent(#"hvt_downed");
    }

    weapons = self getweaponslistall();

    foreach(weapon in weapons) {
      if(weapon == self.laststandweaponobj) {
        self.var_348359045a2cf8e1 = 1;
        self.var_e9ac74bd4b622ff2 = self getammocount(weapon);
        self givestartammo(weapon);
        break;
      }
    }
  }
}

function function_4350f41bc6c5eb39(revived) {
  if(self.ishvt) {
    if(revived) {
      if(self.team == "allies") {
        setomnvar("allies_hvt_last_stand", 0);
      } else {
        setomnvar("axis_hvt_last_stand", 0);
      }

      function_756bfbda6a656ee2(self.objidnumenemy, level.gametypebundle.enemyteamstatusicon ?? "ui_icon_waypoint_kill", &"mp_ingame_only/obj_kill_caps");
      function_756bfbda6a656ee2(self.objidnumfriend, level.gametypebundle.var_ad8ba24e5f2e3d2b ?? "ui_icon_waypoint_defend", &"mp_ingame_only/obj_protect");

      if(isDefined(self.var_60ba802d319828fc) && self.var_60ba802d319828fc != self) {
        self.var_60ba802d319828fc points::doscoreevent(#"hvt_revive");
      }

      level thread hud_util::teamplayercardsplash("callout_hvt_revived", self);

      if(self.var_348359045a2cf8e1) {
        self setweaponammoclip(self.laststandweaponobj, self.var_e9ac74bd4b622ff2);
      }

      self.var_348359045a2cf8e1 = undefined;
      self.var_e9ac74bd4b622ff2 = undefined;
    }
  }

  self.var_60ba802d319828fc = undefined;
}

function onplayerrevived(params) {
  self.var_60ba802d319828fc = params.reviver;
}

function function_43b1290eb3e89c2c() {
  return level.var_3e1f75796cb3a708;
}

function function_a229e03864cfe8d6(objweapon) {
  if(self.ishvt) {
    return false;
  }

  return true;
}

function function_a8daead954baed9a(team) {
  hvtcount = 0;

  foreach(player in teams::getteamdata(team, "players")) {
    if(player.ishvt) {
      hvtcount++;
    }
  }

  assert(hvtcount <= level.hvtnumhvtperteam, hvtcount + "<dev string:x6d>" + level.hvtnumhvtperteam);
  return hvtcount;
}

function function_9d547a1dfca94392(team) {
  if(level.var_65b5e8139a5aee5b[team]) {
    return false;
  }

  return function_a8daead954baed9a(team) < level.hvtnumhvtperteam;
}

function function_29fd6d83fa2b514c() {
  setomnvar("ui_" + self.team + "_hvt_count", function_a8daead954baed9a(self.team));
  enemyteam = team_utility::getotherteam(self.team);
  setomnvar("ui_" + enemyteam + "_hvt_count", function_a8daead954baed9a(enemyteam));
}

function function_cb7f21eed6db2300(omnvar, squadindex, omnvarvalue) {
  self setclientomnvar(omnvar + "0", omnvarvalue);
}

function function_7a93eb5505da6cac(player) {
  if(player.ishvt) {
    spawnarmor = level.hvtspawnarmor ?? 250;
    return [spawnarmor, level.var_3e1f75796cb3a708];
  }

  return [0, 0];
}

function becomehvt() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self.ishvt = 1;
  self.var_4ff8306fab04a552 = 0;
  self.game_extrainfo |= 4194304;
  function_9081a6d16387a17e();
  self setclientomnvar("ui_hvt_status", 1);
  function_e807f48f07ea1059();
  spawnarmor = level.hvtspawnarmor ?? 250;
  armor::initarmor();
  armor::givestartingarmor();
  self.spawnarmor = spawnarmor;
  thread function_bee4bba418d17ebe();
  player::showminimap();

  if(flags::gameflag("prematch_done")) {
    enemyteam = team_utility::getotherteam(self.team);
    excludelist = [self];
    namespace_26d230c726563961::function_e319dc8e16c85fcb(#"hvt_ally_spawned", teams::getteamdata(self.team, "players"), self);
    namespace_26d230c726563961::function_e319dc8e16c85fcb(#"hvt_enemy_spawned", teams::getteamdata(enemyteam, "players"));
    dialog::statusdialog("hvt_new_friendly", self.team, "hvtUpdate", excludelist);
    dialog::statusdialog("hvt_new_enemy", enemyteam, "hvtUpdate");
  }

  flags::gameflagwait("prematch_done");

  if(!isDefined(self)) {
    return;
  }

  thread function_bdc252c9b426ac02();
  setomnvar("ui_" + self.team + "_current_hvt", self getplayerclientnum());
  self setclientomnvar("ui_hvt_earned_points", 0);
  flags::gameflagwait("intro_boost_vo_done");

  if(!isDefined(self)) {
    return;
  }

  hud_message::showsplash("hvt_player_selected");
  thread dialog::leaderdialogonplayer("hvt_self", "hvtUpdate");
  function_29fd6d83fa2b514c();
}

function function_e807f48f07ea1059() {
  self.var_caab516ab542223 = outline::function_a60f67cb8f5b4ca5(self, "outlinefill_friendly_hvt", #"level_script");
  self.friendlyoutlineid = outline::outlineenableforteam(self, self.team, "outlinefill_friendly_hvt", "level_script", undefined, 1);
  self.var_e82835bccfbadc6d = outline::outlineenableforteam(self, team_utility::getotherteam(self.team), "outlinefill_enemy_hvt", "level_script", undefined, 1);
}

function function_eea91a2207ea89d7(var_f32c571cfb4d0848) {
  self.ishvt = undefined;
  self.spawnarmor = undefined;
  self.var_4ff8306fab04a552 = undefined;
  self.var_7572d500b8e84be1 = undefined;
  self.game_extrainfo &= ~4194304;
  function_6449da49b0aa7f2f();
  self setclientomnvar("ui_hvt_status", 0);
  self setclientomnvar("ui_hvt_earned_points", 0);
  outline::outlinedisable(self.friendlyoutlineid, self);
  outline::outlinedisable(self.var_e82835bccfbadc6d, self);

  if(!var_f32c571cfb4d0848) {
    outline::function_415935581857e2e(self.var_caab516ab542223, self);
    self.var_caab516ab542223 = undefined;
  }

  self.skipuavupdate = undefined;

  if(!level.minimaponbydefault) {
    player::hideminimap();
  }

  level thread function_f298575a0f142616(self.team);
  level thread function_10cf67f5f43e7654(self.team);
  function_29fd6d83fa2b514c();
}

function function_f298575a0f142616(str_team) {
  waitframe();
  setomnvar("ui_" + str_team + "_current_hvt", -1);
}

function function_10cf67f5f43e7654(str_team) {
  level.var_65b5e8139a5aee5b[str_team] = 1;
  delay = 5;

  delay = getdvarint(@ "hash_d6f1ae7da2a80d3", delay);

  wait delay;
  level.var_65b5e8139a5aee5b[str_team] = 0;
}

function function_bee4bba418d17ebe() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  while(self.ishvt) {
    level waittill(#"uav_update");
    uav::function_2701d7fa650db090();
  }
}

function function_bdc252c9b426ac02() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  flags::gameflagwait("prematch_done");
  var_834a7e601b84a325 = 5;
  self.var_7572d500b8e84be1 = 0;
  var_9649ff786cade20d = 60;
  self.var_ec5feaee3ca62548 = 0;

  while(isDefined(self) && isDefined(self.ishvt)) {
    if(self.var_ec5feaee3ca62548 == var_9649ff786cade20d) {
      thread points::doscoreevent(#"hvt_survival");
    }

    self.var_ec5feaee3ca62548++;

    if(self.var_7572d500b8e84be1 >= var_834a7e601b84a325) {
      self.var_7572d500b8e84be1 = 0;
      points::doscoreevent(#"hvt_survival_bonus");
    } else {
      self.var_7572d500b8e84be1++;
    }

    stats::setextrascore1(self.pers["extrascore1"] + 1, "hvtSurvives");
    wait 1;
  }
}

function function_9081a6d16387a17e() {
  self.curorigin = self.origin;
  self.offset3d = (0, 0, 14);

  if(isDefined(self.headiconid)) {
    entityheadicons::setheadicon_deleteicon(self.headiconid);
    self.headiconid = undefined;
  }

  self.objidnumfriend = objidpoolmanager::requestobjectiveid(1);
  function_8960afb748158ae6(self.objidnumfriend, &"mp_ingame_only/obj_protect", level.gametypebundle.var_ad8ba24e5f2e3d2b ?? "ui_icon_waypoint_defend");
  objective_removeallfrommask(self.objidnumfriend);

  foreach(p in teams::getteamdata(self.team, "players")) {
    if(p != self) {
      objective_addclienttomask(self.objidnumfriend, p);
    }
  }

  objective_showtoplayersinmask(self.objidnumfriend);
  self.objidnumenemy = objidpoolmanager::requestobjectiveid(1);
  function_8960afb748158ae6(self.objidnumenemy, &"mp_ingame_only/obj_kill_caps", level.gametypebundle.enemyteamstatusicon ?? "ui_icon_waypoint_kill");
  objidpoolmanager::objective_teammask_single(self.objidnumenemy, team_utility::getotherteam(self.team));

  if(self.team == "allies") {
    setomnvar("allies_hvt_last_stand", 0);
  } else {
    setomnvar("axis_hvt_last_stand", 0);
  }

  thread function_7d136a357d717ec3();
}

function function_756bfbda6a656ee2(objid, objicon, objlabel) {
  objective_icon(objid, objicon);
  objective_setlabel(objid, objlabel);
}

function function_8960afb748158ae6(objid, objlabel, objicon) {
  objective_setbackground(objid, 0);
  objective_setzoffset(objid, 30);
  objective_position(objid, self getEye() + self.offset3d);
  objective_state(objid, "current");
  objective_setplayintro(objid, 0);
  objective_setownerteam(objid, self.team);
  function_756bfbda6a656ee2(objid, objicon, objlabel);
}

function function_7d136a357d717ec3() {
  self notify(#"hash_67e154838573dde8");
  self endon(#"hash_67e154838573dde8");
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!isDefined(level.objpingdelay)) {
    level.objpingdelay = 1.5;
  }

  var_82bb5d9e3a1bdcee = level.objpingdelay * 1000;
  previousupdatetime = gettime();

  while(isDefined(self.objidnumfriend)) {
    if(!utility::isusingremote()) {
      objpos = self getEye() + self.offset3d;
      objidpoolmanager::update_objective_position(self.objidnumfriend, objpos);
      objective_ping(self.objidnumfriend);
      currtime = gettime();

      if(currtime - previousupdatetime >= var_82bb5d9e3a1bdcee) {
        objidpoolmanager::update_objective_position(self.objidnumenemy, objpos);
        objective_ping(self.objidnumenemy);
        previousupdatetime = currtime;
      }
    }

    waitframe();
  }
}

function function_6449da49b0aa7f2f() {
  if(isDefined(self.objidnumfriend)) {
    objidpoolmanager::returnobjectiveid(self.objidnumfriend);
    objidpoolmanager::returnobjectiveid(self.objidnumenemy);
    self.objidnumfriend = undefined;
    self.objidnumenemy = undefined;
  }
}