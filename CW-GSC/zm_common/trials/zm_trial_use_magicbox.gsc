/******************************************************
 * Decompiled by Ate47 and Edited by SyndiShanX
 * Script: zm_common\trials\zm_trial_use_magicbox.gsc
******************************************************/

#using scripts\core_common\array_shared;
#using scripts\core_common\system_shared;
#using scripts\zm_common\callbacks;
#using scripts\zm_common\zm_trial;
#using scripts\zm_common\zm_trial_util;

#namespace zm_trial_use_magicbox;

function private autoexec __init__system__() {
  system::register(#"zm_trial_use_magicbox", &preinit, undefined, undefined, undefined);
}

function private preinit() {
  if(!zm_trial::is_trial_mode()) {
    return;
  }

  zm_trial::register_challenge(#"use_magicbox", &on_begin, &on_end);
}

function private on_begin(var_519131bc = 1) {
  callback::function_b3c9adb7(&function_b3c9adb7);

  if(ishash(var_519131bc)) {
    level.var_519131bc = zm_trial::function_5769f26a(var_519131bc);
  } else {
    level.var_519131bc = var_519131bc;
  }

  foreach(player in getPlayers()) {
    player thread function_1685cc9b();
  }
}

function private on_end(round_reset) {
  foreach(player in getPlayers()) {
    player zm_trial_util::function_f3aacffb();
  }

  if(!round_reset) {
    var_57807cdc = [];

    foreach(player in getPlayers()) {
      if(player.var_8f30dd57 < level.var_519131bc) {
        array::add(var_57807cdc, player, 0);
      }

      player.var_8f30dd57 = undefined;
    }

    if(var_57807cdc.size == 1) {
      zm_trial::fail(#"hash_9c83a93f783b8e4", var_57807cdc);
    } else if(var_57807cdc.size > 1) {
      zm_trial::fail(#"hash_484dffbaa43c048d", var_57807cdc);
    }
  }

  level.var_519131bc = undefined;
  callback::function_342b2f6(&function_b3c9adb7);
}

function private function_1685cc9b() {
  self endon(#"disconnect");
  level endon(#"trial_round_end");
  var_fa5d7ea0 = 0;
  self.var_8f30dd57 = 0;
  var_6bec3070 = 0;
  self zm_trial_util::function_2190356a(self.var_8f30dd57);
  self zm_trial_util::function_c2cd0cba(level.var_519131bc);

  while(true) {
    self waittill(#"acquired_magic_box_weapon");

    if(self.var_8f30dd57 == level.var_519131bc) {
      self zm_trial_util::function_63060af4(1);
      continue;
    }

    if(self.var_8f30dd57 < level.var_519131bc) {
      self zm_trial_util::function_2190356a(self.var_8f30dd57);
    }
  }
}

function private function_b3c9adb7(weapon) {
  self.var_8f30dd57++;
  self notify(#"acquired_magic_box_weapon", {
    #weapon: weapon
  });
}