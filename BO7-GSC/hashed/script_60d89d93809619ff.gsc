/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_60d89d93809619ff.gsc
**********************************************/

#using scripts\common\active_env\portals.gsc;
#using scripts\mp\maps\mp_sat_flushed\gen\mp_sat_flushed_art.gsc;
#using scripts\mp\maps\mp_sat_flushed\mp_sat_flushed_fx.gsc;
#using scripts\mp\maps\mp_sat_flushed\mp_sat_flushed_lighting.gsc;
#using scripts\common\active_env\utility;
#using scripts\mp\animation_suite;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace namespace_d5eefcb7c101d8;

function main() {
  namespace_2d0fc316863b382a::main();
  namespace_b8e4d4871680c853::main();
  namespace_56b15efdff70db09::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_flushed");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  namespace_491847e095ef9a1d::function_4ff68ca81365cfbc();
  level thread animation_suite::animationsuite();
  weaponfilter = [#"dawg": 1, #"missile_turret": 1, #"remote_turret": 1];
  utility::function_4e5ab2f37bcfee0f(weaponfilter);
  barrier = {
    #radiussquared: squared(300), #origin: (-150, -2172, 59)
  };
  level.var_3d1af6b4fa55bd37 = [barrier];
  level.var_1094bbb6422bd39a = 1;
}