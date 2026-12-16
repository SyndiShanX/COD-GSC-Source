/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_79b958000e312a8.gsc
*********************************************/

#namespace ftue_sound;

function function_1a0a71d900aa09a9() {
  function_71da6afd8f285aaf(0.2);
  function_3bf91d787467b79c("mgl_ftue_tutorial_loop_01");
}

function function_da224db4447be8dc(soundalias, loop) {
  assert(isDefined(soundalias));

  if(isDefined(loop)) {
    if(loop) {
      self playLoopSound(soundalias);
    } else {
      self playlocalsound(soundalias);
    }

    return;
  }

  self playlocalsound(soundalias);
}

function function_3bf91d787467b79c(musicstate) {
  assert(isDefined(musicstate));
  setmusicstate(musicstate);
}

function function_71da6afd8f285aaf(volume) {
  if(getdvarint(@ "snd_volume_mute", 0) == 1) {
    return;
  }

  clamp(volume, 0, 1);
  function_4ccf2548376945d3("wpn_plr", volume);
  function_4ccf2548376945d3("wpn_plr_atmo", volume);
  function_4ccf2548376945d3("wpn_plr_mech", volume);
  function_4ccf2548376945d3("wpn_reflections", volume);
  function_4ccf2548376945d3("wpn_reflections_dist", volume);
}