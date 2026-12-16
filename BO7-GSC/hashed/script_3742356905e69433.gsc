/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3742356905e69433.gsc
**********************************************/

#using scripts\mp\maps\mp_sat_rm_hijacked\mp_sat_rm_hijacked_lighting.gsc;
#using scripts\mp\maps\mp_sat_rm_hijacked\mp_sat_rm_hijacked_fx.gsc;
#using scripts\mp\maps\mp_sat_rm_hijacked\gen\mp_sat_rm_hijacked_art.gsc;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace namespace_91cad98fee5aaea4;

function main() {
  namespace_bb5abe0d466537c6::main();
  namespace_a0ea4f06d83ed467::main();
  namespace_1d178eabb00327cd::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_rm_hijacked");
  barrier = {
    #radiussquared: squared(600), #origin: (-3000, 0, 0)
  };
  level.var_3d1af6b4fa55bd37 = [barrier];
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
}