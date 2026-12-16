/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2b2668e14790af3f.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_vox.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_91008ffc8e6a145f;

function function_8f05b2a89b922dd6() {
  if(utility::flag("mimic_audio")) {
    return;
  }

  utility::flag_set("mimic_audio");
  zombie_vox::function_28083d2f068d5967("vox_amb_slow", "vox_amb_slow", "vox_ai_mimic_ambient_slow", 1);
  zombie_vox::function_28083d2f068d5967("vox_amb_fast", "vox_amb_fast", "vox_ai_mimic_ambient_fast", 1);
  zombie_vox::function_28083d2f068d5967("vox_scream", "vox_scream", "vox_ai_mimic_ambient_scream", 2);
  zombie_vox::function_28083d2f068d5967("vox_pushback_scream", "vox_scream", "vox_ai_mimic_ambient_scream", 3);
  zombie_vox::function_28083d2f068d5967("vox_scream_long", "vox_scream_long", "vox_ai_mimic_ambient_scream_long", 2);
  zombie_vox::function_28083d2f068d5967("vox_melee", "vox_melee", "vox_ai_mimic_attack_melee", 2);
  zombie_vox::function_28083d2f068d5967("vox_tentacle_out", "vox_tentacle_out", "vox_ai_mimic_attack_tentacle_out", 3);
  zombie_vox::function_28083d2f068d5967("vox_tentacle_in", "vox_tentacle_in", "vox_ai_mimic_attack_tentacle_in", 3);
  zombie_vox::function_28083d2f068d5967("vox_spit", "vox_spit", "vox_ai_mimic_attack_spit_start", 3);
  zombie_vox::function_28083d2f068d5967("vox_spit_tail", "vox_spit_tail", "vox_ai_mimic_attack_spit_tail", 3);
  zombie_vox::function_28083d2f068d5967("vox_appear", "vox_appear", "vox_ai_mimic_appear", 3);
  zombie_vox::function_28083d2f068d5967("pain_electric_vox", "pain_electric", "vox_ai_mimic_pain_electric", 3);
  zombie_vox::function_28083d2f068d5967("electric_attack", "electric_attack", "vox_ai_mimic_attack_electric", 3);
  zombie_vox::function_28083d2f068d5967("vox_death", "vox_death", "vox_ai_mimic_death", 4);
  level thread function_b148545d1d1e411();
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7920cd06bcb55c15);
  callback::get_template(self.animsetname) callback::add("on_entity_revealed", &function_89bb53ac32c1f51);
  callback::get_template(self.animsetname) callback::add("on_entity_hidden_in_prop", &function_27d7a8919230994f);
}

function function_574b40e97ae60290() {
  thread play_zombie_ambient_repeating();
  thread function_766ba59e03e10e0b();
}

function private function_766ba59e03e10e0b() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    notifies = ["vox_scream_long", "vox_melee", "vox_tentacle_out", "vox_spit", "vox_appear", "vox_tentacle_in"];
    event = utility::waittill_any_in_array_return(notifies);

    switch (event) {
      case #"hash_61c966d3596089cd":
      case #"hash_a7b8c1e16ee6914e":
      case #"hash_bab03b3033b60dc5":
      case #"hash_c43a5c8334deed2e":
      case #"hash_d7d7d13d52c04cdd":
        thread function_6c82a921b18943a4(1.75);
        break;
      case #"hash_3790fac69eee7c05":
      default:
        thread function_6c82a921b18943a4(1);
        break;
    }
  }
}

function private function_7920cd06bcb55c15(params) {
  assert(isDefined(params.body));

  if(isDefined(self)) {
    var_41fd1f667b65256d = zombie_vox::function_60b4e7f5dcc09735();

    if(function_9ab89894f4bcc56c(var_41fd1f667b65256d)) {
      self stopsoundchannel(var_41fd1f667b65256d);
    }
  }

  level thread zombie_vox::function_e7828eef0e4316d6(params.body, "vox_death", "vox_ai_mimic_death", 4);
}

function private function_89bb53ac32c1f51(params) {
  thread play_zombie_ambient_repeating();

  if(self isscriptable()) {
    self setscriptablepartstate("sound_event", "emerge");
  }
}

function private function_27d7a8919230994f(params) {
  self notify(#"hash_4ad5af914cce06a3");

  if(self isscriptable()) {
    self setscriptablepartstate("sound_event", "hide");
  }
}

function private function_6c82a921b18943a4(n_time) {
  self notify(#"hash_4dd0846f049df62a");
  self endon(#"hash_4dd0846f049df62a");
  self endon(#"death");
  self notify(#"hash_4ad5af914cce06a3");
  wait n_time;
  thread play_zombie_ambient_repeating();
}

function play_zombie_ambient_repeating() {
  var_fd16a9c5c5ac1ab1 = 3;
  self notify(#"hash_b4b9e5da26c7a7ca");
  self endon(#"hash_b4b9e5da26c7a7ca");
  self endon(#"hash_4ad5af914cce06a3");
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  waitframe();
  var_861a8884cf0a92d0 = 0;

  while(true) {
    if(!val::get("play_ambient_vo")) {
      wait 1;
      continue;
    }

    params = function_1b87ac2ceedba500();
    var_71ab6a9a43dcf7e6 = params.var_a2ca231ce4d6b000;
    var_520303cc736f6f2d = params.var_d92936facdeb4848;

    if(isDefined(level.var_7538460147be1e93)) {
      level.var_7538460147be1e93++;

      if(level.var_7538460147be1e93 < var_fd16a9c5c5ac1ab1) {
        zombie_vox::function_5ac4bed4a907abf5(var_71ab6a9a43dcf7e6);
        waitframe();
        utility::function_adae3a467e19ce3("playing_vo");
      }
    }

    wait 0.1;
  }
}

function private function_1b87ac2ceedba500() {
  params = spawnStruct();
  params.var_a2ca231ce4d6b000 = "vox_amb_slow";
  params.var_d92936facdeb4848 = 1.4;

  if(isDefined(self.enemy)) {
    params.var_a2ca231ce4d6b000 = "vox_amb_fast";
    params.var_d92936facdeb4848 = 0.7;
  }

  return params;
}

function private function_b148545d1d1e411() {
  level endon(#"game_ended");
  level.var_7538460147be1e93 = 0;

  while(true) {
    level.var_7538460147be1e93 = 0;
    wait 0.1;
  }
}