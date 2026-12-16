/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_karma\mp_sat_karma_audio.gsc
***************************************************************/

#using script_208a12cbcccbfa63;

#namespace mp_sat_karma_audio;

function main() {
  thread function_1e4154c5662214da();
}

function function_1e4154c5662214da() {
  level endon(#"game_ended");
  level waittill(#"matchStartTimer_done");
  trig = getEnt("audio_xray", #targetname);

  if(isDefined(trig)) {
    thread trigger::makeenterexittrigger(trig, &function_a4e1962f04160a8e, &function_c639b7d56167d118);
  }
}

function function_a4e1962f04160a8e(var_f3b1ed81c01a66e9, trigger) {
  if(isPlayer(var_f3b1ed81c01a66e9) && isalive(var_f3b1ed81c01a66e9)) {
    playsoundatpos(var_f3b1ed81c01a66e9.origin + (0, 0, 30), #"hash_e3947a92aeecde4a");
  }
}

function function_c639b7d56167d118(var_1c4609fdc2cb0c67, trigger) {
  if(isPlayer(var_1c4609fdc2cb0c67) && isalive(var_1c4609fdc2cb0c67)) {
    playsoundatpos(var_1c4609fdc2cb0c67.origin + (0, 0, 30), #"hash_159df5021a5e3f6a");
  }
}