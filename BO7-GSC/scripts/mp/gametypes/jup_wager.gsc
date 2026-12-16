/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\jup_wager.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using script_596b87215f1ff115;
#using scripts\mp\gamelogic;

#namespace jup_wager;

function init() {
  if(!getdvarint(@ "hash_58f1cc219ff0d6c0", 0)) {
    return;
  }

  level.endgame = &function_13962419b80b6e8c;
}

function function_13962419b80b6e8c(winner, endreasontext, nukedetonated) {
  if(isDefined(level.var_13962419b80b6e8c)) {
    return;
  }

  level.var_13962419b80b6e8c = 1;

  if(winner != "tie") {
    if(team_utility::isgameplayteam(winner)) {
      topplayers = arraysort(teams::getteamdata(winner, "players"), undefined, &gamelogic_mp::compare_player_score);
    } else {
      topplayers = level.placement["all"];
    }

    function_75f66dcb13df9ff3(topplayers);
  }

  if(!level.onlinegame && winner == "<dev string:x24>") {
    topplayers = [level.player];
    function_75f66dcb13df9ff3(topplayers);
  }

  wait 5;
  level thread gamelogic_mp::endgame_regularmp(winner, endreasontext, undefined, nukedetonated);
}

function function_75f66dcb13df9ff3(topplayers) {
  foreach(player in topplayers) {
    hud = newclienthudelem(player);
    hud.alignx = "center";
    hud.foreground = 1;
    hud.fontscale = 3;
    hud.alpha = 1;
    hud.x = 320;
    hud.y = 300;
    hud settext(&"jup_mp/player_wager_winner");
  }
}