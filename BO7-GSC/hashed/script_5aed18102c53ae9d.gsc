/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5aed18102c53ae9d.gsc
**********************************************/

#using script_49e4a4c208f44b76;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_ltm_echo_cs.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_quest_mq.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_48f239502808ba33;

function private autoexec __init__system__() {
  system::register(#"hash_57d064258c711271", undefined, &pre_main, &post_main);
}

function private pre_main() {
  if(game_utility::getgametype() != "zm_rb_echo") {
    return;
  }

  level.var_2add2332a4635bbb = {
    #var_82ea5be5455d5401: ["zombie_ghoul_hvt", "zombie_amalgam", "zombie_viper", "zombie_callisto_hvt", "zombie_abom"], #var_1ea74a4676fa9871: % "hash_3d45f1248a3c50b9", #var_d23b400600effd18: 1, #var_f2ca359ba559c822: 1, #var_fa13ef47a8925257: 0, #var_8eac6e744e8c5bf1: function_1453b50f4841a1d8(), #var_ecaa27f35aef5b3c: % "hash_25ce401fe191e56a", #var_4aa676077979d1dd: "boss", #var_8074703df595efae: "start", #var_faa951df3f188328: ["start2", "cliffside2"], #var_bcf87c357a7634ec: ["start", "cliffside", "courtyard", "orrery", "mars", "telescope", "mainhall", "planetarium"], #create_script_func: &namespace_4fe038c76570385e::main
  };
}

function private function_1453b50f4841a1d8() {
  var_e1d246124da6bf1d = [];
  var_e1d246124da6bf1d["start"] = ["zone_landing", "zone_landing_upper"];
  var_e1d246124da6bf1d["start2"] = ["zone_landing", "zone_landing_upper"];
  var_e1d246124da6bf1d["cliffside"] = ["zone_cliffside_close_to_planetarium", "zone_cliffside", "zone_cliffside_close_to_telescope"];
  var_e1d246124da6bf1d["cliffside2"] = ["zone_cliffside_close_to_planetarium", "zone_cliffside", "zone_cliffside_close_to_telescope"];
  var_e1d246124da6bf1d["courtyard"] = ["zone_courtyard_upper", "zone_courtyard_2", "zone_courtyard", "zone_courtyard_lower", "zone_courtyard_close_to_orrery"];
  var_e1d246124da6bf1d["orrery"] = ["zone_orrery_lower", "zone_orrery", "zone_orrery_upper_floor", "zone_orrery_close_to_mainhall"];
  var_e1d246124da6bf1d["mars"] = ["zone_temple", "zone_temple_center", "zone_temple_displays", "zone_temple_left", "zone_temple_right", "zone_temple_tech"];
  var_e1d246124da6bf1d["telescope"] = ["zone_telescope", "zone_telescope_close_to_pathway", "zone_telescope_pathway_upper", "zone_telescope_pathway_lower"];
  var_e1d246124da6bf1d["mainhall"] = ["zone_mainhall", "zone_mainhall_left"];
  var_e1d246124da6bf1d["planetarium"] = ["zone_planetarium_hallway_01", "zone_planetarium_hallway_02", "zone_planetarium_hallway_03", "zone_planetarium", "zone_planetarium_outside"];
  return var_e1d246124da6bf1d;
}

function private post_main() {
  if(game_utility::getgametype() != "zm_rb_echo") {
    return;
  }

  level thread function_37a4ad6da36482d4();
  level thread function_e2671a4d4ebbbd3e();
  level thread function_c36a32de05ca1a18();
  level thread function_d36c3134a54ef717();
  level thread function_c0622fb32fd23ced();
}

function private function_c36a32de05ca1a18() {
  level utility::flag_wait("laser_trap_switch_trap_init_finished");

  if(!isDefined(level.var_f301c0b95ea728e2)) {
    return;
  }

  foreach(var_ff879b2ba2ca991c in level.var_f301c0b95ea728e2) {
    if(var_ff879b2ba2ca991c.targetname != "laser_trap_switch") {
      continue;
    }

    var_ff879b2ba2ca991c.var_2ef127ef5e8d76fc = undefined;

    if(isDefined(var_ff879b2ba2ca991c.var_8cb293bbcf96b67)) {
      foreach(var_2b90838a040513bb in var_ff879b2ba2ca991c.var_8cb293bbcf96b67) {
        if(isDefined(var_2b90838a040513bb.interact)) {
          var_2b90838a040513bb.interact.state = "buyable";
        }

        if(isDefined(var_2b90838a040513bb.var_8622ed559ae149a4)) {
          var_2b90838a040513bb.var_8622ed559ae149a4 setscriptablepartstate("base", "ready");
        }
      }
    }

    if(isDefined(var_ff879b2ba2ca991c.var_243a1acc47edb76)) {
      foreach(var_bcd2663b0711c8dc in var_ff879b2ba2ca991c.var_243a1acc47edb76) {
        if(isDefined(var_bcd2663b0711c8dc.var_7aec9808165fa725)) {
          var_bcd2663b0711c8dc.var_7aec9808165fa725 setscriptablepartstate("base", "ready");
        }
      }
    }

    break;
  }
}

function private function_37a4ad6da36482d4() {
  level utility::flag_wait("begin_round_logic");
  doors = getentitylessscriptablearray("doorbuy_door_landing_to_planetarium", #targetname);
  doors[0] setscriptablepartstate("icon", "hide");
  doors = getentitylessscriptablearray("doorbuy_door_planetarium_to_cliff", #targetname);
  doors[0] setscriptablepartstate("icon", "hide");
}

function private function_e2671a4d4ebbbd3e() {
  level utility::flag_wait("begin_round_logic");
  level.var_eafbf349af925860 = getEnt("step3_orrey_clip", "script_noteworthy");
  level.var_eafbf349af925860 notsolid();
  level.var_eafbf349af925860 connectpaths();
  level thread namespace_43a44122837a58c7::function_a2659010f07f1350();
  level namespace_43a44122837a58c7::spawn_portal();
}

function private function_d36c3134a54ef717() {
  level utility::flag_wait("begin_round_logic");
  pap = getEnt("pack_a_punch_machine", "script_noteworthy");

  if(pap) {
    pap.interact setusableenabled(0);
  }
}

function private function_c0622fb32fd23ced() {
  level utility::flag_wait("begin_round_logic");
  var_e6463a9524897ae4 = utility::getStruct("step3_portal_computer", "targetname");
  computer = spawnscriptable(%"sat_zm_ruby_mq_portal_machine", var_e6463a9524897ae4.origin, var_e6463a9524897ae4.angles);
  computer utility::function_7c10ea82c1e305b8("model", "on");
  computer utility::function_7c10ea82c1e305b8("machine_states", "off");
  var_4455616196599590 = utility::getStruct("step3_perfusion_connect_off", "targetname");
  Wire = utility::spawn_model("sat_zm_perfusion_machine_wire_01_unconnect", var_4455616196599590.origin, var_4455616196599590.angles);
}