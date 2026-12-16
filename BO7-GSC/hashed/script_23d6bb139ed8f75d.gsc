/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_23d6bb139ed8f75d.gsc
**********************************************/

#using scripts\mp\maps\mp_sat_rm_slums\gen\mp_sat_rm_slums_art.gsc;
#using scripts\mp\maps\mp_sat_rm_slums\mp_sat_rm_slums_fx.gsc;
#using scripts\mp\maps\mp_sat_rm_slums\mp_sat_rm_slums_lighting.gsc;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace namespace_fc0bdd51c09ce6a5;

function main() {
  namespace_8903d57aff5df0ab::main();
  namespace_9c632ca5bb341200::main();
  namespace_904981ec4f941ce::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_rm_slums");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
}