/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3a0ea7b537cc978e.gsc
**********************************************/

#using script_17ecb46df92fab1;
#using script_19f348fd45897bb3;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using script_33603468db56cdce;
#using script_35713297c4efa490;
#using script_49e4a4c208f44b76;
#using script_636bd827a012af12;
#using script_b15152321286ea3;
#using scripts\common\callbacks;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\compass;
#using scripts\mp\coop;
#using scripts\mp\gametypes\rogue_perks;
#using scripts\mp\maps\mp_sat_ob_capricorn\mp_sat_ob_capricorn;
#using scripts\mp\maps\mp_sat_ob_capricorn\mp_sat_ob_capricorn_audio;

#namespace namespace_456a61c34ac8417;

function private autoexec __init__system__() {
  system::register(#"hash_bc3b5f49f6874998", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  namespace_2f69c693611de606::function_a27e17544ac7654a("CAPRICORN_ROJI", "OB_CAPRICORN_ROJI", [{
    #result: undefined, #var_de54801bc657ab2c: &function_4ee5450af545a18
  }]);
  namespace_2f69c693611de606::function_a27e17544ac7654a("CAPRICORN_ROJI", "OB_CAPRICORN_ROJI_GAME_CENTER", [{
    #result: undefined, #var_de54801bc657ab2c: &function_dcadda633fa4f31
  }]);
  namespace_2f69c693611de606::function_a27e17544ac7654a("CAPRICORN_ROJI", "OB_CAPRICORN_ROJI_ROOFTOP", [{
    #result: undefined, #var_de54801bc657ab2c: &function_b5bcd40556ff822e
  }]);
  namespace_2f69c693611de606::function_a27e17544ac7654a("CAPRICORN_ROJI", "OB_CAPRICORN_ROJI_ROOFTOP_ELEVATOR", [{
    #result: undefined, #var_de54801bc657ab2c: &function_5482d1a5c3099201
  }, {
    #result: undefined, #var_de54801bc657ab2c: &function_af2bfc2551dc04e
  }]);
  namespace_2f69c693611de606::function_13cff85d193f6c27("CAPRICORN_ROJI", &function_4cdb5a97d55541ca);
  namespace_2f69c693611de606::function_159af14427677b6c("CAPRICORN_ROJI", &function_178cb684fc28b201);
  namespace_2f69c693611de606::function_2f991abf23ddce4c("CAPRICORN_ROJI", &function_6889ed14457e28a2);
}

function private function_4ee5450af545a18() {
  thread namespace_b2ac20120137938a::function_4b74802884508537();
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_ROJI_PLAZA");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "capricorn_roji_tower_bottom", {
    #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "tower_bottom_reached", undefined, undefined, 1, 1, 0, 1, undefined, undefined, undefined, (0, -1.2, 16));
  level notify(#"hash_e9d8f99b4699a0e2");
  thread function_7827a665908e4f27();
  level utility::flag_wait("encounter_capricorn_roji_train_station_triggered");
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_ROJI");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "capricorn_roji_train_station_top", {
    #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "train_station_top_reached", undefined, undefined, 0, 1, 0, 1, undefined, undefined, undefined, (0, -1.2, 16));
  level thread mp_sat_ob_capricorn::function_776ea74dd9e92d46("flag_roji_trainstation_roof_reached", "capricorn_roji_train_station_top");
  level utility::flag_wait("flag_roji_trainstation_roof_reached");
}

function private function_dcadda633fa4f31() {
  function_6bf310c7ee590a6b();
  level callback::add(#"player_spawned", &function_e4204e7cad729b8d, self);
  thread namespace_b2ac20120137938a::function_a6f4336c43443f42();
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_ROJI_GAME_CENTER");
  level utility::flag_wait("OB_CAPRICORN_ROJI_BAR_ROOF_HELI");
  thread ob_story_mission_utils::function_273dfd9583646854("roji_trail_vtol_gamecenter", undefined, undefined, undefined, 110, 140, 0, 80, 40, undefined, undefined, undefined, "capricorn_world_vtol");
  level utility::flag_wait("flag_roji_gamecenter_reached");
}

function private function_b5bcd40556ff822e() {
  if(!isDefined(level.Capricorn.var_b8cec91d28d0f393)) {
    function_6bf310c7ee590a6b();
    level callback::add(#"player_spawned", &function_e4204e7cad729b8d, self);
  }

  thread namespace_b2ac20120137938a::function_8f79c47dd1e9da71();
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_ROJI_ROOFTOP");
  thread function_18cdf689f3ef996f();
  level utility::flag_wait("flag_roji_hotel_reached");
}

function private function_5482d1a5c3099201() {
  if(!isDefined(level.Capricorn.var_b8cec91d28d0f393)) {
    function_6bf310c7ee590a6b();
    level callback::add(#"player_spawned", &function_e4204e7cad729b8d, self);
  }

  thread namespace_b2ac20120137938a::function_eb81b3d5f6e6df7a();
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_ROJI_ROOFTOP_ELEVATOR");
  var_dfbb5db58a63738d = utility::getStruct("roji_roof_elevator_outside_interact");
  interact = interaction::register_interact(var_dfbb5db58a63738d.origin, 64, &roji_roof_elevator_outside_interact, &"jup_ob_objectives/interact_activate");
  interact setCursorHint("HINT_BUTTON");
  utility::flag_wait("roji_roof_elevator_interact_outside_done");
  level callback::remove(#"player_spawned", &function_e4204e7cad729b8d, self);
  namespace_ffc2a71e3b519b58::function_51804a8f7fa5669f(var_dfbb5db58a63738d.origin);
  var_e8f70b1c0cd1edcf = level.var_d94fd043f14f11c9["roof_small_elevator_bottom"][0].origin;
  namespace_ffc2a71e3b519b58::function_4537eb28a10b8825(var_e8f70b1c0cd1edcf);
  wait 3;
}

function private function_af2bfc2551dc04e() {
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"force_open"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("roof_small_elevator_bottom");
  }

  var_dfbb5db58a63738d = utility::getStruct("roji_roof_elevator_inside_interact");
  interact = interaction::register_interact(var_dfbb5db58a63738d.origin, 64, &roji_roof_elevator_inside_interact, &"jup_ob_objectives/interact_activate");
  interact setCursorHint("HINT_BUTTON");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "capricorn_roji_tower_elevator", {
    #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "tower_top_reached", undefined, undefined, 0, 1, 0, undefined, undefined, undefined, undefined, (0, -1.2, 16));
  level thread mp_sat_ob_capricorn::function_776ea74dd9e92d46("roji_roof_elevator_interact_inside_done", "capricorn_roji_tower_elevator");
  level waittill(#"roji_roof_elevator_interact_inside_done", player);
  namespace_ffc2a71e3b519b58::function_51804a8f7fa5669f(var_dfbb5db58a63738d.origin);
  thread function_de49c0f1703e6bd6();
  Initiator = spawnStruct();
  Initiator.origin = (-12028, -48484.9, 2805);
  options = spawnStruct();
  options.var_cf3cd026b466658c = "flag_regroup_roji_roof_completed";
  options.var_f30dcea9829795ca = 1;
  options.var_227ead15d2892709 = 1;
  options.Initiator = Initiator;
  options.triggerradius = 400;
  options.var_560eecb53e318cbf = 1;
  thread coop::function_164d95b45992525(options);
  level utility::flag_wait("flag_regroup_roji_roof_completed");
  level notify(#"hash_a90894fda4feb874");

  foreach(player in level.players) {
    level thread game_utility::fadetoblackforplayer(player, 1, 1);
  }

  wait 1;
}

function private function_de49c0f1703e6bd6() {
  var_76edadbf00d1fdbd = [];

  foreach(player in level.players) {
    var_c8048653a2ffa9c8 = player namespace_5e1dd1f448586556::function_22c79c4675aa5cd9();

    foreach(objective, data in var_c8048653a2ffa9c8) {
      if(player namespace_5e1dd1f448586556::function_c2eeb9e0ffc2533d(objective) == 1) {
        if(!isDefined(var_76edadbf00d1fdbd[objective])) {
          var_76edadbf00d1fdbd[objective] = [];
        }

        var_76edadbf00d1fdbd[objective][var_76edadbf00d1fdbd[objective].size] = player;
      }
    }
  }

  foreach(objective, players in var_76edadbf00d1fdbd) {
    level mp_sat_ob_capricorn::cancel_waypoint_objective_handler(objective, players);
  }
}

function private roji_roof_elevator_outside_interact(player) {
  utility::flag_set("roji_roof_elevator_interact_outside_done");
  self delete();
}

function private roji_roof_elevator_inside_interact(player) {
  utility::flag_set("roji_roof_elevator_interact_inside_done", player);
  self delete();
}

function private function_4cdb5a97d55541ca() {
  thread mp_sat_ob_capricorn::function_c89c8c8e27d1c8ec();
  thread function_96abed0a809656a1();
  namespace_76de21d55cf80789::function_79c1b913ce172ac5(self, "encounter_trigger_parkour", &function_f410d5b2a1113609, &namespace_76de21d55cf80789::function_952687d67d74fdef);
  thread function_6069874c6149b511();
  thread function_4b4e81705634d9ec();
  thread function_cf0e4493cde84422(1);
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_roji_weapon", "roji_staged_gear_clean_up", 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_roji_equipment", "roji_staged_gear_clean_up", 1);
  thread ob_story_mission_utils::function_fa27c4afc0f886da("s_roji_item", "roji_staged_gear_clean_up", 1);
  thread ob_story_mission_utils::function_e6799e9a19df2365("capricorn_roji_caches");
  level thread ob_story_mission_utils::function_b0bc4cf3be6ad752("roji_trigger_fails");
  thread mp_sat_ob_capricorn::function_3a920e7f3abe6dd5("encounter_capricorn_roji_park", "01");
  thread mp_sat_ob_capricorn::function_3a920e7f3abe6dd5("encounter_capricorn_roji_park", "02");
}

function private function_178cb684fc28b201() {
  level utility::flag_set("roji_staged_gear_clean_up");
  removeallcorpses();
}

function private function_96abed0a809656a1() {
  level endon(#"hash_3873487e84716366");
  var_5139be75347d9c67 = spawn("trigger_radius", (-13008, -58005, 85), 0, 250, 90);
  var_120fe2231ed00b50 = spawn("trigger_radius", (-13008, -58837, 85), 0, 250, 90);
  var_5139be75347d9c67 childthread function_d819538ad36f8e8e("roji");
  var_120fe2231ed00b50 childthread function_d819538ad36f8e8e("restricted_area");
}

function private function_d819538ad36f8e8e(zone_name) {
  volume = getnoentvolumearray("minimap_volume_" + zone_name, "targetname")[0];

  while(true) {
    self waittill(#"trigger", ent);

    if(isPlayer(ent) && zone_name != ent.var_9bed8855167dd7c8) {
      ent.var_9bed8855167dd7c8 = zone_name;
      ent compass::setupminimap("compass_map_mp_sat_ob_capricorn_" + zone_name, undefined, undefined, volume);
    }
  }
}

function private function_6069874c6149b511() {
  level endon(#"hash_3873487e84716366");
  trigger = getnoentvolumearray("roji_wall_jump_hint_trigger", "targetname");

  while(true) {
    trigger[0] waittill(#"trigger", player);
    player utility::callsharedfunc(#"hint", #"add_simple", "hint_wall_jump", &"sat_ob_story_missions_capricorn/ob_capricorn_wall_jump_hint", 10);
  }
}

function private function_6889ed14457e28a2(player) {
  player thread rogue_perks::function_431dbffdb5170be3();
}

function private function_f410d5b2a1113609(activity_instance, encounter_name, player) {
  level notify(#"hash_a90894fda4feb874");
  var_9324dbdc8a9851e6 = spawnStruct();
  var_9324dbdc8a9851e6.activationdelay = 0.3;
  var_9324dbdc8a9851e6.var_8a083c4864a3c7aa = 1;
  var_9324dbdc8a9851e6.var_bd2b4756836f0b9a = 2;
  var_9324dbdc8a9851e6.var_75fab83acb648e4e = 1000;
  mp_sat_ob_capricorn::function_128e7dbd16b3d0d9(activity_instance, encounter_name, var_9324dbdc8a9851e6);
  utility::flag_set(encounter_name + "_triggered");
  thread mp_sat_ob_capricorn::function_36a2524eb4edf91a(activity_instance, encounter_name);
}

function function_7827a665908e4f27() {
  var_6482083420852af7 = utility::getStruct("sat_cin_cap_490_roji_intro_heli");
  var_6482083420852af7 scene::init();
  vtol = namespace_d735b26ffb28d82a::function_1da6426434fdf6b();
  var_f3f09541fed011c4 = utility::getStruct("sat_cin_cap_490_roji_intro_vtol");
  var_f3f09541fed011c4 scene::init(vtol);
  vtol playrumblelooponentity("capricorn_world_vtol");
  var_f3f09541fed011c4 thread scene::play(vtol, "idle");
  level utility::flag_wait("OB_CAPRICORN_ROJI_METRO_VTOL");
  var_6482083420852af7 thread scene::play();
  var_f3f09541fed011c4 scene::play(vtol, "take_off");
  vtol stoprumble("capricorn_world_vtol");
  vtol delete();
  vtol = undefined;
}

function function_18cdf689f3ef996f() {
  var_6482083420852af7 = utility::getStruct("sat_cin_cap_495_roji_arcade_heli");
  level utility::flag_wait("OB_CAPRICORN_ROJI_ARCADE_ROOF_HELI");
  var_6482083420852af7 scene::init();
  var_6482083420852af7 thread scene::play();
}

function function_4b4e81705634d9ec() {
  if(getdvarint(@ "hash_8d15b5b3f90ff719", 0) == 1) {
    return;
  }

  level.var_b12bafcd8af9ed95 = [];
  var_26ad585bf3f8d930 = getscriptbundle(%"hash_5047cdc04aa73ee7");
  var_d5dea03251ea138b = utility::getStructArray("roji_drone_main_search", "targetname");

  foreach(var_d9f255374a7007c0 in var_d5dea03251ea138b) {
    var_bfe4c4a479c00465 = region_difficulty_manager::function_e95a73996d4d3229(var_d9f255374a7007c0.origin);
    spawn_options = {
      #hackable: 0, #showhealthbar: 0, #var_1cb68d8eeac5c90d: 1, #spawn_angles: var_d9f255374a7007c0.angles, #difficulty_region: var_bfe4c4a479c00465, #var_2858c1d9ffae3f84: var_26ad585bf3f8d930.var_2858c1d9ffae3f84, #goal: #"surveying", #var_2e324f70088600b3: 0, #canmove: 1, #spawnpos: var_d9f255374a7007c0.origin, #enableaimassist: 1, #candamage: 1
    };
    drone = function_30f06e6162b5f013(spawn_options, var_d9f255374a7007c0);
    level.var_b12bafcd8af9ed95[level.var_b12bafcd8af9ed95.size] = drone;
  }
}

function function_30f06e6162b5f013(spawn_options, node) {
  drone = namespace_afd630c962d60666::function_d664e23d9508b462(spawn_options);
  drone thread namespace_afd630c962d60666::function_aba08bf509c70293(node);
  drone namespace_afd630c962d60666::function_e0de4dce57ae487();

  drone thread namespace_afd630c962d60666::function_5fc6b44c9edd444a();

  return drone;
}

function private function_6bf310c7ee590a6b() {
  level.Capricorn.var_b8cec91d28d0f393 = 1;

  foreach(player in level.players) {
    player thread function_e4204e7cad729b8d(undefined, self);
  }
}

function private function_e4204e7cad729b8d(params, activity) {
  player = self;
  player endon(#"death");
  player endon(#"hash_24928a6c9cd6611f");
  player.currentobjective = "capricorn_roji_tower_top";

  if(!player namespace_5e1dd1f448586556::function_c2eeb9e0ffc2533d(player.currentobjective)) {
    activity thread ob_story_mission_utils::function_56960723e6738b6c(undefined, player.currentobjective, {
      #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "tower_top_reached", undefined, [player], 0, 1, 0, undefined, undefined, undefined, undefined, (0, -1.2, 16));
  }

  level thread mp_sat_ob_capricorn::function_776ea74dd9e92d46("roji_roof_elevator_interact_outside_done", "capricorn_roji_tower_top");

  while(true) {
    player waittill(#"player_teleport_start");
    mp_sat_ob_capricorn::cancel_waypoint_objective_handler(player.currentobjective, player);
    player waittill(#"hash_f748f19c333879e8");

    if(!player namespace_5e1dd1f448586556::function_c2eeb9e0ffc2533d(player.currentobjective)) {
      activity thread ob_story_mission_utils::function_56960723e6738b6c(undefined, player.currentobjective, {
        #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "tower_top_reached", undefined, [player], 0, 1, 0, undefined, undefined, undefined, undefined, (0, -1.2, 16));
    }
  }
}

function private function_cf0e4493cde84422(var_11bc9ba40e0c90d0) {
  var_d40f9bfdcaaa4201 = getEnt("hand_statue_move", "targetname");
  var_e65dff31d9660d95 = getEnt("hand_statue_mic", "targetname");
  var_6aa466a9d7b20da8 = getEnt("hand_statue_collision", "targetname");
  var_e65dff31d9660d95 linkTo(var_d40f9bfdcaaa4201);
  var_6aa466a9d7b20da8 linkTo(var_d40f9bfdcaaa4201);

  while(var_11bc9ba40e0c90d0) {
    var_d40f9bfdcaaa4201 rotateYaw(-90, 5, 1, 1);
    wait 5;
    var_d40f9bfdcaaa4201 rotateYaw(90, 5, 1, 1);
    wait 5;
  }
}