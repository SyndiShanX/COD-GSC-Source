/**************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_move.gsc
**************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_leap_attack.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm_bb;
#using scripts\common\debug;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_4b1486fcece7bdc2;

function function_d09624bb6e4f4dc1() {}

function function_3094f70cd18ac6fd() {
  self function_6e8526b0ec373745(0.01);
  self.var_20fe9732aaa214e7 = 0;
}

function function_c2c4bced26d97b81(taskid, params) {
  ent = self.enemy;

  if(!isDefined(ent)) {
    return anim.failure;
  }

  if(self getaiblackboarddynamic("in_turning") == 1) {
    function_d5c151b49d95b388(self);
    return anim.success;
  }

  if(self getaiblackboarddynamic("in_exit") == 1) {
    function_d5c151b49d95b388(self);
    return anim.success;
  }

  closest_point = getclosestpointonnavmesh(ent.origin, self, 1, 1, 1);
  var_1fa3ee9cda6f53ff = utility::ent_flag("in_melee") && length(self getvelocity()) > 50;
  is_locked = gettime() < self.var_78b6211d7b7bb6dd;

  if(!isDefined(closest_point) || is_locked) {
    if(function_b0443635804311af()) {
      print3d(self.origin + (0, 0, 200), "<dev string:x24>" + is_locked, (1, 0, 0));
    }

    var_4f1d6c69f471edad = function_c6861d04ef1fe32c();

    if(var_4f1d6c69f471edad) {
      zombie_utils::function_578a4940ca2d03d0(var_4f1d6c69f471edad);
      self.var_2888d9b4e47619e8 = 0;
      return anim.success;
    }

    if(self.var_c78b2c94679211a5 && closest_point) {
      function_c88616ad077175ae(closest_point);
    }

    return anim.success;
  }

  goal_pos = closest_point;
  var_f02e6f78c508fd95 = 1;
  var_d92579af7406e9d0 = 1;

  if(self pathdisttogoal() <= 0) {
    if(function_b0443635804311af()) {
      print3d(closest_point + (0, 0, 200), "<dev string:x54>", (1, 0, 0));
    }

    var_4f1d6c69f471edad = function_c6861d04ef1fe32c();

    if(var_4f1d6c69f471edad) {
      zombie_utils::function_578a4940ca2d03d0(var_4f1d6c69f471edad);
      self.var_2888d9b4e47619e8 = 0;
      self.var_78b6211d7b7bb6dd = gettime() + getdvarfloat(@ "hash_678c0d52eff7bc57", 4000);
      return anim.success;
    }

    if(self.var_c78b2c94679211a5) {
      function_c88616ad077175ae(closest_point);
    }

    return anim.success;
  }

  var_fa862a030a664309 = gettime() - (self.var_20fe9732aaa214e7 ?? 0);
  var_e589b76473e747d = var_fa862a030a664309 > 0 && var_fa862a030a664309 <= utility::function_4b74c15943231980(level.framedurationseconds);

  if(var_f02e6f78c508fd95) {
    function_d5c151b49d95b388(self);
  }

  if(var_e589b76473e747d) {
    zombie_utils::function_578a4940ca2d03d0(goal_pos);
    self.var_2888d9b4e47619e8 = var_f02e6f78c508fd95;
  }

  return anim.success;
}

function function_a57981c69bfa759(taskid, params) {
  if(getdvarfloat(@ "hash_e74f909185bbd81", 0) > 0) {
    return anim.success;
  }

  if(self getaiblackboarddynamic("in_turning") == 1) {
    function_d5c151b49d95b388(self);
    return anim.success;
  }

  if(self getaiblackboarddynamic("in_exit") == 1) {
    function_d5c151b49d95b388(self);
    return anim.success;
  }

  var_4f1d6c69f471edad = function_c6861d04ef1fe32c();

  if(!isDefined(var_4f1d6c69f471edad)) {
    return anim.success;
  }

  zombie_utils::function_578a4940ca2d03d0(var_4f1d6c69f471edad);
  self.var_2888d9b4e47619e8 = 0;
  return anim.success;
}

function function_ddfde6bc631d822f(taskid, params) {
  if(function_bffa9d4e4933204c()) {
    utility::delaycall(level.framedurationseconds, &kill);
    return anim.success;
  }

  var_4f1d6c69f471edad = function_c6861d04ef1fe32c();

  if(!isDefined(var_4f1d6c69f471edad)) {
    if(self.var_c78b2c94679211a5) {
      var_81489c1898a2b7b1 = function_73b7589923db3b15();

      if(var_81489c1898a2b7b1) {
        if(self getgoalpos(3) != var_81489c1898a2b7b1) {
          self clearpath();
        }

        zombie_utils::function_578a4940ca2d03d0(var_81489c1898a2b7b1, 2);
        self.var_2888d9b4e47619e8 = 0;
      }
    }

    return anim.running;
  }

  zombie_utils::function_578a4940ca2d03d0(var_4f1d6c69f471edad, 2);
  self.var_2888d9b4e47619e8 = 0;
  return anim.running;
}

function private function_c88616ad077175ae(goal_pos) {
  function_d5c151b49d95b388(self);
  zombie_utils::function_578a4940ca2d03d0(goal_pos);
  self.var_2888d9b4e47619e8 = 1;
}

function private function_73b7589923db3b15() {
  var_9c62c0d8300515ca = 150;
  var_190843641fc38b2a = squared(32);
  var_fc8cc4ca11d0f177 = self.origin - anglesToForward(self.angles) * var_9c62c0d8300515ca;
  var_81489c1898a2b7b1 = getclosestpointonnavmesh(var_fc8cc4ca11d0f177, self, 0, 1, 1);

  if(!var_81489c1898a2b7b1 || distancesquared(var_81489c1898a2b7b1, self.origin) <= var_190843641fc38b2a) {
    return;
  }

  return var_81489c1898a2b7b1;
}

function private function_bffa9d4e4933204c() {
  if(namespace_f0563419ebc8af00::function_ca93a70756d80278()) {
    return false;
  }

  var_3c5ea4cb360b8450 = 525;
  var_ed4f9e6b5701c53f = self.origin + anglesToForward(self.angles) * var_3c5ea4cb360b8450;
  var_56ef6b553eeebefd = navtrace(self.origin, var_ed4f9e6b5701c53f, undefined, 1);
  hit_wall = var_56ef6b553eeebefd["fraction"] < 1;

  if(function_b0443635804311af()) {
    col = hit_wall ? (1, 0, 0) : (0, 1, 0);
    line(self.origin, var_56ef6b553eeebefd["<dev string:x76>"], col, 1, 1);
    sphere(var_ed4f9e6b5701c53f, 10, col, 1);
  }

  if(hit_wall) {
    return false;
  }

  sign = -1;

  while(sign < 2) {
    var_8af5d7ba4e668781 = anglestoright(self.angles) * sign * 75;
    var_56ef6b553eeebefd = navtrace(self.origin, var_ed4f9e6b5701c53f + var_8af5d7ba4e668781, undefined, 1);
    hit_wall = var_56ef6b553eeebefd["fraction"] < 1;

    if(function_b0443635804311af()) {
      col = hit_wall ? (1, 0, 0) : (0, 1, 0);
      line(self.origin, var_56ef6b553eeebefd["<dev string:x76>"], col, 1, 1);
      sphere(var_ed4f9e6b5701c53f, 10, col, 1);
    }

    if(hit_wall) {
      return false;
    }

    sign += 2;
  }

  centroid = self getcentroid();
  var_9da1424119493160 = 200;
  var_218c45f7e69d3dae = (var_ed4f9e6b5701c53f[0], var_ed4f9e6b5701c53f[1], centroid[2]) - anglestoright(self.angles) * var_9da1424119493160;
  trace_end = var_218c45f7e69d3dae + anglestoright(self.angles) * var_9da1424119493160 * 2;
  trace = trace::ray_trace(var_218c45f7e69d3dae, trace_end, self);
  var_e3413ffc094b80d9 = trace["fraction"] < 1;

  if(function_b0443635804311af()) {
    col = var_e3413ffc094b80d9 ? (1, 0, 0) : (0, 1, 0);
    line(var_218c45f7e69d3dae, trace_end, col, 1, 1);
  }

  if(var_e3413ffc094b80d9) {
    return false;
  }

  var_ba77384f7bf3c545 = anglesToForward(self.angles) * -0.5 * var_3c5ea4cb360b8450;
  var_c7a7b61a1b33b083 = 1;

  while(var_c7a7b61a1b33b083 <= 1) {
    var_218c45f7e69d3dae += var_ba77384f7bf3c545;
    trace_end += var_ba77384f7bf3c545;
    trace = trace::ray_trace(var_218c45f7e69d3dae, trace_end, self);
    var_e3413ffc094b80d9 = trace["fraction"] < 1;

    if(function_b0443635804311af()) {
      col = var_e3413ffc094b80d9 ? (1, 0, 0) : (0, 1, 0);
      line(var_218c45f7e69d3dae, trace_end, col, 1, 1);
    }

    if(var_e3413ffc094b80d9) {
      return false;
    }

    var_c7a7b61a1b33b083 += 1;
  }

  if(self.var_2700f357dda9c693) {
    params = {};
    params.var_ed4f9e6b5701c53f = var_ed4f9e6b5701c53f;

    foreach(var_1ef6f8ab48f5db69 in self.var_2700f357dda9c693) {
      if(![[var_1ef6f8ab48f5db69]](params)) {
        return false;
      }
    }
  }

  utility::ent_flag_set("space_to_die");
  return true;
}

function private function_e77bdad5eef02352(obstacle) {
  waitframe();
  waitframe();
  destroynavobstacle(obstacle);
}

function private function_d5c151b49d95b388(phobos) {
  if(function_1f629770169d9422(phobos)) {
    var_5adb36f07865acc6 = getdvarfloat(@ "hash_37bb049231a702d4", 150);

    if(isDefined(phobos.var_f9a759bcc48cca8f) && gettime() - phobos.var_f9a759bcc48cca8f < 1000 || phobos pathdisttogoal() <= 0 && !utility::time_has_passed(phobos.var_20fe9732aaa214e7, 1)) {
      var_5adb36f07865acc6 *= 6;
    }

    var_70d056a999e7f2f0 = phobos.angles;
    path = phobos getpath();

    if(phobos pathdisttogoal() > 0) {
      var_70d056a999e7f2f0 = phobos.angles;
      phobos.var_20fe9732aaa214e7 = gettime();
    }

    var_2523aeb22a97373c = phobos.origin - anglesToForward(phobos.angles) * var_5adb36f07865acc6;
    var_fa36606f863df608 = (5, getdvarfloat(@ "hash_fe264d701219989a", 200), 300);
    obstacle = function_c7ae01968233ffce("zombie_xlarge_wide", var_2523aeb22a97373c, var_fa36606f863df608, var_70d056a999e7f2f0);
    thread function_e77bdad5eef02352(obstacle);

    if(function_b0443635804311af()) {
      debug::function_76204bee46fa39fd(var_2523aeb22a97373c, var_fa36606f863df608, var_70d056a999e7f2f0, level.framedurationseconds * 2, (1, 0, 0.2));
    }
  }
}

function private function_1f629770169d9422(phobos) {
  return true;
}

function private function_c6861d04ef1fe32c() {
  self.var_c78b2c94679211a5 = 0;
  goal_pos = self getgoalpos();
  var_9681e16ac5bcc83a = asm_bb::bb_movetyperequested("walk") ? 300 : 600;
  var_9681e16ac5bcc83a = getdvarfloat(@ "hash_b69abc5c1d5c1ef0", var_9681e16ac5bcc83a);

  if(isDefined(goal_pos) && self pathdisttogoal() > var_9681e16ac5bcc83a && !self.var_2888d9b4e47619e8) {
    return;
  }

  goal_pos = function_290f8c14dbc57398(self);

  if(goal_pos == self.origin) {
    self.var_f9a759bcc48cca8f = gettime();
    self.var_c78b2c94679211a5 = 1;
    return;
  }

  return goal_pos;
}

function function_290f8c14dbc57398(var_776bac28c7410da, var_cfb5dc6e8df2500f = asm_bb::bb_movetyperequested("walk") ? 600 : 800) {
  var_cfb5dc6e8df2500f = getdvarfloat(@ "hash_7c49b759744546f1", var_cfb5dc6e8df2500f);
  var_e1fee39f7ac6f81e = getdvarfloat(@ "hash_e5622d9e52d8a458", 5);
  var_567c8ebab6562c2e = getdvarfloat(@ "hash_d54ca0a72c4fd9ed", 1);
  var_e6ef1231966449aa = var_776bac28c7410da.origin;
  base_angles = var_776bac28c7410da.angles;
  forward_dir = anglesToForward(base_angles);

  for(b = 0; b < var_567c8ebab6562c2e; b++) {
    trace_results = [];

    for(i = 0; i < 8; i++) {
      if(i == 3 || i == 5) {
        trace_results[i] = [var_e6ef1231966449aa, -999999, -999999];
        continue;
      }

      test_yaw = base_angles[1] + i * 45;
      var_57a8878354a1a96b = (base_angles[0], test_yaw, base_angles[2]);
      var_b5c649f4f0fa3832 = anglesToForward(var_57a8878354a1a96b);
      check_end = var_e6ef1231966449aa + var_b5c649f4f0fa3832 * var_cfb5dc6e8df2500f;
      var_7e3983c4ec570831 = getclosestpointonnavmesh(check_end, var_776bac28c7410da, 1, 1, 0, 0);

      if(!isDefined(var_7e3983c4ec570831) || distance(var_7e3983c4ec570831, var_e6ef1231966449aa) < 200) {
        trace_results[i] = [var_e6ef1231966449aa, -999999, -999999];
        continue;
      }

      var_59485b1eda8dd255 = distance(var_e6ef1231966449aa, var_7e3983c4ec570831);
      var_f12a7573e8eeca95 = vectordot(forward_dir, var_b5c649f4f0fa3832);

      if(function_b0443635804311af()) {
        line(var_e6ef1231966449aa, var_7e3983c4ec570831, (0.9, 0.1, 0));
      }

      trace_results[i] = [var_7e3983c4ec570831, var_59485b1eda8dd255, var_f12a7573e8eeca95];
    }

    for(j = 0; j < trace_results.size; j++) {
      for(k = j + 1; k < trace_results.size; k++) {
        if(trace_results[k][1] > trace_results[j][1]) {
          temp = trace_results[j];
          trace_results[j] = trace_results[k];
          trace_results[k] = temp;
        }
      }
    }

    var_e5eeb207c5f676da = var_e6ef1231966449aa;
    var_6b604a7c81e08b1f = 0;
    var_e989e64ecb1c4f0f = min(var_e1fee39f7ac6f81e, trace_results.size);

    while(!var_6b604a7c81e08b1f) {
      var_e3eab751eefd3bd0 = -999999;
      var_77802bd6c1c74983 = -1;

      for(m = 0; m < var_e989e64ecb1c4f0f; m++) {
        var_f12a7573e8eeca95 = trace_results[m][2];

        if(var_f12a7573e8eeca95 > var_e3eab751eefd3bd0) {
          var_e3eab751eefd3bd0 = var_f12a7573e8eeca95;
          var_77802bd6c1c74983 = m;
        }
      }

      if(var_77802bd6c1c74983 <= -1) {
        break;
      }

      var_35b8f54c259f8b32 = trace_results[var_77802bd6c1c74983][0];
      var_e5eeb207c5f676da = var_35b8f54c259f8b32;
      var_6b604a7c81e08b1f = 1;
    }

    if(!var_6b604a7c81e08b1f || var_e5eeb207c5f676da == var_e6ef1231966449aa) {
      break;
    }

    var_e6ef1231966449aa = var_e5eeb207c5f676da;
  }

  sphere(var_e6ef1231966449aa, 10, (0, 1, 0));

  return var_e6ef1231966449aa;
}

function private function_b0443635804311af() {
  return getdvarint(@ "hash_682b6127a16b673", 0) > 0;
}

# /