/*************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\shared\zombie\zombie_cannonball.gsc
*************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_traverse.gsc;
#using scripts\asm\asm;
#using scripts\common\utility;

#namespace namespace_5ab1d264026f6371;

function private autoexec init() {
  utility::registersharedfunc(#"zombie", #"hash_a32c7957c01c1853", &function_24f16fda82b04529);
}

function function_24f16fda82b04529(var_2501b9aef17e35f9, var_e2f45c66284c56dc = 300, settings, var_4dd9c210b998e030 = "default") {
  if(!isalive(self) || !isai(self)) {
    return false;
  }

  if(self.var_d694ab1334cb3f7c || self.disallow_knockdown) {
    return false;
  }

  if(!(isDefined(var_2501b9aef17e35f9) && isDefined(var_e2f45c66284c56dc))) {
    return false;
  }

  var_caa67496e8434636 = self findoverridearchetype("animscript");

  if(isDefined(var_caa67496e8434636) && var_caa67496e8434636 != self getbasearchetype()) {
    return false;
  }

  if(zombie_traverse::is_traversing()) {
    return false;
  }

  if(!function_9c6cc815e69389cd()) {
    return false;
  }

  if(!isDefined(var_4dd9c210b998e030)) {
    var_4dd9c210b998e030 = "default";
  }

  self function_695b8e1b655c2796("cannonball", var_4dd9c210b998e030);
  var_1c53d6ae2e2dea78 = vectorNormalize(var_2501b9aef17e35f9) * var_e2f45c66284c56dc;
  default_settings = function_7675d8c512712a21();

  if(!isDefined(settings)) {
    settings = default_settings;
  }

  self._blackboard.var_b6a894e28098cb2c = var_1c53d6ae2e2dea78;
  self._blackboard.var_a78d00bc500c9142 = settings.var_9dc313d775c1e621 ?? default_settings.var_9dc313d775c1e621;
  self._blackboard.var_7f10cc358db1d109 = settings.var_56bf017a61a8b3f2 ?? default_settings.var_56bf017a61a8b3f2;
  self._blackboard.var_b11edfed122e3043 = settings.var_d80a0dd65faaf024 ?? default_settings.var_d80a0dd65faaf024;
  self._blackboard.var_b7e5685c3aeaa25a = settings.var_90390ae034d0dd6c ?? default_settings.var_90390ae034d0dd6c;

  if(isDefined(settings.ignore_ents)) {
    self function_f82a07bd6a453e48(settings.ignore_ents);
  }

  self animmode("noclip");
  asm::function_7256f5ba459c840b("cannonball_in");
  thread function_86c3df436d85b1f1(undefined, settings.var_c83cbcdc64328a4e);
  return true;
}

function function_7675d8c512712a21(var_9dc313d775c1e621, var_56bf017a61a8b3f2, var_d80a0dd65faaf024, var_90390ae034d0dd6c, ignore_ents, var_c83cbcdc64328a4e) {
  settings = spawnStruct();
  settings.var_9dc313d775c1e621 = var_9dc313d775c1e621 ?? 1;
  settings.var_56bf017a61a8b3f2 = var_56bf017a61a8b3f2 ?? 0;
  settings.var_d80a0dd65faaf024 = var_d80a0dd65faaf024 ?? 1;
  settings.var_90390ae034d0dd6c = var_90390ae034d0dd6c ?? 0;
  settings.var_c83cbcdc64328a4e = var_c83cbcdc64328a4e ?? 0;

  if(isDefined(ignore_ents)) {
    settings.ignore_ents = ignore_ents;
  }

  return settings;
}

function function_c47b4675a71d8167(func) {
  self.var_3818f64046b2a9e1 = func;
}

function function_1c712950cd43595f(func) {
  thread utility::thread_on_notify("hit_wall", func, self, self, ["cannonball_end"]);
}

function function_b687372e5c81209e(func) {
  thread utility::thread_on_notify("cannonball_end", func, self);
}

function function_aa1319badace3306() {
  return istrue(self._blackboard.var_5c6f406c1ffc2b5c);
}

function function_9c6cc815e69389cd() {
  return self asmhasstate(self.asmname, "cannonball_in");
}

function private function_86c3df436d85b1f1(func, var_c83cbcdc64328a4e) {
  self notify(#"hash_833e27d7333187b9");
  self endon(#"hash_833e27d7333187b9");
  self endon(#"death");
  self endon(#"cannonball_end");

  if(func) {
    self.var_3818f64046b2a9e1 = func;
  }

  self waittill(#"hash_996b4e70b9ebe3a2");
  msg = utility::waittill_any_return("cannonball_failsafe", "cannonball_end");

  if(msg == "cannonball_failsafe") {
    assert(msg + "<dev string:x24>");

    if(isDefined(self.var_3818f64046b2a9e1)) {
      [[self.var_3818f64046b2a9e1]]();
    } else {
      var_25346c448bb89a37 = getclosestpointonnavmesh(self.origin);
      self forceteleport(var_25346c448bb89a37, self.angles, 10, 1);
    }

    return;
  }

  if(msg == "cannonball_end" && var_c83cbcdc64328a4e != 0) {
    var_25346c448bb89a37 = getclosestpointonnavmesh(self.origin);

    if(distancesquared(self.origin, var_25346c448bb89a37) > squared(var_c83cbcdc64328a4e)) {
      self.var_b6fba264632f0984 = "cannonball_failsafe";
      self kill();
    }
  }
}