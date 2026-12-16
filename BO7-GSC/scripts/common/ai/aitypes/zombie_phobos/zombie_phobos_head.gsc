/**************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_head.gsc
**************************************************************************/

#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\utility;

#namespace namespace_d1ff8db911414941;

function function_27524729285812cc() {}

function function_af13db9806110652() {
  self.var_575d70818faf2548 = 0;
  thread function_dc685b8071a9691e();

  function_41ce9bc1234ea6d1();
}

function private function_dc685b8071a9691e() {
  self endon(#"death");
  utility::ent_flag_wait_or_timeout("zombie_asm_init_finished", 1);

  while(true) {
    enemy = self._blackboard.meleerequestedtarget ?? self.enemy;
    target_pos = self.var_dd39ee1db08a2253 ?? enemy.origin ?? self.origin;
    var_c1973dffd14ba86b = target_pos == enemy.origin;

    if(!isDefined(target_pos)) {
      waitframe();
      continue;
    }

    var_20757c1e4bd2a7bc = getdvarfloat(@ "hash_1acf49f41d8f76dc", 0);

    if(getdvarint(@ "hash_54fbc3915259db5c", 1) <= 0 || abs(var_20757c1e4bd2a7bc) > 0) {
      self function_536f8624346a747b(var_20757c1e4bd2a7bc);
      waitframe();
      continue;
    }

    if(utility::ent_flag("head_manual")) {
      waitframe();
      continue;
    }

    var_f06c3d8143b76949 = self gettagorigin("j_head");
    source_pos = self.origin;

    if((utility::ent_flag("in_melee") || utility::ent_flag("in_spithose")) && target_pos != source_pos) {
      source_pos = var_f06c3d8143b76949;
    }

    var_ee6433c31961982d = target_pos - source_pos;

    if(function_6641cec0dc88e53c()) {
      line(var_f06c3d8143b76949, target_pos, (0.3, 0.5, 0));
      print3d(averagepoint([var_f06c3d8143b76949, target_pos]), "<dev string:x24>", (0.3, 0.5, 0), 1, 0.5);
    }

    var_fe5a05f222f99d6d = vectordot(anglestoright(self.angles), var_ee6433c31961982d);
    var_8da360982015e9cc = length2d(var_ee6433c31961982d);
    var_d0ce70b537bb6bee = clamp(math::remap(var_8da360982015e9cc, getdvarfloat(@ "hash_a86f08c12e937754", 300), getdvarfloat(@ "hash_8660898e88ee7637", 600), 0, 1), 0, 1);
    var_18747e56d4e8ec3f = clamp(math::remap(var_fe5a05f222f99d6d, getdvarfloat(@ "hash_2a324c7c04609a7a", 100) * -1, getdvarfloat(@ "hash_2a324c7c04609a7a", 100), -1, 1), -1, 1);
    var_4824bad95495b903 = math::remap(var_d0ce70b537bb6bee, 0, 1, -90, 0);
    var_de6d614f6368de84 = vectortoyaw(var_ee6433c31961982d) - self.angles[1];

    if(lengthsquared(var_ee6433c31961982d) == 0) {
      var_de6d614f6368de84 = 0;
    }

    var_429c64c6f5d32684 = var_de6d614f6368de84;
    var_429c64c6f5d32684 = angleclamp180(var_429c64c6f5d32684);
    var_429c64c6f5d32684 /= getdvarfloat(@ "hash_88df4ad616d85075", 1.1);

    if(abs(var_429c64c6f5d32684) > 110) {
      path = self getpath();

      if(isDefined(path)) {
        var_ee6433c31961982d = path[int(path.size / 2)] - source_pos;
        var_de6d614f6368de84 = vectortoyaw(var_ee6433c31961982d) - self.angles[1];

        if(lengthsquared(var_ee6433c31961982d) == 0) {
          var_de6d614f6368de84 = 0;
        }

        var_429c64c6f5d32684 = angleclamp180(var_de6d614f6368de84);
      }
    }

    var_3e0ca513fb0e4b82 = clamp(var_429c64c6f5d32684, -90, 90) * -1;
    var_11479628731df50 = getdvarfloat(@ "hash_ec91f444d111a208", 200) * level.framedurationseconds;
    difference = var_3e0ca513fb0e4b82 - self.var_575d70818faf2548;

    if(abs(difference) <= var_11479628731df50) {
      self.var_575d70818faf2548 = var_3e0ca513fb0e4b82;
    } else if(difference > 0) {
      self.var_575d70818faf2548 += var_11479628731df50;
    } else {
      self.var_575d70818faf2548 -= var_11479628731df50;
    }

    self.var_12fe32bfda0b1911 = var_4824bad95495b903;
    self function_536f8624346a747b(self.var_575d70818faf2548);
    self function_51d4a57cf1dde916(self.var_12fe32bfda0b1911);

    if(function_6641cec0dc88e53c()) {
      col = (1, 0.2, 0);
      line(self.origin, target_pos, col, 1, 1);
      print3d(vectorlerp(self.origin, target_pos, 0.5), "<dev string:x38>" + var_d0ce70b537bb6bee + "<dev string:x42>" + var_18747e56d4e8ec3f + "<dev string:x4f>" + self.var_575d70818faf2548, col, 1);
      print3d(vectorlerp(self.origin, target_pos, 0.5) + (0, 0, 60), "<dev string:x5d>" + var_3e0ca513fb0e4b82 + "<dev string:x69>" + var_de6d614f6368de84, col, 1);
    }

    waitframe();
  }
}

function function_8341a72f3af22dd0() {
  self.var_575d70818faf2548 = 0;
  self function_536f8624346a747b(self.var_575d70818faf2548);
}

function private function_41ce9bc1234ea6d1() {
  devgui::function_9082edeb5db93280("<dev string:x77>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8f>", "<dev string:x9a>", &function_13fddb8f77fc155d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb3>", "<dev string:xc6>", &function_225af29a99d43583);
  devgui::function_77df7fe7dd273e10();
}

function private function_13fddb8f77fc155d(params) {
  devgui::function_3f8a26ec96988e80("<dev string:xe0>", @ "hash_ef6bb5b759250e90");
}

function private function_225af29a99d43583(params) {
  devgui::function_3f8a26ec96988e80("<dev string:xf2>", @ "hash_54fbc3915259db5c");
}

function private function_6641cec0dc88e53c() {
  return getdvarint(@ "hash_ef6bb5b759250e90", 0) > 0;
}

# /