/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_74ca7acae51085cb.gsc
**********************************************/

#using scripts\mp\maps\mp_sat_rm_gridlock\mp_sat_rm_gridlock_fx.gsc;
#using scripts\mp\maps\mp_sat_rm_gridlock\gen\mp_sat_rm_gridlock_art.gsc;
#using scripts\mp\maps\mp_sat_rm_gridlock\mp_sat_rm_gridlock_lighting.gsc;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace namespace_e01e3c7288f7d15a;

function main() {
  namespace_5833b97d45da0c04::main();
  namespace_9c9f8c0d689cab99::main();
  namespace_e7a432c923e915c7::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_rm_gridlock");
  setDvar(@ "r_umbraminobjectcontribution", 8);
  setDvar(@ "hash_a09cd65f2dcf772d", 3500);
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
}