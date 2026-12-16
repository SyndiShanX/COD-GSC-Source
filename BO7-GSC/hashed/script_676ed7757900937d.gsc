/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_676ed7757900937d.gsc
**********************************************/

#using scripts\mp\maps\mp_sat_odysseus\gen\mp_sat_odysseus_art.gsc;
#using scripts\mp\maps\mp_sat_odysseus\mp_sat_odysseus_lighting.gsc;
#using scripts\mp\maps\mp_sat_odysseus\mp_sat_odysseus_fx.gsc;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace namespace_57ed1e038664dbc6;

function main() {
  namespace_d4da4047746a2060::main();
  namespace_a5718649ca26ca0d::main();
  namespace_3d3f3485f0e4bdb::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_odysseus");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
}