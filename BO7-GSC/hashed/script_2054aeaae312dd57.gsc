/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2054aeaae312dd57.gsc
**********************************************/

#using script_2986aa4b0ff2bddf;
#using script_3d2770dc09c1243;
#using script_77aea2ef08e83635;
#using scripts\mp\bots\bots_gametype_super_shared;

#namespace mit_dev;

function function_de79bb826fe1097b() {
  if(!mit::function_168f26942e588420()) {
    return;
  }

  setDvar(@ "hash_a9944abc2f276e96", 1);
  setDvar(@ "hash_824c718cad3c0f17", 0);
  setDvar(@ "hash_3af754b1c955b13", 1);
  setDvar(@ "ai_shownavmesh", 2);
  setDvar(@ "ai_shownavmeshsolid", 1);
  setDvar(@ "ai_showpaths", 1);
  setDvar(@ "bot_drawdebug", 5);
  setDvar(@ "hash_2f602ff4fd08630f", 2);
  level thread devcommandwatcher(@ "hash_f97641d4915507b5", &function_fc7bfd93bbc41c7e, "<dev string:x24>", 6, 7, 3);
  level thread devcommandwatcher(@ "hash_b32ed87f6e94907d", &function_fc7bfd93bbc41c7e, "<dev string:x2e>", 6, 7, 3);
  level thread devcommandwatcher(@ "hash_5ad71dff2cbc6584", &function_fc7bfd93bbc41c7e, "<dev string:x3d>", 4, 5, 3);
  level thread devcommandwatcher(@ "hash_ab0fdb09cd6a53f9", &function_f9234fcee81a7425, "<dev string:x4a>");
  level thread devcommandwatcher(@ "drawconnectivity", &function_8e7c7c72cf79ede4);
}

function function_8e86bb7229f75af4() {
  return level.mit.var_72e876a187fa152d && self.clientid == level.mit.var_76f5ec9218f2306d;
}

function function_6029df97b80478b5() {
  return level.mit.var_98f6fd54f07d25c4 && self.clientid == level.mit.var_76f5ec9218f2306d;
}

function function_8c73559ab29ba7a9() {
  startpos = level.mit.var_72e876a187fa152d.startpos;
  targetpos = level.mit.var_72e876a187fa152d.targetpos;
  level.mit.var_72e876a187fa152d = undefined;
  placeobserver(startpos, startpos + (0, 0, 36));
  failedresult = mit::botteleport(startpos, 50, 100);

  if(isDefined(failedresult)) {
    assert("<dev string:x56>");
    return;
  }

  mit_roaming::testprocess(targetpos);
}

function function_9853b5c1f82853d0() {
  window = level.mit.var_98f6fd54f07d25c4.window;
  testcase = level.mit.var_98f6fd54f07d25c4.testcase;
  level.mit.var_98f6fd54f07d25c4 = undefined;
  startpos = testcase.var_bf5f886705e114e6;
  observerpos = startpos - testcase.forwardvector * 40 + (0, 0, 20);
  placeobserver(startpos, observerpos);
  namespace_410acc50d8c210fa::testwindow(window, testcase);
}

function private function_fc7bfd93bbc41c7e(command, arglist, dvarname, expectedcommand, startpositionargument, targetpositionargument, var_f714238c696b184) {
  if(command != expectedcommand) {
    iprintln("<dev string:x75>" + expectedcommand + "<dev string:xab>");
    return;
  }

  startpos = function_7ad605827915adfd(arglist[startpositionargument]);
  targetpos = function_7ad605827915adfd(arglist[targetpositionargument]);
  errorpos = function_7ad605827915adfd(arglist[var_f714238c696b184]);

  if(!(isDefined(startpos) && isDefined(targetpos))) {
    function_6f237c945e4baa98(dvarname, expectedcommand, startpositionargument, targetpositionargument);
    return;
  }

  function_c2dea3bf53594c1(startpos, targetpos);
  thread function_2e0b3191c910a660(startpos, targetpos, errorpos);
}

function private function_c2dea3bf53594c1(startpos, targetpos) {
  level.mit.var_72e876a187fa152d = {
    #targetpos: targetpos, #startpos: startpos
  };
  function_97e56c7ee547c45c();
}

function private function_8e7c7c72cf79ede4(command, arglist, dvarname) {
  cmdargstr = "<dev string:xd0>";

  for(i = 0; i < arglist.size; i++) {
    cmdargstr += arglist[i] + "<dev string:xd1>";
  }

  pos1 = function_7ad605827915adfd(cmdargstr, 0);
  pos2 = function_7ad605827915adfd(cmdargstr, 1);

  if(!(isDefined(pos1) && isDefined(pos2))) {
    iprintln("<dev string:xd3>" + getxhashsourcename(dvarname) + "<dev string:xdb>");
    return;
  }

  thread function_2e0b3191c910a660(pos1, pos2);
}

function private function_2e0b3191c910a660(startpos, endpos, errorpos) {
  self notify(#"hash_1c3812bfc02b91fc");
  self endon(#"hash_1c3812bfc02b91fc");
  pathpositions = level.players[0] findpath(startpos, endpos);

  if(!pathpositions.size) {
    printtoscreen2d(700, 150, "<dev string:xf5>", (1, 0, 0), 3, 100);
  } else if(distance2dsquared(pathpositions[pathpositions.size - 1], endpos) > 2) {
    printtoscreen2d(700, 150, "<dev string:x103>", (1, 0, 0), 3, 100);
  }

  while(true) {
    sphere(startpos, 13.5, (1, 0, 1), 0, level.var_59de0a10a714e6b0);
    sphere(endpos, 8, (0, 0, 1), 0, level.var_59de0a10a714e6b0);

    if(isDefined(errorpos)) {
      sphere(errorpos, 8, (1, 0, 0), 0, level.var_59de0a10a714e6b0);
    }

    if(pathpositions.size) {
      foreach(point in pathpositions) {
        sphere(point, 4, (0, 1, 0), 0, level.var_59de0a10a714e6b0);
      }

      for(i = 0; i < pathpositions.size - 1; i++) {
        line(pathpositions[i], pathpositions[i + 1], (1, 0.5, 0), 1, 0, level.var_59de0a10a714e6b0);
      }
    }

    wait level.var_f63fbf49aed40e23;
  }
}

function private function_f9234fcee81a7425(command, arglist, dvarname, expectedcommand) {
  if(command != expectedcommand) {
    iprintln("<dev string:x75>" + expectedcommand + "<dev string:xab>");
    return;
  }

  startpos = function_7ad605827915adfd(arglist[6]);
  targetpos = function_7ad605827915adfd(arglist[7]);
  errorpos = function_7ad605827915adfd(arglist[5]);
  windowpos = function_7ad605827915adfd(arglist[4]);

  if(!(isDefined(startpos) && isDefined(targetpos) && isDefined(errorpos) && isDefined(windowpos))) {
    function_6f237c945e4baa98(dvarname, expectedcommand, 6, 7, 5, 4);
    return;
  }

  function_3426b3d208c606e6(windowpos, startpos);
  thread function_d5b406e3e08cea29(startpos, targetpos, errorpos);
}

function private function_3426b3d208c606e6(windowpos, startpos) {
  var_914407ddf227e0fe = squared(10);
  targetwindow = undefined;

  foreach(window in level.mit.window.windows) {
    if(distancesquared(window.var_19ee8de22b08132e, windowpos) < var_914407ddf227e0fe) {
      targetwindow = window;
      break;
    }
  }

  if(!isDefined(targetwindow)) {
    return;
  }

  var_3272f9ed96f6f3c7 = undefined;
  mindistsq = undefined;
  testcases = targetwindow.testcases;

  foreach(testcase in testcases) {
    distsq = distance2dsquared(testcase.var_bf5f886705e114e6, startpos);

    if(!isDefined(mindistsq) || distsq < mindistsq) {
      var_3272f9ed96f6f3c7 = testcase;
      mindistsq = distsq;
    }
  }

  level.mit.var_98f6fd54f07d25c4 = {
    #testcase: var_3272f9ed96f6f3c7, #window: targetwindow
  };
  function_97e56c7ee547c45c();
}

function private function_d5b406e3e08cea29(startpos, endpos, errorpos) {
  self notify(#"hash_1f0b3b0da32e351e");
  self endon(#"hash_1f0b3b0da32e351e");

  while(true) {
    sphere(startpos, 8, (1, 0, 1), 0, level.var_59de0a10a714e6b0);
    sphere(endpos, 8, (0, 0, 1), 0, level.var_59de0a10a714e6b0);
    sphere(errorpos, 8, (1, 0, 0), 0, level.var_59de0a10a714e6b0);
    wait level.var_f63fbf49aed40e23;
  }
}

function private function_97e56c7ee547c45c() {
  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(isDefined(level.mit.var_76f5ec9218f2306d)) {
      if(level.mit.var_76f5ec9218f2306d == player.clientid) {
        player notify(#"hash_aef39e4f069d3cee");
        break;
      }

      continue;
    }

    if(isbot(player)) {
      level.mit.var_76f5ec9218f2306d = player.clientid;
      player notify(#"hash_aef39e4f069d3cee");
      break;
    }
  }

  if(!isDefined(level.mit.var_76f5ec9218f2306d)) {
    botinfo = {
      #name: "<dev string:xd0>"};
    botconnected = level bots_gametype_super_shared::spawnbots([botinfo], "<dev string:x116>", undefined, undefined, "<dev string:x121>");

    if(isarray(botconnected) && isDefined(botconnected[0])) {
      level.mit.var_76f5ec9218f2306d = botconnected[0].clientid;
      return;
    }

    assert("<dev string:x12e>");
  }
}

function private placeobserver(startpos, observerpos) {
  defaultplayer = level.players[0];
  defaultplayer dontinterpolate();

  if(!defaultplayer isnoclip()) {
    defaultplayer noclip();
  }

  defaultplayer setOrigin(observerpos);
  defaultplayer setplayerangles(vectortoangles(startpos - observerpos));
  wait 0.5;
}

function private devcommandwatcher(dvarname, commandhandlerfunc, ...) {
  setdevdvar(dvarname, "<dev string:xd0>");

  while(true) {
    waitframe();
    dvarvalue = getDvar(dvarname);

    if(dvarvalue == "<dev string:xd0>") {
      continue;
    }

    setdevdvar(dvarname, "<dev string:xd0>");
    tokens = strtok(dvarvalue, "<dev string:x153>", 1);

    if(!tokens.size) {
      continue;
    }

    command = tokens[0];
    arglist = arrayremove(tokens, command);
    [[commandhandlerfunc]](command, arglist, dvarname, flat_args(vararg, varargcount));
  }
}

function private strtovec3(str) {
  values = strtok(str, "<dev string:x155>");

  if(values.size == 3) {
    return (float(values[0]), float(values[1]), float(values[2]));
  }

  return;
}

function private function_d09b96e8d365585(str, chr, startindex) {
  for(i = startindex; i < str.size; i++) {
    if(str[i] == chr) {
      return i;
    }
  }

  return -1;
}

function private function_7ad605827915adfd(str, index) {
  if(!isDefined(index)) {
    index = 0;
  }

  assert(index >= 0);
  var_caf27590bbd6657b = -1;
  var_56417b1cb9b69c80 = -1;

  for(i = 0; i <= index; i++) {
    var_caf27590bbd6657b = function_d09b96e8d365585(str, "<dev string:x157>", var_56417b1cb9b69c80 + 1);

    if(var_caf27590bbd6657b == -1) {
      return;
    }

    var_56417b1cb9b69c80 = function_d09b96e8d365585(str, "<dev string:x159>", var_caf27590bbd6657b + 1);

    if(var_56417b1cb9b69c80 == -1) {
      return;
    }
  }

  return strtovec3(getsubstr(str, var_caf27590bbd6657b + 1, var_56417b1cb9b69c80));
}

function private function_6f237c945e4baa98(dvarname, command, ...) {
  assert(varargcount > 0);
  maxindex = -1;
  indexset = [];

  for(i = 0; i < varargcount; i++) {
    index = vararg[i];
    assert(isint(index) && index >= 0);
    indexset[index] = 1;

    if(index > maxindex) {
      maxindex = index;
    }
  }

  errormsg = "<dev string:xd3>" + getxhashsourcename(dvarname) + "<dev string:xd1>" + command;

  for(i = 0; i <= maxindex; i++) {
    if(indexset[i]) {
      errormsg += "<dev string:x15b>" + i + "<dev string:x160>";
      continue;
    }

    errormsg += "<dev string:x162>" + i;
  }

  errormsg += "<dev string:x166>";
  iprintln(errormsg);
}

# /