/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_ac32c5a74321662.gsc
*********************************************/

#namespace namespace_7143065cf1b062e3;

function function_ddfffdeccc8dd817(asmname, statename, params) {
  self endon(#"death");
  self endon(#"float_move_loop_end");
  self.var_472f812340c3c96e = undefined;
  self.var_449e521c47cbd09f = gettime();

  while(true) {
    waitframe();

    if(!isDefined(self.var_c7f4f9790bc868e1) || self.var_c7f4f9790bc868e1.current_index >= self.var_c7f4f9790bc868e1.points.size - 1) {
      function_49e69160997ef8d6();
      continue;
    }

    speed = self.var_c7f4f9790bc868e1.speed;
    current_index = self.var_c7f4f9790bc868e1.current_index;
    start_point = self.var_c7f4f9790bc868e1.points[current_index];
    next_point = self.var_c7f4f9790bc868e1.points[current_index + 1];
    delta_z = next_point[2] - start_point[2];
    total_length = length(next_point - start_point);
    var_151be7f4c6cf0ab8 = length2d(next_point - start_point);
    var_b287b93a3eb41898 = next_point - self.origin;
    var_ff0ffec35a64ec92 = length(var_b287b93a3eb41898);

    if(var_151be7f4c6cf0ab8 > 0 && var_ff0ffec35a64ec92 > self.var_c7f4f9790bc868e1.speed) {
      percentage = 1 - var_ff0ffec35a64ec92 / total_length;

      if(self.var_c7f4f9790bc868e1.var_d62459e3ae307610) {
        var_f9ab8e29999142a = 1;

        if(percentage < 0.5) {
          var_f9ab8e29999142a = 0.7 + easesine(percentage / 0.5, 1, 0) * 0.3;
        } else {
          var_f9ab8e29999142a = max(1 - easesine((percentage - 0.5) / 0.5, 1, 0), 0.2);
        }

        speed *= var_f9ab8e29999142a;
      }

      var_63bdabe9640c1301 = length2d(var_b287b93a3eb41898);
      var_18fa167463e4f315 = 1 - var_63bdabe9640c1301 / var_151be7f4c6cf0ab8;
      var_13288e71444f2183 = (var_b287b93a3eb41898[0], var_b287b93a3eb41898[1], 0);
      new_origin = self.origin + vectorNormalize(var_13288e71444f2183) * speed;

      if(delta_z < var_151be7f4c6cf0ab8) {
        var_c0e8573dda284e1d = easesine(var_18fa167463e4f315, 1, 1);
      } else {
        var_c0e8573dda284e1d = easepower(var_18fa167463e4f315, 2, 0, 1);
      }

      new_origin = (new_origin[0], new_origin[1], start_point[2] + delta_z * var_c0e8573dda284e1d);
    } else {
      new_origin = next_point;
      self.var_c7f4f9790bc868e1.current_index = current_index + 1;
    }

    if(isDefined(self.var_472f812340c3c96e)) {
      var_b3118b974426ce4a = vectornormalize2(self.origin - self.var_472f812340c3c96e);
      var_f66839aae15b83cb = distance2dsquared(self.origin, self.var_472f812340c3c96e);
      var_81488dee4d122942 = vectornormalize2(new_origin - self.origin);
      var_afdd32add9b5f833 = vectornormalize2(next_point - start_point);
      var_9fa5077965292c0 = 0.1;

      if(vectordot(var_afdd32add9b5f833, var_81488dee4d122942) <= var_9fa5077965292c0 || var_f66839aae15b83cb > 0 && (vectordot(var_81488dee4d122942, var_b3118b974426ce4a) <= var_9fa5077965292c0 || var_f66839aae15b83cb < 256 * squared(level.framedurationseconds))) {
        self.var_c7f4f9790bc868e1.current_index = self.var_c7f4f9790bc868e1.points.size;
      }
    }

    self forceteleport(new_origin);
    self.var_449e521c47cbd09f = gettime();
    self.var_472f812340c3c96e = new_origin;
  }
}

function function_dce35a336383305c(goal, speed, var_d62459e3ae307610) {
  if(!isDefined(self.var_c7f4f9790bc868e1)) {
    self.var_c7f4f9790bc868e1 = spawnStruct();
  }

  self.var_c7f4f9790bc868e1.points = [self.origin, goal];
  self.var_c7f4f9790bc868e1.current_index = 0;
  self.var_c7f4f9790bc868e1.speed = speed ?? 6;
  self.var_c7f4f9790bc868e1.var_d62459e3ae307610 = var_d62459e3ae307610 ?? 1;
  self function_786bb6aa1b76c7ee("in_float_move", 1);
  self.var_472f812340c3c96e = undefined;
}

function function_49e69160997ef8d6() {
  self.var_c7f4f9790bc868e1 = undefined;
  self.var_449e521c47cbd09f = undefined;
  self.var_472f812340c3c96e = undefined;
  self function_f2df0257c63f229("in_float_move");
  self notify(#"clear_float_move");
}

function function_66c462b9c6c443c0(goal, speed, var_d62459e3ae307610) {
  assert(isDefined(self.var_c7f4f9790bc868e1), "<dev string:x24>");
  self.var_c7f4f9790bc868e1.points = [self.origin, goal];
  self.var_c7f4f9790bc868e1.current_index = 0;
  self.var_c7f4f9790bc868e1.speed = speed ?? self.var_c7f4f9790bc868e1.speed;
  self.var_c7f4f9790bc868e1.var_d62459e3ae307610 = var_d62459e3ae307610 ?? 1;
  self.var_472f812340c3c96e = undefined;
}