/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\flags.gsc
**************************************/

#namespace flags;

function initgameflags() {
  if(!isDefined(game["flags"])) {
    game["flags"] = [];
  }
}

function function_3e5944c25de5ff61() {
  game["flags"] = [];
}

function gameflaginit(flagname, isenabled) {
  assert(isDefined(game["<dev string:x24>"]));
  game["flags"][flagname] = isenabled;

  if(isenabled) {
    level notify(flagname);
  }
}

function gameflagexists(flagname) {
  return isDefined(game["flags"][flagname]);
}

function gameflag(flagname) {
  assert(isDefined(game["<dev string:x24>"][flagname]), "<dev string:x2a>" + flagname + "<dev string:x34>");
  return game["flags"][flagname];
}

function gameflagset(flagname) {
  assert(isDefined(game["<dev string:x24>"][flagname]), "<dev string:x2a>" + flagname + "<dev string:x34>");
  game["flags"][flagname] = 1;
  level notify(flagname);
}

function gameflagclear(flagname) {
  assert(isDefined(game["<dev string:x24>"][flagname]), "<dev string:x2a>" + flagname + "<dev string:x34>");
  game["flags"][flagname] = 0;
}

function function_5a2cc698dcfaa82a(flagname) {
  assert(isDefined(game["<dev string:x24>"][flagname]), "<dev string:x2a>" + flagname + "<dev string:x34>");
  game["flags"][flagname] = undefined;
}

function gameflagwait(flagname) {
  assert(isDefined(game["<dev string:x24>"][flagname]), "<dev string:x2a>" + flagname + "<dev string:x34>");

  while(!gameflag(flagname)) {
    level waittill(flagname);
  }
}

function function_2f3408423ccc9b2e(flagname) {
  while(!gameflagexists(flagname)) {
    level waittill(flagname);
  }

  gameflagwait(flagname);
}

function initlevelflags() {
  if(!isDefined(level.levelflags)) {
    level.levelflags = [];
  }
}

function levelflaginit(flagname, isenabled) {
  assert(isDefined(level.levelflags));
  level.levelflags[flagname] = isenabled;

  if(isenabled) {
    level notify(flagname);
  }
}

function function_6125c2f37d92dee(flagname) {
  return isDefined(level.levelflags[flagname]);
}

function levelflag(flagname) {
  assert(isDefined(level.levelflags[flagname]), "<dev string:x86>" + flagname + "<dev string:x91>");
  return level.levelflags[flagname];
}

function levelflagset(flagname) {
  assert(isDefined(level.levelflags[flagname]), "<dev string:x86>" + flagname + "<dev string:x91>");
  level.levelflags[flagname] = 1;
  level notify(flagname);
}

function levelflagclear(flagname) {
  assert(isDefined(level.levelflags[flagname]), "<dev string:x86>" + flagname + "<dev string:x91>");
  level.levelflags[flagname] = 0;
  level notify(flagname);
}

function levelflagwait(flagname) {
  assert(isDefined(level.levelflags[flagname]), "<dev string:x86>" + flagname + "<dev string:x91>");

  while(!levelflag(flagname)) {
    level waittill(flagname);
  }
}

function function_b0491bb92d5acbb6(flagname) {
  while(!function_6125c2f37d92dee(flagname)) {
    level waittill(flagname);
  }

  levelflagwait(flagname);
}

function levelflagwaitopen(flagname) {
  assert(isDefined(level.levelflags[flagname]), "<dev string:x86>" + flagname + "<dev string:x91>");

  while(levelflag(flagname)) {
    level waittill(flagname);
  }
}