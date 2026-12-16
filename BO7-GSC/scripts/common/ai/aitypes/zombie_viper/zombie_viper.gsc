/*******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_viper\zombie_viper.gsc
*******************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_projectile_attack.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_leap_attack.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_traverse.gsc;
#using scripts\common\ai\aitypes\zombie_viper\zombie_viper_shield.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_viper\zombie_viper_leap_attack.gsc;
#using script_790c61e9438e5f33;
#using scripts\common\ai\aitypes\shared\zombie\zombie_melee.gsc;
#using scripts\common\ai\aitypes\zombie_viper\zombie_viper_audio.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zombie_viper;

function precache(classname, aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);
  namespace_9de97735f5f4d7e7::precache(aitypescriptbundle);
  var_22e5e17527a4b653 = getscriptbundle("zombieaisettings:" + aitypescriptbundle.zombieaisetting);

  if(isDefined(var_22e5e17527a4b653.var_797c1121c94f9afb)) {
    utility::add_fx("zombie_viper_damage_impact_shield", var_22e5e17527a4b653.var_797c1121c94f9afb);
  }
}

function private function_12f8d2f18225b37d(params) {
  zombie_melee::function_7919d25c0559f49a();
  namespace_d3d2247fc4b502f7::function_dac9152f7581d586();
  namespace_9de97735f5f4d7e7::function_dac9152f7581d586();
  namespace_295a33fe39e4f762::function_dac9152f7581d586();
  level namespace_67fa68935c3d36e3::function_fe184eca11e17f3(30, 2000, undefined, "zombie_viper");
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7bd5e97829c80b88);
  callback::get_template(self.animsetname) callback::add("on_turned", &function_fd7643c56d126ffd);
  callback::get_template(self.animsetname) callback::add("on_brainrot_end", &function_16751232a9e10970);
  callback::get_template(self.animsetname) callback::add("shocked", &function_ce4fe5b7b95b73f6);
  callback::get_template(self.animsetname) callback::add("shocked_end", &function_f8cbef2738adcd18);
  callback::get_template(self.animsetname) callback::add("poisoned", &function_91e753b101229a2);
  callback::get_template(self.animsetname) callback::add("poisoned_end", &function_8c2a60ae74d8ce34);
  callback::get_template(self.animsetname) callback::add("wraith_burned", &function_9a92f215ba32b261);
  callback::get_template(self.animsetname) callback::add("wraith_burned_end", &function_c9afe0de75edf987);
  callback::get_template(self.animsetname) callback::add("burned", &function_2080c9a8a657bc17);
  callback::get_template(self.animsetname) callback::add("burned_end", &function_ef6cb4c9a207699d);
  callback::get_template(self.animsetname) callback::add("napalm_burned", &function_2b8879e19ccaeef3);
  callback::get_template(self.animsetname) callback::add("napalm_burned_thermite", &function_aa4be0297708a8fa);
  callback::get_template(self.animsetname) callback::add("napalm_burned_end", &function_8b959aabb4069e99);
}

function function_cdb80ad3ac21b02a(taskid) {
  assert(isDefined(self.zombieaisetting));
  val::set("spawn_reveal", "show_healthbar", 0);
  val::set("spawn_reveal", "damage", 0);
  val::set("spawn_reveal", "death", 0);
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  callback::add("on_first_ai_init", &function_12f8d2f18225b37d);
  zombie_melee::function_81d434ad7966b6f4();
  namespace_9de97735f5f4d7e7::init();
  namespace_55d309d02637a41::init();
  namespace_d3d2247fc4b502f7::init();
  namespace_295a33fe39e4f762::init();
  self.var_5a9c952260ab1cf = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.noragdoll = 1;

  if(issubstr(self.subclass, "hvt")) {
    val::set("hvt", "disallow_knockdown", 1);
  }

  thread function_a071100741971776();
  zombie_utils::function_dfae6a5bd222c586(&function_87175169895412ca);
  self function_786bb6aa1b76c7ee("rocket_punch_max_attack_dist", 250);
  self function_786bb6aa1b76c7ee("rocket_punch_cooldown", (self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.rocketpunchcooldown ?? 4) * 1000);
  thread function_6f56bb1d7a6d6918();
  thread rocket_punch_vfx();
  return anim.success;
}

function private function_a071100741971776() {
  self endon(#"death");
  waitframe();

  if(utility::callsharedfunc(#"ai", #"hash_eeabeb442ca0054", "spawn_portal")) {
    thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("spawn_portal", "spawn_portal", undefined, undefined, "spawn_animating");
  }

  utility::flag_wait("scriptables_ready");
  waitframe();
  thread spawn_reveal();
}

function private spawn_reveal() {
  self endon(#"death");
  utility::function_32b24db3127bff40("base", "base_on");
  self clearpath();
  self setbtgoalstationary(0);
  self function_786bb6aa1b76c7ee("in_spawn_reveal", 1);

  if(!self.var_1c0e0c6ae48aa459) {
    utility::function_32b24db3127bff40("spawn_reveal", "spawn_reveal");
  } else {
    utility::function_32b24db3127bff40("spawn_reveal", "spawn_reveal_audio_only");
  }

  if(utility::ent_flag("stealth_enabled")) {
    self.stealth_enabled = 0;
  }

  wait 1.2;
  self function_f2df0257c63f229("in_spawn_reveal");
  utility::function_32b24db3127bff40("spawn_reveal", "off");

  if(utility::ent_flag("stealth_enabled")) {
    self.stealth_enabled = 1;
  }

  val::reset_all("spawn_reveal");
}

function private function_7bd5e97829c80b88(params) {
  level endon(#"game_ended");
  var_46063ece3767f60b = self.origin;
  var_2690a6165a27785 = self.angles;
  var_2cf82bb4e71f120b = self.team;
  var_98c94d1c3650d11b = function_b3988325430ce242(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.ejectedsubclass);
  var_d3b87382618c1f10 = self.var_d3b87382618c1f10;
  var_2852d2cfab6d4fb1 = !self.var_c3746c711044489d;
  var_197f810fa9e5a5b0 = self.var_197f810fa9e5a5b0;
  var_e128f7e1227e3b81 = self.var_e128f7e1227e3b81;
  utility::function_32b24db3127bff40("base", "base_off");
  namespace_55d309d02637a41::function_a48335f43ee76886();

  if(isDefined(params.body)) {
    params.body function_dd258a3da9a2b4a1(10);
  }

  if(self.aicategory == "boss" || !self.forceannihilate) {
    var_4c784bc812f71ec7 = var_197f810fa9e5a5b0 ? 2.2 : 5;
    start_time_ms = gettime();

    if(var_2852d2cfab6d4fb1 && isDefined(var_98c94d1c3650d11b)) {
      if(isDefined(params.body)) {
        params.body utility::function_32b24db3127bff40("base", "base_off");
        params.body utility::function_32b24db3127bff40("tesla_coil_left", "off");
        params.body utility::function_32b24db3127bff40("tesla_coil_right", "off");
        params.body utility::waittill_notify_or_timeout("viper_eject_end", var_4c784bc812f71ec7);
      }

      if(isDefined(params.body)) {
        params.body hidepartandchildren_allinstances("tag_pilot");
      }

      var_83959159a627dc2c = params.body.origin ?? var_46063ece3767f60b;
      var_c008b4d6eb535f2e = params.body.angles ?? var_2690a6165a27785;
      level function_2852d2cfab6d4fb1(var_83959159a627dc2c, var_c008b4d6eb535f2e, var_2cf82bb4e71f120b, var_98c94d1c3650d11b, var_d3b87382618c1f10, var_197f810fa9e5a5b0, var_e128f7e1227e3b81);
      var_4c784bc812f71ec7 -= (gettime() - start_time_ms) / 1000;
    }

    if(var_4c784bc812f71ec7 > 0) {
      wait var_4c784bc812f71ec7;
    }
  } else if(var_2852d2cfab6d4fb1 && isDefined(var_98c94d1c3650d11b)) {
    var_83959159a627dc2c = params.body.origin ?? var_46063ece3767f60b;
    var_c008b4d6eb535f2e = params.body.angles ?? var_2690a6165a27785;
    level function_2852d2cfab6d4fb1(var_83959159a627dc2c, var_c008b4d6eb535f2e, var_2cf82bb4e71f120b, var_98c94d1c3650d11b, var_d3b87382618c1f10, var_197f810fa9e5a5b0, var_e128f7e1227e3b81);
  }

  if(isDefined(params.body)) {
    params.body utility::function_32b24db3127bff40("dest", "dest");
    wait 0.2;

    if(isDefined(params.body)) {
      params.body delete();
    }
  }
}

function private function_87175169895412ca(params) {
  if(self.var_74bad6b4dec91f95) {
    var_ea33a05f2c9765a1 = 1;

    if(isDefined(self.var_45f2beaaf602ef55) && (isDefined(params.shitloc) && arraycontains(self.var_45f2beaaf602ef55, params.shitloc) || isDefined(params.partname) && arraycontains(self.var_45f2beaaf602ef55, params.partname) || isDefined(params.metabonename) && arraycontains(self.var_45f2beaaf602ef55, params.metabonename))) {
      var_ea33a05f2c9765a1 = 0;
    }

    if(var_ea33a05f2c9765a1 && isDefined(params.vpoint)) {
      var_1d4d1f382e7d2c0c = utility::getfx("zombie_viper_damage_impact_shield");

      if(isDefined(var_1d4d1f382e7d2c0c)) {
        playFX(var_1d4d1f382e7d2c0c, params.vpoint);
      }
    }
  }

  if(params.idamage >= self.health) {
    if(function_f922cda0838498a5()) {
      if(self.aicategory == "boss") {
        thread wait_until_on_ground(params);
        return (self.health - 1);
      } else {
        self.forceannihilate = 1;
      }
    }

    self kill(undefined, params.eattacker, params.einflictor, params.smeansofdeath, params.objweapon);
    return 0;
  }

  return params.idamage;
}

function private function_f922cda0838498a5() {
  return !self isonground() || zombie_traverse::is_traversing() || namespace_f0563419ebc8af00::function_ca93a70756d80278();
}

function private wait_until_on_ground(params) {
  self notify(#"hash_f11b8598f7d54104");
  self endon(#"hash_f11b8598f7d54104");
  level endon(#"game_ended");
  self endon(#"death");
  self.health = 1;
  val::set("wait_until_on_ground", "damage", 0);
  val::set("wait_until_on_ground", "damageshield", 1);
  val::set("wait_until_on_ground", "ignoreme", 1);

  while(true) {
    if(!function_f922cda0838498a5()) {
      break;
    }

    waitframe();
  }

  val::reset_all("wait_until_on_ground");
  eattacker = params.eattacker ?? undefined;
  einflictor = params.einflictor ?? undefined;
  objweapon = params.objweapon ?? undefined;
  self kill(undefined, eattacker, einflictor, params.smeansofdeath, objweapon);
}

function private function_2852d2cfab6d4fb1(var_83959159a627dc2c, var_c008b4d6eb535f2e, var_2cf82bb4e71f120b, var_98c94d1c3650d11b, var_d3b87382618c1f10, var_197f810fa9e5a5b0, var_e128f7e1227e3b81) {
  if(utility::issharedfuncdefined(#"zombie_viper", #"hash_92c23ca347488bd8")) {
    var_7fe6265f55576d30 = utility::callsharedfunc(#"zombie_viper", #"hash_92c23ca347488bd8", var_98c94d1c3650d11b, var_83959159a627dc2c, var_c008b4d6eb535f2e, var_2cf82bb4e71f120b);
  } else {
    var_7fe6265f55576d30 = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(var_98c94d1c3650d11b, var_83959159a627dc2c, var_c008b4d6eb535f2e, var_2cf82bb4e71f120b);
  }

  if(isDefined(var_7fe6265f55576d30)) {
    var_7fe6265f55576d30.var_92ac8cd80988b8be = 1;
    level callback::callback("on_zombie_viper_eject", {
      #var_e128f7e1227e3b81: var_e128f7e1227e3b81, #var_6c6162db63a5f98e: var_d3b87382618c1f10, #var_2b369b25435c6dbe: var_7fe6265f55576d30
    });
    spawn_anim = "spawn_ejection_stationary";

    if(!var_197f810fa9e5a5b0) {
      trace_contents = trace::create_contents(0, 1, 1, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1);
      var_b3c98edfdbbf969d = var_83959159a627dc2c + (0, 0, 25);
      var_70f83d0893b6973a = var_b3c98edfdbbf969d + anglesToForward(var_c008b4d6eb535f2e) * 80;
      var_fed6bb02f7390672 = trace::capsule_trace_passed(var_b3c98edfdbbf969d, var_70f83d0893b6973a, 16, 72, undefined, undefined, trace_contents);

      if(getdvarint(@ "hash_6ad1ba97d9a77d6b", 0)) {
        sphere(var_b3c98edfdbbf969d, 5, (1, 1, 0), 0, 600);
        color = var_fed6bb02f7390672 ? (0, 1, 0) : (1, 0, 0);
        sphere(var_70f83d0893b6973a, 5, color, 0, 600);
        line(var_b3c98edfdbbf969d, var_70f83d0893b6973a, color, 1, 1, 600);

        if(!var_fed6bb02f7390672) {
          results = trace::capsule_trace(var_b3c98edfdbbf969d, var_70f83d0893b6973a, 16, 72, undefined, undefined, trace_contents);
          sphere(results["<dev string:x24>"], 5, (1, 0, 1), 0, 600);
          cylinder(results["<dev string:x2d>"], results["<dev string:x2d>"] + (0, 0, 72), 16, (0, 1, 1), 0, 600);
        }
      }

      if(var_fed6bb02f7390672) {
        var_d59116a3b988e4a = var_b3c98edfdbbf969d + (0, 0, 65);
        var_7c1665a107312b62 = trace::capsule_trace_passed(var_b3c98edfdbbf969d, var_d59116a3b988e4a, 16, 72, undefined, undefined, trace_contents);

        if(getdvarint(@ "hash_6ad1ba97d9a77d6b", 0)) {
          color = var_7c1665a107312b62 ? (0, 1, 0) : (1, 0, 0);
          sphere(var_d59116a3b988e4a, 5, color, 0, 600);
          line(var_b3c98edfdbbf969d, var_d59116a3b988e4a, color, 1, 1, 600);

          if(!var_7c1665a107312b62) {
            results = trace::capsule_trace(var_b3c98edfdbbf969d, var_d59116a3b988e4a, 16, 72, undefined, undefined, trace_contents);
            sphere(results["<dev string:x24>"], 5, (1, 0, 1), 0, 600);
            cylinder(results["<dev string:x2d>"], results["<dev string:x2d>"] + (0, 0, 72), 16, (0, 1, 1), 0, 600);
          }
        }

        if(var_7c1665a107312b62) {
          spawn_anim = "spawn_ejection_up";
        } else {
          spawn_anim = "spawn_ejection_forward";
        }
      }
    }

    if(var_7fe6265f55576d30 utility::callsharedfunc(#"ai", #"hash_eeabeb442ca0054", spawn_anim)) {
      var_7fe6265f55576d30 thread function_542158a11c61dce3();
      var_7fe6265f55576d30 thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc(spawn_anim, "spawned_agent_eject_end", var_83959159a627dc2c, var_c008b4d6eb535f2e, "spawn_animating");
    }
  }
}

function private function_542158a11c61dce3() {
  self endon(#"death");
  val::set("agent_eject", "disallow_stun", 1);
  val::set("agent_eject", "disallow_slow", 1);
  utility::waittill_notify_or_timeout("spawned_agent_eject_end", 5);
  val::reset_all("agent_eject");
}

function private function_6f56bb1d7a6d6918() {
  self endon(#"death");
  self function_a8fe8d86843b9cee(0);
  self function_af99635258e79543(0);
  var_6612b427648ac4b0 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_1ea7d2c21992e781;
  var_716f455d51ea1161 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_c4cc8a4bf88a5bae;

  while(true) {
    if(self._blackboard.zombieattractoristarget) {
      var_b19beefa54dead46 = self._blackboard.var_6d49dcff94e39d6a;
    } else if(isDefined(self.enemy)) {
      var_b19beefa54dead46 = self.enemy getcentroid();
    } else {
      waitframe();
      continue;
    }

    if(self getaiblackboarddynamic("in_rocket_punch") > 0) {
      start_pos = self.origin + (0, 0, var_6612b427648ac4b0);
      left_dir = vectorcross((0, 0, 1), anglesToForward(self.angles));
      start_pos += left_dir * var_716f455d51ea1161;
    } else {
      start_pos = self getcentroid();
    }

    var_ee6433c31961982d = var_b19beefa54dead46 - start_pos;
    var_fc8fe7516c546b36 = vectortopitch(var_ee6433c31961982d) - self.angles[0];
    var_fc8fe7516c546b36 = angleclamp180(var_fc8fe7516c546b36);
    var_fc8fe7516c546b36 = clamp(var_fc8fe7516c546b36, -60, 60);
    target_yaw = vectortoyaw(var_ee6433c31961982d) - self.angles[1];
    target_yaw = angleclamp180(target_yaw);
    target_yaw = clamp(target_yaw, -75, 75);
    self function_a8fe8d86843b9cee(var_fc8fe7516c546b36);
    self function_af99635258e79543(target_yaw);
    waitframe();
  }
}

function private function_fd7643c56d126ffd(var_75e7c1be4fd022be) {
  utility::function_32b24db3127bff40("brainrot", "brainrot_on");
}

function private function_16751232a9e10970(params) {
  utility::function_7c10ea82c1e305b8("brainrot", "brainrot_off");
}

function private function_ce4fe5b7b95b73f6(var_e413418973ad5ea2) {
  utility::function_32b24db3127bff40("shocked", "shocked_on");
}

function private function_f8cbef2738adcd18(var_e413418973ad5ea2) {
  utility::function_7c10ea82c1e305b8("shocked", "shocked_off");
}

function private function_91e753b101229a2(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("poisoned", "poisoned_on");
}

function private function_8c2a60ae74d8ce34(var_33fdfc6a4e62e0b3) {
  utility::ent_flag_clear("poisoned");
  utility::function_7c10ea82c1e305b8("poisoned", "poisoned_off");
}

function private function_9a92f215ba32b261(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("wraith_burned", "wraith_burned_on");
}

function private function_c9afe0de75edf987(var_33fdfc6a4e62e0b3) {
  utility::ent_flag_clear("wraith_burned");
  utility::function_7c10ea82c1e305b8("wraith_burned", "wraith_burned_off");
}

function private function_2080c9a8a657bc17(var_33fdfc6a4e62e0b3) {
  var_7dddc60e0205506b = var_33fdfc6a4e62e0b3.var_7dddc60e0205506b ?? "";
  utility::function_32b24db3127bff40("burned" + var_7dddc60e0205506b, "burned_on");
}

function private function_ef6cb4c9a207699d(var_33fdfc6a4e62e0b3) {
  var_7dddc60e0205506b = var_33fdfc6a4e62e0b3.var_7dddc60e0205506b ?? "";
  utility::function_7c10ea82c1e305b8("burned" + var_7dddc60e0205506b, "burned_off");
}

function private function_2b8879e19ccaeef3(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on");
}

function private function_aa4be0297708a8fa(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on_thermite");
}

function private function_8b959aabb4069e99(var_33fdfc6a4e62e0b3) {
  utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_off");
}

function function_457713249d6b32c9(taskid, params) {
  if(isDefined(self.enemy)) {
    var_ee6433c31961982d = self.enemy.origin - self.origin;
    dist_sqr = lengthsquared(var_ee6433c31961982d);

    if(dist_sqr > squared(100)) {
      var_dc0335c4a52865b2 = dist_sqr;
      var_df9adb69b75ff5f3 = self.enemy getvelocity();

      if(vectordot(var_df9adb69b75ff5f3, var_ee6433c31961982d) > 0) {
        var_2b3d25876db0a7f = self.enemy.origin + var_df9adb69b75ff5f3 * 1.5;
        var_a442d1a1f056424d = var_2b3d25876db0a7f - self.origin;
        var_dc0335c4a52865b2 = lengthsquared(var_a442d1a1f056424d);
      }

      return (var_dc0335c4a52865b2 < squared(250));
    }
  }

  return false;
}

function function_4dcc70433094db20(taskid, params) {
  self clearpath();
  self setbtgoalstationary(4);

  if(isDefined(self.enemy)) {
    self function_ba5334b674dfb9d0(distance(self.enemy.origin, self.origin));
  }

  self.var_d36aa86b03c660a0 = [];
  asm::function_7256f5ba459c840b("rocket_punch_in");
  return anim.success;
}

function function_f8b91a049e4a4e8d(taskid, params) {
  if(self getaiblackboarddynamic("in_rocket_punch") > 0) {
    return anim.running;
  }

  return anim.success;
}

function function_2c5339d4267e8963(taskid, params) {
  self clearbtgoal(4);
}

function private rocket_punch_vfx() {
  self endon(#"death");

  while(true) {
    self waittill(#"rocket_punch_vfx");
    utility::function_32b24db3127bff40("rocket_fist", "on");
  }
}