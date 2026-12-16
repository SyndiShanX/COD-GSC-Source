/*****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_freerun_2\mp_sat_freerun_2.gsc
*****************************************************************/

#using script_1f0925d68f1e342a;
#using scripts\common\active_env\portals.gsc;
#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_freerun_2\gen\mp_sat_freerun_2_art;
#using scripts\mp\maps\mp_sat_freerun_2\mp_sat_freerun_2_fx;
#using scripts\mp\maps\mp_sat_freerun_2\mp_sat_freerun_2_lighting;

#namespace mp_sat_freerun_2;

function main() {
  mp_sat_freerun_2_art::main();
  namespace_4dcde0bad4940e38::main();
  namespace_db88d71c64a05746::main();
  load::main();
  level.outofboundstriggers = getEntArray("OutOfBounds", "targetname");
  compass::setupminimap("compass_map_mp_sat_freerun_2");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level thread namespace_7f4016b1e5df5533::function_297c978f34e89546();
  level thread portals::function_4ff68ca81365cfbc();
}