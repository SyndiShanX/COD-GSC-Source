/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_b33af2a8ff1f566.gsc
*********************************************/

#using script_1369f66fa8958a74;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using script_33603468db56cdce;
#using scripts\mp\agents\agent_utils.gsc;
#using script_3d4b3584d0660f20;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using script_72c560c01b74f3db;
#using script_b6e1b91bd537d5b;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_leo\mp_sat_ob_leo_audio;

#namespace namespace_1d74227ab4ba1dee;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_227b1b67e1d09291", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LEO_FACILITY_ESCAPE_2";
  activity_common::registeractivitytype("OB_LEO_FACILITY_ESCAPE_2", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_ESCAPE_2", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_ESCAPE_2", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_ESCAPE_2", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_LEO_FACILITY_ESCAPE_2");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_b8e87ef2531c038d();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  activity_instance thread function_f562370c7ae0ebe6();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function player_joined_activity(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;

  foreach(player in player_list) {
    activity_instance thread player_setup(player);
  }
}

function function_7b253d2a921e4cbd() {}

function player_setup(player) {
  activity_instance = self;
}

function function_b8e87ef2531c038d() {
  thread namespace_4fae4dbdcfe7db94::function_5bc972408ebad07a();
  thread namespace_4fae4dbdcfe7db94::function_81942b7272d9ec15();
  thread namespace_fc92da645acfbbdc::function_1b86168fadcfb49d();
  namespace_4fae4dbdcfe7db94::unlock_door("central_to_lower_atrium_door");
  namespace_4fae4dbdcfe7db94::function_2194005ccd8c127c("presentation_ff", "targetname", 1);
  level utility::flag_set("flag_leo_cradle_cinematic_done");
}

function function_f562370c7ae0ebe6() {
  activity_instance = self;
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_facility_escape_2_weapon", "facility_to_jungle_complete", 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_facility_escape_2_equipment", "facility_to_jungle_complete", 1);
  utility::exploder("facility_cradle_volumes");
  hwconfiguratoraddasset(%"hw_sat_ob_fogheightmapfade_1");
  level thread namespace_a350a26c6d662a6a::function_f2fc2090f6576eb7("cradle_pocket", "facility_escape_2_complete");
  thread function_3b70fe1733b8b404();
  level thread namespace_9ecaa3f24c4e395f::function_5a618ffb1ca251c4();
  thread function_296f4c69c349b163();
  thread function_785898626665d28d();
  level thread function_2c486e2d2f272ea2();
  level thread namespace_ffc8435b0f244783::function_a39a0388f4ec2164();

  foreach(player in level.players) {
    player thread namespace_ffc8435b0f244783::function_2d9c65b845cabe3f();
  }

  level thread namespace_ffc8435b0f244783::function_b278cdf47d285895();
  struct = utility::getStruct("facility_to_jungle_door_interact");
  prompt = gameobjects::createhintobject(struct.origin, "HINT_BUTTON", undefined, &"mp_dmz_locks/unlock_door");
  prompt waittill(#"trigger", var_9d64a5e2cee72c8f);
  prompt delete();
  activity_instance_common::endactivity(self, 1);
  level utility::flag_set("facility_escape_2_complete");
}

function function_3b70fe1733b8b404() {
  namespace_4fae4dbdcfe7db94::unlock_door("cradle_to_central_door");
  namespace_4fae4dbdcfe7db94::unlock_door("central_to_cradle_door");
  namespace_4fae4dbdcfe7db94::unlock_door("atrium_to_nic_door");
  namespace_4fae4dbdcfe7db94::lock_door("central_to_junction_door");
}

function function_296f4c69c349b163() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_666156606a773abe");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "facility_to_jungle_door_interact", undefined, "", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
  level utility::flag_wait("facility_escape_2_complete");
  namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d("facility_to_jungle_door_interact");
}

function function_785898626665d28d() {
  thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", 3, undefined, level.players, undefined, undefined, 1);
  level utility::flag_set("flag_central_escape_encounter_start");
  namespace_4fae4dbdcfe7db94::open_door("cradle_to_central_door");
  namespace_4fae4dbdcfe7db94::close_door("central_to_lower_atrium_door");
  thread function_c0e3892e8c083bd4();
  facility_atrium_escape_encounter_start_trig = getEnt("facility_atrium_escape_encounter_start_trig", #targetname);
  facility_atrium_escape_encounter_start_trig waittill(#"trigger");
  level utility::flag_set("flag_atrium_escape_encounter_start");
  central_escape_enemies = ai_spawn_director::get_ai_group_ai("central_escape");
  utility::array_thread(central_escape_enemies, &function_5c104d56b85e4b45);

  foreach(agent in level.var_a097d876fa75a3c0) {
    agent utility::delaythread(0.5, &agent_utils::despawnagent);
  }

  level.var_1e12fea40b4e667f = [];
  level.var_ee89b32a6f8a05ad = namespace_76de21d55cf80789::function_92b671064b0b1ce2("encounter_facility_atrium_escape", 1, 1, 1, 1);
  function_ef57f478f96b050c(level.var_ee89b32a6f8a05ad, 1);
  ai_spawn_director::function_71b3c575c1426546(level.var_ee89b32a6f8a05ad, &function_3357cddf7a30c211);
  ai_spawn_director::function_a49c35b72d6b6fea(level.var_ee89b32a6f8a05ad, &function_1ab65bcc251602db);
  facility_atrium_exit_encounter_start_trig = getEnt("facility_atrium_exit_encounter_start_trig", #targetname);
  facility_atrium_exit_encounter_start_trig waittill(#"trigger");
  level utility::flag_set("flag_escape_2_player_near_nic_exit");
  level notify(#"hash_d954a06bbae194");
  level utility::flag_wait("flag_escape_2_player_in_trippy_hall");
  thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", 3, undefined, level.players, undefined, undefined, 1);
}

function function_c0e3892e8c083bd4() {
  level endon(#"flag_atrium_escape_encounter_start");
  trig_escape_2_cradle_spawns = getnoentvolumearray("trig_escape_2_cradle_spawns", "targetname");

  foreach(trigger in trig_escape_2_cradle_spawns) {
    trigger childthread function_7808ee1ba4ed5c8b();
  }
}

function function_7808ee1ba4ed5c8b() {
  self waittill(#"trigger", player);

  if(utility::flag("flag_central_escape_enemies_spawned")) {
    level utility::flag_set("flag_central_escape_enemies_spawned_2");
  }

  level utility::flag_set("flag_central_escape_enemies_spawned");
  thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("light", 3, undefined, player, undefined, undefined, 1);
  ai_spawn_director::spawn_targetname(self.target);
}

function function_2133fa661d07f825(requestid, activity_instance, agent) {
  level utility::flag_set("flag_cradle_escape_enemies_spawned");
}

function function_3eac3332e4bbe7cc(requestid, instance, agent, ai_data) {
  agent waittill(#"death");
}

function function_29a8630fbdc656eb(requestid, activity_instance, agent) {
  level utility::flag_set("flag_central_escape_enemies_spawned");
}

function function_a090fe03996688fa(requestid, instance, agent, ai_data) {
  level.var_a097d876fa75a3c0[level.var_a097d876fa75a3c0.size] = agent;
}

function function_bc2506402100f7c9(requestid, activity_instance, agent) {
  if(utility::flag("flag_central_escape_wave_2_spawned")) {
    return;
  }

  level.var_a097d876fa75a3c0 = utility::array_removedead_or_dying(level.var_a097d876fa75a3c0);

  if(level.var_a097d876fa75a3c0.size < 4) {
    iprintln("enemies retreat to exit");
    function_45b6bba3f9b64180();
  }
}

function function_45b6bba3f9b64180() {
  exit_struct = utility::getStruct("central_escape_exit");

  foreach(agent in level.var_a097d876fa75a3c0) {
    agent setgoalpos(exit_struct.origin);
  }
}

function function_5c104d56b85e4b45() {
  if(isalive(self)) {
    self.nocorpse = 1;
    playFX(level._effect["menendez_disappear"], self.origin);
    utility::delaythread(0.5, &agent_utils::despawnagent);
  }
}

function function_29c3b5420de396c4(requestid, userdata, var_ed6db8a39c3296d8) {
  iprintln("central escape encounter complete!");
}

function function_3357cddf7a30c211(requestid, instance, agent, ai_data) {
  level.var_1e12fea40b4e667f[level.var_1e12fea40b4e667f.size] = agent;
  agent.goalradius = 32;

  if(isDefined(ai_data.script_noteworthy)) {
    if(issubstr(ai_data.script_noteworthy, "axis")) {
      agent.team = "team_hundred_ninety_four";
      thread function_e92c4aef9cd70707(agent);
    } else {
      thread function_d12fa5dffded4bd9(agent);
    }
  }

  self waittill(#"death");
}

function function_e92c4aef9cd70707(agent) {
  agent endon(#"death");

  while(true) {
    wait randomintrange(1, 90);
    namespace_9ecaa3f24c4e395f::function_115cf73d8205c888(agent);
  }
}

function function_d12fa5dffded4bd9(agent) {
  agent endon(#"death");

  while(true) {
    wait randomintrange(1, 90);
    namespace_9ecaa3f24c4e395f::function_8532b0cfc0c248a(agent);
  }
}

function function_1ab65bcc251602db(requestid, userdata, var_ed6db8a39c3296d8) {
  iprintln("atrium escape encounter complete!");
}

function function_322fa8616d3dfa2c(requestid, activity_instance, agent) {
  level utility::flag_set("flag_exit_enemies_spawned");
}

function function_b3f5559a48254a9d() {
  var_97167ef1b029e907 = utility::getStructArray("facility_exit_glass_structs");

  foreach(struct in var_97167ef1b029e907) {
    glassradiusdamage(struct.origin, 32, 100, 100);
  }

  if(level.players.size > 2) {
    var_97167ef1b029e907 = utility::getStructArray("facility_exit_glass_structs_large");

    foreach(struct in var_97167ef1b029e907) {
      glassradiusdamage(struct.origin, 32, 100, 100);
    }
  }
}

function function_2c486e2d2f272ea2() {
  thread function_3307255ab7764fe2();
  thread function_3307245ab7764daf();
  thread function_c4cf6e1de3f91be6();
  thread function_ec47731f9722ec13();
  thread function_3494db934758fd7();
  thread function_b2d86fe4ea908c9f();
  thread function_18d90a2669e67435();
  thread function_fb566efe71c93a71();
  thread function_e84cd96a54f9c4e6();
  thread function_3307235ab7764b7c();
  thread function_209c8a6771cc0eb8();
  thread function_16c2dab2ae7ac119();
}

function function_3307255ab7764fe2() {
  scene_struct = utility::getStruct("scene_sat_cin_leo_post_cradle_a", "targetname");
  scene_struct scene::add_spawn_function(&function_6ad912f40e2c66ad, "Types_Actor");
  scene_struct thread function_4c70ba7d6667dea7();
  level utility::flag_wait("flag_leo_cradle_cinematic_done");
  scene_struct scene::play();
}

function function_3307245ab7764daf() {
  scene_struct = utility::getStruct("scene_sat_cin_leo_post_cradle_b", "targetname");
  scene_struct scene::add_spawn_function(&function_6ad912f40e2c66ad, "Actor 1");
  scene_struct scene::add_spawn_function(&function_d2960bc5eaeca563, "Actor 2");
  scene_struct thread function_4c70ba7d6667dea7();
  level utility::flag_wait("flag_atrium_escape_encounter_start");
  scene_struct scene::play();
}

function function_c4cf6e1de3f91be6() {
  scene_struct = utility::getStruct("sat_ai_leo_post_cradle_01_stairs_roll", "targetname");
  scene_struct scene::add_spawn_function(&function_d2960bc5eaeca563, "guild_soldier_02");
  scene_struct scene::add_spawn_function(&function_c832aa2460fc261c, "guild_soldier_02");
  scene_struct thread function_4c70ba7d6667dea7();
  level utility::flag_wait("flag_atrium_escape_encounter_start");
  scene_struct scene::play(undefined, "intro");
}

function function_ec47731f9722ec13() {
  scene_struct = utility::getStruct("sat_ai_leo_post_cradle_02_front_balcony_death", "targetname");
  scene_struct scene::add_spawn_function(&function_d2960bc5eaeca563, "guild_soldier_01");
  scene_struct thread function_4c70ba7d6667dea7();
  level utility::flag_wait("flag_atrium_escape_encounter_start");
  scene_struct thread scene::play(undefined, "idle");
  sat_ai_leo_post_cradle_02_front_balcony_death = getEnt("sat_ai_leo_post_cradle_02_front_balcony_death", #targetname);
  sat_ai_leo_post_cradle_02_front_balcony_death waittill(#"trigger");
  scene_struct scene::play(undefined, "intro");
}

function function_3494db934758fd7() {
  scene_struct = utility::getStruct("sat_ai_leo_post_cradle_02_back_exit_fight_guild_soldiers", "targetname");
  scene_struct scene::add_spawn_function(&function_6ad912f40e2c66ad, "guild_soldier_01");
  scene_struct scene::add_spawn_function(&function_d2960bc5eaeca563, "guild_soldier_02");
  scene_struct thread function_4c70ba7d6667dea7();
  level utility::flag_wait("flag_atrium_escape_encounter_start");
  scene_struct scene::play();
}

function function_b2d86fe4ea908c9f() {
  scene_struct = utility::getStruct("sat_ai_leo_post_cradle_02_front_kick_stairs", "targetname");
  scene_struct scene::add_spawn_function(&function_d2960bc5eaeca563, "guild_soldier_01");
  scene_struct scene::add_spawn_function(&function_6ad912f40e2c66ad, "guild_soldier_03");
  scene_struct scene::add_spawn_function(&function_c832aa2460fc261c, "guild_soldier_03");
  scene_struct thread function_4c70ba7d6667dea7();
  level utility::flag_wait("flag_atrium_escape_encounter_start");
  scene_struct thread scene::play(undefined, "idle");
  wait 1;
  guild_soldier_01 = scene_struct scene::get_entity("guild_soldier_01");
  guild_soldier_01 endon(#"death");
  scene_struct scene::play(undefined, "intro");
  scene_struct thread scene::play(guild_soldier_01, "loop");
}

function function_18d90a2669e67435() {
  scene_struct = utility::getStruct("sat_ai_leo_post_cradle_02_loop_fight_guild_soldiers", "targetname");
  scene_struct scene::add_spawn_function(&function_d2960bc5eaeca563, "guild_soldier_01");
  scene_struct scene::add_spawn_function(&function_6ad912f40e2c66ad, "guild_soldier_02");
  scene_struct scene::add_spawn_function(&function_c832aa2460fc261c, "guild_soldier_02");
  scene_struct thread function_4c70ba7d6667dea7();
  level utility::flag_wait("flag_atrium_escape_encounter_start");
  scene_struct scene::play();
}

function function_fb566efe71c93a71() {
  scene_struct = utility::getStruct("sat_ai_leo_post_cradle_02_front_balcony_throw", "targetname");
  scene_struct scene::add_spawn_function(&function_d2960bc5eaeca563, "guild_soldier_01");
  scene_struct thread function_4c70ba7d6667dea7();
  level utility::flag_wait("flag_atrium_escape_encounter_start");
  scene_struct thread scene::play(undefined, "idle");
  sat_ai_leo_post_cradle_02_front_balcony_throw = getEnt("sat_ai_leo_post_cradle_02_front_balcony_death", #targetname);
  sat_ai_leo_post_cradle_02_front_balcony_throw waittill(#"trigger");
  wait 2;
  scene_struct scene::play(undefined, "intro");
}

function function_e84cd96a54f9c4e6() {
  scene_struct = utility::getStruct("sat_ai_leo_post_cradle_02_front_desk_fight_guild_soldier", "targetname");
  scene_struct scene::add_spawn_function(&function_d2960bc5eaeca563, "guild_soldier_attacker_01");
  scene_struct scene::add_spawn_function(&function_6ad912f40e2c66ad, "guild_soldier_victim_02");
  scene_struct scene::add_spawn_function(&function_c832aa2460fc261c, "guild_soldier_victim_02");
  scene_struct thread function_4c70ba7d6667dea7();
  level utility::flag_wait("flag_atrium_escape_encounter_start");
  scene_struct thread scene::play(undefined, "loop_idle");
  sat_ai_leo_post_cradle_02_front_desk_fight_guild_soldier = getEnt("sat_ai_leo_post_cradle_02_front_desk_fight_guild_soldier", #targetname);
  sat_ai_leo_post_cradle_02_front_desk_fight_guild_soldier waittill(#"trigger");
  scene_struct thread scene::play(undefined, "desk_fight_event");
}

function function_3307235ab7764b7c() {
  scene_struct = utility::getStruct("scene_sat_cin_leo_post_cradle_c", "targetname");
  scene_struct scene::add_spawn_function(&function_6ad912f40e2c66ad, "Actor 1");
  scene_struct scene::add_spawn_function(&function_d2960bc5eaeca563, "Actor 2");
  scene_struct thread function_4c70ba7d6667dea7();
  level utility::flag_wait("flag_atrium_escape_encounter_start");
  scene_struct scene::play();
}

function function_16c2dab2ae7ac119() {
  scene_struct = utility::getStruct("sat_ai_leo_post_cradle_02_back_stairs_push", "targetname");
  scene_struct scene::add_spawn_function(&function_d2960bc5eaeca563, "guild_soldier_01");
  scene_struct scene::add_spawn_function(&function_6ad912f40e2c66ad, "guild_soldier_02");
  scene_struct scene::add_spawn_function(&function_c832aa2460fc261c, "guild_soldier_02");
  scene_struct thread function_4c70ba7d6667dea7();
  level utility::flag_wait("flag_atrium_escape_encounter_start");
  scene_struct thread scene::play(undefined, "idle");
  sat_ai_leo_post_cradle_02_back_stairs_push = getEnt("sat_ai_leo_post_cradle_02_back_knock_off", #targetname);
  sat_ai_leo_post_cradle_02_back_stairs_push waittill(#"trigger");
  scene_struct scene::play(undefined, "intro");
}

function function_209c8a6771cc0eb8() {
  scene_struct = utility::getStruct("sat_ai_leo_post_cradle_02_back_knock_off", "targetname");
  scene_struct scene::add_spawn_function(&function_d2960bc5eaeca563, "guild_soldier_01");
  scene_struct scene::add_spawn_function(&function_6ad912f40e2c66ad, "guild_soldier_02");
  scene_struct scene::add_spawn_function(&function_c832aa2460fc261c, "guild_soldier_01");
  scene_struct scene::add_spawn_function(&function_c832aa2460fc261c, "guild_soldier_02");
  scene_struct thread function_4c70ba7d6667dea7();
  level utility::flag_wait("flag_atrium_escape_encounter_start");
  scene_struct thread scene::play(undefined, "idle");
  sat_ai_leo_post_cradle_02_back_knock_off = getEnt("sat_ai_leo_post_cradle_02_back_knock_off", #targetname);
  sat_ai_leo_post_cradle_02_back_knock_off waittill(#"trigger");
  scene_struct scene::play(undefined, "intro");
}

function function_c832aa2460fc261c() {
  utility::ent_flag_wait("scene_active");
  utility::function_adae3a467e19ce3("scene_active");
  enemies = getaiarray();
  var_84a51ca8ef81ff68 = sortbydistance(enemies, self.origin);

  if(isDefined(var_84a51ca8ef81ff68[0])) {
    self kill(var_84a51ca8ef81ff68[0].origin, var_84a51ca8ef81ff68[0]);
    return;
  }

  self kill();
}

function function_6ad912f40e2c66ad() {
  self endon(#"death");
  self.ignoreme = 1;
  self.team = "team_hundred_ninety";
  self.var_24954f14e27b448d = 0;
  self.var_4d3dee2aa67fa6a0 = 0;
  self.var_38a06ee92c60ee9e = 0;
  thread function_4615c478a16984c0();
  utility::ent_flag_wait("scene_active");
  var_bf1316595b384341 = self.health;
  self.health = 10;
  utility::function_adae3a467e19ce3("scene_active");
  self.health = var_bf1316595b384341;
  self.ignoreme = 0;
  self.var_24954f14e27b448d = 1;
}

function function_d2960bc5eaeca563() {
  self endon(#"death");
  self.ignoreme = 1;
  self.team = "team_hundred_ninety_four";
  self.var_24954f14e27b448d = 0;
  self.var_4d3dee2aa67fa6a0 = 0;
  self.var_38a06ee92c60ee9e = 0;
  thread function_4615c478a16984c0();
  utility::ent_flag_wait("scene_active");
  var_bf1316595b384341 = self.health;
  self.health = 10;
  utility::function_adae3a467e19ce3("scene_active");
  self.health = var_bf1316595b384341;
  self.ignoreme = 0;
  self.var_24954f14e27b448d = 1;
}

function function_4615c478a16984c0() {
  self waittill(#"death");
}

function function_ac11773f729aad5f() {
  self.ignoreme = 1;
}

function function_4c70ba7d6667dea7() {
  level utility::flag_wait("facility_escape_2_complete");
  scene::cleanup(1);
}