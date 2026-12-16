/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3d43fcf748e46bdf.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_melee.gsc;
#using scripts\common\debug;
#using scripts\common\trace;
#using scripts\common\vehicle;

#namespace namespace_c8cb952e01d6508f;

function function_31600f8787f68800() {
  self._blackboard.var_f98a47aa5cd0dadf = 50;
  self.var_d4a397a6f6cddafa = &function_d4a397a6f6cddafa;
  thread function_2b47e5d6bd48cb65();
}

function private function_2b47e5d6bd48cb65() {
  self endon(#"death");

  while(true) {
    self waittill(#"double_swipe_start");
    var_a2c28ffc50b982fa = self.var_6c41e8e873b7594e;
    self.var_6c41e8e873b7594e = int(self.var_6c41e8e873b7594e * 0.5);
    self waittill(#"double_swipe_end");
    self.var_6c41e8e873b7594e = var_a2c28ffc50b982fa;
  }
}

function private function_d4a397a6f6cddafa(msg, var_efc8748fdbf5d5f8) {
  target = self.var_3eaa5cd097e43179;

  if(isPlayer(target) && isDefined(level.wonder_veh.occupants) && level.wonder_veh.occupants["gunner"] == target && isDefined(level.var_1290e4d5ec608e82)) {
    turret = vehicle::function_95e3c2e0c6eec800(level.wonder_veh, level.var_1290e4d5ec608e82);

    if(isDefined(turret)) {
      if(self tagexists("TAG_EYE")) {
        eyepos = self gettagorigin("TAG_EYE");
      } else {
        eyepos = self gettagorigin("j_head");
      }

      targetpos = turret.origin + (0, 0, 10);
      var_efc8748fdbf5d5f8 = vectorNormalize(targetpos - eyepos);

      if(getdvarint(@ "hash_c4a93a937a73a54e", 0)) {
        endpos = eyepos + var_efc8748fdbf5d5f8 * (self.melee_range + 10);
        debug::line(eyepos, endpos, (1, 0, 0), 10);
        trace = trace::ray_trace(eyepos, endpos, self);

        if(trace["<dev string:x24>"] < 1) {
          debug::sphere(trace["<dev string:x2d>"], 5, (0, 1, 0), 10);
        } else {
          debug::sphere(targetpos, 5, (1, 0, 0), 10);
        }
      }

    }
  }

  zombie_melee::function_d4a397a6f6cddafa(msg, var_efc8748fdbf5d5f8);
}

function function_7a571d3f337c9f5e(params) {
  target = params.meleetarget;

  if(isPlayer(target) && isDefined(level.wonder_veh.occupants) && level.wonder_veh.occupants["gunner"] == target && isDefined(level.var_1290e4d5ec608e82)) {
    params.var_948a2ae89285ee6a = 10;
  }
}