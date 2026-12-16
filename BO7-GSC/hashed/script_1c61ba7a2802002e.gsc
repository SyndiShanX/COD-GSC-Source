/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1c61ba7a2802002e.gsc
**********************************************/

#using script_11083f13727030d8;
#using script_194f8050b4a6d3a1;
#using script_2b51dca51198db31;
#using script_2bf5529af94c9a0;
#using script_2ca476d6cde2b048;
#using script_353e34c229ca1589;
#using script_3c8ea7f78632414c;
#using script_49ad4836e54c2e6b;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_56e2519a4d33f9a2;
#using script_596b87215f1ff115;
#using script_629fd7d4479d556d;
#using script_6549c4611bbb9960;
#using script_734dce84c468439b;
#using script_7af4b8f37e520205;
#using script_7b1e082b2533e255;
#using script_df8c162c8d4de02;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\challenges;
#using scripts\mp\class;
#using scripts\mp\codcaster_utils;
#using scripts\mp\codcasterclientmatchdata;
#using scripts\mp\emp_debuff;
#using scripts\mp\events;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\gamescore;
#using scripts\mp\gametypes\common;
#using scripts\mp\gametypes\hq;
#using scripts\mp\globallogic;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\outofbounds;
#using scripts\mp\playerlogic;
#using scripts\mp\spawnlogic;
#using scripts\mp\telemetry_mp;

#namespace sabattack;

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
  callback::add(#"player_spawned", &onspawnplayer);
  level.teambased = 1;
  level.onstartgametype = &onstartgametype;
  level.onplayerconnect = &onplayerconnect;
  level.onplayerdisconnect = &onplayerdisconnect;
  level.getspawnpoint = &getspawnpoint;
  level.onsuicidedeath = &onsuicidedeath;
  level.onnormaldeath = &onnormaldeath;
  level.var_b1c69282cd1f88ba = &function_b1c69282cd1f88ba;
  level.var_40cd999d911308e0 = &function_8d961c2c2caf232c;
  level.onrespawndelay = &getrespawndelay;
  level.modeonspawnplayer = &onspawnplayer;
  level.ontimelimit = &ontimelimit;
  level.onmaprestart = &function_e1ec3bde9690deed;
  level.var_9daab46fe497e39f = &function_6bb7ffffe1138817;
  level.nextroundisfinalround = &nextroundisfinalround;
  level.nextroundismatchpoint = &nextroundismatchpoint;
  level.wingamebytype = "teamScores";
  level.var_b73df0cb33f1c7f1 = 1;
  level.var_71e380fabc40f094 = 1;
  level.var_2c3e193d00dbfcea = "switching_sides";
  level callback::add(#"hash_dddba5a09a399291", &function_21396bf10feb0abc);
  level callback::add(#"killstreak_finish_use", &function_27227e27fae8f0c4);
  level._effect["vfx_sat_sabotage_carry_vm"] = loadfxasset("vfx_sat_sabotage_carry_vm");
  level._effect["vfx_sat_sabotage_carry_wm"] = loadfxasset("vfx_sat_sabotage_carry_wm");

  if(game_utility_mp::matchmakinggame()) {
    level.shouldgamelobbyremainintact = &shouldgamelobbyremainintact;
  }

  callback::add(#"hash_244314ef9125e636", &function_8314535b81f548e);
  utility::registersharedfunc(#"gametype", #"hash_c0713b1d38d78d84", &function_3b47de6ef763f89);
  level function_64313f41694d6fca();
  level thread function_9c86bfe89aa6579a();
  level thread function_7c6e4d2f6c576b01();
}

function private function_3b47de6ef763f89(player) {
  if(player == level.flagcarrier) {
    level.flagstate = "dropped";
    level notify(#"flag_state_changed");
    player notify(#"flag_state_changed");
  }
}

function private function_8314535b81f548e(deathdata) {
  victim = deathdata.victim;
  attacker = deathdata.attacker;

  if(!victim.oob) {
    function_c99930779b5eece4(victim, attacker);
  }

  if(victim == level.flagcarrier && level.var_dd42bed3367cf763) {
    level ontimelimit();
  }

  if(level.var_dbeaf99627787f48) {
    var_c252f9bfd9ae6a57 = teams::getteamdata(victim.team, "aliveCount");

    if(var_c252f9bfd9ae6a57 == 0) {
      winner = team_utility::getotherteam(victim.team);
      gamescore::giveteamscoreforobjective(winner, 1, 0, undefined, 1);
      function_b030ab0585296a45(game["end_reason"]["mp_faction_eliminated"], winner);
      return;
    }

    if(var_c252f9bfd9ae6a57 == 1) {
      victim function_8b7542f14387535c();
    }
  }
}

function private function_34601cc809766808() {
  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
    if(isDefined(self.leaderboarddata["sabattack_obj_kill_count"])) {
      self.leaderboarddata["sabattack_obj_kill_count"] = self.leaderboarddata["sabattack_obj_kill_count"] + 1;
    }

    if(isDefined(level.leaderboardfunc["sabattack_obj_kill_count"])) {
      [[level.leaderboardfunc["sabattack_obj_kill_count"]]](self, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:x24>");

    if(isDefined(self.pers["sabattack_obj_kill_count"])) {
      self.pers["sabattack_obj_kill_count"] = self.pers["sabattack_obj_kill_count"] + 1;
    }
  }

  stats::setextrascore1(self.pers["sabattack_obj_kill_count"]);
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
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
    level.var_c1ac9852af29ae0 = 1;
    level.var_dd42bed3367cf763 = 0;

    if(level.allowSuddenDeath) {
      level thread function_3327783ff0ce3137();
    }

    function_5fccb9ced4bc291();
  }

  foreach(entry in level.teamnamelist) {
    game_utility_mp::setobjectivetext(entry, &"objectives/template");

    if(level.splitscreen) {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/template");
    } else {
      game_utility_mp::setobjectivescoretext(entry, &"hash_1ffc5eb0426f6ae4");
    }

    game_utility_mp::setobjectivehinttext(entry, &"hash_36076ec9adea0ac3");
  }

  if(isDefined(level.initspawnsoverridefunc)) {
    [[level.initspawnsoverridefunc]]();
  } else {
    initspawns();
  }

  level.roundkills[game["attackers"]] = 0;
  level.roundkills[game["defenders"]] = 0;
  self.var_7a8784dd3bfbf9a2 = 0;

  if(!game["sabattack_dlogs"]) {
    game["sabattack_dlogs"] = {};
    thread function_d239cda79ff15a4e();
  } else {
    game["sabattack_dlogs"].var_c8eddfcfab3ad0b0 = "neutral";
  }

  thread function_10ed552162ebaaef();
  thread function_299b18c42e582337();
  thread function_79f8f7423a17d1fd(-2);
  setomnvar("ui_allies_no_respawn", 0);
  setomnvar("ui_axis_no_respawn", 0);

  if(game_utility_mp::inovertime() || game_utility_mp::intimetobeat()) {
    setomnvar("ui_scorelimit", game_utility_mp::istimetobeatvalid() ? game["timeToBeatScore"] : 1);
    setomnvar("ui_show_time_to_beat", 1);
  }

  setomnvar("ui_sabattack_sudden_death", 1);
  setomnvar("ui_sabattack_sudden_death", 0);
}

function updategametypedvars() {
  common::updatecommongametypedvars();
  level.activeCarrierOvertime = getdvarint(@ "hash_550053e61167bc59", getmatchrulesdata("sabattackData", "activeCarrierOvertime"));
  level.activeCarrierExtraTime = getdvarint(@ "hash_800603bdcca090c", getmatchrulesdata("sabattackData", "activeCarrierExtraTime"));
  level.forceCarrierPistol = getdvarint(@ "hash_1beddd44ada96d12", getmatchrulesdata("sabattackData", "forceCarrierPistol"));
  level.pausemodetimer = getdvarint(@ "hash_2481d2fe07c1e737", getmatchrulesdata("kothData", "pauseTime"));
  level.overtime = getmatchrulesdata("sabattackData", "sabattackOvertime");
  level.var_94539d0656590c27 = getdvarint(@ "hash_54cfb12d4cf3ce13", 1);
  level.var_a87e29ac2a1a3444 = getdvarint(@ "hash_faaf665f9f72de3", 0);
  level.flagRandomizeOrder = getdvarint(@ "hash_59825d64bfd98ad4", getmatchrulesdata("sabattackData", "flagRandomizeOrder"));
  level.showFlagOnPlayer = getdvarint(@ "hash_c24535eafd821560", getmatchrulesdata("sabattackData", "showFlagOnPlayer"));
  level.flagRespawnType = getdvarint(@ "hash_291a04414d09327c", getmatchrulesdata("sabattackData", "flagRespawnType"));
  level.flagResetType = getdvarint(@ "hash_a6e9d8a36fb20f19", getmatchrulesdata("sabattackData", "flagResetType"));
  level.objpingdelay = getdvarfloat(@ "hash_804b58c9453cb329", getmatchrulesdata("sabattackData", "carrierPingDelay"));
  level.var_9846a3db6f6a3006 = getdvarint(@ "hash_964b135eab5a936e", getmatchrulesdata("sabattackData", "giveCarrierRadarPing"));
  level.flagRespawnTime = getmatchrulesdata("sabattackData", "flagRespawnTime");
  level.flagResetTime = getdvarint(@ "hash_b8ea19f65e38eb0e", getmatchrulesdata("sabattackData", "flagResetTime"));
  level.var_f957b56c9eb2da0e = min(getmatchrulesdata("sabattackData", "flagResetWarning"), level.flagResetTime);
  level.flagResetOOB = getdvarint(@ "hash_978ace87b1a39cbd", getmatchrulesdata("sabattackData", "flagResetOOB"));
  level.flagResetOOBPenaltyTime = getdvarint(@ "hash_fffc2f05f845962d", getmatchrulesdata("sabattackData", "flagResetOOBPenaltyTime"));
  level.allowCarrierVFX = getdvarint(@ "hash_672c631dc4d94888", getmatchrulesdata("sabattackData", "allowCarrierVFX"));
  level.allowCarrierOutlines = getdvarint(@ "hash_27bfee9553b2aa3", getmatchrulesdata("sabattackData", "allowCarrierOutlines"));
  level.var_5d262b8d4fdf6b84 = getmatchrulesdata("sabattackData", "captureScore");
  level.zoneHideOnNeutral = getdvarint(@ "hash_ec1ea17db7eeb803", getmatchrulesdata("sabattackData", "zoneHideOnNeutral"));
  level.zoneEMPEffect = getdvarint(@ "hash_4385cd79102762ad", getmatchrulesdata("sabattackData", "zoneEMPEffect"));
  level.zoneEMPScrambleIntensity = getdvarint(@ "hash_ac3d9f2a93f7bc1b", getmatchrulesdata("sabattackData", "zoneEMPScrambleIntensity"));
  level.zoneEMPDuration = getdvarfloat(@ "hash_2a34335aa6669e36", getmatchrulesdata("sabattackData", "zoneEMPDuration"));
  level.var_ed5e3594465c7efc = getmatchrulesdata("sabattackData", "zoneEMPRange");
  level.suddenDeathAUAV = getdvarint(@ "hash_9afa1470922b8db2", getmatchrulesdata("sabattackData", "suddenDeathAUAV"));
  level.allowSuddenDeath = getdvarint(@ "hash_f65d80372ec96654", getmatchrulesdata("sabattackData", "allowSuddenDeath"));
  level.suddenDeathScoreDiff = getdvarint(@ "hash_1d1bd7f7411db1bf", getmatchrulesdata("sabattackData", "suddenDeathScoreDiff"));
  level.var_28c129113dbf6ccf = getdvarint(@ "hash_3d17535767aa57dc", getmatchrulesdata("sabattackData", "allowTTB"));
  game_utility_mp::setovertimelimitdvar(getdvarint(@ "hash_dcdeda6c76be7214", getmatchrulesdata("sabattackData", "ttbTime")));
  level.var_16f41764c4fab65c = getdvarint(@ "hash_7fefb7158101b7d3", getmatchrulesdata("sabattackData", "ttbRoundCount"));
  level.var_dfca4b32020d8029 = getdvarint(@ "hash_d18154a452079555", getmatchrulesdata("sabattackData", "antiStall"));
  level.var_2f94f6cd8fbda1d7 = getdvarint(@ "hash_4346a9ae4766ef9", 10);
  level.var_2879696b36d50c54 = level.var_2f94f6cd8fbda1d7 * 1000;
  level.var_82e85a0f5c559b2b = getdvarint(@ "hash_6987d6aec62e2d41", 0);
  level.var_d6fa458e88929c45 = getdvarint(@ "hash_5f825433cfba947a", 0);
  level.var_c187869cc791af04 = getdvarint(@ "hash_2b61248d2f24893d", 0);
  level.var_b3771cb2c2c65592 = getdvarfloat(@ "hash_b9a9c5cbb9555295", 0);
  level.var_63dcf652e83b7179 = [];
  level.var_6434d01794d3f898 = getdvarint(@ "hash_5f4abe7e01ef54e", 3);
  level.var_869a1d9c8d50376b = getdvarint(@ "hash_f5e1bc5662eb364d", 180);

  if(level.var_28c129113dbf6ccf && level.allowSuddenDeath) {
    level.var_28c129113dbf6ccf = 0;
    assertmsg("<dev string:x4a>");
  }

  level.var_5282f6a475fe8220 = getdvarint(@ "hash_8dbeaf5a1bba7006", getmatchrulesdata("carryData", "manualDropEnabled"));
}

function initspawns() {
  spawnlogic::setactivespawnlogic(#"default");
  spawnlogic::function_6dbabb72223a4bca();
  spawnkey = spawnlogic::function_d5c160a4110b573e();
  spawnlogic::function_3a25709674572ad6(#"start", #"start_attackers", spawnkey, spawnlogic::function_61ba521db28762a7(), game["attackers"], 1);
  spawnlogic::function_3a25709674572ad6(#"start", #"start_defenders", spawnkey, spawnlogic::function_3a5e3efa19e5df47(), game["defenders"], 1);
  var_e118b5270b7db352 = ["zoneA_unlocked", "zoneA_locked", "zoneB_unlocked", "zoneB_locked"];
  var_540375a0f1234755 = [#"hash_77506d1cb37264d1", #"hash_b6492d9d4a74cad6", #"hash_2644a8ad0017392", #"hash_c9fa282f29326f89"];
  spawnlogic::function_1a2e309f5ceed01c(#"primary", #"primary_attackers", var_540375a0f1234755, spawnkey, "attacker", var_e118b5270b7db352, game["attackers"], 1);
  var_88cf7607bd1201ee = ["zoneA_unlocked", "zoneA_locked", "zoneB_unlocked", "zoneB_locked"];
  var_72ec1c4fb7641fd9 = [#"hash_3d8f0856e2e38565", #"hash_78519b1b24eb3276", #"hash_c1b8b2ed70a57a72", #"hash_eff15eb7ac647abd"];
  spawnlogic::function_1a2e309f5ceed01c(#"primary", #"primary_defenders", var_72ec1c4fb7641fd9, spawnkey, "defender", var_88cf7607bd1201ee, game["defenders"], 1);
  spawnlogic::finalizemap();
}

function getspawnpoint() {
  return spawnlogic::function_3f9d5fcfb93d4190(self);
}

function onplayerconnect(player) {
  player setclientomnvar("ui_hud_carried_item_index", 3);
  player setclientomnvar("ui_hud_carried_item_count", 0);
  player.var_cb42e993714b4ad0 = 1;
  player stats::setextrascore0(player.pers["overcharge_count"] ?? 0, "overcharge_count");
  player stats::setextrascore1(player.pers["sabattack_obj_kill_count"] ?? 0, "sabattack_obj_kill_count");
}

function onplayerdisconnect(player) {
  player function_af496cff2a931ca3();

  if(player == level.flagcarrier) {
    level.flagstate = "dropped";
    level notify(#"flag_state_changed");
    setomnvar("ui_sabattack_anti_stall", 0);
  }

  if(level.var_dbeaf99627787f48) {
    thread function_a7565235a4c3df67();
  }
}

function onspawnplayer(spawndata) {
  self setclientomnvar("ui_hud_carried_item_count", 0);
  self.var_ff37a8d694120230 = undefined;
  self function_3181733c19782bcc(1);
  self function_134cd2c60d3a7edf(1);

  if(level.var_dbeaf99627787f48) {
    thread function_e13b51079f8e4e0d();
    level thread function_a7565235a4c3df67();
  }

  if(self.var_5ca4ed51593cd9a9) {
    function_6d80c45b61f48046();
  }

  if(!self.var_cb42e993714b4ad0) {
    return;
  }

  if(game_utility_mp::inovertime() || game_utility_mp::intimetobeat()) {
    self setclientomnvar("ui_friendly_time_to_beat", self.team == game["timeToBeatTeam"] ? game["timeToBeat"] : game["timeToBeatOld"]);
    self setclientomnvar("ui_enemy_time_to_beat", self.team != game["timeToBeatTeam"] ? game["timeToBeat"] : game["timeToBeatOld"]);

    if(level.codcasterenabled) {
      codcaster_utils::function_c2c643e0ac6e6a6(game["timeToBeatTeam"], game["timeToBeat"], game["timeToBeatOld"]);
    }
  }

  self.var_cb42e993714b4ad0 = 0;
}

function onsuicidedeath(victim) {
  if(victim) {
    victim stoploopsound(#"hash_e231d9adc5bd23b0");

    if(victim == level.flagcarrier) {
      shouldreset = victim.lastattacker.classname == "trigger_hurt" || victim.forcereset;
      level.flagstate = shouldreset && level.flagResetOOB ? "reset" : "dropped";
      level.var_5ed907a605f62563 = level.flagstate == "reset" && level.flagResetOOBPenaltyTime > 0 ? 1 : 0;

      if(level.flagstate == "reset") {
        level function_57af2e919b37686c();
      }

      level notify(#"flag_state_changed");
      victim hud_message::clearsplashqueue();
      victim hud_message::function_cb764616620ad77();

      if(level.var_dd42bed3367cf763) {
        level ontimelimit();
      }
    }
  }

  if(level.var_dbeaf99627787f48) {
    thread function_a7565235a4c3df67();
  }
}

function function_3c2004899d2a57c7() {
  level.flagstate = "reset";
  level.var_5ed907a605f62563 = level.flagResetOOBPenaltyTime > 0 ? 1 : 0;
  level function_57af2e919b37686c();
  function_c14570348203e217();
  thread function_9487c9bc98d4cc91(#"hash_2637d97757bf15f5", game["defenders"]);
  thread function_9487c9bc98d4cc91(#"hash_2637d97757bf15f5", game["attackers"]);
  thread function_79f8f7423a17d1fd(-1);
  self.var_9311dede1535ffac = undefined;
  self.manualdrop = undefined;
  setomnvar("ui_sabattack_anti_stall", 0);
  level notify(#"flag_state_changed");
}

function onnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  common::oncommonnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon);

  if(victim) {
    victim stoploopsound(#"hash_e231d9adc5bd23b0");

    if(isDefined(victim.carryflag)) {
      victim detach(victim.carryflag, "tag_stowed_back3");
      victim.carryflag = undefined;
    }

    if(victim == level.flagcarrier) {
      victim hud_message::clearsplashqueue();
      victim hud_message::function_cb764616620ad77();

      if(level.var_dd42bed3367cf763) {
        level ontimelimit();
      }
    }
  }

  if(level.var_dbeaf99627787f48) {
    thread function_a7565235a4c3df67();
  }
}

function function_b1c69282cd1f88ba() {
  if(level.var_dbeaf99627787f48) {
    thread function_a7565235a4c3df67();
  }
}

function getrespawndelay() {
  return level.var_dbeaf99627787f48 ? 0 : undefined;
}

function function_6d80c45b61f48046() {
  if(self.var_5ca4ed51593cd9a9) {
    stopfxontagforclients(utility::getfx("vfx_sat_sabotage_carry_vm"), self.var_5ca4ed51593cd9a9, "tag_origin", self);
    var_6537932273987e46 = utility::getfx("vfx_sat_sabotage_carry_wm");

    foreach(player in level.players) {
      stopfxontagforclients(var_6537932273987e46, self.var_5ca4ed51593cd9a9, "tag_origin", player);
    }

    self.var_5ca4ed51593cd9a9 delete();
  }
}

function ontimelimit() {
  var_b48628a5f615444a = game["teamScores"]["axis"] == game["teamScores"]["allies"];
  scorediff = function_e84ecccbc50e4a9();

  if(!isDefined(level.extratime)) {
    level.extratime = 0;
  }

  if(activeCarrierOvertime(scorediff)) {
    level notify(#"hash_4c181b8bef7da5ae");
    level.var_dd42bed3367cf763 = 1;
    level.extratime = level.activeCarrierExtraTime;
    level thread function_e5ff83e341278c09();
    return;
  }

  if(!level.var_c1ac9852af29ae0) {
    level.var_9d3d25e9b6e37d4b = 1;
    thread gamelogic_mp::endgame("halftime", game["end_reason"]["time_limit_reached"]);
    level thread function_8ff2f1b143550e2();
    return;
  }

  if(!level.var_dbeaf99627787f48) {
    if(scorediff >= level.suddenDeathScoreDiff) {
      function_b030ab0585296a45(game["end_reason"]["time_limit_reached"]);
      return;
    } else {
      if(!level.allowSuddenDeath) {
        function_b030ab0585296a45(game["end_reason"]["time_limit_reached"]);
        return;
      }

      var_21742735d847b22b = 0;

      if(level.var_dd42bed3367cf763) {
        timeremaining = gamelogic_mp::gettimeremaining();
        var_21742735d847b22b = level.activeCarrierExtraTime - int(timeremaining / 1000);
      }

      level.extratime = level.overtime + var_21742735d847b22b;
      level.var_dbeaf99627787f48 = 1;
      level.var_dd42bed3367cf763 = 0;
      level function_2107ac1a3622cc93(level.extratime, scorediff);
      return;
    }

    return;
  }

  if(!var_b48628a5f615444a) {
    function_b030ab0585296a45(game["end_reason"]["time_limit_reached"]);
    return;
  }

  var_628b19a93d896a2 = teams::getteamdata("axis", "aliveCount");
  var_db41f60c0e35fcbf = teams::getteamdata("allies", "aliveCount");

  if(var_628b19a93d896a2 != var_db41f60c0e35fcbf) {
    winner = var_628b19a93d896a2 > var_db41f60c0e35fcbf ? "axis" : "allies";
    gamescore::giveteamscoreforobjective(winner, 1, 0, undefined, 1);
    function_b030ab0585296a45(game["end_reason"]["time_limit_reached"], winner);
  }

  if(isDefined(level.flagcarrier)) {
    gamescore::giveteamscoreforobjective(level.flagcarrier.team, 1, 0, undefined, 1);
    function_b030ab0585296a45(game["end_reason"]["time_limit_reached"], level.flagcarrier.team);
    return;
  }

  function_b030ab0585296a45(game["end_reason"]["time_limit_reached"]);
  return;
}

function function_e5ff83e341278c09() {
  foreach(player in level.players) {
    var_24159c16a3ed6cc6 = player.team == level.flagcarrier.team ? #"hash_8b957c6c06b429e6" : #"hash_e1c55987eeda391c";
    player hud_message::function_78fedf6f526825f4(var_24159c16a3ed6cc6, level.gametypebundle.var_e662dd7f27d462eb);

    if(player issplitscreenplayer() && !player issplitscreenplayerprimary()) {
      continue;
    }

    player dialog::leaderdialogonplayer("overtime");
  }
}

function activeCarrierOvertime(scorediff) {
  var_4d4d736583fb034f = game_utility_mp::inovertime() || game_utility_mp::intimetobeat();

  if(var_4d4d736583fb034f) {
    return 0;
  }

  if(level.activeCarrierOvertime && level.flagcarrier && !level.var_dd42bed3367cf763) {
    winner = game["teamScores"]["axis"] > game["teamScores"]["allies"] ? "axis" : "allies";
    var_87ab411d2af0bd55 = level.flagcarrier.team == winner;
    var_386152ddb5cb1f72 = scorediff <= level.suddenDeathScoreDiff;

    if(!level.var_c1ac9852af29ae0) {
      return 1;
    } else if(!level.allowSuddenDeath && !var_87ab411d2af0bd55) {
      return var_386152ddb5cb1f72;
    } else if(var_386152ddb5cb1f72 && !var_87ab411d2af0bd55) {
      return 1;
    } else {
      return 0;
    }

    return;
  }

  return 0;
}

function function_6bb7ffffe1138817(team) {
  var_4d4d736583fb034f = game_utility_mp::inovertime() || game_utility_mp::intimetobeat();

  if(game["overtimeRoundsPlayed"] == 1 && var_4d4d736583fb034f) {
    if(game_utility_mp::istimetobeatrulegametype()) {
      winner = team_utility::getotherteam(self.ownerteam);
      function_b030ab0585296a45(game["end_reason"]["time_limit_reached"], winner);
    }

    return;
  }

  if(level.nukeinfo.detonated || level.forfeitinprogress || level.hostforcedend) {
    return 0;
  }

  if(!level.var_c1ac9852af29ae0) {
    endreason = level.var_9d3d25e9b6e37d4b ? game["end_reason"]["time_limit_reached"] : game["end_reason"]["score_limit_reached"];
    level thread gamelogic_mp::endgame_regularmp("halftime", endreason, undefined, undefined, undefined);
    level thread function_8ff2f1b143550e2();
    return;
  }

  function_b030ab0585296a45(game["end_reason"]["score_limit_reached"]);
}

function function_8ff2f1b143550e2() {
  wait 0.5;

  foreach(player in level.players) {
    if(player issplitscreenplayer() && !player issplitscreenplayerprimary()) {
      continue;
    }

    player dialog::leaderdialogonplayer("halftime");
  }
}

function nextroundisfinalround() {
  return false;
}

function nextroundismatchpoint() {
  return false;
}

function function_e1ec3bde9690deed() {
  codcasterclientmatchdata::function_1340113cb5a43c2c();
}

function function_7c6e4d2f6c576b01() {
  level endon(#"game_ended");
  level endon(#"hash_ec29001269f7bfb5");
  level waittill(#"matchstarttimer_done");

  if(level.var_869a1d9c8d50376b >= 0) {
    wait level.var_869a1d9c8d50376b;
    level function_a14deb691144654e();
  }
}

function function_a14deb691144654e() {
  canceljoins();
  setnojipscore(1);
  setnojiptime(1);
  level.nojip = 1;
}

function function_5fccb9ced4bc291() {
  setnojipscore(0);
  setnojiptime(0);
  level.nojip = 0;
}

function function_b030ab0585296a45(endreason, var_68427eb0c192dc66) {
  if(isDefined(var_68427eb0c192dc66)) {
    level thread gamelogic_mp::endgame_regularmp(var_68427eb0c192dc66, endreason, undefined, undefined, undefined);
  }

  winner = "tie";
  axisscore = int(game["teamScores"]["axis"]);
  alliesscore = int(game["teamScores"]["allies"]);

  if(axisscore > alliesscore) {
    winner = "axis";
  } else if(axisscore < alliesscore) {
    winner = "allies";
  }

  level thread gamelogic_mp::endgame_regularmp(winner, endreason, undefined, undefined, undefined);
}

function shouldgamelobbyremainintact() {
  axisscore = int(game["teamScores"][game["defenders"]]);
  alliesscore = int(game["teamScores"][game["attackers"]]);
  differential = axisscore - alliesscore;
  return differential < 10;
}

function private function_9c86bfe89aa6579a() {
  level endon(#"game_ended");
  waittillframeend();
  audio_utility::snd_transient_load("mp_gametype_sabattack_sat");
}

function function_2107ac1a3622cc93(extratime, scorediff) {
  if(level.suddenDeathAUAV) {
    uav::uav_setteamradarstrength("axis", getuavstrengthlevelshowenemydirectional());
    uav::uav_setteamradarstrength("allies", getuavstrengthlevelshowenemydirectional());
  }

  foreach(player in level.players) {
    player.waitingtospawn = undefined;
    player thread playerlogic::waittillcanspawnclient(1);
  }

  wait 0.5;
  setomnvar("ui_sabattack_sudden_death", 1);
  codcaster_utils::function_3038b6eafc46c037(27);

  if(scorediff == 0) {
    function_530ae183b7838bb1("axis");
    function_530ae183b7838bb1("allies");
  } else {
    level.var_6722b55d551af835 = game["teamScores"]["axis"] > game["teamScores"]["allies"] ? "axis" : "allies";
    losingteam = team_utility::getotherteam(level.var_6722b55d551af835);
    function_530ae183b7838bb1(losingteam);
  }

  foreach(player in level.players) {
    if(isPlayer(player) && player::isreallyalive(player)) {
      player thread function_e13b51079f8e4e0d();
    }
  }

  thread function_9487c9bc98d4cc91(#"hash_e8445d3e889fa705", game["defenders"]);
  thread function_9487c9bc98d4cc91(#"hash_e8445d3e889fa705", game["attackers"]);
  thread function_a7565235a4c3df67();
}

function function_e13b51079f8e4e0d() {
  self notify(#"hash_d4d3345d29b7d37a");
  self endon(#"hash_d4d3345d29b7d37a");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(level.suddenDeathAUAV) {
    thread suddenDeathAUAV();
  }

  if(self.var_b8b7e2b1e7a5a7a0) {
    return;
  }

  dialog::leaderdialogonplayer(#"sudden_death");
  var_19be58d99cfe82e = self.team == level.var_6722b55d551af835 ? #"hash_21c74c7a567a2a72" : #"hash_5f94eb6df8452936";
  hud_message::function_78fedf6f526825f4(var_19be58d99cfe82e, level.gametypebundle.var_e662dd7f27d462eb);
  self.var_b8b7e2b1e7a5a7a0 = 1;
  wait 0.5;
  hud_message::function_78fedf6f526825f4(#"hash_f4fc8f557abe13d2", level.gametypebundle.var_e662dd7f27d462eb);
}

function suddenDeathAUAV() {
  self notify(#"hash_65bb91d4a67baddb");
  self endon(#"hash_65bb91d4a67baddb");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  while(true) {
    triggeroneoffradarsweep(self, 1000);
    wait 1;
  }
}

function function_8b7542f14387535c() {
  otherteam = team_utility::getotherteam(self.pers["team"]);
  level thread hud_util::teamplayercardsplash(#"hash_db3c8c23b39907af", self, self.pers["team"]);
  level thread hud_util::teamplayercardsplash(#"last_enemy_alive_callout", self, otherteam);
  level notify(#"last_alive", self);
}

function function_530ae183b7838bb1(team) {
  teams::setteamdata(team, "noRespawns", 1);

  if(!isDefined(level.var_c6b02af9c0f45ca2)) {
    level.var_c6b02af9c0f45ca2 = [];
  }

  level.var_c6b02af9c0f45ca2[team] = gettime();
  setomnvar("ui_" + team + "_no_respawn", 1);
  function_cae49d4fbe5ead63(team);
}

function function_cae49d4fbe5ead63(team) {
  players = teams::getteamdata(team, "players");

  foreach(player in players) {
    player thread hq::showrespawnwarningmessage();
  }

  dialog::statusdialog(#"team_no_lives", team, "lives");
}

function private function_3327783ff0ce3137() {
  level endon(#"game_ended");
  level endon(#"hash_4c181b8bef7da5ae");

  while(gamelogic_mp::gettimeremaining() / 1000 >= 10) {
    level waittill(#"match_ending_very_soon");
  }

  scorediff = function_e84ecccbc50e4a9();

  if(scorediff < level.suddenDeathScoreDiff) {
    thread hud_util::showsplashtoall("sabattack_flag_sudden_death_warning_splash", 10);
  }
}

function function_255652fc7d46d8f3(rewardteam) {
  if(rewardteam == level.var_6722b55d551af835) {
    function_b030ab0585296a45(game["end_reason"]["score_limit_reached"]);
    return;
  }

  scorediff = function_e84ecccbc50e4a9();
  winner = game["teamScores"]["axis"] > game["teamScores"]["allies"] ? "axis" : "allies";

  if(scorediff == 0) {
    wait 0.5;
    function_530ae183b7838bb1(level.var_6722b55d551af835);
    players = teams::getteamdata(level.var_6722b55d551af835, "players");

    foreach(player in players) {
      player hud_message::function_78fedf6f526825f4(#"hash_ec4cd120fd1a8e9f", level.gametypebundle.var_e662dd7f27d462eb);
    }
  }

  if(winner != level.var_6722b55d551af835 && scorediff > 0) {
    function_b030ab0585296a45(game["end_reason"]["score_limit_reached"]);
  }
}

function function_a7565235a4c3df67() {
  var_55119d2d082bdfa7 = teams::getteamdata("axis", "aliveCount");
  var_840ac2ae588fc824 = teams::getteamdata("allies", "aliveCount");
  setomnvar("ui_allies_alive", var_840ac2ae588fc824);
  setomnvar("ui_axis_alive", var_55119d2d082bdfa7);
  setomnvar("ui_allies_lives_remaining", var_840ac2ae588fc824);
  setomnvar("ui_axis_lives_remaining", var_55119d2d082bdfa7);
}

function private function_299b18c42e582337() {
  level endon(#"game_ended");
  self.flagcarrier = undefined;
  self.flagstate = "unlocked";
  var_b89c0f0554d08aac = undefined;
  flaglocation = function_fc2d3d457e25d10(1);
  function_7fdafba0edf8929b(flaglocation);
  thread function_aa68f4f701fc8428();

  while(true) {
    if(self.flagstate == var_b89c0f0554d08aac) {
      waitframe();
      continue;
    }

    var_b89c0f0554d08aac = self.flagstate;

    switch (self.flagstate) {
      case #"hash_7746a10b0d76f87c":
        function_a312ff809dcea187();
        break;
      case #"hash_fe5fa5c9d2a3157c":
        function_9043cb5fb218de9e();
        break;
      case #"hash_1fc80e465db6b005":
        function_fbc3a4b2a7328324();
        break;
      case #"hash_1da4229a165378a0":
        function_3b3e4013abaf0a9d();
        break;
      case #"hash_4f37b2e4955fbc1f":
        function_18e34a9c0449acf4();
        break;
      default:

        iprintlnbold("<dev string:xa9>");

        break;
    }

    if(self.flagstate != "captured") {
      level thread function_99240e28810e170a(self.flagstate);
    }
  }
}

function function_a312ff809dcea187() {
  game["sabattack_dlogs"].var_c8eddfcfab3ad0b0 = "neutral";
  thread function_871edcd623d8244(0, 0);
}

function function_9043cb5fb218de9e() {
  function_68158179022acff2();
  var_4d4d736583fb034f = game_utility_mp::inovertime() || game_utility_mp::intimetobeat();

  if(level.pausemodetimer && !var_4d4d736583fb034f) {
    level gamelogic_mp::pausetimer();
  }

  function_d962bac1591c693c();
  thread function_157531f98340ad();
  thread function_eed093f5030f08a6();
  thread function_871edcd623d8244(2, 0);
  thread function_9487c9bc98d4cc91(#"hash_52d40c9b4862fedc", game["defenders"], self.flagcarrier);
  thread function_9487c9bc98d4cc91(#"hash_52d40c9b4862fedc", game["attackers"], self.flagcarrier);
}

function function_fbc3a4b2a7328324() {
  if(self.flagcarrier) {
    thread hud_util::teamplayercardsplash("sabattack_flag_dropped_splash", self.flagcarrier, undefined, undefined, 1);

    if(level.var_c187869cc791af04) {
      otherteam = game_utility_mp::getotherteam(self.flagcarrier.team)[0];
      level thread function_7e2f4f34e9f6e6ec("flag_drop", self.flagcarrier.team, "flag");
      level thread function_7e2f4f34e9f6e6ec("flag_drop_enemy", otherteam, "flag");
    }

    if(!level.var_a87e29ac2a1a3444 && self.var_680c481fb5a582c4) {
      navmeshorigin = getclosestpointonnavmesh(self.flagcarrier.origin);

      if(navmeshorigin) {
        self.var_680c481fb5a582c4.origin = navmeshorigin;
        self.var_680c481fb5a582c4.angles = (0, self.flagcarrier.angles[1], 0);
      }
    }

    function_57af2e919b37686c();
  }

  function_e8ebfc9ce9486cfb();
  function_c14570348203e217();
  thread function_9487c9bc98d4cc91(#"hash_9b4911428a517ced", game["defenders"]);
  thread function_9487c9bc98d4cc91(#"hash_9b4911428a517ced", game["attackers"]);
  thread function_871edcd623d8244(3, 0);
  thread function_79f8f7423a17d1fd(-1);
  self.var_9311dede1535ffac = undefined;
  self.manualdrop = undefined;
}

function function_3b3e4013abaf0a9d() {
  game["sabattack_dlogs"].var_ea5ee11260856ef3 = undefined;
  function_68158179022acff2();
  level.var_f4d13777a227fce3 = undefined;

  if(level.var_5ed907a605f62563) {
    function_514552107a968cb5(1);
    endtime = int(gettime() + 1000 * (level.flagResetOOBPenaltyTime + 1));
    setomnvar("ui_hardpoint_timer", endtime);
    function_c14570348203e217();
    wait level.flagResetOOBPenaltyTime;
    function_7862798ff616d461();
    level.var_5ed907a605f62563 = undefined;
  }

  function_7fdafba0edf8929b(function_530d399600e13c30());
  thread function_aa68f4f701fc8428();
  function_c14570348203e217();
  thread function_9487c9bc98d4cc91(#"hash_9570adf34181a116", game["defenders"]);
  thread function_9487c9bc98d4cc91(#"hash_9570adf34181a116", game["attackers"]);
  thread function_871edcd623d8244(4, 0);
  dialog::statusdialog("flag_reset", "axis");
  dialog::statusdialog("flag_reset", "allies");
  thread hud_util::showsplashtoall("sabattack_flag_reset_splash");
  thread function_79f8f7423a17d1fd(-2);
  level notify(#"flag_reset");
  game["sabattack_dlogs"].var_c8eddfcfab3ad0b0 = "neutral";
  level.var_a660edc4804f8be9 = undefined;
  level.var_712aadda09e8ccdf = undefined;
}

function function_18e34a9c0449acf4() {
  level thread function_99240e28810e170a("captured");
  level.var_f4d13777a227fce3 = undefined;
  function_514552107a968cb5();
  function_c14570348203e217();
  thread function_79f8f7423a17d1fd(-3);
  level thread function_e03b6347cfcb195f();
  wait level.flagRespawnTime;
  function_7fdafba0edf8929b();
  thread function_aa68f4f701fc8428();
  dialog::statusdialog("flag_new", "axis");
  dialog::statusdialog("flag_new", "allies");
  game["sabattack_dlogs"].var_ea5ee11260856ef3 = undefined;
  level thread function_99240e28810e170a("unlocked");
  thread function_9487c9bc98d4cc91(#"hash_9570adf34181a116", game["defenders"]);
  thread function_9487c9bc98d4cc91(#"hash_9570adf34181a116", game["attackers"]);
  thread function_871edcd623d8244(4, 0);
  level.var_a660edc4804f8be9 = undefined;
  level.var_712aadda09e8ccdf = undefined;
}

function function_e03b6347cfcb195f() {
  self notify(#"hash_b54e6ed3f02e60e");
  self endon(#"hash_b54e6ed3f02e60e");
  level endon(#"game_ended");
  level endon(#"flag_state_changed");
  extratime = level.flagstate == "dropped" ? 0 : 1;
  endtime = int(gettime() + 1000 * (level.flagRespawnTime + extratime));
  setomnvar("ui_hardpoint_timer", endtime);

  while(gettime() < endtime - extratime * 1000) {
    setomnvar("ui_sabattack_flag_available_timer", int((endtime - gettime()) / 1000));
    wait 0.1;
  }

  setomnvar("ui_sabattack_flag_available_timer", -1);
  thread function_79f8f7423a17d1fd(-2);
}

function function_865ec6aab2c81d0a() {
  if(!isDefined(self.var_b66fd814f5c85e7a) && spawnlogic::function_2afb75ddc98a1485(#"hash_6759d8b07bf1e1f2")) {
    if(isPlayer(self)) {
      self.var_b66fd814f5c85e7a = spawnlogic::addspawninfluencer(#"hash_6759d8b07bf1e1f2", self.origin, "neutral", self, self);
      return;
    }

    self.var_b66fd814f5c85e7a = spawnlogic::addspawninfluencer(#"hash_6759d8b07bf1e1f2", self.origin, "neutral");
  }
}

function function_d879d053decf5f6a() {
  if(isDefined(self.var_b66fd814f5c85e7a)) {
    if(!isPlayer(self) || isalive(self)) {
      spawnlogic::removespawninfluencer(self.var_b66fd814f5c85e7a);
    }

    self.var_b66fd814f5c85e7a = undefined;
  }
}

function function_7fdafba0edf8929b(var_90555ca669ccfcf5) {
  level endon(#"game_ended");
  function_7862798ff616d461();
  var_281dc15248665182 = var_90555ca669ccfcf5 ?? function_fc2d3d457e25d10();

  if(self.var_7a8784dd3bfbf9a2) {
    thread function_bc6064256266ab6b(var_281dc15248665182.origin);
  }

  self.var_e4d7f49e8039a388 = spawn("script_model", var_281dc15248665182.origin + (0, 0, 0));
  self.var_e4d7f49e8039a388.trigger = spawn("trigger_radius", var_281dc15248665182.origin, 0, 20, 60);
  self.var_e4d7f49e8039a388 setModel("sat_electronics_parts_misc_emp_device_01");
  self.var_e4d7f49e8039a388.angles = var_281dc15248665182.angles;
  self.var_e4d7f49e8039a388 function_e5d4d794d013eeec();
  self.var_e4d7f49e8039a388 playLoopSound(#"hash_526882526e3966e6");

  if(level.pausemodetimer) {
    level gamelogic_mp::resumetimer();
  }

  game["sabattack_dlogs"].var_c8eddfcfab3ad0b0 = "neutral";
  game["sabattack_dlogs"].var_dea243d0ec7da0f8 = var_281dc15248665182.origin;
  self.var_e4d7f49e8039a388 function_865ec6aab2c81d0a();
}

function function_aa68f4f701fc8428() {
  self endon(#"game_ended");
  self endon(#"flag_state_changed");

  while(true) {
    self.var_e4d7f49e8039a388.trigger waittill(#"trigger", player);
    var_8f3ca8c9d6e5b1dd = level.var_aff27edcd82ce6b8 == player && gettime() < level.var_cf752d7e03369ac8 + 1000;
    var_32a53fe0dc2312e1 = isPlayer(player) && player::isreallyalive(player);
    var_bac952c44ae7edc7 = player utility::isusingremote() || isDefined(player.spawningafterremotedeath);

    if(!var_32a53fe0dc2312e1 || player ismeatshieldvictim() || var_bac952c44ae7edc7 || var_8f3ca8c9d6e5b1dd) {
      continue;
    }

    if(level.forceCarrierPistol) {
      if(player ismeatshieldattacker() || player[[utility::getsharedfunc(#"executions", #"is_in_takedown")]]()) {
        continue;
      }
    }

    level.var_f4d13777a227fce3 = {
      #angles: self.var_e4d7f49e8039a388.angles, #origin: self.var_e4d7f49e8039a388.origin
    };
    self.flagcarrier = player;
    self.flagstate = "pickedUp";
    self notify(#"flag_state_changed");
    self.var_e4d7f49e8039a388 stoploopsound(#"hash_526882526e3966e6");
  }
}

function function_68158179022acff2() {
  if(isDefined(self.var_e4d7f49e8039a388)) {
    self.var_e4d7f49e8039a388 function_104e4861525d1597();
    self.var_e4d7f49e8039a388 function_d879d053decf5f6a();
    self.var_e4d7f49e8039a388.trigger delete();
    self.var_e4d7f49e8039a388 delete();
    self.var_e4d7f49e8039a388 = undefined;
  }
}

function function_d962bac1591c693c() {
  if(self.flagcarrier) {
    self.flagcarrier function_6e2cefae6bac0751();
    self.flagcarrier class::disableclassswapallowed();

    if(level.showFlagOnPlayer) {
      self.flagcarrier attach("sat_electronics_parts_misc_emp_device_01", "tag_stowed_back3", 1);
      self.flagcarrier.carryflag = "sat_electronics_parts_misc_emp_device_01";
    }

    self.flagcarrier function_865ec6aab2c81d0a();
    self.flagcarrier setclientomnvar("ui_hud_carried_item_count", 1);
    thread hud_util::teamplayercardsplash("sabattack_flag_pickup_splash", self.flagcarrier, undefined, undefined, 1);
    self.flagcarrier thread hud_message::function_78fedf6f526825f4("sabattack_flag_pickup_you_splash", level.gametypebundle.var_e662dd7f27d462eb);
    self.flagcarrier setgametypevip(1);
    self.flagcarrier playsoundtoplayer(#"hash_5de2a5ae70b4741", self.flagcarrier);
    self.flagcarrier playLoopSound(#"hash_e231d9adc5bd23b0");
    otherteam = game_utility_mp::getotherteam(self.flagcarrier.team)[0];
    level thread function_7e2f4f34e9f6e6ec("flag_pickup", self.flagcarrier.team, "flag");
    level thread function_7e2f4f34e9f6e6ec("flag_pickup_enemy", otherteam, "flag");
    self.flagcarrier function_d0c85b889016c3c5();

    if(!self.flagcarrier.var_ff37a8d694120230) {
      self.flagcarrier thread points::doscoreevent(#"hash_84d69951eceed05f");
    }

    if(level.var_9846a3db6f6a3006) {
      level.flagcarrier thread function_1df70f0216bd2e0b();

      if(game_utility::function_ae97372c83da7acc()) {
        level.flagcarrier player::showminimap();
      }
    }

    game["sabattack_dlogs"].var_c8eddfcfab3ad0b0 = self.flagcarrier.team;
    game["sabattack_dlogs"].var_dea243d0ec7da0f8 = self.flagcarrier.origin;
    game["sabattack_dlogs"].var_ea5ee11260856ef3 = self.flagcarrier getplayerunoid();

    if(self.flagcarrier.team == game["defenders"]) {
      function_949376910ff35c27(level.allieszone, level.axiszone);
    } else {
      function_949376910ff35c27(level.axiszone, level.allieszone);
    }

    if(level.var_dfca4b32020d8029) {
      level thread function_cee3f439e8130815();
    }

    thread function_79f8f7423a17d1fd();

    if(level.forceCarrierPistol) {
      self.flagcarrier thread function_a7c4ca3b754df8e1();
    }

    if(level.var_5282f6a475fe8220) {
      thread function_2550c440764221b1(0, 80);
      self.flagcarrier thread function_1bd870c75e16f712();
    }

    self.flagcarrier.var_315591fe0a474c48 = 1;
  }
}

function private function_79f8f7423a17d1fd(dropped) {
  self notify(#"hash_8046e7304248c42f");
  self endon(#"hash_8046e7304248c42f");
  level endon(#"game_ended");

  if(isDefined(dropped)) {
    setomnvar("ui_sabattack_flag_owner_id", dropped);

    foreach(player in level.players) {
      player setclientomnvar("ui_sabattack_flag_ownership", 0);
    }

    return;
  }

  setomnvar("ui_sabattack_flag_owner_id", level.flagcarrier getentitynumber());

  foreach(player in level.players) {
    var_3399734f39458d3f = player.team == level.flagcarrier.team ? 1 : 2;
    var_3399734f39458d3f = player == level.flagcarrier ? 3 : var_3399734f39458d3f;
    player setclientomnvar("ui_sabattack_flag_ownership", var_3399734f39458d3f);
  }
}

function function_1df70f0216bd2e0b() {
  self notify(#"hash_eaec24f8e50bdf4b");
  self endon(#"hash_eaec24f8e50bdf4b");
  level endon(#"game_ended");
  level endon(#"flag_state_changed");
  self endon(#"death_or_disconnect");
  bundle = level.streakglobals.streakbundles["radar_ping"];
  self setclientomnvar("radar_ping", function_43b5ed5a14a56573(#"scriptbundle_killstreak", bundle.var_d80db24c90d421fb));
  self function_744ec8023439271f(int(bundle.radarpingsweepradius), int(bundle.radarpingsweeptime * 1000), int(bundle.var_2962c1bc94835e40 * 1000));
  wait int(bundle.radarpingsweeptime * 1000);
  self function_c67c92094ae6ccf7();
}

function function_57af2e919b37686c() {
  if(self.flagcarrier) {
    self.flagcarrier.var_315591fe0a474c48 = undefined;
    self.flagcarrier function_c67c92094ae6ccf7();
    gameobjects::function_8e7cb6f7dd4de4a5(self.flagcarrier, 0);

    if(game_utility::function_ae97372c83da7acc()) {
      self.flagcarrier player::hideminimap();
    }

    if(level.allowCarrierOutlines) {
      self.flagcarrier function_c879062a01f8630a();
    }

    self.flagcarrier function_af496cff2a931ca3();
    self.flagcarrier function_d879d053decf5f6a();
    self.flagcarrier setgametypevip(0);
    self.flagcarrier setclientomnvar("ui_hud_carried_item_count", 0);
    self.flagcarrier stoploopsound(#"hash_e231d9adc5bd23b0");

    if(isDefined(self.flagcarrier.carryflag)) {
      self.flagcarrier detach(self.flagcarrier.carryflag, "tag_stowed_back3");
      self.flagcarrier.carryflag = undefined;
    }

    if(level.forceCarrierPistol) {
      self.flagcarrier thread function_465bde3b55c20d03();
    }

    self.flagcarrier = undefined;
    game["sabattack_dlogs"].var_c8eddfcfab3ad0b0 = "neutral";
  } else {
    assertmsg("<dev string:xba>");
  }

  level.var_8b19ee2132ba7788 = undefined;
  setomnvar("ui_sabattack_anti_stall", 0);
}

function function_e8ebfc9ce9486cfb() {
  var_8f04eca4fc3f3a22 = self.var_680c481fb5a582c4.origin ? self.var_680c481fb5a582c4 : level.var_f4d13777a227fce3;
  var_8f04eca4fc3f3a22.origin = self.var_9311dede1535ffac && self.manualdrop ? self.var_9311dede1535ffac["position"] : var_8f04eca4fc3f3a22.origin;

  if(var_8f04eca4fc3f3a22 && level.var_94539d0656590c27) {
    function_7fdafba0edf8929b(var_8f04eca4fc3f3a22);
    thread function_aa68f4f701fc8428();
    thread flag_reset();
    return;
  }

  function_7fdafba0edf8929b();
  thread function_aa68f4f701fc8428();
}

function flag_reset() {
  self endon(#"flag_state_changed");
  setomnvar("ui_sabattack_flag_available_timer", -1);

  if(level.flagResetTime != level.var_f957b56c9eb2da0e) {
    wait level.flagResetTime - level.var_f957b56c9eb2da0e;
    objidpoolmanager::function_cb0a84ff942b7af4(self.var_e4d7f49e8039a388.var_1c94978644faa280, 1);
    level thread function_e03b6347cfcb195f();
  }

  wait level.var_f957b56c9eb2da0e;
  self.flagstate = "reset";
  self notify(#"flag_state_changed");
}

function function_cb4437502197f14e(player) {
  player val::reset_all("carry");
  player function_3181733c19782bcc(0);
  player function_134cd2c60d3a7edf(0);
  player val::set("carry", "weapon_pickup", 0);
  player val::set("carry", "weapon_switch", 0);
  player val::set("carry", "weapon_switch_clip", 0);
  player val::set("carry", "remote_killstreaks", 0);
  player val::set("carry", "offhand_primary_weapons", 0);
  player val::set("carry", "offhand_secondary_weapons", 0);
  player val::set("carry", "force_enable_offhand_sprays", 0);
  player val::set("carry", "supers", 0);
}

function function_a7c4ca3b754df8e1() {
  self endon(#"death_or_disconnect");
  level endon(#"flag_state_changed");
  self cancelreload();
  function_cb4437502197f14e(self);
  self notify(#"killstreak_cancel");
  self notify(#"equip_deploy_cancel");
  self notify(#"cancel_deploy");
  self notify(#"hash_457b7f61ce9d0ea2");
  thread callback::callback(#"killstreak_cancel");
  wait 0.2;

  while(self isswitchingweapon() || self getcurrentweapon().type == "equipdeploy") {
    wait 0.2;
  }

  currentweapons = self getweaponslistprimaries();
  pistol = undefined;

  foreach(weap in currentweapons) {
    if(weapon::getweapongroup(weap) == "weapon_pistol") {
      pistol = weap;
      break;
    }
  }

  if(self isswitchingweapon() && self isdroppingweapon()) {
    weapon = self getcurrentweapon();

    if(weapon == pistol) {
      inventory_utility::_switchtoweaponimmediate(weapon);
    }
  }

  if(pistol) {
    inventory_utility::domonitoredweaponswitch(pistol, undefined, 1, 1);
    self.switchweapon = pistol;
  } else {
    currentweapon = self getcurrentweapon();
    self.switchweapon = weapon::function_1344ad15d2d7bd21(currentweapon) ? self.lastnormalweaponobj : currentweapon;
    self.switchweapon = killstreak_utility::iskillstreakdeployweapon(self.switchweapon) ? self.lastnormalweaponobj : self.switchweapon;

    if(currentweapon.basename == "none") {
      self.switchweapon = self.lastnormalweaponobj;
    }

    var_8667ff78591a782c = weapon_utility::function_d2c8356dc369d9ce("sat_pi_timir");
    self giveweapon(var_8667ff78591a782c, undefined, undefined, 0, 1);
    self.givenweapon = var_8667ff78591a782c;
    inventory_utility::domonitoredweaponswitch(var_8667ff78591a782c, undefined, 1, 1);
  }

  val::set("carry", "offhand_primary_weapons", 1);
  val::set("carry", "offhand_secondary_weapons", 1);
  val::set("carry", "force_enable_offhand_sprays", 1);
  val::set("carry", "supers", 1);
}

function function_465bde3b55c20d03() {
  self endon(#"death_or_disconnect");
  val::set("carry", "weapon_switch", 1);

  if(self.givenweapon) {
    self takeweapon(self.givenweapon);
    self.givenweapon = undefined;
    inventory_utility::domonitoredweaponswitch(self.switchweapon);
  } else {
    inventory_utility::domonitoredweaponswitch(self.switchweapon);
  }

  if(self.switchweapon) {
    self.switchweapon = undefined;
  }

  waitframe();
  val::reset_all("carry");
  self function_3181733c19782bcc(1);
  self function_134cd2c60d3a7edf(1);
}

function function_157531f98340ad() {
  level endon(#"game_ended");
  level endon(#"flag_state_changed");
  self.flagcarrier utility::waittill_any("death_or_disconnect", "meatshield_victim_start");

  if(isDefined(self.flagcarrier)) {
    self.flagstate = "dropped";
    self notify(#"flag_state_changed");
  }
}

function function_eed093f5030f08a6() {
  level endon(#"game_ended");
  self endon(#"flag_state_changed");
  self.flagcarrier endon(#"death_or_disconnect");
  self.var_680c481fb5a582c4 = spawnStruct();

  while(true) {
    if(isDefined(self.flagcarrier)) {
      function_b20117ca63f463df();

      if(!player::isreallyalive(self.flagcarrier)) {
        self.flagstate = self.flagcarrier.forcereset && level.flagResetOOB ? "reset" : "dropped";
        level.var_5ed907a605f62563 = level.flagstate == "reset" && level.flagResetOOBPenaltyTime > 0 ? 1 : 0;
        self notify(#"flag_state_changed");
      }
    }

    wait 0.1;
  }
}

function function_b20117ca63f463df() {
  var_4c6efdd8994486db = self.flagcarrier outofbounds::istouchingoobtrigger();
  var_fc2a29e887ae9d03 = self.flagcarrier isonground();
  var_51256f44f0baecd0 = self.flagcarrier isswimming();
  var_afa8304607bffa3 = self.flagcarrier getgroundentity();
  var_62ba1c66e7827a78 = getclosestpointonnavmesh(self.flagcarrier.origin);

  if(var_62ba1c66e7827a78) {
    var_58bb5279a9d9983a = distancesquared(var_62ba1c66e7827a78, self.flagcarrier.origin);
    var_61048be25a30705b = var_58bb5279a9d9983a < 10000;

    if(level.var_94539d0656590c27 && var_fc2a29e887ae9d03 && !var_4c6efdd8994486db && !var_51256f44f0baecd0 && !var_afa8304607bffa3 ismovingplatform() && var_61048be25a30705b) {
      self.var_680c481fb5a582c4.origin = var_62ba1c66e7827a78;
      self.var_680c481fb5a582c4.angles = (0, self.flagcarrier.angles[1], 0);

      debugstar(var_62ba1c66e7827a78, (1, 0, 0), 10);
    }
  }

  self.flagcarrier.forcereset = var_4c6efdd8994486db && level.flagResetOOB ? 1 : undefined;
}

function private function_1bd870c75e16f712() {
  self notify(#"hash_39e12e21577a903b");
  self endon(#"hash_39e12e21577a903b");
  level endon(#"game_ended");
  level endon(#"hash_4c181b8bef7da5ae");
  level endon(#"flag_state_changed");
  self endon(#"death_or_disconnect");
  self endon(#"hash_c771aa21f4708079");
  wait 0.5;
  self waittill(#"hash_b8ac48435cae2a21");

  if(level.flagcarrier != self) {
    return;
  }

  level.var_aff27edcd82ce6b8 = self;
  level.var_cf752d7e03369ac8 = gettime();
  level.flagstate = "dropped";
  level.manualdrop = 1;
  self.var_ff37a8d694120230 = 1;
  self notify(#"flag_state_changed");
  level notify(#"flag_state_changed");
}

function private function_2550c440764221b1(offsetangle, dropdist) {
  self notify(#"hash_36aa24745715f31c");
  self endon(#"hash_36aa24745715f31c");
  level endon(#"game_ended");
  level endon(#"flag_state_changed");
  level.flagcarrier endon(#"death_or_disconnect");
  wait 0.5;
  contents = trace::create_contents(0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1);

  while(level.flagcarrier) {
    if(outofbounds::isoob(level.flagcarrier)) {
      level gameobjects::function_8e7cb6f7dd4de4a5(level.flagcarrier, 0);
      waitframe();
      continue;
    }

    if(level.var_dd42bed3367cf763 && !level.var_dbeaf99627787f48) {
      level gameobjects::function_8e7cb6f7dd4de4a5(level.flagcarrier, 0);
      return;
    }

    trace = undefined;
    height = level.flagcarrier getEye()[2] - level.flagcarrier.origin[2];
    end = level.flagcarrier.origin + (0, 0, height / 2);
    forward = anglesToForward(level.flagcarrier getplayerangles());
    x = forward[0] * cos(offsetangle) - forward[1] * sin(offsetangle);
    y = forward[0] * sin(offsetangle) + forward[1] * cos(offsetangle);
    newforward = (x, y, 0);
    endvector = dropdist * vectorNormalize(newforward);
    height = level.flagcarrier getEye()[2] - level.flagcarrier.origin[2];
    start = level.flagcarrier.origin + (0, 0, height / 2);
    end = start + endvector;
    trace = trace::sphere_trace(start, end, 5, undefined, contents);

    if(getdvarint(@ "hash_a1028bc0f66ae86", 0)) {
      trace::draw_trace(trace, (0, 0, 1));
    }

    candrop = trace["fraction"] == 1;

    if(candrop) {
      if(gameobjects::function_a2d0c78e8e979d04(level.flagcarrier)) {
        level gameobjects::function_8e7cb6f7dd4de4a5(level.flagcarrier, 0);
      } else {
        secondtrace = trace::ray_trace(end, end - (0, 0, height), undefined, contents);

        if(getdvarint(@ "hash_a1028bc0f66ae86", 0)) {
          trace::draw_trace(secondtrace, (1, 0, 0));
        }

        if(outofbounds::ispointinoutofbounds(secondtrace["position"]) || outofbounds::ispointinoutofbounds(secondtrace["position"] + (0, 0, 12)) || gameobjects::function_f87f2e6a9fbe6dfa(secondtrace["position"])) {
          level gameobjects::function_8e7cb6f7dd4de4a5(level.flagcarrier, 0);
        } else if(vectordot(secondtrace["normal"], (0, 0, 1)) > 0.8) {
          candrop = 1;

          if(isDefined(secondtrace["entity"])) {
            if(level gameobjects::function_f324dbe762656555(secondtrace["entity"])) {
              candrop = 0;
            }
          }

          secondtrace["position"] = getclosestpointonnavmesh(secondtrace["position"]);
          level gameobjects::function_8e7cb6f7dd4de4a5(level.flagcarrier, candrop, secondtrace);
        } else {
          level gameobjects::function_8e7cb6f7dd4de4a5(level.flagcarrier, 0);
        }
      }
    } else {
      level gameobjects::function_8e7cb6f7dd4de4a5(level.flagcarrier, 0);
    }

    if(!level.flagcarrier isonground()) {
      level gameobjects::function_8e7cb6f7dd4de4a5(level.flagcarrier, 0);
    }

    waitframe();
  }
}

function function_d0c85b889016c3c5() {
  if(!player::isreallyalive(self)) {
    return;
  }

  if(level.allowCarrierOutlines) {
    self.var_e403791cb9b6226 = outline::function_a60f67cb8f5b4ca5(self, "outlinefill_you_sabattack", #"level_script");
    self.friendlyoutlineid = outline::outlineenableforteam(self, self.team, "outlinefill_friendly_hvt", "level_script", undefined, 1);
    self.var_e82835bccfbadc6d = outline::outlineenableforteam(self, team_utility::getotherteam(self.team), "outlinefill_enemy_hvt", "level_script", undefined, 1);
  }

  if(level.allowCarrierVFX) {
    if(!self.var_5ca4ed51593cd9a9) {
      self.var_5ca4ed51593cd9a9 = spawn("script_model", self gettagorigin("j_spineupper"));
      self.var_5ca4ed51593cd9a9 setModel("tag_origin");
      self.var_5ca4ed51593cd9a9 linkTo(self, "j_spineupper", (0, 0, 0), (0, 0, 0));
      waitframe();
      var_6537932273987e46 = utility::getfx("vfx_sat_sabotage_carry_wm");

      foreach(player in level.players) {
        if(isDefined(self.var_5ca4ed51593cd9a9) && player != self) {
          playfxontagforclients(var_6537932273987e46, self.var_5ca4ed51593cd9a9, "tag_origin", player);
          waitframe();
        }
      }

      playfxontagforclients(utility::getfx("vfx_sat_sabotage_carry_vm"), self.var_5ca4ed51593cd9a9, "tag_origin", self);
    }

    thread function_6b15d23f205cfa42(self.var_5ca4ed51593cd9a9);
  }
}

function function_c879062a01f8630a() {
  if(self.friendlyoutlineid && self.var_e82835bccfbadc6d) {
    outline::outlinedisable(self.friendlyoutlineid, self);
    outline::outlinedisable(self.var_e82835bccfbadc6d, self);
    outline::function_415935581857e2e(self.var_e403791cb9b6226, self);
    self.var_e403791cb9b6226 = undefined;
  }
}

function private function_6b15d23f205cfa42(var_5ca4ed51593cd9a9) {
  utility::waittill_any_ents(self, "death_or_disconnect", self, "flag_state_changed", level, "game_ended");

  if(self) {
    var_6537932273987e46 = utility::getfx("vfx_sat_sabotage_carry_wm");

    foreach(player in level.players) {
      if(var_5ca4ed51593cd9a9) {
        stopfxontagforclients(var_6537932273987e46, var_5ca4ed51593cd9a9, "tag_origin", player);
      }
    }

    if(var_5ca4ed51593cd9a9) {
      stopfxontagforclients(utility::getfx("vfx_sat_sabotage_carry_vm"), var_5ca4ed51593cd9a9, "tag_origin", self);
    }
  }

  if(var_5ca4ed51593cd9a9) {
    var_5ca4ed51593cd9a9 delete();
  }
}

function private function_21396bf10feb0abc(params) {
  player = params.streakinfo.owner;

  if(level.flagcarrier == player && killstreak::isremotekillstreak(params.streakinfo.streakname)) {
    if(params.streakinfo.streakname == "valkyrie_rocket") {
      player waittill(#"hash_c071be8a86256c8b");
      stopfxontagforclients(utility::getfx("vfx_sat_sabotage_carry_vm"), player.var_5ca4ed51593cd9a9, "tag_origin", player);
      player waittill(#"hash_769534f8253e5aa7");
      player thread function_13ef779f2072686d();
      return;
    }

    stopfxontagforclients(utility::getfx("vfx_sat_sabotage_carry_vm"), player.var_5ca4ed51593cd9a9, "tag_origin", player);
  }
}

function private function_27227e27fae8f0c4(params) {
  player = params.streakinfo.owner;
  var_efc75a327ba957ce = killstreak::isremotekillstreak(params.streakinfo.streakname);
  var_54658674a2b26117 = params.streakinfo.streakname == "valkyrie_rocket";

  if(level.flagcarrier == player && player::isreallyalive(player) && !var_54658674a2b26117 && var_efc75a327ba957ce) {
    player thread function_13ef779f2072686d();
  }
}

function private function_13ef779f2072686d() {
  if(level.flagcarrier == self && self.var_5ca4ed51593cd9a9 && player::isreallyalive(self)) {
    playfxontagforclients(utility::getfx("vfx_sat_sabotage_carry_vm"), self.var_5ca4ed51593cd9a9, "tag_origin", self);
  }
}

function function_514552107a968cb5(var_3621574dee72ee47) {
  if(var_3621574dee72ee47) {
    var_e1a2fb33ee8d25d8 = level.var_452cfd5ccc21543[level.var_7a2ebb4dd0b67273];
  } else if(level.flagRespawnType == 2) {
    var_e1a2fb33ee8d25d8 = level.var_452cfd5ccc21543[0];
  } else {
    var_e1a2fb33ee8d25d8 = level.var_7a2ebb4dd0b67273 == level.var_452cfd5ccc21543.size - 1 ? level.var_452cfd5ccc21543[0] : level.var_452cfd5ccc21543[level.var_7a2ebb4dd0b67273 + 1];
  }

  self.var_843012416f04a9f1 = spawn("script_model", var_e1a2fb33ee8d25d8.origin);
  self.var_843012416f04a9f1.offset3d = (0, 0, 15);
  self.var_843012416f04a9f1.objid = objidpoolmanager::requestobjectiveid();
  self.var_843012416f04a9f1 function_f67d5b77f43a583a(self.var_843012416f04a9f1.objid, &"mp_ingame_only/obj_next_caps");
  objidpoolmanager::function_4c19b2a4563b489(self.var_843012416f04a9f1.objid, 1);
  objidpoolmanager::objective_set_pulsate(self.var_843012416f04a9f1.objid, 1);
  objective_objectiveid(self.var_843012416f04a9f1.objid, 2);
}

function function_7862798ff616d461() {
  if(isDefined(self.var_843012416f04a9f1)) {
    objidpoolmanager::returnobjectiveid(self.var_843012416f04a9f1.objid);
    self.var_843012416f04a9f1 delete();
    self.var_843012416f04a9f1 = undefined;
  }
}

function function_e5d4d794d013eeec() {
  self.offset3d = (0, 0, 15);
  self.var_1c94978644faa280 = objidpoolmanager::requestobjectiveid();
  function_f67d5b77f43a583a(self.var_1c94978644faa280, &"mp_ingame_only/obj_take_caps");
  objidpoolmanager::function_6dfdf7da8037a1ee(self.var_1c94978644faa280);
  objidpoolmanager::function_a9c7f671147b1e21(self.var_1c94978644faa280, "icon_small_medium");
  function_5a1f9b4d7de0b23b(self.var_1c94978644faa280, 1);
  objective_objectiveid(self.var_1c94978644faa280, 12);
}

function function_f67d5b77f43a583a(objid, objlabel) {
  objective_setbackground(objid, 0);
  objective_setzoffset(objid, 45);
  objective_position(objid, self.origin + self.offset3d);
  objective_state(objid, "current");
  objective_setplayintro(objid, 0);
  objective_setownerteam(objid, "neutral");
  objidpoolmanager::function_cb0a84ff942b7af4(objid, 0);
  function_60375dd8364de99a(objid, "sat_ui_sabattack_icon_waypoint_emp", objlabel);
}

function function_104e4861525d1597() {
  if(isDefined(self.var_1c94978644faa280)) {
    objidpoolmanager::returnobjectiveid(self.var_1c94978644faa280);
    self.var_1c94978644faa280 = undefined;
  }
}

function function_6e2cefae6bac0751() {
  self.offset3d = (0, 0, 35);
  self.objidnumfriend = objidpoolmanager::requestobjectiveid();

  if(isDefined(self.objidnumfriend)) {
    function_d3230295f92e7522(self.objidnumfriend, &"mp_ingame_only/obj_protect_caps");
    objective_removeallfrommask(self.objidnumfriend);

    foreach(player in teams::getteamdata(self.team, "players")) {
      if(player != self) {
        objective_addclienttomask(self.objidnumfriend, player);
      }
    }

    objidpoolmanager::function_a9c7f671147b1e21(self.objidnumfriend, "icon_small_medium");
    objective_showtoplayersinmask(self.objidnumfriend);
    function_eb48368e1cb0b7c(self.objidnumfriend, 1);
    objective_setspecialobjectivedisplay(self.objidnumfriend, 1);
    objective_setenemylabel(self.objidnumfriend, &"mp_ingame_only/obj_kill_caps");
  }

  self.objidnumenemy = objidpoolmanager::requestobjectiveid();

  if(isDefined(self.objidnumenemy)) {
    function_d3230295f92e7522(self.objidnumenemy, &"mp_ingame_only/obj_kill_caps");

    foreach(var_dc14799d14fca3b8 in team_utility::getenemyteams(self.team)) {
      objidpoolmanager::objective_teammask_addtomask(self.objidnumenemy, var_dc14799d14fca3b8);
    }

    objidpoolmanager::function_a9c7f671147b1e21(self.objidnumenemy, "icon_small_medium");
    function_90a7a0e6b30de7b9(self.objidnumenemy, 1);
  }

  function_5a1f9b4d7de0b23b(self.objidnumfriend, 1);
  function_5a1f9b4d7de0b23b(self.objidnumenemy, 1);
  thread function_7281fdab5e394d4();
}

function function_60375dd8364de99a(objid, objicon, objlabel) {
  objective_icon(objid, objicon);
  objective_setlabel(objid, objlabel);
}

function function_d3230295f92e7522(objid, objlabel) {
  objective_setbackground(objid, 0);
  objective_setzoffset(objid, 30);
  objective_position(objid, self getEye() + self.offset3d);
  objective_state(objid, "active");
  objective_setplayintro(objid, 0);
  objective_setownerteam(objid, self.team);
  objective_objectiveid(objid, 12);
  function_60375dd8364de99a(objid, "sat_ui_sabattack_icon_waypoint_emp", objlabel);
  waitframe();
  objective_state(objid, "current");
}

function function_7281fdab5e394d4() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self notify(#"hash_be6e93c793773faf");
  self endon(#"hash_be6e93c793773faf");

  if(!isDefined(level.objpingdelay)) {
    level.objpingdelay = 0;
  }

  previousupdatetime = gettime();

  while(isDefined(self.objidnumfriend)) {
    objpos = self getEye() + self.offset3d;
    objidpoolmanager::update_objective_position(self.objidnumfriend, objpos);
    objective_ping(self.objidnumfriend);
    currtime = gettime();

    if(currtime - previousupdatetime >= level.objpingdelay * 1000) {
      objidpoolmanager::update_objective_position(self.objidnumenemy, objpos);
      objective_ping(self.objidnumenemy);
      previousupdatetime = currtime;

      if(level.flagcarrier) {
        level.flagcarrier.botorigin = level.flagcarrier.origin;

        if(level.var_9846a3db6f6a3006) {
          level.flagcarrier thread function_1df70f0216bd2e0b();
        }
      }
    }

    waitframe();
  }
}

function function_af496cff2a931ca3() {
  if(isDefined(self.objidnumfriend)) {
    objidpoolmanager::returnobjectiveid(self.objidnumfriend);
    self.objidnumfriend = undefined;
  }

  if(isDefined(self.objidnumenemy)) {
    objidpoolmanager::returnobjectiveid(self.objidnumenemy);
    self.objidnumenemy = undefined;
  }
}

function function_10ed552162ebaaef() {
  level.axiszone = [];
  level.allieszone = [];
  level.allzones = [];

  foreach(zone in level.var_e1221a6f06aed99d) {
    level.axiszone[level.axiszone.size] = function_a4990479674e4e61(zone, game["defenders"], zone.script_noteworthy, "axis");
  }

  foreach(zone in level.var_99514dc2cb317036) {
    level.allieszone[level.allieszone.size] = function_a4990479674e4e61(zone, game["attackers"], zone.script_noteworthy, "allies");
  }

  level.allzones = arraycombine(level.allzones, level.axiszone);
  level.allzones = arraycombine(level.allzones, level.allieszone);
  function_c14570348203e217();

  if(level.var_dfca4b32020d8029) {
    thread function_6be2a4a5a41450a8();
  }
}

function function_3acc256f1efdef30(array, zoneid) {
  switch (zoneid) {
    case #"hash_31103fbc01bd840c":
      return array[0];
    case #"hash_311042bc01bd88c5":
      return array[1];
    case #"hash_311041bc01bd8732":
      return array[2];
    default:
      return array[2];
  }
}

function function_5554ab8201222244(objkey) {
  switch (objkey) {
    case #"hash_31103fbc01bd840c":
      return 3;
    case #"hash_311042bc01bd88c5":
      return 5;
    case #"hash_311041bc01bd8732":
      return 7;
    default:
      return;
  }
}

function function_4ba16d9b6cfd7b6c(objkey) {
  switch (objkey) {
    case #"hash_31103fbc01bd840c":
      return 1;
    case #"hash_311042bc01bd88c5":
      return 2;
    case #"hash_311041bc01bd8732":
      return 3;
    default:
      return;
  }
}

function function_8939957941a74c42(influencer) {
  if(isDefined(self.spawninfluencers[influencer])) {
    foreach(var_487eb02e544d3e8b in self.spawninfluencers[influencer]) {
      spawnlogic::removespawninfluencer(var_487eb02e544d3e8b);
    }

    self.spawninfluencers[influencer] = undefined;
  }
}

function function_95fda8f983774ae2(enabled, spawn_set, influencer) {
  if(!enabled) {
    function_8939957941a74c42(influencer);
    return;
  }

  if(isDefined(self.spawninfluencers[influencer])) {
    return;
  }

  self.spawninfluencers[influencer] = [];

  foreach(set in self.spawnsets[spawn_set]) {
    if(!spawnlogic::function_a61d7f2f7cf23a88(set)) {
      continue;
    }

    var_487eb02e544d3e8b = spawnlogic::addspawninfluencer(influencer, self.trigger.origin);
    spawnlogic::influencersetspawnpointlist(var_487eb02e544d3e8b, set);
    self.spawninfluencers[influencer][self.spawninfluencers[influencer].size] = var_487eb02e544d3e8b;
  }
}

function function_54252dbc1f58fce3(locked) {
  function_95fda8f983774ae2(locked, #"locked", #"hash_55ac03d620e3c019");
  function_95fda8f983774ae2(!locked, #"locked", #"hash_4bd73b4f0c33be74");
  function_95fda8f983774ae2(locked, #"unlocked", #"hash_ad553d4ee4b0de19");
  function_95fda8f983774ae2(!locked, #"unlocked", #"hash_eb9f1ad7b54d88fe");
}

function function_a4990479674e4e61(trigger, team, zoneid, var_e97a088a26b9670c) {
  var_82f63cdf6824b925 = spawn("script_model", trigger.origin);
  var_82f63cdf6824b925.ownerteam = team;
  var_82f63cdf6824b925 setModel("sabattack_zone_script_fx_origin");
  var_82f63cdf6824b925.origin = trigger.origin;
  var_82f63cdf6824b925.trigger = trigger;
  var_82f63cdf6824b925.zoneid = zoneid;
  var_82f63cdf6824b925.var_e97a088a26b9670c = var_e97a088a26b9670c;
  var_82f63cdf6824b925.var_c078c56a993c121a = 0;
  var_82f63cdf6824b925.var_144d9d8ca44ad231 = function_5554ab8201222244(zoneid);
  var_82f63cdf6824b925.var_213e2a6962ebb9f4 = [];
  thread function_c7145cb501602c1d(var_82f63cdf6824b925);
  waitframe();
  var_82f63cdf6824b925 setscriptablepartstate("main", var_82f63cdf6824b925.ownerteam);
  var_82f63cdf6824b925.spawnsets = [];
  var_82f63cdf6824b925.spawnsets[#"unlocked"] = [function_3acc256f1efdef30([#"hash_77506d1cb37264d1", #"hash_2644a8ad0017392"], zoneid), function_3acc256f1efdef30([#"hash_3d8f0856e2e38565", #"hash_c1b8b2ed70a57a72"], zoneid)];
  var_82f63cdf6824b925.spawnsets[#"locked"] = [function_3acc256f1efdef30([#"hash_b6492d9d4a74cad6", #"hash_c9fa282f29326f89"], zoneid), function_3acc256f1efdef30([#"hash_78519b1b24eb3276", #"hash_78519b1b24eb3276"], zoneid)];
  var_82f63cdf6824b925.spawninfluencers = [];
  var_82f63cdf6824b925 function_54252dbc1f58fce3(0);
  var_82f63cdf6824b925 thread function_928da2a8f72771de();
  return var_82f63cdf6824b925;
}

function function_c7145cb501602c1d(var_82f63cdf6824b925) {
  var_82f63cdf6824b925.offset3d = (0, 0, 120);
  objidnum = objidpoolmanager::requestobjectiveid();
  var_82f63cdf6824b925.objidnum = objidnum;
  objidpoolmanager::function_6dfdf7da8037a1ee(objidnum);
  objidpoolmanager::function_a9c7f671147b1e21(objidnum, "icon_small_medium");
  objective_setbackground(objidnum, 0);
  objective_position(objidnum, var_82f63cdf6824b925.origin + var_82f63cdf6824b925.offset3d);
  objective_state(objidnum, "current");
  objective_setplayintro(objidnum, 0);
  objective_setownerteam(objidnum, var_82f63cdf6824b925.ownerteam);
  objective_objectiveid(objidnum, var_82f63cdf6824b925.var_144d9d8ca44ad231);
  function_60375dd8364de99a(objidnum, "icon_sat_waypoint_dom_" + var_82f63cdf6824b925.zoneid, "zone");
  objidpoolmanager::update_objective_setfriendlylabel(objidnum, &"mp_ingame_only/obj_defend_caps");
  objidpoolmanager::update_objective_setenemylabel(objidnum, &"mp_ingame_only/obj_target_caps");
}

function function_928da2a8f72771de() {
  level endon(#"game_ended");
  self endon(#"flag_state_changed");

  while(true) {
    self.trigger waittill(#"trigger", player);

    if(isDefined(level.var_e4d7f49e8039a388)) {
      wait 0.1;
      continue;
    }

    if(!isPlayer(player) || !player::isreallyalive(player) || player != level.flagcarrier || !player.var_315591fe0a474c48 || player.team == self.ownerteam) {
      continue;
    }

    game["sabattack_dlogs"].var_dea243d0ec7da0f8 = player.origin;
    player.var_ff37a8d694120230 = undefined;
    level function_57af2e919b37686c();
    player notify(#"hash_c771aa21f4708079");
    player thread points::doscoreevent(#"sabattack_capture_sector");

    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
      if(isDefined(player.leaderboarddata["overcharge_count"])) {
        player.leaderboarddata["overcharge_count"] = player.leaderboarddata["overcharge_count"] + 1;
      }

      if(isDefined(level.leaderboardfunc["overcharge_count"])) {
        [[level.leaderboardfunc["overcharge_count"]]](player, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:x24>");

      if(isDefined(player.pers["overcharge_count"])) {
        player.pers["overcharge_count"] = player.pers["overcharge_count"] + 1;
      }
    }

    player codcasterclientmatchdata::function_8ecc753b54a5740f(24, 1);
    codcaster_utils::function_3038b6eafc46c037(26, player.team, player getentitynumber(), function_4ba16d9b6cfd7b6c(self.zoneid));
    player stats::setextrascore0(player.pers["overcharge_count"]);
    thread function_8242fda9573c7b9f(self.var_213e2a6962ebb9f4);
    level gameobjects::function_8e7cb6f7dd4de4a5(player, 0);
    thread function_8cc2b4ccaff93a9c(player);

    if(level.zoneEMPEffect) {
      thread function_b3e6ffa20ba846bf(player);
    }

    level.flagstate = "captured";
    player notify(#"flag_state_changed");
    level notify(#"flag_state_changed");
    wait 1;
  }
}

function function_8cc2b4ccaff93a9c(flagcarrier) {
  level endon(#"game_ended");
  rewardteam = game_utility_mp::getotherteam(self.ownerteam)[0];
  self.var_c078c56a993c121a++;
  game["sabattack_dlogs"].var_e6c482ba3007ac85[self.var_e97a088a26b9670c][self.zoneid]++;
  thread hud_util::showsplashtoallexceptteam(self.ownerteam, "sabattack_zone_captured_friendly", undefined, undefined, undefined, undefined, level.gametypebundle.var_e662dd7f27d462eb);
  thread hud_util::showsplashtoallexceptteam(rewardteam, "sabattack_zone_captured_enemy", undefined, undefined, undefined, undefined, level.gametypebundle.var_e662dd7f27d462eb);
  dialog::statusdialog("zone_sabotage", rewardteam, "flag");
  dialog::statusdialog("zone_sabotage_enemy", self.ownerteam, "flag");
  challenges::function_a3678ff124a05f01(flagcarrier);
  gamescore::giveteamscoreforobjective(rewardteam, level.var_5d262b8d4fdf6b84, 0, undefined, 1);
  thread function_871edcd623d8244(5, 1);
  thread function_9487c9bc98d4cc91(#"hash_b30cc61e8dad9ed1", team_utility::getotherteam(self.ownerteam));
  thread function_9487c9bc98d4cc91(#"hash_1e4ef0ac270cddb", self.ownerteam);

  if(level.var_dbeaf99627787f48) {
    level thread function_255652fc7d46d8f3(rewardteam);
  }

  self setscriptablepartstate("main", "explode");

  if(game["teamScores"][rewardteam] == level.var_6434d01794d3f898 && !level.var_c1ac9852af29ae0) {
    level function_a14deb691144654e();
    level notify(#"hash_ec29001269f7bfb5");
  }

  if(level.var_dd42bed3367cf763) {
    waitframe();
    level ontimelimit();
  }

  wait 0.5;
  level thread function_55879e89b9e74573(self.ownerteam);
}

function function_8242fda9573c7b9f(var_b8d7b388c39094d8) {
  level endon(#"game_ended");
  var_a4020b90a4634fc4 = gettime() - 10000;

  foreach(Assist in var_b8d7b388c39094d8) {
    if(Assist.timestamp > var_a4020b90a4634fc4 && Assist.player != level.flagcarrier) {
      Assist.player thread points::doscoreevent(#"sabattack_capture_assist");
    }
  }
}

function private function_b3e6ffa20ba846bf(var_c1cb56f935ab36ce) {
  position = self.origin + (0, 0, 10);
  var_939069e9b04b3fab = 0;
  ents = emp_debuff::empdebuff_get_emp_ents(position, level.var_ed5e3594465c7efc);
  objweapon = makeweapon("emp_grenade_mp");

  foreach(ent in ents) {
    if(isPlayer(ent)) {
      continue;
    }

    entowner = ent.owner;

    if(isDefined(entowner)) {
      if(!player_utility::playersareenemies(var_c1cb56f935ab36ce, entowner)) {
        continue;
      }
    }

    data = damage_utility::packdamagedata(var_c1cb56f935ab36ce, ent, 1, objweapon, "MOD_EXPLOSIVE", var_c1cb56f935ab36ce, position);
    data.var_33336f93dcce45c9 = 0;
    data.scoreevent = data.victim.bundle.empedscoreevent;
    thread function_8414fd72ca678da3(data);
    var_939069e9b04b3fab++;
  }

  if(var_939069e9b04b3fab >= 3) {
    var_c1cb56f935ab36ce thread points::doscoreevent(#"emp_triple_disrupt");
  }

  players = getplayersinradius(position, level.var_ed5e3594465c7efc);

  foreach(player in players) {
    if(!player emp_debuff::can_be_empd()) {
      continue;
    }

    if(!player_utility::playersareenemies(var_c1cb56f935ab36ce, player)) {
      continue;
    }

    data = damage_utility::packdamagedata(var_c1cb56f935ab36ce, player, 1, objweapon, "MOD_EXPLOSIVE", var_c1cb56f935ab36ce, position);
    data.scoreevent = #"emped_player";
    thread _emp_grenade_apply_player(data);
  }
}

function private function_8414fd72ca678da3(data) {
  emp_debuff::apply_emp_struct(data);
  _emp_grenade_end_early(data, level.zoneEMPDuration);

  if(isDefined(data.victim)) {
    data.victim emp_debuff::remove_emp();
  }
}

function private _emp_grenade_apply_player(data) {
  emp_debuff::apply_emp_struct(data);
  gamescore::trackdebuffassist(data.attacker, data.victim, data.objweapon.basename);
  data.victim emp_debuff::play_emp_scramble(level.zoneEMPScrambleIntensity);
  data.victim.var_5fc9c035a82359d6 = {
    #weaponobj: data.objweapon
  };
  telemetry_mp::function_594cbdc6a4d8098a(data.victim, data.attacker, data.objweapon, data.var_9577343e6ed74769);

  if(level.empgrenadesettings.var_d6d91677cc8d3dac) {
    data.victim shellshock_utility_cpmp::_shellshock(%"emp", #"stun", level.zoneEMPDuration, 1);
  }

  _emp_grenade_end_early(data, level.zoneEMPDuration);

  if(isDefined(data.victim)) {
    data.victim.var_5fc9c035a82359d6 = undefined;
    telemetry_mp::function_edb43d25c7bd56c6(data.victim, data.objweapon, data.var_9577343e6ed74769);
    data.victim emp_debuff::remove_emp();
    data.victim emp_debuff::stop_emp_scramble(level.zoneEMPScrambleIntensity);

    if(player::isreallyalive(data.attacker)) {
      gamescore::untrackdebuffassist(data.attacker, data.victim, data.objweapon.basename);
    }
  }
}

function private _emp_grenade_end_early(data, duration) {
  data.victim endon(#"death_or_disconnect");
  level endon(#"game_ended");
  wait duration;
}

function function_949376910ff35c27(var_8c68f220eeb40c9d, var_b8ed9617b1ca8064) {
  if(isDefined(var_8c68f220eeb40c9d)) {
    foreach(zone in var_8c68f220eeb40c9d) {
      objective_state(zone.objidnum, "current");
    }
  }

  if(isDefined(var_b8ed9617b1ca8064)) {
    foreach(zone in var_b8ed9617b1ca8064) {
      objective_state(zone.objidnum, "active");
      calloutmarkerping::function_73084f64fa34a5a8(zone.objidnum);
    }
  }
}

function function_55879e89b9e74573(var_95d8132fd4531c09) {
  self endon(#"game_ended");

  foreach(zone in level.allzones) {
    if(zone.ownerteam == var_95d8132fd4531c09) {
      zone setscriptablepartstate("main", "disabled");
    }

    zone.var_213e2a6962ebb9f4 = [];
  }

  wait level.flagRespawnTime;

  foreach(zone in level.allzones) {
    if(zone.ownerteam == var_95d8132fd4531c09) {
      zone setscriptablepartstate("main", zone.ownerteam);
    }
  }
}

function function_c14570348203e217() {
  if(level.zoneHideOnNeutral) {
    function_949376910ff35c27(undefined, level.axiszone);
    function_949376910ff35c27(undefined, level.allieszone);
    return;
  }

  function_949376910ff35c27(level.axiszone, undefined);
  function_949376910ff35c27(level.allieszone, undefined);
}

function function_d239cda79ff15a4e() {
  game["sabattack_dlogs"].var_e6c482ba3007ac85 = [];
  game["sabattack_dlogs"].var_e6c482ba3007ac85["axis"]["a"] = 0;
  game["sabattack_dlogs"].var_e6c482ba3007ac85["axis"]["b"] = 0;
  game["sabattack_dlogs"].var_e6c482ba3007ac85["allies"]["a"] = 0;
  game["sabattack_dlogs"].var_e6c482ba3007ac85["allies"]["b"] = 0;
  game["sabattack_dlogs"].var_c8eddfcfab3ad0b0 = "neutral";
  game["sabattack_dlogs"].var_dea243d0ec7da0f8 = [0, 0, 0];
}

function function_cbb49677d69f752(players, axis) {
  var_b5cc40245ad96ba7 = [];

  foreach(player in players) {
    if(player::isreallyalive(player)) {
      var_b5cc40245ad96ba7[var_b5cc40245ad96ba7.size] = player.origin[axis];
    }
  }

  return var_b5cc40245ad96ba7;
}

function function_f4a4d0fb9cf70cb4(players) {
  var_400293aed908c694 = [];

  foreach(player in players) {
    if(player::isreallyalive(player)) {
      unoid = player getplayerunoid();
      unoid = unoid != "-1" && unoid != "" ? unoid : player.clientid;
      var_400293aed908c694[var_400293aed908c694.size] = unoid;
    }
  }

  return var_400293aed908c694;
}

function function_99240e28810e170a(flagstate) {
  var_57e751c3de406314 = level.teamdata[game["defenders"]]["players"];
  var_a071833d06ad3d6f = level.teamdata[game["attackers"]]["players"];
  var_340de713e7d3fc45 = function_cbb49677d69f752(var_57e751c3de406314, 0);
  var_340de613e7d3fa12 = function_cbb49677d69f752(var_57e751c3de406314, 1);
  var_dd78bd45e525c738 = function_f4a4d0fb9cf70cb4(var_57e751c3de406314);
  var_aa987a9339b19d7a = function_cbb49677d69f752(var_a071833d06ad3d6f, 0);
  var_aa987b9339b19fad = function_cbb49677d69f752(var_a071833d06ad3d6f, 1);
  var_a01e523347d680d = function_f4a4d0fb9cf70cb4(var_a071833d06ad3d6f);
  dlog_recordevent("dlog_event_mp_sabattack_objective_state", ["player_axis_pos_x", var_340de713e7d3fc45 ?? [], "player_axis_pos_y", var_340de613e7d3fa12 ?? [], "player_axis_uno_id", var_dd78bd45e525c738 ?? [], "player_allies_pos_x", var_aa987a9339b19d7a ?? [], "player_allies_pos_y", var_aa987b9339b19fad ?? [], "player_allies_uno_id", var_a01e523347d680d ?? [], "flag_owner", game["sabattack_dlogs"].var_c8eddfcfab3ad0b0 ?? "undefined", "flag_pos_x", game["sabattack_dlogs"].var_dea243d0ec7da0f8[0] ?? 0, "flag_pos_y", game["sabattack_dlogs"].var_dea243d0ec7da0f8[1] ?? 0, "flag_state", flagstate ?? "undefined", "flag_origin_id", game["sabattack_dlogs"].var_ec2e9e1d669b22e5 ?? 0, "flag_carrier_id", game["sabattack_dlogs"].var_ea5ee11260856ef3 ?? 0, "objective_axis_a", game["sabattack_dlogs"].var_e6c482ba3007ac85["axis"]["a"] ?? 0, "objective_axis_b", game["sabattack_dlogs"].var_e6c482ba3007ac85["axis"]["b"] ?? 0, "objective_allies_a", game["sabattack_dlogs"].var_e6c482ba3007ac85["allies"]["a"] ?? 0, "objective_allies_b", game["sabattack_dlogs"].var_e6c482ba3007ac85["allies"]["b"] ?? 0]);
}

function function_64313f41694d6fca() {
  var_ff87b9cbd3924d43 = getEntArray("axis_zone", #targetname);
  var_d8129d407d1374dc = getEntArray("allies_zone", #targetname);
  var_b7fe6280f47e8e5d = utility::getStructArray("sabattack_flag");

  if(!var_b7fe6280f47e8e5d) {
    assertmsg("<dev string:xeb>");
  }

  foreach(ent in var_ff87b9cbd3924d43) {
    level.var_e1221a6f06aed99d[ent.script_noteworthy] = ent;
  }

  foreach(ent in var_d8129d407d1374dc) {
    level.var_99514dc2cb317036[ent.script_noteworthy] = ent;
  }

  foreach(var_c6843e36d327776d in var_b7fe6280f47e8e5d) {
    level.var_452cfd5ccc21543[int(var_c6843e36d327776d.script_noteworthy)] = var_c6843e36d327776d;
  }

  level.var_7a2ebb4dd0b67273 = 0;

  if(level.flagRandomizeOrder) {
    level.var_452cfd5ccc21543 = arrayrandomize(level.var_452cfd5ccc21543);
  }
}

function function_8d961c2c2caf232c(player) {
  return player == level.flagcarrier;
}

function function_c99930779b5eece4(victim, attacker) {
  if(!isPlayer(attacker) || !isPlayer(victim) || attacker.team == victim.team) {
    return;
  }

  foreach(zone in level.allzones) {
    var_ea80f21858941a32 = distancesquared(zone.origin, attacker.origin);
    var_6e5e87709df64131 = distancesquared(zone.origin, victim.origin);

    if(zone.ownerteam == attacker.team && var_6e5e87709df64131 < 250000) {
      var_f4f3bf80c2c99870 = {
        #timestamp: gettime(), #player: victim
      };
      zone.var_213e2a6962ebb9f4[zone.var_213e2a6962ebb9f4.size] = var_f4f3bf80c2c99870;
    }

    if(victim == level.flagcarrier && attacker != victim) {
      var_2c6c08ac49465772 = 1;

      if(var_6e5e87709df64131 <= 160000 && zone.ownerteam == attacker.team) {
        var_1a85473017b67823 = 1;
      }
    }

    if(victim != level.flagcarrier) {
      var_95ab8afe4c00afb7 = level.flagcarrier ? distancesquared(zone.origin, level.flagcarrier.origin) : undefined;
      var_95ab8afe4c00afb7 = !var_95ab8afe4c00afb7 && level.var_e4d7f49e8039a388 ? distancesquared(zone.origin, level.var_e4d7f49e8039a388.origin) : var_95ab8afe4c00afb7;
      isinrange = var_ea80f21858941a32 < 105625 && var_95ab8afe4c00afb7 < 105625;
    }

    if(isinrange) {
      attacker thread function_34601cc809766808();

      if(zone.ownerteam == attacker.team) {
        attacker events::function_20a5f572df6afd43();
        break;
      }

      attacker events::function_58da673c1c3fc9f2();
      break;
    }
  }

  if(var_2c6c08ac49465772) {
    scoreevent = var_1a85473017b67823 ? #"sabattack_stopped_short" : #"sabattack_kill_carrier";
    attacker thread points::doscoreevent(scoreevent);
    attacker thread function_34601cc809766808();
    attacker codcasterclientmatchdata::function_8ecc753b54a5740f(25, 1);
  }

  if(attacker == level.flagcarrier) {
    attacker thread points::doscoreevent(#"hash_b90e4a810f4b4b44");
    attacker thread function_34601cc809766808();
    attacker codcasterclientmatchdata::function_8ecc753b54a5740f(26, 1);
    return;
  }

  if(attacker.team == level.flagcarrier.team) {
    var_d7c933cab2b4e44c = distancesquared(level.flagcarrier.origin, attacker.origin);

    if(var_d7c933cab2b4e44c < 105625) {
      attacker thread points::doscoreevent(#"hash_33cff698d896a6a9");
      attacker thread function_34601cc809766808();
    }
  }
}

function function_fc2d3d457e25d10(var_1a33aded090f8dea) {
  game["sabattack_dlogs"].var_ec2e9e1d669b22e5 = 0;

  if(var_1a33aded090f8dea) {
    return level.var_452cfd5ccc21543[0];
  }

  if(level.flagRespawnType == 0) {
    if(level.var_7a2ebb4dd0b67273 == level.var_452cfd5ccc21543.size - 1) {
      level.var_7a2ebb4dd0b67273 = 0;
      return level.var_452cfd5ccc21543[level.var_7a2ebb4dd0b67273];
    } else {
      level.var_7a2ebb4dd0b67273++;
      game["sabattack_dlogs"].var_ec2e9e1d669b22e5 = level.var_7a2ebb4dd0b67273;
    }

    return level.var_452cfd5ccc21543[level.var_7a2ebb4dd0b67273];
  }

  if(level.flagRespawnType == 1) {
    game["sabattack_dlogs"].var_ec2e9e1d669b22e5 = utility::array_random(level.var_452cfd5ccc21543);
    return game["sabattack_dlogs"].var_ec2e9e1d669b22e5;
  }

  if(level.flagRespawnType == 2) {
    return level.var_452cfd5ccc21543[0];
  }

  return level.var_452cfd5ccc21543[0];
}

function function_530d399600e13c30() {
  if(level.flagResetType == 0) {
    return level.var_452cfd5ccc21543[level.var_7a2ebb4dd0b67273];
  }

  if(level.flagResetType == 1) {
    return level.var_452cfd5ccc21543[0];
  }

  return utility::array_random(level.var_452cfd5ccc21543);
}

function private function_6be2a4a5a41450a8() {
  level endon(#"game_ended");
  var_8256c339490c0b2e = (0, 0, 0);
  var_7361d5a4eaefbfca = (0, 0, 0);

  foreach(zone in level.axiszone) {
    var_8256c339490c0b2e += zone.origin;
  }

  foreach(zone in level.allieszone) {
    var_7361d5a4eaefbfca += zone.origin;
  }

  var_8256c339490c0b2e /= level.axiszone.size;
  var_7361d5a4eaefbfca /= level.allieszone.size;
  dist = level.var_82e85a0f5c559b2b;
  var_bcb6bba64a4c0034 = vectorNormalize(var_7361d5a4eaefbfca - var_8256c339490c0b2e);
  var_84b62ce2dcde4bbf = vectorNormalize(var_8256c339490c0b2e - var_7361d5a4eaefbfca);

  foreach(zone in level.axiszone) {
    zone.var_4ed87a63fa709c7a = zone.origin + var_bcb6bba64a4c0034 * dist;
  }

  foreach(zone in level.allieszone) {
    zone.var_4ed87a63fa709c7a = zone.origin + var_84b62ce2dcde4bbf * dist;
  }

  if(getdvarint(@ "hash_5d415a9b26790631", 0)) {
    thread function_db1abc37d70466e5(var_8256c339490c0b2e, var_7361d5a4eaefbfca);
  }

  level.var_492e50e8b77d81bf = function_2f4cda1f126bb632(level.axiszone[0].var_4ed87a63fa709c7a, level.axiszone[1].var_4ed87a63fa709c7a, level.var_452cfd5ccc21543[0].origin);
  level.var_d4d4bb9fa607b4bc = function_2f4cda1f126bb632(level.allieszone[0].var_4ed87a63fa709c7a, level.allieszone[1].var_4ed87a63fa709c7a, level.var_452cfd5ccc21543[0].origin);
}

function private function_cee3f439e8130815() {
  self notify(#"hash_3b98305478eddd4f");
  self endon(#"hash_3b98305478eddd4f");
  level endon(#"game_ended");
  level endon(#"hash_1b1f8349ca64d6b3");
  level endon(#"flag_reset");
  level endon(#"flag_state_changed");

  if(!level.flagcarrier) {
    return;
  }

  var_ea4511335f8fb804 = level.flagcarrier.team == game["defenders"] ? level.axiszone : level.allieszone;

  while(true) {
    if(!level.flagcarrier) {
      wait 5;
      continue;
    }

    var_a6f4f1d28f301d3f = !function_7fa904130e7a9030(var_ea4511335f8fb804[0].var_4ed87a63fa709c7a, var_ea4511335f8fb804[1].var_4ed87a63fa709c7a);

    if(var_a6f4f1d28f301d3f) {
      if(!level.var_8b19ee2132ba7788) {
        level.var_8b19ee2132ba7788 = gettime();
      }

      if(!isDefined(level.var_a660edc4804f8be9[level.flagcarrier.team])) {
        level.var_a660edc4804f8be9[level.flagcarrier.team] = 0;
        level.var_712aadda09e8ccdf[level.flagcarrier.team] = 1000;
      } else {
        var_38ab1a8ecfb1cfbd = gettime();
        level.var_a660edc4804f8be9[level.flagcarrier.team] += var_38ab1a8ecfb1cfbd - level.var_8b19ee2132ba7788;
        level.var_8b19ee2132ba7788 = var_38ab1a8ecfb1cfbd;
        setomnvar("ui_sabattack_anti_stall_timer", int((level.var_2879696b36d50c54 - level.var_a660edc4804f8be9[level.flagcarrier.team]) / 1000) + 1);
        setomnvar("ui_sabattack_anti_stall", 1);

        if(level.var_a660edc4804f8be9[level.flagcarrier.team] > level.var_712aadda09e8ccdf[level.flagcarrier.team]) {
          level.var_712aadda09e8ccdf[level.flagcarrier.team] += 1000;
          level thread function_9487c9bc98d4cc91(#"hash_365ac8ce656cd2a6", game["defenders"]);
          level thread function_9487c9bc98d4cc91(#"hash_365ac8ce656cd2a6", game["attackers"]);
        }
      }

      if(level.var_a660edc4804f8be9[level.flagcarrier.team] > level.var_2879696b36d50c54) {
        level.var_a660edc4804f8be9 = undefined;
        level.var_712aadda09e8ccdf = undefined;
        level.var_8b19ee2132ba7788 = undefined;
        level.flagcarrier function_6d80c45b61f48046();
        level function_3c2004899d2a57c7();
        iprintlnbold(" CARRIER STALLED FOR TOO LONG, RESET EMP!");
        level notify(#"hash_1b1f8349ca64d6b3");
      }
    } else {
      level.var_8b19ee2132ba7788 = undefined;
      setomnvar("ui_sabattack_anti_stall", 0);
    }

    wait 0.2;
  }
}

function private function_7fa904130e7a9030(var_c9b35facffc6728f, var_c9b360acffc674c2) {
  if(!level.flagcarrier) {
    return false;
  }

  var_55a6326df7cfc098 = function_2f4cda1f126bb632(var_c9b35facffc6728f, var_c9b360acffc674c2, level.flagcarrier.origin);
  var_75a5f7d5d7d52b5f = level.flagcarrier.team == game["defenders"] ? level.var_492e50e8b77d81bf : level.var_d4d4bb9fa607b4bc;
  return var_75a5f7d5d7d52b5f * var_55a6326df7cfc098 >= 0;
}

function private function_2f4cda1f126bb632(var_c9b35facffc6728f, var_c9b360acffc674c2, var_b9fc05ed829e4d9b) {
  return (var_c9b360acffc674c2[0] - var_c9b35facffc6728f[0]) * (var_b9fc05ed829e4d9b[1] - var_c9b35facffc6728f[1]) - (var_c9b360acffc674c2[1] - var_c9b35facffc6728f[1]) * (var_b9fc05ed829e4d9b[0] - var_c9b35facffc6728f[0]);
}

function private function_e84ecccbc50e4a9() {
  return abs(game["teamScores"]["axis"] - game["teamScores"]["allies"]);
}

function private function_7e2f4f34e9f6e6ec(dialog, team, group) {
  if(level.var_d6fa458e88929c45) {
    return;
  }

  if(!level.var_63dcf652e83b7179[dialog] || level.var_63dcf652e83b7179[dialog] < gettime()) {
    dialog::statusdialog(dialog, team, group);
    level notify(dialog + "timeout");
    waitframe();
    level.var_63dcf652e83b7179[dialog] = gettime() + level.var_b3771cb2c2c65592 * 1000;
    level thread function_3ae8ebe3ee4df4f3(dialog);
  }
}

function private function_3ae8ebe3ee4df4f3(dialog) {
  level endon(#"game_ended");
  level endon(dialog + "timeout");
  wait level.var_b3771cb2c2c65592;
  level.var_63dcf652e83b7179[dialog] = undefined;
}

function function_9487c9bc98d4cc91(var_32f86a0cb2435e56, team, var_f27652a61981188d) {
  level endon(#"game_ended");

  foreach(player in level.players) {
    if(player.team == team && player != var_f27652a61981188d) {
      player playlocalsound(var_32f86a0cb2435e56);
    }
  }
}

function function_871edcd623d8244(flagstate, var_bd6746070c636f69) {
  level endon(#"game_ended");

  foreach(player in level.players) {
    player setclientomnvar("ui_sabattackDebugFlagState", flagstate);
    player setclientomnvar("ui_sabattackDebugSectorState", var_bd6746070c636f69);
    var_1898cac3650f0c04 = level.axiszone[0].ownerteam == player.team ? level.axiszone[0].var_c078c56a993c121a : level.allieszone[0].var_c078c56a993c121a;
    var_1898cdc3650f129d = level.axiszone[1].ownerteam == player.team ? level.axiszone[1].var_c078c56a993c121a : level.allieszone[1].var_c078c56a993c121a;
    enemya = level.axiszone[0].ownerteam == player.team ? level.allieszone[0].var_c078c56a993c121a : level.axiszone[0].var_c078c56a993c121a;
    enemyb = level.axiszone[1].ownerteam == player.team ? level.allieszone[1].var_c078c56a993c121a : level.axiszone[1].var_c078c56a993c121a;
    player setclientomnvar("ui_sabattackFriendlySectorA", var_1898cac3650f0c04);
    player setclientomnvar("ui_sabattackFriendlySectorB", var_1898cdc3650f129d);
    player setclientomnvar("ui_sabattackEnemySectorA", enemya);
    player setclientomnvar("ui_sabattackEnemySectorB", enemyb);
  }
}

function function_bc6064256266ab6b(var_90555ca669ccfcf5) {
  level endon(#"game_ended");
  self endon(#"flag_state_changed");

  while(true) {
    cylinder(var_90555ca669ccfcf5, var_90555ca669ccfcf5 + (0, 0, 60), 20, (0, 1, 0), 0, 10);
    wait 0.01;
  }
}

function function_6d90b52e7f66709a() {
  player = level.player;
  player_origin = player getorigin();
  string_position = "<dev string:x144>" + int(player_origin[0]) + "<dev string:x146>" + int(player_origin[1]) + "<dev string:x146>" + int(player_origin[2]) + "<dev string:x149>";
  function_3bc604f9c0efa918(string_position);
  iprintlnbold("<dev string:x14b>");
}

function function_db1abc37d70466e5(var_f68a7c359ba2b192, var_31c0ae991ef770e6) {
  level endon(#"game_ended");

  while(true) {
    foreach(zone in level.axiszone) {
      cylinder(zone.origin, zone.origin + (0, 0, 80), 60, (0, 0, 1), 0, 1);
      line(zone.origin, zone.var_4ed87a63fa709c7a, (1, 1, 0), 1);
    }

    foreach(zone in level.allieszone) {
      cylinder(zone.origin, zone.origin + (0, 0, 80), 60, (1, 0, 0), 0, 1);
      line(zone.origin, zone.var_4ed87a63fa709c7a, (1, 1, 0), 1);
    }

    line(var_f68a7c359ba2b192, var_31c0ae991ef770e6, (0, 1, 0), 1);
    line(level.axiszone[0].var_4ed87a63fa709c7a, level.axiszone[1].var_4ed87a63fa709c7a, (0, 0, 1), 1);
    line(level.allieszone[0].var_4ed87a63fa709c7a, level.allieszone[1].var_4ed87a63fa709c7a, (1, 0, 0), 1);

    if(level.var_a660edc4804f8be9["<dev string:x170>"]) {
      printtoscreen2d(200, 1000, "<dev string:x175>" + level.var_a660edc4804f8be9["<dev string:x170>"] / 1000 + "<dev string:x189>", (1, 0, 0), 2, 1);
    }

    if(level.var_a660edc4804f8be9["<dev string:x193>"]) {
      printtoscreen2d(200, 1050, "<dev string:x19a>" + level.var_a660edc4804f8be9["<dev string:x193>"] / 1000 + "<dev string:x189>", (0, 0, 1), 2, 1);
    }

    waitframe();
  }
}

# /