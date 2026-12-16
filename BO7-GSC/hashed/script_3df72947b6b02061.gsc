/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3df72947b6b02061.gsc
**********************************************/

#using script_330947e3aa023142;
#using script_5835ef97e6134ebe;
#using script_5f4cd8a8f8b2a458;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace namespace_7f78a4110779197f;

function main() {
  namespace_3d97b8fd7b2afe5::main();
  namespace_579c63d49a9fa2be::main();
  namespace_2f72a80173f28f84::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_rm_village");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
}