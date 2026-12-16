/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_16de173bedb21c7f.gsc
**********************************************/

#using script_4312f2cd6172b2a7;
#using script_6995a3eb7d571a9f;
#using scripts\common\utility;

#namespace cluster_spike_mp;

function init() {
  killstreaks::registerkillstreak("cluster_spike", &cluster_spike::function_86ac47cc74fcc4cf);
  utility::registersharedfunc(#"cluster_spike", #"attachxrays", &cluster_spike_attachxrays);
}

function cluster_spike_attachxrays(clusterspike) {
  clusterspike setentityhudoutlinedata(3, clusterspike.team);
  return clusterspike;
}