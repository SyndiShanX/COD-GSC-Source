/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_125ee02ab7989d2f.gsc
**********************************************/

#using script_5efe37e054c73937;
#using script_6995a3eb7d571a9f;
#using script_6ecce26a00447bae;
#using scripts\common\utility;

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