/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_155dc6719f0bbf49.gsc
**********************************************/

#using script_148f412c569f3293;
#using script_16d8789bae43669e;
#using scripts\mp\interaction.gsc;
#using scripts\mp\ob\jailbreak_machine.gsc;
#using script_2a9058c1321cd25d;
#using script_35713297c4efa490;
#using script_37a744a25af7aac9;
#using script_49e4a4c208f44b76;
#using script_61b40095fd0502f0;
#using script_636bd827a012af12;
#using script_6cb474d53fa1382c;
#using scripts\mp\ob\ob_soldier_util.gsc;
#using script_b15152321286ea3;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\turret;
#using scripts\common\utility;
#using scripts\common\vehicle_interact;
#using scripts\mp\coop;
#using scripts\mp\equipment;
#using scripts\mp\maps\mp_sat_ob_capricorn\mp_sat_ob_capricorn;
#using scripts\mp\maps\mp_sat_ob_capricorn\mp_sat_ob_capricorn_audio;
#using scripts\mp\mp_agent;

#namespace namespace_b67077c826578e20;

function private autoexec __init__system__() {
  system::register(#"hash_ee172b4ca0d120ed", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  namespace_2f69c693611de606::function_a27e17544ac7654a("CAPRICORN_RESTRICTED_AREA", "OB_CAPRICORN_FORGE_RESTRICTED_AREA", [{
    #result: undefined, #var_de54801bc657ab2c: &function_789b4c62c52827d2
  }, {
    #result: undefined, #var_de54801bc657ab2c: &function_6b1ffc38617c9017
  }]);
  namespace_2f69c693611de606::function_a27e17544ac7654a("CAPRICORN_RESTRICTED_AREA", "OB_CAPRICORN_FORGE_RESTRICTED_AREA_COMPUTER_START", [{
    #result: undefined, #var_de54801bc657ab2c: &function_cd0e50e30de5342f
  }, {
    #result: undefined, #var_de54801bc657ab2c: &function_4fd3e4f7fd830260
  }]);
  namespace_2f69c693611de606::function_a27e17544ac7654a("CAPRICORN_RESTRICTED_AREA", "OB_CAPRICORN_FORGE_RESTRICTED_AREA_COMPUTER", [{
    #result: undefined, #var_de54801bc657ab2c: &function_df99ee379500245b
  }, {
    #result: undefined, #var_de54801bc657ab2c: &function_22d704d32b4f13fe
  }]);
  namespace_2f69c693611de606::function_a27e17544ac7654a("CAPRICORN_RESTRICTED_AREA", "OB_CAPRICORN_FORGE_RESTRICTED_AREA_GARAGE_COMPLETED", [{
    #result: undefined, #var_de54801bc657ab2c: &function_9d59028078fae410
  }]);
  namespace_2f69c693611de606::function_13cff85d193f6c27("CAPRICORN_RESTRICTED_AREA", &function_33edcf834304187b);
  namespace_2f69c693611de606::function_159af14427677b6c("CAPRICORN_RESTRICTED_AREA", &function_fc605d0b81fba500);
}

function private function_33edcf834304187b() {
  thread mp_sat_ob_capricorn::function_c89c8c8e27d1c8ec();
  mp_sat_ob_capricorn::function_b235c904b2fb0fc2("restricted_area");
  thread function_26d4345393086bd3();
  var_ddf418d05908b2d6 = utility::getStruct("security_area_ability_case", "targetname");
  thread namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_ddf418d05908b2d6.origin, "super_vision_pulse", "super_drone_launcher", #"default");
  thread function_6069874c6149b511();
  level.var_f9cd1c1793438654 = &namespace_276282d3095ce278::function_d9d4b79f80d998a2;
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_restricted_weapon", "restricted_area_staged_gear_clean_up", 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_restricted_equipment", "restricted_area_staged_gear_clean_up", 1);
  thread namespace_76de21d55cf80789::function_79c1b913ce172ac5(self, "restricted_encounter_trigger", undefined, &namespace_76de21d55cf80789::function_952687d67d74fdef, undefined, 1);
  thread ob_story_mission_utils::function_e6799e9a19df2365("capricorn_restricted_caches");
  thread function_a11fe96307e873a1();
  thread mp_sat_ob_capricorn::function_3a920e7f3abe6dd5("ai_encounter_capricorn_restricted_tunnel");
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"lock"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("restricted_area_quantum_computer_door");
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"lock"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("restricted_door_cooling_to_quantum");
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"lock"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("restricted_area_quantum_go_to_garage_door");
  }

  switch (level.current_activity.type) {
    case #"hash_4f98713871a79664":
      function_fdad13ac6b321a60();
      break;
    case #"hash_d1556795f64d8f5b":
      function_fdad13ac6b321a60();
      var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"force_open"];

      if(isDefined(var_32dbca3143d9c4a5)) {
        level[[var_32dbca3143d9c4a5]]("restricted_area_quantum_computer_door");
      }

      break;
    case #"hash_dda68f0ca89dccbc":
      var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"force_open"];

      if(isDefined(var_32dbca3143d9c4a5)) {
        level[[var_32dbca3143d9c4a5]]("restricted_area_quantum_go_to_garage_door");
      }

      var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"force_open"];

      if(isDefined(var_32dbca3143d9c4a5)) {
        level[[var_32dbca3143d9c4a5]]("restricted_area_quantum_computer_door");
      }

      break;
    case #"hash_6f01176b6b24737a":
      var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"force_open"];

      if(isDefined(var_32dbca3143d9c4a5)) {
        level[[var_32dbca3143d9c4a5]]("restricted_area_quantum_go_to_garage_door");
      }

      var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"force_open"];

      if(isDefined(var_32dbca3143d9c4a5)) {
        level[[var_32dbca3143d9c4a5]]("restricted_area_quantum_computer_door");
      }

      function_f48857db43c97773();
      thread function_c4c2d7c6d471a80a();
      break;
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"unlock"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("restricted_door_intro_to_cooling");
  }

  level thread function_f623e63eb7c1489d();
}

function private function_fdad13ac6b321a60() {
  level.var_b93d9c6a4bb876fa = [];

  if(level.players.size >= 3) {
    thread function_eb93ba251e300eaa("computer_defense_bot_large");
    return;
  }

  thread function_eb93ba251e300eaa("computer_defense_bot");
}

function function_fc605d0b81fba500() {
  level utility::flag_set("restricted_area_staged_gear_clean_up");
  removeallcorpses();
}

function private function_51d6fb0508c7e40(activity_instance, encounter_name, player) {
  if(encounter_name == "encounter_metro_03") {
    var_5047d15e46ce1836 = equipment_mp::getweaponfromequipmentref("equip_flash");
    owner = level.players[0];
    position = (-12069, -59095, -41);
    position2 = (-12191, -59079, -40);
    vectorforward = vectorNormalize(position - position2);
    velocity = vectorforward * 300;
    fuse = 1;
    flash = owner launchgrenade(var_5047d15e46ce1836.basename ?? "sat_flash_grenade_mp", position, velocity, fuse);
    level utility::flag_set("flag_vo_restricted_area_subway_flashbang_ambush");
  }
}

function private function_7bcd87f50b74a606(activity_instance, encounter_name, player) {
  var_9324dbdc8a9851e6 = spawnStruct();
  var_9324dbdc8a9851e6.activationdelay = 0.5;
  mp_sat_ob_capricorn::function_128e7dbd16b3d0d9(activity_instance, encounter_name, var_9324dbdc8a9851e6);
  level utility::flag_set_delayed("flag_vo_restricted_area_garage_drones_spawned", 1);
  thread mp_sat_ob_capricorn::function_36a2524eb4edf91a(activity_instance, encounter_name);
}

function private function_ef4d9f8b7fd099b3() {
  var_671b55344bb0546d = namespace_76de21d55cf80789::function_92b671064b0b1ce2("ai_encounter_capricorn_restricted_vista", 1, 0, 1, 1);
  ai_spawn_director::function_71b3c575c1426546(var_671b55344bb0546d, &function_943a46e2e7d858f4);
}

function private function_943a46e2e7d858f4(requestid, instance, agent, ai_data) {
  agent.ignoreall = 1;
  agent.var_1b42fde5e2f63855 = 1;
}

function private function_daff594b43172b6f(var_d181c60c1b529a2b) {
  turret_structs = utility::getStructArray(var_d181c60c1b529a2b, "targetname");

  foreach(var_555a947463e55350 in turret_structs) {
    turret = namespace_b5d6686c7416637::function_9cd8cc32adbf26c6(var_555a947463e55350);
    waitframe();
  }
}

function private function_789b4c62c52827d2() {
  activity_instance = self;
  fade_to_black(1, 0);
  function_84db29856a95eac1();
  var_b0ed8d2768688eae = getscriptablearray("restricted_area_elevator_door", #targetname);
  var_a7165335e6116f30 = getEnt("restricted_elevator_door_bottom", "targetname");
  var_f4ad079a3e073cc8 = getEnt("restricted_elevator_door_top", "targetname");
  var_a7165335e6116f30 linkTo(var_b0ed8d2768688eae[0], "j_door_02");
  var_f4ad079a3e073cc8 linkTo(var_b0ed8d2768688eae[0], "j_door_01");
  var_a7165335e6116f30 connectpaths();
  var_f4ad079a3e073cc8 connectpaths();
  utility::players_stream_wait(level.players);

  if(isDefined(var_b0ed8d2768688eae) && var_b0ed8d2768688eae.size > 0) {
    namespace_ffc2a71e3b519b58::function_3ed9b3c2d81f1d99(var_b0ed8d2768688eae[0].origin);
    thread namespace_ffc2a71e3b519b58::function_7a41d84cc84c11e2();
  }

  wait 2;
  utility::flag_set("flag_forge_restricted_elevator");

  if(isDefined(var_b0ed8d2768688eae) && var_b0ed8d2768688eae.size > 0) {
    earthquake(0.3, 3, var_b0ed8d2768688eae[0].origin, 2000);
    playrumbleonposition("capricorn_world_medium", var_b0ed8d2768688eae[0].origin);
  }

  fade_to_black(0, 1);
  thread namespace_b2ac20120137938a::function_181bcaf98baacce2();
  wait 3;
  utility::flag_set("flag_forge_restricted_elevator_open");

  foreach(door in var_b0ed8d2768688eae) {
    door setscriptablepartstate("main", "open");
  }
}

function private function_84db29856a95eac1() {
  a_s_start = ob_story_mission_utils::function_d1036f8fc4599286("OB_CAPRICORN_FORGE_RESTRICTED_AREA");

  if(!isarray(a_s_start)) {
    return;
  }

  for(i = 0; i < level.players.size; i++) {
    coop::teleport_player(level.players[i], a_s_start[i]);
  }
}

function private fade_to_black(fade_to_black, duration) {
  foreach(player in level.players) {
    level thread game_utility::fadetoblackforplayer(player, fade_to_black, duration);
  }
}

function private function_6b1ffc38617c9017() {
  activity_instance = self;
  thread function_ef4d9f8b7fd099b3();
  namespace_76de21d55cf80789::function_79c1b913ce172ac5(self, "encounter_trigger_restricted_area", undefined, &namespace_76de21d55cf80789::function_952687d67d74fdef, undefined, 1);
  thread function_8d270ede5fb92184();
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_FORGE_RESTRICTED_AREA");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "capricorn_restricted_computer_room", {
    #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "computer_room_reached", undefined, undefined, 1, 1, 0, undefined, undefined, undefined, undefined, (0, -1.2, 16));
  level thread mp_sat_ob_capricorn::function_776ea74dd9e92d46("flag_restricted_enter_cooling_room", "capricorn_restricted_computer_room");
  level utility::flag_wait("flag_vo_restricted_area_cooling_room_clear");
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_FORGE_RESTRICTED_AREA");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "capricorn_restricted_computer_room", {
    #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "computer_room_reached", undefined, undefined, 1, 1, 0, undefined, undefined, undefined, undefined, (0, -1.2, 16));
  level thread mp_sat_ob_capricorn::function_776ea74dd9e92d46("flag_restricted_area_quantum_computer_room_opened", "capricorn_restricted_computer_room");
  var_dfbb5db58a63738d = utility::getStruct("restricted_area_quantum_computer_room_interact");

  if(!var_dfbb5db58a63738d) {
    var_dfbb5db58a63738d = {
      #angles: (0, 0, 0), #origin: (-13539, -63389, -20)
    };
  }

  interact = interaction::register_interact(var_dfbb5db58a63738d.origin, 64, &function_7aa304e386ebcb2a, &"jup_ob_objectives/interact_activate");
  interact setCursorHint("HINT_BUTTON");
  level waittill(#"flag_restricted_area_quantum_computer_room_opened", player);
  var_678759dcf4f532b7 = namespace_1f3f9eb1e9681da5::function_ffc96a24d6f74919("player_catchup_restricted_area_computer_start", self, "flag_computer_catchup_complete", 5, "flag_computer_catchup_start");
  Initiator = spawnStruct();
  Initiator.origin = (-13311.5, -63301.1, -55.58);
  options = spawnStruct();
  options.var_bca30a29134c57a6 = "player_regroup_restricted_area_computer_completed";
  options.var_f30dcea9829795ca = 1;
  options.var_227ead15d2892709 = 1;
  options.Initiator = Initiator;
  options.var_2a967179b9d0ed94 = var_678759dcf4f532b7.var_2a967179b9d0ed94;
  options.var_560eecb53e318cbf = 1;
  options.var_2b79828dcc50cbcc = 1;
  options.ignore_cleanup = 1;
  options.triggerradius = 550;
  thread coop::function_ca1c6723a350447f(options);
  utility::flag_wait("player_regroup_restricted_area_computer_completed");
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"lock"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("restricted_door_cooling_to_quantum");
  }
}

function function_cd0e50e30de5342f() {
  activity_instance = self;
  thread namespace_b2ac20120137938a::function_1d318dd57a696070();
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_FORGE_RESTRICTED_AREA_DECRYPT");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "capricorn_restricted_computer", {
    #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "computer_reached", undefined, undefined, 1, 1, 0, undefined, undefined, undefined, undefined, (0, -1.2, 16));
  level thread mp_sat_ob_capricorn::function_776ea74dd9e92d46("flag_restricted_quantum_computer_interact_start", "capricorn_restricted_computer");
  deactivateworldevent("Light_Computer_Room");
  var_dfbb5db58a63738d = utility::getStruct("obj_struct_restricted_area_get_twin_drive");
  interact = interaction::register_interact(var_dfbb5db58a63738d.origin, 64, &function_32c7c95bd3d646bf, &"jup_ob_objectives/interact_activate");
  interact setCursorHint("HINT_BUTTON");
  level waittill(#"flag_restricted_quantum_computer_interact_start", player);
  level utility::flag_set("flag_vo_quantum_computer_interact");
  anim_struct = utility::getStruct("restricted_area_drive_animnode", "targetname");
  level.Capricorn.var_4fd1553993e8839f = spawn("script_model", player gettagorigin("TAG_ACCESSORY_RIGHT"));
  level.Capricorn.var_4fd1553993e8839f setModel(%"electronics_usb_thumb_drive");
  level.Capricorn.var_4fd1553993e8839f linkTo(player, "TAG_ACCESSORY_RIGHT");
  player thread function_d34c35ce5ffa2475();
  anim_struct scene::play([player]);
  thread namespace_ffc2a71e3b519b58::function_ed847a2000673574(var_dfbb5db58a63738d);
}

function function_d34c35ce5ffa2475() {
  self endon(#"death");
  self waittill(#"detach");
  position = utility::getStruct("quantum_computer_thumb_drive_location", "targetname");
  level.Capricorn.var_4fd1553993e8839f unlink();
  level.Capricorn.var_4fd1553993e8839f.origin = position.origin;
  level.Capricorn.var_4fd1553993e8839f.angles = position.angles;
}

function private function_8d270ede5fb92184() {
  level utility::flag_wait("ai_encounter_capricorn_restricted_cooling_room_completed");
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"unlock"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("restricted_door_cooling_to_quantum");
  }

  level utility::flag_set("flag_vo_restricted_area_cooling_room_clear");
}

function private function_7aa304e386ebcb2a(player) {
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"force_open"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("restricted_area_quantum_computer_door");
  }

  utility::flag_set("flag_restricted_area_quantum_computer_room_opened", player);
  thread namespace_ffc2a71e3b519b58::function_e5ef3603af687f1b(self.origin);
  self delete();
}

function private function_32c7c95bd3d646bf(player) {
  utility::flag_set("flag_restricted_quantum_computer_interact_start", player);
  utility::flag_set("flag_restricted_area_twin_drive_acquired_start", player);
  self delete();
}

function private function_4fd3e4f7fd830260() {
  activity_instance = self;
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_FORGE_RESTRICTED_AREA_DEFEND");
  level utility::flag_set("flag_computer_defense_wave_01_start");
  level utility::flag_wait("flag_restricted_computer_wave_01_done");
  [var_671b55344bb0546d, agents] = namespace_76de21d55cf80789::function_e9091e3a4b3537eb(self, "computer_defense_wave_03", "flag_restricted_computer_wave_02_done", 4);

  if(agents) {
    agents function_1e2a65ced6295ba0();
  }

  wait 1;
  function_738bc80c3f55c970("restricted_corridor_ff", "targetname");
  wait 2;
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"force_open"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("restricted_door_cooling_to_quantum");
  }

  level utility::flag_set("flag_computer_defense_wave_02_start");
  level utility::flag_wait("flag_restricted_computer_wave_02_done");
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_FORGE_RESTRICTED_AREA_DECRYPTED");
  utility::flag_set("flag_restricted_computer_encounter_done", level);
  var_dfbb5db58a63738d = utility::getStruct("obj_struct_restricted_area_get_twin_drive");
  interact = interaction::register_interact(var_dfbb5db58a63738d.origin, 64, &function_f665766100acc7a8, &"jup_ob_objectives/interact_activate");
  interact setCursorHint("HINT_BUTTON");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "capricorn_restricted_computer", {
    #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "computer_reached", undefined, undefined, 1, 1, 0, undefined, undefined, undefined, undefined, (0, -1.2, 16));
  level thread mp_sat_ob_capricorn::function_776ea74dd9e92d46("flag_restricted_quantum_computer_interact_completed", "capricorn_restricted_computer");
  level waittill(#"flag_restricted_quantum_computer_interact_completed", player);
  anim_struct = utility::getStruct("restricted_area_drive_out_animnode", "targetname");
  anim_struct scene::play([level.Capricorn.var_4fd1553993e8839f, player]);
  utility::flag_set("flag_restricted_area_twin_drive_acquired");
}

function private function_1e2a65ced6295ba0() {
  agents = self;

  if(isarray(agents)) {
    foreach(agent in agents) {
      agent thread function_c6a9f55a1fb76e83();
    }
  }
}

function private function_c6a9f55a1fb76e83() {
  agent = self;
  agent namespace_e9f211e55bd34cf6::function_90c440460dba0ba2(0);
}

function private function_f665766100acc7a8(player) {
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"force_open"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("restricted_area_quantum_go_to_garage_door");
  }

  utility::flag_set("flag_restricted_quantum_computer_interact_completed", player);
  self delete();
}

function private spawn_dawg(struct) {
  dawg = mp_agent::spawnnewagentaitype("sat_dawg_sm", struct.origin, struct.angles, "team_hundred_ninety");
  owner = utility::spawn_tag_origin(struct.origin, struct.angles);
  owner.team = "team_hundred_ninety";
  var_d519d283a3562852 = {
    #var_dd69126acf83ac6a: 1
  };
  dawg dawg::function_870a7c5b157cdffb(owner, var_d519d283a3562852);
  return dawg;
}

function private function_f48857db43c97773() {
  level.var_657059066d3f1352 = utility::getStruct("sat_cin_cap_395_forge_restricted_area_trailer_drone");
  level.var_657059066d3f1352 scene::init();
}

function private function_df99ee379500245b() {
  activity_instance = self;
  function_f48857db43c97773();
  thread namespace_b2ac20120137938a::function_c0ac404eaba06846();
  namespace_76de21d55cf80789::function_79c1b913ce172ac5(self, "encounter_trigger_restricted_area_01", &function_51d6fb0508c7e40, &namespace_76de21d55cf80789::function_952687d67d74fdef);
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_FORGE_RESTRICTED_AREA_ESCAPE");
  var_44f3b0ba68482d23 = getEnt("restricted_computer_ff", "targetname");

  if(var_44f3b0ba68482d23) {
    thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "capricorn_restricted_computer_forcefield_01", {
      #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "capricorn_forge_security_room_button_done", undefined, undefined, 1, 1, 0, undefined, undefined, undefined, undefined, (0, -1.2, 16));
    level thread mp_sat_ob_capricorn::function_776ea74dd9e92d46("flag_computer_ff_destroyed", "capricorn_restricted_computer_forcefield_01");
    level utility::flag_wait("flag_computer_ff_destroyed");
  }

  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "capricorn_restricted_computer_forcefield_02", {
    #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "capricorn_forge_security_room_button_done", undefined, undefined, 1, 1, 0, undefined, undefined, undefined, undefined, (0, -1.2, 16));
  level thread mp_sat_ob_capricorn::function_776ea74dd9e92d46("flag_garage_ff_destroyed", "capricorn_restricted_computer_forcefield_02");
  level utility::flag_wait("flag_garage_ff_destroyed");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "capricorn_restricted_garage_button", {
    #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "garage_button_reached", undefined, undefined, 1, 1, 0, undefined, undefined, undefined, undefined, (0, -1.2, 16));
  level thread mp_sat_ob_capricorn::function_776ea74dd9e92d46("restricted_area_garage_opened", "capricorn_restricted_garage_button");
  level utility::flag_wait("flag_restricted_enter_garage");
}

function private function_22d704d32b4f13fe() {
  level.var_657059066d3f1352 thread scene::play();
  namespace_76de21d55cf80789::function_79c1b913ce172ac5(self, "encounter_trigger_restricted_area", &function_7bcd87f50b74a606, &namespace_76de21d55cf80789::function_952687d67d74fdef);
  var_6c83143f58b8179a = utility::getStructArray("interact_forge_restricted_area_tunnel_gate_open");
  interact = interaction::register_interact(var_6c83143f58b8179a[0].origin, 64, &function_6a7af03b2d5442ab, &"jup_ob_objectives/interact_activate");
  interact setCursorHint("HINT_BUTTON");
  level waittill(#"hash_3eccdeadad2284d0");
  level utility::flag_set("flag_vo_restricted_area_garage_door");
  function_c1412872e70aa28b("capricorn_restricted_area_garage_button", "accepted");
  thread namespace_ffc2a71e3b519b58::function_fe35739e161d0c5d(var_6c83143f58b8179a[0].origin);
  wait 1;
  thread function_b0b578dd28ae6dfc();
  level utility::flag_set("restricted_area_garage_opened");
}

function private function_6a7af03b2d5442ab(player) {
  level notify(#"hash_3eccdeadad2284d0");
  self delete();
}

function private function_9d59028078fae410() {
  utility::trigger_off("encounter_trigger_restricted_area", "targetname");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "capricorn_restricted_garage_exit", {
    #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "garage_exit_reached", undefined, undefined, 0, 1, 0, 1, undefined, undefined, undefined, (0, -1.2, 16));
  level thread mp_sat_ob_capricorn::function_776ea74dd9e92d46("flag_restricted_activity_completed", "capricorn_restricted_garage_exit");
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_FORGE_RESTRICTED_AREA_SUBWAY");
  thread function_daff594b43172b6f("garage_ambush_turret");
  thread namespace_b2ac20120137938a::function_d8700cb3aac99139();
  namespace_76de21d55cf80789::function_92b671064b0b1ce2("ai_encounter_capricorn_restricted_tunnel", 1, 1, 1, 1);
  namespace_76de21d55cf80789::function_79c1b913ce172ac5(self, "ai_encounter_capricorn_restricted_metro_station", &function_51d6fb0508c7e40, &namespace_76de21d55cf80789::function_952687d67d74fdef, &function_a6f8e50c19b5adaf);
  level utility::flag_wait("flag_restricted_activity_completed");
  level notify(#"hash_a90894fda4feb874");
}

function private function_a11fe96307e873a1() {
  var_a8fbd85d4664059e = getscriptablearray("restricted_area_blast_door_2", #targetname);

  foreach(var_3fc22d707a70f199 in var_a8fbd85d4664059e) {
    var_3fc22d707a70f199 setscriptablepartstate("bunker_door", "closed");
  }
}

function function_b0b578dd28ae6dfc() {
  var_3fc22d707a70f199 = getscriptablearray("restricted_area_blast_door_2", #targetname)[0];
  var_75a7b2314b830461 = getEnt("blast_door_collision_left", "targetname");
  var_dc9e15b53fef0de2 = getEnt("blast_door_collision_right", "targetname");
  var_75a7b2314b830461 linkTo(var_3fc22d707a70f199, "j_bunker_door_left");
  var_dc9e15b53fef0de2 linkTo(var_3fc22d707a70f199, "j_bunker_door_right");
  var_75a7b2314b830461 connectpaths();
  var_dc9e15b53fef0de2 connectpaths();
  var_3fc22d707a70f199 setscriptablepartstate("bunker_door", "opening");
}

function function_c4c2d7c6d471a80a() {
  triggers = getnoentvolumearray("capricorn_restricted_area_open_blast_door_from_checkpoint", #targetname);

  if(triggers[0]) {
    triggers[0] waittill(#"trigger", player);
  }

  function_b0b578dd28ae6dfc();
}

function function_26d4345393086bd3() {
  scriptables = getentitylessscriptablearray("capricorn_jailbreak", "script_noteworthy");

  if(isDefined(scriptables) && scriptables.size > 0) {
    scriptables[0] jailbreak_machine::init(0, 2, 1);
  }
}

function private function_6069874c6149b511() {
  level endon(#"hash_3873487e84716366");
  trigger = getnoentvolumearray("OB_CAPRICORN_WALL_JUMP_HINT", "targetname");

  while(true) {
    trigger[0] waittill(#"trigger", player);
    player utility::callsharedfunc(#"hint", #"add_simple", "hint_wall_jump", &"sat_ob_story_missions_capricorn/ob_capricorn_wall_jump_hint", 10, undefined, undefined, undefined, undefined, 0);
  }
}

function function_eb93ba251e300eaa(var_d281a9c90e59f8de) {
  var_b0ee1408639a4d0e = utility::getStructArray(var_d281a9c90e59f8de, "targetname");

  foreach(var_c00b1d42db587cc9 in var_b0ee1408639a4d0e) {
    var_c00b1d42db587cc9 scene::add_spawn_function(&function_de62ac43fb0a4686, "Types_Actor");
    var_c00b1d42db587cc9 thread scene::play(undefined, "idle");
  }

  level utility::flag_wait("flag_computer_defense_wave_01_start");

  foreach(var_c00b1d42db587cc9 in var_b0ee1408639a4d0e) {
    if(var_c00b1d42db587cc9.script_noteworthy == "1") {
      delay_time = 0;
    }

    if(var_c00b1d42db587cc9.script_noteworthy == "2") {
      delay_time = 4;
    }

    if(var_c00b1d42db587cc9.script_noteworthy == "3") {
      delay_time = 8;
    }

    if(var_c00b1d42db587cc9.script_noteworthy == "4") {
      delay_time = 14;
    }

    var_c00b1d42db587cc9 utility::delaythread(delay_time, &function_1f5c506d73337c32, var_c00b1d42db587cc9.script_noteworthy);
  }
}

function function_de62ac43fb0a4686() {
  level.var_b93d9c6a4bb876fa[level.var_b93d9c6a4bb876fa.size] = self;
  self.var_c3c4d711e69d5ab9 = 1;
  self.ignoreme = 1;
  self.ignoreall = 1;
  self.var_1b42fde5e2f63855 = 1;
  self.var_24954f14e27b448d = 0;
  self.var_2fc3a5fb762afb6e = 1;
  level notify(#"hash_323ddea58a826636", undefined, [self]);
  level utility::flag_wait("flag_computer_defense_wave_01_start");
  utility::function_adae3a467e19ce3("scene_active");
  self.var_c3c4d711e69d5ab9 = 0;
  self.ignoreme = 0;
  self.ignoreall = 0;
  self.var_1b42fde5e2f63855 = undefined;
  self.var_2fc3a5fb762afb6e = 0;
  level notify(#"hash_323ddea58a826636", undefined, [self]);
  self.var_24954f14e27b448d = 1;
  self waittill(#"death");
  function_87c9dc12f3244d2d();
}

function function_87c9dc12f3244d2d() {
  level.var_b93d9c6a4bb876fa = utility::array_removedead_or_dying(level.var_b93d9c6a4bb876fa);

  if(level.var_b93d9c6a4bb876fa.size < 1) {
    level utility::flag_set("flag_restricted_computer_wave_01_done");
  }
}

function function_1f5c506d73337c32(var_e39406897957478d) {
  thread scene::play(undefined, "exit_0" + var_e39406897957478d);
}

function private function_a6f8e50c19b5adaf(requestid, userdata, vehicle) {
  player_team = level.players[0].team;
  vehicle.godmode = 1;
  vehicle setturretscriptcontrolled(1, 1);
  vehicle turret::function_e2d699d813d8eac1((165, 5, 0));
  vehicle turret::function_42ec7ba446a3e025((240, 5, 0));
  vehicle turret::function_9b1f535339c80a4(1);
  vehicle turret::function_40a195262f7f99ab(1, [player_team]);
  vehicle vehicle_turnengineon();
  vehicle_interact::allow_use(vehicle, 0);
}

function function_f623e63eb7c1489d() {
  namespace_e9f211e55bd34cf6::function_7e4765db24e0ee73("on", "restricted_computer_ff", #targetname);
  namespace_e9f211e55bd34cf6::function_7e4765db24e0ee73("off", "restricted_corridor_ff", #targetname);

  if(level.current_activity.type != "OB_CAPRICORN_FORGE_RESTRICTED_AREA_GARAGE_COMPLETED") {
    namespace_e9f211e55bd34cf6::function_7e4765db24e0ee73("on", "restricted_garage_ff", #targetname);
    return;
  }

  mp_sat_ob_capricorn::function_d1e2187515b5099f("restricted_garage_ff");
}

function function_738bc80c3f55c970(var_de1b40e960fbeba0, key = #targetname) {
  var_bc6fa27befd14d8f = getEntArray(var_de1b40e960fbeba0, key);

  foreach(FF in var_bc6fa27befd14d8f) {
    FF namespace_e9f211e55bd34cf6::function_cbc719669d04d96();
  }
}

function private function_c1412872e70aa28b(targetname, state) {
  buttons = getentitylessscriptablearray(targetname, #targetname);
  waitframe();

  foreach(button in buttons) {
    button setscriptablepartstate("base", state);
  }
}