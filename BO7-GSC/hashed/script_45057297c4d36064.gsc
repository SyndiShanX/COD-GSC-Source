/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_45057297c4d36064.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\system;

#namespace namespace_36b4be222002f421;

function private autoexec __init__system__() {
  system::register("temporal_gift", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("temporal_gift", "event", &event, undefined, &disable);
  level.powerup_timeout_override = &function_eb8c94228a5c1a8c;
}

function private function_eb8c94228a5c1a8c(wait_time) {
  if(bgb::is_enabled("temporal_gift")) {
    wait_time += 30;
    self notify(#"hash_7bbf1a12d2ccc1ea");
  }

  return wait_time;
}

function event() {
  self endon(#"disconnect");
  self endon(#"hash_28e07d6304e27bd7");
  self waittill(#"hash_7bbf1a12d2ccc1ea");
  bgb::function_b62ba460d1b3dac9("temporal_gift");
}

function disable() {
  self notify(#"hash_28e07d6304e27bd7");
}