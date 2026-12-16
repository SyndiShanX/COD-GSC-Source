/*********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\shared\zombie\zombie_wander.gsc
*********************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\values;

#namespace namespace_a50d654301397324;

function function_19c231bdb6f3a83a() {
  if(isDefined(self._blackboard.var_8d34ab856208146f) && isDefined(self._blackboard.var_dd1cb4e12c4c12d2)) {
    self._blackboard.var_8d34ab856208146f = 0;
    self._blackboard.var_dd1cb4e12c4c12d2 = -1;
  }
}

function wander_listener(var_274405aedd3a2e2d, var_d75b19704bd63a8d) {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_8444622491387663");

    if(zombie_utils::function_4bf8f8029470b1a() > 20 && self.var_d6894f01a36b4ff3.var_870436057aca227) {
      move_speed = self.var_d6894f01a36b4ff3.var_870436057aca227;
    } else {
      move_speed = self.var_d6894f01a36b4ff3.wandermovetype;
    }

    zombie_utils::function_a8ce00e0448cb6f0(move_speed, "wander", 22);

    if(!self.var_d6894f01a36b4ff3.var_cfb7412a183301ad) {
      val::set("wander_listener", "collide_with_ai_allies", 0);
    }

    if(!self.var_d6894f01a36b4ff3.var_cb500ace9989e397) {
      val::set("wander_listener", "script_pushable_by_ai", 0);
      val::set("wander_listener", "script_pushable", 0);
    }

    if(self.turnrate > 0 && self.var_d6894f01a36b4ff3.var_9660839af3193e78 > 0) {
      self.turnrate *= self.var_d6894f01a36b4ff3.var_9660839af3193e78;
    }

    if(!self.var_d6894f01a36b4ff3.var_ec76dfc5bca09867) {
      var_5e5eb8ccca954fe3 = self function_3e35d42cc05b0324();
      self enabletraversals(0);
    }

    if(isfunction(var_274405aedd3a2e2d)) {
      self[[var_274405aedd3a2e2d]]();
    }

    self waittill(#"hash_e83dcc5cb18f9176");
    zombie_utils::function_a8ce00e0448cb6f0(undefined, "wander");
    val::reset_all("wander_listener");

    if(self.turnrate > 0 && self.var_d6894f01a36b4ff3.var_9660839af3193e78 > 0) {
      self.turnrate /= self.var_d6894f01a36b4ff3.var_9660839af3193e78;
    }

    if(!self.var_d6894f01a36b4ff3.var_ec76dfc5bca09867) {
      self enabletraversals(1, flat_args(var_5e5eb8ccca954fe3, var_5e5eb8ccca954fe3.size));
    }

    if(isfunction(var_d75b19704bd63a8d)) {
      self[[var_d75b19704bd63a8d]]();
    }
  }
}