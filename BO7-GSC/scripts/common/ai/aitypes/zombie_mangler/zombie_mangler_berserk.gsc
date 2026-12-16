/*******************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_mangler\zombie_mangler_berserk.gsc
*******************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_mangler\zombie_mangler_ranged_attack.gsc;
#using scripts\common\callbacks;
#using scripts\common\values;

#namespace namespace_ac69c03f7b7eefc2;

function function_b9a9d04e2d594f7e(taskid, params) {
  function_dd6d54fa5b6feae8(self.var_1cb013481b1a3e53, 1);
  return anim.success;
}

function function_1ecd5bbc0727f63a() {
  self.var_f6d3933fd9164ece = 0;
  self.var_2d030a5d0bc533a4 = 0;
  self.var_1cb013481b1a3e53 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_1edc27640ca420c7;
  self.var_a1c821881fc19b42 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_1f80bb250dd51086;
  self.var_3dbdbebc782f319c = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.enragetimerenabled;
  self.var_4086dd0a0115ea82 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.enragetimer;
  self.var_307462b3bfedddea = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_d524d027bc0d3d73;
  self function_786bb6aa1b76c7ee("proximity_berserk_range", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.proximityberserkrange);
  self function_786bb6aa1b76c7ee("can_proximity_berserk", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.berserkinrange);

  if(self.var_3dbdbebc782f319c) {
    callback::add("on_zombie_ai_damaged", &function_cf5ff8c3e5d5f901);
  }
}

function function_cf5ff8c3e5d5f901(params) {
  if(self.health / self.maxhealth < self.var_307462b3bfedddea) {
    thread function_7f8ded13a93ccd47(self.var_4086dd0a0115ea82);
    callback::remove("on_zombie_ai_damaged", &function_cf5ff8c3e5d5f901);
  }
}

function private function_7f8ded13a93ccd47(duration) {
  self endon(#"death");
  wait duration;

  if(!self.var_f6d3933fd9164ece) {
    self function_786bb6aa1b76c7ee("show_berserk", 1);
  }

  function_dd6d54fa5b6feae8(0, 0);
}

function function_dd6d54fa5b6feae8(duration, disable_ranged_attack) {
  if(!isalive(self)) {
    return;
  }

  if(self.var_2d030a5d0bc533a4) {
    return;
  }

  if(self.var_f6d3933fd9164ece) {
    self notify(#"hash_29ccdfecceddc29c");

    if(!disable_ranged_attack) {
      namespace_aef48b18f1c4d84c::function_2685f4f10e1b1b49(1);
    }
  } else {
    thread function_44b000096c22d8f8();
  }

  self.var_f6d3933fd9164ece = 1;
  val::set("mangler_pain", "pain", 0);
  self enableavoidance(0);
  val::set("mangler_berserk", "collide_with_ai_allies", 0);
  self notify(#"vox_berserk");

  if(disable_ranged_attack) {
    namespace_aef48b18f1c4d84c::function_2685f4f10e1b1b49(0);
  }

  zombie_utils::function_a8ce00e0448cb6f0("sprint", "mangler_berserk", 30);

  if(duration > 0) {
    thread function_900eeb446ee8a29d(duration, disable_ranged_attack);
    return;
  }

  self.var_2d030a5d0bc533a4 = 1;
  self function_786bb6aa1b76c7ee("can_proximity_berserk", 0);
}

function function_900eeb446ee8a29d(duration, disable_ranged_attack) {
  self endon(#"death");
  self endon(#"hash_29ccdfecceddc29c");
  wait duration;
  self.var_f6d3933fd9164ece = 0;
  val::set("mangler_pain", "pain", 1);
  self notify(#"hash_2bb7addb99b3d0f4");
  val::reset("mangler_berserk", "collide_with_ai_allies");
  self enableavoidance(1);
  zombie_utils::function_a8ce00e0448cb6f0(undefined, "mangler_berserk", 30);

  if(disable_ranged_attack) {
    namespace_aef48b18f1c4d84c::function_2685f4f10e1b1b49(1);
  }

  self function_786bb6aa1b76c7ee("proximity_berserk_timer", gettime() + int(self.var_a1c821881fc19b42 * 1000));
  self function_786bb6aa1b76c7ee("in_proximity_berserk", 0);
  self notify(#"vox_calmdown");
}

function function_44b000096c22d8f8() {
  self endon(#"death");
  self endon(#"hash_2bb7addb99b3d0f4");

  while(isDefined(self)) {
    velocity = self.velocity;
    var_ec649bf9628b9bce = lengthsquared(velocity);
    var_a31efe9e906c523b = var_ec649bf9628b9bce >= 900;

    if(var_a31efe9e906c523b) {
      var_e634391cd94f5e81 = 0.2;
      move_vector = velocity * var_e634391cd94f5e81;
      predicted_pos = self getcentroid() + move_vector;
      a_zombies = getaiarrayinradius(predicted_pos, 64);

      foreach(zombie in a_zombies) {
        if(!isalive(zombie) || zombie == self) {
          continue;
        }

        if(zombie.type == "zombie" && (!isDefined(zombie.aicategory) || zombie.aicategory == "normal")) {
          facing_vec = anglesToForward(self.angles);
          enemy_vec = zombie.origin - self.origin;
          var_9daa30d9ff167aa7 = (enemy_vec[0], enemy_vec[1], 0);
          var_52e9e9b2cd47aea1 = (facing_vec[0], facing_vec[1], 0);
          var_9daa30d9ff167aa7 = vectorNormalize(var_9daa30d9ff167aa7);
          var_52e9e9b2cd47aea1 = vectorNormalize(var_52e9e9b2cd47aea1);
          enemy_dot = vectordot(var_52e9e9b2cd47aea1, var_9daa30d9ff167aa7);

          if(enemy_dot < 0) {
            continue;
          }

          if(!zombie._blackboard.zombieinknockdown) {
            zombie zombie_knockdown::function_6fc167d4a3590991(self.origin);
          }
        }
      }
    }

    wait 0.2;
  }
}