/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5269b42fbb136cc8.gsc
**********************************************/

#namespace metal_detectors;

function function_6fedfeff1ae623a8() {
  level endon(#"game_ended");
  level waittill(#"prematch_done");
  var_c83b3ac7a0baf6dc = getnoentvolumearray("metalalarm", #script_noteworthy);

  foreach(var_b0f4270e0b5e5b2b in var_c83b3ac7a0baf6dc) {
    var_b0f4270e0b5e5b2b.var_184fca4e759239c5 = function_1eaa2727c1ad25b5(var_b0f4270e0b5e5b2b.target);

    if(isDefined(var_b0f4270e0b5e5b2b.var_184fca4e759239c5)) {
      var_b0f4270e0b5e5b2b thread watch_trigger();
    }
  }
}

function watch_trigger() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"trigger");
    start_alarm();
  }
}

function function_1eaa2727c1ad25b5(str_targetname) {
  return getentitylessscriptablearray(str_targetname, #targetname)[0];
}

function start_alarm() {
  level endon(#"game_ended");

  if(!isDefined(self.var_184fca4e759239c5)) {
    return;
  }

  self.var_184fca4e759239c5 setscriptablepartstate("root", "on", 1);
  wait 5;
  self.var_184fca4e759239c5 setscriptablepartstate("root", "off", 1);
}