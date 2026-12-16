/*****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_neptune\zombie_neptune_melee.gsc
*****************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using script_68af0df7ea34684e;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\shellshock_utility;
#using scripts\common\throttle;
#using scripts\common\utility;

#namespace namespace_67f369acff100b69;

function function_a38858e4f5328064() {
  template = callback::get_template(self.animsetname);
  template callback::add(#"hash_696b6f168d1d9c5c", &function_4087ee0a6beccaf8);
}

function function_b3d022d1254d2fda() {
  self.var_abf0b408c96a796 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_764168232ab816a3;
  self.var_94e31772fab0c17b = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ccbb8bb8fff02ac;
  utility::ent_flag_set("melee_range_defined");
  thread function_f98058533d9911cf();
  thread function_78ad55988f9e7883();
}

function private function_4087ee0a6beccaf8(params) {
  switch (self.var_c1a14ef3b76e22c5) {
    case 2:
      self.var_abf0b408c96a796 += 5;
      self.var_94e31772fab0c17b += 5;
      break;
    case 3:
      self.var_abf0b408c96a796 += 10;
      self.var_94e31772fab0c17b += 10;
      break;
  }
}

function private function_f98058533d9911cf() {
  self notify(#"hash_ec619dc875d06d73");
  self endon(#"hash_ec619dc875d06d73");
  self endon(#"death");
  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb), "<dev string:x24>");
  var_1d04b54708274076 = 0.8;
  var_1ba4cc80626327ba = -75;
  var_dec8e3862d11b1a6 = 25;
  var_8853bc68534d69f8 = 100;

  while(true) {
    self waittill(#"neptune_melee_start");
    namespace_45591fb25244d549::function_cede8b4d4a5ae444(self.var_5c63f9b326faec9a ?? self.enemy);

    if(isDefined(self.var_5c63f9b326faec9a)) {
      targetpos = self.var_5c63f9b326faec9a.origin;
    } else {
      targetpos = self.enemy.origin;
    }

    var_239a850bce63f141 = utility::drop_to_ground(self.origin + anglesToForward(self.angles) * 100, 300, undefined, undefined, undefined, undefined, 1);
    var_a935245ee6a2bc39 = var_239a850bce63f141[0];
    var_731742aa115cc182 = var_239a850bce63f141[1];

    if(targetpos && var_a935245ee6a2bc39[2] - targetpos[2] >= var_8853bc68534d69f8) {
      var_a935245ee6a2bc39 = (var_a935245ee6a2bc39[0], var_a935245ee6a2bc39[1], targetpos[2]);
    }

    var_2124c9ed490b8c33 = clamp(angleclamp180(vectortopitch(var_a935245ee6a2bc39 - self.origin) * -1), -45, 45);

    if(vectordot(var_731742aa115cc182, anglestoup(self.angles)) >= var_1d04b54708274076 && var_a935245ee6a2bc39[2] - self.origin[2] <= var_1ba4cc80626327ba) {
      var_2124c9ed490b8c33 += var_dec8e3862d11b1a6;
    }

    self function_a8fe8d86843b9cee(var_2124c9ed490b8c33);
    self function_786bb6aa1b76c7ee("in_neptune_melee", 1);
    thread function_4a8f2a195e3300ce();
    thread function_fb84666ad0a080b4();
    self waittill(#"bmeleeended");
  }
}

function private function_78ad55988f9e7883() {
  self notify(#"hash_26b85c4a01c0b100");
  self endon(#"hash_26b85c4a01c0b100");
  self endon(#"death");

  if(!isDefined(level.search_for_nearby_enemy_to_melee_throttle)) {
    level.search_for_nearby_enemy_to_melee_throttle = throttle::throttle_initialize("search_for_nearby_enemy_to_melee_throttle");
  }

  utility::ent_flag_wait_or_timeout("melee_range_defined", 3);
  self.var_d0cca345699efde6 = 1;
  self.var_c84676ea34e98cd0 = gettime();
  self.var_2051661dc9d1c736 = utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_2051661dc9d1c736);
  var_3d227516f4835444 = squared(self.var_abf0b408c96a796);

  while(true) {
    throttle::throttle_wait_in_queue(level.search_for_nearby_enemy_to_melee_throttle, self);

    if(level.players.size <= 1) {
      if(!level callback::exists(#"player_connect", &function_62673c5b022fba81)) {
        level callback::add(#"player_connect", &function_62673c5b022fba81);
      }

      self waittill(#"hash_9657448ad066b23d");
      continue;
    }

    if(gettime() - self.var_c84676ea34e98cd0 <= self.var_2051661dc9d1c736) {
      wait utility::function_6f5d2e1f1ff70482(self.var_2051661dc9d1c736 - gettime() - self.var_c84676ea34e98cd0);
      continue;
    }

    if(self getaiblackboarddynamic("in_neptune_melee") || self getaiblackboarddynamic("neptune_melee_non_main_enemy") || self getaiblackboarddynamic("in_ground_slam") || self._blackboard.zombieunreachableisattacking || self getaiblackboarddynamic("in_weakspot_break")) {
      utility::waittill_any_in_array_or_timeout(["bmeleeended", "ground_slam_end", "terminate_ranged_attack", "special_pain_end"], 10);
      continue;
    }

    if(!self.var_d0cca345699efde6) {
      continue;
    }

    if(!isDefined(self.enemy)) {
      continue;
    }

    var_a55df8993943a22e = distance2dsquared(self.origin, self.enemy.origin);

    if(var_a55df8993943a22e > var_3d227516f4835444) {
      var_27de85286c20711b = namespace_45591fb25244d549::function_829e4133fa8fe7cd(self.enemy);

      if(var_27de85286c20711b) {
        var_cf162c2cdbdd9498 = self.var_94e31772fab0c17b;
      } else {
        var_cf162c2cdbdd9498 = self.var_abf0b408c96a796;
      }

      var_e65616d02ef8f372 = self function_f017e352a29a57a1(self.origin, var_cf162c2cdbdd9498, 1);

      foreach(var_b639a50cb94dcc87 in var_e65616d02ef8f372) {
        if(!isalive(var_b639a50cb94dcc87) || self.enemy == var_b639a50cb94dcc87 || var_b639a50cb94dcc87.inlaststand) {
          continue;
        }

        self function_786bb6aa1b76c7ee("neptune_melee_non_main_enemy", 1);
        self.var_5c63f9b326faec9a = var_b639a50cb94dcc87;
        self.var_c84676ea34e98cd0 = gettime();
        break;
      }
    }
  }
}

function private function_4a8f2a195e3300ce() {
  self notify(#"hash_d4e9c1ac3b5b3754");
  self endon(#"hash_d4e9c1ac3b5b3754");
  self endon(#"death");
  self endon(#"bmeleeended");
  self endon(#"neptune_melee_swipe_end");
  asm::function_7256f5ba459c840b("melee_in");
  self waittill(#"neptune_melee_swipe_start", var_c9ce387bec7fbd9a, var_f952a2efb2e7e3c2);
  self.var_68823ab149edc966 = [];

  while(true) {
    if(isDefined(self.enemy)) {
      var_1d8f9951cad1673b = vectortoyaw(isDefined(self.var_5c63f9b326faec9a) ? self.var_5c63f9b326faec9a.origin - self.origin : self.enemy.origin - self.origin);
      self orientmode("face angle", var_1d8f9951cad1673b, 1);
    }

    if(getdvarfloat(@ "hash_ba4ebbe9076e3a58", 0)) {
      sphere(self.enemy.origin, 10, (1, 1, 1), 0, 10);
    }

    function_ee75893dac270a8f(var_c9ce387bec7fbd9a, var_f952a2efb2e7e3c2);
    waitframe();
  }
}

function private function_fb84666ad0a080b4() {
  self notify(#"hash_825861acff8339a3");
  self endon(#"hash_825861acff8339a3");
  self endon(#"death");
  self waittill(#"bmeleeended");
  self function_786bb6aa1b76c7ee("in_neptune_melee", 0);

  if(self getaiblackboarddynamic("neptune_melee_non_main_enemy")) {
    self function_786bb6aa1b76c7ee("neptune_melee_non_main_enemy", 0);
    self.var_5c63f9b326faec9a = undefined;
  }
}

function function_ee75893dac270a8f(var_c9ce387bec7fbd9a, var_f952a2efb2e7e3c2) {
  var_320638c4d536a69b = 50;
  var_d8b3986ad2141972 = 300;
  var_2b568c23530c62d8 = 25;

  switch (self.var_c1a14ef3b76e22c5) {
    case 1:
      var_a6f30fb8e34febc1 = 100;
      break;
    case 2:
      var_a6f30fb8e34febc1 = 150;
      break;
    case 3:
      var_a6f30fb8e34febc1 = 170;
      break;
  }

  var_bd49255cc5540b84 = self gettagorigin(var_c9ce387bec7fbd9a);
  var_bf2f73af3187e876 = getplayersandaiarrayinradius(var_bd49255cc5540b84, var_a6f30fb8e34febc1);

  if(getdvarfloat(@ "hash_ba4ebbe9076e3a58", 0)) {
    sphere(var_bd49255cc5540b84, var_a6f30fb8e34febc1, (1, 0, 0), 0, 10);
  }

  if(var_bf2f73af3187e876.size > 0) {
    foreach(potentialtarget in var_bf2f73af3187e876) {
      if(potentialtarget == self || !isalive(potentialtarget) || potentialtarget.inlaststand) {
        continue;
      }

      if(arraycontains(self.var_68823ab149edc966, potentialtarget)) {
        continue;
      }

      if(isPlayer(potentialtarget)) {
        switch (self.var_c1a14ef3b76e22c5) {
          case 1:
            var_3377604748bdb2d9 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_3f3464bd27e1fca5;
            break;
          case 2:
            var_3377604748bdb2d9 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_fd30fc2c42eaf0d2;
            break;
          case 3:
            var_3377604748bdb2d9 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_3f736ab24483c153;
            break;
        }

        var_48bfdc95313d4804 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ca1496163801594a;

        if(var_48bfdc95313d4804) {
          potentialtarget shellshock_utility::_shellshock(var_48bfdc95313d4804, #"damage", 1.5);
        }

        potentialtarget function_aff9e3318887c1fb(self);
        callback::callback(#"hash_a8c190693150f3fb");
      } else if(isai(potentialtarget)) {
        var_3377604748bdb2d9 = function_e7b2933ee390e524(potentialtarget.aicategory, potentialtarget.maxhealth);

        if(var_3377604748bdb2d9 < potentialtarget.health) {
          switch (var_f952a2efb2e7e3c2) {
            case #"hash_c9b3133a17a3b2d0":
              var_4875c4a245b82147 = anglestoright(self.angles);
              break;
            case #"hash_96815ce4f2a3dbc5":
              var_4875c4a245b82147 = anglestoleft(self.angles);
              break;
          }

          potentialtarget zombie_knockdown::function_6fc167d4a3590991(var_bd49255cc5540b84 + var_4875c4a245b82147 * var_320638c4d536a69b, var_d8b3986ad2141972, var_2b568c23530c62d8);
        } else if(!potentialtarget.noragdoll && !potentialtarget.script_noragdoll) {
          potentialtarget function_79dcf35067f0aa4a(self, var_f952a2efb2e7e3c2);
        }
      }

      potentialtarget dodamage(var_3377604748bdb2d9, self.origin, self, self, "MOD_MELEE", undefined, "torso_upper", undefined, 1073741824);
      self.var_68823ab149edc966[self.var_68823ab149edc966.size] = potentialtarget;
    }
  }
}

function private function_aff9e3318887c1fb(NEPTUNE) {
  var_380469c1e29dcfd6 = 3500;
  var_d3fceea4b8e08870 = 30;

  switch (NEPTUNE.var_c1a14ef3b76e22c5) {
    case 1:
      meleeknockbackstrength = NEPTUNE.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_2e41253028cb114a;
      break;
    case 2:
      meleeknockbackstrength = NEPTUNE.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_78d5e3304052de6b;
      break;
    case 3:
      meleeknockbackstrength = NEPTUNE.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_1717d8f060087598;
      break;
  }

  var_4875c4a245b82147 = anglesToForward(NEPTUNE.angles);
  var_49942a609994af62 = vectorcross(var_4875c4a245b82147, (0, 0, 1));
  var_e404e8a66729064f = rotatepointaroundvector(var_49942a609994af62, var_4875c4a245b82147, var_d3fceea4b8e08870);

  if(isDefined(self.var_391c438e89316bba) && gettime() - self.var_391c438e89316bba < var_380469c1e29dcfd6) {
    var_bccf9a2ba34d4a8e = getdvarfloat(@ "hash_52d57844961adcd", 1.4);
    meleeknockbackstrength *= var_bccf9a2ba34d4a8e;
  }

  self.var_391c438e89316bba = gettime();
  self knockback(var_e404e8a66729064f, getdvarfloat(@ "hash_901e6b56b44bf5f0", meleeknockbackstrength), 1);
}

function private function_e7b2933ee390e524(aicategory, var_27e3db4454b3fcc4) {
  if(!aicategory) {
    aicategory = "normal";
  }

  var_a6ff3d88679a65b9 = 0.5;
  var_e89f5b8f9b15078f = 0.1;
  var_6cdfd9a7c8d3500b = 0.01;
  var_bfceb7e76d6cc067 = 0;

  switch (aicategory) {
    case #"hash_84fcf5e68d7230b2":
      return (var_27e3db4454b3fcc4 * var_a6ff3d88679a65b9);
    case #"hash_8c089e813083e510":
      return (var_27e3db4454b3fcc4 * var_e89f5b8f9b15078f);
    case #"hash_7b0e2f2ed84f34":
    case #"hash_4e47eb6c32f5b165":
      return (var_27e3db4454b3fcc4 * var_6cdfd9a7c8d3500b);
    case #"hash_7e8a002ed096276c":
      return (var_27e3db4454b3fcc4 * var_bfceb7e76d6cc067);
    default:
      return 0;
  }
}

function private function_79dcf35067f0aa4a(NEPTUNE, var_f952a2efb2e7e3c2) {
  var_4631da19f0c93052 = 7000;
  var_c31dc26c108992f8 = 20;

  switch (var_f952a2efb2e7e3c2) {
    case #"hash_c9b3133a17a3b2d0":
      var_4875c4a245b82147 = anglestoleft(NEPTUNE.angles);
      break;
    case #"hash_96815ce4f2a3dbc5":
      var_4875c4a245b82147 = anglestoright(NEPTUNE.angles);
      break;
  }

  var_49942a609994af62 = vectorcross(var_4875c4a245b82147, (0, 0, 1));
  var_e404e8a66729064f = rotatepointaroundvector(var_49942a609994af62, var_4875c4a245b82147, var_c31dc26c108992f8);
  var_e404e8a66729064f = var_4631da19f0c93052 * var_e404e8a66729064f;
  self.ragdollimpactvector = var_e404e8a66729064f;
  self.ragdollhitloc = "torso_lower";
  self.forceragdollimmediate = 1;
}

function private function_62673c5b022fba81(params) {
  self notify(#"hash_9657448ad066b23d");
  level callback::remove(#"player_connect", &function_62673c5b022fba81);
}