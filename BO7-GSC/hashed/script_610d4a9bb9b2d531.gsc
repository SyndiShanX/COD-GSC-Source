/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_610d4a9bb9b2d531.gsc
**********************************************/

#using scripts\common\ai;

#namespace zombie_traverse;

function function_505ff2ffa492ab41(taskid, params) {
  if(!self.var_a4d7ad445f64c817) {
    return anim.failure;
  }

  return anim.running;
}

function is_traversing() {
  return ai::function_4dfef669cb588e3f(self);
}