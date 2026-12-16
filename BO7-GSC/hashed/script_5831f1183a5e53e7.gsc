/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5831f1183a5e53e7.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using scripts\mp\zm\zm_utility.gsc;
#using script_46a67238111daff0;
#using script_5151aa1c43d055dc;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\asm\asm;
#using scripts\common\ai;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_5402119d06199aaa;

function private autoexec __init__system__() {
  system::register(#"hash_86bdf5d6dc75f529", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"clock", #"use", &function_1032fdb48a6596fd);
  utility::add_fx("timeshift", "vfx_sat_zm_powerup_timeshift_ztron");
  utility::add_fx("timeshift_fade", "vfx_sat_zm_powerup_timeshift_fade_ztron");
  utility::add_fx("timeshift_contact", "vfx_sat_zm_powerup_timeshift_impact_ztron");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_clock_active_lp", "evt_ztron_pickup_clock_active_lp", 1);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_clock_active_end", "evt_ztron_pickup_clock_active_end");
}

function private function_1032fdb48a6596fd(params) {
  player = params.player;
  item = params.scriptable;
  var_f471fe400094f0fd = namespace_52aba2f352ef9408::function_3fe38741460a4a49(item.origin);
  origin = (item.origin[0], item.origin[1], var_f471fe400094f0fd[2]);
  clock = utility::spawn_model("sat_zm_ztron_props_clock", origin);
  clock.targetname = "clock";
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_clock_active_lp", undefined, clock);
  clock playLoopSound("zmb_pwup_clock_loop");
  trigger = spawn("trigger_radius", clock.origin, 9, 245, 100);
  trigger.targetname = "clockTrigger";
  trigger enablelinkTo();
  trigger linkTo(clock);
  timetowait = player namespace_5dacfe5e65973b06::function_10777122eee28fa8(20);

  trigger thread function_b8fdedd8712977f0();

  fxorg = utility::function_1808878d1c511ce8(clock.origin, (0, 0, 0));
  playFXOnTag(utility::getfx("timeshift"), fxorg, "tag_origin");
  clock thread namespace_52aba2f352ef9408::function_b59665f20a2dbee(0.6, 0);
  trigger thread function_f2b8780057780f9e();
  var_d6e9778e6b9b6d1a = player utility::waittill_any_timeout(timetowait, "ztron_exit_taken", "ztron_teleporter_taken");
  playFX(utility::getfx("timeshift_fade"), fxorg.origin);
  wait 0.6;
  stopFXOnTag(utility::getfx("timeshift"), fxorg, "tag_origin");
  namespace_c6844df2197438db::function_7f6675ec960961b3(clock);
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_clock_active_end", undefined, clock);
  wait 1;

  if(isDefined(clock)) {
    clock delete();
  }

  if(isDefined(trigger)) {
    trigger delete();
  }

  if(isDefined(fxorg)) {
    fxorg delete();
  }
}

function private function_f2b8780057780f9e() {
  self endon(#"death");

  while(true) {
    self waittill(#"trigger", guy);

    if(guy.var_f2b88a0057783734) {
      continue;
    }

    if(!isagent(guy)) {
      continue;
    }

    if(guy.var_6ebd75f51df9cf2f || guy.ztron.boss) {
      continue;
    }

    if(ai::function_4dfef669cb588e3f(guy)) {
      continue;
    }

    if(guy isragdoll()) {
      continue;
    }

    if(!isalive(guy) || guy.health <= 0) {
      continue;
    }

    if(guy.team != zm_utility::function_bd2c15d9f0354e97()) {
      continue;
    }

    guy thread function_f2955b005751881f(self);
  }
}

function private function_f2955b005751881f(trigger) {
  self notify(#"hash_b9fd2962f7d0a5f4");
  self endon(#"hash_b9fd2962f7d0a5f4");
  self endon(#"death");
  self.var_f2b88a0057783734 = 1;
  namespace_b477ed59276103f8::function_a2884eba34f8ea6b(utility::getfx("timeshift_contact"), self, "tag_origin");
  asm::function_d82cb83c9c260d49(0.25);
  asm::function_24133a663bba593c();

  while(isalive(self) && isDefined(trigger) && self istouching(trigger)) {
    wait 0.5;
  }

  namespace_b477ed59276103f8::function_e27a6bea74e7c33d(utility::getfx("timeshift_contact"), self, "tag_origin");
  wait 0.75;
  asm::function_d82cb83c9c260d49(self.ztron.anim_rate ?? 1);
  asm::function_24133a663bba593c();
  self.var_f2b88a0057783734 = undefined;
}

function function_b8fdedd8712977f0() {
  self endon(#"death");

  while(true) {
    if(getdvarint(@ "hash_36900bff3ff1e11", 0)) {
      drawtrigger(self, (0, 1, 0), 0, 0, 0, (0, 1, 0));
    }

    waitframe();
  }
}

# /