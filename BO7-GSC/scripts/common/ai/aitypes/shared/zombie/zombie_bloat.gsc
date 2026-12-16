/********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\shared\zombie\zombie_bloat.gsc
********************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_vehicle_attack.gsc;
#using scripts\asm\asm;
#using scripts\common\utility;

#namespace namespace_27d28dc1345f6289;

function private autoexec init() {
  utility::registersharedfunc(#"zombie", #"bloatzombie", &function_2cd238f58ce9245b);
  utility::registersharedfunc(#"zombie", #"hash_c4551fbc625eab56", &function_283d2dbdc4ac8f96);
}

function function_2cd238f58ce9245b(duration, attacker) {
  assert(isDefined(duration));

  if(!isalive(self)) {
    return;
  }

  var_caa67496e8434636 = self findoverridearchetype("animscript");

  if(isDefined(var_caa67496e8434636) && var_caa67496e8434636 != self getbasearchetype()) {
    return;
  }

  if(!isDefined(self.asmname)) {
    return;
  }

  if(!self asmhasstate(self.asmname, "bloat_in")) {
    return;
  }

  if(self.disallow_bloat) {
    return;
  }

  if(namespace_20f61628c2a5aebc::function_80e29e81af8dfa24()) {
    thread function_caa523468e74fe2d(duration, attacker);
    return;
  }

  function_6e765a589d1d4692(duration);
}

function function_515d0ff3aa6cc5d2() {
  return gettime() < self.bloat_end_time;
}

function function_283d2dbdc4ac8f96() {
  self.bloat_end_time = undefined;
  self function_786bb6aa1b76c7ee("bloat_end_time", 0);
}

function private function_caa523468e74fe2d(duration, attacker) {
  self endon(#"death");
  var_dbc7bd1946222dea = 8;

  if(isDefined(attacker)) {
    var_3b47613711457bbd = self.origin - attacker.origin;
  }

  namespace_20f61628c2a5aebc::function_1103fe44822e8b55(var_3b47613711457bbd);
  utility::waittill_notify_or_timeout("cannonball_end", var_dbc7bd1946222dea);
  function_6e765a589d1d4692(duration);
}

function private function_6e765a589d1d4692(duration) {
  end_time = gettime() + int(duration * 1000);

  if(self.bloat_end_time > end_time) {
    return;
  }

  self.bloat_end_time = end_time;
  self function_786bb6aa1b76c7ee("bloat_end_time", end_time);
  asm::function_7256f5ba459c840b("bloat_in");
}