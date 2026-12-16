/***************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br_car_alarm.gsc
***************************************/

#using scripts\common\utility;

#namespace br_car_alarm;

function init() {
  if(!getdvarint(@ "hash_8bfdc77e20414f2a", 0)) {
    return;
  }

  thread initalarms();
}

function initalarms() {
  utility::flag_wait("scriptables_ready");
  caralarms = getentitylessscriptablearray("scriptablecaralarm", #script_noteworthy);

  if(caralarms.size <= 0) {
    return;
  }

  level waittill(#"prematch_fade_done");

  foreach(alarm in caralarms) {
    alarm setscriptablepartstate("base", "alive");
  }
}