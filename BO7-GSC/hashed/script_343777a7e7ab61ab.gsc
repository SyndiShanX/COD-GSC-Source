/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_343777a7e7ab61ab.gsc
**********************************************/

#using script_165df5d347746248;
#using script_538512cecf9385ca;
#using script_755b3ae3f241c8e6;
#using scripts\common\callbacks;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace namespace_461db17f08ef0858;

function main() {
  namespace_27dd555f9901e6aa::main();
  namespace_972d73b524a1dfd3::main();
  namespace_8bf3f87ddbdf9689::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_den");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  callback::add(#"hash_cd794c5c744a7eeb", &function_a4695d1ba575480a);
}

function function_a4695d1ba575480a(params) {}