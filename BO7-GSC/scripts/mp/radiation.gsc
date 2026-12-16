/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\radiation.gsc
**************************************/

#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_636b34758a0fb434;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\gasmask;
#using scripts\common\math;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\armor;
#using scripts\mp\emp_debuff;
#using scripts\mp\operator;

#namespace radiation;

function private autoexec __init__system__() {
  system::register(#"radiation", undefined, &function_552428f5ac9f6827, &function_2d60b4d1db2d5e1a);
}

function private function_552428f5ac9f6827() {
  level.radiation = spawnStruct();
  level.radiation.instances = [];
  level.radiation.damageweapon = getDvar(@ "hash_f08ac6061fce744a", "danger_circle_br");
  level.radiation.var_f5ee7dc71b9a24d4 = getdvarint(@ "hash_229c4da4191ab249", 1) != 0;
  level.radiation.coughchance = getdvarint(@ "hash_1e0f719f2b363047", 20);
  level.radiation.coughcooldown = getdvarint(@ "hash_7f28cb77cb8b8417", 5);
  utility::registersharedfunc(#"radiation", #"radiation_isinit", &function_39a3da372d10f18a);
  utility::registersharedfunc(#"radiation", #"hash_8300a31c9383dd01", &function_3667f46ce3bad59d);
  utility::flag_set("radiation_initialized");
}

function private function_2d60b4d1db2d5e1a() {
  level.radiation.var_80de0e76e5fcbe7b = undefined;
  thread function_e9101b881c1e5439();
}

function create(origin, radius, var_2e9a9a1ddaf4e640, var_1a482f1e99c100b0, var_5eea9ee055eab691, inverted) {
  radius = float(radius);
  instance = spawnStruct();
  instance.origin = origin;
  instance.angles = (0, 0, 0);
  instance.active = 1;
  instance.radius = radius;
  instance.radiussq = squared(radius);
  instance.tickrate = var_2e9a9a1ddaf4e640;
  instance.inverted = inverted;
  instance.var_29d1e60b94d4a86 = 0;

  if(var_5eea9ee055eab691) {
    instance.brcircle = spawnbrcircle(origin[0], origin[1], radius);
  }

  if(isDefined(var_1a482f1e99c100b0)) {
    instance game_utility::questcircle_create(var_1a482f1e99c100b0, origin, radius);
    instance game_utility::questcircle_showtoall();
  }

  instance thread function_aa2c1f7c3c94a788();
  instance thread function_f85bc03b027e9b65();
  instance callback::add("player_entered_radiation", &function_625dd0c2f2aaaf40);
  instance callback::add("player_exited_radiation", &function_7464599c0ca1d7ec);
  level.radiation.instances[level.radiation.instances.size] = instance;
  return instance;
}

function transform(new_origin, new_radius, duration) {
  if(new_origin == self.origin && new_radius == self.radius) {
    return;
  }

  new_radius = float(new_radius);
  callback::callback("radiation_transform_started");
  self notify(#"radiation_transform_started");
  self.var_8583b749664e656a = 1;
  self.var_529f706a694afa7e = 0;
  self.var_3cc42b91d0c21ef = self.origin;
  self.var_d2c71adb0574e513 = self.radius;
  self.var_9990052340fe6496 = duration;
  self.var_16724ff093cee252 = new_origin;
  self.var_735f96414bfa5936 = new_radius;

  if(isDefined(self.brcircle)) {
    self.brcircle brcirclemoveTo(new_origin[0], new_origin[1], new_radius, duration);
  }
}

function destroy() {
  assert(self.active, "<dev string:x24>");
  self.active = 0;
  callback::callback("radiation_destroyed");
  self notify(#"radiation_destroyed");

  if(game_utility::function_985c90b550503e0d()) {
    game_utility::questcircle_delete();
  }

  if(isDefined(self.brcircle)) {
    self.brcircle delete();
  }

  level.radiation.instances = arrayremove(level.radiation.instances, self);

  if(self == level.radiation.var_80de0e76e5fcbe7b) {
    level.radiation.var_80de0e76e5fcbe7b = undefined;
  }
}

function function_a691540b0dbec3a0(var_77cfbecfe9e967fd, var_ad30c944bbd232d7, inside) {
  self.visionset = var_77cfbecfe9e967fd;
  self.var_462dbaf335b5b786 = inside ?? 1;
  self.var_5658dafc2b6a1118 = var_ad30c944bbd232d7;
}

function function_ce732717f97e2875(var_65fdae1250784ef1, var_fadedbfb7ccb7424, var_dc1ece441baec1cb, inside) {
  self.var_94a5af464ebab349 = var_65fdae1250784ef1;
  self.var_b7f75c78edeef401 = var_fadedbfb7ccb7424;
  self.var_e6ace642339c2f41 = var_dc1ece441baec1cb ?? 0;
  self.var_5b9b5dabae9769 = inside ?? 1;
}

function function_a32cfd36255ae34d(var_803ea8d304e3f41e) {
  assert(var_803ea8d304e3f41e > 0);
  self.tickrate = var_803ea8d304e3f41e;
}

function function_1de5a68ddcf339aa(var_5454f57201136c19, var_608be8a9cfbc6a3c, var_e33c73db84fb1b6b, var_e0ecc68b7585f3cd, var_8cc82c0aab989537) {
  self.var_29d1e60b94d4a86 = float(var_5454f57201136c19);

  if(isDefined(var_608be8a9cfbc6a3c) && isDefined(var_e33c73db84fb1b6b)) {
    assert(var_608be8a9cfbc6a3c != 0 && var_e33c73db84fb1b6b > 0, "<dev string:x70>");
    self.var_4397dd1f9efe9c43 = float(var_608be8a9cfbc6a3c);
    self.var_80a80a635d565349 = float(var_e33c73db84fb1b6b);
    self.var_2b5cac0af83c3a4b = isDefined(var_e0ecc68b7585f3cd) ? float(var_e0ecc68b7585f3cd) : undefined;
    self.var_901e1b2081e1f305 = var_8cc82c0aab989537;
  }
}

function function_dd353ada13e719d2() {
  if(!self.var_8583b749664e656a) {
    return;
  }

  return distance2d(self.var_16724ff093cee252, self.var_3cc42b91d0c21ef) / self.var_9990052340fe6496;
}

function function_76e0602fb7f0447e() {
  if(!self.var_8583b749664e656a) {
    return;
  }

  return (self.var_735f96414bfa5936 - self.var_d2c71adb0574e513) / self.var_9990052340fe6496;
}

function function_d02c57280840d25(pos) {
  if(self.inverted) {
    return (distance2dsquared(pos, self.origin) > self.radiussq);
  }

  return distance2dsquared(pos, self.origin) < self.radiussq;
}

function function_1cfc1ecb93409d26(pos) {
  return distance2d(pos, self.origin) - self.radius;
}

function function_ca7a405fde79979f(pos) {
  if(!self.var_8583b749664e656a) {
    return;
  }

  target_radius = distance2d(pos, self.var_3cc42b91d0c21ef);
  var_93b07ad8b3fd1ac0 = function_76e0602fb7f0447e();
  return (target_radius - self.radius) / var_93b07ad8b3fd1ac0;
}

function function_6104e81286096d0() {
  level endon(#"game_ended");
  self endon(#"death");

  if(!player::isreallyalive()) {
    return;
  }

  if(self.isjuggernaut) {
    return;
  }

  if(gettime() < self.var_1121b62c259b160f) {
    return;
  }

  self.var_1121b62c259b160f = gettime() + level.radiation.coughcooldown;

  if(!isai(self)) {
    self playsoundtoplayer(#"gas_player_cough", self, self);
  }

  var_553ba779c31e442 = "allies_male_cough";
  defaultoperatorteam = operator::function_1e32019139bf7206();

  if(defaultoperatorteam == "axis") {
    if(operator::isfemale()) {
      var_553ba779c31e442 = "axis_female_cough";
    } else {
      var_553ba779c31e442 = "axis_male_cough";
    }
  } else if(operator::isfemale()) {
    var_553ba779c31e442 = "allies_female_cough";
  } else {
    var_553ba779c31e442 = "allies_male_cough";
  }

  var_8d27e0901584cdf7 = randomint(game["dialogue"][var_553ba779c31e442].size);
  coughsoundalias = game["dialogue"][var_553ba779c31e442][var_8d27e0901584cdf7];
  self playSound(coughsoundalias, self, self);
}

function function_39a3da372d10f18a() {
  return isDefined(level.radiation);
}

function function_3667f46ce3bad59d(pos) {
  closest_distance = 999999;
  var_9b81a65e54db8538 = sortbydistance(level.radiation.instances, pos);

  if(var_9b81a65e54db8538.size > 0) {
    return (distance2d(pos, var_9b81a65e54db8538[0].origin) - var_9b81a65e54db8538[0].radius);
  }

  return closest_distance;
}

function private function_aa2c1f7c3c94a788() {
  level endon(#"game_ended");
  self endon(#"radiation_destroyed");

  while(self.active) {
    waitframe();

    if(self.var_8583b749664e656a) {
      progress = self.var_529f706a694afa7e / self.var_9990052340fe6496;

      if(progress >= 1) {
        progress = 1;
      }

      self.origin = vectorlerp(self.var_3cc42b91d0c21ef, self.var_16724ff093cee252, progress);
      self.radius = math::lerp(self.var_d2c71adb0574e513, self.var_735f96414bfa5936, progress);
      self.radiussq = self.radius * self.radius;

      if(game_utility::function_985c90b550503e0d()) {
        game_utility::questcircle_move(self.origin);
        game_utility::function_d46d8731ed9d281(self.radius);
      }

      callback::callback("radiation_transform_update");
      self.var_529f706a694afa7e += level.framedurationseconds;

      if(progress >= 1) {
        self.var_8583b749664e656a = undefined;
        callback::callback("radiation_transform_completed");
      }
    }
  }
}

function private function_f85bc03b027e9b65() {
  level endon(#"game_ended");
  self endon(#"radiation_destroyed");
  self.var_5e4efeea3ca60d1b = [];
  self.var_d543cc3cb6726b5d = [];

  while(self.active) {
    wait self.tickrate;

    foreach(player in level.players) {
      var_2e9bd5dd445936a5 = player getentitynumber();
      var_b833ac43aa953124 = function_d02c57280840d25(player.origin);

      if(var_b833ac43aa953124) {
        if(!isDefined(self.var_5e4efeea3ca60d1b[var_2e9bd5dd445936a5])) {
          self.var_5e4efeea3ca60d1b[var_2e9bd5dd445936a5] = gettime();
          self.var_d543cc3cb6726b5d[var_2e9bd5dd445936a5] = 0;
          callback::callback("player_entered_radiation", {
            #player: player
          });
        }
      } else if(isDefined(self.var_5e4efeea3ca60d1b[var_2e9bd5dd445936a5])) {
        self.var_5e4efeea3ca60d1b[var_2e9bd5dd445936a5] = undefined;
        self.var_d543cc3cb6726b5d[var_2e9bd5dd445936a5] = undefined;
        callback::callback("player_exited_radiation", {
          #player: player
        });
      }

      if(!isalive(player)) {
        continue;
      }

      if(callback::response(0, "player_should_immune_damage", {
          #player: player
        })) {
        continue;
      }

      damage = 0;

      if(!var_b833ac43aa953124 || player.plotarmor) {
        damage = 0;
      } else if(!self.var_901e1b2081e1f305 && isDefined(self.var_4397dd1f9efe9c43) && isDefined(self.var_80a80a635d565349)) {
        damage = self.var_29d1e60b94d4a86 + function_e304d19b9d6175b9(var_2e9bd5dd445936a5);
      } else {
        damage = self.var_29d1e60b94d4a86;
      }

      if(gasmask::hasgasmask(player) && !player.gasmaskswapinprogress) {
        if(var_b833ac43aa953124) {
          if(isDefined(level.var_548004405d16dcf8)) {
            player[[level.var_548004405d16dcf8]]("radiation");
          }

          if(damage > 0) {
            player gasmask::processdamage(damage);
            damage = 0;
          }
        } else if(isDefined(level.var_7518fcc73a6d4676)) {
          player[[level.var_7518fcc73a6d4676]]("radiation");
        }
      }

      if(var_b833ac43aa953124 && !player.plotarmor && self.var_901e1b2081e1f305 && isDefined(self.var_4397dd1f9efe9c43) && isDefined(self.var_80a80a635d565349)) {
        damage = self.var_29d1e60b94d4a86 + function_e304d19b9d6175b9(var_2e9bd5dd445936a5);
      }

      if(damage > 0) {
        if(self.var_d543cc3cb6726b5d[var_2e9bd5dd445936a5] > 0) {
          damage += self.var_d543cc3cb6726b5d[var_2e9bd5dd445936a5];
          self.var_d543cc3cb6726b5d[var_2e9bd5dd445936a5] = 0;
        }

        var_efa36c671b432ad5 = int(damage);
        var_aeee0b04c231d7db = damage - float(var_efa36c671b432ad5);

        if(var_aeee0b04c231d7db > 0.01) {
          self.var_d543cc3cb6726b5d[var_2e9bd5dd445936a5] = var_aeee0b04c231d7db;
        }

        if(var_efa36c671b432ad5 <= 0) {
          assertmsg("<dev string:xe5>" + damage + "<dev string:xfe>" + self.var_29d1e60b94d4a86 + "<dev string:x157>");
          var_efa36c671b432ad5 = self.var_29d1e60b94d4a86;
        }

        player dodamage(var_efa36c671b432ad5, player.origin, player, undefined, "MOD_TRIGGER_HURT", level.radiation.damageweapon);
        player armor::damagearmor(var_efa36c671b432ad5, undefined, player, "MOD_TRIGGER_HURT");

        if(randomint(100) < level.radiation.coughchance) {
          player function_6104e81286096d0();
        }

        player callback::callback("radiation_damage_player", {
          #damage: var_efa36c671b432ad5, #radiation: self
        });
      }
    }
  }
}

function private function_e304d19b9d6175b9(var_2e9bd5dd445936a5) {
  assert(isDefined(self.var_5e4efeea3ca60d1b[var_2e9bd5dd445936a5]));
  assert(isDefined(self.var_4397dd1f9efe9c43) && isDefined(self.var_80a80a635d565349));
  var_abf5e957799f2893 = (gettime() - self.var_5e4efeea3ca60d1b[var_2e9bd5dd445936a5]) / 1000;
  var_50137072cbdcbc36 = self.var_4397dd1f9efe9c43 * int(var_abf5e957799f2893 / self.var_80a80a635d565349);

  if(var_50137072cbdcbc36 > self.var_2b5cac0af83c3a4b) {
    var_50137072cbdcbc36 = self.var_2b5cac0af83c3a4b;
  }

  return var_50137072cbdcbc36;
}

function function_625dd0c2f2aaaf40(params) {
  player = params.player;

  if(isDefined(self.visionset)) {
    if(self.var_462dbaf335b5b786) {
      player vision_utility::function_89d3efe42060754c(self.visionset, self.var_5658dafc2b6a1118);
    } else {
      player vision_utility::function_6cb9d8e0202ee81(self.visionset, self.var_5658dafc2b6a1118);
    }
  }

  if(self.var_94a5af464ebab349) {
    if(self.var_5b9b5dabae9769) {
      player emp_debuff::play_scramble(self.var_b7f75c78edeef401, self.var_e6ace642339c2f41);
      return;
    }

    player emp_debuff::stop_scramble(self.var_b7f75c78edeef401, self.var_e6ace642339c2f41);
  }
}

function function_7464599c0ca1d7ec(params) {
  player = params.player;

  if(isDefined(self.visionset)) {
    if(self.var_462dbaf335b5b786) {
      player vision_utility::function_6cb9d8e0202ee81(self.visionset, self.var_5658dafc2b6a1118);
    } else {
      player vision_utility::function_89d3efe42060754c(self.visionset, self.var_5658dafc2b6a1118);
    }
  }

  if(self.var_94a5af464ebab349) {
    if(self.var_5b9b5dabae9769) {
      player emp_debuff::stop_scramble(self.var_b7f75c78edeef401, self.var_e6ace642339c2f41);
      return;
    }

    player emp_debuff::play_scramble(self.var_b7f75c78edeef401, self.var_e6ace642339c2f41);
  }
}

function private function_e9101b881c1e5439() {
  devgui::function_9082edeb5db93280("<dev string:x15a>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x16b>", "<dev string:x17c>", &function_ae74a25d373a3d2d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x197>", "<dev string:x1a8>", &function_9acdbcddd716d0f5);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1c3>", "<dev string:x1d1>", &function_eb686746b4c25e6a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1e2>", "<dev string:x1f4>", &function_c2e6dba10afcc24d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x207>", "<dev string:x217>", &function_8b61ef883ae5aecf);
  devgui::function_cd4e263c1f3018ae("<dev string:x231>", "<dev string:x24d>", &function_b9eea9f6cf3d7edf);
  devgui::function_cd4e263c1f3018ae("<dev string:x26e>", "<dev string:x28a>", &function_b9eea9f6cf3d7edf);
  devgui::function_cd4e263c1f3018ae("<dev string:x2aa>", "<dev string:x2c9>", &function_b9eea9f6cf3d7edf);
  devgui::function_cd4e263c1f3018ae("<dev string:x2ed>", "<dev string:x310>", &function_fee517814fd7f539);
  devgui::function_cd4e263c1f3018ae("<dev string:x333>", "<dev string:x356>", &function_fee517814fd7f539);
  devgui::function_cd4e263c1f3018ae("<dev string:x379>", "<dev string:x39c>", &function_fee517814fd7f539);
  devgui::function_cd4e263c1f3018ae("<dev string:x3bf>", "<dev string:x3e2>", &function_fee517814fd7f539);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x405>", "<dev string:x42c>", &function_ffe28724af750aa5);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x453>", "<dev string:x479>", &function_c34414dadda0fafe);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x49f>", "<dev string:x4c5>", &function_83779d78ed08eba6);
  devgui::function_cd4e263c1f3018ae("<dev string:x4eb>", "<dev string:x50f>", &function_bdee6b166dc94dee);
  devgui::function_cd4e263c1f3018ae("<dev string:x533>", "<dev string:x557>", &function_bdee6b166dc94dee);
  devgui::function_cd4e263c1f3018ae("<dev string:x57b>", "<dev string:x59f>", &function_bdee6b166dc94dee);
  devgui::function_cd4e263c1f3018ae("<dev string:x5c3>", "<dev string:x5e7>", &function_bdee6b166dc94dee);
  devgui::function_cd4e263c1f3018ae("<dev string:x60b>", "<dev string:x62f>", &function_bdee6b166dc94dee);
  devgui::function_cd4e263c1f3018ae("<dev string:x653>", "<dev string:x677>", &function_bdee6b166dc94dee);
  devgui::function_77df7fe7dd273e10();
  level thread function_45b55307b9ddfb93();
}

function private function_45b55307b9ddfb93() {
  level endon(#"game_ended");
  var_6e712c584c4b889c = 0;

  while(true) {
    if(var_6e712c584c4b889c != 5) {
      var_6e712c584c4b889c += 1;
      waitframe();
      continue;
    }

    var_6e712c584c4b889c = 0;

    if(isDefined(level.radiation.var_80de0e76e5fcbe7b)) {
      cylinder(level.radiation.var_80de0e76e5fcbe7b.origin, level.radiation.var_80de0e76e5fcbe7b.origin + (0, 0, 10000), level.radiation.var_80de0e76e5fcbe7b.radius, (1, 0, 0), 0, 5);
      line(level.radiation.var_80de0e76e5fcbe7b.origin - (level.radiation.var_80de0e76e5fcbe7b.radius, 0, 0), level.radiation.var_80de0e76e5fcbe7b.origin + (level.radiation.var_80de0e76e5fcbe7b.radius, 0, 0), (1, 0, 0), 1, 0, 5);
      line(level.radiation.var_80de0e76e5fcbe7b.origin - (0, level.radiation.var_80de0e76e5fcbe7b.radius, 0), level.radiation.var_80de0e76e5fcbe7b.origin + (0, level.radiation.var_80de0e76e5fcbe7b.radius, 0), (1, 0, 0), 1, 0, 5);
    }
  }
}

function function_ae74a25d373a3d2d() {
  return create((0, 0, 0), 2048, 1.5, "<dev string:x69b>", 1);
}

function function_9acdbcddd716d0f5() {
  player = level.players[0];
  forward = anglesToForward(player getplayerangles());
  trace = trace::ray_trace(player getEye(), player getEye() + forward * 150000);

  if(isDefined(trace["<dev string:x6a9>"]) && trace["<dev string:x6b2>"] < 1) {
    return create(trace["<dev string:x6a9>"], 2048, 1.5, "<dev string:x69b>", 1);
  }

  return;
}

function function_eb686746b4c25e6a() {
  if(level.radiation.instances.size == 0) {
    return;
  }

  player = level.players[0];
  forward = anglesToForward(player getplayerangles());
  trace = trace::ray_trace(player getEye(), player getEye() + forward * 150000);

  if(isDefined(trace["<dev string:x6a9>"]) && trace["<dev string:x6b2>"] < 1) {
    level.radiation.instances = sortbydistance(level.radiation.instances, trace["<dev string:x6a9>"]);
    level.radiation.var_80de0e76e5fcbe7b = level.radiation.instances[0];
    return;
  }

  level.radiation.var_80de0e76e5fcbe7b = undefined;
}

function function_c2e6dba10afcc24d() {
  level.radiation.var_80de0e76e5fcbe7b = undefined;
}

function function_8b61ef883ae5aecf() {
  if(!isDefined(level.radiation.var_80de0e76e5fcbe7b)) {
    iprintlnbold("<dev string:x6bb>");
    return;
  }

  level.radiation.var_80de0e76e5fcbe7b destroy();
}

function function_fee517814fd7f539(params) {
  if(!isDefined(level.radiation.var_80de0e76e5fcbe7b)) {
    iprintlnbold("<dev string:x6e5>");
    return;
  }

  direction = params[0];
  dist = int(params[1]);
  time = int(params[2]);
  offset = (0, 0, 0);

  switch (direction) {
    case #"hash_f96ec5f6bcd1b209":
      offset = (0, dist, 0);
      break;
    case #"hash_f96ec4f6bcd1b076":
      offset = (dist, 0, 0);
      break;
    case #"hash_f95bc1f6bcc2a133":
      offset = (0, dist * -1, 0);
      break;
    case #"hash_f95bc0f6bcc29fa0":
      offset = (dist * -1, 0, 0);
      break;
  }

  level.radiation.var_80de0e76e5fcbe7b transform(level.radiation.var_80de0e76e5fcbe7b.origin + offset, level.radiation.var_80de0e76e5fcbe7b.radius, time);
}

function function_b9eea9f6cf3d7edf(params) {
  if(!isDefined(level.radiation.var_80de0e76e5fcbe7b)) {
    iprintlnbold("<dev string:x719>");
    return;
  }

  increase = int(params[0]);
  time = int(params[1]);
  level.radiation.var_80de0e76e5fcbe7b transform(level.radiation.var_80de0e76e5fcbe7b.origin, level.radiation.var_80de0e76e5fcbe7b.radius + increase, time);
}

function function_ffe28724af750aa5() {
  if(!isDefined(level.radiation.var_80de0e76e5fcbe7b)) {
    iprintlnbold("<dev string:x741>");
    return;
  }

  level.radiation.var_80de0e76e5fcbe7b.var_94a5af464ebab349 = !level.radiation.var_80de0e76e5fcbe7b.var_94a5af464ebab349;
}

function function_c34414dadda0fafe() {
  if(!isDefined(level.radiation.var_80de0e76e5fcbe7b)) {
    iprintlnbold("<dev string:x79b>");
    return;
  }

  level.radiation.var_80de0e76e5fcbe7b.var_5b9b5dabae9769 = !level.radiation.var_80de0e76e5fcbe7b.var_5b9b5dabae9769;
}

function function_83779d78ed08eba6() {
  if(!isDefined(level.radiation.var_80de0e76e5fcbe7b)) {
    iprintlnbold("<dev string:x818>");
    return;
  }

  level.radiation.var_80de0e76e5fcbe7b.var_e6ace642339c2f41 = !level.radiation.var_80de0e76e5fcbe7b.var_e6ace642339c2f41;
}

function function_bdee6b166dc94dee(params) {
  if(!isDefined(level.radiation.var_80de0e76e5fcbe7b)) {
    iprintlnbold("<dev string:x885>");
    return;
  }

  level.radiation.var_80de0e76e5fcbe7b.var_b7f75c78edeef401 = int(params[0]);
}

# /