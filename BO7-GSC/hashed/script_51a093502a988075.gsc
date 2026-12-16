/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_51a093502a988075.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_wander.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\devgui;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_18052412ffe544da;

function function_1b99bf5d23c4ac37() {
  function_f968583f56af6fc2();
}

function function_90f46bc571a9860f() {
  self.var_64f0e7fc11ccb18 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_857cc53f20a3e04f;
  self.var_e05c04551e73e8c5 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_fc05d3bb0e0f7c6f;
  self.var_39923856a22ff6e4 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_3997c4e40967cab1;
  thread namespace_a50d654301397324::wander_listener();
  thread function_a7ab021ea56d51a0();
}

function private function_a7ab021ea56d51a0() {
  self endon(#"death");
  var_b66f12450dde8590 = 0;

  while(true) {
    while(true) {
      wait 1;

      if(level.var_7cb7a6fd13bdb83b) {
        break;
      }

      if(self.var_ec7fc0485821787b) {
        if(var_b66f12450dde8590) {
          var_b66f12450dde8590 = 0;
          break;
        } else {
          var_b66f12450dde8590 = 1;
        }
      }

      if(isDefined(self.last_dmg_struct)) {
        if(self.last_dmg_struct.timehit + 1200 > gettime()) {
          break;
        }
      }
    }

    timeout = 0;

    while(timeout <= self.var_39923856a22ff6e4) {
      if(timeout) {
        wait 1;
      }

      timeout += 1;

      if(!isPlayer(self.enemy) || !self IsPathDirect() || distancesquared(self.origin, self.enemy.origin) < squared(128)) {
        continue;
      }

      var_d131b54be4cf6e15 = utility::cointoss() ? 1 : -1;
      left_dir = anglestoleft(self.angles);
      start = self.origin + (0, 0, 50);
      end = start + left_dir * var_d131b54be4cf6e15 * 240;
      trace = trace::ray_trace_detail(start, end, [self]);
      var_17dbb9bbea41af05 = trace["fraction"] * 240;

      if(var_17dbb9bbea41af05 < 80) {
        var_d131b54be4cf6e15 *= -1;
        end = start + left_dir * var_d131b54be4cf6e15 * 240;
        trace = trace::ray_trace_detail(start, end, [self]);
        var_17dbb9bbea41af05 = trace["fraction"] * 240;

        if(var_17dbb9bbea41af05 < 80) {
          continue;
        }
      }

      if(level.var_89ec840c5f0351ca) {
        var_17dbb9bbea41af05 = 40;
      }

      if(level.var_52f3b0506f961ef2) {
        var_17dbb9bbea41af05 = 170;
      }

      if(level.var_65c5e2226d2a04d3) {
        var_17dbb9bbea41af05 = 240;
      }

      var_4dd9c210b998e030 = var_d131b54be4cf6e15 > 0 ? "roll_left" : "roll_right";

      if(var_17dbb9bbea41af05 >= 240) {
        var_4dd9c210b998e030 += "_long";
      } else if(var_17dbb9bbea41af05 > 160) {
        var_4dd9c210b998e030 += "_mid";
      } else {
        var_4dd9c210b998e030 += "_short";
      }

      self function_786bb6aa1b76c7ee("in_side_roll", 1);
      self function_695b8e1b655c2796("side_roll", var_4dd9c210b998e030);
      self waittill(#"side_roll_start");
      childthread function_a6573901add319b7();
      thread function_e3dff68bdc925f2d();

      if(randomint(100) > self.var_64f0e7fc11ccb18) {
        break;
      }

      timeout = self.var_39923856a22ff6e4 - 1;
      self waittill(#"side_roll_end");
      wait randomfloat(1);
    }

    wait self.var_e05c04551e73e8c5;
  }
}

function private function_e3dff68bdc925f2d() {
  self endon(#"death");
  self.var_da701e38d0bbf750 = 1;
  wait 1.25;
  self.var_da701e38d0bbf750 = undefined;
}

function private function_a6573901add319b7() {
  self endon(#"side_roll_end");

  while(true) {
    zombie_utils::function_607ff821e430d594(self.origin, 64);
    wait 0.25;
  }
}

function private function_f968583f56af6fc2() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x42>", "<dev string:x59>", &function_c367c1614ea007ba);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x70>", "<dev string:x8c>", &function_236dcca34496eb47);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xa3>", "<dev string:xbd>", &function_481fabc4af69a6f3);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xd2>", "<dev string:xed>", &function_cc7a51980b1a84f5);
  devgui::function_77df7fe7dd273e10();
}

function private function_c367c1614ea007ba() {
  if(!isDefined(level.var_7cb7a6fd13bdb83b)) {
    level.var_7cb7a6fd13bdb83b = 0;
  }

  level.var_7cb7a6fd13bdb83b = !level.var_7cb7a6fd13bdb83b;
  iprintlnbold(level.var_7cb7a6fd13bdb83b ? "<dev string:x103>" : "<dev string:x119>");
}

function private function_236dcca34496eb47() {
  if(!isDefined(level.var_89ec840c5f0351ca)) {
    level.var_89ec840c5f0351ca = 0;
  }

  if(level.var_52f3b0506f961ef2) {
    level.var_52f3b0506f961ef2 = !level.var_52f3b0506f961ef2;
  }

  if(level.var_74632c165656617e) {
    level.var_74632c165656617e = !level.var_74632c165656617e;
  }

  level.var_89ec840c5f0351ca = !level.var_89ec840c5f0351ca;
  iprintlnbold(level.var_89ec840c5f0351ca ? "<dev string:x130>" : "<dev string:x149>");
}

function private function_481fabc4af69a6f3() {
  if(!isDefined(level.var_52f3b0506f961ef2)) {
    level.var_52f3b0506f961ef2 = 0;
  }

  if(level.var_89ec840c5f0351ca) {
    level.var_89ec840c5f0351ca = !level.var_89ec840c5f0351ca;
  }

  if(level.var_74632c165656617e) {
    level.var_74632c165656617e = !level.var_74632c165656617e;
  }

  level.var_52f3b0506f961ef2 = !level.var_52f3b0506f961ef2;
  iprintlnbold(level.var_52f3b0506f961ef2 ? "<dev string:x165>" : "<dev string:x17c>");
}

function private function_cc7a51980b1a84f5() {
  if(!isDefined(level.var_74632c165656617e)) {
    level.var_74632c165656617e = 0;
  }

  if(level.var_89ec840c5f0351ca) {
    level.var_89ec840c5f0351ca = !level.var_89ec840c5f0351ca;
  }

  if(level.var_52f3b0506f961ef2) {
    level.var_52f3b0506f961ef2 = !level.var_52f3b0506f961ef2;
  }

  level.var_74632c165656617e = !level.var_74632c165656617e;
  iprintlnbold(level.var_74632c165656617e ? "<dev string:x196>" : "<dev string:x1ae>");
}

# /