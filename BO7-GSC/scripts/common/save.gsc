/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\save.gsc
**************************************/

#using scripts\common\system;
#using scripts\common\utility;

#namespace save;

function private autoexec __init__system__() {
  system::register(#"save", undefined, &function_9f00f3235298f8e6, undefined);
}

function private function_9f00f3235298f8e6() {
  level.savedatakey = function_c95e96c8478ecaf7();
  function_1c77864e253647fc(#"persistent");
  function_1c77864e253647fc(#"transient");
  utility::registersharedfunc(#"save", #"set_player_data", &function_5365ff0fe18cd25);
  utility::registersharedfunc(#"save", #"hash_216b53601f207a16", &player_get_data);
  utility::registersharedfunc(#"save", #"hash_2a5f8046c389a769", &function_aeb4e7dceebb2f7e);
  utility::registersharedfunc(#"save", #"hash_5cd3f51ee0e4154d", &function_a5880170e841eeaa);
  utility::registersharedfunc(#"save", #"hash_53c18e205c9f9e5e", &function_aaeb0b63cb8d2a9d);
  utility::registersharedfunc(#"save", #"mission_get_data", &function_1c77864e253647fc);
  utility::registersharedfunc(#"save", #"hash_c5f8d070c128f0b9", &function_ebc24d9371b25b34);
  utility::registersharedfunc(#"save", #"hash_f69b86fa03906ec6", &function_57ab1d76b45ba1f5);
}

function private function_c95e96c8478ecaf7() {
  gametype = getgametypescriptbundle();
  var_7237854e3be197ca = gametype.savedatakey;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  gamemode = getgamemodescriptbundle();
  var_7237854e3be197ca = gamemode.savedatakey;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  return #"default";
}

function clear_all() {
  level.var_12da5bc1b1f8b454 = 1;
  function_aaeb0b63cb8d2a9d(1);
  function_c2ee6f25fa99b8de(1);
  function_9f00f3235298f8e6();
}

function function_934ddf3810fe19cf() {
  var_7237854e3be197ca = getactivemapinfobundlename();

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  return getxhashasset(getDvar(@ "g_mapname", ""));
}

function function_1c77864e253647fc(dataname = undefined, missionname = undefined) {
  savedatakey = level.savedatakey;

  if(!isDefined(dataname)) {
    dataname = #"transient";
  }

  if(!isDefined(missionname)) {
    missionname = function_934ddf3810fe19cf();
  }

  if(!isxhashasset(missionname)) {
    missionname = getxhashasset(missionname);
  }

  InvalidOpCode(0x44);
}

function function_a78984fb8b6cc983(dataname = undefined, missionname = undefined) {
  savedatakey = level.savedatakey;

  if(!isDefined(dataname)) {
    dataname = #"transient";
  }

  if(!isDefined(missionname)) {
    missionname = function_934ddf3810fe19cf();
  }

  if(!isxhashasset(missionname)) {
    missionname = getxhashasset(missionname);
  }

  InvalidOpCode(0x44, savedatakey, missionname);
}

function function_c2ee6f25fa99b8de(var_cd4475ab7e8e2cd7 = 0) {
  if(var_cd4475ab7e8e2cd7) {
    InvalidOpCode(0x44, []);
  }

  savedatakey = level.savedatakey;
  InvalidOpCode(0x44, savedatakey);
}

function function_ebc24d9371b25b34() {
  savedatakey = level.savedatakey;
  missionname = function_934ddf3810fe19cf();
  level.var_2371d98f72d5a8f9 = [];
  InvalidOpCode(0x44, savedatakey, missionname);
}

function function_57ab1d76b45ba1f5() {
  savedatakey = level.savedatakey;
  missionname = function_934ddf3810fe19cf();

  if(isDefined(level.var_2371d98f72d5a8f9)) {
    foreach(dataname, value in level.var_2371d98f72d5a8f9) {
      InvalidOpCode(0x44, savedatakey, missionname, dataname, structcopy(level.var_2371d98f72d5a8f9[dataname], 1));
    }
  }
}

function private function_226ca0f7c2ceea7c() {
  if(utility::issp()) {
    return "SP";
  }

  assert(isPlayer(self));
  return self getplayerunoid();
}

function function_5365ff0fe18cd25(name, value) {
  savedatakey = level.savedatakey;
  var_4ba6774cc7afb08e = function_226ca0f7c2ceea7c();
  InvalidOpCode(0x44);
}

function player_get_data(name, defval) {
  savedatakey = level.savedatakey;
  var_4ba6774cc7afb08e = function_226ca0f7c2ceea7c();
  InvalidOpCode(0x44, savedatakey, var_4ba6774cc7afb08e);
}

function function_aaeb0b63cb8d2a9d(var_cd4475ab7e8e2cd7 = 0) {
  if(var_cd4475ab7e8e2cd7) {
    InvalidOpCode(0x44, []);
  }

  savedatakey = level.savedatakey;
  var_4ba6774cc7afb08e = function_226ca0f7c2ceea7c();
  InvalidOpCode(0x44, savedatakey, var_4ba6774cc7afb08e);
}

function function_422a0e1d525c7257() {
  if(!isDefined(level.players)) {
    return;
  }

  savedatakey = level.savedatakey;
  InvalidOpCode(0x44, savedatakey);
}

function private function_aeb4e7dceebb2f7e(hint_ref) {
  utility::callsharedfunc(#"save", #"hash_216b53601f207a16", "hint_seen_" + hint_ref);
}

function private function_a5880170e841eeaa(hint_ref, seen) {
  utility::callsharedfunc(#"save", #"set_player_data", "hint_seen_" + hint_ref, seen);
}