/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_den\mp_sat_den.gsc
*****************************************************/

#using scripts\common\callbacks;
#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_den\gen\mp_sat_den_art;
#using scripts\mp\maps\mp_sat_den\mp_sat_den_fx;
#using scripts\mp\maps\mp_sat_den\mp_sat_den_lighting;

#namespace mp_sat_den;

function main() {
  mp_sat_den_art::main();
  namespace_972d73b524a1dfd3::main();
  namespace_8bf3f87ddbdf9689::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_den");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  callback::add(#"hash_cd794c5c744a7eeb", &function_a4695d1ba575480a);
}

function function_a4695d1ba575480a(params) {}