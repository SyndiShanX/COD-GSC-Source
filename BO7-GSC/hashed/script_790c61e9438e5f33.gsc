/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_790c61e9438e5f33.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using script_311ceee0479ff157;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\common\devgui;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_67fa68935c3d36e3;

function init() {
  level._effect["mutant_injection_zombie_annihilate"] = loadfxasset("vfx_t10_gameplay_zm_weapons_weap_mangler_zombie_annihilate_1");

  if(utility::issharedfuncdefined(#"zombie_utils", #"registerdamagecallback")) {
    utility::callsharedfunc(#"zombie_utils", #"registerdamagecallback", &function_65b40f31d56d5b2c);
  }

  function_747263780094d57();
  setdvarifuninitialized(@ "hash_76a471980b295cbc", 0);
  setdvarifuninitialized(@ "hash_84c83c91094d2c8c", 0);
}

function function_5146ce3fa9d3d5c1(config, streakinfo) {
  var_601e02a7a3cf108f = self.var_601e02a7a3cf108f ?? {};
  var_601e02a7a3cf108f.var_d2526179d91798d6 = [];

  if(utility::issharedfuncdefined(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb") && self[[utility::getsharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb")]]("specialty_m_mod")) {
    var_601e02a7a3cf108f.var_d2526179d91798d6[var_601e02a7a3cf108f.var_d2526179d91798d6.size] = "specialty_m_mod";
  }

  bundle = self.var_601e02a7a3cf108f.bundle;

  if(bundle.mutantinjectiondata.var_a788fb2aed1e877e) {
    self.var_601e02a7a3cf108f.removeondeath = 1;
  }

  self.var_601e02a7a3cf108f.prevhealth = self.health;
  self.var_601e02a7a3cf108f.prevmaxhealth = self.maxhealth;
  self.var_601e02a7a3cf108f = var_601e02a7a3cf108f;
}

#using_animtree("playerasm");

function function_81fc8ad4da036927() {
  val::set("mutant_injection_disallow_super_point", "allow_give_super_point", 0);

  if(!isDefined(self.var_6443c12e658cfe2c)) {
    self.var_6443c12e658cfe2c = [];
  }

  if(!isDefined(self.var_91310e59e598f1e3)) {
    self.var_91310e59e598f1e3 = [];
  }

  if(self.var_601e02a7a3cf108f.var_d2526179d91798d6.size) {
    foreach(perk in self.var_601e02a7a3cf108f.var_d2526179d91798d6) {
      for(i = 0; i < self.perks_active.size; i++) {
        if(perk == self.perks_active[i]) {
          self.var_91310e59e598f1e3[perk] = i;
          break;
        }
      }

      if(utility::issharedfuncdefined(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb") && self[[utility::getsharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb")]](perk)) {
        if(utility::issharedfuncdefined(#"hash_e7a7d049d5f06935", #"hash_899320e73bb1d103")) {
          self[[utility::getsharedfunc(#"hash_e7a7d049d5f06935", #"hash_899320e73bb1d103")]](perk, 1);
        }
      }

      self.var_6443c12e658cfe2c = arraycombineunique(self.var_6443c12e658cfe2c, [perk]);
    }
  }

  if(self.var_601e02a7a3cf108f.removeondeath) {
    self.var_53fc5e1e26ae990f = &namespace_72e1451c3da970dd::function_2b562b60a3d69e6f;
  }

  thread function_42a0f7295dcf86ed();
  thread function_8629fd4ef741e278(%t10_mstr_mangler_wm_trans_02);
  function_57d4000e937fc4dd();
}

function function_f52477aade327e95(radius) {
  currentpos = self.origin;
  var_cd7fbd135a81723f = self.var_601e02a7a3cf108f.var_cd7fbd135a81723f;
  var_f4cfb89f123543d9 = self.var_601e02a7a3cf108f.var_f4cfb89f123543d9;

  if(var_cd7fbd135a81723f && var_f4cfb89f123543d9) {
    potentialtargets = getplayersandaiarrayinradius(currentpos, radius) ?? [];
  } else if(var_cd7fbd135a81723f) {
    potentialtargets = getaiarrayinradius(currentpos, radius) ?? [];
  } else if(var_f4cfb89f123543d9) {
    potentialtargets = getplayersinradius(currentpos, radius) ?? [];
  }

  return potentialtargets;
}

function function_a3f71ecb6eb404cc(target) {
  return !target zombie_utils::function_bf1464d09f4e4b40();
}

function function_a0db5a69b95b2fa6(var_9c59d77c78951729, var_5db1c89714d236fd) {
  thread function_8629fd4ef741e278(%t10_mstr_mangler_3p_transformation_out);
  var_601e02a7a3cf108f = self.var_601e02a7a3cf108f;

  if(isalive(self) && !self.inlaststand && var_601e02a7a3cf108f.var_d2526179d91798d6.size) {
    foreach(perk in var_601e02a7a3cf108f.var_d2526179d91798d6) {
      if(utility::issharedfuncdefined(#"loot_perks", #"hash_d60bebeaed508539")) {
        var_27055d4be790cd0 = self.var_91310e59e598f1e3[perk] ?? undefined;
        self[[utility::getsharedfunc(#"loot_perks", #"hash_d60bebeaed508539")]](perk, undefined, undefined, var_27055d4be790cd0);
      }

      if(self.var_6443c12e658cfe2c.size > 0) {
        self.var_6443c12e658cfe2c = arrayremove(self.var_6443c12e658cfe2c, [perk]);

        if(self.var_6443c12e658cfe2c.size == 0) {
          self.var_6443c12e658cfe2c = undefined;
        }
      }
    }
  }

  if(self.var_601e02a7a3cf108f.removeondeath) {
    self.var_601e02a7a3cf108f.removeondeath = undefined;

    if(player::isreallyalive(self)) {
      function_b471db09ad68ec2e();
    }
  }

  self.var_a84311e2c57646de = undefined;
}

function private function_b471db09ad68ec2e() {
  if(!isDefined(self)) {
    return;
  }

  self.maxhealth = self.var_601e02a7a3cf108f.prevmaxhealth;
  self.health = self.var_601e02a7a3cf108f.prevhealth;
}

function function_5da7e225cbfb13ae(target) {
  if(!isDefined(target.aicategory) || target.aicategory == "normal") {
    if(!target zombie_knockdown::function_19d6107cb6bdff5c()) {
      currentpos = self.origin;
      forward = anglesToForward(self.angles);
      var_d3105908209476a5 = currentpos + forward * 80 * 2;
      var_1795e0e0c5501e00 = vectorNormalize(vectorfromlinetopoint(var_d3105908209476a5, currentpos, target.origin));
      var_597ea612e9a3be2a = target.origin - var_1795e0e0c5501e00 * 40;
      target zombie_knockdown::function_6fc167d4a3590991(var_597ea612e9a3be2a);
    }

    return;
  }

  target zombie_stun::stun_ai(1);
}

function function_ba3d79cb556f9f5a(target, vectortotarget, dismember, damagescale) {
  if(target.subclass != "zombie_base") {
    return;
  }

  n_damage = namespace_72e1451c3da970dd::function_c059fcb8b93ffa03(target, damagescale);

  if(n_damage < target.health) {
    return;
  }

  target.ragdollimpactvector = (vectortotarget[0], vectortotarget[1], 0.2) * 5000;
  target.ragdollhitloc = "torso_upper";
  target.do_immediate_ragdoll = 1;

  if(dismember) {
    if(isDefined(target.var_605d110f0fe59dbf) && distancesquared(target.origin, self.origin) < 1296 && randomint(100) < 65) {
      target.var_4ffaa2be1f30674d = "mutant_injection_zombie_annihilate";
      target thread[[target.var_605d110f0fe59dbf]]();
      throttle::throttle_wait_in_queue(level.var_7689802c8eb19813, self);
      return;
    }

    target utility::ent_flag_set("weap_mangler_killed");
    target thread namespace_b76ff2659823e89d::function_14463e39cc414bab(1);
  }
}

function function_c059fcb8b93ffa03(target, damagescale = 3) {
  round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(target.origin);
  zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
  return zombie_base_health * damagescale;
}

function private function_8629fd4ef741e278(animalias) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  var_d5e6222b24d864c4 = 1;

  if(animhasnotetrack(animalias, "knock_back")) {
    var_8a31dd36507c2773 = getnotetracktimes(animalias, "knock_back")[0];
    var_d5e6222b24d864c4 = getanimlength(animalias) * var_8a31dd36507c2773;
  }

  wait var_d5e6222b24d864c4;
  var_9e09fbc0977958a9 = self.origin;
  mod = "MOD_IMPACT";
  weaponobj = self getcurrentweapon();

  if(!weaponobj || isnullweapon(weaponobj)) {
    weaponobj = self.var_601e02a7a3cf108f.weaponobj;

    if(!weaponobj) {
      weapon_name = self.var_601e02a7a3cf108f.weapon ?? utility::function_d0cb6b33aff40a94(#"mutant_injection_cannon");
      weaponobj = makeweapon(weapon_name);
    }
  }

  potential_targets = namespace_72e1451c3da970dd::function_f52477aade327e95(300);

  foreach(target in potential_targets) {
    if(!isalive(target)) {
      continue;
    }

    if(target utility::ent_flag("scene_ent_playing_anim")) {
      continue;
    }

    if(!function_a3f71ecb6eb404cc(target)) {
      continue;
    }

    if(target.aicategory == "normal") {
      if(isDefined(target.var_605d110f0fe59dbf)) {
        var_ee6433c31961982d = vectorNormalize(target.origin - var_9e09fbc0977958a9);
        target.ragdollimpactvector = (var_ee6433c31961982d[0], var_ee6433c31961982d[1], 0.2) * 2000;
        target.ragdollhitloc = "torso_upper";
        target.do_immediate_ragdoll = 1;
        target.var_4ffaa2be1f30674d = "mutant_injection_zombie_annihilate";
        function_ee6ab1e2ff0cd2c0(target, mod);
      } else {
        if(target.magic_bullet_shield || target.damageshield) {
          continue;
        }

        target kill(target.origin, self, self, mod, weaponobj);
      }

      continue;
    }

    target dodamage(1, target.origin + (0, 0, 30), self, self, mod, weaponobj, "torso_upper", undefined, 2147483648);
  }

  potential_targets = namespace_72e1451c3da970dd::function_f52477aade327e95(100);

  foreach(target in potential_targets) {
    if(!isai(target)) {
      continue;
    }

    if(!isalive(target)) {
      continue;
    }

    if(!function_a3f71ecb6eb404cc(target)) {
      continue;
    }

    if(target utility::ent_flag("scene_ent_playing_anim")) {
      continue;
    }

    target zombie_stun::stun_ai(2);
  }
}

function private function_ee6ab1e2ff0cd2c0(target, mod) {
  if(target.var_76bf6b08e4d3f914) {
    return;
  }

  if(!isDefined(self.var_8ebebca7f84e63b)) {
    self.var_8ebebca7f84e63b = [];
  }

  target_info = {};
  target_info.target = target;
  target_info.mod = mod;
  self.var_8ebebca7f84e63b[self.var_8ebebca7f84e63b.size] = target_info;
  target.var_76bf6b08e4d3f914 = 1;
}

function private function_42a0f7295dcf86ed() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(!isDefined(level.var_7689802c8eb19813)) {
    level.var_7689802c8eb19813 = throttle::throttle_initialize("mutant_injection_zombie_annihilate", 1);
  }

  self.var_8ebebca7f84e63b = [];
  weaponobj = self.var_601e02a7a3cf108f.weaponobj;

  if(!weaponobj) {
    weapon_name = self.var_601e02a7a3cf108f.weapon ?? utility::function_d0cb6b33aff40a94(#"mutant_injection_cannon");
    weaponobj = makeweapon(weapon_name);
  }

  while(isDefined(self) && (self.var_e39ecdb6e8092826 || self.var_946d3fe38a85ecfb)) {
    foreach(target_info in self.var_8ebebca7f84e63b) {
      self.var_8ebebca7f84e63b = arrayremove(self.var_8ebebca7f84e63b, target_info);
      target = target_info.target;

      if(target.var_76bf6b08e4d3f914 && isDefined(target.var_605d110f0fe59dbf)) {
        if(target.magic_bullet_shield || target.damageshield) {
          continue;
        }

        target thread[[target.var_605d110f0fe59dbf]]();
        target kill(target.origin, self, self, target_info.mod, weaponobj);
        target.var_76bf6b08e4d3f914 = undefined;
        throttle::throttle_wait_in_queue(level.var_7689802c8eb19813, self);
      }
    }

    waitframe();
  }

  val::reset_all("mutant_injection_disallow_super_point");
}

function private function_65b40f31d56d5b2c(params) {
  if(params.smeansofdeath == "MOD_MELEE" && isDefined(params.eattacker) && params.eattacker.var_e39ecdb6e8092826) {
    if(!self.var_716ff5487345d91) {
      params.var_d20799805edf0194 = 1;
      return 0;
    }
  }

  return params.idamage;
}

function private function_57d4000e937fc4dd() {
  self.var_a84311e2c57646de = &function_ad0b9f242d2b58c9;
}

function function_fe184eca11e17f3(var_d648d1dbc51f0b0f, var_624226eb48c0ff8c, aicategory, subclass, means_of_death) {
  if(!isDefined(var_d648d1dbc51f0b0f) || !isDefined(var_624226eb48c0ff8c)) {
    return;
  }

  if(!isDefined(level.var_a417b33646ddb4b3)) {
    level.var_a417b33646ddb4b3 = [];
  }

  level.var_a417b33646ddb4b3[level.var_a417b33646ddb4b3.size] = {
    #means_of_death: means_of_death, #subclass: subclass, #aicategory: aicategory, #var_624226eb48c0ff8c: var_624226eb48c0ff8c, #var_d648d1dbc51f0b0f: var_d648d1dbc51f0b0f
  };
}

function private function_ad0b9f242d2b58c9(params) {
  if(isDefined(params.eattacker) && isDefined(self.var_d0ad45ee045f5167) && self.var_e39ecdb6e8092826) {
    if(utility::issharedfuncdefined(#"hash_46033c708b08b5b", #"hash_ca6d6fc33f98afd3")) {
      utility::callsharedfunc(#"hash_46033c708b08b5b", #"hash_ca6d6fc33f98afd3", params);
    }

    foreach(data in level.var_a417b33646ddb4b3) {
      if(params.idamage >= data.var_d648d1dbc51f0b0f) {
        if(isDefined(data.aicategory) && isagent(params.eattacker) && params.eattacker.aicategory != data.aicategory) {
          continue;
        }

        if(isDefined(data.means_of_death) && params.smeansofdeath != data.means_of_death) {
          continue;
        }

        if(params.eattacker.var_c4ad96ba9582dfec) {
          continue;
        }

        if(isDefined(data.subclass) && isagent(params.eattacker) && !issubstr(params.eattacker.subclass, data.subclass)) {
          continue;
        }

        self.var_d0ad45ee045f5167 -= data.var_624226eb48c0ff8c;

        if(self.var_d0ad45ee045f5167 < gettime()) {
          self.var_d0ad45ee045f5167 = gettime();
        }
      }
    }
  }
}

function private function_747263780094d57() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x41>", "<dev string:x51>", &namespace_72e1451c3da970dd::function_50daa7ab3c558bab);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6f>", "<dev string:x85>", &namespace_72e1451c3da970dd::function_663e93cb28525637);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xa0>", "<dev string:xb7>", &namespace_72e1451c3da970dd::function_f7772824238349df);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xd0>", "<dev string:xe3>", &namespace_72e1451c3da970dd::function_30d6debfc33678ce);
  devgui::function_77df7fe7dd273e10();
}

# /