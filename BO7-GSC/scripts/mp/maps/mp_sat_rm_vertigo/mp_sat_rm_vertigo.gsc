/*******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_rm_vertigo\mp_sat_rm_vertigo.gsc
*******************************************************************/

#using scripts\mp\animation_suite;
#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_rm_vertigo\gen\mp_sat_rm_vertigo_art;
#using scripts\mp\maps\mp_sat_rm_vertigo\mp_sat_rm_vertigo_fx;
#using scripts\mp\maps\mp_sat_rm_vertigo\mp_sat_rm_vertigo_lighting;

#namespace mp_sat_rm_vertigo;

function main() {
  mp_sat_rm_vertigo_art::main();
  namespace_fffd50bebb9f12ba::main();
  namespace_2f890863cdab1220::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_rm_vertigo");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  thread animation_suite::animationsuite();
}