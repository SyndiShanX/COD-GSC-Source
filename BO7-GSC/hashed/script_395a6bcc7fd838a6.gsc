/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_395a6bcc7fd838a6.gsc
**********************************************/

#using scripts\mp\br\gametypes\br_gulag.gsc;
#using script_1746f14cc7bde851;
#using script_194f8050b4a6d3a1;
#using script_26ccbfe3954cacf4;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_spectate.gsc;
#using scripts\mp\br\gametypes\br_plunder.gsc;
#using scripts\common\utility;
#using scripts\mp\bots\bots_gametype_br_super;
#using scripts\mp\bots\bots_gametype_super_shared;
#using scripts\mp\class;
#using scripts\mp\menus;

#namespace namespace_943a9317064e5565;

function main() {
  level.var_dd10333ade220938 = &init;
  br::main();
}

function init() {
  level.var_e5e4ea643e4531d2 = 0;
  level.var_20709a567373e521 = 0;
  level.var_3bf0c553963d5f37 = 0;
  level.var_43517c54ad74e3aa = 1;
  level.minplunderdropondeath = getdvarint(@ "hash_e0a487b88d0e4410", 1);
  utility::registersharedfunc(#"gametype", #"getbestspectatecandidate", &getbestspectatecandidate);
  utility::registersharedfunc(#"gametype", #"hash_a4eabcdb5f3aac07", &isvalidspectatetarget);
  utility::registersharedfunc(#"gametype", #"onmarkplayeraseliminated", &onmarkplayeraseliminated);
  utility::registersharedfunc(#"gametype", #"hash_ef2fd122c6f4032f", &onunmarkplayeraseliminated);
  utility::registersharedfunc(#"gametype", #"kioskreviveplayer", &function_34627a6a319fd2a);
  utility::registersharedfunc(#"gametype", #"getrandomloadout", &getrandomloadout);
  level.var_c21a63e88747885e = &function_32b846d3369552ec;
  level.quest_domdistmin = getdvarint(@ "hash_a733bbfd9d9909fe", 500);
  level.quest_domdistmax = getdvarint(@ "hash_a710cdfd9d72e9dc", 7000);
  level.quest_assdistmin = getdvarint(@ "hash_4512e59f0eae9", 500);
  level.quest_assdistmax = getdvarint(@ "hash_ffe1432e59ca8467", 7000);
  level.quest_scavdistmin = getdvarint(@ "hash_a607164e2c76e4f1", 500);
  level.quest_scavdistmax = getdvarint(@ "hash_a62a284e2c9d543f", 7000);
  level.shownonspectatingwinnersplash = 1;
  level.var_39371b569ad43d3f = 1;
  thread function_fd1beaf5cb97c51e();

  if(namespace_492d4ed3c588587e::function_106d3cd3d57cf4f5()) {
    namespace_492d4ed3c588587e::init();
  }
}

function function_fd1beaf5cb97c51e() {
  if(getdvarint(@ "hash_d541be8ce632eac6", 0) == 0) {
    return;
  }

  level endon(#"game_ended");

  while(!isDefined(level.teamnamelist)) {
    waitframe();
  }

  while(true) {
    foreach(team in level.teamnamelist) {
      totalplunder = level.teamdata[team]["plunderTeamTotal"];

      if(isDefined(totalplunder)) {
        players = teams::getfriendlyplayers(team, 0);

        foreach(player in players) {
          player setclientomnvar("ui_br_team_cash_pockets", totalplunder);
        }
      }
    }

    waitframe();
  }
}

function getbestspectatecandidate(victim, attacker) {
  playertospectate = undefined;

  if(isvalidspectatetarget(victim.nextplayertospectate)) {
    playertospectate = victim.nextplayertospectate;
    victim.nextplayertospectate = undefined;
    return playertospectate;
  }

  playertospectate = function_8e588ccd4ff5c40c(victim);

  if(isvalidspectatetarget(playertospectate)) {
    return playertospectate;
  }

  if(isvalidspectatetarget(attacker)) {
    return attacker;
  }

  var_be15271f92db6ebe = balancespectators(victim);

  if(isDefined(var_be15271f92db6ebe)) {
    return var_be15271f92db6ebe;
  }

  var_f0fb703a8085c806 = undefined;

  foreach(bot in level.players) {
    if(bot != victim && isvalidspectatetarget(bot)) {
      if(!bot manager::function_5c79ebe77f7d0528()) {
        return bot;
      }

      if(!isDefined(var_f0fb703a8085c806)) {
        var_f0fb703a8085c806 = bot;
      }
    }
  }

  if(isDefined(var_f0fb703a8085c806)) {
    return var_f0fb703a8085c806;
  }
}

function isvalidspectatetarget(player) {
  if(!isDefined(player)) {
    return false;
  }

  if(player manager::isuibot()) {
    return false;
  }

  if(!bots_gametype_super_shared::isaliveplayer(player)) {
    return false;
  }

  if(player.var_6ad77d9f45892e2f) {
    return false;
  }

  return !player.br_iseliminated;
}

function function_8e588ccd4ff5c40c(victim) {
  if(level.onlinegame && isDefined(victim) && victim getprivatepartysize()) {
    var_3fb8d3fb99ff7e99 = victim getfireteammembers();
    var_55d4fff3441b053d = undefined;

    foreach(player in var_3fb8d3fb99ff7e99) {
      if(player == victim) {
        continue;
      }

      if(player isfireteamleader() && isvalidspectatetarget(player)) {
        return player;
      }
    }

    var_55d4fff3441b053d = undefined;
    closestdist = undefined;

    foreach(player in var_3fb8d3fb99ff7e99) {
      if(victim != player && isvalidspectatetarget(player)) {
        if(isDefined(victim.lastdeathpos)) {
          var_95aa9bf34724d204 = distance2dsquared(victim.lastdeathpos, player.origin);

          if(!isDefined(closestdist) || var_95aa9bf34724d204 < closestdist) {
            var_55d4fff3441b053d = player;
            closestdist = var_95aa9bf34724d204;
          }

          continue;
        }

        return player;
      }
    }

    if(isDefined(var_55d4fff3441b053d)) {
      return var_55d4fff3441b053d;
    }
  }

  botcandidate = undefined;

  if(isDefined(victim.team)) {
    teammates = teams::getfriendlyplayers(victim.team, 1);

    if(isDefined(victim.lastdeathpos)) {
      var_56fd2381f5d8be13 = undefined;
      var_a7baaa08d90422c6 = undefined;
      closestdist = undefined;

      foreach(player in teammates) {
        var_95aa9bf34724d204 = distance2dsquared(victim.lastdeathpos, player.origin);

        if(function_565fe04ba8abb6bd(player)) {
          if(!isDefined(var_a7baaa08d90422c6) || var_95aa9bf34724d204 < var_a7baaa08d90422c6) {
            var_56fd2381f5d8be13 = player;
            var_a7baaa08d90422c6 = var_95aa9bf34724d204;
          }

          continue;
        }

        if(!isDefined(var_56fd2381f5d8be13) && isvalidspectatetarget(player)) {
          if(!isDefined(closestdist) || var_95aa9bf34724d204 < closestdist) {
            botcandidate = player;
            closestdist = var_95aa9bf34724d204;
          }
        }
      }

      if(isDefined(var_56fd2381f5d8be13)) {
        return var_56fd2381f5d8be13;
      }
    } else {
      foreach(player in teammates) {
        if(function_565fe04ba8abb6bd(player)) {
          return player;
        }

        if(isvalidspectatetarget(player)) {
          botcandidate = player;
        }
      }
    }
  }

  return botcandidate;
}

function balancespectators(victim) {
  playertospectate = undefined;
  var_a3343ca6f7223e15 = level.players.size;

  foreach(player in level.players) {
    if(player != victim && function_565fe04ba8abb6bd(player)) {
      spectators = br_spectate::getspectatorsofplayer(player);

      if(spectators.size < var_a3343ca6f7223e15) {
        var_a3343ca6f7223e15 = spectators.size;
        playertospectate = player;
      }
    }
  }

  return playertospectate;
}

function function_565fe04ba8abb6bd(player) {
  if(!isDefined(player) || isai(player)) {
    return false;
  }

  if(!bots_gametype_super_shared::isaliveplayer(player)) {
    return false;
  }

  return !player.br_iseliminated;
}

function function_4d9a2c0a974d1a3b(immediate) {
  uibots = manager::function_cda6de7e2ba52066();
  teammembers = teams::getteamdata(self.team, "players");

  if(!immediate) {
    foreach(member in teammembers) {
      if(!member bots_gametype_br_super::iseliminated() && member != self) {
        return;
      }
    }

    foreach(uibot in uibots) {
      if(uibot.team == self.team) {
        return;
      }
    }
  }

  totalplayers = level.players.size;
  activeteams = [];

  for(i = 0; i < totalplayers; i++) {
    player = level.players[i];

    if(!player bots_gametype_br_super::iseliminated() && player.team != self.team) {
      activeteams[player.team] = 1;
    }
  }

  foreach(uibot in uibots) {
    if(uibot.team != self.team) {
      activeteams[uibot.team] = 1;
    }
  }

  place = activeteams.size + 1;

  foreach(member in teammembers) {
    member.pers["br_place"] = place;
  }

  self.pers["br_place"] = place;
}

function onmarkplayeraseliminated_shared(player) {
  player function_4d9a2c0a974d1a3b();
  player.pers["br_survival_time"] = gettime() - level.starttime;

  if(isDefined(player.pers["telemetry"].is_early_disconnect)) {
    player.pers["telemetry"].is_early_disconnect = 0;
  }
}

function onmarkplayeraseliminated(player) {
  onmarkplayeraseliminated_shared(player);
}

function onunmarkplayeraseliminated(player) {
  player.pers["br_place"] = 0;
  player.pers["br_survival_time"] = 0;
  player.pers["telemetry"].is_early_disconnect = 1;
}

function getrandomloadout() {
  var_56bf4be9f69ec20e = 10;
  newclass = randomint(var_56bf4be9f69ec20e);

  if(getomnvar("ui_only_default_loadouts") == 1) {
    var_c7ae6e52a0b243ce = 100;
    newclass += var_c7ae6e52a0b243ce;
  }

  newclasschoice = menus::getclasschoice(newclass);
  self.pers["class"] = newclasschoice;
  self.class = newclasschoice;
  class::preloadandqueueclass(newclasschoice);
  return true;
}

function function_34627a6a319fd2a(player, usetoken) {
  br_gulag::playergulagautowin("vanillaKioskRevive", player, usetoken);

  if(isDefined(self)) {
    br_plunder::playersetplundercount(0);
  }
}

function function_32b846d3369552ec(var_81284df95fc81aba, var_f45803a2a6bbf870) {
  var_1ed28fe3362632ed = getdvarint(@ "hash_2d936fb12b19ca30", 0);

  if(var_1ed28fe3362632ed) {
    counttime = clamp(var_81284df95fc81aba - var_f45803a2a6bbf870, 0, 65535);
    setomnvar("ui_match_start_countdown_not_reach_minplayer", int(counttime));
  }
}