/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_344f34d72939729.gsc
*********************************************/

#using scripts\mp\maps\mp_sat_co_sm_flat\mp_sat_co_sm_flat_lighting.gsc;
#using scripts\mp\maps\mp_sat_co_sm_flat\mp_sat_co_sm_flat_fx.gsc;
#using script_a15120cc4d77962;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace namespace_56443a3ea74a08aa;

function main() {
  namespace_ef32bca3b17c5b4::main();
  namespace_790af16636933b09::main();
  namespace_6a8c18b10db3ceb7::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", "targetname");
  compass::setupminimap("compass_map_mp_sat_co_sm_flat");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
}