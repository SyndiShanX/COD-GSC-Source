/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6981400abfcd765c.gsc
**********************************************/

#using scripts\common\script;

#namespace ftue_progress;

function ftue_enabled() {
  if(!isDefined(level.var_3a126eaf02231f44)) {
    level.var_3a126eaf02231f44 = getdvarint(@ "ftue_ingame_enabled", 1);
  }

  return level.var_3a126eaf02231f44;
}

function function_2f77d23c606e433f() {
  if(function_fc65c7b48a405593()) {
    level.var_9bff46a6d2a994e2 = spawnStruct();
    level.var_9bff46a6d2a994e2.var_2ea4065d22aea182 = [];
    level.var_9bff46a6d2a994e2.var_2e4865e272d1bae8 = 1;
  }
}

function private function_fc65c7b48a405593() {
  return istrue(getdvarint(@ "hash_9615d7fb7cf74e4c", 0));
}

function function_53132d48c3fb23af(progressid) {
  assert(isPlayer(self));
  assert(!isbot(self));
  savedprogress = function_332b949abd855e74("ftueProgress", progressid, "completed");
  return savedprogress > 0;
}

function private function_9c72a271810fa302(progressid) {
  assert(isPlayer(self));
  assert(!isbot(self));
  return true;
}

function function_5dcbb86a0b038621(progressid, value) {
  assert(isPlayer(self));
  assert(!isbot(self));
  progressversion = function_9c72a271810fa302(progressid);
  function_c92672e8e91aa8a8("ftueProgress", progressid, "completed", value);
  function_c92672e8e91aa8a8("ftueProgress", progressid, "completedVersion", progressversion);
}

function function_1fa95a7f0563fa00(progressid) {
  assert(isPlayer(self));
  assert(!isbot(self));
  version = function_332b949abd855e74("ftueProgress", progressid, "completedVersion");
  return version;
}

function function_dc0b953b3c5988a8() {
  assert(isPlayer(self));
  assert(!isbot(self));
  return function_ea650cfcd7a97beb("brMatchPlayTime");
}

function function_bff6c3b0092a56bb(playtime) {
  assert(isPlayer(self));
  assert(!isbot(self));
  savedtime = function_dc0b953b3c5988a8() + playtime;
  function_e1f1bc05c7500f27("brMatchPlayTime", savedtime);
}

function function_1b4dcded8ba60625() {
  assert(isPlayer(self));
  assert(!isbot(self));
  return function_ea650cfcd7a97beb("matchesCompleted");
}

function function_1bd78cb3a25a72c8() {
  assert(isPlayer(self));
  assert(!isbot(self));
  savedmatches = function_1b4dcded8ba60625() + 1;
  function_e1f1bc05c7500f27("matchesCompleted", savedmatches);
  return savedmatches;
}

function function_e86e99a754ea1de2(params) {
  assert(isDefined(params));
  assert(isDefined(params.var_7b3f9ee7404bfa64));
  currentmatches = function_1b4dcded8ba60625();

  if(currentmatches >= params.var_7b3f9ee7404bfa64) {
    return true;
  }

  return false;
}

function function_d00c0941d634466b(index) {
  assert(isPlayer(self));
  assert(!isbot(self));
  var_132205f3eff3f399 = floor(index / 32);
  index %= 32;
  tooltipscompleted = function_1e3f556a985cf18c(var_132205f3eff3f399);
  mask = 1 << index;
  tooltipscompleted |= mask;
  function_bc3e8217e2c0feb8(tooltipscompleted, var_132205f3eff3f399);
}

function function_23632e49519e1ef7(index) {
  assert(isPlayer(self));
  assert(!isbot(self));
  var_132205f3eff3f399 = floor(index / 32);
  index %= 32;
  tooltipscompleted = function_1e3f556a985cf18c(var_132205f3eff3f399);
  mask = 1 << index;
  return istrue(tooltipscompleted &mask);
}

function function_1a1277c0b2dc47a6() {
  assert(isPlayer(self));
  assert(!isbot(self));

  if(function_fc65c7b48a405593()) {
    return level.var_9bff46a6d2a994e2.var_2e4865e272d1bae8;
  }

  return function_ea650cfcd7a97beb("playerExpertiseOption");
}

function function_ee2163604314c218() {
  assert(isPlayer(self));
  assert(!isbot(self));
  disabled = function_ea650cfcd7a97beb("tooltipsDisabled");
  return !disabled;
}

function private function_ea650cfcd7a97beb(data) {
  return function_5b9dff536d1f1552(level.var_eacaa7f6211fe730, data);
}

function private function_e1f1bc05c7500f27(data, value) {
  function_b1a77b2cc21f35e6(level.var_eacaa7f6211fe730, data, value);
}

function private function_332b949abd855e74(arrayname, index, data) {
  return function_fb1d4d542fcb8d6d(level.var_eacaa7f6211fe730, arrayname, index, data);
}

function private function_c92672e8e91aa8a8(arrayname, index, data, value) {
  function_e0ae228df667d479(level.var_eacaa7f6211fe730, arrayname, index, data, value);
}

function private function_5b9dff536d1f1552(key, data) {
  assert(isPlayer(self));
  assert(!isbot(self));
  playerdata = self getplayerdata("mp", key, data);
  return playerdata;
}

function private function_fb1d4d542fcb8d6d(key, arrayname, index, data) {
  assert(isPlayer(self));
  assert(!isbot(self));
  playerdata = self getplayerdata("mp", key, arrayname, index, data);
  return playerdata;
}

function private function_b1a77b2cc21f35e6(key, data, value) {
  assert(isPlayer(self));
  assert(!isbot(self));
  self setplayerdata("mp", key, data, value);
}

function private function_e0ae228df667d479(key, arrayname, index, data, value) {
  assert(isPlayer(self));
  assert(!isbot(self));
  self setplayerdata("mp", key, arrayname, index, data, value);
}

function function_1e3f556a985cf18c(var_132205f3eff3f399) {
  var_83352d154d65ef38 = function_3805a70bd8376753(var_132205f3eff3f399);
  tooltipscompleted = 0;

  if(function_fc65c7b48a405593()) {
    tooltipscompleted = function_c04c9fa7a806e72e(self);
  } else {
    tooltipscompleted = function_ea650cfcd7a97beb(var_83352d154d65ef38);
  }

  if(!isDefined(tooltipscompleted)) {
    script::demoforcesre("[ftue getTooltipsCompleted] keySetIndex : " + (var_132205f3eff3f399 ?? "[n/a]") + " | " + (self.name ?? "[n/a]"));
    return 0;
  }

  return tooltipscompleted;
}

function private function_bc3e8217e2c0feb8(tooltipscompleted, var_132205f3eff3f399) {
  var_83352d154d65ef38 = function_3805a70bd8376753(var_132205f3eff3f399);

  if(function_fc65c7b48a405593()) {
    function_75c82e8bad695baa(self, tooltipscompleted);
    return;
  }

  function_e1f1bc05c7500f27(var_83352d154d65ef38, tooltipscompleted);
}

function private function_c04c9fa7a806e72e(player) {
  function_9f9f10b5b33a71c6(player);

  foreach(entry in level.var_9bff46a6d2a994e2.var_2ea4065d22aea182) {
    if(isDefined(entry) && entry.player == player) {
      return entry.var_16938ea6b6ed7773;
    }
  }
}

function private function_75c82e8bad695baa(player, value) {
  function_9f9f10b5b33a71c6(player);

  foreach(entry in level.var_9bff46a6d2a994e2.var_2ea4065d22aea182) {
    if(isDefined(entry) && entry.player == player) {
      entry.var_16938ea6b6ed7773 = value;
      break;
    }
  }
}

function private function_9f9f10b5b33a71c6(player) {
  foreach(entry in level.var_9bff46a6d2a994e2.var_2ea4065d22aea182) {
    if(isDefined(entry) && entry.player == player) {
      return;
    }
  }

  entry = spawnStruct();
  entry.player = player;
  entry.var_16938ea6b6ed7773 = getdvarint(@ "hash_92e4360591ae4baf", 0);

  if(!isDefined(level.var_9bff46a6d2a994e2.var_2ea4065d22aea182)) {
    level.var_9bff46a6d2a994e2.var_2ea4065d22aea182 = [];
  }

  level.var_9bff46a6d2a994e2.var_2ea4065d22aea182[level.var_9bff46a6d2a994e2.var_2ea4065d22aea182.size] = entry;
}

function private function_3805a70bd8376753(var_132205f3eff3f399) {
  if(level.gametype == "bongo") {
    return "tooltipsCompleted_bongo";
  }

  var_83352d154d65ef38 = "tooltipsCompleted_01";

  if(var_132205f3eff3f399 == 1) {
    var_83352d154d65ef38 = "tooltipsCompleted_02";
  }

  return var_83352d154d65ef38;
}