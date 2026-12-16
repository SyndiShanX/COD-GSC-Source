/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_d74ae0b4aa21186.gsc
*********************************************/

#using script_4a941421347ff7df;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace mind;

function globalinitialize(var_5b7eea6e9ab39773) {
  assert(!isbrgamemode(), "<dev string:x24>");

  if(isDefined(level.mind)) {
    return;
  }

  level.mind = spawnStruct();
  level.mind.callbacks = [];
  registercallback("GetDecisionSet", var_5b7eea6e9ab39773);
  level.mind.events = spawnStruct();
  level.mind.decisions = mind_config::function_d4ff4acc71410acb();
}

function initialize() {
  assert(!isbrgamemode(), "<dev string:x24>");
  assert(isDefined(level.mind));

  if(isDefined(self.mind)) {
    return;
  }

  self.mind = spawnStruct();
  function_4527cf1bb8590dc8();
  function_a617f26ac603355a();
  function_661b41eca2a758ab();
}

function start() {
  function_d561a22a98e68be4();
  childthread function_282dffe171ee4f7a();
  thread function_d4636227218c0316();
}

function private function_d4636227218c0316() {
  self.mind.isupdating = 1;
  result = utility::function_22939e0bc589604e(0, level, "game_ended", self, "bot_suspended", self, "death_or_disconnect", self, "exit_autopilot");

  if(!isDefined(self)) {
    return;
  }

  self.mind.isupdating = undefined;
  function_3bf4ad46124d112c();
}

function update() {
  starttimeus = getsystemtimeinmicroseconds();
  function_fde41d4e2f7838d6();
  currenttimeus = getsystemtimeinmicroseconds();

  if(currenttimeus < starttimeus) {
    elapsedtimeus = 2147483647 - starttimeus + 1 + currenttimeus;
  } else {
    elapsedtimeus = currenttimeus - starttimeus;
  }

  waittimesec = 0.1 - elapsedtimeus * 1e-06;

  if(waittimesec > 0) {
    wait waittimesec;
    return;
  }

  wait 0.001;
}

function private function_fde41d4e2f7838d6() {
  function_87afd998d1bd9001();
  function_d2537dbb6622358b();
}

function function_9121f9013f21ae76(callbackname) {
  return isDefined(level.mind.callbacks[callbackname]);
}

function registercallback(callbackname, function) {
  if(!isDefined(level.mind.callbacks)) {
    assertmsg("<dev string:x64>");
    return;
  }

  if(isDefined(function) && function_9121f9013f21ae76(callbackname)) {
    assertmsg("<dev string:x81>" + callbackname + "<dev string:xa5>");
    return;
  }

  level.mind.callbacks[callbackname] = function;
}

function runcallback(callbackname, param1, param2) {
  if(!isDefined(level.mind.callbacks)) {
    assertmsg("<dev string:x64>");
    return;
  }

  if(function_9121f9013f21ae76(callbackname)) {
    if(isDefined(param2)) {
      return [[level.mind.callbacks[callbackname]]](param1, param2);
    }

    if(isDefined(param1)) {
      return [[level.mind.callbacks[callbackname]]](param1);
    }

    return [[level.mind.callbacks[callbackname]]]();
  }
}

function function_4527cf1bb8590dc8() {
  self.mind.eventstream = spawnStruct();
  self.mind.eventstream.events = [];
  mind_config::createevents();
}

function function_1d123cae6381160b() {
  event = spawnStruct();
  event.evaluated = 0;
  return event;
}

function function_87afd998d1bd9001() {
  foreach(event in self.mind.eventstream.events) {
    event.evaluated = 0;
  }
}

function function_a617f26ac603355a() {
  decisionmaker = spawnStruct();
  decisionmaker.decisions = [];

  decisionmaker.debuginfo = "<dev string:xaf>";

  descriptions = level.mind.decisions;
  decisionnames = mind_config::function_ad32ada0fcba9ef0();

  if(isDefined(decisionnames)) {
    foreach(decisionname in decisionnames) {
      desc = descriptions[decisionname];
      assert(isDefined(desc), "<dev string:xb0>" + decisionname);
      var_15b413370ccb0131 = desc.var_15b413370ccb0131;
      assert(isDefined(var_15b413370ccb0131), "<dev string:xc8>" + decisionname);
      decision = self[[var_15b413370ccb0131]]();

      if(!isDefined(decision)) {
        continue;
      }

      decision.name = decisionname;
      decisionmaker.decisions[decisionname] = decision;
    }
  }

  self.mind.decisionmaker = decisionmaker;
  function_c3a38ac432d32220();
}

function function_6e220221dd563155(scoremethod, var_825062482a3cc550, var_632fd07dcaa0186a = 1000, var_4e250044c834f802, decisionswitches) {
  assert(var_632fd07dcaa0186a >= 100);
  decision = {
    #decisionswitches: decisionswitches, #var_4e250044c834f802: var_4e250044c834f802, #nextupdatetime: 0, #var_632fd07dcaa0186a: var_632fd07dcaa0186a, #actiongenerator: var_825062482a3cc550, #evaluatescore: scoremethod, #score: 0, #disabledflags: 0
  };

  if(isDefined(decisionswitches)) {
    foreach(decisionswitch in decisionswitches) {
      decisionswitch.decision = decision;
    }
  }

  return decision;
}

function function_6060622222c6aa90(var_632fd07dcaa0186a) {
  assert(var_632fd07dcaa0186a >= 100);

  if(var_632fd07dcaa0186a == self.var_632fd07dcaa0186a) {
    return;
  }

  self.nextupdatetime += var_632fd07dcaa0186a - self.var_632fd07dcaa0186a;
  self.var_632fd07dcaa0186a = var_632fd07dcaa0186a;
}

function function_d2537dbb6622358b() {
  finaldecision = undefined;
  currenttime = gettime();

  foreach(decision in self.mind.decisionmaker.decisions) {
    decision.generatedaction = undefined;

    if(decision.disabledflags || currenttime < decision.nextupdatetime) {
      decision.var_75adc6a4401f1ff3 = 0;
      decision.score = 0;
      continue;
    }

    decision.var_75adc6a4401f1ff3 = 1;
    decision.nextupdatetime += decision.var_632fd07dcaa0186a;

    if(decision.nextupdatetime <= currenttime) {
      decision.nextupdatetime = currenttime + decision.var_632fd07dcaa0186a;
    }

    decision.score = function_b14686a1e123c743(decision);

    if(decision.score > 0) {
      if(!isDefined(finaldecision) || decision.score > finaldecision.score) {
        finaldecision = decision;
      }
    }
  }

  if(isDefined(finaldecision)) {
    betterdecision = function_e8ea31f5c9e5b83a(finaldecision);

    if(isDefined(betterdecision)) {
      finaldecision = betterdecision;
    }

    if(finaldecision function_669975634ad67cef(self)) {
      function_a5344d67cd900d9b(finaldecision.generatedaction, finaldecision.score);
    }
  }

  self.mind.decisionmaker.debuginfo = "<dev string:xaf>";
}

function function_e8ea31f5c9e5b83a(decision) {
  if(!decision function_669975634ad67cef(self)) {
    return;
  }

  exclusivegroup = decision.generatedaction.exclusivegroup;

  foreach(executing in self.mind.var_60ea789328f81d85.actions) {
    if(exclusivegroup == executing.exclusivegroup) {
      targetdecision = executing.decision;

      if(!targetdecision.disabledflags && !targetdecision.var_75adc6a4401f1ff3) {
        targetdecision.generatedaction = undefined;
        score = function_b14686a1e123c743(targetdecision);

        if(score >= decision.score) {
          targetdecision.score = score;
          return targetdecision;
        } else {
          targetdecision.generatedaction = undefined;
        }
      }

      break;
    }
  }
}

function private function_b14686a1e123c743(decision) {
  score = decision[[decision.evaluatescore]](self);

  if(!isDefined(score)) {
    decision enabledecision(0, 2);
    return 0;
  }

  return score;
}

function function_669975634ad67cef(bot) {
  if(isDefined(self.generatedaction)) {
    return 1;
  }

  if(isDefined(self.actiongenerator)) {
    self.generatedaction = self[[self.actiongenerator]](bot);
    assert(isDefined(self.generatedaction));
    return 1;
  }

  assertmsg("<dev string:xf7>" + self.name + "<dev string:x121>");
  return 0;
}

function function_36d91754a4470861(var_3539ccf1ca4b5d2a) {
  assert(!isDefined(var_3539ccf1ca4b5d2a) || var_3539ccf1ca4b5d2a > 0);
  decisionmaker = self.mind.decisionmaker;

  if(decisionmaker.debuginfo.size > 0) {
    return decisionmaker.debuginfo;
  }

  var_992292637bfcfc42 = function_913cc9cac6344be(decisionmaker.decisions);
  debuginfo = "<dev string:xaf>";
  count = 0;

  foreach(decision in var_992292637bfcfc42) {
    score = int(decision.score);

    if(score <= 0) {
      break;
    }

    if(debuginfo.size > 0) {
      debuginfo += "<dev string:x123>";
    }

    if(isDefined(decision.generatedaction)) {
      name = decision.generatedaction getdescription();
    } else {
      name = decision.name;
    }

    debuginfo += score + "<dev string:x127>" + name;
    count++;

    if(count == var_3539ccf1ca4b5d2a) {
      break;
    }
  }

  if(debuginfo.size > 0) {
    println("<dev string:x129>" + self getentitynumber() + "<dev string:x144>" + debuginfo);
  }

  decisionmaker.debuginfo = debuginfo;
  return debuginfo;
}

function getdescription() {
  var_7de2c32605b1fdee = 25;
  description = self.description;
  len = description.size;

  if(len > var_7de2c32605b1fdee) {
    description = getsubstr(description, 0, var_7de2c32605b1fdee - 3) + "<dev string:x147>";
  }

  return description;
}

function function_913cc9cac6344be(decisions) {
  return function_7243d45b5d82f431(decisions, #score, 1);
}

function function_5af570cf416d892e(argument) {
  action = self.ongoingaction;

  if(!isDefined(action)) {
    return 0;
  }

  if(!isDefined(action.var_2a6412b65b3b85dc)) {
    return 0;
  }

  currentargument = action.argument;

  if(isDefined(currentargument) != isDefined(argument)) {
    return 0;
  }

  if(isDefined(currentargument)) {
    if(isDefined(self.var_4e250044c834f802)) {
      if(![[self.var_4e250044c834f802]](currentargument, argument)) {
        return 0;
      }
    } else {
      assert(!isstruct(currentargument), "<dev string:x14b>");

      if(currentargument != argument) {
        return 0;
      }
    }
  }

  sunkcost = (gettime() - action.createtime) * action.var_2a6412b65b3b85dc * 0.001;

  if(sunkcost > action.var_4d6e31701cd8323) {
    sunkcost = action.var_4d6e31701cd8323;
  }

  return sunkcost;
}

function function_11fa8f666f12008b(toenable, callbackevent, checkfunc) {
  assert(isDefined(toenable) && isDefined(callbackevent));
  return {
    #toenable: toenable, #checkfunc: checkfunc, #callbackevent: callbackevent
  };
}

function function_3bb7909e5a86e8f(toenable, var_d183fae00e665a75, notificationsignal, checkfunc) {
  assert(isDefined(toenable) && isDefined(var_d183fae00e665a75) && isDefined(notificationsignal));
  return {
    #toenable: toenable, #checkfunc: checkfunc, #var_d183fae00e665a75: var_d183fae00e665a75, #notificationsignal: notificationsignal
  };
}

function function_112fc691aa2a03af(var_cc9b167afa884a52) {
  assert(isDefined(var_cc9b167afa884a52));
  return {
    #var_cc9b167afa884a52: var_cc9b167afa884a52
  };
}

function function_8a6d2c7bff38fe07(enabled, var_4114d7a3a198cf1e) {
  foreach(name, decision in self.mind.decisionmaker.decisions) {
    if(isDefined(var_4114d7a3a198cf1e) && arraycontains(var_4114d7a3a198cf1e, name)) {
      continue;
    }

    decision enabledecision(enabled, 1);
  }
}

function private enabledecision(enabled, flag) {
  if(function_c0af675935ac3052(enabled, flag)) {
    return;
  }

  if(enabled) {
    self.disabledflags &= ~flag;
    self.nextupdatetime = 0;
    return;
  }

  self.disabledflags |= flag;
}

function private function_c0af675935ac3052(enabled, flag) {
  return enabled == (self.disabledflags &flag) == 0;
}

function private function_d561a22a98e68be4() {
  foreach(decision in self.mind.decisionmaker.decisions) {
    if(decision function_f8c4aecf5db4fadc()) {
      decision enabledecision(0, 2);
      continue;
    }

    decision.nextupdatetime = 0;
    decision enabledecision(1, 2);

    if(!isDefined(decision.decisionswitches)) {
      continue;
    }

    foreach(decisionswitch in decision.decisionswitches) {
      assert(isDefined(decisionswitch.callbackevent) || isDefined(decisionswitch.notificationsignal) || isDefined(decisionswitch.var_cc9b167afa884a52));

      if(isDefined(decisionswitch.callbackevent)) {
        callback::add(decisionswitch.callbackevent, &function_b9c9d259a9c4f031, decisionswitch);
        continue;
      }

      if(isDefined(decisionswitch.notificationsignal)) {
        childthread function_6a3297d7c0fbea0(decisionswitch);
      }
    }
  }
}

function private function_3bf4ad46124d112c() {
  foreach(decision in self.mind.decisionmaker.decisions) {
    if(!isDefined(decision.decisionswitches)) {
      continue;
    }

    foreach(decisionswitch in decision.decisionswitches) {
      if(isDefined(decisionswitch.callbackevent)) {
        callback::remove(decisionswitch.callbackevent, &function_b9c9d259a9c4f031, decisionswitch);
      }
    }
  }
}

function private function_f8c4aecf5db4fadc() {
  var_ef9faa040e431733 = 0;

  foreach(decisionswitch in self.decisionswitches) {
    if(isDefined(decisionswitch.var_cc9b167afa884a52)) {
      var_ef9faa040e431733++;
      continue;
    }

    assert(isDefined(decisionswitch.callbackevent) != isDefined(decisionswitch.notificationsignal));
  }

  assert(var_ef9faa040e431733 <= 1, "<dev string:x197>");

  foreach(decisionswitch in self.decisionswitches) {
    if(isDefined(decisionswitch.var_cc9b167afa884a52)) {
      return [[decisionswitch.var_cc9b167afa884a52]]();
    }
  }

  return 0;
}

function private function_6a3297d7c0fbea0(decisionswitch) {
  while(true) {
    decisionswitch.var_d183fae00e665a75 waittill(decisionswitch.notificationsignal, var_f62392c0cb304499);
    notificationparams = [var_f62392c0cb304499];
    function_b9c9d259a9c4f031(notificationparams, decisionswitch);
  }
}

function private function_b9c9d259a9c4f031(params, decisionswitch) {
  if(!isDefined(decisionswitch.checkfunc)) {
    triggered = 1;
  } else {
    if(decisionswitch.decision function_c0af675935ac3052(decisionswitch.toenable, 2)) {
      return;
    }

    triggered = decisionswitch.decision[[decisionswitch.checkfunc]](params, self);
  }

  if(triggered) {
    decisionswitch.decision enabledecision(decisionswitch.toenable, 2);
  }
}

function function_1ee329c7a6e496b9(var_1593cce019846706, metatag) {
  assert(isDefined(var_1593cce019846706), "<dev string:x1f8>");
  constants = spawnStruct();
  [[var_1593cce019846706]](constants);
  constants.var_90b09a5366e16d3e = metatag ?? "";
  return constants;
}

function function_9a8a822b063d346(var_1593cce019846706, metatag) {
  assert(isstruct(self), "<dev string:x23e>");
  assert(isDefined(var_1593cce019846706) && isDefined(metatag), "<dev string:x287>");
  var_9fcf76a44f30678c = structcopy(self, 1);
  [[var_1593cce019846706]](var_9fcf76a44f30678c);
  var_9fcf76a44f30678c.var_90b09a5366e16d3e = metatag;
  return var_9fcf76a44f30678c;
}

function function_5a8d4f1e3543b4ba(createmethod, var_a338a6117a34cd53) {
  assert(isDefined(createmethod), "<dev string:x2bf>");
  desc = spawnStruct();
  desc.var_15b413370ccb0131 = createmethod;

  if(isDefined(var_a338a6117a34cd53)) {
    constantsmap = [];
    constantslist = [[var_a338a6117a34cd53]]();

    foreach(constants in constantslist) {
      if(isDefined(constants.var_90b09a5366e16d3e)) {
        constantsmap[constants.var_90b09a5366e16d3e] = constants;
      }
    }

    desc.constantsmap = constantsmap;
  }

  return desc;
}

function function_c3a38ac432d32220() {
  assert(isDefined(self.mind) && isDefined(self.mind.decisionmaker));
  decisionmaker = self.mind.decisionmaker;
  descriptions = level.mind.decisions;
  matchlist = mind_config::function_9104eae940a20cf2();

  foreach(name, decision in decisionmaker.decisions) {
    desc = descriptions[name];
    assert(isDefined(desc));

    if(isDefined(desc.constantsmap)) {
      decision.constants = mind_config::function_45262766d75ca7f5(desc.constantsmap, matchlist);
    }
  }
}

function function_661b41eca2a758ab() {
  var_60ea789328f81d85 = spawnStruct();
  var_60ea789328f81d85.actions = [];
  var_60ea789328f81d85.var_2a0fe45866847b3c = mind_config::function_118a22c088e91252();

  var_60ea789328f81d85.debuginfo = "<dev string:xaf>";

  self.mind.var_60ea789328f81d85 = var_60ea789328f81d85;
}

function createactionbase(name, argument, exclusivegroup, description, processmethod, decision, endhandler, var_2a6412b65b3b85dc, var_4d6e31701cd8323) {
  assert(!isDefined(var_2a6412b65b3b85dc) || var_2a6412b65b3b85dc > 0);
  assert(!isDefined(var_4d6e31701cd8323) || var_4d6e31701cd8323 > 0);
  assert(isDefined(var_2a6412b65b3b85dc) || !isDefined(var_4d6e31701cd8323), "<dev string:x306>");

  if(!isDefined(description)) {
    assertmsg("<dev string:x33b>" + name + "<dev string:x356>");
    description = "";
  }

  action = spawnStruct();
  action.name = name;
  action.argument = argument;
  action.exclusivegroup = exclusivegroup;
  action.description = name;

  if(description.size > 0) {
    action.description += " " + description;
  }

  action.processmethod = processmethod;
  action.decision = decision;
  action.endhandler = endhandler;
  action.var_2a6412b65b3b85dc = var_2a6412b65b3b85dc;
  action.var_4d6e31701cd8323 = var_4d6e31701cd8323;
  action.createtime = gettime();
  return action;
}

function private function_a5344d67cd900d9b(action, score) {
  actiondata = {
    #score: score, #action: action
  };
  self.mind.var_60ea789328f81d85.var_894d48b92eddd3fd[action.exclusivegroup] = actiondata;
  self notify(#"hash_198e4a9ee19d8ba8", actiondata);
}

function private function_282dffe171ee4f7a() {
  self.mind.var_60ea789328f81d85.var_894d48b92eddd3fd = [];

  while(true) {
    self waittill(#"hash_198e4a9ee19d8ba8", actiondata);
    self.mind.var_60ea789328f81d85.var_894d48b92eddd3fd[actiondata.action.exclusivegroup] = undefined;
    executeaction(actiondata.action, actiondata.score);

    while(self.mind.var_60ea789328f81d85.var_894d48b92eddd3fd.size != 0) {
      [firstkey] = getarraykeys(self.mind.var_60ea789328f81d85.var_894d48b92eddd3fd);
      actiondata = self.mind.var_60ea789328f81d85.var_894d48b92eddd3fd[firstkey];
      self.mind.var_60ea789328f81d85.var_894d48b92eddd3fd[firstkey] = undefined;
      executeaction(actiondata.action, actiondata.score);
    }
  }
}

function executeaction(action, score) {
  var_60ea789328f81d85 = self.mind.var_60ea789328f81d85;

  foreach(executing in var_60ea789328f81d85.actions) {
    if(action.description == executing.description) {
      return;
    }
  }

  action.score = score;
  action.decision.ongoingaction = action;
  action.var_8816216d76c96233 = var_60ea789328f81d85;
  startaction(action);
}

function startaction(action) {
  var_60ea789328f81d85 = self.mind.var_60ea789328f81d85;

  if(action.exclusivegroup != "") {
    removers = [];

    foreach(executing in var_60ea789328f81d85.actions) {
      if(action.exclusivegroup == executing.exclusivegroup) {
        removers[removers.size] = executing;
      }
    }

    if(removers.size > 0) {
      foreach(removing in removers) {
        endaction(removing);
      }
    }
  }

  var_60ea789328f81d85.actions[var_60ea789328f81d85.actions.size] = action;

  var_60ea789328f81d85.debuginfo = "<dev string:xaf>";

  thread actionthread(action);
}

function actionthread(action) {
  level endon(#"game_ended");
  endconditions = ["bot_suspended", "death_or_disconnect", "exit_autopilot", action.description];

  foreach(condition in endconditions) {
    self endon(condition);
  }

  thread function_29a4cbecd3a5305a(endconditions, action);
  action.lasterror = action[[action.processmethod]](self);

  if(isDefined(action.lasterror)) {
    action.var_a70272792c7974c1 = gettime();
  }

  self notify(action.description);
}

function function_29a4cbecd3a5305a(endconditions, action) {
  runcallback("OnBotActionStart", self, action);
  function_b66942a10dd4a542(endconditions);

  if(!isDefined(self)) {
    return;
  }

  runcallback("OnBotActionEnd", self, action);
  action.completed = 1;
  action.decision.ongoingaction = undefined;
  var_60ea789328f81d85 = self.mind.var_60ea789328f81d85;
  var_60ea789328f81d85.actions = arrayremove(var_60ea789328f81d85.actions, action);

  if(isDefined(action.endhandler)) {
    lasterror = [[action.endhandler]](action);

    if(isDefined(lasterror)) {
      action.lasterror = lasterror;

      action.var_a70272792c7974c1 = gettime();
    }
  }

  if(isDefined(var_60ea789328f81d85.var_2a0fe45866847b3c)) {
    [[var_60ea789328f81d85.var_2a0fe45866847b3c]](action);
  }

  if(isDefined(action.lasterror) && action.lasterror.size > 0) {
    var_60ea789328f81d85.lasterror = action.lasterror + "<dev string:x123>" + action getdescription() + "<dev string:x123>" + action.exclusivegroup;
    var_60ea789328f81d85.var_a70272792c7974c1 = action.var_a70272792c7974c1;
  }

  var_60ea789328f81d85.debuginfo = "<dev string:xaf>";

  self notify(action.description + "Ended");
}

function function_b66942a10dd4a542(messages) {
  assert(messages.size > 0, "<dev string:x3e3>");

  for(i = 0; i < messages.size; i++) {
    self endon(messages[i]);
  }

  level waittill(#"game_ended");
}

function endaction(action) {
  if(action.completed) {
    return;
  }

  self notify(action.description);
  self waittill(action.description + "Ended");
}

function function_8df460a06ac96fc1(decisionname) {
  foreach(action in self.mind.var_60ea789328f81d85.actions) {
    if(action.decision.name == decisionname) {
      return true;
    }
  }

  return false;
}

function function_c47a284545576f7a() {
  return isDefined(self);
}

function function_c5aeddd244a1f2b9() {
  var_60ea789328f81d85 = self.mind.var_60ea789328f81d85;

  if(var_60ea789328f81d85.debuginfo.size > 0) {
    return var_60ea789328f81d85.debuginfo;
  }

  debuginfo = "<dev string:xaf>";

  foreach(action in var_60ea789328f81d85.actions) {
    if(debuginfo.size > 0) {
      debuginfo += "<dev string:x123>";
    }

    group = action.exclusivegroup;
    name = action.description;

    if(isDefined(action.var_731a9da846d2d82c) && action.var_731a9da846d2d82c.size > 0) {
      name += "<dev string:x413>" + action.var_731a9da846d2d82c;
    }

    debuginfo += group + "<dev string:x127>" + name;
  }

  if(debuginfo.size > 0) {
    println("<dev string:x417>" + self getentitynumber() + "<dev string:x144>" + debuginfo);
  }

  var_60ea789328f81d85.debuginfo = debuginfo;
  return debuginfo;
}

function function_359be5e5e82f9bae() {
  if(!isDefined(self.mind.var_60ea789328f81d85.lasterror)) {
    return;
  }

  timesec = int((gettime() - self.mind.var_60ea789328f81d85.var_a70272792c7974c1) * 0.001);
  return self.mind.var_60ea789328f81d85.lasterror + "<dev string:x123>" + timesec + "<dev string:x436>";
}

function function_fce0e7ad88c9e106(status) {
  assert(isDefined(status));

  if(self.var_731a9da846d2d82c == status) {
    return;
  }

  self.var_731a9da846d2d82c = status;
  self.var_8816216d76c96233.debuginfo = "<dev string:xaf>";
}

# /