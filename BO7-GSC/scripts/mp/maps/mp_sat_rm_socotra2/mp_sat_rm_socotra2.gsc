/*********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_rm_socotra2\mp_sat_rm_socotra2.gsc
*********************************************************************/

#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_rm_socotra2\gen\mp_sat_rm_socotra2_art;
#using scripts\mp\maps\mp_sat_rm_socotra2\mp_sat_rm_socotra2_fx;
#using scripts\mp\maps\mp_sat_rm_socotra2\mp_sat_rm_socotra2_lighting;

#namespace mp_sat_rm_socotra2;

function main() {
  mp_sat_rm_socotra2_art::main();
  namespace_b4936fedcb3c7eff::main();
  namespace_9adcf82af28773a5::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_rm_socotra2");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
}