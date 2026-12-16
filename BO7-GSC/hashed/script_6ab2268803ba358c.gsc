/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6ab2268803ba358c.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_4f9ce8d249a99f4a;
#using scripts\common\status_effects\effect_burn;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\gametypes\common;
#using scripts\mp\weapons;

#namespace namespace_97cff5504410cab3;

function main() {
  level.var_52412a9ae42a2461 = [];
  level.var_75f754b72d745ac3 = throttle::throttle_initialize("lava_flow_scorched_zombie", 1);
  level utility::flag_wait("scriptables_ready");
  level thread function_3022f0df31030b59();
}

function function_3022f0df31030b59() {
  level endon(#"game_ended");
  var_d49bdc4a13e41add = utility::getStruct("border_lv", "targetname");
  var_d49bdc4a13e41add.trigger = getEnt(var_d49bdc4a13e41add.target, #targetname);
  var_d49bdc4a13e41add thread function_5ebea98343759f73();
  level.var_52412a9ae42a2461[level.var_52412a9ae42a2461.size] = var_d49bdc4a13e41add.trigger;
  level utility::callsharedfunc(#"equipment", #"hash_72c7c53eb92e361f", var_d49bdc4a13e41add.trigger);
}

function function_5ebea98343759f73() {
  level endon(#"game_ended");
  level endon(#"hash_aa3ae7713773ce31");

  while(true) {
    self.trigger waittill(#"trigger", ent);

    if(self.var_720d76073251b89a) {
      waitframe();
      continue;
    }

    if(!ent.var_d682d30b84057103) {
      ent.var_d682d30b84057103 = 1;

      if(isPlayer(ent) && !player::isinlaststand()) {
        ent thread function_76024fb2f82f0bfc(self);
        continue;
      }

      ent thread function_dbd4e7781bf77c(self);
    }
  }
}

function function_dbd4e7781bf77c(var_5e7786ef4c179a5a) {
  self notify(#"hash_42ac1146c6495303");
  self endon(#"hash_42ac1146c6495303");
  level endon(#"game_ended");
  self endon(#"death");

  if(!isDefined(self)) {
    return;
  } else if(self.var_66f3cbed3259b86f) {
    return;
  } else if(!isDefined(self._blackboard)) {
    self.var_d682d30b84057103 = 0;
    return;
  }

  var_ec087502f3f30c3c = self.classname == "actor_sat_dawg" ? 1 : 0;

  if(!var_ec087502f3f30c3c) {
    function_6d0199df77d32abb(1);
  }

  dmg = function_bab5c6e5560fe328();
  var_a5f3b900d7c941e2 = randomfloatrange(0.5, 1);
  dmg *= var_a5f3b900d7c941e2;

  while(isalive(self) && self istouching(var_5e7786ef4c179a5a.trigger) && !var_5e7786ef4c179a5a.var_720d76073251b89a) {
    if(var_ec087502f3f30c3c) {
      if(self.crate.physicsactivated) {
        wait 1;
        continue;
      }
    }

    thread effect_burn::burn(1, dmg, 1, var_5e7786ef4c179a5a.trigger, "lf_val_string", undefined, undefined, undefined, 1);
    wait 1;
  }

  if(!var_ec087502f3f30c3c) {
    function_6d0199df77d32abb(0);
  }

  self.var_d682d30b84057103 = 0;
}

function function_76024fb2f82f0bfc(var_5e7786ef4c179a5a) {
  self notify(#"hash_903b143c04d0c631");
  self endon(#"hash_903b143c04d0c631");
  level endon(#"game_ended");
  self endon(#"disconnect");
  function_aca0b303154a4d67(1);
  function_e4fdf8fdb769a73e(1);
  function_630b92e6c45437f0();
  utility::function_7c10ea82c1e305b8("burning", "active");
  dmg = function_bab5c6e5560fe328();

  while(self istouching(var_5e7786ef4c179a5a.trigger) && !var_5e7786ef4c179a5a.var_720d76073251b89a && !player::isinlaststand() && isalive(self)) {
    thread effect_burn::burn(1, dmg, 1, self, "lf_val_string");
    wait 1;
  }

  function_aca0b303154a4d67(0);
  function_e4fdf8fdb769a73e(0);
  utility::function_7c10ea82c1e305b8("burning", "neutral");
  self.var_d682d30b84057103 = 0;
}

function function_aca0b303154a4d67(state) {
  if(state) {
    weapons::function_4512b7715789e4cf("lf_val_string", 0.65);
    common::function_1f09590404e452e4("lf_val_string", 0.65);
    weapons::updatemovespeedscale();
    return;
  }

  weapons::function_986fc44dada307f4("lf_val_string");

  if(common::function_8ff835bf23198a0("lf_val_string")) {
    common::function_d85a92c557ea5a52("lf_val_string");
  }

  weapons::updatemovespeedscale();
}

function function_630b92e6c45437f0() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_phd_flopper", #"phdflopper_safe_slide")) {
    wait 0.5;
  }

  if(self issprintsliding()) {
    self function_64f1800c957cf63c();
  }
}

function function_e4fdf8fdb769a73e(state) {
  if(state) {
    val::set("lf_val_string", "supersprint", 0);
    val::set("lf_val_string", "killstreaks", 0);

    if(self isstanceallowed("stand")) {
      self setstance("stand");
      val::set("lf_val_string", "prone", 0);
      val::set("lf_val_string", "crouch", 0);
    }

    return;
  }

  val::reset_all("lf_val_string");
}

function function_6d0199df77d32abb(state) {
  self.var_a13bed1ac47e1b2c = state;
  self.no_powerups = state;
  self.forceannihilate = state;
}

function function_bab5c6e5560fe328() {
  if(isPlayer(self)) {
    if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_phd_flopper", #"phdflopper_safe_slide")) {
      if(self issprintsliding()) {
        dmg = 0;
      } else {
        dmg = 20;
      }
    } else {
      dmg = 20;
    }
  } else if(isai(self)) {
    var_36283cf7fdfe8b61 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", 1);

    if(isDefined(self.aicategory)) {
      switch (self.aicategory) {
        case #"hash_84fcf5e68d7230b2":
        default:
          dmg = var_36283cf7fdfe8b61 * 0.05;
          break;
        case #"hash_8c089e813083e510":
          dmg = var_36283cf7fdfe8b61 * 0.05;
          break;
        case #"hash_7b0e2f2ed84f34":
        case #"hash_4e47eb6c32f5b165":
          dmg = var_36283cf7fdfe8b61 * 0.05;
          break;
      }
    } else if(self.classname == "actor_sat_dawg") {
      dmg = self.maxhealth * 0.05;
    } else {
      dmg = 20;
    }

    if(self.subclass == "zombie_base_armored_agni") {
      dmg = 0;
    }

    if(self.subclass == "zombie_hellhound") {
      dmg = 0;
    }
  } else {
    dmg = 20;
  }

  return dmg;
}