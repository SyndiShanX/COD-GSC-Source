/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_47e50634bcd54a6d.gsc
**********************************************/

#using script_3d2770dc09c1243;
#using scripts\common\utility;
#using scripts\mp\bots\bots_gametype_super_shared;
#using scripts\mp\matchdata;

#namespace mit_traversals;

function init() {
  level.mit.traversal = spawnStruct();
  level.mit.traversal.traversals = collecttraversals(function_bbc6bec2d9bd9f19());
  level.mit.traversal.total = level.mit.traversal.traversals.size;

  if(level.mit.traversal.total == 0) {
    mit::outputlog("Traversal", "No traversals to test.");
    return;
  }

  level thread function_5eb9ea70fe6f8717();

  level.mit.traversal.success = 0;
  level.mit.traversal.traversalhistory = [];
  level.mit.traversal.var_205c9224a684088c = [];
  thread function_1d28c180d7bfddab();
}

function private function_9b915e47e38c485(ladderpoint) {
  closestnavmeshpoint = getclosestpointonnavmesh(ladderpoint, undefined, 1, undefined, undefined, undefined, 1, 1);

  if(!isDefined(closestnavmeshpoint)) {
    return 1;
  }

  return distancesquared(ladderpoint, closestnavmeshpoint) > 1600;
}

function private function_1d28c180d7bfddab() {
  wait 0.1;
  ascenders = function_f972efbcd627033e();

  foreach(node in ascenders) {
    name = "[" + node.scriptableindex + "]" + node.scriptablename;
    p0 = {
      #targetname: name, #origin: node.start
    };
    p1 = {
      #targetname: name, #origin: node.end
    };
    report("ascender_no_traversal", undefined, undefined, [p0, p1]);
  }

  ladders = function_4cf22774d398c3f5(210);
  ladders = function_7243d45b5d82f431(ladders, #distanceScore, 4);

  foreach(node in ladders) {
    name = "hash_" + node.hash;
    p0 = {
      #targetname: name, #origin: node.start
    };
    p1 = {
      #targetname: name, #origin: node.end
    };
    var_d764e83ea699bb4c = utility::ispointinwater(node.start) || utility::ispointinwater(node.end);
    var_c1da9c4cf706f4dd = function_9b915e47e38c485(node.start) && function_9b915e47e38c485(node.end);
    var_8543700718258995 = (var_d764e83ea699bb4c ? " in_water" : "") + (var_c1da9c4cf706f4dd ? " far_from_navmesh" : "");
    report("ladder_no_traversal", undefined, undefined, [p0, p1], "distanceScore=" + node.distanceScore + " closestNavlink=" + node.var_1dc34cec51b0d205 + var_8543700718258995);
  }
}

function private collecttraversals(nodearray) {
  beginnode = [];
  endnode = [];

  foreach(node in nodearray) {
    if(!isDefined(node.type)) {
      continue;
    }

    nodename = function_fd54071006f0517b(node);

    if(!isDefined(nodename)) {
      continue;
    }

    if(node.type == "Begin") {
      if(isDefined(beginnode[nodename])) {
        report("duplicated name: " + nodename + ", node1:" + node.origin + ", node2:" + beginnode[nodename].origin);
        continue;
      }

      beginnode[nodename] = node;
      continue;
    }

    if(node.type == "End") {
      if(isDefined(endnode[nodename])) {
        report("duplicated name: " + nodename + ", node1:" + node.origin + ", node2:" + endnode[nodename].origin);
        continue;
      }

      endnode[nodename] = node;
    }
  }

  namekeys = getarraykeys(beginnode);
  result = [];

  foreach(name in namekeys) {
    if(isDefined(endnode[name])) {
      size = result.size;
      result[size] = [];
      result[size][0] = beginnode[name];
      result[size][1] = endnode[name];
      beginnode[name] = undefined;
      endnode[name] = undefined;
    }
  }

  if(beginnode.size > 0) {
    foreach(key, value in beginnode) {
      report("unpaired begin node: " + key + ", " + value.origin);
    }
  }

  if(endnode.size > 0) {
    foreach(key, value in endnode) {
      report("unpaired end node: " + key + ", " + value.origin);
    }
  }

  return result;
}

function private function_bbc6bec2d9bd9f19() {
  nodearray = [];
  var_6538155cc99e0e91 = getalltraversals();

  foreach(pair in var_6538155cc99e0e91) {
    if(!(pair.usageflag & 1032192)) {
      continue;
    }

    nodebegin = pair.nodebegin;

    if(isDefined(nodebegin)) {
      nodearray[nodearray.size] = nodebegin;
    }

    nodeend = pair.nodeend;

    if(isDefined(nodeend)) {
      nodearray[nodearray.size] = nodeend;
    }
  }

  return nodearray;
}

function private report(situation, bot, position, traversaltarget, var_451f9627a0d4788b) {
  if(!level.mit.traversal.var_f4f0b83fe0d4622f) {
    header = "#time; #situation; #bot; #lastPosition; #traversalName; #traversalType; #traversalBegin; #traversalEnd; #comment";
    mit::outputlog("Traversal", header);
    level.mit.traversal.var_f4f0b83fe0d4622f = 1;
  }

  botentitynumber = "";

  if(isDefined(bot)) {
    botentitynumber = bot getentitynumber();
  }

  lastposition = "";

  if(isDefined(position)) {
    lastposition = position;
  }

  traversalname = "";
  beginposition = "";
  endposition = "";
  traversaltype = "";
  situation = situation ? situation : "NO_SITUATION";

  if(isDefined(traversaltarget)) {
    traversalname = function_fd54071006f0517b(traversaltarget[0]);
    beginposition = traversaltarget[0].origin;
    endposition = traversaltarget[1].origin;
    traversaltype = traversaltarget[0].animscript ?? "";

    if(situation != "passed" && situation != "ascender_no_traversal" && situation != "ladder_no_traversal") {
      level.mit.traversal.var_205c9224a684088c[level.mit.traversal.var_205c9224a684088c.size] = traversaltarget;
    }
  }

  comment = "";

  if(isDefined(var_451f9627a0d4788b)) {
    comment = var_451f9627a0d4788b;
  } else if(isDefined(bot.mit.comment)) {
    comment = bot.mit.comment;
  }

  reportstring = gettime() + "; " + situation + "; " + botentitynumber + "; " + lastposition + "; " + traversalname + "; " + traversaltype + "; " + beginposition + "; " + endposition + "; " + comment;
  mit::outputlog("Traversal", reportstring);
  var_d51e46999aca9ddb = mit::function_655ffb35317b1edb(lastposition, 3, [-1, -1, -1]);
  var_93c06ebd39a8462a = mit::function_655ffb35317b1edb(beginposition, 3, [-1, -1, -1]);
  var_7703496ab1a80a7a = mit::function_655ffb35317b1edb(endposition, 3, [-1, -1, -1]);
  dlog_recordevent("dlog_event_mit_traversal", ["time", matchdata::gettimefrommatchstart(gettime()) ?? -1, "situation", situation ?? "", "bot", isnumber(botentitynumber) ? botentitynumber : -1, "last_position_x", var_d51e46999aca9ddb[0] * 1, "last_position_y", var_d51e46999aca9ddb[1] * 1, "last_position_z", var_d51e46999aca9ddb[2] * 1, "traversal_name", traversalname ?? "", "traversal_type", traversaltype ?? "", "traversal_begin_x", var_93c06ebd39a8462a[0] * 1, "traversal_begin_y", var_93c06ebd39a8462a[1] * 1, "traversal_begin_z", var_93c06ebd39a8462a[2] * 1, "traversal_end_x", var_7703496ab1a80a7a[0] * 1, "traversal_end_y", var_7703496ab1a80a7a[1] * 1, "traversal_end_z", var_7703496ab1a80a7a[2] * 1, "comment", comment ?? ""]);

  if(isDefined(level.mit.traversal.var_5d233476ee119367)) {
    level.mit.traversal.var_5d233476ee119367 += 1;
  } else {
    level.mit.traversal.var_5d233476ee119367 = 1;
  }

  if(isDefined(traversaltarget)) {
    mit::requestscreenshot("<dev string:x24>", endposition, endposition + (0, 0, 100), traversaltarget, level.mit.traversal.var_5d233476ee119367);
  }
}

function private retryreport(situation, bot) {
  if(!function_5041a5eeaee1486(bot.mit.traversal, situation)) {
    report(situation, bot, bot.origin, bot.mit.traversal);
  }
}

function private function_fd54071006f0517b(node) {
  var_7237854e3be197ca = node.target;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  var_7237854e3be197ca = node.targetname;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }
}

function testprocess() {
  assert(!isDefined(self.mit.traversal));
  self botsetdifficultysetting("slideChance", 0);
  self.mit.traversal = taketraversal();

  if(!isDefined(self.mit.traversal)) {
    return;
  }

  self.mit.onplayerkilled = &onplayerkilled;
  var_4adbd46a987c2f21 = 25;
  var_77a0f98f86c66b7 = 50;
  failedresult = mit::botteleport(self.mit.traversal[0].origin, var_4adbd46a987c2f21, var_77a0f98f86c66b7);

  if(isDefined(failedresult)) {
    if(isstartstr(failedresult, "inaccurate")) {
      self.mit.comment = failedresult;
    } else {
      retryreport("teleport failed/" + failedresult, self);
      return;
    }
  }

  thread function_cd1aea26e26d352a(self.mit.traversal);

  gotoendposition(self, self.mit.traversal);
}

function private taketraversal() {
  tpos = getdvarvector(@ "hash_19539497cc24bc9");

  if(isDefined(tpos) && level.players.size == 2) {
    level.mit.traversal.traversalhistory = [];
    return function_5e1273b959afec72(tpos);
  }

  if(level.mit.traversal.traversals.size == 0) {
    return;
  }

  assert(level.mit.traversal.traversals.size > 0);

  for(index = 0; index < level.mit.traversal.traversals.size; index++) {
    current = level.mit.traversal.traversals[index];

    if(function_ba6af382eecb3c7(current)) {
      level.mit.traversal.traversals[index] = undefined;

      if(isint(index)) {
        function_cdc669dbc8ea2101(level.mit.traversal.traversals);
      }

      return current;
    }
  }
}

function private function_ba6af382eecb3c7(traversal) {
  var_af20fe0545650ff1 = 64;

  foreach(player in level.players) {
    if(!isbot(player) || !bots_gametype_super_shared::isaliveplayer(player)) {
      continue;
    }

    if(isDefined(player.mit.traversal)) {
      isclose = distance(traversal[0].origin, player.mit.traversal[1].origin) < var_af20fe0545650ff1 || distance(traversal[1].origin, player.mit.traversal[0].origin) < var_af20fe0545650ff1;

      if(isclose) {
        return false;
      }
    }
  }

  return true;
}

function private gotoendposition(bot, traversal) {
  var_57867b70186c6e18 = 30;
  var_1ff34906b829e56b = 60;
  endposition = bot.mit.traversal[1].origin;
  begintime = mit::function_9f2a98ba9eb78c4d();
  dist = distance(bot.mit.traversal[0].origin, endposition);
  expectedduration = (dist / var_1ff34906b829e56b + 1) * 1000;
  bot bots_gametype_super_shared::setscriptgoal(endposition, var_57867b70186c6e18);
  var_278b5b3b8cdf80a3 = 0;
  var_1b852134f0974d0a = 15000;

  while(true) {
    result = mit::function_adbdc8fee4453bd7(bot, 0.1);

    if(result == "goal") {
      timeused = mit::function_9f2a98ba9eb78c4d() - begintime;
      timerate = timeused / 1000 + "/" + expectedduration / 1000;

      if(!var_278b5b3b8cdf80a3) {
        retryreport("never used traversal", bot);
      } else {
        if(timeused <= expectedduration) {
          function_f048686fa0b468cf(bot.mit.traversal, "on time goal " + timerate);
        } else {
          function_f048686fa0b468cf(bot.mit.traversal, "late goal " + timerate);
        }

        report("passed", bot, bot.origin, bot.mit.traversal);
        level.mit.traversal.success++;
      }

      break;
    }

    if(result == "timeout") {
      if(!var_278b5b3b8cdf80a3) {
        var_278b5b3b8cdf80a3 = bot botisdoingtraversal();
      }

      timeused = mit::function_9f2a98ba9eb78c4d() - begintime;

      if(gettimescale() == 4) {
        limitduration = var_1b852134f0974d0a * 5.5 / var_1b852134f0974d0a / 1000 / 4;
      } else {
        limitduration = var_1b852134f0974d0a;
      }

      if(timeused > limitduration) {
        retryreport("time > " + var_1b852134f0974d0a / 1000 + "s", bot);
        break;
      }

      continue;
    }

    retryreport(result, bot);
    break;
  }
}

function private onplayerkilled(deathdata) {
  if(isDefined(self.mit.traversal)) {
    retryreport("death", self);
    self.mit.traversal = undefined;
  }
}

function endhandler() {
  if(level.mit.traversal.success + level.mit.traversal.var_205c9224a684088c.size >= level.mit.traversal.total) {
    reportstring = "Test result: " + level.mit.traversal.total + " traversals, " + level.mit.traversal.success + " successes, " + level.mit.traversal.var_205c9224a684088c.size + " failures.";
    mit::outputlog("Traversal", reportstring);
  }

  if(isDefined(self)) {
    self botsetflag("disable_movement", 0);
    self.mit.traversal = undefined;
  }
}

function function_119b9a096f5511d2() {
  return level.mit.traversal.traversals.size > 0;
}

function private function_5eb9ea70fe6f8717() {
  level endon(#"game_ended");
  traversalposition = [];
  traversaltype = [];

  foreach(trvs in level.mit.traversal.traversals) {
    name = function_fd54071006f0517b(trvs[0]);
    traversalposition[name] = trvs[0].origin;
    traversaltype[name] = trvs[0].animscript;
  }

  while(true) {
    wait 20;
    runningtask = 0;

    foreach(player in level.players) {
      if(!isbot(player)) {
        continue;
      }

      if(isDefined(player.mit.traversal)) {
        runningtask = 1;
        break;
      }
    }

    if(!runningtask && level.mit.traversal.traversals.size == 0) {
      break;
    }
  }

  foreach(k, v in level.mit.traversal.traversalhistory) {
    outputstring = v.size + "<dev string:x2e>" + k + "<dev string:x2e>" + traversalposition[k] + "<dev string:x2e>" + traversaltype[k] + "<dev string:x2e>";
    outputstring += function_5d044133536d0766("<dev string:x2e>", v);

    for(i = 0; i < 3 - v.size; i++) {
      outputstring += "<dev string:x2e>";
    }

    mit::outputlog("<dev string:x30>", outputstring);
  }
}

function private function_5041a5eeaee1486(traversal, str) {
  function_f048686fa0b468cf(traversal, str);
  currentlength = level.mit.traversal.traversalhistory[function_fd54071006f0517b(traversal[0])].size;

  if(currentlength < 3) {
    level.mit.traversal.traversals[level.mit.traversal.traversals.size] = traversal;
    return true;
  }

  return false;
}

function private function_f048686fa0b468cf(traversal, str) {
  name = function_fd54071006f0517b(traversal[0]);

  if(!isDefined(level.mit.traversal.traversalhistory[name])) {
    level.mit.traversal.traversalhistory[name] = [];
  }

  level.mit.traversal.traversalhistory[name][level.mit.traversal.traversalhistory[name].size] = str;
}

function private function_5e1273b959afec72(pos) {
  foreach(trvs in level.mit.traversal.traversals) {
    if(distance(pos, trvs[0].origin) < 8) {
      return trvs;
    }
  }

  return;
}

function private function_8c16de74fee863f3(name) {
  foreach(trvs in level.mit.traversal.traversals) {
    if(name == function_fd54071006f0517b(trvs[0])) {
      return trvs;
    }
  }

  return;
}

function function_cd1aea26e26d352a(traversal) {
  if(!getdvarint(@ "hash_c3b2324ea1cbb0b1", 0)) {
    return;
  }

  self notify(#"hash_a8943b863532ffbb");
  self endon(#"hash_a8943b863532ffbb");

  while(true) {
    sphere(traversal[0].origin, 30, (0, 1, 0), 0, 1);
    sphere(traversal[1].origin, 30, (0, 0, 1), 0, 1);
    utility::draw_arrow_time(traversal[0].origin, traversal[1].origin, (1, 0, 0), 1);
    waitframe();
  }
}

# /