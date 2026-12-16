/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3233cd241127112b.gsc
**********************************************/

#using script_3d224bcd5ba96094;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\metabone;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace namespace_af6379f1aba0301c;

function autoexec main() {
  var_fb56e56d94279338 = "zombie_triton";
  metabone::function_cd947f1a3391c065(var_fb56e56d94279338, &on_metabone_destroyed);
}

function init_metabones() {
  metabone::function_b68bd9932f284448(&function_878defb2094ca43a);
  self.var_84af6092b98e204d = 0.08;
  thread function_310e1b9de6c95097();
  callback::add("on_zombie_ai_killed", &function_f5806ab6e06514f1);
}

function private function_310e1b9de6c95097() {
  self endon(#"death");
  self waittill(#"zombie_asm_init_finished");
  var_35e27aaa3934f43c = [];
  var_a47b68258c6574a9 = metabone::get_metabones_def(self.metabones.bundle_name);

  var_865421e311a1b382 = getdvarint(@ "hash_76ca568d9a385772", 0);

  foreach(metabone in var_a47b68258c6574a9.metabones) {
    if(isDefined(metabone.tags)) {
      foreach(tag in metabone.tags) {
        if(tag.tagname == "j_knee_le" || tag.tagname == "j_knee_ri") {
          continue;
        }

        tagorigin = self gettagorigin(tag.tagname);
        var_a118202a384529bb = utility::spawn_model("c_t10_triton_armor_piece_ping", tagorigin, self.angles);

        if(tag.tagname == "j_spine4") {
          var_d802fcb8be42d43a = (10, 0, 0);
        } else if(tag.tagname == "j_ankle_le" || tag.tagname == "j_ankle_ri") {
          var_d802fcb8be42d43a = (0, -20, 0);
        } else if(tag.tagname == "j_wrist_le" || tag.tagname == "j_wrist_ri") {
          var_d802fcb8be42d43a = (-25, 0, 0);
        } else {
          var_d802fcb8be42d43a = (0, 0, 0);
        }

        var_a118202a384529bb linkTo(self, tag.tagname, var_d802fcb8be42d43a, (0, 0, 0));
        var_a118202a384529bb.tagname = tag.tagname;
        var_a118202a384529bb enableaimassist();
        var_a118202a384529bb setscriptablepartstate("armor", "armored");
        var_35e27aaa3934f43c[metabone.name] = var_a118202a384529bb;

        if(var_865421e311a1b382) {
          thread function_543e4811689c99e6(var_a118202a384529bb);
        }
      }
    }
  }

  self.var_d609e53af6fe370f = var_35e27aaa3934f43c;
}

function private function_878defb2094ca43a(dmgstruct) {
  if(self.var_fa202e3c1b788e39) {
    return;
  }

  if(!(isDefined(dmgstruct.shitloc) && isDefined(dmgstruct.vpoint)) || !(isDefined(self.metabones) && isDefined(self.metabones.info))) {
    return;
  }

  if(dmgstruct.vpoint == self.origin) {
    return;
  }

  var_4dd08761c0225cab = undefined;

  if(metabone::function_81906360882441d4("armored_chest") == "weakspot") {
    if(dmgstruct.shitloc == "torso_upper") {
      var_4dd08761c0225cab = "armored_chest";
    } else if(dmgstruct.shitloc == "torso_lower") {
      return;
    }
  } else if(dmgstruct.sweapon.ismelee || dmgstruct.sweapon.classname == "rocketlauncher" || dmgstruct.sweapon.classname == "beam") {
    var_16023fbab228140e = 5;
    var_a47b68258c6574a9 = metabone::get_metabones_def(self.metabones.bundle_name);

    if(!issentient(dmgstruct.eattacker)) {
      return;
    }

    eyepos = dmgstruct.eattacker getEye();

    foreach(metabone in var_a47b68258c6574a9.metabones) {
      attackdir = vectorNormalize(dmgstruct.vpoint - eyepos);

      if(isDefined(metabone.tags)) {
        foreach(tag in metabone.tags) {
          tagorigin = self gettagorigin(tag.tagname);
          var_ef490ef4e6c474fc = attackdir * tag.penetrationdist * var_16023fbab228140e;

          if(tag.tagname == "j_wrist_le" || tag.tagname == "j_wrist_ri" || tag.tagname == "j_ankle_le" || tag.tagname == "j_ankle_ri" || tag.tagname == "j_spine4") {
            var_6f6d73aa3fe763e3 = 35;
          } else {
            var_6f6d73aa3fe763e3 = tag.radius;
          }

          if(!math::segmentvssphere(dmgstruct.vpoint, dmgstruct.vpoint + var_ef490ef4e6c474fc, tagorigin, var_6f6d73aa3fe763e3)) {
            continue;
          }

          if(!isDefined(var_4dd08761c0225cab)) {
            var_4dd08761c0225cab = metabone.name;
            var_4cecce0b1dc714da = tagorigin;
            continue;
          }

          if(isDefined(tagorigin) && isDefined(var_4cecce0b1dc714da) && distancesquared(dmgstruct.vpoint, tagorigin) < distancesquared(dmgstruct.vpoint, var_4cecce0b1dc714da)) {
            var_4dd08761c0225cab = metabone.name;
            var_4cecce0b1dc714da = tagorigin;
          }
        }
      }

      if(isDefined(metabone.hitlocations) && !dmgstruct.sweapon.ismelee) {
        foreach(var_314d47cbd9001fec in metabone.hitlocations) {
          if(var_314d47cbd9001fec.hitlocation == dmgstruct.shitloc) {
            if(isDefined(var_314d47cbd9001fec.cosmaxangle) && isDefined(attackdir)) {
              var_8e30c68ae67b6db3 = anglesToForward(self.angles);
              var_3274af10db545eda = vectordot(var_8e30c68ae67b6db3, vectorNormalize(attackdir) * -1);

              if(var_3274af10db545eda < var_314d47cbd9001fec.cosmaxangle) {
                continue;
              }
            }

            var_4dd08761c0225cab = metabone.name;
            break;
          }
        }
      }
    }
  } else {
    var_4dd08761c0225cab = metabone::get_metabone_name(dmgstruct.shitloc, dmgstruct.partname, dmgstruct.vpoint, dmgstruct.vdir);
  }

  if(var_4dd08761c0225cab == "armored_chest") {
    var_d4ff70079867cf67 = 0;
    forwardvec = anglesToForward(self.angles);

    if(isDefined(dmgstruct.vdir) && vectordot(dmgstruct.vdir, forwardvec) > var_d4ff70079867cf67) {
      return;
    }
  }

  if(dmgstruct.sweapon.ismelee && !weapon::iswonderweapon(dmgstruct.sweapon) && isDefined(var_4dd08761c0225cab) && var_4dd08761c0225cab != "armored_leg_left" && var_4dd08761c0225cab != "armored_leg_right") {
    return;
  }

  return var_4dd08761c0225cab;
}

function private on_metabone_destroyed(params) {
  metabonename = params.metabone_name;

  if(metabone::function_30716bbed991d974(metabonename)) {
    if(metabonename == "armored_chest") {
      var_30a92b6d5b19c983 = self.var_d609e53af6fe370f["armored_chest"];

      if(!isDefined(self.var_21c6b300a9a67604) || self.var_21c6b300a9a67604 < 6) {
        self.var_16d41b4722b48383 = 1;
        var_30a92b6d5b19c983 delete();
        self.var_d609e53af6fe370f["armored_chest"] = undefined;
        metabone::set_metabone_state("armored_chest", "destroyed");
        metabone::function_169ab69956ed127("armored_chest", 1);
      } else {
        self.var_16d41b4722b48383 = 0;
        var_30a92b6d5b19c983 setscriptablepartstate("armor", "destroyed");
        metabone::set_metabone_state("armored_chest", "weakspot");
        metabone::function_169ab69956ed127("armored_chest", 1);
        utility::function_32b24db3127bff40("armored_chest", "destroyed_to_weakspot");
      }
    } else {
      metabone::set_metabone_state(metabonename, "destroyed");
      metabone::function_169ab69956ed127(metabonename, 1);
      var_d4d6c6567fc1b3c6 = self.var_d609e53af6fe370f[metabonename];
      var_d4d6c6567fc1b3c6 setscriptablepartstate("armor", "destroyed");

      if(!isDefined(self.var_40cabf7557edfc1e)) {
        self.var_40cabf7557edfc1e = 0;
      }

      self.var_40cabf7557edfc1e++;
    }

    if(!isDefined(self.var_21c6b300a9a67604) || self.var_21c6b300a9a67604 < 6) {
      utility::function_32b24db3127bff40(metabonename, "destroyed");
    }

    if(getdvarint(@ "hash_1d00233aa37ac01b", 1) && self._blackboard.var_606bf8ea1f70975d > 0 && isPlayer(params.eattacker)) {
      thread function_a71c5a60857f856f(params.eattacker);
    }

    self notify(#"hash_bef3912554e60b6c", metabonename);
  } else {
    if(metabonename != "armored_chest") {
      metabone::set_metabone_state(metabonename, "scarred");
      metabone::function_169ab69956ed127(metabonename, 1);
      utility::function_32b24db3127bff40(metabonename, "scarred");
      var_d4d6c6567fc1b3c6 = self.var_d609e53af6fe370f[metabonename];
      var_d4d6c6567fc1b3c6 delete();
      self.var_d609e53af6fe370f[metabonename] = undefined;
    }

    if(!isDefined(self.var_21c6b300a9a67604)) {
      self.var_21c6b300a9a67604 = 1;
    } else {
      self.var_21c6b300a9a67604++;

      if(self.var_21c6b300a9a67604 == 6 && metabone::function_81906360882441d4("armored_chest") == "destroyed") {
        self.var_16d41b4722b48383 = 0;
        metabone::set_metabone_state("armored_chest", "weakspot");
        metabone::function_169ab69956ed127("armored_chest", 1);
        var_ec39e14b313f6b5 = "j_spine4";
        tagorigin = self gettagorigin(var_ec39e14b313f6b5);
        var_30a92b6d5b19c983 = utility::spawn_model("c_t10_triton_armor_piece_ping", tagorigin, self.angles);
        var_30a92b6d5b19c983 linkTo(self, var_ec39e14b313f6b5, (0, 0, 0), (0, 0, 0));
        var_30a92b6d5b19c983.tagname = var_ec39e14b313f6b5;
        var_30a92b6d5b19c983 enableaimassist();
        var_30a92b6d5b19c983 setscriptablepartstate("armor", "destroyed");
        self.var_d609e53af6fe370f["armored_chest"] = var_30a92b6d5b19c983;
        utility::function_32b24db3127bff40("armored_chest", "weakspot");
      }
    }

    var_1dd6eab2991736a = self.var_84af6092b98e204d ?? 0.08;
    var_5ff17016a8f3f823 = self.maxhealth * var_1dd6eab2991736a;

    if(var_5ff17016a8f3f823 > self.maxhealth * 0.2) {
      var_5ff17016a8f3f823 = self.maxhealth * 0.08;
    }

    var_385c2870d4fd794a = function_beea7187adcc3291(metabonename);
    var_a47b68258c6574a9 = metabone::get_metabones_def(self.metabones.bundle_name);
    damageorigin = var_a47b68258c6574a9.var_2972332beaa5b174[metabonename].tags[0].tagname;
    self.var_7037157e68c4992b = var_5ff17016a8f3f823;
    self dodamage(var_5ff17016a8f3f823, self gettagorigin(damageorigin), undefined, undefined, "MOD_EXPLOSIVE", undefined, var_385c2870d4fd794a, undefined, 65536);
  }

  if(isalive(self) && !self.var_fbd2b9707b5bd16f && (!isDefined(self.var_80521f0adf3a76b9) || utility::time_has_passed(self.var_80521f0adf3a76b9, 16))) {
    asm::function_7256f5ba459c840b("special_pain_in");
    self.var_80521f0adf3a76b9 = gettime();
  }
}

function private function_a71c5a60857f856f(var_e216086757da7be6) {
  self endon(#"death");

  if(utility::ent_flag("currently_targeting_burst_target")) {
    utility::ent_flag_set("armor_piece_broke_while_already_focused_on_burst_damage_target");
  }

  utility::ent_flag_wait("look_for_burst_damage_target");
  namespace_f246282c83115dcf::function_f5c10ded7711e35b(var_e216086757da7be6);
}

function private function_beea7187adcc3291(metabone_name) {
  var_385c2870d4fd794a = "";

  if(metabone_name == "armored_shoulder_left") {
    var_385c2870d4fd794a = "left_arm_upper";
  } else if(metabone_name == "armored_shoulder_right") {
    var_385c2870d4fd794a = "right_arm_upper";
  } else if(metabone_name == "armored_gauntlet_left") {
    var_385c2870d4fd794a = "left_arm_lower";
  } else if(metabone_name == "armored_gauntlet_right") {
    var_385c2870d4fd794a = "right_arm_lower";
  } else if(metabone_name == "armored_leg_left") {
    var_385c2870d4fd794a = "left_leg_lower";
  } else if(metabone_name == "armored_leg_right") {
    var_385c2870d4fd794a = "right_leg_lower";
  }

  return var_385c2870d4fd794a;
}

function private function_f5806ab6e06514f1(params) {
  var_30a92b6d5b19c983 = self.var_d609e53af6fe370f["armored_chest"];

  if(isDefined(var_30a92b6d5b19c983)) {
    var_30a92b6d5b19c983 delete();
  }

  self.var_e6040ccd457ebc93 = undefined;
}

function function_7b1238de9631111a(params) {
  Triton = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x24>");

  if(isalive(Triton)) {
    var_5c3a7e312d2b5b27 = randomint(6);
    metabonename = function_4dd633f794c2f1ff(var_5c3a7e312d2b5b27);

    if(!isDefined(Triton.var_40cabf7557edfc1e)) {
      Triton.var_40cabf7557edfc1e = 0;
    }

    Triton.var_40cabf7557edfc1e++;
    Triton asm::function_7256f5ba459c840b("<dev string:x32>");
    Triton utility::function_32b24db3127bff40(metabonename, "<dev string:x42>");
    Triton notify(#"hash_bef3912554e60b6c");
  }
}

function private function_4dd633f794c2f1ff(randomint) {
  if(randomint == 0) {
    return "<dev string:x4c>";
  } else if(randomint == 1) {
    return "<dev string:x62>";
  } else if(randomint == 2) {
    return "<dev string:x79>";
  } else if(randomint == 3) {
    return "<dev string:x8f>";
  } else if(randomint == 4) {
    return "<dev string:xa6>";
  } else if(randomint == 5) {
    return "<dev string:xb7>";
  }

  return "<dev string:xc9>";
}

function private function_543e4811689c99e6(var_d4d6c6567fc1b3c6) {
  self endon(#"death");

  while(true) {
    sphere(var_d4d6c6567fc1b3c6.origin, 5);
    waitframe();
  }
}

# /