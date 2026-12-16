/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_rackets.gsc
***********************************************/

#using script_15074130da8a935c;
#using scripts\common\utility;
#using scripts\mp\agents\agent_utility;
#using scripts\mp\ai_behavior;
#using scripts\mp\ai_mp_controller;
#using scripts\mp\flags;
#using scripts\mp\gametypes\br_circle;
#using scripts\mp\objidpoolmanager;

#namespace br_rackets;

function init() {
  level.brgametype.var_47ce4b3d105585e2 = getdvarint(@ "hash_158f6c01ccefb107", 0) == 1;

  if(!level.brgametype.var_47ce4b3d105585e2) {
    return;
  }

  level.brgametype.var_52e8752842594374 = getdvarint(@ "hash_beef8246b709c849", 5);
  level.brgametype.var_5e4a4a3341dd8134 = getdvarint(@ "hash_ec1144da8d0ebb36", 4);
  level.brgametype.var_d3a25a9e6dff7e4b = getdvarint(@ "hash_ba144c4a820cd8f9", 1);
  level.brgametype.var_67e26929d56f508 = getdvarint(@ "hash_e2660ec466d23bf9", 100);
  level.brgametype.var_e0533d9d06e53e5e = pow(getdvarint(@ "hash_7000264c08e7ac45", 500), 2);
  level.brgametype.var_92c71b64c7c15f2a = getdvarint(@ "hash_3a8f51b0eaa8b895", 3);
  level.brgametype.var_2a1349505ec4c80c = getdvarint(@ "hash_22c52597541ec14c", 100);
  var_2da5c596ed4b34b4 = utility::getStructArray("racket", "targetname");

  if(var_2da5c596ed4b34b4.size == 0 || level.brgametype.var_52e8752842594374 == 0) {
    assertmsg("<dev string:x24>");
    return;
  }

  if(var_2da5c596ed4b34b4.size < level.brgametype.var_52e8752842594374) {
    assertmsg("<dev string:x5b>");
    level.brgametype.var_52e8752842594374 = var_2da5c596ed4b34b4.size;
  }

  var_2da5c596ed4b34b4 = utility::array_randomize(var_2da5c596ed4b34b4);

  foreach(racket in var_2da5c596ed4b34b4) {
    function_c90fc7899a1a8752(racket);
  }

  level.brgametype.var_382f1214657acecf = [];

  for(i = 0; i < level.brgametype.var_52e8752842594374; i++) {
    racket = var_2da5c596ed4b34b4[i];
    level.brgametype.var_382f1214657acecf[level.brgametype.var_382f1214657acecf.size] = racket;
    thread function_6066fdd418540fb1(racket);
  }

  flags::gameflagwait("prematch_fade_done");
  ai_mp_controller::function_66158f2c23037bef("racket");

  foreach(racket in level.brgametype.var_382f1214657acecf) {
    thread racket_activate(racket);
  }
}

function function_c90fc7899a1a8752(racket) {
  racket.guardnodes = [];
  racket.cachenodes = [];
  racket.flagnodes = [];
  var_5a0da6fd00da6b8d = utility::getStructArray(racket.target, "targetname");

  foreach(node in var_5a0da6fd00da6b8d) {
    if(!isDefined(node.script_noteworthy)) {
      continue;
    }

    script_noteworthy = tolower(node.script_noteworthy);

    switch (script_noteworthy) {
      case #"hash_7df245010bdec44e":
        racket.guardnodes[racket.guardnodes.size] = node;
        break;
      case #"hash_dc0a55772fe305c5":
        racket.cachenodes[racket.cachenodes.size] = node;
        break;
      case #"hash_f4cfb31523436f37":
        racket.flagnodes[racket.flagnodes.size] = node;
        break;
      default:
        break;
    }
  }
}

function function_6066fdd418540fb1(racket) {
  var_408328fd83fdfedf = function_f4ad964e62958e4e(racket);

  if(isDefined(var_408328fd83fdfedf)) {
    var_408328fd83fdfedf = "brstageditems:" + var_408328fd83fdfedf;
    thread namespace_7a356570d87c3c16::init(var_408328fd83fdfedf, undefined, 1);
  }
}

function racket_activate(racket) {
  level endon(#"game_ended");
  racket.agents = [];
  racket.guardnodes = utility::array_randomize(racket.guardnodes);
  function_53fa6fe6644d0942(racket, level.brgametype.var_5e4a4a3341dd8134, 1);
  function_53fa6fe6644d0942(racket, level.brgametype.var_d3a25a9e6dff7e4b, 2);
  ai_mp_controller::function_7415f2b98f305b24(0);
  racket.cachenodes = utility::array_randomize(racket.cachenodes);
  function_39c61219aaec7cab(racket);
  racket_spawnflags(racket);
  function_80a546d9de2e55fc(racket);
  thread function_42ecc6b1410b5278(racket);
}

function function_f4ad964e62958e4e(racket) {
  var_f91649f37c39e6e6 = racket.script_noteworthy;

  if(!isDefined(var_f91649f37c39e6e6)) {
    return;
  }

  mapname = level.mapname;
  var_d013e2aafff83a7f = strtok(mapname, "_");
  var_fb7fec48b59a7a65 = var_d013e2aafff83a7f[var_d013e2aafff83a7f.size - 1];
  return "wz2_" + var_fb7fec48b59a7a65 + "_staged_" + var_f91649f37c39e6e6;
}

function function_53fa6fe6644d0942(racket, number, tier) {
  if(racket.guardnodes.size < number) {
    msg = "Not enough guard nodes with target : " + racket.target;
    assertmsg(msg);
    number = racket.guardnodes.size;
  }

  for(i = 0; i < number; i++) {
    guardnode = racket.guardnodes[0];
    agent = function_8cde0d0fde87a3c5(racket, guardnode, tier);
    racket.agents[racket.agents.size] = agent;
    racket.guardnodes[0] = undefined;
    function_cdc669dbc8ea2101(racket.guardnodes);
  }
}

function function_8cde0d0fde87a3c5(racket, guardnode, tier) {
  basetype = ai_mp_controller::function_3a4bd0fc4d6012b0();
  aitype = ai_mp_controller::function_f7aef6871cda828(basetype, tier);
  spawnlocation = getclosestpointonnavmesh(guardnode.origin + (0, 0, 30));
  agent = ai_mp_controller::ai_mp_requestspawnagent(aitype, spawnlocation, undefined, "absolute", "racket");

  if(isagent(agent)) {
    agent.health = level.brgametype.var_67e26929d56f508;
    agent.maxhealth = level.brgametype.var_67e26929d56f508;
    agent.combatmode = "cover";
    agent.maxsightdistsqrd = level.brgametype.var_e0533d9d06e53e5e;
    agent thread ai_behavior::behavior_GuardStationary(agent, 0, spawnlocation);
    agent thread agent_watchdeath(racket);
    return agent;
  }
}

function function_39c61219aaec7cab(racket) {
  number = level.brgametype.var_92c71b64c7c15f2a;

  if(racket.cachenodes.size < number) {
    msg = "Not enough cache nodes with target : " + racket.target;
    assertmsg(msg);
    number = racket.cachenodes.size;
  }

  for(i = 0; i < number; i++) {
    node = racket.cachenodes[i];
    roll = randomint(100);
    cachetype = "br_loot_cache";

    if(roll < level.brgametype.var_2a1349505ec4c80c) {
      cachetype = "br_loot_cache_lege";
    }

    scriptable = spawnscriptable(cachetype, node.origin, node.angles);
    scriptable setscriptablepartstate("body", "closed_usable");
  }
}

function racket_spawnflags(racket) {
  if(racket.flagnodes.size < 0) {
    msg = "No flag node found with target : " + racket.target;
    assertmsg(msg);
  }

  foreach(node in racket.flagnodes) {
    utility::spawn_model("fabric_rectangular_aq_flag_windlevel_2_konni", node.origin, node.angles);
  }
}

function function_80a546d9de2e55fc(racket) {
  objidnum = objidpoolmanager::requestobjectiveid(99);
  objidpoolmanager::objective_add_objective(objidnum, "active", racket.origin, "hud_icon_objective_rackets", "icon_regular");
  objective_setbackground(objidnum, 1);
  objective_setrotateonminimap(objidnum, 1);
  objective_sethideelevation(objidnum, 1);
  objidpoolmanager::objective_playermask_showtoall(objidnum);
  racket.objidnum = objidnum;
}

function function_99396aaa616f65d8(racket) {
  objective_delete(racket.objidnum);
  objidpoolmanager::returnobjectiveid(racket.objidnum);
  racket notify(#"cleared");
}

function function_42ecc6b1410b5278(racket) {
  level endon(#"game_ended");
  racket endon(#"cleared");

  while(true) {
    if(br_circle::function_6bf5d4e680297398(racket.origin)) {
      if(racket.agents.size != 0) {
        foreach(agent in racket.agents) {
          agent_utility::killagent(agent);
        }
      }
    }

    wait 1;
  }
}

function agent_watchdeath(racket) {
  level endon(#"game_ended");
  self waittill(#"death");
  racket.agents = arrayremove(racket.agents, self);

  if(racket.agents.size == 0) {
    function_99396aaa616f65d8(racket);
  }
}