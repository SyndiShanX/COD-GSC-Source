/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3f52939883a2b0cd.gsc
**********************************************/

#using script_49e4a4c208f44b76;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_ltm_echo_cs.gsc;
#using scripts\mp\doorbuy.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_pap_quest.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_b1ecbc1941adb66f;

function private autoexec __init__system__() {
  system::register(#"hash_57d064258c711271", undefined, &pre_main, &post_main);
}

function private pre_main() {
  if(game_utility::getgametype() != "zm_rb_echo") {
    return;
  }

  level.var_2add2332a4635bbb = {
    #var_82ea5be5455d5401: ["zombie_ghoul_hvt", "zombie_amalgam", "zombie_viper_hvt", "zombie_callisto_hvt", "zombie_abom_hvt", "zombie_mimic_hvt_emp", "zombie_karkinos_hvt", "zombie_orion_hvt"], #var_b6f7856c65e288f9: &function_40a8cdcf73ba0de, #var_1ea74a4676fa9871: % "hash_3d45f1248a3c50b9", #var_d23b400600effd18: 1, #var_f2ca359ba559c822: 1, #var_fa13ef47a8925257: 0, #var_8eac6e744e8c5bf1: function_1453b50f4841a1d8(), #var_ecaa27f35aef5b3c: % "hash_758c67bd26e92579", #var_4aa676077979d1dd: "boss", #var_8074703df595efae: "outerward", #var_bcf87c357a7634ec: ["outerward", "stables", "training", "central", "garden", "kitchens", "baths", "castle"], #create_script_func: &namespace_13161a314ee667ba::main
  };
}

function private post_main() {
  if(game_utility::getgametype() != "zm_rb_echo") {
    return;
  }

  function_6ebd8786cfe99ac();
  level utility::flag_wait("scriptables_ready");
  level thread function_bb25aae404581b82();
  level thread function_37a4ad6da36482d4();
  level utility::flag_set("force_traps_on");
}

function private function_1453b50f4841a1d8() {
  var_e1d246124da6bf1d = [];
  var_e1d246124da6bf1d["outerward"] = ["zone_lava_tubes_start_a", "zone_lava_tubes_start_b", "zone_lava_tubes_start_c", "zone_third_bailey_east_a", "zone_third_bailey_east_b"];
  var_e1d246124da6bf1d["stables"] = ["zone_third_bailey_west_a", "zone_third_bailey_west_b", "zone_west_bailey_a", "zone_west_bailey_b"];
  var_e1d246124da6bf1d["training"] = ["zone_broken_turrets_a", "zone_broken_turrets_b", "zone_broken_turrets_c", "zone_broken_turrets_d"];
  var_e1d246124da6bf1d["central"] = ["zone_main_bailey_a", "zone_main_bailey_b", "zone_main_bailey_c", "zone_main_bailey_d"];
  var_e1d246124da6bf1d["garden"] = ["zone_lava_garden_a", "zone_lava_garden_b", "zone_lava_garden_c"];
  var_e1d246124da6bf1d["kitchens"] = ["zone_second_bailey_a", "zone_second_bailey_b", "zone_second_bailey_c", "zone_second_bailey_d"];
  var_e1d246124da6bf1d["baths"] = ["zone_main_keep_east_path_a", "zone_main_keep_east_path_b", "zone_main_keep_a", "zone_main_keep_b", "zone_main_keep_c", "zone_main_keep_a_eave", "zone_main_keep_b_eave", "zone_main_keep_wall_jump_zone_02_eave"];
  var_e1d246124da6bf1d["castle"] = ["zone_main_keep_west_path_a", "zone_main_keep_west_path_b", "zone_main_keep_2nd_floor_a", "zone_main_keep_2nd_floor_b", "zone_main_keep_2nd_floor_c", "zone_main_keep_2nd_floor_d"];
  return var_e1d246124da6bf1d;
}

function private function_40a8cdcf73ba0de() {}

function private function_6ebd8786cfe99ac() {
  level utility::flag_wait("doorbuy_init_complete");
  var_18e8e2672d73f61e = getEntArray("zombie_door", "targetname");
  var_94edb4e2cdecf57e = [];
  var_94edb4e2cdecf57e[var_94edb4e2cdecf57e.size] = "door_start_to_third_bailey_east";
  var_94edb4e2cdecf57e[var_94edb4e2cdecf57e.size] = "door_third_bailey_to_west_bailey";
  var_94edb4e2cdecf57e[var_94edb4e2cdecf57e.size] = "door_main_bailey_to_main_keep_east_path";
  var_94edb4e2cdecf57e[var_94edb4e2cdecf57e.size] = "door_main_keep_left_path_to_main_keep2";

  foreach(door in var_18e8e2672d73f61e) {
    if(!isDefined(door.script_flag_set)) {
      continue;
    }

    if(arraycontains(var_94edb4e2cdecf57e, door.script_flag_set)) {
      door doorbuy::doorbuy_used();
    }
  }
}

function private function_bb25aae404581b82() {
  level endon(#"game_ended");
  level thread namespace_b3e148c395ea82a6::function_fa6edc60a0aca661();
}

function private function_37a4ad6da36482d4() {
  level utility::flag_wait("begin_round_logic");
  doors = getentitylessscriptablearray("doorbuy_door_1b", #targetname);

  foreach(door in doors) {
    door setscriptablepartstate("icon", "hide");
  }

  doors = getentitylessscriptablearray("doorbuy_door_15", #targetname);

  foreach(door in doors) {
    door setscriptablepartstate("icon", "hide");
  }
}