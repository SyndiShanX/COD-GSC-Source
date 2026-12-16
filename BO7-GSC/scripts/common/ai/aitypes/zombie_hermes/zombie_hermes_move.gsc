/**************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_move.gsc
**************************************************************************/

#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_beam_attack.gsc;
#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_summon.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_vox.gsc;
#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_missile.gsc;
#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_metabones.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_vehicle.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\easing;
#using scripts\common\math;
#using scripts\common\metabone;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle_occupancy;

#namespace namespace_d1e0088068405af1;

function function_9950dcd423bda79c() {
  function_faffc764fc576c9a();
}

function function_a4ba33c958ed862() {
  var_4c1cb74fbd599725 = self;
  var_4c1cb74fbd599725.var_6bb79406062b039e = (0, 0, 0);
  var_4c1cb74fbd599725.var_14cb7ff124cdbbcc = (0, 0, 0);
  var_4c1cb74fbd599725.var_c756062136c44231 = 0;
  var_4c1cb74fbd599725.var_3e4d376e270b37b2 = (0, 0, 0);
  var_4c1cb74fbd599725.var_81170b2300e32aa2 = (0, 0, 0);
  self.var_c550c76e4b35da96 = 1;
  self.var_42cb564b2b24ad9a = 1;
  var_86ebb89dc94521dd = utility::getStruct("boss_arena_center");
  self.var_59318df1b0262376 = var_86ebb89dc94521dd.origin ?? (11991, 1860, 382);
  thread function_5acc037c143ce189();
}

function function_6fbe89b26d3312(taskid, params) {
  ent = self.enemy;

  if(!isDefined(ent)) {
    return anim.failure;
  }

  start_pos = self.origin - (0, 0, 70);
  var_aa26cba92542869c = function_72eba8758f1b7e9(self);
  dist = distance(start_pos, var_aa26cba92542869c);
  dist_to_target = distance(start_pos, ent.origin);

  if(function_b0443635804311af()) {
    print3d(self.origin + (0, 0, 100), "<dev string:x24>" + dist, (1, 0, 0));
    print3d(self.origin + (0, 0, 200), "<dev string:x33>" + dist_to_target, (1, 0, 0));
    sphere(var_aa26cba92542869c, 10, (1, 0, 0));
    print3d(var_aa26cba92542869c + (0, 0, 30), "<dev string:x44>", (1, 0, 0));
  }

  var_aa26cba92542869c += (0, 0, 70);
  var_4c1cb74fbd599725 = self;
  var_27bb4dddf6d4726 = function_f63f297d8d7b9912(self);
  min_range = var_27bb4dddf6d4726.min_range;
  var_87dc7c3440796378 = var_27bb4dddf6d4726.var_87dc7c3440796378;
  accel = var_27bb4dddf6d4726.accel;

  if(var_4c1cb74fbd599725 utility::ent_flag("hermes_summon_zombies")) {
    var_aa26cba92542869c += (0, 0, 150);
  }

  var_9b8d1d421030fb8a = var_aa26cba92542869c - var_4c1cb74fbd599725.origin;
  max_speed = function_f40072531d9a1109(var_9b8d1d421030fb8a, var_27bb4dddf6d4726);
  var_5902e97979567e03 = ent.origin - var_4c1cb74fbd599725.origin;
  var_616ba0d7fb8f3988 = undefined;

  if(dist_to_target > min_range && dist < var_87dc7c3440796378) {
    var_f69827bbfb33eb2b = (0, 0, 0);
  } else {
    var_f69827bbfb33eb2b = vectorNormalize(var_9b8d1d421030fb8a);

    if(dist_to_target < min_range) {
      var_40dbfd0ed2dae35c = vectorNormalize(utility::flatten_vector(var_f69827bbfb33eb2b)) * -500;
      var_616ba0d7fb8f3988 = getclosestpointonnavmesh(var_4c1cb74fbd599725.origin + var_40dbfd0ed2dae35c) + (0, 0, 70);
      var_f69827bbfb33eb2b = vectorNormalize(var_616ba0d7fb8f3988 - var_4c1cb74fbd599725.origin);
    }

    var_f69827bbfb33eb2b *= max_speed;
  }

  function_9e70f4e55d08dd55(var_4c1cb74fbd599725, var_f69827bbfb33eb2b, accel);
  return anim.success;
}

function function_d1d3e87e1f079d0b(taskid, params) {
  var_23a9eb0a7cd90c12 = function_9c861d26d3f5628d(self);

  if(!isDefined(var_23a9eb0a7cd90c12) || !var_23a9eb0a7cd90c12.vehicletype) {
    return anim.failure;
  }

  cooldown_s = getdvarfloat(@ "hash_740b3efd3c52a005", 5);

  if(utility::ent_flag("hermes_gamera_spin_fast")) {
    if(level.var_81dc9de2fda86a3f) {
      cooldown_s = getdvarfloat(@ "hash_3d7832a92e2337c6", 3);
    } else {
      cooldown_s = getdvarfloat(@ "hash_3d7832a92e2337c6", 15);
    }
  }

  if(!utility::time_has_passed(self.var_ac4fd9079a8b8079 ?? 0, cooldown_s)) {
    if(function_b0443635804311af()) {
      print3d(self.origin + (0, 0, 200), "<dev string:x50>", (1, 0, 0));
    }

    return anim.failure;
  }

  z_delta = var_23a9eb0a7cd90c12.origin[2] - self.origin[2];
  var_3416f8db6876d623 = getdvarfloat(@ "hash_520ab4858fa0ba68", 100);

  if(z_delta < var_3416f8db6876d623 * -1) {
    if(function_b0443635804311af()) {
      print3d(self.origin + (0, 0, 200), "<dev string:x69>" + z_delta, (1, 0, 0));
    }

    return anim.failure;
  }

  return anim.success;
}

function function_cb455d83602057e1(taskid, params) {
  var_23a9eb0a7cd90c12 = function_9c861d26d3f5628d(self);
  self.var_80588a9923944853 = var_23a9eb0a7cd90c12;
  var_61a52ad177278a76 = vectorNormalize(var_23a9eb0a7cd90c12 vehicle_getvelocity());
  var_a9fd7fe4f73eb7ad = vectornormalize2(var_23a9eb0a7cd90c12 vehicle_getvelocity());
  self.var_f12294bf760b45ec = var_23a9eb0a7cd90c12.origin + vectordot(var_61a52ad177278a76, self.origin - var_23a9eb0a7cd90c12.origin) * var_a9fd7fe4f73eb7ad + var_a9fd7fe4f73eb7ad * getdvarfloat(@ "hash_e9b05aa2065ecac3", 50);
  var_8f8a2651242063c5 = getclosestpointonnavmesh(self.var_f12294bf760b45ec);

  if(var_8f8a2651242063c5) {
    var_ab90f4813f81edc3 = var_8f8a2651242063c5[2] + getdvarint(@ "hash_fe1ffb83009d41f1", 0);
    self.var_f12294bf760b45ec = (self.var_f12294bf760b45ec[0], self.var_f12294bf760b45ec[1], var_ab90f4813f81edc3);
  }

  self.var_e43c37a00de288 = gettime();
  return anim.success;
}

function function_42b881a65453a937(taskid, params) {
  var_b2ab57d0f6919777 = self.var_f12294bf760b45ec;
  move_to_point(self, self.var_f12294bf760b45ec, 100, getdvarfloat(@ "hash_e8ba9d172f83c2a5", 3));

  col = (1, 0, 1);

  if(function_b0443635804311af()) {
    sphere(self.var_f12294bf760b45ec, 10, col);
    print3d(self.var_f12294bf760b45ec, "<dev string:x88>", col);
  }

  if(distance2dsquared(self.var_f12294bf760b45ec, self.origin) < squared(10)) {
    return anim.success;
  }

  if(utility::time_has_passed(self.var_e43c37a00de288, 2)) {
    col = (1, 0, 1);

    if(function_b0443635804311af()) {
      print3d(self.var_f12294bf760b45ec + (0, 0, 30), "<dev string:x96>", col);
    }

    return anim.success;
  }

  if(utility::ent_flag("hit_by_vehicle_recently")) {
    col = (1, 0, 1);

    if(function_b0443635804311af()) {
      print3d(self.var_f12294bf760b45ec + (0, 0, 30), "<dev string:xa5>", col);
    }

    return anim.success;
  }

  return anim.running;
}

function function_332cb9a6b65f4692(taskid, params) {
  self.var_f12294bf760b45ec = undefined;
  self.var_e43c37a00de288 = undefined;
  return anim.success;
}

function function_5fbb9c43757c2c90(taskid, params) {
  if(!self.var_80588a9923944853) {
    var_23a9eb0a7cd90c12 = function_9c861d26d3f5628d(self);
    self.var_80588a9923944853 = var_23a9eb0a7cd90c12;
  }

  self.var_fd7d881c9868e18e = self.var_80588a9923944853.origin;
  self.var_fd7d881c9868e18e += (0, 0, getdvarfloat(@ "hash_5dfc0a02e264ffa", 40));
  var_4c1cb74fbd599725 = self;
  var_e3896c2a424cef09 = self.var_fd7d881c9868e18e - var_4c1cb74fbd599725.origin;
  var_4c1cb74fbd599725.var_6bb79406062b039e = vectorNormalize(var_e3896c2a424cef09) * getdvarfloat(@ "hash_b12dd31c2b0733f5", 20);
  return anim.success;
}

function function_1555958e6baa7fa(taskid, params) {
  var_b2ab57d0f6919777 = self.var_fd7d881c9868e18e;
  var_4c1cb74fbd599725 = self;
  var_e3896c2a424cef09 = var_b2ab57d0f6919777 - var_4c1cb74fbd599725.origin;
  var_7f40b74ec061c076 = length(var_e3896c2a424cef09);
  dist_to_target = distance(self.var_80588a9923944853.origin ?? var_4c1cb74fbd599725.origin, var_4c1cb74fbd599725.origin);

  if(function_b0443635804311af()) {
    line(var_4c1cb74fbd599725.origin, var_b2ab57d0f6919777, (1, 0, 0));
    sphere(var_b2ab57d0f6919777, 10, (1, 0, 0));
    print3d(var_b2ab57d0f6919777, "<dev string:xbd>" + var_7f40b74ec061c076 + "<dev string:xe2>" + dist_to_target, (1, 0, 0));
  }

  function_9e70f4e55d08dd55(var_4c1cb74fbd599725, var_4c1cb74fbd599725.var_6bb79406062b039e, 100);
  var_d9e3ae01579fa1ad = vectordot(var_e3896c2a424cef09, var_4c1cb74fbd599725.var_6bb79406062b039e);

  if(var_d9e3ae01579fa1ad <= 0 && !utility::ent_flag("hit_by_vehicle_recently")) {
    return anim.success;
  }

  if(utility::ent_flag("hermes_pushback_recently")) {
    return anim.success;
  }

  if(isDefined(self.var_80588a9923944853)) {
    if(utility::ent_flag("hit_by_vehicle_recently")) {
      if(function_b0443635804311af()) {
        line(var_4c1cb74fbd599725.origin, var_b2ab57d0f6919777, (0.8, 0.2, 0));
        sphere(var_b2ab57d0f6919777, 10, (1, 0, 0));
        print3d(var_b2ab57d0f6919777 + (0, 0, 100), "<dev string:xf6>", (1, 0, 0));
      }

      return anim.success;
    }
  }

  return anim.running;
}

function function_db2d019d6fb92bed(taskid, params) {
  self.var_80588a9923944853 = undefined;
  self.var_ac4fd9079a8b8079 = gettime();
  return anim.success;
}

function function_511feffe28b18acd(taskid, params) {
  start_pos = getclosestpointonnavmesh(self.origin);
  self.var_f66c1e7ad27d733a = start_pos;

  if(!isDefined(self.var_3411a0b12dcff442)) {
    self.var_3411a0b12dcff442 = 600;
  }

  if(!isDefined(self.var_1501a8d58612508d)) {
    self.var_1501a8d58612508d = self.var_59318df1b0262376[2] + self.var_3411a0b12dcff442;
  }

  self.var_4640c5211d404c26 = getdvarfloat(@ "hash_e1d3063c29744bc6", 3);
  self.var_36d3935163cc7539 = (start_pos[0], start_pos[1], self.var_1501a8d58612508d);
  self.var_340397b47fb47aee = self.origin[2];
  self.var_9c4c897ee0261599 = gettime();
  return anim.success;
}

function function_e258d62a41013cd3(taskid, params) {
  var_4c1cb74fbd599725 = self;
  pct = clamp(math::remap(gettime(), self.var_9c4c897ee0261599, self.var_9c4c897ee0261599 + utility::function_4b74c15943231980(self.var_4640c5211d404c26), 0, 1), 0, 1);
  var_a18697377971e929 = easing::ease_sine(self.var_340397b47fb47aee, self.var_1501a8d58612508d, pct, 1, 1);
  new_origin = (self.origin[0], self.origin[1], var_a18697377971e929);
  var_4c1cb74fbd599725 forceteleport(new_origin, var_4c1cb74fbd599725.angles);
  function_9e70f4e55d08dd55(var_4c1cb74fbd599725, (0, 0, 0), 100);
  return anim.running;
}

function function_6458283809535918(taskid, params) {
  self.var_97c3df14b06d14ca = gettime();
  move_to_point(self, self.var_59318df1b0262376, 100);
  return anim.success;
}

function function_3cf05b537bfaab55(taskid, params) {
  var_e45a5c8f3ae1fc6 = 400;
  vehicle = function_c215421d22c5db0f(self);

  if(!vehicle) {
    return anim.failure;
  }

  if(!self.var_59318df1b0262376) {
    return anim.failure;
  }

  if(utility::ent_flag("hermes_gamera_spin") && !vehicle utility::ent_flag("aetheric_energy_imbued")) {
    return anim.failure;
  }

  var_29a854e4eea0df7d = distance2d(self.var_59318df1b0262376, vehicle.origin);
  var_848404b2488d9abd = clamp(math::remap(var_29a854e4eea0df7d, 400, 1100, 1, -1), -1, 1);
  var_7fb0341426e92695 = vectornormalize2(self.origin - vehicle.origin);
  var_88d64ea5ef4734b4 = self.var_59318df1b0262376 + var_7fb0341426e92695 * var_e45a5c8f3ae1fc6 * var_848404b2488d9abd;
  var_102af7be8478549c = vectornormalize2(vehicle vehicle_getvelocity());
  var_74444d7ea6e0c43b = 0;
  var_a0b4d811ec584fcd = self.var_59318df1b0262376 + var_102af7be8478549c * var_e45a5c8f3ae1fc6 * var_848404b2488d9abd;

  if(length(var_102af7be8478549c) > 0) {
    var_34052cd8673eb929 = math::function_14a305b0209b352c(vehicle.origin - var_102af7be8478549c * var_e45a5c8f3ae1fc6 * 2, vehicle.origin + var_102af7be8478549c * var_e45a5c8f3ae1fc6 * 2, self.var_59318df1b0262376, var_e45a5c8f3ae1fc6);

    if(var_34052cd8673eb929 && var_34052cd8673eb929.size > 0) {
      var_a0b4d811ec584fcd = var_34052cd8673eb929[1];
      var_74444d7ea6e0c43b = 1;
    }
  }

  var_1b8974c99165d845 = var_88d64ea5ef4734b4;
  var_dab462ea24b5f4bf = 0;

  if(var_848404b2488d9abd > 0.75 && vehicle.var_68c6a01ce741b3f8) {
    var_1b8974c99165d845 = vectorlerp(var_1b8974c99165d845, var_a0b4d811ec584fcd, math::remap(var_848404b2488d9abd, 0.75, 1, 0, 1));
    var_dab462ea24b5f4bf = 1;

    if(!utility::ent_flag("hermes_face_vehicle")) {
      utility::ent_flag_set("hermes_face_vehicle");
      thread utility::ent_flag_clear_delayed("hermes_face_vehicle", 2);
      var_cc62445e986357e6 = namespace_1f09b8ce1a35ed60::function_934d2362690f401e(self, vehicle getcentroid(), var_102af7be8478549c);

      if(var_cc62445e986357e6) {
        var_10917cadbc538237 = vehicle getcentroid() - var_a0b4d811ec584fcd + self.origin;
        thread function_42a8778d1dbccf41(self, var_cc62445e986357e6, var_10917cadbc538237, 10);
      }
    }
  }

  var_3a2bf0e08f9d5a16 = getdvarfloat(@ "hash_d432a461b983886a", 100);
  var_a226173856e21c85 = math::remap(abs(var_848404b2488d9abd), 0, 1, var_3a2bf0e08f9d5a16, 0);

  if(var_848404b2488d9abd > 0) {
    if(vehicle.var_68c6a01ce741b3f8) {
      var_d270769f83ff4b5f = getdvarfloat(@ "hash_b24738d24ac164db", -100);
      var_a226173856e21c85 = math::remap(abs(var_848404b2488d9abd), 0, 1, var_3a2bf0e08f9d5a16, var_d270769f83ff4b5f);
    } else {
      var_a226173856e21c85 = math::remap(abs(var_848404b2488d9abd), 0, 1, 0, var_3a2bf0e08f9d5a16);
    }
  }

  var_1b8974c99165d845 += (0, 0, var_a226173856e21c85);
  var_14ffe7c7ff1f1f40 = 1;

  if(var_848404b2488d9abd > -0.85) {
    var_14ffe7c7ff1f1f40 = 3.5;
  }

  self.var_97c3df14b06d14ca = gettime();
  move_to_point(self, var_1b8974c99165d845, 50, var_14ffe7c7ff1f1f40);

  if(function_b0443635804311af()) {
    line(self.origin, vehicle.origin, (0.8, 0.2, 0));
    print3d(averagepoint([self.origin, vehicle.origin]), "<dev string:xfd>" + var_29a854e4eea0df7d + "<dev string:x118>" + var_848404b2488d9abd, (1, 0, 0));
    print3d(var_1b8974c99165d845, "<dev string:x128>" + (var_dab462ea24b5f4bf ? "<dev string:x140>" : "<dev string:x151>") + (var_74444d7ea6e0c43b ? "<dev string:x152>" : "<dev string:x151>"), (0.8, 0.2, 0));
    line(var_88d64ea5ef4734b4, var_a0b4d811ec584fcd, (0.6, 0.4, 0));
    line(var_1b8974c99165d845, var_1b8974c99165d845 - (0, 0, var_a226173856e21c85), (0.6, 0.4, 0));

    if(var_34052cd8673eb929 && var_34052cd8673eb929.size > 0) {
      line(var_34052cd8673eb929[0], var_34052cd8673eb929[1], (0.6, 0.5, 0));
    }
  }

  return anim.success;
}

function function_6614050e0057c809(taskid, params) {
  var_e45a5c8f3ae1fc6 = 600;

  if(!self.var_59318df1b0262376) {
    return anim.failure;
  }

  var_14ffe7c7ff1f1f40 = 1;
  beam_target = namespace_cd094b8e28ba2620::function_e8b70ddc1ddd4be1(self);

  if(beam_target) {
    var_45a2f7fac780921b = distance2d(self.var_59318df1b0262376, beam_target.origin);
    var_848404b2488d9abd = clamp(math::remap(var_45a2f7fac780921b, 400, 1100, 1, -1), -1, 1);
    var_e150634a26351b07 = vectornormalize2(self.origin - beam_target.origin);
    var_df0e56dad7f6e9b2 = self.var_59318df1b0262376 + var_e150634a26351b07 * var_e45a5c8f3ae1fc6 * var_848404b2488d9abd;
    var_1b8974c99165d845 = var_df0e56dad7f6e9b2;
    var_3a2bf0e08f9d5a16 = getdvarfloat(@ "hash_6be7c4e557cd948", 200);
    var_a226173856e21c85 = math::remap(var_848404b2488d9abd, -1, 1, 0, var_3a2bf0e08f9d5a16);
    var_1b8974c99165d845 += (0, 0, var_a226173856e21c85);

    if(var_848404b2488d9abd > -0.8) {
      var_14ffe7c7ff1f1f40 = 4;
    }
  }

  self.var_97c3df14b06d14ca = gettime();
  move_to_point(self, var_1b8974c99165d845 ?? self.var_59318df1b0262376, 50, var_14ffe7c7ff1f1f40);

  if(function_b0443635804311af()) {
    if(beam_target) {
      print3d(averagepoint([self.origin, beam_target.origin]), "<dev string:xfd>" + var_45a2f7fac780921b + "<dev string:x118>" + var_848404b2488d9abd, (1, 0, 0));
      print3d(var_1b8974c99165d845, "<dev string:x16d>", (0.8, 0.2, 0));
      line(var_1b8974c99165d845, var_1b8974c99165d845 - (0, 0, var_a226173856e21c85), (0.6, 0.4, 0));
    }
  }

  return anim.success;
}

function function_2ed5ab3f35a203cb(taskid, params) {
  var_e45a5c8f3ae1fc6 = 1000;

  if(!self.var_59318df1b0262376) {
    return anim.failure;
  }

  var_1b8974c99165d845 = undefined;
  var_14ffe7c7ff1f1f40 = 1;
  var_426e85ed1013fd66 = namespace_c63bb7fefb81629c::function_34d6e4864dfb6880(self);

  if(!var_426e85ed1013fd66) {
    return anim.failure;
  }

  var_e150634a26351b07 = vectornormalize2(self.origin - var_426e85ed1013fd66.origin);
  z_offset = getdvarfloat(@ "hash_dac668e99db1f28b", 400);
  var_1b8974c99165d845 = self.var_59318df1b0262376 + var_e150634a26351b07 * var_e45a5c8f3ae1fc6 + (0, 0, z_offset);
  var_e270ecd43b3e0f33 = distance2d(var_1b8974c99165d845, self.origin);
  var_c2f97ff7d1ede284 = vectordot2(var_1b8974c99165d845 - self.origin, var_426e85ed1013fd66.origin - self.origin);
  zombie_vox::function_5ac4bed4a907abf5("big_missile_attack_vox");

  if(var_e270ecd43b3e0f33 < getdvarfloat(@ "hash_52fc2eedd072e881", 500) || var_c2f97ff7d1ede284 > 0 || utility::ent_flag("hermes_big_missile_attack") || utility::ent_flag("hermes_big_missile_charge")) {
    function_83ba84d4d9d39652(self, var_426e85ed1013fd66.origin, getdvarfloat(@ "hash_1b8d68065c91a3f9", 80), 40, getdvarfloat(@ "hash_a6a60cd8d07c68f8", 0.075));
    zombie_vox::function_5ac4bed4a907abf5("big_missile_attack_end_vox");
  }

  move_to_point(self, var_1b8974c99165d845 ?? self.var_59318df1b0262376, 100, var_14ffe7c7ff1f1f40);

  if(function_b0443635804311af()) {
    if(var_426e85ed1013fd66) {
      print3d(averagepoint([self.origin, var_426e85ed1013fd66.origin]), "<dev string:x18a>", (1, 0, 0));
      print3d(var_1b8974c99165d845, "<dev string:x19b>", (0.8, 0.2, 0));
    }
  }

  return anim.success;
}

function function_7e6bc6cf1359eacb(taskid, params) {
  target = function_dcd8dda6fcd51b2f(self);

  if(!target) {
    return anim.failure;
  }

  if(!self.var_59318df1b0262376) {
    return anim.failure;
  }

  var_ca0fb937b1230272 = getdvarint(@ "hash_3bcef3e156c1d4ef", 0) > 0;

  if(var_ca0fb937b1230272) {
    return anim.success;
  }

  var_191c43b4e1ef77b1 = getdvarint(@ "hash_e12790f98c469788", 0) > 0;

  if(var_191c43b4e1ef77b1) {
    return anim.failure;
  }

  if(utility::ent_flag("hermes_beaming") || self getaiblackboarddynamic("in_beam_charge") > 0) {
    return anim.failure;
  }

  if(utility::ent_flag("hermes_big_missile_charge") || utility::ent_flag("hermes_big_missile_attack")) {
    return anim.failure;
  }

  var_fdc5e4472f1e2a76 = self function_f017e352a29a57a1(target.origin, 1200);

  foreach(enemy in var_fdc5e4472f1e2a76) {
    if(enemy != target && isPlayer(enemy) && (self.var_42cb564b2b24ad9a || !enemy utility::ent_flag("aether_shroud_in_use"))) {
      if(function_b0443635804311af()) {
        print3d(self.origin + (0, 0, 100), "<dev string:x1b2>", (1, 0, 0));
      }

      return anim.failure;
    }
  }

  return anim.success;
}

function function_1eb96221a2021df(taskid, params) {
  target = function_dcd8dda6fcd51b2f(self);

  if(!target) {
    return anim.failure;
  }

  if(!self.var_59318df1b0262376) {
    return anim.failure;
  }

  var_ca0fb937b1230272 = getdvarint(@ "hash_3bcef3e156c1d4ef", 0) > 0;

  if(self.var_9730cb427f7f4b3b && !utility::time_has_passed(self.var_9730cb427f7f4b3b, 10)) {
    return anim.failure;
  }

  if(!var_ca0fb937b1230272 && self.var_cfa0db3603c4af98 && !utility::time_has_passed(self.var_cfa0db3603c4af98, 60)) {
    return anim.failure;
  }

  var_b7db05329facd08 = (0, 0, 50);
  move_to_point(self, target.origin + var_b7db05329facd08, 50, 1);

  if(distance2d(self.origin, target.origin) < 75) {
    self.var_b71a118056ccfef5 = target;
    return anim.success;
  }

  return anim.running;
}

function function_352dd809e98eb666(taskid, params) {
  target = self.var_b71a118056ccfef5;

  if(!target) {
    return anim.failure;
  }

  utility::function_32b24db3127bff40("vehicle_attack", "grab");
  target utility::function_32b24db3127bff40("hermes_ufo", "grab");
  utility::function_32b24db3127bff40("belly", "exposed_tractor");
  metabone::function_169ab69956ed127("belly", 1);

  if(target.vehicletype && target vehicle_isphysveh()) {
    target utility::function_7c10ea82c1e305b8("single", "vehicle_unusable");
    target function_3054541584df8ab4(1);
    target function_d2b8ee2e1275daaf(1);
  } else {
    target linkTo(self, "tag_origin", anglestoup(self.angles) * -100, (0, 0, 0));
  }

  self.var_3c8a3678a0a31bdb = 0;
  self.var_c75028d95f8fe299 = gettime() + getdvarfloat(@ "hash_95a9af6410b4e0d1", 3000);
  self.var_4f111436b7c76cde = gettime();
  self.var_2fc18ab75a18f45 = self.var_c75028d95f8fe299 + getdvarfloat(@ "hash_57e68f15c7c8121a", 3000);
  self.var_eeaf0c2c810c9ef2 = self.var_2fc18ab75a18f45 + getdvarfloat(@ "hash_21e960896241b3cc", 50);
  self.var_53ec8d43373f8c63 = self.origin - self.var_59318df1b0262376;
  self.var_e463ca2d70580d1e = 0;
  self.var_66f7b5c9bc58945e = target.angles;
  self function_786bb6aa1b76c7ee("ufo_throw_attack", 1);
  utility::ent_flag_set("hermes_ufo_active");
  level callback::callback("vo_ufo_attack");
  target utility::ent_flag_set("hermes_ufo_activated");
  return anim.success;
}

function function_18e22e1d01cda1a4(taskid, params) {
  target = self.var_b71a118056ccfef5;

  if(!target) {
    return anim.failure;
  }

  if(!self.var_59318df1b0262376) {
    return anim.failure;
  }

  if(self.var_3c8a3678a0a31bdb > self.maxhealth * getdvarfloat(@ "hash_811709d8220db0a0", 0.01)) {
    return anim.failure;
  }

  var_76af8187404125b4 = math::lerp_fraction(self.var_4f111436b7c76cde, self.var_c75028d95f8fe299, gettime());

  if(gettime() < self.var_2fc18ab75a18f45) {
    end_pos = self.var_59318df1b0262376 + (0, 0, 300);
    var_727821f6d272c203 = (0, 0, 0);

    if(var_76af8187404125b4 < 1) {
      var_727821f6d272c203 = function_845f3c4a54dc895a(var_76af8187404125b4, 1, self.var_53ec8d43373f8c63);
    } else {
      if(!isDefined(self.var_57b145b2fa2d41b4)) {
        self.var_57b145b2fa2d41b4 = function_2a905d02f6815bc6(self);
      }

      if(self.var_57b145b2fa2d41b4 && distance2d(self.var_57b145b2fa2d41b4.origin, self.origin) > 200) {
        self.var_a081c17ae9863616 = vectorNormalize(self.var_57b145b2fa2d41b4.origin - self.origin);
      } else if(!isDefined(self.var_a081c17ae9863616)) {
        self.var_a081c17ae9863616 = vectorNormalize(utility::function_9e0df7b136ab833c());
      }

      var_76af8187404125b4 = math::lerp_fraction(self.var_c75028d95f8fe299, self.var_2fc18ab75a18f45, gettime());

      if(var_76af8187404125b4 > 0.5) {
        function_83ba84d4d9d39652(self, self.origin + self.var_a081c17ae9863616, 60, 20, getdvarfloat(@ "hash_6e00d7e353481b44", 0.1));
      }
    }

    goal_pos = end_pos + var_727821f6d272c203;
    move_to_point(self, goal_pos, 100, getdvarfloat(@ "hash_a30233a67aa0ed73", 2));
  } else {
    var_76af8187404125b4 = math::lerp_fraction(self.var_2fc18ab75a18f45, self.var_eeaf0c2c810c9ef2, gettime());

    if(var_76af8187404125b4 > 0) {
      self.var_6bb79406062b039e = self.var_a081c17ae9863616 * getdvarfloat(@ "hash_ad195c68b02c026c", 50);
      function_83ba84d4d9d39652(self, self.origin + self.var_a081c17ae9863616, -60, 10, getdvarfloat(@ "hash_4366880a6a580a7a", 0.2));
      function_9e70f4e55d08dd55(self, self.var_6bb79406062b039e, 100);

      if(var_76af8187404125b4 >= 1) {
        self.var_e463ca2d70580d1e = 1;
        return anim.success;
      }
    }
  }

  if(target.vehicletype) {
    target vehicle_teleport(self.origin + anglestoup(self.angles) * -100, self.var_66f7b5c9bc58945e - (self.angles[0], 0, self.angles[2]), 1);
  }

  return anim.running;
}

function function_a60e241eafb3c2db(taskid, params) {
  if(self.var_e463ca2d70580d1e) {
    if(self.var_b71a118056ccfef5) {
      if(self.var_b71a118056ccfef5.vehicletype && self.var_b71a118056ccfef5 vehicle_isphysveh()) {
        self.var_b71a118056ccfef5 function_3054541584df8ab4(0);
        self.var_b71a118056ccfef5 function_d2b8ee2e1275daaf(0);
        var_f4713c443eac3049 = getdvarfloat(@ "hash_18cc4061f263bbc4", 255);
        var_31102a7982c7e389 = math::function_235fe1fdb403e4b2(self.var_6bb79406062b039e, getdvarfloat(@ "hash_79c0dd4094d6a15d", 4));
        self.var_b71a118056ccfef5 vehphys_impulse(var_31102a7982c7e389, var_f4713c443eac3049, 1);
        self.var_b71a118056ccfef5 vehphys_impulse(var_31102a7982c7e389, var_f4713c443eac3049, 1);
        self.var_b71a118056ccfef5 vehphys_impulse(var_31102a7982c7e389, var_f4713c443eac3049, 1);
        self.var_b71a118056ccfef5 vehphys_impulse(var_31102a7982c7e389, var_f4713c443eac3049, 1);
        self.var_b71a118056ccfef5 thread namespace_634706d56e26442c::function_14dc876b923f0ccd(self, var_31102a7982c7e389);
        self.var_b71a118056ccfef5 utility::function_32b24db3127bff40("hermes_ufo", "throw");
      } else {
        self.var_b71a118056ccfef5 unlink();
      }
    }

    if(self.var_b71a118056ccfef5 utility::ent_flag_exist("hermes_ufo_activated")) {
      self.var_b71a118056ccfef5 utility::ent_flag_clear("hermes_ufo_activated");
    }

    self.var_6bb79406062b039e *= 0.75;
    self.var_a081c17ae9863616 = undefined;
    self.var_b71a118056ccfef5 = undefined;
    self.var_3c8a3678a0a31bdb = undefined;
    self.var_cfa0db3603c4af98 = gettime();
    utility::function_32b24db3127bff40("belly", "off");
    utility::function_32b24db3127bff40("vehicle_attack", "throw");
  } else {
    if(self.var_b71a118056ccfef5 && self.var_b71a118056ccfef5.vehicletype) {
      self.var_b71a118056ccfef5 function_3054541584df8ab4(0);
      self.var_b71a118056ccfef5 function_d2b8ee2e1275daaf(0);
      self.var_b71a118056ccfef5 vehphys_impulse((0, 0, -1), 255, 1);
      self.var_b71a118056ccfef5 utility::function_32b24db3127bff40("hermes_ufo", "off");
    }

    utility::function_32b24db3127bff40("belly", "explode");
  }

  if(self.var_b71a118056ccfef5.vehicletype) {
    self.var_b71a118056ccfef5 utility::function_7c10ea82c1e305b8("single", "vehicle_use");
  }

  self.var_9730cb427f7f4b3b = gettime();
  self.var_57b145b2fa2d41b4 = undefined;
  nearby_players = getplayersinradius(self.origin, 3000);
  var_f462f1ec02848b2e = nearby_players.size <= 1 ? 0.1 : 0.25;

  if(randomfloat(1) < var_f462f1ec02848b2e) {
    self.var_42cb564b2b24ad9a = 0;
  } else {
    self.var_42cb564b2b24ad9a = 1;
  }

  self function_786bb6aa1b76c7ee("ufo_throw_attack", 0);
  utility::ent_flag_clear("hermes_ufo_active");
  self.var_65a1c135a6aad970 = gettime();
  metabone::function_169ab69956ed127("belly", 0);
  return anim.success;
}

function function_79cb6bdb5a763cff(taskid, params) {
  if(!self.var_59318df1b0262376) {
    return anim.failure;
  }

  self.var_3bb5238250345301 = self.origin - self.var_59318df1b0262376;
  self.var_9e497853b35c931c = gettime();
  return anim.success;
}

function function_e6e145c33a166601(taskid, params) {
  if(!self.var_59318df1b0262376) {
    return anim.failure;
  }

  if(getdvarint(@ "hash_ef05e540fca01018", 0) > 0) {
    return anim.failure;
  }

  if(!utility::time_has_passed(self.var_9e497853b35c931c, 1)) {
    function_9e70f4e55d08dd55(self, (0, 0, 0), 1);
    return anim.running;
  }

  var_cfef509ae4139a15 = getdvarfloat(@ "hash_ea32c6be008e3f3b", 5);
  var_76af8187404125b4 = gettime() * 0.001 * 1 / var_cfef509ae4139a15 % 1;
  z_offset = (0, 0, sin(gettime() * 0.04) * 300);
  end_pos = self.var_59318df1b0262376 + (0, 0, 500);
  var_727821f6d272c203 = (0, 0, 0);
  self.var_3bb5238250345301 = self.origin - self.var_59318df1b0262376;
  radius_max = 1400;
  var_4fb722231eba8427 = vectornormalize2(self.var_3bb5238250345301) * radius_max;
  var_727821f6d272c203 = function_217ede6000f26bb3(var_76af8187404125b4, 1, var_4fb722231eba8427);
  goal_pos = end_pos + var_727821f6d272c203 + z_offset;
  move_to_point(self, goal_pos, 100, getdvarfloat(@ "hash_356df47946372f27", 1.5));
  return anim.running;
}

function function_ebe01d7a2f829147(taskid, params) {
  if(!utility::ent_flag("marked_for_death")) {
    return anim.failure;
  }

  var_b6720799e318d345 = utility::drop_to_ground(self.origin + (0, 0, 100), 0, -4000) - (0, 0, 100);
  move_to_point(self, var_b6720799e318d345, 50, 0.5);
  return anim.running;
}

function function_9057660f75c173b5(taskid, params) {
  if(getdvarint(@ "hash_71645e18c1dffe8e", 0) <= 0) {
    return anim.failure;
  }

  if(self.var_ed249d811e1a617b >= 2) {
    return anim.success;
  }

  return anim.failure;
}

function function_c31eeebc451fef36(taskid, params) {
  var_e45a5c8f3ae1fc6 = 400;
  vehicle = function_c215421d22c5db0f(self);

  if(!vehicle) {
    return anim.failure;
  }

  if(!self.var_59318df1b0262376) {
    return anim.failure;
  }

  if(utility::ent_flag("hermes_gamera_spin") && !vehicle utility::ent_flag("aetheric_energy_imbued")) {
    return anim.failure;
  }

  var_29a854e4eea0df7d = distance2d(self.var_59318df1b0262376, vehicle.origin);
  var_848404b2488d9abd = clamp(math::remap(var_29a854e4eea0df7d, 400, 1100, 1, -1), -1, 1);
  var_7fb0341426e92695 = vectornormalize2(self.origin - vehicle.origin);
  var_88d64ea5ef4734b4 = self.var_59318df1b0262376 + var_7fb0341426e92695 * var_e45a5c8f3ae1fc6 * 1;
  var_102af7be8478549c = vectornormalize2(vehicle vehicle_getvelocity());
  var_a0b4d811ec584fcd = self.var_59318df1b0262376 + var_102af7be8478549c * var_e45a5c8f3ae1fc6 * var_848404b2488d9abd;

  if(length(var_102af7be8478549c) > 0) {
    var_34052cd8673eb929 = math::function_14a305b0209b352c(vehicle.origin - var_102af7be8478549c * var_e45a5c8f3ae1fc6, vehicle.origin + var_102af7be8478549c * var_e45a5c8f3ae1fc6, self.var_59318df1b0262376, var_e45a5c8f3ae1fc6);

    if(var_34052cd8673eb929 && var_34052cd8673eb929.size > 0) {
      var_a0b4d811ec584fcd = var_34052cd8673eb929[1];
    }
  }

  var_1b8974c99165d845 = var_88d64ea5ef4734b4;
  var_3a2bf0e08f9d5a16 = getdvarfloat(@ "hash_d432a461b983886a", 100);
  var_a226173856e21c85 = var_3a2bf0e08f9d5a16;
  var_1b8974c99165d845 += (0, 0, var_a226173856e21c85);
  var_14ffe7c7ff1f1f40 = 2;
  move_to_point(self, var_1b8974c99165d845, 50, var_14ffe7c7ff1f1f40);

  if(function_b0443635804311af()) {
    line(self.origin, vehicle.origin, (0.8, 0.2, 0));
    print3d(averagepoint([self.origin, vehicle.origin]), "<dev string:xfd>" + var_29a854e4eea0df7d + "<dev string:x118>" + var_848404b2488d9abd, (1, 0, 0));
    line(var_88d64ea5ef4734b4, var_a0b4d811ec584fcd, (0.6, 0.4, 0));
    line(var_1b8974c99165d845, var_1b8974c99165d845 - (0, 0, var_a226173856e21c85), (0.6, 0.4, 0));

    if(var_34052cd8673eb929 && var_34052cd8673eb929.size > 0) {
      line(var_34052cd8673eb929[0], var_34052cd8673eb929[1], (0.6, 0.5, 0));
    }
  }

  return anim.success;
}

function private function_f63f297d8d7b9912(var_cdca89bc3ffd7e2c) {
  var_10ceb6b70c29c3b9 = {};
  var_10ceb6b70c29c3b9.min_range = 0;
  var_10ceb6b70c29c3b9.var_87dc7c3440796378 = 100;
  var_10ceb6b70c29c3b9.max_speed = getdvarfloat(@ "hash_1714a40f2520153", 6);
  var_10ceb6b70c29c3b9.accel = getdvarfloat(@ "hash_e69c1e688a1e8b1", 1);
  var_10ceb6b70c29c3b9.var_c75d8bd66ee23e11 = getdvarfloat(@ "hash_d19af75c0ae23f74", 100);
  var_10ceb6b70c29c3b9.var_1d900ecc45384e17 = getdvarfloat(@ "hash_45811b9939875d76", 500);
  var_10ceb6b70c29c3b9.var_bfa8c719d50fc54d = getdvarfloat(@ "hash_bc8f74189e7b95ca", 4);

  switch (var_cdca89bc3ffd7e2c.var_3196011060b46013) {
    case 1:
      break;
    case 2:
      var_10ceb6b70c29c3b9.max_speed = 6.5;
      var_10ceb6b70c29c3b9.var_bfa8c719d50fc54d = 6;
      var_10ceb6b70c29c3b9.var_c75d8bd66ee23e11 = 300;
      var_10ceb6b70c29c3b9.var_1d900ecc45384e17 = 700;
      var_10ceb6b70c29c3b9.accel = 1.35;
      break;
    case 3:
      var_10ceb6b70c29c3b9.max_speed = 7;
      var_10ceb6b70c29c3b9.var_bfa8c719d50fc54d = 7;
      var_10ceb6b70c29c3b9.var_c75d8bd66ee23e11 = 600;
      var_10ceb6b70c29c3b9.var_1d900ecc45384e17 = 900;
      var_10ceb6b70c29c3b9.accel = 3;
      break;
  }

  return var_10ceb6b70c29c3b9;
}

function private function_9e70f4e55d08dd55(var_4c1cb74fbd599725, var_f69827bbfb33eb2b, accel) {
  var_4c1cb74fbd599725.var_6bb79406062b039e = math::function_b642fd3e37ae7eb4(var_4c1cb74fbd599725.var_6bb79406062b039e, var_f69827bbfb33eb2b, accel);
  var_165d02f04fded159 = math::function_b77296185c2d6c26(var_4c1cb74fbd599725.var_6bb79406062b039e[2], var_f69827bbfb33eb2b[2], accel * 0.5);
  var_4c1cb74fbd599725.var_6bb79406062b039e = (var_4c1cb74fbd599725.var_6bb79406062b039e[0], var_4c1cb74fbd599725.var_6bb79406062b039e[1], var_165d02f04fded159);
  current_speed = length(var_4c1cb74fbd599725.var_6bb79406062b039e);
  new_origin = var_4c1cb74fbd599725.origin + var_4c1cb74fbd599725.var_6bb79406062b039e;
  var_4c1cb74fbd599725.origin = new_origin;
  function_9ef4aabfd3bc06dd(var_4c1cb74fbd599725, var_f69827bbfb33eb2b);
  function_6aca403a19bcb4a(var_4c1cb74fbd599725);
  var_c5b4d78660890afe = getdvarfloat(@ "hash_da20b91a55c06da1", -1);

  if(var_c5b4d78660890afe < 0) {
    var_c5b4d78660890afe = var_4c1cb74fbd599725.var_c756062136c44231;
  }

  var_223444253cac6696 = 0;
  new_angles = (0, var_4c1cb74fbd599725.angles[1], 0);

  if(var_c5b4d78660890afe != 0) {
    new_angles += (0, var_c5b4d78660890afe * level.framedurationseconds, 0);
    var_223444253cac6696 = 1;
  }

  if(var_4c1cb74fbd599725.var_3e4d376e270b37b2 != (0, 0, 0)) {
    new_angles += var_4c1cb74fbd599725.var_3e4d376e270b37b2;
    var_223444253cac6696 = 1;
  }

  if(var_223444253cac6696) {
    var_4c1cb74fbd599725 forceteleport(var_4c1cb74fbd599725.origin, new_angles);
  }

  var_4c1cb74fbd599725.var_14cb7ff124cdbbcc = var_f69827bbfb33eb2b;
}

function private function_f40072531d9a1109(var_9b8d1d421030fb8a, var_27bb4dddf6d4726) {
  max_speed = var_27bb4dddf6d4726.max_speed;
  var_bc49bdf2afb2cba8 = length(var_9b8d1d421030fb8a);
  var_dfd0351c89460182 = clamp(math::remap(var_bc49bdf2afb2cba8, var_27bb4dddf6d4726.var_c75d8bd66ee23e11, var_27bb4dddf6d4726.var_1d900ecc45384e17, 1, var_27bb4dddf6d4726.var_bfa8c719d50fc54d), 1, var_27bb4dddf6d4726.var_bfa8c719d50fc54d);
  max_speed *= var_dfd0351c89460182;
  return max_speed;
}

function private function_72eba8758f1b7e9(var_cdca89bc3ffd7e2c) {
  target = var_cdca89bc3ffd7e2c.enemy;

  if(!isDefined(target)) {
    return;
  }

  var_3a2755f4a76fdf40 = function_869012955df77687(var_cdca89bc3ffd7e2c, target);
  var_df9adb69b75ff5f3 = target getvelocity();

  if(lengthsquared(var_df9adb69b75ff5f3) > 0 && 0) {
    normalized_velocity = vectorNormalize(var_df9adb69b75ff5f3);
    var_7d0d4d184c6f7982 = vectorcross((0, 0, 1), normalized_velocity);
    var_9b19dc2f2bf26d17 = var_7d0d4d184c6f7982 * -1;
    offset = 1000;
    var_b93d4d9751aa39ca = function_b21056d585c710d(var_3a2755f4a76fdf40, var_cdca89bc3ffd7e2c.origin);
    closest_point = function_b21056d585c710d([var_b93d4d9751aa39ca], var_cdca89bc3ffd7e2c.origin);
    var_6e782897c81ab985 = getdvarfloat(@ "hash_e4d310d01447d703", 500);
    closest_point.origin += normalized_velocity * var_6e782897c81ab985;

    if(function_b0443635804311af()) {
      line(closest_point.origin, closest_point.origin - normalized_velocity * var_6e782897c81ab985, (0, 0.2, 1));
    }
  } else {
    closest_point = function_b21056d585c710d(var_3a2755f4a76fdf40, var_cdca89bc3ffd7e2c.origin);
  }

  var_948db682576cd363 = getclosestpointonnavmesh(closest_point.origin);

  if(function_b0443635804311af()) {
    line(var_948db682576cd363, var_cdca89bc3ffd7e2c.origin, (0, 0.4, 0.8));
    print3d(var_948db682576cd363, "<dev string:x1c8>", (0, 0.4, 0.8));
  }

  var_948db682576cd363 = function_7dd3747e8dbfac11(var_cdca89bc3ffd7e2c, var_948db682576cd363);
  var_3c5ea4cb360b8450 = 200;
  var_72ba7c45632cbb74 = math::function_b642fd3e37ae7eb4(var_cdca89bc3ffd7e2c.origin, var_948db682576cd363, var_3c5ea4cb360b8450);
  var_985134d949a7d0c4 = function_869012955df77687(var_cdca89bc3ffd7e2c, {
    #origin: var_72ba7c45632cbb74
  }, self getboundshalfsize()[1]);
  var_9e4edc287fa66c73 = var_948db682576cd363[2];

  foreach(point in var_985134d949a7d0c4) {
    var_c1d267c4624f01e6 = getclosestpointonnavmesh(point.origin);

    if(isDefined(var_c1d267c4624f01e6)) {
      if(!isDefined(var_9e4edc287fa66c73) || var_c1d267c4624f01e6[2] > var_9e4edc287fa66c73) {
        var_9e4edc287fa66c73 = var_c1d267c4624f01e6[2];
      }

      if(function_b0443635804311af()) {
        sphere(var_c1d267c4624f01e6, 15, (0.6, 0.3, 0.4));
      }
    }
  }

  var_c4ffdb72512cbb86 = (var_948db682576cd363[0], var_948db682576cd363[1], var_9e4edc287fa66c73);

  if(function_b0443635804311af()) {
    sphere(var_c4ffdb72512cbb86, 10, (0.3, 0.4, 0.4));
    print3d(var_c4ffdb72512cbb86, "<dev string:x1dc>", (0.3, 0.4, 0.4), 1, 0.4);
    print3d(closest_point.origin, "<dev string:x1ed>", (0, 0.6, 0.3), 1, 0.7);
    print3d(var_948db682576cd363, "<dev string:x201>", (0, 0.6, 0.4), 1, 0.7);
  }

  return var_c4ffdb72512cbb86;
}

function private function_7dd3747e8dbfac11(var_cdca89bc3ffd7e2c, target_pos) {
  var_93adb68eab3fd6b4 = (0, 0, 200);
  padding = getdvarfloat(@ "hash_8232d95ffab3bf75", 400);
  var_499a89dac9f65e5a = physics_createcontents(["physicscontents_aiclip"]);
  var_994ed978ebacd9dc = target_pos - var_cdca89bc3ffd7e2c.origin;
  var_5438fc6c50b2639b = vectorNormalize(var_994ed978ebacd9dc);
  right_offset = vectorcross(var_5438fc6c50b2639b, (0, 0, 1)) * getdvarfloat(@ "hash_1cda4a9a2f51b05f", 100);
  var_95927cb8b55c04c4 = [(0, 0, 0), right_offset, right_offset * -1];
  ignore_list = arraycombine(var_cdca89bc3ffd7e2c.var_2c7b11c81a3ee3b5, [var_cdca89bc3ffd7e2c.var_e3f2f50815ed2452, var_cdca89bc3ffd7e2c.var_8361d0196aa3fa4f]);
  var_93adb68eab3fd6b4 = (0, 0, 320);
  sphere_origin = var_cdca89bc3ffd7e2c.origin + var_93adb68eab3fd6b4;
  sphere_radius = 300;
  trace_start = sphere_origin + var_5438fc6c50b2639b * max(length(var_cdca89bc3ffd7e2c.var_6bb79406062b039e), 100);
  trace_end = target_pos + var_93adb68eab3fd6b4 + (0, 0, 70);
  var_340a5dfb8872fc1b = vectorNormalize(trace_end - trace_start);
  sphere_trace = trace::sphere_trace(trace_start, trace_end, sphere_radius, ignore_list, var_499a89dac9f65e5a);
  var_17cc05cf5ce4f185 = utility::flatten_vector(sphere_trace["contact_normal"]);

  if(length2dsquared(var_17cc05cf5ce4f185) <= 0) {
    closest_point_on_line = math::function_2e0e9b10b9c74d9e(sphere_trace["position"], trace_start, trace_end);
    var_17cc05cf5ce4f185 = utility::flatten_vector(closest_point_on_line - sphere_trace["position"]);
  }

  var_e3413ffc094b80d9 = sphere_trace["fraction"] < 1;
  var_84688c61ac81230a = vectordot(sphere_trace["position"] - trace_start, var_340a5dfb8872fc1b) * var_340a5dfb8872fc1b + trace_start;
  var_c38cb7ef38af3276 = distance(var_84688c61ac81230a, trace_end);

  if(function_b0443635804311af()) {
    var_9aa388fbd409d9b6 = var_e3413ffc094b80d9 ? (1, 0, 0) : (0, 1, 0);
    sphere(trace_start, sphere_radius, var_9aa388fbd409d9b6);
    sphere(trace_end, sphere_radius, var_9aa388fbd409d9b6);
    sphere(sphere_trace["<dev string:x21b>"], 15, var_9aa388fbd409d9b6);
    line(sphere_trace["<dev string:x21b>"], sphere_trace["<dev string:x21b>"] + var_17cc05cf5ce4f185 * 200, var_9aa388fbd409d9b6);
    line(sphere_trace["<dev string:x21b>"], trace_end, var_9aa388fbd409d9b6, 0.3);
    print3d(sphere_trace["<dev string:x21b>"], "<dev string:x224>" + var_c38cb7ef38af3276 + "<dev string:x236>", var_9aa388fbd409d9b6, 1, 0.7);
  }

  if(var_e3413ffc094b80d9) {
    var_f8d3b1c4cf8fd5d1 = sphere_trace["position"] + var_17cc05cf5ce4f185 * padding;
    var_469bc5f3bcd44865 = getclosestpointonnavmesh(var_f8d3b1c4cf8fd5d1);

    if(isfunction(self.var_870c37c6f0744773)) {
      if(![[self.var_870c37c6f0744773]](var_469bc5f3bcd44865)) {
        return target_pos;
      }
    }

    if(var_c38cb7ef38af3276 < 500) {
      target_pos = var_469bc5f3bcd44865;
    } else {
      var_879fb02d303f2132 = 0;
      target_pos = var_469bc5f3bcd44865;
    }

    return target_pos;
  }

  return target_pos;
}

function private function_869012955df77687(var_cdca89bc3ffd7e2c, target, radius) {
  var_b0d5cd39c09706b0 = 8;
  radius = radius ?? getdvarfloat(@ "hash_dda883aac8a24ef3", 1000);

  if(var_cdca89bc3ffd7e2c utility::ent_flag("hermes_summon_zombies")) {
    radius *= 0.5;
  }

  var_66f0bcd0ba4c8203 = [];
  var_8313b7039858632 = 0;

  while(var_8313b7039858632 < var_b0d5cd39c09706b0) {
    var_3bf998aa277085da = vectortoangles(target.origin - var_cdca89bc3ffd7e2c.origin);
    var_f5007106a2d4df06 = 0;
    var_f5007106a2d4df06 += 360 / var_b0d5cd39c09706b0 * var_8313b7039858632;
    dir = anglesToForward((0, var_f5007106a2d4df06, 0));
    var_f1bbe9fc5799e3b3 = target.origin + dir * radius;
    var_8597e590f80cdb28 = {
      #var_5241ba87f67e6575: var_8313b7039858632, #origin: var_f1bbe9fc5799e3b3
    };

    if(isfunction(self.var_870c37c6f0744773)) {
      jumpiffalse(![[self.var_870c37c6f0744773]](var_f1bbe9fc5799e3b3)) LOC_00000129;
    } else {
      LOC_00000129: var_66f0bcd0ba4c8203[var_66f0bcd0ba4c8203.size] = var_8597e590f80cdb28;
    }

    var_8313b7039858632 += 1;
  }

  if(var_66f0bcd0ba4c8203.size <= 0) {
    var_8597e590f80cdb28 = {
      #var_5241ba87f67e6575: var_8313b7039858632, #origin: var_cdca89bc3ffd7e2c.origin
    };
    var_66f0bcd0ba4c8203[var_66f0bcd0ba4c8203.size] = var_8597e590f80cdb28;
  }

  return var_66f0bcd0ba4c8203;
}

function private function_9c861d26d3f5628d(var_cdca89bc3ffd7e2c) {
  ent = var_cdca89bc3ffd7e2c.enemy;
  var_fdc5e4472f1e2a76 = var_cdca89bc3ffd7e2c function_f017e352a29a57a1(self.origin, 2000, 1);

  foreach(enemy in var_fdc5e4472f1e2a76 ?? []) {
    if(enemy.vehicle) {
      ent = enemy;
      break;
    }
  }

  if(!isDefined(ent)) {
    return;
  }

  var_23a9eb0a7cd90c12 = ent.vehicle;
  vehicle = ent.vehicle;

  if(!isDefined(var_23a9eb0a7cd90c12)) {
    return;
  }

  var_be77edf717daad24 = vehicle vehicle_getvelocity();
  var_e804f0a5dce2fe2e = length(var_be77edf717daad24);

  if(var_e804f0a5dce2fe2e < 100) {
    return;
  }

  var_226b73c98cfbac52 = vectorNormalize(var_be77edf717daad24);
  var_9d60f760edb0116c = vehicle.origin - var_cdca89bc3ffd7e2c.origin;

  if(vectordot(var_9d60f760edb0116c, var_226b73c98cfbac52) >= 0) {
    return;
  }

  var_e5566547989f820d = distance(vehicle.origin, var_cdca89bc3ffd7e2c.origin);
  var_4193955b25309ca2 = getdvarfloat(@ "hash_7cfafd01ebe8bb47", 750);

  if(var_cdca89bc3ffd7e2c utility::ent_flag("hermes_gamera_spin_fast")) {
    var_4193955b25309ca2 = getdvarfloat(@ "hash_c457a724c4114310", 1000);
  }

  if(var_e5566547989f820d > var_4193955b25309ca2) {
    return;
  }

  if(function_b0443635804311af()) {
    col = (0.9, 0.4, 0);
    utility::draw_circle(var_cdca89bc3ffd7e2c.origin, var_4193955b25309ca2, col);
    print3d(var_cdca89bc3ffd7e2c.origin + (0, 0, -100), "<dev string:x238>", col, 0.8, 0.7);
  }

  return vehicle;
}

function private function_c215421d22c5db0f(var_cdca89bc3ffd7e2c) {
  ent = var_cdca89bc3ffd7e2c.enemy;
  var_fdc5e4472f1e2a76 = var_cdca89bc3ffd7e2c function_f017e352a29a57a1(self.origin, 6000, 1);

  foreach(enemy in var_fdc5e4472f1e2a76 ?? []) {
    if(enemy.vehicle) {
      ent = enemy;
      break;
    }
  }

  if(!isDefined(ent)) {
    return;
  }

  vehicle = ent.vehicle;

  if(!isDefined(vehicle)) {
    return;
  }

  return vehicle;
}

function private function_dcd8dda6fcd51b2f(var_cdca89bc3ffd7e2c) {
  vehicles = vehicle_getarrayinradius(var_cdca89bc3ffd7e2c.origin, 3000);

  if(vehicles.size > 0) {
    var_2bd11fcf2cd8ac50 = undefined;

    foreach(vehicle in vehicles) {
      if(!vehicle vehicle_isphysveh()) {
        continue;
      }

      if(vehicle.vehicletype == % "veh_rcxd") {
        continue;
      }

      occupants = vehicle_occupancy::function_8ed9bcd8e9ea74f5(vehicle, 0);

      if(occupants.size <= 0) {
        var_2bd11fcf2cd8ac50 = vehicle;
        break;
      }
    }

    if(var_2bd11fcf2cd8ac50) {
      return var_2bd11fcf2cd8ac50;
    }
  }
}

function private function_2a905d02f6815bc6(var_cdca89bc3ffd7e2c) {
  var_fdc5e4472f1e2a76 = var_cdca89bc3ffd7e2c function_f017e352a29a57a1(var_cdca89bc3ffd7e2c.origin, 3000, 1);
  var_825e023cdcb4c9cb = undefined;
  var_10a2dd19230d5656 = undefined;

  foreach(enemy in var_fdc5e4472f1e2a76) {
    enemy_speed = length(enemy getvelocity());

    if(!var_825e023cdcb4c9cb || enemy_speed < var_825e023cdcb4c9cb) {
      var_825e023cdcb4c9cb = enemy_speed;
      var_10a2dd19230d5656 = enemy;
    }
  }

  if(var_10a2dd19230d5656) {
    return var_10a2dd19230d5656;
  }
}

function private function_845f3c4a54dc895a(var_76af8187404125b4, var_bc639ae1c82f6d = 1, var_64f5c465d19507dd, var_d9608d82da61db0a = 0) {
  var_2c7f6da0fe0c9e0f = 1 - cos(var_76af8187404125b4 * 90);
  var_9cb7c9391783189f = isvector(var_64f5c465d19507dd) ? length2d(var_64f5c465d19507dd) : var_64f5c465d19507dd;
  radius = math::lerp(var_9cb7c9391783189f, var_d9608d82da61db0a, var_2c7f6da0fe0c9e0f);
  var_c6c17b1a51e922d4 = isvector(var_64f5c465d19507dd) ? vectortoyaw(var_64f5c465d19507dd) : 0;
  angle = 360 * var_bc639ae1c82f6d * var_76af8187404125b4 + var_c6c17b1a51e922d4;
  offset = (radius * cos(angle), radius * sin(angle), 0);
  return offset;
}

function private function_217ede6000f26bb3(var_76af8187404125b4, var_bc639ae1c82f6d = 1, var_64f5c465d19507dd) {
  var_9cb7c9391783189f = isvector(var_64f5c465d19507dd) ? length2d(var_64f5c465d19507dd) : var_64f5c465d19507dd;
  radius = var_9cb7c9391783189f;
  var_c6c17b1a51e922d4 = isvector(var_64f5c465d19507dd) ? vectortoyaw(var_64f5c465d19507dd) : 0;
  angle = 360 * var_bc639ae1c82f6d * var_76af8187404125b4 + var_c6c17b1a51e922d4;
  offset = (radius * cos(angle), radius * sin(angle), 0);
  return offset;
}

function private move_to_point(var_cdca89bc3ffd7e2c, goal_pos, var_ebcf6afacb6eb5c4, var_14ffe7c7ff1f1f40 = 1) {
  assert(goal_pos);

  if(!goal_pos) {
    return;
  }

  start_pos = getclosestpointonnavmesh(self.origin);
  dist = distance(start_pos, goal_pos);

  if(function_b0443635804311af()) {
    print3d(self.origin + (0, 0, 100), "<dev string:x24>" + dist, (1, 0, 0));
    sphere(goal_pos, 10, (1, 0, 0));
    print3d(goal_pos + (0, 0, 30), "<dev string:x44>", (1, 0, 0));
  }

  goal_pos += (0, 0, 70);
  var_4c1cb74fbd599725 = self;
  var_27bb4dddf6d4726 = function_f63f297d8d7b9912(self);
  min_range = var_27bb4dddf6d4726.min_range;
  var_87dc7c3440796378 = var_27bb4dddf6d4726.var_87dc7c3440796378;
  accel = var_27bb4dddf6d4726.accel;

  if(utility::ent_flag("hermes_pushback_recently")) {
    accel *= 0.2;
  }

  var_9b8d1d421030fb8a = goal_pos - var_4c1cb74fbd599725.origin;
  max_speed = function_f40072531d9a1109(var_9b8d1d421030fb8a, var_27bb4dddf6d4726);
  var_bc49bdf2afb2cba8 = length(var_9b8d1d421030fb8a);

  if(var_bc49bdf2afb2cba8 < var_ebcf6afacb6eb5c4) {
    max_speed *= math::remap(var_bc49bdf2afb2cba8, 0, var_ebcf6afacb6eb5c4, 0, 1);
  }

  max_speed *= var_14ffe7c7ff1f1f40;
  accel *= var_14ffe7c7ff1f1f40;
  var_f69827bbfb33eb2b = vectorNormalize(var_9b8d1d421030fb8a);
  var_f69827bbfb33eb2b *= max_speed;
  function_9e70f4e55d08dd55(var_4c1cb74fbd599725, var_f69827bbfb33eb2b, accel);
  return 1;
}

function private function_83ba84d4d9d39652(var_cdca89bc3ffd7e2c, var_88583c07a209b766, var_6aeea92130fecda, var_b3d4a82ce4201d94, var_14ffe7c7ff1f1f40 = 1) {
  var_cdca89bc3ffd7e2c.var_a5c4eb35e30da059 = gettime();
  start_pos = getclosestpointonnavmesh(self.origin);
  var_14f45c888dee2dd1 = vectortoangles(var_88583c07a209b766 - var_cdca89bc3ffd7e2c.origin);
  target_yaw = angleclamp180(var_14f45c888dee2dd1[1] - var_cdca89bc3ffd7e2c.angles[1]);
  var_be2722887e99e0e3 = round(cos(target_yaw) * -1 * var_6aeea92130fecda);
  var_d143c04be4e3c3a2 = round(sin(target_yaw) * var_6aeea92130fecda);
  var_cdca89bc3ffd7e2c.var_81170b2300e32aa2 = (var_be2722887e99e0e3, 0, var_d143c04be4e3c3a2) * -1;
  angles_to_goal = anglesdelta(var_cdca89bc3ffd7e2c.var_81170b2300e32aa2, var_cdca89bc3ffd7e2c.var_3e4d376e270b37b2);
  var_88b9e26808085309 = var_14ffe7c7ff1f1f40;

  if(angles_to_goal < var_b3d4a82ce4201d94) {}

  var_7ae13bd24ad87607 = anglelerpquatfrac(var_cdca89bc3ffd7e2c.var_3e4d376e270b37b2, var_cdca89bc3ffd7e2c.var_81170b2300e32aa2, var_88b9e26808085309);
  p = angleclamp180(var_7ae13bd24ad87607[0]);
  y = angleclamp180(var_7ae13bd24ad87607[1]);
  r = angleclamp180(var_7ae13bd24ad87607[2]);

  if(abs(y) > 90) {
    y += y > 0 ? -180 : 180;
    r += 180;
  }

  p = angleclamp180(p);
  r = angleclamp180(r);
  var_cdca89bc3ffd7e2c.var_3e4d376e270b37b2 = (p, 0, r);

  if(function_b0443635804311af()) {
    print3d(self.origin + (0, 0, 200), "<dev string:x24b>" + var_88b9e26808085309 + "<dev string:x258>" + angles_to_goal + "<dev string:x26c>" + target_yaw, (1, 0.2, 0.2));
    print3d(self.origin + (0, 0, 250), "<dev string:x27d>" + var_cdca89bc3ffd7e2c.angles[0] + "<dev string:x28f>" + var_cdca89bc3ffd7e2c.angles[1] + "<dev string:x28f>" + var_cdca89bc3ffd7e2c.angles[2] + "<dev string:x236>", (1, 0.2, 0.2));
    print3d(self.origin + (0, 0, 300), "<dev string:x291>" + var_cdca89bc3ffd7e2c.var_3e4d376e270b37b2[0] + "<dev string:x28f>" + var_cdca89bc3ffd7e2c.var_3e4d376e270b37b2[1] + "<dev string:x28f>" + var_cdca89bc3ffd7e2c.var_3e4d376e270b37b2[2] + "<dev string:x236>", (1, 0.2, 0.2));
    line(self.origin, self.origin + anglesToForward(var_14f45c888dee2dd1) * 500, (1, 0.2, 0.2));
    line(self.origin, self.origin + anglesToForward(var_cdca89bc3ffd7e2c.angles) * 500, (0.2, 0.2, 1));
    line(self.origin, self.origin + anglesToForward((0, var_cdca89bc3ffd7e2c.angles[1], 0)) * 500, (0.2, 1, 0.2));
  }

  return true;
}

function function_7115fba9ef789d9(var_cdca89bc3ffd7e2c) {
  var_cdca89bc3ffd7e2c endon(#"death");

  if(var_cdca89bc3ffd7e2c utility::ent_flag("marked_for_death")) {
    return;
  }

  var_cdca89bc3ffd7e2c utility::ent_flag_set("hermes_gamera_spin");
  var_cdca89bc3ffd7e2c endon(#"hermes_gamera_spin");
  var_cdca89bc3ffd7e2c function_786bb6aa1b76c7ee("is_spinning", 1);
  var_cdca89bc3ffd7e2c asm::function_7256f5ba459c840b("spin_in");
  var_cdca89bc3ffd7e2c utility::ent_flag_set("zm_mod_health_regen_disable");
  var_107188671fe90184 = [200, 350, 650];
  var_e5c505801437db87 = [gettime() + 50, gettime() + 1000, gettime() + 3000];
  var_f15429d62926aac9 = 75;
  start_speed = 100;
  start_time = gettime();
  var_c5b4d78660890afe = 0;
  var_47512e5a3b0fa9b9 = 0;

  while(var_47512e5a3b0fa9b9 < var_107188671fe90184.size) {
    while(var_e5c505801437db87[var_47512e5a3b0fa9b9] && gettime() > var_e5c505801437db87[var_47512e5a3b0fa9b9]) {
      var_47512e5a3b0fa9b9++;
    }

    if(var_47512e5a3b0fa9b9 >= 2) {
      var_e03a976980256ff1 = namespace_1f09b8ce1a35ed60::function_eaf580d6c9be8fa2(var_cdca89bc3ffd7e2c);
      var_628c056734fea0a3 = 1;

      foreach(head in var_e03a976980256ff1) {
        var_cdca89bc3ffd7e2c utility::function_32b24db3127bff40(head + "_spin", "spin");
        var_628c056734fea0a3 = !var_628c056734fea0a3;
      }

      var_cdca89bc3ffd7e2c utility::ent_flag_set("hermes_gamera_spin_immune");
      var_cdca89bc3ffd7e2c utility::ent_flag_set("hermes_gamera_spin_fast");
      var_cdca89bc3ffd7e2c callback::callback("on_hermes_gamera_spin_immune");
      namespace_1f09b8ce1a35ed60::function_5ae8f1abadd9aea6(var_cdca89bc3ffd7e2c, 1);
    }

    var_a69a372cc48f15c1 = var_107188671fe90184[var_47512e5a3b0fa9b9 - 1] ?? start_speed;
    var_a684c3c17f27d320 = var_107188671fe90184[var_47512e5a3b0fa9b9] ?? var_107188671fe90184[var_47512e5a3b0fa9b9 - 1];
    var_317768a44e696415 = (var_e5c505801437db87[var_47512e5a3b0fa9b9] ?? var_e5c505801437db87[var_47512e5a3b0fa9b9 - 1]) - var_f15429d62926aac9;
    var_62365d5c7015316c = (var_e5c505801437db87[var_47512e5a3b0fa9b9] ?? var_e5c505801437db87[var_47512e5a3b0fa9b9 - 1]) + 1;
    var_36a1fd3159326b3f = clamp(math::lerp_fraction(var_317768a44e696415, var_62365d5c7015316c, gettime()), 0, 1);
    var_c5b4d78660890afe = easing::ease_sine(var_a69a372cc48f15c1, var_a684c3c17f27d320, var_36a1fd3159326b3f, 1, 1);
    var_cdca89bc3ffd7e2c.var_c756062136c44231 = var_c5b4d78660890afe;
    waitframe();
  }
}

function function_5308069777f513f1(var_cdca89bc3ffd7e2c, var_67d351a7f9128818 = 0) {
  if(!var_cdca89bc3ffd7e2c utility::ent_flag("hermes_gamera_spin")) {
    return;
  }

  var_cdca89bc3ffd7e2c utility::ent_flag_clear("hermes_gamera_spin");
  var_cdca89bc3ffd7e2c utility::ent_flag_clear("hermes_gamera_spin_immune");
  var_cdca89bc3ffd7e2c utility::ent_flag_clear("hermes_gamera_spin_fast");
  var_cdca89bc3ffd7e2c utility::ent_flag_clear("zm_mod_health_regen_disable");
  var_cdca89bc3ffd7e2c function_786bb6aa1b76c7ee("is_spinning", 0);
  var_e03a976980256ff1 = namespace_1f09b8ce1a35ed60::function_eaf580d6c9be8fa2(var_cdca89bc3ffd7e2c);

  foreach(head in var_e03a976980256ff1) {
    var_cdca89bc3ffd7e2c utility::function_32b24db3127bff40(head + "_spin", "off");
  }

  if(!var_67d351a7f9128818) {
    var_cdca89bc3ffd7e2c.var_c756062136c44231 = 0;
    return;
  }

  var_cdca89bc3ffd7e2c endon(#"death");

  while(var_cdca89bc3ffd7e2c.var_c756062136c44231 > 0) {
    var_cdca89bc3ffd7e2c.var_c756062136c44231 = math::lerp(var_cdca89bc3ffd7e2c.var_c756062136c44231, 0, level.framedurationseconds);
    waitframe();
  }
}

function function_b7220f627ff98dd5(var_cdca89bc3ffd7e2c, head, target_ent) {
  var_cdca89bc3ffd7e2c endon(#"death");

  if(var_cdca89bc3ffd7e2c utility::ent_flag("hermes_gamera_spin")) {
    waitframe();
    var_cdca89bc3ffd7e2c notify(#"hash_48b8a5327bb4ce14");
    return;
  }

  if(var_cdca89bc3ffd7e2c utility::ent_flag("hermes_beaming") || var_cdca89bc3ffd7e2c getaiblackboarddynamic("in_beam_charge") > 0) {
    waitframe();
    var_cdca89bc3ffd7e2c notify(#"hash_48b8a5327bb4ce14");
    return;
  }

  var_72649bf3c2f92442 = undefined;
  level callback::callback("vo_launch_zombie_attack");

  while(target_ent && var_cdca89bc3ffd7e2c utility::ent_flag("hermes_summon_zombies")) {
    var_f24548f09406dd05 = target_ent.origin;

    if(target_ent.vehicle) {
      var_f24548f09406dd05 += target_ent.vehicle vehicle_getvelocity();
    } else if(isPlayer(target_ent)) {
      var_f24548f09406dd05 += target_ent getvelocity();
    }

    var_cdca89bc3ffd7e2c thread function_42a8778d1dbccf41(var_cdca89bc3ffd7e2c, head, var_f24548f09406dd05, 10);
    var_cdca89bc3ffd7e2c thread function_83ba84d4d9d39652(var_cdca89bc3ffd7e2c, var_f24548f09406dd05, 20, 2, 0.2);
    var_5902e97979567e03 = utility::flatten_vector(var_f24548f09406dd05 - self.origin);
    var_6a1cfc5c28a478f4 = vectortoangles(var_5902e97979567e03);
    var_b8d38d811bdbb4d3 = namespace_1f09b8ce1a35ed60::function_fd9c57b4e99c1b3e(head);
    var_cbae022e329d2a51 = var_cdca89bc3ffd7e2c gettagangles(var_b8d38d811bdbb4d3);
    var_47892586805bcc08 = angleclamp180(var_6a1cfc5c28a478f4[1] - var_cbae022e329d2a51[1]);
    var_84cdd0ee282db4db = utility::sign(var_47892586805bcc08);

    if(abs(var_47892586805bcc08) < getdvarfloat(@ "hash_f040403a8ac89427", 20)) {
      var_cdca89bc3ffd7e2c notify(#"hash_48b8a5327bb4ce14");
    }

    waitframe();
  }

  var_cdca89bc3ffd7e2c notify(#"hash_82b74369c8ef96dc");

  while(abs(var_cdca89bc3ffd7e2c.var_c756062136c44231) > 0) {
    var_fee2680f31c57f3e = getdvarfloat(@ "hash_a0cb32056bf02b2f", 4);

    if(!var_cdca89bc3ffd7e2c utility::ent_flag("hermes_gamera_spin")) {
      var_cdca89bc3ffd7e2c.var_c756062136c44231 = math::function_b77296185c2d6c26(var_cdca89bc3ffd7e2c.var_c756062136c44231, 0, var_fee2680f31c57f3e);
    }

    waitframe();
  }

  var_cdca89bc3ffd7e2c utility::ent_flag_clear("hermes_summon_spin");
}

function function_42a8778d1dbccf41(var_cdca89bc3ffd7e2c, head, target_pos, var_b3d4a82ce4201d94 = 10) {
  self notify(#"hash_e4c3ee6ed4468208");
  self endon(#"hash_e4c3ee6ed4468208");
  var_cdca89bc3ffd7e2c endon(#"death");
  var_cdca89bc3ffd7e2c endon(#"hash_82b74369c8ef96dc");

  if(var_cdca89bc3ffd7e2c utility::ent_flag("hermes_gamera_spin")) {
    return;
  }

  var_994ed978ebacd9dc = utility::flatten_vector(target_pos - self.origin);
  var_6dfabfa84d298a25 = vectortoangles(var_994ed978ebacd9dc);

  while(true) {
    if(var_cdca89bc3ffd7e2c utility::ent_flag("hermes_gamera_spin")) {
      return;
    }

    var_b8d38d811bdbb4d3 = namespace_1f09b8ce1a35ed60::function_fd9c57b4e99c1b3e(head);
    var_f06c3d8143b76949 = var_cdca89bc3ffd7e2c gettagorigin(var_b8d38d811bdbb4d3);
    var_cbae022e329d2a51 = (0, vectortoyaw(var_f06c3d8143b76949 - self.origin), 0);
    var_47892586805bcc08 = angleclamp180(var_6dfabfa84d298a25[1] - var_cbae022e329d2a51[1]);
    var_84cdd0ee282db4db = utility::sign(var_47892586805bcc08);
    var_52cb342ee3da5a2f = getdvarfloat(@ "hash_7359629c8e591e70", 180);
    var_23f35a7bf60dc023 = getdvarfloat(@ "hash_d7e7390d6904381e", 9);

    if(abs(var_47892586805bcc08) < var_b3d4a82ce4201d94) {
      var_52cb342ee3da5a2f *= math::remap(abs(var_47892586805bcc08), 0, var_b3d4a82ce4201d94, 0, 1);
    }

    if(abs(var_47892586805bcc08) < 1) {
      var_cdca89bc3ffd7e2c.var_c756062136c44231 = 0;
      return;
    }

    var_cdca89bc3ffd7e2c.var_c756062136c44231 = math::function_b77296185c2d6c26(var_cdca89bc3ffd7e2c.var_c756062136c44231, var_52cb342ee3da5a2f * var_84cdd0ee282db4db, var_23f35a7bf60dc023);

    if(function_b0443635804311af()) {
      line(var_f06c3d8143b76949, var_f06c3d8143b76949 + anglesToForward(var_6dfabfa84d298a25) * 100, (0.8, 0.1, 0.1));
      print3d(var_f06c3d8143b76949 + anglesToForward(var_6dfabfa84d298a25) * 100, "<dev string:x2a0>" + var_47892586805bcc08, (0.8, 0.1, 0.1));
    }

    waitframe();
  }
}

function private function_9ef4aabfd3bc06dd(var_cdca89bc3ffd7e2c, var_f69827bbfb33eb2b) {
  if(var_cdca89bc3ffd7e2c utility::ent_flag("hermes_gamera_spin")) {
    return;
  }

  if(var_cdca89bc3ffd7e2c utility::ent_flag("hermes_beaming")) {
    return;
  }

  if(var_cdca89bc3ffd7e2c utility::ent_flag("hermes_summon_zombies")) {
    return;
  }

  if(var_cdca89bc3ffd7e2c.var_a5c4eb35e30da059 == gettime()) {
    return;
  }

  if(!isDefined(var_cdca89bc3ffd7e2c.var_6a5daffa463d5205)) {
    var_cdca89bc3ffd7e2c.var_6a5daffa463d5205 = 1;
  }

  var_305138667cfcd119 = 0;

  if(vectordot(var_cdca89bc3ffd7e2c.var_14cb7ff124cdbbcc, var_f69827bbfb33eb2b) < 0) {
    var_305138667cfcd119 = 1;
  }

  var_b60d28bc3e626bb8 = vectornormalize2(var_cdca89bc3ffd7e2c.var_6bb79406062b039e);
  var_f7d0ad07cdcbb49b = vectordot(vectornormalize2(var_f69827bbfb33eb2b), var_b60d28bc3e626bb8);
  var_c78fe091cb77a6b0 = var_f7d0ad07cdcbb49b * -1;
  var_ed32cfeea828a71a = abs(var_c78fe091cb77a6b0);
  var_874b543a61dcdc8d = getdvarfloat(@ "hash_8269721654500d21", 240);
  var_d754aeb6682a298a = getdvarfloat(@ "hash_dc3c50aebeb929c6", 4);
  var_fee2680f31c57f3e = getdvarfloat(@ "hash_e3f9c6f58509c732", 2);
  var_a54b3f784276d506 = 0;

  if(var_c78fe091cb77a6b0 > -0.8 && var_b60d28bc3e626bb8 != (0, 0, 0)) {
    var_cdca89bc3ffd7e2c.var_c756062136c44231 = math::function_b77296185c2d6c26(var_cdca89bc3ffd7e2c.var_c756062136c44231, var_874b543a61dcdc8d * var_cdca89bc3ffd7e2c.var_6a5daffa463d5205, var_d754aeb6682a298a * var_ed32cfeea828a71a);
  } else {
    var_cdca89bc3ffd7e2c.var_c756062136c44231 = math::function_b77296185c2d6c26(var_cdca89bc3ffd7e2c.var_c756062136c44231, 0, var_fee2680f31c57f3e);
  }

  if(function_b0443635804311af()) {
    print3d(var_cdca89bc3ffd7e2c.origin + (0, 0, 300), "<dev string:x2b5>" + var_cdca89bc3ffd7e2c.var_c756062136c44231 + "<dev string:x2c2>" + var_c78fe091cb77a6b0, (0, 0, 1));
  }
}

function private function_6aca403a19bcb4a(var_cdca89bc3ffd7e2c) {
  if(var_cdca89bc3ffd7e2c.var_a5c4eb35e30da059 == gettime()) {
    return;
  }

  var_b60d28bc3e626bb8 = vectornormalize2(var_cdca89bc3ffd7e2c.var_14cb7ff124cdbbcc);
  var_e0c8139636ebddb4 = length(var_cdca89bc3ffd7e2c.var_14cb7ff124cdbbcc);
  var_88b9e26808085309 = getdvarfloat(@ "hash_2d16a5c9a560352", 0.1);
  var_d96bb9b123d5222f = getdvarfloat(@ "hash_150c37cb47bd8d4f", 30);
  var_7134c4818c57928b = getdvarfloat(@ "hash_7d516e30aa883934", 0.5);

  if(var_cdca89bc3ffd7e2c utility::ent_flag("hermes_gamera_spin_fast")) {
    var_88b9e26808085309 = getdvarfloat(@ "hash_309f062ba1610a54", 0.3);
    var_d96bb9b123d5222f = getdvarfloat(@ "hash_7dd71aecbe10def3", 60);
  }

  if(var_e0c8139636ebddb4 <= 0) {
    var_cdca89bc3ffd7e2c.var_81170b2300e32aa2 = (0, 0, 0);
    var_cdca89bc3ffd7e2c.var_3e4d376e270b37b2 = anglelerpquatfrac(var_cdca89bc3ffd7e2c.var_3e4d376e270b37b2, var_cdca89bc3ffd7e2c.var_81170b2300e32aa2, var_88b9e26808085309);
    return;
  }

  var_14f45c888dee2dd1 = vectortoangles(var_b60d28bc3e626bb8);
  yaw_delta = angleclamp180(var_14f45c888dee2dd1 - var_cdca89bc3ffd7e2c.angles[1])[1];
  var_87bf6371fd21907b = min(var_e0c8139636ebddb4 * var_7134c4818c57928b, var_d96bb9b123d5222f);
  var_be2722887e99e0e3 = round(cos(yaw_delta) * -1 * var_87bf6371fd21907b);
  var_d143c04be4e3c3a2 = round(sin(yaw_delta) * var_87bf6371fd21907b);
  var_cdca89bc3ffd7e2c.var_81170b2300e32aa2 = (var_be2722887e99e0e3, 0, var_d143c04be4e3c3a2) * -1;
  var_cdca89bc3ffd7e2c.var_3e4d376e270b37b2 = anglelerpquatfrac(var_cdca89bc3ffd7e2c.var_3e4d376e270b37b2, var_cdca89bc3ffd7e2c.var_81170b2300e32aa2, var_88b9e26808085309);
}

function private function_5acc037c143ce189() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_296313ae7a1829fa");
    utility::ent_flag_set("in_movement_animation");
    namespace_546589ffe99e2ae7::function_20830766f3579f29(self, "head_middle_le");
    namespace_546589ffe99e2ae7::function_20830766f3579f29(self, "head_middle_ri");
    self waittill(#"hash_2bb8bb755f87406f");
    utility::ent_flag_clear("in_movement_animation");
    namespace_546589ffe99e2ae7::function_20830766f3579f29(self, "head_middle_le");
    namespace_546589ffe99e2ae7::function_20830766f3579f29(self, "head_middle_ri");
  }
}

function private function_b0443635804311af() {
  return getdvarint(@ "hash_85865bf1ec114518", 0) > 0;
}

function private function_faffc764fc576c9a() {
  devgui::function_9082edeb5db93280("<dev string:x2dd>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2f5>", "<dev string:x300>", &function_d6977cca359c0286, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x312>", "<dev string:x324>", &function_f916f802a8107629, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x336>", "<dev string:x347>", &function_52583fb01da08181, 1);
  devgui::function_77df7fe7dd273e10();

  if(function_b0443635804311af()) {
    level thread function_c89f823ec139304d();
  }
}

function private function_d6977cca359c0286(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x358>", @ "hash_85865bf1ec114518");

  if(function_b0443635804311af()) {
    level thread function_c89f823ec139304d();
    return;
  }

  level notify(#"hash_b0c92f6698269bf8");
}

function private function_f916f802a8107629() {
  var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x36a>");
  function_7115fba9ef789d9(var_cdca89bc3ffd7e2c);
}

function private function_52583fb01da08181() {
  var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x36a>");
  function_5308069777f513f1(var_cdca89bc3ffd7e2c);
}

function private function_c89f823ec139304d() {
  level endon(#"hash_b0c92f6698269bf8");

  while(true) {
    var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x36a>");

    if(!isDefined(var_cdca89bc3ffd7e2c)) {
      waitframe();
      continue;
    }

    if(isDefined(var_cdca89bc3ffd7e2c.enemy)) {
      var_3a2755f4a76fdf40 = function_869012955df77687(var_cdca89bc3ffd7e2c, var_cdca89bc3ffd7e2c.enemy);

      foreach(point in var_3a2755f4a76fdf40) {
        sphere(point.origin, 10, (1, 0, 0));
      }
    }

    waitframe();
  }
}

# /