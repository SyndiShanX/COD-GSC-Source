/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2bc77267b8616bd7.gsc
**********************************************/

#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_enraged.gsc;
#using scripts\asm\asm_bb;
#using scripts\common\math;
#using scripts\common\utility;

#namespace namespace_4b1486fcece7bdc2;

function function_d09624bb6e4f4dc1() {}

function function_3094f70cd18ac6fd() {
  self.var_a91bd029284b1261 = getdvarint(@ "hash_98f841d5f0c962f1", 1);
  thread function_6ebbd00d98b82397();
  thread function_188eec41e85b8309();
}

function private function_6ebbd00d98b82397() {
  self endon(#"death");
  self.var_b2d3b88f7c1d2404 = 0;

  while(true) {
    var_316149904859a0e = getdvarfloat(@ "hash_bc9beb4a17feda29", -1);

    if(var_316149904859a0e > 0) {
      self aisetdesiredspeed(var_316149904859a0e);
      self aisettargetspeed(var_316149904859a0e);
      waitframe();
      continue;
    }

    if(utility::ent_flag("in_melee")) {
      waitframe();
      continue;
    }

    var_2f8186549fe62e97 = undefined;

    if(asm_bb::bb_movetyperequested("run")) {
      var_2f8186549fe62e97 = [260, getdvarfloat(@ "hash_9b9a497a6eaf6ffc", 350)];
    } else if(asm_bb::bb_movetyperequested("walk")) {
      var_2f8186549fe62e97 = [150, getdvarfloat(@ "hash_a7794709e6e60ad0", 210)];
    }

    if(!isDefined(var_2f8186549fe62e97)) {
      waitframe();
      continue;
    }

    var_73907523da8accb4 = getdvarfloat(@ "hash_1ed5a241a1f39c50", 1);
    var_4d395e738e5475e0 = getdvarfloat(@ "hash_545645cc06c862c2", 2);

    if(self._blackboard.var_606bf8ea1f70975d == 0 && namespace_9b5133e30c53a4d3::is_enraged()) {
      var_73907523da8accb4 = getdvarfloat(@ "hash_1e76e799df9f15ef", 4);
    }

    var_f94281509c5def5 = getdvarfloat(@ "hash_ba4e63ceb0d3249f", 250);
    var_5950ad72c654d5c1 = level.framedurationseconds / var_73907523da8accb4;
    var_7d1a27a574d80981 = level.framedurationseconds / var_4d395e738e5475e0;
    var_c422220816ee0427 = isDefined(self.last_dmg_struct.timehit) && gettime() - self.last_dmg_struct.timehit < var_f94281509c5def5;
    var_1e709a6c59e3ec5d = 0;
    var_bfd9a1b518cc6aa6 = self.health / self.maxhealth;

    if(var_bfd9a1b518cc6aa6 > 0.5 && var_bfd9a1b518cc6aa6 < 0.75 || var_bfd9a1b518cc6aa6 < 0.25) {
      var_1e709a6c59e3ec5d = 0.5;
    }

    var_12232b932fba82de = var_1e709a6c59e3ec5d;

    if(var_c422220816ee0427) {
      var_12232b932fba82de = 1;
    } else if(isDefined(self.enemy)) {
      var_68e2834572008705 = distance(self.enemy.origin, self.origin);
      max_dist = 1000;

      if(var_68e2834572008705 < max_dist) {
        var_12232b932fba82de = 1 - math::remap(var_68e2834572008705, 300, max_dist, var_1e709a6c59e3ec5d, 1);
      }
    }

    if(var_12232b932fba82de > self.var_b2d3b88f7c1d2404) {
      self.var_b2d3b88f7c1d2404 = min(self.var_b2d3b88f7c1d2404 + var_5950ad72c654d5c1, var_12232b932fba82de);
    } else if(var_12232b932fba82de < self.var_b2d3b88f7c1d2404) {
      self.var_b2d3b88f7c1d2404 = max(self.var_b2d3b88f7c1d2404 - var_7d1a27a574d80981, var_12232b932fba82de);
    }

    new_speed = math::remap(self.var_b2d3b88f7c1d2404, 0, 1, var_2f8186549fe62e97[0], var_2f8186549fe62e97[1]);
    self aisetdesiredspeed(new_speed);
    self aisettargetspeed(new_speed);

    if(function_b0443635804311af()) {
      print3d(self.origin + (0, 0, 200), "<dev string:x24>" + self.var_b2d3b88f7c1d2404 + "<dev string:x37>" + new_speed, (0.5, 0.7, 0.5), 1, 1.2);
    }

    waitframe();
  }
}

function private function_188eec41e85b8309() {
  self endon(#"death");
  var_7cb5896c0f3999f5 = 0.001;

  while(true) {
    var_557b7103fe26067c = getdvarfloat(@ "hash_b8a18afd3897c249", 0.025) * level.framedurationseconds;

    if(!asm_bb::bb_movetyperequested("walk") || utility::ent_flag("in_melee")) {
      var_557b7103fe26067c *= 2;
    }

    var_557b7103fe26067c *= math::remap(self.var_b2d3b88f7c1d2404, 0, 1, 1, 1.5);
    var_30d58eb17449710d = 1;
    var_fbb81aefc2c4df2c = getdvarfloat(@ "hash_abd60994bd80f185", 300);
    var_d62426ec02bcbd7d = navtrace(self.origin, self.origin + anglesToForward(self.angles) * var_fbb81aefc2c4df2c, self, 1);

    if(isDefined(var_d62426ec02bcbd7d)) {
      var_30d58eb17449710d = var_d62426ec02bcbd7d["fraction"];

      sphere(var_d62426ec02bcbd7d["<dev string:x43>"], 10, (1, 0, 0), 1);
      print3d(var_d62426ec02bcbd7d["<dev string:x43>"], "<dev string:x4c>" + var_d62426ec02bcbd7d["<dev string:x53>"], (1, 0, 0));
    }

    path = self getpath();

    if(isDefined(path)) {
      var_2f786c6567475223 = path[0];
      var_2fc53fdb5846e782 = utility::getyawtospot(var_2f786c6567475223);
      var_31b0784871cdbc9f = getdvarfloat(@ "hash_72813d4a905c0944", 1e-05);

      if(!asm_bb::bb_movetyperequested("walk") || utility::ent_flag("in_melee")) {
        var_31b0784871cdbc9f = getdvarfloat(@ "hash_b267286e10997f35", 0.1);
      }

      var_c926c38b8849cf79 = getdvarfloat(@ "hash_e44d57c2f1a897f5", 0.28);
      var_557b7103fe26067c *= math::remap(var_30d58eb17449710d, 0, 1, getdvarfloat(@ "hash_6f751f27967e61c0", 5), 1);
      var_e8b2156faf10e60 = getdvarfloat(@ "hash_18e6600ae0355c84", 15);
      var_3b8cac548067e0f7 = clamp(math::remap(abs(var_2fc53fdb5846e782), var_e8b2156faf10e60, getdvarfloat(@ "hash_953327139a6da46a", 90), var_31b0784871cdbc9f, var_c926c38b8849cf79), 0, var_c926c38b8849cf79);
      var_7cb5896c0f3999f5 = var_3b8cac548067e0f7;

      if(abs(var_2fc53fdb5846e782) < var_e8b2156faf10e60) {
        var_7cb5896c0f3999f5 = var_31b0784871cdbc9f;
      }

      self.turnrate = min(self.turnrate, var_7cb5896c0f3999f5);

      if(abs(self.turnrate - var_7cb5896c0f3999f5) > var_557b7103fe26067c) {
        self.turnrate += utility::sign(var_7cb5896c0f3999f5 - self.turnrate) * var_557b7103fe26067c;
      } else {
        self.turnrate = var_7cb5896c0f3999f5;
      }
    } else {
      self.turnrate = getdvarfloat(@ "hash_72813d4a905c0944", 0.02);
    }

    waitframe();
  }
}

function private function_b0443635804311af() {
  return getdvarint(@ "hash_682b6127a16b673", 0) > 0;
}

# /