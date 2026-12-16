/***************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_vermin\zombie_vermin_audio.gsc
***************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_vox.gsc;
#using scripts\common\callbacks;

#namespace namespace_a3f4c098b1921a57;

function function_947c1db13a10cb84() {
  level thread function_b148545d1d1e411();
}

function function_efcfc14e1b04adba() {
  thread play_zombie_ambient_repeating();
  callback::add("killed_body_cloned", &function_7920cd06bcb55c15);
}

function private function_7920cd06bcb55c15(params) {
  assert(isDefined(params.body));

  if(self isscriptable()) {
    self setscriptablepartstate("sound_vo", "off");
  }

  level thread zombie_vox::function_e7828eef0e4316d6(params.body, "death", "vox_ai_vermin_death", 4);
}

function play_zombie_ambient_repeating() {}

function private function_b148545d1d1e411() {
  level endon(#"game_ended");
  level.var_7538460147be1e93 = 0;

  while(true) {
    level.var_7538460147be1e93 = 0;
    wait 0.1;
  }
}