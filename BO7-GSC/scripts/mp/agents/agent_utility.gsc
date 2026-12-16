/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\agents\agent_utility.gsc
***********************************************/

#using script_4f9ce8d249a99f4a;
#using scripts\common\game_utility;
#using scripts\common\values;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\common;
#using scripts\mp\spawnlogic;

#namespace agent_utility;

function agentfunc(func_name) {
  assert(isagent(self));
  assert(isDefined(func_name));
  assert(isDefined(self.agent_type));
  assert(isDefined(level.agent_funcs[self.agent_type]));
  assert(isDefined(level.agent_funcs[self.agent_type][func_name]));

  if(isDefined(self.unittype) && isDefined(level.agent_funcs[self.unittype][func_name])) {
    return level.agent_funcs[self.unittype][func_name];
  }

  return level.agent_funcs[self.agent_type][func_name];
}

function function_1d67c3e48637c5d6(func_name) {
  assert(isDefined(func_name));

  if(isDefined(level.var_2ec1901dea093e19["player"][func_name])) {
    return level.var_2ec1901dea093e19["player"][func_name];
  }

  return level.var_2ec1901dea093e19["player"][func_name];
}

function set_agent_team(team, optional_owner) {
  self.team = team;
  self.agentteam = team;
  self.pers["team"] = team;
  self.owner = optional_owner;
  self setotherent(optional_owner);
  self setentityowner(optional_owner);
}

function initagentscriptvariables() {
  self.agent_type = "player";
  self.pers = [];
  self.hasdied = 0;
  self.isactive = 0;
  self.isagent = 1;
  self.wasti = 0;
  self.entity_number = self getentitynumber();
  self.agent_teamparticipant = 0;
  self.agent_gameparticipant = 0;
  self.agentname = undefined;
  self.ignoreall = istrue(level.var_df336712f37ebfc0);
  self.ignoreme = 0;
  self detachall();
  self.headmodel = undefined;
  initplayerscriptvariables(0);
}

function initplayerscriptvariables(asplayer) {
  if(!asplayer) {
    self.class = undefined;
    self.lastclass = undefined;
    self.movespeedscaler = undefined;
    self.avoidkillstreakonspawntimer = undefined;
    self.guid = undefined;
    self.name = undefined;
    self.perks = undefined;
    self.weaponlist = undefined;
    self.objectivescaler = undefined;
    self.touchtriggers = undefined;
    self.carryobject = undefined;
    self.canpickupobject = undefined;
    self.sessionteam = undefined;
    self.sessionstate = undefined;
    self.lastspawntime = undefined;
    self.lastspawnpoint = undefined;
    val::nuke("weapon");
    val::nuke("weapon_switch");
    val::nuke("offhand_weapons");
    val::nuke("usability");
    self.shieldbullethits = undefined;
    self.recentshieldxp = undefined;
    return;
  }

  self.movespeedscaler = 1;

  if(common::function_8ff835bf23198a0("moveSpeedScaler")) {
    common::function_d85a92c557ea5a52("moveSpeedScaler");
  }

  self.avoidkillstreakonspawntimer = level.spawnprotectiontimer;
  self.guid = player::getuniqueid();
  self.name = self.guid;
  self.sessionteam = self.team;
  self.sessionstate = "playing";
  self.shieldbullethits = 0;
  self.recentshieldxp = 0;
  self.agent_gameparticipant = 1;
  self.objectivescaler = 1;
  gameobjects::init_player_gameobjects();
}

function activateagent() {
  if(!self.isactive) {
    assert(self.connecttime == gettime(), "<dev string:x24>");
  }

  self.isactive = 1;
}

function deactivateagent() {
  thread deactivateagentdelayed();
}

function deactivateagentdelayed() {
  self notify(#"hash_d0d9ad4b9d87f60e");
  self endon(#"hash_d0d9ad4b9d87f60e");

  if(namespace_e4660467b9c59405::isgameparticipant(self)) {
    namespace_e4660467b9c59405::removefromparticipantsarray();
  }

  namespace_e4660467b9c59405::removefromcharactersarray();
  wait 0.05;
  self.isactive = 0;
  self.hasdied = 0;
  self.owner = undefined;
  self.connecttime = undefined;

  foreach(character in level.characters) {
    if(isDefined(character.attackers)) {
      foreach(index, attacker in character.attackers) {
        if(attacker == self) {
          character.attackers[index] = undefined;
        }
      }
    }
  }

  if(isDefined(self.headmodel)) {
    self detach(self.headmodel);
    self.headmodel = undefined;
  }

  self notify(#"disconnect");
}

function getnumactiveagents(type = "all") {
  agents = getactiveagentsoftype(type);
  return agents.size;
}

function getactiveagentsoftype(type) {
  assert(isDefined(type));
  agents = [];

  if(!isDefined(level.agentarray)) {
    return agents;
  }

  foreach(agent in level.agentarray) {
    if(agent.isactive) {
      if(type == "all" || agent.agent_type == type || agent.subclass == type || agent.type == type) {
        agents[agents.size] = agent;
      }
    }
  }

  return agents;
}

function getnumownedactiveagents(player) {
  return getnumownedactiveagentsbytype(player, "all");
}

function getnumownedactiveagentsbytype(player, type) {
  assert(isDefined(type));
  numownedactiveagents = 0;

  if(!isDefined(level.agentarray)) {
    return numownedactiveagents;
  }

  foreach(agent in level.agentarray) {
    if(agent.isactive) {
      if(agent.owner == player) {
        if(type == "all" && agent.agent_type != "alien" || agent.agent_type == type) {
          numownedactiveagents++;
        }
      }
    }
  }

  return numownedactiveagents;
}

function getnumownedagentsonteambytype(team, type) {
  assert(isDefined(team) && isDefined(type));
  numownedactiveagents = 0;

  if(!isDefined(level.agentarray)) {
    return numownedactiveagents;
  }

  foreach(agent in level.agentarray) {
    if(agent.isactive) {
      if(agent.team == team) {
        if(type == "all" && agent.agent_type != "alien" || agent.agent_type == type) {
          numownedactiveagents++;
        }
      }
    }
  }

  return numownedactiveagents;
}

function getvalidspawnpathnodenearplayer(var_503e0e32b4b7bd4f, var_ce7f334c87ea1444) {
  assert(isPlayer(self));
  nodearray = getnodesinradius(self.origin, 350, 64, 128, "Path");

  if(!isDefined(nodearray) || nodearray.size == 0) {
    return;
  }

  if(isDefined(level.waterdeletez) && isDefined(level.trigunderwater)) {
    var_bac2304f5225d4c8 = nodearray;
    nodearray = [];

    foreach(node in var_bac2304f5225d4c8) {
      if(node.origin[2] > level.waterdeletez || !ispointinvolume(node.origin, level.trigunderwater)) {
        nodearray[nodearray.size] = node;
      }
    }
  }

  playerdirection = anglesToForward(self.angles);
  bestdot = -10;
  playerheight = spawnlogic::getplayertraceheight(self);
  zoffset = (0, 0, playerheight);

  if(!isDefined(var_503e0e32b4b7bd4f)) {
    var_503e0e32b4b7bd4f = 0;
  }

  if(!isDefined(var_ce7f334c87ea1444)) {
    var_ce7f334c87ea1444 = 0;
  }

  var_6cf435845c89e428 = [];
  var_817982811baae1e = [];

  foreach(pathnode in nodearray) {
    if(!pathnode doesnodeallowstance("stand") || isDefined(pathnode.no_agent_spawn)) {
      continue;
    }

    var_16ed23c977a1370a = vectorNormalize(pathnode.origin - self.origin);
    dot = vectordot(playerdirection, var_16ed23c977a1370a);

    for(i = 0; i < var_817982811baae1e.size; i++) {
      if(dot > var_817982811baae1e[i]) {
        for(j = var_817982811baae1e.size; j > i; j--) {
          var_817982811baae1e[j] = var_817982811baae1e[j - 1];
          var_6cf435845c89e428[j] = var_6cf435845c89e428[j - 1];
        }

        break;
      }
    }

    var_6cf435845c89e428[i] = pathnode;
    var_817982811baae1e[i] = dot;
  }

  for(i = 0; i < var_6cf435845c89e428.size; i++) {
    pathnode = var_6cf435845c89e428[i];
    tracestart = self.origin + zoffset;
    traceend = pathnode.origin + zoffset;

    if(i > 0) {
      wait 0.05;
    }

    if(!sighttracepassed(tracestart, traceend, 0, self)) {
      continue;
    }

    if(var_ce7f334c87ea1444) {
      if(i > 0) {
        wait 0.05;
      }

      hitpos = playerphysicstrace(pathnode.origin + zoffset, pathnode.origin);

      if(distancesquared(hitpos, pathnode.origin) > 1) {
        continue;
      }
    }

    if(var_503e0e32b4b7bd4f) {
      if(i > 0) {
        wait 0.05;
      }

      hitpos = physicstrace(tracestart, traceend);

      if(distancesquared(hitpos, traceend) > 1) {
        continue;
      }
    }

    return pathnode;
  }
}

function function_305eb563bc53733d() {
  if(self getstance() == "crouch") {
    center = self.origin + 0.5 * (0, 0, 50);
  } else if(self getstance() == "prone") {
    center = self.origin + 0.5 * (0, 0, 48);
  } else {
    center = self.origin + 0.5 * (0, 0, 72);
  }

  return center;
}

function function_fa6ba9e10b560337() {
  if(self getstance() == "crouch") {
    center = self.origin + (0, 0, 50);
  } else if(self getstance() == "prone") {
    center = self.origin + (0, 0, 48);
  } else {
    center = self.origin + (0, 0, 72);
  }

  return center;
}

function killagent(agent) {
  for(giveup = 5; isalive(agent) && giveup > 0; giveup--) {
    agent dodamage(agent.health + 5000000, agent.origin);
  }
}

function killdog() {
  self[[agentfunc("on_damaged")]](level, undefined, self.health + 1, 0, "MOD_CRUSH", "none", (0, 0, 0), (0, 0, 0), "none", 0);
}

function isspecifiedunittype(unittype) {
  return self.unittype == unittype;
}

function iscivilian(agent) {
  var_1cba2aabe2a76123 = agent.category;
  return var_1cba2aabe2a76123 == "civilian";
}

function function_9ebab4dc1b64e765(agent) {
  if(!(isDefined(agent) && isDefined(agent.agent_type))) {
    return 0;
  }

  return issubstr(agent.agent_type, "_merc");
}

function function_b849df74cb3af61f(agent) {
  if(!(isDefined(agent) && isDefined(agent.agent_type))) {
    return 0;
  }

  return issubstr(agent.agent_type, "_ru");
}

function istier3(agent) {
  if(!(isDefined(agent) && isDefined(agent.agent_type))) {
    return 0;
  }

  return issubstr(agent.agent_type, "tier3");
}