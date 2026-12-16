/*********************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_neptune\zombie_neptune_metabones.gsc
*********************************************************************************/

#using scripts\asm\asm;
#using scripts\common\math;
#using scripts\common\metabone;
#using scripts\common\utility;

#namespace zombie_neptune_metabones;

function autoexec main() {
  metabone::function_cd947f1a3391c065("zombie_neptune", &on_metabone_destroyed);
}

function function_560e7a5677995fc2() {
  metabone::function_b68bd9932f284448(&function_72d6e080cafd882d);
  self.var_d5052deab7289da6 = [];
  self.var_b63aefdfe2e61f53 = [];
  self.var_9f60afb8d88a7c76 = 0;

  for(i = 1; i <= 8; i++) {
    metabone_name = "body_weakpoint" + i;
    self.var_d5052deab7289da6[self.var_d5052deab7289da6.size] = metabone_name;
  }

  thread function_310e1b9de6c95097();
  self.var_f9fea550f453e62 = arraycopy(self.var_d5052deab7289da6);
  function_beba47dca93e09e1("armored");
}

function function_bc9300a17f3a6e6e(boss, target, phase) {
  for(index = 1; index <= 8; index++) {
    metabone_name = "body_weakpoint" + index;

    if(boss) {
      armorstate = boss getscriptablepartstate(metabone_name);
      array = strtok(armorstate, "_");
      prefix = "";

      for(i = 0; i < array.size - 1; i++) {
        prefix += array[i] + "_";
      }

      if(prefix == "") {
        newstate = "off";
      } else {
        if(prefix != "armored_" && !issubstr(prefix, "loop")) {
          prefix += "loop_";
        }

        newstate = prefix + phase;
      }
    } else {
      newstate = "armored_" + phase;
    }

    if(getdvarint(@ "hash_3bec80bca38c2a91", 0)) {
      logstring("<dev string:x24>" + metabone_name + "<dev string:x45>" + newstate);
    }

    target utility::function_7c10ea82c1e305b8(metabone_name, newstate);
  }
}

function private on_metabone_destroyed(params) {
  self endon(#"death");
  metabone_name = params.metabone_name;

  if(!self getscriptablehaspart(metabone_name)) {
    assertmsg("<dev string:x4e>" + metabone_name);
    return;
  }

  metabone_state = metabone::function_81906360882441d4(metabone_name);
  self.var_9f60afb8d88a7c76 += 1;

  if(metabone_state == "exposed") {
    assertmsg("<dev string:x79>");
  } else if(self.var_cf371dcf33e0228f && self.var_cf371dcf33e0228f == metabone_name) {
    self setscriptablepartstate(self.var_cf371dcf33e0228f, "weakpoint_exposed" + "_" + self.var_c1a14ef3b76e22c5);
    metabone::set_metabone_state(self.var_cf371dcf33e0228f, "exposed");
    metabone::function_169ab69956ed127(metabone_name, 1);
    self.var_b63aefdfe2e61f53[self.var_b63aefdfe2e61f53.size] = self.var_cf371dcf33e0228f;
  } else {
    self.var_bc14de8b9f663bc[metabone_name] setscriptablepartstate("armor", "destroyed");
    self setscriptablepartstate(metabone_name, "armor_destroyed" + "_" + self.var_c1a14ef3b76e22c5);
    metabone::set_metabone_state(metabone_name, "destroyed");
    metabone::function_169ab69956ed127(metabone_name, 0);
    self.var_f9fea550f453e62 = arrayremove(self.var_f9fea550f453e62, metabone_name);

    if(!self.var_cf371dcf33e0228f && function_f1b950ac8141db57() && self.var_f9fea550f453e62.size > 0) {
      var_f945b4c9ad59cbb4 = [];

      foreach(armor in self.var_f9fea550f453e62) {
        self.var_bc14de8b9f663bc[armor] disableaimassist();

        if(!arraycontains(self.var_b63aefdfe2e61f53, armor)) {
          var_f945b4c9ad59cbb4[var_f945b4c9ad59cbb4.size] = armor;
        }
      }

      self.var_cf371dcf33e0228f = utility::array_random(var_f945b4c9ad59cbb4);
      self.var_bc14de8b9f663bc[self.var_cf371dcf33e0228f] enableaimassist();
    } else {
      self.var_bc14de8b9f663bc[metabone_name] disableaimassist();
      var_e238563c60c9573b = math::lerp_fraction(self.var_bc14de8b9f663bc.size, 0, self.var_f9fea550f453e62.size);
      var_d9fb50065e63b655 = math::lerp(0.2, 0.6, var_e238563c60c9573b);

      foreach(var_31d2ba3f834f13d8 in self.var_f9fea550f453e62) {
        if(var_31d2ba3f834f13d8 != self.var_cf371dcf33e0228f) {
          var_cf5c37be5c9c2925 = metabone::function_906751e54d1bf5b3(var_31d2ba3f834f13d8) * var_d9fb50065e63b655;
          metabone::damage_metabone(var_31d2ba3f834f13d8, var_cf5c37be5c9c2925, params.eattacker, params.einflictor, params.vdir);
        }
      }
    }
  }

  if(isalive(self) && !self.var_69bdeb508231beb4 && (!isDefined(self.var_32321bd0fe655f49) || utility::time_has_passed(self.var_32321bd0fe655f49, 8))) {
    switch (metabone_name) {
      case #"hash_1afba0948a426523":
      case #"hash_1afba1948a4266b6":
      case #"hash_1afba2948a426849":
      case #"hash_1afba3948a4269dc":
        self function_786bb6aa1b76c7ee("right_armor_break", 0);
        break;
      case #"hash_1afba4948a426b6f":
      case #"hash_1afba5948a426d02":
      case #"hash_1afba6948a426e95":
      case #"hash_1afba7948a427028":
        self function_786bb6aa1b76c7ee("right_armor_break", 1);
        break;
      default:
        self function_786bb6aa1b76c7ee("right_armor_break", 1);
        break;
    }

    asm::function_7256f5ba459c840b("armor_break_pain_in");
    self.var_32321bd0fe655f49 = gettime();
  }
}

function function_2d3088008b607d2e() {
  foreach(metabone_info in self.metabones.info) {
    metabone_info.var_9001c14ad8db7425 = undefined;
  }

  foreach(metabone_name in self.var_d5052deab7289da6) {
    metabone::function_50a0af5f47ae9a88(metabone_name);
    self setscriptablepartstate(metabone_name, "armored" + "_" + self.var_c1a14ef3b76e22c5);
  }

  function_beba47dca93e09e1("armored");
  self.var_f9fea550f453e62 = arraycopy(self.var_d5052deab7289da6);
  self.var_cf371dcf33e0228f = undefined;
  self.var_9f60afb8d88a7c76 = 0;
}

function function_d286636322b37fb() {
  if(self.var_cf371dcf33e0228f) {
    self setscriptablepartstate(self.var_cf371dcf33e0228f, "weakpoint_destroyed" + "_" + self.var_c1a14ef3b76e22c5);
    metabone::set_metabone_state(self.var_cf371dcf33e0228f, "destroyed");
    metabone::function_169ab69956ed127(self.var_cf371dcf33e0228f, 0);
    self.var_bc14de8b9f663bc[self.var_cf371dcf33e0228f] disableaimassist();
    self.var_cf371dcf33e0228f = undefined;
  }
}

function function_c35ccbc3b1fbcab9() {
  foreach(metabone_name in self.var_d5052deab7289da6) {
    self setscriptablepartstate(metabone_name, "off");
    metabone::set_metabone_state(metabone_name, "destroyed");
    metabone::function_169ab69956ed127(metabone_name, 0);
  }
}

function private function_310e1b9de6c95097() {
  self endon(#"death");
  self waittill(#"zombie_asm_init_finished");
  var_bc14de8b9f663bc = [];
  var_a47b68258c6574a9 = metabone::get_metabones_def(self.metabones.bundle_name);

  foreach(metabone in var_a47b68258c6574a9.metabones) {
    if(isDefined(metabone.tags)) {
      foreach(tag in metabone.tags) {
        tagorigin = self gettagorigin(tag.tagname);
        var_d0c463afc32fb294 = utility::spawn_model("sat_neptune_armor_piece_ping", tagorigin, self.angles);
        var_d0c463afc32fb294 linkTo(self, tag.tagname, (0, 0, 0), (0, 0, 0));
        var_d0c463afc32fb294.tagname = tag.tagname;
        var_d0c463afc32fb294 enableaimassist();
        var_d0c463afc32fb294 setscriptablepartstate("armor", "armored");
        var_bc14de8b9f663bc[metabone.name] = var_d0c463afc32fb294;
      }
    }
  }

  self.var_bc14de8b9f663bc = var_bc14de8b9f663bc;
}

function function_4b681aa0314b80e3() {
  foreach(metabone_name in self.var_d5052deab7289da6) {
    self.var_bc14de8b9f663bc[metabone_name] delete();
  }
}

function function_4f4390eb16a079e7() {
  foreach(metabone_name in self.var_d5052deab7289da6) {
    self.var_bc14de8b9f663bc[metabone_name] setscriptablepartstate("armor", "off");
    self.var_bc14de8b9f663bc[metabone_name] disableaimassist();
  }
}

function function_df24f103eff2798b() {
  foreach(metabone_name in self.var_d5052deab7289da6) {
    self.var_bc14de8b9f663bc[metabone_name] setscriptablepartstate("armor", "armored");
    self.var_bc14de8b9f663bc[metabone_name] enableaimassist();
  }
}

function private function_beba47dca93e09e1(state) {
  foreach(metabone_name in self.var_d5052deab7289da6) {
    metabone::set_metabone_state(metabone_name, state);

    if(state == "destroyed") {
      metabone::function_169ab69956ed127(metabone_name, 0);
      continue;
    }

    metabone::function_169ab69956ed127(metabone_name, 1);
  }
}

function private function_f1b950ac8141db57() {
  if(self.var_c1a14ef3b76e22c5 == 1 && self.var_9f60afb8d88a7c76 / self.var_d5052deab7289da6.size >= 0.2) {
    return true;
  } else if(self.var_c1a14ef3b76e22c5 == 2 && self.var_9f60afb8d88a7c76 / self.var_d5052deab7289da6.size >= 0.33) {
    return true;
  } else if(self.var_c1a14ef3b76e22c5 == 3 && self.var_9f60afb8d88a7c76 / self.var_d5052deab7289da6.size >= 0.5) {
    return true;
  }

  return false;
}

function private function_72d6e080cafd882d(dmgstruct) {
  if(self getaiblackboarddynamic("immune")) {
    return;
  }

  if(!(isDefined(dmgstruct.shitloc) && isDefined(dmgstruct.vpoint)) || !(isDefined(self.metabones) && isDefined(self.metabones.info))) {
    return;
  }

  if(dmgstruct.vpoint == self.origin) {
    return;
  }

  if(!isDefined(self.var_dc2c5d4cc5e1cf2)) {
    self.var_dc2c5d4cc5e1cf2 = [];
  }

  for(i = 1; i <= 3; i++) {
    if(!isDefined(self.var_dc2c5d4cc5e1cf2[i])) {
      self.var_dc2c5d4cc5e1cf2[i] = [];
    }
  }

  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;

  if(self.var_dc2c5d4cc5e1cf2[self.var_c1a14ef3b76e22c5].size <= 0) {
    for(i = 0; i < 8; i++) {
      tag_name = settings.var_2b27e7b88333b576[self.var_c1a14ef3b76e22c5 - 1].hitdata[i].tagname;
      radius = settings.var_2b27e7b88333b576[self.var_c1a14ef3b76e22c5 - 1].hitdata[i].radius;
      penetration = settings.var_2b27e7b88333b576[self.var_c1a14ef3b76e22c5 - 1].hitdata[i].penetrationdist;
      self.var_dc2c5d4cc5e1cf2[self.var_c1a14ef3b76e22c5][tag_name] = {
        #penetration: penetration, #radius: radius
      };
    }
  }

  var_b821210149628c2f = undefined;
  var_3a114e8cd22bc712 = undefined;
  metabones = metabone::get_metabones_def(self.metabones.bundle_name);
  var_390a0a50a177ab79 = 0;

  foreach(metabone in metabones.metabones) {
    if(var_390a0a50a177ab79) {
      break;
    }

    if(isDefined(metabone.tags)) {
      foreach(tag in metabone.tags) {
        var_d43ad5893f3bc32 = self.var_dc2c5d4cc5e1cf2[self.var_c1a14ef3b76e22c5];

        if(self.var_cf371dcf33e0228f == metabone.name) {
          radius = var_d43ad5893f3bc32[tag.tagname].radius * 2;
        } else {
          radius = var_d43ad5893f3bc32[tag.tagname].radius;
        }

        penetration = var_d43ad5893f3bc32[tag.tagname].penetration;
        tag_origin = self gettagorigin(tag.tagname);

        if(dmgstruct.sweapon.ismelee || dmgstruct.sweapon.classname == "rocketlauncher" || dmgstruct.sweapon.classname == "beam") {
          var_16023fbab228140e = 5;
          var_fc739b97df0003f6 = dmgstruct.eattacker getEye();
          var_55bb2e2063ffccca = vectorNormalize(dmgstruct.vpoint - var_fc739b97df0003f6);
          var_e18bcd2deabadeeb = var_55bb2e2063ffccca * penetration * var_16023fbab228140e;
          final_pos = dmgstruct.vpoint + var_e18bcd2deabadeeb;
        } else {
          final_pos = dmgstruct.vpoint + dmgstruct.vdir * penetration;
        }

        if(!math::segmentvssphere(dmgstruct.vpoint, final_pos, tag_origin, radius)) {
          continue;
        }

        if(!isDefined(var_b821210149628c2f) || distancesquared(dmgstruct.vpoint, tag_origin) < distancesquared(dmgstruct.vpoint, var_3a114e8cd22bc712)) {
          var_b821210149628c2f = metabone.name;
          var_3a114e8cd22bc712 = tag_origin;
          var_3de89d96d0db610 = self gettagangles(tag.tagname);
          var_2a08a6acd5b8e750 = self.var_cf371dcf33e0228f == var_b821210149628c2f && metabone::function_81906360882441d4(var_b821210149628c2f) == "exposed";

          if(var_2a08a6acd5b8e750) {
            var_390a0a50a177ab79 = 1;
            break;
          }
        }
      }
    }
  }

  if(var_b821210149628c2f == "body_weakpoint5" || var_b821210149628c2f == "body_weakpoint6") {
    var_d4ff70079867cf67 = 0;
    forwardvec = anglesToForward(self.angles);

    if(isDefined(dmgstruct.vdir) && vectordot(dmgstruct.vdir, forwardvec) > var_d4ff70079867cf67) {
      return;
    }
  }

  var_fb125ccba64d5592 = issubstr(dmgstruct.sweapon.basename, "ww_ruby");

  if(var_fb125ccba64d5592 && !var_b821210149628c2f) {
    if(randomfloat(1) < 0.5) {
      var_d809c271840dcc1b = function_2ef55522054544ef(dmgstruct.vpoint, metabones);

      if(var_d809c271840dcc1b) {
        var_b821210149628c2f = var_d809c271840dcc1b.name;
      }
    }
  }

  if(var_390a0a50a177ab79 && isDefined(var_3a114e8cd22bc712) && isDefined(var_3de89d96d0db610)) {
    thread function_f95b85ccdaa2265e(var_b821210149628c2f, var_3a114e8cd22bc712, var_3de89d96d0db610);
  }

  return var_b821210149628c2f;
}

function private function_2ef55522054544ef(point, metabones) {
  closest = undefined;
  closest_dist = undefined;

  foreach(metabone in metabones.metabones) {
    if(!isDefined(metabone.tags)) {
      continue;
    }

    if(metabone::function_81906360882441d4(metabone.name) != "armored") {
      continue;
    }

    foreach(tag in metabone.tags) {
      tag_name = tag.tagname;
      tag_origin = self gettagorigin(tag_name);

      if(!isDefined(tag_origin)) {
        continue;
      }

      dist = distance(point, tag_origin);

      if(!isDefined(closest_dist) || closest_dist < dist) {
        closest_dist = dist;
        closest = metabone;
      }
    }
  }

  return closest;
}

function function_f95b85ccdaa2265e(var_b821210149628c2f, var_3a114e8cd22bc712, var_3de89d96d0db610) {
  level endon(#"game_ended");
  var_ae33a447d77e0c96 = spawnscriptable("scriptable_zombie_neptune_weakpoint_impact", var_3a114e8cd22bc712, var_3de89d96d0db610);

  if(var_ae33a447d77e0c96) {
    var_ae33a447d77e0c96 setscriptablepartstate("weakpoint_impact", "on_" + self.var_c1a14ef3b76e22c5);
  }

  wait 1;
  var_ae33a447d77e0c96 freescriptable();
}

function function_70c027ae72258c9e(metabone_name, state) {
  level.zombie_neptune metabone::function_50a0af5f47ae9a88(metabone_name);
  level.zombie_neptune setscriptablepartstate(metabone_name, state + "<dev string:xcd>" + level.zombie_neptune.var_c1a14ef3b76e22c5);
}

# /