/****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_sm_blackheart\mp_sat_sm_blackheart_fx.gsc
****************************************************************************/

#namespace mp_sat_sm_blackheart_fx;

function main() {
  level._effect["water_vfx"] = loadfxasset("vfx_sat_levels_mp_blackheart_water_drip_01");
  level.var_261de636e755e4f4 = #"detonate_over_water";
}