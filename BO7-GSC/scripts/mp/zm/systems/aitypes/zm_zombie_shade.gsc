/*************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\aitypes\zm_zombie_shade.gsc
*************************************************************/

#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\common\callbacks;

#namespace namespace_66884ca1b30f627c;

function precache(classname, aitypescriptbundle) {
  if(isDefined(level.var_5b556548447e9156)) {
    return;
  }

  level.var_5b556548447e9156 = 1;
  level callback::add("on_" + aitypescriptbundle.subclass + "_spawned", &function_c6826f8a7da94528);
}

function private function_c6826f8a7da94528(params) {
  callback::add("escape_portal_spawned", &function_1d0e4c0baa8aeec0);
  function_bc3f741de6e9d32a();
}

function private function_bc3f741de6e9d32a() {
  round_number = zm_utility::get_round_number();

  if(zm_round_spawning::function_2aca523b730669ad(round_number)) {
    if(self.var_66f3cbed3259b86f) {
      callback::add("in_playable_space", &function_1d7b8a5ca5d3e1f3);
      return;
    }

    self function_786bb6aa1b76c7ee("force_consume_loot", 1);
  }
}

function private function_1d7b8a5ca5d3e1f3(params) {
  self function_786bb6aa1b76c7ee("force_consume_loot", 1);
  callback::remove("in_playable_space", &function_1d7b8a5ca5d3e1f3);
}

function private function_1d0e4c0baa8aeec0(params) {
  var_1fe3590ace9a98fb = params.var_9256287a72daa85b;
  self.var_664fc2b93d674b62 = var_1fe3590ace9a98fb;
  callback::remove("escape_portal_spawned", &function_1d0e4c0baa8aeec0);
}