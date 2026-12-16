/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_77f7bab3424bb943.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using script_1ade2fa7cae9593d;
#using script_353e34c229ca1589;
#using script_4f9ce8d249a99f4a;
#using script_5fcd2d34484df23e;
#using scripts\mp\loot\common_instance_inventory.gsc;
#using scripts\common\callbacks;
#using scripts\common\dev;
#using scripts\common\omnvar_utility;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\bounty_system;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\loot\common_item;
#using scripts\mp\operator;

#namespace namespace_491a227798b0f629;

function private autoexec init() {
  if(!isenabled()) {
    return;
  }

  foreach(index, var_2c6fc7ec9ed6daa1 in level.gametypebundle.var_90af7f6152833bd6) {
    if(var_2c6fc7ec9ed6daa1.var_5dd42deb24f60880) {
      level.var_f25f79ce3187c140 = index;
      break;
    }
  }

  if(!isDefined(level.var_4952bcfdbd4a5748)) {
    level.var_4952bcfdbd4a5748 = [];
  }

  if(!isDefined(level.var_9887e788c22e2c17)) {
    level.var_9887e788c22e2c17 = [];
  }

  callback::add(#"player_death", &onplayerdeath);
  callback::add(#"hash_89555462d4b2ee9f", &function_7c74fd56c1decee3);
  callback::add(#"player_spawned", &onplayerspawned);
  callback::add(#"player_damaged", &onplayerdamaged);
  callback::add(#"player_connect", &onplayerconnect);
  callback::add(#"player_disconnect", &onplayerdisconnect);

  if(getdvarint(@ "hash_bc723f6b024281b0", 0) || getdvarint(@ "hash_f6fc513bac033688", 0)) {
    callback::add(#"prematch_done", &onprematchdone);
  }

  if(isPlayer(self)) {
    skinref = operator::function_cc5d60d5178c5007();
    skinlootid = loot::getlootidfromref(skinref) ?? 0;
    entnumber = self getentitynumber();
    function_9134eb92130b9544("ui_bounty_", entnumber, 0, skinlootid);
  }

  scriptable::scriptable_addusedcallbackbypart("bounty_pay_off_station", &function_f75d0acadc9e3015);
  level thread function_71044e7f34def746();
  level thread function_42ebcbce056f11cd();

  level thread dev::devcommandwatcher(@ "hash_f716517093229675", &function_f92b61cf0f15a321);
}

function isenabled() {
  return bounty_system::function_3418b51d44b96f96() && getdvarint(@ "hash_967ddd8fed6de46a", istrue(level.gametypebundle.var_3c0fb3c9dc707926)) && level.gametypebundle.var_90af7f6152833bd6;
}

function private function_42ebcbce056f11cd() {
  self notify(#"hash_17d748b8f26ebf61");
  self endon(#"hash_17d748b8f26ebf61");
  level endon(#"game_ended");
  utility::flag_wait("poi_initialized");
  stations = getentitylessscriptablearray("scriptable_bounty_pay_off_station", "classname");

  if(!stations || !stations.size) {
    return;
  }

  var_d2e7c37a37a82569 = getdvarint(@ "hash_4b45eb0f5f687bec", 5);
  count = 0;

  foreach(station in stations) {
    if(count >= var_d2e7c37a37a82569) {
      station setscriptablepartstate("bounty_pay_off_station", "hidden");
    }

    count++;
  }
}

function private function_71044e7f34def746() {
  self notify(#"hash_94cadfdee77ac3e5");
  self endon(#"hash_94cadfdee77ac3e5");
  level endon(#"game_ended");

  while(!utility::issharedfuncdefined(#"game", #"registeronluieventcallback")) {
    wait 1;
  }

  namespace_9d8e359c3b1041e5::registeronluieventcallbacksharedfunc(&function_11028afbe0567976);
}

function private function_98cca941d97a998a(victim, attacker) {
  if(victim function_3136839752daef5b()) {
    return false;
  }

  return true;
}

function private function_1fe136002a482625(playerid) {
  if(!isDefined(level.var_9887e788c22e2c17)) {
    level.var_9887e788c22e2c17 = [];
  }

  if(!isDefined(playerid)) {
    playerid = player::getuniqueid();
  }

  if(!level.var_9887e788c22e2c17[playerid]) {
    level.var_9887e788c22e2c17[playerid] = {};
    level.var_9887e788c22e2c17[playerid].victims = [];
    level.var_9887e788c22e2c17[playerid].score = 0;
  }
}

function private onprematchdone(params) {
  var_1c15ed8705057a6e = [];

  foreach(player in level.players) {
    if(var_1c15ed8705057a6e[player.team]) {
      continue;
    }

    var_1c15ed8705057a6e[player.team] = 1;
    teamplayers = teams::getteamdata(player.team, "players");
    var_256238f92e24058f = undefined;

    if(getdvarint(@ "hash_bc723f6b024281b0", 0)) {
      foreach(teammate in teamplayers) {
        if(teammate function_3136839752daef5b()) {
          var_256238f92e24058f = undefined;
          break;
        }

        var_256238f92e24058f = teammate;
      }

      if(var_256238f92e24058f) {
        var_256238f92e24058f function_79183cad3c7b34e5(function_5be62851fc527894(), 1);
      }
    }

    if(getdvarint(@ "hash_f6fc513bac033688", 0)) {
      foreach(teammate in teamplayers) {
        if(!teammate function_89d828b1900e604f()) {
          teammate function_79183cad3c7b34e5(function_47373684d07319dc(), 1);
        }
      }
    }
  }
}

function private function_7c74fd56c1decee3(params) {
  if(!isDefined(params.lootid) || params.lootid == 0 || !isDefined(params.player) || !isDefined(params.item.additionaldata) || params.player.var_e011522a173ce8b9) {
    return;
  }

  typeref = common_item::function_9deb822f286163b1(params.lootid);

  if(typeref == "dogtag" && isDefined(level.gametypebundle.var_48b665310078a5a) && params.item.additionaldata.var_5c9449510a71a8b1) {
    utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", level.gametypebundle.var_48b665310078a5a, [params.player]);
    params.player.var_e011522a173ce8b9 = 1;
  }
}

function private onplayerconnect(params) {
  namespace_8847b452ba111ea8::function_79183cad3c7b34e5();
}

function private onplayerdisconnect(params) {
  if(self.team) {
    metadata = {
      #var_9493faa76a8d91c8: function_fc000e7d3c544a81()
    };
    function_b2975c6a3a5ce961(self, self.team, metadata);
  }

  foreach(player in level.players) {
    if(player == self) {
      continue;
    }

    metadata = {
      #var_9493faa76a8d91c8: player function_fc000e7d3c544a81()
    };
    function_b2975c6a3a5ce961(player, player.team, metadata);
  }
}

function private onplayerdamaged(params) {
  eattacker = params.eattacker;
  victim = params.victim;
  smeansofdeath = params.smeansofdeath;

  if(!utility::isbulletdamage(smeansofdeath)) {
    return;
  }

  if(!eattacker.team || !victim.team || eattacker.team == victim.team) {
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

  if(isDefined(level.var_4952bcfdbd4a5748[victim.team][eattacker.team].var_26f7832182a5d625) && level.var_4952bcfdbd4a5748[victim.team][eattacker.team].var_26f7832182a5d625 + level.gametypebundle.var_5dd8441585b5867d * 1000 < currenttime) {
    level.var_4952bcfdbd4a5748[victim.team][eattacker.team].var_a971f94b95305335 = currenttime;
    level.var_4952bcfdbd4a5748[victim.team][eattacker.team].var_26f7832182a5d625 = currenttime;
    return;
  }

  level.var_4952bcfdbd4a5748[victim.team][eattacker.team].var_26f7832182a5d625 = currenttime;
}

function private onplayerdeath(params) {
  if(!bounty_system::function_3418b51d44b96f96() || !level.var_9887e788c22e2c17) {
    return;
  }

  attacker = params.attacker;
  victim = params.victim;

  if(!attacker || !victim || !isPlayer(attacker) || !isPlayer(victim)) {
    return;
  }

  wassuicide = params.meansofdeath == "MOD_SUICIDE" || params.meansofdeath == "MOD_FALLING" || attacker == victim;

  if(wassuicide) {
    return;
  }

  if(getdvarint(@ "hash_7137dc0997d8512a", 0)) {
    attacker function_1fe136002a482625();

    if(!attacker function_89d828b1900e604f()) {
      attacker function_79183cad3c7b34e5(function_47373684d07319dc());
      return;
    }

    attacker function_a1ef9a434ccc5c92(function_1f6e45bb5a3735b5());
    return;
  }

  if(!attacker.pers || !victim.pers) {
    return;
  }

  if(!function_98cca941d97a998a(victim, attacker)) {
    return;
  }

  attacker function_1fe136002a482625();
  attackerid = attacker player::getuniqueid();
  victimid = victim player::getuniqueid();
  var_7676e2e5dc0cd770 = attacker getplayerunoid();
  unoid = 0;

  if(var_7676e2e5dc0cd770 != "") {
    unoid = int(var_7676e2e5dc0cd770);
  }

  if(!isDefined(self.challengedata)) {
    self.challengedata = {};
  }

  self.challengedata.var_d7fd9e2b8412bb3f = int(unoid);

  if(!isDefined(level.var_9887e788c22e2c17[attackerid].victims[victimid])) {
    level.var_9887e788c22e2c17[attackerid].victims[victimid] = {};
  }

  if(function_a1699ef680e757aa(attackerid, victimid)) {
    return;
  }

  thread function_5406ba5c834c1851(attacker, victim, attackerid, victimid);
  score = function_823cdb64bd454c0(attacker, victim, attackerid, victimid);
  attacker function_a1ef9a434ccc5c92(score);
  victim notify("clear_multiplier_" + attackerid);
}

function private function_5406ba5c834c1851(attacker, victim, attackerid, victimid) {
  level endon(#"game_ended");
  attacker endon(#"disconnect");
  level.var_9887e788c22e2c17[attackerid].victims[victimid].cooldown = 1;
  victim utility::waittill_any_timeout_no_endon_death(level.gametypebundle.var_223367ebcbc0057c ?? 60, "disconnect");
  level.var_9887e788c22e2c17[attackerid].victims[victimid].cooldown = undefined;
}

function private function_acdfc050d749c999(bountysettings) {
  if(!bountysettings.player || bountysettings.context == 4) {
    return;
  }

  if(bountysettings.player.extracted) {
    bountysettings.player.var_9aec6b5641d085f5 = bountysettings.player function_fc000e7d3c544a81();
  }

  killedplayer = isDefined(bountysettings.killingplayer) && bountysettings.success;

  if(killedplayer && isPlayer(bountysettings.player) && isPlayer(bountysettings.killingplayer)) {
    entnumber = bountysettings.player getentitynumber();
    index = (bountysettings.player function_d6112fe3de4a7987() ?? -1) + 1;
    skinref = bountysettings.player operator::function_cc5d60d5178c5007();
    skinlootid = loot::getlootidfromref(skinref) ?? 0;
    bountysettings.killingplayer function_9134eb92130b9544("ui_bounty_wanted_killed_", entnumber, index, skinlootid);
  }

  bountysettings.player function_79183cad3c7b34e5(0, undefined, killedplayer);
}

function private function_7edbf2c9a0d3d243(bountysettings, params) {
  return !bountysettings.Queued || bountysettings.var_40af2ffb59c66977;
}

function private function_a0df4483f5217269(bountysettings, playerentering, var_763c8eed543dbee2) {
  if(!bountysettings.player) {
    return;
  }

  level endon(#"game_ended");
  playerentering endon(#"disconnect");
  self endon(#"death_or_disconnect");
  var_4cddba67dd3afb73 = bountysettings.player getentitynumber();

  if(!bounty_system::function_dcf52737acf7857(bountysettings, hashcat(var_763c8eed543dbee2.ref, "Splash" + var_4cddba67dd3afb73), playerentering)) {
    bounty_system::function_c3c0dc0042a83a7e(bountysettings, hashcat(var_763c8eed543dbee2.ref, "Splash" + var_4cddba67dd3afb73), var_763c8eed543dbee2.splashcooldown ?? 120, playerentering);
    poiname = utility::callsharedfunc(#"poi", #"poi_findpoioriginisin", bountysettings.player.origin);
    poiindex = utility::callsharedfunc(#"poi", #"hash_cd2758a499bb6be4", poiname);

    if(poiindex >= 0) {
      playerentering setclientomnvar("ui_bounty_wanted_nearby_poi", poiindex);
    }

    waitframe();

    if(playerentering) {
      index = (bountysettings.player function_d6112fe3de4a7987() ?? -1) + 1;
      skinlootid = 0;

      if(isPlayer(bountysettings.player)) {
        skinref = bountysettings.player operator::function_cc5d60d5178c5007();
        skinlootid = loot::getlootidfromref(skinref) ?? 0;
      }

      playerentering function_9134eb92130b9544("ui_bounty_wanted_nearby_", var_4cddba67dd3afb73, index, skinlootid);
    }

    waitframe();
    playerentering setclientomnvar("ui_bounty_wanted_nearby_poi", 0);
    playerentering function_9134eb92130b9544("ui_bounty_wanted_nearby_", 255, 0, 0);
  }
}

function private function_a1699ef680e757aa(attackerid, victimid) {
  if(!level.var_9887e788c22e2c17[attackerid].victims || !level.var_9887e788c22e2c17[attackerid].victims[victimid]) {
    return 0;
  }

  return level.var_9887e788c22e2c17[attackerid].victims[victimid].cooldown;
}

function private function_823cdb64bd454c0(attacker, victim, attackerid, victimid) {
  score = 1;
  function_d1317a51c0f7f479("-------Start Bounty Score Calc-------");
  var_fcebb77a43205bbe = function_5ff6db4ef53d460f(attacker, victim) ? level.gametypebundle.var_47866f7d4fbfc6a8 : 1;
  score *= var_fcebb77a43205bbe;
  function_d1317a51c0f7f479("Self Defense", score);
  timeremainingpercent = 1;

  if(game_utility_mp::gettimelimit() != 0) {
    timeremainingpercent = gamelogic_mp::gettimeremainingpercentage();
  }

  timeremainingweight = level.gametypebundle.var_dbb6194e82bd510f * (timeremainingpercent < 0.75 ? timeremainingpercent : 1);
  score *= timeremainingweight;
  function_d1317a51c0f7f479("Time Remaining", score, "Time Remaning Percent: " + timeremainingpercent);
  victimteamplayers = teams::getteamdata(victim.team, "players");
  attackerteamplayers = teams::getteamdata(attacker.team, "players");
  var_5363f72a5846850d = attackerteamplayers.size - victimteamplayers.size;

  if(var_5363f72a5846850d > 0) {
    var_a93227379f23c338 = 1 + var_5363f72a5846850d * level.gametypebundle.var_615688b58aca7ac;
    score *= var_a93227379f23c338;
    function_d1317a51c0f7f479("Team Size Differential", score, var_5363f72a5846850d - 1);
  }

  var_f1ac341082d15b3f = 0;

  foreach(attackerteammate in attackerteamplayers) {
    teammatekills = attackerteammate.pers["kills"] ?? 0;
    var_f1ac341082d15b3f += teammatekills;
  }

  if(var_f1ac341082d15b3f >= level.gametypebundle.var_90bfff5db33fc4d4) {
    function_d1317a51c0f7f479("-------------Squad Kill Amount Begin-------------");
    score *= level.gametypebundle.var_9798da502f73e4cf;
    function_d1317a51c0f7f479("-------------Squad Kill Amount End-------------");
  }

  alivevictimteam = teams::getteamdata(victim.team, "aliveCount");

  if(alivevictimteam <= 0) {
    score *= level.gametypebundle.var_5a74b55f6b0a0a81;
  }

  if(victim.attackers) {
    foreach(assister in victim.attackers) {
      if(!isPlayer(assister) || assister == attacker || assister == victim || (assister.pers["assists"] ?? 0) + (assister.pers["kills"] ?? 0) <= level.gametypebundle.gracethreshold) {
        continue;
      }

      assister function_1fe136002a482625();
      assisterid = assister player::getuniqueid();
      var_83bb13ef0ab38a4 = function_5ff6db4ef53d460f(attacker, victim) ? level.gametypebundle.var_47866f7d4fbfc6a8 : 1;
      level.var_9887e788c22e2c17[assisterid].score += level.gametypebundle.assistmod * var_83bb13ef0ab38a4;
      function_d1317a51c0f7f479("Assit Amount", score, assister.name);
    }
  }

  if(victim function_89d828b1900e604f()) {
    score *= level.gametypebundle.var_4d870806eb8a0048;
    function_d1317a51c0f7f479("Killed Bountied Player", score, assister.name);
  }

  attackerkills = attacker.pers["kills"] ?? 0;
  var_3973c41b3fa27d43 = attacker.pers["assists"] ?? 0;

  if(attackerkills + var_3973c41b3fa27d43 <= level.gametypebundle.gracethreshold) {
    score *= level.gametypebundle.gracemod;
    function_d1317a51c0f7f479("First Kills(s) Grace", score);
  } else if(attackerkills >= level.gametypebundle.var_b7b3bc5f31ad2b1f) {
    deltakills = attackerkills - level.gametypebundle.var_b7b3bc5f31ad2b1f;
    var_7043d7d37421c08d = pow(level.gametypebundle.var_67b12dbec08d22e9, deltakills + 1);
    score *= var_7043d7d37421c08d;
    function_d1317a51c0f7f479("Player Killer", score);
  }

  score *= function_8c91a5c93c814b78(attackerid, victimid);
  score = clamp(score, level.gametypebundle.var_caf937cc521e1175, level.gametypebundle.var_1bdb6af6956b155b);
  function_d1317a51c0f7f479("Final Score", score, undefined, 1);
  function_d1317a51c0f7f479("-------End Bounty Score Calc-------");
  return score;
}

function function_a1ef9a434ccc5c92(amount = 1) {
  if(!amount) {
    return;
  }

  if(!isDefined(self.var_5c9449510a71a8b1)) {
    self.var_5c9449510a71a8b1 = 0;
  }

  function_79183cad3c7b34e5(self.var_5c9449510a71a8b1 + amount);
}

function function_79183cad3c7b34e5(amount, initialgrant, var_4f9c03c70d72ef3d) {
  thread function_4c9f55e81d8f9089(amount, initialgrant, var_4f9c03c70d72ef3d);
}

function private function_4c9f55e81d8f9089(amount, initialgrant, var_4f9c03c70d72ef3d) {
  self notify(#"hash_9778ea8fe07f8dbd");
  self endon(#"hash_9778ea8fe07f8dbd");
  level endon(#"game_ended");
  self endon(#"disconnect");
  var_21e0a721a347249e = function_89d828b1900e604f();

  if(!isDefined(self.var_5c9449510a71a8b1)) {
    self.var_5c9449510a71a8b1 = 0;
  }

  if(self.var_5c9449510a71a8b1 == 0 && amount > 0 && !initialgrant && !self.var_64e9479f8b19e238) {
    currentval = self getclientomnvar("ui_bounty_warning") ?? 0;
    self setclientomnvar("ui_bounty_warning", !currentval);
    self.var_64e9479f8b19e238 = 1;
  }

  self.var_c140cb3b186d3ae2 = self.var_5c9449510a71a8b1;
  self.var_5c9449510a71a8b1 = int(min(amount, function_d0b1a3c96420e173()));
  self.var_5c9449510a71a8b1 = int(max(0, self.var_5c9449510a71a8b1));

  if(self.var_5c9449510a71a8b1 > 0) {
    if(!isDefined(self.challengedata)) {
      self.challengedata = {};
    }

    self.challengedata.var_5c9449510a71a8b1 = self.var_5c9449510a71a8b1;
  }

  var_40af2ffb59c66977 = self.var_c140cb3b186d3ae2 < self.var_5c9449510a71a8b1;
  var_f96d0c8578e5928a = function_89d828b1900e604f();
  var_bea57c5ecc7add10 = bounty_system::function_70fe163f776a8115(self, #"wanted");
  var_2c6fc7ec9ed6daa1 = function_d195521681c24821();

  if(var_bea57c5ecc7add10.var_2a19051b41ad2364 == var_2c6fc7ec9ed6daa1.index) {
    return;
  }

  if(initialgrant) {
    flags::gameflagwait("prematch_done");
    wait getdvarint(@ "hash_14b479e78874c4b6", 10);
  }

  bountysettings = undefined;

  if(var_f96d0c8578e5928a && var_2c6fc7ec9ed6daa1.var_c6d3c52685fa5c0f) {
    bountysettings = getscriptbundle(var_2c6fc7ec9ed6daa1.var_c6d3c52685fa5c0f);
    bountysettings.var_acdfc050d749c999 = &function_acdfc050d749c999;
    bountysettings.var_907aee8d17e080fa = &function_7edbf2c9a0d3d243;
    bountysettings.var_40af2ffb59c66977 = var_40af2ffb59c66977;
    bountysettings.var_af4505e4e9f04c8c = &function_a0df4483f5217269;

    if(var_bea57c5ecc7add10) {
      bountysettings.var_caa1a976f734761 = var_bea57c5ecc7add10.ref;
      bountysettings.cooldowns = var_bea57c5ecc7add10.cooldowns;
    }

    bountysettings = bounty_system::function_b1bcf39be8337e41(self, bountysettings, #"wanted");
    bountysettings.var_2a19051b41ad2364 = var_2c6fc7ec9ed6daa1.index;
  }

  if(var_21e0a721a347249e && var_bea57c5ecc7add10 && !var_4f9c03c70d72ef3d) {
    bounty_system::function_2130ad1e696e702c(var_bea57c5ecc7add10, undefined, 4);
  }

  if(!isDefined(level.var_aab704f6214a3c02)) {
    level.var_aab704f6214a3c02 = [];
  }

  if(function_89d828b1900e604f() && !arraycontains(level.var_aab704f6214a3c02, self)) {
    level.var_aab704f6214a3c02[level.var_aab704f6214a3c02.size] = self;
  } else if(!function_89d828b1900e604f() && level.var_aab704f6214a3c02.size && arraycontains(level.var_aab704f6214a3c02, self)) {
    level.var_aab704f6214a3c02 = arrayremove(level.var_aab704f6214a3c02, self);
  }

  level thread function_d04969c39cc02bf0();
  var_1cc4ca6795563dbb = [];
  function_a39d8de25297239c();
  var_1cc4ca6795563dbb[self.team] = 1;

  if(!function_3136839752daef5b() && self.var_54c6ae1a91ff219a) {
    foreach(player in self.var_54c6ae1a91ff219a) {
      if(!var_1cc4ca6795563dbb[player.team]) {
        player function_a39d8de25297239c();
        var_1cc4ca6795563dbb[player.team] = 1;
      }
    }

    self.var_54c6ae1a91ff219a = undefined;
  }

  if(isPlayer(self)) {
    index = (function_d6112fe3de4a7987() ?? -1) + 1;
    skinref = operator::function_cc5d60d5178c5007();
    skinlootid = loot::getlootidfromref(skinref) ?? 0;
    entnumber = self getentitynumber();
    function_9134eb92130b9544("ui_bounty_", entnumber, index, skinlootid);
  }

  teammates = teams::getteamdata(self.team, "players");

  foreach(teammate in teammates) {
    teammate setclientomnvar("ui_bounty_score_squad_" + self.sessionuimemberindex, index);
  }

  if(bountysettings && var_2c6fc7ec9ed6daa1.var_2d4316c178be0a13) {
    foreach(player in level.players) {
      if(player.team == self.team) {
        continue;
      }

      bounty_system::function_4866d7d3a14bf634(bountysettings, [player]);
    }
  }
}

function function_9134eb92130b9544(var_c1f3e32002486491, playerentnum, score, operatorid) {
  var_35db1776d0d6f8c4 = var_c1f3e32002486491 + "operator_id";
  var_4cc9231416d702a5 = var_c1f3e32002486491 + "packed_data";

  if(!isPlayer(self) || !hasomnvar(var_35db1776d0d6f8c4) || !hasomnvar(var_4cc9231416d702a5)) {
    return;
  }

  if(isDefined(operatorid)) {
    self setclientomnvar(var_35db1776d0d6f8c4, operatorid);
  }

  if(isDefined(playerentnum)) {
    omnvar_utility::function_85d5f88af471ac4b(var_4cc9231416d702a5, 0, 8, playerentnum);
  }

  if(isDefined(score)) {
    omnvar_utility::function_85d5f88af471ac4b(var_4cc9231416d702a5, 8, 6, score);
  }
}

function private function_d04969c39cc02bf0() {
  self notify(#"hash_7bcb4d963e4bb87f");
  self endon(#"hash_7bcb4d963e4bb87f");
  level endon(#"game_ended");

  if(!hasomnvar("ui_bounty_station_updated")) {
    return;
  }

  setomnvar("ui_bounty_station_updated", 0);

  if(!isDefined(level.var_aab704f6214a3c02)) {
    level.var_aab704f6214a3c02 = [];
  }

  level.var_aab704f6214a3c02 = arraysort(level.var_aab704f6214a3c02, undefined, &function_d83c16931436aea1);

  for(i = 0; i < 5; i++) {
    if(!hasomnvar("ui_bounty_player_" + i)) {
      continue;
    }

    entnum = -1;
    var_5c9449510a71a8b1 = 0;
    skinlootid = 0;

    if(level.var_aab704f6214a3c02[i] && isPlayer(level.var_aab704f6214a3c02[i])) {
      entnum = level.var_aab704f6214a3c02[i] getentitynumber();
      var_5c9449510a71a8b1 = level.var_aab704f6214a3c02[i].var_5c9449510a71a8b1;
      skinref = level.var_aab704f6214a3c02[i] operator::function_cc5d60d5178c5007();
      skinlootid = loot::getlootidfromref(skinref) ?? 0;
    }

    setomnvar("ui_bounty_player_" + i, entnum);
    setomnvar("ui_bounty_player_score_" + i, var_5c9449510a71a8b1);
    setomnvar("ui_bounty_player_operator_id_" + i, skinlootid);
  }

  waitframe();
  setomnvar("ui_bounty_station_updated", 1);
}

function private function_a39d8de25297239c() {
  for(i = 0; i < 5; i++) {
    teammates = teams::getteamdata(self.team, "players");
    var_2e2563971f24a56 = 0;

    if(level.var_aab704f6214a3c02[i].var_54c6ae1a91ff219a && arraycontains(level.var_aab704f6214a3c02[i].var_54c6ae1a91ff219a, self)) {
      var_2e2563971f24a56 = 1;
    }

    foreach(player in teammates) {
      player setclientomnvar("ui_bounty_player_intel_gathered_" + i, var_2e2563971f24a56);
    }
  }
}

function private function_d83c16931436aea1(a, b) {
  if(a.var_5c9449510a71a8b1 == b.var_5c9449510a71a8b1) {
    return (a getentitynumber() < b getentitynumber());
  }

  return a.var_5c9449510a71a8b1 > b.var_5c9449510a71a8b1;
}

function private function_d0b1a3c96420e173() {
  var_1cbd9be1e9ce4dfd = level.var_1cbd9be1e9ce4dfd ?? 9999;

  if(level.gametypebundle.var_90af7f6152833bd6 && !isDefined(level.var_1cbd9be1e9ce4dfd)) {
    level.var_1cbd9be1e9ce4dfd = level.gametypebundle.var_90af7f6152833bd6.size * function_1f6e45bb5a3735b5() + function_47373684d07319dc();
  }

  var_1cbd9be1e9ce4dfd = getdvarint(@ "hash_7b8bd7f68553e735", var_1cbd9be1e9ce4dfd);

  return var_1cbd9be1e9ce4dfd;
}

function function_5be62851fc527894() {
  var_f25f79ce3187c140 = level.var_f25f79ce3187c140 * (function_1f6e45bb5a3735b5() ?? 1) + function_47373684d07319dc();
  var_f25f79ce3187c140 = getdvarint(@ "hash_da193aea11ea69f4", var_f25f79ce3187c140);
  return var_f25f79ce3187c140;
}

function private function_47373684d07319dc() {
  bountythreshold = level.gametypebundle.bountythreshold ?? 2;
  bountythreshold = getdvarint(@ "hash_d7a29d3c7ac06b50", bountythreshold);
  return bountythreshold;
}

function function_1f6e45bb5a3735b5() {
  var_50137072cbdcbc36 = level.gametypebundle.var_78c64d0ae1f3148d ?? 4;
  var_50137072cbdcbc36 = getdvarint(@ "hash_49acb216afef7962", var_50137072cbdcbc36);
  return var_50137072cbdcbc36;
}

function function_fc000e7d3c544a81() {
  return self.var_5c9449510a71a8b1 ?? 0;
}

function private function_cb7f509b7ad8f64b(index) {
  var_2c6fc7ec9ed6daa1 = function_dbe25d90b28a456f(index);

  if(!var_2c6fc7ec9ed6daa1) {
    return 0;
  }

  bountythreshold = function_47373684d07319dc();
  return index * (level.gametypebundle.var_78c64d0ae1f3148d ?? 1) + bountythreshold;
}

function function_90db6f6e5ee89a2e(var_ca8a640a3430ee6f) {
  score = undefined;

  if(var_ca8a640a3430ee6f) {
    score = self.var_9aec6b5641d085f5 ?? function_fc000e7d3c544a81();
  }

  var_2c6fc7ec9ed6daa1 = function_d195521681c24821(score);

  if(!isDefined(var_2c6fc7ec9ed6daa1.index)) {
    return 0;
  }

  bountythreshold = function_47373684d07319dc();
  return var_2c6fc7ec9ed6daa1.index * (function_1f6e45bb5a3735b5() ?? 1) + bountythreshold;
}

function function_90c77fff71f390d7(score) {
  var_2c6fc7ec9ed6daa1 = function_d195521681c24821(score);

  if(!var_2c6fc7ec9ed6daa1) {
    return 0;
  }

  var_5a68051df9dcdddf = var_2c6fc7ec9ed6daa1.var_da56c1d06475e26 ? 1 - var_2c6fc7ec9ed6daa1.var_da56c1d06475e26 : 1;
  cashvalue = var_2c6fc7ec9ed6daa1.cashvalue * var_5a68051df9dcdddf;
  cashvalue = namespace_c936d2b26616ec38::function_14d05d73e63e1f9e(1, cashvalue);
  return cashvalue;
}

function function_3136839752daef5b() {
  if(!isDefined(level.var_f25f79ce3187c140)) {
    return false;
  }

  return function_fc000e7d3c544a81() >= function_5be62851fc527894();
}

function function_ca1c5d365276da54(attacker, victim, multiplier) {
  if(!isenabled()) {
    return;
  }

  attackerid = attacker player::getuniqueid();
  victimid = victim player::getuniqueid();
  attacker function_1fe136002a482625(attackerid);

  if(!isDefined(level.var_9887e788c22e2c17[attackerid].victims[victimid])) {
    level.var_9887e788c22e2c17[attackerid].victims[victimid] = {};
  }

  if(isDefined(level.var_9887e788c22e2c17[attackerid].victims[victimid].multiplier)) {
    level.var_9887e788c22e2c17[attackerid].victims[victimid].multiplier = max(multiplier, level.var_9887e788c22e2c17[attackerid].victims[victimid].multiplier);
  } else {
    level.var_9887e788c22e2c17[attackerid].victims[victimid].multiplier = multiplier;
  }

  thread function_190b823ae7c6527f(attacker, victim, attackerid, victimid);
}

function private function_190b823ae7c6527f(attacker, victim, attackerid, victimid) {
  level endon(#"game_ended");
  attacker endon(#"disconnect");
  victim utility::waittill_any_timeout_no_endon_death(level.gametypebundle.var_2b20d5b8f043c01e ?? 300, "disconnect", "clear_multiplier_" + attackerid);

  if(level.var_9887e788c22e2c17[attackerid] && level.var_9887e788c22e2c17[attackerid].victims[victimid]) {
    level.var_9887e788c22e2c17[attackerid].victims[victimid].multiplier = undefined;
  }
}

function private function_8c91a5c93c814b78(attackerid, victimid) {
  if(!level.var_9887e788c22e2c17[attackerid] || !level.var_9887e788c22e2c17[attackerid].victims[victimid]) {
    return true;
  }

  return level.var_9887e788c22e2c17[attackerid].victims[victimid].multiplier ?? 1;
}

function private function_89d828b1900e604f() {
  return function_fc000e7d3c544a81() >= function_47373684d07319dc();
}

function function_d6112fe3de4a7987(score = function_fc000e7d3c544a81()) {
  var_2c6fc7ec9ed6daa1 = function_d195521681c24821(score);

  if(!var_2c6fc7ec9ed6daa1) {
    return;
  }

  return var_2c6fc7ec9ed6daa1.index;
}

function private function_d195521681c24821(score) {
  if(!level.gametypebundle.var_90af7f6152833bd6) {
    return;
  }

  if(!isDefined(score)) {
    score = function_fc000e7d3c544a81();
  }

  bountythreshold = function_47373684d07319dc();

  if(score < bountythreshold) {
    return;
  }

  foreach(index, var_2c6fc7ec9ed6daa1 in level.gametypebundle.var_90af7f6152833bd6) {
    if(index + 1 == level.gametypebundle.var_90af7f6152833bd6.size || score < (index + 1) * (function_1f6e45bb5a3735b5() ?? 1) + bountythreshold) {
      var_2c6fc7ec9ed6daa1.index = index;
      return var_2c6fc7ec9ed6daa1;
    }
  }
}

function private function_dbe25d90b28a456f(index) {
  if(index < 0) {
    return;
  }

  return level.gametypebundle.var_90af7f6152833bd6[index];
}

function private function_d68fede748f43c48() {
  var_2c6fc7ec9ed6daa1 = function_d195521681c24821();

  if(!var_2c6fc7ec9ed6daa1) {
    return;
  }

  return var_2c6fc7ec9ed6daa1.var_8d2295fd7343b249;
}

function private function_fc601cafe81069f() {
  var_8db907f3c487983a = function_d195521681c24821();

  if(!var_8db907f3c487983a) {
    return 0;
  }

  total = 0;

  foreach(index, var_2c6fc7ec9ed6daa1 in level.gametypebundle.var_90af7f6152833bd6) {
    total += (var_2c6fc7ec9ed6daa1.cashvalue ?? 0) * var_2c6fc7ec9ed6daa1.var_f65b2954fd4718e2 / 100;

    if(index == var_8db907f3c487983a.index) {
      return function_cb126e0f63c8a75b(total);
    }
  }

  return function_cb126e0f63c8a75b(total);
}

function private function_d9f6943ff09b789b() {
  if(getdvarint(@ "hash_640181ed61ade8d", 0)) {
    return 0;
  }

  var_2c6fc7ec9ed6daa1 = function_d195521681c24821();

  if(!var_2c6fc7ec9ed6daa1) {
    return 0;
  }

  return function_cb126e0f63c8a75b((var_2c6fc7ec9ed6daa1.cashvalue ?? 0) * (var_2c6fc7ec9ed6daa1.var_726b1e436341f2b5 ?? 0) / 100);
}

function private function_7c022d326fe4244(var_2c6fc7ec9ed6daa1) {
  if(getdvarint(@ "hash_640181ed61ade8d", 0)) {
    return 0;
  }

  return function_cb126e0f63c8a75b(var_2c6fc7ec9ed6daa1.cashvalue * var_2c6fc7ec9ed6daa1.var_f65b2954fd4718e2 / 100);
}

function private function_cb126e0f63c8a75b(cost) {
  return int(floor(cost / (level.gametypebundle.var_a428f72f50986a04 ?? 10)));
}

function private onplayerspawned(params) {
  thread whizbythink();
}

function private whizbythink() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"bulletwhizby", attacker, distance, position, forward);

    if(!attacker.team || attacker.team == self.team) {
      continue;
    }

    if(!isDefined(level.var_4952bcfdbd4a5748[self.team])) {
      level.var_4952bcfdbd4a5748[self.team] = [];
    }

    currenttime = gettime();

    if(!isDefined(level.var_4952bcfdbd4a5748[self.team][attacker.team])) {
      level.var_4952bcfdbd4a5748[self.team][attacker.team] = spawnStruct();
      level.var_4952bcfdbd4a5748[self.team][attacker.team].var_a971f94b95305335 = currenttime;
      level.var_4952bcfdbd4a5748[self.team][attacker.team].var_a6d845b00cfc57d9 = currenttime;
      continue;
    }

    if(isDefined(level.var_4952bcfdbd4a5748[self.team][attacker.team].var_a6d845b00cfc57d9) && level.var_4952bcfdbd4a5748[self.team][attacker.team].var_a6d845b00cfc57d9 + level.gametypebundle.var_5dd8441585b5867d * 1000 < currenttime) {
      level.var_4952bcfdbd4a5748[self.team][attacker.team].var_a971f94b95305335 = currenttime;
      level.var_4952bcfdbd4a5748[self.team][attacker.team].var_a6d845b00cfc57d9 = currenttime;
      continue;
    }

    level.var_4952bcfdbd4a5748[self.team][attacker.team].var_a6d845b00cfc57d9 = currenttime;
  }
}

function private function_5ff6db4ef53d460f(attacker, victim) {
  if(!attacker || !victim) {
    return false;
  }

  if(!level.var_4952bcfdbd4a5748[attacker.team] || !level.var_4952bcfdbd4a5748[attacker.team][victim.team]) {
    return false;
  }

  attackertime = level.var_4952bcfdbd4a5748[attacker.team][victim.team].var_a971f94b95305335;
  victimtime = 0;

  if(level.var_4952bcfdbd4a5748[victim.team] && level.var_4952bcfdbd4a5748[victim.team][attacker.team]) {
    victimtime = level.var_4952bcfdbd4a5748[victim.team][attacker.team].var_a971f94b95305335;
  }

  return attackertime <= victimtime;
}

function private function_f75d0acadc9e3015(instance, part, state, player, bautouse, usestring) {
  player function_a39d8de25297239c();
  player setclientomnvar("ui_bounty_station_open", 1);
}

function private function_147919600101fc37() {
  self setclientomnvar("ui_bounty_station_open", 0);
}

function private function_4b2a94d759af8ca3(entnum) {
  if(!level.var_aab704f6214a3c02 || !isDefined(entnum)) {
    return 0;
  }

  var_f6b5fd6b10b29bf8 = undefined;

  foreach(player in level.var_aab704f6214a3c02) {
    if(player.team != self.team && player getentitynumber() == entnum) {
      var_f6b5fd6b10b29bf8 = player;
      break;
    }
  }

  if(!var_f6b5fd6b10b29bf8) {
    return 0;
  }

  if(var_f6b5fd6b10b29bf8.var_54c6ae1a91ff219a && arraycontains(var_f6b5fd6b10b29bf8.var_54c6ae1a91ff219a, self)) {
    return 0;
  }

  var_7ae260b14d9bedcc = namespace_8847b452ba111ea8::function_d9382cb4b4fd3cfe();
  var_bebb5b89a9243b = var_f6b5fd6b10b29bf8 function_d9f6943ff09b789b();
  var_bebb5b89a9243b = max(0, int(namespace_c936d2b26616ec38::function_14d05d73e63e1f9e(14, var_bebb5b89a9243b)));

  if(var_7ae260b14d9bedcc < var_bebb5b89a9243b) {
    return 0;
  }

  namespace_8847b452ba111ea8::function_c74fbad95ae19935(self, var_bebb5b89a9243b * -1);
  teammates = teams::getteamdata(self.team, "players");

  foreach(teammate in teammates) {
    if(!isDefined(var_f6b5fd6b10b29bf8.var_54c6ae1a91ff219a)) {
      var_f6b5fd6b10b29bf8.var_54c6ae1a91ff219a = [];
    }

    var_f6b5fd6b10b29bf8.var_54c6ae1a91ff219a = arraycombineunique(var_f6b5fd6b10b29bf8.var_54c6ae1a91ff219a, [teammate]);
  }

  bountysettings = bounty_system::function_70fe163f776a8115(var_f6b5fd6b10b29bf8, #"wanted");
  bountysettings.var_8d2295fd7343b249 = var_f6b5fd6b10b29bf8 function_d68fede748f43c48();
  bounty_system::function_4866d7d3a14bf634(bountysettings, teammates);
  function_a39d8de25297239c();
  level thread function_d04969c39cc02bf0();
}

function private function_c8af155691a7f5de(var_982f63d45fa3c98b) {
  var_7ae260b14d9bedcc = namespace_8847b452ba111ea8::function_d9382cb4b4fd3cfe();

  if(var_982f63d45fa3c98b) {
    totalvalue = function_fc601cafe81069f();

    if(var_7ae260b14d9bedcc < totalvalue) {
      return 0;
    }

    namespace_8847b452ba111ea8::function_c74fbad95ae19935(self, totalvalue * -1);
    function_79183cad3c7b34e5(0);
    return 1;
  }

  var_2c6fc7ec9ed6daa1 = function_d195521681c24821();

  if(!var_2c6fc7ec9ed6daa1.var_f65b2954fd4718e2 || !var_2c6fc7ec9ed6daa1.cashvalue) {
    return 0;
  }

  var_96942cce8d353a30 = function_7c022d326fe4244(var_2c6fc7ec9ed6daa1);

  if(var_7ae260b14d9bedcc < var_96942cce8d353a30) {
    return 0;
  }

  namespace_8847b452ba111ea8::function_c74fbad95ae19935(self, var_96942cce8d353a30 * -1);
  newscore = function_cb7f509b7ad8f64b(var_2c6fc7ec9ed6daa1.index - 1);
  function_79183cad3c7b34e5(newscore);

  if(newscore == 0) {
    currentval = self getclientomnvar("ui_bounty_cleared") ?? 0;
    self setclientomnvar("ui_bounty_cleared", !currentval);
  }

  if(!function_89d828b1900e604f()) {
    function_a39d8de25297239c();
  }
}

function private function_11028afbe0567976(notification, val) {
  switch (notification) {
    case #"hash_2fdc9657eba0b256":
      function_147919600101fc37();
      break;
    case #"hash_b0116daccda6ab1d":
      function_4b2a94d759af8ca3(val);
      break;
    case #"hash_6f39fae31fd31693":
      function_c8af155691a7f5de(istrue(val));
      break;
    default:
      break;
  }
}

function private function_d1317a51c0f7f479(scoretype, score, var_f8f7688c0ac5d3c1, finalscore) {
  if(getdvarint(@ "hash_1c0b8fef4835b5f5", 0)) {
    println((scoretype ?? "<dev string:x24>") + "<dev string:x25>" + (score ?? "<dev string:x24>") + "<dev string:x28>" + (var_f8f7688c0ac5d3c1 ?? "<dev string:x24>"));
  }

  if(finalscore) {
    iprintlnbold((scoretype ?? "<dev string:x24>") + "<dev string:x25>" + (score ?? "<dev string:x24>") + "<dev string:x28>" + (var_f8f7688c0ac5d3c1 ?? "<dev string:x24>"));
  }
}

function private function_f92b61cf0f15a321(command, args) {
  var_5c9449510a71a8b1 = isDefined(args[0]) ? int(args[0]) : 0;
  botsonly = isDefined(args[1]) && int(args[1]) == 1;
  var_c5bd1cd64258d6ba = isDefined(args[1]) && int(args[1]) == 2;
  var_96db21b7ada5e150 = isDefined(args[2]) && int(args[1]) == 1;
  players = [];

  foreach(player in level.players) {
    if(botsonly && !isbot(player) || var_c5bd1cd64258d6ba && isbot(player) || var_96db21b7ada5e150 && player.team == level.players[0].team) {
      continue;
    }

    players[players.size] = player;
  }

  switch (command) {
    case #"hash_4aed6de02998e7c7":
      foreach(player in players) {
        player function_79183cad3c7b34e5(var_5c9449510a71a8b1);
      }

      iprintlnbold("<dev string:x36>" + var_5c9449510a71a8b1);
      break;
    case #"hash_66875ce2e128f060":
      foreach(player in players) {
        player function_a1ef9a434ccc5c92(var_5c9449510a71a8b1);
      }

      iprintlnbold("<dev string:x57>" + var_5c9449510a71a8b1);
      break;
    case #"hash_c4cb930aafd85f3e":
      foreach(player in level.players) {
        if(!isbot(player)) {
          player function_a39d8de25297239c();
          player setclientomnvar("<dev string:x7c>", 1);
        }
      }

      break;
    case #"hash_d22f0d3e740f8038":
      foreach(player in level.players) {
        if(!isbot(player)) {
          player setclientomnvar("<dev string:x7c>", 0);
        }
      }

      break;
    case #"hash_8e2314ddd8b1b9d4":
      foreach(player in players) {
        var_5c9449510a71a8b1 = randomint(function_d0b1a3c96420e173() + 1);
        player function_79183cad3c7b34e5(var_5c9449510a71a8b1);
      }

      break;
    default:
      break;
  }
}

# /