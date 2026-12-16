/********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_barrel\mp_sat_barrel_lighting.gsc
********************************************************************/

#namespace mp_sat_barrel_lighting;

function main() {
  setDvar(@ "sm_spotdistcull", 1500);
  setDvar(@ "sm_spotupdatelimit", 6);
  setDvar(@ "sm_spotshadowscoresystem", 1);
}