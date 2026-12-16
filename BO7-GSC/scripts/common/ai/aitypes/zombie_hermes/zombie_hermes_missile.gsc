/*****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_missile.gsc
*****************************************************************************/

#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_aetheric_energy.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm_bb;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\vehicle_occupancy;

#namespace namespace_c63bb7fefb81629c;

function function_2ac61e94b3aca8d() {
  thread function_127f407f57e00231();
  self.var_e3f2f50815ed2452 = spawnturret("misc_turret", self.origin, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.missileasset, 0);
  self.var_8361d0196aa3fa4f = spawnturret("misc_turret", self.origin, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_2a73eee9e6e10880, 0);
  thread function_d9b87b8a41f927e6();
  self.var_7f8ab9bb9f4957fc = &function_27e45ab205de1957;

  function_ae00e9fafdcbd63d();
}

function private function_d9b87b8a41f927e6() {
  level endon(#"game_ended");
  self endon(#"death");
  waitframe();
  self.var_d35f33ff2bcf11f4 = [self.var_e3f2f50815ed2452, self.var_8361d0196aa3fa4f];

  foreach(turret in self.var_d35f33ff2bcf11f4) {
    if(isDefined(turret)) {
      turret setModel(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.turretmodel);
      turret setmode("manual");
      turret show();
      pitch = turret == self.var_e3f2f50815ed2452 ? 20 : -45;
      turret setdefaultdroppitch(pitch);
      turret.gunner = self;
      turret.var_10bee59409ebb9e1 = 0;
      var_ff296174642efe35 = 20;
      turret.var_4667b6e3a88bbfc2 = [{
        #var_e889fb35b6c39153: var_ff296174642efe35, #angle_offset: (75, 90, 90), #origin_offset: (45, 10, 0), #tag: "j_spine4_skin"}, {
        #var_e889fb35b6c39153: var_ff296174642efe35, #angle_offset: (195, 90, 90), #origin_offset: (45, 10, 0), #tag: "j_spine4_skin"}, {
        #var_e889fb35b6c39153: var_ff296174642efe35, #angle_offset: (315, 90, 90), #origin_offset: (45, 10, 0), #tag: "j_spine4_skin"}];
      var_26c1181268644f12 = turret.var_4667b6e3a88bbfc2[0];
      waitframe();
      turret linkTo(self, var_26c1181268644f12.tag, var_26c1181268644f12.origin_offset, var_26c1181268644f12.angle_offset);
      thread utility::delete_on_death(turret);
    }
  }
}

function function_5ea526b9b4ecef5b(taskid, params) {
  target = function_9521404c516da58c(self);

  if(!target) {
    return anim.failure;
  }

  if(self.var_e3369664b5e43878 && !utility::time_has_passed(self.var_e3369664b5e43878, 2)) {
    return anim.failure;
  }

  if(getdvarint(@ "hash_7645724da35e7d22", 0) > 0) {
    return anim.success;
  }

  if(getdvarint(@ "hash_74f6afbe029d89d9", 0) > 0) {
    return anim.failure;
  }

  if(!utility::ent_flag("head_state_recently_changed")) {
    return anim.failure;
  }

  cooldown = 10;

  if(self.var_e3369664b5e43878 && !utility::time_has_passed(self.var_e3369664b5e43878, cooldown)) {
    return anim.failure;
  }

  if(self.var_31dccc1abe7714d0 && !utility::time_has_passed(self.var_31dccc1abe7714d0, 2)) {
    return anim.failure;
  }

  return anim.success;
}

function function_41d30dda5ff685e1(taskid, params) {
  target = function_9521404c516da58c(self);

  if(target) {
    self.var_5c1f307efe50278a = target;
    return anim.success;
  }

  return anim.failure;
}

function function_7a0b7565ee5decae(taskid, params) {
  charge_time = 4000;

  if(namespace_899cc3c11244cf86::function_1421ccc41884851d(self) == 2) {
    charge_time = 3000;
  }

  if(isfloat(params) && params > 0) {
    charge_time = int(charge_time * 0.5);
  }

  charge_time = getdvarint(@ "hash_d447b5d3d1712901", charge_time);
  utility::ent_flag_set("hermes_big_missile_charge");
  utility::function_7c10ea82c1e305b8("big_missile_attack", "charging");
  level callback::callback("vo_shadow_energy_attack_launched");
  self function_786bb6aa1b76c7ee("big_missile_attack", 1);
  self.var_160754f4ee571937 = gettime() + charge_time;
  self.var_3083e46e07b32149 = gettime() + charge_time * getdvarfloat(@ "hash_5d1c8c924a951919", 0.5);
  return anim.success;
}

function function_bcc58b76de061dbc(taskid, params) {
  if(gettime() > self.var_3083e46e07b32149 && !utility::ent_flag("hermes_big_missile_launched_missiles")) {
    utility::ent_flag_set("hermes_big_missile_launched_missiles");
    thread function_407aaf6549225095(self, function_34d6e4864dfb6880(self));
  }

  if(gettime() > self.var_160754f4ee571937) {
    return anim.success;
  }

  return anim.running;
}

function function_f6e081f7a88117b3(taskid, params) {
  self.var_160754f4ee571937 = undefined;
  utility::ent_flag_clear("hermes_big_missile_charge");
  utility::ent_flag_clear("hermes_big_missile_launched_missiles");
  utility::function_7c10ea82c1e305b8("big_missile_attack", "off");
  self function_786bb6aa1b76c7ee("big_missile_attack", 0);
  return anim.success;
}

function function_947d70692d1e917e(taskid, params) {
  var_89f419f52135b42f = 3000;
  self.var_3bba66270922626f = gettime() + var_89f419f52135b42f;
  target = function_34d6e4864dfb6880(self);
  utility::ent_flag_set("hermes_big_missile_attack");
  utility::function_7c10ea82c1e305b8("big_missile_attack", "attack");
  self function_786bb6aa1b76c7ee("big_missile_attack", 1);
  self notify(#"hermes_fire_big_missile_queue");
  return anim.success;
}

function function_ad1bc7c580bf9aec(taskid, params) {
  if(gettime() > self.var_3bba66270922626f) {
    return anim.success;
  }

  return anim.running;
}

function function_cd15efd48458fd63(taskid, params) {
  self.var_e3369664b5e43878 = gettime();
  utility::ent_flag_clear("hermes_big_missile_attack");
  utility::function_7c10ea82c1e305b8("big_missile_attack", "off");
  self function_786bb6aa1b76c7ee("big_missile_attack", 0);
  return anim.success;
}

function private function_127f407f57e00231() {
  self endon(#"death");
  waitframe();

  while(asm_bb::bb_isanimScripted()) {
    waitframe();
  }

  utility::waittill_notify_or_timeout("damage", 10);
  var_87f6a59cde472d6 = function_86a817a45f43245b(self);

  while(true) {
    target_pos = self.origin;

    if(!isDefined(self.enemy)) {
      waitframe();
      continue;
    }

    if(getdvarint(@ "hash_b2a0b1e1e66246b4", 0) > 0) {
      waitframe();
      continue;
    }

    if(namespace_899cc3c11244cf86::is_stunned(self)) {
      waitframe();
      continue;
    }

    if(utility::ent_flag("hermes_new_phase_set_recently")) {
      waitframe();
      continue;
    }

    if(self getaiblackboarddynamic("in_beam_charge") > 0 && !level.var_81dc9de2fda86a3f) {
      waitframe();
      continue;
    }

    if(utility::ent_flag("hermes_beaming")) {
      waitframe();
      continue;
    }

    if(utility::ent_flag("hermes_ufo_active")) {
      waitframe();
      continue;
    }

    if(utility::ent_flag("marked_for_death")) {
      waitframe();
      continue;
    }

    if(utility::ent_flag("hermes_big_missile_charge") || utility::ent_flag("hermes_big_missile_waitframe")) {
      waitframe();
      continue;
    }

    if(self.var_e3369664b5e43878 && !utility::time_has_passed(self.var_e3369664b5e43878, var_87f6a59cde472d6)) {
      waitframe();
      continue;
    }

    function_78eea92dd36a3693(self);
    var_87f6a59cde472d6 = function_86a817a45f43245b(self);
    wait var_87f6a59cde472d6;
  }
}

function private function_86a817a45f43245b(var_cdca89bc3ffd7e2c) {
  phase = namespace_899cc3c11244cf86::function_1421ccc41884851d(var_cdca89bc3ffd7e2c);

  if(phase != 1) {
    return 15;
  }

  return 25;
}

function private function_78eea92dd36a3693(var_cdca89bc3ffd7e2c) {
  var_cdca89bc3ffd7e2c endon(#"death");
  var_1063baf0902a3f78 = getdvarint(@ "hash_6adc9ebf78a3674a", 5);
  wave_index = 0;

  while(wave_index < var_1063baf0902a3f78) {
    targets = var_cdca89bc3ffd7e2c function_f017e352a29a57a1(var_cdca89bc3ffd7e2c.origin, 4000, 1);
    var_d0fafa0d0ed63063 = [];
    var_666726bf22cbdc4d = [];
    var_18c0dfe6c808fe01 = [];

    foreach(target in targets) {
      vehicle = target.vehicle ?? (isPlayer(target) ? target getmovingplatformparent() : undefined);

      if(vehicle.vehicletype) {
        if(!arraycontains(var_d0fafa0d0ed63063, vehicle)) {
          var_d0fafa0d0ed63063[var_d0fafa0d0ed63063.size] = vehicle;
          var_666726bf22cbdc4d[var_666726bf22cbdc4d.size] = target;
        }

        continue;
      }

      var_18c0dfe6c808fe01[var_18c0dfe6c808fe01.size] = target;
    }

    foreach(target in var_666726bf22cbdc4d) {
      function_d507eef555f214a2(var_cdca89bc3ffd7e2c, target);
      waitframe();
      waitframe();
      waitframe();
    }

    in_beam_charge = isai(self) && self getaiblackboarddynamic("in_beam_charge") > 0;

    if(!in_beam_charge) {
      foreach(target in var_18c0dfe6c808fe01) {
        if(namespace_899cc3c11244cf86::function_1421ccc41884851d(var_cdca89bc3ffd7e2c) == 1) {
          function_d5cfaf4180dda632(var_cdca89bc3ffd7e2c, target);
        } else {
          function_1acf062f485f2539(var_cdca89bc3ffd7e2c, target);
        }

        waitframe();
        waitframe();
        waitframe();
      }
    }

    wait getdvarint(@ "hash_2b980287b0ec2d37", 1);
    wave_index += 1;
  }
}

function private function_d507eef555f214a2(var_cdca89bc3ffd7e2c, target_ent) {
  var_cdca89bc3ffd7e2c endon(#"death");
  angle = randomfloat(360);
  var_a5dd7a9cbd2fd168 = (cos(angle), cos(angle), 0) * 250;
  var_cdca89bc3ffd7e2c function_786bb6aa1b76c7ee("hermes_aeth_launch", 1);
  var_cdca89bc3ffd7e2c thread utility::delaycall(0.5, &function_786bb6aa1b76c7ee, "hermes_aeth_launch", 0);
  var_cdca89bc3ffd7e2c thread function_2c2df09c995e041a(var_cdca89bc3ffd7e2c, undefined, target_ent, "player_predict", undefined, getdvarfloat(@ "hash_a1eb5597414aac10", 0.2));
  waitframe();
  waitframe();
  waitframe();
  var_cdca89bc3ffd7e2c thread function_2c2df09c995e041a(var_cdca89bc3ffd7e2c, undefined, target_ent, "player_predict", var_a5dd7a9cbd2fd168, getdvarfloat(@ "hash_a1eb5597414aac10", 0.2));
  waitframe();
  waitframe();
  waitframe();
  var_cdca89bc3ffd7e2c thread function_2c2df09c995e041a(var_cdca89bc3ffd7e2c, undefined, target_ent, "player_predict", var_a5dd7a9cbd2fd168 * -1, getdvarfloat(@ "hash_a1eb5597414aac10", 0.2));
  waitframe();
  waitframe();
  waitframe();
  var_cdca89bc3ffd7e2c thread function_2c2df09c995e041a(var_cdca89bc3ffd7e2c, undefined, target_ent, "player_predict_angular", undefined, getdvarfloat(@ "hash_a1eb5597414aac10", 0.2), {
    #var_8215c6ef87ee4328: 1
  });
  waitframe();
  waitframe();
  waitframe();
  var_cdca89bc3ffd7e2c thread function_2c2df09c995e041a(var_cdca89bc3ffd7e2c, undefined, target_ent, "player_direct", undefined, getdvarfloat(@ "hash_a1eb5597414aac10", 0.2));
}

function function_d5cfaf4180dda632(var_cdca89bc3ffd7e2c, target_ent) {
  var_cdca89bc3ffd7e2c function_786bb6aa1b76c7ee("hermes_aeth_launch", 1);
  var_cdca89bc3ffd7e2c thread utility::delaycall(0.5, &function_786bb6aa1b76c7ee, "hermes_aeth_launch", 0);
  var_cdca89bc3ffd7e2c thread function_2c2df09c995e041a(var_cdca89bc3ffd7e2c, undefined, target_ent, "player_direct", undefined, getdvarfloat(@ "hash_e9ca26f1cb721070", 0.4));
}

function private function_1acf062f485f2539(var_cdca89bc3ffd7e2c, target_ent) {
  var_cdca89bc3ffd7e2c endon(#"death");
  var_cdca89bc3ffd7e2c function_786bb6aa1b76c7ee("hermes_aeth_launch", 1);
  var_cdca89bc3ffd7e2c thread utility::delaycall(0.2, &function_786bb6aa1b76c7ee, "hermes_aeth_launch", 0);
  var_cdca89bc3ffd7e2c thread function_2c2df09c995e041a(var_cdca89bc3ffd7e2c, undefined, target_ent, "player_predict", undefined, getdvarfloat(@ "hash_e9ca26f1cb721070", 0.4));
  waitframe();
  waitframe();
  waitframe();
  var_cdca89bc3ffd7e2c thread function_2c2df09c995e041a(var_cdca89bc3ffd7e2c, undefined, target_ent, "player_direct", undefined, getdvarfloat(@ "hash_e9ca26f1cb721070", 0.4));
}

function private function_407aaf6549225095(var_cdca89bc3ffd7e2c, target_ent) {
  var_cdca89bc3ffd7e2c endon(#"death");
  var_cdca89bc3ffd7e2c function_786bb6aa1b76c7ee("hermes_aeth_launch", 1);
  var_cdca89bc3ffd7e2c thread utility::delaycall(0.2, &function_786bb6aa1b76c7ee, "hermes_aeth_launch", 0);
  var_4f12195e09f98a31 = 0;
  var_33bc639b97d52a1f = getdvarfloat(@ "hash_9e1a0abbfdae8f6a", 800);

  if(self.var_59318df1b0262376 && distance2d(self.var_59318df1b0262376, target_ent.origin) < var_33bc639b97d52a1f) {
    var_4f12195e09f98a31 = 1;
  }

  offsets = function_3ec31c3bdcc032cf(var_cdca89bc3ffd7e2c, target_ent, var_4f12195e09f98a31);
  var_cdca89bc3ffd7e2c.var_db7ba2c78b17a0d8 = [];
  var_c8b77f6ef3f98721 = 0;

  while(var_c8b77f6ef3f98721 < offsets.size) {
    offset = offsets[var_c8b77f6ef3f98721];
    var_cdca89bc3ffd7e2c thread function_85d9d79082b00dee(var_cdca89bc3ffd7e2c, undefined, target_ent, "player_big_missile", offset, var_4f12195e09f98a31);
    var_c8b77f6ef3f98721 += 1;
  }

  var_cdca89bc3ffd7e2c utility::waittill_notify_or_timeout("hermes_fire_big_missile_queue", 10);
  var_13b1dbe7253b1ad = 0;

  while(var_13b1dbe7253b1ad < var_cdca89bc3ffd7e2c.var_db7ba2c78b17a0d8.size) {
    var_77607b1144bbfeee = var_cdca89bc3ffd7e2c.var_db7ba2c78b17a0d8[var_13b1dbe7253b1ad];
    var_cdca89bc3ffd7e2c notify("fire_missile_" + var_77607b1144bbfeee);
    waitframe();
    waitframe();
    waitframe();
    var_13b1dbe7253b1ad += 1;
  }

  var_cdca89bc3ffd7e2c.var_db7ba2c78b17a0d8 = [];
}

function private function_98ba5a96d62352c0(var_cdca89bc3ffd7e2c, origin) {
  if(!isalive(var_cdca89bc3ffd7e2c)) {
    return;
  }

  marker = spawnscriptable(var_cdca89bc3ffd7e2c.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_97aeb570cc679bbb, origin, (0, 0, 0));

  if(isDefined(marker)) {
    marker utility::function_32b24db3127bff40("target", "on");
    thread function_52bae1fb4b7900da(marker);
  }

  return marker;
}

function private function_52bae1fb4b7900da(marker) {
  marker endon(#"death");
  wait getdvarint(@ "hash_4a2c0ff601b05b3a", 15);

  if(isDefined(marker)) {
    marker freescriptable();
  }
}

function private function_98b98f0425abe272(target_ent, target_type, target_offset, var_fd3b6a086e0a5be6 = 1, var_f9a2b5ef7a5ca34f) {
  target_pos = undefined;

  switch (target_type) {
    case #"hash_fa69b8732be18414":
      target_pos = target_ent.origin;
      break;
    case #"hash_45ee819040d7aa8b":
    case #"hash_e685f1d4d46eddf2":
      var_df9adb69b75ff5f3 = undefined;
      var_d81449e55d7a21d4 = undefined;
      var_631938ab08153ea3 = target_ent.vehicle ?? (isPlayer(target_ent) ? target_ent getmovingplatformparent() : undefined) ?? target_ent;

      if(var_631938ab08153ea3 && var_631938ab08153ea3.vehicletype) {
        var_f6982bbbfb33f3f7 = var_631938ab08153ea3;
        var_df9adb69b75ff5f3 = var_f6982bbbfb33f3f7 vehicle_getvelocity();
        var_d81449e55d7a21d4 = var_f6982bbbfb33f3f7 vehicle_getangularvelocity();

        if(target_type == "player_predict_angular") {
          if(length(var_d81449e55d7a21d4) > 5) {
            target_pos = function_2f5381a0ce1ab124(var_f6982bbbfb33f3f7, var_df9adb69b75ff5f3, var_d81449e55d7a21d4);
            break;
          }
        }
      }

      if(isai(var_631938ab08153ea3) || isPlayer(var_631938ab08153ea3)) {
        if(!isDefined(var_df9adb69b75ff5f3)) {
          var_df9adb69b75ff5f3 = var_631938ab08153ea3 getvelocity();
        }
      }

      if(!isDefined(var_df9adb69b75ff5f3)) {
        var_df9adb69b75ff5f3 = (0, 0, 0);
      }

      target_speed = length2d(var_df9adb69b75ff5f3);

      if(target_type == "player_predict_angular" && var_f9a2b5ef7a5ca34f.var_8215c6ef87ee4328 && var_631938ab08153ea3) {
        var_d81449e55d7a21d4 = (0, 0, 90 * utility::array_random([-1, 1]));
        target_pos = function_2f5381a0ce1ab124(var_631938ab08153ea3, var_df9adb69b75ff5f3, var_d81449e55d7a21d4, var_fd3b6a086e0a5be6);
        break;
      }

      if(target_speed > 0) {
        target_dir = vectornormalize2(var_df9adb69b75ff5f3);
        var_60ec3c8f003e067e = [0, getdvarfloat(@ "hash_9b534438a7477f1c", 600)];
        var_5276967c9c2b3438 = [0, getdvarfloat(@ "hash_936b614ecf95d273", 1600)];
        var_2e398834110513e4 = math::remap(target_speed, var_60ec3c8f003e067e[0], var_60ec3c8f003e067e[1], var_5276967c9c2b3438[0], var_5276967c9c2b3438[1]);
        var_2e398834110513e4 = clamp(var_2e398834110513e4, var_5276967c9c2b3438[0], var_5276967c9c2b3438[1]);
        var_2e398834110513e4 *= var_fd3b6a086e0a5be6;
        target_pos = var_631938ab08153ea3.origin + target_dir * var_2e398834110513e4;
        var_deab5802d35c7830 = getclosestpointonnavmesh(target_pos);

        if(!var_deab5802d35c7830 || distance2d(target_pos, var_deab5802d35c7830) > 100) {
          target_pos = var_631938ab08153ea3.origin + target_dir * var_2e398834110513e4 * randomfloatrange(0.1, 0.25);
        }
      } else {
        target_pos = var_631938ab08153ea3.origin;
      }

      break;
    case #"hash_d72141939fe01ea6":
      if(!self.var_59318df1b0262376) {
        target_pos = target_ent.origin;
        break;
      }

      var_e58f0aeccf7df5fe = vectornormalize2(target_ent.origin - self.var_59318df1b0262376);
      var_5164f8ec38e0ff5 = getdvarfloat(@ "hash_9b96a15977d5679f", 1200);

      if(var_f9a2b5ef7a5ca34f.var_4f12195e09f98a31) {
        var_5164f8ec38e0ff5 = getdvarfloat(@ "hash_332512e30d77a724", 800);
      }

      target_pos = self.var_59318df1b0262376 + var_e58f0aeccf7df5fe * var_5164f8ec38e0ff5;
      break;
  }

  if(!target_pos) {
    return;
  }

  if(isvector(target_offset)) {
    target_pos += target_offset;
  }

  target_pos = utility::drop_to_ground(target_pos, 200, -1000, undefined, physics_createcontents(["physicscontents_playerclip"]), [target_ent, target_ent.vehicle]);

  if(function_9ffe93b9a4e48fee()) {
    sphere(target_pos, 10, (1, 0, 0));
    print3d(target_pos, "<dev string:x24>", (1, 0, 0));

    if(isvector(target_offset)) {
      line(target_pos - target_offset, target_pos, (1, 0, 0));
    }
  }

  return target_pos;
}

function private function_2f5381a0ce1ab124(ent, vel, var_56762fced3b8e6d6, var_fd3b6a086e0a5be6 = 1) {
  var_d3993625ff10299e = (math::degrees_to_radians(var_56762fced3b8e6d6[0]), math::degrees_to_radians(var_56762fced3b8e6d6[1]), math::degrees_to_radians(var_56762fced3b8e6d6[2]));
  var_d3993625ff10299e *= var_fd3b6a086e0a5be6;
  var_a9d5091b3b657bfc = vectorcross(var_d3993625ff10299e, vel) * -1 / lengthsquared(var_d3993625ff10299e);
  circle_center = ent.origin - var_a9d5091b3b657bfc;
  var_36eb8f8050a61d76 = length(var_d3993625ff10299e);
  assert(var_36eb8f8050a61d76 > 0);
  var_543a61e876c93093 = [0, math::degrees_to_radians(getdvarfloat(@ "hash_af6675f1ad1e05cc", 90))];
  var_51960c15c5c8ee5b = [0, math::degrees_to_radians(getdvarfloat(@ "hash_452995ac36d13a5e", 250))];
  var_47d0aebd6617877 = math::remap(var_36eb8f8050a61d76, var_543a61e876c93093[0], var_543a61e876c93093[1], var_51960c15c5c8ee5b[0], var_51960c15c5c8ee5b[1]);
  var_47d0aebd6617877 = clamp(var_47d0aebd6617877, var_51960c15c5c8ee5b[0], var_51960c15c5c8ee5b[1]);
  var_a9ab7400646be16c = math::radians_to_degrees(var_47d0aebd6617877);
  var_7d7e8773d826c4ea = var_a9d5091b3b657bfc * cos(var_a9ab7400646be16c) + vel * sin(var_a9ab7400646be16c);
  predicted_pos = circle_center + var_7d7e8773d826c4ea;

  if(function_9ffe93b9a4e48fee()) {
    col = (0.5, 0.3, 0);
    sphere(circle_center, 10, col);
    print3d(circle_center, "<dev string:x37>", col);
    utility::draw_circle(circle_center, length(var_a9d5091b3b657bfc), col);
  }

  return predicted_pos;
}

function private function_2c2df09c995e041a(var_cdca89bc3ffd7e2c, origin, target_ent, target_type, target_offset, var_af3256f700014f2f, var_f9a2b5ef7a5ca34f) {
  level endon(#"game_ended");

  if(namespace_899cc3c11244cf86::is_stunned(var_cdca89bc3ffd7e2c)) {
    return;
  }

  if(!isDefined(origin)) {
    origin = var_cdca89bc3ffd7e2c.var_e3f2f50815ed2452.origin + anglesToForward(var_cdca89bc3ffd7e2c.var_e3f2f50815ed2452.angles) * 100 + (0, 0, getdvarfloat(@ "hash_47c777bde50ebb72", 100));
  }

  ent = spawn("script_model", origin);

  if(!isDefined(ent)) {
    return;
  }

  ent setModel("tag_origin");

  if(function_9ffe93b9a4e48fee()) {
    ent thread function_f4734ff33dc86cdd();
  }

  var_77607b1144bbfeee = function_88c908982514abfb(var_cdca89bc3ffd7e2c);
  waitframe();
  waitframe();

  if(!isDefined(var_cdca89bc3ffd7e2c.var_e3f2f50815ed2452)) {
    if(ent) {
      ent delete();
    }

    return;
  }

  function_dd10358671f49680(var_cdca89bc3ffd7e2c, ent, var_cdca89bc3ffd7e2c.var_e3f2f50815ed2452, var_77607b1144bbfeee);
  var_a84b8ba7fab958ff = var_cdca89bc3ffd7e2c.var_e3f2f50815ed2452.origin;
  var_3a60ad0551db5ad9 = getdvarfloat(@ "hash_22731ba9dbbb788f", 2);
  var_d94a8867711faa7a = getdvarfloat(@ "hash_3734437dc2b6db34", 1);
  marker = undefined;
  var_12abcc2435b969db = undefined;
  var_ec88705c2f27e6a1 = 1500;
  var_b66b06f24b916cee = (0, 0, 0);
  var_cf07ed2025430bbe = gettime() + utility::function_4b74c15943231980(var_d94a8867711faa7a);
  var_880301b3569d5144 = gettime() + utility::function_4b74c15943231980(var_3a60ad0551db5ad9);
  var_9fe553f02abe8f39 = var_880301b3569d5144 + utility::function_4b74c15943231980(var_af3256f700014f2f ?? 0);
  var_29b52466896cd8e7 = gettime() + utility::function_4b74c15943231980(var_3a60ad0551db5ad9 * 2);

  if(var_af3256f700014f2f > 0 && var_cf07ed2025430bbe < var_9fe553f02abe8f39) {
    var_cf07ed2025430bbe = var_9fe553f02abe8f39;
  }

  if(var_cf07ed2025430bbe > var_9fe553f02abe8f39) {
    var_cf07ed2025430bbe = var_9fe553f02abe8f39;
  }

  var_eb76fdd0228017a8 = utility::function_6f5d2e1f1ff70482(var_29b52466896cd8e7 - var_cf07ed2025430bbe);
  var_c564a63c3780938 = math::remap(var_eb76fdd0228017a8, 0, 4.5, 0, 2);
  end_time = max(var_cf07ed2025430bbe, var_880301b3569d5144) + 100;

  while(gettime() < end_time || ent.origin != var_12abcc2435b969db) {
    var_ade15ab5f8fc1fbf = gettime() < var_880301b3569d5144;
    var_66646fcceb16b26f = gettime() >= var_880301b3569d5144;
    var_b91d8bced8dc5b0 = var_66646fcceb16b26f && !isDefined(marker);
    var_c7469d5e45ed1031 = gettime() >= var_cf07ed2025430bbe && !isDefined(marker);

    if(var_ade15ab5f8fc1fbf) {
      ent.origin = var_a84b8ba7fab958ff + (0, 0, getdvarfloat(@ "hash_f5b9b1af3155529", 3000)) + var_b66b06f24b916cee;

      if(isDefined(ent.missile)) {
        dist_to_target = distance(ent.missile.origin, ent.origin);

        if(dist_to_target < 500) {
          var_906cf9f77356d5d6 = utility::function_9e0df7b136ab833c() * var_ec88705c2f27e6a1;
          var_b66b06f24b916cee += var_906cf9f77356d5d6;
        }
      }
    }

    if(var_c7469d5e45ed1031) {
      var_12abcc2435b969db = function_98b98f0425abe272(target_ent, target_type, target_offset, var_c564a63c3780938, var_f9a2b5ef7a5ca34f);

      if(var_12abcc2435b969db) {
        marker = function_98ba5a96d62352c0(var_cdca89bc3ffd7e2c, var_12abcc2435b969db);
      }
    } else if(var_b91d8bced8dc5b0) {
      var_12abcc2435b969db = function_98b98f0425abe272(target_ent, target_type, target_offset, var_c564a63c3780938, var_f9a2b5ef7a5ca34f);
    }

    if(var_66646fcceb16b26f && var_12abcc2435b969db) {
      new_origin = math::function_b642fd3e37ae7eb4(ent.origin, var_12abcc2435b969db, getdvarfloat(@ "hash_9c79e2e80934a9c3", 500));

      if(isDefined(ent.missile) && isDefined(new_origin)) {
        dist_to_target = distance(ent.missile.origin, new_origin);
        var_ba2f006234ab4d57 = 500;

        if(dist_to_target < var_ba2f006234ab4d57) {
          var_906cf9f77356d5d6 = vectorNormalize(new_origin - ent.missile.origin) * var_ba2f006234ab4d57;
          new_origin += var_906cf9f77356d5d6;
        }
      }

      if(new_origin) {
        ent.origin = new_origin;
      }
    }

    waitframe();
  }

  while(isDefined(ent) && isDefined(ent.missile)) {
    dist_to_target = distance(ent.origin, ent.missile.origin);

    if(dist_to_target < 300) {
      ent.missile setmagicgrenadecollision(1);
    }

    waitframe();
  }

  while(isDefined(ent.missile)) {
    waitframe();
  }

  ent delete();
  var_cdca89bc3ffd7e2c notify("cleanup_missile_" + var_77607b1144bbfeee);

  if(isDefined(marker)) {
    marker freescriptable();
  }
}

function private function_85d9d79082b00dee(var_cdca89bc3ffd7e2c, origin, target_ent, target_type, target_offset, var_4f12195e09f98a31) {
  if(namespace_899cc3c11244cf86::is_stunned(var_cdca89bc3ffd7e2c)) {
    return;
  }

  if(!isDefined(origin)) {
    origin = var_cdca89bc3ffd7e2c.var_8361d0196aa3fa4f.origin + anglesToForward(var_cdca89bc3ffd7e2c.var_8361d0196aa3fa4f.angles) * 100 + (0, 0, getdvarfloat(@ "hash_47c777bde50ebb72", 100));
  }

  ent = spawn("script_model", origin);

  if(!isDefined(ent)) {
    return;
  }

  ent setModel("tag_origin");

  if(function_9ffe93b9a4e48fee()) {
    ent thread function_f4734ff33dc86cdd();
  }

  var_c564a63c3780938 = 0;
  var_12abcc2435b969db = function_98b98f0425abe272(target_ent, target_type, target_offset, var_c564a63c3780938, {
    #var_4f12195e09f98a31: var_4f12195e09f98a31
  });
  marker = function_98ba5a96d62352c0(var_cdca89bc3ffd7e2c, var_12abcc2435b969db);
  var_77607b1144bbfeee = function_88c908982514abfb(var_cdca89bc3ffd7e2c);

  if(!isDefined(var_cdca89bc3ffd7e2c.var_db7ba2c78b17a0d8)) {
    var_cdca89bc3ffd7e2c.var_db7ba2c78b17a0d8 = [];
  }

  var_cdca89bc3ffd7e2c.var_db7ba2c78b17a0d8[var_cdca89bc3ffd7e2c.var_db7ba2c78b17a0d8.size] = var_77607b1144bbfeee;
  var_cdca89bc3ffd7e2c waittill("fire_missile_" + var_77607b1144bbfeee);
  var_77607b1144bbfeee = function_dd10358671f49680(var_cdca89bc3ffd7e2c, ent, var_cdca89bc3ffd7e2c.var_8361d0196aa3fa4f, var_77607b1144bbfeee);
  var_a84b8ba7fab958ff = var_cdca89bc3ffd7e2c.var_8361d0196aa3fa4f.origin;
  end_time = gettime() + 100;

  while(gettime() < end_time || ent.origin != var_12abcc2435b969db) {
    new_origin = math::function_b642fd3e37ae7eb4(ent.origin, var_12abcc2435b969db, getdvarfloat(@ "hash_66700c5520a798d9", 500));

    if(isDefined(ent.missile)) {
      dist_to_target = distance(ent.missile.origin, new_origin);
      var_ba2f006234ab4d57 = 500;

      if(dist_to_target < var_ba2f006234ab4d57) {
        var_906cf9f77356d5d6 = vectorNormalize(new_origin - ent.missile.origin) * var_ba2f006234ab4d57;
        new_origin += var_906cf9f77356d5d6;
      }
    }

    ent.origin = new_origin;
    waitframe();
  }

  while(isDefined(ent) && isDefined(ent.missile)) {
    dist_to_target = distance(ent.origin, ent.missile.origin);

    if(dist_to_target < 500) {
      ent.missile setmagicgrenadecollision(1);
    }

    waitframe();
  }

  while(isDefined(ent.missile)) {
    waitframe();
  }

  ent delete();
  var_cdca89bc3ffd7e2c notify("cleanup_missile_" + var_77607b1144bbfeee);

  if(isDefined(marker)) {
    marker freescriptable();
  }
}

function private function_88c908982514abfb(var_cdca89bc3ffd7e2c) {
  if(!isDefined(var_cdca89bc3ffd7e2c.var_77607b1144bbfeee)) {
    var_cdca89bc3ffd7e2c.var_77607b1144bbfeee = 0;
  }

  var_cdca89bc3ffd7e2c.var_77607b1144bbfeee += 1;
  var_77607b1144bbfeee = var_cdca89bc3ffd7e2c.var_77607b1144bbfeee;
  return var_77607b1144bbfeee;
}

function private function_dd10358671f49680(var_cdca89bc3ffd7e2c, target_ent, turret, var_77607b1144bbfeee) {
  if(!turret.var_4667b6e3a88bbfc2.size) {
    return;
  }

  var_26c1181268644f12 = turret.var_4667b6e3a88bbfc2[var_77607b1144bbfeee % turret.var_4667b6e3a88bbfc2.size];
  var_4cd753c1f21d1cbc = (randomfloatrange(var_26c1181268644f12.var_e889fb35b6c39153 * -1, var_26c1181268644f12.var_e889fb35b6c39153), 0, 0);
  turret linkTo(var_cdca89bc3ffd7e2c, var_26c1181268644f12.tag, var_26c1181268644f12.origin_offset, var_26c1181268644f12.angle_offset + var_4cd753c1f21d1cbc);
  thread function_88ef2e8044cd07d8(var_cdca89bc3ffd7e2c, target_ent, turret, var_77607b1144bbfeee);
  turret shootturret();
  return var_77607b1144bbfeee;
}

function private function_88ef2e8044cd07d8(var_cdca89bc3ffd7e2c, target_ent, turret, var_77607b1144bbfeee) {
  var_cdca89bc3ffd7e2c endon(#"death");
  var_cdca89bc3ffd7e2c endon("cleanup_missile_" + var_77607b1144bbfeee);
  turret waittill(#"turret_fire", missile);

  if(isDefined(missile)) {
    missile utility::function_32b24db3127bff40("launch", "active");
    missile utility::function_32b24db3127bff40("trail", "active");
    missile missile_settargetEnt(target_ent);
    missile setmagicgrenadecollision(0);
    target_ent.missile = missile;
    missile.owner = var_cdca89bc3ffd7e2c;
    missile.var_2a10eeffc2e8566e = 1;
    missile endon(#"death");
    var_cdca89bc3ffd7e2c waittill(#"hash_ce9a5bbc5b4c6bd");

    if(missile) {
      missile delete();
    }
  }
}

function private function_9521404c516da58c(var_cdca89bc3ffd7e2c) {
  target = var_cdca89bc3ffd7e2c.enemy;

  if(var_cdca89bc3ffd7e2c utility::ent_flag("head_state_recently_changed")) {
    target = var_cdca89bc3ffd7e2c.var_8e5c74439fd70703 ?? target;
  }

  if(target.vehicletype) {
    target = target.owner;
  }

  return target;
}

function function_34d6e4864dfb6880(var_cdca89bc3ffd7e2c) {
  return var_cdca89bc3ffd7e2c.var_5c1f307efe50278a;
}

function private function_3ec31c3bdcc032cf(var_cdca89bc3ffd7e2c, target, var_4f12195e09f98a31) {
  var_ee6433c31961982d = vectornormalize2(target.origin - var_cdca89bc3ffd7e2c.origin);
  var_f8ab0f1a9c68219c = vectorcross(var_ee6433c31961982d, (0, 0, 1));
  var_c98238e8db9e818f = getdvarfloat(@ "hash_2cdf127ef5fe9166", 400);
  offsets = [(0, 0, 0)];

  if(!var_4f12195e09f98a31) {
    offsets[offsets.size] = var_ee6433c31961982d * var_c98238e8db9e818f;
    offsets[offsets.size] = var_ee6433c31961982d * var_c98238e8db9e818f * 2;
    offsets[offsets.size] = var_ee6433c31961982d * var_c98238e8db9e818f * 3;
  } else {
    offsets[offsets.size] = var_ee6433c31961982d * var_c98238e8db9e818f * -1;
    offsets[offsets.size] = var_ee6433c31961982d * var_c98238e8db9e818f * -2;
    offsets[offsets.size] = var_ee6433c31961982d * var_c98238e8db9e818f * -3;
  }

  var_af2b1b1af43f7c1d = -1;

  while(var_af2b1b1af43f7c1d <= 1) {
    if(!var_4f12195e09f98a31) {
      offsets[offsets.size] = var_f8ab0f1a9c68219c * var_c98238e8db9e818f * var_af2b1b1af43f7c1d + var_ee6433c31961982d * var_c98238e8db9e818f * 2;
      offsets[offsets.size] = var_f8ab0f1a9c68219c * var_c98238e8db9e818f * var_af2b1b1af43f7c1d * 2 + var_ee6433c31961982d * var_c98238e8db9e818f * 2;
    } else {
      offsets[offsets.size] = var_f8ab0f1a9c68219c * var_c98238e8db9e818f * var_af2b1b1af43f7c1d + var_ee6433c31961982d * var_c98238e8db9e818f * -2;
      offsets[offsets.size] = var_f8ab0f1a9c68219c * var_c98238e8db9e818f * var_af2b1b1af43f7c1d * 2 + var_ee6433c31961982d * var_c98238e8db9e818f * -2;
    }

    offsets[offsets.size] = var_f8ab0f1a9c68219c * var_c98238e8db9e818f * var_af2b1b1af43f7c1d;
    offsets[offsets.size] = var_f8ab0f1a9c68219c * var_c98238e8db9e818f * var_af2b1b1af43f7c1d * 2;
    offsets[offsets.size] = var_f8ab0f1a9c68219c * var_c98238e8db9e818f * var_af2b1b1af43f7c1d * 3;
    offsets[offsets.size] = var_f8ab0f1a9c68219c * var_c98238e8db9e818f * var_af2b1b1af43f7c1d * 4;
    offsets[offsets.size] = var_f8ab0f1a9c68219c * var_c98238e8db9e818f * var_af2b1b1af43f7c1d * 1.5 - var_ee6433c31961982d * var_c98238e8db9e818f;
    offsets[offsets.size] = var_f8ab0f1a9c68219c * var_c98238e8db9e818f * var_af2b1b1af43f7c1d * 2.5 - var_ee6433c31961982d * var_c98238e8db9e818f;
    offsets[offsets.size] = var_f8ab0f1a9c68219c * var_c98238e8db9e818f * var_af2b1b1af43f7c1d * 2 - var_ee6433c31961982d * var_c98238e8db9e818f * 2;
    offsets[offsets.size] = var_f8ab0f1a9c68219c * var_c98238e8db9e818f * var_af2b1b1af43f7c1d * 3 - var_ee6433c31961982d * var_c98238e8db9e818f * 2;
    offsets[offsets.size] = var_f8ab0f1a9c68219c * var_c98238e8db9e818f * var_af2b1b1af43f7c1d * 1.5 + var_ee6433c31961982d * var_c98238e8db9e818f;
    offsets[offsets.size] = var_f8ab0f1a9c68219c * var_c98238e8db9e818f * var_af2b1b1af43f7c1d * 2.5 + var_ee6433c31961982d * var_c98238e8db9e818f;
    offsets[offsets.size] = var_f8ab0f1a9c68219c * var_c98238e8db9e818f * var_af2b1b1af43f7c1d * 3.5 + var_ee6433c31961982d * var_c98238e8db9e818f;
    offsets[offsets.size] = var_f8ab0f1a9c68219c * var_c98238e8db9e818f * var_af2b1b1af43f7c1d * 3 + var_ee6433c31961982d * var_c98238e8db9e818f * 2;
    offsets[offsets.size] = var_f8ab0f1a9c68219c * var_c98238e8db9e818f * var_af2b1b1af43f7c1d * 3.5 - var_ee6433c31961982d * var_c98238e8db9e818f;
    var_af2b1b1af43f7c1d += 2;
  }

  return offsets;
}

function private function_27e45ab205de1957(damage, attacker, weapon, mod, vpoint) {
  original_damage = damage;

  if(isexplosivedamagemod(mod) || mod == "MOD_IMPACT") {
    var_f1b807e36f506e21 = distance2d(vpoint, self.origin);

    if(self.vehicle) {
      if(!self.var_da9b6be11a3d40b6) {
        damage = 0;
      }

      if(vehicle_occupancy::get_driver(self.vehicle, 1) === self) {
        damage *= 0.4;

        if(attacker.var_1f06e3db65f4de8c) {
          damage *= attacker.var_1f06e3db65f4de8c;
        }
      } else if(self isinvehicleleanout()) {
        damage *= 0.75;
      } else {
        damage *= attacker.var_15b3c7c5e5bc403a ?? 0.25;

        if(utility::ent_flag("hermes_vehice_passenger_safe_from_damage")) {
          damage = 0;
        }
      }

      if(var_f1b807e36f506e21 > 150) {
        damage *= 0.25;
      }

      if(self.vehicle.var_e2c27eded7998a2c && !utility::time_has_passed(self.vehicle.var_e2c27eded7998a2c, 10)) {
        damage *= 0.25;
      }

      if(function_9ffe93b9a4e48fee()) {
        line(self.origin, vpoint, (1, 0, 0));
        print3d(vpoint, "<dev string:x55>" + var_f1b807e36f506e21, (1, 0, 0));
        iprintlnbold("<dev string:x5c>" + var_f1b807e36f506e21);
      }
    } else if(utility::ent_flag("hermes_exit_vehicle_recently")) {
      damage *= 0.5;
    } else {
      var_61b0305108acb8a2 = self.health / self.maxhealth < 0.5;
      var_17dbb6bcf8f146bd = self.armorhealth <= 0 && self.maxhealth <= 150;
      var_afca370e0ee2aca5 = (!attacker.var_e3369664b5e43878 || utility::time_has_passed(attacker.var_e3369664b5e43878, 1)) && !attacker utility::ent_flag("hermes_big_missile_attack");

      if((var_61b0305108acb8a2 || var_17dbb6bcf8f146bd) && var_afca370e0ee2aca5 && !self.var_bd523ebcb3040531) {
        if(var_f1b807e36f506e21 > 150) {
          damage = 0;
        }

        if(function_9ffe93b9a4e48fee()) {
          line(self.origin, vpoint, (1, 0, 0));
          print3d(vpoint, "<dev string:x55>" + var_f1b807e36f506e21, (1, 0, 0));
        }
      }
    }

    var_1bd9394ece3f584 = 1;

    if(!self.vehicle || vehicle_occupancy::get_driver(self.vehicle, 1) === self) {
      if(damage < original_damage) {
        self playRumbleOnEntity("damage_med");
        self function_1424d4f7ff5404c5(0.2 * var_1bd9394ece3f584, 0.1 * var_1bd9394ece3f584, 0.05 * var_1bd9394ece3f584, 0.5, vpoint, 50, 300, 600);
      } else {
        self playRumbleOnEntity("damage_heavy");
        self earthquakeforplayer(0.5 * var_1bd9394ece3f584, 0.5, vpoint, 600);
      }
    }
  }

  return damage;
}

function private function_9ffe93b9a4e48fee() {
  return getdvarint(@ "hash_127f3147ce2034df", 0) > 0;
}

function private function_ae00e9fafdcbd63d() {
  devgui::function_9082edeb5db93280("<dev string:x6b>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x83>", "<dev string:x91>", &function_621287b438b36981, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:xa6>", "<dev string:xbb>" + "<dev string:xd1>", &function_5e7057c6d76bfd3e);
  devgui::function_cd4e263c1f3018ae("<dev string:xdf>", "<dev string:xbb>" + "<dev string:xf5>", &function_5e7057c6d76bfd3e);
  devgui::function_cd4e263c1f3018ae("<dev string:x104>", "<dev string:xbb>" + "<dev string:x127>", &function_5e7057c6d76bfd3e);
  devgui::function_cd4e263c1f3018ae("<dev string:x13e>", "<dev string:xbb>" + "<dev string:xd1>" + "<dev string:x15c>", &function_5e7057c6d76bfd3e);
  devgui::function_cd4e263c1f3018ae("<dev string:x15f>", "<dev string:xbb>" + "<dev string:xf5>" + "<dev string:x15c>", &function_5e7057c6d76bfd3e);
  devgui::function_cd4e263c1f3018ae("<dev string:x17e>", "<dev string:x1be>", &function_2949633382cf1b8e);
  devgui::function_cd4e263c1f3018ae("<dev string:x1dd>", "<dev string:x211>", &function_ed4d76487c311b9c);
  devgui::function_cd4e263c1f3018ae("<dev string:x236>", "<dev string:x254>", &function_1fb7f0844ef82063);
  devgui::function_cd4e263c1f3018ae("<dev string:x279>", "<dev string:x2a0>", &function_ee758d6c7ab364f7);
  devgui::function_77df7fe7dd273e10();

  if(function_9ffe93b9a4e48fee()) {
    level thread function_7701898380a9ed18();
  }
}

function private function_621287b438b36981(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x2c8>", @ "hash_127f3147ce2034df");

  if(function_9ffe93b9a4e48fee()) {
    level thread function_7701898380a9ed18();
    return;
  }

  level notify(#"hash_eaba9cf72d34d13f");
}

function private function_5e7057c6d76bfd3e(params) {
  type = params[0];
  var_d486a80814de061 = params[1] ? int(params[1]) > 0 : 0;
  missile = undefined;
  var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x2dd>");
  target_pos = level.players[0].origin;
  target_ent = level.players[0];
  var_cdca89bc3ffd7e2c thread function_2c2df09c995e041a(var_cdca89bc3ffd7e2c, undefined, target_ent, type, undefined, var_d486a80814de061 ? getdvarfloat(@ "hash_e9ca26f1cb721070", 0.4) : undefined);
}

function private function_2949633382cf1b8e(params) {
  var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x2dd>");
  target_pos = level.players[0].origin;
  target_ent = level.players[0];
  function_d507eef555f214a2(var_cdca89bc3ffd7e2c, target_ent);
}

function private function_ed4d76487c311b9c(params) {
  var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x2dd>");
  target_pos = level.players[0].origin;
  target_ent = level.players[0];
  function_1acf062f485f2539(var_cdca89bc3ffd7e2c, target_ent);
}

function private function_1fb7f0844ef82063(params) {
  var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x2dd>");
  function_78eea92dd36a3693(var_cdca89bc3ffd7e2c);
}

function private function_ee758d6c7ab364f7(params) {
  var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x2dd>");
  target_ent = level.players[0];
  function_407aaf6549225095(var_cdca89bc3ffd7e2c, target_ent);
  wait 4;
  var_cdca89bc3ffd7e2c notify(#"hermes_fire_big_missile_queue");
}

function private function_f4734ff33dc86cdd() {
  self endon(#"death");

  while(true) {
    if(!function_9ffe93b9a4e48fee()) {
      waitframe();
      continue;
    }

    sphere(self.origin, 10, (1, 0, 0));
    waitframe();
  }
}

function private function_7701898380a9ed18() {
  level endon(#"hash_eaba9cf72d34d13f");

  while(true) {
    var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x2dd>");

    if(!isDefined(var_cdca89bc3ffd7e2c)) {
      waitframe();
      continue;
    }

    waitframe();
  }
}

# /