/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6802bb17a0c535f3.gsc
**********************************************/

#namespace aar_tracking;

function autoexec init() {
  level.var_bff21c0484526cca = &function_c16e883e235c2d95;
}

function function_e32d863f90d794a1(aar_tracking_ref, callback_func) {
  if(!isDefined(level.var_3269fc6fc2e5d4ef)) {
    level.var_3269fc6fc2e5d4ef = [];
  }

  level.var_3269fc6fc2e5d4ef[aar_tracking_ref] = callback_func;
}

function private function_c16e883e235c2d95() {
  if(!isDefined(level.var_3269fc6fc2e5d4ef)) {
    return;
  }

  foreach(aar_tracking_ref, callback in level.var_3269fc6fc2e5d4ef) {
    level[[callback]](aar_tracking_ref);
  }

  level.var_3269fc6fc2e5d4ef = undefined;
}