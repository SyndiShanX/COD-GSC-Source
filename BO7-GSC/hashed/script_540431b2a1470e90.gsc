/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_540431b2a1470e90.gsc
**********************************************/

#using script_359c9cda9983c8fc;
#using scripts\asm\asm;
#using scripts\common\utility;

#namespace namespace_7a57a365d91f07dc;

function function_d517660e6fe7222a(var_7e46bfe69c8b823d) {
  if(self.var_80527e900b54c4ec > gettime()) {
    self._blackboard.zombieunreachableisattacking = 0;
    return;
  }

  self.var_80527e900b54c4ec = gettime() + self.var_d6894f01a36b4ff3.var_7502a7ba1077f41a * 1000;
  thread function_ef51d4762cd59efe(var_7e46bfe69c8b823d);
}

function private function_ef51d4762cd59efe(var_7e46bfe69c8b823d) {
  self endon(#"death");
  self endon(#"terminate_ranged_attack");
  assert(!self._blackboard.var_99f794dc99944d15, "<dev string:x24>");
  assert(isDefined(self.var_d6894f01a36b4ff3.projectileattachtag), "<dev string:x5a>");
  thread function_dc7f82a94ca45948();

  if(!var_7e46bfe69c8b823d) {
    asm::function_7256f5ba459c840b("lava_toss_in");
    thread function_6f56bb1d7a6d6918();
  }

  thread function_2b8e2f68dbdc2171(var_7e46bfe69c8b823d);
  utility::waittill_any_timeout(9, "terminate_ranged_attack");
  self function_af99635258e79543(0);
  self function_a8fe8d86843b9cee(0);
}

function private function_2b8e2f68dbdc2171(var_7e46bfe69c8b823d) {
  self endon(#"death");
  self endon(#"terminate_ranged_attack");
  var_e8db7a4531b48b6c = self.grenadeweapon;

  if(!var_7e46bfe69c8b823d) {
    thread function_5aeb7d5d4a69fbe0();
    self waittill(#"hash_dc4f7b2b8bbf03e5");
  }

  thread function_60ba1debd9dafe56();
  anglediff = -1 * self.angles[1];
  upvec = anglestoup(self.angles);
  var_8b712f5809f82032 = self gettagorigin(self.var_d6894f01a36b4ff3.projectileattachtag) - self.origin;
  var_8b712f5809f82032 = rotatepointaroundvector(upvec, var_8b712f5809f82032, anglediff);

  if(var_7e46bfe69c8b823d) {
    var_86d905818ccab9a4 = 500;
    forwardvec = anglesToForward(self.angles);
    var_ab24915a2a3dfe74 = forwardvec * (var_86d905818ccab9a4 + var_86d905818ccab9a4 / 2);
    var_8a5c71a62cd54202 = self.origin + var_ab24915a2a3dfe74;
    var_eab1a0cb19041ba2 = function_9bcd3e26fb466409(var_8a5c71a62cd54202);
  } else {
    var_eab1a0cb19041ba2 = self function_d5e40e88a4ac1386(var_e8db7a4531b48b6c, self.var_fa7eeb66d3adba54, 0, 0, 0, 0, 0, var_8b712f5809f82032);
  }

  if(!isDefined(var_eab1a0cb19041ba2)) {
    return;
  }

  var_e2592283a0b0b72a = 0.15;

  if(self.var_75140e18c00d9bea > 1) {
    var_498f2c03e098a89d = getdvarint(@ "hash_685e011fd4073669", 0);

    startpos = self gettagorigin(self.var_d6894f01a36b4ff3.projectileattachtag);
    var_13f1098b1fe4f221 = 135;
    var_6e15bbf403e524c0 = 45;
    var_e0883dfbe537562 = 22.5;
    var_18b93264b332fbd8 = 3;
    var_5bc2b0fe745afeed = var_6e15bbf403e524c0;
    var_9da370c4066d7bab = var_18b93264b332fbd8;

    while(var_9da370c4066d7bab < self.var_75140e18c00d9bea && var_5bc2b0fe745afeed <= var_13f1098b1fe4f221) {
      var_9da370c4066d7bab += 2;
      var_5bc2b0fe745afeed += var_e0883dfbe537562;
    }

    var_f60c2f79e2e8cf74 = var_5bc2b0fe745afeed / (self.var_75140e18c00d9bea - 1);
    var_8c222ddb327ed902 = -1 * var_5bc2b0fe745afeed / 2;

    if(var_7e46bfe69c8b823d) {
      vectotarget = var_8a5c71a62cd54202 - startpos;
    } else {
      vectotarget = self.var_fa7eeb66d3adba54 getcentroid() - startpos;
    }

    var_98f94850a3fc6fcb = rotatepointaroundvector(upvec, vectotarget, var_8c222ddb327ed902);
    var_3345c1d37f86cce0 = rotatepointaroundvector(upvec, var_eab1a0cb19041ba2, var_8c222ddb327ed902);

    for(i = 0; i < self.var_75140e18c00d9bea; i++) {
      if(var_498f2c03e098a89d) {
        print3d(startpos + var_98f94850a3fc6fcb + (0, 0, 100), "<dev string:xb5>" + i + 1 + "<dev string:xc0>", (1, 0, 0), 1, 1, 500, 1);
        sphere(startpos + var_98f94850a3fc6fcb, 5, (1, 0, 0), 0, 500);
      }

      var_a3e08ae10e40f221 = vectortoangles(var_98f94850a3fc6fcb);
      var_b1d6b55ebe9b5978 = magicgrenademanual(var_e8db7a4531b48b6c, startpos, var_3345c1d37f86cce0, self.var_d6894f01a36b4ff3.var_f3ce124063bf11bf, self);
      var_b1d6b55ebe9b5978 thread namespace_e6756f0c82737c63::function_f7f5dd74398250bc(var_e2592283a0b0b72a);
      var_b1d6b55ebe9b5978.angles = var_a3e08ae10e40f221;
      var_b1d6b55ebe9b5978 utility::function_32b24db3127bff40("projectile", "aerial");
      var_b1d6b55ebe9b5978 thread namespace_e6756f0c82737c63::function_4205d8c2663ce650();
      thread namespace_e6756f0c82737c63::function_966d048b40987b44(var_b1d6b55ebe9b5978);
      var_98f94850a3fc6fcb = rotatepointaroundvector(upvec, var_98f94850a3fc6fcb, var_f60c2f79e2e8cf74);
      var_3345c1d37f86cce0 = rotatepointaroundvector(upvec, var_3345c1d37f86cce0, var_f60c2f79e2e8cf74);
      waitframe();
    }

    return;
  }

  startpos = self gettagorigin(self.var_d6894f01a36b4ff3.projectileattachtag);
  var_b1d6b55ebe9b5978 = magicgrenademanual(var_e8db7a4531b48b6c, startpos, var_eab1a0cb19041ba2, self.var_d6894f01a36b4ff3.var_f3ce124063bf11bf, self);

  if(var_7e46bfe69c8b823d) {
    var_b1d6b55ebe9b5978 thread namespace_e6756f0c82737c63::function_f7f5dd74398250bc(var_e2592283a0b0b72a);
  }

  var_b1d6b55ebe9b5978.angles = self gettagangles(self.var_d6894f01a36b4ff3.projectileattachtag);
  var_b1d6b55ebe9b5978 utility::function_32b24db3127bff40("projectile", "aerial");
  var_b1d6b55ebe9b5978 thread namespace_e6756f0c82737c63::function_4205d8c2663ce650();
  thread namespace_e6756f0c82737c63::function_966d048b40987b44(var_b1d6b55ebe9b5978);
}

function private function_9bcd3e26fb466409(targetpos) {
  var_812797baab56c22a = 30;
  gravity = getdvarfloat(@ "bg_gravity");
  var_78cf8bd7fad69e78 = self gettagorigin(self.var_d6894f01a36b4ff3.projectileattachtag);
  var_222d8c32cacafcfb = (var_78cf8bd7fad69e78[0], var_78cf8bd7fad69e78[1], targetpos[2]);
  var_6752203b2ff0e94b = targetpos - var_222d8c32cacafcfb;
  var_ffc359536ebac83b = length(var_6752203b2ff0e94b);
  var_6752203b2ff0e94b = vectorNormalize(var_6752203b2ff0e94b);
  var_11b18f1ac6dc624b = sqrt(2 * gravity * var_812797baab56c22a);
  var_76cfd46cb7c85258 = self.var_ec263f0a689ef1dd;
  var_640e280f2ed8fb1a = var_76cfd46cb7c85258 * var_6752203b2ff0e94b;
  var_640e280f2ed8fb1a = (var_640e280f2ed8fb1a[0], var_640e280f2ed8fb1a[1], var_11b18f1ac6dc624b);
  return var_640e280f2ed8fb1a;
}

function private function_6f56bb1d7a6d6918() {
  self endon(#"death");
  self endon(#"terminate_ranged_attack");
  var_f94e939c3b787136 = 0;
  var_8a612f9a6c69999b = 0;

  if(self._blackboard.zombieattractoristarget) {
    var_4ed4c245d1c63455 = vectortoangles(self._blackboard.var_6d49dcff94e39d6a - self.origin);
    var_f94e939c3b787136 = var_4ed4c245d1c63455[0];
    var_8a612f9a6c69999b = var_4ed4c245d1c63455[1];
  } else if(isDefined(self.enemy)) {
    var_2ccf8c2380f88709 = vectortoangles(self.enemy.origin - self gettagorigin(self.var_d6894f01a36b4ff3.projectileattachtag));
    var_f94e939c3b787136 = var_2ccf8c2380f88709[0];
    var_8a612f9a6c69999b = var_2ccf8c2380f88709[1];
  }

  var_cd797298853457f5 = getdvarint(@ "hash_cc1304b608d6c738", 0);
  self function_af99635258e79543(0);
  self function_a8fe8d86843b9cee(0);

  while(true) {
    if(isDefined(self.enemy)) {
      targetpitch = vectortopitch(self.enemy.origin - self gettagorigin(self.var_d6894f01a36b4ff3.projectileattachtag)) - var_f94e939c3b787136;
      targetpitch = angleclamp180(targetpitch);
      targetpitch = clamp(targetpitch, -45, 45);
      targetyaw = vectortoyaw(self.enemy.origin - self gettagorigin(self.var_d6894f01a36b4ff3.projectileattachtag)) - var_8a612f9a6c69999b;
      targetyaw = angleclamp180(targetyaw);
      targetyaw = clamp(targetyaw, -45, 45);
      self function_af99635258e79543(targetyaw);
      self function_a8fe8d86843b9cee(targetpitch);

      if(var_cd797298853457f5) {
        print3d(self.origin, "<dev string:xc9>" + targetyaw, (1, 0, 0), 1, 1, 1, 1);
        print3d(self.origin + (0, 0, -10), "<dev string:xd6>" + targetpitch, (1, 0, 0), 1, 1, 1, 1);
      }
    }

    waitframe();
  }
}

function private function_dc7f82a94ca45948() {
  msg = utility::waittill_any_return("terminate_ranged_attack", "death");

  if(msg == "terminate_ranged_attack") {
    self._blackboard.var_8f2dbb63d0d0a2bd = self getaiblackboarddynamic("lavaTossRange");
  }

  self.var_fa7eeb66d3adba54 = undefined;
}

function private function_5aeb7d5d4a69fbe0() {
  self endon(#"death");
  utility::function_32b24db3127bff40("lava_toss_charge", "mouth");
  wait 2;

  if(isDefined(self)) {
    utility::function_32b24db3127bff40("lava_toss_charge", "off");
  }
}

function private function_60ba1debd9dafe56() {
  self endon(#"death");
  utility::function_32b24db3127bff40("lava_toss_spit", "mouth");
  wait 2;

  if(isDefined(self)) {
    utility::function_32b24db3127bff40("lava_toss_spit", "off");
  }
}