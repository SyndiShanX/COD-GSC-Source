/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_co_rm_veiled\mp_sat_co_rm_veiled.gsc
***********************************************************************/

#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_co_rm_veiled\gen\mp_sat_co_rm_veiled_art;
#using scripts\mp\maps\mp_sat_co_rm_veiled\mp_sat_co_rm_veiled_fx;
#using scripts\mp\maps\mp_sat_co_rm_veiled\mp_sat_co_rm_veiled_lighting;

#namespace mp_sat_co_rm_veiled;

function main() {
  mp_sat_co_rm_veiled_art::main();
  namespace_9ac9be78de06eb42::main();
  namespace_cecc7894beb44ae8::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_co_rm_veiled");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
}