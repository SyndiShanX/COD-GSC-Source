/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_c6f5bfa06e5ebd.gsc
********************************************/

#using scripts\mp\maps\mp_sat_rift\mp_sat_rift_fx.gsc;
#using scripts\mp\maps\mp_sat_rift\mp_sat_rift_lighting.gsc;
#using scripts\mp\maps\mp_sat_rift\gen\mp_sat_rift_art.gsc;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace namespace_9804a8bebbd011da;

function main() {
  namespace_e57108f39f1f9484::main();
  namespace_7d20de44a36d8119::main();
  namespace_f0315036765b1f47::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_rift");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
}