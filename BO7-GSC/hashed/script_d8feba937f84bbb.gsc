/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_d8feba937f84bbb.gsc
*********************************************/

#using script_49e4a4c208f44b76;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_ltm_echo_cs.gsc;
#using scripts\common\system;

#namespace namespace_fb8dcd9a631c7fe6;

function private autoexec __init__system__() {
  system::register(#"hash_57d064258c711271", undefined, &pre_main, undefined);
}

function private pre_main() {
  if(game_utility::getgametype() != "zm_rb_echo") {
    return;
  }

  var_5cd2ce8e417ad46e = getdvarint(@ "hash_6b4b2a2350b69461", 0);
  level.var_2add2332a4635bbb = {
    #var_82ea5be5455d5401: function_4434943dbdc40ae0(var_5cd2ce8e417ad46e), #var_1ea74a4676fa9871: % "hash_3d45f1248a3c50b9", #var_d23b400600effd18: 1, #var_f2ca359ba559c822: 1, #var_fa13ef47a8925257: 1, #var_b6f7856c65e288f9: &function_eb7329668fe591e5, #var_83677ce04289f250: "firefly_zone_unlocks_init", #var_4a2c2959ee1a04b2: "zone_boss_arena", #var_7a3684a13718a7: ["disable_firefly_plant_ee", "disable_firefly_bullseye_ee"], #var_8eac6e744e8c5bf1: function_1453b50f4841a1d8(), #var_ecaa27f35aef5b3c: % "hash_758c67bd26e92579", #var_faa951df3f188328: ["boss2", "janus2", "farm2", "ashwood2", "zarya2", "diner2", "lake2"], #var_4aa676077979d1dd: "boss", #var_8074703df595efae: "janus", #var_bcf87c357a7634ec: ["boss", "janus", "farm", "ashwood", "zarya", "diner", "lake"], #create_script_func: &namespace_65df58d93fd17d95::main
  };
}

function private function_4434943dbdc40ae0(var_23d56965a546c812) {
  switch (var_23d56965a546c812) {
    case 1:
      return ["zombie_amalgam", "zombie_viper", "zombie_callisto_hvt", "zombie_abom"];
    case 2:
      return ["zombie_ghoul_hvt", "zombie_viper", "zombie_callisto_hvt", "zombie_abom"];
    case 3:
      return ["zombie_ghoul_hvt", "zombie_amalgam", "zombie_viper", "zombie_callisto_hvt"];
    case 4:
      return ["zombie_ghoul_hvt", "zombie_amalgam", "zombie_viper", "zombie_callisto_hvt", "zombie_abom"];
    default:
      return ["zombie_ghoul_hvt", "zombie_amalgam", "zombie_viper", "zombie_callisto_hvt", "zombie_abom"];
  }
}

function private function_1453b50f4841a1d8() {
  var_e1d246124da6bf1d = [];
  var_e1d246124da6bf1d["janus"] = ["zone_jplaza", "zone_jplaza_close_to_monolith", "zone_jplaza_close_to_ts_tower", "zone_jplaza_ramp", "zone_jplaza_roundabout", "zone_janus_warehouse"];
  var_e1d246124da6bf1d["farm"] = ["zone_farm", "zone_farm_barn", "zone_farm_close_to_sunken", "zone_farm_close_to_tower", "zone_farm_garage", "zone_farm_gate", "zone_farm_house", "zone_farm_road"];
  var_e1d246124da6bf1d["lake"] = ["zone_lakefront", "zone_lakefront_cabin", "zone_lakefront_cabin_floor2", "zone_lakefront_cliffs_north", "zone_lakefront_cliffs_south", "zone_lakefront_path_north", "zone_lakefront_path_south"];
  var_e1d246124da6bf1d["ashwood"] = ["zone_sunken", "zone_sunken_brothel", "zone_sunken_brothel_exterior", "zone_sunken_brothel_shops", "zone_sunken_north", "zone_sunken_platform_close_to_brothel", "zone_sunken_sheriff_exterior", "zone_sunken_shops_exterior", "zone_sunken_shops_interior", "zone_sunken_shops_mercantile", "zone_sunken_shops_zipline", "zone_sunken_south"];
  var_e1d246124da6bf1d["diner"] = ["zone_exit115", "zone_exit115_close_to_launchpad", "zone_exit115_close_to_sunken", "zone_exit115_diner", "zone_exit115_diner_roof", "zone_exit115_gas", "zone_exit115_gas_roof", "zone_exit115_pump_roof"];
  var_e1d246124da6bf1d["zarya"] = ["zone_launchpad", "zone_launchpad_close_to_exit115", "zone_launchpad_close_to_sunken", "zone_launchpad_control_side", "zone_launchpad_maintenance", "zone_launchpad_maintenance_side", "zone_launchpad_rocket", "zone_launchpad_underground", "zone_launchpad_underground_02"];
  var_e1d246124da6bf1d["boss"] = ["zone_boss_arena"];
  var_e1d246124da6bf1d["janus2"] = var_e1d246124da6bf1d["janus"];
  var_e1d246124da6bf1d["farm2"] = var_e1d246124da6bf1d["farm"];
  var_e1d246124da6bf1d["lake2"] = var_e1d246124da6bf1d["lake"];
  var_e1d246124da6bf1d["ashwood2"] = var_e1d246124da6bf1d["ashwood"];
  var_e1d246124da6bf1d["zarya2"] = var_e1d246124da6bf1d["zarya"];
  var_e1d246124da6bf1d["diner2"] = var_e1d246124da6bf1d["diner"];
  var_e1d246124da6bf1d["boss2"] = var_e1d246124da6bf1d["boss"];
  return var_e1d246124da6bf1d;
}

function private function_eb7329668fe591e5() {
  wait 0.5;
  var_3f946f362023172 = getnoentvolumearray("pap_wood_barrier_trig", #targetname);

  foreach(trig in var_3f946f362023172) {
    foreach(scriptable in trig.var_80b057e698a00a7f) {
      scriptable setscriptablepartstate("icon", "off");
    }

    var_2a7c98f70b6f9b = getEnt(trig.target, #target);

    if(var_2a7c98f70b6f9b) {
      var_2a7c98f70b6f9b delete();
    }
  }

  if(!isDefined(level.var_e5ccbf542c55e9dd)) {
    return;
  }

  foreach(trig in level.var_e5ccbf542c55e9dd) {
    foreach(sbl in trig.var_80b057e698a00a7f) {
      sbl setscriptablepartstate("icon", "off");
    }

    var_2a7c98f70b6f9b = getEnt(trig.target, #target);

    if(var_2a7c98f70b6f9b) {
      var_2a7c98f70b6f9b delete();
    }

    a_doors = getEntArray(trig.target, "targetname");

    foreach(door in a_doors) {
      if(door.var_954ab25ca7274839) {
        door.var_954ab25ca7274839 freescriptable();
      }
    }
  }
}