/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_17aac58f7828f476.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_ce77b5e0fc016a5a;

function function_71ce452e0d02483e() {
  utility::registersharedfunc(#"zombie", #"hash_e27e55920dabe660", &function_c0f17eb03e09d5ef);
}

function function_c0f17eb03e09d5ef(var_449ba344aff6c119) {
  if(level.var_9209eecc9aff21ad) {
    return;
  }

  assert(isDefined(var_449ba344aff6c119), "<dev string:x24>");

  if(!isDefined(var_449ba344aff6c119)) {
    return;
  }

  if(isDefined(var_449ba344aff6c119)) {
    roundnumber = var_449ba344aff6c119;
  }

  if(!isDefined(self.var_d6894f01a36b4ff3.damagescriptbundle)) {
    return;
  }

  scriptbundle_name = self.var_d6894f01a36b4ff3.damagescriptbundle;
  scriptbundle_name = function_80df64beed5df7f9(scriptbundle_name);

  if(!isDefined(level.var_13f7808e79c01d7a)) {
    level.var_13f7808e79c01d7a = [];
  }

  if(!isDefined(level.var_13f7808e79c01d7a[scriptbundle_name])) {
    var_5ed526f8bdb9d71c = getscriptbundle("damagescalinground:" + scriptbundle_name);

    if(!isDefined(var_5ed526f8bdb9d71c)) {
      assert("<dev string:x61>" + (self.subclass ?? "<dev string:x8b>"));
      return;
    }

    level.var_13f7808e79c01d7a[scriptbundle_name] = var_5ed526f8bdb9d71c;
  } else {
    var_5ed526f8bdb9d71c = level.var_13f7808e79c01d7a[scriptbundle_name];
  }

  assert(isDefined(var_5ed526f8bdb9d71c));
  self.var_98dbd659d6ef0838 = function_e2a981fe3732a93b(var_5ed526f8bdb9d71c.meleedamagescaling, roundnumber);

  if(var_5ed526f8bdb9d71c.var_897c9e5b20825119 && var_449ba344aff6c119 >= var_5ed526f8bdb9d71c.var_897c9e5b20825119) {
    self.var_f1cb4f6133640cfe = 1;
  }

  if(isDefined(self.var_c542902f7936ac8e) && isDefined(self.var_98dbd659d6ef0838)) {
    self.var_6c41e8e873b7594e = int(ceil(self.var_c542902f7936ac8e * self.var_98dbd659d6ef0838));

    if(var_5ed526f8bdb9d71c.var_7977644af14eab4e) {
      self.var_6c41e8e873b7594e = minint(self.var_6c41e8e873b7594e, var_5ed526f8bdb9d71c.maxdamagecap);
    }
  }

  self.var_ced508e717e4c5d7 = function_e2a981fe3732a93b(var_5ed526f8bdb9d71c.rangeddamagescaling, roundnumber);

  if(isDefined(self.grenadeweapon) && isDefined(self.var_ced508e717e4c5d7)) {
    self.var_ed7e32b499cce4e0 = int(ceil(self.grenadeweapon getmaxdamage(0) * self.var_ced508e717e4c5d7));

    if(var_5ed526f8bdb9d71c.var_7977644af14eab4e) {
      self.var_ed7e32b499cce4e0 = minint(self.var_ed7e32b499cce4e0, var_5ed526f8bdb9d71c.maxdamagecap);
    }
  }

  self.var_93faf1550d1de9be = function_e2a981fe3732a93b(var_5ed526f8bdb9d71c.leapdamagescaling, roundnumber);

  if(isDefined(self._blackboard.leapattackdamage)) {
    self._blackboard.leapattackdamage = int(ceil(self.var_d6894f01a36b4ff3.leapattackdamage * self.var_93faf1550d1de9be));

    if(var_5ed526f8bdb9d71c.var_7977644af14eab4e) {
      self._blackboard.leapattackdamage = minint(int(self._blackboard.leapattackdamage), var_5ed526f8bdb9d71c.maxdamagecap);
    }
  }

  self.var_a3e72f2b6e328966 = function_e2a981fe3732a93b(var_5ed526f8bdb9d71c.var_c32fbcf250ee2283, roundnumber);
  self.var_7977644af14eab4e = var_5ed526f8bdb9d71c.var_7977644af14eab4e;
  self.maxdamagecap = var_5ed526f8bdb9d71c.maxdamagecap;

  foreach(var_6f6f8178cb8841e4 in var_5ed526f8bdb9d71c.customdamagescaling ?? []) {
    if(!isDefined(self.var_fe048a2106d8ef00)) {
      self.var_fe048a2106d8ef00 = [];
    }

    self.var_fe048a2106d8ef00[var_6f6f8178cb8841e4.damagename] = function_e2a981fe3732a93b(var_6f6f8178cb8841e4.damagescaling, roundnumber);
  }

  self.var_577dec43cf1caedf = function_98183e142462be83(var_5ed526f8bdb9d71c.var_c67d81698c5d806c, roundnumber);
}

function private function_e2a981fe3732a93b(var_bf1e76ae5ec967e1, round_num) {
  if(var_bf1e76ae5ec967e1.size > 0) {
    var_78a63f139cf07707 = undefined;

    for(i = var_bf1e76ae5ec967e1.size - 1; i >= 0; i--) {
      if(var_bf1e76ae5ec967e1[i].startround >= var_78a63f139cf07707) {
        assert("<dev string:x8c>" + (self.subclass ?? "<dev string:x8b>"));
        return 1;
      }

      if(round_num >= var_bf1e76ae5ec967e1[i].startround) {
        return var_bf1e76ae5ec967e1[i].damagemultiplier;
      }

      var_78a63f139cf07707 = var_bf1e76ae5ec967e1[i].startround;
    }
  }

  return 1;
}

function private function_98183e142462be83(var_2207768945e988a0, round_num) {
  if(var_2207768945e988a0.size > 0) {
    var_78a63f139cf07707 = undefined;

    for(i = var_2207768945e988a0.size - 1; i >= 0; i--) {
      if(var_2207768945e988a0[i].startround >= var_78a63f139cf07707) {
        assert("<dev string:x8c>" + (self.subclass ?? "<dev string:x8b>"));
        return 1;
      }

      if(round_num >= var_2207768945e988a0[i].startround) {
        return var_2207768945e988a0[i].maxattackers;
      }

      var_78a63f139cf07707 = var_2207768945e988a0[i].startround;
    }
  }

  return 1;
}

function private function_80df64beed5df7f9(scriptbundle) {
  var_8d983a6167fdc6d6 = scriptbundle;

  foreach(var_e532929f86acd0f3 in level.gametypebundle.var_e3501b33c18021fd ?? []) {
    if(var_e532929f86acd0f3.originaldamage === hashcat(%"damagescalinground:", scriptbundle)) {
      var_8d983a6167fdc6d6 = var_e532929f86acd0f3.newdamage;
    }
  }

  assert(var_8d983a6167fdc6d6, "<dev string:xdd>" + scriptbundle);
  return var_8d983a6167fdc6d6;
}