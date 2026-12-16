/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_467dfbfe670c1b03.gsc
**********************************************/

#using script_2e54049e99139489;
#using script_31745f90afc66988;
#using script_4b1229c86835ba0c;

#namespace namespace_d523d87f2dbbb310;

function init() {
  function_c97f8e9cb2dab4d6(#"spawn_loot", &namespace_398a4aa1ed16f280::execute);
  function_c97f8e9cb2dab4d6(#"respawn", &respawn::execute);
  function_c97f8e9cb2dab4d6(#"hash_8b9c53441860912e", &namespace_2a6c4ff2bdc19645::execute);
}

function private function_c97f8e9cb2dab4d6(id, var_5cdd0e19ff11f186) {
  if(!isDefined(level.destructibles.actions)) {
    level.destructibles.actions = [];
  }

  level.destructibles.actions[id] = {
    #execute: var_5cdd0e19ff11f186
  };
}

function function_ac2ba61b9f601475(var_cc3f73473d1c4ac0) {
  action = level.destructibles.actions[var_cc3f73473d1c4ac0];

  if(!isDefined(action)) {
    assertmsg("<dev string:x24>" + var_cc3f73473d1c4ac0 + "<dev string:x5f>");
    return;
  }

  return action;
}