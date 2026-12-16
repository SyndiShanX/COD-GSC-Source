/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_290c63919fb4afde.gsc
**********************************************/

#using scripts\anim\utility_common;
#using scripts\asm\asm;

#namespace namespace_2823e49aa0908abb;

function function_9f1707d1a108b8e4(point, radius) {
  self.var_c0c42bbd970e30ee = point;
  self.var_a6a2972d94e39973 = squared(radius);
}

function function_e5b80d1457b1280() {
  thread function_97a01799afe736f8();
}

function private function_97a01799afe736f8() {
  self endon(#"death");
  asm::function_7256f5ba459c840b("tail_slam");
}

function function_8ac6c1c5cc0e456b(asmname, statename, tostatename, params) {
  target = self._blackboard.meleerequestedtarget;

  if(!isDefined(target)) {
    return false;
  }

  if(self.var_c0c42bbd970e30ee && self.var_a6a2972d94e39973 && distance2dsquared(target.origin, self.var_c0c42bbd970e30ee) <= self.var_a6a2972d94e39973) {
    return false;
  }

  var_cb6de2fade2f67d5 = utility_common::absyawtoorigin(target.origin);

  if(var_cb6de2fade2f67d5 < 110) {
    return false;
  }

  return true;
}

function function_e0f08ce5957fca9f() {
  if(isalive(self) && isai(self) && asm::asm_getcurrentstatename(self.asmname) == "tail_slam") {
    return true;
  }

  return false;
}