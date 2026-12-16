/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3d10274bc7d2c045.gsc
**********************************************/

#using script_1df817d36e649e82;
#using script_35d5b9765d7459be;
#using script_61152833c9dfea44;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace namespace_e4a1b02550c10b75;

function main() {
  namespace_d44975c6d87fefdb::main();
  namespace_345c285b4b46c5f0::main();
  namespace_e6556dfe2f62a83e::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_rm_nightclub");
  level.var_86587f097a6ea895 = 1;
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
}