/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\status_effects\effect_accumulate.gsc
***************************************************************/

#using scripts\common\callbacks;

#namespace namespace_b1b5190508c19386;

function function_40685dcb08461e57(type, var_3ff07e6eae94c01f, var_303968efeee35d49, var_da44a1b46cc4167c, var_c2360f247b85895d, var_2c24f5a4b1707e53) {
  if(!isDefined(self.var_215ad33f5a816e72)) {
    self.var_215ad33f5a816e72 = [];
  }

  if(!isDefined(self.var_215ad33f5a816e72[type])) {
    self.var_215ad33f5a816e72[type] = {};
  }

  var_993fdb0c8d5f906d = self.var_215ad33f5a816e72[type];
  var_993fdb0c8d5f906d.var_3ff07e6eae94c01f = var_3ff07e6eae94c01f;
  var_993fdb0c8d5f906d.var_303968efeee35d49 = var_303968efeee35d49;
  var_993fdb0c8d5f906d.var_da44a1b46cc4167c = var_da44a1b46cc4167c;
  var_993fdb0c8d5f906d.var_c2360f247b85895d = var_c2360f247b85895d;
  var_993fdb0c8d5f906d.var_2c24f5a4b1707e53 = var_2c24f5a4b1707e53;
}

function function_cf20746494aeaca8(type, threshold, var_d93cb4b6e3664c04, var_98f7f3ee0fbaae7d, var_63d8376fd5c18128) {
  if(!isDefined(self.var_215ad33f5a816e72)) {
    self.var_215ad33f5a816e72 = [];
  }

  if(!isDefined(self.var_215ad33f5a816e72[type])) {
    self.var_215ad33f5a816e72[type] = {};
  }

  var_993fdb0c8d5f906d = self.var_215ad33f5a816e72[type];
  var_993fdb0c8d5f906d.amount = 0;
  var_993fdb0c8d5f906d.threshold = threshold;
  var_993fdb0c8d5f906d.var_d93cb4b6e3664c04 = var_d93cb4b6e3664c04;
  var_993fdb0c8d5f906d.var_98f7f3ee0fbaae7d = var_98f7f3ee0fbaae7d;
  var_993fdb0c8d5f906d.var_63d8376fd5c18128 = var_63d8376fd5c18128;
  return var_993fdb0c8d5f906d;
}

function function_f6eb20ef6c541dc7(type) {
  return isDefined(self.var_215ad33f5a816e72[type]);
}

function accumulate(type, amount, einflictor, eattacker, meansofdeath, weaponobj) {
  assert(isDefined(self.var_215ad33f5a816e72[type]), "<dev string:x24>" + type + "<dev string:x38>");
  var_70a52c3829fee74b = self.var_215ad33f5a816e72[type];
  var_70a52c3829fee74b.amount += amount;

  if(var_70a52c3829fee74b.var_303968efeee35d49) {
    self thread[[var_70a52c3829fee74b.var_303968efeee35d49]](var_70a52c3829fee74b, eattacker, meansofdeath, weaponobj);
  }

  if(var_70a52c3829fee74b.amount >= var_70a52c3829fee74b.threshold) {
    var_70a52c3829fee74b.amount = 0;

    if(var_70a52c3829fee74b.var_3ff07e6eae94c01f) {
      self thread[[var_70a52c3829fee74b.var_3ff07e6eae94c01f]](var_70a52c3829fee74b, einflictor, eattacker, meansofdeath, weaponobj);
    }

    self notify(#"hash_af02a8499da1c3c0");
    params = spawnStruct();
    params.var_70a52c3829fee74b = var_70a52c3829fee74b;
    params.eattacker = eattacker;
    params.einflictor = einflictor;
    params.meansofdeath = meansofdeath;
    params.weaponobj = weaponobj;
    params.victim = self;
    level callback::callback(#"hash_3ced7872b9720907", params);
    return true;
  }

  thread function_bb0609e45d1c8760(var_70a52c3829fee74b);
  return false;
}

function private function_bb0609e45d1c8760(var_70a52c3829fee74b) {
  self notify(#"hash_d8fc4514b2cb89cc");
  self endon(#"hash_d8fc4514b2cb89cc");
  self endon(#"hash_af02a8499da1c3c0");
  self endon(#"death");

  if(var_70a52c3829fee74b.var_d93cb4b6e3664c04 < 0) {
    return;
  }

  wait var_70a52c3829fee74b.var_d93cb4b6e3664c04;
  childthread function_47567e409da2f26d(var_70a52c3829fee74b);
}

function private function_47567e409da2f26d(var_70a52c3829fee74b) {
  self notify(#"hash_2cc5c1a729049c62");
  self endon(#"hash_2cc5c1a729049c62");

  if(var_70a52c3829fee74b.var_da44a1b46cc4167c) {
    self thread[[var_70a52c3829fee74b.var_da44a1b46cc4167c]](var_70a52c3829fee74b);
  }

  while(var_70a52c3829fee74b.amount > 0) {
    wait var_70a52c3829fee74b.var_63d8376fd5c18128;

    if(var_70a52c3829fee74b.var_c2360f247b85895d) {
      self thread[[var_70a52c3829fee74b.var_c2360f247b85895d]](var_70a52c3829fee74b);
    }

    var_70a52c3829fee74b.amount = max(0, var_70a52c3829fee74b.amount - var_70a52c3829fee74b.var_98f7f3ee0fbaae7d);
  }

  if(var_70a52c3829fee74b.var_2c24f5a4b1707e53) {
    self thread[[var_70a52c3829fee74b.var_2c24f5a4b1707e53]](var_70a52c3829fee74b);
  }
}