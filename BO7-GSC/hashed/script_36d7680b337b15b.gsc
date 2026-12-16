/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_36d7680b337b15b.gsc
*********************************************/

#using script_1187904f70bad0ea;
#using script_16ea1b94f0f381b3;
#using script_193e3e231841082f;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_636cb8a8ba015294;

function function_a883f9060cf5847e() {
  self.var_37a9fb5377b0af05 = undefined;
  self.var_88ab1c52f71478cb = 0;
  self.var_349b707e6f202680 = 400;
  thread function_398073a26711516d();

  function_30d7615d3ccedd25();
}

function function_58efc0fd9f3b8e74(asmname, statename, params) {
  if(isDefined(self.var_b014f929d0a7a12a) && gettime() - self.var_b014f929d0a7a12a < 17000) {
    self function_786bb6aa1b76c7ee("snakebite_fast", 1);
    return;
  }

  var_4912869f02b165bf = [[self.var_24610c747736231e]]();
  var_9c18eb30cf6a1214 = [[self.var_3c8a8a999d3d0d2e]]();
  var_121423597bb042b0 = self.health < self.maxhealth * 0.5;

  if(var_4912869f02b165bf >= 4 || var_4912869f02b165bf > 1 && var_9c18eb30cf6a1214 >= 1 || var_121423597bb042b0) {
    self function_786bb6aa1b76c7ee("snakebite_fast", 1);
    return;
  }

  self function_786bb6aa1b76c7ee("snakebite_fast", 0);
}

function function_dc737e878e95f178(asmname, statename, params) {
  self function_786bb6aa1b76c7ee("in_snake_bite", 0);
  self.var_b014f929d0a7a12a = gettime();
}

function private function_c3d419f59db1a3cb() {
  self endon(#"death");
  self endon(#"snake_bite_end");
  self.var_88ab1c52f71478cb = 0;
  self.var_349b707e6f202680 = 400;
  self.var_88eaf529a13390a = undefined;
  var_88839c319e8d83bd = istrue(self getaiblackboarddynamic("snakebite_fast"));
  var_8267fc23f243b4fe = var_88839c319e8d83bd ? 2 : 1;
  var_96044cf289b656b5 = 4000;
  var_9c18eb30cf6a1214 = [[self.var_3c8a8a999d3d0d2e]]();

  if(var_9c18eb30cf6a1214 >= 1 && self.var_6005157a6615b97f >= 7 || var_9c18eb30cf6a1214 >= 0.8 && self.var_6005157a6615b97f >= 13) {
    var_96044cf289b656b5 = 6000;
  }

  var_676e3cc22665cd23 = gettime() + var_96044cf289b656b5 / var_8267fc23f243b4fe;

  while(gettime() < var_676e3cc22665cd23) {
    if(isDefined(self.var_37a9fb5377b0af05)) {
      if(!zombie_deathworm::function_c1592b3e647c3368(self.var_37a9fb5377b0af05.origin)) {
        target_yaw = utility::getyawtospot(self.var_37a9fb5377b0af05.origin);
        target_yaw = clamp(target_yaw, -70, 70);
        var_a0d3f1c68d25c770 = distance2d(self.origin, self.var_37a9fb5377b0af05.origin);
        var_a0d3f1c68d25c770 = clamp(var_a0d3f1c68d25c770, 471, 1886);
        self.var_88ab1c52f71478cb = target_yaw;
        self.var_349b707e6f202680 = var_a0d3f1c68d25c770;
        self.var_88eaf529a13390a = self.var_37a9fb5377b0af05.origin;

        if(function_b17866d63a9e55ed()) {
          sphere(self.var_88eaf529a13390a, 20, (1, 0, 0));
          function_f650d1d5637bd140("<dev string:x24>", self.var_88eaf529a13390a);
        }
      } else {
        function_f650d1d5637bd140("<dev string:x2f>", self.var_37a9fb5377b0af05.origin);
      }
    }

    self function_536f8624346a747b(self.var_88ab1c52f71478cb);
    self function_ba5334b674dfb9d0(self.var_349b707e6f202680);

    if(function_b17866d63a9e55ed()) {
      var_f06c3d8143b76949 = self gettagorigin("<dev string:x47>");
      line(self.origin, var_f06c3d8143b76949, (1, 0, 0));
      function_f650d1d5637bd140("<dev string:x4e>" + distance2d(self.origin, var_f06c3d8143b76949), var_f06c3d8143b76949);
    }

    waitframe();
  }

  thread function_75817b4ccc3f3e2c();

  function_f650d1d5637bd140("<dev string:x61>" + self.var_349b707e6f202680);

  if(self.var_349b707e6f202680 > 1000) {
    return;
  }

  self endon(#"snake_bite_about_to_hit");

  while(true) {
    var_f06c3d8143b76949 = self gettagorigin("j_head");
    var_cbae022e329d2a51 = self gettagangles("j_head");
    var_15b459a05af71a5a = anglesToForward(var_cbae022e329d2a51);
    var_84145d9bbd2f11e0 = anglestoup(var_cbae022e329d2a51);
    var_282b9ad1b0105a9c = getdvarfloat(@ "hash_7174d8c71ecb56dc", 450);
    up_amount = getdvarfloat(@ "hash_d5be4cd033c8e19c", 150);
    var_7d3632b7dcf723d0 = trace::create_playerclip_contents();
    trace = trace::ray_trace(var_f06c3d8143b76949 + var_15b459a05af71a5a * var_282b9ad1b0105a9c * 0.5 + var_84145d9bbd2f11e0 * up_amount, var_f06c3d8143b76949 + var_15b459a05af71a5a * var_282b9ad1b0105a9c + var_84145d9bbd2f11e0 * up_amount, self, var_7d3632b7dcf723d0);
    trace2 = trace::ray_trace(var_f06c3d8143b76949 + var_15b459a05af71a5a * var_282b9ad1b0105a9c * 0.5 - var_84145d9bbd2f11e0 * up_amount, var_f06c3d8143b76949 + var_15b459a05af71a5a * var_282b9ad1b0105a9c - var_84145d9bbd2f11e0 * up_amount, self, var_7d3632b7dcf723d0);
    var_839ea8241de85b00 = trace::ray_trace(var_f06c3d8143b76949 + var_15b459a05af71a5a * var_282b9ad1b0105a9c * 0.5 - var_84145d9bbd2f11e0 * up_amount, var_f06c3d8143b76949 + var_15b459a05af71a5a * var_282b9ad1b0105a9c * 0.5 - var_84145d9bbd2f11e0 * up_amount * 2, self, var_7d3632b7dcf723d0);

    if(function_b17866d63a9e55ed()) {
      trace::draw_trace(trace, (1, 0, 0), 1);
      trace::draw_trace(trace2, (1, 0, 0), 1);
      trace::draw_trace(var_839ea8241de85b00, (1, 0, 0), 1);
    }

    if(trace["hittype"] == "hittype_world" || trace2["hittype"] == "hittype_world" || var_839ea8241de85b00["hittype"] == "hittype_world") {
      self notify(#"snake_bite_hit");
      self asmfireevent(self.asmname, "end");
    }

    waitframe();
  }
}

function private function_398073a26711516d() {
  self endon(#"death");

  while(true) {
    self waittill(#"snake_bite_start");
    utility::ent_flag_clear("has_snake_bite_hit");
    thread utility::thread_on_notify("snake_bite_end", &function_5453ec357f910095, self);
    self.var_37a9fb5377b0af05 = self.enemy;

    if(function_b17866d63a9e55ed()) {
      if(isDefined(self.var_37a9fb5377b0af05)) {
        line(self.origin, self.var_37a9fb5377b0af05.origin, (1, 0, 0));
      }

      function_f650d1d5637bd140("<dev string:x8b>");
    }

    thread function_c3d419f59db1a3cb();
    thread function_266d9674ebed487f();
  }
}

function private function_75817b4ccc3f3e2c() {
  self endon(#"snake_bite_hit");
  self endon(#"snake_bite_end");
  self endon(#"death");
  var_f9c3b05777df4fb3 = 200;
  self.var_b3078827ba3f8364 = [];

  while(true) {
    if(isDefined(self.var_88eaf529a13390a)) {
      players = namespace_9d8e359c3b1041e5::getplayersinradiussharedfunc(self.var_88eaf529a13390a, var_f9c3b05777df4fb3);

      if(function_b17866d63a9e55ed()) {
        sphere(self.var_88eaf529a13390a, var_f9c3b05777df4fb3, (1, 1, 0));
        function_f650d1d5637bd140("<dev string:x9c>", self.var_88eaf529a13390a);
      }

      foreach(player in players) {
        if(!player utility::ent_flag("in_snake_bite_danger_zone")) {
          player utility::function_7c10ea82c1e305b8("deathwormVFX", "snake_bite_danger");
          thread function_fc42cbf703d2821b(player);
          player utility::ent_flag_set("in_snake_bite_danger_zone");
        }
      }

      foreach(var_a45ffac39833f37f in self.var_b3078827ba3f8364) {
        if(!arraycontains(players, var_a45ffac39833f37f)) {
          var_a45ffac39833f37f utility::function_7c10ea82c1e305b8("deathwormVFX", "off");
          var_a45ffac39833f37f utility::ent_flag_clear("in_snake_bite_danger_zone");
        }
      }

      self.var_b3078827ba3f8364 = players;
    }

    waitframe();
  }
}

function private function_fc42cbf703d2821b(player) {
  self endon(#"death");
  utility::waittill_any("death", "snake_bite_hit", "snake_bite_end");
  currentstate = player getscriptablepartstate("deathwormVFX", 1);

  if(isDefined(currentstate) && currentstate != "swallowed") {
    player utility::function_7c10ea82c1e305b8("deathwormVFX", "off");
  }

  player utility::ent_flag_clear("in_snake_bite_danger_zone");
}

function private function_5453ec357f910095() {
  ai::function_b60d6069848011a2("snake_bite_cooldown", getdvarint(@ "worm_snake_bite_cooldown", 5000));
  ai::function_b60d6069848011a2("snake_bite_close_cooldown", getdvarint(@ "worm_snake_bite_close_cooldown", 2000));
}

function function_48dcfbf83d16e7a5(var_2bc70ff4b6526dbf, damage_radius = 400, var_6a02108301e17dc = 420) {
  var_f06c3d8143b76949 = self gettagorigin("j_head");
  assert(isDefined(var_f06c3d8143b76949));
  var_1db238272b5dfafc = 60000;
  var_f48dc11916f41938 = 50000;
  targets = getplayersandaiarrayinradius(var_f06c3d8143b76949, damage_radius);

  foreach(target in targets) {
    var_c5ac314eb4c26412 = var_6a02108301e17dc;

    if(isPlayer(target)) {
      function_c7ced5c3433b647f(target, var_f06c3d8143b76949);
    } else if(isai(target)) {
      var_c5ac314eb4c26412 = 0;

      if(isDefined(target.aicategory) && !var_2bc70ff4b6526dbf) {
        if(target.aicategory == "normal") {
          var_c5ac314eb4c26412 = target.health;
        } else if(target.aicategory == "special") {
          var_c5ac314eb4c26412 = 100000;
        } else if(target.aicategory == "elite" || target.aicategory == "hvt") {
          var_c5ac314eb4c26412 = 50000;
        }
      }
    }

    var_cb5e9e6ad0ec3bf5 = distance2d(var_f06c3d8143b76949, target.origin);
    var_8bd444d2097f426c = max((damage_radius - var_cb5e9e6ad0ec3bf5) / damage_radius, 0);
    var_34323c3349a6f257 = math::remap(var_8bd444d2097f426c, 0, 1, 10, var_c5ac314eb4c26412);

    if(isalive(target)) {
      if(var_2bc70ff4b6526dbf) {
        if(self.var_60d920f687db580a && self.var_6005157a6615b97f > 1 && target.armorhealth > 0) {
          target dodamage(var_34323c3349a6f257, var_f06c3d8143b76949, self, self, "MOD_MELEE");
        }

        swallowed = zombie_deathworm::function_e918d59b09e09aa9(target, var_f06c3d8143b76949, var_34323c3349a6f257);

        if(!swallowed) {
          target dodamage(var_34323c3349a6f257, var_f06c3d8143b76949, self, self, "MOD_MELEE");
        }
      } else if(isai(target)) {
        target zombie_knockdown::function_6fc167d4a3590991(var_f06c3d8143b76949);
        target dodamage(var_34323c3349a6f257, var_f06c3d8143b76949, self, self, "MOD_MELEE");
      } else if(isPlayer(target)) {
        target dodamage(var_34323c3349a6f257, var_f06c3d8143b76949, self, self, "MOD_MELEE");
      }
    }

    function_f650d1d5637bd140("<dev string:xa8>" + var_34323c3349a6f257, target.origin + (0, 0, 70));
  }

  self setscriptablepartstate("audio", "snake_bite_impact");
  earthquake(0.8, 0.4, var_f06c3d8143b76949, 1000);

  if(function_b17866d63a9e55ed()) {
    iprintlnbold("<dev string:xb2>");
    function_f650d1d5637bd140("<dev string:xbf>" + targets.size + "<dev string:xc4>", var_f06c3d8143b76949);
    sphere(var_f06c3d8143b76949, damage_radius, (1, 0, 0));
  }
}

function private function_266d9674ebed487f() {
  self endon(#"death");
  self endon(#"snake_bite_start");
  self waittill(#"snake_bite_hit");
  utility::ent_flag_set("has_snake_bite_hit");
  damage = 320;
  var_4912869f02b165bf = [[self.var_24610c747736231e]]();

  if(var_4912869f02b165bf >= 13) {
    damage = 600;
  }

  function_48dcfbf83d16e7a5(1, undefined, damage);
}

function private function_c7ced5c3433b647f(player, damage_point) {
  player utility::knockback_flat(player.origin - damage_point, 1600);
  player playRumbleOnEntity("heavy_1s");
}

function function_30d7615d3ccedd25() {
  devgui::function_9082edeb5db93280("<dev string:xcd>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xe9>", "<dev string:xfa>", &function_c2a2e56a776e49fd);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x10b>", "<dev string:x11c>", &function_bc80fd047d551b8c);
  devgui::function_77df7fe7dd273e10();
}

function private function_c2a2e56a776e49fd() {
  var_f39d8960915f9a15 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x12d>");

  if(!isDefined(var_f39d8960915f9a15)) {
    return;
  }

  var_f39d8960915f9a15 function_786bb6aa1b76c7ee("<dev string:x13e>", 1);
}

function private function_b17866d63a9e55ed() {
  return getdvarint(@ "hash_4c15f2ff8e7fd1bf", 0) > 0;
}

function private function_bc80fd047d551b8c() {
  devgui::function_3f8a26ec96988e80("<dev string:x14c>", @ "hash_4c15f2ff8e7fd1bf");
}

function private function_f650d1d5637bd140(text, pos) {
  if(function_b17866d63a9e55ed()) {
    if(!isDefined(pos)) {
      pos = self.origin + (0, 0, 70);
    }

    print3d(pos, "<dev string:x167>" + text, (1, 0, 0));
  }
}

# /