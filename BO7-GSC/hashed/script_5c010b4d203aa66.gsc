/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5c010b4d203aa66.gsc
*********************************************/

#using script_49e4a4c208f44b76;
#using scripts\mp\zm\gametypes\zm_rb_survival.gsc;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_pap_quest.gsc;
#using scripts\mp\zm\systems\zm_fog_spawning.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_f37852973cef32eb;

function private autoexec __init__system__() {
  system::register(#"hash_e96ed4c4a4b5c5a2", undefined, &function_408dbe4a2e047034, &function_ca005139d3dfffeb);
}

function private function_408dbe4a2e047034() {
  if(!function_e5ec37367deeb8a1()) {
    return;
  }

  var_eb5a3cf877c90c29 = {
    #name: "script_struct agent_spawner", #target: "zone_sunken_sheriff_exterior", #targetname: "zone_agent_spawn", #script_noteworthy: "zombie_base|zombie_base_armored_heavy|zombie_base_armored_light", #angles: (0, 90, 0), #origin: (3850.4, -2201.35, -38.561)
  };

  if(isDefined(level.var_a16b5dd6fd77ddf3)) {
    level.var_a16b5dd6fd77ddf3 = arraycombineunique(level.var_a16b5dd6fd77ddf3, [var_eb5a3cf877c90c29]);
  }

  level utility::registersharedfunc(#"zm_rb_survival", #"hash_f3e9e6a0409b1c3e", &function_f443c34fda1a1f33);
  level utility::registersharedfunc(#"firefly_pap_quest", #"hash_c87b411e7826157c", &function_50a20180bd417146);
}

function private function_ca005139d3dfffeb() {
  if(!function_e5ec37367deeb8a1()) {
    return;
  }

  level.vending_machines_powered_on_at_start = 0;
  function_f4a295974608e1c8();
  level thread function_a72d9820c3c9d812();
  level utility::clearsharedfunc(#"hash_bd4be070b3c32991", #"hash_11b0132ac016031c");
}

function private function_e5ec37367deeb8a1() {
  if(!game_utility::function_21211f3255f8ea58()) {
    return false;
  }

  poiname = zm_rb_survival::function_64c3a9143299dacb();

  if(poiname != "ashwood") {
    return false;
  }

  return true;
}

function function_f4a295974608e1c8() {
  level utility::flag_wait("map_fog_spawning_init_finished");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_sunken_garage", "zone_sunken");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_sunken_north", "zone_sunken");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_sunken_south", "zone_sunken");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_sunken", "zone_sunken_south");
}

function private function_f443c34fda1a1f33() {
  level utility::flag_clear("power_on3");
  level utility::flag_clear("power_on");
}

function private function_50a20180bd417146() {
  level thread namespace_9d47e1ec96f27741::function_2aa22232fa3bfbf6();
}

function private function_a72d9820c3c9d812() {
  level endon(#"game_ended");
  level.var_af6ac0182161b54e = 1;

  while(!isDefined(level.wonder_veh.var_e1230b4b12571ca0)) {
    wait 0.1;
  }

  wait 0.3;
  level.wonder_veh vehicle_teleport(level.var_1b7735821fd80ddd.var_64351f3b4aa0fe0e.origin, (0, 90, 0));

  if(isDefined(level.var_a61a85ad97fb6fae)) {
    level.var_a61a85ad97fb6fae.var_a039f009852790bd = 1;
  }

  level.wonder_veh.startpos = level.var_1b7735821fd80ddd.var_64351f3b4aa0fe0e.origin;
  level.wonder_veh.startangles = (0, 90, 0);
  level waittill(#"hash_9dbe2e17bffd3b9");
  level utility::flag_set("upgraded_pluto_to_stage_" + 83);
  level.wonder_veh.var_e1230b4b12571ca0 = 83;
}