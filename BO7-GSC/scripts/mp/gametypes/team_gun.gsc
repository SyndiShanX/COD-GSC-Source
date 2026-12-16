/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\team_gun.gsc
*********************************************/

#using script_49e4a4c208f44b76;

#namespace team_gun;

function function_ab3051539fb113f1() {
  return game_utility::getgametype() == "team_gun";
}

function function_7f7964a1bdd7adc5() {
  player = self;

  if(isbot(player)) {
    team = player.bot_team;
  } else {
    team = player.pers["team"];
  }

  player.gungamegunindex = function_db57c6d06e6168e(team);

  if(player.gungamegunindex == 0) {
    player.gungameprevgunindex = 0;
    return;
  }

  player.gungameprevgunindex = player.gungamegunindex - 1;
}

function function_db57c6d06e6168e(team) {
  if(!isDefined(level.var_4eeecb77cf60cfea[team])) {
    return 0;
  }

  return level.var_4eeecb77cf60cfea[team];
}