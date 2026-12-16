/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4be40b03f2c0223.gsc
*********************************************/

#using script_208a12cbcccbfa63;

#namespace namespace_7c27bd53aa722187;

function init() {
  function_b804292deb870d69();
}

function private function_b804292deb870d69() {
  var_cd43ca60eac88c3f = getEntArray("world_event_trigger", "targetname");

  foreach(trigger in var_cd43ca60eac88c3f) {
    trigger::makeenterexittrigger(trigger, &function_7211300e217808d1, undefined, undefined, undefined, &function_fe1fb3d2b2e0e810);
  }
}

function private function_fe1fb3d2b2e0e810(triggeringent, var_d6499b55ed291c51) {
  if(!isPlayer(triggeringent) || !isalive(triggeringent)) {
    return true;
  }

  playerid = triggeringent getentitynumber();

  if(var_d6499b55ed291c51.var_76be92aa3acf0a9f[playerid]) {
    return true;
  }

  return false;
}

function private function_7211300e217808d1(triggeringent, var_d6499b55ed291c51) {
  playerid = triggeringent getentitynumber();
  var_d6499b55ed291c51.var_76be92aa3acf0a9f[playerid] = 1;
  activateworldevent(var_d6499b55ed291c51.script_noteworthy, undefined, triggeringent);
}