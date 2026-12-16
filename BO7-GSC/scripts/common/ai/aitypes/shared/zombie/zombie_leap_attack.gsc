/**************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\shared\zombie\zombie_leap_attack.gsc
**************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using script_5fbb037f63a7a8a1;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_f0563419ebc8af00;

function function_a546b564e51125f() {
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_700076fbcf0ce6de);

  function_f5c6708e9d1771d6();
}

function function_6d2fd2ce4f250de7(var_efcd7b34b543c7e7, var_18be6ba5f7e8ffb6) {
  if(var_efcd7b34b543c7e7) {
    function_eafb6625dd7cdf2e();
  } else {
    function_a10b3f1036dd7569(var_18be6ba5f7e8ffb6);
  }

  thread function_864c4059e1084127();

  if(self.var_247a4fb59046e586 > 0 || self._blackboard.leapattackdamage > 0) {
    if(self.var_3dbe6d460bc26c63 > 0) {
      thread function_de00235cdd22510a();
    } else {
      thread function_d6d0333332d95337();
    }
  }

  thread function_81d908e1f14112a5();
}

function function_a10b3f1036dd7569(var_18be6ba5f7e8ffb6) {
  self._blackboard.var_6716e5e0ff1e7a3d = 1;

  if(!var_18be6ba5f7e8ffb6) {
    self._blackboard.var_576df40752e47aac = gettime() + randomfloat(self._blackboard.var_61e56d196f8dacad);
    return;
  }

  self._blackboard.var_576df40752e47aac = gettime() + 1;
}

function function_eafb6625dd7cdf2e() {
  self._blackboard.var_6716e5e0ff1e7a3d = 0;
}

function function_f5c158d473a1ee80() {
  return istrue(self._blackboard.var_6716e5e0ff1e7a3d);
}

function function_ca93a70756d80278() {
  return istrue(self._blackboard.var_3a44698105717632);
}

function function_ce26f025818b5726(time) {
  assert(time >= 0, "<dev string:x24>");
  self._blackboard.var_61e56d196f8dacad = time;
}

function function_db7ab530c479b3c1() {
  assert(isDefined(self._blackboard.var_7a0ed1d8a025653), "<dev string:x65>" + self.subclass + "<dev string:xab>");
  return self._blackboard.var_7a0ed1d8a025653;
}

function function_ff06e192a26019b5(var_7734780573e19e93) {
  assert(isDefined(self._blackboard.var_7a0ed1d8a025653), "<dev string:x65>" + self.subclass + "<dev string:xab>");
  assert(var_7734780573e19e93 <= self._blackboard.var_6dc50e9edbfedf79, "<dev string:xad>");
  self._blackboard.var_7a0ed1d8a025653 = var_7734780573e19e93;
}

function function_d8ca27ff4803fdcb() {
  assert(isDefined(self._blackboard.var_6dc50e9edbfedf79), "<dev string:x65>" + self.subclass + "<dev string:xab>");
  return self._blackboard.var_6dc50e9edbfedf79;
}

function function_3f0c524db0f497b7(var_7734780573e19e93) {
  assert(isDefined(self._blackboard.var_6dc50e9edbfedf79), "<dev string:x65>" + self.subclass + "<dev string:xab>");
  assert(var_7734780573e19e93 >= self._blackboard.var_7a0ed1d8a025653, "<dev string:x108>");
  self._blackboard.var_6dc50e9edbfedf79 = var_7734780573e19e93;
}

function function_99a2503730ce0fab() {
  assert(isDefined(self._blackboard.var_da4bba45ef78c861), "<dev string:x65>" + self.subclass + "<dev string:xab>");
  return self._blackboard.var_da4bba45ef78c861;
}

function function_7916ffd3fae5d8f(maxheight) {
  assert(isDefined(self._blackboard.var_da4bba45ef78c861), "<dev string:x65>" + self.subclass + "<dev string:xab>");
  self._blackboard.var_da4bba45ef78c861 = maxheight;
}

function function_d97369f8e1058591(var_469ee4a0a9d96233) {
  assert(isDefined(self._blackboard.var_ed8e43492e9992f3), "<dev string:x65>" + self.subclass + "<dev string:xab>");
  self._blackboard.var_ed8e43492e9992f3 = var_469ee4a0a9d96233;
}

function function_f9611cd97d32dae7(var_469ee4a0a9d96233) {
  assert(isDefined(self._blackboard.var_93c0b68a5d2543c5), "<dev string:x65>" + self.subclass + "<dev string:xab>");
  self._blackboard.var_93c0b68a5d2543c5 = var_469ee4a0a9d96233;
}

function function_7f43d0ce9021739c(var_3782b3c91d2ae407) {
  assert(isDefined(self._blackboard.var_ed8e43492e9992f3) && isDefined(self._blackboard.var_93c0b68a5d2543c5), "<dev string:x65>" + self.subclass + "<dev string:xab>");
  self._blackboard.var_ed8e43492e9992f3 *= var_3782b3c91d2ae407;
  self._blackboard.var_93c0b68a5d2543c5 *= var_3782b3c91d2ae407;
}

function function_5ac41a292cbb4e8a() {
  assert(isDefined(self._blackboard.var_f1f95501251c9a40), "<dev string:x65>" + self.subclass + "<dev string:xab>");
  return self._blackboard.var_f1f95501251c9a40;
}

function function_13586f09be6e9c76(var_fa7a00aff527b762) {
  assert(isDefined(self._blackboard.var_f1f95501251c9a40), "<dev string:x65>" + self.subclass + "<dev string:xab>");
  assert(var_fa7a00aff527b762 > 0 && var_fa7a00aff527b762 <= 1, "<dev string:x161>");
  self._blackboard.var_f1f95501251c9a40 = var_fa7a00aff527b762;
}

function function_331d7563c8450df2(var_e5070b52534334ac) {
  assert(var_e5070b52534334ac >= 0, "<dev string:x1b5>");
  self.var_247a4fb59046e586 = var_e5070b52534334ac;
}

function function_a15391bc3465623d(offset) {
  assert(isvector(offset), "<dev string:x1f6>");
  self._blackboard.var_ccde537d03078e02 = offset;
}

function private function_4f5d913c82626f7() {
  namespace_b82486f9cd0a65e8::function_cc6b10a6c37c57e5();
}

function private function_864c4059e1084127() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_ae62ee347dfb1207");
    function_4f5d913c82626f7();
  }
}

function private function_d6d0333332d95337() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_64eeab5b18185b0d", var_334102027623dfa0);

    if(!isent(var_334102027623dfa0) && isint(var_334102027623dfa0)) {
      hitent = getentbynum(var_334102027623dfa0);
    } else {
      hitent = var_334102027623dfa0;
    }

    if(isDefined(hitent)) {
      function_1a633c01d0e06025(hitent);
      params = spawnStruct();
      params.var_c146e72268eb8492 = hitent;
      callback::callback("on_zombie_leap_hit", params);
    }
  }
}

function private function_de00235cdd22510a() {
  self endon(#"death");

  while(true) {
    self waittill(#"leap_landed");
    var_fad35960c050269b = getplayersandaiarrayinradius(self.origin, self.var_3dbe6d460bc26c63);

    foreach(var_90ec0886f9ccf215 in var_fad35960c050269b) {
      function_1a633c01d0e06025(var_90ec0886f9ccf215);
    }
  }
}

function private function_1a633c01d0e06025(hitent) {
  if(hitent != self && isalive(hitent)) {
    if(self.var_247a4fb59046e586 > 0) {
      var_efa6dfbf34dd731c = squared(self.var_1920d78ea78d0db2);

      if(isPlayer(hitent) && distancesquared(hitent.origin, self._blackboard.var_497e751941b50bed) > var_efa6dfbf34dd731c) {
        hitent function_aff9e3318887c1fb(self.origin, self.var_247a4fb59046e586);
      } else if(!isPlayer(hitent) && (!isDefined(hitent.aicategory) || hitent.aicategory == "normal") && !hitent zombie_knockdown::function_6fc167d4a3590991(self.origin, self.var_247a4fb59046e586)) {
        var_42151c09e4f16eaa = self getboundshalfsize();
        var_2f19b3a62062955e = var_42151c09e4f16eaa[0] * 2;
        var_8535ca435320a891 = anglestoright(self.angles);
        var_b728533d53ff6b4e = vectorNormalize(hitent.origin - self.origin);

        if(vectordot(var_8535ca435320a891, var_b728533d53ff6b4e) > 0) {
          var_392ef430e0dd7965 = var_2f19b3a62062955e * var_8535ca435320a891;
        } else {
          var_392ef430e0dd7965 = var_2f19b3a62062955e * anglestoleft(self.angles);
        }

        var_812a67b1f920cec7 = getclosestpointonnavmesh(hitent.origin + var_392ef430e0dd7965, self);

        if(isDefined(var_812a67b1f920cec7) && (isai(hitent) || isbot(hitent))) {
          hitent thread function_98658978275ee5c0(var_812a67b1f920cec7);
        } else {
          hitent kill();
        }
      }
    }

    if(self._blackboard.leapattackdamage > 0) {
      hitent dodamage(self._blackboard.leapattackdamage, self.origin, self, self, "MOD_MELEE", undefined, "torso_upper");
    }

    if(self.var_7e762b2e75eb4a4c > 0 && isPlayer(hitent)) {
      hitent playRumbleOnEntity(self.var_7e762b2e75eb4a4c >= 0.5 ? "heavy_1s" : "light_1s");

      if(self.var_3dbe6d460bc26c63 > 0) {
        hitent earthquakeforplayer(self.var_7e762b2e75eb4a4c, min(self.var_7e762b2e75eb4a4c * 2, 1), self.origin, self.var_3dbe6d460bc26c63);
        return;
      }

      hitent earthquakeforplayer(self.var_7e762b2e75eb4a4c, min(self.var_7e762b2e75eb4a4c * 2, 1), hitent.origin, 100);
    }
  }
}

function private function_aff9e3318887c1fb(var_43068cedef588bd3, var_e5070b52534334ac) {
  var_2d838cc7415cda8a = vectornormalize2(self.origin - var_43068cedef588bd3);
  var_263bcffe260f91d1 = vectorcross(var_2d838cc7415cda8a, (0, 0, 1));
  var_8d61ce41875913ea = 50;
  var_d0d8606540539517 = getdvarfloat(@ "hash_21bfc2f5f654ff20", var_8d61ce41875913ea);
  var_4b13a178eaef6ee7 = getdvarfloat(@ "hash_63a5c8451997935d", var_e5070b52534334ac);
  var_a42fc8397e352638 = rotatepointaroundvector(var_263bcffe260f91d1, var_2d838cc7415cda8a, var_d0d8606540539517);
  self knockback(var_a42fc8397e352638, var_4b13a178eaef6ee7, 1);
}

function private function_98658978275ee5c0(finalpoint) {
  self endon(#"death");
  startingpoint = self.origin;
  lerpfrac = 0;

  while(lerpfrac <= 1) {
    var_8ab9bf8b9d5d968a = vectorlerp(startingpoint, finalpoint, lerpfrac);
    self forceteleport(var_8ab9bf8b9d5d968a, self.angles);
    lerpfrac += 0.05;
  }
}

function private function_81d908e1f14112a5() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_242827e6835fdae5");
    assert("<dev string:x223>");

    if(isDefined(self._blackboard.var_ec5d8f5eef26aba4)) {
      var_83e027be2fd8016d = getclosestpointonnavmesh(self._blackboard.var_497e751941b50bed, self);
    } else {
      var_83e027be2fd8016d = getclosestpointonnavmesh(self._blackboard.var_87e845ae407b82c2, self);
    }

    self forceteleport(var_83e027be2fd8016d, self.angles, 10, 1);
  }
}

function private function_700076fbcf0ce6de(params) {
  if(function_ca93a70756d80278()) {
    if(self.noragdoll || self.script_noragdoll) {
      self.forceannihilate = 1;
      return;
    }

    self.forceragdollimmediate = 1;
    self.ragdoll_damagelocation_none = "torso_upper";
  }
}

function function_f5c6708e9d1771d6() {
  devgui::function_9082edeb5db93280("<dev string:x284>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2a1>", "<dev string:x2cc>", &function_a2dceb872fb4143e, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_a2dceb872fb4143e() {
  zombies = getaispeciesarray("<dev string:x2df>", "<dev string:x2e3>");
  var_88f817d755d2b49c = utility::get_array_of_closest(level.players[0].origin, zombies)[0];

  while(true) {
    if(!isalive(var_88f817d755d2b49c)) {
      return;
    }

    target = var_88f817d755d2b49c.enemy;

    if(isDefined(target._blackboard.var_6716e5e0ff1e7a3d)) {
      target._blackboard.var_6716e5e0ff1e7a3d = !target._blackboard.var_6716e5e0ff1e7a3d;
    }

    waitframe();
  }
}

# /