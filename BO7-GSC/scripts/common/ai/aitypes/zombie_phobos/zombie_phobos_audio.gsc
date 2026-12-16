/***************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_audio.gsc
***************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_vox.gsc;
#using scripts\common\utility;

#namespace namespace_bb14c6e3fde48357;

function function_41f16ac1f5cce9f4() {
  if(utility::flag("phobos_audio")) {
    return;
  }

  utility::flag_set("phobos_audio");
  zombie_vox::function_28083d2f068d5967("pain_vox", "pain_vox", "vox_ai_zombie_phobos_pain_short", 3, 2600);
}

function function_97c0d30b23e2622a() {
  zombie_vox::function_7d3ef48380693515(&function_8dbbaafd4479600f);
}

function private function_8dbbaafd4479600f(event, zombie, scriptable_state, alias, priority, var_9a3bc44f9b1e1618) {
  zombie_vox::function_e7828eef0e4316d6(zombie, scriptable_state, alias, priority, var_9a3bc44f9b1e1618);
}

function private function_7920cd06bcb55c15(params) {
  assert(isDefined(params.body));

  if(self isscriptable()) {
    self setscriptablepartstate("sound_vo", "off");
  }
}