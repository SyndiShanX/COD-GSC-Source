/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5fbb037f63a7a8a1.gsc
**********************************************/

#using scripts\asm\asm;

#namespace namespace_b82486f9cd0a65e8;

function function_cc6b10a6c37c57e5() {
  asm::function_7256f5ba459c840b(self.var_38d233852f7395bb ?? "leap_attack_in");
}

function function_3d8cd69a5c5394a0(var_a40c87f3e35aa316, var_d0f398aaece93bc3, var_3c081a0281fa8971) {
  assert(isDefined(self._blackboard.leapattackdamage), "<dev string:x24>");

  if(isDefined(var_a40c87f3e35aa316)) {
    assert(var_a40c87f3e35aa316 >= 0, "<dev string:x7a>");
  }

  if(isDefined(var_d0f398aaece93bc3) || isDefined(var_3c081a0281fa8971)) {
    assert(var_d0f398aaece93bc3 <= var_3c081a0281fa8971, "<dev string:xcf>");
  }

  self._blackboard.var_3bd8c41b5e79c983 = var_a40c87f3e35aa316 ?? 32;
  self._blackboard.var_8d57b81da087edc6 = var_d0f398aaece93bc3 ?? 0.68;
  self._blackboard.var_40984159a5204384 = var_3c081a0281fa8971 ?? 0.8;
}