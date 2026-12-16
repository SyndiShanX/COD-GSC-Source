/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\sharp.gsc
******************************************/

#using script_11083f13727030d8;
#using script_19aec99df234f03a;
#using script_353e34c229ca1589;
#using script_37a945f9ae16cee7;
#using script_3c8ea7f78632414c;
#using script_49ad4836e54c2e6b;
#using script_49e4a4c208f44b76;
#using script_762e73cd6088bff;
#using scripts\common\callbacks;
#using scripts\common\script;
#using scripts\mp\class;
#using scripts\mp\gameobjects;
#using scripts\mp\gamescore;
#using scripts\mp\gametypes\common;
#using scripts\mp\globallogic;
#using scripts\mp\hud_message;
#using scripts\mp\rank;
#using scripts\mp\spawnlogic;

#namespace sharp;

function main() {
  globallogic::init();
  globallogic::setupcallbacks();
  allowed[0] = game_utility::getgametype();
  gameobjects::main(allowed);
  level.initializematchrules = &initializematchrules;
  [[level.initializematchrules]]();
  level thread game_utility_mp::reinitializematchrulesonmigration();
  updategametypedvars();
  callback::add(#"player_spawned", &onspawnplayer);
  level.onstartgametype = &onstartgametype;
  level.onplayerconnect = &onplayerconnect;
  level.getspawnpoint = &getspawnpoint;
  level.onnormaldeath = &onnormaldeath;
  level.onplayerdamaged = &onplayerdamaged;

  if(level.teambased) {
    level.var_2d8ab98961edff5f = &function_d2471cd15336248e;
  }

  if(!level.var_b9f5b44894d6b0f3) {
    level.onplayerscore = &onplayerscore;
  } else {
    callback::add(#"hash_5e4c0033a7bbd7f", &function_ef0acd4723e11f20);
  }

  level.didhalfscorevoboost = 0;

  thread function_217a0b1e58bb9a8();

  level.denyclasschoice = 1;
  level.bypassclasschoicefunc = &class::alwaysgamemodeclass;
  level.loadout_changes = 0;
  createloadouts();
  function_ddce29e0356a0b59();
  thread function_cdc6fded985fe9e0();
  thread function_8dd96fb865cf434d();
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata(1);
  level.ladderindex = getmatchrulesdata("gunData", "ladderIndex");
}

function updategametypedvars() {
  common::updatecommongametypedvars();
  setdvarifuninitialized(@ "hash_94084550cb0f64e7", 1.2, 1, 2);
  setDvar(@ "hash_b7318d7f06303895", 1);
  level.var_b9f5b44894d6b0f3 = getdvarint(@ "hash_1c6e2fb602f2f4a3", getmatchrulesdata("commonOption", "overrideScoringOnExtraScore5") ?? 0);
}

function onstartgametype() {
  setclientnamemode("auto_change");

  foreach(entry in level.teamnamelist) {
    game_utility_mp::setobjectivetext(entry, &"objectives/dm");

    if(level.splitscreen) {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/dm");
    } else {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/dm_score");
    }

    game_utility_mp::setobjectivehinttext(entry, &"objectives/dm_hint");
  }

  initspawns();
}

function initspawns() {
  spawnlogic::setactivespawnlogic(#"default");
  spawnkey = spawnlogic::function_d5c160a4110b573e();

  if(level.teambased) {
    if(spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
      spawnlogic::function_3cdbb94b81729d5f(spawnkey);
    } else {
      spawnlogic::function_9bd2654564d3372d(#"start", #"start_attackers", "mp_tdm_spawn_allies_start", game["attackers"]);
      spawnlogic::function_9bd2654564d3372d(#"start", #"start_defenders", "mp_tdm_spawn_axis_start", game["defenders"]);
      spawnlogic::function_17e08e497a9b4136(#"primary", #"primary", "mp_tdm_spawn");
      spawnlogic::function_17e08e497a9b4136(#"fallback", #"fallback", "mp_tdm_spawn_secondary", 1);
    }
  } else if(spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
    spawnlogic::function_e2bf4a9ddf11bc78(spawnkey);
  } else {
    spawnlogic::function_9bd2654564d3372d(#"start", #"start", "mp_dm_spawn_start", undefined, 1);
    spawnlogic::function_9bd2654564d3372d(#"primary", #"primary", "mp_dm_spawn");
    spawnlogic::function_9bd2654564d3372d(#"fallback", #"fallback", "mp_tdm_spawn_secondary", undefined, 1);
  }

  spawnlogic::finalizemap();
}

function getspawnpoint() {
  if(level.ingraceperiod) {
    if(level.ingraceperiod) {
      spawnpoints = spawnlogic::getstartspawnpoints();

      if(!isDefined(level.requiresminstartspawns)) {
        assert(spawnpoints.size != 0 || spawnpoints.size >= 8, "<dev string:x24>" + 8 + "<dev string:x3b>");
      }
    }
  }

  return spawnlogic::function_3f9d5fcfb93d4190(self);
}

function onspawnplayer(spawndata) {
  hud_message::function_ef4318a0090caa0f(#"kill");
  self.var_2c86b6b3191f8056 = 0;
  function_7c1a047498aeddef();
  namespace_69e3a436b5d8370e::function_66186e21ab56457c();
  level notify(#"spawned_player");
  hud_message::showsplash("equipped_perks_mp");
}

function function_ef0acd4723e11f20(deathdata) {
  attacker = deathdata.attacker;
  adjustedscore = rank::getscoreinfovalue(#"score_increment");
  assert(isDefined(adjustedscore));
  basescore = adjustedscore;

  if(attacker.var_2c86b6b3191f8056) {
    adjustedscore *= 2;
  }

  if(level.var_4d3dbf22dde53bd1) {
    adjustedscore *= 2;
  }

  if(attacker.var_2c86b6b3191f8056 || level.var_4d3dbf22dde53bd1) {
    attacker stats::setextrascore2(attacker.pers["extrascore2"] + adjustedscore);

    if(level.teambased && adjustedscore - basescore > 0) {
      level gamescore::giveteamscoreforobjective(attacker.pers["team"], adjustedscore - basescore, 0);
    }
  }

  attacker stats::function_fe615555f60e88b9(attacker.pers["extrascore5"] + adjustedscore);
}

function onnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  if(!level.didhalfscorevoboost) {
    if(attacker.score >= int(level.scorelimit * level.currentround - level.scorelimit / 2)) {
      thread dohalftimevo(attacker);
    }
  }

  if(attacker.score == level.scorelimit - 2) {
    level.kick_afk_check = 1;
  }

  streak = attacker.pers["killChains"];

  if(isDefined(streak)) {
    attacker stats::setextrascore1(streak);
  }

  attacker stats::setextrascore3(attacker.pers["longestStreak"], "longeststreak");
  attacker.var_ec07ce486ea56ecd++;

  if(attacker.var_ec07ce486ea56ecd == 3) {
    attacker thread points::doscoreevent(#"triple_kill_sharpshooter");
  }

  attacker givebonus(attacker.killcountthislife);

  if(level.teambased) {
    common::oncommonnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon);
  }
}

function onplayerdamaged(einflictor, eattacker, victim, idamage, idflags, smeansofdeath, objweapon, var_ca02bfdd611a56f4, vpoint, vdir, shitloc, psoffsettime, modelindex, partname, lightarmordamage) {
  if(eattacker != victim && eattacker.team != victim.team && isPlayer(eattacker)) {
    eattacker stats::setextrascore0(eattacker.pers["damage"], "damage");
  }
}

function onplayerscore(event, player, originalpoints, victim, eventinfo) {
  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
    if(isDefined(player.leaderboarddata["gamemodeScore"])) {
      player.leaderboarddata["gamemodeScore"] = player.leaderboarddata["gamemodeScore"] + originalpoints;
    }

    if(isDefined(level.leaderboardfunc["gamemodeScore"])) {
      [[level.leaderboardfunc["gamemodeScore"]]](player, originalpoints);
    }

    assert(isint(originalpoints) || isfloat(originalpoints), "<dev string:x49>");

    if(isDefined(player.pers["gamemodeScore"])) {
      player.pers["gamemodeScore"] = player.pers["gamemodeScore"] + originalpoints;
    }
  }

  if(isDefined(eventinfo)) {
    if(eventinfo.var_a1142360cbd74f69) {
      return (level.gametypebundle.var_e6d8e56a8f68419d ? originalpoints : 0);
    }
  }

  adjustedscore = rank::getscoreinfovalue(#"score_increment");
  assert(isDefined(adjustedscore));
  var_9f71c6384859861d = level.gamemodebundle.var_67302f78b191f13a && eventinfo.var_9f71c6384859861d;

  if(event == #"kill" || var_9f71c6384859861d && (player.var_2c86b6b3191f8056 || level.var_4d3dbf22dde53bd1)) {
    basescore = adjustedscore;

    if(player.var_2c86b6b3191f8056) {
      adjustedscore *= 2;
    }

    if(level.var_4d3dbf22dde53bd1) {
      adjustedscore *= 2;
    }

    player stats::setextrascore2(player.pers["extrascore2"] + adjustedscore);

    if(level.teambased && adjustedscore - basescore > 0) {
      level gamescore::giveteamscoreforobjective(player.pers["team"], adjustedscore - basescore, 0);
    }

    return (level.gametypebundle.var_e6d8e56a8f68419d ? originalpoints : adjustedscore);
  } else if(event == #"kill" || var_9f71c6384859861d || isDefined(eventinfo) && eventinfo.iskillstreakkill) {
    return (level.gametypebundle.var_e6d8e56a8f68419d ? originalpoints : adjustedscore);
  } else if(event == #"assist_ffa") {
    player script::bufferednotify("earned_score_buffered", originalpoints);
  }

  return level.gametypebundle.var_e6d8e56a8f68419d ? originalpoints : 0;
}

function dohalftimevo(attacker) {
  attacker dialog::leaderdialogonplayer("ffa_lead_first");
  newarray = arraysort(level.players, undefined, &compare_player_score);

  if(isDefined(newarray[1])) {
    newarray[1] dialog::leaderdialogonplayer("ffa_lead_second");
  }

  if(isDefined(newarray[2]) && newarray.size > 2) {
    newarray[2] dialog::leaderdialogonplayer("ffa_lead_third");
  }

  if(isDefined(newarray[newarray.size - 1]) && newarray.size > 3) {
    newarray[newarray.size - 1] dialog::leaderdialogonplayer("ffa_lead_last");
  }

  level.didhalfscorevoboost = 1;
}

function compare_player_score(left, right) {
  return left.score >= right.score;
}

function onplayerconnect(player) {
  player class::function_e84a99f0f4904c66();
  player.pers["gamemodeLoadout"] = function_86e5b1603761ed9d();
  player stats::setextrascore2(player.pers["extrascore2"] ?? 0, "extrascore2");
  player.var_ec07ce486ea56ecd = 0;

  if(level.gametypebundle.var_b861684883c8d831) {
    player callback::add(#"reload", &function_f442b6f02070a04);
  }

  if(level.var_b9f5b44894d6b0f3) {
    player stats::function_fe615555f60e88b9(player.pers["extrascore5"] ?? 0, "extrascore5");
  }
}

function function_f442b6f02070a04(params) {
  foreach(weapon in self.primaryweapons) {
    self givemaxammo(weapon);
  }
}

function createloadouts() {
  level.var_91c21a7253c7a37f = [];
  assert(isDefined(level.gametypebundle.var_14a374941dd4696c), "<dev string:x6f>");

  foreach(var_471f67719c37edf3 in level.gametypebundle.var_14a374941dd4696c) {
    classtablebundle = getscriptbundle(var_471f67719c37edf3.bundle);
    assert(isDefined(classtablebundle), "<dev string:xdb>");
    var_c4996f9a3e920475 = arrayrandomize(classtablebundle.classlist);

    foreach(loadoutentry in var_c4996f9a3e920475) {
      assert(isDefined(loadoutentry), "<dev string:x117>");
      var_79240becd50c909e = hashcat(%"classtableentry:", loadoutentry.entry);
      var_227506a321482ad6 = getscriptbundle(var_79240becd50c909e);
      assert(isDefined(var_227506a321482ad6), "<dev string:x152>");
      var_4810631ff7e74c8a = class::function_79947c7814a64d0e(var_227506a321482ad6);

      if(isDefined(level.ladderindex)) {
        switch (level.ladderindex) {
          case 4:
          case 5:
          case 6:
            if(isDefined(var_4810631ff7e74c8a["loadoutPrimaryVariantID"]) && var_4810631ff7e74c8a["loadoutPrimaryVariantID"] != "-1") {
              var_4810631ff7e74c8a["loadoutPrimaryVariantID"] = class::table_parseweaponvariantidvalue(var_4810631ff7e74c8a["loadoutPrimary"], var_4810631ff7e74c8a["loadoutPrimaryVariantID"], 0);
              class::function_48beae0092e1c9e9(var_4810631ff7e74c8a);
            }

            if(isDefined(var_4810631ff7e74c8a["loadoutSecondaryVariantID"]) && var_4810631ff7e74c8a["loadoutSecondaryVariantID"] != "-1") {
              var_4810631ff7e74c8a["loadoutSecondaryVariantID"] = class::table_parseweaponvariantidvalue(var_4810631ff7e74c8a["loadoutSecondary"], var_4810631ff7e74c8a["loadoutSecondaryVariantID"], 0);
              class::function_b39175d63d495f69(var_4810631ff7e74c8a);
            }

            if(isDefined(var_4810631ff7e74c8a["loadoutTertiaryVariantID"]) && var_4810631ff7e74c8a["loadoutTertiaryVariantID"] != "-1") {
              var_4810631ff7e74c8a["loadoutTertiaryVariantID"] = class::table_parseweaponvariantidvalue(var_4810631ff7e74c8a["loadoutTertiary"], var_4810631ff7e74c8a["loadoutTertiaryVariantID"], 0);
            }
          default:
            break;
        }
      }

      level.var_91c21a7253c7a37f[level.var_91c21a7253c7a37f.size] = var_4810631ff7e74c8a;
    }
  }
}

function function_86e5b1603761ed9d() {
  return level.currentloadout;
}

function function_ddce29e0356a0b59() {
  level.currentloadout = level.var_91c21a7253c7a37f[level.loadout_changes];
  level.loadout_changes++;

  if(level.loadout_changes == level.var_91c21a7253c7a37f.size) {
    level.loadout_changes = 0;
  }
}

function function_cdc6fded985fe9e0(var_526800466f506c0f) {
  level endon(#"disconnect");
  level endon(#"game_ended");
  level waittill(#"prematch_done");

  while(true) {
    countdown_time = 45;
    var_1a7325298d80bae7 = gettime();

    while(countdown_time > 0) {
      foreach(player in level.players) {
        player setclientomnvar("ui_sharp_loadout_countdown", countdown_time - 1);

        if(countdown_time == 5) {
          player namespace_26d230c726563961::playlocalsoundfx("sharpshooter_countdown_warning");
          continue;
        }

        if(countdown_time < 5) {
          player namespace_26d230c726563961::playlocalsoundfx("sharpshooter_countdown_tick");
        }
      }

      var_1a7325298d80bae7 += 1000;
      wait(var_1a7325298d80bae7 - gettime()) * 0.001;
      countdown_time--;
    }

    function_ddce29e0356a0b59();

    foreach(player in level.players) {
      player thread dialog::leaderdialogonplayer(#"change_weapon", "gametype");
      thread function_b9255c9e0fe0ecc0(player);
    }
  }
}

function function_b9255c9e0fe0ecc0(player) {
  player.pers["gamemodeLoadout"] = function_86e5b1603761ed9d();
  player setclientomnvar("ui_sharp_loadout_countdown", 0);
  player class::giveloadout(player.team, "gamemode");
  player hud_message::showsplash("equipped_perks_mp");
  player namespace_26d230c726563961::playlocalsoundfx(#"hash_a3de10a733807413");
  player.var_ec07ce486ea56ecd = 0;

  if(player.killcountthislife) {
    for(index = 1; index <= player.killcountthislife; index++) {
      var_69823dd9df36a9bb = player givebonus(index, 0);

      if(!var_69823dd9df36a9bb) {
        break;
      }
    }
  }
}

function function_8dd96fb865cf434d() {
  level endon(#"game_ended");
  level waittill(#"prematch_done");
  setomnvar("ui_double_score_active", 0);
  timetowait = level.timelimit - (level.gametypebundle.var_9dea43438d7d045e ?? 60);
  wait timetowait < 0 ? 0 : timetowait;
  level.var_4d3dbf22dde53bd1 = 1;
  setomnvar("ui_double_score_active", 1);

  foreach(player in level.players) {
    player function_7c1a047498aeddef();
    player namespace_26d230c726563961::playlocalsoundfx(#"hash_1745f02f4f318207");
  }
}

function function_7c1a047498aeddef() {
  if(!level.gametypebundle.var_e6d8e56a8f68419d) {
    return;
  }

  scalar = 1;

  if(self.var_2c86b6b3191f8056) {
    scalar *= 2;
  }

  if(level.var_4d3dbf22dde53bd1) {
    scalar *= 2;
  }

  self.point_scalar = scalar;
}

function function_d2471cd15336248e(score, victim, var_11e7af11ea100dd0, lifeid) {
  if(self.var_2c86b6b3191f8056) {
    score *= 2;
  }

  if(level.var_4d3dbf22dde53bd1) {
    score *= 2;
  }

  return score;
}

function givebonus(streak, shouldplaysound = 1) {
  var_69823dd9df36a9bb = 1;
  var_9125286f4ca0d294 = "none";

  switch (streak) {
    case 1:
      perk::giveperk("specialty_super_speed");
      var_9125286f4ca0d294 = #"hash_e96119e6a36c7562";
      break;
    case 2:
      perk::giveperk("specialty_fastreload");
      var_9125286f4ca0d294 = #"hash_ac55e0e680bbd2d8";
      break;
    case 3:
      perk::giveperk("specialty_fastsprintrecovery");
      var_9125286f4ca0d294 = #"hash_36d9c5a6bd726d5a";
      break;
    case 4:
      perk::giveperk("specialty_quickdraw");
      var_9125286f4ca0d294 = #"hash_3f582223b02448ea";
      break;
    case 5:
      self.var_2c86b6b3191f8056 = 1;
      function_7c1a047498aeddef();
      var_9125286f4ca0d294 = #"hash_4dff5323b7aec1b2";
      break;
    default:
      var_69823dd9df36a9bb = 0;
      break;
  }

  if(var_9125286f4ca0d294 != "none" && shouldplaysound) {
    namespace_26d230c726563961::playlocalsoundfx(var_9125286f4ca0d294);
  }

  if(var_69823dd9df36a9bb) {
    thread namespace_69e3a436b5d8370e::function_323d8c9159939a6d(streak);
  }

  return var_69823dd9df36a9bb;
}

function function_217a0b1e58bb9a8() {
  self endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_46a6b424af6acbc2") != 0 || getdvarint(@ "hash_86e14326e43c0115") != 0) {
      points = 0;
      pointsallies = getdvarint(@ "hash_46a6b424af6acbc2", 0);
      pointsaxis = getdvarint(@ "hash_86e14326e43c0115", 0);

      if(pointsallies > 0) {
        points = pointsallies;
      }

      if(pointsaxis > 0) {
        points = pointsaxis;
      }

      if(pointsallies < 0 || pointsaxis < 0) {
        points = getdvarint(@ "hash_ef10bc534d6ae0c3") - 1;
      }

      foreach(player in level.players) {
        for(i = 0; i < points; i++) {
          player gamescore::giveplayerscore(#"kill", 1);
        }

        waitframe();
      }

      break;
    }

    wait 1;
  }

  setdevdvar(@ "hash_46a6b424af6acbc2", 0);
  setdevdvar(@ "hash_86e14326e43c0115", 0);
  thread function_217a0b1e58bb9a8();
}

# /