/***********************************************
 * Decompiled by Ate47 and Edited by SyndiShanX
 * Script: hashed\script_19265f2f02fde4af.csc
***********************************************/

#using scripts\core_common\array_shared;
#using scripts\core_common\system_shared;
#using scripts\core_common\util_shared;

#namespace augmented_impact_fx;

function private autoexec __init__system__() {
  system::register(#"augmented_impact_fx", &preinit, undefined, undefined, undefined);
}

function private preinit() {
  level.var_8a1c2b55 = spawnStruct();
  level.var_8a1c2b55.var_6a01400c = 0;
  level.var_8a1c2b55.var_f782e821 = [];
  level.var_8a1c2b55.templates = [];
  var_2fe0d693 = getEntArray(0, "script_model_augmented_impact_fx", "variantname");
  array::thread_all(var_2fe0d693, &_think, 0);

  setDvar(#"hash_168747d9fbaa6a48", 0);
  setDvar(#"hash_312f96d76ca3d249", 0);
  setDvar(#"hash_2a6bc2c12ee6a9b4", 0);
  setDvar(#"hash_4557e9caba02e597", 0);
}

function private _think(local_client_num) {
  self endon(#"death", #"hash_44a5d69960a8b32c", #"hash_7cc4a540f68c1e3f");

  if(!isDefined(self.augmented_impact_fx)) {
    println("<dev string:x38>" + self.origin[0] + "<dev string:x9a>" + self.origin[1] + "<dev string:x9a>" + self.origin[2]);
    return;
  }

  self.notifyonbulletimpact = 1;

  if(!isDefined(self.augmented_impact_fx_bounds_fraction)) {
    self.augmented_impact_fx_bounds_fraction = (0.75, 0.75, 0.75);
  } else if(!isvec(self.augmented_impact_fx_bounds_fraction)) {
    self.augmented_impact_fx_bounds_fraction = (self.augmented_impact_fx_bounds_fraction, self.augmented_impact_fx_bounds_fraction, self.augmented_impact_fx_bounds_fraction);
  }

  data = spawnStruct();
  data.var_afb7f7ec = [];

  if(isDefined(self.target)) {
    data.var_afb7f7ec = getEntArray(local_client_num, self.target, "targetname");
  }

  if(isDefined(self.augmented_impact_fx_template) && !isDefined(level.var_8a1c2b55.templates[self.augmented_impact_fx_template])) {
    var_4edf0398 = spawnStruct();
    var_4edf0398.var_1e4697f4 = getEntArray(local_client_num, self.augmented_impact_fx_template, "targetname");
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
    damage_data = self waittill(#"damage");
    self function_2138c62(local_client_num, self.augmented_impact_fx, damage_data);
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
      data.var_78e64a1a -= fx_data.var_d85a87b / 60 * 0.016 * data.var_33c88c75.size;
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

function private function_2138c62(local_client_num, augmented_impact_fx, damage_data, var_b33be77) {
  if(level.var_8a1c2b55.var_6a01400c >= 50) {
    if(getdvarint(#"hash_312f96d76ca3d249", 0)) {
      println("<dev string:xc2>" + augmented_impact_fx + "<dev string:xf1>" + self.origin[0] + "<dev string:x9a>" + self.origin[1] + "<dev string:x9a>" + self.origin[2]);
    }

    return;
  }

  if(!isPlayer(damage_data.attacker) || damage_data.mod != "MOD_PISTOL_BULLET" && damage_data.mod != "MOD_RIFLE_BULLET" && damage_data.mod != "MOD_PROJECTILE") {
    if(getdvarint(#"hash_312f96d76ca3d249", 0)) {
      if(!isPlayer(damage_data.attacker)) {
        println("<dev string:xfa>" + damage_data.attacker + "<dev string:x122>" + augmented_impact_fx + "<dev string:xf1>" + self.origin[0] + "<dev string:x9a>" + self.origin[1] + "<dev string:x9a>" + self.origin[2]);
        return;
      }

      println("<dev string:x137>" + damage_data.mod + "<dev string:x162>" + augmented_impact_fx + "<dev string:xf1>" + self.origin[0] + "<dev string:x9a>" + self.origin[1] + "<dev string:x9a>" + self.origin[2]);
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
      println("<dev string:x178>" + self.origin[0] + "<dev string:x9a>" + self.origin[1] + "<dev string:x9a>" + self.origin[2]);
    }

    return;
  }

  if((isDefined(fx_data.effect) ? fx_data.effect : "") == "") {
    if(getdvarint(#"hash_312f96d76ca3d249", 0)) {
      println("<dev string:x1c3>" + augmented_impact_fx + "<dev string:xf1>" + self.origin[0] + "<dev string:x9a>" + self.origin[1] + "<dev string:x9a>" + self.origin[2]);
    }

    return;
  }

  data = self.var_8a1c2b55;

  if(!isDefined(var_b33be77)) {
    var_b33be77 = [];
  }

  var_b33be77[var_b33be77.size] = augmented_impact_fx;

  if(data.var_33c88c75.size < (isDefined(fx_data.var_9d47943c) ? fx_data.var_9d47943c : 1) && level.var_8a1c2b55.var_f782e821[augmented_impact_fx].size < (isDefined(fx_data.var_404a7d1) ? fx_data.var_404a7d1 : 1)) {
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
          println("<dev string:x1fb>" + dist + "<dev string:x237>" + augmented_impact_fx + "<dev string:xf1>" + self.origin[0] + "<dev string:x9a>" + self.origin[1] + "<dev string:x9a>" + self.origin[2]);
        }

        self function_2138c62(local_client_num, fx_data.var_fff670ab, damage_data, var_b33be77);
        return;
      }
    }

    var_7670388f = 1;

    if(!isDefined(fx_data.max_angle)) {
      fx_data.max_angle = 0;
    }

    if(!isDefined(fx_data.min_angle)) {
      fx_data.min_angle = 0;
    }

    if(fx_data.min_angle > 0 || fx_data.max_angle < 180) {
      angle = acos(vectordot(damage_data.direction, (0, 0, 1)));
      var_7670388f = angle >= fx_data.min_angle && angle <= fx_data.max_angle;
    }

    if(!var_7670388f) {
      if(getdvarint(#"hash_312f96d76ca3d249", 0)) {
        println("<dev string:x23f>" + angle + "<dev string:x237>" + augmented_impact_fx + "<dev string:xf1>" + self.origin[0] + "<dev string:x9a>" + self.origin[1] + "<dev string:x9a>" + self.origin[2]);
      }

      self function_2138c62(local_client_num, fx_data.var_fff670ab, damage_data, var_b33be77);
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
      position = var_4edf0398.var_4ecc769d + rotatepoint((damage_data.position - self.origin) / self.scale, var_4edf0398.reference_angles - self.angles);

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
      forward = damage_data.direction;

      if((isDefined(fx_data.var_f9ac1f46) ? fx_data.var_f9ac1f46 : 0) > 0) {
        offset = forward + perpendicularvector(forward) * tan(fx_data.var_f9ac1f46) * randomfloat(1);
        offset = rotatepointaroundaxis(offset, forward, randomfloatrange(0, 360));
        forward = vectorNormalize(offset);

        if(getdvarint(#"hash_168747d9fbaa6a48", 0)) {
          iprintlnbold(acos(vectordot(damage_data.direction, forward)));
        }
      }

      effect_id = playFX(local_client_num, fx_data.effect, damage_data.position, forward);
      lifetime = fx_data.lifetime;

      if((isDefined(fx_data.var_3478ebdf) ? fx_data.var_3478ebdf : 0) > 0) {
        lifetime += randomfloat(fx_data.var_3478ebdf);
      }

      var_d017fb86 = "augmented_impact_fx_" + damage_data.var_7c5043e3;
      self thread function_479d351(local_client_num, fx_data.start_sound, fx_data.loop_sound, fx_data.end_sound, damage_data.position, lifetime, fx_data.var_d560194f, var_d017fb86);

      if(lifetime > 0) {
        self thread function_a4507e23(local_client_num, effect_id, augmented_impact_fx, lifetime, damage_data, var_d017fb86);

        if(isDefined(fx_data.end_effect) && isDefined(fx_data.var_4241f357)) {
          self thread function_9dce67f(local_client_num, fx_data.end_effect, fx_data.var_4241f357, isDefined(fx_data.var_3ee57e0e) ? fx_data.var_3ee57e0e : 0, damage_data.position, forward, var_d017fb86);
        }
      }

      if(is_true(self.send_notify)) {
        self notify(#"hash_49d7b379138ff899", {
          #position: damage_data.position, #forward: forward
        });
      }

      if((isDefined(fx_data.debounce) ? fx_data.debounce : 0) > 0) {
        wait fx_data.debounce;
      }
    }

    return;
  }

  if(getdvarint(#"hash_312f96d76ca3d249", 0)) {
    println("<dev string:x279>" + augmented_impact_fx + "<dev string:xf1>" + self.origin[0] + "<dev string:x9a>" + self.origin[1] + "<dev string:x9a>" + self.origin[2]);
  }

  self function_2138c62(local_client_num, fx_data.var_fff670ab, damage_data, var_b33be77);
}

function private function_a4507e23(local_client_num, effect_id, augmented_impact_fx, lifetime, damage_data, var_d017fb86) {
  util::function_e532f5da(lifetime, self, "death", self, var_d017fb86);
  stopfx(local_client_num, effect_id);
  level.var_8a1c2b55.var_6a01400c--;
  arrayremovevalue(level.var_8a1c2b55.var_f782e821[augmented_impact_fx], damage_data, 0);

  if(isDefined(self) && !isremovedentity(self)) {
    arrayremovevalue(self.var_8a1c2b55.var_33c88c75, damage_data.var_7c5043e3, 0);
  }

  self notify(var_d017fb86);
}

function private function_479d351(local_client_num, start_sound, loop_sound, end_sound, position, lifetime, fade_time, var_d017fb86) {
  if((isDefined(start_sound) ? start_sound : "") != "") {
    self playSound(local_client_num, start_sound, position);
  }

  if((isDefined(loop_sound) ? loop_sound : "") != "") {
    loop_sound_ent = spawn(local_client_num, position, "script_origin");
    var_5b4f9682 = loop_sound_ent playLoopSound(loop_sound);
  }

  if(lifetime > 0) {
    util::function_e532f5da(lifetime, self, "death", self, var_d017fb86);

    if(isDefined(self) && (isDefined(end_sound) ? end_sound : "") != "") {
      self playSound(local_client_num, end_sound, position);
    }

    if(isDefined(loop_sound_ent)) {
      loop_sound_ent stoploopsound(var_5b4f9682, fade_time);
      waitframe(1);
      loop_sound_ent delete();
    }
  }
}

function private function_9dce67f(local_client_num, end_effect, var_4241f357, delay, position, forward, var_d017fb86) {
  self waittill(#"death", var_d017fb86);

  if(isDefined(self)) {
    if(delay > 0.016) {
      wait delay;
    }

    effect_id = playFX(local_client_num, end_effect, position, forward);
    wait var_4241f357;
    stopfx(local_client_num, effect_id);
  }
}