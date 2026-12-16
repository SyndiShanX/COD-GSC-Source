/*****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\stealth\callbacks.gsc
*****************************************/

#using scripts\common\utility;

#namespace callbacks;

function init_callbacks() {
  level.global_callbacks = [];

  foreach(callback in ["_autosave_stealthcheck", "_patrol_endon_spotted_flag", "_spawner_stealth_default", "_idle_call_idle_func"]) {
    level.global_callbacks[callback] = &global_empty_callback;
  }

  if(!utility::flag_exist("stealth_spotted")) {
    utility::flag_init("stealth_spotted");
  }

  if(!utility::flag_exist("stealth_enabled")) {
    utility::flag_init("stealth_enabled");
  }

  if(!utility::flag_exist("stealth_music_pause")) {
    utility::flag_init("stealth_music_pause");
  }
}

function global_empty_callback(empty1, empty2, empty3, empty4, empty5) {
  assertmsg("<dev string:x24>");
}

function stealth_get_func(type) {
  if(isDefined(self.stealth) && isDefined(self.stealth.funcs[type])) {
    return self.stealth.funcs[type];
  }

  if(isDefined(level.stealth) && isDefined(level.stealth.funcs)) {
    return level.stealth.funcs[type];
  }
}

function stealth_call(type, ...) {
  func = stealth_get_func(type);

  if(isDefined(func)) {
    return self[[func]](flat_args(vararg, varargcount));
  }
}

function stealth_call_thread(type, ...) {
  func = stealth_get_func(type);

  if(isDefined(func)) {
    return self thread[[func]](flat_args(vararg, varargcount));
  }
}