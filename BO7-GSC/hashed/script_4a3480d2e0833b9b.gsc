/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4a3480d2e0833b9b.gsc
**********************************************/

#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\common\utility;

#namespace exclusion_zones;

function function_13326ea977bfb539(position, dimensions, angles, shape, inverted, flags) {
  if(isDefined(level.br_multi_circle) && level.br_multi_circle.circlecount > 1) {
    assertmsg("<dev string:x24>");
    return;
  }

  if(!isDefined(shape)) {
    shape = 2;
  }

  if(!isDefined(angles)) {
    angles = (0, 0, 0);
  }

  if(!isDefined(inverted)) {
    inverted = 0;
  }

  if(!isDefined(flags)) {
    flags = 0;
  }

  for(i = 0; i < 3; i++) {
    if(!isDefined(level.exclusionzones[i])) {
      level.exclusionzones[i] = function_e47908fae7dc9b80(position, dimensions, angles, shape, inverted, flags);
      return i;
    }
  }

  assertmsg("<dev string:x5e>" + 3);
}

function function_1efc19de6199fff6(position, var_c724fd039781a4fb, var_eb577fbf78864df7) {
  if(!isvector(position)) {
    assertmsg("<dev string:x8f>" + position);
  }

  if(!isDefined(level.exclusionzones)) {
    return -1;
  }

  if(!isDefined(var_eb577fbf78864df7)) {
    var_eb577fbf78864df7 = 0;
  }

  for(i = 0; i < 3; i++) {
    if(isDefined(level.exclusionzones[i]) && var_eb577fbf78864df7 == function_a34dbb66685ce642(level.exclusionzones[i])) {
      if(level.exclusionzones[i] function_9cf1a617fae87e1d(position, var_c724fd039781a4fb, var_eb577fbf78864df7)) {
        return i;
      }
    }
  }

  return -1;
}

function function_9cf1a617fae87e1d(position, var_c724fd039781a4fb, var_eb577fbf78864df7) {
  if(!isvector(position)) {
    assertmsg("<dev string:x8f>" + position);
  }

  var_6af68a8ae99e3917 = function_b88d02630ba5e4ec(self, position);
  return var_c724fd039781a4fb ? var_6af68a8ae99e3917 && br_circle::function_6bf5d4e680297398(position) : var_6af68a8ae99e3917;
}

function function_5fc2ac1152c0aa19(zone) {
  assert(isDefined(level.exclusionzones));
  assert(isDefined(zone));
  level.exclusionzones = arrayremove(level.exclusionzones, zone);
  zone delete();
}

function function_a1a887e23f767ba0(var_c502f2c7f9ea3ed9, duration) {
  assert(isDefined(self));

  if(duration == 0) {
    self function_640eed49e718161c(self.origin, var_c502f2c7f9ea3ed9, self.angles);
    return;
  }

  assert(duration >= 0, "<dev string:xaa>");
  thread function_60a26f9fdb6d6628(var_c502f2c7f9ea3ed9, duration);
}

function private function_60a26f9fdb6d6628(var_99da563e52ac031e, duration) {
  starttime = gettime();
  duration *= 1000;
  var_80a9d12c32a9c5fb = self function_465f674722f8d216();

  while(isDefined(self) && gettime() < starttime + duration) {
    var_c502f2c7f9ea3ed9 = vectorlerp(var_80a9d12c32a9c5fb, var_99da563e52ac031e, (gettime() - starttime) / duration);
    self function_640eed49e718161c(self.origin, var_c502f2c7f9ea3ed9);
    waitframe();
  }
}

function function_f597034a78b33c62(var_c502f2c7f9ea3ed9, rate, linear) {
  assert(isDefined(self));
  assert(isDefined(rate), "<dev string:xec>");

  if(rate == 0) {
    self function_640eed49e718161c(self.origin, var_c502f2c7f9ea3ed9);
    return;
  }

  thread function_e085473fa9fffa7e(var_c502f2c7f9ea3ed9, rate, linear);
}

function private function_e085473fa9fffa7e(var_99da563e52ac031e, rate, linear) {
  var_80a9d12c32a9c5fb = self function_465f674722f8d216();
  var_c502f2c7f9ea3ed9 = var_80a9d12c32a9c5fb;
  var_60d9562fb06eae56 = (var_99da563e52ac031e - var_c502f2c7f9ea3ed9) * rate;
  initialsign = utility::vectorsign(var_99da563e52ac031e - var_c502f2c7f9ea3ed9);

  while(isDefined(self) && var_80a9d12c32a9c5fb != var_99da563e52ac031e) {
    if(!linear) {
      var_c502f2c7f9ea3ed9 += (var_99da563e52ac031e - var_c502f2c7f9ea3ed9) * rate;

      for(i = 0; i < 3; i++) {
        if(abs(var_99da563e52ac031e[i] - var_c502f2c7f9ea3ed9[i]) < abs(var_60d9562fb06eae56[i])) {
          var_c502f2c7f9ea3ed9 = var_99da563e52ac031e;
        }
      }
    } else {
      var_c502f2c7f9ea3ed9 += rate;
    }

    for(i = 0; i < 3; i++) {
      if(utility::sign(var_99da563e52ac031e[i] - var_c502f2c7f9ea3ed9[i]) != initialsign[i]) {
        self function_640eed49e718161c(self.origin, var_99da563e52ac031e, self.angles, level.framedurationseconds);
        return;
      }
    }

    self function_640eed49e718161c(self.origin, var_c502f2c7f9ea3ed9, self.angles, level.framedurationseconds);
    wait level.framedurationseconds;

    if(isDefined(self)) {
      var_80a9d12c32a9c5fb = self function_465f674722f8d216();
    }
  }
}

function function_eea18adbdbb5777c() {}

function function_48addf7fcf93d9dd() {
  foreach(zone in level.exclusionzones) {
    function_5fc2ac1152c0aa19(zone);
    return;
  }
}

function function_8970e7e306cc4233() {
  for(i = level.exclusionzones.size - 1; i >= 0; i--) {
    if(!level.exclusionzones[i].shape != 0) {
      function_5fc2ac1152c0aa19(level.exclusionzones[i]);
      return;
    }
  }
}

function function_2a52f92f8b6d9e94(var_c724fd039781a4fb) {
  in_exclusion_zone(var_c724fd039781a4fb);
}

function function_ba5f14de7783c3f0() {
  position = level.player.origin;
  dimensions = (2000, 2000, 2000);
  angles = (0, 0, 0);
  var_e57a27720b8d6564 = function_13326ea977bfb539(position, dimensions, angles, 1, 1);
}

function function_3f2c0d88b393edc0() {
  position = (4000, 0, 0);
  dimensions = (50000, 5000, 10000);
  angles = (0, 45, 0);
  shape = 1;
  function_13326ea977bfb539(position, dimensions, angles, 2, 1);
  dimensions = (3000, 3000, 2000);
  position = (700, -5500, 0);
  function_13326ea977bfb539(position, dimensions, angles, 2, 1);
  position = (10000, -7000, 0);
  dimensions = (5000, 5000, 1500);
  function_13326ea977bfb539(position, dimensions, angles, shape);
  level.var_7bf5a8aeff7aa954 = 1;
}

function in_exclusion_zone(var_c724fd039781a4fb) {
  if(!isDefined(level.exclusionzones)) {
    iprintlnbold("<dev string:x127>");
    return;
  }

  position = level.players[0].origin;
  string = "<dev string:x13a>";

  for(i = 0; i < 3; i++) {
    if(isDefined(level.exclusionzones[i])) {
      string = string + i + "<dev string:x150>" + (level.exclusionzones[i] function_9cf1a617fae87e1d(position, var_c724fd039781a4fb) ? "<dev string:x153>" : "<dev string:x15b>");
    }
  }

  string = string + "<dev string:x164>" + function_1efc19de6199fff6(position, var_c724fd039781a4fb);
  string = string + "<dev string:x171>" + function_1efc19de6199fff6(position, var_c724fd039781a4fb, 1);
  iprintlnbold(string);
}

function lerp_exclusion_zone() {
  if(level.var_7bf5a8aeff7aa954) {
    position = (4000, 0, 3000);
    dimensions = (10000, 10000, 4000);
    angles = (0, 0, 0);
    level.exclusionzones[0] function_640eed49e718161c(position, dimensions, angles, 30);
    position = (5000, 0, 2500);
    dimensions = (4000, 50000, 1000);
    level.exclusionzones[1] function_640eed49e718161c(position, dimensions, angles, 10);
    position = (-5000, 0, 1500);
    dimensions = (1500, 50000, 1000);
    level.exclusionzones[2] function_640eed49e718161c(position);
    level.var_7bf5a8aeff7aa954 = 0;
    return;
  }

  position = (4000, 0, 3000);
  dimensions = (10000, 10000, 4000);
  angles = (0, 0, 0);
  level.exclusionzones[0] function_640eed49e718161c(position, dimensions, angles, 30);
  dimensions = (1000, 6000, 4000);
  position = (5000, 0, 1500);
  level.exclusionzones[1] function_640eed49e718161c(position, dimensions, angles, 10);
  position = (-2667, -5561, 1500);
  dimensions = (4000, 4000, 4000);
  level.exclusionzones[2] function_640eed49e718161c(position, dimensions, angles, 15);
  level.var_7bf5a8aeff7aa954 = 1;
}

# /