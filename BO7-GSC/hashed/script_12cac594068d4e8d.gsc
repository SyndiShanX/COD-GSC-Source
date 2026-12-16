/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_12cac594068d4e8d.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_vox.gsc;
#using scripts\common\callbacks;

#namespace namespace_bc29fb4728462a02;

function function_21b025ba754e4741() {
  level thread function_b148545d1d1e411();
}

function function_2eb86be20af1eb7d() {
  thread play_zombie_ambient_repeating();
  callback::add("killed_body_cloned", &function_7920cd06bcb55c15);
}

function private function_7920cd06bcb55c15(params) {
  assert(isDefined(params.body));

  if(self isscriptable()) {
    self setscriptablepartstate("sound_vo", "off");
  }

  level thread zombie_vox::function_e7828eef0e4316d6(params.body, "death", "vox_ai_loom_minion_death", 4);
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