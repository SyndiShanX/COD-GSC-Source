/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2e61bcf54eaedd23.gsc
**********************************************/

#using scripts\common\anim;

#namespace namespace_42ba9ebe1013e7b5;
#using_animtree("script_model");

function function_4f75a5de4337a7c2() {
  level.var_e2531c6b0833956d = &function_3bf3890f4bfe722b;
  level.var_23472e00aeec245f = &function_ca6907e8a64a5381;
  precachemodel("misc_wm_br_parachute");
  level.scr_anim["parachute"]["sdr_com_parachute_prepare_for_landing"] = % sdr_com_parachute_prepare_for_landing;
  level.scr_anim["parachute"]["sdr_com_parachute_idle"] = % sdr_com_parachute_idle;
  level.scr_anim["parachute"]["sdr_com_parachute_pullcord"] = % sdr_com_parachute_pullcord;
}

function private function_3bf3890f4bfe722b(animname) {
  self.animname = "parachute";
  self useanimtree(#animtree);
  thread animation::anim_single_solo(self, animname);
}

function private function_ca6907e8a64a5381(pos, angles, bsetorigin) {
  self forceteleport(pos, angles);
}

function function_eaef79ee8709ab89(start_pos, end_pos, open_height, land_variance, skydive_time, glide_time) {
  self endon(#"death");
  thread function_e65532a3176043cc();
  function_96a308e0581a81bf(start_pos, end_pos, open_height, land_variance);
  agentparachuteskydive(skydive_time);
  function_62a28f0faa953821();
  function_13cf34635bc71cfb(glide_time);
  function_606733fdabab90db();
}

function function_96a308e0581a81bf(start_pos, end_pos, open_height, land_variance) {
  self allowedstances("stand");
  self.ignoreme = 1;
  self.ignoreall = 1;
  self.scripted_mode = 1;
  self.playing_skit = 1;
  self.do_immediate_ragdoll = 1;
  self setcanusecover(0);
  landvariance = land_variance ?? 50;
  opendist = open_height ?? 1000;
  self asmsetstate(self.asmname, "parachute_freefall");
  self._blackboard.parachutestate = "freefall";
  self[[level.var_23472e00aeec245f]](start_pos, self.angles, 1);

  if(landvariance == 0) {
    self.landing_spot = end_pos;
  } else {
    startorigin = end_pos + (randomfloatrange(landvariance * -1, landvariance), randomfloatrange(landvariance * -1, landvariance), 0);
    self.landing_spot = getclosestpointonnavmesh(getgroundposition(startorigin, 64, 15000, 15000));
  }

  dest = self.landing_spot;
  dir = dest - self.origin;
  dir = vectorNormalize(dir);
  opendist += randomfloatrange(-200, 200);
  self.skydive_dest = self.landing_spot - dir * opendist;
}

function agentparachuteskydive(skydive_time) {
  self endon(#"death");
  dest = self.landing_spot;
  dir = dest - self.origin;
  yaw = vectortoyaw(dir);
  self[[level.var_23472e00aeec245f]](self.origin, (self.angles[0], yaw, self.angles[2]), 0);
  self.anchor = spawn("script_origin", self.origin);
  self.anchor.targetname = "agentParachuteSkydive";
  self.anchor.angles = (0, self.angles[1], 0);
  self linkTo(self.anchor);
  rotatetime = 2;
  dist = distance(self.origin, self.skydive_dest);
  movetime = dist / 1000;
  self.anchor rotateTo((0, yaw, 0), rotatetime);
  self.anchor moveTo(self.skydive_dest, movetime);
  waittime = movetime;
  waittime -= 2;
  waittime = clamp(waittime, 0, movetime);
  wait waittime;
}

function function_62a28f0faa953821() {
  if(level.var_5e4d3c587acb273d) {
    self attach("misc_wm_br_parachute", "j_spine4", 1);
    self.var_75fe92dd0bbc6cd3 = "misc_wm_br_parachute";
    self.var_7df0d91e57ce4a60 = "j_spine4";
    thread function_42cb66bf380ff4eb(self);
  } else {
    chute = spawn("script_model", self gettagorigin("j_spine4"));
    chute.angles = self gettagangles("j_spine4");
    chute setModel("misc_wm_br_parachute");
    chute linkTo(self, "j_spine4", (0, 0, 0), (0, 0, 0));
    self.chute = chute;
    self.chute thread function_42cb66bf380ff4eb(self);
    self.chute[[level.var_e2531c6b0833956d]]("sdr_com_parachute_pullcord");
  }

  self._blackboard.parachutestate = "parachuting";
  self asmsetstate(self.asmname, "parachute_deploy");
  self endon(#"death");
  wait 1.7;
  self asmfireevent(self.asmname, "finish");
}

function function_13cf34635bc71cfb(glide_time) {
  self endon(#"death");
  move_time = glide_time ?? 5;
  move_time += randomfloatrange(-1, 1);
  decel_time = int(min(3, move_time * 0.5));
  self.anchor moveTo(self.landing_spot, move_time, 0, decel_time);
  wait move_time - 1.5;
  self notify(#"hash_837c415c31f841e0");
  self._blackboard.parachutestate = "landing";

  if(self.chute) {
    self.chute[[level.var_e2531c6b0833956d]]("sdr_com_parachute_prepare_for_landing");
  }

  thread function_cce1b39663661595();

  if(self.chute) {
    wait 3;
    self.chute delete();
  } else {
    wait 2;
    function_627158859ffddc38();
  }

  self notify(#"hash_ac1c8024bb9e435f");
}

function function_cce1b39663661595() {
  wait 0.5;
  self stoploopsound("exgm_parachute_falling_npc");
}

function function_78b1b0ee78a7970a() {
  self endon(#"death");
  wait 1.5;
  self.chute[[level.var_e2531c6b0833956d]]("sdr_com_parachute_idle");
}

function function_606733fdabab90db() {
  self endon(#"death");
  self.anchor.origin = self.landing_spot;
  self motionwarpcancel();
  self unlink();
  self[[level.var_23472e00aeec245f]](self.origin, (0, self.anchor.angles[1], 0), 0);

  if(isDefined(self.anchor)) {
    self.anchor delete();
  }

  self allowedstances("prone", "stand", "crouch");
  self.playing_skit = undefined;
  self.ignoreall = 0;
  self.ignoreme = 0;
  self.scripted_mode = 0;
  self.combatmode = "cover";
  self.script_combatmode = "cover";
  self setcanusecover(1);
  self notify(#"hash_6bafafeb398fe0d0");
  wait 1;
  self.do_immediate_ragdoll = undefined;
}

function function_e65532a3176043cc() {
  self endon(#"hash_ac1c8024bb9e435f");
  self waittill(#"death");

  if(isDefined(self.anchor)) {
    self.anchor delete();
  }
}

function function_627158859ffddc38() {
  if(self.var_75fe92dd0bbc6cd3 && self.var_7df0d91e57ce4a60) {
    self detach(self.var_75fe92dd0bbc6cd3, self.var_7df0d91e57ce4a60);
    self.var_75fe92dd0bbc6cd3 = undefined;
    self.var_7df0d91e57ce4a60 = undefined;
  }
}

function function_42cb66bf380ff4eb(ai) {
  ai endon(#"hash_ac1c8024bb9e435f");
  ai waittill(#"death");

  if(level.var_5e4d3c587acb273d) {
    ai function_627158859ffddc38();
    chute = spawn("script_model", ai.origin);
    chute.angles = ai.angles;
    chute setModel("misc_wm_br_parachute");
  } else {
    self unlink();
    chute = self;
  }

  chute endon(#"death");
  chute movez(100, 2);
  wait 2;
  chute delete();
}