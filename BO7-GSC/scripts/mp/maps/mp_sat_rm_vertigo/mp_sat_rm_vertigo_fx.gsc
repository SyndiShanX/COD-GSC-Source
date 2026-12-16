/**********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_rm_vertigo\mp_sat_rm_vertigo_fx.gsc
**********************************************************************/

#namespace mp_sat_rm_vertigo_fx;

function main() {
  thread sliding_door("sliding_door");
}

function sliding_door(trigname) {
  level endon(#"game_ended");
  level waittill(#"matchStartTimer_done");
  var_3d9d69136a06a0ae = getEntArray(trigname, #targetname);

  foreach(trig in var_3d9d69136a06a0ae) {
    thread function_3bc5555850838005(trig);
  }
}

function function_3bc5555850838005(trig) {
  while(true) {
    if(!(isDefined(trig.var_4334fce40616abe9) && isDefined(trig.var_4334f9e40616a550))) {
      scriptables = getentitylessscriptablearray("door_scr", #targetname);
      trig.var_4334fce40616abe9 = sortbydistancecullbyradius(scriptables, trig.origin, 128)[0];
      trig.var_4334f9e40616a550 = sortbydistancecullbyradius(scriptables, trig.origin, 128)[1];
    }

    trig waittill(#"trigger");
    trig.var_4334fce40616abe9 setscriptablepartstate("door", "opening");

    if(isDefined(trig.var_4334f9e40616a550)) {
      trig.var_4334f9e40616a550 setscriptablepartstate("door", "opening");
    }

    wait 5;
    trig.var_4334fce40616abe9 setscriptablepartstate("door", "closing");

    if(isDefined(trig.var_4334f9e40616a550)) {
      trig.var_4334f9e40616a550 setscriptablepartstate("door", "closing");
    }

    while(function_3bc5555850838005(trig)) {
      waitframe();
    }
  }
}