/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\codcasterclientmatchdata.gsc
***************************************************/

#using script_194f8050b4a6d3a1;
#using script_353e34c229ca1589;

#namespace codcasterclientmatchdata;

function function_d1f0591eda60c559(var_f489ec675186e6a7, increment) {
  if(!isDefined(self.var_efb2f08f526bd39a[var_f489ec675186e6a7])) {
    self.var_efb2f08f526bd39a[var_f489ec675186e6a7] = 0;
  }

  self.var_efb2f08f526bd39a[var_f489ec675186e6a7] += increment;
  self.var_efb2f08f526bd39a[var_f489ec675186e6a7] = int(max(self.var_efb2f08f526bd39a[var_f489ec675186e6a7], 0));
  function_2c4d0484259644c5(var_f489ec675186e6a7, self.var_efb2f08f526bd39a[var_f489ec675186e6a7]);
}

function function_8ecc753b54a5740f(var_7aa6210acc58181d, increment) {
  function_ee35d29284860183(var_7aa6210acc58181d, (self.var_a4f557e0e2944008[var_7aa6210acc58181d] ?? 0) + increment);
}

function function_2c4d0484259644c5(var_f489ec675186e6a7, value) {
  if(!isPlayer(self)) {
    return;
  }

  self.var_efb2f08f526bd39a[var_f489ec675186e6a7] = value;
  self setcodcasterstat(var_f489ec675186e6a7, value);
}

function function_55419fe1f6360a7e(var_f489ec675186e6a7, index, value) {
  if(!isPlayer(self)) {
    return;
  }

  self.var_efb2f08f526bd39a[var_f489ec675186e6a7][index] = value;
  self setcodcasterstat(var_f489ec675186e6a7, value, index);
}

function function_ee35d29284860183(var_7aa6210acc58181d, value) {
  if(!isPlayer(self)) {
    return;
  }

  if(self.var_a4f557e0e2944008[var_7aa6210acc58181d] != value) {
    self.var_a4f557e0e2944008[var_7aa6210acc58181d] = value;
    self function_4e2dee4d92e70fa8(var_7aa6210acc58181d, value);
  }
}

function function_64cb217884a4811(var_f489ec675186e6a7) {
  return self.var_efb2f08f526bd39a[var_f489ec675186e6a7] ?? 0;
}

function function_95cb984cadaccb47(var_7aa6210acc58181d) {
  return self.var_a4f557e0e2944008[var_7aa6210acc58181d] ?? 0;
}

function function_35da766061f19c58(var_13806dfca2791cda, increment) {
  if(!isDefined(self.var_e891936d159d62ad[var_13806dfca2791cda])) {
    self.var_e891936d159d62ad[var_13806dfca2791cda] = 0;
  }

  self.var_e891936d159d62ad[var_13806dfca2791cda] += increment;

  if(isPlayer(self)) {
    function_70cc49a46089694e(var_13806dfca2791cda);
  }
}

function function_e7a75c10db88c294(var_13806dfca2791cda, value) {
  if(!isPlayer(self)) {
    return;
  }

  self.var_e891936d159d62ad[var_13806dfca2791cda] = value;
  function_70cc49a46089694e(var_13806dfca2791cda);
}

function function_f9fcf44fd84c0ff0(var_13806dfca2791cda) {
  return self.var_e891936d159d62ad[var_13806dfca2791cda] ?? 0;
}

function function_70cc49a46089694e(var_13806dfca2791cda) {
  if(var_13806dfca2791cda == 0 || var_13806dfca2791cda == 1) {
    function_2c4d0484259644c5(0, function_71415d574d711810());
    return;
  }

  if(var_13806dfca2791cda == 6) {
    consecutivekills = self.var_e891936d159d62ad[6];
    function_2c4d0484259644c5(6, consecutivekills);
    var_113a74a96cfe14d7 = function_64cb217884a4811(7);

    if(consecutivekills > var_113a74a96cfe14d7) {
      function_2c4d0484259644c5(7, consecutivekills);
    }

    return;
  }

  if(var_13806dfca2791cda == 3) {
    var_7c301ee540500731 = self.var_e891936d159d62ad[3];
    function_ee35d29284860183(13, function_7207414f31eb8bdd(var_7c301ee540500731));
    function_ee35d29284860183(14, function_a2707476946709ce(var_7c301ee540500731));
    function_ee35d29284860183(1, dividestats(function_95cb984cadaccb47(0), var_7c301ee540500731));
    return;
  }

  if(var_13806dfca2791cda == 4) {
    var_f5ffaf3c9f16e805 = self.var_e891936d159d62ad[4];
    function_ee35d29284860183(5, function_7207414f31eb8bdd(var_f5ffaf3c9f16e805));
    function_ee35d29284860183(6, function_a2707476946709ce(var_f5ffaf3c9f16e805));
    return;
  }

  if(var_13806dfca2791cda == 5) {
    if(function_183a518027268077()) {
      function_8ecc753b54a5740f(12, 1);
    }

    return;
  }
}

function function_183a518027268077() {
  return floor(self.var_e891936d159d62ad[5]) > (self.var_a4f557e0e2944008[12] ?? 0);
}

function function_71415d574d711810() {
  if(!(isDefined(self.var_e891936d159d62ad[0]) && isDefined(self.var_e891936d159d62ad[1]))) {
    return 0;
  }

  shots = self.var_e891936d159d62ad[0];

  if(shots <= 0) {
    return 0;
  }

  hits = self.var_e891936d159d62ad[1];
  return hits / shots;
}

function function_7207414f31eb8bdd(var_725151a5ccfb094b) {
  return dividestats(self.pers["kills"], var_725151a5ccfb094b);
}

function function_a2707476946709ce(var_725151a5ccfb094b) {
  return dividestats(function_64cb217884a4811(1), var_725151a5ccfb094b);
}

function dividestats(stat, denominator) {
  if(!(isDefined(stat) && isDefined(denominator)) || denominator <= 0) {
    return 0;
  }

  return stat / denominator;
}

function function_5cc15056fd09362d(player) {
  if(!isDefined(player)) {
    return;
  }

  logstring(player.name + ": ");
  debugstring = "\t\tcodcasterClientStats: ";

  if(isDefined(player.var_efb2f08f526bd39a)) {
    foreach(index, value in player.var_efb2f08f526bd39a) {
      if(!isarray(value)) {
        debugstring += value + "~ [" + index + "]" + " / ";
        continue;
      }

      foreach(i, indexedvalue in value) {
        debugstring += indexedvalue + ",";
      }

      debugstring += "~ [" + index + "]" + " / ";
    }
  }

  logstring(debugstring);
  debugstring = "\t\tlocalCodcasterClientStat: ";

  if(isDefined(player.var_e891936d159d62ad)) {
    foreach(index, value in player.var_e891936d159d62ad) {
      if(!isarray(value)) {
        debugstring += value + "~ [" + index + "]" + " / ";
        continue;
      }

      foreach(i, indexedvalue in value) {
        debugstring += indexedvalue + ",";
      }

      debugstring += "~ [" + index + "]" + " / ";
    }
  }

  logstring(debugstring);
  debugstring = "\t\tcodcasterGametypeClientStats: ";

  if(isDefined(player.var_a4f557e0e2944008)) {
    foreach(index, value in player.var_a4f557e0e2944008) {
      if(!isarray(value)) {
        debugstring += value + "~ [" + index + "]" + " / ";
        continue;
      }

      foreach(i, indexedvalue in value) {
        debugstring += indexedvalue + ",";
      }

      debugstring += "~ [" + index + "]" + " / ";
    }
  }

  logstring(debugstring);
}

function function_1340113cb5a43c2c() {
  game["codcasterClientStatsSaveBetweenRounds"] = [];
  game["localCodcasterClientStatsSaveBetweenRounds"] = [];
  game["codcasterGametypeClientStatsSaveBetweenRounds"] = [];

  foreach(player in level.players) {
    if(getdvarint(@ "hash_b0b065fcee59b58d", 0) == 1) {
      function_5cc15056fd09362d(player);
    }

    game["codcasterClientStatsSaveBetweenRounds"][player.guid] = player.var_efb2f08f526bd39a;
    game["localCodcasterClientStatsSaveBetweenRounds"][player.guid] = player.var_e891936d159d62ad;
    game["codcasterGametypeClientStatsSaveBetweenRounds"][player.guid] = player.var_a4f557e0e2944008;
  }
}

function function_d0c3d53ea5c5f1b2() {
  if(!isPlayer(self)) {
    return;
  }

  if(!(isDefined(game["codcasterClientStatsSaveBetweenRounds"]) && isDefined(game["localCodcasterClientStatsSaveBetweenRounds"]))) {
    return;
  }

  if(isDefined(game["codcasterClientStatsSaveBetweenRounds"][self.guid])) {
    self.var_efb2f08f526bd39a = game["codcasterClientStatsSaveBetweenRounds"][self.guid];
  } else {
    self.var_efb2f08f526bd39a = [];
  }

  if(isDefined(game["localCodcasterClientStatsSaveBetweenRounds"][self.guid])) {
    self.var_e891936d159d62ad = game["localCodcasterClientStatsSaveBetweenRounds"][self.guid];
  } else {
    self.var_e891936d159d62ad = [];
  }

  if(isDefined(game["codcasterGametypeClientStatsSaveBetweenRounds"][self.guid])) {
    self.var_a4f557e0e2944008 = game["codcasterGametypeClientStatsSaveBetweenRounds"][self.guid];
  } else {
    self.var_a4f557e0e2944008 = [];
  }

  if(getdvarint(@ "hash_b0b065fcee59b58d", 0) == 1) {
    logstring("=========================== retrieveCodcasterClientStats ==============================");
    function_5cc15056fd09362d(self);
  }

  foreach(statid, statvalue in self.var_efb2f08f526bd39a) {
    if(!isarray(self.var_efb2f08f526bd39a[statid])) {
      function_2c4d0484259644c5(statid, statvalue);
      continue;
    }

    foreach(index, value in self.var_efb2f08f526bd39a[statid]) {
      function_55419fe1f6360a7e(statid, index, value);
    }
  }

  foreach(statid, statvalue in self.var_a4f557e0e2944008) {
    self function_4e2dee4d92e70fa8(statid, statvalue);
  }
}

function function_640bb113b78446a3(killtime, attacker, victim) {
  if(!isDefined(level.var_9f0a643684b0e745)) {
    level.var_9f0a643684b0e745 = [];
  }

  if(isDefined(victim) && isDefined(attacker)) {
    if(attacker.team != victim.team) {
      var_1d1835895febcf06 = 0;
      liveremaining = teams::getteamdata(victim.team, "livesCount");

      switch (level.gametype) {
        case #"hash_a1313b745c17c07e":
          var_1d1835895febcf06 = teams::getteamdata(victim.team, "livesCount") == 0 && teams::getfriendlyplayers(victim.team, 1).size == 0;
          break;
        case #"hash_aac44b0b52bacb8e":
        case #"hash_fa50b0f6bd82e972":
          var_1d1835895febcf06 = teams::getteamdata(victim.team, "aliveCount") == 0;
          break;
        default:
          var_1d1835895febcf06 = 0;
          break;
      }

      if(var_1d1835895febcf06) {
        if(isDefined(attacker.pers["inapplicableTradedKills"]) && isDefined(victim.pers["inapplicableTradedDeaths"])) {
          if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(attacker))) {
            if(isDefined(attacker.leaderboarddata["inapplicableTradedKills"])) {
              attacker.leaderboarddata["inapplicableTradedKills"] = attacker.leaderboarddata["inapplicableTradedKills"] + 1;
            }

            if(isDefined(level.leaderboardfunc["inapplicableTradedKills"])) {
              [[level.leaderboardfunc["inapplicableTradedKills"]]](attacker, 1);
            }

            assert(isint(1) || isfloat(1), "<dev string:x24>");

            if(isDefined(attacker.pers["inapplicableTradedKills"])) {
              attacker.pers["inapplicableTradedKills"] = attacker.pers["inapplicableTradedKills"] + 1;
            }
          }

          if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(victim))) {
            if(isDefined(victim.leaderboarddata["inapplicableTradedDeaths"])) {
              victim.leaderboarddata["inapplicableTradedDeaths"] = victim.leaderboarddata["inapplicableTradedDeaths"] + 1;
            }

            if(isDefined(level.leaderboardfunc["inapplicableTradedDeaths"])) {
              [[level.leaderboardfunc["inapplicableTradedDeaths"]]](victim, 1);
            }

            assert(isint(1) || isfloat(1), "<dev string:x24>");

            if(isDefined(victim.pers["inapplicableTradedDeaths"])) {
              victim.pers["inapplicableTradedDeaths"] = victim.pers["inapplicableTradedDeaths"] + 1;
            }
          }
        }
      } else {
        if(isDefined(victim.pers["untradedDeaths"])) {
          if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(victim))) {
            if(isDefined(victim.leaderboarddata["untradedDeaths"])) {
              victim.leaderboarddata["untradedDeaths"] = victim.leaderboarddata["untradedDeaths"] + 1;
            }

            if(isDefined(level.leaderboardfunc["untradedDeaths"])) {
              [[level.leaderboardfunc["untradedDeaths"]]](victim, 1);
            }

            assert(isint(1) || isfloat(1), "<dev string:x24>");

            if(isDefined(victim.pers["untradedDeaths"])) {
              victim.pers["untradedDeaths"] = victim.pers["untradedDeaths"] + 1;
            }
          }
        }

        attacker function_d1f0591eda60c559(5, 1);
      }

      newentry = [];
      newentry["killtime"] = killtime;
      newentry["attacker"] = attacker;
      newentry["victim"] = victim;

      if(self.var_9f0a643684b0e745.size > 0 && killtime - self.var_9f0a643684b0e745[0]["killtime"] > 5000) {
        newarray = [];

        foreach(var_a43e06b9a60b6d8d in self.var_9f0a643684b0e745) {
          if(killtime - var_a43e06b9a60b6d8d["killtime"] <= 5000) {
            newarray[newarray.size] = var_a43e06b9a60b6d8d;
          }
        }

        self.var_9f0a643684b0e745 = newarray;
      }

      for(entryindex = self.var_9f0a643684b0e745.size - 1; entryindex >= 0; entryindex--) {
        entry = self.var_9f0a643684b0e745[entryindex];

        if(isDefined(entry["attacker"]) && isDefined(entry["victim"])) {
          if(entry["attacker"] == victim) {
            if(victim.lastkilledplayer == entry["victim"]) {
              if(isDefined(entry["attacker"].pers["tradedKills"]) && isDefined(entry["victim"].pers["untradedDeaths"]) && isDefined(entry["victim"].pers["tradedDeaths"])) {
                entry["attacker"] function_d1f0591eda60c559(5, -1);
                entry["victim"] function_d1f0591eda60c559(9, 1);

                if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(entry["attacker"]))) {
                  if(isDefined(entry["attacker"].leaderboarddata["tradedKills"])) {
                    entry["attacker"].leaderboarddata["tradedKills"] = entry["attacker"].leaderboarddata["tradedKills"] + 1;
                  }

                  if(isDefined(level.leaderboardfunc["tradedKills"])) {
                    [[level.leaderboardfunc["tradedKills"]]](entry["attacker"], 1);
                  }

                  assert(isint(1) || isfloat(1), "<dev string:x24>");

                  if(isDefined(entry["attacker"].pers["tradedKills"])) {
                    entry["attacker"].pers["tradedKills"] = entry["attacker"].pers["tradedKills"] + 1;
                  }
                }

                if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(entry["victim"]))) {
                  if(isDefined(entry["victim"].leaderboarddata["untradedDeaths"])) {
                    entry["victim"].leaderboarddata["untradedDeaths"] = entry["victim"].leaderboarddata["untradedDeaths"] + -1;
                  }

                  if(isDefined(level.leaderboardfunc["untradedDeaths"])) {
                    [[level.leaderboardfunc["untradedDeaths"]]](entry["victim"], -1);
                  }

                  assert(isint(-1) || isfloat(-1), "<dev string:x24>");

                  if(isDefined(entry["victim"].pers["untradedDeaths"])) {
                    entry["victim"].pers["untradedDeaths"] = entry["victim"].pers["untradedDeaths"] + -1;
                  }
                }

                if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(entry["victim"]))) {
                  if(isDefined(entry["victim"].leaderboarddata["tradedDeaths"])) {
                    entry["victim"].leaderboarddata["tradedDeaths"] = entry["victim"].leaderboarddata["tradedDeaths"] + 1;
                  }

                  if(isDefined(level.leaderboardfunc["tradedDeaths"])) {
                    [[level.leaderboardfunc["tradedDeaths"]]](entry["victim"], 1);
                  }

                  assert(isint(1) || isfloat(1), "<dev string:x24>");

                  if(isDefined(entry["victim"].pers["tradedDeaths"])) {
                    entry["victim"].pers["tradedDeaths"] = entry["victim"].pers["tradedDeaths"] + 1;
                  }
                }
              }
            }

            self.var_9f0a643684b0e745[entryindex] = undefined;

            if(isint(entryindex)) {
              function_cdc669dbc8ea2101(self.var_9f0a643684b0e745);
            }
          }
        }
      }

      self.var_9f0a643684b0e745[self.var_9f0a643684b0e745.size] = newentry;
      return;
    }

    if(isDefined(victim.pers["untradedDeaths"])) {
      if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(victim))) {
        if(isDefined(victim.leaderboarddata["untradedDeaths"])) {
          victim.leaderboarddata["untradedDeaths"] = victim.leaderboarddata["untradedDeaths"] + 1;
        }

        if(isDefined(level.leaderboardfunc["untradedDeaths"])) {
          [[level.leaderboardfunc["untradedDeaths"]]](victim, 1);
        }

        assert(isint(1) || isfloat(1), "<dev string:x24>");

        if(isDefined(victim.pers["untradedDeaths"])) {
          victim.pers["untradedDeaths"] = victim.pers["untradedDeaths"] + 1;
        }
      }
    }
  }
}

function function_661764696c0eb0fc(attacker, victim) {
  level function_640bb113b78446a3(gettime(), attacker, victim);
}

function function_d6aea11d2e9ba521() {
  if(isDefined(level.var_7724ba607311a7cb)) {
    return;
  }

  isroundbasedgamemode = game_utility_mp::isroundbased();

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(isroundbasedgamemode) {
      player function_35da766061f19c58(4, 1);
      continue;
    }

    player function_35da766061f19c58(3, 1);
  }

  level.var_7724ba607311a7cb = 1;
}