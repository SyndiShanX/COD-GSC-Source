/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_30a9571ffe15fb54.gsc
**********************************************/

#using scripts\common\ai\aitypes\zombie_loom_minion\zombie_loom_minion_web.gsc;
#using scripts\asm\asm;
#using scripts\common\utility;

#namespace namespace_67309db3d9145ae0;

function function_8b1372bc3a2d158e() {
  if(isPlayer(self.var_acf8b972ccf4d256)) {
    if(self.var_acf8b972ccf4d256 function_ea1c30d42bd9c659() > self._blackboard.var_d751dec818290f98) {
      self._blackboard.zombieunreachableisattacking = 0;
      return;
    }

    if(self.var_acf8b972ccf4d256 function_ab2359b30bdc3b6a("web_projectile") >= self getaiblackboarddynamic("web_projectile_max_target_count")) {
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
    self.var_2d05cec9d090a0b0 = self.var_d6894f01a36b4ff3.projectileattachtag ?? "j_tail_root";

    if(self.var_d6894f01a36b4ff3.var_4d1ea9cb46a12ea6.size > 0) {
      self.var_d75eaefe66066143 = utility::array_random(self.var_d6894f01a36b4ff3.var_4d1ea9cb46a12ea6).modelname;
    }

    asm::function_7256f5ba459c840b("ranged_attack_in");
    thread function_bf22d281c4651259();
  }
}

function private function_bf22d281c4651259() {
  self endon(#"death");
  self endon(#"terminate_ranged_attack");

  if(isPlayer(self.var_acf8b972ccf4d256)) {
    self.var_acf8b972ccf4d256 function_a58e1bd7ca9f6222("web_projectile");
    thread function_6577328944e469b5();
  }

  utility::function_32b24db3127bff40("spit_charge", "mouth");
  self waittill(#"launch_grenade_start");
  utility::function_32b24db3127bff40("spit_charge", "off");
  thread function_69a99a13682073c9();
  start_pos = self gettagorigin(self.var_2d05cec9d090a0b0);
  start_pos += (0, 0, 25);
  var_8e8fd07295c44b43 = coordtransformtranspose(start_pos, self.origin, self.angles);
  var_f17fb1da76fc57a9 = isent(self.var_acf8b972ccf4d256) ? self.var_acf8b972ccf4d256 : undefined;
  var_b72bd3384fc872f5 = self.grenadeweapon.var_4b34df4cbe697f89;
  var_267d01d2be2d145 = self function_d5e40e88a4ac1386(self.grenadeweapon, var_f17fb1da76fc57a9, 0, 0, self.var_d6894f01a36b4ff3.var_119fef101c0ce9fd, self.var_d6894f01a36b4ff3.var_aa57d9825605b34b, self.var_d6894f01a36b4ff3.var_5e7bfcf78c63144b, var_8e8fd07295c44b43, self.var_d6894f01a36b4ff3.var_b5ff4d8a226be5fc, var_b72bd3384fc872f5);

  if(!isDefined(var_267d01d2be2d145)) {
    var_267d01d2be2d145 = self._blackboard.var_c894b0896ac6f7d;
  }

  if(!isDefined(var_267d01d2be2d145)) {
    return;
  }

  grenade = magicgrenademanual(self.grenadeweapon, start_pos, var_267d01d2be2d145, self.var_d6894f01a36b4ff3.var_f3ce124063bf11bf, self);
  grenade.angles = vectortoangles(var_267d01d2be2d145);
  grenade.target_ent = var_f17fb1da76fc57a9;

  if(isDefined(self.var_d75eaefe66066143)) {
    grenade setModel(self.var_d75eaefe66066143);
  }

  grenade utility::function_32b24db3127bff40("spit", "aerial");
  grenade thread function_1b4c5f8abd5f46a7();
  grenade thread function_5919705635a6b51(self);
  grenade thread function_c83761c7191cf52d(self);
  grenade thread function_2f3300c51b73f8a6(self, var_f17fb1da76fc57a9, self.var_554143a73ca3a67d);
  var_ad1efe5e8f84b51c = int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_7502a7ba1077f41a));
  var_6f775a66fdda5ea9 = int(var_ad1efe5e8f84b51c * 0.1);
  var_f087162b5946d58 = randomintrange(var_6f775a66fdda5ea9 * -1, var_6f775a66fdda5ea9);
  self function_786bb6aa1b76c7ee("ranged_attack_time", gettime() + var_ad1efe5e8f84b51c + var_f087162b5946d58);
}

function private function_2f3300c51b73f8a6(owner, target, tolerance) {
  if(!isalive(target) || !isalive(owner)) {
    return;
  }

  self endon(#"death");
  target endon(#"death");
  bounds = target getboundshalfsize();
  radius = max(bounds[0], bounds[1]) + tolerance;

  if(radius <= 0) {
    return;
  }

  var_53200562238ca9ca = radius * radius;
  last_pos = self.origin;
  var_8a559bd1e93b800b = owner.var_697845a75531a531;
  var_6e8fd9afd952a448 = owner.var_77b43222d017d38a;
  var_d27c3c32728c6db9 = owner.var_a4ce25555468ce2f;

  while(isalive(target) && isalive(owner)) {
    var_f9a588aae14110af = self.origin;
    target_origin = target.origin;
    target_height = isPlayer(target) ? target getplayerviewheight() : bounds[2];
    var_d955e9bbe5aae3bb = target_origin + (0, 0, target_height);
    var_5d2978d8465cb341 = (target_origin[0] - var_f9a588aae14110af[0], target_origin[1] - var_f9a588aae14110af[1], 0);
    var_a9909624aca55b2d = var_f9a588aae14110af - last_pos;
    var_fd08df3e4d6e9c41 = (var_a9909624aca55b2d[0], var_a9909624aca55b2d[1], 0);
    var_c63035f38339f35e = function_8bc60184964417dc(last_pos, var_f9a588aae14110af, target_origin, var_d955e9bbe5aae3bb);

    if(vectordot(var_5d2978d8465cb341, var_fd08df3e4d6e9c41) < 0 && var_c63035f38339f35e.distancesquared <= var_53200562238ca9ca) {
      target namespace_be61b1d1bea6369e::function_b8cfe9fcaedbda68(owner, var_8a559bd1e93b800b, var_6e8fd9afd952a448, var_d27c3c32728c6db9);
      self detonate();
      return;
    }

    last_pos = var_f9a588aae14110af;
    waitframe();
  }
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

  var_62e858c45bbf3f11 = utility::getfx("loom_minion_ranged_attack_impact_fx");

  if(var_62e858c45bbf3f11) {
    playFX(var_62e858c45bbf3f11, origin, forward, normal);
  }
}

function private function_5919705635a6b51(owner) {
  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");
  var_8a559bd1e93b800b = owner.var_697845a75531a531;
  var_6e8fd9afd952a448 = owner.var_77b43222d017d38a;
  var_d27c3c32728c6db9 = owner.var_a4ce25555468ce2f;
  self waittill(#"projectile_impact_player", hitent);

  if(isPlayer(hitent)) {
    hitent namespace_be61b1d1bea6369e::function_b8cfe9fcaedbda68(owner, var_8a559bd1e93b800b, var_6e8fd9afd952a448, var_d27c3c32728c6db9);
  }
}

function private function_c83761c7191cf52d(owner) {
  if(owner.var_4f5bcdc39e31d440 <= 0) {
    return;
  }

  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");
  self endon(#"projectile_impact_player");
  var_8a559bd1e93b800b = owner.var_697845a75531a531;
  var_6e8fd9afd952a448 = owner.var_77b43222d017d38a;
  var_d27c3c32728c6db9 = owner.var_a4ce25555468ce2f;
  var_fad5afc5b12f9099 = owner.var_4f5bcdc39e31d440;
  team = owner.team;
  self waittill(#"explode", impactpos);
  nearby_players = getplayersinradius(impactpos, var_fad5afc5b12f9099, max(var_fad5afc5b12f9099, 72), 1);

  foreach(player in nearby_players) {
    if(player.team != team && isalive(player)) {
      player namespace_be61b1d1bea6369e::function_b8cfe9fcaedbda68(owner, var_8a559bd1e93b800b, var_6e8fd9afd952a448, var_d27c3c32728c6db9);
    }
  }
}

function private function_6577328944e469b5() {
  target = self.var_acf8b972ccf4d256;
  utility::waittill_notify_or_timeout("death", 3);

  if(isPlayer(target)) {
    target function_31d0b50675d9d6e("web_projectile");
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

function private function_69a99a13682073c9() {
  self endon(#"death");
  utility::function_32b24db3127bff40("spit", "mouth");
  wait 0.5;

  if(isDefined(self)) {
    utility::function_32b24db3127bff40("spit", "off");
  }
}

function function_c8b93063c30dc07f() {
  self endon(#"death");

  while(true) {
    self waittill(#"ranged_attack_enemy_start");
    thread function_6f56bb1d7a6d6918();
  }
}

function function_6f56bb1d7a6d6918() {
  self endon(#"death");
  var_3f52a66d2d494317 = getdvarint(@ "hash_2d0d3c2861266060", 0);
  var_78e4b20bb434aa = 10;
  self function_af99635258e79543(0);
  self function_a8fe8d86843b9cee(0);

  while(true) {
    if(isDefined(self.enemy)) {
      targetpitch = function_e56cc8e53fd77526();
      targetpitch = angleclamp180(targetpitch);
      targetpitch = clamp(targetpitch, -45, 45);

      if(abs(targetpitch) > var_78e4b20bb434aa) {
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