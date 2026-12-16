/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\overseer.gsc
**************************************/

#using script_194f8050b4a6d3a1;
#using script_3528d80049ffbcc0;
#using script_3c8ea7f78632414c;
#using script_3ceee332bf1eaf4b;
#using script_4f9ce8d249a99f4a;
#using scripts\anim\battlechatter;
#using scripts\anim\dialogue;
#using scripts\common\utility;
#using scripts\mp\ai_behavior;
#using scripts\mp\ai_reinforcements;
#using scripts\mp\entityheadicons;
#using scripts\mp\poi;

#namespace overseer;

function function_c9a2b7c2760d07b8() {
  waitframe();

  if(!poi::poi_issystemactive()) {
    return;
  }

  level.overseer = spawnStruct();
  function_6af7f01519bbc722();
  setdvarifuninitialized(@ "hash_451b4b1e40b7b2ae", 2);
  setdvarifuninitialized(@ "hash_c32b050cf4dbed9c", 5);
  function_9c70c35dfe7930a4();
  level waittill(#"matchStartTimer_done");
  waitframe();
  function_111a7414d08fe83d();
  level thread function_4b6afa8ef51c7500();
  level thread function_25a45f056e2ccf4f();
  function_9f31aa04a91889a5();
}

function function_6af7f01519bbc722() {
  level.overseer.poi = [];

  foreach(poiname, poi in level.poi) {
    level.overseer.poi[poiname] = spawnStruct();
    level.overseer.poi[poiname].var_f6ec3f9b126bc5b8 = 0;
    level.overseer.poi[poiname].name = poiname;
    level.overseer.poi[poiname].var_3895a3e254157f22 = [];
    level.overseer.poi[poiname].var_92c1b821e33d2d89 = 0;
    level.overseer.poi[poiname].var_85adfb59175c9303 = [];
    level.overseer.poi[poiname].var_ec857a9702e93e81 = [];
    level.overseer.poi[poiname].eventwaittime = 0;
  }
}

function function_9c70c35dfe7930a4() {
  level.eventgraph = [];

  foreach(poiname, poi in level.poi) {
    function_458a2d9f6b92cda5(poiname, 0, 1, 5, undefined);
    function_458a2d9f6b92cda5(poiname, 0, 2, 10, &function_27fd81ec2e9c5631);
    function_458a2d9f6b92cda5(poiname, 0, 4, 0, &function_d24bf53ce40eb680);
    function_458a2d9f6b92cda5(poiname, 0, 3, 0, &function_ed6e36fa635d0df2);
    function_458a2d9f6b92cda5(poiname, 0, 5, 0, &function_44bfdc9060d73a36);
    function_458a2d9f6b92cda5(poiname, 2, 1, 5, undefined);
    function_458a2d9f6b92cda5(poiname, 2, 2, 10, &function_27fd81ec2e9c5631);
    function_458a2d9f6b92cda5(poiname, 2, 4, 0, &function_d24bf53ce40eb680);
    function_458a2d9f6b92cda5(poiname, 2, 3, 0, &function_ed6e36fa635d0df2);
    function_458a2d9f6b92cda5(poiname, 2, 5, 0, &function_44bfdc9060d73a36);
    function_458a2d9f6b92cda5(poiname, 3, 1, 5, undefined);
    function_458a2d9f6b92cda5(poiname, 3, 2, 10, &function_27fd81ec2e9c5631);
    function_458a2d9f6b92cda5(poiname, 3, 5, 0, &function_44bfdc9060d73a36);
  }
}

function function_9f31aa04a91889a5() {
  foreach(var_cbc1799295ac2713 in level.overseer.poi) {
    var_cbc1799295ac2713 thread function_a4bf68f64d25b7c2();
  }
}

function function_111a7414d08fe83d() {
  foreach(player in level.players) {
    if(isbot(player)) {
      continue;
    }

    player.var_28c56b3d77144c95 = [];

    foreach(poiname, poi in level.poi) {
      player.var_28c56b3d77144c95[poiname] = spawnStruct();
      player.var_28c56b3d77144c95[poiname].var_a707ad59a905a5e9 = [];
      player.var_28c56b3d77144c95[poiname].var_3895a3e254157f22 = [];
      player.var_28c56b3d77144c95[poiname].eventcooldowns = [];
    }
  }
}

function function_458a2d9f6b92cda5(poiname, stateindex, eventindex, weight, eventcallback) {
  if(!(isDefined(poiname) && isDefined(stateindex) && isDefined(eventindex) && isDefined(weight))) {
    assertmsg("<dev string:x24>");
    return;
  }

  if(!isDefined(level.eventgraph[poiname])) {
    level.eventgraph[poiname] = [];
  }

  if(!isDefined(level.eventgraph[poiname][stateindex])) {
    level.eventgraph[poiname][stateindex] = [];
  }

  level.eventgraph[poiname][stateindex][eventindex] = spawnStruct();
  level.eventgraph[poiname][stateindex][eventindex].weight = weight;
  level.eventgraph[poiname][stateindex][eventindex].event = eventcallback;

  if(!isDefined(level.eventgraph[poiname][stateindex][0])) {
    level.eventgraph[poiname][stateindex][0] = 0;
  }

  level.eventgraph[poiname][stateindex][0] += weight;
}

function function_b809e13ad1cdc1bf(newweight, poiname, stateindex, eventindex) {
  if(!(isDefined(poiname) && isDefined(stateindex) && isDefined(eventindex) && isDefined(newweight))) {
    assertmsg("<dev string:x63>");
    return;
  }

  if(!function_b835f458438d8185(poiname, stateindex, eventindex)) {
    assertmsg("<dev string:xa4>");
    return;
  }

  statearray = stateindex;

  if(!isarray(statearray)) {
    statearray = [];
    statearray[statearray.size] = stateindex;
  }

  foreach(state in statearray) {
    if(!isDefined(level.eventgraph[poiname][state])) {
      continue;
    }

    weightdifference = newweight - level.eventgraph[poiname][state][eventindex].weight;
    level.eventgraph[poiname][state][0] += weightdifference;
    level.eventgraph[poiname][state][eventindex].weight = newweight;
  }
}

function function_b835f458438d8185(poiname, stateindex, eventindex) {
  if(!isDefined(level.eventgraph[poiname])) {
    return false;
  }

  statearray = stateindex;

  if(!isarray(statearray)) {
    statearray = [];
    statearray[statearray.size] = stateindex;
  }

  foreach(state in statearray) {
    if(isDefined(level.eventgraph[poiname][state]) && isDefined(level.eventgraph[poiname][state][eventindex])) {
      return true;
    }
  }

  return false;
}

function function_6fc3b08cbf3bade3() {
  return isDefined(level.overseer);
}

function function_1477db41a0767b60(cooldownname, poiname) {
  if(!isDefined(self.var_28c56b3d77144c95[poiname].eventcooldowns[cooldownname])) {
    return false;
  }

  if(self.var_28c56b3d77144c95[poiname].eventcooldowns[cooldownname] <= gettime()) {
    return false;
  }

  return true;
}

function function_efb33abd422ffc25(eventname) {
  switch (eventname) {
    case #"hash_5df1a64e881789c7":
      return 1;
    case #"hash_86f811bb481e7344":
      return (self.stealth_bsmstate != 3 && self.stealth_bsmstate != 2);
    default:
      return 1;
  }
}

function function_8279cdd028a265c1(cooldownname) {
  if(!isDefined(self.var_378b039ebe6a2a32)) {
    return false;
  }

  if(!isDefined(cooldownname)) {
    return false;
  }

  if(!isDefined(self.var_378b039ebe6a2a32[cooldownname])) {
    return false;
  }

  return self.var_378b039ebe6a2a32[cooldownname] >= gettime();
}

function function_e54b3b4485161a8(cooldownname, cooldowntime) {
  if(!isDefined(self.var_378b039ebe6a2a32)) {
    self.var_378b039ebe6a2a32 = [];
  }

  self.var_378b039ebe6a2a32[cooldownname] = gettime() + cooldowntime * 1000;
}

function function_2425abf7bb721c33(var_f13dc378ca06868b, origin) {
  if(!isDefined(self.entitynumber)) {
    return false;
  }

  if(isDefined(var_f13dc378ca06868b[self.entitynumber])) {
    return false;
  }

  if(isDefined(self.var_f6df5875385a1520) && self.var_f6df5875385a1520 + 120000 <= gettime()) {
    return false;
  }

  if(!(isDefined(self.origin) && isDefined(origin))) {
    return false;
  }

  if(distancesquared(origin, self.origin) > 2250000) {
    return false;
  }

  return true;
}

function function_e88e20369359006f(origin, radius, var_f13dc378ca06868b, poiname) {
  var_37beb50840057c87 = getplayersinradius(origin, radius, "team_hundred_ninety_four");
  var_37beb50840057c87 = arrayrandomize(var_37beb50840057c87);
  var_69c4ef7b4b9521d2 = getplayersinradius(origin, 2000, "team_hundred_ninety_four", var_37beb50840057c87);
  var_69c4ef7b4b9521d2 = arrayrandomize(var_69c4ef7b4b9521d2);
  var_3895a3e254157f22 = [];

  foreach(agent in level.overseer.poi[poiname].var_3895a3e254157f22) {
    if(agent function_2425abf7bb721c33(var_f13dc378ca06868b, origin)) {
      var_3895a3e254157f22[agent.entitynumber] = agent;
    }
  }

  var_3895a3e254157f22 = arrayrandomize(var_3895a3e254157f22);
  splitindex = var_37beb50840057c87.size;
  var_a707ad59a905a5e9 = arraycombine(var_37beb50840057c87, var_69c4ef7b4b9521d2);
  return [var_a707ad59a905a5e9, var_3895a3e254157f22, splitindex];
}

function function_eb0b7453466bc02(speakerorigin, cooldownname, cooldowntime, poiname) {
  players = getplayersinradius(speakerorigin, level.bcs_maxdist);

  if(!isDefined(players)) {
    return;
  }

  if(!isarray(players) && !isai(players)) {
    players = [players];
  }

  foreach(player in players) {
    if(isai(player) || isbot(player) || !(isDefined(player.var_28c56b3d77144c95) && isDefined(player.var_28c56b3d77144c95[poiname]))) {
      continue;
    }

    player.var_28c56b3d77144c95[poiname].eventcooldowns[cooldownname] = gettime() + cooldowntime * 1000;
  }
}

function function_498013f8848a431b(poiname, newstate) {
  switch (newstate) {
    case 0:
    case 1:
      thread function_a4bf68f64d25b7c2();
      break;
    case 2:
    case 3:
      thread function_7f47641d16a263b3();
      break;
    case 4:
    default:
      break;
  }
}

function function_3002c0f3ec3bd22c(poiname) {
  return level.overseer.poi[poiname].var_f6ec3f9b126bc5b8;
}

function function_3468ba8fbf602176(poiname) {
  return level.overseer.poi[poiname].agentstates.stealth_bsmstate;
}

function function_bb0dd21b82f0eb6(state, var_fa2813defca7cc4c, agentspeaker, faraway) {
  assert(isDefined(state), "<dev string:xe7>");

  if(!isDefined(state)) {
    return;
  }

  if(faraway) {
    sequence = function_71e56c017b43a36a();
  }

  sequence = undefined;

  switch (state) {
    case 0:
    case 4:
      sequence = function_231bacc06d95932e(agentspeaker, var_fa2813defca7cc4c);
      break;
    case 1:
    case 2:
      sequence = function_711f7cea622966a3();
      break;
    case 3:
      sequence = function_6d9ffceaa86a8178();
      break;
    default:
      break;
  }

  return sequence;
}

function function_8feb45855e5bd247(poiname, agentstate, eventname) {
  if(!(isDefined(poiname) && isDefined(agentstate) && isDefined(eventname))) {
    return 0;
  }

  if(!isalive(self)) {
    return 0;
  }

  if(isbot(self)) {
    return 0;
  }

  if(!isDefined(self.var_28c56b3d77144c95)) {
    return 0;
  }

  if(!isDefined(self.var_28c56b3d77144c95[poiname])) {
    return 0;
  }

  switch (agentstate) {
    case #"hash_343f075aa0daffe6":
      if(!isDefined(self.var_28c56b3d77144c95[poiname].var_a707ad59a905a5e9)) {
        return 0;
      }

      if(self.var_28c56b3d77144c95[poiname].var_a707ad59a905a5e9.size == 0) {
        return 0;
      }

      foreach(agent in self.var_28c56b3d77144c95[poiname].var_a707ad59a905a5e9) {
        if(agent function_efb33abd422ffc25(eventname) && !agent function_8279cdd028a265c1(eventname)) {
          return 1;
        }
      }

      return 0;
    case #"hash_cf14c509efeb3c87":
      return (isDefined(self.var_28c56b3d77144c95[poiname].var_3895a3e254157f22) && self.var_28c56b3d77144c95[poiname].var_3895a3e254157f22.size != 0);
    case #"hash_28fac2aca8cae4a5":
      return (isDefined(level.overseer.poi[poiname].var_85adfb59175c9303) && level.overseer.poi[poiname].var_85adfb59175c9303.size != 0);
    default:
      return 0;
  }
}

function function_7ea0bbb3ba8b2026(agentstate, poiname, eventname) {
  assert(isDefined(agentstate), "<dev string:x137>");

  if(!isDefined(agentstate)) {
    return [undefined, 0];
  }

  agentarray = [];

  switch (agentstate) {
    case #"hash_343f075aa0daffe6":
      agentarray = self.var_28c56b3d77144c95[poiname].var_a707ad59a905a5e9;
      break;
    case #"hash_cf14c509efeb3c87":
      agentarray = self.var_28c56b3d77144c95[poiname].var_3895a3e254157f22;
    default:
      break;
  }

  foreach(index, agent in agentarray) {
    if(!agent function_8279cdd028a265c1(eventname)) {
      if(agentstate == "alive" && !isalive(agent)) {
        continue;
      }

      if(index < self.var_28c56b3d77144c95[poiname].distanceindex) {
        return [agent, 0];
      }

      return [agent, 1];
    }
  }

  return [undefined, 0];
}

function function_d13df172195ff7ce(agentradio) {
  level.overseer.poi[agentradio.poi].var_3895a3e254157f22[agentradio.entitynumber] = agentradio;
  level.overseer.poi[agentradio.poi].var_92c1b821e33d2d89++;
}

function function_518eedf4308a16d9(sequence, waittime, priority) {
  self notify(#"hash_c86547276766701c");
  self endon(#"hash_c86547276766701c");
  self endon(#"death");
  wait waittime;
  battlechatter::function_b63bed8df8e4202a("investigate", sequence, priority);
}

function function_ecbb5ce842a26e42(event_string, variant) {
  char = "aqs" + string(variant) + "_";
  countryid = "aqs";
  segs = strtok(event_string, "_");
  alias = "";

  switch (segs.size) {
    case 3:
      alias = "dx_bc_" + tolower(countryid) + segs[0] + "_" + segs[1] + "_" + char + segs[2];
      break;
    case 2:
      alias = "dx_bc_" + tolower(countryid) + segs[0] + "_" + char + segs[1];
      break;
    case 1:
      alias = "dx_bc_" + tolower(countryid) + "_" + char + segs[0];
      break;
    default:
      assertmsg("<dev string:x17f>" + event_string + "<dev string:x19d>");
      break;
  }

  return alias;
}

function function_ca112fc1366fc5ed(event_string, variant) {
  char = "aqs1_";
  countryid = "aqld";
  segs = strtok(event_string, "_");
  alias = "";

  switch (segs.size) {
    case 3:
      alias = "dx_bc_" + tolower(countryid) + segs[0] + "_" + segs[1] + "_" + char + segs[2];
      break;
    case 2:
      alias = "dx_bc_" + tolower(countryid) + segs[0] + "_" + char + segs[1];
      break;
    case 1:
      alias = "dx_bc_" + tolower(countryid) + "_" + char + segs[0];
      break;
    default:
      assertmsg("<dev string:x17f>" + event_string + "<dev string:x19d>");
      break;
  }

  alias = dialogue::get_radio_alias(alias);
  return alias;
}

function function_71b867f9d0a3324d(alias, variant) {
  self playsoundonmovingent(alias);
}

function function_7c63ca23747f1c40(alias, variant) {
  self stopsounds();
}

function function_4db4214f56bf878(sequence) {
  self notify(#"hash_4c517cbcee624fc6");
  self endon(#"hash_4c517cbcee624fc6");
  self endon(#"death");
  currentalias = undefined;
  variant = randomintrange(1, 4);

  foreach(index, item in sequence) {
    if(isDefined(currentalias)) {
      self thread[[level.vo_playsoundfunc]](currentalias);
      currentalias = undefined;
      waitframe();
      self waittill(#"hash_6e316cafebaf4024");
    }

    if(isnumber(item)) {
      wait item;
    }

    if(isfunction(item)) {
      currentalias = self[[item]](sequence[index + 1], variant);
    }
  }
}

function function_a4bf68f64d25b7c2() {
  self notify(#"hash_fd02f0a450f40631");
  level endon(#"game_ended");
  self endon(#"hash_fd02f0a450f40631");
  self.var_f6ec3f9b126bc5b8 = 0;

  while(true) {
    totalweight = level.eventgraph[self.name][0][0];
    probability = randomint(totalweight) + 1;
    func = undefined;
    runningweight = 0;

    foreach(eventindex, data in level.eventgraph[self.name][0]) {
      if(eventindex == 0) {
        continue;
      }

      runningweight += data.weight;

      if(runningweight >= probability) {
        func = data.event;
        break;
      }
    }

    if(isfunction(func)) {
      self[[func]](self.name);
    }

    wait self.eventwaittime + randomintrange(getdvarint(@ "hash_451b4b1e40b7b2ae"), getdvarint(@ "hash_c32b050cf4dbed9c"));
  }
}

function function_7f47641d16a263b3() {
  self notify(#"hash_fd02f0a450f40631");
  level endon(#"game_ended");
  self endon(#"hash_fd02f0a450f40631");
  self.var_f6ec3f9b126bc5b8 = 2;

  while(true) {
    totalweight = level.eventgraph[self.name][2][0];
    probability = randomint(totalweight) + 1;
    func = undefined;
    runningweight = 0;

    foreach(eventindex, data in level.eventgraph[self.name][2]) {
      if(eventindex == 0) {
        continue;
      }

      runningweight += data.weight;

      if(runningweight >= probability) {
        func = data.event;
        break;
      }
    }

    if(isfunction(func)) {
      self[[func]](self.name);
    }

    wait self.eventwaittime + randomintrange(getdvarint(@ "hash_451b4b1e40b7b2ae"), getdvarint(@ "hash_c32b050cf4dbed9c"));
  }
}

function function_27fd81ec2e9c5631(poiname) {
  if(!isDefined(level.poi[poiname]["players"]) || level.poi[poiname]["players"].size == 0) {
    return;
  }

  playedevent = 0;

  foreach(player in level.poi[poiname]["players"]) {
    if(!player function_8feb45855e5bd247(poiname, "alive", "check_in") || player function_1477db41a0767b60("check_in", poiname)) {
      continue;
    }

    [agentspeaker, faraway] = player function_7ea0bbb3ba8b2026("alive", poiname, "check_in");

    if(!(isDefined(agentspeaker) && isDefined(faraway))) {
      continue;
    }

    playedevent = 1;
    sequence = function_bb0dd21b82f0eb6(self.var_f6ec3f9b126bc5b8, undefined, agentspeaker, faraway);

    if(faraway) {
      radiosound = function_9bd4d17675cc54f5();
      agentspeaker playsoundonmovingent(radiosound);
    } else {
      agentspeaker thread function_4db4214f56bf878(sequence);
    }

    function_eb0b7453466bc02(agentspeaker.origin, "check_in", 30, poiname);
    agentspeaker function_e54b3b4485161a8("check_in", 120);
  }

  if(playedevent) {
    self.eventwaittime = 10;
  }
}

function function_ed6e36fa635d0df2(poiname) {
  if(!isDefined(level.poi[poiname]["players"]) || level.poi[poiname]["players"].size == 0) {
    return;
  }

  playedevent = 0;
  agentignored = 1;
  var_a10dd5eea9bd75e9 = [];

  foreach(player in level.poi[poiname]["players"]) {
    if(!player function_8feb45855e5bd247(poiname, "dead") || player function_1477db41a0767b60("dead_agent_contacted", poiname)) {
      continue;
    }

    [agentspeaker, faraway] = player function_7ea0bbb3ba8b2026("dead", poiname, "check_in");

    if(!isDefined(agentspeaker)) {
      continue;
    }

    playedevent = 1;
    probability = min(100, level.overseer.poi[poiname].var_92c1b821e33d2d89 * 10);
    ignore = utility::percent_chance(probability);
    agentspeaker notify(#"hash_d1b5c6db36b4881c");
    var_a10dd5eea9bd75e9[var_a10dd5eea9bd75e9.size] = agentspeaker;

    if(!ignore) {
      level.overseer.poi[poiname].var_85adfb59175c9303[agentspeaker.entitynumber] = undefined;
      ai_reinforcements::function_6f6dd03e6762a8ca(poiname, agentspeaker.origin);
      sequence = function_3c95d385650e5580();
      agentignored = 0;
    } else {
      sequence = function_c20174ca149ab8a0();
    }

    agentspeaker thread function_4db4214f56bf878(sequence);
    function_eb0b7453466bc02(agentspeaker.origin, "dead_agent_contacted", 120, poiname);
    agentspeaker function_e54b3b4485161a8("check_in", 120);
  }

  if(playedevent) {
    if(!agentignored) {
      function_b809e13ad1cdc1bf(0, poiname, [0, 2], 3);
      function_b809e13ad1cdc1bf(10, poiname, [2], 4);
    }

    self.eventwaittime = 0;
    wait 20;

    foreach(agent in var_a10dd5eea9bd75e9) {
      thread function_ba3ea791538298e5(agent);
    }

    if(!agentignored) {
      function_498013f8848a431b(poiname, 2);
    }
  }
}

function function_d24bf53ce40eb680(poiname) {
  if(!isDefined(level.poi[poiname]["players"]) || level.poi[poiname]["players"].size == 0) {
    return;
  }

  var_5d719257085f0c4c = [];
  playedevent = 0;

  foreach(player in level.poi[poiname]["players"]) {
    if(!player function_8feb45855e5bd247(poiname, "alive", "reinforce_agent") || !player function_8feb45855e5bd247(poiname, "dead_contacted") || player function_1477db41a0767b60("reinforce_agent", poiname)) {
      continue;
    }

    [agentspeaker, faraway] = player function_7ea0bbb3ba8b2026("alive", poiname, "reinforce_agent");

    if(!isDefined(agentspeaker)) {
      continue;
    }

    playedevent = 1;
    sequence = function_fce1879fe9299c6a(agentspeaker, undefined);
    agentspeaker thread function_4db4214f56bf878(sequence);
    var_5d719257085f0c4c[agentspeaker getentitynumber()] = spawnStruct();
    var_5d719257085f0c4c[agentspeaker getentitynumber()].deadagent = utility::array_random(level.overseer.poi[poiname].var_85adfb59175c9303);
    var_5d719257085f0c4c[agentspeaker getentitynumber()].agent = agentspeaker;
    function_eb0b7453466bc02(agentspeaker.origin, "reinforce_agent", 120, poiname);
  }

  if(playedevent) {
    function_b809e13ad1cdc1bf(0, poiname, 2, 4);
    self.eventwaittime = 0;
    wait 10;

    foreach(movedata in var_5d719257085f0c4c) {
      origin = getclosestpointonnavmesh(movedata.deadagent.origin + (randomfloatrange(-256, 256), randomfloatrange(-256, 256), 0));
      movedata.agent thread ai_behavior::behavior_combatRushOrigin(movedata.agent, origin);
      level.overseer.poi[poiname].agentstates = movedata.agent;
      level.overseer.poi[poiname].var_85adfb59175c9303[movedata.deadagent.entitynumber] = undefined;
      level.overseer.poi[poiname].var_92c1b821e33d2d89 = 0;
      level.overseer.poi[poiname].var_ec857a9702e93e81[movedata.deadagent.entitynumber] = movedata.deadagent;
    }
  }
}

function function_44bfdc9060d73a36(poiname) {
  if(!isDefined(level.poi[poiname]["players"]) || level.poi[poiname]["players"].size == 0) {
    return;
  }

  playedevent = 0;

  foreach(player in level.poi[poiname]["players"]) {
    if(!player function_8feb45855e5bd247(poiname, "alive", "outside_reinforce") || player function_1477db41a0767b60("outside_reinforce", poiname)) {
      continue;
    }

    [agentspeaker, faraway] = player function_7ea0bbb3ba8b2026("alive", poiname, "outside_reinforce");

    if(!isDefined(agentspeaker)) {
      continue;
    }

    playedevent = 1;
    sequence = function_fc08dfca7ff72d0f(agentspeaker);
    agentspeaker thread function_4db4214f56bf878(sequence);
    function_eb0b7453466bc02(agentspeaker.origin, "outside_reinforce", 120, poiname);
    agentspeaker function_e54b3b4485161a8("outside_reinforce", 120);
  }

  if(playedevent) {
    function_b809e13ad1cdc1bf(0, poiname, [0, 2], 4);
    self.eventwaittime = 10;
  }
}

function function_4b6afa8ef51c7500() {
  level endon(#"game_ended");

  while(true) {
    foreach(poiname, poi in level.poi) {
      if(!isDefined(level.poi[poiname]["players"])) {
        continue;
      }

      foreach(player in level.poi[poiname]["players"]) {
        if(!isDefined(player.var_28c56b3d77144c95) || !isalive(player) || !isDefined(player.origin) || isbot(player)) {
          continue;
        }

        var_f13dc378ca06868b = level.overseer.poi[poiname].var_ec857a9702e93e81;
        [var_a707ad59a905a5e9, var_3895a3e254157f22, distanceindex] = function_e88e20369359006f(player.origin, 1500, var_f13dc378ca06868b, poiname);
        player.var_28c56b3d77144c95[poiname].var_a707ad59a905a5e9 = var_a707ad59a905a5e9;
        player.var_28c56b3d77144c95[poiname].distanceindex = distanceindex;
        player.var_28c56b3d77144c95[poiname].var_3895a3e254157f22 = var_3895a3e254157f22;

        if(player function_8feb45855e5bd247(poiname, "dead")) {
          function_b809e13ad1cdc1bf(level.overseer.poi[poiname].var_92c1b821e33d2d89, poiname, [0, 2], 3);
        }
      }
    }

    wait 5;
  }
}

function function_25a45f056e2ccf4f() {
  level endon(#"game_ended");

  while(true) {
    foreach(var_cbc1799295ac2713 in level.overseer.poi) {
      if(!isDefined(var_cbc1799295ac2713.agentstates)) {
        continue;
      }

      agentstate = function_3468ba8fbf602176(var_cbc1799295ac2713.name);

      if(function_3002c0f3ec3bd22c(var_cbc1799295ac2713.name) != agentstate && agentstate != 4) {
        var_cbc1799295ac2713 function_498013f8848a431b(var_cbc1799295ac2713.name, agentstate);
      }
    }

    wait 1;
  }
}

function function_47458e4e3a41d593() {
  alias = [];
  alias[alias.size] = "s_idnm_safi";
  alias[alias.size] = "s_idnm_abbasi";
  alias[alias.size] = "s_idnm_kinan";
  alias[alias.size] = "s_idnm_hamed";
  alias[alias.size] = "s_idnm_hadi";
  alias[alias.size] = "s_idnm_waseem";
  alias[alias.size] = "s_idnm_abuelbaz";
  alias[alias.size] = "s_idnm_beshara";
  alias[alias.size] = "s_idnm_kamal";
  alias[alias.size] = "s_idnm_abujamil";
  alias[alias.size] = "s_idnm_jabour";
  alias[alias.size] = "s_idnm_yaser";
  alias[alias.size] = "s_idnm_fayad";
  alias[alias.size] = "s_idnm_daoud";
  alias[alias.size] = "s_idnm_laham";
  alias[alias.size] = "s_idnm_abunazar";
  alias[alias.size] = "s_idnm_abuodeh";
  alias[alias.size] = "s_idnm_amran";
  alias[alias.size] = "s_idnm_basr";
  alias[alias.size] = "s_idnm_karam";
  alias[alias.size] = "s_idnm_brother";
  return utility::array_random(alias);
}

function function_7ff7bf711aa5bf96() {
  alias = [];
  alias[alias.size] = "s_idrr_nothinghere";
  alias[alias.size] = "s_idrr_allclear";
  alias[alias.size] = "s_idrr_weregoodbrother";
  alias[alias.size] = "s_idrr_goodhere";
  alias[alias.size] = "s_idrr_quietherebrother";
  return utility::array_random(alias);
}

function function_ba0f596fee49bd82() {
  alias = [];
  alias[alias.size] = "s_idlc_roger";
  alias[alias.size] = "s_idlc_copy";
  alias[alias.size] = "s_idlc_copythat";
  return utility::array_random(alias);
}

function function_231bacc06d95932e(agentspeaker, var_fa2813defca7cc4c) {
  firstline = function_47458e4e3a41d593();
  secondline = function_7ff7bf711aa5bf96();
  lastline = function_ba0f596fee49bd82();
  sequence = [ &function_ca112fc1366fc5ed, firstline, 2, &function_ecbb5ce842a26e42, secondline, 2, &function_ca112fc1366fc5ed, lastline];
  return sequence;
}

function function_92aba5aafe46a243() {
  alias = [];
  alias[alias.size] = "s_idli_areyouokaybrother";
  alias[alias.size] = "s_idli_areyouthere";
  alias[alias.size] = "s_idli_wheredyougo";
  alias[alias.size] = "s_idli_canyouhearme";
  return utility::array_random(alias);
}

function function_97d0ac5c9f908910() {
  alias = [];
  alias[alias.size] = "s_comm_ret0";
  alias[alias.size] = "s_comm_reo0";
  return utility::array_random(alias);
}

function function_840d9dc5424a7e79() {
  alias = [];
  alias[alias.size] = "s_misc_con0";
  alias[alias.size] = "s_misc_con2";
  return utility::array_random(alias);
}

function function_3c95d385650e5580() {
  firstline = function_47458e4e3a41d593();
  secondline = function_92aba5aafe46a243();
  lastline = function_97d0ac5c9f908910();
  sequence = [ &function_ca112fc1366fc5ed, firstline, 4, &function_ca112fc1366fc5ed, secondline, 4, &function_ca112fc1366fc5ed, lastline];
  return sequence;
}

function function_c20174ca149ab8a0() {
  firstline = function_47458e4e3a41d593();
  secondline = function_92aba5aafe46a243();
  lastline = function_840d9dc5424a7e79();
  sequence = [ &function_ca112fc1366fc5ed, firstline, 4, &function_ca112fc1366fc5ed, secondline, 4, &function_ca112fc1366fc5ed, lastline];
  return sequence;
}

function function_539c20a44baf57be() {
  alias = [];
  alias[alias.size] = "s_comm_rhy0";
  alias[alias.size] = "s_conf_cop0";
  return utility::array_random(alias);
}

function function_28d92a1047274e01() {
  alias = [];
  alias[alias.size] = "s_seor_oft0";
  alias[alias.size] = "s_invt_ori0";
  alias[alias.size] = "s_geno_ocl1";
  return utility::array_random(alias);
}

function function_fce1879fe9299c6a(agentspeaker, var_fa2813defca7cc4c) {
  firstline = function_47458e4e3a41d593();
  secondline = function_539c20a44baf57be();
  thirdline = "s_comm_alu0";
  fourthline = function_28d92a1047274e01();
  sequence = [ &function_ca112fc1366fc5ed, firstline, 2, &function_ecbb5ce842a26e42, secondline, 2, &function_ca112fc1366fc5ed, thirdline, &function_ca112fc1366fc5ed, fourthline];
  return sequence;
}

function function_7dd0a5b779abc63f() {
  alias = [];
  alias[alias.size] = "s_seor_orb1";
  alias[alias.size] = "s_seor_orb0";
  alias[alias.size] = "s_seor_osa1";
  alias[alias.size] = "s_seor_osa1";
  return utility::array_random(alias);
}

function function_711f7cea622966a3() {
  firstline = function_47458e4e3a41d593();
  secondline = function_7dd0a5b779abc63f();
  sequence = [ &function_ca112fc1366fc5ed, firstline, 2, &function_ca112fc1366fc5ed, secondline];
  return sequence;
}

function function_6d9ffceaa86a8178() {
  firstline = function_47458e4e3a41d593();
  secondline = function_7dd0a5b779abc63f();
  sequence = [ &function_ca112fc1366fc5ed, firstline, 2, &function_ca112fc1366fc5ed, secondline];
  return sequence;
}

function function_bf8c904de01af9e() {
  alias = [];
  alias[alias.size] = "s_moac_moa0";
  alias[alias.size] = "s_moac_mot0";
  return utility::array_random(alias);
}

function function_fc08dfca7ff72d0f(agentspeaker) {
  firstline = "s_comm_neb0";
  secondline = function_bf8c904de01af9e();
  sequence = [ &function_ca112fc1366fc5ed, firstline, 2, &function_ca112fc1366fc5ed, secondline];
  return sequence;
}

function function_9bd4d17675cc54f5() {
  alias = [];
  alias[alias.size] = "st_radioburst_10";
  alias[alias.size] = "st_radioburst_11";
  alias[alias.size] = "st_radioburst_12";
  alias[alias.size] = "st_radioburst_13";
  alias[alias.size] = "st_radioburst_14";
  alias[alias.size] = "st_radioburst_15";
  alias[alias.size] = "st_radioburst_16";
  alias[alias.size] = "st_radioburst_17";
  alias[alias.size] = "st_radioburst_18";
  alias[alias.size] = "st_radioburst_19";
  alias[alias.size] = "st_radioburst_20";
  alias[alias.size] = "st_radioburst_21";
  alias[alias.size] = "st_radioburst_22";
  alias[alias.size] = "st_radioburst_23";
  alias[alias.size] = "st_radioburst_24";
  alias[alias.size] = "st_radioburst_25";
  alias[alias.size] = "st_radioburst_26";
  return utility::array_random(alias);
}

function function_71e56c017b43a36a() {
  firstline = function_9bd4d17675cc54f5();
  secondline = function_9bd4d17675cc54f5();
  sequence = [ &function_71b867f9d0a3324d, firstline, 4, &function_71b867f9d0a3324d, secondline];
  return sequence;
}

function waitstopsounds(waittime) {
  self notify(#"hash_50f00c149bd66f95");
  self endon(#"death");
  self endon(#"hash_50f00c149bd66f95");
  wait waittime;
  self stopsounds();
}

function function_50a894673e81700d(agents, players) {
  level endon(#"game_ended");

  foreach(agent in agents) {
    if(isalive(agent)) {
      agent playsoundonmovingent("mp_dmz_overseer_radio_tag");
      agent thread waitstopsounds(0.75);

      if(isDefined(agent.var_cf9a421b0cee9456)) {
        entityheadicons::setheadicon_deleteicon(agent.var_cf9a421b0cee9456);
      }

      icon = agent entityheadicons::setheadicon_singleimage(players, "hud_icon_head_marked", 8, 1);
      agent.var_cf9a421b0cee9456 = icon;
      agent thread function_5889fad5f444606c(icon);
      agent thread function_7e8599a8dc8fb6c2(icon, getdvarfloat(@ "hash_bb001ed900888502", 10));
      wait randomfloatrange(0.25, 0.4);
    }
  }
}

function function_ec761202e0750a01(players, origin, team, agentteam) {
  level endon(#"game_ended");
  var_cfe0d114504b5e14 = 0;

  foreach(player in players) {
    player player::showminimap();

    if(!var_cfe0d114504b5e14 && isDefined(player.perks["specialty_pc_comms"])) {
      var_cfe0d114504b5e14 = 1;
    }
  }

  var_d5d53bd7ec85198d = entity::function_cd55d7a649cb9c44(origin, 2000, agentteam);
  var_d5d53bd7ec85198d = sortbydistance(var_d5d53bd7ec85198d, origin);
  level thread function_50a894673e81700d(var_d5d53bd7ec85198d, players);
  thread function_db28d0a59c024e5c(players, origin, 2000, 12);
  sweepcount = 0;
  var_c7793e307f354d97 = 3 + (var_cfe0d114504b5e14 ? getdvarint(@ "hash_1f416fc1d07d0b07", 2) : 0);

  while(sweepcount < var_c7793e307f354d97) {
    triggerportableradarpingteam(origin, team, 2000, int(2000));
    sweepcount++;
    wait 2;
  }

  foreach(player in players) {
    if(isDefined(player)) {
      player player::hideminimap();
    }
  }
}

function function_db28d0a59c024e5c(players, origin, radius, time) {
  struct = spawnStruct();
  struct.players = players;
  struct.origin = origin;
  struct.radius = radius;

  if(!isDefined(level.var_465128b42ee87684)) {
    level.var_465128b42ee87684 = [];
  }

  level.var_465128b42ee87684[level.var_465128b42ee87684.size] = struct;
  wait time;
  level.var_465128b42ee87684 = arrayremove(level.var_465128b42ee87684, struct);
}

function function_5889fad5f444606c(icon) {
  self notify(#"hash_2541ac1d0328c46f");
  self endon(#"hash_9fe9af8387f27118");
  self endon(#"hash_2541ac1d0328c46f");
  level endon(#"game_ended");
  self waittill(#"death");
  entityheadicons::setheadicon_deleteicon(icon);
  self.var_cf9a421b0cee9456 = undefined;
  self notify(#"hash_9fe9af8387f27118");
}

function function_7e8599a8dc8fb6c2(icon, waittime) {
  self notify(#"hash_fc663893e651aa3a");
  self endon(#"hash_9fe9af8387f27118");
  self endon(#"hash_fc663893e651aa3a");
  level endon(#"game_ended");
  wait waittime;
  entityheadicons::setheadicon_deleteicon(icon);
  self.var_cf9a421b0cee9456 = undefined;
  self notify(#"hash_9fe9af8387f27118");
}

function function_51eb09c3cc658225(instance) {
  self notify(#"hash_980d7e26c25c0c38");
  instance notify(#"hash_d1b5c6db36b4881c");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_980d7e26c25c0c38");
  poiname = instance.script_poi;
  radiopos = instance.origin;
  instance setscriptablepartstate("brloot_dead_agent_radio", "pulse");
  playsoundatpos(radiopos, "mp_dmz_overseer_radio_sweep");
  players = teams::getteamdata(self.team, "players");
  thread points::doscoreevent(#"dmz_radio_used");

  if(!isDefined(players)) {
    return;
  }

  agentteam = level.var_7ba393bd5b21cc2d;

  if(isDefined(instance.droppedteam)) {
    agentteam = instance.droppedteam;
  }

  level thread function_ec761202e0750a01(players, radiopos, self.team, agentteam);
  wait 2;
  pickups::loothide(instance);
}

function function_ba3ea791538298e5(agentradio) {
  if(!isDefined(agentradio)) {
    return;
  }

  agentradio notify(#"hash_d1b5c6db36b4881c");
  agentradio endon(#"hash_d1b5c6db36b4881c");
  wait 3;

  while(isDefined(agentradio) && isDefined(agentradio.origin)) {
    alias = function_9bd4d17675cc54f5();
    playsoundatpos(agentradio.origin, alias);
    wait 4;
  }
}