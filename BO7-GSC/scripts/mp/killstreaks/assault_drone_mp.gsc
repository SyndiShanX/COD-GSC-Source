/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\assault_drone_mp.gsc
*******************************************************/

#using scripts\mp\killstreaks\helper_drone;
#using scripts\mp\killstreaks\killstreaks;

#namespace assault_drone_mp;

function assaultdrone_init() {
  killstreaks::registerkillstreak("assault_drone", &helper_drone::tryusehelperdronefromstruct);
}