/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7543504db9674cd8.gsc
**********************************************/

#using script_6995a3eb7d571a9f;
#using script_785265c2027066bf;

#namespace assault_drone_mp;

function assaultdrone_init() {
  killstreaks::registerkillstreak("assault_drone", &helper_drone::tryusehelperdronefromstruct);
}