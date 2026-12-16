/******************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_callisto\zombie_callisto_vehicle_attack.gsc
******************************************************************************/

#using script_7edf952f8921aa6b;
#using scripts\common\callbacks;

#namespace namespace_9e49cac0d95a9f1c;

function function_b7dd498e4e63944b() {
  self function_786bb6aa1b76c7ee("in_vehicle_attack_mode", 0);
}

function function_c18aad3ce469374(taskid, params) {
  self function_786bb6aa1b76c7ee("in_vehicle_attack_mode", 1);
  zombie_utils::function_a8ce00e0448cb6f0("super_sprint", "callisto_vehicle_attack", 4);
  callback::callback("on_in_vehicle_mode_changed");
  self function_786bb6aa1b76c7ee("charge_cooldown", self.charge_cooldown / 2);
  return true;
}

function function_91fb4b1f21381574(taskid, params) {
  self function_786bb6aa1b76c7ee("in_vehicle_attack_mode", 0);
  zombie_utils::function_a8ce00e0448cb6f0(undefined, "callisto_vehicle_attack", 4);
  callback::callback("on_in_vehicle_mode_changed");
  self function_786bb6aa1b76c7ee("charge_cooldown", self.charge_cooldown);
  return true;
}