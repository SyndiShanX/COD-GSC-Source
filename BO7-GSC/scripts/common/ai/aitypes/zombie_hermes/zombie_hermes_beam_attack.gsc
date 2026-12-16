/*********************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_beam_attack.gsc
*********************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_metabones.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace namespace_cd094b8e28ba2620;

function function_c656aff8b16e1569(aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(settings)) {
    utility::add_fx("hermes_beam_vfx", settings.beamvfx);
  }
}

function function_3b8941826f6f2e84() {
  self.var_ce0cbecb956df99e = undefined;
  self.var_425631ac00d4c968 = spawn("script_model", self.origin);
  self.var_425631ac00d4c968 setModel(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f4615ecafed1394d);
  thread utility::delete_on_death(self.var_425631ac00d4c968);
  self.var_a3cc86d40e6324d8 = spawn("script_model", self.origin);
  self.var_a3cc86d40e6324d8 setModel("tag_origin");
  thread utility::delete_on_death(self.var_a3cc86d40e6324d8);
  self.var_a48163c16d11e1b1 = &function_623021c0cbd61e82;
  self.var_ed249d811e1a617b = 0;

  function_e3ff349de845c538();
}

function function_654beea3d555c3e0(taskid, params) {
  if(getdvarint(@ "hash_568ab0ad9ede984e", 0) > 0) {
    return anim.success;
  }

  if(getdvarint(@ "hash_26afea0b2c9943e5", 0) > 0) {
    return anim.failure;
  }

  if(self.var_3196011060b46013 != 3) {
    return anim.failure;
  }

  return anim.success;
}

function function_e93e0c197f13292a(taskid, params) {
  ent = self.enemy;

  if(!isDefined(ent)) {
    return anim.failure;
  }

  if(getdvarint(@ "hash_568ab0ad9ede984e", 0) > 0) {
    return anim.success;
  }

  if(getdvarint(@ "hash_26afea0b2c9943e5", 0) > 0) {
    return anim.failure;
  }

  if(gettime() < self.var_50784dd4712a9afe) {
    return anim.failure;
  }

  if(self.var_3196011060b46013 != 3) {
    return anim.failure;
  }

  if(utility::ent_flag("hermes_gamera_spin")) {
    return anim.failure;
  }

  if(utility::ent_flag("hermes_new_phase_set_recently")) {
    return anim.failure;
  }

  head = function_a9a35e4caaf967d4();

  if(!isDefined(head)) {
    return anim.failure;
  }

  return anim.success;
}

function function_42b958853c0a929b(taskid, params) {
  ent = self.enemy;

  if(!isDefined(ent)) {
    return anim.failure;
  }

  charge_time = getdvarint(@ "hash_2a64048e75c66c5", 10000);
  var_2243e7c951f9b0f1 = 2;

  if(self.var_ed249d811e1a617b > var_2243e7c951f9b0f1) {
    var_45b1d294f6507ded = getdvarint(@ "hash_c7b62c95a7d3461a", 5000);
    var_62e800b6ade49a0b = getdvarint(@ "hash_e53d923b08dcbe05", 1500);
    charge_time = clamp(charge_time - var_62e800b6ade49a0b * (self.var_ed249d811e1a617b - var_2243e7c951f9b0f1), var_45b1d294f6507ded, charge_time);
  }

  self.var_32335744efc85bef = gettime() + charge_time;
  self.var_8bcf69dec50b01c9 = function_a9a35e4caaf967d4();

  if(!self.var_8bcf69dec50b01c9) {
    return anim.failure;
  }

  asm::function_7256f5ba459c840b("beam_attack_in");
  self function_786bb6aa1b76c7ee("in_beam_charge", 1);
  utility::function_7c10ea82c1e305b8(self.var_8bcf69dec50b01c9 + "_beam", "charge");
  function_776d4b87249cbbbf();
  return anim.success;
}

function function_1529aea53b264e2c(taskid, params) {
  ent = self.enemy;

  if(!isDefined(ent)) {
    return anim.failure;
  }

  if(self getaiblackboarddynamic("hermes_stunned") > 0) {
    return anim.failure;
  }

  if(self.var_a1b7a38728db98eb && !utility::time_has_passed(self.var_a1b7a38728db98eb, 0.1)) {
    return anim.failure;
  }

  if(!namespace_1f09b8ce1a35ed60::function_579ea20e41126f88(self.var_8bcf69dec50b01c9)) {
    return anim.failure;
  }

  if(gettime() < self.var_32335744efc85bef) {
    target_angles = vectortoangles(ent.origin - self.origin);
    var_b8d38d811bdbb4d3 = namespace_1f09b8ce1a35ed60::function_fd9c57b4e99c1b3e(self.var_8bcf69dec50b01c9);
    var_575d70818faf2548 = self gettagangles(var_b8d38d811bdbb4d3)[1];
    var_80283ae455a3cc1c = var_575d70818faf2548;
    diff = angleclamp180(target_angles[1] - var_80283ae455a3cc1c);
    var_cec8768d0c11b673 = utility::sign(diff);
    turnrate = getdvarfloat(@ "hash_3d39e1dbd4ab7dbc", 30);
    var_91091275e35d5dc3 = 5;
    turnrate *= clamp(math::remap(abs(diff), 0, var_91091275e35d5dc3, 0.1, 1), 0.1, 1);
    new_yaw = self.angles[1] + var_cec8768d0c11b673 * turnrate * level.framedurationseconds;
    new_angles = (self.angles[0], new_yaw, self.angles[2]);
    self forceteleport(self.origin, new_angles);

    if(function_62eea6d7453a70c5()) {
      print3d(self.origin + (0, 0, 200), "<dev string:x24>" + self.var_32335744efc85bef - gettime(), (1, 0, 0));
    }

    return anim.running;
  }

  return anim.success;
}

function function_cfa9918d0ed89a9c(taskid, params) {
  if(gettime() >= self.var_32335744efc85bef) {
    self.var_ed249d811e1a617b = 0;
  } else {
    var_d309a467ac11aa0f = getdvarfloat(@ "hash_ea4d088ab7b02776", 5000);
    self.var_50784dd4712a9afe = gettime() + var_d309a467ac11aa0f;

    if(!self.var_bba8c3d43b9de7d7) {
      self.var_ed249d811e1a617b++;
    }
  }

  self.var_32335744efc85bef = undefined;
  self function_f2df0257c63f229("in_beam_charge");
  utility::function_7c10ea82c1e305b8(self.var_8bcf69dec50b01c9 + "_beam", "off");
  return anim.success;
}

function function_277ddf05ff26042f(taskid, params) {
  var_4818d2d63b4d59bf = getdvarint(@ "hash_6fd05b15c221211a", 7000);
  self.var_3bc73d5ea0f7027c = gettime() + var_4818d2d63b4d59bf;
  self.var_286a36ad72c54d05 = gettime();
  self.var_e8beaa83c3e74bb6 = getdvarfloat(@ "hash_990ae64055ab7f96", 1);
  self.var_b564656008aeb677 = self.var_e8beaa83c3e74bb6;
  self.var_f598ad1d18862980 = 0;
  self.var_684ae2a15cda892c = 0.01;
  self.var_2f0f901ad6e6e5bd = 1;
  level callback::callback("vo_shadow_soul_beam_attack");
  utility::ent_flag_set("hermes_beaming");
  self function_786bb6aa1b76c7ee("in_beam_attack", 1);
  utility::function_7c10ea82c1e305b8(self.var_8bcf69dec50b01c9 + "_beam", "on");

  if(!isDefined(self.var_8bcf69dec50b01c9)) {
    self.var_8bcf69dec50b01c9 = function_a9a35e4caaf967d4();
  }

  if(!self.var_8bcf69dec50b01c9) {
    return anim.failure;
  }

  thread utility::delaythread(0.3, &function_5eb13789f8d15c0c);
  return anim.success;
}

function function_e21d973452111ef0(taskid, params) {
  if(utility::ent_flag("hermes_gamera_spin")) {
    return anim.failure;
  }

  if(!self tagexists(namespace_1f09b8ce1a35ed60::function_fd9c57b4e99c1b3e(self.var_8bcf69dec50b01c9))) {
    return anim.failure;
  }

  if(!namespace_1f09b8ce1a35ed60::function_579ea20e41126f88(self.var_8bcf69dec50b01c9)) {
    return anim.failure;
  }

  if(self.var_ce0cbecb956df99e && self.var_ce0cbecb956df99e.var_7471a60b4fde86f7) {
    return anim.failure;
  }

  if(gettime() < self.var_3bc73d5ea0f7027c) {
    var_4c1cb74fbd599725 = self;
    self.var_e8beaa83c3e74bb6 = getdvarfloat(@ "hash_990ae64055ab7f96", 6);
    self.var_e89abc83c3bef894 = getdvarfloat(@ "hash_c7c99851887440dd", 1);
    accel = getdvarfloat(@ "hash_763e709c1f766c05", 1);
    target_angles = undefined;
    var_cec8768d0c11b673 = 1;
    ent = function_e8b70ddc1ddd4be1(self);

    if(ent) {
      var_e2c1af57196c0b57 = isPlayer(ent) ? ent getmovingplatformparent() : undefined;
      var_e88477d7eb370d4a = ent.vehicle || ent.vehicletype;

      if(utility::ent_flag("hermes_beam_hit_player_recently") && var_e88477d7eb370d4a) {
        accel = getdvarfloat(@ "hash_c8b19e9399cf006f", 0.5);
      }

      var_b12f7f2b8b9c73d7 = distance2d(ent.origin, self.origin);

      if(var_b12f7f2b8b9c73d7 < 500) {
        accel *= 3;
      }

      self.var_684ae2a15cda892c = accel;
      var_76ccb7468438a569 = math::remap(var_b12f7f2b8b9c73d7, 500, 1500, self.var_e8beaa83c3e74bb6, self.var_e89abc83c3bef894);
      var_f6ff9bd323f501e6 = clamp(var_76ccb7468438a569, self.var_e89abc83c3bef894, self.var_e8beaa83c3e74bb6);
      target_angles = vectortoangles(ent.origin - var_4c1cb74fbd599725.origin);
      var_b8d38d811bdbb4d3 = namespace_1f09b8ce1a35ed60::function_fd9c57b4e99c1b3e(self.var_8bcf69dec50b01c9);
      var_575d70818faf2548 = self gettagangles(var_b8d38d811bdbb4d3)[1];
      var_80283ae455a3cc1c = var_575d70818faf2548 + getdvarfloat(@ "hash_be5f2d73951367e4", 0);
      diff = angleclamp180(target_angles[1] - var_80283ae455a3cc1c);
      var_cec8768d0c11b673 = utility::sign(diff);
      var_91091275e35d5dc3 = getdvarfloat(@ "hash_d82582c9ef398186", 5);
      var_f6ff9bd323f501e6 *= clamp(math::remap(abs(diff), 0, var_91091275e35d5dc3, 0.1, 1), 0.1, 1);

      if(ent.vehicle && ent.vehicle isboosting()) {
        var_f6ff9bd323f501e6 *= getdvarfloat(@ "hash_19c0ca14054c3bed", 0.1);
      }
    } else {
      var_f6ff9bd323f501e6 = 0;
    }

    self.var_f598ad1d18862980 += var_cec8768d0c11b673 * self.var_684ae2a15cda892c;

    if(abs(self.var_f598ad1d18862980) > var_f6ff9bd323f501e6) {
      self.var_f598ad1d18862980 = math::function_b77296185c2d6c26(self.var_f598ad1d18862980, var_cec8768d0c11b673 * var_f6ff9bd323f501e6, self.var_684ae2a15cda892c);
    }

    new_yaw = var_4c1cb74fbd599725.angles[1] + self.var_f598ad1d18862980;

    if(target_angles) {
      if(anglesdelta((0, new_yaw, 0), (0, target_angles[1], 0)) <= abs(self.var_f598ad1d18862980)) {
        new_yaw = target_angles[1];
      }
    }

    new_angles = (var_4c1cb74fbd599725.angles[0], new_yaw, var_4c1cb74fbd599725.angles[2]);
    var_4c1cb74fbd599725 forceteleport(var_4c1cb74fbd599725.origin, new_angles);
    var_313395549b5025e1 = abs(new_yaw - var_4c1cb74fbd599725.angles[1]);
    self.var_b564656008aeb677 = min(self.var_b564656008aeb677, var_313395549b5025e1);
    self.var_b564656008aeb677 = min(self.var_b564656008aeb677 + self.var_684ae2a15cda892c, self.var_e8beaa83c3e74bb6);

    if(function_62eea6d7453a70c5()) {
      print3d(var_4c1cb74fbd599725.origin + (0, 0, 200), "<dev string:x41>" + var_313395549b5025e1, (1, 0, 0));
    }

    return anim.running;
  }

  return anim.success;
}

function function_ad6499e7e48cbc78(taskid, params) {
  self notify(#"hermes_beam_attack_terminate");
  var_d309a467ac11aa0f = getdvarfloat(@ "hash_ea4d088ab7b02776", 5000);
  var_d244414fcb33ce3 = 0;
  var_4a0533dc220b1c97 = vehicle_getarrayinradius(self.origin, 2000);

  foreach(vehicle in var_4a0533dc220b1c97) {
    if(vehicle utility::function_9f2c41c1dcc8c94("single", "vehicle_unusable")) {
      var_d244414fcb33ce3 = 1;
      continue;
    }

    var_d244414fcb33ce3 = 0;
    break;
  }

  if(var_d244414fcb33ce3) {
    var_d309a467ac11aa0f = getdvarfloat(@ "hash_115b32b4cfe4d17a", 7000);
  }

  self.var_50784dd4712a9afe = gettime() + var_d309a467ac11aa0f;
  utility::function_7c10ea82c1e305b8(self.var_8bcf69dec50b01c9 + "_beam", "off");
  self.var_425631ac00d4c968 utility::function_32b24db3127bff40("beam_target", "beam_target_off");
  utility::ent_flag_clear("hermes_beaming");
  self function_786bb6aa1b76c7ee("in_beam_attack", 0);
  self.var_8bcf69dec50b01c9 = undefined;
  return anim.success;
}

function private function_5eb13789f8d15c0c() {
  if(!self.var_8bcf69dec50b01c9) {
    return;
  }

  self.var_425631ac00d4c968 thread function_efe22a3acd67eefb(self);
  self.var_425631ac00d4c968 utility::function_32b24db3127bff40("beam_target", "beam_target_on");
  function_776d4b87249cbbbf();
  self.var_ce0cbecb956df99e = playfxontagsbetweenclients(utility::getfx("hermes_beam_vfx"), self.var_a3cc86d40e6324d8, "tag_origin", self.var_425631ac00d4c968, "tag_origin");

  if(isDefined(self.var_ce0cbecb956df99e)) {
    self.var_ce0cbecb956df99e namespace_9d8e359c3b1041e5::forcenetfieldhighlod_sharedfunc(1);
    self.var_ce0cbecb956df99e.var_2b0b441fd0a70659 = self.var_a3cc86d40e6324d8;
    self.var_ce0cbecb956df99e.target_ent = self.var_425631ac00d4c968;

    if(!isDefined(level.var_799248d6e9435274)) {
      level.var_799248d6e9435274 = [];
    }

    level.var_799248d6e9435274[level.var_799248d6e9435274.size] = self.var_ce0cbecb956df99e;
    level.var_799248d6e9435274 = function_5713d46873b29625(level.var_799248d6e9435274);
    thread utility::function_9a9165839779317f(self.var_ce0cbecb956df99e, "hermes_beam_attack_terminate");
  }

  thread function_fe79601f51c095e9();
}

function function_e8b70ddc1ddd4be1(var_cdca89bc3ffd7e2c) {
  enemies = var_cdca89bc3ffd7e2c function_f017e352a29a57a1(var_cdca89bc3ffd7e2c.origin, 4000, 1);

  foreach(enemy in enemies) {
    if(isDefined(enemy.vehicle)) {
      return enemy;
    }
  }

  return var_cdca89bc3ffd7e2c.enemy;
}

function private function_efe22a3acd67eefb(var_cdca89bc3ffd7e2c) {
  self endon(#"death");
  var_cdca89bc3ffd7e2c endon(#"hermes_beam_attack_terminate");
  var_a4ee08dc246b893f = getdvarfloat(@ "hash_8daee7115f003f3a", 3000);
  aim_offset = getdvarfloat(@ "hash_acb23a1246954e61", 100);
  var_273d51c17a5acf2 = var_a4ee08dc246b893f;

  while(true) {
    var_4c1cb74fbd599725 = var_cdca89bc3ffd7e2c;

    if(self.var_969b18d02e2ae5a5 && !utility::time_has_passed(self.var_969b18d02e2ae5a5, 0.25)) {
      self.origin = math::function_b642fd3e37ae7eb4(self.origin, self.var_c27c2431c8cafacc.origin, self.var_e36f197d6f01c100 * level.framedurationseconds);
    } else {
      var_a648afea39238b85 = function_e8b70ddc1ddd4be1(var_cdca89bc3ffd7e2c);

      if(isDefined(var_a648afea39238b85)) {
        var_b3dd8eee90061464 = math::remap(gettime(), var_cdca89bc3ffd7e2c.var_286a36ad72c54d05, var_cdca89bc3ffd7e2c.var_3bc73d5ea0f7027c, aim_offset * -1, aim_offset);
        var_273d51c17a5acf2 = min(distance2d(var_cdca89bc3ffd7e2c.var_a3cc86d40e6324d8.origin, var_a648afea39238b85.origin) + var_b3dd8eee90061464, var_a4ee08dc246b893f);
      }

      if(var_cdca89bc3ffd7e2c.var_8bcf69dec50b01c9) {
        forward_angles = var_cdca89bc3ffd7e2c gettagangles(namespace_1f09b8ce1a35ed60::function_fd9c57b4e99c1b3e(var_cdca89bc3ffd7e2c.var_8bcf69dec50b01c9));
        var_b97c5d609b2c2cdb = (0, forward_angles[1], 0);
        var_2432d72d93c0e6f9 = var_cdca89bc3ffd7e2c.var_a3cc86d40e6324d8.origin + anglesToForward(var_b97c5d609b2c2cdb) * var_273d51c17a5acf2 + (0, 0, 0);
        var_2432d72d93c0e6f9 = (var_2432d72d93c0e6f9[0], var_2432d72d93c0e6f9[1], var_a648afea39238b85.origin[2] ?? var_2432d72d93c0e6f9[2]);
        trace = trace::sphere_trace(var_cdca89bc3ffd7e2c.var_a3cc86d40e6324d8.origin, var_2432d72d93c0e6f9, 30, var_cdca89bc3ffd7e2c.var_2c7b11c81a3ee3b5["hermes_script_brushmodel"]);
        trace_pos = trace["position"];
        var_a18697377971e929 = math::function_b77296185c2d6c26(self.origin[2], trace_pos[2], getdvarfloat(@ "hash_76cfc7ebe4806be7", 300) * level.framedurationseconds);
        self.origin = (trace_pos[0], trace_pos[1], var_a18697377971e929);
      }
    }

    waitframe();
  }
}

function private function_a9a35e4caaf967d4() {
  var_33050bef0ed420ea = namespace_1f09b8ce1a35ed60::function_a2c92859bf1bf97(self);
  head = utility::array_random(var_33050bef0ed420ea);
  return head;
}

function private function_776d4b87249cbbbf() {
  self.var_a3cc86d40e6324d8 delete();
  self.var_a3cc86d40e6324d8 = spawn("script_model", self.origin);
  self.var_a3cc86d40e6324d8 setModel("tag_origin");
  thread utility::delete_on_death(self.var_a3cc86d40e6324d8);
  var_b8d38d811bdbb4d3 = namespace_1f09b8ce1a35ed60::function_fd9c57b4e99c1b3e(self.var_8bcf69dec50b01c9);

  if(self tagexists(var_b8d38d811bdbb4d3)) {
    self.var_a3cc86d40e6324d8 linkTo(self, var_b8d38d811bdbb4d3, (20, 0, -40), (0, 0, 0));
  }
}

function private function_fe79601f51c095e9() {
  self endon(#"death");
  self endon(#"hermes_beam_attack_terminate");
  var_cdca89bc3ffd7e2c = self;

  while(true) {
    start = var_cdca89bc3ffd7e2c.var_a3cc86d40e6324d8.origin;
    end = var_cdca89bc3ffd7e2c.var_425631ac00d4c968.origin;
    contents = physics_createcontents(["physicscontents_vehicle", "physicscontents_characterproxy"]);
    spherecasts = physics_spherecast(start, end, getdvarfloat(@ "hash_f35101db61949d31", 100), contents, var_cdca89bc3ffd7e2c, "physicsquery_all");

    foreach(spherecast in spherecasts) {
      ent = spherecast["entity"];

      if(ent.team == var_cdca89bc3ffd7e2c.team) {
        continue;
      }

      if(!isPlayer(ent) && !isai(ent) && !issentient(ent) && !ent.vehicletype) {
        continue;
      }

      if(ent utility::ent_flag("hermes_beam_hit")) {
        continue;
      }

      if(isPlayer(ent) && !ent.vehicle) {
        var_3ec52908101b4dca = 100;
        var_94104d9e85e69de2 = vectorNormalize(var_cdca89bc3ffd7e2c.origin - ent getEye());
        var_f5f71542ab259af5 = trace::ray_trace(ent getEye(), ent getEye() + var_94104d9e85e69de2 * var_3ec52908101b4dca);

        if(var_f5f71542ab259af5["fraction"] < 1) {
          continue;
        }
      }

      if(ent vehicle::is_vehicle()) {
        var_11973dfc7ae09bbd = distance(pointonsegmentnearesttopoint(start, end, ent.origin), ent.origin);
        var_4193955b25309ca2 = ent vehicle_getspeed() < 10 ? 170 : 100;

        if(var_11973dfc7ae09bbd > var_4193955b25309ca2) {
          continue;
        }
      }

      var_f170b524015f6863 = function_9d7bb6513c355e30(self, ent);
      ent dodamage(var_f170b524015f6863, spherecast["position"], var_cdca89bc3ffd7e2c, undefined, "MOD_PROJECTILE");
      ent utility::ent_flag_set("hermes_beam_hit");
      ent thread utility::ent_flag_clear_delayed("hermes_beam_hit", getdvarfloat(@ "hash_6e61d930ed881d6e", 0.35));

      if(ent.vehicletype) {
        var_d27c0536fb4f01c9 = vectorNormalize(end - start);
        var_f3329f47c5134ecc = getdvarfloat(@ "hash_90882467c2c959f2", 2000000);
        var_819900377c0b9478 = (0, 0, 0);
        force = var_d27c0536fb4f01c9 * var_f3329f47c5134ecc;

        if(lengthsquared(force) > 0) {
          ent vehphys_force(force, var_819900377c0b9478, 0.1);
        }
      }

      if(isPlayer(ent) && !var_cdca89bc3ffd7e2c utility::ent_flag("hermes_beam_hit_player_recently")) {
        var_cdca89bc3ffd7e2c utility::ent_flag_set("hermes_beam_hit_player_recently");
        var_cdca89bc3ffd7e2c thread utility::ent_flag_clear_delayed("hermes_beam_hit_player_recently", 2);
      }
    }

    waitframe();
  }
}

function private function_9d7bb6513c355e30(var_cdca89bc3ffd7e2c, target_ent) {
  if(target_ent.vehicle) {
    if(target_ent utility::ent_flag("hermes_vehice_passenger_safe_from_damage")) {
      return 0;
    }

    if(target_ent isinvehicleleanout()) {
      return getdvarfloat(@ "hash_4ea9d7029428dadc", 50);
    }

    return getdvarfloat(@ "hash_e23dee504974bcaf", 20);
  }

  if(target_ent.vehicletype) {
    return getdvarfloat(@ "hash_220df6c1cea4495d", 500);
  }

  return getdvarfloat(@ "hash_9c595e62e21bc352", 50);
}

function private function_623021c0cbd61e82(damageabsorbed, attacker, inflictor, smeansofdeath) {
  if(attacker utility::ent_flag("hermes_beaming")) {
    damageabsorbed *= 3;
  }

  return damageabsorbed;
}

function private function_62eea6d7453a70c5() {
  return getdvarint(@ "hash_36e78873fefdb22a", 0) > 0;
}

function private function_e3ff349de845c538() {
  devgui::function_9082edeb5db93280("<dev string:x50>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x68>", "<dev string:x73>", &function_6149f34c5e04867c, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x85>", "<dev string:x90>", &function_511980a4b2a22c68, 1);
  devgui::function_77df7fe7dd273e10();

  if(function_62eea6d7453a70c5()) {
    level thread function_2a5e3f3fecf1249f();
  }
}

function private function_6149f34c5e04867c(params) {
  devgui::function_3f8a26ec96988e80("<dev string:xa2>", @ "hash_36e78873fefdb22a");

  if(function_62eea6d7453a70c5()) {
    level thread function_2a5e3f3fecf1249f();
    return;
  }

  level notify(#"hash_24d7db437b33fa0a");
}

function private function_511980a4b2a22c68() {
  var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xb4>");

  if(!isDefined(var_cdca89bc3ffd7e2c)) {
    return;
  }

  var_cdca89bc3ffd7e2c notify(#"hermes_beam_attack_terminate");
  var_cdca89bc3ffd7e2c function_5eb13789f8d15c0c();
}

function private function_2a5e3f3fecf1249f() {
  level endon(#"hash_24d7db437b33fa0a");

  while(true) {
    var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xb4>");

    if(!isDefined(var_cdca89bc3ffd7e2c)) {
      waitframe();
      continue;
    }

    var_56a586e1a90728a7 = var_cdca89bc3ffd7e2c.var_8bcf69dec50b01c9;

    if(isDefined(var_56a586e1a90728a7) && isDefined(var_cdca89bc3ffd7e2c.var_a3cc86d40e6324d8)) {
      var_6608209e785d9778 = namespace_1f09b8ce1a35ed60::function_fd9c57b4e99c1b3e(var_56a586e1a90728a7);
      var_fe47f752eeaf7748 = var_cdca89bc3ffd7e2c gettagangles(var_6608209e785d9778);
      start = var_cdca89bc3ffd7e2c.var_a3cc86d40e6324d8.origin;
      target = var_cdca89bc3ffd7e2c.var_a3cc86d40e6324d8.origin + anglesToForward(var_fe47f752eeaf7748) * 500;
      line(start, target, (1, 0, 0));
      print3d(start + (0, 0, 50), "<dev string:xc2>" + var_56a586e1a90728a7, (1, 0, 0));
    }

    if(var_cdca89bc3ffd7e2c.var_a3cc86d40e6324d8) {
      sphere(var_cdca89bc3ffd7e2c.var_a3cc86d40e6324d8.origin, 10, (1, 0, 0), 1);
    }

    waitframe();
  }
}

# /