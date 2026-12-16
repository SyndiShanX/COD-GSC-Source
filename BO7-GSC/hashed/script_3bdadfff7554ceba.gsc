/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3bdadfff7554ceba.gsc
**********************************************/

#using script_353e34c229ca1589;
#using scripts\mp\bots\bots;

#namespace namespace_a60e6d7e4e2fbfbf;

function init() {
  if(getdvarint(@ "hash_1a92c8ba1b57a968", 0) == 0) {
    return;
  }

  setdevdvar(@ "hash_ac6f58a6e20ed4c2", 1);

  createthreatbiasgroup("Bots");
  level thread function_26692ec9e085f55d();
}

function function_26692ec9e085f55d() {
  if(game["roundsPlayed"] > 0) {
    return;
  }

  if(level.teambased) {
    while(!game_utility_mp::gamehasstarted()) {
      wait 0.05;
    }
  } else {
    while(!level.prematchstarted) {
      waitframe();
    }
  }

  if(getdvarint(@ "hash_1a92c8ba1b57a968", 0) == 0) {
    return;
  }

  while(!game["gamestarted"]) {
    waitframe();
  }

  if(game["roundsPlayed"] > 0) {
    return;
  }

  if(!isDefined(level.var_ca355bb894fd699e)) {
    level.var_ca355bb894fd699e = level.teamnamelist;
  }

  if(!isDefined(level.var_d3d68f944e6094af)) {
    if(level.teambased) {
      if(isDefined(level.maxteamsize) && level.maxteamsize != 0) {
        level.var_d3d68f944e6094af = level.maxteamsize;
      } else {
        level.var_d3d68f944e6094af = 6;
      }
    } else {
      level.var_d3d68f944e6094af = int(7) / 2;
    }
  }

  while(level.var_2fde854ff9118643) {
    waitframe();
  }

  if(!level.onlinegame) {
    while(!isDefined(level.player)) {
      waitframe();
    }

    if(level.teambased) {
      level.var_ca355bb894fd699e = arrayremove(level.var_ca355bb894fd699e, level.player.pers["<dev string:x24>"]);
      level.var_ca355bb894fd699e = arraycombine([level.player.pers["<dev string:x24>"]], level.var_ca355bb894fd699e);
    } else {
      level.var_ca355bb894fd699e = ["<dev string:x29>", "<dev string:x30>"];
    }
  }

  level thread outline_players();

  foreach(entry in level.var_ca355bb894fd699e) {
    if(isDefined(level.player) && level.player.pers["team"] == entry) {
      num_to_spawn = level.var_d3d68f944e6094af - 1;

      if(issplitscreen()) {
        num_to_spawn = level.var_d3d68f944e6094af - 1;
      }
    } else {
      num_to_spawn = level.var_d3d68f944e6094af;
    }

    level thread bots::spawn_bots(num_to_spawn, entry, undefined, undefined, undefined, "recruit");
  }
}

function outline_players() {
  if(!getdvarint(@ "hash_e40a51d94d1570ea", 0)) {
    return;
  }

  while(true) {
    if(isDefined(level.players)) {
      foreach(player in level.players) {
        if(isDefined(level.player) && player.pers["team"] == level.player.pers["team"]) {
          player hudoutlineenable("outline_nodepth_green");
          continue;
        }

        player hudoutlineenable("outline_nodepth_red");
      }
    }

    wait 0.25;
  }
}

function pause() {
  level.var_2fde854ff9118643 = 1;
}

function run() {
  level.var_2fde854ff9118643 = 0;
}

function function_654398669848ca76(teams) {
  level.var_ca355bb894fd699e = teams;
}

function function_9c34b2b20eea4249(count) {
  level.var_d3d68f944e6094af = count;
}

function modegetforceoperatorcustomization(player, operatorref, operatorskinref) {
  return ["jup_mp_delta", 0];
}