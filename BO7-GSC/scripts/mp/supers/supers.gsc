/****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\supers\supers.gsc
****************************************/

#namespace supers;

function function_5ffd3dfa9cc1e8de(superref) {
  superdata = level.superglobals.staticsuperdata[superref];

  if(isDefined(superdata)) {
    return superdata.bundle;
  }
}