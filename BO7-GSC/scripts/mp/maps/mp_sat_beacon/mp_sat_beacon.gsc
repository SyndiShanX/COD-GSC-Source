/***********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_beacon\mp_sat_beacon.gsc
***********************************************************/

#using script_16ea1b94f0f381b3;
#using script_1f0925d68f1e342a;
#using scripts\common\callbacks;
#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_beacon\gen\mp_sat_beacon_art;
#using scripts\mp\maps\mp_sat_beacon\mp_sat_beacon_fx;
#using scripts\mp\maps\mp_sat_beacon\mp_sat_beacon_lighting;

#namespace mp_sat_beacon;

function main() {
  mp_sat_beacon_art::main();
  namespace_cbcee7b3e2c34500::main();
  namespace_b71a02f7e7b89cce::main();
  load::main();
  level.outofboundstriggers = getEntArray("OutOfBounds", "targetname");
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_beacon");
  Barrier = {
    #radiussquared: squared(575), #origin: (-325, -400, 1000)
  };
  var_bad5a1a0cfe82479 = {
    #radiussquared: squared(575), #origin: (225, 2300, 800)
  };
  level.var_3d1af6b4fa55bd37 = [Barrier, var_bad5a1a0cfe82479];
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level thread namespace_7f4016b1e5df5533::function_297c978f34e89546();
  level.var_ef03fedcd5fe1a80 = 0;
  level thread function_beeef8088df41d84();

  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_9301b712361ddbe3", &function_a975c866216a473e);

  function_4e5ab2f37bcfee0f();
}

function private function_beeef8088df41d84() {
  level endon(#"game_ended");
  wait 60;
  function_a975c866216a473e();
}

function private function_a975c866216a473e(params) {
  if(level.var_ef03fedcd5fe1a80 == 0) {
    level.var_ef03fedcd5fe1a80 = 1;
    var_3fbbd2b5f710828e = getEntArray("moving_platform", #script_noteworthy);

    foreach(var_694aaf08d2d41de in var_3fbbd2b5f710828e) {
      namespace_7f4016b1e5df5533::function_5dc510628c277e22(var_694aaf08d2d41de);
    }
  }
}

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