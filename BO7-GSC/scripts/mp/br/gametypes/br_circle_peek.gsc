/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_circle_peek.gsc
******************************************************/

#using script_194f8050b4a6d3a1;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using script_d661692006989e6;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace br_circle_peek;

function setupcirclepeek() {
  if(level.br_circle_disabled || level.br_level.staticcircle || br_gametypes::isfeatureenabled(#"hash_7bf340059947e149")) {
    return;
  }

  assert(!isDefined(level.circlepeeks), "<dev string:x24>");
  utility::flag_wait("calc_circle_centers");
  level.circlepeeks = [];
  level.teamswithcirclepeek = [];

  for(index = 1; index < level.br_level.br_circleradii.size; index++) {
    function_3da53a564d3c8970(index);
  }

  level thread function_81b29b996d8abffc();
  callback::add("circle_relocation", &function_e47977cbd4f706d8);
}

function function_e47977cbd4f706d8(params) {
  if(isDefined(level.circlepeeks)) {
    multicirclecount = br_circle_util::function_7c3401c47d505872();
    circleinfo = level.br_multi_circle;
    nextcircleindex = level.br_circle.circleindex + 2;

    for(i = nextcircleindex; i < level.br_level.br_circleradii.size; i++) {
      for(j = 0; j < multicirclecount; j++) {
        circleorigin = circleinfo.circles[j].circlecenters[i];
        questcircle = level.circlepeeks[i].questcircles[j];
        questcircle game_utility::questcircle_move(circleorigin);
      }
    }
  }
}

function function_d777610f99715c3() {
  foreach(circlepeek in level.circlepeeks) {
    foreach(questcircle in circlepeek.questcircles) {
      questcircle game_utility::questcircle_delete();
    }
  }

  level.circlepeeks = undefined;
}

function function_3da53a564d3c8970(circleindex) {
  if(!isDefined(level.circlepeeks)) {
    return;
  }

  level.circlepeeks[circleindex] = spawnStruct();
  level.circlepeeks[circleindex].questcircles = [];
  circleradius = level.br_level.br_circleradii[circleindex];
  multicirclecount = br_circle_util::function_7c3401c47d505872();

  if(multicirclecount > 1) {
    circleinfo = level.br_multi_circle;

    if(circleindex < level.br_multi_circle.splitindex || circleindex >= level.br_multi_circle.mergeindex) {
      multicirclecount = 1;
    }

    for(i = 0; i < multicirclecount; i++) {
      circleorigin = circleinfo.circles[i].circlecenters[circleindex];
      function_a8463ea3c0956a62(circleindex, circleorigin, circleradius);
    }

    return;
  }

  circleorigin = level.br_level.br_circlecenters[circleindex];
  function_a8463ea3c0956a62(circleindex, circleorigin, circleradius);
}

function function_a8463ea3c0956a62(circleindex, circleorigin, circleradius) {
  if(!isDefined(level.circlepeeks[circleindex])) {
    return;
  }

  questcircle = spawnStruct();
  questcircle game_utility::questcircle_create("PeekCircle_Br", circleorigin, circleradius);
  questcircle game_utility::questcircle_hidefromall();
  size = level.circlepeeks[circleindex].questcircles.size;
  level.circlepeeks[circleindex].questcircles[size] = questcircle;
}

function function_81b29b996d8abffc() {
  self endon(#"game_ended");
  level endon(#"circlepeekcleanup");

  while(true) {
    level waittill(#"br_circle_set");

    foreach(questcircle in level.circlepeeks[level.br_circle.circleindex + 1].questcircles) {
      questcircle game_utility::questcircle_delete();
    }

    foreach(team in getarraykeys(level.teamswithcirclepeek)) {
      level.teamswithcirclepeek[team]--;

      if(level.teamswithcirclepeek[team] < 0) {
        level.teamswithcirclepeek[team] = 0;
      }
    }
  }
}

function function_6de0d379275546d1(team) {
  if(level.br_circle_disabled) {
    return;
  }

  if(!isDefined(level.teamswithcirclepeek[team])) {
    level.teamswithcirclepeek[team] = 0;
  }

  var_4f6edf53136eb3db = -1;

  if(level.teamswithcirclepeek[team] == 0) {
    buffertime = getdvarint(@ "hash_a8b73338df20273", 15);

    if(buffertime >= br_circle::function_f30ad5eda1a16d44()) {
      level.teamswithcirclepeek[team]++;
      var_4f6edf53136eb3db = level.teamswithcirclepeek[team] + level.br_circle.circleindex + 1;
    }
  }

  level.teamswithcirclepeek[team]++;
  index = level.teamswithcirclepeek[team] + level.br_circle.circleindex + 1;

  if(!isDefined(level.circlepeeks[index])) {
    foreach(player in teams::getteamdata(team, "players")) {
      if(var_4f6edf53136eb3db != -1 && isDefined(level.circlepeeks[var_4f6edf53136eb3db])) {
        foreach(questcircle in level.circlepeeks[var_4f6edf53136eb3db].questcircles) {
          questcircle game_utility::questcircle_showtoplayer(player);
        }
      }

      player lower_message::setlowermessageomnvar("circle_peek_limit", undefined, 5);
    }

    return;
  }

  foreach(player in teams::getteamdata(team, "players")) {
    foreach(questcircle in level.circlepeeks[index].questcircles) {
      questcircle game_utility::questcircle_showtoplayer(player);
    }

    if(var_4f6edf53136eb3db != -1) {
      foreach(questcircle in level.circlepeeks[var_4f6edf53136eb3db].questcircles) {
        questcircle game_utility::questcircle_showtoplayer(player);
      }
    }
  }
}

function function_a70e58c72b536c47(oldteam, newteam) {
  if(level.br_circle_disabled) {
    return;
  }

  if(!isDefined(level.teamswithcirclepeek[oldteam])) {
    level.teamswithcirclepeek[oldteam] = 0;
  }

  if(!isDefined(level.teamswithcirclepeek[newteam])) {
    level.teamswithcirclepeek[newteam] = 0;
  }

  if(level.teamswithcirclepeek[oldteam] > level.teamswithcirclepeek[newteam]) {
    level.teamswithcirclepeek[newteam] = level.teamswithcirclepeek[oldteam];
  }

  index = level.teamswithcirclepeek[newteam] + level.br_circle.circleindex + 1;

  if(!isDefined(level.circlepeeks[index])) {
    return;
  }

  foreach(player in teams::getteamdata(newteam, "players")) {
    foreach(questcircle in level.circlepeeks[index].questcircles) {
      questcircle game_utility::questcircle_showtoplayer(player);
    }
  }
}