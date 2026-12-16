/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_214377804932b865.gsc
**********************************************/

#using script_188008b85f8b14d4;
#using script_194f8050b4a6d3a1;
#using script_1ade2fa7cae9593d;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using script_7439d62b3781dc9f;
#using script_75ec3104e260fc21;
#using scripts\mp\br\gametypes\br_plunder.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\gamelogic;
#using scripts\mp\team_assimilation;

#namespace dmz_bounty;

function function_64fc3e290d896c79() {
  level.var_c3ec30941cd194f7 = getdvarint(@ "hash_f996b86ac195da4e", 1);

  if(!namespace_46a68a2fbc49b599::function_b6f1d31ece94a9fe() || !level.var_c3ec30941cd194f7) {
    return;
  }

  br_gametypes::enablefeature(#"hash_91ff5109fbb162de");
  level.lowerkillthreshold = getdvarint(@ "hash_bb981387b47d3b0a", 7);
  level.var_1cca7d2b80808b00 = getdvarint(@ "hash_b0d283949fa83cfe", 8);
  level.var_8863fed0a9a5333c = getdvarfloat(@ "hash_d3d9b12ad067b71a", 0.1);
  level.var_9a5ec69743a400f6 = getdvarfloat(@ "hash_9283db15697679a8", 3);
  level.var_a8409c38e0c6983b = getdvarint(@ "hash_8b4fd26f8d0f1f27", 60) * 1000;
  level.var_858cb12126e25263 = getdvarint(@ "hash_de0a66da13bf686d", 60) * 1000;
  level.var_6ef3dde91370037a = getdvarint(@ "hash_7e7e58269eec0c4c", 4096);
  level.var_3a715b66c18f733c = getdvarint(@ "hash_88fbe092f035854e", 1000);
  level.var_9347612c0edb48d1 = getdvarint(@ "hash_17211ebb2d6e7fdc", 120);
  level.var_8f7e498c1bb796c0 = getdvarfloat(@ "hash_e15493bf7aa7d925", 0.25);
  level.var_e959df18687461b5 = getdvarfloat(@ "hash_71ca88ed28116f2e", 1.5);
  level.var_73e41346dd16df26 = getdvarfloat(@ "hash_a75878fca2a61a60", 0.25);
  level.var_64da8b208ab78cb4 = getdvarfloat(@ "hash_c01362bafd123e2", 1);
  level.var_2f6b4db65e3e4a63 = getdvarint(@ "hash_9006008df935add2", 4);
  level.var_b51b70ec6b65844e = getdvarfloat(@ "hash_2547f1e25cbfa8bc", 0.5);
  level.var_51109355e8551f28 = getdvarfloat(@ "hash_ffd443b9cee024f6", 1);
  level.var_f7825d905d94874b = getdvarint(@ "hash_4dc3c6509a8ba03e", 4);
  level.var_4b9906bf54577425 = getdvarint(@ "hash_ee7f29468bcf226f", 2);
  level.var_430f344aedff1ef2 = getdvarfloat(@ "hash_cebe90dac8b47fc", 0.25);
  level.var_2345af34b35e9680 = getdvarint(@ "hash_43ed1d607588204e", 3);
  level.var_c113e49eff927a43 = getdvarfloat(@ "hash_96b1854ee4098c22", 1.5);
  level.var_89a8cb0407259809 = getdvarfloat(@ "hash_1627ed73590ddd4f", 0.5);
  level.var_294a3f92d6073ac1 = getdvarint(@ "hash_7d402a6d000f55c5", 1);
  level.var_51cb0df398140715 = getdvarint(@ "hash_fc41fa9f3257837a", 1);
  level.var_6fce904fa96e06c0 = getdvarint(@ "hash_ff69c5cbcbfc5fc0", 1500);
  level.var_b05149b3f38bce53 = getdvarint(@ "hash_3a113f3a21a87f53", 5);
  level.var_4abb2b915863dba5 = getdvarint(@ "hash_774b8b91e4bcda07", 0);
  level.var_411aa1b48289bacc = getdvarfloat(@ "hash_ffc46b09301c5eb6", 5);
  level.var_c0a840b562d88822 = [];
  level.var_4952bcfdbd4a5748 = [];
  callback::add(#"player_damaged", &function_117d6a3eb76a47e1);
  callback::add(#"player_spawned", &function_17f03e4d1a9f1009);

  level thread function_23e79474dd5e558f();
}

function function_96d6ef9b9a428dfb(victim, attacker, meansofdeath, overridescore) {
  if(!br_gametypes::isfeatureenabled(#"hash_91ff5109fbb162de")) {
    return;
  }

  if(!namespace_46a68a2fbc49b599::function_b6f1d31ece94a9fe() || !level.var_c3ec30941cd194f7 || !isDefined(level.var_c0a840b562d88822)) {
    return;
  }

  if(!(isDefined(attacker) && isDefined(victim)) || !isPlayer(attacker) || !isPlayer(victim)) {
    return;
  }

  if(!(isDefined(attacker.pers) && isDefined(victim.pers))) {
    return;
  }

  wassuicide = meansofdeath == "MOD_SUICIDE" || meansofdeath == "MOD_FALLING" || attacker == victim;

  if(wassuicide) {
    return;
  }

  if(!function_98cca941d97a998a(victim, attacker)) {
    return;
  }

  attackerid = attacker player::getuniqueid();
  victimid = victim player::getuniqueid();

  if(!isDefined(level.var_c0a840b562d88822[attackerid])) {
    level.var_c0a840b562d88822[attackerid] = spawnStruct();
    level.var_c0a840b562d88822[attackerid].victims = [];
    level.var_c0a840b562d88822[attackerid].score = 0;
    level.var_c0a840b562d88822[attackerid].lastkilltime = 0;
  }

  if(function_a1699ef680e757aa(attackerid, victimid) && !isDefined(overridescore)) {
    return;
  }

  currenttime = gettime();
  level.var_c0a840b562d88822[attackerid].victims[victimid] = currenttime + level.var_a8409c38e0c6983b;
  lastscore = function_c062af1b6a9b7cda(attackerid);
  level.var_c0a840b562d88822[attackerid].score = function_a1f45ff97ba9487b(attackerid, attacker, victim);
  level.var_c0a840b562d88822[attackerid].lastkilltime = currenttime;

  if(isDefined(overridescore)) {
    level.var_c0a840b562d88822[attackerid].score = overridescore;
  }

  function_abf3a7bb593ebdb1(attacker, lastscore);
}

function function_4b982830a933970e(bountysettings) {
  killingteam = bountysettings.killingteam;
  killingplayer = bountysettings.killingplayer;
  rewardplayers = [];

  if(isDefined(killingteam)) {
    rewardplayers = teams::getteamdata(killingteam, "players");

    foreach(player in rewardplayers) {
      if(player::isreallyalive(player)) {
        namespace_5168e34bf6216ecc::function_55220e3796325cea([player], "bounty_completed", level.var_411aa1b48289bacc);
      }
    }
  } else if(isDefined(killingplayer)) {
    rewardplayers[rewardplayers.size] = killingplayer;
    namespace_5168e34bf6216ecc::function_55220e3796325cea([killingplayer], "bounty_completed", level.var_411aa1b48289bacc);
  }

  lootid = loot::function_d3e3bcaea591a6a2("brloot_plunder_cash_common_1");

  foreach(player in rewardplayers) {
    player br_plunder::playerplunderpickup(level.var_3a715b66c18f733c);

    if(isDefined(lootid)) {
      level thread function_180482530c4f76ba(player, lootid, level.var_411aa1b48289bacc);
    }
  }

  if(isDefined(bountysettings.player)) {
    attackerid = bountysettings.player player::getuniqueid();
    level.var_c0a840b562d88822[attackerid] = undefined;
    bountysettings.player.var_61f63b24a5b2158a = undefined;
  }
}

function function_d93d870a15b6ba35(bountysettings, player) {
  if(bountysettings.player.team == player.team) {
    return;
  }

  if(!isDefined(bountysettings.watcher)) {
    bountysettings.watcher = [];
  }

  currenttime = gettime();
  playerid = player player::getuniqueid();

  if(!isDefined(bountysettings.watcher[playerid])) {
    bountysettings.watcher[playerid] = gettime() + level.var_858cb12126e25263;
    namespace_5168e34bf6216ecc::function_55220e3796325cea([player], "bounty_placed_enemy", level.var_411aa1b48289bacc);
    player utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_f50541aa0dcd5d1", [player]);
    return;
  }

  if(bountysettings.watcher[playerid] < currenttime) {
    bountysettings.watcher[playerid] = undefined;
  }
}

function private function_180482530c4f76ba(player, lootid, waittime) {
  player notify(#"hash_18449674f112380c");
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  player endon(#"hash_18449674f112380c");
  wait waittime + 1;
  view_origin = player getvieworigin();
  player br_pickups::function_55de798ca5dc4080(lootid, view_origin, 1, level.var_3a715b66c18f733c);
}

function private function_17f03e4d1a9f1009(params) {
  level thread function_e46c392d7dd2654d(self);
}

function private function_117d6a3eb76a47e1(params) {
  eattacker = params.eattacker;
  victim = params.victim;
  smeansofdeath = params.smeansofdeath;

  if(!utility::isbulletdamage(smeansofdeath)) {
    return;
  }

  if(!(isDefined(eattacker) && isDefined(victim) && isDefined(eattacker.team) && isDefined(victim.team)) || eattacker.team == victim.team) {
    return;
  }

  if(!isDefined(level.var_4952bcfdbd4a5748[victim.team])) {
    level.var_4952bcfdbd4a5748[victim.team] = [];
  }

  currenttime = gettime();

  if(!isDefined(level.var_4952bcfdbd4a5748[victim.team][eattacker.team])) {
    level.var_4952bcfdbd4a5748[victim.team][eattacker.team] = spawnStruct();
    level.var_4952bcfdbd4a5748[victim.team][eattacker.team].var_a971f94b95305335 = currenttime;
    level.var_4952bcfdbd4a5748[victim.team][eattacker.team].var_26f7832182a5d625 = currenttime;
    return;
  }

  if(isDefined(level.var_4952bcfdbd4a5748[victim.team][eattacker.team].var_26f7832182a5d625) && level.var_4952bcfdbd4a5748[victim.team][eattacker.team].var_26f7832182a5d625 + level.var_9347612c0edb48d1 * 1000 < currenttime) {
    level.var_4952bcfdbd4a5748[victim.team][eattacker.team].var_a971f94b95305335 = currenttime;
    level.var_4952bcfdbd4a5748[victim.team][eattacker.team].var_26f7832182a5d625 = currenttime;
    return;
  }

  level.var_4952bcfdbd4a5748[victim.team][eattacker.team].var_26f7832182a5d625 = currenttime;
}

function private function_e46c392d7dd2654d(player) {
  player endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(true) {
    player waittill(#"bulletwhizby", attacker, distance, position, forward);

    if(!(isDefined(attacker) && isDefined(attacker.team)) || attacker.team == player.team) {
      continue;
    }

    if(!isDefined(level.var_4952bcfdbd4a5748[player.team])) {
      level.var_4952bcfdbd4a5748[player.team] = [];
    }

    currenttime = gettime();

    if(!isDefined(level.var_4952bcfdbd4a5748[player.team][attacker.team])) {
      level.var_4952bcfdbd4a5748[player.team][attacker.team] = spawnStruct();
      level.var_4952bcfdbd4a5748[player.team][attacker.team].var_a971f94b95305335 = currenttime;
      level.var_4952bcfdbd4a5748[player.team][attacker.team].var_a6d845b00cfc57d9 = currenttime;
      continue;
    }

    if(isDefined(level.var_4952bcfdbd4a5748[player.team][attacker.team].var_a6d845b00cfc57d9) && level.var_4952bcfdbd4a5748[player.team][attacker.team].var_a6d845b00cfc57d9 + level.var_9347612c0edb48d1 * 1000 < currenttime) {
      level.var_4952bcfdbd4a5748[player.team][attacker.team].var_a971f94b95305335 = currenttime;
      level.var_4952bcfdbd4a5748[player.team][attacker.team].var_a6d845b00cfc57d9 = currenttime;
      continue;
    }

    level.var_4952bcfdbd4a5748[player.team][attacker.team].var_a6d845b00cfc57d9 = currenttime;
  }
}

function private function_5ff6db4ef53d460f(attacker, victim) {
  if(!(isDefined(attacker) && isDefined(victim))) {
    return false;
  }

  if(!isDefined(level.var_4952bcfdbd4a5748[attacker.team][victim.team])) {
    return false;
  }

  attackertime = level.var_4952bcfdbd4a5748[attacker.team][victim.team].var_a971f94b95305335;
  victimtime = 0;

  if(isDefined(level.var_4952bcfdbd4a5748[victim.team][attacker.team])) {
    victimtime = level.var_4952bcfdbd4a5748[victim.team][attacker.team].var_a971f94b95305335;
  }

  return attackertime <= victimtime;
}

function private function_98cca941d97a998a(victim, attacker) {
  victimid = victim player::getuniqueid();
  victimsteam = teams::getteamdata(victim.team, "players");

  foreach(teammate in victimsteam) {
    teammateid = teammate player::getuniqueid();

    if(isDefined(teammateid) && isDefined(level.var_c0a840b562d88822[teammateid]) && isDefined(level.var_c0a840b562d88822[teammateid].bountysettings)) {
      return false;
    }
  }

  if(namespace_76299fb251d3aacd::function_c089e3a05ab8b52(victim.team, attacker.team)) {
    return false;
  }

  return true;
}

function private function_1fe136002a482625(player) {
  playerid = player player::getuniqueid();

  if(!isDefined(level.var_c0a840b562d88822[playerid])) {
    level.var_c0a840b562d88822[playerid] = spawnStruct();
    level.var_c0a840b562d88822[playerid].victims = [];
    level.var_c0a840b562d88822[playerid].score = 0;
    level.var_c0a840b562d88822[playerid].lastkilltime = 0;
  }
}

function private function_abf3a7bb593ebdb1(attacker, lastscore) {
  if(attacker.var_61f63b24a5b2158a) {
    return;
  }

  attackerid = attacker player::getuniqueid();
  currentscore = function_c062af1b6a9b7cda(attackerid);
  currentthreshold = function_c615ca1753f55142(currentscore);
  previousthreshold = function_c615ca1753f55142(lastscore);

  if(currentthreshold == 3 && previousthreshold != 2) {
    currentthreshold = 2;
    level.var_c0a840b562d88822[attackerid].score = level.var_1cca7d2b80808b00 - 0.1;
  }

  if(currentthreshold < 3) {
    function_e2edf6d6bdae292d(attacker, currentthreshold);
    return;
  }

  function_e2edf6d6bdae292d(attacker, currentthreshold);
  overridesettings = spawnStruct();

  if(level.var_294a3f92d6073ac1) {
    function_beb34578d3d002f(overridesettings);
  } else {
    function_8084b116675a77d8(overridesettings);
  }

  attacker.var_61f63b24a5b2158a = 1;
  overridesettings.headiconfriendly = "ui_map_icon_bounty_s5";
  overridesettings.var_af4505e4e9f04c8c = &function_d93d870a15b6ba35;
  overridesettings.var_acdfc050d749c999 = &function_4b982830a933970e;
  bountysettings = namespace_46a68a2fbc49b599::function_53f805be5f836a5(attacker, overridesettings);
  namespace_5168e34bf6216ecc::function_55220e3796325cea([attacker], "bounty_placed_self", level.var_411aa1b48289bacc);
  attackteam = teams::getteamdata(attacker, "players");

  foreach(player in attackteam) {
    player setclientomnvar("ui_dmz_bounty_squad_index", attacker.sessionuimemberindex);

    if(player != attacker && player::isreallyalive(player)) {
      namespace_5168e34bf6216ecc::function_55220e3796325cea([player], "bounty_placed_friendly", level.var_411aa1b48289bacc);
    }
  }

  level.var_c0a840b562d88822[attackerid].bountysettings = bountysettings;
}

function private function_8084b116675a77d8(overridesettings) {
  overridesettings.var_e73a01c81013d4fe = level.var_51cb0df398140715 ? "HEAD_ICON" : "NONE";
  overridesettings.var_bc30c84910a7bec5 = "HEAD_ICON";
  overridesettings.headiconupdatetime = level.var_4abb2b915863dba5;
}

function private function_beb34578d3d002f(overridesettings) {
  overridesettings.var_e73a01c81013d4fe = level.var_51cb0df398140715 ? "HEAD_ICON" : "NONE";
  overridesettings.var_bc30c84910a7bec5 = "QUEST_CIRCLE";
  overridesettings.circleradius = level.var_6fce904fa96e06c0;
  overridesettings.circleupdatetime = level.var_b05149b3f38bce53;
  overridesettings.var_897dae3075ed501f = "Bounty_DMZ";
  overridesettings.var_4c1d4313364e4ff9 = "ui_map_icon_bounty_s5";
}

function private function_a1699ef680e757aa(attackerid, victimid) {
  if(!isDefined(level.var_c0a840b562d88822[attackerid].victims[victimid])) {
    return false;
  }

  cooldowntime = level.var_c0a840b562d88822[attackerid].victims[victimid];
  currenttime = gettime();
  return cooldowntime <= currenttime;
}

function private function_a1f45ff97ba9487b(attackerid, attacker, victim) {
  currentscore = function_c062af1b6a9b7cda(attackerid);
  algo = getdvarint(@ "hash_9d43c91bd2b1870e", 1);
  newscore = 1;
  attackerkills = attacker.pers["kills"] ?? 0;
  victimkills = victim.pers["kills"] ?? 0;

  switch (algo) {
    case 1:
      newscore = function_5ff6db4ef53d460f(attacker, victim) ? level.var_8f7e498c1bb796c0 : 1;
      timeremainingpercent = gamelogic_mp::gettimeremainingpercentage();
      timeremainingweight = level.var_e959df18687461b5 * (timeremainingpercent < 0.75 ? timeremainingpercent : 1);
      newscore *= timeremainingweight;
      victimteamplayers = teams::getteamdata(victim.team, "players");
      attackerteamplayers = teams::getteamdata(attacker.team, "players");
      var_a93227379f23c338 = 1 + (attackerteamplayers.size - victimteamplayers.size) / team_assimilation::getmaxassimilationteamsize();
      newscore *= var_a93227379f23c338;
      var_9793d4277adb2eac = level.var_2f6b4db65e3e4a63 / (victimkills + 1);
      newscore *= clamp(var_9793d4277adb2eac, level.var_73e41346dd16df26, level.var_64da8b208ab78cb4);
      var_f1ac341082d15b3f = 1;

      foreach(attackerteammate in attackerteamplayers) {
        teammatekills = attackerteammate.pers["kills"] ?? 0;
        var_f1ac341082d15b3f += teammatekills;
      }

      if(var_f1ac341082d15b3f >= level.var_2345af34b35e9680) {
        foreach(attackerteammate in attackerteamplayers) {
          if(attackerteammate != attacker) {
            function_1fe136002a482625(attackerteammate);
            var_321ee80094fbf960 = attackerteammate player::getuniqueid();
            var_83bb13ef0ab38a4 = function_5ff6db4ef53d460f(attacker, victim) ? level.var_8f7e498c1bb796c0 : 1;
            level.var_c0a840b562d88822[var_321ee80094fbf960].score += var_83bb13ef0ab38a4;
          }
        }
      }

      alivevictimteam = teams::getteamdata(victim.team, "aliveCount");

      if(alivevictimteam <= 0) {
        newscore *= level.var_c113e49eff927a43;
      }

      if(isDefined(victim.attackers)) {
        foreach(assister in victim.attackers) {
          if(isPlayer(assister) && assister != attacker && assister != victim) {
            function_1fe136002a482625(assister);
            assisterid = assister player::getuniqueid();
            var_83bb13ef0ab38a4 = function_5ff6db4ef53d460f(attacker, victim) ? level.var_8f7e498c1bb796c0 : 1;
            level.var_c0a840b562d88822[assisterid].score += level.var_89a8cb0407259809 * var_83bb13ef0ab38a4;
          }
        }
      }

      if(isDefined(victim.pers["assists"])) {
        newscore *= clamp(var_9793d4277adb2eac, level.var_b51b70ec6b65844e, level.var_51109355e8551f28);
      }

      if(attackerkills + 1 <= level.var_4b9906bf54577425) {
        newscore *= level.var_430f344aedff1ef2;
      }

      break;
    default:
      break;
  }

  newscore = clamp(newscore, level.var_8863fed0a9a5333c, level.var_9a5ec69743a400f6);
  return currentscore + newscore;
}

function private function_c062af1b6a9b7cda(attackerid) {
  if(!isDefined(level.var_c0a840b562d88822[attackerid])) {
    return 0;
  }

  return level.var_c0a840b562d88822[attackerid].score;
}

function function_66fcbf6381df44de(player) {
  if(!(isDefined(level.var_c0a840b562d88822) && isDefined(player))) {
    return 0;
  }

  playerid = player player::getuniqueid();

  if(!isDefined(level.var_c0a840b562d88822[playerid])) {
    return 0;
  }

  return level.var_c0a840b562d88822[playerid].score;
}

function private function_c615ca1753f55142(score) {
  threshold = 0;

  if(score > 0) {
    threshold++;
  }

  if(score >= level.lowerkillthreshold) {
    threshold++;
  }

  if(score >= level.var_1cca7d2b80808b00) {
    threshold++;
  }

  return threshold;
}

function private function_e2edf6d6bdae292d(attacker, threshold) {
  switch (threshold) {
    case 1:
      attacker utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_a375fb5decf1e66f", [attacker]);
      break;
    case 2:
      attacker utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_228354aa59b0e6", [attacker]);
      break;
    case 3:
      attacker utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_532cdc9d4a704476", [attacker]);
      break;
    default:
      break;
  }
}

function function_23e79474dd5e558f() {
  level endon(#"game_ended");
  level waittill(#"matchStartTimer_done");

  while(true) {
    dvarval = getdvarint(@ "hash_556d37654f88e155", 0);
    host = gamelogic_mp::gethostplayer();
    var_1d4443a7cb2c7925 = undefined;

    foreach(player in level.players) {
      if(isbot(player) && player::isreallyalive(player) && player.team != host.team) {
        var_1d4443a7cb2c7925 = player;
        break;
      }
    }

    if(isDefined(var_1d4443a7cb2c7925) && isDefined(host)) {
      switch (dvarval) {
        case 1:
          function_96d6ef9b9a428dfb(host, var_1d4443a7cb2c7925, "<dev string:x24>", level.var_1cca7d2b80808b00);
          break;
        case 2:
          attackerid = var_1d4443a7cb2c7925 player::getuniqueid();
          namespace_46a68a2fbc49b599::function_ff03af53628b9e5c(level.var_c0a840b562d88822[attackerid].bountysettings, 1, 0);
          level.var_c0a840b562d88822[attackerid] = undefined;
          break;
        case 3:
          function_96d6ef9b9a428dfb(var_1d4443a7cb2c7925, host, "<dev string:x24>", 7);
          host.pers["<dev string:x2e>"] = host.pers["<dev string:x2e>"] + 7;
          break;
        case 4:
          attackerid = host player::getuniqueid();
          namespace_46a68a2fbc49b599::function_ff03af53628b9e5c(level.var_c0a840b562d88822[attackerid].bountysettings, 1, 0);
          level.var_c0a840b562d88822[attackerid] = undefined;
          break;
        case 5:
          foreach(player in level.players) {
            if(isbot(player) && player::isreallyalive(player) && player.team == host.team && !namespace_46a68a2fbc49b599::function_8f0f35e0caa21fd2(player)) {
              function_96d6ef9b9a428dfb(var_1d4443a7cb2c7925, player, "<dev string:x24>", 7);
              player.pers["<dev string:x2e>"] = player.pers["<dev string:x2e>"] + 7;
              break;
            }
          }

          break;
        case 6:
          foreach(player in level.players) {
            if(isbot(player) && player::isreallyalive(player) && player.team == host.team && namespace_46a68a2fbc49b599::function_8f0f35e0caa21fd2(player)) {
              attackerid = player player::getuniqueid();
              namespace_46a68a2fbc49b599::function_ff03af53628b9e5c(level.var_c0a840b562d88822[attackerid].bountysettings, 1, 0);
              level.var_c0a840b562d88822[attackerid] = undefined;
              break;
            }
          }

          break;
      }
    }

    setDvar(@ "hash_556d37654f88e155", 0);
    wait 1;
  }
}

# /