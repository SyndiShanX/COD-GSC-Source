/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_54c4a47dcd1d3465.gsc
**********************************************/

#using script_1f0925d68f1e342a;
#using script_29270f2819739aa0;
#using script_34460de4e57118e0;
#using script_440945a67022a124;
#using script_713b5c6a5e8d919e;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace namespace_621ca6cb46ed730d;

function main() {
  namespace_11fd97e1c851cde3::main();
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
  level thread namespace_491847e095ef9a1d::function_4ff68ca81365cfbc();
}