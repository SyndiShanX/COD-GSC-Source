/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_29d14bdf8a668403.gsc
**********************************************/

#using scripts\mp\maps\mp_sat_rm_socotra2\gen\mp_sat_rm_socotra2_art.gsc;
#using scripts\mp\maps\mp_sat_rm_socotra2\mp_sat_rm_socotra2_lighting.gsc;
#using scripts\mp\maps\mp_sat_rm_socotra2\mp_sat_rm_socotra2_fx.gsc;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace namespace_cd4ddb97a3c59e2c;

function main() {
  namespace_faa591f5af68091e::main();
  namespace_b4936fedcb3c7eff::main();
  namespace_9adcf82af28773a5::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_rm_socotra2");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
}