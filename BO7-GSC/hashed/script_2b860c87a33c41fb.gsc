/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2b860c87a33c41fb.gsc
**********************************************/

#using script_10c463ed17c36a94;
#using script_16ea1b94f0f381b3;
#using script_3badb8914eb5ac16;
#using script_3c1d9686de24f3f9;
#using script_70999ceed764d12f;
#using script_747a3e7e01d497c7;
#using script_760cebf63860db71;
#using script_7edf952f8921aa6b;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace zombie_aeon;

function precache(classname, aitypescriptbundle) {
  namespace_7bea111065a57544::precache(aitypescriptbundle);
  namespace_d04d766be51d04ca::precache(aitypescriptbundle);
}

function private function_34ebc247476ce26c(params) {
  namespace_83b3fe93c7a4b9b4::function_f50a10314e72caa1();
  callback::get_template(self.animsetname) callback::add(#"on_ai_killed", &function_462e8bdd6281a400);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_3d6885c7d4f1e99c);
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);

  function_ad01a0a5808792ce();
}

function function_f9f0b5eb64f494bd(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  callback::add("on_first_ai_init", &function_34ebc247476ce26c);
  namespace_83b3fe93c7a4b9b4::function_66e81c3fd801351d();
  namespace_7bea111065a57544::function_22b8808ea0f9491d();
  namespace_d04d766be51d04ca::function_2bf40e8914ebbf3d();
  namespace_eafdfed25a469c69::function_d9268321c44a9d50();
  self.allowfriendlyfire = 1;
  self.var_c1a14ef3b76e22c5 = 1;
  self.var_13518fb33ec73cc = 30;
  self.var_317816f65dd8fd6c = 2;
  self function_43a971093c992365(1);
  thread function_4a475f19d779822a();
  self.var_f72a3ccef9957883 = (0, 0, 0);
  self.var_746675bdf68bd4df = 0;
  self.var_9a917a7980b40a6a = 0;
  self.var_44230a4cf6857148 = 0;
  self.var_b3acbcff5266d658 = (0, 0, 0);
  self.var_6af71d680c211120 = (0, 0, 0);
  self.var_26166beeb9fc4cd9 = (0, 0, 0);
  self.var_e53d3e4c6139369b = (0, 0, 0);
  self.var_4f6fb0ccb871d72b = undefined;
  self.var_1e77de435a1981a7 = undefined;
  self.var_641746d3ac286b8 = playerphysicstrace(self.origin, self.origin - (0, 0, 2000));
  thread function_abf751e6db062da8();
  thread function_959e60b14bb719f9();
  zombie_utils::function_dfae6a5bd222c586(&function_f4933dd3e62ce521);
  self.mover = utility::spawn_model("tag_origin", self.origin, self.angles);
  self linktoblendtotag(self.mover, "tag_origin");
  thread initscriptable();
  return anim.success;
}

function function_a34a5a90d0c71e7b(var_ddbcffb6aedc34e3) {
  if(var_ddbcffb6aedc34e3) {
    if(!utility::ent_flag("scar_exposed")) {
      utility::ent_flag_set("scar_exposed");
      utility::function_7c10ea82c1e305b8("scar", "on");
      utility::ent_flag_clear("zm_mod_health_regen_disable");
      thread namespace_eafdfed25a469c69::function_351c63ac6de217fe(self, 3);
      thread function_8f65e828c494cb42();
      namespace_1b588bdb5b6833ae::function_8c601628d90d8c12(self, "combat_idle");
    }

    return;
  }

  if(utility::ent_flag("scar_exposed")) {
    utility::ent_flag_clear("scar_exposed");
    utility::ent_flag_set("zm_mod_health_regen_disable");
    utility::function_7c10ea82c1e305b8("scar", "off");
    namespace_1b588bdb5b6833ae::function_8c601628d90d8c12(self);
  }
}

function function_9c6c273abc4252f2(var_37f989f733c53ee1) {
  utility::ent_flag_set("damage_phase_intro");
  self playSound(#"hash_154994b6a13ec3db");
  wait var_37f989f733c53ee1;
  utility::ent_flag_clear("damage_phase_intro");
  function_a34a5a90d0c71e7b(1);
}

function function_71d11630a0dd05d5() {
  function_a34a5a90d0c71e7b(0);
  var_ac16d72b892ec66 = self.maxhealth * ((3 - self.var_c1a14ef3b76e22c5 + 1) * 0.33 + 0.01);
  var_dc6a063d8c9f2b8f = self.maxhealth * 0.003;
  thread function_b4012e7b44a2739b(var_ac16d72b892ec66, var_dc6a063d8c9f2b8f);
}

function function_7059b85a384fcc35() {
  thread function_6fe39ecfdc91cbab();
  thread function_c0874f13026965d9();
}

function private function_c0874f13026965d9() {
  self endon(#"death");
  self endon(#"hash_761775ec6a6d8c09");
  utility::ent_flag_wait("scar_exposed");
  utility::function_adae3a467e19ce3("scar_exposed");
  namespace_7bea111065a57544::function_f7c656e727e98246();
  self notify(#"hash_761775ec6a6d8c09");
}

function private function_6fe39ecfdc91cbab() {
  self endon(#"death");
  self endon(#"hash_761775ec6a6d8c09");
  self.var_50a50051d4bf03c7 = 0;
  var_5c002aff00d1b4ea = self.var_5c002aff00d1b4ea ?? 0;
  var_f83db376611adf7d = self.var_f83db376611adf7d ?? 5;
  var_e39fb7c8af189a24 = var_5c002aff00d1b4ea > 0;

  while(true) {
    wait 1;

    if(!self.enemy) {
      continue;
    }

    var_8320fffc859d9d6 = min(utility::get_alive_players(1).size + 1, 4);
    self.var_5882e5e64b6302a7 = function_5713d46873b29625(self.var_5882e5e64b6302a7);

    if(self.var_5882e5e64b6302a7.size < var_8320fffc859d9d6) {
      namespace_7bea111065a57544::function_8bbe02be5742aadb(getrandomnavpoint(self.origin, 500), self.angles);
      self.var_50a50051d4bf03c7++;

      if(var_e39fb7c8af189a24 && self.var_50a50051d4bf03c7 >= var_5c002aff00d1b4ea) {
        while(self.var_5882e5e64b6302a7.size > 0) {
          self.var_5882e5e64b6302a7 = function_5713d46873b29625(self.var_5882e5e64b6302a7);
          wait 0.5;
        }

        wait var_f83db376611adf7d;
        self.var_50a50051d4bf03c7 = 0;
      }

      continue;
    }

    wait self.var_bde601ee2e45c013;
  }
}

function private function_b4012e7b44a2739b(var_ac16d72b892ec66, var_dc6a063d8c9f2b8f) {
  self endon(#"death");
  var_ac16d72b892ec66 = int(var_ac16d72b892ec66);
  var_dc6a063d8c9f2b8f = int(max(var_dc6a063d8c9f2b8f, 1));

  while(self.health < var_ac16d72b892ec66) {
    self.health = int(min(self.health + var_dc6a063d8c9f2b8f, var_ac16d72b892ec66));
    level callback::callback("on_boss_progress_updated", {
      #maxhealth: self.maxhealth, #health: self.health
    });
    waitframe();
  }
}

function private function_abf751e6db062da8() {
  self endon(#"death");
  move_speed = getdvarfloat(@ "hash_61f9c0396ffc6fff", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.aeonmovespeed ?? 200);
  var_8588d15e84292ee8 = getdvarfloat(@ "hash_42e939058a68d804", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_78e789062b15af94 ?? 200);

  if(utility::ent_flag("scar_exposed")) {
    var_8588d15e84292ee8 *= getdvarfloat(@ "hash_495b4f290e7f329f", 1.5);
  }

  var_6c0ca86d89e90cb4 = getdvarfloat(@ "hash_52a5fea160bf48f0", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_32cafd75aff5f152 ?? 30);
  var_f2784f0a70733043 = getdvarfloat(@ "hash_371558881230b16b", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_9a63e8dc6adf3b15 ?? 15);
  var_6e92db75a989c541 = getdvarfloat(@ "hash_5636174d2aa4fdcd", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_8f127bbccfcb6d38 ?? 5000);
  var_48ee71281f56f926 = gettime();

  while(true) {
    waitframe();
    current_time = gettime();
    dt = (current_time - var_48ee71281f56f926) / 1000;
    var_48ee71281f56f926 = current_time;

    if(dt <= 0) {
      continue;
    }

    var_5e0d7bf8ae9e4681 = isDefined(self.var_1e77de435a1981a7);
    target_pos = self.var_1381b927a1ca5e8a;
    var_474e85bf19543d46 = utility::ent_flag("damage_phase_intro");
    var_a2119ded3af8f14 = var_474e85bf19543d46 || utility::ent_flag("scar_exposed");
    enemies = self function_f017e352a29a57a1(self.origin, var_6e92db75a989c541, 1);
    var_9d39da4ffba153f5 = enemies.size > 0;

    if(var_5e0d7bf8ae9e4681) {
      target_pos = self.var_1e77de435a1981a7;
    } else if(!var_9d39da4ffba153f5 && isDefined(self.var_995dd708af8c24e6)) {
      target_pos = self.var_995dd708af8c24e6;
    } else if(var_474e85bf19543d46 && isDefined(self.var_f70ce8a8a2566798)) {
      var_ee90691f367ec3f6 = getdvarfloat(@ "hash_abd5028aa6098452", 200);
      target_pos = self.var_f70ce8a8a2566798 + (0, 0, var_ee90691f367ec3f6);
    } else if(utility::ent_flag("scar_exposed") && isDefined(self.var_f70ce8a8a2566798)) {
      target_pos = self.var_f70ce8a8a2566798;
    } else if(isDefined(self.var_1381b927a1ca5e8a)) {
      target_pos = self.var_1381b927a1ca5e8a;
    } else {
      continue;
    }

    if(!var_5e0d7bf8ae9e4681) {
      target_pos += function_588ea5054afd18f7();
    }

    current_pos = self.mover.origin - (0, 0, self.var_44230a4cf6857148) - self.var_e53d3e4c6139369b;
    direction = target_pos - current_pos;
    distance = length(direction);

    if(distance > 0.1) {
      var_ed60ae37a47fd1ca = vectorNormalize(direction);
      var_b1cd167d6af06c1e = move_speed * move_speed / 2 * var_8588d15e84292ee8;

      if(distance < var_b1cd167d6af06c1e) {
        desired_speed = move_speed * sqrt(distance / var_b1cd167d6af06c1e);
      } else {
        desired_speed = move_speed;
      }

      var_24795e5bce344006 = var_ed60ae37a47fd1ca * desired_speed;
      var_684bb82bc01c0a99 = var_24795e5bce344006 - self.var_f72a3ccef9957883;
      var_1118862a2d01943a = var_8588d15e84292ee8 * dt;

      if(length(var_684bb82bc01c0a99) <= var_1118862a2d01943a) {
        self.var_f72a3ccef9957883 = var_24795e5bce344006;
      } else {
        self.var_f72a3ccef9957883 += vectorNormalize(var_684bb82bc01c0a99) * var_1118862a2d01943a;
      }

      var_b8f1678dc6e40092 = current_pos + self.var_f72a3ccef9957883 * dt;

      if(distance < 1 && distance(var_b8f1678dc6e40092, target_pos) > distance) {
        var_b8f1678dc6e40092 = target_pos;
      }
    } else {
      current_speed = length(self.var_f72a3ccef9957883);

      if(current_speed > 0.1) {
        new_speed = max(current_speed - var_8588d15e84292ee8 * dt, 0);
        self.var_f72a3ccef9957883 = vectorNormalize(self.var_f72a3ccef9957883) * new_speed;
      } else {
        self.var_f72a3ccef9957883 = (0, 0, 0);
      }

      var_b8f1678dc6e40092 = target_pos;
    }

    current_angles = self.mover.angles;
    var_68b2041663a930bd = getdvarfloat(@ "hash_4f61d9695b82e815", 120);
    var_2711feff9d3dc0d8 = getdvarfloat(@ "hash_d967da3a5b617780", 120);
    var_c9d681284c28eb09 = getdvarfloat(@ "hash_92c45dd6d36b3bc1", 5);

    if(var_a2119ded3af8f14) {
      var_8c174479cda02800 = var_6c0ca86d89e90cb4;

      if(isDefined(self.var_4f6fb0ccb871d72b)) {
        var_8c174479cda02800 = var_2711feff9d3dc0d8;
        yaw_diff = angleclamp180(self.var_4f6fb0ccb871d72b - current_angles[1]);

        if(yaw_diff < 0) {
          yaw_diff = 360 + yaw_diff;
        }

        if(yaw_diff <= var_c9d681284c28eb09) {
          self.var_4f6fb0ccb871d72b = undefined;
          var_df9adb69b75ff5f3 = var_f2784f0a70733043;
        } else {
          var_90fe1c096fd7b4a3 = self.var_746675bdf68bd4df * self.var_746675bdf68bd4df / 2 * var_8c174479cda02800;

          if(yaw_diff <= var_90fe1c096fd7b4a3 + var_c9d681284c28eb09) {
            var_df9adb69b75ff5f3 = 0;
          } else {
            var_df9adb69b75ff5f3 = var_68b2041663a930bd;
          }
        }
      } else if(var_474e85bf19543d46) {
        var_1e31c61c480f70e9 = getdvarfloat(@ "hash_d6e9231c0a0cb375", 180);
        var_8c174479cda02800 = getdvarfloat(@ "hash_38b45890462698ed", 500);
        var_df9adb69b75ff5f3 = var_1e31c61c480f70e9;
      } else {
        var_df9adb69b75ff5f3 = var_f2784f0a70733043;
      }

      var_8814b7373defb86d = var_df9adb69b75ff5f3 - self.var_746675bdf68bd4df;
      var_82ac4ba5bc5bad7 = var_8c174479cda02800 * dt;

      if(abs(var_8814b7373defb86d) <= var_82ac4ba5bc5bad7) {
        self.var_746675bdf68bd4df = var_df9adb69b75ff5f3;
      } else if(var_8814b7373defb86d > 0) {
        self.var_746675bdf68bd4df += var_82ac4ba5bc5bad7;
      } else {
        self.var_746675bdf68bd4df -= var_82ac4ba5bc5bad7;
      }

      new_yaw = angleclamp180(current_angles[1] + self.var_746675bdf68bd4df * dt);
    } else {
      new_yaw = current_angles[1];

      if(abs(self.var_746675bdf68bd4df) > 0.1) {
        if(self.var_746675bdf68bd4df > 0) {
          self.var_746675bdf68bd4df = max(self.var_746675bdf68bd4df - var_6c0ca86d89e90cb4 * dt, 0);
        } else {
          self.var_746675bdf68bd4df = min(self.var_746675bdf68bd4df + var_6c0ca86d89e90cb4 * dt, 0);
        }

        new_yaw = angleclamp180(current_angles[1] + self.var_746675bdf68bd4df * dt);
      }

      self.var_4f6fb0ccb871d72b = undefined;
    }

    var_641eea478fbc6128 = getdvarfloat(@ "hash_287497d69330801", 0);
    var_7134c4818c57928b = getdvarfloat(@ "hash_3b7d0af4199ac05a", 0.1);
    var_5b1c40d3c19cf1d7 = getdvarfloat(@ "hash_6cb2997587753788", 0.2);
    var_b3c8944eb26c9e01 = length2d(self.var_f72a3ccef9957883);

    if(var_b3c8944eb26c9e01 > 0.1) {
      var_1b067d6bdd1926b5 = vectorNormalize((self.var_f72a3ccef9957883[0], self.var_f72a3ccef9957883[1], 0));
      var_350aed2825e4f8a2 = vectortoangles(var_1b067d6bdd1926b5);
      yaw_delta = angleclamp180(var_350aed2825e4f8a2[1] - new_yaw);
      var_290d5247640ec2d4 = min(var_b3c8944eb26c9e01 * var_7134c4818c57928b, var_641eea478fbc6128);
      var_fc8fe7516c546b36 = cos(yaw_delta) * -1 * var_290d5247640ec2d4;
      var_95e7db09220b829b = sin(yaw_delta) * var_290d5247640ec2d4;
      self.var_6af71d680c211120 = (var_fc8fe7516c546b36 * -1, 0, var_95e7db09220b829b * -1);
    } else {
      self.var_6af71d680c211120 = (0, 0, 0);
    }

    self.var_b3acbcff5266d658 = anglelerpquatfrac(self.var_b3acbcff5266d658, self.var_6af71d680c211120, var_5b1c40d3c19cf1d7);
    var_5ec3eae8e3a952d0 = getdvarfloat(@ "hash_df27ac2f7d46d378", 200);
    var_d4a5908d70e4c59e = var_5ec3eae8e3a952d0 * sin(self.var_b3acbcff5266d658[0]);
    var_d4a5918d70e4c7d1 = var_5ec3eae8e3a952d0 * sin(self.var_b3acbcff5266d658[2]);
    var_7b9db2fd2c1b2c63 = var_d4a5908d70e4c59e * cos(new_yaw) - var_d4a5918d70e4c7d1 * sin(new_yaw);
    var_7b9db1fd2c1b2a30 = var_d4a5908d70e4c59e * sin(new_yaw) + var_d4a5918d70e4c7d1 * cos(new_yaw);
    self.var_26166beeb9fc4cd9 = (var_7b9db2fd2c1b2c63, var_7b9db1fd2c1b2a30, 0);
    self.mover.origin = var_b8f1678dc6e40092 + (0, 0, self.var_9a917a7980b40a6a) + self.var_26166beeb9fc4cd9;
    self.var_44230a4cf6857148 = self.var_9a917a7980b40a6a;
    self.var_e53d3e4c6139369b = self.var_26166beeb9fc4cd9;
    self.mover.angles = (self.var_b3acbcff5266d658[0], new_yaw, self.var_b3acbcff5266d658[2]);
  }
}

function function_2c0c6af12178f3c1(position) {
  self.var_1381b927a1ca5e8a = position;
}

function function_71b88f65f500bd75(position) {
  self.var_f70ce8a8a2566798 = position;
}

function function_c1536ac84038a760(var_c464a2d2aa68df50) {
  self.var_298d806e0fbc8a21 = var_c464a2d2aa68df50;
}

function function_3a2847d85d4fa60d(position) {
  self.var_995dd708af8c24e6 = position;
}

function private function_588ea5054afd18f7() {
  circle_radius = getdvarfloat(@ "hash_e5e2f2827410b076", 400);
  z_min = getdvarfloat(@ "hash_e6b876bbda1e8e84", -150);
  z_max = getdvarfloat(@ "hash_e6db84bbda44f506", 100);
  var_960d5ac1e16a4c2d = getdvarfloat(@ "hash_9d5fb665be44a650", 50);
  var_f3805e2ba269b37c = getdvarfloat(@ "hash_3fab0f31bf27cd6d", 1600);
  players = self function_f017e352a29a57a1(self.origin, 5000, 1);
  closest_player = undefined;
  closest_dist = 999999;

  foreach(player in players) {
    dist = distance2d(player.origin, self.var_641746d3ac286b8);

    if(dist < closest_dist) {
      closest_dist = dist;
      closest_player = player;
    }
  }

  if(!isDefined(closest_player)) {
    return (0, 0, 0);
  }

  t = clamp((closest_dist - var_960d5ac1e16a4c2d) / (var_f3805e2ba269b37c - var_960d5ac1e16a4c2d), 0, 1);
  var_a25c34876e5bb299 = closest_player.origin - self.var_641746d3ac286b8;
  var_a25c34876e5bb299 = (var_a25c34876e5bb299[0], var_a25c34876e5bb299[1], 0);

  if(length(var_a25c34876e5bb299) > 0.1) {
    var_a25c34876e5bb299 = vectorNormalize(var_a25c34876e5bb299);
  } else {
    var_a25c34876e5bb299 = (1, 0, 0);
  }

  var_3accab44d847b389 = -1 + 2 * t;
  var_4b4187429bb2c17d = var_a25c34876e5bb299 * var_3accab44d847b389 * circle_radius;
  z_offset = z_min + (z_max - z_min) * t;
  return (var_4b4187429bb2c17d[0], var_4b4187429bb2c17d[1], z_offset);
}

function private function_7ebc13ba0dd9086e(attacker_pos) {
  var_c9d0c9b323bd8993 = self getcentroid();
  var_8ffc7217a3e53747 = attacker_pos - var_c9d0c9b323bd8993;
  var_8ffc7217a3e53747 = (var_8ffc7217a3e53747[0], var_8ffc7217a3e53747[1], 0);

  if(length(var_8ffc7217a3e53747) < 1) {
    return;
  }

  var_8ffc7217a3e53747 = vectorNormalize(var_8ffc7217a3e53747);
  var_75658e443e5759ed = vectortoangles(var_8ffc7217a3e53747)[1];
  exposed = namespace_eafdfed25a469c69::function_642236b263d675d5(self);

  if(!isDefined(exposed) || exposed.size == 0) {
    return;
  }

  current_yaw = self.mover.angles[1];
  var_2850c62352814d26 = 0;
  var_2850c72352814f59 = 0;
  count = 0;

  foreach(var_3c961a0682c21601 in exposed) {
    tag = namespace_eafdfed25a469c69::function_8b02ad4fd6b45d4c(var_3c961a0682c21601);
    var_eadc135bec5c51f0 = self gettagorigin(tag);
    var_7d8e384c2bc5db1b = var_eadc135bec5c51f0 - var_c9d0c9b323bd8993;
    var_7d8e384c2bc5db1b = (var_7d8e384c2bc5db1b[0], var_7d8e384c2bc5db1b[1], 0);

    if(length(var_7d8e384c2bc5db1b) < 1) {
      continue;
    }

    var_7d8e384c2bc5db1b = vectorNormalize(var_7d8e384c2bc5db1b);
    var_8466085ba0ec026d = vectortoangles(var_7d8e384c2bc5db1b)[1];
    var_7259727e09d94295 = angleclamp180(var_8466085ba0ec026d - current_yaw);
    var_2850c62352814d26 += cos(var_7259727e09d94295);
    var_2850c72352814f59 += sin(var_7259727e09d94295);
    count++;
  }

  if(count == 0) {
    return;
  }

  if(abs(var_2850c62352814d26) < 0.001 && abs(var_2850c72352814f59) < 0.001) {
    var_ce586f9066877816 = 0;
  } else {
    var_ce586f9066877816 = vectortoangles((var_2850c62352814d26, var_2850c72352814f59, 0))[1];
  }

  return angleclamp180(var_75658e443e5759ed + 180 - var_ce586f9066877816);
}

function private function_959e60b14bb719f9() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_acc221da0294ba35");
    thread function_8f16a651ff379e64();
  }
}

function private function_8f16a651ff379e64() {
  self notify(#"hash_6f7899dcf9a7959");
  self endon(#"hash_6f7899dcf9a7959");
  self endon(#"death");
  var_71222beb7fc3bfcb = getdvarfloat(@ "hash_ba39ffdae43cfeca", 0);

  if(utility::ent_flag("scar_exposed")) {
    var_71222beb7fc3bfcb *= getdvarfloat(@ "hash_31946fb0ff72811a", 2);
  }

  var_f7fec3dda235943f = getdvarfloat(@ "hash_379db31ab7cafd64", 0.3);
  var_9ec46214b092d9f0 = getdvarfloat(@ "hash_3fbfc0337b6a85ef", 0.1);
  start_time = gettime();

  while(true) {
    elapsed = (gettime() - start_time) / 1000;

    if(elapsed >= var_f7fec3dda235943f) {
      self.var_9a917a7980b40a6a = var_71222beb7fc3bfcb;
      break;
    }

    t = elapsed / var_f7fec3dda235943f;
    self.var_9a917a7980b40a6a = var_71222beb7fc3bfcb * t;
    waitframe();
  }

  start_time = gettime();

  while(true) {
    elapsed = (gettime() - start_time) / 1000;

    if(elapsed >= var_9ec46214b092d9f0) {
      self.var_9a917a7980b40a6a = 0;
      break;
    }

    t = elapsed / var_9ec46214b092d9f0;
    self.var_9a917a7980b40a6a = var_71222beb7fc3bfcb * (1 - t);
    waitframe();
  }
}

function function_e81e91da9d7f3d31() {
  var_46b63e1fa3237394 = int(self.maxhealth * (3 - self.var_c1a14ef3b76e22c5) * 0.33);
  self.health = var_46b63e1fa3237394;
  self.var_d200801f77f0de0 = var_46b63e1fa3237394;
  self.var_c1a14ef3b76e22c5++;
  self notify(#"hash_c4a655aad0ea555b");
  callback::callback("on_aeon_phase_changed", {
    #phase: self.var_c1a14ef3b76e22c5
  });
}

function private function_8f65e828c494cb42() {
  self endon(#"death");
  self endon(#"hash_c4a655aad0ea555b");
  self waittill(#"hash_7e53aadb0de14726");

  if(self.var_c1a14ef3b76e22c5 >= 3) {
    utility::ent_flag_set("marked_for_death");
    namespace_eafdfed25a469c69::function_7fdafa1b5338fc8e(self);
    self kill();
    return;
  }

  function_e81e91da9d7f3d31();
}

function private function_462e8bdd6281a400(params) {
  namespace_7bea111065a57544::function_f7c656e727e98246();
  namespace_d04d766be51d04ca::function_6315aec8c403efb5();
  namespace_eafdfed25a469c69::function_810d58a8ee1a7d79();

  if(isDefined(self.mover)) {
    self.mover delete();
    self.mover = undefined;
  }

  foreach(player in level.players) {
    if(isDefined(player)) {
      player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
    }
  }
}

function private function_7967b606bd03ebf0(params) {
  if(params.body) {
    params.body function_dd258a3da9a2b4a1(20);
    var_46063ece3767f60b = self getcentroid();
    var_46063ece3767f60b += (0, 0, getdvarfloat(@ "hash_70710aeeffd9a32a", 0));
    wait 1;
    level callback::callback("aeon_death_explosion", {
      #origin: var_46063ece3767f60b
    });
    waitframe();

    if(params.body) {
      params.body delete();
    }
  }
}

function private function_3d6885c7d4f1e99c(params) {
  if(!isalive(self) || self.var_c1a14ef3b76e22c5 == 3) {
    return;
  }

  var_4363d229cc4e663 = 0;

  if(isDefined(params.metabonename)) {
    if(namespace_eafdfed25a469c69::function_dc9f50c17f958a22(params.metabonename)) {
      var_4363d229cc4e663 = 1;
      utility::function_32b24db3127bff40(params.metabonename + "_impact", "on");

      if(isPlayer(params.eattacker) && isDefined(params.eattacker.origin)) {
        var_6e92db75a989c541 = getdvarfloat(@ "hash_5636174d2aa4fdcd", 5000);
        enemies = self function_f017e352a29a57a1(self.origin, var_6e92db75a989c541, 1);
        var_97f4b79b6217d19 = 0;

        foreach(e in enemies) {
          if(e == params.eattacker) {
            var_97f4b79b6217d19 = 1;
            break;
          }
        }

        if(!var_97f4b79b6217d19) {
          self.var_4f6fb0ccb871d72b = function_7ebc13ba0dd9086e(params.eattacker.origin);
        }
      }
    }
  }

  self notify(#"hash_a628d3786516c7ae", params.idamage, params.eattacker, var_4363d229cc4e663);
  namespace_d04d766be51d04ca::function_9e45e7dd08af62b6(params);

  if(self.maxhealth - self.health > self.maxhealth * self.var_c1a14ef3b76e22c5 * 0.33) {
    function_e81e91da9d7f3d31();
  }
}

function private initscriptable() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  utility::waittill_any_timeout(level.framedurationseconds, "post_spawn");
  utility::function_7c10ea82c1e305b8("base", "base_on");
}

function private function_f4933dd3e62ce521(params) {
  if(!utility::ent_flag("scar_exposed")) {
    return 0;
  }

  var_fa73e4e06a81b041 = 0.8;
  var_cee395575559ddb9 = 3;
  damage = params.idamage;

  if(!params.metabonename) {
    return 0;
  }

  if(!namespace_eafdfed25a469c69::function_dc9f50c17f958a22(params.metabonename)) {
    return 0;
  }

  var_463a0a075d25ab80 = weapon::iswonderweapon(params.sweapon);

  if(isDefined(params.sweapon) && isPlayer(params.eattacker)) {
    paplevel = params.eattacker namespace_9d8e359c3b1041e5::function_1d4087075103b248(params.sweapon);

    if(paplevel >= var_cee395575559ddb9) {
      damage *= var_fa73e4e06a81b041;
    }

    if(paplevel >= 4) {
      damage *= 0.6;
    }

    rarity = params.eattacker namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(params.sweapon);

    if(rarity == 5 && !var_463a0a075d25ab80) {
      damage *= 0.8;
    }
  }

  if(var_463a0a075d25ab80) {
    damage *= getdvarfloat(@ "hash_e1d43d11f541eaab", 2);
    var_6afa0b0478dd143c = isDefined(params.sweapon.basename) && issubstr(params.sweapon.basename, "mark2");

    if(var_6afa0b0478dd143c) {
      damage *= getdvarfloat(@ "hash_d6c66581cc19d1b5", 0.3);
    } else if(issubstr(params.sweapon.basename, "raygun")) {
      damage *= getdvarfloat(@ "hash_5bfc8131ecd1d558", 4);
    } else if(issubstr(params.sweapon.basename, "ww_mantis")) {
      damage *= 0.5;

      if(params.eattacker.var_c6dc679b7c670e65) {
        damage *= getdvarfloat(@ "hash_99b1889591a3a22c", 5);
      }
    }
  }

  if(arraycontains(["mg", "smg", "rifle"], params.sweapon.classname)) {
    damage *= 1;
  } else if(arraycontains(["pistol"], params.sweapon.classname)) {
    damage *= 1;
  } else if(arraycontains(["spread"], params.sweapon.classname)) {
    damage *= 0.25;
  } else if(arraycontains(["rocketlauncher", "grenade"], params.sweapon.classname)) {
    damage *= 0.125;
  } else if(arraycontains(["turret"], params.sweapon.classname)) {
    damage *= 0.25;

    if(params.biscritical && isexplosivedamagemod(params.smeansofdeath)) {
      damage *= getdvarfloat(@ "hash_fee128cb045e9e73", 0.4);
    }
  } else if(arraycontains(["throwingknife"], params.sweapon.classname)) {
    damage *= 0.1;
  } else if(params.biscritical && isexplosivedamagemod(params.smeansofdeath) && params.sweapon.damagemodcategory != #"lethal") {
    damage *= getdvarfloat(@ "hash_6fb71acbaf74eb56", 0.5);
  }

  if(issubstr(params.sweapon.basename, "crossbow")) {
    damage *= 0.25;
  }

  if(issubstr(params.sweapon.basename, "smartgun")) {
    damage *= 0.1;
  }

  if(issubstr(params.sweapon.basename, "warmachine")) {
    damage *= 0.5;
  } else if(issubstr(params.sweapon.basename, "deathmachine")) {
    damage *= 0.15;
  } else if(issubstr(params.sweapon.basename, "handcannon")) {
    damage *= 0.2;
  }

  if(params.smeansofdeath == "MOD_MELEE" || params.sweapon.ismelee) {
    damage *= getdvarfloat(@ "hash_a5caf50e4d1af01b", 0.35);
  }

  if(params.smeansofdeath == "MOD_BLEEDOUT") {
    damage *= 0.1;
  }

  var_f7e93a7ad7662453 = namespace_9d8e359c3b1041e5::function_870440d8340968c0(self.subclass, zombie_utils::function_4bf8f8029470b1a(), 1);
  var_f27162ef1912d024 = 0.075 * var_f7e93a7ad7662453 / self.maxhealth;
  params.var_ff33243f5be1fe3b = min(params.var_ff33243f5be1fe3b, var_f27162ef1912d024);

  if(getdvarint(@ "hash_308871e6be295b74", 0)) {
    damage *= 25;
  }

  return damage;
}

function private function_4a475f19d779822a() {
  self endon(#"death");
  waitframe();

  if(isDefined(level.var_1e1564f4cf6aa674) || getdvarint(@ "hash_1dcf1f9afda7d384", 0)) {
    var_2c360ac214485358 = 0.35;
    ai::function_38dbe69f03da5207(int(self.maxhealth * var_2c360ac214485358));
    self.var_9dd11279d5e371c7 *= var_2c360ac214485358;
    self.health = self.maxhealth;
    return;
  }
}

function private function_ad01a0a5808792ce() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3a>", "<dev string:x4e>", &function_bd555757d7d7b25);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x68>", "<dev string:x7d>", &function_9ac1f936d714c2dd);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x98>", "<dev string:xac>", &function_470831abab3782ef);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xc0>", "<dev string:xd5>", &function_8ecab2c375344ea1);
  devgui::function_eaac4ba4b3caf621("<dev string:xea>", @ "hash_2ece945edc0112b4");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x105>", "<dev string:x11c>", &function_e5af2ffcd09c7844);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x133>", "<dev string:x149>", &function_cd7fd32a99257c97);
  devgui::function_cd4e263c1f3018ae("<dev string:x15f>", "<dev string:x171>", &function_ea7967de1aa7dee0);
  devgui::function_cd4e263c1f3018ae("<dev string:x18e>", "<dev string:x1a1>", &function_ea7967de1aa7dee0);
  devgui::function_cd4e263c1f3018ae("<dev string:x1bf>", "<dev string:x1d8>", &function_ea7967de1aa7dee0);
  devgui::function_cd4e263c1f3018ae("<dev string:x1fe>", "<dev string:x214>", &function_ea7967de1aa7dee0);
  devgui::function_77df7fe7dd273e10();
}

function private function_bd555757d7d7b25() {
  var_b0e23ec528cdbab5 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x237>");

  if(!isDefined(var_b0e23ec528cdbab5)) {
    return;
  }

  var_b0e23ec528cdbab5 function_a34a5a90d0c71e7b(!var_b0e23ec528cdbab5 utility::ent_flag("<dev string:x243>"));
}

function private function_9ac1f936d714c2dd() {
  var_b0e23ec528cdbab5 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x237>");

  if(!isDefined(var_b0e23ec528cdbab5)) {
    return;
  }

  var_b0e23ec528cdbab5 function_71d11630a0dd05d5();
}

function private function_ea7967de1aa7dee0(params) {
  var_b0e23ec528cdbab5 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x237>");

  if(!isDefined(var_b0e23ec528cdbab5)) {
    return;
  }

  if(params[0] == "<dev string:x250>") {
    n_damage = var_b0e23ec528cdbab5.maxhealth * 0.333;
  } else if(params[0] == "<dev string:x25d>") {
    n_damage = var_b0e23ec528cdbab5.maxhealth;
  } else {
    n_damage = int(params[0]);
  }

  var_b0e23ec528cdbab5 function_a34a5a90d0c71e7b(1);
  var_b0e23ec528cdbab5.var_7037157e68c4992b = n_damage;
  var_b0e23ec528cdbab5 dodamage(int(n_damage), var_b0e23ec528cdbab5.origin, var_b0e23ec528cdbab5, var_b0e23ec528cdbab5, "<dev string:x267>");
  var_b0e23ec528cdbab5 function_a34a5a90d0c71e7b(0);
}

function private function_470831abab3782ef() {
  var_b0e23ec528cdbab5 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x237>");

  if(!isDefined(var_b0e23ec528cdbab5)) {
    return;
  }

  FT = var_b0e23ec528cdbab5 namespace_7bea111065a57544::function_8bbe02be5742aadb(getrandomnavpoint(var_b0e23ec528cdbab5.origin, 500), var_b0e23ec528cdbab5.angles);
  FT thread utility::function_439f7faeb95d2028(600);
}

function private function_8ecab2c375344ea1() {
  var_b0e23ec528cdbab5 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x237>");

  if(!isDefined(var_b0e23ec528cdbab5)) {
    return;
  }

  var_b0e23ec528cdbab5 notify(#"hash_761775ec6a6d8c09");
  var_b0e23ec528cdbab5 function_7059b85a384fcc35();
}

function private function_e5af2ffcd09c7844() {
  var_b0e23ec528cdbab5 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x237>");

  if(!isDefined(var_b0e23ec528cdbab5)) {
    return;
  }

  var_b0e23ec528cdbab5 namespace_d04d766be51d04ca::function_29ce95199d42d5c4();
}

function private function_cd7fd32a99257c97() {
  var_b0e23ec528cdbab5 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x237>");

  if(!isDefined(var_b0e23ec528cdbab5)) {
    return;
  }

  var_b0e23ec528cdbab5 notify(#"hash_fc573a7fdb2cd110");
  var_b0e23ec528cdbab5 namespace_d04d766be51d04ca::function_5ce011b9f8892d6d();
}

# /