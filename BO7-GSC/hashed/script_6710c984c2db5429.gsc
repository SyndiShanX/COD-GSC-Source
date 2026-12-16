/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6710c984c2db5429.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_leap_attack.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai;
#using scripts\common\ai\aitypes\zombie_karkinos\zombie_karkinos;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;

#namespace namespace_51233d160314b3e2;

function function_dac9152f7581d586() {
  namespace_f0563419ebc8af00::function_a546b564e51125f();
}

function function_cd0bbd217c5cde0a() {
  namespace_f0563419ebc8af00::function_6d2fd2ce4f250de7(0, 1);
  self.claw_hammer_range = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.clawhammerrange;
  self.var_d4c75123ac12a155 = int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_4dd65b02fee4da1a));
  self.var_2547fab6df8cb903 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ddd7eedc3f01aad1;
  self.var_d73300b744e0e6e4 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_1d687ebd10e04afd;
  self.var_d95a0929ec789409 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_1ef712fef2921332;
  self.var_dca0d319083278e3 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_da846e93741e370e;
  self.var_689df72dad48a0ca = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f4fd4d939fb2534d;
  self.var_e9a9e59262866f80 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_2c719ea973c1ab89;
  self.claw_hammer_cooldown = int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.clawhammercooldown));
  self.var_9ff4774a2a6cdce8 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_196b0266867b2a23;
  self function_786bb6aa1b76c7ee("claw_hammer_range", self.claw_hammer_range);
  assert(self.var_dca0d319083278e3 > self.var_689df72dad48a0ca, "<dev string:x24>");
}

function function_3ee07a76214c50cd(taskid) {
  ai::function_b60d6069848011a2("claw_hammer_cooldown", self.claw_hammer_cooldown);

  if(!isalive(self.enemy)) {
    function_4f6c78051a5befc7();
    return anim.failure;
  }

  self.var_b7a70401b1065e32 = 0;
  self.var_ce9d26fd37050dda = self.enemy;
  self function_f2fdf8ef124744e8(3, self.var_ce9d26fd37050dda);
  zombie_utils::function_a8ce00e0448cb6f0("sprint", "karkinos_claw_hammer_charge", 33);
  self function_786bb6aa1b76c7ee("in_claw_hammer_intro", 1);
  self function_786bb6aa1b76c7ee("in_claw_hammer", 1);

  if(getdvarint(@ "hash_a633af809be097a1", 1)) {
    zombie_karkinos::function_71f2ed7dd8e85bc8(0, "claw_hammer");
  }

  return anim.success;
}

function ZombieKarkinosDoClawHammer(params) {
  if(!isalive(self.var_ce9d26fd37050dda)) {
    return anim.failure;
  }

  if(self.var_ce9d26fd37050dda.ignoreme) {
    return anim.failure;
  }

  if(zombie_stun::is_stunned()) {
    return anim.failure;
  }

  if(self getaiblackboarddynamic("in_claw_hammer") != 1) {
    return anim.failure;
  }

  assert(isDefined(self.var_b7a70401b1065e32));

  if(self.var_b7a70401b1065e32 == 0) {
    if(self getaiblackboarddynamic("in_claw_hammer_intro") != 1) {
      self.var_b7a70401b1065e32 = 1;

      if(getdvarint(@ "hash_3de153bc9559505f", 1) > 0) {
        if(distancesquared(self.var_ce9d26fd37050dda.origin, self.origin) < 1000000) {
          self.var_ce9d26fd37050dda playrumblelooponentity("damage_light");
          thread function_f5119b3f19298023(self.var_ce9d26fd37050dda);
          thread function_3a8eb8045dcf1a6f(self.var_ce9d26fd37050dda);
        }
      } else {
        self.var_ce9d26fd37050dda playrumblelooponentity("damage_light");
        thread function_f5119b3f19298023(self.var_ce9d26fd37050dda);
      }

      thread function_d73ec0905bcf6a4a();
      self.var_f696659c28bf9366 = gettime() + self.var_d4c75123ac12a155;
    }
  }

  if(self.var_b7a70401b1065e32 == 1) {
    if(self.var_f696659c28bf9366 <= gettime()) {
      return anim.failure;
    }

    if(distancesquared(self.origin, self.var_ce9d26fd37050dda.origin) < squared(self.var_e9a9e59262866f80)) {
      if(!function_dd1faccb1a5a45dc()) {
        self.var_b7a70401b1065e32 = 2;
        return anim.running;
      }

      if(isPlayer(self.var_ce9d26fd37050dda)) {
        self.var_43acac8796301e81 = self.var_ce9d26fd37050dda;
      }

      thread ground_slam();
      return anim.success;
    }
  }

  if(self.var_b7a70401b1065e32 == 2) {
    if(self.var_f696659c28bf9366 <= gettime()) {
      return anim.failure;
    }

    if(distancesquared(self.origin, self.var_ce9d26fd37050dda.origin) < squared(self.var_a585a8142251d3d0)) {
      return anim.failure;
    }
  }

  return anim.running;
}

function function_9a6ac45a8b9cdb96(taskid) {
  function_4f6c78051a5befc7();
}

function private function_d73ec0905bcf6a4a() {
  self endon(#"death");
  self endon(#"hash_ae62ee347dfb1207");
  self endon(#"claw_hammer_cleaned_up");

  while(true) {
    var_e634391cd94f5e81 = 0.2;
    move_vector = self.velocity * var_e634391cd94f5e81;
    predicted_pos = self getcentroid() + move_vector;
    a_zombies = getaiarrayinradius(predicted_pos, 64);

    foreach(zombie in a_zombies) {
      if(!isalive(zombie) || zombie == self) {
        continue;
      }

      if(zombie.type == "zombie" && (!isDefined(zombie.aicategory) || zombie.aicategory == "normal")) {
        if(!math::is_point_in_front(zombie.origin)) {
          continue;
        }

        if(!zombie._blackboard.zombieinknockdown) {
          zombie zombie_knockdown::function_6fc167d4a3590991(self.origin);
        }
      }
    }

    wait 0.2;
  }
}

function function_dd1faccb1a5a45dc() {
  assert(self.var_ce9d26fd37050dda);

  foreach(player in level.players) {
    if(player vehicle::is_in_vehicle()) {
      if(distancesquared(player.origin, self.var_ce9d26fd37050dda.origin) < 4000000) {
        return false;
      }
    }
  }

  var_b9c1820fa83d0c2e = self.var_ce9d26fd37050dda.origin;
  var_273d5beb82f57260 = var_b9c1820fa83d0c2e - self.origin;
  var_51cc1f09d2a6f12c = length2d(var_273d5beb82f57260);
  var_8715145d4d2d1b09 = min(var_51cc1f09d2a6f12c - self.var_9ff4774a2a6cdce8, self._blackboard.var_6dc50e9edbfedf79);
  var_78b9f9eaceced753 = var_51cc1f09d2a6f12c - var_8715145d4d2d1b09;
  var_81fb3094c65c6b09 = var_b9c1820fa83d0c2e - vectornormalize2(var_273d5beb82f57260) * var_78b9f9eaceced753;
  var_7cc25b1fa79f682b = var_81fb3094c65c6b09 - self.origin;

  if(vectordot(var_7cc25b1fa79f682b, anglesToForward(self.angles)) <= 0) {
    return false;
  }

  vehicles = vehicle_getarrayinradius(var_81fb3094c65c6b09, 750, 500);

  if(vehicles.size > 0) {
    return false;
  }

  var_81fb3094c65c6b09 = self function_351cbae8705f818b(var_81fb3094c65c6b09, (0, 0, 0), 0);

  if(!isDefined(var_81fb3094c65c6b09) || self function_115ace7999b27fd4(var_81fb3094c65c6b09)) {
    return false;
  }

  if(getdvarint(@ "hash_848d7b1aabe8fa00", 0) == 1) {
    circle(var_81fb3094c65c6b09, 15, undefined, (0, 1, 1), 0, 200);
  }

  self._blackboard.var_497e751941b50bed = var_81fb3094c65c6b09;
  return true;
}

function private ground_slam() {
  self notify(#"hash_ac5350e0acefd25e");
  self endon(#"hash_ac5350e0acefd25e");
  self endon(#"death");
  self waittill(#"leap_landed");

  function_c5e4131dda8eba2();

  ent_array = getplayersandaiarrayinradius(self.origin, self.var_d73300b744e0e6e4);

  foreach(ent in ent_array) {
    if(!isalive(ent) || ent == self) {
      continue;
    }

    if(isPlayer(ent)) {
      damage = self.var_dca0d319083278e3 - self.var_689df72dad48a0ca;
      ent dodamage(damage, self.origin, self, self, "MOD_CRUSH", undefined, undefined, undefined);
      ent playRumbleOnEntity("ground_pound_land");
      ent earthquakeforplayer(0.75, 0.75, self.origin, self.var_d73300b744e0e6e4);
      continue;
    }

    if(ent.type == "zombie" && (!isDefined(ent.aicategory) || ent.aicategory == "normal")) {
      if(!ent._blackboard.zombieinknockdown) {
        ent zombie_knockdown::function_6fc167d4a3590991(self.origin);
      }
    }
  }
}

function function_4f6c78051a5befc7() {
  self endon(#"death");
  var_27a14afefb1431cd = self.var_b7a70401b1065e32 == 2;
  self.var_ce9d26fd37050dda = undefined;
  self.var_b7a70401b1065e32 = undefined;
  self function_f2df0257c63f229("in_claw_hammer_intro");
  self function_f2df0257c63f229("in_claw_hammer");
  self clearbtgoal(3);
  zombie_utils::function_a8ce00e0448cb6f0(undefined, "karkinos_claw_hammer_charge", 33);
  self notify(#"claw_hammer_cleaned_up");

  if(getdvarint(@ "hash_a633af809be097a1", 1)) {
    if(var_27a14afefb1431cd) {
      thread function_7e11c9b61c1aa349(3);
      return;
    }

    zombie_karkinos::function_5d9dd6b1a00c39bd("claw_hammer");
  }
}

function private function_7e11c9b61c1aa349(delay_seconds) {
  self endon(#"death");
  wait delay_seconds;
  zombie_karkinos::function_5d9dd6b1a00c39bd("claw_hammer");
}

function function_9a8c9bc3cb591e9b(taskid) {
  val::set("karkinos_ground_slam", "disallow_stun", 1);
  val::set("karkinos_ground_slam", "stunned", 0);
  val::set("karkinos_ground_slam", "pain", 0);
  val::set("karkinos_ground_slam", "special_pain", 0);

  if(getdvarint(@ "hash_a633af809be097a1", 1)) {
    zombie_karkinos::function_71f2ed7dd8e85bc8(0, "claw_hammer_leap");
  }

  return anim.success;
}

function function_66dae5fbbf6ebe9c(taskid) {
  val::reset_all("karkinos_ground_slam");

  if(getdvarint(@ "hash_a633af809be097a1", 1)) {
    zombie_karkinos::function_5d9dd6b1a00c39bd("claw_hammer_leap");
  }
}

function private function_f5119b3f19298023(var_ae66190b08c93791) {
  self notify(#"hash_8a87c7c00e109a73");
  self endon(#"hash_8a87c7c00e109a73");
  utility::waittill_any("death", "claw_hammer_cleaned_up", "out_of_rumble_range");

  if(var_ae66190b08c93791) {
    var_ae66190b08c93791 stoprumble("damage_light");
  }
}

function private function_3a8eb8045dcf1a6f(var_ae66190b08c93791) {
  self endon(#"death");
  self endon(#"claw_hammer_cleaned_up");
  var_ae66190b08c93791 endon(#"death");
  rumble_playing = 1;

  while(true) {
    in_range = distancesquared(self.origin, var_ae66190b08c93791.origin) < 1000000;

    if(!in_range && rumble_playing) {
      self notify(#"out_of_rumble_range");
      rumble_playing = 0;
    } else if(in_range && !rumble_playing) {
      var_ae66190b08c93791 playrumblelooponentity("damage_light");
      thread function_f5119b3f19298023(self.var_ce9d26fd37050dda);
      rumble_playing = 1;
    }

    wait 0.5;
  }
}

function private function_c5e4131dda8eba2() {
  if(getdvarint(@ "hash_848d7b1aabe8fa00", 0) == 1) {
    circle(self.origin, self.var_d73300b744e0e6e4, undefined, (1, 0, 0), 0, 10);
    circle(self.origin, self.var_d95a0929ec789409, undefined, (1, 1, 0), 0, 10);
  }
}

function private function_561fee8688d973c(var_f370b69d0d8846ba, target_pos) {
  if(getdvarint(@ "hash_848d7b1aabe8fa00", 0) == 1) {
    sphere(var_f370b69d0d8846ba, 5, (1, 0, 0), 0);
    line(self.origin, target_pos, (1, 1, 0), 1, 0);
  }
}

function private function_aba67782214c7aa8(enemy_pos, target_pos, var_277ce6d553e9257b) {
  if(getdvarint(@ "hash_848d7b1aabe8fa00", 0) == 1) {
    duration = utility::function_329f35afae907694(var_277ce6d553e9257b);
    circle(target_pos, 5, (0, 0, 1), (1, 1, 1), 0, duration);
    line(enemy_pos, target_pos, (1, 1, 1), 1, 0, duration);
  }
}

# /