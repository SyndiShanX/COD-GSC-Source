/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_38c251115537f16e.gsc
**********************************************/

#using script_1243911b5893214a;
#using script_7edf952f8921aa6b;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;

#namespace zombie_melee;

function function_7919d25c0559f49a() {
  callback::get_template(self.animsetname) callback::add("on_move_speed_changed", &function_cf1a41dfcd2a9982);
  level.var_bc5de1efb65763be = !level.gametypebundle.var_8318eed5fd779573;
}

function function_81d434ad7966b6f4() {
  thread function_f98058533d9911cf();

  if(!isDefined(self.var_d4a397a6f6cddafa)) {
    self.var_d4a397a6f6cddafa = &function_d4a397a6f6cddafa;
  }
}

function function_ec0a3002470bc50(damage_amount, range, var_814f0979ce1429b8, var_26724459d0b1639d, var_9a11f00cf848d55a, var_6b413efe024099f0, var_5a9c952260ab1cf, var_c8cf90daee0f67a3, var_ac883db486049731, var_8eed320b7873f7d6, var_2966c3d9ec29d388, var_f1cb4f6133640cfe) {
  assert(isDefined(range));
  self.var_6c41e8e873b7594e = damage_amount ?? 30;
  self.var_c542902f7936ac8e = self.var_6c41e8e873b7594e;
  self.melee_range = range;
  self.var_a94ea9449f3053dd = var_814f0979ce1429b8;
  self.var_42ddbc8ee376c279 = var_9a11f00cf848d55a ?? 1;
  self.var_6b413efe024099f0 = var_6b413efe024099f0;
  self.var_5a9c952260ab1cf = var_5a9c952260ab1cf;
  self.var_c8cf90daee0f67a3 = var_c8cf90daee0f67a3;
  self.var_ac883db486049731 = var_ac883db486049731;
  self.var_8eed320b7873f7d6 = var_8eed320b7873f7d6;
  self.var_2966c3d9ec29d388 = var_2966c3d9ec29d388;
  self.var_f1cb4f6133640cfe = var_f1cb4f6133640cfe;
  self._blackboard.var_5692974bb0dd3579 = self.melee_range;
  self._blackboard.var_cedd501bdb70cc3f = var_26724459d0b1639d ?? 90;
  self._blackboard.var_f98a47aa5cd0dadf = 45;
  zombie_utils::function_7ae8d980fd719e78("melee_range", self.melee_range);
}

function function_2cc3729a3cdeadbf(movetype, var_b789ce8f4921d298) {
  if(!isDefined(self.var_f417c9b84e331083)) {
    self.var_f417c9b84e331083 = [];
  }

  self.var_f417c9b84e331083[movetype] = var_b789ce8f4921d298;
}

function function_cf1a41dfcd2a9982(params) {
  if(isDefined(self._blackboard.movetype) && isDefined(self.var_f417c9b84e331083[self._blackboard.movetype])) {
    self._blackboard.var_cedd501bdb70cc3f = self.var_f417c9b84e331083[self._blackboard.movetype];
  }
}

function function_cede8b4d4a5ae444(var_7cb783ab199e109e, var_6c2a6aeb5fe5323e) {
  self.var_3eaa5cd097e43179 = var_7cb783ab199e109e;

  if(isvector(var_7cb783ab199e109e) && self._blackboard.var_6d49dcff94e39d6a != var_7cb783ab199e109e) {
    self._blackboard.var_6d49dcff94e39d6a = var_7cb783ab199e109e;
  }

  if(!isDefined(var_6c2a6aeb5fe5323e) || self.var_d6894f01a36b4ff3.var_86f358fbcc9b90ed) {
    var_6c2a6aeb5fe5323e = function_829e4133fa8fe7cd(var_7cb783ab199e109e);
  }

  self._blackboard.var_c79e4fdbafb5ec9a = var_6c2a6aeb5fe5323e;

  if(self.var_6c2a6aeb5fe5323e != var_6c2a6aeb5fe5323e) {
    self.var_6c2a6aeb5fe5323e = var_6c2a6aeb5fe5323e;
    callback::callback("on_is_moving_melee_changed");
  }

  callback::callback("on_is_melee_started");
  namespace_8cc45f6ac3dbf4a3::function_84c727598edf2b8a();
}

function function_d4a397a6f6cddafa(msg, var_efc8748fdbf5d5f8) {
  assert(isDefined(self.melee_range) && isDefined(self.var_6c41e8e873b7594e));
  var_7cb783ab199e109e = self.var_3eaa5cd097e43179;
  var_6c41e8e873b7594e = self.var_6c41e8e873b7594e;

  if(isai(var_7cb783ab199e109e)) {
    var_6c41e8e873b7594e = int(var_6c41e8e873b7594e * self.var_42ddbc8ee376c279);
  }

  var_cc5154831fffb0e8 = getdvarfloat(@ "hash_f260e4e089998b75", -1);

  if(var_cc5154831fffb0e8 >= 0) {
    var_6c41e8e873b7594e = int(var_6c41e8e873b7594e * var_cc5154831fffb0e8);
  }

  if(isalive(var_7cb783ab199e109e) && isDefined(var_7cb783ab199e109e.var_9bf1b202c502399d)) {
    var_bcfa55311953ce22 = gettime();
    cooldown = 200;
    var_d75424375c9730b4 = var_7cb783ab199e109e.var_9bf1b202c502399d;

    for(var_9ff1f176dbc79420 = cooldown - gettime() - var_d75424375c9730b4; var_9ff1f176dbc79420 > 0; var_9ff1f176dbc79420 = cooldown - gettime() - var_d75424375c9730b4) {
      if(var_9ff1f176dbc79420 > 0) {
        wait var_9ff1f176dbc79420 / 1000;

        if(!isalive(var_7cb783ab199e109e) || gettime() - var_bcfa55311953ce22 > 500) {
          return;
        }
      }
    }
  }

  params = spawnStruct();
  params.meleetarget = var_7cb783ab199e109e;
  params.meleedamage = var_6c41e8e873b7594e;
  params.var_948a2ae89285ee6a = 0;
  callback::callback("zombie_melee_pre", params);
  melee_range = function_b18453c9674478c1(var_7cb783ab199e109e) + params.var_948a2ae89285ee6a;
  meleedamageoverride = getdvarint(@ "hash_4013cb7c36379dda", -1);

  if(meleedamageoverride >= 0) {
    var_6c41e8e873b7594e = meleedamageoverride;
  }

  var_90ec0886f9ccf215 = self melee(var_efc8748fdbf5d5f8, var_6c41e8e873b7594e, melee_range, 16, 16);
  self._blackboard.var_55582424d78862f5 = !isDefined(var_90ec0886f9ccf215);
  damage_point = self.origin + anglesToForward(self.angles) * melee_range * 0.5 + (0, 0, 1) * self.height * 0.5;

  if(level.var_bc5de1efb65763be) {
    params = spawnStruct();
    params.damage = var_6c41e8e873b7594e;
    params.origin = damage_point;
    params.radius = melee_range * 0.5;
    params.meansofdeath = "MOD_MELEE";
    callback::callback("damage_point", params);

    recordsphere(params.origin, 5, (1, 0, 0));
  }

  if(isDefined(var_90ec0886f9ccf215) && self.var_6b413efe024099f0 && isPlayer(var_90ec0886f9ccf215)) {
    if(self.var_5a9c952260ab1cf || msg == "knockback") {
      if(self.var_ac883db486049731 > 0) {
        var_f33f8b9259fbb7e9 = var_90ec0886f9ccf215.origin - self.origin;
        right_dir = vectorcross(var_f33f8b9259fbb7e9, (0, 0, 1));
        var_f33f8b9259fbb7e9 = rotatepointaroundvector(right_dir, var_f33f8b9259fbb7e9, self.var_ac883db486049731);
        var_90ec0886f9ccf215 knockback(var_f33f8b9259fbb7e9, self.var_c8cf90daee0f67a3, 1);
      } else {
        var_90ec0886f9ccf215 utility::knockback_flat(var_90ec0886f9ccf215.origin - self.origin, self.var_c8cf90daee0f67a3);
      }

      if(self.var_8eed320b7873f7d6 > 0 && self.var_2966c3d9ec29d388 > 0) {
        var_90ec0886f9ccf215 earthquakeforplayer(self.var_8eed320b7873f7d6, self.var_2966c3d9ec29d388, var_90ec0886f9ccf215.origin, 1000);
        var_90ec0886f9ccf215 playRumbleOnEntity(self.var_8eed320b7873f7d6 > 0.5 ? "heavy_1s" : "light_1s");
      }
    }
  }

  if(isDefined(var_90ec0886f9ccf215)) {
    var_90ec0886f9ccf215.var_9bf1b202c502399d = gettime();
  }

  params = spawnStruct();
  params.var_2d2aab21299551f8 = var_90ec0886f9ccf215;
  params.damagepoint = damage_point;
  params.msg = msg;
  callback::callback("zombie_melee", params);
}

function private function_f98058533d9911cf() {
  self endon(#"death");

  while(true) {
    self waittill(#"bmeleestarted");

    if(self.var_f1cb4f6133640cfe) {
      val::set("melee_pain", "pain", 0);
    }

    if(isDefined(self._blackboard.meleerequestedtarget)) {
      var_7cb783ab199e109e = self._blackboard.meleerequestedtarget;
    } else if(isDefined(self._blackboard.var_6d49dcff94e39d6a)) {
      var_7cb783ab199e109e = self._blackboard.var_6d49dcff94e39d6a;
    } else {
      var_7cb783ab199e109e = self.enemy;
    }

    if(isDefined(self.var_35bc94cfee6a37e6) && ![[self.var_35bc94cfee6a37e6]](var_7cb783ab199e109e)) {
      waitframe();
    } else {
      function_cede8b4d4a5ae444(var_7cb783ab199e109e, self._blackboard.var_c79e4fdbafb5ec9a);
      thread function_9e17df9d0b6ee375();
      self waittill(#"hash_b5ac6afcb3d4d749");
    }

    if(self.var_f1cb4f6133640cfe) {
      val::set("melee_pain", "pain", 1);
    }

    self.in_melee = 0;
  }
}

function private function_9e17df9d0b6ee375() {
  self endon(#"death");
  self endon(#"hash_b5ac6afcb3d4d749");

  while(true) {
    self waittill(#"hash_222ae77f36356521", msg);

    if(isDefined(self.var_d4a397a6f6cddafa)) {
      [[self.var_d4a397a6f6cddafa]](msg);
    }
  }
}

function function_b18453c9674478c1(var_7cb783ab199e109e) {
  if(self.var_a94ea9449f3053dd >= 0) {
    if(function_829e4133fa8fe7cd(var_7cb783ab199e109e)) {
      return self.var_a94ea9449f3053dd;
    }
  }

  return self.melee_range;
}

function private function_829e4133fa8fe7cd(var_7cb783ab199e109e) {
  var_33af6e2ef7566eef = self.var_d6894f01a36b4ff3.var_df57861840604837 ?? getdvarint(@ "hash_b17a9432a377356d", 65);
  var_6c2a6aeb5fe5323e = lengthsquared(self.velocity) > squared(var_33af6e2ef7566eef);

  if(var_6c2a6aeb5fe5323e && isDefined(var_7cb783ab199e109e) && self.var_d6894f01a36b4ff3.var_8230020417290c5d) {
    if(isalive(var_7cb783ab199e109e)) {
      target = var_7cb783ab199e109e;
      target_pos = target.origin;
    } else {
      target_pos = var_7cb783ab199e109e;
    }

    if(isvector(target_pos)) {
      var_ee6433c31961982d = target_pos - self.origin;
      var_ac663d277d426e46 = lengthsquared(var_ee6433c31961982d);

      if(var_ac663d277d426e46 < squared(self.melee_range)) {
        if(isDefined(target)) {
          if(target vehicle::is_vehicle()) {
            var_f69827bbfb33eb2b = target vehicle_getvelocity();
          } else {
            var_f69827bbfb33eb2b = target getentityvelocity();
          }

          var_6c2a6aeb5fe5323e = vectordot2(var_f69827bbfb33eb2b, var_ee6433c31961982d) > 0 && length2dsquared(var_f69827bbfb33eb2b) > squared(30);
        } else {
          var_6c2a6aeb5fe5323e = 0;
        }
      }
    }
  }

  return var_6c2a6aeb5fe5323e;
}