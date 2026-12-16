/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_41e73c1fdc7f422a.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\devgui;

#namespace namespace_896b586af011dc97;

function function_854c976a13f0454a() {
  function_5c66b6cd4c72ac03();
}

function function_70cf8f67298d0e72() {
  asm::function_7256f5ba459c840b("roar_in");
  self function_786bb6aa1b76c7ee("roar_end_time", 2000);
  thread function_d6db85b74c6f44a();
}

function private function_d6db85b74c6f44a() {
  self endon(#"death");
  self endon(#"roar_end");
}

function private function_5c66b6cd4c72ac03() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3c>", "<dev string:x47>", &function_6167bd4dd082d22);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x59>", "<dev string:x64>", &function_7491d81ce5b766d3);
  devgui::function_77df7fe7dd273e10();
}

function private function_6167bd4dd082d22(params) {
  phobos = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x76>");

  if(isDefined(phobos)) {
    phobos function_70cf8f67298d0e72();
  }
}

function private function_7491d81ce5b766d3() {
  devgui::function_3f8a26ec96988e80("<dev string:x84>", @ "hash_f71ad421155b2c2a");
}

function private function_d8e8286414ef3f72() {
  return getdvarint(@ "hash_f71ad421155b2c2a", 0) > 0;
}

function private function_668348767426d9b6(text, pos) {
  if(function_d8e8286414ef3f72()) {
    if(!isDefined(pos)) {
      pos = self.origin + (0, 0, 70);
    }

    print3d(pos, "<dev string:x96>" + text, (1, 0, 0));
  }
}

# /