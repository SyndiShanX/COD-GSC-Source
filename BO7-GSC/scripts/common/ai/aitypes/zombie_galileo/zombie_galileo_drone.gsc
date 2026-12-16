/*****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_galileo\zombie_galileo_drone.gsc
*****************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zombie_galileo_drone;

function precache(classname, aitypescriptbundle) {}

function private function_cfbb84b3d7bc65b8(params) {
  level.scr_anim[self.animname]["spawn"] = "spawn";
  callback::get_template(self.animsetname) callback::add(#"on_ai_killed", &on_galileo_drone_killed);
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);

  function_10d4deb2c71f00b6();
}

function function_5926091c8773b3bc(params) {
  if(isexplosivedamagemod(params.smeansofdeath)) {
    return (params.idamage * (1 - (self.var_ab7cd903b6b054b5 ?? 0)));
  }

  return params.idamage;
}

function function_9f018855976702df(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  callback::add("on_first_ai_init", &function_cfbb84b3d7bc65b8);
  zombie_utils::function_dfae6a5bd222c586(&function_5926091c8773b3bc);
  self.var_a13bed1ac47e1b2c = 1;
  self.var_33d9fb83f023e633 = 1;
  self.var_f0ad3eb1431e0b9e = 1;
  self.var_772c1d46c61305f8 = 1;
  self.var_825b17c932865df = 1;
  self.var_15598d8e493afe88 = 1;
  self.ignore_enemy_count = 1;
  self.var_1dee334bf7b8a2d9 = 1;
  self.var_4ed7db6a0182ca99 = 1;
  self.var_5f1f874776178f2 = 1;
  val::set("galileo_drone", "ignore_cleanup", 1);
  val::set("galileo_drone", "allow_give_point", 0);
  self.var_eaa1f392a238b64 = 0;
  self.var_3091d363efa614bc = 0;
  self.var_7242c0bd48621253 = 1;
  thread initscriptable();
  thread function_4236235c564848cd();
  self.noragdoll = 1;
  return anim.success;
}

function initscriptable() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  self hide();
  waitframe();
  self show();

  if(self isscriptable()) {
    utility::function_32b24db3127bff40(#"base", "base_spawn");
  }
}

function function_806b93de64c789c1(taskid) {
  if(self islinked() || !self.var_eaa1f392a238b64 || self.var_21bfaac3993bbd56) {
    if(self.var_21bfaac3993bbd56) {
      self setbtgoalpos(3, self.origin);
      return anim.failure;
    }

    return anim.success;
  }

  if(isDefined(self.owner) && isDefined(self.goal_pos)) {
    self.var_3091d363efa614bc = 1;

    if(distancesquared(self.goal_pos, self.owner.origin) > 40000) {
      goal_pos = function_3fc5b2fcd8b7fae1(1);

      if(goal_pos) {
        self.goal_pos = goal_pos;
      }
    }

    var_cdb48057194de783 = self.goal_pos;

    if(!self isposreachable(self.goal_pos)) {
      var_cdb48057194de783 = self getclosestreachablepointonnavmesh(self.goal_pos);
    }

    var_cfe8a18a315c1efb = distance2dsquared(var_cdb48057194de783, self.origin);

    if(var_cfe8a18a315c1efb > 900) {
      if(getdvarint(@ "hash_f3a8a3e2d104335f", 0)) {
        sphere(self.goal_pos, 10, (1, 0, 0));
        sphere(var_cdb48057194de783, 10, (1, 0.5, 0));
        sphere(self.origin, 15, (1, 1, 0));
      }

      self setbtgoalpos(3, var_cdb48057194de783);
      return anim.success;
    }
  }

  self setbtgoalpos(3, self.origin);

  if(self.var_3091d363efa614bc) {
    self.var_3091d363efa614bc = 0;
    thread function_76cd4774a9d6317a();
  }

  return anim.failure;
}

function private function_76cd4774a9d6317a() {
  self notify(#"hash_38b722cd1e00b22f");
  self endon(#"hash_38b722cd1e00b22f");
  level endon(#"game_ended");
  self endon(#"death");
  function_4b411af10f83c124(function_9c2e1c6429c894ad(), 1);
  self.goal_pos = undefined;
  thread function_51be270b46ad8fc4();
}

function private function_4236235c564848cd() {
  self notify(#"hash_50ba63c328348251");
  self endon(#"hash_50ba63c328348251");
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    if(self.var_3091d363efa614bc || self islinked() || !self.var_7242c0bd48621253 || self.var_21bfaac3993bbd56) {
      waitframe();
      continue;
    }

    goal_pos = function_3fc5b2fcd8b7fae1();

    if(!isDefined(goal_pos)) {
      waitframe();
      continue;
    }

    var_5bb0d8caf5a7035b = function_9c2e1c6429c894ad();
    var_dcb0bee78f9eb9e9 = goal_pos[2] + var_5bb0d8caf5a7035b;
    goal_pos = (goal_pos[0], goal_pos[1], var_dcb0bee78f9eb9e9);

    if(getdvarint(@ "hash_f3a8a3e2d104335f", 0)) {
      sphere(goal_pos, 10, (1, 1, 1), 0, 2);
      sphere(self.origin, 15, (1, 1, 0), 0, 2);
    }

    control_pos = function_5373f8f9195043cd(goal_pos);

    if(!isDefined(control_pos)) {
      control_pos = (self.mover.origin + goal_pos) * 0.5;
    }

    var_684c5e2fde2d8542 = function_2464bfac96338b02(self.origin, control_pos, goal_pos);

    if(var_684c5e2fde2d8542) {
      dis = (distance(self.origin, control_pos) + distance(control_pos, goal_pos)) * 0.65;
      time = dis / self.var_c825e87078a0e310.var_31c81b1ba1f4a2fc;

      if(time >= self.var_c825e87078a0e310.sweepcooldown) {
        time = self.var_c825e87078a0e310.sweepcooldown - 0.1;
      }

      thread function_b9e26009847f6691(goal_pos, control_pos, time);

      if(getdvarint(@ "hash_f3a8a3e2d104335f", 0)) {
        sphere(self.origin, 10, (1, 0, 0), 0, 100);
        sphere(control_pos, 10, (0, 1, 0), 0, 100);
        sphere(goal_pos, 10, (0, 0, 1), 0, 100);
      }
    } else {
      thread function_4b411af10f83c124(70);
      self.goal_pos = (goal_pos[0], goal_pos[1], self.owner.origin[2]);
    }

    waitframe();
  }
}

function private function_3fc5b2fcd8b7fae1(update) {
  goal_pos = undefined;

  if(isDefined(self.owner)) {
    var_c4b779b572032603 = self.owner.origin - self.origin;
    var_b74894b38cd388f8 = vectornormalize2(var_c4b779b572032603);
    var_74ec3f44498f1dfd = self.owner getentityvelocity();
    var_74ec3f44498f1dfd = (var_74ec3f44498f1dfd[0], var_74ec3f44498f1dfd[1], 0);
    var_7ba411e09dd83f1b = lengthsquared(var_74ec3f44498f1dfd) > 900;
    var_7086ac9bc12867dc = undefined;

    if(var_7ba411e09dd83f1b) {
      right_vec = vectorcross(var_b74894b38cd388f8, (0, 0, 1));
      var_8a176eda25ef62f8 = self.owner.origin + right_vec * 100;
      var_6b3c78085fd06fc7 = self.owner.origin - right_vec * 100;
      var_af4ff773ba1feac0 = math::function_3e18e1db2522ea75(self.origin, var_8a176eda25ef62f8, self.owner.origin, self.owner.origin + var_74ec3f44498f1dfd * 4);

      if(var_af4ff773ba1feac0) {
        var_7086ac9bc12867dc = 1;
      } else {
        var_af4ff773ba1feac0 = math::function_3e18e1db2522ea75(self.origin, var_6b3c78085fd06fc7, self.owner.origin, self.owner.origin + var_74ec3f44498f1dfd * 4);

        if(var_af4ff773ba1feac0) {
          var_7086ac9bc12867dc = -1;
        }
      }
    }

    if(!var_7086ac9bc12867dc && update && self.goal_pos) {
      var_b1da1c624757c6f = self.goal_pos - self.origin;
      var_5d78a65022b6a71f = var_b1da1c624757c6f[0] * var_c4b779b572032603[1] - var_b1da1c624757c6f[1] * var_c4b779b572032603[0];
      var_7086ac9bc12867dc = var_5d78a65022b6a71f < 0 ? 1 : -1;
    }

    if(!var_7086ac9bc12867dc) {
      var_bd2a1a5f4715f475 = 0;

      foreach(drone in self.owner.drones) {
        if(drone != self) {
          var_462b3f552d62127e = drone.origin - self.origin;
          var_5d78a65022b6a71f = var_462b3f552d62127e[0] * var_c4b779b572032603[1] - var_462b3f552d62127e[1] * var_c4b779b572032603[0];
          var_bd2a1a5f4715f475 += var_5d78a65022b6a71f > 0 ? 1 : -1;
        }
      }

      if(var_bd2a1a5f4715f475 == 0) {
        var_7086ac9bc12867dc = randomint(2) == 0 ? 1 : -1;
      } else {
        var_7086ac9bc12867dc = var_bd2a1a5f4715f475 > 0 ? 1 : -1;
      }
    }

    if(var_7ba411e09dd83f1b && vectordot(var_b74894b38cd388f8, var_74ec3f44498f1dfd) > 0) {
      var_85b5d6b91c21c28e = var_7086ac9bc12867dc * 45;
    } else {
      var_85b5d6b91c21c28e = var_7086ac9bc12867dc * randomfloatrange(45, 90);
    }

    var_d8b48005864df81e = rotatevector(var_b74894b38cd388f8, (0, var_85b5d6b91c21c28e, 0));
    goal_pos = self.owner.origin + var_d8b48005864df81e * randomfloatrange(50, 150);
    goal_pos = getclosestpointonnavmesh(goal_pos, self);
  }

  return goal_pos;
}

function private function_b9e26009847f6691(goal_pos, control_pos, time) {
  self notify(#"hash_1967f6281f56ca82");
  self endon(#"hash_1967f6281f56ca82");
  self endon(#"death");

  if(!isDefined(self.mover)) {
    mover = spawn("script_model", self.origin);
    self motionwarpcancel();
    self linkTo(mover);
    self.mover = mover;
    self function_786bb6aa1b76c7ee("is_flying", 1);
  }

  start_point = self.mover.origin;
  end_point = goal_pos;
  control_point = control_pos;
  var_a334a481e9feb004 = time;

  while(self.mover && var_a334a481e9feb004 > 0) {
    if(self.owner) {
      dist_sqr = distance2dsquared(goal_pos, self.owner.origin);

      if(dist_sqr < 900 || dist_sqr > 40000) {
        break;
      }
    }

    anim_rate = asm::function_27be172b46a89235();

    var_2fbfe8a2ace73afe = self.mover.origin;

    t = 1 - var_a334a481e9feb004 / time;
    op1 = pow(1 - t, 2);
    op2 = 2 * (1 - t) * t;
    op3 = pow(t, 2);
    var_ef9fef737304d1d3 = op1 * start_point[0] + op2 * control_point[0] + op3 * end_point[0];
    var_6336ee6c8b8156b2 = op1 * start_point[1] + op2 * control_point[1] + op3 * end_point[1];
    var_edffb87ca438466d = op1 * start_point[2] + op2 * control_point[2] + op3 * end_point[2];
    self.mover.origin = (var_ef9fef737304d1d3, var_6336ee6c8b8156b2, var_edffb87ca438466d);
    var_a334a481e9feb004 -= level.framedurationseconds * anim_rate;

    if(getdvarint(@ "hash_f3a8a3e2d104335f", 0)) {
      debug_color = vectorlerp((1, 0, 0), (0, 1, 0), anim_rate);
      level thread utility::draw_line_for_time(self.mover.origin, var_2fbfe8a2ace73afe, debug_color[0], debug_color[1], debug_color[2], time * 10);
    }

    waitframe();
  }

  if(self.mover && var_a334a481e9feb004 <= 0) {
    self.mover.origin = goal_pos;
  }

  if(self.mover) {
    self motionwarpcancel();
    self unlink();
    self.mover delete();
    self.mover = undefined;
  }

  self function_f2df0257c63f229("is_flying");
  thread function_51be270b46ad8fc4();
}

function private function_4b411af10f83c124(height, var_c9daf51cca03bf7a) {
  self notify(#"hash_58e58f12333fbb8c");
  self endon(#"hash_58e58f12333fbb8c");
  self endon(#"death");

  if(!isDefined(self.mover)) {
    mover = spawn("script_model", self.origin);
    self motionwarpcancel();
    self linkTo(mover);
    self.mover = mover;
  }

  var_956f568d1cde472c = (self.mover.origin[0], self.mover.origin[1], self.owner.origin[2]);
  var_c01964b0c50d05b1 = getclosestpointonnavmesh(var_956f568d1cde472c);

  if(!isDefined(var_c01964b0c50d05b1)) {
    var_c01964b0c50d05b1 = var_956f568d1cde472c;
  }

  traceresult = trace::ray_trace(self.mover.origin, var_c01964b0c50d05b1, self.owner.drones);
  hit = traceresult["fraction"] < 0.95;
  hit_pos = traceresult["position"];

  if(hit && hit_pos) {
    var_c01964b0c50d05b1 = hit_pos + (0, 0, 5);
  }

  var_ebf65eab28ee9c10 = (var_c01964b0c50d05b1[0], var_c01964b0c50d05b1[1], var_c01964b0c50d05b1[2] + height);
  traceresult = trace::ray_trace(var_c01964b0c50d05b1, var_ebf65eab28ee9c10, self.owner.drones);
  hit = traceresult["fraction"] < 0.95;
  hit_pos = traceresult["position"];

  if(hit && hit_pos) {
    var_ebf65eab28ee9c10 = hit_pos - (0, 0, 5);
  }

  self.var_7242c0bd48621253 = 0;
  self.var_eaa1f392a238b64 = 0;
  var_a334a481e9feb004 = 0.3;

  while(self.mover && var_a334a481e9feb004 > 0) {
    anim_rate = asm::function_27be172b46a89235();

    if(anim_rate <= 0) {
      anim_rate = 0.01;
    }

    self.mover moveTo(var_ebf65eab28ee9c10, var_a334a481e9feb004 / anim_rate);
    var_a334a481e9feb004 -= level.framedurationseconds * anim_rate;

    var_2fbfe8a2ace73afe = self.mover.origin;

    waitframe();

    if(getdvarint(@ "hash_f3a8a3e2d104335f", 0)) {
      debug_color = vectorlerp((1, 0, 0), (0, 1, 0), anim_rate);
      level thread utility::draw_line_for_time(self.mover.origin, var_2fbfe8a2ace73afe, debug_color[0], debug_color[1], debug_color[2], 3);
    }
  }

  if(self.mover) {
    self motionwarpcancel();
    self unlink();
    self.mover delete();
    self.mover = undefined;
  }

  self function_f2df0257c63f229("is_flying");
  self.var_7242c0bd48621253 = var_c9daf51cca03bf7a;
  self.var_eaa1f392a238b64 = !self.var_7242c0bd48621253;
}

function private function_51be270b46ad8fc4(var_6dec218a81ceca6) {
  self notify(#"hash_377d3762a0485dcc");
  self endon(#"hash_377d3762a0485dcc");
  level endon(#"game_ended");
  self endon(#"death");
  self.var_21bfaac3993bbd56 = 1;

  if(!isDefined(self.mover)) {
    mover = spawn("script_model", self.origin);
    self motionwarpcancel();
    self linkTo(mover);
    self.mover = mover;
    self function_786bb6aa1b76c7ee("is_flying", 1);
  }

  time = 0;
  speed = 1;
  var_90561ac11998236b = self.origin;
  cooldown = max(1, randomfloatrange(self.var_c825e87078a0e310.sweepcooldown - 0.5, self.var_c825e87078a0e310.sweepcooldown + 0.5)) + (var_6dec218a81ceca6 ?? 0);
  time_limit = gettime() + cooldown * 1000;

  while(self.mover && time_limit > gettime()) {
    if(self.owner) {
      var_c4b779b572032603 = self.owner.origin - self.origin;
      var_74ec3f44498f1dfd = self.owner getentityvelocity();
      var_74ec3f44498f1dfd = (var_74ec3f44498f1dfd[0], var_74ec3f44498f1dfd[1], 0);

      if(lengthsquared(var_74ec3f44498f1dfd) > 900 && vectordot(var_c4b779b572032603, var_74ec3f44498f1dfd) > 0) {
        max_range = 40000;
      } else {
        max_range = 90000;
      }

      dist_sqr = length2dsquared(var_c4b779b572032603);

      if(dist_sqr < 900 || dist_sqr > max_range) {
        break;
      }
    }

    var_6453b6e576484010 = math::function_8e0d0a2392b676f2(time, 8, 8, 4, 2, 3, 5);
    time += level.framedurationseconds * speed;
    speed = min(50, speed + 1);
    self.mover.origin = var_90561ac11998236b + var_6453b6e576484010;
    waitframe();
  }

  if(self.mover) {
    self motionwarpcancel();
    self unlink();
    self.mover delete();
    self.mover = undefined;
  }

  self function_f2df0257c63f229("is_flying");
  self.var_21bfaac3993bbd56 = 0;
}

function private function_9c2e1c6429c894ad() {
  return randomfloatrange(70, 110);
}

function private function_2464bfac96338b02(start_pos, control_pos, end_pos) {
  traceresult = trace::ray_trace(start_pos, control_pos, self);
  hit = traceresult["fraction"] < 0.95;

  if(hit) {
    return false;
  }

  traceresult = trace::ray_trace(start_pos, end_pos, self);
  hit = traceresult["fraction"] < 0.95;

  if(hit) {
    return false;
  }

  traceresult = trace::ray_trace(control_pos, end_pos, self);
  hit = traceresult["fraction"] < 0.95;

  if(hit) {
    return false;
  }

  return true;
}

function private function_5373f8f9195043cd(goal_pos) {
  var_3d415a8f488dc48a = goal_pos - self.origin;
  dist = length(var_3d415a8f488dc48a);
  var_b1074c004b513429 = (self.origin + goal_pos) * 0.5;
  var_9cc615719f324d9a = vectornormalize2(var_b1074c004b513429 - self.owner.origin);
  control_pos = var_b1074c004b513429 + var_9cc615719f324d9a * min(200, randomfloatrange(dist * 0.33, dist * 0.66));
  traceresult = trace::ray_trace(var_b1074c004b513429, control_pos, self);
  hit = traceresult["fraction"] < 0.95;

  if(hit && isDefined(traceresult["position"])) {
    control_pos = traceresult["position"];
  }

  return control_pos;
}

function private on_galileo_drone_killed(params) {
  if(self.mover) {
    self.mover delete();
    self.mover = undefined;
  }
}

function private function_7967b606bd03ebf0(params) {
  body = zombie_utils::function_4e99fb1239980783(params);

  if(isDefined(body)) {
    body endon(#"corpse_deleted");
    body utility::function_32b24db3127bff40("death", "death");
    wait 0.1;
    body delete();
  }
}

function function_10d4deb2c71f00b6() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3d>", "<dev string:x62>", &function_bd335da6f3a4f8f7);
  devgui::function_77df7fe7dd273e10();
}

function private function_bd335da6f3a4f8f7() {
  devgui::function_3f8a26ec96988e80("<dev string:x87>", @ "hash_f3a8a3e2d104335f");
}

# /