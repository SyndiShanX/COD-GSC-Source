/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6a71daf1a601e6f5.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_640b69521097c6a5;
#using scripts\anim\utility_common;
#using scripts\asm\asm;
#using scripts\common\utility;

#namespace namespace_cf4ab51195a21b92;

function function_2ebcc6123b939f5() {
  if(zombie_stun::is_stunned()) {
    return;
  }

  thread function_ebf4956704cb6c31();
}

function private function_ebf4956704cb6c31() {
  self endon(#"death");
  var_95e33d9a1bef5290 = getdvarfloat(@ "hash_6315802467223f1e", 0.25);
  var_5f93b85fbe2403a8 = 1.7;
  function_169f8fd416967e6d();
  var_7708e4b765bfaf3c = -1 * anglesToForward((0, self.angles[1], 0));

  if(getdvarint(@ "hash_98f8e4d931159c0f", 0)) {
    namespace_fc8170c245b5da82::function_f8aee546f5ed4cfb("<dev string:x24>", "<dev string:x5b>");
  }

  asm::function_7256f5ba459c840b("stinger_swipe");
  target = self._blackboard.meleerequestedtarget;

  if(isalive(target)) {
    var_6dab5e574e646143 = target.origin + target getvelocity() * 0.5;
    var_c12b9927551f8323 = var_6dab5e574e646143 - self.origin;
    var_c12b9927551f8323 = vectornormalize2(var_c12b9927551f8323);
    var_c1459b27553bb093 = vectordot2(var_7708e4b765bfaf3c, var_c12b9927551f8323);

    if(var_c1459b27553bb093 < 0.05) {
      var_b32b7b9c2f21339f = rotatepointaroundvector((0, 0, 1), var_7708e4b765bfaf3c, 90);

      if(vectordot2(var_b32b7b9c2f21339f, var_c12b9927551f8323) < 0) {
        var_b32b7b9c2f21339f = -1 * var_b32b7b9c2f21339f;
      }

      var_b322759c2f1707bf = sqrt(1 - squared(0.05));
      var_c12b9927551f8323 = var_7708e4b765bfaf3c * 0.05 + var_b32b7b9c2f21339f * var_b322759c2f1707bf;
    }

    var_73e859889dff89e6 = self.turnrate;
    self.turnrate = var_95e33d9a1bef5290;
    self orientmode("face angle", angleclamp180(vectortoyaw(-1 * var_c12b9927551f8323)));
    utility::waittill_notify_or_timeout("bmeleeended", var_5f93b85fbe2403a8);
    self.turnrate = var_73e859889dff89e6;
  }
}

function private function_169f8fd416967e6d() {
  var_a894a125ad654ac2 = self.origin + anglesToForward(self.angles) * -395;
  var_a894a125ad654ac2 = utility::drop_to_ground(var_a894a125ad654ac2, 400);

  sphere(var_a894a125ad654ac2, 10, (1, 1, 1), 0, 1000000);

  var_d15d56a6c8e454e3 = clamp(-1 * angleclamp180(vectortopitch(var_a894a125ad654ac2 - self.origin)), -45, 45);
  self function_a8fe8d86843b9cee(var_d15d56a6c8e454e3);
}

function function_46ba7d39dcdc79e0(asmname, statename, tostatename, params) {
  if(zombie_stun::is_stunned()) {
    return false;
  }

  target = self._blackboard.meleerequestedtarget;

  if(!isDefined(target)) {
    return false;
  }

  var_cb6de2fade2f67d5 = utility_common::absyawtoorigin(target.origin);

  if(var_cb6de2fade2f67d5 < 110) {
    return false;
  }

  return true;
}

function function_9dddd89ce61e2f9e() {
  if(isalive(self) && isai(self) && asm::asm_getcurrentstatename(self.asmname) == "stinger_swipe") {
    return true;
  }

  return false;
}

function function_3d02256c7ca08940() {
  self endon(#"death");

  if(!function_9dddd89ce61e2f9e()) {
    return;
  }

  asm::asm_fireevent(self.asmname, "finish");
  waitframe();

  if(!function_9dddd89ce61e2f9e()) {
    return;
  }

  if(getdvarint(@ "hash_98f8e4d931159c0f", 0) && self.var_578d003dc0623cbd) {
    self thread[[self.var_578d003dc0623cbd]]("<dev string:x69>", 0);
  }

  self.var_7cbde7b93399a096 = 0;
  self.var_59a67f4a2bd3b5f7 = 0;
  self.var_5854d52bc771060 = undefined;
  self.var_149c7ca28b59287b = 0;
  self.var_9c344f8b4d3d4884 = 0;
  self.var_50781d61dc86a4bf = 1;
  self.var_134f3cd53162e193 = 0;
  self.var_4864b6d03c1561ae = 0;

  if(getdvarint(@ "hash_98f8e4d931159c0f", 0)) {
    namespace_fc8170c245b5da82::function_f8aee546f5ed4cfb("<dev string:x82>", "<dev string:xc3>");
  }

  asm::asm_setstate("neutral_passthrough");
  waitframe();

  if(utility::ent_flag("in_melee")) {
    self notify(#"bmeleeended");
  }
}

function private function_4d82a76a1cde4026() {
  self endon(#"death");

  if(getdvarint(@ "hash_98f8e4d931159c0f", 0)) {
    logstring("<dev string:xd7>");
  }

  var_c3a0396445149976 = 0.5;
  wait 1.7 + var_c3a0396445149976;
  function_3d02256c7ca08940();
}

function function_c3b15f481cd323a2() {
  self endon(#"death");

  while(true) {
    self waittill(#"weyward_stinger_swipe_start");
    thread function_4d82a76a1cde4026();
  }
}