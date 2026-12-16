/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_70535825777a53ec.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_be1622f5fb5e7d20;

function function_86c3ceda23aed5fc() {
  if(!utility::issharedfuncdefined(#"hash_4fe590e62f0ec2c", #"hash_11d54acd73f87f49")) {
    return 0;
  }

  return utility::callsharedfunc(#"hash_4fe590e62f0ec2c", #"hash_11d54acd73f87f49");
}

function function_7005090cf0b8fc8(range) {
  if(self.var_dcb2774b443b5096.barricade) {
    return self.var_dcb2774b443b5096.barricade;
  }

  radius = range ?? 64;
  neg = self getnearbynegotiationinfo(radius);

  if(neg && neg["node"]) {
    barricade = neg["node"].barricade;

    if(barricade) {
      return barricade;
    }
  }
}

function function_b2304943992be2d5() {
  return self.var_b2304943992be2d5;
}

function function_6200610b2f602452() {
  barricade = self.var_b95e31089c047607.barricade;
  chunk = barricade utility::callsharedfunc(#"hash_4fe590e62f0ec2c", #"hash_fc34a846424fd415", "repaired");
  return chunk;
}

function function_abf97cf701ada09(chunk) {
  level endon(#"game_ended");
  self endon(#"death");
  assert(isDefined(chunk));
  self.var_b2304943992be2d5 = 1;

  if(!isDefined(self.var_dcb2774b443b5096)) {
    self.var_dcb2774b443b5096 = {};
  }

  self.var_dcb2774b443b5096.barricade = self.var_b95e31089c047607.barricade;
  self.var_dcb2774b443b5096.chunk = chunk;
  self.var_dcb2774b443b5096.var_83b2651228d887a3 = self.var_b95e31089c047607.slot;
  callback::callback(#"hash_ac987ecfe2199639");
  callback::add("on_zombie_ai_killed", &on_killed);
  self waittill(#"zombie_hold_chunk");
  holdtime = getdvarfloat(@ "hash_640eb41785946409", 1);
  chunk utility::waittill_any_timeout(holdtime, "barricade_chunk_tear_interrupted");
  callback::callback(#"hash_1422ba4cf377766c");
  self waittill(#"zombie_pull_chunk_end");
  self.var_dcb2774b443b5096.barricade = undefined;
  self.var_dcb2774b443b5096.chunk = undefined;
  callback::remove("on_zombie_ai_killed", &on_killed);
  self.var_b2304943992be2d5 = undefined;
}

function private on_killed(params) {
  if(self.var_dcb2774b443b5096.chunk) {
    self.var_dcb2774b443b5096.chunk notify(#"barricade_chunk_tear_interrupted");
    self.var_dcb2774b443b5096.barricade = undefined;
    self.var_dcb2774b443b5096.chunk = undefined;
  }
}

function ZombieBarricade_IsBlockedByBarricade(taskid, params) {
  if(function_b2304943992be2d5()) {
    return anim.success;
  }

  if(self.var_b95e31089c047607) {
    return anim.success;
  }

  radius = params ?? 64;
  barricade = function_7005090cf0b8fc8(radius);

  if(barricade && barricade utility::callsharedfunc(#"hash_4fe590e62f0ec2c", #"hash_261a3d8e78c20a66")) {
    return anim.success;
  }

  return anim.failure;
}

function function_8791ff6ab08ed815(taskid, params) {
  if(function_b2304943992be2d5()) {
    return anim.failure;
  }

  radius = params ?? 64;
  barricade = function_7005090cf0b8fc8(radius);

  if(barricade) {
    barricade utility::callsharedfunc(#"hash_4fe590e62f0ec2c", #"hash_7c05e512649ba9e9", self);
    self clearpath();
  }

  return anim.success;
}

function function_f9fe8d1ef968e84a(taskid, params) {
  if(!self.var_b95e31089c047607) {
    return anim.failure;
  }

  barricade = self.var_b95e31089c047607.barricade;

  if(barricade && utility::callsharedfunc(#"hash_4fe590e62f0ec2c", #"hash_dabdef5bccc668ed", barricade)) {
    return anim.failure;
  }

  if(function_b2304943992be2d5()) {
    return anim.running;
  }

  if(self.var_ca8e7451ec44b820) {
    return anim.running;
  }

  if(!self.var_b95e31089c047607.var_3c9e911d6e8e0a88) {
    goal_pos = self.var_b95e31089c047607.pos;
    goal_angles = self.var_b95e31089c047607.angles;

    if(!function_c0d89969520b4145(goal_pos)) {
      zombie_utils::function_578a4940ca2d03d0(goal_pos);
    } else {
      thread function_df69f2c2c17a3d6f(goal_pos, goal_angles);
    }

    return anim.running;
  }

  if(self.var_b95e31089c047607.var_3c9e911d6e8e0a88) {
    chunk = function_6200610b2f602452();

    if(chunk) {
      thread function_abf97cf701ada09(chunk);
      return anim.running;
    }
  }

  return anim.failure;
}

function private function_df69f2c2c17a3d6f(goal_pos, goal_angles) {
  level endon(#"game_ended");
  self endon(#"death");
  self.var_ca8e7451ec44b820 = 1;
  self motionwarp(goal_pos, goal_angles, 200);
  wait 0.2;
  self.var_ca8e7451ec44b820 = undefined;
  self.var_b95e31089c047607.var_3c9e911d6e8e0a88 = 1;
}

function private function_c0d89969520b4145(goal_pos) {
  dist_sq = distancesquared(goal_pos, self.origin);

  if(dist_sq > 50) {
    return false;
  }

  return true;
}

function function_c81cef22587fb8e(taskid, params) {
  if(self.var_b95e31089c047607.barricade) {
    self.var_b95e31089c047607.barricade utility::callsharedfunc(#"hash_4fe590e62f0ec2c", #"hash_be38d7005d1ff3c9", self);
  }

  self.var_ca8e7451ec44b820 = undefined;
  self.var_b2304943992be2d5 = undefined;
  return anim.success;
}