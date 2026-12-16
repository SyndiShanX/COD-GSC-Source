/*******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc
*******************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_traverse.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace zombie_stun;

function private autoexec init() {
  utility::registersharedfunc(#"zombie", #"stunzombie", &stun_ai);
  utility::registersharedfunc(#"zombie", #"hash_d7f49b93c0ea3526", &is_stunned);
  utility::registersharedfunc(#"zombie", #"clearstunzombie", &function_d738299157923d28);
}

function function_b95ca7c43a70440f(taskid, params) {
  if(!is_stunned()) {
    return anim.failure;
  }

  self clearpath();
  return anim.running;
}

function stun_ai(duration, var_b829b772b5d2f70f, var_9b125af63f9377cc) {
  assert(isDefined(duration));

  if(!isalive(self)) {
    return;
  }

  if(isDefined(self.aisettings) && !self.aisettings.var_b11b8458c44f3024) {
    return;
  }

  if(self.disallow_stun) {
    return;
  }

  if(self.postpone_stun || zombie_traverse::is_traversing() && !self._blackboard.onTheWall) {
    self notify(#"postpone_stun_attempted_made");
    var_d5fb0299fe2722c2 = spawnStruct();
    var_d5fb0299fe2722c2.duration = duration;
    var_d5fb0299fe2722c2.var_b829b772b5d2f70f = var_b829b772b5d2f70f;
    var_d5fb0299fe2722c2.var_9b125af63f9377cc = var_9b125af63f9377cc;

    if(self.postpone_stun) {
      var_f8d9a1b3e7334466 = &function_c5220a90bf6826e5;
    } else {
      var_f8d9a1b3e7334466 = &function_729369ef73014d0e;
    }

    thread postpone_stun(var_f8d9a1b3e7334466, var_d5fb0299fe2722c2);
    return;
  }

  var_caa67496e8434636 = self findoverridearchetype("animscript");

  if(isDefined(var_caa67496e8434636) && var_caa67496e8434636 != self getbasearchetype()) {
    return;
  }

  if(!isDefined(self.asmname) || !self asmhasstate(self.asmname, "stun_in")) {
    return;
  }

  end_time = gettime() + int(duration * 1000);

  if(self.var_5c3a5c6a324c5fbc > end_time) {
    return;
  }

  var_9b125af63f9377cc = isint(var_9b125af63f9377cc) && var_9b125af63f9377cc > 0 ? var_9b125af63f9377cc : 0;

  if(!self._blackboard.zombieinstun || !(self._blackboard.var_f0516406be0fd993 === var_9b125af63f9377cc)) {
    self._blackboard.var_f0516406be0fd993 = var_9b125af63f9377cc;
    self._blackboard.zombieinstun = 1;
    self._blackboard.zombieStunEndTime = end_time;
    asm::function_7256f5ba459c840b("stun_in");

    if(isDefined(var_b829b772b5d2f70f)) {
      thread function_ca74d22a62bd2fcd(duration, var_b829b772b5d2f70f);
    }

    callback::callback("on_ai_stunned", {
      #duration: duration
    });
  }
}

function private function_c5220a90bf6826e5() {
  return istrue(self.postpone_stun);
}

function private function_729369ef73014d0e() {
  return zombie_traverse::is_traversing();
}

function is_stunned() {
  return gettime() < self._blackboard.zombieStunEndTime;
}

function function_d738299157923d28() {
  if(isDefined(self._blackboard)) {
    self._blackboard.var_f0516406be0fd993 = 0;
    self._blackboard.zombieStunEndTime = 0;
    self._blackboard.zombieinstun = 0;
    self notify(#"zombie_stun_end");
  }

  utility::function_7c10ea82c1e305b8("stunned", "stunned_off");
}

function private function_ca74d22a62bd2fcd(duration, var_b829b772b5d2f70f) {
  self notify(#"hash_4ea4cc2d51ad3fcf");
  self endon(#"hash_4ea4cc2d51ad3fcf");

  if(utility::function_7c10ea82c1e305b8("stunned", var_b829b772b5d2f70f)) {
    self endon(#"death");
    wait duration;
    utility::function_7c10ea82c1e305b8("stunned", "stunned_off");

    if(self.var_a8e9ab5fba96d982) {
      self.var_a8e9ab5fba96d982 = undefined;
    }
  }
}

function private postpone_stun(var_8c9969473dc5427d, var_18f6d754f926d5cd) {
  self endon(#"death");
  self endon(#"postpone_stun_attempted_made");
  var_9800ce294e3a9809 = 10000;
  var_fd8e6fe5c2eaa75a = gettime();

  while([[var_8c9969473dc5427d]]()) {
    if(gettime() - var_fd8e6fe5c2eaa75a >= var_9800ce294e3a9809) {
      break;
    }

    waitframe();
  }

  wait 0.2;
  stun_ai(var_18f6d754f926d5cd.duration, var_18f6d754f926d5cd.var_b829b772b5d2f70f, var_18f6d754f926d5cd.var_9b125af63f9377cc);
}