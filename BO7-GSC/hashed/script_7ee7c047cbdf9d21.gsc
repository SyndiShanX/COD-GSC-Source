/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7ee7c047cbdf9d21.gsc
**********************************************/

#using scripts\common\utility;

#namespace lever_platform;

function function_ec53aec03819a657() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  self.var_e71254ec04ca6697 = self.angles;
  self.angles = (0, 0, 0);

  if(self.code_classname === "script_brushmodel") {
    self setmoveroptimized(1);
    self setmoverantilagged(1);
    self markkeyframedmover();
    utility::function_68d5b3e37629956a(self);
    self setmovingplatformdef("movingplatform_noairtrack");
  }

  self.var_405718df75e51ec1 = getEntArray(self.target, #targetname);

  foreach(var_5a6b63de2cd02ebc in self.var_405718df75e51ec1) {
    switch (var_5a6b63de2cd02ebc.code_classname) {
      case #"hash_102733429cf8175d":
      case #"hash_8040aa10d9cac1e8":
        var_5a6b63de2cd02ebc enablelinkTo();

        if(var_5a6b63de2cd02ebc.script_noteworthy === "weight_trigger") {
          self.weight_trigger = var_5a6b63de2cd02ebc;
        }

        break;
      case #"hash_efad986c2d96044e":
        var_5a6b63de2cd02ebc enablelinkTo();

        if(var_5a6b63de2cd02ebc.script_noteworthy === "lever_scriptable") {
          self.var_68cbf87d1d84490b = var_5a6b63de2cd02ebc;
        }

        break;
      default:
        var_5a6b63de2cd02ebc forcenetfieldhighlod(1);
        var_5a6b63de2cd02ebc setmoveroptimized(1);
        var_5a6b63de2cd02ebc setmoverantilagged(1);
        var_5a6b63de2cd02ebc markkeyframedmover();
        utility::function_68d5b3e37629956a(var_5a6b63de2cd02ebc);
        var_5a6b63de2cd02ebc setmovingplatformdef("movingplatform_noairtrack");
        break;
    }

    var_5a6b63de2cd02ebc linkTo(self);
  }

  if(isDefined(self.weight_trigger)) {
    thread function_7dee8822cf05e2b5();
    return;
  }

  logstring("<dev string:x24>");
}

function private function_7dee8822cf05e2b5() {
  level endon(#"game_ended");
  var_d2965137647c5bb0 = self.script_rotation_speed ?? (2, 0, 2);
  var_c3e8ba4cb2e3409f = self.script_speed_scale ?? 0.5;
  var_3ec959cd1f301936 = self.script_float ?? 200;
  var_8fc7b65931a0a273 = self.script_rotation_amount[0] ?? -30;
  var_1bed4647f2c16985 = self.script_rotation_amount[1] ?? 30;
  var_15aeba59319f7b18 = (0, 0, 1);
  var_26f4dd5826562117 = gettime();
  var_c42cd12bee9b636c = [0, 0, 0];

  while(true) {
    n_current_time = gettime();
    n_delta_time = (gettime() - var_26f4dd5826562117) / 1000;
    var_26f4dd5826562117 = n_current_time;

    for(i = 0; i < 3; i++) {
      if(var_d2965137647c5bb0[i] === 0) {
        continue;
      }

      var_6d2bb3aac05ee792 = 0;
      var_ecca6a97854c49ea = 0;

      foreach(player in level.players) {
        if(isalive(player) && player istouching(self.weight_trigger) && (player isonground() || player ismantling())) {
          if(i == 2) {
            var_a2127919e99d1044 = player.origin[1] - self.weight_trigger.origin[1];
          } else {
            var_a2127919e99d1044 = self.weight_trigger.origin[i] - player.origin[i];
          }

          var_e2c5eda48616e5bd = 10;

          if(player utility::isusingremote()) {
            if(player.usingremote === "remote_robot") {
              var_e2c5eda48616e5bd = 30;
            }
          }

          var_1474a48c8600b08f = var_e2c5eda48616e5bd * var_a2127919e99d1044;
          var_ecca6a97854c49ea -= var_1474a48c8600b08f;
          var_6d2bb3aac05ee792++;
        }
      }

      var_ecca6a97854c49ea /= var_3ec959cd1f301936;

      if(var_6d2bb3aac05ee792 > 0) {
        var_ef4f210f25a5b05c = clamp(var_ecca6a97854c49ea * var_d2965137647c5bb0[i], var_8fc7b65931a0a273, var_1bed4647f2c16985);
        var_673dd254e7af3572 = lerp(var_c42cd12bee9b636c[i], var_ef4f210f25a5b05c, n_delta_time * var_d2965137647c5bb0[i]);
      } else {
        var_673dd254e7af3572 = lerp(var_c42cd12bee9b636c[i], 0, n_delta_time * var_d2965137647c5bb0[i] * var_c3e8ba4cb2e3409f);
      }

      var_c42cd12bee9b636c[i] = var_673dd254e7af3572;
    }

    self.angles = (var_c42cd12bee9b636c[0], var_c42cd12bee9b636c[1], var_c42cd12bee9b636c[2]);

    if(isDefined(self.var_68cbf87d1d84490b)) {
      for(i = 0; i < 3; i++) {
        if(var_15aeba59319f7b18[i] === 0) {
          continue;
        }

        if(self.angles[i] >= 0) {
          var_22940d247257fa31 = self.angles[i] / var_1bed4647f2c16985;
        } else {
          var_22940d247257fa31 = self.angles[i] / var_8fc7b65931a0a273;
        }

        var_d5fb829d7cf1ed24 = string(round(var_22940d247257fa31, 0.25) * 100);

        if(self.var_68cbf87d1d84490b getscriptableparthasstate("moving_platform_anim", var_d5fb829d7cf1ed24) && self.var_68cbf87d1d84490b getscriptablepartstate("moving_platform_anim") != var_d5fb829d7cf1ed24) {
          self.var_68cbf87d1d84490b setscriptablepartstate("moving_platform_anim", var_d5fb829d7cf1ed24);
        }
      }
    }

    waitframe();

  }
}

function private debug_draw(value) {
  debugtextcolor = (0, 0, 1);
  debugtextscale = 2;
  debugdrawframeduration = 1;
  debugposx = 400;
  debugposy = 1000;
  printtoscreen2d(debugposx, debugposy, "<dev string:x43>" + value, debugtextcolor, debugtextscale, debugdrawframeduration);
}

# /