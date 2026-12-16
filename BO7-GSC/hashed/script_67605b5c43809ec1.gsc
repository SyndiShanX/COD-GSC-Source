/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_67605b5c43809ec1.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\dev;
#using scripts\common\utility;

#namespace quickprompt;

function private autoexec init() {
  function_26f14061ae3ae15d();
  callback::add(#"player_laststand", &function_8353f9ce73d0b17b);

  thread dev::devcommandwatcher(@ "hash_167d5f0e0436c3c4", &function_b39285f08b5c3c6a);
}

function private function_26f14061ae3ae15d() {
  if(!isDefined(level.gamemodebundle.var_72419b23139bf16b)) {
    return;
  }

  var_38eb13833b9988d0 = getscriptbundlefieldvalue(level.gamemodebundle.var_72419b23139bf16b, #"quickprompts");

  if(!isDefined(var_38eb13833b9988d0) || var_38eb13833b9988d0.size == 0) {
    return;
  }

  if(!isDefined(level.var_38eb13833b9988d0)) {
    level.var_38eb13833b9988d0 = [];
  }

  foreach(index, prompt in var_38eb13833b9988d0) {
    level.var_38eb13833b9988d0[prompt.quickprompt] = getscriptbundle(prompt.quickprompt);
    level.var_38eb13833b9988d0[prompt.quickprompt].index = index;
  }
}

function private waitfornotify(waitobject, promptid) {
  waitobject endon(#"end_wait");
  result = undefined;

  while(result != promptid) {
    self waittill(#"ok", result);
  }

  waitobject notify(#"end_wait", 1);
}

function private waitfortimeout(waitobject, timeout) {
  waitobject endon(#"end_wait");
  wait timeout;
  waitobject notify(#"end_wait", 0);
}

function private waitforconfirmation(promptid, timeout) {
  waitobject = spawnStruct();
  childthread waitfornotify(waitobject, promptid);
  childthread waitfortimeout(waitobject, timeout);
  waitobject waittill(#"end_wait", var_7e8f0290e59def1b);
  return var_7e8f0290e59def1b;
}

function private function_d3b67dea6b87b138(soundtype) {
  assert(isPlayer(self));

  if(utility::issharedfuncdefined(#"sound", #"trysaylocalsound")) {
    level thread[[utility::getsharedfunc(#"sound", #"trysaylocalsound")]](self, soundtype);
  }
}

function private function_dd2e576ec7aa3108() {
  if(!isDefined(level.var_177f5893b8a38eb7)) {
    level.var_177f5893b8a38eb7 = 0;
  }

  promptid = level.var_177f5893b8a38eb7;
  level.var_177f5893b8a38eb7 += 1;
  return promptid;
}

function private function_afa7b4cda009aaaf() {
  return getdvarint(@ "hash_923b34c4661bf18d", 500);
}

function private getservertimeout(clienttimeout) {
  var_293fea8bee0bf77 = 1000;
  var_cdc821802588755f = function_afa7b4cda009aaaf();
  return (clienttimeout + var_293fea8bee0bf77 + var_cdc821802588755f) / 1000;
}

function function_811c31b8825a9d2b(timeout) {
  defaulttimeout = 5000;

  if(isDefined(timeout)) {
    return (timeout * 1000);
  }

  var_77b6fc6f7c88e58e = getdvarfloat(@ "quickprompt_timeout", defaulttimeout);

  if(level.gamemodebundle.var_10777f76fe61270e && var_77b6fc6f7c88e58e == defaulttimeout) {
    var_77b6fc6f7c88e58e = level.gamemodebundle.var_10777f76fe61270e;
  }

  return var_77b6fc6f7c88e58e;
}

function private function_89180080bd809228(prompttype) {
  if(prompttype == 5 || prompttype == 6) {
    return 0;
  }

  return 1;
}

function private function_4b221754982b37a5(prompttype) {
  if(prompttype == 2) {
    return true;
  }

  return false;
}

function private function_8353f9ce73d0b17b(params) {
  if(!isPlayer(self)) {
    return;
  }

  function_998c6af627ede485();
}

function function_b9b3aad14238043d() {
  return istrue(getdvarint(@ "hash_36c04ef69f54740d", 1));
}

function function_a253620b369915ec() {
  return istrue(getdvarint(@ "quickprompt_enabled", 1));
}

function function_106bde9d618791e9() {
  assert(isPlayer(self));
  return isDefined(self.quickprompt);
}

function function_bb66d5fa916ff9d1(prompttype) {
  assert(isPlayer(self));
  prompttype = function_34974cec7d4d14eb(prompttype);

  if(isDefined(self.quickprompt)) {
    return (self.quickprompt.type == prompttype);
  }

  return false;
}

function function_b2ba1b35da6568d6(prompttype, timeout, callback, var_583bf49b2118746, lootid) {
  assert(isPlayer(self));

  if(!function_a253620b369915ec() || !prompttype) {
    return;
  }

  if(callback::response(1, #"hash_9a2e011b9a8406f0", {})) {
    return;
  }

  if(isDefined(self.quickprompt) && isDefined(self.quickprompt.allowoverride) && !self.quickprompt.allowoverride) {
    return;
  }

  if(!isxhashasset(prompttype) && level.gamemodebundle.var_72419b23139bf16b) {
    return;
  }

  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  settings = function_cf3f7f2b697e78fe(prompttype);

  if(!isDefined(timeout)) {
    timeout = settings.timeout;
  }

  if(!isDefined(lootid)) {
    lootid = settings.lootid;
  }

  prompttype = function_34974cec7d4d14eb(prompttype);

  if(lootid && hasomnvar("ui_quick_prompt_loot_id")) {
    self setclientomnvar("ui_quick_prompt_loot_id", lootid);
  }

  promptid = function_dd2e576ec7aa3108();
  prompttimeout = function_811c31b8825a9d2b(timeout);
  allowoverride = function_89180080bd809228(prompttype);
  var_4b221754982b37a5 = function_4b221754982b37a5(prompttype);
  function_84c95ccab46a031d(self, prompttype, promptid, int(prompttimeout), var_4b221754982b37a5);
  self.quickprompt = spawnStruct();
  self.quickprompt.allowoverride = allowoverride;
  self.quickprompt.callback = callback;
  self.quickprompt.type = prompttype;
  self.quickprompt.promptid = promptid;

  if(settings.var_edf094f6f941163a && !getdvarint(@ "hash_134714392f674bd9", 0)) {
    utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", settings.var_edf094f6f941163a, [self]);
  }

  servertimeout = getservertimeout(prompttimeout);
  var_7e8f0290e59def1b = waitforconfirmation(promptid, servertimeout);

  if(var_7e8f0290e59def1b) {
    switch (prompttype) {
      case 1:
      case 2:
      case 3:
      case 4:
        function_d3b67dea6b87b138(#"hash_bc6037c23e669ee7");
        break;
      default:
        break;
    }
  }

  if(isDefined(self.quickprompt) && isDefined(self.quickprompt.callback)) {
    var_583bf49b2118746.lootid = lootid;
    self[[self.quickprompt.callback]]({
      #var_583bf49b2118746: var_583bf49b2118746, #var_7e8f0290e59def1b: var_7e8f0290e59def1b
    });
  }

  self.quickprompt = undefined;
}

function function_998c6af627ede485(var_e30b7ce225aad904) {
  if(isDefined(self.quickprompt)) {
    if(var_e30b7ce225aad904 && isDefined(self.quickprompt.callback)) {
      self[[self.quickprompt.callback]](0);
    }

    self.quickprompt = undefined;
    function_bb85f975008e7fc8(self);
  }
}

function function_661f2ac4b89488a1(prompttype, timeout, callback, var_583bf49b2118746, lootid, var_c58c1d2eda711a18) {
  if(!prompttype) {
    return;
  }

  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self notify(#"hash_8c043ecbb5c76f0a");
  self endon(#"hash_8c043ecbb5c76f0a");
  function_998c6af627ede485();

  if(isDefined(self.quickprompt) && level.gamemodebundle.var_bd26028a5d6997f3 && !var_c58c1d2eda711a18) {
    wait level.gamemodebundle.var_bd26028a5d6997f3;
  } else {
    waitframe();
  }

  thread function_b2ba1b35da6568d6(prompttype, timeout, callback, var_583bf49b2118746, lootid);
}

function function_34974cec7d4d14eb(prompttype) {
  if(!prompttype) {
    return;
  }

  if(isDefined(level.var_38eb13833b9988d0[prompttype]) && isxhashasset(prompttype)) {
    prompttype = level.var_38eb13833b9988d0[prompttype].index;
  }

  return prompttype;
}

function function_cf3f7f2b697e78fe(prompttype) {
  settings = {};

  if(!isxhashasset(prompttype)) {
    return settings;
  }

  if(!level.var_38eb13833b9988d0 || !level.var_38eb13833b9988d0[prompttype]) {
    return settings;
  }

  settings = level.var_38eb13833b9988d0[prompttype];

  if(!isDefined(settings.lootid) && level.var_38eb13833b9988d0[prompttype].var_7f53c8afb35f0b22 && utility::issharedfuncdefined(#"game", #"hash_ca4103c28ac67fef")) {
    foreach(entry in level.var_38eb13833b9988d0[prompttype].var_7f53c8afb35f0b22) {
      if(entry.var_456c58a9c2a7c979) {
        ref = getscriptbundlefieldvalue(entry.var_456c58a9c2a7c979, #"ref");
        settings.lootid = [[utility::getsharedfunc(#"game", #"getlootidfromref")]](ref);
        break;
      }
    }
  }

  return settings;
}

function function_7b73a63596c6effb(prompttype) {
  if(!prompttype || !self.quickprompt.type) {
    return false;
  }

  return function_34974cec7d4d14eb(prompttype) == self.quickprompt.type;
}

function function_b39285f08b5c3c6a(command, args) {
  switch (command) {
    case #"hash_ca51c18a00a0a89c":
      if(!isDefined(args[0])) {
        break;
      }

      prompttype = int(args[0]);
      timeout = undefined;

      if(isDefined(args[1])) {
        timeout = int(args[1]);
      }

      foreach(player in level.players) {
        player thread function_b2ba1b35da6568d6(prompttype, timeout);
      }

      break;
    default:
      break;
  }
}

# /