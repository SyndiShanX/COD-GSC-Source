/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7b63cf61bfdefb8b.gsc
**********************************************/

#using script_208a12cbcccbfa63;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_678806a161fee2b3;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_28bb5847dc0a2b7f;

function private autoexec __init__system__() {
  system::register(#"hash_89239f01f418bc5a", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"fragile_platform", #"create", &function_b65f559fca67622b);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"fragile_platform", #"hash_8cebbcca8d2f6a77", &function_c2019e52c7b715a8);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_fragile_platform_broken", "evt_ztron_platform_break");
}

function function_c2019e52c7b715a8() {
  var_20eee2a5921c6537 = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("fragile_platform");

  foreach(var_4d080f710fb8349e in var_20eee2a5921c6537) {
    function_b65f559fca67622b(var_4d080f710fb8349e);
  }
}

function function_b65f559fca67622b(var_878cd7e5469c4a88, var_d8cb42de70d3ce43) {
  var_878cd7e5469c4a88.var_71e2674e906f0599 = 1.5;
  var_878cd7e5469c4a88.var_5f97ae50c80852c6 = 3;
  var_878cd7e5469c4a88.trigger = spawn("trigger_box", var_878cd7e5469c4a88.origin + (0, 0, 4), 0, (32, 64, 8), (32, 64, 8));
  var_878cd7e5469c4a88.trigger.owner = var_878cd7e5469c4a88;
  var_878cd7e5469c4a88 thread function_6054f2e2557102f();
  function_f599cc5553a3a3e8(var_878cd7e5469c4a88);
  function_959c493f5eaacead(var_878cd7e5469c4a88);
}

function function_bffb9bfb6ecd194d(enteringentity, trigger, payload) {
  payload endon(#"destroy_hazard");
  trigger notify(#"hash_73537c07898a047a");
  wait payload.var_71e2674e906f0599 - 0.2;
  playFX(utility::getfx("ztron_fall_hundred_broken_platform"), payload.origin, payload.angles);
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_fragile_platform_broken", payload.origin);
  wait 0.2;
  payload.script_model delete();
  wait payload.var_5f97ae50c80852c6;
  function_f599cc5553a3a3e8(payload);
  function_959c493f5eaacead(payload);
}

function function_5369ca5d580fef13(var_11bf9622e9646279, trigger, payload) {
  if(isPlayer(var_11bf9622e9646279)) {
    return false;
  }

  return true;
}

function private function_f599cc5553a3a3e8(var_878cd7e5469c4a88) {
  var_878cd7e5469c4a88.script_model = utility::spawn_model("decor_dock_platform_ai_64x128_dmg_ztron", var_878cd7e5469c4a88.origin, var_878cd7e5469c4a88.angles);
  var_878cd7e5469c4a88.script_model.var_2195964c8e7ab55e = "fragile_platform";
  var_878cd7e5469c4a88.script_model setCanDamage(0);
  var_878cd7e5469c4a88.script_model solid();
}

function private function_959c493f5eaacead(var_878cd7e5469c4a88) {
  trigger::makeenterexittrigger(var_878cd7e5469c4a88.trigger, &function_bffb9bfb6ecd194d, undefined, undefined, undefined, &function_5369ca5d580fef13, var_878cd7e5469c4a88);

  var_878cd7e5469c4a88 thread function_42f67c10a8ad7edf(var_878cd7e5469c4a88.trigger);
}

function function_6054f2e2557102f() {
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647();
  self waittill(#"destroy_hazard");

  if(isDefined(self.trigger)) {
    self.trigger notify(#"hash_73537c07898a047a");
    self.trigger delete();
  }

  if(isDefined(self.script_model)) {
    self.script_model delete();
  }
}

function private function_42f67c10a8ad7edf(trigger) {
  level endon(#"ztron_game_is_over");
  self endon(#"destroy_hazard");
  trigger endon(#"hash_73537c07898a047a");

  while(isDefined(trigger)) {
    drawtrigger(trigger, (1, 0, 0), 0, 0, 0, (1, 0, 0));
    waitframe();
  }
}

# /