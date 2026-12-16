/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_18758113706b0385.gsc
**********************************************/

#using script_1e6912759ae3eb84;
#using script_25261174391a4f92;
#using script_70f5114853863bfe;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace mp_sat_sm_chamber;

function main() {
  namespace_b6f57468cddd3da6::main();
  namespace_9429ce62674163c7::main();
  namespace_a69aaddd2e3352d::main();
  load::main();
  level.outofboundstriggers = getEntArray("OutOfBounds", "targetname");
  compass::setupminimap("compass_map_mp_sat_sm_chamber");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
}