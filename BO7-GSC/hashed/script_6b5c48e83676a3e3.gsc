/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6b5c48e83676a3e3.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_673dd6f273933b89;

function private autoexec function_570ae7f4c070deac() {
  if(level.gametypebundle.enablezombiespreader) {
    level callback::add("on_zombie_ai_spawned", &function_58a90b939cb0b562);
    val::register("disallow_zombie_spreader", 0, 1, "$self", &disallow_zombie_spreader, "$value");
  }
}

function private function_58a90b939cb0b562(params) {
  if(self.enablespreading) {
    thread function_7c6616850c3655f1();
  }

  if(self.var_5ef407fd795e3461) {
    thread function_10acfcf1091d35ab();
  }
}

function private function_7c6616850c3655f1() {
  self endon(#"death");
  var_94ba7a817c713161 = 1000;
  var_8ff405c65e3acb6e = randomfloat(var_94ba7a817c713161);
  var_f9b7e60e3ab4dd1b = self.var_d6894f01a36b4ff3.var_446f1df7786c277d ?? 35;
  rate = self.var_d6894f01a36b4ff3.var_acf561aaf432388f ?? 0.05;

  var_f9b7e60e3ab4dd1b = getdvarfloat(@ "avoidancemaxradius", var_f9b7e60e3ab4dd1b);
  rate = getdvarfloat(@ "hash_11389fa5bc3c54d8", rate);

  var_e7dc035d3005e76a = 0;

  while(true) {
    var_3ad757cb3416653 = !utility::ent_flag("disallow_zombie_spreader") && !self._blackboard.zombieattractoristarget && !self._blackboard.var_a1343e824832d912 && isPlayer(self.enemy);

    if(var_3ad757cb3416653) {
      var_e7dc035d3005e76a = 1;
      progress = gettime() * rate + var_8ff405c65e3acb6e;
      var_9bd1e5abf0276466 = (sin(progress) + 1) * 0.5;
      var_bd7eb393575059e7 = var_9bd1e5abf0276466 * var_f9b7e60e3ab4dd1b;
      self setavoidanceradius(self.radius + var_bd7eb393575059e7);
      waitframe();
      continue;
    }

    if(var_e7dc035d3005e76a) {
      var_e7dc035d3005e76a = 0;
      self setavoidanceradius(self.radius);
    }

    wait 0.25;
  }
}

function private function_10acfcf1091d35ab() {
  self endon(#"death");
  var_4de669ef6c56c22a = self.var_d6894f01a36b4ff3.var_9a71f0a16a69231b ?? 10;
  var_4e0973ef6c7d1fe0 = self.var_d6894f01a36b4ff3.var_12895e5544b9e1d9 ?? 30;
  var_e4284d5755c6bff1 = self.var_d6894f01a36b4ff3.var_cdab6a97a9caea87 ?? 500;
  var_e44b5f5755ed2f3f = self.var_d6894f01a36b4ff3.var_e1f64df603fda49d ?? 1000;
  var_b8927149d251347f = !(self.var_d6894f01a36b4ff3.var_b193abd26d2de4ae ?? 0);

  var_4de669ef6c56c22a = getdvarfloat(@ "hash_85bf77953831c5ce", var_4de669ef6c56c22a);
  var_4e0973ef6c7d1fe0 = getdvarfloat(@ "hash_859b699538092c4c", var_4e0973ef6c7d1fe0);
  var_e4284d5755c6bff1 = getdvarfloat(@ "hash_1657465904bf8e1d", var_e4284d5755c6bff1);
  var_e44b5f5755ed2f3f = getdvarfloat(@ "hash_1633505904972963", var_e44b5f5755ed2f3f);

  var_e7e8df0769174c82 = 0;

  while(true) {
    var_3ad757cb3416653 = !utility::ent_flag("disallow_zombie_spreader") && !self._blackboard.zombieattractoristarget && isPlayer(self.enemy);

    if(var_3ad757cb3416653) {
      var_e7e8df0769174c82 = 1;
      pathdist = self pathdisttogoal(0);

      if(var_b8927149d251347f && pathdist >= var_e44b5f5755ed2f3f) {
        self function_6f63c6da44aeab9(-1);
      } else {
        var_3062607786c1890 = clamp(math::remap(pathdist, var_e4284d5755c6bff1, var_e44b5f5755ed2f3f, var_4de669ef6c56c22a, var_4e0973ef6c7d1fe0), var_4de669ef6c56c22a, var_4e0973ef6c7d1fe0);
        self function_6f63c6da44aeab9(var_3062607786c1890);
      }

      if(pathdist >= var_e44b5f5755ed2f3f) {
        wait randomfloatrange(0.15, 0.25);
      } else {
        waitframe();
      }

      continue;
    }

    if(var_e7e8df0769174c82) {
      var_e7e8df0769174c82 = 0;
      self function_6f63c6da44aeab9(-1);
    }

    wait 0.25;
  }
}

function private disallow_zombie_spreader(b_value = 0) {
  if(b_value) {
    utility::ent_flag_set("disallow_zombie_spreader");
    return;
  }

  utility::ent_flag_clear("disallow_zombie_spreader");
}