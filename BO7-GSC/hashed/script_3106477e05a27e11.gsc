/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3106477e05a27e11.gsc
**********************************************/

#using scripts\mp\maps\mp_sat_co_rm_veiled\mp_sat_co_rm_veiled_lighting.gsc;
#using scripts\mp\maps\mp_sat_co_rm_veiled\gen\mp_sat_co_rm_veiled_art.gsc;
#using scripts\mp\maps\mp_sat_co_rm_veiled\mp_sat_co_rm_veiled_fx.gsc;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace namespace_1cd0d59972926cab;

function main() {
  namespace_9b21a6d068083221::main();
  namespace_9ac9be78de06eb42::main();
  namespace_cecc7894beb44ae8::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_co_rm_veiled");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
}