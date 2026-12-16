/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_fd54ba823d404ad.gsc
*********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using script_2cd07641bf71242a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_wander.gsc;
#using script_60cc31ea91d0ad55;
#using script_68af0df7ea34684e;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\shellshock_utility;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_b56942b1feb81bda;

function private function_cfbb84b3d7bc65b8() {
  level.scr_anim[self.animname]["spawn"] = "spawn";
  callback::get_template(self.animsetname) callback::add(#"hash_696b6f168d1d9c5c", &function_47f8bd07c1e7d621);
  function_905e2c40b0975497();
  namespace_45591fb25244d549::function_a38858e4f5328064();
}

function function_2b29c3dcc52e96d8(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_cfbb84b3d7bc65b8);
  self.asm.footsteps = spawnStruct();
  self.asm.footsteps.foot = "invalid";
  self.asm.footsteps.time = 0;
  self.asm.customdata = spawnStruct();
  asm::asm_setmoveplaybackrate(1);
  function_ba50a149d8b9071c();
  function_ea0e8e635ab172f();
  namespace_45591fb25244d549::function_a887d53ac5484b73();
  namespace_1a55dd543f5bbf43::function_8a0f4b7fa246b2ae();
  thread namespace_a50d654301397324::wander_listener();
  self aisetdesiredspeed(70);
  thread function_6ebbd00d98b82397();
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
  function_1ec96503c85b8721();
}

function function_e6afd8e763326d76(asmname, statename, params) {
  return (self._blackboard.var_e6eb6b873938dee6 & 3) == 0;
}

function private on_ai_init(params) {
  callback::remove("on_ai_init", &on_ai_init);
  zombie_utils::function_a8ce00e0448cb6f0("run", "aitype_default", 0);
}

function private on_move_speed_changed(params) {
  if(asm::asm_currentstatehasflag(self.asmname, "move")) {
    asm::asm_fireevent_internal(self.asmname, "loop_reroll_anim");
  }
}

function function_59fce2d761088455() {
  self function_786bb6aa1b76c7ee("immune", 1);
  thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("spawn", "spawn_end", undefined, undefined, "spawn_animating");
  self waittill(#"spawn_end");
  self function_786bb6aa1b76c7ee("immune", 0);
}

function function_905e2c40b0975497() {
  callback::get_template(self.animsetname) callback::add("on_move_speed_changed", &on_move_speed_changed);
}

function function_ea0e8e635ab172f() {
  namespace_56081b33e0a40eac::function_d9c6262c2bdb331c();
}

function function_ba50a149d8b9071c() {
  self function_786bb6aa1b76c7ee("rockThrowAttackRange", getdvarfloat(@ "hash_12e7a13074c25c92", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_392b725c9bfec49a));
  self.var_13074e3f42234f07 = 0;
  thread function_8ba9019981e893ae();
  thread function_8c9ccf11796f119f();
  self.var_7f8ab9bb9f4957fc = &function_2408adb3cab0c16c;
  utility::ent_flag_set("rock_throw_range_defined");
}

function private function_8ba9019981e893ae() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_83ee5e30f2584fb0");
    function_acecbd9854a299e8(self.var_af954c6a58743ed);
    thread function_45ed64bc33554844();
  }
}

function private function_8c9ccf11796f119f() {
  self notify(#"hash_87d0417437eeeac9");
  self endon(#"hash_87d0417437eeeac9");
  self endon(#"death");
  var_ae91fff55fe3def4 = 3000;

  if(!isDefined(level.search_for_faraway_enemy_to_rock_throw_throttle)) {
    level.search_for_faraway_enemy_to_rock_throw_throttle = throttle::throttle_initialize("search_for_faraway_enemy_to_rock_throw_throttle");
  }

  utility::ent_flag_wait_or_timeout("rock_throw_range_defined", 3);
  self.var_fd82bd98cea53e6b = 1;
  self.var_8f226316317be5f7 = gettime();
  self.var_fc07172562b0783f = utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_fc07172562b0783f);
  var_bc820cd4e5bc415d = self.var_fc07172562b0783f * self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_b0985c44c811e5a2;
  var_bff13ea2abe493d3 = squared(self getaiblackboarddynamic("rockThrowAttackRange"));

  while(true) {
    throttle::throttle_wait_in_queue(level.search_for_faraway_enemy_to_rock_throw_throttle, self);

    if(level.players.size <= 1) {
      if(!level callback::exists(#"player_connect", &function_62673c5b022fba81)) {
        level callback::add(#"player_connect", &function_62673c5b022fba81);
      }

      self waittill(#"hash_258f29c1a86861d5");
      continue;
    }

    if(self getaiblackboarddynamic("in_neptune_melee") || self getaiblackboarddynamic("neptune_melee_non_main_enemy") || self getaiblackboarddynamic("in_ground_slam") || self._blackboard.zombieunreachableisattacking || self getaiblackboarddynamic("neptune_throw_faraway_enemy") || self getaiblackboarddynamic("in_weakspot_break")) {
      utility::waittill_any_in_array_or_timeout(["bmeleeended", "ground_slam_end", "terminate_ranged_attack", "special_pain_end"], 10);
    }

    if(!self.var_fd82bd98cea53e6b) {
      continue;
    }

    if(!isDefined(self.enemy)) {
      continue;
    }

    var_10e0db2f90cb6d99 = 0;
    var_f8463473cca48eb5 = undefined;
    var_36a34f0ff5047bdb = undefined;
    var_d71cfa562fdea265 = self function_f017e352a29a57a1(self.origin, var_ae91fff55fe3def4, 1);
    var_d71cfa562fdea265 = arrayrandomize(var_d71cfa562fdea265);

    foreach(var_eff519f1230fdd7f in var_d71cfa562fdea265) {
      if(!isalive(var_eff519f1230fdd7f) || self.enemy == var_eff519f1230fdd7f || var_eff519f1230fdd7f.inlaststand) {
        continue;
      }

      var_5b887b669de2491 = distance2dsquared(self.origin, var_eff519f1230fdd7f.origin);

      if(var_5b887b669de2491 < var_bff13ea2abe493d3) {
        var_eff519f1230fdd7f.var_d90d78fdf7c9ea17 = undefined;
        continue;
      }

      if(!isDefined(var_eff519f1230fdd7f.var_d90d78fdf7c9ea17)) {
        var_eff519f1230fdd7f.var_d90d78fdf7c9ea17 = gettime();
      }

      if(gettime() - var_eff519f1230fdd7f.var_d90d78fdf7c9ea17 >= var_bc820cd4e5bc415d) {
        foreach(var_9a93b460327f8437 in var_d71cfa562fdea265) {
          var_9a93b460327f8437.var_d90d78fdf7c9ea17 = undefined;
        }

        var_10e0db2f90cb6d99 = var_5b887b669de2491;
        var_f8463473cca48eb5 = var_eff519f1230fdd7f;
        var_36a34f0ff5047bdb = 1;
        break;
      }

      if(var_5b887b669de2491 > var_10e0db2f90cb6d99) {
        var_10e0db2f90cb6d99 = var_5b887b669de2491;
        var_f8463473cca48eb5 = var_eff519f1230fdd7f;
      }
    }

    if(!var_36a34f0ff5047bdb && gettime() - self.var_8f226316317be5f7 <= self.var_fc07172562b0783f) {
      continue;
    }

    if(var_f8463473cca48eb5) {
      if(!var_36a34f0ff5047bdb) {
        foreach(var_eff519f1230fdd7f in var_d71cfa562fdea265) {
          var_eff519f1230fdd7f.var_d90d78fdf7c9ea17 = undefined;
        }
      }

      var_36a34f0ff5047bdb = undefined;
      self function_786bb6aa1b76c7ee("neptune_throw_faraway_enemy", 1);
      self.var_373e34e4a1fad173 = var_f8463473cca48eb5;
      self.var_8f226316317be5f7 = gettime();
      utility::waittill_notify_or_timeout("terminate_ranged_attack", 15);
    }
  }
}

function private function_62673c5b022fba81(params) {
  self notify(#"hash_258f29c1a86861d5");
  level callback::remove(#"player_connect", &function_62673c5b022fba81);
}

function private function_45ed64bc33554844() {
  self endon(#"death");
  self endon(#"terminate_ranged_attack");
  self endon(#"ThrowRock");

  while(isDefined(self.var_af954c6a58743ed)) {
    var_427233507379b8dc = self.var_af954c6a58743ed.origin;
    self orientmode("face angle", angleclamp(vectortoyaw(var_427233507379b8dc - self.origin)), 1);
    waitframe();
  }
}

function private function_2408adb3cab0c16c(idamage, eattacker, objweapon, smeansofdeath, vpoint) {
  if(isDefined(eattacker.var_ed7e32b499cce4e0) && isDefined(eattacker.grenadeweapon) && objweapon == eattacker.grenadeweapon) {
    idamage = eattacker.var_ed7e32b499cce4e0;
  }

  return idamage;
}

function function_acecbd9854a299e8(target_ent) {
  assert(isDefined(self.grenadeweapon), "<dev string:x24>");
  self.var_acf8b972ccf4d256 = target_ent;
  asm::function_7256f5ba459c840b("ranged_attack_in");
  thread function_cbeb9e8b9e83ef54();
}

function function_324e79d3fbab72f7(start_pos, end_pos, gravity) {
  var_eeaf170f69282115 = distance(start_pos, end_pos);
  assert(self.var_ec263f0a689ef1dd > 0, "<dev string:x4d>");
  time = var_eeaf170f69282115 / self.var_ec263f0a689ef1dd;
  delta = end_pos - start_pos;
  vel = delta / time + (0, 0, 0.5 * gravity * time);
  var_923f9364c97dbafa = (end_pos[0], end_pos[1], start_pos[2]) - start_pos;
  var_17e8e62e7db04abc = length(var_923f9364c97dbafa);

  if(var_17e8e62e7db04abc >= self getaiblackboarddynamic("rockThrowAttackRange")) {
    var_7a36484912a52548 = getdvarfloat(@ "hash_9dedf3d494cfbdda", 40);
    var_e9e5f05e0e745446 = end_pos[2] - start_pos[2];
    var_42f5cffff533d18b = gravity * squared(var_17e8e62e7db04abc);
    var_63ae686ff2e065d9 = 2 * squared(cos(var_7a36484912a52548)) * (var_17e8e62e7db04abc * tan(var_7a36484912a52548) - var_e9e5f05e0e745446);

    if(var_63ae686ff2e065d9 <= 0) {
      return vel;
    }

    var_b8abe4a54b492360 = sqrt(var_42f5cffff533d18b / var_63ae686ff2e065d9);
    var_ff86f682a87a4a01 = var_b8abe4a54b492360 * cos(var_7a36484912a52548);
    var_95827318c0bdaa7a = vectorNormalize(var_923f9364c97dbafa) * var_ff86f682a87a4a01;
    totaltime = var_17e8e62e7db04abc / var_ff86f682a87a4a01;
    var_6e4085567c306523 = (var_e9e5f05e0e745446 + 0.5 * gravity * squared(totaltime)) / totaltime;
    vel = (var_95827318c0bdaa7a[0], var_95827318c0bdaa7a[1], var_6e4085567c306523);

    if(getdvarfloat(@ "hash_9436a16f50968ec2", 0)) {
      line(start_pos, start_pos + vel, (0, 0, 1), 1, 0, 50);
    }
  }

  return vel;
}

function private function_cbeb9e8b9e83ef54() {
  self endon(#"death");
  self endon(#"terminate_ranged_attack");
  thread function_30a6d2141f3a1af1();
  callback::callback(#"hash_2f8220e252370c19");
  self waittill(#"RockGrabbed", hand);
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;

  switch (self.var_c1a14ef3b76e22c5) {
    case 1:
      self.grenadeweapon = settings.var_5752d6ade6f9d0dc;

      switch (hand) {
        case #"hash_96815ce4f2a3dbc5":
          self.var_2d05cec9d090a0b0 = "tag_fx_hand_ri";
          break;
        case #"hash_c9b3133a17a3b2d0":
          self.var_2d05cec9d090a0b0 = "tag_fx_hand_le";
          break;
      }

      break;
    case 2:
      self.grenadeweapon = settings.var_9954d6711e13b266;
      self.var_2d05cec9d090a0b0 = "tag_fx_center";
      break;
    case 3:
      self.grenadeweapon = settings.var_8521787d422f164;
      self.var_2d05cec9d090a0b0 = "tag_fx_center";
      break;
  }

  if(self.var_d6894f01a36b4ff3.var_4d1ea9cb46a12ea6.size > 0) {
    if(!self.var_d75eaefe66066143) {
      self.var_d75eaefe66066143 = self.var_d6894f01a36b4ff3.var_4d1ea9cb46a12ea6[self.var_c1a14ef3b76e22c5 - 1].modelname;
      self attach(self.var_d75eaefe66066143, self.var_2d05cec9d090a0b0);
    }

    switch (self.var_c1a14ef3b76e22c5) {
      case 1:
        switch (hand) {
          case #"hash_96815ce4f2a3dbc5":
            self setscriptablepartstate("Picked", "phase1Right");
            break;
          case #"hash_c9b3133a17a3b2d0":
            self setscriptablepartstate("Picked", "phase1Left");
            break;
        }

        break;
      case 2:
        self setscriptablepartstate("Picked", "Phase2");
        break;
      case 3:
        self setscriptablepartstate("Picked", "Phase3");
        break;
    }
  }

  thread function_37cf1bcc13372a33();
  utility::waittill_notify_or_timeout("ThrowRock", 8);
  target = isent(self.var_acf8b972ccf4d256) ? self.var_acf8b972ccf4d256 : undefined;
  var_752221f0b48fc623 = self gettagorigin(self.var_2d05cec9d090a0b0);

  if(isDefined(target)) {
    target_pos = target.origin + (0, 0, 40);
  } else {
    var_b12503fd9442f475 = 250;
    target_pos = anglesToForward(self.angles) * var_b12503fd9442f475;
  }

  var_267d01d2be2d145 = function_324e79d3fbab72f7(var_752221f0b48fc623, target_pos, self function_88d2c65d5eed0e87() * self.grenadeweapon.var_4b34df4cbe697f89);
  thread function_bf22d281c4651259(var_267d01d2be2d145, var_752221f0b48fc623);
}

function private function_bf22d281c4651259(var_267d01d2be2d145, var_752221f0b48fc623) {
  self endon(#"death");
  self endon(#"terminate_ranged_attack");

  if(!isDefined(var_267d01d2be2d145)) {
    return;
  }

  var_9ecde0164eb581cc = magicgrenademanual(self.grenadeweapon, var_752221f0b48fc623, var_267d01d2be2d145, self.var_d6894f01a36b4ff3.var_f3ce124063bf11bf, self);
  var_9ecde0164eb581cc.angles = self gettagangles(self.var_2d05cec9d090a0b0);
  var_9ecde0164eb581cc setscriptablepartstate("Picked", "on");

  while(var_9ecde0164eb581cc.origin == var_752221f0b48fc623) {
    waitframe();
  }

  waitframe();

  if(isDefined(self.var_d75eaefe66066143)) {
    self detach(self.var_d75eaefe66066143, self.var_2d05cec9d090a0b0);
    self.var_d75eaefe66066143 = undefined;
  }

  self setscriptablepartstate("Picked", "off");
  thread function_31be5b5b68d82913(var_9ecde0164eb581cc);
  thread function_edd80625095bda6e(var_9ecde0164eb581cc);
  thread function_4a9857d7835e4b65(var_9ecde0164eb581cc);
  thread function_c63d4d4fdff2cffe(var_9ecde0164eb581cc);
  thread function_c4786c145e01a09a(var_9ecde0164eb581cc);
}

function private function_30a6d2141f3a1af1() {
  utility::waittill_any("terminate_ranged_attack", "death");

  if(isDefined(self)) {
    if(isDefined(self.var_d75eaefe66066143)) {
      self detach(self.var_d75eaefe66066143, self.var_2d05cec9d090a0b0);
      self setscriptablepartstate("Picked", "off");
    }

    self.var_d75eaefe66066143 = undefined;
    self.var_2d05cec9d090a0b0 = undefined;
  }
}

function private function_37cf1bcc13372a33() {
  self endon(#"death");
  self endon(#"ThrowRock");
  var_d9c9eafc66983ed2 = self.var_2d05cec9d090a0b0;

  while(true) {
    current_state = self asmgetcurrentstate(self.asmname);

    if(current_state != "ranged_attack_throw") {
      var_752221f0b48fc623 = self gettagorigin(var_d9c9eafc66983ed2);
      var_9ecde0164eb581cc = magicgrenademanual(self.grenadeweapon, var_752221f0b48fc623, (0, 0, -1), self.var_d6894f01a36b4ff3.var_f3ce124063bf11bf, self);
      var_9ecde0164eb581cc.angles = self gettagangles(var_d9c9eafc66983ed2);
      var_9ecde0164eb581cc setscriptablepartstate("Picked", "on");
      self setscriptablepartstate("Picked", "off");
      thread function_31be5b5b68d82913(var_9ecde0164eb581cc);
      thread function_edd80625095bda6e(var_9ecde0164eb581cc);
      thread function_4a9857d7835e4b65(var_9ecde0164eb581cc);
      thread function_c63d4d4fdff2cffe(var_9ecde0164eb581cc);
      thread function_c4786c145e01a09a(var_9ecde0164eb581cc);
      break;
    }

    waitframe();
  }
}

function private function_31be5b5b68d82913(var_9ecde0164eb581cc) {
  level endon(#"game_ended");
  self endon(#"death");
  var_9ecde0164eb581cc endon(#"missile_stuck");
  var_9ecde0164eb581cc endon(#"missile_bounced");
  var_9ecde0164eb581cc endon(#"projectile_impact_player");
  var_9ecde0164eb581cc endon(#"projectile_impact_ai");
  var_b3b6fd15e8ca737f = 30;
  var_257455908776e428 = 55;
  var_4a9c5bc83a480351 = 70;
  var_d1568fb876ef3942 = squared(130);
  var_d48c127f577d65bf = 10;
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  var_504742c2e2fbaf3 = self.var_c1a14ef3b76e22c5;
  var_f63bb4cb38d334de = self.var_5fc3bc6bee1037a2;

  switch (var_504742c2e2fbaf3) {
    case 1:
      var_5fe784492bbc09fe = var_b3b6fd15e8ca737f;
      break;
    case 2:
      var_5fe784492bbc09fe = var_257455908776e428;
      break;
    case 3:
      var_5fe784492bbc09fe = var_4a9c5bc83a480351;
      break;
  }

  var_bd93562ccf39c7c8 = function_bd93562ccf39c7c8();
  var_7d08637574e1352 = squared(var_5fe784492bbc09fe);

  while(true) {
    if(!isDefined(var_9ecde0164eb581cc)) {
      return;
    }

    var_25a2e68b4dc84d1e = var_9ecde0164eb581cc getcentroid();

    if(var_504742c2e2fbaf3 == 3) {
      var_25a2e68b4dc84d1e += (0, 0, -20);
    }

    trace_result = trace::capsule_get_closest_point(var_25a2e68b4dc84d1e, var_5fe784492bbc09fe, var_5fe784492bbc09fe * 2, undefined, 0, [self, var_9ecde0164eb581cc], trace::create_solid_ai_contents());

    if(trace_result["hittype"] == "hittype_world") {
      var_9ecde0164eb581cc notify(#"hash_3e65d870fb1fa49e");
      var_cdd779c976c1cffb = var_9ecde0164eb581cc.origin;
      var_9ecde0164eb581cc delete();
      var_1a919f72f736d773 = utility::drop_to_ground(var_25a2e68b4dc84d1e, 100);

      if(distancesquared(var_25a2e68b4dc84d1e, var_1a919f72f736d773) < var_7d08637574e1352) {
        impactorigin = var_1a919f72f736d773;
        impactangles = (0, 0, 1);

        if(var_bd93562ccf39c7c8) {
          var_b4f4728c9c9b6813 = impactorigin;
        }
      } else {
        impactorigin = var_cdd779c976c1cffb;
        var_70e80b53e1b1f756 = vectorcross((0, 0, 1), trace_result["normal"] * -1);
        var_b4dbbe29267fdf4d = vectorcross(trace_result["normal"] * -1, var_70e80b53e1b1f756);
        impactangles = axistoangles(var_b4dbbe29267fdf4d, var_70e80b53e1b1f756, trace_result["normal"] * -1);

        if(var_bd93562ccf39c7c8) {
          var_b4f4728c9c9b6813 = utility::drop_to_ground(impactorigin + trace_result["normal"] * var_d48c127f577d65bf, 0);
        }
      }

      var_f8573302f9e072bb = 1;
      break;
    } else if(isPlayer(trace_result["entity"]) || isai(trace_result["entity"])) {
      var_9ecde0164eb581cc notify(#"hash_3e65d870fb1fa49e");
      var_9ecde0164eb581cc delete();
      var_1a919f72f736d773 = utility::drop_to_ground(var_25a2e68b4dc84d1e, 0);
      hitent = trace_result["entity"];

      if(hitent isonground() || distancesquared(hitent.origin, var_1a919f72f736d773) <= var_d1568fb876ef3942) {
        impactorigin = var_1a919f72f736d773;
        impactangles = (0, 0, 1);

        if(var_bd93562ccf39c7c8) {
          var_b4f4728c9c9b6813 = impactorigin;
        }

        var_f8573302f9e072bb = 1;
      } else {
        impactorigin = trace_result["position"];
      }

      break;
    }

    if(getdvarfloat(@ "hash_9436a16f50968ec2", 0)) {
      sphere(var_25a2e68b4dc84d1e, getdvarfloat(@ "hash_fba0c32e7cc40704", var_5fe784492bbc09fe), (1, 1, 1), 0, 100);
    }

    waitframe();
  }

  if(getdvarfloat(@ "hash_9436a16f50968ec2", 0)) {
    sphere(impactorigin, getdvarfloat(@ "hash_fba0c32e7cc40704", 10), (1, 0, 0), 0, 100);
  }

  if(var_f8573302f9e072bb) {
    var_d6d503636b6905c2 = spawnscriptable("scriptable_zombie_neptune_rock_impact", impactorigin, impactangles);

    if(isDefined(var_d6d503636b6905c2)) {
      var_d6d503636b6905c2 thread function_90e2d134f2959ac8(var_504742c2e2fbaf3);
    }
  }

  if(isDefined(var_b4f4728c9c9b6813)) {
    if(getdvarfloat(@ "hash_9436a16f50968ec2", 0)) {
      sphere(var_b4f4728c9c9b6813, getdvarfloat(@ "hash_fba0c32e7cc40704", 10), (1, 0, 1), 0, 100);
    }

    thread function_4286d7c18c414acf(var_b4f4728c9c9b6813, settings);
  }

  level function_9b1cb010f1d198b9(var_504742c2e2fbaf3, impactorigin, self, var_f63bb4cb38d334de, settings);
}

function function_bd93562ccf39c7c8() {
  return self.var_c1a14ef3b76e22c5 >= (self.var_c4e05d5d2ab0f78f ?? 3);
}

function private function_edd80625095bda6e(var_9ecde0164eb581cc) {
  level endon(#"game_ended");
  var_9ecde0164eb581cc endon(#"missile_stuck");
  var_9ecde0164eb581cc endon(#"hash_3e65d870fb1fa49e");
  var_9ecde0164eb581cc endon(#"projectile_impact_player");
  var_9ecde0164eb581cc endon(#"projectile_impact_ai");
  var_d48c127f577d65bf = 10;
  var_7cbb329a42c75e26 = 150;
  var_b3b6fd15e8ca737f = 30;
  var_257455908776e428 = 55;
  var_4a9c5bc83a480351 = 70;
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  var_504742c2e2fbaf3 = self.var_c1a14ef3b76e22c5;
  var_f63bb4cb38d334de = self.var_5fc3bc6bee1037a2;
  var_9ecde0164eb581cc waittill(#"missile_bounced");
  var_99f8e049f2adf735 = var_9ecde0164eb581cc utility::waittill_any_in_array_or_timeout(["projectile_impact_player", "projectile_impact_ai"], 0.05);

  if(isDefined(var_9ecde0164eb581cc)) {
    var_474c7b70577680b5 = var_9ecde0164eb581cc.origin;
    var_25a2e68b4dc84d1e = var_9ecde0164eb581cc getcentroid();

    if(self.var_c1a14ef3b76e22c5 == 3) {
      var_25a2e68b4dc84d1e += (0, 0, -20);
    }

    var_9ecde0164eb581cc delete();

    if(!isalive(self)) {
      return;
    }

    if(var_99f8e049f2adf735 == "timeout") {
      trace_result = trace::capsule_get_closest_point(var_25a2e68b4dc84d1e, var_7cbb329a42c75e26, var_7cbb329a42c75e26 * 2, undefined, 0, [var_9ecde0164eb581cc], trace::create_solid_ai_contents());

      if(!isDefined(trace_result) || !isDefined(trace_result["normal"])) {
        return;
      }

      switch (var_504742c2e2fbaf3) {
        case 1:
          var_7d08637574e1352 = squared(var_b3b6fd15e8ca737f);
          break;
        case 2:
          var_7d08637574e1352 = squared(var_257455908776e428);
          break;
        case 3:
          var_7d08637574e1352 = squared(var_4a9c5bc83a480351);
          break;
      }

      var_1a919f72f736d773 = utility::drop_to_ground(var_25a2e68b4dc84d1e, 150);

      if(distancesquared(trace_result["position"], var_1a919f72f736d773) < var_7d08637574e1352) {
        impactorigin = var_1a919f72f736d773;
      } else {
        impactorigin = trace_result["position"];
      }

      level function_9b1cb010f1d198b9(var_504742c2e2fbaf3, impactorigin, self, var_f63bb4cb38d334de, settings);
      var_70e80b53e1b1f756 = vectorcross((0, 0, 1), trace_result["normal"] * -1);
      var_b4dbbe29267fdf4d = vectorcross(trace_result["normal"] * -1, var_70e80b53e1b1f756);
      var_d6d503636b6905c2 = spawnscriptable("scriptable_zombie_neptune_rock_impact", var_474c7b70577680b5, axistoangles(var_b4dbbe29267fdf4d, var_70e80b53e1b1f756, trace_result["normal"] * -1));

      if(getdvarfloat(@ "hash_9436a16f50968ec2", 0)) {
        line(var_474c7b70577680b5, var_474c7b70577680b5 - trace_result["<dev string:x8b>"] * 100, (0, 0, 1), 1, 0, 500);
        line(var_474c7b70577680b5, var_474c7b70577680b5 + var_70e80b53e1b1f756 * 100, (0, 1, 0), 1, 0, 500);
        line(var_474c7b70577680b5, var_474c7b70577680b5 + var_b4dbbe29267fdf4d * 100, (0, 1, 0), 1, 0, 500);
      }

      if(isDefined(var_d6d503636b6905c2)) {
        var_d6d503636b6905c2 thread function_90e2d134f2959ac8(var_504742c2e2fbaf3);
      }

      if(function_bd93562ccf39c7c8()) {
        var_f4cbaee7b9fb220f = utility::drop_to_ground(var_474c7b70577680b5 + trace_result["normal"] * var_d48c127f577d65bf, 0);
        thread function_4286d7c18c414acf(var_f4cbaee7b9fb220f, settings);
      }
    }
  }
}

function private function_4a9857d7835e4b65(var_9ecde0164eb581cc) {
  level endon(#"game_ended");
  var_9ecde0164eb581cc endon(#"missile_stuck");
  var_9ecde0164eb581cc endon(#"hash_3e65d870fb1fa49e");
  var_9ecde0164eb581cc endon(#"projectile_impact_ai");
  var_19f299b8d961af85 = 100;
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  var_504742c2e2fbaf3 = self.var_c1a14ef3b76e22c5;
  var_f63bb4cb38d334de = self.var_5fc3bc6bee1037a2;
  var_9ecde0164eb581cc waittill(#"projectile_impact_player", hitplayer);
  var_9ecde0164eb581cc utility::waittill_any_in_array_or_timeout(["projectile_impact_player", "projectile_impact_ai"], 0.05);
  var_25a2e68b4dc84d1e = var_9ecde0164eb581cc getcentroid();
  var_9ecde0164eb581cc delete();

  if(!isalive(self)) {
    return;
  }

  var_f345bfeedd81d90b = utility::drop_to_ground(var_25a2e68b4dc84d1e, 0);

  if(hitplayer isonground() || distancesquared(hitplayer.origin, var_f345bfeedd81d90b) <= squared(var_19f299b8d961af85)) {
    var_b121262f5c9f58a8 = var_f345bfeedd81d90b;
  }

  level function_9b1cb010f1d198b9(var_504742c2e2fbaf3, var_b121262f5c9f58a8 ?? var_f345bfeedd81d90b, self, var_f63bb4cb38d334de, settings);

  if(isDefined(var_b121262f5c9f58a8)) {
    var_d6d503636b6905c2 = spawnscriptable("scriptable_zombie_neptune_rock_impact", var_b121262f5c9f58a8, (0, 0, 1));

    if(isDefined(var_d6d503636b6905c2)) {
      var_d6d503636b6905c2 thread function_90e2d134f2959ac8(self.var_c1a14ef3b76e22c5 ?? var_504742c2e2fbaf3);
    }

    thread function_4286d7c18c414acf(var_b121262f5c9f58a8, settings);
  }
}

function private function_c63d4d4fdff2cffe(var_9ecde0164eb581cc) {
  level endon(#"game_ended");
  var_9ecde0164eb581cc endon(#"missile_stuck");
  var_9ecde0164eb581cc endon(#"hash_3e65d870fb1fa49e");
  var_9ecde0164eb581cc endon(#"projectile_impact_player");
  var_19f299b8d961af85 = 100;
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  var_504742c2e2fbaf3 = self.var_c1a14ef3b76e22c5;
  var_f63bb4cb38d334de = self.var_5fc3bc6bee1037a2;
  var_9ecde0164eb581cc waittill(#"projectile_impact_ai", var_2be4b6c147d5a649);
  var_25a2e68b4dc84d1e = var_9ecde0164eb581cc getcentroid();
  var_9ecde0164eb581cc delete();

  if(!isalive(self)) {
    return;
  }

  var_f7ab2940b37d5860 = utility::drop_to_ground(var_25a2e68b4dc84d1e, 0);

  if(var_2be4b6c147d5a649 isonground() || distancesquared(var_2be4b6c147d5a649.origin, var_f7ab2940b37d5860) <= squared(var_19f299b8d961af85)) {
    var_b121262f5c9f58a8 = var_f7ab2940b37d5860;
  }

  level function_9b1cb010f1d198b9(var_504742c2e2fbaf3, var_b121262f5c9f58a8 ?? var_f7ab2940b37d5860, self, var_f63bb4cb38d334de, settings);

  if(isDefined(var_b121262f5c9f58a8)) {
    var_d6d503636b6905c2 = spawnscriptable("scriptable_zombie_neptune_rock_impact", var_b121262f5c9f58a8, (0, 0, 1));

    if(isDefined(var_d6d503636b6905c2)) {
      var_d6d503636b6905c2 thread function_90e2d134f2959ac8(self.var_c1a14ef3b76e22c5 ?? var_504742c2e2fbaf3);
    }

    thread function_4286d7c18c414acf(var_b121262f5c9f58a8, settings);
  }
}

function private function_c4786c145e01a09a(var_9ecde0164eb581cc) {
  level endon(#"game_ended");
  var_9ecde0164eb581cc endon(#"missile_bounced");
  var_9ecde0164eb581cc endon(#"hash_3e65d870fb1fa49e");
  var_9ecde0164eb581cc endon(#"projectile_impact_player");
  var_9ecde0164eb581cc endon(#"projectile_impact_ai");
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  var_504742c2e2fbaf3 = self.var_c1a14ef3b76e22c5;
  var_f63bb4cb38d334de = self.var_5fc3bc6bee1037a2;
  var_9ecde0164eb581cc waittill(#"missile_stuck", hitent, partname, var_61c69ee04fb623e, velocity, position, normal);
  var_9ecde0164eb581cc delete();

  if(!isalive(self)) {
    return;
  }

  var_d6d503636b6905c2 = spawnscriptable("scriptable_zombie_neptune_rock_impact", position, (0, 0, 1));

  if(isDefined(var_d6d503636b6905c2)) {
    var_d6d503636b6905c2 thread function_90e2d134f2959ac8(self.var_c1a14ef3b76e22c5 ?? var_504742c2e2fbaf3);
  }

  level function_9b1cb010f1d198b9(var_504742c2e2fbaf3, position, self, var_f63bb4cb38d334de, settings);
  thread function_4286d7c18c414acf(position, settings);
}

function private function_4286d7c18c414acf(impactpos, var_842fba137b8c436) {
  if(function_bd93562ccf39c7c8()) {
    var_72a0a879ab48590e = getdvarint(@ "hash_7aaeb91e3a44cdf4", 10);
    var_d366bc85b899dcf8 = 5;
    var_a1070fb6169644b7 = 25;
    var_28dc1e2b877264a3 = 200;
    var_7e7092c99f8aa9ba = -12000;
    var_aab4f023f549dee7 = 0.9;
    var_cbe1afdfad47f465 = 0.7;
    var_a775451878b36ec7 = getaiarrayinradius(impactpos, var_a1070fb6169644b7);
    var_424419ec5b5588c1 = utility::function_3c07db10baab63d2(impactpos, var_a1070fb6169644b7, var_28dc1e2b877264a3, var_7e7092c99f8aa9ba, undefined, var_a775451878b36ec7);
    var_3d21eec29b566ffb = (0, 0, 1);

    if(vectordot(var_424419ec5b5588c1, var_3d21eec29b566ffb) < var_aab4f023f549dee7 && vectordot(var_424419ec5b5588c1, var_3d21eec29b566ffb) >= var_cbe1afdfad47f465) {
      var_95b812f782abbe71 = vectorcross(var_424419ec5b5588c1, var_3d21eec29b566ffb);
      var_d2ab457bcf25a504 = vectorcross(var_424419ec5b5588c1, var_95b812f782abbe71);
      var_92ef78f1e11c0505 = axistoangles(var_d2ab457bcf25a504, var_95b812f782abbe71, var_424419ec5b5588c1);
    } else {
      var_92ef78f1e11c0505 = var_3d21eec29b566ffb;
    }

    var_c090b06333e956c = spawnscriptable("scriptable_zombie_neptune_large_rock_aoe", impactpos, var_92ef78f1e11c0505);

    if(!isDefined(var_c090b06333e956c)) {
      return;
    }

    var_c090b06333e956c endon(#"death");
    endtime = gettime() + var_842fba137b8c436.var_c4f5411001ce1f61 * 1000;

    if(!isDefined(level.var_8171a2558d74c3e0)) {
      level.var_8171a2558d74c3e0 = [];
    }

    var_46d1b3d844669f25 = level.var_8171a2558d74c3e0.size >= var_d366bc85b899dcf8;
    var_2e18179083cc4185 = [var_c090b06333e956c, gettime()];
    var_a3b11b262e868fea = var_2e18179083cc4185;

    for(i = 0; i < level.var_8171a2558d74c3e0.size; i++) {
      if(distancesquared(level.var_8171a2558d74c3e0[i][0].origin, impactpos) < squared(var_842fba137b8c436.var_b81e965f6476a2af)) {
        var_3cd18bcd6960991c = level.var_8171a2558d74c3e0[i][0];
        level.var_8171a2558d74c3e0[i] = undefined;

        if(isint(i)) {
          function_cdc669dbc8ea2101(level.var_8171a2558d74c3e0);
        }

        var_3cd18bcd6960991c freescriptable();

        if(var_46d1b3d844669f25) {
          var_46d1b3d844669f25 = 0;
        }

        break;
      }

      if(var_46d1b3d844669f25 && level.var_8171a2558d74c3e0[i][1] < var_a3b11b262e868fea[1]) {
        var_a3b11b262e868fea = level.var_8171a2558d74c3e0[i];
        var_cb32138975f005fe = i;
      }
    }

    if(var_46d1b3d844669f25) {
      level.var_8171a2558d74c3e0[var_cb32138975f005fe] = undefined;

      if(isint(var_cb32138975f005fe)) {
        function_cdc669dbc8ea2101(level.var_8171a2558d74c3e0);
      }

      var_a3b11b262e868fea[0] freescriptable();
    }

    level.var_8171a2558d74c3e0[level.var_8171a2558d74c3e0.size] = var_2e18179083cc4185;
    var_c090b06333e956c setscriptablepartstate("aoe", "on");

    while(gettime() < endtime) {
      wait var_842fba137b8c436.var_c31e280d8f0193dc;

      if(!isalive(self)) {
        break;
      }

      var_e7405bf7d62c89d7 = getplayersandaiarrayinradius(impactpos, var_842fba137b8c436.var_b81e965f6476a2af);

      foreach(var_34f854d455691dbe in var_e7405bf7d62c89d7) {
        if(var_34f854d455691dbe == self) {
          continue;
        }

        if(isPlayer(var_34f854d455691dbe) && !var_34f854d455691dbe.inlaststand && !var_34f854d455691dbe.var_b6f2224be9ed1a1b) {
          if(var_34f854d455691dbe utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_phd_flopper", #"phdflopper_safe_slide") && var_34f854d455691dbe issprintsliding()) {
            var_5a1beacbe736afa = 0;
          } else {
            if(level.players.size == 1) {
              var_5a1beacbe736afa = int(max(var_842fba137b8c436.var_a1a411b0c824e59c - var_72a0a879ab48590e, 1));
            } else {
              var_5a1beacbe736afa = int(var_842fba137b8c436.var_a1a411b0c824e59c);
            }

            self.var_b1fa0afc14b0e141 = impactpos;
            var_34f854d455691dbe dodamage(var_5a1beacbe736afa, impactpos, self, self, "MOD_PROJECTILE", undefined, "torso_upper", undefined, 1073741824);
            self.var_b1fa0afc14b0e141 = undefined;
          }

          continue;
        }

        if(isai(var_34f854d455691dbe) && var_34f854d455691dbe.team != self.team) {
          var_2513b226dc289d47 = function_e7b2933ee390e524(0, var_34f854d455691dbe.aicategory ?? "normal", var_34f854d455691dbe.maxhealth);
          var_34f854d455691dbe dodamage(var_2513b226dc289d47, impactpos, self, self, "MOD_PROJECTILE", undefined, "torso_upper", undefined, 1073741824);
        }
      }
    }

    for(i = 0; i < level.var_8171a2558d74c3e0.size; i++) {
      if(level.var_8171a2558d74c3e0[i][1] == var_2e18179083cc4185[1]) {
        level.var_8171a2558d74c3e0[i] = undefined;

        if(isint(i)) {
          function_cdc669dbc8ea2101(level.var_8171a2558d74c3e0);
        }

        var_c090b06333e956c freescriptable();
        break;
      }
    }
  }
}

function private function_5561bdf083ad6c15(scriptablestate) {
  utility::function_32b24db3127bff40("picked", scriptablestate);
  wait 2;
  self freescriptable();
}

function private function_90e2d134f2959ac8(var_504742c2e2fbaf3) {
  switch (var_504742c2e2fbaf3) {
    case 1:
      self setscriptablepartstate("impact", "small");
      break;
    case 2:
      self setscriptablepartstate("impact", "medium");
      break;
    case 3:
      self setscriptablepartstate("impact", "large");
      break;
  }

  wait 1.5;
  self freescriptable();
}

function private function_9b1cb010f1d198b9(var_504742c2e2fbaf3, impactpoint, NEPTUNE, var_f63bb4cb38d334de, var_842fba137b8c436) {
  switch (var_504742c2e2fbaf3) {
    case 1:
      var_eb827eb4629f38ce = getdvarfloat(@ "hash_498c13ae43f32879", var_842fba137b8c436.var_481e9b839b9d190e);
      var_f286d883770d508b = 0.1;
      break;
    case 2:
      var_eb827eb4629f38ce = getdvarfloat(@ "hash_498c13ae43f32879", var_842fba137b8c436.var_2ab5b100a90cdd6d);
      var_f286d883770d508b = 0.4;
      break;
    case 3:
      var_eb827eb4629f38ce = getdvarfloat(@ "hash_498c13ae43f32879", var_842fba137b8c436.var_741ee816e924eeb4);
      var_f286d883770d508b = 0.65;
      break;
  }

  if(getdvarfloat(@ "hash_9436a16f50968ec2", 0)) {
    sphere(impactpoint, getdvarfloat(@ "hash_498c13ae43f32879", var_eb827eb4629f38ce), (1, 1, 1), 0, 100);
  }

  var_e7405bf7d62c89d7 = getplayersandaiarrayinradius(impactpoint, var_eb827eb4629f38ce);

  foreach(var_34f854d455691dbe in var_e7405bf7d62c89d7) {
    if(var_34f854d455691dbe == NEPTUNE) {
      continue;
    }

    var_a41166664af6aa52 = distance(impactpoint, var_34f854d455691dbe.origin);
    var_a9e6352b74faa839 = math::lerp_fraction(0, var_842fba137b8c436.var_b81e965f6476a2af, var_a41166664af6aa52);

    if(isPlayer(var_34f854d455691dbe) && !var_34f854d455691dbe.inlaststand && !var_34f854d455691dbe.var_b6f2224be9ed1a1b) {
      switch (var_504742c2e2fbaf3) {
        case 1:
          var_5bc5067f190ab937 = var_842fba137b8c436.var_6b74d55315902350;
          var_d58c2bdde2e2c039 = var_842fba137b8c436.var_5195a386770990a2;
          break;
        case 2:
          var_5bc5067f190ab937 = var_842fba137b8c436.var_7dd6e862fc7ed6b5;
          var_d58c2bdde2e2c039 = var_842fba137b8c436.var_7fbeda66536f327b;
          break;
        case 3:
          var_5bc5067f190ab937 = var_842fba137b8c436.var_83b0766f821a32a;
          var_d58c2bdde2e2c039 = var_842fba137b8c436.var_ff8be28c4f205768;
          break;
      }

      var_bbf445ae8f4290ea = int(math::lerp(var_d58c2bdde2e2c039, var_5bc5067f190ab937, var_a9e6352b74faa839) * var_f63bb4cb38d334de);
      var_34f854d455691dbe dodamage(var_bbf445ae8f4290ea, impactpoint, NEPTUNE, NEPTUNE, "MOD_PROJECTILE", undefined, "torso_upper", undefined, 1073741824);
      var_34f854d455691dbe function_aff9e3318887c1fb(impactpoint, var_a9e6352b74faa839);
      var_48bfdc95313d4804 = var_842fba137b8c436.var_f08f1ba2707e579d;

      if(var_48bfdc95313d4804) {
        var_34f854d455691dbe shellshock_utility::_shellshock(var_48bfdc95313d4804, #"damage", 1.5);
      }

      continue;
    }

    if(isai(var_34f854d455691dbe)) {
      var_e1de85da835ab52d = NEPTUNE utility::callsharedfunc(#"zombie_neptune", #"hash_fbd76818aa0a93", var_34f854d455691dbe);

      if(!var_e1de85da835ab52d && var_a9e6352b74faa839 < var_f286d883770d508b && !var_34f854d455691dbe.magic_bullet_shield && !var_34f854d455691dbe val::get("damageshield")) {
        var_34f854d455691dbe.forceannihilate = 1;
        var_34f854d455691dbe kill();
        continue;
      }

      var_782c8a4ec62e7e4e = function_e7b2933ee390e524(var_a9e6352b74faa839, var_34f854d455691dbe.aicategory ?? "normal", var_34f854d455691dbe.maxhealth);

      if(var_782c8a4ec62e7e4e > var_34f854d455691dbe.health) {
        if(!var_34f854d455691dbe.noragdoll && !var_34f854d455691dbe.script_noragdoll) {
          var_34f854d455691dbe function_79dcf35067f0aa4a(impactpoint, var_a9e6352b74faa839);
        }
      } else if(var_34f854d455691dbe zombie_knockdown::function_99b2020a564d9c7e(impactpoint)) {
        var_34f854d455691dbe function_29853e0388efeb81(impactpoint, var_a9e6352b74faa839);
      }

      var_34f854d455691dbe dodamage(var_782c8a4ec62e7e4e, impactpoint, NEPTUNE, NEPTUNE, "MOD_PROJECTILE", undefined, "torso_upper", undefined, 1073741824);
    }
  }
}

function function_e7b2933ee390e524(var_a9e6352b74faa839, aicategory, var_27e3db4454b3fcc4) {
  var_3d062c4caeee83f5 = 0.2;
  var_4464483d28d5ab28 = 0.4;
  var_cd3dffb0a85a0ccb = 0.1;
  var_f16d1c92848e00d6 = 0.3;
  var_d360b362e9076b1f = 0.01;
  var_b8a3a4c15af00b5a = 0.1;
  var_8f788e6251884233 = 0;
  var_55334b8554eb907e = 0;

  if(aicategory == "normal") {
    var_3a5935d846b2c9d1 = math::lerp(var_4464483d28d5ab28, var_3d062c4caeee83f5, var_a9e6352b74faa839);
    return (var_27e3db4454b3fcc4 * var_3a5935d846b2c9d1);
  }

  if(aicategory == "special") {
    var_3a5935d846b2c9d1 = math::lerp(var_f16d1c92848e00d6, var_cd3dffb0a85a0ccb, var_a9e6352b74faa839);
    return (var_27e3db4454b3fcc4 * var_3a5935d846b2c9d1);
  }

  if(aicategory == "elite" || aicategory == "hvt") {
    var_3a5935d846b2c9d1 = math::lerp(var_b8a3a4c15af00b5a, var_d360b362e9076b1f, var_a9e6352b74faa839);
    return (var_27e3db4454b3fcc4 * var_3a5935d846b2c9d1);
  }

  if(aicategory == "boss") {
    var_3a5935d846b2c9d1 = math::lerp(var_55334b8554eb907e, var_8f788e6251884233, var_a9e6352b74faa839);
    return (var_27e3db4454b3fcc4 * var_3a5935d846b2c9d1);
  }

  return 0;
}

function private function_aff9e3318887c1fb(impactpoint, var_a9e6352b74faa839) {
  var_86e55fb678d98536 = 40;
  var_ee282694c7c4ed9b = 100;
  var_8fb3da75f662707c = 250;
  var_4875c4a245b82147 = vectornormalize2(self.origin - impactpoint);
  var_49942a609994af62 = vectorcross(var_4875c4a245b82147, (0, 0, 1));
  var_d750b8a81b34edc6 = math::lerp(var_8fb3da75f662707c, var_ee282694c7c4ed9b, var_a9e6352b74faa839);
  var_f186e7fac7ca9a06 = getdvarfloat(@ "hash_21bfc2f5f654ff20", var_86e55fb678d98536);
  var_ef80cc2f15de82de = getdvarfloat(@ "hash_63a5c8451997935d", var_d750b8a81b34edc6);
  var_e404e8a66729064f = rotatepointaroundvector(var_49942a609994af62, var_4875c4a245b82147, var_f186e7fac7ca9a06);
  self knockback(var_e404e8a66729064f, var_ef80cc2f15de82de, 1);
}

function private function_29853e0388efeb81(impactpoint, var_a9e6352b74faa839) {
  var_a85e18f6e2a76eef = 25;
  var_f0057641911a379a = 200;
  var_d76388e2199bd98f = 300;
  var_ef80cc2f15de82de = math::lerp(var_d76388e2199bd98f, var_f0057641911a379a, var_a9e6352b74faa839);
  var_f186e7fac7ca9a06 = var_a85e18f6e2a76eef;
  zombie_knockdown::function_6fc167d4a3590991(impactpoint, var_ef80cc2f15de82de, var_f186e7fac7ca9a06);
}

function private function_79dcf35067f0aa4a(impactpoint, var_a9e6352b74faa839) {
  var_c31dc26c108992f8 = 45;
  var_f186e7fac7ca9a06 = var_c31dc26c108992f8;
  var_ef80cc2f15de82de = math::lerp(7000, 5500, var_a9e6352b74faa839);
  var_4875c4a245b82147 = vectornormalize2(self.origin - impactpoint);
  var_49942a609994af62 = vectorcross(var_4875c4a245b82147, (0, 0, 1));
  var_e404e8a66729064f = rotatepointaroundvector(var_49942a609994af62, var_4875c4a245b82147, var_f186e7fac7ca9a06);
  var_e404e8a66729064f = var_ef80cc2f15de82de * var_e404e8a66729064f;
  self.ragdollimpactvector = var_e404e8a66729064f;
  self.ragdollhitloc = "torso_lower";
  self.forceragdollimmediate = 1;
}

function private function_47f8bd07c1e7d621(params) {
  self aisetdesiredspeed(70);

  if(self.var_c1a14ef3b76e22c5 == 3) {
    var_af7ba4bd1f2e8a0f = getdvarfloat(@ "hash_41d427bf6a5282f5", 150);
    zombie_utils::function_a8ce00e0448cb6f0("sprint", "aitype_default", 0);
    self function_786bb6aa1b76c7ee("rockThrowAttackRange", var_af7ba4bd1f2e8a0f);
  }

  function_1ec96503c85b8721();
}

function function_1ec96503c85b8721() {
  featurearray = [];
  featurearray["fight_phase"] = self.var_c1a14ef3b76e22c5;
  alias = self function_805ca5e408d630c0(self.animsetname, "ground_slam", featurearray, 0);

  if(isDefined(alias)) {
    self function_695b8e1b655c2796("ground_slam", alias);
  }

  alias = self function_805ca5e408d630c0(self.animsetname, "ranged_attack_throw", featurearray, 0);

  if(isDefined(alias)) {
    self function_695b8e1b655c2796("ranged_attack_throw", alias);
  }
}

function function_dd170c7e2f01519e(asmname, statename, params) {
  alias = self.var_c1a14ef3b76e22c5 == 1 ? "hand" : "head";
  animation = asm::asm_lookupanimfromalias(statename, alias);
  return animation;
}

function function_67a47952b52d45c1(asmname, statename, params) {
  alias = self.var_c1a14ef3b76e22c5 == 3 ? "phase3" : "default";
  animation = asm::asm_lookupanimfromalias(statename, alias);
  return animation;
}

function private function_6ebbd00d98b82397() {
  self endon(#"death");
  self.var_b2d3b88f7c1d2404 = 0;
  var_8087cdad69a61e04 = [70, 130];
  var_80991007c2fda6e9 = [70, 100];

  while(true) {
    var_316149904859a0e = getdvarfloat(@ "hash_bc9beb4a17feda29", -1);

    if(var_316149904859a0e > 0) {
      self aisetdesiredspeed(var_316149904859a0e);
      self aisettargetspeed(var_316149904859a0e);
      waitframe();
      continue;
    }

    if(self getaiblackboarddynamic("in_neptune_melee") || self getaiblackboarddynamic("in_speed_boost")) {
      waitframe();
      continue;
    }

    var_73907523da8accb4 = getdvarfloat(@ "hash_d58b71be0fba538a", 2);
    var_4d395e738e5475e0 = getdvarfloat(@ "hash_97b75af75bdcede4", 0.5);
    var_f94281509c5def5 = getdvarfloat(@ "hash_346bfd47215d456d", 250);
    var_5950ad72c654d5c1 = level.framedurationseconds / var_73907523da8accb4;
    var_7d1a27a574d80981 = level.framedurationseconds / var_4d395e738e5475e0;
    var_1e709a6c59e3ec5d = 0;
    var_12232b932fba82de = var_1e709a6c59e3ec5d;
    var_c422220816ee0427 = isDefined(self.last_dmg_struct.timehit) && gettime() - self.last_dmg_struct.timehit < var_f94281509c5def5;

    if(var_c422220816ee0427) {
      var_12232b932fba82de = 1;
    }

    if(var_12232b932fba82de > self.var_b2d3b88f7c1d2404) {
      self.var_b2d3b88f7c1d2404 = min(self.var_b2d3b88f7c1d2404 + var_5950ad72c654d5c1, var_12232b932fba82de);
    } else if(var_12232b932fba82de < self.var_b2d3b88f7c1d2404) {
      self.var_b2d3b88f7c1d2404 = max(self.var_b2d3b88f7c1d2404 - var_7d1a27a574d80981, var_12232b932fba82de);
    }

    switch (self.var_c1a14ef3b76e22c5) {
      case 1:
      case 2:
        var_2f8186549fe62e97 = var_8087cdad69a61e04;
        break;
      case 3:
        var_2f8186549fe62e97 = var_80991007c2fda6e9;
        break;
    }

    self.var_88312607381c3efa = math::remap(self.var_b2d3b88f7c1d2404, 0, 1, var_2f8186549fe62e97[0], var_2f8186549fe62e97[1]);
    self aisetdesiredspeed(self.var_88312607381c3efa);
    self aisettargetspeed(self.var_88312607381c3efa);
    waitframe();
  }
}