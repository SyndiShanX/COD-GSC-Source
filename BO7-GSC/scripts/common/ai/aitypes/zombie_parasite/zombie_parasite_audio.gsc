/*******************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_parasite\zombie_parasite_audio.gsc
*******************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_vox.gsc;
#using scripts\common\utility;

#namespace namespace_f0e3b3e4b3226081;

function function_c40f5c742b6b5d96() {
  zombie_vox::function_28083d2f068d5967("ambient", "ambient", "vox_ai_parasite_ambient", 1);
  zombie_vox::function_28083d2f068d5967("spit_tell", "spit_tell", "vox_ai_parasite_preattack", 2);
  zombie_vox::function_28083d2f068d5967("spit_attack", "spit_attack", "vox_ai_parasite_spit", 3);
  zombie_vox::function_28083d2f068d5967("spawn", "spawn", "vox_ai_parasite_spawn", 3);
  zombie_vox::function_28083d2f068d5967("startle", "startle", "vox_ai_parasite_startle", 2);
  zombie_vox::function_28083d2f068d5967("evolution", "evolution", "vox_ai_parasite_evolution", 3);
  level thread function_b148545d1d1e411();
}

function function_18b706ebdd7fff50() {
  thread play_zombie_ambient_repeating();
}

function private function_7920cd06bcb55c15(params) {
  assert(isDefined(params.body));

  if(self isscriptable()) {
    self setscriptablepartstate("sound_vo", "off");
  }

  level thread zombie_vox::function_e7828eef0e4316d6(params.body, "death", "vox_ai_parasite_death", 4);
}

function play_zombie_ambient_repeating() {
  var_fd16a9c5c5ac1ab1 = 3;
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  waitframe();

  while(true) {
    if(isDefined(level.var_7538460147be1e93)) {
      level.var_7538460147be1e93++;

      if(level.var_7538460147be1e93 < var_fd16a9c5c5ac1ab1) {
        zombie_vox::function_5ac4bed4a907abf5("ambient");
        waitframe();
        utility::function_adae3a467e19ce3("playing_vo");
      }
    }

    wait randomfloatrange(1, 2.5);
  }
}

function private function_b148545d1d1e411() {
  level endon(#"game_ended");
  level.var_7538460147be1e93 = 0;

  while(true) {
    level.var_7538460147be1e93 = 0;
    wait 0.1;
  }
}