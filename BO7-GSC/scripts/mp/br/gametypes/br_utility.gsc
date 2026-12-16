/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_utility.gsc
**************************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using script_23eca243497ca70a;
#using script_26ccbfe3954cacf4;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using script_72af5a878a9d3397;
#using script_d661692006989e6;
#using scripts\common\utility;
#using scripts\mp\bots\bots_gametype_br_super;
#using scripts\mp\gamelogic;
#using scripts\mp\team_assimilation;
#using scripts\mp\teams;

#namespace br_utility;

function rankedquittimer(var_44ec8742923b025a) {
  player = self;
  level endon(#"hash_ce5756202af6ae94");
  player endon(#"br_player_revived");
  player endon(#"disconnect");
  player notify(#"hash_24654fc349409dbc");
  player endon(#"hash_24654fc349409dbc");

  if(teams::getactiveteamcount() > 1) {
    remainingtime = var_44ec8742923b025a ? 3000 : 180000;
    var_432a92718eed7cc8 = istrue(var_44ec8742923b025a);
    timestart = gettime();
    timeend = timestart + remainingtime;

    while(remainingtime > 0) {
      player setclientomnvar("ui_league_play_br_leave_penalty_timer", int(remainingtime));
      remainingtime = timeend - gettime();

      if(!var_432a92718eed7cc8 && br::isbrteameliminated(player.team)) {
        var_432a92718eed7cc8 = 1;
        timeend = min(timeend, timestart + 3000);
      }

      wait 1;
    }
  }

  player setclientomnvar("ui_league_play_br_leave_penalty_timer", 0);
  player setclientomnvar("ui_league_play_br_can_leave_with_party", istrue(var_44ec8742923b025a));
}

function function_610b0cb5697b361a() {
  return 3000;
}

function markplayeraseliminated(player, context) {
  if(player.br_iseliminated) {
    return;
  }

  player function_acf2b6ad8c6dfd5a(1, context);
  player.br_iseliminated = 1;
  player.var_1780e260b7a4266 = gettime();
  player br_public::function_7813786b92d850ff(1);
  level notify(#"br_player_eliminated");

  if(level.var_309e3d9dac389de6) {
    player setclientomnvar("ui_leagueplay_allow_quit", 0);
    player setclientomnvar("ui_league_play_br_leave_penalty_timer", 180000);
    player thread rankedquittimer(br::isbrteameliminated(player.team));
  }

  namespace_ddca46d216b096e2::onmarkplayeraseliminated(player, 1);
  utility::callsharedfunc(#"gametype", #"onmarkplayeraseliminated", player);
  thread br_contract_manager::function_ec8e0db9b18cc122(self);
  canrespawn = utility::callsharedfunc(#"gametype", #"playershouldrespawn") || level.brgametype.respawnenable || level.useautorespawn;

  if(game_utility::getgametype() != "zxp" && !canrespawn && isai(player)) {
    player thread bots_gametype_br_super::function_7fb069819a6ed860();
  }

  player updateplayereliminatedomnvar(context);
  player gamelogic_mp::updateplayerleaderboardstats();
}

function unmarkplayeraseliminated(player, context) {
  player function_acf2b6ad8c6dfd5a(0, context);
  player.br_iseliminated = 0;
  player.var_1780e260b7a4266 = -1;
  player br_public::function_7813786b92d850ff(0);
  namespace_ddca46d216b096e2::onmarkplayeraseliminated(player, 0);
  utility::callsharedfunc(#"gametype", #"hash_ef2fd122c6f4032f", player);
  player lower_message::setlowermessageomnvar("clear_lower_msg");
  player notify(#"br_player_revived");
  player setclientomnvar("ui_leagueplay_allow_quit", 3);
  player setclientomnvar("ui_league_play_br_leave_penalty_timer", -1);
  player updateplayereliminatedomnvar(context);
}

function updateplayereliminatedomnvar(context) {
  player = self;
  packedvalue = 0;
  var_abd6eda442da0993 = 0;
  teammates = teams::function_d032b36d01bbbab3(player.team, player.sessionsquadid);
  var_44abc933a1765374 = br_public::function_ab5e009b1898c081();

  if(team_assimilation::function_8fe74e094005f15d()) {
    var_44abc933a1765374 = team_assimilation::getmaxassimilationteamsize();
  }

  foreach(member in teammates) {
    if(getdvarint(@ "hash_f817c06d779ec53c", 0)) {
      if(!isDefined(context)) {
        context = "?";
      }

      logstring("updatePlayerEliminatedOmnvar - time = " + gettime() + ", player = " + member.name + ", team = " + member.team + ", marked player = " + (member == self) + ", br_isEliminated = " + istrue(member.br_iseliminated) + ", context = " + context + ", sessionuimemberindex = " + member.sessionuimemberindex);
    }

    assert(member.sessionuimemberindex <= var_44abc933a1765374);

    if(member.br_iseliminated) {
      packedvalue |= 1 << member.sessionuimemberindex;
    }

    if(member.extracted) {
      var_abd6eda442da0993 |= 1 << member.sessionuimemberindex;
    }
  }

  foreach(member in teammates) {
    member setclientomnvar("ui_br_eliminated", packedvalue);
    member setclientomnvar("ui_br_extracted", var_abd6eda442da0993);
  }

  validgametype = !(isDefined(level.brgametype) && (level.brgametype.var_27018aab4e737fb3 || game_utility::getgametype() == "resurgence")) && level.gametype != "ob" && level.gametype != "ob_rift_run";
  var_6fc85c0a8999baf9 = utility::callsharedfunc(#"gametype", #"hash_5ec07bb44d9babc6", {});
  validgametype = validgametype && (!isDefined(var_6fc85c0a8999baf9) || var_6fc85c0a8999baf9);

  if(level.matchmakingmatch && validgametype && !level.var_8d778b6ed49ccbc0) {
    if(getdvarint(@ "hash_4c7f9021e6dc110d", 1) == 1) {
      if(teammates.size > 0) {
        omnvarvalue = 2;

        foreach(member in teammates) {
          if(isDefined(member) && !member.br_iseliminated) {
            omnvarvalue = 0;
            break;
          }
        }

        foreach(member in teammates) {
          if(member.extracted) {
            continue;
          }

          member setclientomnvar("ui_br_squad_eliminated_active", omnvarvalue);
        }
      }

      return;
    }

    fireteammembers = player getfireteammembers();

    if(fireteammembers.size > 0) {
      omnvarvalue = 2;

      foreach(member in fireteammembers) {
        if(isDefined(member) && !member.br_iseliminated) {
          omnvarvalue = 0;
          break;
        }
      }

      if(getdvarint(@ "hash_f817c06d779ec53c", 0) && omnvarvalue > 0) {
        if(!isDefined(context)) {
          context = "?";
        }

        logstring("updatePlayerEliminatedOmnvar - time = " + gettime() + ", context = " + context + ", set ui_br_squad_eliminated_active to " + omnvarvalue);
      }

      player setclientomnvar("ui_br_squad_eliminated_active", omnvarvalue);

      foreach(member in fireteammembers) {
        member setclientomnvar("ui_br_squad_eliminated_active", omnvarvalue);
      }
    }
  }
}

function function_98eeb9dcfa19a943(einflictor, attacker, idamage, smeansofdeath, objweapon, vdir, shitloc, psoffsettime, deathanimduration, killid) {
  if(getdvarint(@ "hash_11fa4c3ab4c1653d", 1) && !br_gametypes::isfeaturedisabled(#"onelife")) {
    victimnum = "e?";
    meansofdeath = "m?";
    attackernum = "a?";
    inflictornum = "i?";
    attackerloc = "l?";

    if(isDefined(self)) {
      victimnum = self getentitynumber();
    }

    if(isDefined(smeansofdeath)) {
      meansofdeath = smeansofdeath;
    }

    if(isDefined(attacker) && !isstruct(attacker)) {
      attackernum = attacker getentitynumber();
      attackerloc = "( " + attacker.origin[0] + "," + attacker.origin[1] + "," + attacker.origin[2] + " )";
    }

    if(isDefined(einflictor)) {
      inflictornum = einflictor getentitynumber();
    }

    stringref = "*-- Kill: " + gettime() + ", ";
    stringref += victimnum + ", ";
    stringref += meansofdeath + ", ";
    stringref += attackernum + ", ";
    stringref += inflictornum + ", ";
    stringref += attackerloc;
    logstring(stringref);
  }
}

function function_acf2b6ad8c6dfd5a(waseliminated, context) {
  if(getdvarint(@ "hash_11fa4c3ab4c1653d", 1) && !br_gametypes::isfeaturedisabled(#"onelife")) {
    stringref = (waseliminated ? "*-- Mark: " : "*-- Unmark: ") + gettime() + ", ";
    stringref += (isDefined(self) ? self getentitynumber() : "?") + ", ";
    stringref += context ?? "?";
    logstring(stringref);
  }
}

function function_309ab680afb1439e(wasadded, team, context) {
  if(getdvarint(@ "hash_11fa4c3ab4c1653d", 1) && !br_gametypes::isfeaturedisabled(#"onelife")) {
    stringref = (wasadded ? "*-- Add: " : "*-- Remove: ") + gettime() + ", ";
    stringref += (isDefined(self) ? self getentitynumber() : "?") + ", " + team + ", ";
    stringref += context ?? "none";
    logstring(stringref);
  }
}

function printteameliminated(team) {
  if(getdvarint(@ "hash_11fa4c3ab4c1653d", 1) && !br_gametypes::isfeaturedisabled(#"onelife")) {
    stringref = "*-- Team Elim: " + gettime() + ", " + team;
    logstring(stringref);
  }
}

function function_1304786bb742a29c() {
  index = 0;
  var_65aa5382054de4fe = [];

  foreach(player in level.players) {
    if(!isDefined(player.team) || player.team == "spectator" || player.team == "codcaster") {
      continue;
    }

    if(namespace_59bf6e78257626f7::isenabled() && player manager::isuibot()) {
      continue;
    }

    var_65aa5382054de4fe[index] = player;
    index++;
  }

  return var_65aa5382054de4fe;
}

function function_a8021859c16f9008() {
  if(self isonascender() || self.var_c0b53846b1bfb648 || isDefined(self.var_38b04819cbeb9ab6)) {
    self dropoffascender();
    self notify(#"ascender_cancel");
    self notify(#"ascender_solo_cancel");
  }
}

function function_287efb8e693e5711() {
  if(game_utility::getgametype() == "zonecontrol") {
    return;
  }

  var_3c8c310ecded4e5c = getentitylessscriptablearray("zc_cluster", "targetname");

  foreach(cluster in var_3c8c310ecded4e5c) {
    ents = getEntArray(cluster.target, "targetname");

    foreach(ent in ents) {
      ent delete();
    }

    ents = getnoentvolumearray(cluster.target, "targetname");

    foreach(ent in ents) {
      ent delete();
    }
  }
}