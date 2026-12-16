/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7deaa26a72948809.gsc
**********************************************/

#using scripts\mp\maps\mp_sat_volt\mp_sat_volt_lighting.gsc;
#using script_1f0925d68f1e342a;
#using scripts\mp\maps\mp_sat_volt\gen\mp_sat_volt_art.gsc;
#using scripts\mp\maps\mp_sat_volt\mp_sat_volt_fx.gsc;
#using scripts\common\callbacks;
#using scripts\mp\animation_suite;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace namespace_81549f163c955a6e;

function main() {
  var_67ef742e93e9dfc = getEnt("rotating_pipe", #targetname);
  probe = getEnt("rotating_pipe_probe", "targetname");
  probe linkTo(var_67ef742e93e9dfc);
  namespace_e0e06e1db81e04f8::main();
  namespace_ccf427682e4ece45::main();
  namespace_1af3daf6893cd913::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_volt");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  callback::add(#"hash_cd794c5c744a7eeb", &function_a4695d1ba575480a);
  level thread animation_suite::animationsuite();
  var_95ba2f87c5b83e39 = getdvarint(@ "hash_2b53c975351f41b0", 0);
  level thread namespace_7f4016b1e5df5533::function_297c978f34e89546(var_95ba2f87c5b83e39);
  function_4e5ab2f37bcfee0f();
  barrier = {
    #radiussquared: squared(360), #origin: (468, 1199, 687)
  };
  level.var_3d1af6b4fa55bd37 = [barrier];
  setDvar(@ "hash_1673bfd92c93a024", 296);
  level.var_a79151b196b4e70c = 450;
}

function function_a4695d1ba575480a(params) {}

function private function_4e5ab2f37bcfee0f() {
  var_619d6a48f5a56867 = getEntArray("no_equipment_zone", #script_noteworthy);
  weaponfilter = [#"dart_mark_zero": 1, #"drone_launcher": 1];

  foreach(var_4f16c60769e4f39a in var_619d6a48f5a56867) {
    var_4f16c60769e4f39a.weaponfilter = weaponfilter;
  }

  callback::callback(#"hash_500e33f5505ca842", {
    #var_619d6a48f5a56867: var_619d6a48f5a56867
  });
}