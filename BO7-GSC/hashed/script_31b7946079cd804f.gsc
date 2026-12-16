/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_31b7946079cd804f.gsc
**********************************************/

#using script_22b6a37515112f37;

#namespace namespace_e1b4cd4c36c42c38;

function init() {
  function_15d5741c46dfad56(#"hash_826d359899d42050", &namespace_4243d25bae855713::execute);
}

function private function_15d5741c46dfad56(id, var_18cf47c57aa56cd, var_6020198440bb2084) {
  if(!isDefined(level.destructibles.var_157122fd854d543d)) {
    level.destructibles.var_157122fd854d543d = [];
  }

  level.destructibles.var_157122fd854d543d[id] = {
    #stop: var_6020198440bb2084, #execute: var_18cf47c57aa56cd
  };
}

function function_4ea6d5faaaf596a9(var_d16f553f23eba27c) {
  behavior = level.destructibles.var_157122fd854d543d[var_d16f553f23eba27c];

  if(!isDefined(behavior)) {
    assertmsg("<dev string:x24>" + var_d16f553f23eba27c + "<dev string:x5f>");
    return;
  }

  return behavior;
}