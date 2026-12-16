/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_15ad7fde5ad4e10e.gsc
**********************************************/

#using script_17ecb46df92fab1;
#using script_19f348fd45897bb3;
#using script_1d517e4b72132535;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using script_35713297c4efa490;
#using script_3ec57c71b0b61f00;
#using script_3edd59d0d3fc3262;
#using scripts\mp\common\equipment\shock_stick.gsc;
#using script_49e4a4c208f44b76;
#using script_58d267a29a6a1d3f;
#using script_5f4167d72f7173b;
#using script_60cd1c57e94be8d7;
#using script_636bd827a012af12;
#using script_b15152321286ea3;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\hud_util;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\visibility_mode;
#using scripts\mp\emp_debuff;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_capricorn\mp_sat_ob_capricorn;
#using scripts\mp\maps\mp_sat_ob_capricorn\mp_sat_ob_capricorn_audio;
#using scripts\mp\objidpoolmanager;

#namespace mp_sat_ob_capricorn_roof;

function private autoexec __init__system__() {
  system::register(#"mp_sat_ob_capricorn_roof", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  namespace_2f69c693611de606::function_a27e17544ac7654a("CAPRICORN_ROOF", "OB_CAPRICORN_ROOF", [{
    #result: undefined, #var_de54801bc657ab2c: &function_1bba2bcdd50fb8fd
  }, {
    #result: undefined, #var_de54801bc657ab2c: &function_4ab8d3544d4ed1c8
  }]);
  namespace_2f69c693611de606::function_a27e17544ac7654a("CAPRICORN_ROOF", "OB_CAPRICORN_ROOF_EMP", [{
    #result: undefined, #var_de54801bc657ab2c: &function_17efcbd91e7275ce
  }, {
    #result: undefined, #var_de54801bc657ab2c: &function_9b1a0ceea9a1bf6b
  }, {
    #result: undefined, #var_de54801bc657ab2c: &function_10c194f5f31794c2
  }, {
    #result: undefined, #var_de54801bc657ab2c: &function_c66a7a5331eb8eee
  }, {
    #result: undefined, #var_de54801bc657ab2c: &function_42e235b09794ceb2
  }]);
  namespace_2f69c693611de606::function_13cff85d193f6c27("CAPRICORN_ROOF", &function_d77111aad62e5956);
}

function function_d77111aad62e5956() {
  level.request_ids = undefined;
  mp_sat_ob_capricorn::function_b235c904b2fb0fc2("roji");
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_roof_weapon", undefined, 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_roof_equipment", undefined, 1);
  thread ob_story_mission_utils::function_fa27c4afc0f886da("s_roof_item", undefined, 1);
  level thread ob_story_mission_utils::function_b0bc4cf3be6ad752("roof_trigger_fails");
  level callback::add("on_agent_spawned", &function_4aa986bfb04b4c9c);
}

function function_1bba2bcdd50fb8fd() {
  thread namespace_b2ac20120137938a::function_53347a20ac46aab3();
  thread mp_sat_ob_capricorn::function_c89c8c8e27d1c8ec();
  namespace_209473d0cb90a056::function_fa06320bbab31238();
  threat_sight::threat_sight_set_enabled(0);
  function_b0621c752bba4833();

  init_debug();

  level.Capricorn.var_9e4814a247bbc87d = 0;
  function_11230282c27bb559();
}

function function_11230282c27bb559() {
  activity_instance = self;
  fade_to_black(1, 0);
  ob_story_mission_utils::function_2686bb512b355040("OB_CAPRICORN_ROOF", 1);
  wait 0.1;
  var_e8f70b1c0cd1edcf = level.var_d94fd043f14f11c9["roof_small_elevator_top"][0].origin;
  earthquake(0.3, 3, var_e8f70b1c0cd1edcf, 2000);
  wait 2;
  fade_to_black(0, 1);
  namespace_ffc2a71e3b519b58::function_b6af3d091facf18d(var_e8f70b1c0cd1edcf);
  thread namespace_ffc2a71e3b519b58::function_8ba0df2dc7d45480();
  wait 3;
  level utility::flag_set("elevator_reached_roof");
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"unlock"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("roof_small_elevator_top");
  }
}

function private fade_to_black(fade_to_black, duration) {
  foreach(player in level.players) {
    level thread game_utility::fadetoblackforplayer(player, fade_to_black, duration);
  }
}

function function_128e7dbd16b3d0d9() {
  if(getdvarint(@ "hash_8d15b5b3f90ff719", 0) == 1) {
    return;
  }

  var_b3daf67a5a5ba863 = utility::getStructArray("ai_encounter_capricorn_roji_roof_drone_defend", "targetname");
  var_9324dbdc8a9851e6 = spawnStruct();
  var_9324dbdc8a9851e6.activationdelay = 0.3;
  var_9324dbdc8a9851e6.var_8a083c4864a3c7aa = 1;

  foreach(node in var_b3daf67a5a5ba863) {
    namespace_afd630c962d60666::function_b6314e90da277a0b(node.script_noteworthy, level.players[0], undefined, node, var_9324dbdc8a9851e6);
  }
}

function private function_4ab8d3544d4ed1c8() {
  activity_instance = self;

  iprintlnbold("<dev string:x24>");

  thread namespace_ffc2a71e3b519b58::function_1759d7be335cfc85();
  chopper = namespace_d735b26ffb28d82a::function_aec87cf75ef5fbc4();
  chopper namespace_d735b26ffb28d82a::function_f6098d122e2499e3(1);
  chopper namespace_7161222aac9ca916::function_bfaacd2d206fbda3(1);
  level.Capricorn.var_44d8dab742939c6c = chopper;
  level.Capricorn.var_44d8dab742939c6c playrumblelooponentity("capricorn_world_vtol");
  level.Capricorn.var_44d8dab742939c6c thread function_2836f33f1b1e99ab();
  level.Capricorn.var_44d8dab742939c6c.var_521099eccef67894 = 1;
  visibility_mode::function_3afc3bc470c80e61(level.Capricorn.var_44d8dab742939c6c, level.Capricorn.var_44d8dab742939c6c.team);
  level notify(#"hash_323ddea58a826636", level.Capricorn.var_44d8dab742939c6c.team, [level.Capricorn.var_44d8dab742939c6c]);
  level.Capricorn.var_44d8dab742939c6c thread function_f88c475e054d079d();
  chopper thread function_57b4d99ab3b1afe4(0.65, 0.3, 0.8);
  chopper waittill(#"boss_target_health_reached");
}

function private function_f88c475e054d079d() {
  self.currentstate = "animation";
  self notify(#"state_change");
  self.var_c3c4d711e69d5ab9 = 1;
  self vehicle_teleport((-13397.5, -45985.6, 2445.1), (0, 0, 0));
  var_282a655d16d90f6 = self vehicle_getspeed();
  self vehicle_setspeedimmediate(0);
  level utility::flag_wait("OB_CAPRICORN_REACHED_ROOF");
  level utility::flag_set("flag_roof_gunship_first_appearance");
  self.objidnum = self.bossinstance namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_boss", 0, 0);
  objidpoolmanager::update_objective_state(self.objidnum, "active");
  objidpoolmanager::update_objective_onentity(self.objidnum, self);
  self vehicle_cleardrivingstate();
  self function_d2b8ee2e1275daaf(1);
  self vehphys_forcekeyframedmotion();
  var_7f03503f0638530d = function_ca1a531c33e0785f();
  self vehicleclearanims();
  self stopanimScripted();
  self vehphys_setdefaultmotion();
  self function_d2b8ee2e1275daaf(0);
  namespace_7161222aac9ca916::chopper_movetolocation(self.origin, 1, (0, 0, 0));
  self vehicle_setvelocity((0, 0, 0));
  var_95b86e61b2c6a7 = utility::array_random(level.players);
  namespace_7161222aac9ca916::function_c585f17cc1fba955(var_95b86e61b2c6a7, 420);
  self.currenttarget = var_95b86e61b2c6a7.guid;
  self vehicle_setspeed(self.originalspeed, self.originalaccel);
  self.var_49696bc140d789dc = 0;
  namespace_d735b26ffb28d82a::function_f6098d122e2499e3(0);
  self.var_c3c4d711e69d5ab9 = 0;
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_ROOF");

  if(var_7f03503f0638530d) {
    self.currentstate = "attack";
    self.canreposition = !namespace_d735b26ffb28d82a::function_3397c6ad45473a58();
    self notify(#"state_change");
  }
}

function function_ca1a531c33e0785f() {
  self endon(#"state_change");
  level.var_9fe4187b1b7cd52e = 0;
  namespace_d735b26ffb28d82a::function_dd1f33638eed1c98(1);
  scene_struct = utility::getStruct("sat_scene_cin_roof_intro_vtol", "targetname");
  scene_struct scene::init(self, "init");
  scene_struct scene::play(self);
  return true;
}

function function_57b4d99ab3b1afe4(var_22ef1bb6bef5ba13, var_22ef1cb6bef5bc46, var_83cc04b6ba0d775) {
  level endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"damage", amount, attacker, direction_vec, point, type, modelname, attachtagname, partname, dflags, objweapon);

    if(objweapon.classname == "rocketlauncher" && !level.Capricorn.var_9e4814a247bbc87d) {
      level.Capricorn.var_9e4814a247bbc87d = 1;
    }

    namespace_d735b26ffb28d82a::function_395ca69e4bd74f7b(amount, self.max_health);
    health_percentage = self.health / self.maxhealth;

    if(health_percentage <= var_83cc04b6ba0d775 && !level.Capricorn.var_9e4814a247bbc87d) {
      level utility::flag_set("flag_vo_roof_boss_reinforced_hull");
      level notify(#"hash_7f6c54ce3c54c745");
    }

    if(health_percentage <= var_22ef1bb6bef5ba13 && !level utility::flag_exist("flag_roof_ground_enemies_1")) {
      level utility::flag_set("flag_roof_ground_enemies_1");
      self.currentstate = "reinforcement";
      self.var_9f517cd4839d8ab2 = "encounter_roof_defend_assault";
      self notify(#"state_change");
    } else if(health_percentage <= var_22ef1cb6bef5bc46 && !level utility::flag_exist("flag_roof_ground_enemies_2")) {
      level utility::flag_set("flag_roof_ground_enemies_2");
      self.currentstate = "reinforcement";
      self.var_9f517cd4839d8ab2 = "encounter_roof_defend_assault_02";
      self notify(#"state_change");
    }

    if(!isDefined(self) || !isDefined(self.thresholdhealth) || self.currenthealth <= self.thresholdhealth) {
      self notify(#"boss_target_health_reached");
      return;
    }
  }
}

function private function_2836f33f1b1e99ab() {
  self.fpatrol = 1;
  self notify(#"state_change");
  self.thresholdhealth = level.var_adaaa86b7b5a18b6 * getdvarfloat(@ "hash_1617f96f120d0717", 0.05);
  namespace_a3ded3dd139b27f7::function_9cde1a77d22afe7f(self, 1);
  self notify(#"state_change");
}

function private function_17efcbd91e7275ce() {
  iprintlnbold("<dev string:x35>");

  thread namespace_ffc2a71e3b519b58::function_a788173f443fabc2();

  if(!isDefined(level.Capricorn.var_44d8dab742939c6c)) {
    chopper = namespace_d735b26ffb28d82a::function_aec87cf75ef5fbc4();
    level.Capricorn.var_44d8dab742939c6c = chopper;
    chopper thread function_2836f33f1b1e99ab();
    chopper.health = int(chopper.thresholdhealth);
    chopper.currenthealth = chopper.health;
    chopper namespace_d735b26ffb28d82a::function_cb1062292dff9b6a();
    namespace_a3ded3dd139b27f7::function_d5f8d6a043f4d38c(chopper, 1);
    chopper vehicle_teleport((-11940, -46735, 3835), (0, 268, 0));
  }

  if(!isDefined(level.Capricorn.var_2eb4c8aa45b5d24f)) {
    function_b0621c752bba4833();
  }

  level.Capricorn.var_44d8dab742939c6c notify(#"stop_shooting");
  level.Capricorn.var_44d8dab742939c6c notify(#"hash_329b7df83eae9ecf");
  level.Capricorn.var_c034cb540665e574 = 1;
  level.Capricorn.var_fd872544d06b9bb6 = 1;
  level.Capricorn.var_44d8dab742939c6c.var_28183f43f947bb56 = 0;
  level.Capricorn.var_44d8dab742939c6c.var_581b660634431be8 = 0;
  level.Capricorn.var_44d8dab742939c6c namespace_d735b26ffb28d82a::function_dd1f33638eed1c98(1);
  thread namespace_b2ac20120137938a::function_67d5bc2ad61d01da();
  utility::flag_set("flag_step_plant_emp_started");
  level.Capricorn.var_44d8dab742939c6c.currentstate = "patrol";
  level.Capricorn.var_44d8dab742939c6c notify(#"state_change");
  utility::flag_wait("flag_plant_emp_vo_finished");
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_ROOF_PLANT");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "capricorn_roji_emp", {
    #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "emp_plant_reached", undefined, undefined, 1, 1, 0, undefined, undefined, undefined, undefined, (0, -1.2, 16));
  level thread mp_sat_ob_capricorn::function_776ea74dd9e92d46("flag_step_plant_emp_completed", "capricorn_roji_emp");
  var_cc9dbb3fbaaec44e = utility::getStruct("CAPRICORN_ROOF_EMP_INTERACT");
  var_8b616a4e8eb5b646 = var_cc9dbb3fbaaec44e.origin + (0, 0, 20);
  interact = interaction::register_interact(var_8b616a4e8eb5b646, 64, &function_3d464d6530620652, &"sat_ob_story_missions_capricorn/ob_capricorn_roof_emp_interact_title");
  interact setCursorHint("HINT_BUTTON");
  interact waittill(#"hash_5b6262ff4bef27da", player);
  function_d44ee0df813009eb();
  interact delete();
  level utility::flag_set("flag_step_plant_emp_completed");
}

function private function_bf6a74fc1af60ff5(requestid, data) {
  return true;
}

function private function_9b1a0ceea9a1bf6b() {
  iprintlnbold("<dev string:x45>");

  thread namespace_ffc2a71e3b519b58::function_25940a9db64c5ef9();

  if(1 && level.Capricorn.var_44d8dab742939c6c) {
    level.Capricorn.var_44d8dab742939c6c.var_4fe9c7e216477665 = 1;
  }

  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_ROOF_DEFEND", undefined, 60);
  level thread utility::flag_set_delayed("flag_vo_halfway_charged", 30);
  level thread utility::flag_set_delayed("flag_vo_position_for_exfil", 45);
  level thread utility::flag_set_delayed("flag_vo_emp_charged", 60);
  wait 5;
  level.var_966950a5c19422d = namespace_76de21d55cf80789::function_92b671064b0b1ce2("encounter_roof_defend_emp", 1, 1, 1, 1);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(level.var_966950a5c19422d, &function_b4ca9b1a0d3cedc6);
  ai_spawn_director::function_53289c032f506bb1(level.var_966950a5c19422d, &function_bf6a74fc1af60ff5);
  function_128e7dbd16b3d0d9();
  level.Capricorn.var_44d8dab742939c6c thread function_9c3afd2fab582fb3();
  thread function_75eb7fb32532dc1a();
  wait 60;
}

function private function_9c3afd2fab582fb3() {
  wait 55;
  self.var_739dc5b5cc2a65e9 = 1;
  self.currentstate = "idle";
  self notify(#"state_change");
  self vehicle_setspeed(self.originalspeed, self.originalaccel);
  var_9787b103e667dfdb = (-11995.6, -46476.5, 3800.72);
  namespace_7161222aac9ca916::chopper_movetolocation(var_9787b103e667dfdb, 1, (0, 0, 0));
}

function private function_75eb7fb32532dc1a() {
  wait 50.6;
  utility::exploder("roji_emp_anticipation");
}

function private function_50c98cd67e874b44() {
  self.currentstate = "animation";
  self notify(#"state_change");
  self vehicle_cleardrivingstate();
  self function_d2b8ee2e1275daaf(1);
  self vehphys_forcekeyframedmotion();
  anim_origin = (-11995.6, -46476.5, 3800.72);
  anim_angles = self.angles;
  self function_df84c23b1e53ff82(anim_origin, anim_angles);
  self.animname = "Vehicle 1";
  scene_struct = utility::getStruct("sat_scene_cin_roof_emp_aftermath_vtol_react", "targetname");
  scene_struct scene::init(self, ["react_in", "react_loop", "crash", "destroyed"]);
  scene_struct thread scene::play(self, ["react_in", "react_loop"]);
  level utility::flag_wait("flag_start_crash_anim");
  thread namespace_ffc2a71e3b519b58::function_4189698a498d8703();
  scene_struct scene::play(self, "crash");
  level utility::flag_set("flag_vtol_crash_done");
  level.Capricorn.var_44d8dab742939c6c kill();
  level.Capricorn.var_44d8dab742939c6c delete();
  level.Capricorn.var_44d8dab742939c6c = undefined;
  scene_struct scene::play(undefined, "destroyed");
}

function private function_3d464d6530620652(player) {
  level utility::flag_set("flag_vo_emp_planting");
  self makeunusable();
  player ob_story_mission_utils::function_ecffad6077c8f9dc();
  scene_struct = utility::getStruct("sat_scene_cin_roof_emp_plant");
  scene_struct scene::init(player, "init");
  scene_struct scene::play(player);
  function_d21ac8a362d33520(player);
  level utility::flag_set("flag_vo_emp_planted");
  player ob_story_mission_utils::function_ecffad6077c8f9dc(0);
}

function private function_10c194f5f31794c2() {
  wait 0.6;
  level.Capricorn.var_44d8dab742939c6c thread function_c0b8cdb7a82567d0();
  level utility::flag_set("flag_audio_emp_explode");

  foreach(player in level.players) {
    thread namespace_ffc2a71e3b519b58::function_9abff8fa716db965(player);
  }

  function_dea7ad8bd71c25bf(1);
  thread function_efdd2abf510c9c42();

  foreach(var_7511ecb4c2cf1693 in self.var_3d63469bbfad6750) {
    var_7511ecb4c2cf1693 dodamage(9999, (0, 0, 0), var_7511ecb4c2cf1693);
  }

  foreach(player in level.players) {
    foreach(turret in player.placedsentries["remote_turret"]) {
      turret notify(#"kill_turret", 0, 0);
    }
  }

  function_d44ee0df813009eb();
  function_71b9317cae9caab6();
  function_42b55b00d28cfcfa();
  function_ad1d3564ef4568ef();
  thread function_a5e0c592d279cd93();
}

function private function_c0b8cdb7a82567d0() {
  namespace_d735b26ffb28d82a::function_dd1f33638eed1c98(0);
  namespace_a3ded3dd139b27f7::function_9cde1a77d22afe7f(self, 0);
  self setscriptablepartstate("engine", "on_all_damage", 0);
  thread function_50c98cd67e874b44();
}

function private function_c66a7a5331eb8eee() {
  level.Capricorn.var_44d8dab742939c6c.thresholdhealth = 1;
  level.Capricorn.var_44d8dab742939c6c thread function_57b4d99ab3b1afe4();
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_ROOF_DESTROY");
  level.Capricorn.var_44d8dab742939c6c utility::waittill_any_timeout(10, "boss_target_health_reached");
  thread function_bba2b5b47b7bb8f0();
  namespace_d735b26ffb28d82a::function_f6098d122e2499e3(1);
  level utility::flag_set("flag_start_crash_anim");
  level utility::flag_set("flag_vo_vtol_defeated");
  level utility::flag_wait("flag_vtol_crash_done");
  level utility::flag_wait("flag_vtol_defeated_vo_complete");
}

function private function_bba2b5b47b7bb8f0() {
  wait 3.5;
  scene_struct = utility::getStruct("sat_scene_cin_roof_exfil", "targetname");
  scene_struct scene::init(undefined, "init");
  scene_struct thread scene::play(undefined, ["In", "Loop"]);
  scene_struct scene::function_26e9262444e640fb(level, "fs_our_ride", "Types_Prop");
  level waittill(#"fs_our_ride");
  level utility::flag_set("flag_vo_roof_exfil");
}

function private function_42e235b09794ceb2() {
  level utility::flag_wait("flag_exfil_vo_complete");
  namespace_299913de46d0a77::mark_complete(level.players, #"capricorn_complete");
  namespace_299913de46d0a77::function_a9b2a1107e88fc7f(level.players, "sat_wc_mission4and5", [#"capricorn_launch", #"capricorn_complete"]);

  foreach(player in level.players) {
    player emp_debuff::stop_emp_scramble(5);
    player thread hud_util::fade_out(1);
    player val::set("cinematic", "show_hud", 0);
  }

  wait 1;

  foreach(player in level.players) {
    player val::reset_all("cinematic");
  }
}

function private function_f2e61162239c7de(player) {
  self notify(#"hash_297df44b7c2303dc", player);
}

function private function_b0621c752bba4833() {
  level.Capricorn.var_2eb4c8aa45b5d24f = [];
  structs = utility::getStructArray("CAPRICORN_ROOF_EMP_AFTERMATH_ANIMNODE");

  foreach(struct in structs) {
    animstruct = spawnStruct();
    animstruct.origin = struct.origin;
    animstruct.angles = struct.angles;

    if(!isDefined(level.Capricorn.var_2eb4c8aa45b5d24f)) {
      level.Capricorn.var_2eb4c8aa45b5d24f = [];
    }

    level.Capricorn.var_2eb4c8aa45b5d24f[level.Capricorn.var_2eb4c8aa45b5d24f.size] = animstruct;
  }
}

function private function_d21ac8a362d33520(player) {
  self notify(#"hash_5b6262ff4bef27da", player);
}

function private function_42b55b00d28cfcfa() {
  foreach(i, player in level.players) {
    if(player.sessionstate == "playing") {
      node = player function_b85573967c71e096();
      node thread function_1532f9de4e3bbeb(player, i + 1);
    }
  }

  scene_struct = utility::getStruct("sat_scene_cin_roof_emp_aftermath", "targetname");
  scene_struct scene::init(undefined, "init");
  thread function_724dde5d79a7d5a8();
  scene_struct scene::play();
}

function private function_724dde5d79a7d5a8() {
  var_2b2387af150b2de1 = getentitylessscriptablearray("emp_emissivestodark_blocker_1", "targetname");

  foreach(blocker in var_2b2387af150b2de1) {
    blocker setscriptablepartstate("base", "show");
  }

  wait 0.7;
  var_2b2387af150b2de1 = getentitylessscriptablearray("emp_emissivestodark_blocker_2", "targetname");

  foreach(blocker in var_2b2387af150b2de1) {
    blocker setscriptablepartstate("base", "show");
  }
}

function private function_1532f9de4e3bbeb(player, index) {
  player emp_debuff::play_emp_scramble(5);
  player ob_story_mission_utils::function_ecffad6077c8f9dc();
  player thread function_b42677d88ed540a7();
  var_feef854589716f7c = {
    #angles: self.angles, #origin: self.origin
  };
  var_feef854589716f7c scene::play([player], undefined, "sat_cin_cap_590_roji_emp_aftermath_plr0" + index);
  player ob_story_mission_utils::function_ecffad6077c8f9dc(0);
  level utility::flag_set("flag_emp_animation_completed");
}

function private function_b42677d88ed540a7() {
  hud_util::fade_out(0.6, "white");
  hud_util::fade_in(0.3, "white");
}

function private function_ad1d3564ef4568ef() {
  self notify(#"hash_48acd4b853006253");
}

function private function_7ea08d35d1c4c975() {
  scene_struct = utility::getStruct("sat_scene_cin_roof_emp_aftermath_crash", "targetname");
  scene_struct scene::init(undefined, "init");
  scene_struct scene::play();
}

function private function_b85573967c71e096() {
  var_bb1782bd98627ce4 = [];

  foreach(struct in level.Capricorn.var_2eb4c8aa45b5d24f) {
    if(!struct.taken) {
      if(!isDefined(var_bb1782bd98627ce4)) {
        var_bb1782bd98627ce4 = [];
      }

      var_bb1782bd98627ce4[var_bb1782bd98627ce4.size] = struct;
    }
  }

  node = function_47c86977a18df38b(var_bb1782bd98627ce4, self.origin);
  node.taken = 1;
  return node;
}

function private player_setup(player) {
  activity_instance = self;
  utility::callsharedfunc(#"gametype", #"hash_b64530c1428fda8", player);
}

function private function_b4ca9b1a0d3cedc6(requestid, activity_instance, agent) {
  level utility::flag_set("flag_roof_enemies_spawned");
}

function private function_4aa986bfb04b4c9c(params) {
  agent = params.agent;

  if(params.agent.agent_type != "actor_sat_ob_enemy_guild_bot") {
    return;
  }

  agent.goalheight = 160;
}

function init_debug() {
  setdevdvarifuninitialized(@ "hash_e037142d1530de43", "<dev string:x56>");

  if(getdvarint(@ "hash_e037142d1530de43") == 1) {
    thread function_d862238511f1842f();
    level utility::flag_wait("<dev string:x58>");
  }

  setdevdvarifuninitialized(@ "hash_cb0ba8768e329fe6", "<dev string:x56>");

  if(getdvarint(@ "hash_cb0ba8768e329fe6") == 1) {
    thread function_86ddd704b5e64ad2();
    level utility::flag_wait("<dev string:x7b>");
  }
}

function private function_d862238511f1842f() {
  var_cc9dbb3fbaaec44e = utility::getStruct("<dev string:xa2>");
  var_7bd10fc3c6f52559 = ob_story_mission_utils::function_b9cb179f9577f32a(var_cc9dbb3fbaaec44e.origin + (0, -1.2, 16));
  interact = interaction::register_interact(var_cc9dbb3fbaaec44e.origin, 64, &function_3d464d6530620652, &"sat_ob_story_missions_capricorn/ob_capricorn_roof_emp_interact_title");
  interact setCursorHint("<dev string:xbe>");

  while(true) {
    interact waittill(#"hash_5b6262ff4bef27da", player);
  }
}

function private function_86ddd704b5e64ad2() {
  var_cc9dbb3fbaaec44e = utility::getStruct("<dev string:xa2>");
  var_7bd10fc3c6f52559 = ob_story_mission_utils::function_b9cb179f9577f32a(var_cc9dbb3fbaaec44e.origin + (0, -1.2, 16));
  interact = interaction::register_interact(var_cc9dbb3fbaaec44e.origin, 64, &function_34375cda041dd88f, &"sat_ob_story_missions_capricorn/ob_capricorn_roof_emp_interact_title");
  interact setCursorHint("<dev string:xbe>");

  while(true) {
    interact waittill(#"hash_5b6262ff4bef27da", player);
  }
}

function private function_34375cda041dd88f(player) {
  function_71b9317cae9caab6();
  function_42b55b00d28cfcfa();
  function_ad1d3564ef4568ef();
  self notify(#"hash_5b6262ff4bef27da", player);
}

function private function_71b9317cae9caab6() {
  foreach(struct in level.Capricorn.var_2eb4c8aa45b5d24f) {
    struct.taken = 0;
  }
}

function private function_a5e0c592d279cd93() {
  wait 5;

  if(isDefined(self.var_9c4a0b2cae577c1b[level.var_966950a5c19422d])) {
    namespace_76de21d55cf80789::function_46dadc3aca2ffac0(level.var_966950a5c19422d, 0);
  }

  foreach(agent in level.agentarray) {
    if(isalive(agent) && !agent.invulnerable) {
      agent kill();
    }
  }
}

function private function_dea7ad8bd71c25bf(var_766cc29b747bd0df = 0) {
  foreach(agent in level.agentarray) {
    if(isalive(agent) && (!agent.ishaywire || var_766cc29b747bd0df)) {
      agent function_4d82cb54d4271444();
    }
  }
}

function private function_efdd2abf510c9c42() {
  wait 0.5;

  while(level.agentarray.size > 0) {
    function_dea7ad8bd71c25bf();
    wait 0.25;
  }
}

function private function_4d82cb54d4271444() {
  agent = self;
  var_ed2c165091bf4dd5 = spawnStruct();
  agent emp_debuff::clear_emp();

  if(agent.agent_type != "actor_sat_ob_enemy_guild_bot") {
    var_ed2c165091bf4dd5.var_f3b6e148094e7137 = 1;
  }

  agent.stunduration = 99999;
  agent dodamage(1, agent.origin);
  var_ed2c165091bf4dd5.victim = agent;
  var_ed2c165091bf4dd5.inflictor = level.players[0];
  var_ed2c165091bf4dd5.objweapon = makeweapon("shock_stick_mp");
  var_ed2c165091bf4dd5.var_b688bbdf5036e88e = 1000000;
  var_ed2c165091bf4dd5.attacker = var_ed2c165091bf4dd5.inflictor;
  var_ed2c165091bf4dd5.var_d7e160d46b65574f = agent.health;
  shock_stick::function_d030392726991e97(var_ed2c165091bf4dd5);
}

function private function_d44ee0df813009eb() {
  foreach(player in level.players) {
    player ob_gametype_story_mission::function_53bd6710a606e0a();
    player setstance("stand");
  }
}