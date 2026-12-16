/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6be5b69fb724fc48.gsc
**********************************************/

#using scripts\asm\asm;
#using scripts\common\math;
#using scripts\common\utility;

#namespace namespace_4e91c4ed2c0457c1;

function function_8b1372bc3a2d158e() {
  if(isPlayer(self.var_acf8b972ccf4d256)) {
    if(self.var_acf8b972ccf4d256 function_ea1c30d42bd9c659() > self._blackboard.var_d751dec818290f98) {
      self._blackboard.zombieunreachableisattacking = 0;
      return;
    }
  }

  if(self.ranged_attack_cooldown > gettime()) {
    self._blackboard.zombieunreachableisattacking = 0;
    return;
  }

  self.ranged_attack_cooldown = gettime() + self.var_d6894f01a36b4ff3.var_7502a7ba1077f41a * 1000;
  thread function_dcc5da0a71e5459e();
}

function private function_dcc5da0a71e5459e() {
  self endon(#"death");
  self endon(#"terminate_ranged_attack");
  thread function_30a6d2141f3a1af1();

  if(!self._blackboard.var_99f794dc99944d15) {
    self.var_2d05cec9d090a0b0 = "j_tongue_01";

    if(self.var_d6894f01a36b4ff3.var_4d1ea9cb46a12ea6.size > 0) {
      self.var_d75eaefe66066143 = utility::array_random(self.var_d6894f01a36b4ff3.var_4d1ea9cb46a12ea6).modelname;
    }

    asm::function_7256f5ba459c840b("ranged_attack_in");
    thread function_bf22d281c4651259();
  }
}

function private function_1f3d815e1511f7e(target) {
  var_812797baab56c22a = 30;
  gravity = getdvarfloat(@ "bg_gravity");
  targetpos = target getEye();

  if(self.var_d6894f01a36b4ff3.var_8913bd01ec94af39 > 0) {
    var_28923e9872f276ec = target getentityvelocity() * self.var_d6894f01a36b4ff3.var_8913bd01ec94af39;
    targetpos += var_28923e9872f276ec;
  }

  var_78cf8bd7fad69e78 = self gettagorigin(self.var_2d05cec9d090a0b0);
  var_222d8c32cacafcfb = (var_78cf8bd7fad69e78[0], var_78cf8bd7fad69e78[1], targetpos[2]);
  var_6752203b2ff0e94b = targetpos - var_222d8c32cacafcfb;
  var_ffc359536ebac83b = length(var_6752203b2ff0e94b);
  var_6752203b2ff0e94b = vectorNormalize(var_6752203b2ff0e94b);
  var_11b18f1ac6dc624b = sqrt(2 * gravity * var_812797baab56c22a);
  a = -0.5 * gravity;
  b = var_11b18f1ac6dc624b;
  c = abs(var_222d8c32cacafcfb[2]);
  totaltime = (-1 * b - sqrt(squared(b) - 4 * a * c)) / 2 * a;
  var_76cfd46cb7c85258 = var_ffc359536ebac83b / totaltime;
  var_640e280f2ed8fb1a = var_76cfd46cb7c85258 * var_6752203b2ff0e94b;
  var_640e280f2ed8fb1a = (var_640e280f2ed8fb1a[0], var_640e280f2ed8fb1a[1], var_11b18f1ac6dc624b);
  var_a3bbd36f4b1eda42 = asin(sqrt(2 * gravity * var_812797baab56c22a) / length(var_640e280f2ed8fb1a));
  var_3d21eec29b566ffb = (0, 0, 1);
  upvec = anglestoup(self.angles);
  var_7e2c68e6fea83977 = vectordot(var_3d21eec29b566ffb, upvec);
  var_efc51695da7c705a = math::lerp_fraction(-1, 1, var_7e2c68e6fea83977);
  var_2821d2f6651c0c99 = math::lerp(var_a3bbd36f4b1eda42, 0, var_efc51695da7c705a);
  rightvec = vectorcross(var_3d21eec29b566ffb, var_640e280f2ed8fb1a);
  var_d7c9f45bbf49fb0c = rotatepointaroundvector(rightvec, var_640e280f2ed8fb1a, var_2821d2f6651c0c99);
  var_df0f11e015169fc8 = var_a3bbd36f4b1eda42 - var_2821d2f6651c0c99;
  starty = abs(var_78cf8bd7fad69e78[2] - targetpos[2]);
  finalx = var_ffc359536ebac83b;
  var_11b1911ac6dc66b1 = cos(var_df0f11e015169fc8);
  var_11b1901ac6dc647e = sin(var_df0f11e015169fc8);
  var_a06164b678e6037c = finalx / var_11b1911ac6dc66b1;
  var_e6280acbe849753f = 0.5 * gravity * squared(var_a06164b678e6037c);
  var_40f43dc4dc9f17d = starty + var_11b1901ac6dc647e * var_a06164b678e6037c;
  var_277034f3b7575612 = sqrt(var_e6280acbe849753f / var_40f43dc4dc9f17d);
  var_d7c9f45bbf49fb0c = var_277034f3b7575612 * vectorNormalize(var_d7c9f45bbf49fb0c);
  return var_d7c9f45bbf49fb0c;
}

function private function_bf22d281c4651259() {
  self endon(#"death");
  self endon(#"terminate_ranged_attack");
  thread function_19c8fffa6488eee6();
  var_da8ce9c001994883 = self.grenadeweapon ?? "t10_zombie_ranged_attack_mp";
  self waittill(#"launch_grenade_start");
  thread function_69a99a13682073c9();
  start_pos = self gettagorigin(self.var_2d05cec9d090a0b0);

  if(self._blackboard.onTheWall && self._blackboard.var_697a504d7c395146 && isDefined(self.var_acf8b972ccf4d256)) {
    var_267d01d2be2d145 = function_1f3d815e1511f7e(self.var_acf8b972ccf4d256);
  } else {
    var_267d01d2be2d145 = self function_d5e40e88a4ac1386(var_da8ce9c001994883, self.var_acf8b972ccf4d256, 0, 0);

    if(!isDefined(var_267d01d2be2d145)) {
      var_267d01d2be2d145 = self._blackboard.var_c894b0896ac6f7d;
    }
  }

  if(!isDefined(var_267d01d2be2d145)) {
    return;
  }

  grenade = magicgrenademanual(var_da8ce9c001994883, start_pos, var_267d01d2be2d145, self.var_d6894f01a36b4ff3.var_f3ce124063bf11bf, self);
  grenade.angles = self gettagangles(self.var_2d05cec9d090a0b0);

  if(isDefined(self.var_d75eaefe66066143)) {
    grenade setModel(self.var_d75eaefe66066143);
  }

  grenade utility::function_32b24db3127bff40("spit", "aerial");
  grenade thread function_1b4c5f8abd5f46a7();
  grenade thread function_5919705635a6b51();
}

function private function_1b4c5f8abd5f46a7() {
  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");
  rightvec = anglestoright(self.angles);
  self waittill(#"explode", origin, var_4cd1a139c1b0c2b7);
  normal = isvector(var_4cd1a139c1b0c2b7) ? var_4cd1a139c1b0c2b7 : undefined;
  forward = undefined;

  if(isDefined(normal)) {
    forward = vectorcross(normal, rightvec);
  }

  var_62e858c45bbf3f11 = utility::getfx("vermin_ranged_attack_impact_fx");

  if(var_62e858c45bbf3f11) {
    playFX(var_62e858c45bbf3f11, origin, forward, normal);
  }
}

function private function_5919705635a6b51() {
  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");
  self waittill(#"projectile_impact_player", hitent);
  var_62e858c45bbf3f11 = utility::getfx("vermin_ranged_attack_screen_fx");

  if(isPlayer(hitent) && var_62e858c45bbf3f11) {
    playfxontagforclients(var_62e858c45bbf3f11, hitent, "j_head", hitent);
  }
}

function private delay_endon(string) {
  self waittill(string);
  waitframe();
  self notify("delay_" + string);
}

function private function_30a6d2141f3a1af1() {
  var_e1b150b361aa0993 = self.var_acf8b972ccf4d256;

  if(isPlayer(var_e1b150b361aa0993)) {
    var_e1b150b361aa0993 function_884711fc94b10261();
  }

  utility::waittill_any("terminate_ranged_attack", "death");

  if(isDefined(self)) {
    self.var_2d05cec9d090a0b0 = undefined;
  }

  if(isPlayer(var_e1b150b361aa0993)) {
    var_e1b150b361aa0993 function_88a6736ac53d2a25();
  }
}

function private function_19c8fffa6488eee6() {
  self endon(#"death");
  utility::function_32b24db3127bff40("spit_charge", "mouth");
  wait 0.5;

  if(isDefined(self)) {
    utility::function_32b24db3127bff40("spit_charge", "off");
  }
}

function private function_69a99a13682073c9() {
  self endon(#"death");
  utility::function_32b24db3127bff40("spit", "mouth");
  wait 0.5;

  if(isDefined(self)) {
    utility::function_32b24db3127bff40("spit", "off");
  }
}

function function_d6522b553acab81d() {
  self endon(#"death");

  while(true) {
    self waittill(#"ranged_attack_enemy_start");
    thread function_6f56bb1d7a6d6918();
  }
}

function function_6f56bb1d7a6d6918() {
  self endon(#"death");
  var_3f52a66d2d494317 = getdvarint(@ "hash_1c37705df11066d9", 0);
  var_78e4b20bb434aa = 10;
  self function_af99635258e79543(0);
  self function_a8fe8d86843b9cee(0);

  while(true) {
    if(isDefined(self.enemy)) {
      targetpitch = function_e56cc8e53fd77526();
      targetpitch = angleclamp180(targetpitch);
      targetpitch = clamp(targetpitch, -45, 45);

      if(self._blackboard.onTheWall || abs(targetpitch) > var_78e4b20bb434aa) {
        targetyaw = 0;
      } else {
        targetpitch = 0;
        targetyaw = function_fb886bf979a6a84b();
        targetyaw = angleclamp180(targetyaw);
        targetyaw = clamp(targetyaw, -45, 45);
      }

      self function_af99635258e79543(targetyaw);
      self function_a8fe8d86843b9cee(targetpitch);

      if(var_3f52a66d2d494317) {
        print3d(self.origin, "<dev string:x24>" + targetyaw, (1, 0, 0), 1, 1, 1, 1);
        print3d(self.origin + (0, 0, -10), "<dev string:x31>" + targetpitch, (1, 0, 0), 1, 1, 1, 1);
      }
    }

    waitframe();
  }
}

function function_fb886bf979a6a84b() {
  upvec = anglestoup(self.angles);
  vectotarget = self.enemy.origin - self.origin;
  var_2980533cea87923a = vectordot(upvec, vectotarget) * upvec;
  var_84bff92eec7e3b12 = vectotarget - var_2980533cea87923a;
  forwardvec = anglesToForward(self.angles);
  var_8fc3c4bd3fa742 = clamp(vectordot(forwardvec, vectorNormalize(var_84bff92eec7e3b12)), -1, 1);
  var_5d0fd8e48892c9e7 = acos(var_8fc3c4bd3fa742);
  rightvec = anglestoright(self.angles);
  var_569daf9ae68807c9 = vectorNormalize(vectotarget);

  if(vectordot(rightvec, var_569daf9ae68807c9) < 0) {
    var_5d0fd8e48892c9e7 = -1 * var_5d0fd8e48892c9e7;
  }

  return var_5d0fd8e48892c9e7;
}

function function_e56cc8e53fd77526() {
  rightvec = anglestoright(self.angles);
  vectotarget = self.enemy.origin - self.origin;
  var_2980533cea87923a = vectordot(rightvec, vectotarget) * rightvec;
  var_84bff92eec7e3b12 = vectotarget - var_2980533cea87923a;
  forwardvec = anglesToForward(self.angles);
  var_ba0f5f467ac792bd = clamp(vectordot(forwardvec, vectorNormalize(var_84bff92eec7e3b12)), -1, 1);
  var_df877174f816e91c = acos(var_ba0f5f467ac792bd);
  upvec = anglestoup(self.angles);
  var_569daf9ae68807c9 = vectorNormalize(vectotarget);

  if(vectordot(upvec, var_569daf9ae68807c9) < 0) {
    var_df877174f816e91c = -1 * var_df877174f816e91c;
  }

  return var_df877174f816e91c;
}