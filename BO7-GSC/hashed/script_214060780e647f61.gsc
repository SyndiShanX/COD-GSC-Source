/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_214060780e647f61.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using script_4775ad0a02cebe9c;
#using script_49e4a4c208f44b76;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_bloat.gsc;
#using scripts\mp\health_overcharge.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_traverse.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using script_7b1e082b2533e255;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\playerhealth;

#namespace namespace_a2ac018b5e2d48d3;

function init() {
  level._effect["mutant_injection_zombie_annihilate"] = loadfxasset("vfx_t10_gameplay_zm_weapons_weap_mangler_zombie_annihilate_1");
  utility::add_fx("minj_disciple_lifedrain_beam_fx", "vfx_sat_gameplay_zm_weapons_dinj_drain_beam");

  if(utility::issharedfuncdefined(#"zombie_utils", #"registerdamagecallback")) {
    utility::callsharedfunc(#"zombie_utils", #"registerdamagecallback", &function_65b40f31d56d5b2c);
  }

  level utility::registersharedfunc(#"zm_dinj", #"hash_82f3df73536352e5", &function_e94e1748a20730a1);

  function_747263780094d57();
}

function function_5146ce3fa9d3d5c1(config, streakinfo) {
  var_601e02a7a3cf108f = self.var_601e02a7a3cf108f ?? {};
  var_601e02a7a3cf108f.var_d2526179d91798d6 = [];

  if(utility::issharedfuncdefined(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb") && self[[utility::getsharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb")]]("specialty_m_mod")) {
    var_601e02a7a3cf108f.var_d2526179d91798d6[var_601e02a7a3cf108f.var_d2526179d91798d6.size] = "specialty_m_mod";
  }

  if(namespace_3b8461e49e1c492b::function_1c546d630583f860() && self.var_68e0e97561171104.var_2f19b4cc7180f14d) {
    self.var_601e02a7a3cf108f.var_26c23587d612a939 = arraycopy(self.var_68e0e97561171104.var_26c23587d612a939);
    self.var_601e02a7a3cf108f.var_2f19b4cc7180f14d = self.var_68e0e97561171104.var_2f19b4cc7180f14d;
  } else {
    self.var_601e02a7a3cf108f.prevmaxhealth = self.maxhealth;
  }

  self.var_601e02a7a3cf108f = var_601e02a7a3cf108f;
}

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

  thread function_42a0f7295dcf86ed();
  bundle = level.streakglobals.streakbundles["zm_dinj"];
  var_d85d937d78e4a8a2 = bundle.mutantinjectiondata.var_d85d937d78e4a8a2;
  xanim = var_d85d937d78e4a8a2.id;
  thread function_8629fd4ef741e278(xanim);
  function_965b9d0fd3b6ecfc();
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

function function_69bf142416af6da8() {
  return utility::ent_flag("grabbed");
}

function function_a0db5a69b95b2fa6(var_9c59d77c78951729, var_5db1c89714d236fd) {
  bundle = level.streakglobals.streakbundles["zm_dinj"];
  var_6fe663f3fb948213 = bundle.mutantinjectiondata.var_b499cb2de0e829f;
  xanim = var_6fe663f3fb948213.id;
  thread function_8629fd4ef741e278(xanim);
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

  function_b0adbfdb8b3dbcc(undefined);
  function_1869abc1aec7cd46(undefined);
  function_17c7188594f46ff0(undefined);
  val::reset_all("disciple_grab_zombie");

  if(player::isreallyalive(self)) {
    function_b471db09ad68ec2e();
  }

  self.var_a84311e2c57646de = undefined;
}

function private function_b471db09ad68ec2e() {
  if(!self || !self.var_601e02a7a3cf108f) {
    return;
  }

  if(self.var_601e02a7a3cf108f.var_26c23587d612a939 && self.var_601e02a7a3cf108f.var_2f19b4cc7180f14d) {
    thread namespace_3b8461e49e1c492b::function_aaa1259d369b69ea(self.var_601e02a7a3cf108f.var_2f19b4cc7180f14d, self.var_601e02a7a3cf108f.var_26c23587d612a939);
    return;
  }

  if(self.var_601e02a7a3cf108f.prevmaxhealth) {
    self.maxhealth = self.var_601e02a7a3cf108f.prevmaxhealth;
    self.health = self.maxhealth;
    damage_effects::onexitdeathsdoor(1);
  }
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

  n_damage = namespace_543b7a436c37c5c8::function_c059fcb8b93ffa03(target, damagescale);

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

function function_5d1c9baecab4e975(target) {
  if(isPlayer(target)) {
    return target.maxhealth;
  }

  if(utility::issharedfuncdefined(#"game", #"roundnumberdifficulty") && utility::issharedfuncdefined(#"zombie", #"health_scaling_get_subclass_health")) {
    round_difficulty = [[utility::getsharedfunc(#"game", #"roundnumberdifficulty")]](target.origin);
    zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
    return zombie_base_health;
  }

  return target.maxhealth;
}

function function_c059fcb8b93ffa03(target, damagescale = 3) {
  zombie_base_health = function_5d1c9baecab4e975(target);
  return zombie_base_health * damagescale;
}

function function_eec781547b670f5() {
  weaponobj = self getcurrentweapon();

  if(!weaponobj) {
    weapon_name = self.var_601e02a7a3cf108f.weapon ?? utility::function_d0cb6b33aff40a94(#"zm_dinj");
    weaponobj = makeweapon(weapon_name);
  }

  return weaponobj;
}

function private function_8629fd4ef741e278(xanim) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  var_d5e6222b24d864c4 = 1;

  if(animhasnotetrack(xanim, "knock_back")) {
    var_8a31dd36507c2773 = getnotetracktimes(xanim, "knock_back")[0];
    var_d5e6222b24d864c4 = getanimlength(xanim) * var_8a31dd36507c2773;
  }

  wait var_d5e6222b24d864c4;
  var_9e09fbc0977958a9 = self.origin;
  mod = "MOD_IMPACT";
  weaponobj = function_eec781547b670f5();
  potential_targets = namespace_543b7a436c37c5c8::function_f52477aade327e95(300);

  foreach(target in potential_targets) {
    if(!isalive(target)) {
      continue;
    }

    if(target utility::ent_flag("scene_ent_playing_anim")) {
      continue;
    }

    if(!function_a3f71ecb6eb404cc(target) || isPlayer(target)) {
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
        if(target.magic_bullet_shield || target.damageshield || !target val::get("death")) {
          continue;
        }

        target kill(target.origin, self, self, mod, weaponobj);
      }

      continue;
    }

    target dodamage(1, target.origin + (0, 0, 30), self, self, mod, weaponobj, "torso_upper", undefined, 2147483648);
  }

  potential_targets = namespace_543b7a436c37c5c8::function_f52477aade327e95(100);

  foreach(target in potential_targets) {
    if(!isai(target)) {
      continue;
    }

    if(isPlayer(target)) {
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
  weapon_name = self.var_601e02a7a3cf108f.weapon ?? utility::function_d0cb6b33aff40a94(#"zm_dinj");
  weaponobj = makeweapon(weapon_name);

  while(isDefined(self) && (self.var_e39ecdb6e8092826 || self.var_946d3fe38a85ecfb)) {
    foreach(target_info in self.var_8ebebca7f84e63b) {
      self.var_8ebebca7f84e63b = arrayremove(self.var_8ebebca7f84e63b, target_info);
      target = target_info.target;

      if(target.var_76bf6b08e4d3f914 && isDefined(target.var_605d110f0fe59dbf)) {
        if(target.magic_bullet_shield || target.damageshield || !target val::get("death")) {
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

function function_65b40f31d56d5b2c(params) {
  if(params.smeansofdeath == "MOD_MELEE" && isDefined(params.eattacker) && params.eattacker.var_e39ecdb6e8092826) {
    if(!self.var_716ff5487345d91) {
      params.var_d20799805edf0194 = 1;
      return 0;
    }
  }

  return params.idamage;
}

function private function_965b9d0fd3b6ecfc() {
  bundle = self.var_601e02a7a3cf108f.bundle ?? level.streakglobals.streakbundles["zm_dinj"];
  self.var_a84311e2c57646de = &function_2517d13792310bd8;

  if(!level.var_af56da47dc80867) {
    level.var_af56da47dc80867 = 1;
    function_fe184eca11e17f3(1, bundle.mutantinjectiondata.var_e4091068e46d716f ?? 0, undefined, undefined, 1);
  }
}

function function_fe184eca11e17f3(var_d648d1dbc51f0b0f, var_624226eb48c0ff8c, aicategory, means_of_death, var_f89e75bfc3059069) {
  if(!isDefined(var_d648d1dbc51f0b0f) || !isDefined(var_624226eb48c0ff8c)) {
    return;
  }

  if(!isDefined(level.var_13528ddc387fb88f)) {
    level.var_13528ddc387fb88f = [];
  }

  level.var_13528ddc387fb88f[level.var_13528ddc387fb88f.size] = {
    #var_f89e75bfc3059069: var_f89e75bfc3059069, #means_of_death: means_of_death, #aicategory: aicategory, #var_624226eb48c0ff8c: var_624226eb48c0ff8c, #var_d648d1dbc51f0b0f: var_d648d1dbc51f0b0f
  };
}

function private function_2517d13792310bd8(params) {
  if(params.eattacker != self && isPlayer(params.eattacker) && !player_utility::isenemy(params.eattacker)) {
    return;
  }

  if(!game_utility::function_6131f69cfe56ed90()) {
    if(!isPlayer(params.eattacker) && !isagent(params.eattacker) && params.idamage >= self.health) {
      if(params.smeansofdeath == "MOD_CRUSH" || params.smeansofdeath == "MOD_FALLING" || params.smeansofdeath == "MOD_TRIGGER_HURT") {
        self kill();
      }
    }
  }

  if(self.var_e39ecdb6e8092826) {
    if(isDefined(params.eattacker) && params.eattacker.aicategory == "normal") {
      params.idamage = params.idamage > 30 ? 30 : params.idamage;
    }

    foreach(data in level.var_13528ddc387fb88f) {
      if(params.idamage >= data.var_d648d1dbc51f0b0f) {
        if(isDefined(data.aicategory) && (!isagent(params.eattacker) || params.eattacker.aicategory != data.aicategory)) {
          continue;
        }

        if(isDefined(data.means_of_death) && params.smeansofdeath != data.means_of_death) {
          continue;
        }

        if(isDefined(params.eattacker) && params.eattacker.var_c4ad96ba9582dfec) {
          continue;
        }

        if(self.var_d0ad45ee045f5167) {
          var_624226eb48c0ff8c = int(data.var_f89e75bfc3059069 ? data.var_624226eb48c0ff8c * params.idamage / data.var_d648d1dbc51f0b0f : data.var_624226eb48c0ff8c);
          namespace_543b7a436c37c5c8::function_d56f1bba158cb4d6(var_624226eb48c0ff8c * -1);
        }

        if(utility::issharedfuncdefined(#"zm_dinj", #"hash_73388df4a8875c87")) {
          self[[utility::getsharedfunc(#"zm_dinj", #"hash_73388df4a8875c87")]](params);
        }
      }
    }
  }
}

function function_604d404203181323() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"mutantinjection_end");
  self.var_5330e961ff3e723e = 0;
  self.var_551543134a4a0a98 = 0;
  var_ebe9c6ed3a5b89c1 = 0;
  check_interval = 50;
  var_fd0d45ad56644364 = 0;
  self.var_20fc10b43d0d0632 = 1;
  var_a013bc3f1d49c41f = undefined;

  while(true) {
    if(!function_143e7527afbe6f44()) {
      waitframe();
      continue;
    }

    if(!self.var_5330e961ff3e723e && gettime() >= var_fd0d45ad56644364) {
      var_fd0d45ad56644364 = gettime() + check_interval;
      var_a013bc3f1d49c41f = function_e9fcacaa1e89a945();
    }

    if(self attackButtonPressed()) {
      if(!var_ebe9c6ed3a5b89c1 || gettime() >= var_ebe9c6ed3a5b89c1) {
        if(!self.var_5330e961ff3e723e) {
          if(var_a013bc3f1d49c41f && var_a013bc3f1d49c41f.target && gettime() - var_a013bc3f1d49c41f.time < check_interval) {
            thread function_fe5ddf6bce7040de(var_a013bc3f1d49c41f.target, var_a013bc3f1d49c41f.var_91cbdff124ae5e2c, var_a013bc3f1d49c41f.pos);
          } else {
            function_8ed2720983634e15(0);
          }

          var_a013bc3f1d49c41f = undefined;
        }
      }
    } else if(self.var_5330e961ff3e723e) {
      end_drain_life();
      var_ebe9c6ed3a5b89c1 = gettime() + 1200;
    }

    waitframe();
  }
}

function private function_143e7527afbe6f44() {
  return self.var_20fc10b43d0d0632;
}

function private function_b0adbfdb8b3dbcc(allow, var_581ee86e6d309e8f) {
  var_90570997dea07033 = "disc_cannot_drain_life";
  var_c12b10cde81b5aa7 = "disc_drain_life_no_candidate";

  if(!isDefined(var_581ee86e6d309e8f)) {
    var_581ee86e6d309e8f = 0;
  }

  str_id = var_581ee86e6d309e8f ? var_90570997dea07033 : var_c12b10cde81b5aa7;

  if(!isDefined(allow)) {
    val::reset_all(var_90570997dea07033);
    val::reset_all(var_c12b10cde81b5aa7);
    self.var_20fc10b43d0d0632 = undefined;
    return;
  }

  if(function_24045f762b49d192()) {
    val::reset_all(var_90570997dea07033);
    val::reset_all(var_c12b10cde81b5aa7);
  } else if(allow) {
    val::reset_all(str_id);
  } else {
    val::set(str_id, "fire", 0);
  }

  self setclientomnvar("ui_zm_dinj_can_drain_life", allow);

  if(var_581ee86e6d309e8f) {
    self.var_20fc10b43d0d0632 = allow;
  }
}

function private function_e9fcacaa1e89a945() {
  [var_2fe961d5de2abef4, var_a013bc3f1d49c41f] = function_8ed2720983634e15(1);
  function_b0adbfdb8b3dbcc(var_2fe961d5de2abef4);
  return var_a013bc3f1d49c41f;
}

function private end_drain_life() {
  self.var_5330e961ff3e723e = 0;

  if(self.var_e39ecdb6e8092826) {
    function_1869abc1aec7cd46(1, 1);
    function_17c7188594f46ff0(1, 1);
    function_b0adbfdb8b3dbcc(0);
  }

  self notify(#"end_drain_life");
}

function private function_27012cbfbfa4ff05(trace_dist, var_d7764b34d9ca86cc) {
  var_3d5ab6e8af5b912f = 300;

  if(!isDefined(trace_dist)) {
    trace_dist = var_3d5ab6e8af5b912f;
  }

  if(!isDefined(var_d7764b34d9ca86cc)) {
    var_d7764b34d9ca86cc = 0;
  }

  angles = self getplayerangles();
  forward = anglesToForward(angles);
  start = self getcamerathirdpersonorigin();
  end = start + trace_dist * forward;
  trace_results = trace::ray_trace_get_all_results(start, end, [self], undefined, 1, var_d7764b34d9ca86cc);
  return trace_results;
}

function private function_8ed2720983634e15(var_99b1bf58f96e3617 = 0) {
  bundle = self.var_601e02a7a3cf108f.bundle ?? level.streakglobals.streakbundles["zm_dinj"];
  var_94c2b6e4a00ac95b = bundle.mutantinjectiondata.var_5a371ed03f360c3c ?? 0;
  trace_results = function_27012cbfbfa4ff05(var_94c2b6e4a00ac95b + 450, 1);
  self.var_8d9c68de832a27ae = undefined;

  foreach(trace_result in trace_results) {
    if(trace_result["hittype"] == "hittype_entity") {
      entity = trace_result["entity"];

      if(!isPlayer(entity)) {
        if(!function_c9779fb8eb0ba73e(entity)) {
          continue;
        }
      } else if(!function_fcd962177e8abc3b(entity)) {
        continue;
      }

      if(!function_a9e48e8e302ba59(entity)) {
        continue;
      }

      if(getdvarint(@ "hash_3204b12e758bb7bb", 0)) {
        var_71d97198b7d78dbf = 1;
        direction = vectorNormalize(entity.origin - self.origin);
        start = self getcentroid();
        target = start + direction * var_94c2b6e4a00ac95b;
        debug::line(start, target, (1, 1, 1), 5);
      }

      var_2a407000cc585dbe = entity getboundshalfsize();
      var_7db6145784bfd3fd = var_2a407000cc585dbe ? var_2a407000cc585dbe[0] : 0;
      var_e03c010f41078f04 = var_94c2b6e4a00ac95b + var_7db6145784bfd3fd;

      if(distancesquared(self getcentroid(), entity getcentroid()) < var_e03c010f41078f04 * var_e03c010f41078f04) {
        if(var_71d97198b7d78dbf) {
          debug::sphere(entity getcentroid(), 5, (0, 1, 0), 5);
        }

        if(!var_99b1bf58f96e3617) {
          var_a013bc3f1d49c41f = undefined;
          thread function_fe5ddf6bce7040de(entity);
        } else {
          var_a013bc3f1d49c41f = {
            #time: gettime(), #pos: undefined, #var_91cbdff124ae5e2c: 0, #target: entity
          };
        }

        return [1, var_a013bc3f1d49c41f];
      }

      continue;
    }

    if(trace_result["hittype"] == "hittype_scriptable") {
      scriptable = trace_result["scriptable"];

      if(isDefined(scriptable) && function_38a4ef2b1343c2de(scriptable)) {
        if(!function_a9e48e8e302ba59(scriptable)) {
          continue;
        }

        if(distancesquared(self getcentroid(), scriptable.origin) < var_94c2b6e4a00ac95b * var_94c2b6e4a00ac95b) {
          if(!var_99b1bf58f96e3617) {
            var_a013bc3f1d49c41f = undefined;
            thread function_fe5ddf6bce7040de(scriptable, 1, trace_result["position"]);
          } else {
            var_a013bc3f1d49c41f = {
              #time: gettime(), #pos: trace_result["position"], #var_91cbdff124ae5e2c: 1, #target: scriptable
            };
          }

          return [1, var_a013bc3f1d49c41f];
        }
      }
    }
  }

  return [0, undefined];
}

function private function_c9779fb8eb0ba73e(target) {
  if(utility::issharedfuncdefined(self.var_601e02a7a3cf108f.var_d31dc7187a8cc4db, #"hash_dfab93a6c53cf329")) {
    return [[utility::getsharedfunc(self.var_601e02a7a3cf108f.var_d31dc7187a8cc4db, #"hash_dfab93a6c53cf329")]](target);
  }

  if(!isagent(target)) {
    return 0;
  }

  if(!isalive(target)) {
    return 0;
  }

  if(target.team == self.team) {
    return 0;
  }

  if(target.aicategory == "boss" && target.subclass != "zombie_wither_scpq") {
    return 0;
  }

  if(!target isscriptable()) {
    return 0;
  }

  return 1;
}

function private function_fe5ddf6bce7040de(target, var_91cbdff124ae5e2c, var_18fb834b4a23490e) {
  level endon(#"game_ended");
  bundle = self.var_601e02a7a3cf108f.bundle ?? level.streakglobals.streakbundles["zm_dinj"];
  self.var_5330e961ff3e723e = 1;
  self setclientomnvar("ui_zm_dinj_can_drain_life", 1);
  function_1869abc1aec7cd46(0, 1);
  function_17c7188594f46ff0(0, 1);
  msg = utility::waittill_any_timeout_no_endon_death(bundle.mutantinjectiondata.var_1e4c7230986ef477 ?? 0, "death_or_disconnect", "mutantinjection_end", "end_drain_life");

  if(msg != "timeout") {
    return;
  }

  if(!var_91cbdff124ae5e2c && !isalive(target)) {
    end_drain_life();
    return;
  }

  if(var_91cbdff124ae5e2c) {
    var_ad2b5e8ced8f17e = utility::spawn_model("tag_origin", var_18fb834b4a23490e);
  } else {
    tag = target tagexists("j_spine4") ? "j_spine4" : target tagexists("J_MainRoot") ? "J_MainRoot" : "tag_origin";
    var_ad2b5e8ced8f17e = utility::spawn_model("tag_origin", target gettagorigin(tag));
    var_ad2b5e8ced8f17e linkTo(target, tag);
  }

  var_7eaf3a68a339924b = playfxontagsbetweenclients(utility::getfx("minj_disciple_lifedrain_beam_fx"), self, "tag_weapon_right", var_ad2b5e8ced8f17e, "tag_origin");

  if(isDefined(var_7eaf3a68a339924b)) {
    var_7eaf3a68a339924b namespace_9d8e359c3b1041e5::forcenetfieldhighlod_sharedfunc(1);
  }

  utility::function_32b24db3127bff40("drainlife_beam_origin", "vfx_on");

  if(var_91cbdff124ae5e2c) {
    thread function_14d9bb8baeffdeb8(target, var_18fb834b4a23490e);
  } else if(isPlayer(target) && !player_utility::isenemy(target)) {
    thread function_5ad291b959f53c5a(target);
  } else {
    thread function_9df236ee1d6b3ca8(target);
  }

  if(self.var_5330e961ff3e723e) {
    utility::waittill_any("death_or_disconnect", "mutantinjection_end", "end_drain_life");

    if(isDefined(var_ad2b5e8ced8f17e)) {
      var_ad2b5e8ced8f17e delete();
    }

    if(isDefined(var_7eaf3a68a339924b)) {
      var_7eaf3a68a339924b delete();
    }
  } else {
    if(isDefined(var_ad2b5e8ced8f17e)) {
      var_ad2b5e8ced8f17e utility::delaycall(0.5, &delete);
    }

    if(isDefined(var_7eaf3a68a339924b)) {
      var_7eaf3a68a339924b utility::delaycall(0.5, &delete);
    }
  }

  if(isDefined(self)) {
    utility::function_32b24db3127bff40("drainlife_beam_origin", "off");
  }
}

function private function_9df236ee1d6b3ca8(target) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"mutantinjection_end");
  self endon(#"end_drain_life");
  bundle = self.var_601e02a7a3cf108f.bundle ?? level.streakglobals.streakbundles["zm_dinj"];
  thread function_a3445e9e7dbbfc9a();

  while(true) {
    if(!isalive(target) || !function_a9e48e8e302ba59(target)) {
      end_drain_life();
      return;
    }

    var_1a1c333cb875e7e1 = function_5d1c9baecab4e975(target);
    var_9b557c33cd1d8180 = bundle.mutantinjectiondata.var_8315f2d2b3d0ae0b ?? 0;
    function_ea02b4b35c30ee81(target, int(var_9b557c33cd1d8180 * var_1a1c333cb875e7e1), 0);
    a_zombies = getaiarrayinradius(target.origin, bundle.mutantinjectiondata.var_3c0c194377c8847d ?? 0);
    var_61c0e7547c5e39b9 = bundle.mutantinjectiondata.var_85caa98c2eda82d6 ?? 0;
    var_7e4b9f5c15199a83 = int(var_61c0e7547c5e39b9 * var_1a1c333cb875e7e1);

    foreach(zombie in a_zombies) {
      if(zombie == target) {
        continue;
      }

      if(!function_c9779fb8eb0ba73e(zombie)) {
        continue;
      }

      function_ea02b4b35c30ee81(zombie, var_7e4b9f5c15199a83, 1);
    }

    target utility::waittill_notify_or_timeout("death", 0.5);
  }
}

function private function_a9e48e8e302ba59(target, min_dot) {
  var_ee6433c31961982d = vectornormalize2(target.origin - self.origin);
  forward = anglesToForward(self.angles);
  dot = vectordot(forward, var_ee6433c31961982d);

  if(!isDefined(min_dot)) {
    min_dot = 0.5;
  }

  return dot > min_dot;
}

function private function_ea02b4b35c30ee81(target, damage, var_e9c3bff7c8a5a63a) {
  weaponobj = self getcurrentweapon();

  if(target getscriptablehaspart("disciple_injection_drain_life")) {
    if(var_e9c3bff7c8a5a63a && target getscriptablepartstate("disciple_injection_drain_life") != "vfx_on") {
      target utility::function_32b24db3127bff40("disciple_injection_drain_life", "aoe_vfx_on");
    } else {
      target utility::function_32b24db3127bff40("disciple_injection_drain_life", "vfx_on");
    }
  }

  target.var_eaae2dc303d38fa8 = gettime();

  if(!isDefined(self.var_ffc19da7b9004b02)) {
    self.var_ffc19da7b9004b02 = [];
  }

  self.var_ffc19da7b9004b02 = arraycombineunique(self.var_ffc19da7b9004b02, [target]);

  if(damage >= target.health) {
    target utility::ent_flag_set("dinj_lifedrain_kill");
  }

  target dodamage(damage, target.origin + (0, 0, 30), self, self, "MOD_IMPACT", weaponobj, "torso_upper", undefined, 1073807360);
  target function_a65a94049691a4e4(0.5);

  if(!var_e9c3bff7c8a5a63a && !isalive(target)) {
    function_31e00c35c13bd665();
  }
}

function function_31e00c35c13bd665() {
  bundle = self.var_601e02a7a3cf108f.bundle ?? level.streakglobals.streakbundles["zm_dinj"];
  var_d2783d9add315686 = (bundle.mutantinjectiondata.var_d2783d9add315686 ?? 0) * 1000;
  var_e490c39353f287f1 = (bundle.mutantinjectiondata.var_e490c39353f287f1 ?? 0) * 1000;
  var_b7f6215dd0ddbc2e = int(clamp(var_d2783d9add315686 - self.var_551543134a4a0a98, 0, var_e490c39353f287f1));

  if(var_b7f6215dd0ddbc2e > 0) {
    var_b7f6215dd0ddbc2e = namespace_543b7a436c37c5c8::function_d56f1bba158cb4d6(var_b7f6215dd0ddbc2e);
    self.var_551543134a4a0a98 += var_b7f6215dd0ddbc2e;
  }
}

function private function_a65a94049691a4e4(var_c448e69ba574dda9) {
  if(!isalive(self)) {
    return;
  }

  if(isPlayer(self)) {
    return;
  }

  if(zombie_traverse::is_traversing()) {
    return;
  }

  if(!val::get("pain")) {
    return;
  }

  var_10458571ed873c1a = "bloat_in";
  var_fa783e2da7aaf21e = "pain_in";
  speedsqr = lengthsquared(self.velocity);

  if(speedsqr < 100 && self asmhasstate(self.asmname, var_10458571ed873c1a)) {
    namespace_27d28dc1345f6289::function_2cd238f58ce9245b(0.5);
    return;
  }

  if(self asmhasstate(self.asmname, var_fa783e2da7aaf21e)) {
    current = self asmgetcurrentstate(self.asmname);

    if(self asmhasstate(self.asmname, "pain_full_moving")) {
      if(issubstr(current, "pain_full_moving")) {
        return;
      }
    } else if(issubstr(current, "pain")) {
      return;
    }

    self.var_5609d8c260be3f0e = 1;
    asm::function_7256f5ba459c840b(var_fa783e2da7aaf21e);
    self.var_5609d8c260be3f0e = 0;
  }
}

function private function_a3445e9e7dbbfc9a() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(!isDefined(self.var_ffc19da7b9004b02)) {
    self.var_ffc19da7b9004b02 = [];
  }

  var_31bb99547dcb2b33 = utility::function_4b74c15943231980(0.5);

  while(true) {
    self.var_ffc19da7b9004b02 = function_5713d46873b29625(self.var_ffc19da7b9004b02);
    var_4731b9a47a216b4c = !self.var_e39ecdb6e8092826;

    if(!self.var_ffc19da7b9004b02.size) {
      if(var_4731b9a47a216b4c) {
        return;
      }

      waitframe();
      continue;
    }

    foreach(idx, zombie in self.var_ffc19da7b9004b02) {
      if(!isalive(zombie)) {
        self.var_ffc19da7b9004b02[idx] = undefined;
        continue;
      }

      if(var_4731b9a47a216b4c || zombie.var_eaae2dc303d38fa8 && gettime() - zombie.var_eaae2dc303d38fa8 > var_31bb99547dcb2b33) {
        if(zombie getscriptablehaspart("disciple_injection_drain_life")) {
          zombie utility::function_32b24db3127bff40("disciple_injection_drain_life", "off");
        }

        self.var_ffc19da7b9004b02[idx] = undefined;
      }
    }

    if(var_4731b9a47a216b4c) {
      self.var_ffc19da7b9004b02 = [];
      return;
    }

    wait 0.5;
  }
}

function private function_fcd962177e8abc3b(other_player) {
  if(!isalive(other_player)) {
    return false;
  }

  if(player_utility::isenemy(other_player)) {
    return true;
  }

  bundle = self.var_601e02a7a3cf108f.bundle ?? level.streakglobals.streakbundles["zm_dinj"];

  if(bundle.mutantinjectiondata.var_cd7eb57b7712622e) {
    return false;
  }

  if(player::isinlaststand(other_player)) {
    return true;
  }

  var_f76bdc312366e021 = 150;

  if(function_e41450ae33515bc2(other_player) || other_player.health >= 150 + var_f76bdc312366e021) {
    return false;
  }

  return true;
}

function private function_5ad291b959f53c5a(other_player) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  forcehealthregen = 0;
  var_d7653729e1a592f8 = 0;
  var_2dde5e85c74f5014 = 0;
  var_2ac8a038613ef17c = 0;
  min_dot = 0;

  while(self.var_e39ecdb6e8092826 && self.var_5330e961ff3e723e) {
    var_d533a461192b7dc9 = function_a9e48e8e302ba59(other_player, min_dot);

    if(player::isinlaststand(other_player)) {
      if(!var_d7653729e1a592f8 && !other_player.var_5a6f47ef38f87fcd && var_d533a461192b7dc9) {
        if(!other_player.beingrevived && isDefined(other_player.laststandreviveent)) {
          var_d7653729e1a592f8 = 1;
          self.var_ca5395c82bface3c = 1;
          val::set("disciple_drain_life_revive_allies", "allow_revive_teammate", 1);
          val::set("disciple_drain_life_revive_allies", "toggle_remote_revive", 1);
          other_player.beingremoterevived = 1;
          reviveent = other_player.laststandreviveent;
          reviveent notify(#"trigger", self);
        }
      } else if(var_d7653729e1a592f8 && !var_d533a461192b7dc9) {
        end_drain_life();
        function_46cb6a37019f5f00(other_player);
        return;
      }
    } else {
      if(!isalive(other_player) || !var_d533a461192b7dc9) {
        end_drain_life();
        return;
      }

      if(other_player.var_d59ca4d0486808e3 > gettime()) {
        end_drain_life();
        return;
      }

      if(!forcehealthregen && other_player.health < other_player.maxhealth) {
        playerhealth::forcehealthregen(other_player);
        forcehealthregen = 1;
      }

      if(var_2dde5e85c74f5014 <= gettime()) {
        var_2dde5e85c74f5014 = gettime() + utility::function_4b74c15943231980(0.5);
        var_1fbf7c5cd8531620 = int(min(10, 150 - var_2ac8a038613ef17c));
        result = namespace_3b8461e49e1c492b::function_f6da758a8ee4c988(other_player, "disciple_drain_life_on_allies", var_1fbf7c5cd8531620, 150);

        if(!result) {
          if(getdvarint(@ "hash_3204b12e758bb7bb", 0)) {
            println("<dev string:x24>" + other_player.name + "<dev string:x43>");
          }

          other_player.var_d59ca4d0486808e3 = gettime() + 10000;
        } else {
          other_player.var_98d0b18c22a05924 = gettime();
          var_2ac8a038613ef17c += var_1fbf7c5cd8531620;

          if(var_2ac8a038613ef17c >= 150) {
            other_player.var_d59ca4d0486808e3 = gettime() + 10000;
          }
        }
      }
    }

    msg = other_player utility::waittill_any_timeout_no_endon_death(level.framedurationseconds, "death_or_disconnect", "last_stand_exit");

    if(!isDefined(self)) {
      if(isDefined(other_player)) {
        other_player.beingremoterevived = undefined;
      }

      return;
    }

    if(msg != "timeout") {
      if(var_d7653729e1a592f8) {
        var_d7653729e1a592f8 = 0;
        function_46cb6a37019f5f00(other_player);
      }

      if(msg == "death_or_disconnect") {
        end_drain_life();
        return;
      }
    }
  }

  if(var_d7653729e1a592f8) {
    function_46cb6a37019f5f00(other_player);
  }
}

function private function_e41450ae33515bc2(other_player) {
  if(other_player.var_d59ca4d0486808e3 > gettime()) {
    return true;
  }

  if(other_player.var_98d0b18c22a05924 > gettime() - 10000) {
    return true;
  }

  return false;
}

function private function_46cb6a37019f5f00(other_player) {
  if(isDefined(other_player)) {
    other_player.beingremoterevived = undefined;
  }

  self.var_ca5395c82bface3c = 0;
  val::reset_all("disciple_drain_life_revive_allies");
}

function private function_38a4ef2b1343c2de(scriptable) {
  if(!isarray(level.var_ced5070235ce306f) || !level.var_ced5070235ce306f.size) {
    return 0;
  }

  level.var_ced5070235ce306f = function_5713d46873b29625(level.var_ced5070235ce306f);
  return arraycontains(level.var_ced5070235ce306f, scriptable);
}

function private function_14d9bb8baeffdeb8(scriptable, detonate_point) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"mutantinjection_end");
  self endon(#"end_drain_life");

  while(isDefined(self) && isDefined(scriptable)) {
    if(!function_a9e48e8e302ba59(scriptable)) {
      break;
    }

    scriptable scriptabledodamage(50, self, self, detonate_point, undefined, "MOD_PROJECTILE", self getcurrentweapon());
    wait 0.5;
  }

  if(isDefined(self)) {
    end_drain_life();
  }
}

function function_c700123edd4ca05f() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self.var_34e5ed2f209562d9 = 0;
  var_c466bae687512af6 = undefined;
  var_2b707d0759db3b79 = 0;
  var_3707bc359f1bbb97 = 0;
  var_1326fa04ce9ce5fb = 0;
  check_interval = 50;
  var_fd0d45ad56644364 = 0;
  var_b59f95cbf4629482 = undefined;
  self.var_758083a6ed84b2e5 = 1;

  while(self.var_e39ecdb6e8092826) {
    if(var_2b707d0759db3b79) {
      if(!self adsButtonPressed()) {
        var_2b707d0759db3b79 = 0;
      }
    }

    if(!function_5ab405d88ecc158e()) {
      waitframe();
      continue;
    }

    if(!function_24045f762b49d192() && gettime() > var_3707bc359f1bbb97) {
      if(gettime() >= var_fd0d45ad56644364) {
        var_fd0d45ad56644364 = gettime() + check_interval;
        var_b59f95cbf4629482 = function_49c9acd25cda5712();
      }

      if(!var_2b707d0759db3b79 && self adsButtonPressed()) {
        if(var_b59f95cbf4629482 && function_2b0a975a1895015c(var_b59f95cbf4629482.target) && gettime() - var_b59f95cbf4629482.time < check_interval) {
          var_c466bae687512af6 = var_b59f95cbf4629482.target;
          thread function_9f43d7f6e256b474(var_b59f95cbf4629482.target, var_b59f95cbf4629482.pos);
        } else {
          [var_71c9bc1eb477ace3, var_c466bae687512af6, pos] = function_1e21d59ca6c33f1f();
        }

        var_b59f95cbf4629482 = undefined;

        if(function_24045f762b49d192()) {
          self setclientomnvar("ui_zm_dinj_grabbed_zombie", 2);
          var_2b707d0759db3b79 = 1;
          var_1326fa04ce9ce5fb = gettime() + 1200;

          if(getdvarint(@ "hash_84e5fb0c47036d1b", 0)) {
            println("<dev string:x6e>" + var_c466bae687512af6 getentitynumber());
          }
        }
      }
    } else if(function_24045f762b49d192() && !var_2b707d0759db3b79 && (self adsButtonPressed() || self attackButtonPressed()) && gettime() > var_1326fa04ce9ce5fb) {
      thread function_4d8bc547878676bb(var_c466bae687512af6, 1);
      var_3707bc359f1bbb97 = gettime() + 1600;

      if(self adsButtonPressed()) {
        var_2b707d0759db3b79 = 1;
      }
    }

    waitframe();
  }

  if(function_24045f762b49d192()) {
    thread function_4d8bc547878676bb(var_c466bae687512af6, 0);
  }
}

function private function_5ab405d88ecc158e() {
  return self.var_758083a6ed84b2e5;
}

function private function_1869abc1aec7cd46(allow, var_581ee86e6d309e8f) {
  var_39791706438e83c3 = "disc_cannot_grab_zombie";
  var_f06e8757884d4fdc = "disc_grab_no_candidate";

  if(!isDefined(var_581ee86e6d309e8f)) {
    var_581ee86e6d309e8f = 0;
  }

  str_id = var_581ee86e6d309e8f ? var_39791706438e83c3 : var_f06e8757884d4fdc;

  if(!isDefined(allow)) {
    val::reset_all(var_39791706438e83c3);
    val::reset_all(var_f06e8757884d4fdc);
    self.var_758083a6ed84b2e5 = undefined;
    return;
  }

  if(allow) {
    val::reset_all(str_id);
  } else {
    val::set(str_id, "ads", 0);
  }

  self setclientomnvar("ui_zm_dinj_grabbed_zombie", val::get("ads") ? 1 : 0);

  if(var_581ee86e6d309e8f) {
    self.var_758083a6ed84b2e5 = allow;
  }
}

function private function_24045f762b49d192() {
  return self.var_34e5ed2f209562d9;
}

function private function_49c9acd25cda5712() {
  [var_71c9bc1eb477ace3, target, pos] = function_1e21d59ca6c33f1f(1);

  if(var_71c9bc1eb477ace3) {
    var_b59f95cbf4629482 = {
      #time: gettime(), #pos: pos, #target: target
    };
    function_1869abc1aec7cd46(1);
  } else {
    var_b59f95cbf4629482 = undefined;
    function_1869abc1aec7cd46(0);
  }

  return var_b59f95cbf4629482;
}

function private function_1e21d59ca6c33f1f(var_99b1bf58f96e3617) {
  trace_results = function_27012cbfbfa4ff05();

  foreach(trace_result in trace_results) {
    if(trace_result["hittype"] == "hittype_entity") {
      entity = trace_result["entity"];

      if(!isagent(entity) || !function_2b0a975a1895015c(entity)) {
        continue;
      }

      if(!function_a9e48e8e302ba59(entity, 0)) {
        continue;
      }

      if(distancesquared(self getcentroid(), entity getcentroid()) < 40000) {
        if(!var_99b1bf58f96e3617) {
          thread function_9f43d7f6e256b474(entity, trace_result["position"]);
        }

        return [1, entity, trace_result["position"]];
      }
    }
  }

  return [0, undefined, undefined];
}

function private function_2b0a975a1895015c(target) {
  if(utility::issharedfuncdefined(self.var_601e02a7a3cf108f.var_d31dc7187a8cc4db, #"cangrabzombie")) {
    return [[utility::getsharedfunc(self.var_601e02a7a3cf108f.var_d31dc7187a8cc4db, #"cangrabzombie")]](target);
  }

  if(!isalive(target)) {
    return 0;
  }

  if(target.team == self.team) {
    return 0;
  }

  if(target.var_11af7ad9ab49375a) {
    return 0;
  }

  if(target.magic_bullet_shield || target.damageshield || !target val::get("death")) {
    return 0;
  }

  if(isanimScripted(target)) {
    return 0;
  }

  return target.subclass && (issubstr(target.subclass, "zombie_base") || issubstr(target.subclass, "zombie_base_armored_light") || issubstr(target.subclass, "zombie_base_armored_heavy") || issubstr(target.subclass, "zombie_shade") || issubstr(target.subclass, "zombie_methone") || issubstr(target.subclass, "zombie_hellhound") || issubstr(target.subclass, "zombie_loom_minion"));
}

function private function_9f43d7f6e256b474(target, trace_pos) {
  level endon(#"game_ended");
  self.var_34e5ed2f209562d9 = 1;
  self setcarryobject("zm_dinj_grab_zombie");
  function_17c7188594f46ff0(0, 1);
  function_b0adbfdb8b3dbcc(0, 1);
  val::set("disciple_grab_zombie", "sprint", 0);
  target val::set("disciple_grab_zombie", "damage", 0);
  target val::set("disciple_grab_zombie", "allow_brot", 0);
  target val::set("disciple_grab_zombie", "disallow_knockdown", 1);
  target val::set("disciple_grab_zombie", "disallow_stun", 1);
  target val::set("disciple_grab_zombie", "disable_elemental_effect", 1);
  target utility::ent_flag_set("grabbed");

  if(target.var_75df36ef28a0d2cc && !target.var_9686e1897a9ce028) {
    thread function_e170ea5808b4f1a5(target);
    return;
  }

  if(target.var_75df36ef28a0d2cc) {
    target.animname = target.animsetname;
  }

  thread function_7ddecf9351c51cdc(target, trace_pos);
  var_e1534dd2f8389e89 = function_e82abd816d0717cc(target);

  if(target utility::callsharedfunc(#"ai", #"hash_eeabeb442ca0054", var_e1534dd2f8389e89)) {
    target thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc(var_e1534dd2f8389e89, "grabbed_end", target.origin, target.angles, undefined, 1);
    target.var_439046bffddbe26e = 0;
    utility::function_32b24db3127bff40("grab_holding_vfx", "vfx_on");
    target utility::function_32b24db3127bff40("disciple_injection_grab_holding", "vfx_on");
    msg = level utility::waittill_any_ents_or_timeout_return(2, target, "grabbed_end", target, "disciple_throw_zombie", target, "death", self, "mutantinjection_end", self, "death_or_disconnect");

    switch (msg) {
      case #"hash_4d94fa063483a2e0":
        return;
      case #"hash_e8bc3da4af287c2d":
        thread function_d822861a89903a27();
        return;
      case #"hash_4318233c73472b69":
        return;
      case #"hash_cbbbbafae54d0dd6":
        target kill();
        return;
      default:
        target.var_439046bffddbe26e = 1;
        break;
    }
  }

  var_9c566aa801c6d5c6 = function_b2a6bd32a3498065(target);

  if(target utility::callsharedfunc(#"ai", #"hash_eeabeb442ca0054", var_9c566aa801c6d5c6)) {
    target thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc(var_9c566aa801c6d5c6, var_9c566aa801c6d5c6, target.origin, target.angles, undefined, 1);
  }
}

function private function_e82abd816d0717cc(target) {
  var_e1534dd2f8389e89 = "disciple_injection_grabbed";
  target.var_a2a53228f696d97f = 0;

  if(level.scr_anim[target.animname][var_e1534dd2f8389e89 + "_alt"] && randomint(100) > 50) {
    var_e1534dd2f8389e89 += "_alt";
    target.var_a2a53228f696d97f = 1;
  }

  return var_e1534dd2f8389e89;
}

function private function_b2a6bd32a3498065(target) {
  var_9c566aa801c6d5c6 = "disciple_injection_grabbed_loop";

  if(target.var_a2a53228f696d97f) {
    var_9c566aa801c6d5c6 += "_alt";
  }

  return var_9c566aa801c6d5c6;
}

function private function_e170ea5808b4f1a5(target) {
  level endon(#"game_ended");
  target utility::function_32b24db3127bff40("disciple_injection_grab_holding", "vfx_on");
  msg = level utility::waittill_any_ents_or_timeout_return(0.1, target, "disciple_throw_zombie", target, "death", self, "mutantinjection_end", self, "death_or_disconnect");

  switch (msg) {
    case #"hash_4d94fa063483a2e0":
      return;
    case #"hash_e8bc3da4af287c2d":
      if(function_24045f762b49d192()) {
        thread function_d822861a89903a27();
      }

      return;
    case #"hash_4318233c73472b69":
      return;
    case #"hash_cbbbbafae54d0dd6":
      target function_b2677b51d9d07f5b();
      return;
    default:
      break;
  }

  target function_b2677b51d9d07f5b(self);

  if(function_24045f762b49d192()) {
    thread function_d822861a89903a27();
  }
}

function private function_b2677b51d9d07f5b(attacker) {
  val::reset_all("disciple_grab_zombie");
  val::reset_all("scene_shot");

  if(attacker) {
    self kill(self.origin, attacker, attacker, "MOD_CRUSH", attacker getcurrentweapon());
  } else {
    self kill();
  }

  corpse = self getcorpseentity();

  if(corpse) {
    corpse utility::function_32b24db3127bff40("disciple_injection_grab_holding", "vfx_on");
    corpse startragdoll();
  }
}

function private function_7ddecf9351c51cdc(target, trace_pos) {
  level endon(#"game_ended");

  if(!isDefined(self) || !self.var_e39ecdb6e8092826 || !function_24045f762b49d192()) {
    return;
  }

  if(!isalive(target)) {
    return;
  }

  angles = self getplayerangles();
  var_13209ddc5a63d2e5 = clamp(distance(self.origin, target.origin), 0, 200);
  var_ee6433c31961982d = target.origin - self.origin;
  var_107033360cd4a191 = vectortoangles(var_ee6433c31961982d) - angles;
  var_313395549b5025e1 = function_139b027f7f05bb7c(var_107033360cd4a191);
  last_angles = angles;
  z_offset = trace_pos[2] - target.origin[2];
  var_c51215b779b5fe59 = self.origin - target.origin;
  var_fec2fd74fd99aeb6 = vectortoangles(var_c51215b779b5fe59);
  var_e0b0811f83140656 = angleclamp180(var_fec2fd74fd99aeb6[1] - target.angles[1] + var_313395549b5025e1[1] - var_107033360cd4a191[1]);
  var_5239473c3fae77e8 = utility::spawn_tag_origin(target.origin, target.angles);
  self.var_5253d29e09253a4f = var_5239473c3fae77e8;
  var_5239473c3fae77e8.var_b811f3aac16f5a9d = z_offset;
  var_b596d09e00492a5d = target gettagorigin("j_spine4") - target.origin;
  var_5239473c3fae77e8.var_4b92fba519f37772 = var_b596d09e00492a5d[2];
  radius = target.radius ?? 15;
  var_6f6548957da2f4f2 = var_13209ddc5a63d2e5;
  var_8944ac0f93f4e1e9 = self.origin;
  var_af0487e30a5fe543 = undefined;
  var_d84f2eeb73c78691 = 0;
  target motionwarpcancel();
  target linkTo(var_5239473c3fae77e8, "tag_origin");
  var_c5a2b60cd6b98689 = (0, 0, 0);
  var_9a5f00b02e985845 = (0, 0, 1.5);
  var_6a05815de23fd737 = 0;
  var_d845450963e56830 = 0;
  [var_5d3f2a05ce64229, var_3c445186984a8b3a, var_28e347c3fe7f2cb7, var_7b8166c499086e16] = target function_caeffd0247112fd1(var_313395549b5025e1[1], z_offset);
  waitframe();

  while(isDefined(self) && self.var_e39ecdb6e8092826 && function_24045f762b49d192()) {
    if(!isalive(target)) {
      thread function_4d8bc547878676bb(target, 0);
      return;
    }

    if(var_e0b0811f83140656 != 0) {
      var_598866ab50cd8c20 = abs(var_e0b0811f83140656);
      var_df5f9be95f79d0f4 = int(min(var_598866ab50cd8c20, 10));

      if(var_e0b0811f83140656 < 0) {
        var_df5f9be95f79d0f4 *= -1;
      }

      var_5239473c3fae77e8.angles += (0, var_df5f9be95f79d0f4, 0);
      var_e0b0811f83140656 -= var_df5f9be95f79d0f4;
    }

    if(var_6a05815de23fd737 != var_5d3f2a05ce64229) {
      var_6a05815de23fd737 += var_3c445186984a8b3a;
    }

    if(var_d845450963e56830 < var_28e347c3fe7f2cb7) {
      var_d845450963e56830 += 1;
      var_5239473c3fae77e8.var_b811f3aac16f5a9d += 1;
    }

    angles = self getplayerangles();
    new_angles = angles + var_313395549b5025e1 + (0, var_6a05815de23fd737, 0);
    forward = anglesToForward(new_angles);
    trace_dist = var_13209ddc5a63d2e5 + radius;
    pos = self.origin + trace_dist * forward + (0, 0, var_d845450963e56830);
    var_e2fb812c18e59daa = target gettagorigin("j_head") - target.origin;
    var_d84f2eeb73c78691 = max(var_d84f2eeb73c78691, var_e2fb812c18e59daa[2] + 5);
    v_offset = (0, 0, var_d84f2eeb73c78691);
    start = self.origin + v_offset;
    end = pos + v_offset;
    [can_move, trace] = function_872e11bb209c7ddd(start, end, radius, [self, target]);

    var_2a906a7bc70878d7 = 0;

    if(getdvarint(@ "hash_84e5fb0c47036d1b", 0)) {
      var_2a906a7bc70878d7 = 1;
      debug::line(start, end, can_move ? (1, 1, 1) : (1, 0, 0), 0.1);
    }

    if(can_move) {
      if(target tagexists("J_Knee_RI")) {
        var_f6b59aa060b94619 = target gettagorigin("J_Knee_RI") - target.origin;
        start2 = self.origin + (0, 0, var_f6b59aa060b94619[2]);
        end2 = pos + (0, 0, var_f6b59aa060b94619[2]);
        [var_9df146cb06a46e96, trace2] = function_872e11bb209c7ddd(start2, end2, radius, [self, target]);

        if(!var_9df146cb06a46e96) {
          var_3ec898602b313055 = trace2["fraction"] * trace_dist - radius;

          if(var_3ec898602b313055 > 50) {
            can_move = 1;
            pos = self.origin + var_3ec898602b313055 * forward + (0, 0, var_d845450963e56830);
            var_6f6548957da2f4f2 = var_3ec898602b313055;
          } else {
            can_move = 0;
            trace = trace2;
            v_offset = (0, 0, var_f6b59aa060b94619[2]);
          }
        }

        if(var_2a906a7bc70878d7) {
          debug::line(start2, end2, var_9df146cb06a46e96 ? (1, 1, 1) : (1, 0, 0), 0.1);
        }
      }
    }

    if(!can_move) {
      if(var_2a906a7bc70878d7) {
        debug::sphere(trace["<dev string:x85>"], 5, (1, 0, 0), 0.1);
      }

      if(trace["fraction"] * trace_dist < 50) {
        thread function_4d8bc547878676bb(target, 0);

        if(var_2a906a7bc70878d7) {
          println("<dev string:x8e>");
        }

        break;
      } else {
        var_3ec898602b313055 = trace["fraction"] * trace_dist - radius;
        var_e5a883ce32c1b4d5 = self.origin + var_3ec898602b313055 * forward + v_offset;

        if(var_2a906a7bc70878d7) {
          var_27f9e1ed860652f3 = 3;
          debug::line(target.origin + v_offset, var_e5a883ce32c1b4d5, (0, 1, 0), var_27f9e1ed860652f3);
        }

        [can_move, trace] = function_872e11bb209c7ddd(target.origin + v_offset, var_e5a883ce32c1b4d5, radius, [self, target]);

        if(!can_move) {
          if(var_3ec898602b313055 < var_6f6548957da2f4f2) {
            var_443919b0b2bc2496 = vectorNormalize(target.origin - var_8944ac0f93f4e1e9);
            mid_point = var_8944ac0f93f4e1e9 + var_3ec898602b313055 * var_443919b0b2bc2496 + v_offset;
          } else {
            mid_point = self.origin + var_6f6548957da2f4f2 * forward + v_offset;
          }

          [can_move, trace] = function_872e11bb209c7ddd(mid_point, var_e5a883ce32c1b4d5, radius, [self, target]);

          if(var_2a906a7bc70878d7) {
            var_27f9e1ed860652f3 = can_move ? 3 : 10;
            color = can_move ? (0, 1, 0) : (1, 0, 0);
            debug::line(mid_point, var_e5a883ce32c1b4d5, color, var_27f9e1ed860652f3);

            if(!can_move) {
              if(isDefined(trace["<dev string:x85>"])) {
                debug::sphere(trace["<dev string:x85>"], 5, color, var_27f9e1ed860652f3);
              }

              debug::sphere(mid_point, 5, (0, 1, 1), var_27f9e1ed860652f3);
              debug::sphere(var_e5a883ce32c1b4d5, 5, color, var_27f9e1ed860652f3);
            }
          }

        }

        if(can_move) {
          pos = var_e5a883ce32c1b4d5 - v_offset;
          var_6f6548957da2f4f2 = var_3ec898602b313055;
        } else {
          thread function_4d8bc547878676bb(target, 0);
          break;
        }
      }
    } else {
      if(var_13209ddc5a63d2e5 < var_7b8166c499086e16) {
        var_3c1ed4bb4351b89f = 5;
        var_6386e1eaf1742cab = forward;
        end = pos + (var_3c1ed4bb4351b89f + radius) * var_6386e1eaf1742cab;
        [can_move, trace] = function_872e11bb209c7ddd(pos + v_offset, end + v_offset, radius, [self, target]);

        if(can_move) {
          pos += var_3c1ed4bb4351b89f * var_6386e1eaf1742cab;
          var_13209ddc5a63d2e5 = distance(self.origin, pos);
          var_ee6433c31961982d = pos - self.origin;
          var_313395549b5025e1 = function_139b027f7f05bb7c(vectortoangles(var_ee6433c31961982d) - angles);
        }
      }

      var_6f6548957da2f4f2 = var_13209ddc5a63d2e5;
    }

    passed = function_df96459039712340(target, pos + v_offset, radius);

    if(!passed) {
      var_af0487e30a5fe543 = pos;
      var_c5a2b60cd6b98689 += var_9a5f00b02e985845;
      pos += var_c5a2b60cd6b98689;
    } else if(var_c5a2b60cd6b98689[2] > 0) {
      if(var_af0487e30a5fe543[2] < pos[2] - var_9a5f00b02e985845[2]) {
        var_c5a2b60cd6b98689 -= var_9a5f00b02e985845;
      }

      pos += var_c5a2b60cd6b98689;
    }

    var_5239473c3fae77e8.origin = pos;
    var_5239473c3fae77e8.angles += (0, angles[1] - last_angles[1], 0);
    var_5239473c3fae77e8.angles = angleclamp180(var_5239473c3fae77e8.angles);
    last_angles = angles;
    var_8944ac0f93f4e1e9 = self.origin;

    if(var_2a906a7bc70878d7) {
      debug::sphere(pos + v_offset, 5, (0, 1, 0), 0.05);
    }

    waitframe();
  }

  if(isDefined(target) && target islinked()) {
    target unlink();
  }
}

function private function_139b027f7f05bb7c(var_313395549b5025e1) {
  var_23a7ec979fd4a84c = clamp(angleclamp180(var_313395549b5025e1[0]), -40, 0);
  var_dfd81338b20e87b1 = clamp(angleclamp180(var_313395549b5025e1[1]), -30, 0);
  return (var_23a7ec979fd4a84c, var_dfd81338b20e87b1, var_313395549b5025e1[2]);
}

function private function_caeffd0247112fd1(var_c94c2e3783f8c98, var_b811f3aac16f5a9d) {
  height = self.height ?? 70;
  var_fcbbf99068b8513d = var_b811f3aac16f5a9d / height * 30;

  if(self.subclass == "zombie_shade") {
    var_fcbbf99068b8513d *= 0.5;
  }

  if(var_c94c2e3783f8c98 > -25) {
    var_5d3f2a05ce64229 = 13;
    var_3c445186984a8b3a = 1;
    var_28e347c3fe7f2cb7 = int(var_fcbbf99068b8513d);
    var_7b8166c499086e16 = 100;
  } else {
    var_5d3f2a05ce64229 = -13;
    var_3c445186984a8b3a = -1;
    var_28e347c3fe7f2cb7 = int(var_fcbbf99068b8513d * 0.65);
    var_7b8166c499086e16 = int(65);
  }

  return [var_5d3f2a05ce64229, var_3c445186984a8b3a, var_28e347c3fe7f2cb7, var_7b8166c499086e16];
}

function private function_872e11bb209c7ddd(start, end, radius, var_28383170e8c752c6, ignore_characters = 1) {
  if(!isDefined(level.var_93786901d31235cb) || level.var_9525ea6f99fe94e3 != ignore_characters) {
    level.var_93786901d31235cb = trace::create_default_contents(ignore_characters) | trace::create_solid_ai_contents(ignore_characters);
    level.var_9525ea6f99fe94e3 = ignore_characters;
  }

  trace = trace::ray_trace(start, end, var_28383170e8c752c6, level.var_93786901d31235cb, 1, undefined, 1);
  passed = trace["fraction"] >= 0.95;
  return [passed, trace];
}

function private function_df96459039712340(target, pos, radius) {
  assert(isalive(target));

  if(target tagexists("j_ball_ri")) {
    var_12a8850b4c16ae87 = target gettagorigin("j_ball_ri");
    end_pos = (pos[0], pos[1], var_12a8850b4c16ae87[2]);
    [passed, trace] = function_872e11bb209c7ddd(pos - (0, 0, 10), end_pos - (0, 0, 5), radius, [self, target]);

    if(getdvarint(@ "hash_84e5fb0c47036d1b", 0)) {
      color = passed ? (0, 1, 0) : (1, 0, 0);
      debug::line(pos, end_pos, color, 0.05);
      debug::sphere(end_pos, 5, color, 0.05);
    }

    return passed;
  }

  return 1;
}

function private function_d822861a89903a27(var_bac08f18bd3b79b1) {
  self endon(#"death_or_disconnect");

  if(!isDefined(var_bac08f18bd3b79b1)) {
    var_bac08f18bd3b79b1 = 0;
  }

  self.var_34e5ed2f209562d9 = 0;
  self resetcarryobject();

  if(self getscriptablehaspart("grab_holding_vfx")) {
    utility::function_32b24db3127bff40("grab_holding_vfx", "off");
  }

  if(!self.var_e39ecdb6e8092826) {
    return;
  }

  function_1869abc1aec7cd46(0);
  msg = undefined;

  if(var_bac08f18bd3b79b1) {
    msg = utility::waittill_notify_or_timeout_return("mutantinjection_end", utility::function_6f5d2e1f1ff70482(1600));
  }

  if(self && (!msg || msg == "timeout")) {
    val::reset_all("disciple_grab_zombie");
    function_17c7188594f46ff0(1, 1);
    function_b0adbfdb8b3dbcc(1, 1);
  }
}

function private function_4d8bc547878676bb(target, var_bac08f18bd3b79b1) {
  if(!function_24045f762b49d192()) {
    return;
  }

  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(getdvarint(@ "hash_84e5fb0c47036d1b", 0)) {
    println("<dev string:xc4>");
  }

  thread function_d822861a89903a27(var_bac08f18bd3b79b1);

  if(!isDefined(target)) {
    if(self.var_5253d29e09253a4f) {
      self.var_5253d29e09253a4f delete();
    }

    return;
  }

  if(self getscriptablehaspart("grab_throw")) {
    utility::function_32b24db3127bff40("grab_throw", "vfx_on");
  }

  target notify(#"disciple_throw_zombie");
  target utility::ent_flag_clear("grabbed");
  var_54ba88df075c5e11 = function_f4db8a266d0c1fd7(target);
  var_73e00b64c68884c5 = 5;

  if(isalive(target)) {
    var_88cc144da4ef8900 = target gettagorigin("j_spine4");
    dir = vectorNormalize(var_54ba88df075c5e11 - var_88cc144da4ef8900);
    maxhealth = function_5d1c9baecab4e975(target);
    var_b596d09e00492a5d = target gettagorigin("j_spine4") - target.origin;
    var_4b92fba519f37772 = var_b596d09e00492a5d[2];

    if(target getscriptablehaspart("disciple_injection_grab_holding")) {
      target utility::function_32b24db3127bff40("disciple_injection_grab_holding", "off");
    }

    var_818fb33131d2ff4 = target.var_a2a53228f696d97f > 0 ? 2 : 1;
    target function_786bb6aa1b76c7ee("death_disc_thrown", var_818fb33131d2ff4);

    if(target.subclass && (issubstr(target.subclass, "zombie_methone") || issubstr(target.subclass, "zombie_hellhound"))) {
      target.var_adc9e26b1e85aa72 = var_73e00b64c68884c5;
    }

    target.script_noragdoll = 1;
    target.iscorpsefalling = 0;
    target kill(target.origin, self, self, "MOD_CRUSH", self getcurrentweapon());
  } else {
    var_4c4e176066702e93 = 1;
  }

  corpse = target getcorpseentity();

  if(!isDefined(corpse)) {
    if(self.var_5253d29e09253a4f) {
      self.var_5253d29e09253a4f delete();
    }

    return;
  }

  mover = self.var_5253d29e09253a4f;
  corpse.angles = mover.angles ?? target.angles;

  if(var_4c4e176066702e93 || !var_bac08f18bd3b79b1) {
    var_88cc144da4ef8900 = corpse gettagorigin("j_spine4");
    dir = (0, 0, -1);
    var_b596d09e00492a5d = var_88cc144da4ef8900 - corpse.origin;
    var_4b92fba519f37772 = var_b596d09e00492a5d[2];
    maxhealth = function_5d1c9baecab4e975(target);
  }

  if(corpse getscriptablehaspart("disciple_injection_grab_throw")) {
    corpse utility::function_32b24db3127bff40("disciple_injection_grab_throw", "vfx_on");
  }

  corpse endon(#"death");
  corpse function_dd258a3da9a2b4a1(20);
  function_b13ff6775073b85f(corpse);

  if(!mover) {
    mover = utility::spawn_tag_origin(corpse.origin, corpse.angles);
    mover.var_b811f3aac16f5a9d = 0;
    mover.var_4b92fba519f37772 = 0;
  }

  var_90d8291f2dce34c9 = target.subclass != "zombie_loom_minion";
  corpse unlink();

  if(var_90d8291f2dce34c9) {
    corpse startragdoll();
  }

  if(var_4c4e176066702e93 || !var_bac08f18bd3b79b1) {
    mover.origin = corpse.origin;
  } else {
    z_offset = mover.var_b811f3aac16f5a9d + var_4b92fba519f37772 - mover.var_4b92fba519f37772;
    mover.origin += (0, 0, z_offset);
  }

  self.var_5253d29e09253a4f = undefined;
  waitframe();

  if(var_90d8291f2dce34c9) {
    if(corpse tagexists("j_spinelower")) {
      constraint = spawnragdollconstraint(corpse, "torso_lower", "j_spinelower", (0, 0, 0), 0);
    } else {
      constraint = spawnragdollconstraint(corpse, "neck", "j_neck", (0, 0, 0), 0);
    }

    constraint.origin = mover.origin;
    constraint.angles = mover.angles;
    constraint linkTo(mover);
  } else {
    corpse enablelinkTo();
    corpse linkTo(mover);
  }

  thread function_16a74d1950d0137b("mi_disc_zombie_thrown", corpse, mover, constraint);
  gravity = var_bac08f18bd3b79b1 ? 0 : getdvarfloat(@ "bg_lowgravity", 400);
  velocity = var_bac08f18bd3b79b1 ? 700 : 0;
  v_dir = dir * velocity;
  last_pos = mover.origin;
  var_2909c7820f7f96a = gettime() + utility::function_4b74c15943231980(var_73e00b64c68884c5);

  while(mover && gettime() < var_2909c7820f7f96a) {
    v_dir -= (0, 0, gravity * level.framedurationseconds);
    pos = mover.origin + v_dir * level.framedurationseconds;
    [passed, trace] = function_872e11bb209c7ddd(mover.origin, pos, 0, [self, corpse], 0);

    if(!passed && (trace["hittype"] != "hittype_entity" || isagent(trace["entity"]) || isagent(trace["entity"].owner))) {
      if(getdvarint(@ "hash_84e5fb0c47036d1b", 0)) {
        println("<dev string:xda>" + trace["<dev string:x85>"] + "<dev string:x100>" + trace["<dev string:x10c>"]);
      }

      break;
    }

    mover.origin = pos;
    last_pos = pos;

    if(getdvarint(@ "hash_84e5fb0c47036d1b", 0)) {
      println("<dev string:x114>" + mover.origin);
      debug::sphere(pos, 5, (1, 0, 0), 0.05);
      debug::sphere(constraint.origin, 5, (0, 1, 0), 0.05);
      var_1ee9c6a8673436fa = corpse gettagorigin("<dev string:x13a>");
      debug::sphere(var_1ee9c6a8673436fa, 5, (0, 0, 1), 0.05);
    }

    waitframe();
  }

  corpse notify(#"corpse_thrown_explode", last_pos);

  if(corpse) {
    corpse utility::function_32b24db3127bff40("disciple_injection_throw_explosion", "vfx_on");
  }

  data = {
    #var_754a66704be18e9f: 1, #passed: passed, #trace: trace, #mover: mover, #target: target, #corpse: corpse, #player: self
  };
  callback::callback(#"hash_2ae271dee4ec81dc", data);

  if(isDefined(self) && data.var_754a66704be18e9f) {
    var_6a02108301e17dc = 2.5 * maxhealth;
    var_578d71b7c00fc4ba = 0.75 * maxhealth;
    self radiusdamage(last_pos, 200, var_6a02108301e17dc, var_578d71b7c00fc4ba, self, "MOD_IMPACT", self getcurrentweapon());
  }

  self notify(#"mi_disc_zombie_thrown");

  if(corpse) {
    corpse utility::delaycall(0.25, &delete);
  }
}

function private function_f4db8a266d0c1fd7(var_e618b44c8aad1d0e) {
  angles = self getplayerangles();
  forward = anglesToForward(angles);
  start = self getcamerathirdpersonorigin();
  end = start + forward * 1000;
  [passed, trace] = function_872e11bb209c7ddd(start, end, 0, [self, var_e618b44c8aad1d0e]);

  if(!passed && trace["position"]) {
    end = trace["position"];
  }

  params = {
    #player: self, #trace: trace, #passed: passed, #end: end
  };
  var_e618b44c8aad1d0e callback::callback(#"hash_495068f01155197e", params);

  if(params.end != end) {
    end = params.end;
  }

  if(getdvarint(@ "hash_84e5fb0c47036d1b", 0)) {
    debug::sphere(end, 10, (1, 1, 0), 10);
  }

  return end;
}

function private function_b13ff6775073b85f(corpse) {
  level endon(#"game_ended");
  corpse endon(#"death");
  var_63239837b982f1ba = 0.45;
  deathanim = corpse getcorpseanim();
  startragdollnotetracks = getnotetracktimes(deathanim, "StartRagdoll");

  if(startragdollnotetracks.size > 0) {
    animlength = getanimlength(deathanim);
    var_63239837b982f1ba = max(startragdollnotetracks[0] * animlength - 0.1, 0.05);
  }

  wait var_63239837b982f1ba;
}

function private function_16a74d1950d0137b(msg, corpse, mover, constraint) {
  level endon(#"game_ended");
  level utility::waittill_any_ents(self, "death_or_disconnect", self, msg, corpse, "death");

  if(constraint) {
    constraint delete();
  }

  if(mover) {
    mover delete();
  }
}

function Scream() {
  thread function_eb0ffa6c399552b3();
}

function private function_11660bde2f0e8248() {
  return val::get("melee");
}

function private function_17c7188594f46ff0(allow, var_581ee86e6d309e8f) {
  var_73e7ba25d662067b = "disc_cannot_scream";
  var_a0e909417548875 = "disc_scream_cooldown";

  if(!isDefined(var_581ee86e6d309e8f)) {
    var_581ee86e6d309e8f = 0;
  }

  str_id = var_581ee86e6d309e8f ? var_73e7ba25d662067b : var_a0e909417548875;

  if(!isDefined(allow)) {
    val::reset_all(var_73e7ba25d662067b);
    val::reset_all(var_a0e909417548875);
    return;
  }

  if(allow) {
    self setclientomnvar("ui_zm_dinj_scream_cooldown_alpha", 1);
    val::reset_all(str_id);
    return;
  }

  self setclientomnvar("ui_zm_dinj_scream_cooldown_alpha", 0.5);
  val::set(str_id, "melee", 0);
}

function private function_a583bd4fbcf569e7() {
  function_17c7188594f46ff0(0);
}

function private function_3685c6f7ad890cbb() {
  self notify(#"hash_6b94989a44d4f1b6");
  function_17c7188594f46ff0(1);
}

function private function_4199e3ec74a800c7(progress) {
  self setclientomnvar("ui_zm_dinj_scream_cooldown_progress", progress);
}

function private function_13dd3edb1193c976(waittime) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"mutantinjection_end");
  self endon(#"hash_6b94989a44d4f1b6");
  timestart = gettime();

  while(true) {
    currenttime = gettime();
    timespent = currenttime - timestart;
    progress = 1;
    var_6bafd436f606530f = waittime * 1000;

    if(timespent < var_6bafd436f606530f && var_6bafd436f606530f != 0) {
      progress = clamp(timespent, 0, var_6bafd436f606530f) / var_6bafd436f606530f;
    }

    function_4199e3ec74a800c7(progress);
    waitframe();
  }
}

function private function_eb0ffa6c399552b3() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  function_17c7188594f46ff0(1);
  thread function_bee4699ad619c71b("disc_scream");
  function_4199e3ec74a800c7(1);

  while(true) {
    msg = utility::waittill_any_return("disc_scream", "mutantinjection_end");

    if(msg == "mutantinjection_end") {
      break;
    }

    if(!function_11660bde2f0e8248()) {
      waitframe();
      continue;
    }

    thread function_3634ac7782415115();
    wait 0.5;

    if(!self.var_e39ecdb6e8092826) {
      break;
    }

    function_a583bd4fbcf569e7();
    time_to_wait = 4.5;
    thread function_13dd3edb1193c976(time_to_wait);
    msg = utility::waittill_notify_or_timeout_return("mutantinjection_end", time_to_wait);

    if(msg == "mutantinjection_end") {
      break;
    }

    function_3685c6f7ad890cbb();
  }
}

function private function_bee4699ad619c71b(var_815bfbd01bc8edd5) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"mutantinjection_end");
  var_c8f924516837c886 = 0;

  while(true) {
    if(self meleeButtonPressed()) {
      var_c8f924516837c886 = 1;
    } else if(var_c8f924516837c886) {
      var_c8f924516837c886 = 0;
      self notify(var_815bfbd01bc8edd5);
    }

    waitframe();
  }
}

function private function_3634ac7782415115() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"mutantinjection_end");
  function_4199e3ec74a800c7(0);
  var_8fd2b48c98dffddd = 1.5;
  anim_length = 2;
  bundle = level.streakglobals.streakbundles["zm_dinj"];
  var_395e150ca0fe39a4 = bundle.mutantinjectiondata.var_395e150ca0fe39a4;

  if(var_395e150ca0fe39a4) {
    xanim = var_395e150ca0fe39a4.id;

    if(animhasnotetrack(xanim, "scream_start_fx")) {
      var_7b55e13a84a03464 = getnotetracktimes(xanim, "scream_start_fx")[0];
      anim_length = getanimlength(xanim);
      var_8fd2b48c98dffddd = anim_length * var_7b55e13a84a03464;
    }
  }

  thread function_bed0085ee111bc7b(anim_length);
  wait var_8fd2b48c98dffddd;

  if(self getscriptablehaspart("scream_vfx")) {
    utility::function_32b24db3127bff40("scream_vfx", "vfx_on");
  }

  targets = function_f52477aade327e95(275);
  min_dot = cos(60);

  foreach(target in targets) {
    if(!isalive(target) || target.team == self.team) {
      continue;
    }

    if(!function_a9e48e8e302ba59(target, min_dot)) {
      continue;
    }

    var_772501ce9a0c24da = 0;

    if(isDefined(target.aicategory)) {
      switch (target.aicategory) {
        case #"hash_84fcf5e68d7230b2":
          var_772501ce9a0c24da = bundle.mutantinjectiondata.var_8cc4f2e1a7680adf ?? 5;
          break;
        case #"hash_8c089e813083e510":
          var_772501ce9a0c24da = bundle.mutantinjectiondata.var_6de248cbc44e014e ?? 3;
          break;
        case #"hash_7b0e2f2ed84f34":
        case #"hash_4e47eb6c32f5b165":
          var_772501ce9a0c24da = bundle.mutantinjectiondata.var_aa1785a9f412d7ca ?? 3;
          break;
        case #"hash_7e8a002ed096276c":
          break;
        default:
          break;
      }
    }

    if(var_772501ce9a0c24da > 0) {
      target zombie_stun::stun_ai(var_772501ce9a0c24da, "stunned_on");
      target thread function_b65ec43a6daafcd5(var_772501ce9a0c24da);
    }

    if(utility::issharedfuncdefined(self.var_601e02a7a3cf108f.var_d31dc7187a8cc4db, #"hash_630da97e3b3ba2d6")) {
      self thread[[utility::getsharedfunc(self.var_601e02a7a3cf108f.var_d31dc7187a8cc4db, #"hash_630da97e3b3ba2d6")]](target);
    }
  }
}

function function_b65ec43a6daafcd5(var_772501ce9a0c24da) {
  self notify(#"hash_5d41f531ab9febb3");
  self endon(#"hash_5d41f531ab9febb3");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self.var_455a1156e4873285 = 1;
  wait var_772501ce9a0c24da;
  self.var_455a1156e4873285 = 0;
}

function private function_bed0085ee111bc7b(anim_length) {
  level endon(#"game_ended");
  function_b0adbfdb8b3dbcc(0, 1);
  function_1869abc1aec7cd46(0, 1);
  msg = utility::waittill_any_timeout(anim_length, "mutantinjection_end", "death_or_disconnect");

  if(isDefined(self) && msg == "timeout") {
    function_b0adbfdb8b3dbcc(1, 1);
    function_1869abc1aec7cd46(1, 1);
  }
}

function function_e94e1748a20730a1(scriptable) {
  if(!isDefined(level.var_ced5070235ce306f)) {
    level.var_ced5070235ce306f = [];
  }

  level.var_ced5070235ce306f[level.var_ced5070235ce306f.size] = scriptable;
}

function private function_747263780094d57() {
  devgui::function_9082edeb5db93280("<dev string:x143>");
  devgui::function_cd4e263c1f3018ae("<dev string:x161>", "<dev string:x171>" + "<dev string:x194>", &namespace_543b7a436c37c5c8::function_50daa7ab3c558bab);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x19c>", "<dev string:x1b2>", &namespace_543b7a436c37c5c8::function_663e93cb28525637);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1d1>", "<dev string:x1e8>", &namespace_543b7a436c37c5c8::function_f7772824238349df);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x205>", "<dev string:x218>", &namespace_543b7a436c37c5c8::function_30d6debfc33678ce);
  devgui::function_77df7fe7dd273e10();
}

# /