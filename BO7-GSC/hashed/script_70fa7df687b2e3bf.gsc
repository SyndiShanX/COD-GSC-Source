/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_70fa7df687b2e3bf.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_5ad24b30e5045cbe;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\shared\mp\utility;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\agents\agent_utility;
#using scripts\mp\gamescore;

#namespace namespace_3047dff6a502386b;

function function_84fa91f471681f87(zombietype, origin, angles = (0, randomint(360), 0), team = "axis") {
  aitype = function_b3988325430ce242(zombietype);
  return namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(aitype, origin, angles, team);
}

function function_b6f41600d513811d(settings) {
  if(!settings) {
    return;
  }

  if(settings.var_583144a97cdaecf6) {
    thread utility::animscriptedagent("spawn", "spawn_end", undefined, (0, 0, 0), "spawn_animating");
  }

  if(settings.maxhealth) {
    ai::function_38dbe69f03da5207(settings.maxhealth);
  }

  if(isDefined(settings.goalradius)) {
    self.goalradius = settings.goalradius;
  }

  if(isDefined(settings.var_2031d87f28676f26)) {
    self.stealth_enabled = settings.var_2031d87f28676f26;
  }

  if(isDefined(settings.pathenemyfightdist)) {
    self.pathenemyfightdist = settings.pathenemyfightdist;
  }

  if(isDefined(settings.movespeed)) {
    zombie_utils::function_a8ce00e0448cb6f0(settings.movespeed, settings.var_510a8220987501e7 ?? "horde_spawn", settings.var_ac2159d6951e3dbe ?? 1);
  }

  if(isDefined(settings.awarenessradius)) {
    self function_fa32376aaa88a7a2(self.origin, settings.awarenessradius);
  }

  if(settings.var_cf9882e99c9bc0e4) {
    self.var_cf9882e99c9bc0e4 = settings.var_cf9882e99c9bc0e4;
  }
}

function function_d459dbb12782be2d(team, optional_owner) {
  self[[level.setagentteam]](team, optional_owner);
}

function function_1a39d018d539d9a4(player, mindist = 300, var_61101f38c7a85085 = 0) {
  if(!player) {
    return;
  }

  var_68e48d95a0187354 = mindist * mindist;
  x = 2 * mindist * pow(-1, randomint(2));
  y = 2 * mindist * pow(-1, randomint(2));

  if(var_61101f38c7a85085) {
    safeorigin = getclosestpointonnavmesh(player.origin + (x, y, 0));
  } else {
    safeorigin = getrandomnavpoint(player.origin + (x, y, 0), mindist);
  }

  if(safeorigin) {
    var_d764e83ea699bb4c = utility::ispointinwater(safeorigin);

    if(var_d764e83ea699bb4c) {
      return;
    }

    foreach(p in level.players) {
      if(distance2dsquared(safeorigin, p.origin) < var_68e48d95a0187354) {
        return;
      }
    }
  }

  return safeorigin;
}

function function_352e5eb80d317f9e(count, zombietype, team, var_be481f0ba2377730) {
  level endon(#"game_ended");

  for(i = 0; i < count; i++) {
    origin = undefined;

    while(!origin) {
      player = utility::array_random(level.players);
      origin = function_1a39d018d539d9a4(player);

      if(!origin) {
        waitframe();
      }
    }

    ai = function_84fa91f471681f87(zombietype, origin, (0, randomint(360), 0), team);

    if(isagent(ai)) {
      ai function_b6f41600d513811d(var_be481f0ba2377730);
    }

    waitframe();
  }
}

function function_6d5b2d2dd94015f6(zombietype, targetcount, team, var_be481f0ba2377730, var_f7be93ad1e33a29a) {
  level endon(#"game_ended");
  level endon("stop_zombie_spawns_" + zombietype);

  if(!isDefined(var_f7be93ad1e33a29a)) {
    var_f7be93ad1e33a29a = 10;
  }

  while(true) {
    var_3a586976ec4f7e10 = targetcount - agent_utility::getnumactiveagents(zombietype);

    if(var_3a586976ec4f7e10 > 0) {
      level thread function_352e5eb80d317f9e(var_3a586976ec4f7e10, zombietype, team, var_be481f0ba2377730);
    }

    wait var_f7be93ad1e33a29a;
  }
}

function function_95f8261172e0fceb(var_9adb6a37040489e9) {
  if(!var_9adb6a37040489e9) {
    return;
  }

  foreach(zombietype in var_9adb6a37040489e9) {
    foreach(zombie in agent_utility::getactiveagentsoftype(zombietype)) {
      if(zombie) {
        zombie kill();
        waitframe();
      }
    }
  }
}

function function_96e8ad309c3d5340(handler) {
  if(!handler) {
    return;
  }

  callback::get_template("zombie") callback::add("on_zombie_ai_damaged", handler);
}

function function_6c0fdc0c23f23397() {
  if(getdvarint(@ "hash_30ebbc7a38567d8c", 1)) {
    level callback::add(#"player_death", &function_82701a6018294dbb);
  }
}

function function_82701a6018294dbb(deathdata) {
  victim = self;
  attacker = deathdata.attacker;

  if(!isPlayer(victim) || !isagent(attacker) || isPlayer(attacker)) {
    return;
  }

  if(level.assists_disabled || !victim.attackers) {
    return;
  }

  foreach(player in victim.attackers) {
    if(!damage::_validateattacker(player)) {
      continue;
    }

    if(isagent(player) || player == victim) {
      continue;
    }

    attackerdata = victim.attackerdata[player.guid];

    if(!attackerdata) {
      continue;
    }

    assistweapon = attackerdata.objweapon;
    bonusmagnitude = 0;

    if(attackerdata.damage) {
      if(attackerdata.damage >= 70) {
        bonusmagnitude = 2;
      } else if(attackerdata.damage >= 35) {
        bonusmagnitude = 1;
      }
    }

    player thread gamescore::processassist(victim, assistweapon, bonusmagnitude, attackerdata.damage);
  }
}

function function_c48ec991a151d7ca(friendlyteam, var_ac264e391bade911) {
  foreach(player in level.players) {
    function_281fbcb10cdce0df(player, friendlyteam);
  }

  zombies = function_b28085d4c8a1dda1(var_ac264e391bade911);

  foreach(zombie in zombies) {
    function_44808593c36bbd6a(zombie, friendlyteam);
  }
}

function function_b28085d4c8a1dda1(var_ac264e391bade911) {
  zombies = getaiarray(var_ac264e391bade911);
  var_4c6516944983d5d8 = [];

  foreach(zombie in zombies) {
    if(isalive(zombie)) {
      var_4c6516944983d5d8[var_4c6516944983d5d8.size] = zombie;
    }
  }

  return var_4c6516944983d5d8;
}

function function_281fbcb10cdce0df(player, friendlyteam) {
  if(!isPlayer(player)) {
    return;
  }

  if(player.team == friendlyteam) {
    player setclientomnvar("gp_zombies_are_my_friends", 1);
    return;
  }

  player setclientomnvar("gp_zombies_are_my_friends", 0);
}

function function_896d0f86ab8af668(var_cc26e83901f78309, friendlyteam) {
  function_44808593c36bbd6a(var_cc26e83901f78309, friendlyteam, #"active_subtle");
}

function function_44808593c36bbd6a(var_cc26e83901f78309, friendlyteam, var_1c3a3c252a85f00c) {
  if(!var_cc26e83901f78309 || !isagent(var_cc26e83901f78309) || !var_cc26e83901f78309 isscriptable() || !var_cc26e83901f78309 getscriptablehaspart(#"zombie_friend_team")) {
    return;
  }

  var_cc26e83901f78309 utility::function_7c10ea82c1e305b8(#"zombie_friend_icon", #"off");
  var_cc26e83901f78309 utility::function_7c10ea82c1e305b8(#"zombie_friend_team", #"off");
  waitframe();

  if(!var_cc26e83901f78309 || !isagent(var_cc26e83901f78309) || !var_cc26e83901f78309 isscriptable() || !var_cc26e83901f78309 getscriptablehaspart(#"zombie_friend_team")) {
    return;
  }

  if(!isDefined(friendlyteam)) {
    friendlyteam = var_cc26e83901f78309.team;
  }

  var_cc26e83901f78309 utility::function_7c10ea82c1e305b8(#"zombie_friend_icon", var_1c3a3c252a85f00c ?? #"active");
  var_cc26e83901f78309 function_474bcbb86b733bef(#"zombie_friend_icon", friendlyteam);
  var_cc26e83901f78309 utility::function_7c10ea82c1e305b8(#"zombie_friend_team", #"friend_selector");
}