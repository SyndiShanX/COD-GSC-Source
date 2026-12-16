/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\asm\shared\despawn.gsc
******************************************/

#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;

#namespace despawn;

function terminatedespawn(asmname, statename, params) {
  thread function_68097764ce2c6124(params);
}

function function_68097764ce2c6124(var_8623429b5c31ba8a = 0) {
  if(utility::ent_flag("in_queue_despawn")) {
    return;
  }

  self endon(#"death");
  level endon(#"game_ended");
  utility::ent_flag_set("in_queue_despawn");

  if(!isDefined(level.despawnThrottle)) {
    level.despawnThrottle = throttle::throttle_initialize("despawnThrottle", getdvarint(@ "hash_31df6612d8150a09", 3), level.framedurationseconds);
  }

  if(!var_8623429b5c31ba8a) {
    throttle::throttle_wait_in_queue(level.despawnThrottle, self);
  }

  if(self.var_b1d9042e7d29abb8) {
    self.nocorpse = 1;
  }

  self._blackboard.zombieindespawn = 0;
  utility::ent_flag_clear("in_queue_despawn");

  if(val::get("damageshield") && val::get("damageshield_allow_delete")) {
    if(utility::issharedfuncdefined(#"ai", #"hash_c649178f35fe47cf")) {
      utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
    } else {
      return;
    }
  } else if(val::get("damageshield")) {
    return;
  }

  self kill();
}

function function_13e18ebb3a30f02c(asmname, statename, params) {
  return !self._blackboard.zombieindespawn;
}