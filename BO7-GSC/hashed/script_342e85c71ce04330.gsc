/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_342e85c71ce04330.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using script_3c8ea7f78632414c;
#using script_596b87215f1ff115;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\hud_message;

#namespace nemesis;

function autoexec init() {
  callback::add(#"player_connect", &onplayerconnect);
  callback::add(#"player_disconnect", &onplayerdisconnect);
  callback::add(#"hash_244314ef9125e636", &function_a34aef984160a893);
  callback::add(#"player_spawned", &onplayerspawned);
  callback::add(#"game_ended", &on_game_ended);
  level.var_d0178ed48c6b73db = level.gametypebundle.var_d0178ed48c6b73db ?? 5;
  level.var_ac8a8e3512865d66 = level.gametypebundle.var_ac8a8e3512865d66 ?? 3;
  level.var_50f05a36ae584 = level.gametypebundle.var_50f05a36ae584 ?? 1;
  level.var_617f4904a95d0856 = level.gametypebundle.var_617f4904a95d0856 ?? 1;
}

function onplayerconnect(params) {
  self.pers[#"nemesisdata"] = [];
}

function onplayerdisconnect(params) {
  if(!isDefined(self.team)) {
    return;
  }

  playerid = self getentitynumber();
  enemyteam = team_utility::getotherteam(self.team);

  if(!enemyteam) {
    return;
  }

  enemyplayers = teams::getteamdata(enemyteam, "players");

  foreach(enemyplayer in enemyplayers) {
    enemyplayer.pers[#"nemesisdata"][playerid] = undefined;

    if(enemyplayer.pers[#"nemesisdata"][#"hash_b3da0cd231bf3f46"] == playerid) {
      enemyplayer function_d6e5bbe100d36c10(-1, self);
    }
  }
}

function function_a34aef984160a893(deathdata) {
  attacker = deathdata.attacker;
  attackerid = attacker.entnum ?? utility::get_entity_number(attacker);
  victim = deathdata.victim;
  victimid = victim.entnum ?? utility::get_entity_number(victim);

  if(!isPlayer(attacker) || !isPlayer(victim) || !player_utility::playersareenemies(attacker, victim)) {
    return;
  }

  if(weapon::iskillstreakweapon(deathdata.objweapon) && !weapon::function_1344ad15d2d7bd21(deathdata.objweapon)) {
    return;
  }

  var_3472883db354dee3 = attacker.pers[#"nemesisdata"][victimid];

  if(!var_3472883db354dee3) {
    var_3472883db354dee3 = {
      #var_62445ef139e0c301: 0, #var_4ce2be89357100be: 0, #points: 0
    };
    attacker.pers[#"nemesisdata"][victimid] = var_3472883db354dee3;
  }

  var_3472883db354dee3.points += level.var_50f05a36ae584;
  var_3472883db354dee3.var_4ce2be89357100be += 1;
  var_8a1f042fa1e3866e = victim.pers[#"nemesisdata"][attackerid];

  if(!var_8a1f042fa1e3866e) {
    var_8a1f042fa1e3866e = {
      #var_62445ef139e0c301: 0, #var_4ce2be89357100be: 0, #points: 0
    };
    victim.pers[#"nemesisdata"][attackerid] = var_8a1f042fa1e3866e;
  }

  var_8a1f042fa1e3866e.points += level.var_617f4904a95d0856;
  var_8a1f042fa1e3866e.var_62445ef139e0c301 += 1;

  if(victim.pers[#"nemesisdata"][#"hash_b3da0cd231bf3f46"] == attackerid) {
    victim.pers[#"nemesisdata"][#"hash_7c4ecc739a31e141"] = 0;
    victim updatecount(var_8a1f042fa1e3866e);
    victim playsoundtoplayer(#"hash_a7006138e078823", victim);
  }

  if(attacker.pers[#"nemesisdata"][#"hash_b3da0cd231bf3f46"] == victimid) {
    attacker updatecount(var_3472883db354dee3);

    if(!isDefined(attacker.pers[#"nemesisdata"][#"hash_7c4ecc739a31e141"])) {
      attacker.pers[#"nemesisdata"][#"hash_7c4ecc739a31e141"] = 0;
    }

    attacker.pers[#"nemesisdata"][#"hash_7c4ecc739a31e141"]++;

    if(!isDefined(attacker.pers[#"nemesisdata"][#"hash_b680df57910c5c98"])) {
      attacker.pers[#"nemesisdata"][#"hash_b680df57910c5c98"] = [];
    }

    if(!isDefined(attacker.pers[#"nemesisdata"][#"hash_b680df57910c5c98"][victimid])) {
      attacker.pers[#"nemesisdata"][#"hash_b680df57910c5c98"][victimid] = 0;
    }

    attacker.pers[#"nemesisdata"][#"hash_b680df57910c5c98"][victimid]++;

    if(attacker.pers[#"nemesisdata"][#"hash_b680df57910c5c98"][victimid] == 3) {
      attacker thread points::doscoreevent(#"nemesis_3_streak");
    }

    if(deathdata.meansofdeath == "MOD_EXECUTION") {
      attacker thread points::doscoreevent(#"nemesis_finishing_move");
    }

    attacker playsoundtoplayer(#"hash_f6b1ce19d3b341e1", attacker);
    attacker thread points::doscoreevent(#"nemesis_kill");
    attacker.var_850991e8213a0549 = 1;
    level callback::callback(#"hash_6c71d319dc089c27", {
      #attacker: attacker, #event: #"hash_f4d99b390951bb60"});
    return;
  }

  if(attacker function_e0045794a9429403(victim)) {
    attacker function_d6e5bbe100d36c10(victimid, victim);
    attacker updatecount(var_3472883db354dee3);
  }

  if(victim function_e0045794a9429403(attacker)) {
    victim function_d6e5bbe100d36c10(attackerid, attacker);
    victim updatecount(var_8a1f042fa1e3866e);
  }
}

function private onplayerspawned(params) {
  self.pers[#"nemesisdata"][#"hash_b680df57910c5c98"] = undefined;
}

function function_e0045794a9429403(player) {
  var_f46aa0ed2ebf7c69 = self.pers[#"nemesisdata"][player.entnum].points;

  if(var_f46aa0ed2ebf7c69 < level.var_d0178ed48c6b73db) {
    return false;
  }

  if(self.pers[#"nemesisdata"][#"hash_b3da0cd231bf3f46"] == player.entnum) {
    return false;
  }

  enemyplayers = teams::getteamdata(player.team, "players");

  foreach(enemyplayer in enemyplayers) {
    if(enemyplayer == player) {
      continue;
    }

    var_ab6fc874259ab2af = self.pers[#"nemesisdata"][enemyplayer.entnum ?? utility::get_entity_number(enemyplayer)].points;

    if(!isDefined(var_ab6fc874259ab2af)) {
      continue;
    }

    if(var_ab6fc874259ab2af + level.var_ac8a8e3512865d66 >= var_f46aa0ed2ebf7c69) {
      return false;
    }
  }

  return true;
}

function on_game_ended(params) {
  var_6f9b00680ed002d8 = level.var_6f9b00680ed002d8;

  foreach(player in level.players) {
    if(!player hasplayerdata()) {
      continue;
    }

    var_af85692af25a4d49 = player.pers[#"nemesisdata"][#"hash_b3da0cd231bf3f46"];
    var_468463913a76f19 = player.pers[#"nemesisdata"][var_af85692af25a4d49];

    if(var_af85692af25a4d49 != -1 && var_468463913a76f19) {
      var_d9d1692ad7ff537 = getentbynum(var_af85692af25a4d49);

      if(isDefined(var_d9d1692ad7ff537.clientid)) {
        player setplayerdata(var_6f9b00680ed002d8, #"aardata", #"nemesisdata", #"hasnemesis", 1);
        player setplayerdata(var_6f9b00680ed002d8, #"aardata", #"nemesisdata", #"clientid", var_d9d1692ad7ff537.clientid);
        player setplayerdata(var_6f9b00680ed002d8, #"aardata", #"nemesisdata", #"killedbycount", var_468463913a76f19.var_62445ef139e0c301);
        player setplayerdata(var_6f9b00680ed002d8, #"aardata", #"nemesisdata", #"killedcount", var_468463913a76f19.var_4ce2be89357100be);
        continue;
      }
    }

    player setplayerdata(var_6f9b00680ed002d8, #"aardata", #"nemesisdata", #"hasnemesis", 0);
  }
}

function private function_d6e5bbe100d36c10(var_aa8d888696132f3a, var_d9d1692ad7ff537) {
  self setclientomnvar("ui_nemesis_player_id", var_aa8d888696132f3a);

  if(var_aa8d888696132f3a != -1) {
    self.pers[#"nemesisdata"][#"hash_b3da0cd231bf3f46"] = var_aa8d888696132f3a;
    thread function_f58ac9d95a8bfae3(var_d9d1692ad7ff537);
    return;
  }

  self.pers[#"nemesisdata"][#"hash_b3da0cd231bf3f46"] = undefined;
}

function private updatecount(var_1464804f04747c4e) {
  self setclientomnvar("ui_nemesis_killed_by_count", var_1464804f04747c4e.var_62445ef139e0c301 ?? 0);
  self setclientomnvar("ui_nemesis_killed_count", var_1464804f04747c4e.var_4ce2be89357100be ?? 0);
}

function private function_f58ac9d95a8bfae3(var_d9d1692ad7ff537) {
  self endon(#"disconnect");

  while(!isalive(self)) {
    wait 0.1;
  }

  thread hud_message::showsplash("callout_splash_nemesis", undefined, var_d9d1692ad7ff537);
  self playsoundtoplayer(#"hash_3bc374e18690f6c8", self);
}