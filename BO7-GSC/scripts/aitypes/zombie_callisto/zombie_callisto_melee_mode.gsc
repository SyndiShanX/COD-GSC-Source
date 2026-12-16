/**************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_callisto\zombie_callisto_melee_mode.gsc
**************************************************************************/

#using scripts\common\status_effects\effect_stun.gsc;
#using script_7edf952f8921aa6b;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\status_effects\status_effects;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_90aceb6e9f9a25f;

function function_3aa66d7f880a42de() {
  function_bc68201769ff4631();
}

function function_e70a98b820ac4d10() {
  callback::add("on_zombie_ai_damaged", &function_146f22b83839e922);
  self function_786bb6aa1b76c7ee("zombeesattack_canattack", 0);
  thread function_1cdd341519290474();
  self.var_b10805eed71e3ca4 = 1;
  self.var_654652758acbc7c8 = 0;
  self.var_46d8fc4a40fdb46e = 0;
  self.var_a94e0f1896aa9b59 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_7aac957d3813f747;
  self.var_91298084315218bb = int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_fd5cd5edb1101460));
  self function_786bb6aa1b76c7ee("charge_cooldown", self.var_91298084315218bb);
}

function function_44b558b496502ed() {
  callback::callback(#"hash_2696b38f8e549a5c");
  callback::remove("on_zombie_ai_damaged", &function_146f22b83839e922);
  self.var_b10805eed71e3ca4 = undefined;

  if(self.var_c2c4733342e35fa9 > 0 && !istrue(self.var_ea0339471f98d3c7)) {
    self function_786bb6aa1b76c7ee("zombeesattack_canattack", 1);
  }

  self function_786bb6aa1b76c7ee("charge_cooldown", self.charge_cooldown);
  self notify(#"hash_69787bc2f1e8b7f2");
}

function private function_1cdd341519290474() {
  self endon(#"death");
  self endon(#"hash_69787bc2f1e8b7f2");
  self.var_45ab3eb74ece1e17 = 0;

  while(true) {
    self waittill(#"hash_22ebe3875c9d5d5b");
    hit_result = self getaiblackboarddynamic("charge_hit_result");

    if(hit_result == "hit") {
      self.var_45ab3eb74ece1e17 = 0;
      continue;
    }

    self.var_45ab3eb74ece1e17++;

    if(self.var_45ab3eb74ece1e17 >= self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_5ba474ae4d6712f4) {
      namespace_f4f7019540228268::stun("callisto_melee_mode_stun", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_5bf58ffd20169f0d);
      self.var_45ab3eb74ece1e17 = 0;
      self.var_654652758acbc7c8 = 0;
      self.var_46d8fc4a40fdb46e = 0;
      thread function_c8c11c49703d9673(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_5bf58ffd20169f0d, self.var_a94e0f1896aa9b59);
    }
  }
}

function private function_146f22b83839e922(params) {
  if(isPlayer(params.eattacker)) {
    if(!isDefined(self.var_f7f195338c58076c)) {
      self.var_f7f195338c58076c = self.maxhealth * self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_9abe54275c807afa / 100;
    }

    var_acc7f1c7b82b3d7a = isDefined(params.sweapon.basename) && issubstr(params.sweapon.basename, "ballisticknife");

    if(isDefined(params.smeansofdeath) && !utility::ismeleedamage(params.smeansofdeath) && !var_acc7f1c7b82b3d7a) {
      function_44b558b496502ed();
    }

    self.var_46d8fc4a40fdb46e++;

    if(status_effects::function_fa35fc2723e956eb("stun", "callisto_melee_mode_stun") && self.var_46d8fc4a40fdb46e >= self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_66aef49856e2181c) {
      namespace_f4f7019540228268::function_cf15e13610c1177("callisto_melee_mode_stun");
      self notify(#"melee_mode_stun_end");
    }

    self.var_654652758acbc7c8 += params.idamage;

    if(self.var_654652758acbc7c8 >= self.var_f7f195338c58076c) {
      namespace_f4f7019540228268::stun("callisto_melee_mode_stun", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_c90f113c51f1f39b, self.eattacker);
      self.var_45ab3eb74ece1e17 = 0;
      self.var_654652758acbc7c8 = 0;
      self.var_46d8fc4a40fdb46e = 0;
      thread function_c8c11c49703d9673(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_c90f113c51f1f39b, self.var_a94e0f1896aa9b59);
    }
  }
}

function private function_c8c11c49703d9673(var_2028affe4a2e01ca, var_dfc330ec4db1349b) {
  self notify("fd10a62f5959588d");
  self endon("fd10a62f5959588d");
  self endon(#"death");
  utility::waittill_notify_or_timeout("melee_mode_stun_end", var_2028affe4a2e01ca);
  val::set("melee_mode_grace_period", "disallow_stun", 1);
  wait var_dfc330ec4db1349b;
  val::reset("melee_mode_grace_period", "disallow_stun");
}

function function_bc68201769ff4631() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3e>", "<dev string:x4f>", &function_98c0ee873e18d808);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x63>", "<dev string:x72>", &function_39adbc08a8bad271);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x86>", "<dev string:x99>", &function_4ce83d6a3e0a8239);
  devgui::function_77df7fe7dd273e10();
}

function private function_98c0ee873e18d808() {
  var_708b855859e4538b = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xb5>");

  if(isDefined(var_708b855859e4538b)) {
    var_708b855859e4538b function_e70a98b820ac4d10();
  }
}

function private function_39adbc08a8bad271() {
  var_708b855859e4538b = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xb5>");

  if(isDefined(var_708b855859e4538b)) {
    var_708b855859e4538b function_44b558b496502ed();
  }
}

function private function_4ce83d6a3e0a8239() {
  var_708b855859e4538b = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xb5>");

  if(isDefined(var_708b855859e4538b)) {
    if(!var_708b855859e4538b.var_30ada447e0010138) {
      var_708b855859e4538b.var_30ada447e0010138 = 1;
      var_708b855859e4538b thread function_f05af7fdfcd7c48f();
      return;
    }

    var_708b855859e4538b.var_30ada447e0010138 = undefined;
    var_708b855859e4538b notify(#"hash_1f14fdf70d805ed8");
  }
}

function private function_f05af7fdfcd7c48f() {
  self endon(#"death");
  self endon(#"hash_1f14fdf70d805ed8");

  while(true) {
    if(isDefined(self.var_b10805eed71e3ca4)) {
      print3d(self.origin + (0, 0, 100), "<dev string:xc9>" + (self.var_b10805eed71e3ca4 ? "<dev string:xd6>" : "<dev string:xdb>"));
    }

    if(isDefined(self.var_45ab3eb74ece1e17)) {
      print3d(self.origin + (0, 0, 80), "<dev string:xe1>" + self.var_45ab3eb74ece1e17);
    }

    if(isDefined(self.var_f7f195338c58076c) && isDefined(self.var_654652758acbc7c8)) {
      print3d(self.origin + (0, 0, 60), "<dev string:xf6>" + self.var_f7f195338c58076c - self.var_654652758acbc7c8);
    }

    if(isDefined(self.var_46d8fc4a40fdb46e)) {
      print3d(self.origin + (0, 0, 40), "<dev string:x10a>" + self.var_46d8fc4a40fdb46e);
    }

    waitframe();
  }
}

# /