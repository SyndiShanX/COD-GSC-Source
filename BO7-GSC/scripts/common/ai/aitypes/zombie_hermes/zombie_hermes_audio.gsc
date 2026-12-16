/***************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_audio.gsc
***************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_vox.gsc;
#using scripts\common\utility;

#namespace namespace_9b10f981ac7b297e;

function function_7d58d6c5ab44526f() {
  if(utility::flag("hermes_audio")) {
    return;
  }

  utility::flag_set("hermes_audio");
  zombie_vox::function_28083d2f068d5967("pain_vox", "pain_vox", "vox_ai_hermes_pain", 3, 2600);
  zombie_vox::function_28083d2f068d5967("big_missile_attack_vox", "big_missile_attack_vox", "vox_ai_hermes_big_missile_attack", 3, 3600);
  zombie_vox::function_28083d2f068d5967("big_missile_attack_end_vox", "big_missile_attack_end_vox", "vox_ai_hermes_big_missile_attack_end", 3, 2700);
}

function function_f7b62f7f74d0f377() {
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