/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_50571e66532792f.gsc
*********************************************/

#using scripts\mp\maps\mp_sat_sm_hospital\mp_sat_sm_hospital_fx.gsc;
#using scripts\mp\maps\mp_sat_sm_hospital\gen\mp_sat_sm_hospital_art.gsc;
#using scripts\mp\maps\mp_sat_sm_hospital\mp_sat_sm_hospital_lighting.gsc;
#using scripts\mp\animation_suite;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace namespace_e44ef4f0eba4a38;

function main() {
  namespace_853be1035004484a::main();
  namespace_b56b9691f77c97f3::main();
  namespace_385573edcd95a8a9::main();
  load::main();
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_sm_hospital");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level thread animation_suite::animationsuite();
}