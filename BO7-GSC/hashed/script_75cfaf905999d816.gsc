/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_75cfaf905999d816.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_62d6417c8f47a982;

function private autoexec main() {
  function_1daa47d9cb60a41c();
}

function function_825925e0a97eedb7(ent) {
  ent.state = 0;
  ent.var_392df2a13f5c07f7 = (0, 0, 0);
  ent.var_5435357a9c9d646c = 0;
  ent thread function_310574590151544e();
  ent thread function_97d0353e47e0dcb2();

  ent thread function_1c66afd9545b6b24();
}

function function_9d6fcfde1a685656(ball, var_956c1fab341d0053, var_ba39c97117244cc, max_speed, var_b9c947075cde556a) {
  ball.var_aab6f00f71522ef5 = var_956c1fab341d0053;
  ball.var_fd60a60949ec2b62 = var_ba39c97117244cc;
  ball.var_199a80096563a53a = max_speed;
  ball.var_c14ef073704e2d9f = 1;
  ball.var_2b78c8680d226788 = var_b9c947075cde556a ?? 4000;
}

function function_f209b09df560f7db(ball, is_enabled) {
  ball.var_7d277ed19fd09a51 = is_enabled;
}

function function_192e744d83b3f2aa(ball, var_c2a76fcf2942930b) {
  ball.var_460de0f88706f477 = var_c2a76fcf2942930b;
}

function function_cf9c0c9c03fe5550(ball, var_f369370f31e3a1e0) {
  function_945823ed309e7d89(ball, var_f369370f31e3a1e0 ? 5 : 2);
}

function function_e47e242b17d4abc3(launch_velocity, var_44d01ef2947abd55, var_6742ddc637543391) {
  function_945823ed309e7d89(self, 2);
  self.var_392df2a13f5c07f7 = launch_velocity;
  self.var_ea82abf596b826f8 = vectorNormalize(launch_velocity);
  self.var_451b9e05eb4e4094 = self.origin + launch_velocity * var_44d01ef2947abd55;
  self.var_6742ddc637543391 = var_6742ddc637543391;
  self.var_fbfaf2664872a1a7 = self.origin;
  self.var_c14ef073704e2d9f = 1;
  self notify(#"new_homing_ball_velocity");
}

function function_b625b72e05da5660(ball, target_ent) {
  ball.var_2f8d8e051f27713b = target_ent;

  ball function_b771817d6570411b("<dev string:x24>" + target_ent getentitynumber(), self.origin + (0, 0, 50));
}

function function_6299c776502742fa(ball) {
  function_945823ed309e7d89(ball, 0);
}

function function_358b2f64cc5d878d(ball) {
  ball.var_6ec23f62bce85ebb = 1;
}

function function_8660a257418ee3ea(var_abb0103fd2cb2ddd, duration) {
  self notify(#"hash_58e4063d3e849e0c");
  self endon(#"hash_58e4063d3e849e0c");
  self endon(#"death");
  self.var_c14ef073704e2d9f = var_abb0103fd2cb2ddd;
  wait duration;
  self.var_c14ef073704e2d9f = 1;
}

function private function_945823ed309e7d89(ball, state) {
  if(state != ball.state) {
    ball.state = state;

    if(state == 3) {
      assert(isDefined(self.var_2f8d8e051f27713b));
      self.var_24c85be35777abfc = distance2d(self.var_2f8d8e051f27713b.origin, self.origin);
    }

    ball function_b771817d6570411b("<dev string:x32>" + function_3c0a87867f1b5ace(state));
  }
}

function private function_310574590151544e() {
  self endon(#"death");

  while(true) {
    if(self.state == 2) {
      var_4e0537b47b381c57 = length(self.var_392df2a13f5c07f7);

      if(var_4e0537b47b381c57 <= 1) {
        function_945823ed309e7d89(self, 4);
      }
    }

    var_63abd120838ffd79 = isalive(self.var_2f8d8e051f27713b) && !self.var_2f8d8e051f27713b.ignoreme && !self.var_2f8d8e051f27713b.notarget && !self.var_2f8d8e051f27713b.var_1136ead1ffb2b240;

    if(self.state == 4) {
      if(!var_63abd120838ffd79) {
        var_8db56411d09fdc60 = 3000;
        potential_targets = getplayersandaiarrayinradius(self.origin, var_8db56411d09fdc60);

        foreach(target in potential_targets) {
          if(isalive(target) && target.team != self.team && !target.ignoreme && !target.notarget) {
            self.var_2f8d8e051f27713b = target;
            var_63abd120838ffd79 = 1;
            break;
          }
        }
      }

      if(var_63abd120838ffd79) {
        function_945823ed309e7d89(self, 3);
      }
    } else if(self.state == 3 || self.state == 5) {
      if(!var_63abd120838ffd79) {
        function_945823ed309e7d89(self, 4);
      }
    }

    waitframe();
  }
}

function private function_97d0353e47e0dcb2() {
  self endon(#"death");
  var_ca2b150ab73f33c7 = 0.2;
  self.var_fbfaf2664872a1a7 = self.origin;
  self.var_ea82abf596b826f8 = (0, 0, 0);

  while(true) {
    if(self.state == 1 || self.state == 0) {
      waitframe();
      continue;
    }

    self.var_913034dd2a3a074c = getdvarfloat(@ "hash_c9fae6a46956f427", 0.8);
    target_pos = function_4b8b3f2d9657252b();

    if(self.origin != self.var_fbfaf2664872a1a7) {
      self.var_ea82abf596b826f8 = vectorNormalize(self.origin - self.var_fbfaf2664872a1a7);
    }

    self.var_fbfaf2664872a1a7 = self.origin;
    function_62d6d49e38bb07c1(var_ca2b150ab73f33c7, target_pos);
    var_57a57df8a416778e = self.var_392df2a13f5c07f7 + self.origin;
    self moveTo(var_57a57df8a416778e, var_ca2b150ab73f33c7);
    var_d6e9778e6b9b6d1a = utility::waittill_any_timeout(var_ca2b150ab73f33c7, "movedone", "new_homing_ball_velocity");

    if(isDefined(target_pos) && self.var_fbfaf2664872a1a7 != self.origin && distancesquared(self.var_fbfaf2664872a1a7, self.origin) > 1) {
      var_434073bdc43a95b8 = pointonsegmentnearesttopoint(self.var_fbfaf2664872a1a7, self.origin, target_pos);

      if(distancesquared(var_434073bdc43a95b8, target_pos) < squared(64)) {
        function_524fad84a6eb0d1c();
      }

      if(function_e5122cce0cd60bd2()) {
        sphere(var_434073bdc43a95b8, 20, (0, 0, 1));
        sphere(target_pos, 20, (0, 0.2, 0.8));
        function_b771817d6570411b("<dev string:x3f>" + distance(var_434073bdc43a95b8, target_pos), target_pos);
      }
    }

    if(self.var_fbfaf2664872a1a7 != self.origin && distancesquared(self.var_fbfaf2664872a1a7, self.origin) > 1) {
      var_bb7060536ced9522 = getplayersandaiarrayinradius(averagepoint([self.var_fbfaf2664872a1a7, self.origin]), distance(self.var_fbfaf2664872a1a7, self.origin) + 64);

      foreach(character in var_bb7060536ced9522) {
        var_593881adb23c3360 = pointonsegmentnearesttopoint(self.var_fbfaf2664872a1a7, self.origin, character getcentroid());
        var_2747aa75912408a8 = math::function_1243a6cc6a030f2a(var_593881adb23c3360, character getcentroid(), character getboundshalfsize(), character.angles);
        var_bd56238a03c739f0 = self.var_7d277ed19fd09a51 || self.team != character.team;

        if(distancesquared(var_593881adb23c3360, var_2747aa75912408a8) < squared(64) && var_bd56238a03c739f0) {
          params = spawnStruct();
          params.var_14e87d44408dd566 = character;
          callback::callback("homing_ball_hit_character", params);
        }
      }
    }
  }
}

function private function_4b8b3f2d9657252b() {
  if(self.state == 3 || self.state == 5) {
    if(isDefined(self.var_2f8d8e051f27713b)) {
      if(isPlayer(self.var_2f8d8e051f27713b)) {
        self.var_451b9e05eb4e4094 = self.var_2f8d8e051f27713b getEye();
      } else {
        self.var_451b9e05eb4e4094 = self.var_2f8d8e051f27713b getcentroid();
      }
    }
  }

  if(self.state == 4) {
    self.var_451b9e05eb4e4094 = undefined;
  }

  return self.var_451b9e05eb4e4094;
}

function private function_524fad84a6eb0d1c() {
  self.var_5435357a9c9d646c = gettime();
  self.var_ad5f2394365bffce = self.state;

  if(self.state == 2 && isDefined(self.var_2f8d8e051f27713b)) {
    function_945823ed309e7d89(self, 3);
    return;
  }

  if(self.state == 3) {
    return;
  }

  if(self.state == 4) {
    return;
  }

  function_945823ed309e7d89(self, 1);
}

function private function_62d6d49e38bb07c1(var_ca2b150ab73f33c7, target_pos) {
  current_angles = vectortoangles(self.var_ea82abf596b826f8);

  if(isDefined(target_pos)) {
    var_1e93f63e6c006f59 = distance2d(self.origin, target_pos);
    target_angles = function_68874feeafbc6f03(target_pos, var_1e93f63e6c006f59);
    var_60ab41322253e19f = function_7b3beb7dee8c5fb8(0, var_1e93f63e6c006f59);
    var_ee2023ae4b1e6 = function_7b3beb7dee8c5fb8(1, var_1e93f63e6c006f59);
    var_562085c3a13bb970 = (math::angle_lerp(current_angles[0], target_angles[0], var_ee2023ae4b1e6), math::angle_lerp(current_angles[1], target_angles[1], var_60ab41322253e19f), 0);
    forward_dir = anglesToForward(var_562085c3a13bb970);

    if(self.state == 2) {
      var_4e0537b47b381c57 = length(self.var_392df2a13f5c07f7);

      if(isDefined(self.var_6742ddc637543391) && var_4e0537b47b381c57 > 0) {
        var_53e2273612c57ed0 = max(var_4e0537b47b381c57 - self.var_6742ddc637543391 * var_ca2b150ab73f33c7, 0);
        self.var_392df2a13f5c07f7 = var_53e2273612c57ed0 * forward_dir;
      }
    }

    if(self.state == 3) {
      var_13e98d6802c06bcc = length(self.var_392df2a13f5c07f7);

      if(var_13e98d6802c06bcc == 0) {
        var_13e98d6802c06bcc = 1;
      }

      var_392df2a13f5c07f7 = var_13e98d6802c06bcc * forward_dir;
      var_392df2a13f5c07f7 += function_a515dc70af401de4(target_pos, var_ca2b150ab73f33c7, var_392df2a13f5c07f7);
      current_speed = length(self.var_392df2a13f5c07f7);
      var_6ee34b616ece05d0 = current_speed;
      var_d483ef99d6d8a516 = gettime() - self.var_5435357a9c9d646c;
      var_4b17b8b1c18b5fce = self.var_2b78c8680d226788;

      if(var_d483ef99d6d8a516 < var_4b17b8b1c18b5fce) {
        var_6ee34b616ece05d0 = max(current_speed - self.var_fd60a60949ec2b62, self.var_aab6f00f71522ef5);
      } else {
        var_6ee34b616ece05d0 = min(current_speed + self.var_fd60a60949ec2b62, self.var_199a80096563a53a * self.var_c14ef073704e2d9f);
      }

      self.var_392df2a13f5c07f7 = vectorNormalize(var_392df2a13f5c07f7) * var_6ee34b616ece05d0;
    }

    if(self.state == 5) {
      velocity = min(self.var_460de0f88706f477, self.var_199a80096563a53a * self.var_c14ef073704e2d9f);

      if(self.var_6ec23f62bce85ebb) {
        tracecontents = trace::create_contents(0, 1, 1, 0, 0, 1, 0, 0, 0, 0, 0);
      } else {
        tracecontents = trace::create_contents(0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0);
      }

      trace = trace::ray_trace(self.origin, target_pos, self, tracecontents);

      if(trace["fraction"] < 1) {
        target_pos = trace["position"];
        var_69bc5d85faa53e8e = trace["fraction"];
      }

      dist_to_target = distance(self.origin, target_pos);
      var_dd2569e5d8cba19f = 20;

      if(dist_to_target <= var_dd2569e5d8cba19f) {
        if(!isDefined(var_69bc5d85faa53e8e)) {
          var_69bc5d85faa53e8e = dist_to_target / var_dd2569e5d8cba19f;
        }

        if(var_69bc5d85faa53e8e < 0.2) {
          var_69bc5d85faa53e8e = 0;
        }

        velocity *= var_69bc5d85faa53e8e;
      }

      self.var_392df2a13f5c07f7 = velocity * anglesToForward(target_angles);
    }
  }

  if(self.state == 4) {
    var_562085c3a13bb970 = current_angles + (current_angles[0] * -1, getdvarfloat(@ "hash_c20b6c498e282903", 150) * var_ca2b150ab73f33c7, 0);
    forward_dir = anglesToForward(var_562085c3a13bb970);
    current_speed = length(self.var_392df2a13f5c07f7);
    var_6ee34b616ece05d0 = max(current_speed - self.var_fd60a60949ec2b62, self.var_aab6f00f71522ef5);
    self.var_392df2a13f5c07f7 = forward_dir * var_6ee34b616ece05d0;
  }

  if(self.var_6ec23f62bce85ebb) {
    tracecontents = trace::create_contents(0, 1, 1, 0, 0, 1, 0, 0, 0, 0, 0);
  } else {
    tracecontents = trace::create_contents(0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0);
  }

  trace = trace::ray_trace(self.origin, self.origin + self.var_392df2a13f5c07f7, self, tracecontents);

  if(trace["fraction"] < 1) {
    self.var_392df2a13f5c07f7 = self.var_392df2a13f5c07f7 * -1 * getdvarfloat(@ "hash_a02fb18b5abd33d5", 0.7);

    if(function_e5122cce0cd60bd2()) {
      line(self.origin, trace["<dev string:x52>"], (1, 0, 0), 1);
      function_b771817d6570411b("<dev string:x5b>", trace["<dev string:x52>"]);
    }
  }
}

function private function_7b3beb7dee8c5fb8(is_vertical, var_1e93f63e6c006f59) {
  var_60ab41322253e19f = self.var_913034dd2a3a074c ?? 1;
  var_d483ef99d6d8a516 = gettime() - self.var_5435357a9c9d646c;
  acceleration_time = 5000;

  if(var_d483ef99d6d8a516 < acceleration_time) {
    var_33d0f868f658e577 = math::remap(var_d483ef99d6d8a516, 0, acceleration_time, 0, 1);
    var_60ab41322253e19f *= var_33d0f868f658e577;
  } else {
    var_4193955b25309ca2 = 500;
    var_3ef0280c1b384aef = clamp(math::remap(var_1e93f63e6c006f59, 0, var_4193955b25309ca2, 0, 1), 0, 1);
    var_60ab41322253e19f += (1 - var_60ab41322253e19f) * (1 - var_3ef0280c1b384aef);
  }

  return var_60ab41322253e19f;
}

function private function_68874feeafbc6f03(var_12abcc2435b969db, var_1e93f63e6c006f59) {
  target_pos = var_12abcc2435b969db;

  if(self.state == 3) {
    var_ee2023ae4b1e6 = getdvarfloat(@ "hash_db895954aaa6ff", 0.2);
    target_pos = (math::lerp(self.origin[0], target_pos[0], var_ee2023ae4b1e6), math::lerp(self.origin[1], target_pos[1], var_ee2023ae4b1e6), math::lerp(self.origin[2], target_pos[2], 1));
    var_d483ef99d6d8a516 = gettime() - self.var_5435357a9c9d646c;
    var_fa288ba687ece6e = 3000;

    if(var_d483ef99d6d8a516 < var_fa288ba687ece6e && self.var_ad5f2394365bffce == self.state) {
      var_43ce25ec90db2156 = math::remap(var_d483ef99d6d8a516, 0, var_fa288ba687ece6e, 0, 180);
      var_4791d85f91a54b39 = sin(var_43ce25ec90db2156);
      var_518866b050863204 = getdvarfloat(@ "hash_1e6ae20696779f0d", 100) * var_4791d85f91a54b39;
      target_pos += (0, 0, var_518866b050863204);
    }
  }

  target_angles = vectortoangles(target_pos - self.origin);
  return target_angles;
}

function private function_a515dc70af401de4(var_12abcc2435b969db, var_ca2b150ab73f33c7, var_392df2a13f5c07f7, var_c81ce2f2fe605c72 = 1) {
  push_vector = (0, 0, 0);

  if(var_c81ce2f2fe605c72) {
    trace = trace::ray_trace(self.origin, self.origin + var_392df2a13f5c07f7, self);

    if(function_e5122cce0cd60bd2()) {
      line(self.origin, self.origin + var_392df2a13f5c07f7, (1, 1, 0), 0.5);
    }

    if(trace["fraction"] < 1) {
      ground_offset = getdvarfloat(@ "hash_60864e18cad10506", 100);
      position = trace["position"] + (0, 0, ground_offset);
      push_vector = (0, 0, var_392df2a13f5c07f7[2] * -1);

      if(function_e5122cce0cd60bd2()) {
        line(self.origin, position, (1, 0, 0), 1);
        function_b771817d6570411b("<dev string:x64>", position);
      }
    }
  }

  return push_vector;
}

function function_1daa47d9cb60a41c() {
  devgui::function_9082edeb5db93280("<dev string:x6e>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x88>", "<dev string:xa1>", &function_1fcb4daea9318627);
  devgui::function_77df7fe7dd273e10();
}

function private function_3c0a87867f1b5ace(state) {
  switch (state) {
    case 0:
      return "<dev string:xba>";
    case 1:
      return "<dev string:xc4>";
    case 2:
      return "<dev string:xc9>";
    case 3:
      return "<dev string:xd5>";
  }

  return "<dev string:xef>";
}

function private function_1c66afd9545b6b24() {
  self endon(#"death");

  while(true) {
    if(!function_e5122cce0cd60bd2()) {
      waitframe();
      continue;
    }

    sphere(self.origin, 30, (1, 0, 0));

    if(isDefined(self.var_451b9e05eb4e4094)) {
      utility::draw_arrow(self.origin, self.var_451b9e05eb4e4094, (1, 0, 0));
    }

    print3d(self.origin + (0, 0, 90), "<dev string:xf0>" + function_3c0a87867f1b5ace(self.state), (1, 0, 0), 0.5, 0.5);
    waitframe();
  }
}

function private function_e5122cce0cd60bd2() {
  return getdvarint(@ "hash_b9852c62ef771212", 0) > 0;
}

function private function_1fcb4daea9318627() {
  devgui::function_3f8a26ec96988e80("<dev string:xa1>", @ "hash_b9852c62ef771212");
}

function private function_b771817d6570411b(text, pos) {
  if(function_e5122cce0cd60bd2()) {
    if(!isDefined(pos)) {
      pos = self.origin + (0, 0, 70);
    }

    print3d(pos, "<dev string:xfd>" + text, (1, 0, 0));
  }
}

# /