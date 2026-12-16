/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\cluster_spike_mp.gsc
*******************************************************/

#using scripts\mp\killstreaks\cluster_spike.gsc;
#using scripts\common\utility;
#using scripts\mp\killstreaks\killstreaks;

#namespace cluster_spike_mp;

function init() {
  killstreaks::registerkillstreak("cluster_spike", &cluster_spike::function_86ac47cc74fcc4cf);
  utility::registersharedfunc(#"cluster_spike", #"attachxrays", &cluster_spike_attachxrays);
}

function cluster_spike_attachxrays(clusterspike) {
  clusterspike setentityhudoutlinedata(3, clusterspike.team);
  return clusterspike;
}