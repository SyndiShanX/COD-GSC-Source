/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_709f5f888cd7904d.gsc
**********************************************/

#using script_44280f644740bac;
#using scripts\common\utility;
#using scripts\mp\flags;

#namespace namespace_9802b2422c258ec9;

function main() {
  level thread function_1c462a1a6b061861();

  namespace_ec33f26de741e14e::function_5a52677cbdd3e5e5("<dev string:x24>");
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:x2d>", "<dev string:x24>", &function_ed09412acbffc1a, "<dev string:x41>", "<dev string:x6d>", undefined);
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:x73>", "<dev string:x24>", &function_ebec8ae49540db47, "<dev string:x8e>", "<dev string:x6d>", undefined);
  namespace_ec33f26de741e14e::function_67acbc0c7e614803("<dev string:xaf>", "<dev string:x24>");
}

function private function_1c462a1a6b061861() {
  level endon(#"game_ended", #"hash_8bbb24e28a960e41");
  utility::flag_wait("scriptables_ready");
  var_16180d6ee2b7006f = getscriptablearray("solar_panel", "script_noteworthy");

  if(var_16180d6ee2b7006f.size == 0) {
    return;
  }

  var_2ab4ca8df91e8e39 = [];

  foreach(var_420b16d686a0580e in var_16180d6ee2b7006f) {
    var_420b16d686a0580e setscriptablepartstate("base", "idle");
    var_2ab4ca8df91e8e39[int(var_420b16d686a0580e.targetname)] = var_420b16d686a0580e;
  }

  flags::function_2f3408423ccc9b2e("prematch_done");

  for(i = 0; i < var_2ab4ca8df91e8e39.size; i++) {
    var_2ab4ca8df91e8e39[i] setscriptablepartstate("base", "activate");
    wait 1.1;
  }

  level thread function_57c49258c8998ebd(var_2ab4ca8df91e8e39);
}

function private function_57c49258c8998ebd(var_2ab4ca8df91e8e39) {
  level endon(#"game_ended", #"hash_8bbb24e28a960e41");
  var_cedef5f923c05e2a = randomintrange(20, 25);
  level utility::waittill_any_timeout(var_cedef5f923c05e2a, "skip_to_adjust");
  var_d87c8849a04a4d4b = randomintrange(2, var_2ab4ca8df91e8e39.size);
  var_4fb504457be45931 = arrayrandomize(var_2ab4ca8df91e8e39);

  for(i = 0; i <= var_d87c8849a04a4d4b; i++) {
    var_4fb504457be45931[i] setscriptablepartstate("base", "transition");
    waitframe();
    var_4fb504457be45931[i] setscriptablepartstate("base", "adjust");
    var_450317893c29969b = randomfloatrange(0.7, 5);
    wait var_450317893c29969b;
  }

  thread function_57c49258c8998ebd(var_2ab4ca8df91e8e39);
}

function private function_ed09412acbffc1a(host, args) {
  level notify(#"hash_8bbb24e28a960e41");
  level thread function_1c462a1a6b061861();
}

function private function_ebec8ae49540db47(host, args) {
  level notify(#"skip_to_adjust");
}

# /