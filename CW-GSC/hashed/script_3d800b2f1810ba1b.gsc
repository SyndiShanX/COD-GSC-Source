/***********************************************
 * Decompiled by Ate47 and Edited by SyndiShanX
 * Script: hashed\script_3d800b2f1810ba1b.gsc
***********************************************/

#using script_120938d3a8d642ae;
#using scripts\core_common\array_shared;
#using scripts\core_common\system_shared;

#namespace augmented_impact_fx;

function private autoexec __init__system__() {
  system::register(#"augmented_impact_fx", &preinit, undefined, undefined, undefined);
}

function private preinit() {
  level.var_8a1c2b55 = spawnStruct();
  level.var_8a1c2b55.var_6a01400c = 0;
  level.var_8a1c2b55.var_f782e821 = [];
  level.var_8a1c2b55.templates = [];
  var_2fe0d693 = getEntArray("script_model_augmented_impact_fx", "variantname");

  if(var_2fe0d693.size > 0) {
    array::thread_all(var_2fe0d693, &_think);

    setDvar(#"hash_3f5a3042d616052b", 0);
    setDvar(#"hash_168747d9fbaa6a48", 0);
    setDvar(#"hash_312f96d76ca3d249", 0);
    setDvar(#"hash_4e3253d6c90615ea", 0);
    setDvar(#"hash_5b0267c7f7e8d42", 0);
    setDvar(#"hash_2a6bc2c12ee6a9b4", 0);
    setDvar(#"hash_4557e9caba02e597", 0);
    thread function_5a46c509(var_2fe0d693);
  }
}

function private function_5a46c509(var_2fe0d693) {
  infovolumedebuginit();
  old_value = getdvarint(#"hash_5b0267c7f7e8d42", 0);

  while(true) {
    if(old_value != getdvarint(#"hash_5b0267c7f7e8d42", 0)) {
      old_value = getdvarint(#"hash_5b0267c7f7e8d42", 0);
      setDvar(#"g_drawdebuginfovolumes", old_value);

      if(old_value) {
        foreach(ent in var_2fe0d693) {
          foreach(info_volume in ent.var_8a1c2b55.var_afb7f7ec) {
            showinfovolume(info_volume getentitynumber(), (1, 0.5, 0.5), 0.5);
          }
        }
      } else {
        foreach(ent in var_2fe0d693) {
          foreach(info_volume in ent.var_8a1c2b55.var_afb7f7ec) {
            hideinfovolume(info_volume getentitynumber());
          }
        }
      }
    }

    waitframe(1);
  }
}

function private _think() {
  self endon(#"death", #"deleted", #"hash_44a5d69960a8b32c", #"hash_7cc4a540f68c1e3f");

  if(!isDefined(self.augmented_impact_fx)) {
    println("<dev string:x38>" + self.origin[0] + "<dev string:x9a>" + self.origin[1] + "<dev string:x9a>" + self.origin[2]);
    return;
  }

  data = spawnStruct();
  self setCanDamage(1);

  if(!isDefined(self.augmented_impact_fx_bounds_fraction)) {
    self.augmented_impact_fx_bounds_fraction = (0.75, 0.75, 0.75);
  } else if(!isvec(self.augmented_impact_fx_bounds_fraction)) {
    self.augmented_impact_fx_bounds_fraction = (self.augmented_impact_fx_bounds_fraction, self.augmented_impact_fx_bounds_fraction, self.augmented_impact_fx_bounds_fraction);
  }

  data.var_afb7f7ec = [];

  if(isDefined(self.target)) {
    data.var_afb7f7ec = getEntArray(self.target, "targetname");
  }

  if(isDefined(self.augmented_impact_fx_template) && !isDefined(level.var_8a1c2b55.templates[self.augmented_impact_fx_template])) {
    var_4edf0398 = spawnStruct();
    var_4edf0398.var_1e4697f4 = getEntArray(self.augmented_impact_fx_template, "targetname");
    var_4edf0398.var_4ecc769d = (0, 0, 0);
    var_4edf0398.reference_angles = (0, 0, 0);
    level.var_8a1c2b55.templates[self.augmented_impact_fx_template] = var_4edf0398;
    waitframe(1);

    foreach(index, ent in var_4edf0398.var_1e4697f4) {
      if(ent.model !== #"") {
        var_4edf0398.var_4ecc769d = ent.origin;
        var_4edf0398.reference_angles = ent.angles;
        arrayremoveindex(var_4edf0398.var_1e4697f4, index);
        ent delete();
        break;
      }
    }
  }

  data.var_33c88c75 = [];
  self.var_8a1c2b55 = data;
  self thread function_8f050823();

  while(true) {
    self.health = 999999;
    damage_data = self waittill(#"damage");
    self function_2138c62(self.augmented_impact_fx, damage_data);
  }
}

function private function_8f050823() {
  fx_data = getscriptbundle(self.augmented_impact_fx);

  if((isDefined(fx_data.var_d85a87b) ? fx_data.var_d85a87b : 0) > 0) {
    data = self.var_8a1c2b55;
    maxs = self getmaxs();
    mins = self getmins();

    for(bounds = maxs - mins; bounds == (0, 0, 0); bounds = maxs - mins) {
      waitframe(1);
      maxs = self getmaxs();
      mins = self getmins();
    }

    bounds *= self.augmented_impact_fx_bounds_fraction;
    data.gallons = abs(bounds[0] * bounds[1] * bounds[2]) / 231;
    data.var_78e64a1a = data.gallons;

    while(data.var_78e64a1a > fx_data.var_3efc3a35 || data.var_33c88c75.size > 0) {
      data.var_78e64a1a -= fx_data.var_d85a87b / 60 * float(function_60d95f53()) / 1000 * data.var_33c88c75.size;
      var_bed2bab8 = data.var_78e64a1a / data.gallons;

      if(getdvarint(#"hash_2a6bc2c12ee6a9b4", 0)) {
        str_array = strtok("<dev string:xa0>" + data.var_78e64a1a, "<dev string:xa4>");
        var_78e64a1a = str_array[0];
        var_5d8d813a = "<dev string:xa9>";

        if(str_array.size > 1) {
          var_5d8d813a = getsubstr(str_array[1], 0, 1);
        }

        str_array = strtok("<dev string:xa0>" + data.gallons, "<dev string:xa4>");
        gallons = str_array[0];
        var_68be928f = "<dev string:xa9>";

        if(str_array.size > 1) {
          var_68be928f = getsubstr(str_array[1], 0, 1);
        }

        print3d(self.origin + (0, 0, bounds[2] + 12), "<dev string:xae>" + var_78e64a1a + "<dev string:xa4>" + var_5d8d813a + "<dev string:xbb>" + gallons + "<dev string:xa4>" + var_68be928f, undefined, undefined, 0.1);
      }

      if(getdvarint(#"hash_4557e9caba02e597", 0)) {
        if(isDefined(self.augmented_impact_fx_z_offset_fraction)) {
          z_offset = (0, 0, bounds[2] * self.augmented_impact_fx_z_offset_fraction);
          box(self.origin, mins * self.augmented_impact_fx_bounds_fraction + z_offset, maxs * self.augmented_impact_fx_bounds_fraction + z_offset, self.angles[1]);
        } else {
          box(self.origin, mins * self.augmented_impact_fx_bounds_fraction, maxs * self.augmented_impact_fx_bounds_fraction, self.angles[1]);
        }
      }

      foreach(var_3fbe54a4 in data.var_33c88c75) {
        if(var_3fbe54a4 >= data.var_78e64a1a) {
          self notify("augmented_impact_fx_" + var_3fbe54a4);
        }
      }

      waitframe(1);
    }

    self notify(#"hash_7cc4a540f68c1e3f");
  }
}

function private function_93b52d75(damage_data) {
  data = self.var_8a1c2b55;

  if(isDefined(data.gallons)) {
    maxs = self getabsmaxs();
    mins = self getabsmins();
    height = (maxs[2] - mins[2]) * self.augmented_impact_fx_bounds_fraction[2];

    if(isDefined(self.augmented_impact_fx_z_offset_fraction)) {
      mins += (0, 0, height * self.augmented_impact_fx_z_offset_fraction);
    }

    return max(0, data.gallons * (damage_data.position[2] - mins[2]) / height);
  }

  return 0;
}

function private function_e7eb6310(damage_data) {
  data = self.var_8a1c2b55;

  if(!isDefined(data.var_78e64a1a)) {
    return 1;
  }

  fx_data = getscriptbundle(self.augmented_impact_fx);

  if(fx_data.var_aa7874b1) {
    return (damage_data.var_7c5043e3 < data.var_78e64a1a);
  }

  return data.var_78e64a1a > 0;
}

function private function_2138c62(augmented_impact_fx, damage_data, var_b33be77) {
  if(level.var_8a1c2b55.var_6a01400c >= 50) {
    if(getdvarint(#"hash_312f96d76ca3d249", 0)) {
      println("<dev string:xc2>" + augmented_impact_fx + "<dev string:xf1>" + "<dev string:xf8>" + self.origin[0] + "<dev string:x9a>" + self.origin[1] + "<dev string:x9a>" + self.origin[2]);
    }

    return;
  }

  if(!isPlayer(damage_data.attacker) || damage_data.mod != "MOD_PISTOL_BULLET" && damage_data.mod != "MOD_RIFLE_BULLET" && damage_data.mod != "MOD_GRENADE_SPLASH" && damage_data.mod != "MOD_PROJECTILE" && damage_data.mod != "MOD_PROJECTILE_SPLASH") {
    if(getdvarint(#"hash_312f96d76ca3d249", 0)) {
      if(!isPlayer(damage_data.attacker)) {
        println("<dev string:x101>" + damage_data.attacker + "<dev string:x129>" + augmented_impact_fx + "<dev string:xf8>" + self.origin[0] + "<dev string:x9a>" + self.origin[1] + "<dev string:x9a>" + self.origin[2]);
        return;
      }

      println("<dev string:x13e>" + damage_data.mod + "<dev string:x169>" + augmented_impact_fx + "<dev string:xf8>" + self.origin[0] + "<dev string:x9a>" + self.origin[1] + "<dev string:x9a>" + self.origin[2]);
    }

    return;
  }

  if(isDefined(augmented_impact_fx)) {
    fx_data = getscriptbundle(augmented_impact_fx);

    if(!isDefined(level.var_8a1c2b55.var_f782e821[augmented_impact_fx])) {
      level.var_8a1c2b55.var_f782e821[augmented_impact_fx] = [];
    }
  }

  if(!isDefined(fx_data)) {
    if(getdvarint(#"hash_312f96d76ca3d249", 0) && !isDefined(var_b33be77)) {
      println("<dev string:x17f>" + self.origin[0] + "<dev string:x9a>" + self.origin[1] + "<dev string:x9a>" + self.origin[2]);
    }

    return;
  }

  if((isDefined(fx_data.effect) ? fx_data.effect : "") == "") {
    if(getdvarint(#"hash_312f96d76ca3d249", 0)) {
      println("<dev string:x1ca>" + augmented_impact_fx + "<dev string:xf8>" + self.origin[0] + "<dev string:x9a>" + self.origin[1] + "<dev string:x9a>" + self.origin[2]);
    }

    return;
  }

  data = self.var_8a1c2b55;

  if(!isDefined(data.var_33c88c75[augmented_impact_fx])) {
    data.var_33c88c75[augmented_impact_fx] = 0;
  }

  if(!isDefined(var_b33be77)) {
    var_b33be77 = [];
  }

  var_b33be77[var_b33be77.size] = augmented_impact_fx;

  if(data.var_33c88c75[augmented_impact_fx] < (isDefined(fx_data.var_9d47943c) ? fx_data.var_9d47943c : 1) && level.var_8a1c2b55.var_f782e821[augmented_impact_fx].size < (isDefined(fx_data.var_404a7d1) ? fx_data.var_404a7d1 : 1)) {
    var_caa96e8a = 1;
    dist = isDefined(fx_data.distance) ? fx_data.distance : 0;

    if((isDefined(fx_data.var_403e0972) ? fx_data.var_403e0972 : 0) > 0) {
      dist += randomfloatrange(fx_data.var_403e0972 * -1, fx_data.var_403e0972);
    }

    dist_squared = dist * dist;

    foreach(parent_asset in var_b33be77) {
      foreach(var_7aa37d9f in level.var_8a1c2b55.var_f782e821[parent_asset]) {
        if(distancesquared(damage_data.position, var_7aa37d9f.position) < dist_squared) {
          var_caa96e8a = 0;
          break;
        }
      }

      if(!var_caa96e8a) {
        if(getdvarint(#"hash_312f96d76ca3d249", 0)) {
          println("<dev string:x202>" + dist + "<dev string:x23e>" + augmented_impact_fx + "<dev string:xf8>" + self.origin[0] + "<dev string:x9a>" + self.origin[1] + "<dev string:x9a>" + self.origin[2]);
        }

        self function_2138c62(fx_data.var_fff670ab, damage_data, var_b33be77);
        return;
      }
    }

    if(damage_data.mod == "MOD_GRENADE_SPLASH" || damage_data.mod == "MOD_PROJECTILE_SPLASH") {
      var_f6bb7260 = self.augmented_impact_fx_bounds_fraction;
      var_e5cdf905 = self getpointinbounds(randomfloatrange(var_f6bb7260[0] * -1, var_f6bb7260[0]), randomfloatrange(var_f6bb7260[1] * -1, var_f6bb7260[1]), randomfloatrange(var_f6bb7260[2] * -1, var_f6bb7260[2]));
      dir = vectorNormalize(var_e5cdf905 - damage_data.position);
      trace_result = bulletTrace(damage_data.position + dir, var_e5cdf905 + dir * 12, 0, undefined);

      if(!isDefined(trace_result[#"entity"]) || trace_result[#"entity"] != self) {
        if(getdvarfloat(#"hash_4e3253d6c90615ea", 0) > 0) {
          line(damage_data.position + dir, trace_result[#"position"], (1, 0, 0), 1, 0, int(getdvarfloat(#"hash_4e3253d6c90615ea", 0) / float(function_60d95f53()) / 1000));
        }

        if(getdvarint(#"hash_312f96d76ca3d249", 0)) {
          println("<dev string:x246>" + augmented_impact_fx + "<dev string:xf8>" + self.origin[0] + "<dev string:x9a>" + self.origin[1] + "<dev string:x9a>" + self.origin[2]);
        }

        return;
      }

      if(getdvarfloat(#"hash_4e3253d6c90615ea", 0) > 0) {
        line(damage_data.position + dir, trace_result[#"position"], (1, 1, 1), 1, 0, int(getdvarfloat(#"hash_4e3253d6c90615ea", 0) / float(function_60d95f53()) / 1000));
      }

      damage_data.position = trace_result[#"position"];
    } else {
      trace_result = bulletTrace(damage_data.position - damage_data.direction, damage_data.position + damage_data.direction * 6, 0, undefined);
    }

    var_7670388f = 1;

    if(!isDefined(fx_data.max_angle)) {
      fx_data.max_angle = 0;
    }

    if(!isDefined(fx_data.min_angle)) {
      fx_data.min_angle = 0;
    }

    if(fx_data.min_angle > 0 || fx_data.max_angle < 180) {
      angle = acos(vectordot(trace_result[#"normal"], (0, 0, 1)));
      var_7670388f = angle >= fx_data.min_angle && angle <= fx_data.max_angle;
    }

    if(!var_7670388f) {
      if(getdvarint(#"hash_312f96d76ca3d249", 0)) {
        println("<dev string:x291>" + angle + "<dev string:x23e>" + augmented_impact_fx + "<dev string:xf8>" + self.origin[0] + "<dev string:x9a>" + self.origin[1] + "<dev string:x9a>" + self.origin[2]);
      }

      self function_2138c62(fx_data.var_fff670ab, damage_data, var_b33be77);
      return;
    }

    var_6175aa99 = 1;

    foreach(var_efd324db in data.var_afb7f7ec) {
      if(var_efd324db istouching(damage_data.position)) {
        var_6175aa99 = 0;
        break;
      }
    }

    if(var_6175aa99 && isDefined(self.augmented_impact_fx_template)) {
      var_4edf0398 = level.var_8a1c2b55.templates[self.augmented_impact_fx_template];
      position = var_4edf0398.var_4ecc769d + rotatepoint((damage_data.position - self.origin) / self getscale(), var_4edf0398.reference_angles - self.angles);

      foreach(var_efd324db in var_4edf0398.var_1e4697f4) {
        if(var_efd324db istouching(position)) {
          var_6175aa99 = 0;
          break;
        }
      }
    }

    var_2d85b8d = 1;

    if(var_6175aa99) {
      damage_data.var_7c5043e3 = self function_93b52d75(damage_data);
      var_2d85b8d = self function_e7eb6310(damage_data);

      if(!fx_data.var_aa7874b1) {
        damage_data.var_7c5043e3 = 0;
      }
    }

    if(var_6175aa99 && var_2d85b8d) {
      level.var_8a1c2b55.var_6a01400c++;
      level.var_8a1c2b55.var_f782e821[augmented_impact_fx][level.var_8a1c2b55.var_f782e821[augmented_impact_fx].size] = damage_data;
      data.var_33c88c75[data.var_33c88c75.size] = damage_data.var_7c5043e3;
      forward = function_f80632da(isDefined(fx_data.var_39f04272) ? fx_data.var_39f04272 : 0, cos(isDefined(fx_data.var_ef1ee44c) ? fx_data.var_ef1ee44c : 0), damage_data.attacker, damage_data.position, trace_result[#"normal"]);

      if((isDefined(fx_data.var_f9ac1f46) ? fx_data.var_f9ac1f46 : 0) > 0 && forward == trace_result[#"normal"]) {
        offset = forward + perpendicularvector(forward) * tan(fx_data.var_f9ac1f46) * randomfloat(1);
        offset = rotatepointaroundaxis(offset, forward, randomfloatrange(0, 360));
        forward = vectorNormalize(offset);

        if(getdvarint(#"hash_168747d9fbaa6a48", 0)) {
          iprintlnbold(acos(vectordot(trace_result[#"normal"], forward)));
        }
      }

      fx_ent = spawnfx(fx_data.effect, damage_data.position, forward);
      triggerfx(fx_ent);
      lifetime = isDefined(fx_data.lifetime) ? fx_data.lifetime : 0;

      if((isDefined(fx_data.var_3478ebdf) ? fx_data.var_3478ebdf : 0) > 0) {
        lifetime += randomfloat(fx_data.var_3478ebdf);
      }

      self thread function_479d351(fx_data.start_sound, fx_data.loop_sound, fx_data.end_sound, damage_data.position, lifetime, fx_data.var_d560194f);
      self thread function_7f273dfd(fx_data.var_fc9e755a, damage_data.position, forward, lifetime);
      self thread area_damage::do_damage(fx_data.var_a744e12b, damage_data.position, forward, lifetime);

      if(lifetime > 0) {
        self thread function_a4507e23(fx_ent, augmented_impact_fx, lifetime, damage_data);

        if(isDefined(fx_data.end_effect) && isDefined(fx_data.var_4241f357)) {
          self thread function_9dce67f(fx_data.end_effect, fx_data.var_4241f357, lifetime + (isDefined(fx_data.var_3ee57e0e) ? fx_data.var_3ee57e0e : 0), damage_data.position, forward);
        }
      }

      if(is_true(self.send_notify)) {
        self notify(#"hash_49d7b379138ff899", {
          #position: damage_data.position, #forward: forward, #fx_ent: fx_ent
        });
      }

      if((isDefined(fx_data.debounce) ? fx_data.debounce : 0) > 0) {
        wait fx_data.debounce;
      }
    }

    return;
  }

  if(getdvarint(#"hash_312f96d76ca3d249", 0)) {
    println("<dev string:x2cb>" + augmented_impact_fx + "<dev string:xf8>" + self.origin[0] + "<dev string:x9a>" + self.origin[1] + "<dev string:x9a>" + self.origin[2]);
  }

  self function_2138c62(fx_data.var_fff670ab, damage_data, var_b33be77);
}

function private function_a4507e23(fx_ent, augmented_impact_fx, lifetime, damage_data) {
  if(lifetime > float(function_60d95f53()) / 1000) {
    wait lifetime;
  }

  if(isDefined(fx_ent) && !isremovedentity(fx_ent)) {
    fx_ent delete();
  }

  level.var_8a1c2b55.var_6a01400c--;
  arrayremovevalue(level.var_8a1c2b55.var_f782e821[augmented_impact_fx], damage_data, 0);

  if(isDefined(self) && !isremovedentity(self)) {
    arrayremovevalue(self.var_8a1c2b55.var_33c88c75, damage_data.var_7c5043e3, 0);
  }
}

function private function_479d351(start_sound, loop_sound, end_sound, position, lifetime, fade_time) {
  if((isDefined(start_sound) ? start_sound : "") != "") {
    sound_ent = spawn("script_origin", position);
    sound_ent playSound(start_sound);
  }

  if((isDefined(loop_sound) ? loop_sound : "") != "") {
    if(!isDefined(sound_ent)) {
      sound_ent = spawn("script_origin", position);
    }

    sound_ent playLoopSound(loop_sound);
  }

  if(lifetime > 0) {
    wait lifetime;

    if((isDefined(start_sound) ? start_sound : "") != "") {
      sound_ent stopsound(start_sound);
    }

    if((isDefined(loop_sound) ? loop_sound : "") != "") {
      if(isDefined(fade_time)) {
        sound_ent stoploopsound(fade_time);
      } else {
        sound_ent stoploopsound();
      }
    }

    if((isDefined(end_sound) ? end_sound : "") != "") {
      if(!isDefined(sound_ent)) {
        sound_ent = spawn("script_origin", position);
      }

      sound_ent playsoundwithnotify(end_sound, "sound_end");
      sound_ent waittill(#"sound_end");
      waitframe(1);
      sound_ent delete();
      return;
    }

    if(isDefined(sound_ent)) {
      waitframe(1);
      sound_ent delete();
    }
  }
}

function private function_9dce67f(end_effect, var_4241f357, delay, position, forward) {
  if(delay > float(function_60d95f53()) / 1000) {
    wait delay;
  }

  var_d0ee869b = spawnfx(end_effect, position, forward);
  triggerfx(var_d0ee869b);
  wait var_4241f357;
  var_d0ee869b delete();
}

function private function_f80632da(range, var_2b88ddd3, attacker, position, forward) {
  if(range > 0) {
    var_ff38f326 = attacker getenemiesinradius(position, range);

    foreach(var_f39b1a24 in var_ff38f326) {
      mins = var_f39b1a24 getabsmins();
      maxs = var_f39b1a24 getabsmaxs();
      var_4ead9840 = (mins + maxs) / 2;
      var_80b482af = vectorNormalize(var_4ead9840 - position);
      dot = vectordot(forward, var_80b482af);

      if(dot > var_2b88ddd3) {
        return var_80b482af;
      }
    }
  }

  return forward;
}

function private function_7f273dfd(var_f5411e2, position, normal, lifetime) {
  if(isDefined(var_f5411e2)) {
    var_fc9e755a = getscriptbundle(var_f5411e2);

    if(isDefined(var_fc9e755a) && isDefined(var_fc9e755a.settings) && var_fc9e755a.settings.size > 0) {
      if(!isDefined(var_fc9e755a.delay)) {
        var_fc9e755a.delay = 0;
      }

      if(var_fc9e755a.delay > 0) {
        wait var_fc9e755a.delay;
        lifetime -= var_fc9e755a.delay;
      }

      var_917c5c76 = undefined;

      foreach(settings in var_fc9e755a.settings) {
        var_917c5c76 = function_db7de647(var_917c5c76, settings, position, normal, lifetime);
      }

      if(isDefined(var_917c5c76)) {
        var_917c5c76 delete();
      }
    }
  }
}

function private function_db7de647(var_917c5c76, settings, position, normal, var_9861703a) {
  if(!isDefined(settings.time)) {
    settings.time = 0;
  }

  if(!isDefined(settings.lerp_time)) {
    settings.lerp_time = 0;
  }

  if(!isDefined(settings.radius)) {
    settings.radius = 0;
  }

  if(!isDefined(settings.forward_offset)) {
    settings.forward_offset = 0;
  }

  if(!isDefined(settings.z_offset)) {
    settings.z_offset = 0;
  }

  if(!isDefined(var_917c5c76)) {
    var_917c5c76 = spawn("script_origin", position + normal * settings.forward_offset + (0, 0, settings.z_offset));
    var_917c5c76.radius = settings.radius;

    var_917c5c76 thread function_1a4bd745();
  } else if(settings.lerp_time > float(function_60d95f53()) / 1000) {
    var_917c5c76 moveTo(position + normal * settings.forward_offset + (0, 0, settings.z_offset), settings.lerp_time);
    start_radius = var_917c5c76.radius;
    time = 0;

    while(time <= settings.lerp_time) {
      var_917c5c76.radius = lerpfloat(start_radius, settings.radius, time / settings.lerp_time);
      fxblocksight(var_917c5c76, var_917c5c76.radius);
      waitframe(1);
      time += float(function_60d95f53()) / 1000;
    }

    var_917c5c76.radius = settings.radius;
    fxblocksight(var_917c5c76, var_917c5c76.radius);
  }

  var_917c5c76.origin = position + normal * settings.forward_offset + (0, 0, settings.z_offset);
  var_917c5c76.radius = settings.radius;
  fxblocksight(var_917c5c76, var_917c5c76.radius);
  end_time = (is_true(settings.var_6e390e3c) ? settings.time * var_9861703a : settings.time) - settings.lerp_time;

  if(end_time >= float(function_60d95f53()) / 1000) {
    wait end_time;
  }

  return var_917c5c76;
}

function private function_1a4bd745() {
  self endon(#"deleted");

  while(isDefined(self) && !isremovedentity(self)) {
    if(getdvarint(#"hash_3f5a3042d616052b", 0)) {
      if(self.radius > 0) {
        sphere(self.origin, self.radius, (0, 0, 1), 0.5, 0, 20, 1);
      }
    }

    waitframe(1);
  }
}