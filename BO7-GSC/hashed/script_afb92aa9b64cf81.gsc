/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_afb92aa9b64cf81.gsc
*********************************************/

#using script_16ea1b94f0f381b3;
#using script_32fa79d079aea5f0;
#using script_670486d63d6d8151;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\utility;

#namespace namespace_d0ea77c6c67ca69e;

function function_b003b34aadc2c3a0(var_4b4d72d84afd1ebd) {
  if(isDefined(var_4b4d72d84afd1ebd)) {
    utility::add_fx("triton_foot_stomp_ground_impact_fx", var_4b4d72d84afd1ebd.var_154e12b7cee56903);
  }
}

function function_199685f339d4c809() {
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_f3008418bc1b8cfa", &function_61fc54607bf7aee0);
}

function function_37072375321cf996() {
  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb), "<dev string:x24>");
  self._blackboard.var_5692974bb0dd3579 = int(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.footstompattackrange);
  self._blackboard.var_f98a47aa5cd0dadf = 40;
  self.var_43bac716d39a83e0 = getdvarfloat(@ "hash_be9c1052981eee22", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_43bac716d39a83e0);
  self.var_77998900691948fb = getdvarfloat(@ "hash_87cee7a55e670d95", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_77998900691948fb);
  self function_786bb6aa1b76c7ee("footStompAttackRange", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.footstompattackrange);
  utility::ent_flag_set("foot_stomp_range_defined");
  thread function_69c8d4151564e74d();
}

function function_35ee7cd38d98296d(minrange, maxrange) {
  if(isDefined(minrange)) {
    self.var_77998900691948fb = minrange;
  }

  if(isDefined(maxrange)) {
    self.var_43bac716d39a83e0 = maxrange;
  }
}

function function_d3f4ab24f397b1e7(var_248dd919400ff9a0) {
  self._blackboard.var_5692974bb0dd3579 = int(var_248dd919400ff9a0);
  self function_786bb6aa1b76c7ee("footStompAttackRange", int(var_248dd919400ff9a0));
}

function private function_69c8d4151564e74d() {
  self endon(#"death");
  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb), "<dev string:x24>");

  while(true) {
    while(self getaiblackboarddynamic("in_foot_stomp")) {
      waitframe();
    }

    if(self getaiblackboarddynamic("foot_stomp_nearby_enemy")) {
      self function_786bb6aa1b76c7ee("foot_stomp_nearby_enemy", 0);
    }

    self waittill(#"hash_86e09715004d3e31");
    thread function_e16531dbb2fb2d4f();
  }
}

function private function_e16531dbb2fb2d4f() {
  self notify(#"hash_26df1873d051bed4");
  self endon(#"hash_26df1873d051bed4");
  var_cf13477fe2b9fc7d = getdvarfloat(@ "hash_81d94142c7210fe", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_21ac69116d8ff100);
  var_3f9fe6c6d730bba8 = getdvarfloat(@ "hash_a218d792b2acbbd9", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_a59dfc417f52950d);
  var_97b2e397e7f1348b = 140;

  if(isDefined(self.var_d5406f9626075326)) {
    self orientmode("face angle", vectortoyaw(self.var_d5406f9626075326.origin - self.origin));
  } else if(isDefined(self.enemy)) {
    self orientmode("face angle", vectortoyaw(self.enemy.origin - self.origin));
  }

  thread namespace_50b495c8d5e1c636::function_23b19f0f52f2a61e();
  asm::function_7256f5ba459c840b("foot_stomp_in");
  self waittill(#"hash_8d334842c92f58de");

  if(isDefined(self.var_d5406f9626075326)) {
    self.var_d5406f9626075326 = undefined;
  }

  self orientmode("face current");
  namespace_3983e8e0079b02ba::function_e74f6966d8d02489(undefined, var_cf13477fe2b9fc7d * 0.6, 0, "MOD_MELEE", self.var_77998900691948fb * 0.6, self.var_43bac716d39a83e0 * 0.6, undefined, undefined, undefined, undefined, var_97b2e397e7f1348b, undefined, 1, 0);
  namespace_3983e8e0079b02ba::function_8223b8029df740a0("j_ball_ri", var_97b2e397e7f1348b, var_cf13477fe2b9fc7d, var_3f9fe6c6d730bba8, "MOD_MELEE", self.var_77998900691948fb, self.var_43bac716d39a83e0, "triton_foot_stomp_ground_impact_fx", undefined, "triton_slam_impact_concussive_wave_fx", 1, 1);
  self waittill(#"hash_748731ff8a12f2e1");
  self function_a8fe8d86843b9cee(0);
}

function private function_54558932ec78348f() {
  self endon(#"death");
  self endon(#"hash_8d334842c92f58de");

  while(true) {
    if(isDefined(self.var_d5406f9626075326)) {
      self orientmode("face angle", vectortoyaw(self.var_d5406f9626075326.origin - self.origin));
    }

    waitframe();
  }
}

function function_61fc54607bf7aee0(params) {
  Triton = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x98>");

  if(isDefined(Triton)) {
    Triton notify(#"hash_86e09715004d3e31");
  }
}

# /