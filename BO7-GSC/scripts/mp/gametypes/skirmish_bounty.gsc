/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\skirmish_bounty.gsc
****************************************************/

#using script_194f8050b4a6d3a1;
#using script_596b87215f1ff115;
#using scripts\mp\gamescore;
#using scripts\mp\hud_message;
#using scripts\mp\matchdata;

#namespace skirmish_bounty;

function init() {
  level.var_c8b1130f599f081c = undefined;
  level.var_d2692067c70d3c43 = 1;
  level.var_b0c69644391ab478 = getdvarint(@ "hash_b0b5ae3c620ff689", 10);
  level.var_600075cc3aa1580c = getdvarint(@ "hash_9e20d41bce4d739f", 15);
  setDvar(@ "hash_3fa3782b38013cd4", float(level.var_600075cc3aa1580c / 100));
  thread function_45a33a651dcc4d4e();
  level.var_702441c61cdd5ec8 = &function_45ad351565cca4b6;

  thread function_574c8469c2640363();
}

function private function_45a33a651dcc4d4e() {
  self endon(#"game_ended");

  while(!(matchdata::gettimefrommatchstart(gettime()) > 0)) {
    waitframe();
  }

  function_937f205e682d1c8c(60);
}

function private function_937f205e682d1c8c(cooldown) {
  level.var_d2692067c70d3c43 = 1;

  printtoscreen2d(50, 700, "<dev string:x24>", (1, 0, 0), 1.5, 200);

  wait level.var_b0c69644391ab478;

  printtoscreen2d(50, 700, "<dev string:x3d>", (1, 0, 0), 1.5, 200);

  level.var_d2692067c70d3c43 = 0;
}

function private function_d097408811567977(team) {
  for(squadindex = 0; squadindex < 5; squadindex++) {
    squaddata = teams::getsquaddata(team, squadindex);
    var_cb6d81aa6b6a315a = gamescore::function_c9e7a345331fe1c6(squaddata);
    level.var_f1f6e337503d4972[team][squadindex] = var_cb6d81aa6b6a315a;
  }
}

function private function_72ed97ea9364bc57(team) {
  var_3fe5d2bc2b2e20af = 0;
  var_39b9ffb7b4be72bd = 0;

  for(squadindex = 0; squadindex < 5; squadindex++) {
    var_3fe5d2bc2b2e20af = level.var_f1f6e337503d4972[team][squadindex];

    if(var_3fe5d2bc2b2e20af >= var_39b9ffb7b4be72bd) {
      var_39b9ffb7b4be72bd = var_3fe5d2bc2b2e20af;
      level.var_249b4c00fa268387[team] = squadindex;
    }
  }
}

function function_acf6364ca566e061(var_b9fe608b6cc3e76d) {
  self function_e7777181bf5e901b(var_b9fe608b6cc3e76d);

  foreach(player in level.players) {
    player setplayercompassoriginstoclient(3, self, var_b9fe608b6cc3e76d);
  }

  if(var_b9fe608b6cc3e76d) {
    thread function_7f07b193ab3d631c();
  }
}

function private function_7f07b193ab3d631c() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  wait 5;

  if(function_45ad351565cca4b6()) {
    self playsoundtoplayer("uin_t10_skirmish_becoming_target", self);
    hud_message::function_78fedf6f526825f4("skirmish_has_bounty", level.gametypebundle.var_e662dd7f27d462eb);
  }
}

function private function_f766231a589c47d8(var_57feb41dc142bc78) {
  if(!isDefined(level.var_249b4c00fa268387)) {
    return;
  }

  if(isDefined(level.var_c8b1130f599f081c)) {
    foreach(player in teams::getfriendlyplayers(level.var_c8b1130f599f081c)) {
      player function_acf6364ca566e061(0);
    }
  }

  level.var_c8b1130f599f081c = var_57feb41dc142bc78;

  foreach(player in teams::getsquadmates(level.var_c8b1130f599f081c, level.var_249b4c00fa268387[level.var_c8b1130f599f081c], 0)) {
    player function_acf6364ca566e061(1);
  }
}

function private function_1f7380132610e846() {
  bountyScore = 0;

  foreach(currentteam, var_d63743b6dce17799 in level.teamdata) {
    if(!team_utility::isgameplayteam(currentteam)) {
      continue;
    }

    teamscore = gamescore::getteamscore(currentteam);

    if(!isDefined(level.var_c8b1130f599f081c) || bountyScore < teamscore) {
      function_72ed97ea9364bc57(currentteam);
      function_f766231a589c47d8(currentteam);
      bountyScore = teamscore;
    }
  }
}

function function_45ad351565cca4b6() {
  if(!isDefined(level.var_c8b1130f599f081c)) {
    return false;
  }

  if(!isDefined(level.var_249b4c00fa268387[level.var_c8b1130f599f081c])) {
    return false;
  }

  if(self.team == level.var_c8b1130f599f081c) {
    if(self.sessionsquadid == level.var_249b4c00fa268387[level.var_c8b1130f599f081c]) {
      return true;
    }
  }

  return false;
}

function function_98bac91f9c3ec633(potentialteam, squadindex) {
  if(level.var_d2692067c70d3c43 || !isDefined(potentialteam)) {
    return;
  }

  if(gamescore::getteamscore(potentialteam) <= getomnvar("ui_scorelimit") * level.var_600075cc3aa1580c / 100) {
    return;
  }

  function_d097408811567977(potentialteam);
  var_f22b1488679147b5 = 0;
  var_4bc11a5811951b3c = 0;

  if(level.var_c8b1130f599f081c) {
    var_f22b1488679147b5 = potentialteam != level.var_c8b1130f599f081c && gamescore::getteamscore(level.var_c8b1130f599f081c) < gamescore::getteamscore(potentialteam);

    if(potentialteam === level.var_c8b1130f599f081c && squadindex != level.var_249b4c00fa268387[level.var_c8b1130f599f081c]) {
      var_981b9d553b0bc003 = level.var_f1f6e337503d4972[potentialteam][level.var_249b4c00fa268387[level.var_c8b1130f599f081c]];
      var_60ea3a22e36ef124 = level.var_f1f6e337503d4972[potentialteam][squadindex];
      var_4bc11a5811951b3c = var_981b9d553b0bc003 < var_60ea3a22e36ef124;
    }
  }

  if(!level.var_c8b1130f599f081c || var_f22b1488679147b5 || var_4bc11a5811951b3c) {
    function_72ed97ea9364bc57(potentialteam);
    function_f766231a589c47d8(potentialteam);
    thread function_937f205e682d1c8c();
  }
}

function private function_574c8469c2640363() {
  level endon(#"game_ended");

  while(true) {
    debugenabled = getdvarint(@ "hash_b3d9c25ea57d795f", 0);

    if(debugenabled) {
      players = teams::getfriendlyplayers(level.var_c8b1130f599f081c);

      foreach(player in players) {
        sphere(player.origin + (0, 0, 250), 100);
      }
    }

    waitframe();
  }
}

# /