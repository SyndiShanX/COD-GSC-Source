/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6454dce02f69d251.gsc
**********************************************/

#namespace namespace_bbf0135aef4021a8;

function function_3f3001908e3e7585(trigname) {
  level endon(#"game_ended");
  level waittill(#"matchstarttimer_done");
  glass_triggers = getEntArray(trigname, #targetname);

  foreach(trig in glass_triggers) {
    thread function_99e653f9dd7a131(trig, trigname);
  }
}

function function_99e653f9dd7a131(trig, trigname) {
  level endon(#"game_ended");
  glass_count = getEntArray(trigname, #targetname);

  while(glass_count.size > 0) {
    if(!isDefined(trig.scriptable)) {
      scriptables = getentitylessscriptablearray("glass_clip", #targetname);
      trig.scriptable = sortbydistance(scriptables, trig.origin)[0];
    }

    glass = getglass(trig.scriptable.target);
    trig waittill(#"trigger");

    if(isglassdestroyed(glass)) {
      trig.scriptable setscriptablepartstate("base", "dead");
      trig delete();
      glass_count = getEntArray(trigname, #targetname);
      break;
    }
  }
}