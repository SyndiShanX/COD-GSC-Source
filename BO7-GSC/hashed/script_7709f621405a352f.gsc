/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7709f621405a352f.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;

#namespace zombie_attractor;

function function_3bc77d754dfe41fa(taskid, params) {
  range = zombie_utils::function_b292d64a276f14cc(params);

  if(!isDefined(self.target_attractor) || !self.target_attractor.var_927d86585b9a5ff7) {
    return anim.failure;
  }

  var_ff2b7fc48d289912 = zombie_attractor_manager::function_f84fb37f6c524103();

  if(distancesquared(var_ff2b7fc48d289912.goal, var_ff2b7fc48d289912.var_6ce9a7aa61a7a265) > squared(range)) {
    return anim.failure;
  }

  zombie_utils::function_578a4940ca2d03d0(var_ff2b7fc48d289912.var_6ce9a7aa61a7a265);
  return anim.success;
}

function function_61be2fefc57f73e(taskid, params) {
  move_speed = params;

  if(move_speed == "") {
    return anim.failure;
  }

  thread zombie_utils::function_a8ce00e0448cb6f0(move_speed, "zombie_attractor", 34);
  thread function_e1d60810b7a524af();
  return anim.success;
}

function private function_e1d60810b7a524af() {
  self notify(#"hash_cc1b3b16d2062cb5");
  self endon(#"hash_cc1b3b16d2062cb5");
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    if(!self.target_attractor) {
      zombie_utils::function_a8ce00e0448cb6f0(undefined, "zombie_attractor", 34);
      return;
    }

    wait 0.1;
  }
}