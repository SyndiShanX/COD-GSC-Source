/**********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\white_phosphorus_mp.gsc
**********************************************************/

#using scripts\mp\killstreaks\white_phosphorus.gsc;
#using scripts\common\utility;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\killstreaks\mapselect;

#namespace white_phosphorus_mp;

function init() {
  killstreaks::registerkillstreak("white_phosphorus", &white_phosphorus::tryusewpfromstruct);
  utility::registersharedfunc(#"white_phosphorus", #"hash_bc456c37cf700436", &white_phosphorus_startmapselectsequence);
  utility::registersharedfunc(#"white_phosphorus", #"getselectmappoint", &white_phosphorus_getmapselectpoint);
}

function white_phosphorus_startmapselectsequence(navmesh, directionalselection, directionaltype, selectortype) {
  assert(isPlayer(self), "<dev string:x24>");
  mapselect::function_74e31405d43e142(navmesh, directionalselection, directionaltype);
}

function white_phosphorus_getmapselectpoint(streakinfo, selectnum, directionalselection) {
  assert(isPlayer(self), "<dev string:x24>");
  return mapselect::function_ec95e9f1b6d329fb(streakinfo, selectnum, directionalselection);
}