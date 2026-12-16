/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_a40b4d831713345.gsc
*********************************************/

#using scripts\mp\maps\mp_sat_coolant\mp_sat_coolant_lighting.gsc;
#using scripts\mp\maps\mp_sat_coolant\mp_sat_coolant_fx.gsc;
#using scripts\mp\maps\mp_sat_coolant\gen\mp_sat_coolant_art.gsc;
#using scripts\mp\animation_suite;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace namespace_aef9f2deee2fedf1;

function main() {
  namespace_c2b63f8f8fc21037::main();
  namespace_1394358664c520d4::main();
  namespace_1996fb77d26a0262::main();
  load::main();
  level.outofboundstriggers = getEntArray("OutOfBounds", "targetname");
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  compass::setupminimap("compass_map_mp_sat_coolant");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  thread animation_suite::animationsuite();
}