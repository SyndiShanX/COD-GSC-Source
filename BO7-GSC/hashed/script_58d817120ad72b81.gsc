/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_58d817120ad72b81.gsc
**********************************************/

#using script_148f412c569f3293;
#using script_16d8789bae43669e;
#using script_1f0925d68f1e342a;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using script_2ac9beb1e2a3768f;
#using script_35713297c4efa490;
#using script_3c8ea7f78632414c;
#using script_49e4a4c208f44b76;
#using script_58834a19d37de080;
#using script_58d267a29a6a1d3f;
#using script_636bd827a012af12;
#using script_6cb474d53fa1382c;
#using script_b15152321286ea3;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\damage_effects;
#using scripts\common\puzzles\connection_puzzle;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\visibility_mode;
#using scripts\mp\coop;
#using scripts\mp\damagefeedback;
#using scripts\mp\maps\mp_sat_ob_capricorn\mp_sat_ob_capricorn;
#using scripts\mp\maps\mp_sat_ob_capricorn\mp_sat_ob_capricorn_audio;
#using scripts\mp\supers;

#namespace namespace_366e7527ed49778;

function private autoexec __init__system__() {
  system::register(#"hash_bd2dc38279efb8a9", #"activity_common", &function_1e7f6850227284c4, undefined);
}

function private function_1e7f6850227284c4() {
  namespace_2f69c693611de606::function_a27e17544ac7654a("CAPRICORN_FORGE", "OB_CAPRICORN_FORGE", [{
    #result: undefined, #var_de54801bc657ab2c: &function_43fa818b9114dcd4
  }, {
    #result: undefined, #var_de54801bc657ab2c: &function_1213856f9b639e35
  }]);
  namespace_2f69c693611de606::function_a27e17544ac7654a("CAPRICORN_FORGE", "OB_CAPRICORN_FORGE_01", [{
    #result: undefined, #var_de54801bc657ab2c: &function_c53e85e24d9fa95b
  }, {
    #result: undefined, #var_de54801bc657ab2c: &function_6d3f60d3486aad57
  }, {
    #result: &function_227b576a77bba81e, #var_de54801bc657ab2c: &function_a8863010c50e2c62
  }]);
  namespace_2f69c693611de606::function_a27e17544ac7654a("CAPRICORN_FORGE", "OB_CAPRICORN_FORGE_02", [{
    #result: undefined, #var_de54801bc657ab2c: &function_d27e99530e486ded
  }]);
  namespace_2f69c693611de606::function_a27e17544ac7654a("CAPRICORN_FORGE", "OB_CAPRICORN_FORGE_RETURN_TO_ELEVATOR", [{
    #result: undefined, #var_de54801bc657ab2c: &function_dc072b67f948fc47
  }]);
  namespace_2f69c693611de606::function_13cff85d193f6c27("CAPRICORN_FORGE", &function_4ac31767ba64e331);
  namespace_2f69c693611de606::function_159af14427677b6c("CAPRICORN_FORGE", &function_814ddcdf12398796);
  namespace_2f69c693611de606::function_2f991abf23ddce4c("CAPRICORN_FORGE", &function_2362b396512f6585);
}

function private function_4ac31767ba64e331() {
  mp_sat_ob_capricorn::function_b235c904b2fb0fc2("forge");
  namespace_209473d0cb90a056::function_fa06320bbab31238();
  level.request_ids = undefined;
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"lock"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("forge_door_turret_to_elevator_passage");
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"lock"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("forge_door_turret_to_showroom");
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"lock"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("forge_computer_room_door");
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"unlock"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("forge_door_server_to_showroom");
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"unlock"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("forge_door_turret_to_server");
  }

  thread ob_story_mission_utils::function_74568e1a469e1eba("p1_activity_forge_weapons", "forge_staged_gear_clean_up", 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("p1_activity_forge_equipment", "forge_staged_gear_clean_up", 1);
  thread ob_story_mission_utils::function_fa27c4afc0f886da("p1_activity_forge_item", "forge_staged_gear_clean_up", 1);
  thread namespace_76de21d55cf80789::function_79c1b913ce172ac5(self, "forge_encounter_trigger", &function_b37b0a952c8737f1, &namespace_76de21d55cf80789::function_952687d67d74fdef, undefined, 1);
  thread ob_story_mission_utils::function_e6799e9a19df2365("capricorn_forge_caches");

  if(level.current_activity.type != "OB_CAPRICORN_FORGE") {
    var_ddf418d05908b2d6 = utility::getStruct("forge_black_hat_ability_case", "targetname");
    thread namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_ddf418d05908b2d6.origin, "super_vision_pulse", "super_survival_life_drain", #"default");
  }

  utility::trigger_off("forge_turret_intro_trigger", #targetname);

  if(level.current_activity.type == "OB_CAPRICORN_FORGE_02" || level.current_activity.type == "OB_CAPRICORN_FORGE_RETURN_TO_ELEVATOR") {
    utility::trigger_off("forge_encounter_showroom", #script_noteworthy);
    utility::trigger_off("forge_encounter_turret", #script_noteworthy);
    utility::trigger_off("ai_encounter_capricorn_forge_office", #script_noteworthy);
  }

  function_c218cc52129d19aa();
  level thread function_f623e63eb7c1489d();
  level thread function_b9a5374454ab942f();
  thread mp_sat_ob_capricorn::function_3a920e7f3abe6dd5("forge_encounter_showroom");
}

function private function_b37b0a952c8737f1(activity_instance, encounter_name, player) {
  utility::flag_set(encounter_name + "_triggered");
}

function private function_814ddcdf12398796() {
  if(isDefined(level.Capricorn.var_e86ebbbb4a2df1)) {
    if(isDefined(level.Capricorn.var_e86ebbbb4a2df1.shield)) {
      function_ae4609cd0af4a60b(level.Capricorn.var_e86ebbbb4a2df1.shield);
    }

    level.Capricorn.var_e86ebbbb4a2df1 delete();
    level.Capricorn.var_e86ebbbb4a2df1 = undefined;
  }

  level utility::flag_set("forge_staged_gear_clean_up");
  removeallcorpses();
}

function private function_2362b396512f6585(player) {
  var_6d9e33497af2058c = utility::getStruct("forge_loadout_recovery_struct", "targetname");

  if(var_6d9e33497af2058c && !player.var_7ebdddc7b9777336) {
    payload = [#"teamselect", player getentitynumber()];
    player.var_7ebdddc7b9777336 = spawnscriptable("ob_gemini_oneclient_loot_crate", var_6d9e33497af2058c.origin, var_6d9e33497af2058c.angles, undefined, payload);
  }
}

function function_fb233985d1018fd7() {}

function private function_43fa818b9114dcd4() {
  thread namespace_b2ac20120137938a::function_b7b1f84516c76aba();
  level.var_5b5e33f91adb40b0 = [];
  thread function_87bb8dbaf8307267("forge_arena_bot");

  if(!level.is_squad_size_small) {
    thread function_87bb8dbaf8307267("forge_arena_bot_large");
  } else {
    thread function_87bb8dbaf8307267("forge_arena_bot_small");
  }

  foreach(player in level.players) {
    player childthread function_5715a06d17724160();
  }

  thread function_a094dce6fab5504();
  thread function_a75d87418ecd3ffd();
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_FORGE_INFILTRATE");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "capricorn_forge_infil", {
    #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "infiltrate_waypoint_reached", "player_infiltrate_waypoint_reached", undefined, 1, 1, 0, undefined, undefined, undefined, undefined, (0, -1.2, 16));
  level waittill(#"hash_37510add28745df1");
}

function private function_5715a06d17724160() {
  level endon(#"infiltrate_waypoint_reached");
  level endon(#"hash_37510add28745df1");
  self waittill(#"player_infiltrate_waypoint_reached");
  level thread mp_sat_ob_capricorn::cancel_waypoint_objective_handler("capricorn_forge_infil");
  level notify(#"hash_37510add28745df1");
}

function private function_a094dce6fab5504() {
  level utility::flag_wait("flag_forge_combat_roll_hint");

  foreach(player in level.players) {
    player utility::callsharedfunc(#"hint", #"add_simple", "hint_active_roll", &"sat_ob_story_missions_capricorn/ob_capricorn_active_roll_hint", 10);
  }

  thread namespace_b2ac20120137938a::function_65f98bae67c258f8(gettime());
}

function private function_1213856f9b639e35() {
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_FORGE_ELIMINATE_ENCOUNTER");
  thread namespace_ffc2a71e3b519b58::function_651013b66eeaa979();
  thread namespace_b2ac20120137938a::function_a0e90de16ea81efb();
  level utility::flag_wait("flag_forge_arena_bot_done");
  thread namespace_76de21d55cf80789::function_e9091e3a4b3537eb(self, "encounter_forge_infiltrate_room", "forge_infiltrate_encounter_completed", 4);
  level utility::flag_set("flag_vo_forge_infiltrate_reinforcements");
  level utility::flag_wait_all("forge_infiltrate_encounter_completed", "encounter_forge_arena_ambient_completed");
  var_ddf418d05908b2d6 = utility::getStruct("forge_black_hat_ability_case", "targetname");
  thread namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_ddf418d05908b2d6.origin, "super_vision_pulse", "super_survival_life_drain", #"default");
}

function private function_c53e85e24d9fa95b() {
  level notify(#"hash_942bc6ae535ab0c4");
  thread namespace_b2ac20120137938a::function_9b983e53f389b1d2();
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_FORGE_ELEVATOR_RESTRICTED_AREA");
  var_fd695709e6cd1695 = utility::getStruct("interact_forge_infiltrate").origin;
  function_7e932e688a9b94f9(var_fd695709e6cd1695, self, "flag_elevator_first_interact", "capricorn_forge_elevator");
  function_c1412872e70aa28b("capricorn_forge_elevator_button_outside", "declined");
  thread ob_story_mission_utils::function_273dfd9583646854("forge_trail_vtol_turret", undefined, undefined, undefined, 140, 180, 0, 120, 60, undefined, 1);
  namespace_ffc2a71e3b519b58::function_4c1fa399f9b361f3(var_fd695709e6cd1695 - (35, 0, 0));
  level utility::flag_wait("flag_elevator_lockdown_vo_finished");
}

function private function_6e7c8fc6cbfb021() {
  utility::flag_set("flag_1st_computer_completed");
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"unlock"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("forge_door_turret_to_elevator_passage");
  }

  thread namespace_ffc2a71e3b519b58::function_2ddf9442133d01ae((-6883, -24890, 752));
  level utility::flag_set("flag_vo_forge_elevator_reinforcement");
}

function function_92cf7c3ba277b46f() {}

function private function_6d3f60d3486aad57() {
  thread forge_encounter_arena_respawn();
  wait 0.1;
  function_6e7c8fc6cbfb021();
  childthread function_a66c3f5775406209();
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_FORGE_SECURITY_ROOM");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "capricorn_forge_turret_forcefield", {
    #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "capricorn_forge_security_room_button_done", undefined, undefined, 1, 1, 0, undefined, undefined, undefined, undefined, (0, -1.2, 16));
  level thread mp_sat_ob_capricorn::function_776ea74dd9e92d46("flag_forge_center_ff_destroyed", "capricorn_forge_turret_forcefield");
  utility::flag_wait("flag_forge_center_ff_destroyed");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "capricorn_forge_security_room_button", {
    #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "capricorn_forge_security_room_button_done", undefined, undefined, 1, 1, 0, undefined, undefined, undefined, undefined, (0, -1.2, 16));
  level thread mp_sat_ob_capricorn::function_776ea74dd9e92d46("forge_encounter_showroom_triggered", "capricorn_forge_security_room_button");
  utility::flag_wait("forge_encounter_showroom_triggered");
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_FORGE_CLEAR_SHOWROOM");
  utility::flag_wait("forge_encounter_showroom_completed");
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_FORGE_SECURITY_ROOM");
  var_dfbb5db58a63738d = utility::getStruct("forge_computer_room_interact");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "capricorn_forge_security_room_button", {
    #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "capricorn_forge_security_room_button_done", undefined, undefined, 0, 1, 0, undefined, undefined, undefined, undefined, (0, -1.2, 16));
  level thread mp_sat_ob_capricorn::function_776ea74dd9e92d46("flag_forge_computer_room_unlocked", "capricorn_forge_security_room_button");
  interact = interaction::register_interact(var_dfbb5db58a63738d.origin, 64, &function_36878d5b0205f128, &"jup_ob_objectives/interact_activate");
  interact setCursorHint("HINT_BUTTON");
  level waittill(#"flag_forge_computer_room_unlocked", player);
  var_678759dcf4f532b7 = namespace_1f3f9eb1e9681da5::function_ffc96a24d6f74919("player_catchup_computer_03", self, "flag_computer_catchup_complete", 5, "flag_computer_catchup_begin");
  Initiator = spawnStruct();
  Initiator.origin = (-5828.99, -22861.6, 694.48);
  options = spawnStruct();
  options.var_bca30a29134c57a6 = "player_regroup_forge_computer_room_completed";
  options.var_f30dcea9829795ca = 1;
  options.var_227ead15d2892709 = 1;
  options.Initiator = Initiator;
  options.triggerradius = 400;
  options.var_2a967179b9d0ed94 = var_678759dcf4f532b7.var_2a967179b9d0ed94;
  options.var_560eecb53e318cbf = 1;
  options.var_2b79828dcc50cbcc = 1;
  options.ignore_cleanup = 1;
  thread coop::function_ca1c6723a350447f(options);
  level utility::flag_wait("player_regroup_forge_computer_room_completed");
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"lock"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("forge_door_turret_to_elevator_passage");
  }
}

function private forge_encounter_arena_respawn() {
  function_2877d4215097153c("forge_encounter_arena_respawn", self);
}

function private function_a75d87418ecd3ffd() {
  level endon(#"flag_forge_computer_room_unlocked");
  level waittill(#"hash_118798b0f3f8cad");

  foreach(player in level.players) {
    super = player supers_mp::getcurrentsuperref(#"tactical");

    if(super == "super_black_hat") {
      player utility::callsharedfunc(#"hint", #"add_simple", "hint_black_hat", &"sat_ob_story_missions_capricorn/black_hat_hint", 10);
    }
  }
}

function private function_a66c3f5775406209() {
  level utility::flag_wait("flag_forge_plasma_field_1_vo_done");

  foreach(player in level.players) {
    player utility::callsharedfunc(#"hint", #"add_simple", "hint_plasma_field", &"sat_ob_story_missions_capricorn/plasma_field_hint", 10);
  }
}

function private function_36878d5b0205f128(player) {
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"unlock"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("forge_computer_room_door");
  }

  utility::flag_set("flag_forge_computer_room_unlocked", player);
  thread namespace_ffc2a71e3b519b58::function_e5ef3603af687f1b(self.origin);
  self delete();
}

function private function_a8863010c50e2c62() {
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_FORGE_COMPUTER_3");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "capricorn_forge_security_room_computer", {
    #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "capricorn_forge_security_room_computer_done", undefined, undefined, 1, 1, 0, undefined, undefined, undefined, undefined, (0, -1.2, 16));
  level thread mp_sat_ob_capricorn::function_776ea74dd9e92d46("flag_3rd_computer_completed", "capricorn_forge_security_room_computer");
  function_e60d5d7fc36723d8("interact_forge_disable_security_3rd_computer", "capricorn_1", "computer_3");
  level waittill(#"hash_3293189006eb45ee", var_f1c8ab1459fb7566);
  level notify(#"hash_e9d8f99b4699a0e2");
}

function private function_227b576a77bba81e() {
  level utility::flag_set("flag_3rd_computer_completed");
  thread ob_story_mission_utils::function_958a0d193f39ddaa("p1_activity_forge_equipment_turret_fight", undefined, 1);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"unlock"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("forge_door_turret_to_showroom");
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"force_open"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("forge_computer_room_door");
  }

  var_d7e516ded3a868a0 = getscriptablearray("forge_lockdown_security_lights", #targetname);

  foreach(light in var_d7e516ded3a868a0) {
    light setscriptablepartstate("base", "alert_off");
  }
}

function function_ad3e23838639fa8() {}

function private function_9c9cfeb53c7bd46(struct) {
  player = self;
  player ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_capricorn_turret", struct);
  player ob_story_mission_utils::function_8461cd72518a3a5b();
  player ob_story_mission_utils::function_c3ec2281422ef667();
}

function private function_73b87cfe02a19e1e(struct) {
  struct.health = 99999999;
  struct.maxhealth = struct.health;

  foreach(player in level.players) {
    player thread function_9c9cfeb53c7bd46(struct);
  }

  if(!isDefined(struct.shield)) {
    shield = spawnscriptable("capricorn_turret_shield", struct.origin);
    struct.shield = shield;
  }

  struct.shield setscriptablepartstate("shield_base", "shield_activate");
}

function private function_20736b27337d3559(struct) {
  if(struct.shield) {
    struct.shield utility::delaycall(1.25, &freescriptable);
  }

  foreach(player in level.players) {
    player thread ob_story_mission_utils::function_5a707116af438c92();
  }
}

function private function_d27e99530e486ded() {
  function_c1412872e70aa28b("capricorn_forge_elevator_button_outside", "unlocked");
  thread namespace_b2ac20120137938a::function_28b4b60636d0796f();
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "capricorn_forge_elevator", {
    #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "capricorn_forge_security_room_computer_done", undefined, undefined, 1, 1, 0, undefined, undefined, undefined, undefined, (0, -1.2, 16));
  level thread mp_sat_ob_capricorn::function_776ea74dd9e92d46("forge_turret_fight_start", "capricorn_forge_elevator");
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_FORGE_REACH_ELEVATOR");

  foreach(player in level.players) {
    player thread ob_story_mission_utils::function_6d307def1435e5d5();
  }

  utility::trigger_on("forge_turret_intro_trigger", #targetname);
  level waittill(#"hash_761065435d147052");
  level utility::flag_set("forge_turret_fight_start");
  var_7a98b1af2eb0e4c1 = getEnt("capricorne_forge_turret_collision", "targetname");
  var_7a98b1af2eb0e4c1 show();
  var_80fe6836dbfe4af8 = utility::getStruct("forge_turret_placement", "targetname");
  utility::delaythread(1.25, &function_73b87cfe02a19e1e, var_80fe6836dbfe4af8);
  scene_struct = utility::getStruct("sat_cin_cap_310_forge_turret_intro");
  var_4f0d4fdefccd7327 = getEntArray("scene_prop_forge_turret_intro", #targetname);
  playrumblelooponposition("damage_light", scene_struct.origin);
  scene_struct scene::play(var_4f0d4fdefccd7327);
  stopallrumbles();
  function_20736b27337d3559(var_80fe6836dbfe4af8);
  level.Capricorn.var_e86ebbbb4a2df1 = function_a6312b3128e81e5();
  thread function_bc832bac939dba19(level.Capricorn.var_e86ebbbb4a2df1);
  thread function_9ca0ce7e2d3b5f68(level.Capricorn.var_e86ebbbb4a2df1);
  function_878f0bf802157014(level.Capricorn.var_e86ebbbb4a2df1);
  level thread namespace_7f4016b1e5df5533::function_297c978f34e89546();
  var_79baeba341c6ec7b = getEntArray("moving_platform", #script_noteworthy)[0];

  foreach(wall in var_79baeba341c6ec7b.var_bef131da06a9a52e) {
    wall thread function_f920f2f7ddd9a73e();
  }

  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_FORGE_DESTROY_TURRET");
  level.Capricorn.var_e86ebbbb4a2df1 setturretholdstill(0);
  level.Capricorn.var_e86ebbbb4a2df1.var_3922fa1938b417b9 = 1;
  utility::flag_wait("flag_forge_turret_destroyed");

  foreach(player in level.players) {
    player thread ob_story_mission_utils::function_2e1c3a1a4f92857d();
  }
}

function private function_f920f2f7ddd9a73e() {
  level endon(#"game_ended");
  level endon(#"hash_443513caab904fae");
  soundlength = lookupsoundlength("emt_forge_turret_wall_lp") / 1000;

  while(true) {
    self playsoundonmovingent("emt_forge_turret_wall_lp");
    wait soundlength;
  }
}

function private function_dc072b67f948fc47() {
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"unlock"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("forge_door_turret_to_elevator_passage");
  }

  thread namespace_b2ac20120137938a::function_743fe0fa381b8be4();
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_FORGE_REACH_ELEVATOR");
  function_7e932e688a9b94f9(utility::getStruct("interact_forge_infiltrate").origin, self, "flag_elevator_second_interact", "capricorn_forge_elevator");
  function_c1412872e70aa28b("capricorn_forge_elevator_button_outside", "accepted");
  var_ae6ffb7208c71 = utility::getStructArray("interact_forge_infiltrate", "targetname");

  if(isDefined(var_ae6ffb7208c71) && var_ae6ffb7208c71.size > 0) {
    namespace_ffc2a71e3b519b58::function_fe35739e161d0c5d(var_ae6ffb7208c71[0].origin - (30, 0, 0));
  }

  var_1dd3f00ffc17d4e9 = getscriptablearray("forge_arena_lift_door", "targetname");

  if(isDefined(var_1dd3f00ffc17d4e9) && var_1dd3f00ffc17d4e9.size > 0) {
    namespace_ffc2a71e3b519b58::function_4537eb28a10b8825(var_1dd3f00ffc17d4e9[0].origin);
  }

  level utility::flag_set("forge_elevator_vo_going_down");
  wait 3;
  playrumbleonposition("capricorn_world_light", var_ae6ffb7208c71[0].origin);
  var_b0ed8d2768688eae = getscriptablearray("forge_arena_lift_door", #targetname);
  var_a7165335e6116f30 = getEnt("forge_elevator_door_down", "targetname");
  var_f4ad079a3e073cc8 = getEnt("forge_elevator_door_top", "targetname");
  var_a7165335e6116f30 linkTo(var_b0ed8d2768688eae[0], "j_door_02");
  var_f4ad079a3e073cc8 linkTo(var_b0ed8d2768688eae[0], "j_door_01");
  var_a7165335e6116f30 connectpaths();
  var_f4ad079a3e073cc8 connectpaths();
  level thread utility::flag_set_delayed("forge_ambush_2_start", 0.5);

  foreach(door in var_b0ed8d2768688eae) {
    door setscriptablepartstate("main", "open");
  }

  thread namespace_76de21d55cf80789::function_e9091e3a4b3537eb(self, "forge_encounter_elevator", "forge_elevator_encounter_completed", 4);
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_FORGE_USE_ELEVATOR");
  level utility::flag_wait("forge_elevator_encounter_completed");
  var_4c8bacf08ce6799a = getscriptablearray("restricted_area_elevator_door", #targetname);

  foreach(player in level.players) {
    player setadditionalstreamposuntilcleared(var_4c8bacf08ce6799a[0].origin);
  }

  var_dfbb5db58a63738d = utility::getStruct("interact_forge_elevator");
  interact = interaction::register_interact(var_dfbb5db58a63738d.origin, 64, &function_319b660aad98ed4e, &"jup_ob_objectives/interact_activate");
  interact setCursorHint("HINT_BUTTON");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "capricorn_forge_elevator_inside", {
    #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "capricorn_forge_elevator_inside_done", undefined, undefined, 1, 1, 0, undefined, undefined, undefined, undefined, (0, -1.2, 16));
  level thread mp_sat_ob_capricorn::function_776ea74dd9e92d46("flag_forge_elevator_interact_done", "capricorn_forge_elevator_inside");
  level waittill(#"flag_forge_elevator_interact_done", player);
  thread namespace_ffc2a71e3b519b58::function_fe35739e161d0c5d((-6555, -25518, 740));
  Initiator = spawnStruct();
  Initiator.origin = (-6623.75, -25520.6, 690);
  options = spawnStruct();
  options.var_cf3cd026b466658c = "player_regroup_forge_elevator_completed";
  options.Initiator = Initiator;
  options.var_f30dcea9829795ca = 1;
  options.var_227ead15d2892709 = 1;
  options.var_560eecb53e318cbf = 1;
  options.triggerradius = 400;
  thread coop::function_164d95b45992525(options);
  level utility::flag_wait("player_regroup_forge_elevator_completed");

  foreach(player in level.players) {
    level thread game_utility::fadetoblackforplayer(player, 1, 1);
  }

  wait 1;
}

function private function_7ecf430fe977196b(activity_instance, var_14d8832d368edd7c, var_4e1c68599e0a265e, countdown_time = 5) {
  var_30be74fbdfe5bbae = utility::getStruct(var_14d8832d368edd7c, "targetname");
  var_2a967179b9d0ed94 = var_30be74fbdfe5bbae utility::get_linked_structs();
  var_678759dcf4f532b7 = {
    #var_30be74fbdfe5bbae: var_30be74fbdfe5bbae, #var_2a967179b9d0ed94: var_2a967179b9d0ed94, #var_7912a25e470ce933: countdown_time, #countdown_time: countdown_time, #var_4e1c68599e0a265e: var_4e1c68599e0a265e, #activity_instance: activity_instance, #id: var_14d8832d368edd7c
  };
  return var_678759dcf4f532b7;
}

function private function_e60d5d7fc36723d8(struct_targetname, puzzle_layout, var_490060d47d9e122a) {
  var_dfbb5db58a63738d = utility::getStruct(struct_targetname);
  function_f6fcff145d209ffa(puzzle_layout, var_490060d47d9e122a);
  var_dfbb5db58a63738d.interact = interaction::register_interact(var_dfbb5db58a63738d.origin, 64, &function_3c166d76f9c020be, &"jup_ob_objectives/interact_activate");
  var_dfbb5db58a63738d.interact setCursorHint("HINT_BUTTON");
  var_dfbb5db58a63738d.interact thread ob_story_mission_utils::function_e89ed2a08ce38bbf(struct_targetname, level.var_9cfbdfc2d57e1de8);
  var_dfbb5db58a63738d.interact.var_490060d47d9e122a = var_490060d47d9e122a;
}

function function_f6fcff145d209ffa(puzzle_layout, var_490060d47d9e122a) {
  asset = hashcat(%"scriptedwidget:", "scripted_widget_connection_puzzle_3side_4player_sat_default");
  thread connection_puzzle::function_63faa73f96ef8b00(asset, puzzle_layout, var_490060d47d9e122a, undefined, "scripted_widget_connection_puzzle_3side_4player_sat_default_spectator");
  level.var_9cfbdfc2d57e1de8 = asset;
  thread function_2e122204a2a9f941();
}

function private function_2e122204a2a9f941() {
  level endon(#"death");

  while(true) {
    level waittill(#"ConnectionPuzzleCompleted", data);

    foreach(player in data.players) {
      player notify(#"ConnectionPuzzleCompleted");
    }
  }
}

function private function_3c166d76f9c020be(var_f1c8ab1459fb7566) {
  if(!val::get("allow_connection_puzzle")) {
    return;
  }

  self makeunusable();
  level utility::flag_set("flag_vo_hacking_started");
  level notify(#"hash_c8324d4e9dbcc209");
  var_f1c8ab1459fb7566 thread namespace_e9f211e55bd34cf6::function_7b150d2dee852092("capricorn_puzzle_interact_scene");

  if(var_f1c8ab1459fb7566 connection_puzzle::open(level.var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a)) {
    [var_190f59357d8260f7] = getscriptablearray("forge_puzzle_console", "targetname");
    var_190f59357d8260f7 setscriptablepartstate(#"base", #"rtt3");

    foreach(spectator in level.players) {
      if(spectator != var_f1c8ab1459fb7566) {
        spectator thread connection_puzzle::open(level.var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a, 1);
      }
    }

    finished = var_f1c8ab1459fb7566 utility::waittill_any_return("ConnectionPuzzleClosed", "ConnectionPuzzleCompleted", "death_or_disconnect");

    if(var_f1c8ab1459fb7566) {
      var_f1c8ab1459fb7566 namespace_e9f211e55bd34cf6::function_d68eec31414afe2e("capricorn_puzzle_interact_scene");
    }

    if(finished == "ConnectionPuzzleCompleted" || connection_puzzle::function_f0d5c9bf7a35bc2a(level.var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a)) {
      var_190f59357d8260f7 setscriptablepartstate(#"base", #"circuit_operational");

      foreach(player in level.players) {
        if(player == var_f1c8ab1459fb7566) {
          player connection_puzzle::close();
          continue;
        }

        player connection_puzzle::function_73502b96c5f19f68(level.var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a);
      }

      level notify(#"hash_3293189006eb45ee", var_f1c8ab1459fb7566);
      level.activity_instance ob_story_mission_utils::function_356faab252b1720a(self.objective);
      self delete();
    } else {
      waitframe();

      if(var_190f59357d8260f7) {
        var_190f59357d8260f7 setscriptablepartstate(#"base", #"circuit_interrupted");
      }

      self makeusable();
      interaction::function_af52852574b123e1(&"jup_ob_objectives/interact_activate");
    }

    return;
  }

  if(var_f1c8ab1459fb7566) {
    var_f1c8ab1459fb7566 namespace_e9f211e55bd34cf6::function_d68eec31414afe2e("capricorn_puzzle_interact_scene");
  }

  waitframe();
  var_190f59357d8260f7 setscriptablepartstate(#"base", #"circuit_interrupted");
  self makeusable();
  interaction::function_af52852574b123e1(&"jup_ob_objectives/interact_activate");
}

function private function_319b660aad98ed4e(player) {
  function_c1412872e70aa28b("capricorn_forge_elevator_button_inside", "accepted");
  level utility::flag_set("flag_forge_elevator_interact_done", player);
  self delete();
}

function private function_c218cc52129d19aa() {
  var_c7a4ff351973e944 = ["OB_CAPRICORN_INTRO", "OB_CAPRICORN_BOAT", "OB_CAPRICORN_HIJACK", "OB_CAPRICORN_HIJACK_VIP", "OB_CAPRICORN_HIJACK_BOSS", "OB_CAPRICORN_HIJACK_THROTTLE"];

  foreach(activity in var_c7a4ff351973e944) {
    if(level.activities.types[activity] && level.activities.types[activity].commonfunctions[9]) {
      [[level.activities.types[activity].commonfunctions[9]]]();
    }
  }
}

function private function_2877d4215097153c(var_bd3dc139b2001bb2, activity_instance, var_326f69fc7c3bcb6e = undefined) {
  var_7170800274c8fdfa = activity_instance namespace_76de21d55cf80789::function_dd54dae45031dade(var_bd3dc139b2001bb2, 1, 1, 2, 1);

  foreach(var_671b55344bb0546d in var_7170800274c8fdfa) {
    namespace_76de21d55cf80789::function_202051e510314502(var_671b55344bb0546d, &function_10ce9a6dcccdd4a0, activity_instance);

    if(isDefined(var_326f69fc7c3bcb6e)) {
      ai_spawn_director::function_a49c35b72d6b6fea(var_671b55344bb0546d, var_326f69fc7c3bcb6e);
    }
  }
}

function private function_10ce9a6dcccdd4a0(request_id, activity_instance) {
  activity_instance namespace_76de21d55cf80789::function_43917fc6522a277(request_id);
}

function private function_a6312b3128e81e5() {
  var_80fe6836dbfe4af8 = utility::getStruct("forge_turret_placement", "targetname");
  turret = spawnturret("misc_turret", var_80fe6836dbfe4af8.origin, "sat_turret_capricorn_forge", 1, 0, 0);
  turret setModel("sat_machinery_turret_capricorn_01");
  turret setturretteam("team_hundred_ninety");
  turret setmode("sentry");
  turret maketurretinoperable();
  turret turretfireenable();
  turret laseron();
  turret shootturret();
  turret.empapplycallback = &function_d3922a351f4e4081;
  turret.var_7f36f7ec71efe8b1 = 1;
  turret.var_3922fa1938b417b9 = 0;
  var_cfe0f5bcb6672c23 = level.players.size;
  turret.maxhealth = 4200 * var_cfe0f5bcb6672c23;
  turret.health = turret.maxhealth;
  turret.var_d165d33ad4f00e17 = turret.maxhealth;
  turret.var_cce7c67ea2da8902 = turret.var_d165d33ad4f00e17;

  foreach(player in level.players) {
    player thread function_9c9cfeb53c7bd46(turret);
  }

  level.Capricorn.var_4ebc9132080845b1 = 1;
  level.Capricorn.var_2f405353fa2d2b5b = 0.15;
  waitframe();
  turret.team = "team_hundred_ninety";
  visibility_mode::function_3afc3bc470c80e61(turret, turret.team);
  level notify(#"hash_323ddea58a826636", turret.team, [turret]);

  if(level.current_activity.type != "OB_CAPRICORN_FORGE_02") {
    turret utility::delaycall(2, &setturretholdstill, 1);
  }

  function_d8c9753ac1e7773b(turret);
  turret utility::callsharedfunc(#"gametype", #"hash_cbc683d4d23144e5", "ob_capricorn_forge_turret");
  utility::registersharedfunc("ob_capricorn_forge_turret", #"hack", &function_9722fb2aa5869114);
  return turret;
}

function private function_878f0bf802157014(turret) {
  if(!isDefined(turret.shield)) {
    shield = spawnscriptable("capricorn_turret_shield", turret.origin);
    turret.shield = shield;
  }

  foreach(player in level.players) {
    player ob_story_mission_utils::function_c3ec2281422ef667();
  }

  turret.shield setscriptablepartstate("shield_base", "shield_activate");
  function_d8c9753ac1e7773b(turret);
  thread function_2fc754f6ca2e1923(turret);
  level utility::flag_set("flag_vo_forge_turret_shield_up");
  turret.var_285f4eb2833701b3 = 1;
}

function private function_ae4609cd0af4a60b(turret) {
  turret.shield setscriptablepartstate("shield_base", "shield_deactivate");

  foreach(player in level.players) {
    player ob_story_mission_utils::function_8461cd72518a3a5b();
  }

  function_7a0a7133d1dd4f8c(turret);
  turret notify(#"hash_9053d0f833e0330c");
  level utility::flag_set("flag_vo_forge_turret_shield_down");
  turret.var_285f4eb2833701b3 = 0;
}

function private function_9ca0ce7e2d3b5f68(turret) {
  level endon(#"game_ended");
  turret endon(#"delete");
  var_75c29438c0eea557 = 0;
  var_6f5a1e62137289fc = [0.6, 0.3];
  var_aa5f9f1f01fab7ef = 0;
  var_61310252834641b4 = [0.75, 0.5, 0.25];
  var_e468bc5a04ba0028 = [1, 1.25, 1.5, 2];

  while(true) {
    turret waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath);

    if(damage_effects::function_ae27c589e09c3181(meansofdeath)) {
      var_2dd7091c1eac446d = 3 * var_e468bc5a04ba0028[level.players.size - 1];
      var_9b768947bacb1bf4 = int(damage * var_2dd7091c1eac446d);
      turret.health -= var_9b768947bacb1bf4;
    }

    turret.var_cce7c67ea2da8902 = turret.health;
    is_dead = turret.health <= 0;
    function_11ed6b0fa420b128(attacker, turret, is_dead);
    var_b5c2fe7aa3f65b1b = turret.health / turret.maxhealth;

    foreach(player in level.players) {
      player ob_story_mission_utils::function_e231206f1628d4c6(1);
    }

    if(var_b5c2fe7aa3f65b1b <= var_6f5a1e62137289fc[var_75c29438c0eea557]) {
      var_75c29438c0eea557++;
      thread function_a78f47162649441d(var_75c29438c0eea557);
    }

    if(var_b5c2fe7aa3f65b1b <= var_61310252834641b4[var_aa5f9f1f01fab7ef]) {
      var_aa5f9f1f01fab7ef++;
      turret setscriptablepartstate("damage_state", "damage_state_" + var_aa5f9f1f01fab7ef);
      turret playRumbleOnEntity("damage_med");

      iprintlnbold("<dev string:x24>" + var_aa5f9f1f01fab7ef + "<dev string:x32>");
    }

    if(is_dead) {
      thread function_13619740100486b(turret);
      turret playRumbleOnEntity("damage_heavy");
      visibility_mode::function_4e6c654251b854e0(turret);
      break;
    }
  }
}

function private function_a78f47162649441d(var_808a60d17e9a9723) {
  function_878f0bf802157014(level.Capricorn.var_e86ebbbb4a2df1);
  scene_struct = utility::getStruct("sat_scene_cin_forge_turret_flyover_vtol");
  scene_struct thread scene::play();
  level waittill(#"305_drop_bot");
  var_e4a8080d8d9d0c6b = "forge_encounter_turret_wave_0" + var_808a60d17e9a9723;
  [id, bots] = namespace_76de21d55cf80789::function_e9091e3a4b3537eb(self, var_e4a8080d8d9d0c6b, var_e4a8080d8d9d0c6b + "_completed", 4);

  foreach(bot in bots) {
    bot thread function_50e63e1edbbfc24b();
  }

  iprintlnbold(var_e4a8080d8d9d0c6b + "<dev string:x40>");
}

function private function_50e63e1edbbfc24b() {
  self endon(#"death");
  level.Capricorn.var_e86ebbbb4a2df1 endon(#"death");

  while(true) {
    self waittill(#"damage", damage, attacker);

    if(attacker == level.Capricorn.var_e86ebbbb4a2df1) {
      var_db4d6fa0336ddfe8 = damage * 3;

      if(self.health - var_db4d6fa0336ddfe8 <= 0) {
        self kill();
        continue;
      }

      self.health -= var_db4d6fa0336ddfe8;
    }
  }
}

function private function_2fc754f6ca2e1923(turret) {
  turret endon(#"hash_9053d0f833e0330c");
  level utility::flag_wait_any("vo_turret_shield_hint_done", "flag_vo_forge_turret_shield_down");

  if(!level.var_fe17a6b46d22b55b) {
    foreach(player in level.players) {
      player utility::callsharedfunc(#"hint", #"add_simple", "hint_turret_shield", &"sat_ob_story_missions_capricorn/turret_shield_hint", 10);
    }

    level.var_fe17a6b46d22b55b = 1;
  }

  while(true) {
    if(!turret.var_285f4eb2833701b3) {
      level waittill(#"flag_vo_forge_turret_shield_up");
    }

    wait 15;

    foreach(player in level.players) {
      player utility::callsharedfunc(#"hint", #"add_simple", "hint_turret_shield", &"sat_ob_story_missions_capricorn/turret_shield_hint", 10);
    }

    wait 10;
  }
}

function function_d3922a351f4e4081(data) {
  turret = data.victim;

  if(!turret.var_3922fa1938b417b9 || !turret.var_285f4eb2833701b3) {
    return;
  }

  function_ae4609cd0af4a60b(turret);
}

function function_9722fb2aa5869114(var_e47a9edb8bd5d971, attacker) {
  if(var_e47a9edb8bd5d971.var_bdd964bba0312052) {
    thread function_b45b439eb61905d0(var_e47a9edb8bd5d971, attacker);
    return;
  }

  thread function_9fcec6eda030ccee(var_e47a9edb8bd5d971, attacker);
}

function function_b45b439eb61905d0(var_e47a9edb8bd5d971, attacker) {
  self notify(#"hash_e78a81b571901528");
  self endon(#"hash_e78a81b571901528");
  function_318599ef0afe4b25();
  wait var_e47a9edb8bd5d971.hackduration * 0.001;
  function_9496a0dcac06e0ac();
}

function function_9fcec6eda030ccee(var_e47a9edb8bd5d971, attacker) {
  self notify(#"hash_e78a81b571901528");
  self cleartargetentity();
  self setturretteam(attacker.team);
  self.team = attacker.team;
  self.owningteam = attacker.team;
  level.Capricorn.var_4ebc9132080845b1 = 7;
  level.Capricorn.var_2f405353fa2d2b5b = 0.05;
  utility::ent_flag_set("turned");
  function_9496a0dcac06e0ac();
  wait var_e47a9edb8bd5d971.hackduration * 0.001;
  self setmode("sentry_offline");
  self cleartargetentity();
  wait 0.5;
  self setmode("sentry");
  black_hat::function_c01f5daeb3575bca(self);
  self cleartargetentity();
  self setturretteam("team_hundred_ninety");
  self.team = undefined;
  self.owningteam = undefined;
  level.Capricorn.var_4ebc9132080845b1 = 1;
  level.Capricorn.var_2f405353fa2d2b5b = 0.15;
  utility::ent_flag_clear("turned");
}

function private function_318599ef0afe4b25() {
  self setturretholdstill(1);
  self setmode("sentry_offline");
  self setscriptablepartstate("empd", "active", 0);
  self cleartargetentity();
  self function_e00f522b371cd46d(0);
}

function private function_2c9b2a36bcbe1ece() {
  self setturretholdstill(1);
  self setmode("sentry_offline");
  self cleartargetentity();
  self function_e00f522b371cd46d(0);
}

function private function_9496a0dcac06e0ac() {
  self cleartargetentity();
  self setturretholdstill(0);
  self setmode("sentry");
  self setscriptablepartstate("empd", "neutral", 0);
  self function_e00f522b371cd46d(1);
}

function private function_7a0a7133d1dd4f8c(turret) {
  if(!isstruct(turret)) {
    turret setCanDamage(1);
  }

  turret val::set("turret", "show_healthbar", 1);
}

function private function_d8c9753ac1e7773b(turret) {
  if(!isstruct(turret)) {
    turret setCanDamage(0);
  }

  turret val::set("turret", "show_healthbar", 0);
}

function private function_11ed6b0fa420b128(attacker, victim, is_dead) {
  if(isPlayer(attacker)) {
    attacker damagefeedback::updatehitmarker("standard", is_dead, 0, 0, undefined, undefined, undefined, undefined, 1, undefined, 1);
    attacker utility::callsharedfunc(#"hud", #"hash_84d4f784de00c6af", is_dead ? 1 : 0, {
      #victimentity: victim
    });
  }
}

function private function_13619740100486b(turret) {
  turret notify(#"death");
  turret laseroff();

  foreach(player in level.players) {
    player ob_story_mission_utils::function_5a707116af438c92();
  }

  if(isDefined(level._effect["vfx_sat_ob_capricorn_turret_destroy"])) {
    playFXOnTag(level._effect["vfx_sat_ob_capricorn_turret_destroy"], turret, "tag_fx");
  }

  turret setscriptablepartstate("damage_state", "husk");
  utility::flag_set("flag_forge_turret_destroyed");
  function_d8c9753ac1e7773b(turret);
  turret function_2c9b2a36bcbe1ece();
  turret.empapplycallback = undefined;
  turret.shield freescriptable();
  turret.shield = undefined;

  foreach(player in level.players) {
    player thread points::doscoreevent(#"elimination_kill_boss");
  }

  turret notify(#"hash_9053d0f833e0330c");
}

function private function_bc832bac939dba19(turret) {
  level endon(#"game_ended");
  turret endon(#"delete");
  turret endon(#"death");
  turret endon(#"disable");
  var_2a64a759cc657ead = undefined;

  while(true) {
    turret waittill(#"turret_on_target");
    target = turret getturrettarget(0);

    if(var_2a64a759cc657ead != target) {
      wait function_7f588dac1c054f43(0.3, 0.3);
    }

    if(isalive(target)) {
      turret settargetentity(target);
      var_2a64a759cc657ead = target;
      var_ff6e823332ba408e = function_7f588dac1c054f43(10, 10) * level.Capricorn.var_4ebc9132080845b1;

      for(i = 0; i < var_ff6e823332ba408e; i++) {
        turret shootturret();
        wait level.Capricorn.var_2f405353fa2d2b5b;
      }

      wait function_7f588dac1c054f43(0, 0);

      if(!isDefined(turret getturrettarget(1)) || target.ignoreme) {
        var_2a64a759cc657ead = undefined;
        turret cleartargetentity();
      }
    }
  }
}

function private function_7af53bcf78c900ef(window, var_440f94388d9864a2, time) {
  window movez(var_440f94388d9864a2, time);
  wait time;
  window delete();
}

function private function_7af542cf78c91054(var_49f3caaac1021cb1, var_52d35897dff2b509) {
  var_fed86c726ce6f1d4 = getEntArray(var_49f3caaac1021cb1, #targetname);

  foreach(window in var_fed86c726ce6f1d4) {
    sound_alias = window.script_parameters;

    if(sound_alias) {
      snd::play(sound_alias, window.origin);
    }

    var_fb17a15270f4bf9b = window.script_noteworthy ? float(window.script_noteworthy) : var_52d35897dff2b509;
    thread function_7af53bcf78c900ef(window, var_fb17a15270f4bf9b, var_fb17a15270f4bf9b / 50);
  }
}

function private function_7f588dac1c054f43(min, max) {
  var_ddf24b010015c8af = min;

  if(min != max) {
    var_ddf24b010015c8af = randomintrange(min, max);
  }

  return var_ddf24b010015c8af;
}

function private function_7e932e688a9b94f9(var_cbf2696af3924e4b, activity_instance, var_f87154dda3f5e144, var_168a5f03ebdb4392) {
  interact = interaction::register_interact(var_cbf2696af3924e4b, 64, &function_6d623f7ffc160e54, &"jup_ob_objectives/interact_activate");
  interact setCursorHint("HINT_BUTTON");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, var_168a5f03ebdb4392, {
    #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, var_168a5f03ebdb4392 + "_done", undefined, undefined, 1, 1, 0, undefined, undefined, undefined, undefined, (0, -1.2, 16));
  level thread mp_sat_ob_capricorn::function_776ea74dd9e92d46(var_f87154dda3f5e144, var_168a5f03ebdb4392);
  interact.activity_instance = self;

  if(var_f87154dda3f5e144) {
    interact.var_f87154dda3f5e144 = var_f87154dda3f5e144;
  }

  interact waittill(#"trigger");
}

function private function_6d623f7ffc160e54(player) {
  if(self.var_f87154dda3f5e144) {
    utility::flag_set(self.var_f87154dda3f5e144);
  }

  self delete();
}

function function_f623e63eb7c1489d() {
  namespace_e9f211e55bd34cf6::function_7e4765db24e0ee73("on", "forge_ff", #targetname);

  if(level.current_activity.type != "OB_CAPRICORN_FORGE_02" && level.current_activity.type != "OB_CAPRICORN_FORGE_RETURN_TO_ELEVATOR") {
    namespace_e9f211e55bd34cf6::function_7e4765db24e0ee73("on", "forge_center_ff", #targetname);
    return;
  }

  mp_sat_ob_capricorn::function_d1e2187515b5099f("forge_center_ff");
}

function private function_c1412872e70aa28b(targetname, state) {
  buttons = getentitylessscriptablearray(targetname, #targetname);
  waitframe();

  foreach(button in buttons) {
    button setscriptablepartstate("base", state);
  }
}

function private function_87bb8dbaf8307267(var_d281a9c90e59f8de) {
  var_36d8d7e21371ada4 = utility::getStructArray(var_d281a9c90e59f8de, "targetname");

  foreach(var_a190cfd279e55fbf in var_36d8d7e21371ada4) {
    var_a190cfd279e55fbf scene::add_spawn_function(&function_a39253451a32d0b, "Types_Actor");
    var_a190cfd279e55fbf thread scene::play(undefined, "idle");
  }

  var_6052b7a0ae05f74a = getnoentvolumearray("encounter_forge_arena_bot", #targetname)[0];
  var_6052b7a0ae05f74a waittill(#"trigger");
  level utility::flag_set("flag_vo_forge_infiltrate_bots_activating");

  foreach(var_a190cfd279e55fbf in var_36d8d7e21371ada4) {
    delay_time = int(var_a190cfd279e55fbf.script_noteworthy) ?? 0;
    var_a190cfd279e55fbf utility::delaythread(delay_time, &function_e8ebb051c1643ea7);
  }
}

function private function_a39253451a32d0b() {
  level.var_5b5e33f91adb40b0[level.var_5b5e33f91adb40b0.size] = self;
  self.var_c3c4d711e69d5ab9 = 1;
  self.ignoreme = 1;
  self.ignoreall = 1;
  self.var_1b42fde5e2f63855 = 1;
  self.var_24954f14e27b448d = 0;
  self.var_2fc3a5fb762afb6e = 1;
  level notify(#"hash_323ddea58a826636", undefined, [self]);
  level utility::flag_wait("flag_vo_forge_infiltrate_bots_activating");
  utility::function_adae3a467e19ce3("scene_active");
  self.var_c3c4d711e69d5ab9 = 0;
  self.ignoreme = 0;
  self.ignoreall = 0;
  self.var_2fc3a5fb762afb6e = 0;
  level notify(#"hash_323ddea58a826636", undefined, [self]);
  self.var_24954f14e27b448d = 1;
  self waittill(#"death");
  function_87c9dc12f3244d2d();
}

function private function_87c9dc12f3244d2d() {
  level.var_5b5e33f91adb40b0 = utility::array_removedead_or_dying(level.var_5b5e33f91adb40b0);

  if(level.var_5b5e33f91adb40b0.size < 1) {
    level utility::flag_set("flag_forge_arena_bot_done");
  }
}

function private function_e8ebb051c1643ea7() {
  exit_anim = "exit_0" + randomintrange(1, 5);
  thread scene::play(undefined, exit_anim);
}

function private function_b9a5374454ab942f() {
  var_3d42f2a0af214c2a = getglassarray("destroyedglass");

  if(level.current_activity.type == "OB_CAPRICORN_FORGE") {
    foreach(glass in var_3d42f2a0af214c2a) {
      destroyglass(glass);
    }

    return;
  }

  foreach(glass in var_3d42f2a0af214c2a) {
    function_8630a81a78e13af7(glass);
  }
}