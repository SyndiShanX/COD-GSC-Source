/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\uav_bigmap_mp.gsc
****************************************************/

#using scripts\mp\killstreaks\uav_bigmap.gsc;
#using scripts\mp\killstreaks\killstreaks;

#namespace uav_bigmap_mp;

function init() {
  killstreaks::registerkillstreak("uav_bigmap", &uav_bigmap::function_752a6b34640a086b);
}