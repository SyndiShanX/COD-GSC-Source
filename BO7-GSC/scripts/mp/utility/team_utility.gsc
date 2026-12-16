/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\utility\team_utility.gsc
***********************************************/

#using script_96c87e3da36868b;

#namespace team_utility;

function getfriendlyplayers(testteam, aliveonly) {
  func = level.sharedfuncs[#"team_utility"][#"getfriendlyplayers"];

  if(!isDefined(func)) {
    return [];
  }

  return [[func]](testteam, aliveonly);
}

function getenemyplayers(testteam, aliveonly) {
  func = level.sharedfuncs[#"team_utility"][#"getenemyplayers"];

  if(!isDefined(func)) {
    return [];
  }

  return [[func]](testteam, aliveonly);
}

function isgameplayteam(team) {
  return isDefined(team) && arraycontains(level.teamnamelist, team);
}

function getenemyteams(testteam, includeagents) {
  if((level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) && isgameplayteam(testteam)) {
    instanceid = namespace_21da256f336c698f::function_48809435535d9dec(testteam);

    if(!isDefined(instanceid)) {
      return;
    }

    return arrayremove(namespace_21da256f336c698f::function_d0272ccf0c914931(instanceid), testteam);
  }

  if(includeagents && isDefined(level.var_bb767a3f16846f6a) && isgameplayteam(testteam)) {
    return arrayremove(level.var_bb767a3f16846f6a, testteam);
  }

  if(isDefined(level.teamnamelist) && isgameplayteam(testteam)) {
    return arrayremove(level.teamnamelist, testteam);
  }
}

function getotherteam(testteam) {
  if(level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) {
    instanceid = namespace_21da256f336c698f::function_48809435535d9dec(testteam);
    return arrayremove(namespace_21da256f336c698f::function_d0272ccf0c914931(instanceid), testteam)[0];
  }

  return getenemyteams(testteam)[0];
}