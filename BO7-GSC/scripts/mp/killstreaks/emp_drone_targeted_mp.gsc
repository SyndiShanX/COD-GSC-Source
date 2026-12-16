/************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\emp_drone_targeted_mp.gsc
************************************************************/

#using scripts\common\utility;
#using scripts\mp\damage;
#using scripts\mp\killstreaks\mapselect;

#namespace emp_drone_targeted_mp;

function init() {
  utility::registersharedfunc(#"empdronetargeted", #"getselectmappoint", &emp_drone_targeted_getmapselectpoint);
  utility::registersharedfunc(#"empdronetargeted", #"hash_bc456c37cf700436", &emp_drone_targeted_startmapselectsequence);
  utility::registersharedfunc(#"empdronetargeted", #"monitordamage", &emp_drone_targeted_monitordamage);
}

function emp_drone_targeted_getmapselectpoint(streakinfo, selectnum, directionalselection) {
  return mapselect::function_ec95e9f1b6d329fb(streakinfo, selectnum, directionalselection);
}

function emp_drone_targeted_startmapselectsequence(navmesh, directionalselection, directionaltype, selectortype) {
  mapselect::function_74e31405d43e142(navmesh, directionalselection, directionaltype, selectortype);
}

function emp_drone_targeted_monitordamage(maxhealth, damagefeedback, ondeathfunc, var_80e8ad8441f364d3, biskillstreak, rumble, resetdamagetaken) {
  damage::monitordamage(maxhealth, damagefeedback, ondeathfunc, var_80e8ad8441f364d3, biskillstreak, rumble, resetdamagetaken);
}