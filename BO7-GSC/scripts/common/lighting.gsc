/***************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\lighting.gsc
***************************************/

#using scripts\common\hud_util;
#using scripts\common\math;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace lighting;

function private autoexec __init__system__() {
  system::register(#"general_lighting", undefined, undefined, &init);
}

function private init() {
  function_f0ca62c2263b30cf();
}

function is_light() {
  if(self.classname == "light" || self.classname == "light_omni" || self.classname == "light_spot") {
    return 1;
  }

  return 0;
}

function function_a6b7ccf4c5f2d94a(time, endintensity) {
  self notify(#"hash_d04ebaa9a4e368fd");
  self endon(#"hash_d04ebaa9a4e368fd");
  self endon(#"death");
  startintensity = self getlightintensity();
  wait 0.05;
  t = 0.05;

  while(t <= time) {
    self setlightintensity(math::lerp(startintensity, endintensity, t / time));
    wait 0.05;
    t += 0.05;
  }

  self setlightintensity(endintensity);
}

function toggle_light(targetname, state, override_intensity) {
  ents1 = getEntArray(targetname, #targetname);
  ents2 = getEntArray(targetname, #script_noteworthy);
  lights = arraycombine(ents1, ents2);

  if(!isDefined(lights) || lights.size == 0) {
    return;
  }

  for(i = 0; i < lights.size; i++) {
    light = lights[i];

    if(!isDefined(light.original_intensity)) {
      light.original_intensity = light getlightintensity();
    }

    if(state == 1 || state == 1) {
      if(isDefined(override_intensity)) {
        intensity = override_intensity;
      } else {
        intensity = light.original_intensity;
      }

      light setlightintensity(intensity);
      continue;
    }

    light setlightintensity(0);
  }
}

function function_76e2f751f20e7dd8(time, endcolor) {
  self notify(#"hash_283ccf38730a7daf");
  self endon(#"hash_283ccf38730a7daf");
  self endon(#"death");
  startcolor = self getlightcolor();
  wait 0.05;
  t = 0.05;

  while(t <= time) {
    self setlightcolor(vectorlerp(startcolor, endcolor, t / time));
    wait 0.05;
    t += 0.05;
  }

  self setlightcolor(endcolor);
}

function function_2fb063a6856cba93(time, endradius) {
  self notify(#"hash_212f5afddbd592ee");
  self endon(#"hash_212f5afddbd592ee");
  self endon(#"death");
  startradius = self getlightradius();
  wait 0.05;
  t = 0.05;

  while(t <= time) {
    self setlightradius(math::lerp(startradius, endradius, t / time));
    wait 0.05;
    t += 0.05;
  }

  self setlightradius(endradius);
}

function private function_260a6b56a17548d4() {
  if(!level.var_13870a9c1fece6) {
    self dontinterpolate();
  }
}

function flicker_light(min_delay, max_delay, var_8d61368fb70d9f10, var_9cc99fbf40288332, min_time, max_time, lerp_amount, min_num, max_num, min_pause, max_pause, pause_scale, intensity) {
  if(!isDefined(self.var_f68315892787643e)) {
    self.var_f68315892787643e = 1;
  }

  if(!isDefined(self.var_a103472cf4c39a00)) {
    self.var_a103472cf4c39a00 = 0;
  }

  self endon(#"hash_385523c5ee200792");
  self endon(#"death");

  if(!isDefined(min_delay)) {
    min_delay = 0.1;
  }

  if(!isDefined(max_delay)) {
    max_delay = 1;
  }

  if(!isDefined(var_8d61368fb70d9f10)) {
    var_8d61368fb70d9f10 = 0;
  }

  if(!isDefined(var_9cc99fbf40288332)) {
    var_9cc99fbf40288332 = 0.5;
  }

  if(!isDefined(min_time)) {
    min_time = 0.1;
  }

  if(!isDefined(max_time)) {
    max_time = 0.2;
  }

  if(!isDefined(lerp_amount)) {
    lerp_amount = 0;
  }

  if(!isDefined(min_num)) {
    min_num = 1;
  }

  if(!isDefined(max_num)) {
    max_num = 1;
  }

  if(!isDefined(min_pause)) {
    min_pause = 0;
  }

  if(!isDefined(max_pause)) {
    max_pause = 0;
  }

  if(!isDefined(pause_scale)) {
    pause_scale = 1;
  }

  if(isDefined(intensity)) {
    self setlightintensity(intensity);
  } else {
    intensity = self getlightintensity();
  }

  min_intensity = intensity * var_8d61368fb70d9f10;
  max_intensity = intensity * var_9cc99fbf40288332;

  if(min_num < max_num) {
    num_flicker = randomintrange(min_num, max_num);
  } else {
    num_flicker = max_num;
  }

  if(min_pause < max_pause) {
    pause_time = randomfloatrange(min_pause, max_pause);
  } else {
    pause_time = max_pause;
  }

  for(;;) {
    for(z = 0; z < num_flicker; z++) {
      if(min_intensity < max_intensity) {
        flicker_intensity = randomfloatrange(min_intensity, max_intensity);
      } else {
        flicker_intensity = max_intensity;
      }

      if(min_delay < max_delay) {
        d_time = randomfloatrange(min_delay, max_delay);
      } else {
        d_time = max_delay;
      }

      if(min_time < max_time) {
        f_time = randomfloatrange(min_time, max_time);
      } else {
        f_time = max_time;
      }

      while(self.var_a103472cf4c39a00) {
        wait 0.05;
      }

      if(lerp_amount > 0 && lerp_amount <= 1) {
        if(d_time > 0) {
          l_time = f_time / 2 * lerp_amount;
          t = 0;

          while(t <= l_time) {
            self setlightintensity(math::lerp(intensity, flicker_intensity, t / l_time));
            wait 0.05;
            t += 0.05;
          }

          self setlightintensity(flicker_intensity);
          wait f_time - f_time * lerp_amount;
          t = 0;

          while(t <= l_time) {
            self setlightintensity(math::lerp(flicker_intensity, intensity, t / l_time));
            wait 0.05;
            t += 0.05;
          }

          self setlightintensity(intensity);
        } else {
          l_time = f_time * lerp_amount;
          t = 0;

          while(t <= l_time) {
            self setlightintensity(math::lerp(intensity, flicker_intensity, t / l_time));
            wait 0.05;
            t += 0.05;
          }

          self setlightintensity(flicker_intensity);
          wait f_time - f_time * lerp_amount;
        }
      } else {
        self setlightintensity(flicker_intensity);
        wait f_time;
        self setlightintensity(intensity);
      }

      wait d_time;
    }

    self setlightintensity(intensity * pause_scale);

    if(min_pause < max_pause) {
      pause_time = randomfloatrange(min_pause, max_pause);
    } else {
      pause_time = max_pause;
    }

    t = 0;

    while(t < pause_time) {
      while(self.var_a103472cf4c39a00) {
        wait 0.05;
      }

      wait 0.05;
      t += 0.05;
    }

    if(min_num < max_num) {
      num_flicker = randomintrange(min_num, max_num);
      continue;
    }

    num_flicker = max_num;
  }
}

function fire_flicker_light(min_time, max_time, var_8d61368fb70d9f10, var_9cc99fbf40288332, max_move, intensity) {
  self endon(#"hash_385523c5ee200792");
  self endon(#"death");

  if(!isDefined(var_8d61368fb70d9f10)) {
    var_8d61368fb70d9f10 = 0.6;
  }

  if(!isDefined(var_9cc99fbf40288332)) {
    var_9cc99fbf40288332 = 1.2;
  }

  if(!isDefined(min_time)) {
    min_time = 0.2;
  }

  if(!isDefined(max_time)) {
    max_time = 0.8;
  }

  if(!isDefined(max_move)) {
    max_move = 0;
  }

  if(isDefined(intensity)) {
    self setlightintensity(intensity);
  } else {
    intensity = self getlightintensity();
  }

  thread flicker_light(0, 0, var_8d61368fb70d9f10, var_9cc99fbf40288332, min_time, max_time, 0.5, undefined, undefined, undefined, undefined, undefined, intensity);

  if(max_move > 0) {
    start_origin = self.origin;

    while(true) {
      x = start_origin[0] + randomfloatrange(0 - max_move, max_move);
      y = start_origin[1] + randomfloatrange(0 - max_move, max_move);
      z = start_origin[2] + randomfloatrange(0 - max_move, max_move);
      move_time = randomfloatrange(0.1, 0.5);
      self moveTo((x, y, z), move_time, move_time * 0.25, move_time * 0.25);
      wait move_time;
    }
  }
}

function blink_light(on_time = 1, off_time = 1, lerp_amount = 0, blink_num = 1, pause = 1, intensity) {
  if(isDefined(intensity)) {
    self setlightintensity(intensity);
  } else {
    intensity = self getlightintensity();
  }

  flicker_light(on_time, on_time, 0, 0, off_time, off_time, lerp_amount, blink_num, blink_num, pause, pause, 0, intensity);
}

function light_init() {
  if(!isDefined(level._light)) {
    level._light = spawnStruct();
    function_3171dec1082a69a9();
    function_4b86ed1e93f1bd0a();
    light_message_init();
  }
}

function function_4b86ed1e93f1bd0a() {
  function_7874b79f5291a437("fire", (0.972549, 0.62451, 0.345098), (0.2, 0.146275, 0.0878432), 0.005, 0.2, 8);
  function_7874b79f5291a437("blue_fire", (0.445098, 0.62451, 0.972549), (0.05, 0.150451, 0.307843), 0.005, 0.2, 8);
  function_7874b79f5291a437("white_fire", (0.972549, 0.972549, 0.972549), (0.2, 0.2, 0.2), 0.005, 0.2, 8);
  function_7874b79f5291a437("white_fire_dim", (0.972549, 0.972549, 0.972549), (0.2, 0.2, 0.2), 0.005, 0.2, 0.5);
  function_7874b79f5291a437("street_light", (0.972549, 0.972549, 0.972549), (0.572549, 0.572549, 0.572549), 0.005, 0.2, 8);
  function_7874b79f5291a437("pulse", (0, 0, 0), (255, 107, 107), 0.2, 1, 8);
  function_7874b79f5291a437("lightbulb", (0.972549, 0.62451, 0.345098), (0.2, 0.146275, 0.0878432), 0.005, 0.2, 6);
  function_7874b79f5291a437("fluorescent", (0.972549, 0.62451, 0.345098), (0.2, 0.146275, 0.0878432), 0.005, 0.2, 7);
  function_7874b79f5291a437("static_screen", (0.63, 0.72, 0.92), (0.4, 0.43, 0.48), 0.005, 0.2, 7);
  function_7874b79f5291a437("sfb_fire", (1, 0.65, 0.8), (0.4, 0.24, 0.3), 0.005, 0.2, 8);
}

function function_7874b79f5291a437(name, color0, color1, intensity, mindelay, maxdelay, maxmove) {
  if(!isDefined(level._light.var_432d031ce205b392)) {
    level._light.var_432d031ce205b392 = [];
  }

  new_preset = spawnStruct();
  new_preset.color0 = color0;
  new_preset.color1 = color1;
  new_preset.intensity = intensity;
  new_preset.mindelay = mindelay;
  new_preset.maxdelay = maxdelay;
  new_preset.maxmove = maxmove;
  level._light.var_432d031ce205b392[name] = new_preset;
}

function function_73d685ebeab523a8(name) {
  if(isDefined(level._light.var_432d031ce205b392[name])) {
    return level._light.var_432d031ce205b392[name];
  }
}

function function_31f8b86cd078c261(name, targetname, intensity, var_ddf8df3a32f15629, var_391722422605ebed, var_18cab5e5f877ec62, lerptime, flickerpercentage) {
  assert(isstring(name));
  assert(isstring(targetname));
  ents1 = getEntArray(targetname, #targetname);
  ents2 = getEntArray(targetname, #script_noteworthy);
  ents = arraycombine(ents1, ents2);

  if(ents.size == 0) {
    println("<dev string:x24>" + name + "<dev string:x5f>" + targetname + "<dev string:xa1>");
    return;
  }

  preset = function_73d685ebeab523a8(name);

  if(!isDefined(preset)) {
    println("<dev string:xa4>" + name + "<dev string:xce>");
    return;
  }

  if(isDefined(intensity)) {
    if(intensity < 0) {
      println("<dev string:x11e>" + name + "<dev string:x13c>");
      intensity = 0;
    }

    preset.intensity = intensity;
  }

  foreach(ent in ents) {
    ent setlightintensity(preset.intensity);
    ent.var_f68315892787643e = 1;
    ent.var_a103472cf4c39a00 = 0;

    if(var_391722422605ebed) {
      ent.var_8fc0e8bf87d21aa0 = intensity;
      ent thread function_9fc1707723ea7b31(preset.color0, preset.color1, preset.intensity, preset.mindelay, preset.maxdelay, preset.maxmove, var_ddf8df3a32f15629);
      ent.var_937d151cad5a3560 = var_391722422605ebed;

      if(var_18cab5e5f877ec62) {
        thread function_5679735ccadcec95(ent, lerptime, 0, intensity, flickerpercentage);
      }
    } else {
      ent thread function_9fc1707723ea7b31(preset.color0, preset.color1, preset.intensity, preset.mindelay, preset.maxdelay, preset.maxmove, var_ddf8df3a32f15629);
      ent.var_937d151cad5a3560 = undefined;

      if(var_18cab5e5f877ec62) {
        thread function_5679735ccadcec95(ent, lerptime, 0, intensity, flickerpercentage);
      }
    }

    ent function_260a6b56a17548d4();
  }
}

function function_1cc3f3dfbd18b343(name, targetname, intensity, lerptime, flickerpercentage, var_6d60a1113c26f552) {
  ents1 = getEntArray(targetname, #targetname);
  ents2 = getEntArray(targetname, #script_noteworthy);
  ents = arraycombine(ents1, ents2);

  if(ents.size == 0) {
    return;
  }

  foreach(ent in ents) {
    if(!isDefined(ent.var_f68315892787643e)) {
      return;
    }

    if(isDefined(var_6d60a1113c26f552)) {
      intensity = var_6d60a1113c26f552;
      thread function_5679735ccadcec95(ent, lerptime, ent getlightintensity(), intensity, flickerpercentage);
      thread function_d407fc387bc9d503(ent, lerptime);
    } else if(lerptime > 0) {
      thread lerp_spot_intensity_manage(ent, lerptime, intensity, flickerpercentage);
      thread function_d407fc387bc9d503(ent, lerptime);
    } else {
      ent setlightintensity(intensity);
      ent notify(#"hash_385523c5ee200792");
      ent.var_f68315892787643e = 0;
    }

    if((lerptime ?? 0) <= 0) {
      ent function_260a6b56a17548d4();
    }
  }
}

function function_5679735ccadcec95(ent, lerptime, startintensity, var_9360fd6ed8dbde1c, flickerpercentage) {
  assert(isDefined(ent));
  assert(isDefined(lerptime));
  assert(isDefined(var_9360fd6ed8dbde1c));
  assert(isDefined(startintensity));
  assert(isDefined(flickerpercentage));

  if(startintensity == var_9360fd6ed8dbde1c) {
    return;
  }

  t = 0;

  while(t < lerptime) {
    baseintensity = startintensity + (var_9360fd6ed8dbde1c - startintensity) * t / lerptime;
    var_b3e8c0772debba85 = (randomfloat(1) - 0.5) * 2 * flickerpercentage;
    var_7e6d035071a2b021 = baseintensity * (1 + var_b3e8c0772debba85);
    var_7e6d035071a2b021 = max(0, var_7e6d035071a2b021);
    ent.var_8fc0e8bf87d21aa0 = var_7e6d035071a2b021;
    ent setlightintensity(ent.var_8fc0e8bf87d21aa0);
    t += 0.05;
    wait 0.05;
  }

  ent setlightintensity(var_9360fd6ed8dbde1c);
  ent.var_8fc0e8bf87d21aa0 = var_9360fd6ed8dbde1c;
}

function function_d407fc387bc9d503(ent, delay) {
  wait delay;
  ent notify(#"hash_385523c5ee200792");
  ent.var_f68315892787643e = 0;
}

function function_e403cbd4c8c0a503(ent, delay, var_4deaafe5ff54ddab, var_2bb9dde0d94f96db, flickerpercentage) {
  wait delay;
  lerp_spot_intensity_manage(ent, var_2bb9dde0d94f96db, var_4deaafe5ff54ddab, flickerpercentage);
}

function lerp_spot_intensity(targetname, time, endintensity, flickerpercentage) {
  ents1 = getEntArray(targetname, #targetname);
  ents2 = getEntArray(targetname, #script_noteworthy);
  ents = arraycombine(ents1, ents2);

  if(ents.size == 0) {
    return;
  }

  foreach(ent in ents) {
    thread lerp_spot_intensity_manage(ent, time, endintensity, flickerpercentage);
  }
}

function lerp_spot_intensity_manage(ent, time, endintensity, flickerpercentage) {
  if(!isDefined(ent)) {
    return;
  }

  ent notify(#"hash_c08cf447b20026a8");
  ent endon(#"hash_c08cf447b20026a8");
  ent endon(#"death");
  startintensity = ent getlightintensity();
  ent.endintensity = endintensity;
  t = 0;

  if(isDefined(flickerpercentage)) {
    while(t < time) {
      var_4f66a3134ab00f19 = startintensity + (endintensity - startintensity) * t / time;
      var_983f116a9ad7dc52 = 1 - t / time;
      flicker = (randomfloat(1) - 0.5) * 2 * flickerpercentage * var_983f116a9ad7dc52;
      new_intensity = var_4f66a3134ab00f19 + flicker;
      t += 0.05;
      ent setlightintensity(new_intensity);
      lerp_spot_intensity_manage_target(ent, new_intensity);
      wait 0.05;
    }
  } else {
    while(t < time) {
      new_intensity = startintensity + (endintensity - startintensity) * t / time;
      t += 0.05;
      ent setlightintensity(new_intensity);
      lerp_spot_intensity_manage_target(ent, new_intensity);
      wait 0.05;
    }
  }

  ent setlightintensity(endintensity);

  if(time <= 0) {
    ent function_260a6b56a17548d4();
  }

  if(isDefined(ent.target)) {
    otherlights = getEntArray(ent.target, #targetname);

    foreach(otherlight in otherlights) {
      if(isDefined(otherlight) && otherlight.classname == "light") {
        otherlight setlightintensity(endintensity);

        if(time <= 0) {
          otherlight function_260a6b56a17548d4();
        }
      }
    }
  }
}

function lerp_spot_intensity_manage_target(ent, new_intensity) {
  if(isDefined(ent.target)) {
    otherlights = getEntArray(ent.target, #targetname);

    foreach(otherlight in otherlights) {
      if(isDefined(otherlight) && otherlight.classname == "light") {
        otherlight setlightintensity(new_intensity);
      }
    }
  }
}

function private function_47885fe894e92e34(var_ddf8df3a32f15629, min_delay, max_delay) {
  if(!isDefined(level._light.var_116c1d4bcc866922)) {
    level._light.var_116c1d4bcc866922 = [];
  }

  if(!isDefined(level._light.var_116c1d4bcc866922[var_ddf8df3a32f15629])) {
    level._light.var_116c1d4bcc866922[var_ddf8df3a32f15629] = [];
    level._light.var_116c1d4bcc866922[var_ddf8df3a32f15629]["time"] = 0;
  }

  if(gettime() != level._light.var_116c1d4bcc866922[var_ddf8df3a32f15629]["time"]) {
    level._light.var_116c1d4bcc866922[var_ddf8df3a32f15629]["time"] = gettime();
    level._light.var_116c1d4bcc866922[var_ddf8df3a32f15629]["delay"] = randomfloatrange(min_delay, max_delay);
  }

  return level._light.var_116c1d4bcc866922[var_ddf8df3a32f15629]["delay"];
}

function function_9fc1707723ea7b31(color0, color1, intensity, mindelay, maxdelay, maxmove, var_ddf8df3a32f15629) {
  assert(isDefined(self.var_f68315892787643e));
  assert(isDefined(self.var_a103472cf4c39a00));
  self endon(#"hash_385523c5ee200792");
  self endon(#"death");
  thread function_6f912113669218f7();

  if(isDefined(color1)) {
    tocolor = color0;
  } else {
    self setlightcolor(color0);
  }

  self setlightintensity(intensity);
  min_delay = mindelay;
  max_delay = maxdelay;
  thread fire_flicker(min_delay, max_delay);
  original_origin = self.origin;
  random_x = maxmove;
  random_y = maxmove;
  random_z = maxmove;
  delay = undefined;

  while(true) {
    if(isDefined(var_ddf8df3a32f15629)) {
      delay = function_47885fe894e92e34(var_ddf8df3a32f15629, min_delay, max_delay);
    } else {
      delay = randomfloatrange(min_delay, max_delay);
    }

    x = random_x * randomfloatrange(0.1, 1);
    y = random_y * randomfloatrange(0.1, 1);
    z = random_z * randomfloatrange(0.1, 1);
    new_position = original_origin + (x, y, z);
    self moveTo(new_position, delay);
    steps = int(delay / 0.1);

    if(isDefined(color1)) {
      for(i = 1; i <= steps; i++) {
        tocolor = vectorlerp(color0, color1, delay);
        tocolor = (max(0, min(1, tocolor[0])), max(0, min(1, tocolor[1])), max(0, min(1, tocolor[2])));
        self setlightcolor(tocolor);
      }

      wait 0.05;

      for(i = steps; i > 0; i--) {
        fromcolor = vectorlerp(color1, color0, delay);
        fromcolor = (max(0, min(1, tocolor[0])), max(0, min(1, tocolor[1])), max(0, min(1, tocolor[2])));
        self setlightcolor(fromcolor);
      }

      wait 0.05;
    }

    wait delay;

    while(self.var_a103472cf4c39a00) {
      wait 0.05;
    }
  }
}

function function_6f912113669218f7() {
  self waittill(#"hash_a0a5348ddf48e63e");
  currentintensity = self getlightintensity();
  duration = 2;
  steps = 40;
  steptime = duration / steps;

  for(i = 0; i <= steps; i++) {
    var_858c284437c6fe27 = i / steps;
    var_3abc3a70bfc2b33d = math::lerp(currentintensity, 0, var_858c284437c6fe27);
    self setlightintensity(var_3abc3a70bfc2b33d);
    wait steptime;
  }
}

function fire_flicker(min_delay, max_delay) {
  assert(isDefined(self.var_f68315892787643e));
  assert(isDefined(self.var_a103472cf4c39a00));
  full = self getlightintensity();
  self endon(#"hash_385523c5ee200792");
  self endon(#"death");

  for(old_intensity = full;; old_intensity = intensity) {
    if(isDefined(self.var_8fc0e8bf87d21aa0)) {
      full = self.var_8fc0e8bf87d21aa0;
    }

    if(full == 0) {
      intensity = 0;
    } else {
      intensity = randomfloatrange(full * 0.4, full * 1.3);
    }

    timer = randomfloatrange(min_delay, max_delay);
    timer *= 0.75;

    while(self.var_a103472cf4c39a00) {
      wait 0.05;
    }

    for(i = 0; i < timer; i++) {
      new_intensity = intensity * i / timer + old_intensity * (timer - i) / timer;
      self setlightintensity(new_intensity);
      wait 0.05;
    }
  }
}

function function_dc33d2b27e0ae0d9(script_noteworthy, fxid) {
  light_object = spawnStruct();
  ents = getEntArray(script_noteworthy, #script_noteworthy);
  light_object.lightents = [];
  light_object.modelents = [];

  foreach(ent in ents) {
    if(ent.classname == "script_model") {
      light_object.modelents[light_object.modelents.size] = ent;
    }

    if(ent.classname == "light") {
      light_object.lightents[light_object.lightents.size] = ent;
    }
  }

  light_object.fxid = fxid;

  light_object.is_light_object = 1;

  return light_object;
}

function function_ee579d5362fddca9(intensity, color, is_on) {
  assert(isDefined(self.is_light_object));

  foreach(lightent in self.lightents) {
    lightent setlightintensity(intensity);
    lightent setlightcolor(color);
  }

  if(is_on && !isDefined(self.was_on)) {
    utility::exploder(self.fxid);

    foreach(modelent in self.modelents) {
      modelent show();
    }

    self.was_on = 1;
    return;
  }

  if(isDefined(self.was_on) && !is_on) {
    utility::stop_exploder(self.fxid);

    foreach(modelent in self.modelents) {
      modelent hide();
    }

    self.was_on = undefined;
  }
}

function flickering_light(light_object, off_color, off_intensity, on_color, on_intensity, min_delay, max_delay) {
  light_object endon(#"hash_385523c5ee200792");
  light_object endon(#"death");
  var_1ff7f980c880803d = 0;
  delay = 0;

  for(;;) {
    var_44056545b976b8f2 = var_1ff7f980c880803d;
    var_1ff7f980c880803d = randomfloat(1);

    if(min_delay != max_delay) {
      delay += randomfloatrange(min_delay, max_delay);
    } else {
      delay += max_delay;
    }

    if(delay == 0) {
      delay += 1e-07;
    }

    var_b52486af3956beb6 = (var_1ff7f980c880803d - var_44056545b976b8f2) / delay;

    while(delay > 0) {}
  }
}

function function_9f6d1c9de971cb7e(light_object, off_color, off_intensity, on_color, on_intensity) {
  light_object endon(#"hash_385523c5ee200792");
  light_object endon(#"death");
  base_frequency = 2;
  var_f3e10c2e884ac183 = 3;
  var_d6f2592e27b68946 = 5;

  for(;;) {}
}

function function_49062d08e69c35df(name, minintensity, maxintensity, mindelay, maxdelay, minflicker, maxflicker, minpause, maxpause) {
  if(!isDefined(level._light.var_bc1f0a519db3f333)) {
    level._light.var_bc1f0a519db3f333 = [];
  }

  new_preset = spawnStruct();
  new_preset.minintensity = minintensity;
  new_preset.maxintensity = maxintensity;
  new_preset.mindelay = mindelay;
  new_preset.maxdelay = maxdelay;
  new_preset.minflicker = minflicker;
  new_preset.maxflicker = maxflicker;
  new_preset.minpause = minpause;
  new_preset.maxpause = maxpause;
  level._light.var_bc1f0a519db3f333[name] = new_preset;
}

function function_968477e29384c69f(name) {
  if(isDefined(level._light.var_bc1f0a519db3f333[name])) {
    return level._light.var_bc1f0a519db3f333[name];
  }
}

function function_7a5238a1901b801d(name, targetname, minintensity, maxintensity) {
  assert(isstring(name));
  assert(isstring(targetname));
  ents1 = getEntArray(targetname, #targetname);
  ents2 = getEntArray(targetname, #script_noteworthy);
  ents = arraycombine(ents1, ents2);

  if(ents.size == 0) {
    println("<dev string:x17f>" + name + "<dev string:x1c3>" + targetname + "<dev string:xa1>");
    return;
  }

  preset = function_968477e29384c69f(name);

  if(!isDefined(preset)) {
    println("<dev string:x1f1>" + name + "<dev string:x224>");
    return;
  }

  if(isDefined(minintensity)) {
    if(minintensity < 0) {
      println("<dev string:x11e>" + name + "<dev string:x13c>");
      minintensity = 0;
    }

    preset.minintensity = minintensity;
  }

  if(isDefined(maxintensity)) {
    if(maxintensity < 0) {
      println("<dev string:x11e>" + name + "<dev string:x13c>");
      maxintensity = 0;
    }

    preset.maxintensity = maxintensity;
  }

  foreach(ent in ents) {
    ent setlightintensity(preset.maxintensity);
    ent.var_f68315892787643e = 1;
    ent.var_a103472cf4c39a00 = 0;
    ent thread function_3b55b05a85ebb1d2(preset.minintensity, preset.maxintensity, preset.mindelay, preset.maxdelay, preset.minflicker, preset.maxflicker, preset.minpause, preset.maxpause);
    ent function_260a6b56a17548d4();
  }
}

function function_3b55b05a85ebb1d2(minintensity, maxintensity, mindelay, maxdelay, minflicker, maxflicker, minpause, maxpause) {
  assert(isDefined(self.var_f68315892787643e));
  assert(isDefined(self.var_a103472cf4c39a00));
  self endon(#"hash_385523c5ee200792");
  self endon(#"death");
  min_delay = mindelay;
  max_delay = maxdelay;
  min_flicker = minflicker;
  max_flicker = maxflicker;
  min_pause = minpause;
  max_pause = maxpause;
  min_intensity = minintensity;
  max_intensity = maxintensity;

  if(max_flicker < min_flicker || max_flicker == 0) {
    min_flicker = 1;
    max_flicker = 3;
    println("<dev string:x27d>");
  }

  if(max_pause < min_pause || max_pause == 0) {
    min_pause = 8;
    max_pause = 15;
    println("<dev string:x2c7>");
  }

  if(max_intensity < min_intensity || max_intensity == 0) {
    min_intensity = 0;
    max_intensity = 10;
    println("<dev string:x30f>");
  }

  thread electric_flicker(min_intensity, max_intensity, min_delay, max_delay, min_flicker, max_flicker, min_pause, max_pause);
  original_origin = self.origin;
}

function electric_flicker(min_intensity, max_intensity, min_delay, max_delay, min_flicker, max_flicker, min_pause, max_pause) {
  assert(isDefined(self.var_f68315892787643e));
  assert(isDefined(self.var_a103472cf4c39a00));
  self endon(#"hash_385523c5ee200792");
  self endon(#"death");
  self setlightintensity(max_intensity);
  pause_time = randomfloatrange(min_pause, max_pause);
  num_flicker = randomintrange(min_flicker, max_flicker);
  var_1968a1bb10ac4819 = pause_time;
  var_497b13c09418565c = num_flicker;
  old_intensity = max_intensity;

  for(;;) {
    if(pause_time == 0 || pause_time < 0) {
      if(num_flicker == 0 || num_flicker < 0) {
        self setlightintensity(max_intensity);
        pause_time = randomfloatrange(min_pause, max_pause);
        var_1968a1bb10ac4819 = pause_time;
      } else {
        for(z = 0; z < var_497b13c09418565c; z++) {
          intensity = randomfloatrange(min_intensity, max_intensity);
          timer = randomfloatrange(min_delay, max_delay);
          timer *= 0.75;

          while(self.var_a103472cf4c39a00) {
            wait 0.05;
          }

          for(i = 0; i < timer; i++) {
            new_intensity = intensity * i / timer + old_intensity * (timer - i) / timer;
            self setlightintensity(new_intensity);
            wait 0.05;
            num_flicker -= 1;
          }

          old_intensity = intensity;
        }
      }

      continue;
    }

    for(i = 0; i < var_1968a1bb10ac4819; i++) {
      intensity = randomfloatrange(max_intensity * 0.95, max_intensity);

      while(self.var_a103472cf4c39a00) {
        wait 0.05;
      }

      self setlightintensity(intensity);
      wait 0.05;
      pause_time -= 1;
      num_flicker = randomintrange(min_flicker, max_flicker);
      var_497b13c09418565c = num_flicker;
      wait 1;
    }
  }
}

function function_c9a5d78e059e4a27(targetname, time, endradius) {
  ent = getEnt(targetname, #targetname);
  startradius = ent getlightradius();
  ent.endradius = endradius;
  t = 0;

  while(t < time) {
    new_radius = startradius + (endradius - startradius) * t / time;
    t += 0.05;
    ent setlightradius(new_radius);
    wait 0.05;
  }

  ent setlightradius(endradius);
}

function function_80d1b00f60b2a90f(targetname, endintensity) {
  ent = getEnt(targetname, #targetname);
  ent setlightintensity(endintensity);
}

function function_8a1c0484c28aea9c(targetname, time, endcolor) {
  ents1 = getEntArray(targetname, #targetname);
  ents2 = getEntArray(targetname, #script_noteworthy);
  ents = arraycombine(ents1, ents2);

  foreach(ent in ents) {
    thread function_a91693f843c36c1a(ent, time, endcolor);
  }
}

function function_a91693f843c36c1a(ent, time, endcolor) {
  startcolor = ent getlightcolor();
  ent.endcolor = endcolor;
  t = 0;

  while(t < time) {
    new_color = startcolor + (endcolor - startcolor) * t / time;
    t += 0.05;
    ent setlightcolor(new_color);
    wait 0.05;
  }

  ent setlightcolor(endcolor);
}

function function_d16fa08a4e77e641(targetname, endcolor) {
  ent = getEnt(targetname, #targetname);
  ent setlightcolor(endcolor);
}

function function_3c4a6dec76611612(targetname, var_b40e381c3e7101db, min_intensity, max_intensity, fxid1, fxid2, var_4411d12f993e74c2, var_67eeeed6853430d0, var_3e0d10113648a424, var_61eeb00efea90822, ender, snd_params, offint, oneshot_sfx) {
  assert(isstring(targetname));
  self endon(#"death");

  if(isDefined(ender)) {
    level endon(ender);
  }

  ents1 = getEntArray(targetname, #targetname);
  ents2 = getEntArray(targetname, #script_noteworthy);
  ents = arraycombine(ents1, ents2);

  if(!isDefined(ents)) {
    println("<dev string:x35b>");
    return;
  }

  lightents = [];
  modelents = [];

  foreach(ent in ents) {
    if(ent.classname == "script_model") {
      modelents[modelents.size] = ent;
    }

    if(ent.classname == "light") {
      lightents[lightents.size] = ent;
      intensity = min_intensity;

      if(max_intensity > min_intensity) {
        intensity = randomfloatrange(min_intensity, max_intensity);
      }

      ent setlightintensity(intensity);
    }
  }

  var_6360ef6c9f398c63 = 0;
  var_b184b085b8ea3262 = undefined;
  var_51256a15ab32b014 = undefined;
  var_b1929485b8fa3c53 = undefined;
  var_f0287da3238ed4c1 = undefined;
  snd_vol_env = undefined;
  snd_vol = 1;

  if(isarray(snd_params)) {
    var_b184b085b8ea3262 = snd_params["on"];
    var_51256a15ab32b014 = snd_params["off"];
    var_b1929485b8fa3c53 = snd_params["loop"];
    snd_vol_env = snd_params["vol_env"];
  }

  flicker_count = 0;

  if(isDefined(fxid1)) {
    utility::exploder(fxid1);
  }

  level.accelerationfactor = 1;

  while(flicker_count < var_b40e381c3e7101db || var_b40e381c3e7101db == 0) {
    on = undefined;
    off = offint ?? 0.05;

    if(isDefined(var_4411d12f993e74c2) && isDefined(var_67eeeed6853430d0)) {
      var_b667df9db3ce9289 = randomfloatrange(var_4411d12f993e74c2, var_67eeeed6853430d0) * level.accelerationfactor;
    } else {
      var_b667df9db3ce9289 = randomfloatrange(0.1, 0.8) * level.accelerationfactor;
    }

    if(isDefined(var_3e0d10113648a424) && isDefined(var_61eeb00efea90822)) {
      var_f526a6d26f734825 = randomfloatrange(var_3e0d10113648a424, var_61eeb00efea90822) * level.accelerationfactor;
    } else {
      var_f526a6d26f734825 = randomfloatrange(0.1, 0.8) * level.accelerationfactor;
    }

    if(isDefined(fxid1)) {
      foreach(light_ent in lightents) {
        if(var_6360ef6c9f398c63) {
          if(isstring(var_f0287da3238ed4c1)) {
            level notify(var_f0287da3238ed4c1);
          }

          if(isDefined(var_51256a15ab32b014)) {
            var_6360ef6c9f398c63 = 0;
          }
        }
      }

      utility::kill_exploder(fxid1);
    }

    if(isDefined(fxid2)) {
      foreach(light_ent in lightents) {
        if(var_6360ef6c9f398c63) {
          if(isstring(var_f0287da3238ed4c1)) {
            level notify(var_f0287da3238ed4c1);
          }

          if(isDefined(var_51256a15ab32b014)) {
            var_6360ef6c9f398c63 = 0;
          }
        }
      }

      utility::kill_exploder(fxid2);
    }

    foreach(model01 in modelents) {
      model01 hide();
    }

    foreach(light in lightents) {
      on = light getlightintensity();
      light setlightintensity(off);
    }

    wait var_f526a6d26f734825;

    if(isDefined(fxid1)) {
      foreach(light_ent in lightents) {
        intensity = min_intensity;

        if(max_intensity > min_intensity) {
          intensity = randomfloatrange(min_intensity, max_intensity);
        }

        light_ent setlightintensity(intensity);

        if(isDefined(var_b184b085b8ea3262) && !var_6360ef6c9f398c63) {
          if(isarray(snd_vol_env)) {
            if(isDefined(var_b184b085b8ea3262)) {
              if(isDefined(var_b1929485b8fa3c53)) {
                var_6360ef6c9f398c63 = 1;
              }
            }
          }
        }
      }

      utility::exploder(fxid1);
    }

    if(isDefined(fxid2)) {
      foreach(light_ent in lightents) {
        intensity = min_intensity;

        if(max_intensity > min_intensity) {
          intensity = randomfloatrange(min_intensity, max_intensity);
        }

        light_ent setlightintensity(intensity);

        if(isDefined(var_b184b085b8ea3262) && !var_6360ef6c9f398c63) {
          if(isarray(snd_vol_env)) {
            if(isDefined(var_b184b085b8ea3262)) {
              if(isDefined(var_b1929485b8fa3c53)) {
                var_6360ef6c9f398c63 = 1;
              }
            }
          }
        }
      }

      utility::exploder(fxid2);
    }

    foreach(model01 in modelents) {
      model01 show();
    }

    foreach(light in lightents) {
      light setlightintensity(on);

      if(isDefined(oneshot_sfx)) {
        light utility::playsoundonentity(oneshot_sfx);
      }
    }

    wait var_b667df9db3ce9289;

    if(var_b40e381c3e7101db != 0) {
      flicker_count++;
    }
  }
}

function function_5ffdf38a79e3f52(ent, ent2, var_b40e381c3e7101db, min_intensity, var_4411d12f993e74c2, var_67eeeed6853430d0, var_3e0d10113648a424, var_61eeb00efea90822, ender, snd_params, offint) {
  self endon(#"death");

  if(isDefined(ender)) {
    level endon(ender);
  }

  if(!isDefined(ent)) {
    println("<dev string:x38b>");
    return;
  }

  if(!isDefined(ent2)) {
    println("<dev string:x39f>");
    return;
  }

  for(flicker_count = 0; flicker_count < var_b40e381c3e7101db || var_b40e381c3e7101db == 0; flicker_count++) {
    on = undefined;

    if(isDefined(offint)) {
      off = offint;
    } else {
      off = 0.05;
    }

    delay = 0;

    if(isDefined(var_4411d12f993e74c2) && isDefined(var_67eeeed6853430d0)) {
      var_b667df9db3ce9289 = randomfloatrange(var_4411d12f993e74c2, var_67eeeed6853430d0);
    } else {
      var_b667df9db3ce9289 = randomfloatrange(0.1, 0.8);
    }

    if(isDefined(var_3e0d10113648a424) && isDefined(var_61eeb00efea90822)) {
      var_f526a6d26f734825 = randomfloatrange(var_3e0d10113648a424, var_61eeb00efea90822);
    } else {
      var_f526a6d26f734825 = randomfloatrange(0.1, 0.8);
    }

    ent hide();
    ent2 show();
    wait var_f526a6d26f734825;
    ent show();
    ent2 hide();
    wait var_b667df9db3ce9289;

    if(var_b40e381c3e7101db != 0) {}
  }
}

function light_message_init() {
  assert(isDefined(level._light));
  level._light.messages = [];
}

function function_c8728dac1d3fa5e5() {
  setdvarifuninitialized(@ "hash_4e1c5767f995ad93", 0);
}

function function_f7a824abe157c4ee(message, callback) {
  assert(isDefined(level._light), "<dev string:x3b4>");
  assert(isarray(level._light.messages));
  level._light.messages[message] = callback;
}

function light_message(message, ...) {
  assert(isDefined(level._light), "<dev string:x3b4>");
  assert(isarray(level._light.messages));

  if(isDefined(level._light.messages[message])) {
    thread[[level._light.messages[message]]](flat_args(vararg, varargcount));
  }
}

function function_e12871c9da183fc6(outer_start, inner_start, outer_end, inner_end, duration) {
  t = 0;

  while(t <= duration) {
    time_fraction = t / duration;
    waitframe();
    t += 0.05;
  }
}

function vfx_sunflare(fx_name) {
  thread function_d9fb22c61ca15977(fx_name, 50000);
}

function function_d9fb22c61ca15977(fxid, dist) {
  level endon(#"hash_d568bcaa53af512");
  level endon(#"death");

  if(!isDefined(dist)) {
    dist = 50000;
  }

  level.sunflare = utility::spawn_tag_origin();
  level.sunflare.origin = level.player.origin + function_b7ff6e8eeb7df59() * dist;
  level.sunflare show();
  playFXOnTag(utility::getfx(fxid), level.sunflare, "tag_origin");
  thread function_660cc624e3a505ac(fxid, level.sunflare);
  delay = 0.1;

  while(true) {
    level.sunflare moveTo(level.player.origin + function_b7ff6e8eeb7df59() * dist, delay);
    wait delay;
  }
}

function function_660cc624e3a505ac(fxid, ent) {
  level waittill(#"hash_4bcb19d581433994");
  killfxontag(utility::getfx(fxid), ent, "tag_origin");
  level notify(#"hash_d568bcaa53af512");
}

function function_6a5dc06f9c7765f2(var_8092884a577f789b) {
  level.var_8092884a577f789b = var_8092884a577f789b;
  wait 0.3;
}

function function_b7ff6e8eeb7df59() {
  if(isDefined(level.var_8092884a577f789b)) {
    return anglesToForward(level.var_8092884a577f789b);
  }

  return getmapsundirection();
}

function function_c5b05b9ca3722f93(time, destfov) {
  foreach(player in level.players) {
    player modifybasefov(destfov, time);
  }

  wait time;
}

function function_f88a12fbc17f72b3(time, destfov) {
  foreach(player in level.players) {
    player lerpfov(destfov, time);
  }

  wait time;
}

function lerp_fov_over_distance_trigger() {
  linepoints = strtok(self.script_parameters, " ");
  linepointstructs = [];

  foreach(linepoint in linepoints) {
    linepointstructs[linepointstructs.size] = utility::getStruct(linepoint, "targetname");
  }

  startfov = float(linepointstructs[0].script_parameters);
  endfov = float(linepointstructs[1].script_parameters);
  var_93d5bf59773700ac = distance(linepointstructs[0].origin, linepointstructs[1].origin);

  while(true) {
    self waittill(#"trigger");

    while(level.player istouching(self)) {
      var_d383ca32d040a647 = pointonsegmentnearesttopoint(linepointstructs[0].origin, linepointstructs[1].origin, level.player.origin);
      delta = math::normalize_value(0, var_93d5bf59773700ac, distance(linepointstructs[0].origin, var_d383ca32d040a647));
      targetfov = math::factor_value(startfov, endfov, delta);
      level.player modifybasefov(targetfov, 0.05);

      if(level.player adsButtonPressed()) {
        wait 0.3;
      } else {
        level.player modifybasefov(targetfov, 0.05);
      }

      waitframe();
    }
  }
}

function function_943fe28ee2534243(var_2c19f05b75e689a1, var_9a939fa2b14a8b53, var_3997572514a931d4, in_time, wait_time, out_time, var_974a8e74776a58ad) {
  self notify(#"end_dof_loops");
  self endon(#"end_dof_loops");
  level.var_b6ca7c87d1cb8b73 = 1;
  level.var_de08b20698bb831c = undefined;
  prev_time = gettime();
  var_73c30e6258be3f7d = length(self getvelocity());
  waitframe();
  strength_goal = 0;
  distortion_goal = 0;
  radius_goal = 0;
  state = "DOWN";
  var_2699d59367341399 = undefined;
  var_1eafa0e89bac5b02 = 0;
  var_e6ed37a5ab21d420 = 0;

  while(true) {
    text = "";
    var_fcbf768aa6bccee6 = length(self getvelocity());

    if(var_fcbf768aa6bccee6 == 0 && isDefined(level.player.var_e4ce059d3313b6cb)) {
      var_fcbf768aa6bccee6 = level.player.var_e4ce059d3313b6cb;
    }

    time_elapsed_ms = gettime() - prev_time;
    stick_mag = length2d(self getnormalizedmovement());

    if(level.var_de08b20698bb831c) {
      state = "QUIT";
    }

    switch (state) {
      case #"hash_faa298f6bdc36b00":
        if(var_fcbf768aa6bccee6 < var_974a8e74776a58ad || var_fcbf768aa6bccee6 < var_73c30e6258be3f7d && stick_mag < 0.05) {
          state = "wait";
          var_2699d59367341399 = gettime() + wait_time * 1000;
        }

        break;
      case #"hash_1e6e35d002e26a35":
        if(var_fcbf768aa6bccee6 >= var_974a8e74776a58ad && (var_fcbf768aa6bccee6 > var_73c30e6258be3f7d || var_fcbf768aa6bccee6 == var_73c30e6258be3f7d && stick_mag > 0.95)) {
          state = "UP";
          var_1eafa0e89bac5b02 = in_time;
          strength_goal = var_9a939fa2b14a8b53;
          distortion_goal = var_2c19f05b75e689a1;
          radius_goal = var_3997572514a931d4;
        }

        break;
      case #"hash_bdf347744138cb00":
        if(var_fcbf768aa6bccee6 >= var_974a8e74776a58ad && (var_fcbf768aa6bccee6 > var_73c30e6258be3f7d || var_fcbf768aa6bccee6 == var_73c30e6258be3f7d && stick_mag > 0.95)) {
          state = "UP";
          var_1eafa0e89bac5b02 = in_time;
          strength_goal = var_9a939fa2b14a8b53;
          distortion_goal = var_2c19f05b75e689a1;
          radius_goal = var_3997572514a931d4;
        } else if(gettime() > var_2699d59367341399 || var_fcbf768aa6bccee6 < var_73c30e6258be3f7d && stick_mag > 0.05) {
          state = "DOWN";
          var_1eafa0e89bac5b02 = out_time;
          strength_goal = 0;
          distortion_goal = 0;
          radius_goal = 0;
        }

        break;
      case #"hash_ca04c44443c6fa96":
        var_1eafa0e89bac5b02 = out_time;
        strength_goal = 0;
        distortion_goal = 0;
        radius_goal = 0;
        break;
    }

    if(state != "wait") {
      level.var_e641e4bef63eb40a = "<dev string:x3f4>";

      done1 = function_c365a34486109dcc(@ "r_mbradialoverridestrength", state, var_fcbf768aa6bccee6, strength_goal, var_9a939fa2b14a8b53, var_1eafa0e89bac5b02, time_elapsed_ms);
      done2 = function_c365a34486109dcc(@ "r_mbradialoverridedistortion", state, var_fcbf768aa6bccee6, distortion_goal, var_2c19f05b75e689a1, var_1eafa0e89bac5b02, time_elapsed_ms);
      done3 = function_c365a34486109dcc(@ "r_mbradialoverrideradius", state, var_fcbf768aa6bccee6, radius_goal, var_3997572514a931d4, var_1eafa0e89bac5b02, time_elapsed_ms);
      var_e6ed37a5ab21d420 = done1 && done2 && done3;

      if(var_e6ed37a5ab21d420) {
        text = state + "<dev string:x3f5>" + "<dev string:x3fa>" + var_fcbf768aa6bccee6 + "<dev string:x402>" + level.var_e641e4bef63eb40a;
      } else {
        text = state + "<dev string:x3fa>" + var_fcbf768aa6bccee6 + "<dev string:x402>" + level.var_e641e4bef63eb40a;
      }
    } else {
      var_3f012fcd4053a549 = var_2699d59367341399 - gettime();

      if(var_3f012fcd4053a549 < 0) {
        var_3f012fcd4053a549 = 0;
      }

      text = state + "<dev string:x3fa>" + var_fcbf768aa6bccee6 + "<dev string:x404>" + var_3f012fcd4053a549 * 0.001 + "<dev string:x40b>" + wait_time + "<dev string:x402>";
    }

    prev_time = gettime();

    if(state != "wait") {
      var_73c30e6258be3f7d = var_fcbf768aa6bccee6;
    }

    if(level.var_de08b20698bb831c && var_e6ed37a5ab21d420) {
      break;
    }

    waitframe();
  }

  level.var_b6ca7c87d1cb8b73 = 0;
  level.var_de08b20698bb831c = undefined;
}

function function_de08b20698bb831c() {
  level.var_de08b20698bb831c = 1;
}

function function_c365a34486109dcc(dvar_name, state, var_fcbf768aa6bccee6, strength_goal, var_9a939fa2b14a8b53, var_1eafa0e89bac5b02, time_elapsed_ms) {
  var_7a483ea4e0949c3b = undefined;
  var_82efd8cd6c2fcdf = undefined;
  is_done = 0;
  curr_strength = getdvarfloat(dvar_name);

  if(true) {
    var_82efd8cd6c2fcdf = var_fcbf768aa6bccee6 / getdvarfloat(@ "g_speed");
  } else {
    var_82efd8cd6c2fcdf = var_fcbf768aa6bccee6 / 340;
  }

  if(var_82efd8cd6c2fcdf > 1) {
    var_82efd8cd6c2fcdf = 1;
  }

  var_5c9acf3cba4626b5 = strength_goal * var_82efd8cd6c2fcdf;

  if(var_1eafa0e89bac5b02 == 0) {
    var_7a483ea4e0949c3b = 1e+06;
  } else {
    var_664a4ac71ce6742f = var_9a939fa2b14a8b53 / var_1eafa0e89bac5b02;
    var_7a483ea4e0949c3b = var_664a4ac71ce6742f * time_elapsed_ms * 0.001;
  }

  if(curr_strength != strength_goal) {
    if(state == "UP") {
      var_a49f8182655d3a9f = curr_strength + var_7a483ea4e0949c3b;

      if(var_a49f8182655d3a9f > var_9a939fa2b14a8b53 * var_82efd8cd6c2fcdf) {
        var_a49f8182655d3a9f = var_5c9acf3cba4626b5;
      }
    } else {
      var_a49f8182655d3a9f = curr_strength - var_7a483ea4e0949c3b;

      if(var_a49f8182655d3a9f < 0) {
        var_a49f8182655d3a9f = 0;
      }
    }

    utility::noself_func("setsaveddvar", dvar_name, var_a49f8182655d3a9f);
    is_done = 0;
  } else {
    var_a49f8182655d3a9f = curr_strength;
    is_done = 1;
  }

  if(var_9a939fa2b14a8b53 > 0) {
    dvar_short = "<dev string:x40d>";

    if(dvar_name == @ "r_mbradialoverridedistortion") {
      dvar_short = "<dev string:x411>";
    }

    if(dvar_name == @ "r_mbradialoverrideradius") {
      dvar_short = "<dev string:x415>";
    }

    level.var_e641e4bef63eb40a = dvar_short + "<dev string:x419>" + var_a49f8182655d3a9f + "<dev string:x40b>" + var_5c9acf3cba4626b5 + "<dev string:x402>" + level.var_e641e4bef63eb40a;
  }

  return is_done;
}

function function_c3d5f270f5681f8d(ent, time, target) {
  ent notify(#"hash_1e7902b31a797b96");
  ent endon(#"hash_1e7902b31a797b96");
  ent endon(#"death");
  startorigin = ent.origin;
  t = 0;

  while(t < time) {
    ent.origin = vectorlerp(startorigin, target, t / time);
    t += 0.05;
    wait 0.05;
  }

  ent.origin = target;
}

function function_8e7dee8802357c7b() {
  while(true) {
    self waittill(#"trigger");
    vals = strtok(self.script_parameters, " ");
    targettime = float(vals[0]);
    targetdistance = float(vals[1]);
    thread sunshadowscale_lerp(targettime, targetdistance);
    waitframe();

    while(level.player istouching(self)) {
      wait 0.05;
    }
  }
}

function function_5a431c17b2205ce5(var_8056e1171d618dd6, var_885ebbff219f92d5, var_896499698acbdeca, spotdistcull, var_3729678dbe7bc958, endflag, var_9ac733ed13c2ec87) {
  level endon(endflag);
  var_31f5132eb07d294d = var_885ebbff219f92d5;
  var_31caf3d7585cc0ba = [];

  if(isDefined(var_9ac733ed13c2ec87)) {
    var_31caf3d7585cc0ba[0] = (1, 0, 0);
    var_31caf3d7585cc0ba[1] = (0, 1, 0);
    var_31caf3d7585cc0ba[2] = (0, 0, 1);
    var_31caf3d7585cc0ba[3] = (1, 0, 1);
    var_31caf3d7585cc0ba[4] = (0, 1, 1);
    var_31caf3d7585cc0ba[5] = (1, 1, 0);
    var_31caf3d7585cc0ba[6] = (1, 1, 1);
    var_31caf3d7585cc0ba[7] = (0, 0.5, 0.5);
  }

  if(isDefined(var_885ebbff219f92d5)) {
    utility::noself_func("setsaveddvar", @ "sm_spotupdatelimit", var_31f5132eb07d294d);
  }

  if(isDefined(spotdistcull)) {
    utility::noself_func("setsaveddvar", @ "sm_spotdistcull", spotdistcull);
  }

  lights = getEntArray(var_8056e1171d618dd6, #script_noteworthy);
  permanent_lights = [];

  if(isDefined(var_3729678dbe7bc958)) {
    permanent_lights = getEntArray(var_3729678dbe7bc958, #script_noteworthy);
  }

  while(!isDefined(level.player)) {
    wait 0.2;
  }

  angles = level.player getplayerangles();
  forward = anglesToForward(angles);
  player_eye_pos = level.player.origin + (0, 0, 48);
  trace_result = trace::ray_trace(player_eye_pos, player_eye_pos + forward * 30000);
  trace_result_position = trace_result["position"];
  sorted_lights = sortbydistance(lights, trace_result_position);

  while(true) {
    angles = level.player getplayerangles();
    forward = anglesToForward(angles);
    player_eye_pos = level.player.origin + (0, 0, 48);
    trace_result = trace::ray_trace(player_eye_pos, player_eye_pos + forward * 30000);
    trace_result_position = trace_result["position"];
    sorted_lights = sortbydistance(lights, trace_result_position);
    var_fb4140e1cc829c54 = [];
    index = 0;

    if(isDefined(var_3729678dbe7bc958)) {
      foreach(light in permanent_lights) {
        intensity = light getlightintensity();

        if(intensity < 0.1) {
          continue;
        }

        var_fb4140e1cc829c54[index] = light;
        index += 1;
      }
    }

    foreach(light in sorted_lights) {
      intensity = light getlightintensity();

      if(intensity < 0.1) {
        continue;
      }

      var_fb4140e1cc829c54[index] = light;
      index += 1;
    }

    for(i = 0; i < var_fb4140e1cc829c54.size; i++) {
      dist = distance(var_fb4140e1cc829c54[i].origin, level.player.origin);
      dot = vectordot(vectorNormalize(var_fb4140e1cc829c54[i].origin - level.player.origin), forward);

      if(dist < spotdistcull) {
        if(var_9ac733ed13c2ec87) {
          line(trace_result_position, var_fb4140e1cc829c54[i].origin, var_31caf3d7585cc0ba[i], 1, 0, 4);
        }
      }
    }

    if(var_fb4140e1cc829c54.size > var_31f5132eb07d294d) {
      for(i = var_31f5132eb07d294d; i < var_fb4140e1cc829c54.size; i++) {}
    }

    wait 0.4;
  }
}

function function_369128fe0bf1a67d() {
  level.var_db380596fbf9c028 = 0;
  waitframe();
}

function dazed_effect(intensity, time) {
  utility::noself_func("setsaveddvar", @ "r_mbenable", 1);

  if(!isDefined(time)) {
    time = 3;
  }

  if(intensity == 1) {
    level thread dazed_effect_low(time);
  }

  if(intensity == 2) {
    level thread dazed_effect_mid(time);
  }

  if(intensity == 3) {
    level thread dazed_effect_high(time);
  }
}

function dazed_effect_low(time) {
  utility::noself_func("setsaveddvar", @ "r_mbvelocityscale", 1);
  utility::noself_func("setsaveddvar", @ "r_mbvelocityscaleviewmodel", 3);
  utility::noself_func("setsaveddvar", @ "r_mbradialoverridestrength", 0.07);
  wait time;
  utility::noself_func("setsaveddvar", @ "r_mbvelocityscale", 0);
  utility::noself_func("setsaveddvar", @ "r_mbvelocityscaleviewmodel", 0);
  utility::noself_func("setsaveddvar", @ "r_mbradialoverridestrength", 0);
  wait 0.05;
  utility::noself_func("setsaveddvar", @ "r_mbenable", 0);
}

function dazed_effect_mid(time) {
  utility::noself_func("setsaveddvar", @ "r_mbvelocityscale", 2);
  utility::noself_func("setsaveddvar", @ "r_mbvelocityscaleviewmodel", 2);
  utility::noself_func("setsaveddvar", @ "r_mbradialoverridestrength", 0.05);
  wait 0.1;
  utility::noself_func("setsaveddvar", @ "r_mbvelocityscale", 1);
  utility::noself_func("setsaveddvar", @ "r_mbvelocityscaleviewmodel", 1);
  utility::noself_func("setsaveddvar", @ "r_mbradialoverridestrength", 0.007);
  wait time;
  utility::noself_func("setsaveddvar", @ "r_mbradialoverridestrength", 0);
  wait 0.05;
  utility::noself_func("setsaveddvar", @ "r_mbenable", 0);
}

function dazed_effect_high(time) {
  thread function_e1b43ac0d38a3561(0.007, 0.2);
  wait time;
  thread function_e1b43ac0d38a3561(0, 1);
}

function function_e1b43ac0d38a3561(end_value, duration) {
  start_value = getdvarfloat(@ "r_mbradialoverridestrength");
  t = 0;

  while(t <= duration) {
    time_fraction = t / duration;
    utility::noself_func("setsaveddvar", @ "r_mbradialoverridestrength", math::lerp(start_value, end_value, time_fraction));
    waitframe();
    t += 0.05;
  }

  if(end_value == 0) {
    utility::noself_func("setsaveddvar", @ "r_mbradialoverridestrength", 0);
  }
}

function lerp_dvar(dvar, end_value, duration) {
  start_value = getdvarfloat(dvar);
  level endon(#"hash_8c50e704c19d3915");
  t = 0.05;

  while(t <= duration + 0.0001) {
    time_fraction = t / duration;
    time_fraction = round(time_fraction, 0.0001);
    utility::noself_func("setsaveddvar", dvar, math::lerp(start_value, end_value, time_fraction));
    waitframe();
    t += 0.05;
  }
}

function function_3171dec1082a69a9() {
  function_18360974534b1f92("default", 1, 1, 4.5, 500, 500, 0.05, 0.5);
  function_18360974534b1f92("viewmodel_blur", 1, 1, 4.5, 500, 500, 0.05, 0.5);
  function_18360974534b1f92("close_none_viewmodel_blur", 1, 50, 4, 1000, 7000, 0.05, 0.5);
  function_18360974534b1f92("river", 1, 104, 9, 500, 500, 1.8, 0.5);
  function_18360974534b1f92("medium_none_viewmodel_blur", 1, 500, 10, 1000, 7000, 0.05, 0.5);
}

function function_18360974534b1f92(name, nstart, nend, nblur, fstart, fend, fblur, fbias) {
  if(!isDefined(level._light.dof_presets)) {
    level._light.dof_presets = [];
  }

  new_dof = [];
  new_dof["nearStart"] = nstart;
  new_dof["nearEnd"] = nend;
  new_dof["nearBlur"] = nblur;
  new_dof["farStart"] = fstart;
  new_dof["farEnd"] = fend;
  new_dof["farBlur"] = fblur;
  new_dof["bias"] = fbias;
  level._light.dof_presets[name] = new_dof;
}

function function_44355e3b3dedfa33(name) {
  if(isDefined(level._light.dof_presets[name])) {
    return level._light.dof_presets[name];
  }

  println("<dev string:x41b>" + name + "<dev string:x448>");
}

function function_13f4de0fdb6537d0(preset1, preset2, time) {
  assert(isDefined(preset1));
  assert(isDefined(preset2));
  assert(time >= 0);

  if(isDefined(level._light.dof_presets)) {
    dof1 = function_44355e3b3dedfa33(preset1);
    dof2 = function_44355e3b3dedfa33(preset2);

    if(isDefined(dof1) && isDefined(dof2)) {}
  }
}

function function_e1efe93441929f64() {
  function_ec28cf8df41a8329("default", 2, 8);
  function_ec28cf8df41a8329("viewmodel_blur", 10, 90);
  function_ec28cf8df41a8329("max", 2, 128);
}

function function_ec28cf8df41a8329(name, start, end) {
  if(!isDefined(level._light.var_2713048dc26971fd)) {
    level._light.var_2713048dc26971fd = [];
  }

  var_4d0741730d5df57["start"] = start;
  var_4d0741730d5df57["end"] = end;
  level.player.var_dae7cf3c11d6e0f9 = var_4d0741730d5df57["start"];
  level.player.var_23033428b0937de8 = var_4d0741730d5df57["end"];
  level._light.var_2713048dc26971fd[name] = var_4d0741730d5df57;
}

function function_515894dd03e56178(name) {
  if(isDefined(level._light.var_2713048dc26971fd[name])) {
    return level._light.var_2713048dc26971fd[name];
  }

  println("<dev string:x41b>" + name + "<dev string:x448>");
}

function function_cd05e40d90ac29e1(preset1, preset2, time) {
  assert(isDefined(preset1));
  assert(isDefined(preset2));
  assert(time >= 0);

  if(isDefined(level._light.var_2713048dc26971fd)) {
    start_viewmodel = function_515894dd03e56178(preset1);
    end_viewmodel = function_515894dd03e56178(preset2);

    if(isDefined(start_viewmodel) && isDefined(end_viewmodel)) {
      function_3ed40c9c1e33402e(start_viewmodel, end_viewmodel, time);
    }
  }
}

function function_3ed40c9c1e33402e(start_viewmodel, end_viewmodel, time) {
  if(time <= 0) {
    level.player.var_dae7cf3c11d6e0f9 = end_viewmodel["start"];
    level.player.var_23033428b0937de8 = end_viewmodel["end"];
  }
}

function lighting_target_dof(player, target, aperture, var_42cfe57be0f796a2, var_688d8b0f98f83b18, tag) {
  if(!isDefined(player)) {
    assertmsg("<dev string:x45b>");
    return;
  }

  if(!isDefined(aperture)) {
    assertmsg("<dev string:x49e>");
    return;
  }

  level notify(#"hash_cbf4bbb16d1198ab");
  level endon(#"hash_cbf4bbb16d1198ab");

  if(!isDefined(var_42cfe57be0f796a2)) {
    var_42cfe57be0f796a2 = 1;
  }

  if(!isDefined(var_688d8b0f98f83b18)) {
    var_688d8b0f98f83b18 = 1;
  }

  level thread lighting_target_dof_cleanup();
  waitframe();
  level.player enablephysicaldepthoffieldscripting();
  fstop = aperture;
  utility::flag_clear("flag_autofocus_on");

  while(true) {
    if(!isDefined(target)) {
      assertmsg("<dev string:x4e3>");
      return;
    }

    if(isDefined(tag) && target tagexists(tag)) {
      dof_dist = distance(level.player getEye(), target gettagorigin(tag));
    } else {
      dof_dist = distance(level.player getEye(), target.origin);
    }

    fstop = aperture;

    if(dof_dist < 60) {
      fstop += abs(60 - dof_dist) * 0.1;
    }

    level.player setphysicaldepthoffield(fstop, dof_dist, var_42cfe57be0f796a2, var_688d8b0f98f83b18);

    if(isDefined(level.var_4ff3acc140fd3c5e)) {
      if(isDefined(tag)) {
        print3d(target gettagorigin(tag), "<dev string:x535>", (1, 1, 1), 1, 1, 2);

        iprintln(dof_dist);
      } else {
        print3d(target.origin, "<dev string:x535>", (1, 1, 1), 1, 1, 2);

        iprintln(dof_dist);
      }
    }

    waitframe();
  }
}

function lighting_target_dof_cleanup() {
  level waittill(#"hash_cbf4bbb16d1198ab");
  utility::flag_set("flag_autofocus_on");
  level.player disablephysicaldepthoffieldscripting();
}

function function_a7340c12300ce76a(time, materials, fadein_, fadeout_, var_58e1779612180598, xpos, ypos, sort, var_87a166fb93ffbeef) {
  player = function_5cc64d022891c0c1();
  overlay = newclienthudelem(player);

  if(!isDefined(overlay)) {
    return;
  }

  assert(isDefined(time));
  overlay = newclienthudelem(level.player);
  overlay.x = 0;
  overlay.y = 0;
  overlay.splatter = 1;
  overlay.alignx = "left";
  overlay.aligny = "top";
  overlay.sort = 1;
  overlay.foreground = 0;
  overlay.horzalign = "fullscreen";
  overlay.vertalign = "fullscreen";
  overlay.alpha = var_58e1779612180598;
  overlay thread cleanup_overlay();

  if(isDefined(xpos)) {
    overlay.x = xpos;
  }

  if(isDefined(ypos)) {
    overlay.y = ypos;
  }

  if(isDefined(sort)) {
    overlay.sort = sort;
  }

  if(isarray(materials)) {
    foreach(material in materials) {
      assert(isstring(material));

      if(var_87a166fb93ffbeef) {
        overlay setshader(materials, 640, 480);
        continue;
      }

      overlay setshader(materials, 640, 480);
    }
  } else {
    assert(isstring(materials));

    if(var_87a166fb93ffbeef) {
      overlay setshader(materials, 640, 480);
    } else {
      overlay setshader(materials, 640, 480);
    }
  }

  if(time > 0) {
    overlay.alpha = 0;

    if(isDefined(fadein_)) {
      fadein = fadein_;
    } else {
      fadein = 1;
    }

    if(isDefined(fadeout_)) {
      fadeout = fadeout_;
    } else {
      fadeout = 1;
    }

    if(isDefined(var_58e1779612180598)) {
      max_alpha = clamp(var_58e1779612180598, 0, 1);
    } else {
      max_alpha = 1;
    }

    step_time = 0.05;

    if(fadein > 0) {
      current_alpha = 0;
      increment_alpha = max_alpha / fadein / step_time;
      assert(increment_alpha > 0, "<dev string:x537>");

      while(current_alpha < max_alpha) {
        overlay.alpha = current_alpha;
        current_alpha += increment_alpha;
        wait step_time;
      }
    }

    overlay.alpha = max_alpha;
    wait time - fadein + fadeout;

    if(fadeout > 0 && isDefined(overlay)) {
      current_alpha = max_alpha;
      decrement_alpha = max_alpha / fadeout / step_time;
      assert(decrement_alpha > 0, "<dev string:x55b>");

      while(current_alpha > 0) {
        overlay.alpha = current_alpha;
        current_alpha -= decrement_alpha;
        wait step_time;
      }
    }

    if(isDefined(overlay)) {
      overlay.alpha = 0;
      overlay destroy();
    }
  }

  if(isDefined(overlay)) {
    if(var_87a166fb93ffbeef) {
      overlay thread function_87a0f8163f7a658b();
    }

    level.overlay = overlay;
    return level.overlay;
  }
}

function function_5cc64d022891c0c1() {
  while(!isDefined(level.player)) {
    wait 0.05;
  }

  return level.player;
}

function function_87a0f8163f7a658b() {
  var_c4f6d2940d2fa0a5 = 60;
  var_431145480b158b2 = 2;
  var_65fce96beba60266 = 4;
  check_interval = 0.05;
  var_424b4352e9bc81d6 = 0.15;
  basey = self.y;
  angle = 0;
  currentscale = 0;

  while(isDefined(self) && isDefined(level.player) && self.alpha > 0) {
    vel = length(level.player getvelocity());

    if(vel > 10) {
      if(vel > 200) {
        freq = var_65fce96beba60266;
      } else {
        freq = var_431145480b158b2;
      }

      targetscale = clamp(vel / 300, 0, 1);
      currentscale += (targetscale - currentscale) * var_424b4352e9bc81d6;
      angle += freq * check_interval * 360;

      if(angle > 360) {
        angle -= 360;
      }

      offset = sin(angle * 0.0174533) * var_c4f6d2940d2fa0a5 * currentscale;
      self.y = basey + offset;
    } else {
      currentscale += (0 - currentscale) * var_424b4352e9bc81d6;

      if(currentscale > 0.01) {
        angle += 6.28318 * var_431145480b158b2 * check_interval;

        if(angle > 6.28318) {
          angle -= 6.28318;
        }

        offset = sin(angle) * var_c4f6d2940d2fa0a5 * currentscale;
        self.y = basey + offset;
      } else {
        self.y = basey;
        angle = 0;
      }
    }

    wait check_interval;
  }
}

function cleanup_overlay() {
  level waittill(#"hash_df48cbb22fefed9d");
  self destroy();
}

function function_db5e3fff4369cbdf() {}

function function_5e520fee0eb1c532() {
  overlay = newclienthudelem(level.player);
  overlay.x = 0;
  overlay.y = 0;
  overlay setshader("fullscreen_dirt_bottom", 640, 480);
  overlay setshader("fullscreen_dirt_bottom_b", 640, 480);
  overlay setshader("fullscreen_dirt_left", 640, 480);
  overlay setshader("fullscreen_dirt_right", 640, 480);
  overlay.splatter = 1;
  overlay.alignx = "left";
  overlay.aligny = "top";
  overlay.sort = 1;
  overlay.foreground = 0;
  overlay.horzalign = "fullscreen";
  overlay.vertalign = "fullscreen";
  overlay.alpha = 1;
  overlay fadeovertime(3);
  overlay.alpha = 0;
}

function bob_mask(hudelement) {
  self endon(#"hash_762db8e7669fc292");
  weapidletime = 0;
  previousangles = level.player getplayerangles();
  offsety = 0;
  offsetx = 0;
  addyoffset = hudelement.y;
  addxoffset = hudelement.x;
  frametime = 0.05;

  while(true) {
    if(isDefined(hudelement)) {
      angles = level.player getplayerangles();
      velocity = level.player getvelocity();
      zvelocity = velocity[2];
      velocity -= velocity * (0, 0, 1);
      speedxy = length(velocity);
      stance = level.player getstance();
      speedscale = clamp(speedxy, 0, 280) / 280;
      var_5422a6c64f0a1ce1 = 0.1 + speedscale * 0.25;
      var_af3aba194d8e6a5e = 0.1 + speedscale * 0.25;
      bobscale = 1;

      if(stance == "crouch") {
        bobscale = 0.75;
      }

      if(stance == "prone") {
        bobscale = 0.4;
      }

      if(stance == "stand") {
        bobscale = 1;
      }

      idlespeed = 5;
      adsspeed = 0.9;
      playerads = level.player playerads();
      bobspeed = idlespeed * (1 - playerads) + adsspeed * playerads;
      bobspeed *= 1 + speedscale * 2;
      var_e9d5f1eb2b1b5bdc = 5;
      var_b477308d4d1e9ee = var_e9d5f1eb2b1b5bdc * var_5422a6c64f0a1ce1 * bobscale;
      var_b477408d4d1ec21 = var_e9d5f1eb2b1b5bdc * var_af3aba194d8e6a5e * bobscale;
      weapidletime += frametime * 1000 * bobspeed;
      var_fe6367e851478950 = 57.2958;
      verticalbob = sin(weapidletime * 0.001 * var_fe6367e851478950);
      horizontalbob = sin(weapidletime * 0.0007 * var_fe6367e851478950);
      anglediffyaw = angleclamp180(angles[1] - previousangles[1]);
      anglediffyaw = clamp(anglediffyaw, -10, 10);
      offsetxtarget = anglediffyaw / 10 * var_e9d5f1eb2b1b5bdc * (1 - var_5422a6c64f0a1ce1);
      offsetxchange = offsetxtarget - offsetx;
      offsetx += clamp(offsetxchange, -1, 1);
      offsetytarget = clamp(zvelocity, -200, 200) / 200 * var_e9d5f1eb2b1b5bdc * (1 - var_af3aba194d8e6a5e);
      offsetychange = offsetytarget - offsety;
      offsety += clamp(offsetychange, -0.6, 0.6);
      hudelement moveovertime(0.05);
      hudelement.x = addxoffset + clamp(verticalbob * var_b477308d4d1e9ee + offsetx - var_e9d5f1eb2b1b5bdc, 0 - 2 * var_e9d5f1eb2b1b5bdc, 0);
      hudelement.y = addyoffset + clamp(horizontalbob * var_b477408d4d1ec21 + offsety - var_e9d5f1eb2b1b5bdc, 0 - 2 * var_e9d5f1eb2b1b5bdc, 0);
      previousangles = angles;
    }

    wait frametime;
  }
}

function function_d78bbc669ac4dc6f(bfadein, fadeouttime, fadeintime, darktime) {
  assert(isPlayer(self));

  if(!isDefined(bfadein)) {
    bfadein = 1;
  }

  if(!isDefined(fadeouttime)) {
    fadeouttime = 0;
  }

  if(!isDefined(fadeintime)) {
    fadeintime = 1;
  }

  if(!isDefined(darktime)) {
    darktime = 0.25;
  }

  if(bfadein) {
    hud_util::fade_out(fadeouttime);
  }

  self.var_7b8537d1e6299941 = newclienthudelem(self);
  self.var_7b8537d1e6299941.x = 0;
  self.var_7b8537d1e6299941.y = 0;
  self.var_7b8537d1e6299941.horzalign = "fullscreen";
  self.var_7b8537d1e6299941.vertalign = "fullscreen";
  self.var_7b8537d1e6299941.foreground = 0;
  self.var_7b8537d1e6299941.sort = -1;
  self.var_7b8537d1e6299941 setshader("gasmask_overlay_delta2_top", 650, 138);
  self.var_7b8537d1e6299941.alpha = 1;
  self.var_cf93329d2d7c7150 = newclienthudelem(self);
  self.var_cf93329d2d7c7150.x = 0;
  self.var_cf93329d2d7c7150.y = 352;
  self.var_cf93329d2d7c7150.horzalign = "fullscreen";
  self.var_cf93329d2d7c7150.vertalign = "fullscreen";
  self.var_cf93329d2d7c7150.foreground = 0;
  self.var_cf93329d2d7c7150.sort = -1;
  self.var_cf93329d2d7c7150 setshader("gasmask_overlay_delta2_bottom", 650, 138);
  self.var_cf93329d2d7c7150.alpha = 1;
  level.player utility::delaythread(1, &gasmask_breathing);
  thread bob_mask(self.var_7b8537d1e6299941);
  thread bob_mask(self.var_cf93329d2d7c7150);

  if(bfadein) {
    wait darktime;
    hud_util::fade_in(fadeintime);
  }
}

function function_7563cae8bdc97c4b() {
  assert(isPlayer(self));
  hud_util::fade_out(0.25);
  self notify(#"hash_762db8e7669fc292");

  if(isDefined(self.var_7b8537d1e6299941)) {
    self.var_7b8537d1e6299941 destroy();
    self.var_7b8537d1e6299941 = undefined;
  }

  if(isDefined(self.var_cf93329d2d7c7150)) {
    self.var_cf93329d2d7c7150 destroy();
    self.var_cf93329d2d7c7150 = undefined;
  }

  level.player notify(#"hash_7438c5b6fd9a90c8");
  wait 0.25;
  hud_util::fade_in(1.5);
}

function gasmask_breathing() {
  delay = 1;
  self endon(#"hash_7438c5b6fd9a90c8");

  while(true) {
    wait delay;
  }
}

function function_8cae23740cdf4c1() {
  self.gasmask = spawn("script_model", (0, 0, 0));
  self.gasmask setModel("prop_sas_gasmask");
  self.gasmask linkTo(self, "tag_eye", (-4, 0, 2), (120, 0, 0));
}

function function_d468bc218605dc3d() {
  if(isDefined(self.gasmask)) {
    self.gasmask delete();
  }
}

function sunshadowscale_lerp(time, targetsample) {
  utility::noself_func("setsaveddvar", @ "sm_sunmoving", 1);
  currframe = 0;
  numframes = time * 20;
  numframes_less = numframes - 1;
  currsample = getdvarfloat(@ "sm_sunsamplesizenear");

  while(currframe < numframes) {
    var_5999a2f47d8ce6f9 = (targetsample - currsample) * currframe / numframes_less;
    var_5999a2f47d8ce6f9 += currsample;
    utility::noself_func("setsaveddvar", @ "sm_sunsamplesizenear", var_5999a2f47d8ce6f9);
    currframe++;
    waitframe();
  }

  utility::noself_func("setsaveddvar", @ "sm_sunmoving", 0);
}

function function_5ce0748a8bf40392(onoff, min_intensity, max_intensity, min_delay, max_delay, var_166a3a0be7bf4848, var_50cc5b3fb2587bf6, var_ebb5a4dd27af9458, var_ebb5a7dd27af9af1, var_ebb5a6dd27af98be, var_ebb5a9dd27af9f57) {
  if(isDefined(var_50cc5b3fb2587bf6)) {
    wait var_50cc5b3fb2587bf6;
  }

  if(!utility::flag_exist("sky_flare_off")) {
    utility::flag_init("sky_flare_off");
    utility::flag_init("sky_flare_flicker");
  }

  if(!utility::flag_exist("flare_off")) {
    utility::flag_init("flare_off");
  }

  level.var_91c5a9cc2b6aa8 = 0;
  setsaveddvar(@ "sm_suncascadesizemultiplier2", 1);
  wait 0.05;

  if(onoff == 1) {
    utility::flag_clear("sky_flare_off");
  } else {
    utility::flag_set("sky_flare_off");
  }

  wait 0.1;
  setsaveddvar(@ "sm_sunsamplesizenear", 0.4);
  setsaveddvar(@ "sm_sundistantshadows", 1);
  setsaveddvar(@ "sm_sunmoving", 1);
  var_32f5e7cd8b5e8508 = getsuncolorandintensity();
  thread function_618e594176cb809a(var_32f5e7cd8b5e8508, [var_166a3a0be7bf4848[0], var_166a3a0be7bf4848[1], var_166a3a0be7bf4848[2], max_intensity], 0.5);
  var_8bf92b1654368496 = 0.5;
  thread function_9f587a1d71b4ac55(min_intensity, max_intensity, min_delay, max_delay, var_8bf92b1654368496);
  utility::flag_set("sky_flare_flicker");
  wait 0.05;

  if(isplatformxb4() || isplatformps5() || isplatformpc()) {
    setsaveddvar(@ "hash_6e3f8cef6be16b33", 0);
    setsaveddvar(@ "hash_1ea8544d78048529", 1);
  }

  if(!utility::flag("sky_flare_off")) {
    lerpsunangles(var_ebb5a4dd27af9458, var_ebb5a7dd27af9af1, 10);
  }

  for(i = 0; !utility::flag("sky_flare_off") && i < 10; i++) {
    wait 1;
  }

  wait 0.05;

  if(!utility::flag("sky_flare_off")) {
    lerpsunangles(var_ebb5a7dd27af9af1, var_ebb5a6dd27af98be, 20);
  }

  for(i = 0; !utility::flag("sky_flare_off") && i < 20; i++) {
    wait 1;
  }

  wait 0.05;

  if(!utility::flag("sky_flare_off")) {
    lerpsunangles(var_ebb5a6dd27af98be, var_ebb5a9dd27af9f57, 5);
  }

  for(i = 0; !utility::flag("sky_flare_off") && i < 5; i++) {
    wait 1;
  }

  thread function_ff2d516a50cd5f4a(var_166a3a0be7bf4848, var_32f5e7cd8b5e8508, max_intensity);
  utility::flag_set("sky_flare_off");
  utility::flag_clear("sky_flare_flicker");
}

function function_9f587a1d71b4ac55(min_intensity, max_intensity, min_delay, max_delay, var_8bf92b1654368496) {
  if(isDefined(var_8bf92b1654368496)) {
    wait var_8bf92b1654368496;
  }

  for(old_intensity = max_intensity;; old_intensity = intensity) {
    utility::flag_wait("sky_flare_flicker");
    intensity = randomfloatrange(min_intensity, max_intensity);
    timer = clamp(randomfloatrange(min_delay, max_delay), 0.5, 2);

    for(i = 0; i < timer; i++) {
      new_intensity = intensity * i / timer + old_intensity * (timer - i) / timer;
      setsuncolorandintensity(new_intensity);
      wait 0.05;
    }
  }
}

function function_ff2d516a50cd5f4a(var_166a3a0be7bf4848, var_32f5e7cd8b5e8508, max_intensity) {
  if(level.var_91c5a9cc2b6aa8 == 0) {
    level.var_91c5a9cc2b6aa8++;
    iprintln("5 second fade");
    var_41a5da53961a7b84 = getsuncolorandintensity();
    wait 0.1;
    thread function_618e594176cb809a([var_166a3a0be7bf4848[0], var_166a3a0be7bf4848[1], var_166a3a0be7bf4848[2], max_intensity], var_32f5e7cd8b5e8508, 5);
    lerpsunangles(getsunangles(), (-48, 4, 0), 5);
    wait 5.05;
    setsaveddvar(@ "sm_sunsamplesizenear", 0.45);
    setsaveddvar(@ "sm_sundistantshadows", 0);
    setsaveddvar(@ "sm_spotdistcull", 750);

    if(isplatformxb4() || isplatformps5() || isplatformpc()) {
      setsaveddvar(@ "sm_spotupdatelimit", 8);
    }

    wait 0.05;

    if(isplatformxb4() || isplatformps5() || isplatformpc()) {
      setsaveddvar(@ "hash_6e3f8cef6be16b33", 1);
      setsaveddvar(@ "hash_1ea8544d78048529", 0);
    }

    level.var_91c5a9cc2b6aa8--;
    utility::flag_set("sky_flare_off");
    utility::flag_clear("sky_flare_flicker");
    utility::flag_set("flare_off");
    wait 0.5;
    setsaveddvar(@ "sm_sunmoving", 0);
    level.var_91c5a9cc2b6aa8 = 0;
    level.var_cfc25b90d262ffe0 = 1;
  }
}

function function_5c6646f1e40d2984() {
  utility::flag_set("sky_flare_off");
  utility::flag_clear("sky_flare_flicker");
}

function function_618e594176cb809a(startsunlight, endsunlight, ftime) {
  ftime = int(ftime * 20);
  increment = [];

  for(i = 0; i < 4; i++) {
    increment[i] = (startsunlight[i] - endsunlight[i]) / ftime;
  }

  newsunlight = [];

  for(i = 0; i < ftime; i++) {
    wait 0.05;

    for(j = 0; j < 4; j++) {
      newsunlight[j] = startsunlight[j] - increment[j] * i;
    }

    setsuncolorandintensity(newsunlight[0], newsunlight[1], newsunlight[2], newsunlight[3]);
  }

  setsuncolorandintensity(endsunlight[0], endsunlight[1], endsunlight[2], endsunlight[3]);
}

function function_56de64a5b412cce9(time, target_value) {
  level notify(#"hash_3e74de1445d80a30");
  level endon(#"hash_3e74de1445d80a30");
  old_value = getdvarfloat(@ "r_volumetricdepth");

  if(!isDefined(old_value) || target_value == old_value) {
    return;
  }

  start_time_ms = gettime();
  end_time_ms = gettime() + time * 1000;
  time_ms = time * 1000;

  while(gettime() <= end_time_ms) {
    time_percentage = 1 - (end_time_ms - gettime()) / time_ms;
    var_e9d95fbb3fbad0d8 = math::lerp(old_value, target_value, time_percentage);
    utility::noself_func("setsaveddvar", @ "r_volumetricdepth", var_e9d95fbb3fbad0d8);
    waitframe();
  }

  utility::noself_func("setsaveddvar", @ "r_volumetricdepth", target_value);
}

function function_106f7a793737d76() {
  utility::flag_init("enable_grass_dof");
  utility::flag_init("enable_grass_dof_crouch");
  utility::flag_init("enable_grass_dof_prone");
  utility::flag_wait("player_spawned_with_loadout");
  thread function_c72a85058d5af2e5();
  thread function_20f62f84bfc93602();
}

function function_c72a85058d5af2e5() {
  level.grass_dof_trigger_count = 0;
  var_ee9560814cb7ee06 = getEntArray("DOF_GRASS_ON", #targetname);

  foreach(grass_dof_trigger in var_ee9560814cb7ee06) {
    grass_dof_trigger thread function_4403d72534e61198();
  }

  while(true) {
    level waittill(#"hash_c21abe963e494ba0");
    waittillframeend();

    if(level.grass_dof_trigger_count > 0) {
      utility::flag_set("enable_grass_dof");
      continue;
    }

    utility::flag_clear("enable_grass_dof");
  }
}

function function_4403d72534e61198() {
  while(true) {
    self waittill(#"trigger", player);

    if(!isPlayer(player)) {
      continue;
    }

    if(player enable_grass_dof_condition()) {
      level.grass_dof_trigger_count++;
      level notify(#"hash_c21abe963e494ba0");

      while(player istouching(self) && player enable_grass_dof_condition()) {
        wait 0.1;
      }

      level.grass_dof_trigger_count--;
      level notify(#"hash_c21abe963e494ba0");
    }
  }
}

function enable_grass_dof_condition() {
  stance = self getstance();

  if(stance != "stand") {
    if(stance == "crouch") {
      utility::flag_set("enable_grass_dof_crouch");
      utility::flag_clear("enable_grass_dof_prone");
    } else if(stance == "prone") {
      utility::flag_set("enable_grass_dof_prone");
      utility::flag_clear("enable_grass_dof_crouch");
    }

    return true;
  }

  return false;
}

function function_20f62f84bfc93602() {
  wait 0.05;

  while(true) {
    utility::flag_wait("enable_grass_dof");

    while(utility::flag("enable_grass_dof") && utility::flag("equipment_interact") == 0) {
      level.player enablephysicaldepthoffieldscripting();

      if(utility::flag("enable_grass_dof_crouch") == 1 && utility::flag("equipment_interact") == 0) {
        level.player setphysicaldepthoffield(2, 400);
        level.player setphysicalviewmodeldepthoffield(1, 25);
        wait 0.1;
      }

      if(utility::flag("enable_grass_dof_prone") == 1 && utility::flag("equipment_interact") == 0) {
        level.player setphysicaldepthoffield(0.25, 800);
        level.player setphysicalviewmodeldepthoffield(0.5, 25);
        wait 0.1;
      }

      wait 0.1;
    }

    if(utility::flag("enable_grass_dof") && utility::flag("equipment_interact") == 1) {
      while(utility::flag("enable_grass_dof") && utility::flag("equipment_interact") == 1) {
        level.player enablephysicaldepthoffieldscripting();

        if(utility::flag("enable_grass_dof_crouch") == 1 && utility::flag("equipment_interact") == 1) {
          level.player setphysicaldepthoffield(2, 400);
          wait 0.1;
        }

        if(utility::flag("enable_grass_dof_prone") == 1 && utility::flag("equipment_interact") == 1) {
          level.player setphysicaldepthoffield(0.25, 800);
          wait 0.1;
        }

        level.player setphysicalviewmodeldepthoffield(30, 20);
        wait 0.1;
      }
    }

    level.player setphysicalviewmodeldepthoffield(30, 20);
    level.player disablephysicaldepthoffieldscripting();
    wait 0.1;
  }
}

function function_18463233a10eebf0() {
  hwconfiguratoraddasset(%"hw_cine_lastgen");
}

function function_716fed8b33f8726a() {
  hwconfiguratorremoveasset(%"hw_cine_lastgen");
}

function function_de6758dd83b822c9(duration, end_value) {
  self notify(#"hash_fd4fb154ea4ddfc9");
  self endon(#"hash_fd4fb154ea4ddfc9");
  self endon(#"death");
  start_value = self getlightfovouter();
  wait 0.05;
  t = 0.05;

  while(t <= duration) {
    self setlightfovrange(math::lerp(start_value, end_value, t / duration));
    wait 0.05;
    t += 0.05;
  }

  self setlightfovrange(end_value);
}

function lerplightradius(duration, end_value) {
  self notify(#"hash_fe58300f418979e8");
  self endon(#"hash_fe58300f418979e8");
  self endon(#"death");
  start_value = self getlightradius();
  wait 0.05;
  t = 0.05;

  while(t <= duration) {
    self setlightradius(math::lerp(start_value, end_value, t / duration));
    wait 0.05;
    t += 0.05;
  }

  self setlightradius(end_value);
}

function function_41f369b6b08bf95c(time, endsunintensity) {
  startsunintensity = getsuncolorandintensity();
  t = 0;

  while(t < time) {
    new_sunintensity = startsunintensity[3] + (endsunintensity - startsunintensity[3]) * t / time;
    t += 0.05;
    setsuncolorandintensity(new_sunintensity);
    wait 0.05;
  }

  setsuncolorandintensity(endsunintensity);
}

function function_5c214bd22bd73c2e(time, endsuncolor) {
  startsuncolor = getsuncolorandintensity();
  start_intensity = startsuncolor[3];
  t = 0;

  while(t < time) {
    new_suncolor = [startsuncolor[0] + (endsuncolor[0] - startsuncolor[0]) * t / time, startsuncolor[1] + (endsuncolor[1] - startsuncolor[1]) * t / time, startsuncolor[2] + (endsuncolor[2] - startsuncolor[2]) * t / time];
    t += 0.05;
    setsuncolorandintensity(new_suncolor[0], new_suncolor[1], new_suncolor[2]);
    wait 0.05;
  }

  setsuncolorandintensity(endsuncolor[0], endsuncolor[1], endsuncolor[2]);
}

function function_f34c1f337891832c(timeleft) {
  level.accelerationfactor = 1;
  finalacceleration = 0.03;
  stepsize = (level.accelerationfactor - finalacceleration) / timeleft * 20;

  while(level.accelerationfactor > finalacceleration) {
    level.accelerationfactor -= stepsize;

    if(level.accelerationfactor < finalacceleration) {
      level.accelerationfactor = finalacceleration;
    }

    wait 0.05;
    timeleft -= 0.05;
  }
}

function private function_f0ca62c2263b30cf() {
  setdvarifuninitialized(@ "hash_49acd06fabbd1dd3", 0);

  if(getdvarint(@ "hash_49acd06fabbd1dd3") == 1) {
    reference_triggers = getEntArray("<dev string:x57f>", #classname);

    foreach(trigger in reference_triggers) {
      thread function_71be7ae1354f2d62(trigger);
    }
  }
}

function private function_71be7ae1354f2d62(trigger) {
  delete_trigger = 1;

  delete_trigger = 0;

  if(!isDefined(trigger.script_noteworthy)) {
    return;
  }

  settings = function_12247a14b44bd68a(trigger.script_parameters);

  while(true) {
    trigger waittill(#"trigger", other);

    if(!isalive(other) || !isPlayer(other)) {
      continue;
    }

    setrefimage(trigger.script_noteworthy);

    if(utility::issp()) {
      setsaveddvar(@ "hash_ac4e80946d58eaf", settings["<dev string:x5a0>"]);
      setsaveddvar(@ "hash_28b6983a06668e89", "<dev string:x5a9>");
    } else {
      setDvar(@ "hash_ac4e80946d58eaf", settings["<dev string:x5a0>"]);
      setDvar(@ "hash_28b6983a06668e89", "<dev string:x5a9>");
    }

    while(other istouching(trigger)) {
      wait 0.1;
    }

    if(utility::issp()) {
      setsaveddvar(@ "hash_28b6983a06668e89", "<dev string:x5ab>");
      continue;
    }

    setDvar(@ "hash_28b6983a06668e89", "<dev string:x5ab>");
  }

  if(delete_trigger) {
    trigger delete();
  }
}

function private function_12247a14b44bd68a(param_string) {
  setting = [];
  bound = "<dev string:x5ad>";
  stop_adj = "<dev string:x5ab>";

  if(!isDefined(param_string) || param_string == "<dev string:x3f4>") {
    setting["<dev string:x5a0>"] = stop_adj;
    setting["<dev string:x5b7>"] = bound;
    return setting;
  }

  string_tokens = strtok(param_string, "<dev string:x5bd>");

  if(string_tokens.size == 1) {
    bound = string_tokens[0];
  } else if(string_tokens.size == 2) {
    bound = string_tokens[0];
    stop_adj = string_tokens[1];
  }

  setting["<dev string:x5a0>"] = stop_adj;
  setting["<dev string:x5b7>"] = bound;
  return setting;
}

function function_615fa9b6a20ae1f4(var_77c0038ca14d55ab, var_33d776c0ac00c210, var_9abc040ae62a6dc7, overrides) {
  explosions(var_77c0038ca14d55ab, var_33d776c0ac00c210, var_9abc040ae62a6dc7, overrides);
}

function explosions(var_77c0038ca14d55ab, var_33d776c0ac00c210, var_9abc040ae62a6dc7, overrides) {
  if(!isDefined(level.var_4ef948ecac046df4)) {
    level.var_4ef948ecac046df4 = spawnStruct();
  }

  function_e39b05585f7574a6();
  wait 0.05;
  function_2e53a7448b96614();
  level.var_4ef948ecac046df4.settings = function_966f4a18e362de7d(var_77c0038ca14d55ab, var_33d776c0ac00c210, var_9abc040ae62a6dc7, overrides);
  println("<dev string:x5bf>" + var_77c0038ca14d55ab);
  level.var_4ef948ecac046df4.var_ca7de59aad420106 = 0;
  level.var_4ef948ecac046df4.active = 1;
  level.var_4ef948ecac046df4.looping = 1;
  level.var_4ef948ecac046df4.var_e67dbab702419f75 = 0;
  level.var_4ef948ecac046df4.var_77e4267111d73192 = 0;
  level.var_4ef948ecac046df4.token = randomint(1073741823);
  thread function_133af968973d383f(level.var_4ef948ecac046df4.token);
  thread function_29dfab2e7cec5359(level.var_4ef948ecac046df4.token);
}

function function_5737ca5aee1d4841() {
  if(isDefined(level.var_4ef948ecac046df4)) {
    level.var_4ef948ecac046df4.var_ca7de59aad420106 = 1;
    level notify(#"hash_7276b3ad2264459b");
    level.var_4ef948ecac046df4.active = 0;
    level.var_4ef948ecac046df4.looping = 0;
    level.var_4ef948ecac046df4.var_e67dbab702419f75 = 1;
  }
}

function function_5c37bbc522578726(var_e430077008c78fdc) {
  if(!isDefined(level.var_4ef948ecac046df4)) {
    return;
  }

  req = spawnStruct();
  req.when = gettime();
  req.over = var_e430077008c78fdc;
  level notify(#"hash_a54993727165465e", req);
}

function function_93fb0de1f3d81787(var_181334e05ae92d42, var_e430077008c78fdc) {
  if(!isDefined(var_181334e05ae92d42)) {
    return;
  }

  var_9a3a74d9516b967e = gettime();

  for(i = 0; i < var_181334e05ae92d42.size; i++) {
    target = var_9a3a74d9516b967e + var_181334e05ae92d42[i] * 1000;

    while(gettime() < target) {
      waitframe();
    }

    function_5c37bbc522578726(var_e430077008c78fdc);
  }
}

function function_152cac85b5a5c7e9(dpitch, var_93f7e1e866d46c30) {
  if(!isDefined(level.var_4ef948ecac046df4)) {
    return;
  }

  level.var_4ef948ecac046df4.var_23b91e1571d4b610 = dpitch;
  level.var_4ef948ecac046df4.var_1c4ba325d3ea1070 = var_93f7e1e866d46c30;
}

function function_dfc4f8458f90f62e() {
  if(!isDefined(level.var_4ef948ecac046df4)) {
    return;
  }

  level.var_4ef948ecac046df4.var_23b91e1571d4b610 = 0;
  level.var_4ef948ecac046df4.var_1c4ba325d3ea1070 = 0;
}

function function_e39b05585f7574a6() {
  if(!isDefined(level.var_4ef948ecac046df4)) {
    level.var_4ef948ecac046df4 = spawnStruct();
  }

  if(!level.var_4ef948ecac046df4.var_bec32022dc09360c) {
    if(isDefined(level.var_b7b2880892025632) && isDefined(level.var_b73be4064bd5558)) {
      level.var_4ef948ecac046df4.var_7a3aa2882ec27409 = level.var_b7b2880892025632;
      var_6226e867348f7f8b = level.var_b73be4064bd5558;
      InvalidOpCode(0x59, var_6226e867348f7f8b[0], var_6226e867348f7f8b[1], var_6226e867348f7f8b[2], var_6226e867348f7f8b[3]);
    }

    ci = getsuncolorandintensity();
    InvalidOpCode(0x59, ci[0], ci[1], ci[2], ci[3]);
  }
}

function function_2e53a7448b96614() {
  if(isDefined(level.var_4ef948ecac046df4) && level.var_4ef948ecac046df4.var_bec32022dc09360c) {
    ci = level.var_4ef948ecac046df4.var_798957ac1ee8996e;
    dir = level.var_4ef948ecac046df4.var_7a3aa2882ec27409;
    setsuncolorandintensity(ci[0], ci[1], ci[2], ci[3]);
    setsundirection(dir);
  }
}

function function_966f4a18e362de7d(var_f09605e3a96e4d91, var_20e4b9d24f0a8ac3, var_891307f2ac01505c, overrides) {
  defaults = spawnStruct();

  if(!isDefined(level.var_4ef948ecac046df4.var_23b91e1571d4b610)) {
    level.var_4ef948ecac046df4.var_23b91e1571d4b610 = 0;
  }

  if(!isDefined(level.var_4ef948ecac046df4.var_1c4ba325d3ea1070)) {
    level.var_4ef948ecac046df4.var_1c4ba325d3ea1070 = 0;
  }

  defaults.var_708e73967a622879 = 1;
  defaults.var_706b85967a3c0857 = 4;
  defaults.var_d85290a99d1d00fd = 8000;
  defaults.var_d86492a99d3142bf = 500;
  defaults.var_5c4e0c6b9308d3f3 = 16000;
  defaults.var_5c5f2a6b931b2049 = 1000;
  defaults.var_2db29528a6c1dced = 1.5;
  defaults.var_2dc39728a6d3ebaf = 0.1;
  defaults.var_b980b7fe2d6fec7b = 3;
  defaults.var_b99295fe2d83df11 = 0.3;
  defaults.var_13dd2072161496ac = 0.8;
  defaults.var_13ef46721629279a = 0.08;
  defaults.var_aac464c4ae20a23 = 0.8;
  defaults.var_abe244c4af5fcb9 = 0.12;
  defaults.var_9ba56192d374251b = 0.0005;
  defaults.var_9bb63f92d385e4b1 = 0.008;
  defaults.var_5579bec2a318210d = 0.02;
  defaults.var_558bc0c2a32c62cf = 0.35;
  defaults.pitch_min = -30;
  defaults.pitch_max = -25;
  defaults.var_8ef7b8777e6cbb2f = 179;
  defaults.var_8ed4a6777e464be1 = 181;
  defaults.var_cb97d832cbfda541 = (1, 0.85, 0.7);
  defaults.var_cb97d532cbfd9ea8 = (1, 0.7, 0.54);
  defaults.var_637b9d49a3884d18 = 0.5;
  defaults.var_9016292e320056f9 = 0.02;

  if(isDefined(overrides)) {
    if(isDefined(overrides.var_708e73967a622879)) {
      defaults.var_708e73967a622879 = overrides.var_708e73967a622879;
    }

    if(isDefined(overrides.var_706b85967a3c0857)) {
      defaults.var_706b85967a3c0857 = overrides.var_706b85967a3c0857;
    }

    if(isDefined(overrides.var_d85290a99d1d00fd)) {
      defaults.var_d85290a99d1d00fd = overrides.var_d85290a99d1d00fd;
    }

    if(isDefined(overrides.var_d86492a99d3142bf)) {
      defaults.var_d86492a99d3142bf = overrides.var_d86492a99d3142bf;
    }

    if(isDefined(overrides.var_5c4e0c6b9308d3f3)) {
      defaults.var_5c4e0c6b9308d3f3 = overrides.var_5c4e0c6b9308d3f3;
    }

    if(isDefined(overrides.var_5c5f2a6b931b2049)) {
      defaults.var_5c5f2a6b931b2049 = overrides.var_5c5f2a6b931b2049;
    }

    if(isDefined(overrides.var_2db29528a6c1dced)) {
      defaults.var_2db29528a6c1dced = overrides.var_2db29528a6c1dced;
    }

    if(isDefined(overrides.var_2dc39728a6d3ebaf)) {
      defaults.var_2dc39728a6d3ebaf = overrides.var_2dc39728a6d3ebaf;
    }

    if(isDefined(overrides.var_b980b7fe2d6fec7b)) {
      defaults.var_b980b7fe2d6fec7b = overrides.var_b980b7fe2d6fec7b;
    }

    if(isDefined(overrides.var_b99295fe2d83df11)) {
      defaults.var_b99295fe2d83df11 = overrides.var_b99295fe2d83df11;
    }

    if(isDefined(overrides.var_13dd2072161496ac)) {
      defaults.var_13dd2072161496ac = overrides.var_13dd2072161496ac;
    }

    if(isDefined(overrides.var_13ef46721629279a)) {
      defaults.var_13ef46721629279a = overrides.var_13ef46721629279a;
    }

    if(isDefined(overrides.var_aac464c4ae20a23)) {
      defaults.var_aac464c4ae20a23 = overrides.var_aac464c4ae20a23;
    }

    if(isDefined(overrides.var_abe244c4af5fcb9)) {
      defaults.var_abe244c4af5fcb9 = overrides.var_abe244c4af5fcb9;
    }

    if(isDefined(overrides.var_9ba56192d374251b)) {
      defaults.var_9ba56192d374251b = overrides.var_9ba56192d374251b;
    }

    if(isDefined(overrides.var_9bb63f92d385e4b1)) {
      defaults.var_9bb63f92d385e4b1 = overrides.var_9bb63f92d385e4b1;
    }

    if(isDefined(overrides.var_5579bec2a318210d)) {
      defaults.var_5579bec2a318210d = overrides.var_5579bec2a318210d;
    }

    if(isDefined(overrides.var_558bc0c2a32c62cf)) {
      defaults.var_558bc0c2a32c62cf = overrides.var_558bc0c2a32c62cf;
    }

    if(isDefined(overrides.pitch_min)) {
      defaults.pitch_min = overrides.pitch_min;
    }

    if(isDefined(overrides.pitch_max)) {
      defaults.pitch_max = overrides.pitch_max;
    }

    if(isDefined(overrides.var_8ef7b8777e6cbb2f)) {
      defaults.var_8ef7b8777e6cbb2f = overrides.var_8ef7b8777e6cbb2f;
    }

    if(isDefined(overrides.var_8ed4a6777e464be1)) {
      defaults.var_8ed4a6777e464be1 = overrides.var_8ed4a6777e464be1;
    }

    if(isDefined(overrides.var_cb97d832cbfda541)) {
      defaults.var_cb97d832cbfda541 = overrides.var_cb97d832cbfda541;
    }

    if(isDefined(overrides.var_cb97d532cbfd9ea8)) {
      defaults.var_cb97d532cbfd9ea8 = overrides.var_cb97d532cbfd9ea8;
    }

    if(isDefined(overrides.var_637b9d49a3884d18)) {
      defaults.var_637b9d49a3884d18 = overrides.var_637b9d49a3884d18;
    }

    if(isDefined(overrides.var_9016292e320056f9)) {
      defaults.var_9016292e320056f9 = overrides.var_9016292e320056f9;
    }
  }

  master = function_11ae99d0daebafd8(var_f09605e3a96e4d91, 1, 10);

  if(isDefined(var_20e4b9d24f0a8ac3)) {
    var_2fb0f79327744347 = function_11ae99d0daebafd8(var_20e4b9d24f0a8ac3, 1, 10);
  } else {
    var_2fb0f79327744347 = master;
  }

  if(isDefined(var_891307f2ac01505c)) {
    var_8c80891218e25e5e = function_11ae99d0daebafd8(var_891307f2ac01505c, 1, 10);
  } else {
    var_8c80891218e25e5e = master;
  }

  MT = (master - 1) / 9;
  it = (var_2fb0f79327744347 - 1) / 9;
  ft = (var_8c80891218e25e5e - 1) / 9;
  s = spawnStruct();
  s.var_804e9af536f74db = _lerp(defaults.var_d85290a99d1d00fd, defaults.var_d86492a99d3142bf, MT);
  s.var_5144b9d748b261ed = _lerp(defaults.var_5c4e0c6b9308d3f3, defaults.var_5c5f2a6b931b2049, MT);
  s.var_708e73967a622879 = defaults.var_708e73967a622879;
  s.var_706b85967a3c0857 = int(_lerp(defaults.var_708e73967a622879 + 1, defaults.var_706b85967a3c0857, MT));

  if(s.var_706b85967a3c0857 <= s.var_708e73967a622879) {
    s.var_706b85967a3c0857 = s.var_708e73967a622879 + 1;
  }

  s.var_203e92ec600512cb = _lerp(defaults.var_2db29528a6c1dced, defaults.var_2dc39728a6d3ebaf, ft);
  s.var_201ba8ec5fdefb75 = _lerp(defaults.var_b980b7fe2d6fec7b, defaults.var_b99295fe2d83df11, ft);

  if(isDefined(overrides) && isDefined(overrides.var_5197382d6a340a65)) {
    s.var_203e92ec600512cb *= overrides.var_5197382d6a340a65;
    s.var_201ba8ec5fdefb75 *= overrides.var_5197382d6a340a65;
  } else if(isDefined(level.var_4ef948ecac046df4) && isDefined(level.var_4ef948ecac046df4.settings) && isDefined(level.var_4ef948ecac046df4.settings.var_5197382d6a340a65)) {
    s.var_203e92ec600512cb *= level.var_4ef948ecac046df4.settings.var_5197382d6a340a65;
    s.var_201ba8ec5fdefb75 *= level.var_4ef948ecac046df4.settings.var_5197382d6a340a65;
  } else if(isDefined(level.var_d9b0dda8f69e8b57) && isDefined(level.var_d9b0dda8f69e8b57.var_5197382d6a340a65)) {
    s.var_203e92ec600512cb *= level.var_d9b0dda8f69e8b57.var_5197382d6a340a65;
    s.var_201ba8ec5fdefb75 *= level.var_d9b0dda8f69e8b57.var_5197382d6a340a65;
  }

  s.var_b795f5e687105db7 = _lerp(defaults.var_13dd2072161496ac, defaults.var_13ef46721629279a, MT);
  s.var_b7b903e68736c439 = s.var_b795f5e687105db7 + 0.02;
  s.var_67900dc8b7b4a312 = _lerp(defaults.var_aac464c4ae20a23, defaults.var_abe244c4af5fcb9, MT);
  s.var_676d17c8b78e7158 = s.var_67900dc8b7b4a312 + 0.02;
  s.var_aa2027447d7ae155 = _lerp(defaults.var_9ba56192d374251b, defaults.var_9bb63f92d385e4b1, it);
  s.var_aa4311447da0f8ab = _lerp(defaults.var_5579bec2a318210d, defaults.var_558bc0c2a32c62cf, it);
  s.pitch_min = defaults.pitch_min;
  s.pitch_max = defaults.pitch_max;
  s.var_8ef7b8777e6cbb2f = defaults.var_8ef7b8777e6cbb2f;
  s.var_8ed4a6777e464be1 = defaults.var_8ed4a6777e464be1;
  s.var_cb97d832cbfda541 = defaults.var_cb97d832cbfda541;
  s.var_cb97d532cbfd9ea8 = defaults.var_cb97d532cbfd9ea8;
  s.var_637b9d49a3884d18 = defaults.var_637b9d49a3884d18;
  s.var_9016292e320056f9 = defaults.var_9016292e320056f9;
  return s;
}

function function_133af968973d383f(token) {
  if(!isDefined(level.var_4ef948ecac046df4)) {
    return;
  }

  level.var_4ef948ecac046df4.running = 1;
  level.var_4ef948ecac046df4.var_c7bd6d35825ea7bf = 0;
  level.var_4ef948ecac046df4.var_e67dbab702419f75 = 0;
  var_adb2d43511f1cea3 = getsuncolorandintensity();
  var_cb7660ed636001ca = anglesToForward(getsunangles());
  thread function_b0aebe3c6ee34f06(token, var_adb2d43511f1cea3, var_cb7660ed636001ca);
  wait 0.05;

  while(isDefined(level.var_4ef948ecac046df4) && level.var_4ef948ecac046df4.looping && level.var_4ef948ecac046df4.token == token && !level.var_4ef948ecac046df4.var_e67dbab702419f75) {
    if(!level.var_4ef948ecac046df4.active) {
      wait 0.05;
      continue;
    }

    if(isDefined(level.var_4ef948ecac046df4.var_77e4267111d73192) && level.var_4ef948ecac046df4.var_77e4267111d73192) {
      waitframe();
      continue;
    }

    settings = level.var_4ef948ecac046df4.settings;

    while(isDefined(level.var_4ef948ecac046df4.var_77e4267111d73192) && level.var_4ef948ecac046df4.var_77e4267111d73192) {
      waitframe();
    }

    setcount = randomintrange(settings.var_708e73967a622879, settings.var_706b85967a3c0857);

    if(setcount <= 0) {
      setcount = 1;
    }

    for(i = 0; i < setcount; i++) {
      if(level.var_4ef948ecac046df4.var_e67dbab702419f75) {
        break;
      }

      while(level.var_4ef948ecac046df4.var_c7bd6d35825ea7bf) {
        waitframe();
      }

      level.var_4ef948ecac046df4.var_c7bd6d35825ea7bf = 1;
      function_94ec34318067f090(settings, var_adb2d43511f1cea3, var_cb7660ed636001ca, undefined);
      wait settings.var_9016292e320056f9;
      level.var_4ef948ecac046df4.var_c7bd6d35825ea7bf = 0;

      if(i < setcount - 1) {
        wait randomfloatrange(settings.var_203e92ec600512cb, settings.var_201ba8ec5fdefb75);
      }
    }

    if(level.var_4ef948ecac046df4.var_e67dbab702419f75) {
      break;
    }

    var_de6f90a7086380df = randomfloatrange(settings.var_804e9af536f74db, settings.var_5144b9d748b261ed);
    var_166b55b7182408d1 = gettime() + var_de6f90a7086380df;
    applied = 0;
    var_71dae2b18151b0fd = 500;
    var_fcfe38af9e4c5841 = 0;

    while(gettime() < var_166b55b7182408d1 && level.var_4ef948ecac046df4.token == token && !level.var_4ef948ecac046df4.var_e67dbab702419f75) {
      if(isDefined(level.var_4ef948ecac046df4.var_77e4267111d73192) && level.var_4ef948ecac046df4.var_77e4267111d73192) {
        waitframe();
        continue;
      }

      if(level.player playerads() == 1 && !applied) {
        if(!var_fcfe38af9e4c5841) {
          var_fcfe38af9e4c5841 = gettime();
        }

        if(gettime() >= var_fcfe38af9e4c5841 + var_71dae2b18151b0fd) {
          remain = max(0, var_166b55b7182408d1 - gettime());
          var_166b55b7182408d1 = gettime() + remain * settings.var_637b9d49a3884d18;
          applied = 1;
        }
      } else {
        var_fcfe38af9e4c5841 = 0;
      }

      waitframe();
    }
  }

  setsuncolorandintensity(var_adb2d43511f1cea3[0], var_adb2d43511f1cea3[1], var_adb2d43511f1cea3[2], var_adb2d43511f1cea3[3]);
  setsundirection(var_cb7660ed636001ca);
  level.var_4ef948ecac046df4.running = 0;
  level.var_4ef948ecac046df4.var_c7bd6d35825ea7bf = 0;
}

function function_b0aebe3c6ee34f06(token, var_adb2d43511f1cea3, var_cb7660ed636001ca) {
  self endon(#"kill");
  level waittill(#"hash_7276b3ad2264459b");

  if(isDefined(level.var_4ef948ecac046df4) && level.var_4ef948ecac046df4.token == token) {
    level.var_4ef948ecac046df4.var_e67dbab702419f75 = 1;
    setsuncolorandintensity(var_adb2d43511f1cea3[0], var_adb2d43511f1cea3[1], var_adb2d43511f1cea3[2], var_adb2d43511f1cea3[3]);
    setsundirection(var_cb7660ed636001ca);
    function_2e53a7448b96614();
  }
}

function function_29dfab2e7cec5359(token) {
  self endon(#"kill");

  for(;;) {
    level waittill(#"hash_a54993727165465e", req);

    if(!isDefined(level.var_4ef948ecac046df4)) {
      continue;
    }

    if(level.var_4ef948ecac046df4.token != token) {
      continue;
    }

    if(level.var_4ef948ecac046df4.var_e67dbab702419f75) {
      continue;
    }

    level.var_4ef948ecac046df4.var_77e4267111d73192 = 1;
    level.var_4ef948ecac046df4.var_ca7de59aad420106 = 1;
    timeout = gettime() + 200;

    while(level.var_4ef948ecac046df4.var_c7bd6d35825ea7bf && gettime() < timeout) {
      waitframe();
    }

    level.var_4ef948ecac046df4.var_ca7de59aad420106 = 0;
    level.var_4ef948ecac046df4.var_c7bd6d35825ea7bf = 1;
    var_adb2d43511f1cea3 = getsuncolorandintensity();
    var_cb7660ed636001ca = anglesToForward(getsunangles());
    settings = level.var_4ef948ecac046df4.settings;
    function_94ec34318067f090(settings, var_adb2d43511f1cea3, var_cb7660ed636001ca, req.over);
    wait settings.var_9016292e320056f9;
    level.var_4ef948ecac046df4.var_c7bd6d35825ea7bf = 0;
    level.var_4ef948ecac046df4.var_77e4267111d73192 = 0;
  }
}

function function_94ec34318067f090(settings, var_adb2d43511f1cea3, var_cb7660ed636001ca, var_e430077008c78fdc) {
  var_3a42e13c8f7088e5 = settings.var_b795f5e687105db7;
  var_3a66eb3c8f99199b = settings.var_b7b903e68736c439;
  var_f0706e7edca3bf5c = settings.var_67900dc8b7b4a312;
  var_f04d5c7edc7d500e = settings.var_676d17c8b78e7158;
  var_da377b51ed999fe7 = settings.var_aa2027447d7ae155;
  var_da5a6951edbfc009 = settings.var_aa4311447da0f8ab;
  pitch_min = settings.pitch_min;
  pitch_max = settings.pitch_max;
  var_8ef7b8777e6cbb2f = settings.var_8ef7b8777e6cbb2f;
  var_8ed4a6777e464be1 = settings.var_8ed4a6777e464be1;
  color1 = settings.var_cb97d832cbfda541;
  color2 = settings.var_cb97d532cbfd9ea8;

  if(isDefined(var_e430077008c78fdc)) {
    if(isDefined(var_e430077008c78fdc.ramp_in)) {
      var_3a42e13c8f7088e5 = var_e430077008c78fdc.ramp_in;
      var_3a66eb3c8f99199b = var_e430077008c78fdc.ramp_in;
    }

    if(isDefined(var_e430077008c78fdc.ramp_out)) {
      var_f0706e7edca3bf5c = var_e430077008c78fdc.ramp_out;
      var_f04d5c7edc7d500e = var_e430077008c78fdc.ramp_out;
    }

    if(isDefined(var_e430077008c78fdc.var_aa2027447d7ae155)) {
      var_da377b51ed999fe7 = var_e430077008c78fdc.var_aa2027447d7ae155;
    }

    if(isDefined(var_e430077008c78fdc.var_aa4311447da0f8ab)) {
      var_da5a6951edbfc009 = var_e430077008c78fdc.var_aa4311447da0f8ab;
    }

    if(isDefined(var_e430077008c78fdc.var_cb97d832cbfda541)) {
      color1 = var_e430077008c78fdc.var_cb97d832cbfda541;
    }

    if(isDefined(var_e430077008c78fdc.var_cb97d532cbfd9ea8)) {
      color2 = var_e430077008c78fdc.var_cb97d532cbfd9ea8;
    }

    if(isDefined(var_e430077008c78fdc.pitch) && isDefined(var_e430077008c78fdc.heading)) {
      pitch_min = var_e430077008c78fdc.pitch;
      pitch_max = var_e430077008c78fdc.pitch;
      var_8ef7b8777e6cbb2f = var_e430077008c78fdc.heading;
      var_8ed4a6777e464be1 = var_e430077008c78fdc.heading;
    }
  }

  rampin = randomfloatrange(var_3a42e13c8f7088e5, var_3a66eb3c8f99199b);
  rampout = randomfloatrange(var_f0706e7edca3bf5c, var_f04d5c7edc7d500e);
  pitch = randomfloatrange(pitch_min, pitch_max);
  heading = randomfloatrange(var_8ef7b8777e6cbb2f, var_8ed4a6777e464be1);

  if(isDefined(level.var_4ef948ecac046df4) && level.var_4ef948ecac046df4.var_ca7de59aad420106) {
    setsuncolorandintensity(var_adb2d43511f1cea3[0], var_adb2d43511f1cea3[1], var_adb2d43511f1cea3[2], var_adb2d43511f1cea3[3]);
    setsundirection(var_cb7660ed636001ca);
    return 0;
  }

  offsets = function_33c3b7816ee10899();
  dpitch = offsets[0];
  var_bdac3a1751855658 = offsets[1];
  var_7115b244d5d12699 = function_5b7e560847362742(pitch + dpitch);
  var_c66ec0b170dc84cd = function_5b7e560847362742(heading + var_bdac3a1751855658);
  newdir = anglesToForward((var_7115b244d5d12699, var_c66ec0b170dc84cd, 0));
  setsundirection(newdir);
  goalcolor = function_c51099af56f48c0b(color1, color2, randomfloat(1));
  var_166b60b718242102 = randomfloatrange(var_da377b51ed999fe7, var_da5a6951edbfc009);
  payload = spawnStruct();
  payload.pitch = var_7115b244d5d12699;
  payload.heading = var_c66ec0b170dc84cd;
  payload.color = goalcolor;
  payload.var_166b60b718242102 = var_166b60b718242102;
  payload.ramp_in = rampin;
  payload.ramp_out = rampout;
  payload.is_forced = isDefined(var_e430077008c78fdc);
  level notify(#"hash_2bf65f690f189161", payload);
  setsaveddvar(@ "hash_9074557c61a7a214", 1);
  setsuncolorandintensity(goalcolor[0], goalcolor[1], goalcolor[2], var_adb2d43511f1cea3[3]);
  function_9e8626ae799423bc(goalcolor, var_adb2d43511f1cea3[3], var_166b60b718242102, rampin);

  if(isDefined(level.var_4ef948ecac046df4) && level.var_4ef948ecac046df4.var_ca7de59aad420106) {
    setsuncolorandintensity(var_adb2d43511f1cea3[0], var_adb2d43511f1cea3[1], var_adb2d43511f1cea3[2], var_adb2d43511f1cea3[3]);
    setsundirection(var_cb7660ed636001ca);
    setsaveddvar(@ "hash_9074557c61a7a214", 0);
    level notify(#"hash_627a4c89273bcb11", payload);
    return rampin;
  }

  function_9e8626ae799423bc(goalcolor, var_166b60b718242102, var_adb2d43511f1cea3[3], rampout);
  setsuncolorandintensity(var_adb2d43511f1cea3[0], var_adb2d43511f1cea3[1], var_adb2d43511f1cea3[2], var_adb2d43511f1cea3[3]);
  setsundirection(var_cb7660ed636001ca);
  setsaveddvar(@ "hash_9074557c61a7a214", 0);
  level notify(#"hash_627a4c89273bcb11", payload);
  return rampin + rampout;
}

function function_11ae99d0daebafd8(v, lo, hi) {
  if(!isDefined(v)) {
    return lo;
  }

  if(v < lo) {
    return lo;
  }

  if(v > hi) {
    return hi;
  }

  return int(v);
}

function _lerp(a, b, t) {
  return a + (b - a) * t;
}

function function_c51099af56f48c0b(a, b, t) {
  return (_lerp(a[0], b[0], t), _lerp(a[1], b[1], t), _lerp(a[2], b[2], t));
}

function function_9e8626ae799423bc(colorvec, var_4f8486177723e3fd, var_5b1759242603cb8e, dur) {
  r = colorvec[0];
  g = colorvec[1];
  b = colorvec[2];
  starti = var_4f8486177723e3fd;
  range = var_5b1759242603cb8e - starti;
  steps = max(1, int(dur / 0.05));
  delta = range / steps;
  cur = starti;

  for(i = 0; i < steps; i++) {
    if(isDefined(level.var_4ef948ecac046df4) && level.var_4ef948ecac046df4.var_ca7de59aad420106) {
      break;
    }

    cur = max(0, cur + delta);
    setsuncolorandintensity(r, g, b, cur);
    wait 0.05;
  }

  if(!isDefined(level.var_4ef948ecac046df4) || !level.var_4ef948ecac046df4.var_ca7de59aad420106) {
    setsuncolorandintensity(r, g, b, var_5b1759242603cb8e);
  }
}

function function_33c3b7816ee10899() {
  dpitch = 0;
  var_bdac3a1751855658 = 0;

  if(isDefined(level.var_4ef948ecac046df4)) {
    if(isDefined(level.var_4ef948ecac046df4.var_23b91e1571d4b610)) {
      dpitch += level.var_4ef948ecac046df4.var_23b91e1571d4b610;
    }

    if(isDefined(level.var_4ef948ecac046df4.var_1c4ba325d3ea1070)) {
      var_bdac3a1751855658 += level.var_4ef948ecac046df4.var_1c4ba325d3ea1070;
    }
  }

  InvalidOpCode(0x83, dpitch, var_bdac3a1751855658);
}

function function_5b7e560847362742(a) {
  while(a >= 180) {
    a -= 360;
  }

  while(a < -180) {
    a += 360;
  }

  return a;
}

function function_166d5eddc3290e81() {
  if(!isDefined(level.var_4ef948ecac046df4)) {
    return;
  }

  level.var_4ef948ecac046df4.var_77e4267111d73192 = 1;
  level.var_4ef948ecac046df4.var_ca7de59aad420106 = 1;
  level notify(#"hash_16198c03a0e3dffb");
}

function function_57415344d5eeef66() {
  if(!isDefined(level.var_4ef948ecac046df4)) {
    return;
  }

  level.var_4ef948ecac046df4.var_ca7de59aad420106 = 0;
  level.var_4ef948ecac046df4.var_77e4267111d73192 = 0;
  level notify(#"hash_61502f7360eac8a8");
}