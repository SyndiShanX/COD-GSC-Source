/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_124206cccb12e297.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_21f6168ac622f17e;
#using script_2a9058c1321cd25d;
#using scripts\mp\agents\agent_utils.gsc;
#using script_3983f3b363231b04;
#using script_3baaedef64f29ab7;
#using script_5fe72c07c7c7fc91;
#using script_636bd827a012af12;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\laststand;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\supers;

#namespace namespace_93364dffc281db19;

function private autoexec __init__system__() {
  system::register(#"hash_3d8b7fed16c022f1", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_GEMINI_PRISON_UNDERGROUND";
  activity_common::registeractivitytype("OB_GEMINI_PRISON_UNDERGROUND", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_PRISON_UNDERGROUND", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_PRISON_UNDERGROUND", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_PRISON_UNDERGROUND", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_GEMINI_PRISON_UNDERGROUND");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_f38ca37dae8cfd84();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance function_91ec33041252e815();
  activity_instance_common::endactivity(activity_instance, 1);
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
    activity_instance thread function_79b8abf8e4fc66a3(player);
  }
}

function function_f38ca37dae8cfd84() {
  activity_instance = self;
  namespace_3e6626bdf8d0fbba::function_34a3d0cff5de2d7d();
  namespace_3e6626bdf8d0fbba::function_dfcbf5f9b3b2e6a0();
}

function function_91ec33041252e815() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  level utility::flag_set("flag_prison_underground_weapon_up");
  level.var_d53163b0ef2a4488 = 1;
  activity_instance childthread namespace_e4f4a2557fbf8285::function_bd2f50e757cc2fdc();
  activity_instance function_388a6b1bc5c5567f();
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_underground_weapon", "flag_trig_prison_minecarts_player_reached_end", 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_prison_underground_equipment", undefined, 1);
  activity_instance thread namespace_60d9b3cbf41663fe::function_faa67b2e7f82331a();
  activity_instance thread namespace_3e6626bdf8d0fbba::function_139e7e4c5feaaa9d();
  activity_instance thread ob_story_mission_utils::function_e6799e9a19df2365("s_prison_underground_cache");
  level thread namespace_3e6626bdf8d0fbba::function_178de2439c77b626();
  activity_instance thread function_d37912b810e7f7d4();
  level thread function_ecd3bffc0ceeaed9();
  activity_instance thread function_68874b089adab674();
  waitframe();
  activity_instance thread function_cc8a4fe130f2f402();
  waitframe();
  activity_instance thread function_a74cbb8f91b1db0();
  activity_instance thread function_1e26fb6a1c64dff8();
  level utility::flag_wait("flag_underground_completed");
}

function function_1e26fb6a1c64dff8() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  utility::flag_wait_any("flag_prison_underground_soldiers_defeated", "flag_underground_completed");
  activity_instance namespace_2466a4c786927f0a::function_e2faa5709401981e();

  foreach(player in level.players) {
    activity_instance namespace_2466a4c786927f0a::function_8d2c7cac7bed67be(player);
  }

  level.var_38339011e62ddf3c = namespace_2466a4c786927f0a::function_162e972ee20d92ba();
  activity_instance namespace_2466a4c786927f0a::function_f6837de7b194f4a4();
}

function function_388a6b1bc5c5567f() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(threatbiasgroupexists("threatbias_underground_prison_soldier") && threatbiasgroupexists("threatbias_underground_prison_zombie")) {
    return;
  }

  createthreatbiasgroup("threatbias_underground_prison_soldier");
  createthreatbiasgroup("threatbias_underground_prison_zombie");
  setthreatbias("threatbias_underground_prison_zombie", "threatbias_underground_prison_soldier", 48);
}

function function_c2f85bee7d0d5203() {}

function function_79b8abf8e4fc66a3(player) {
  activity_instance = self;

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    player thread namespace_3e6626bdf8d0fbba::function_5e0ec074b46e6e09();
  }

  player thread function_1301da0e8a97b694();
  player thread namespace_3e6626bdf8d0fbba::function_96a0e2a80ed29132("flag_prison_blockade_defeated");
  activity_instance thread function_4d16f4c9a98c1540(player);
}

function private function_1301da0e8a97b694() {
  player = self;
  player val::reset_all("gemini_cabin_barrage");
  player supers_mp::setsuperexpended(0, #"default");

  if(isDefined(player.var_58470909b20d06f7)) {
    player laststand::function_39844c1e879cc048(player.var_58470909b20d06f7);
    player.var_58470909b20d06f7 = undefined;
  }
}

function function_28051c6685f523d4() {
  level endon(#"game_ended");
  vol = getEnt("v_underground_zombies_barrier", #targetname);
  var_678dae76d95010b0 = utility::getStruct("s_underground_gate_allplayers", "targetname");
  n_radius = var_678dae76d95010b0.radius;
  var_d0c13c66bd8004f7 = [];
  var_ed4547f6d2823bb3 = 5;
  var_ed695df6d2aae6cd = 15;
  var_f9073b9a68fe2fe = var_ed4547f6d2823bb3;
  var_9c1a587d29e73dbf = gettime();

  while(true) {
    if(!vol namespace_3e6626bdf8d0fbba::function_73bd7925ab7e8a36()) {
      wait 1;
      var_f9073b9a68fe2fe = var_ed4547f6d2823bb3;
      var_9c1a587d29e73dbf = gettime();
      continue;
    }

    if(gettime() > var_9c1a587d29e73dbf + utility::function_4b74c15943231980(var_ed695df6d2aae6cd)) {
      iprintlnbold("<dev string:x24>");

      utility::flag_set("flag_underground_completed");
      return;
    }

    var_8e07f40ae16b02a1 = 0;
    var_dce79ddf9e318abd = ob_story_mission_utils::function_5d03384bb6625b2e();
    var_d0c13c66bd8004f7 = function_ee2f8b3130d34026(var_678dae76d95010b0.origin, n_radius);

    if(var_d0c13c66bd8004f7.size == var_dce79ddf9e318abd.size) {
      var_8e07f40ae16b02a1 = 3;
    } else if(var_d0c13c66bd8004f7.size > 1) {
      var_8e07f40ae16b02a1 = 2;
    } else if(var_d0c13c66bd8004f7.size > 0) {
      var_8e07f40ae16b02a1 = 1;
    }

    wait 1;

    if(var_8e07f40ae16b02a1 > 0) {
      var_f9073b9a68fe2fe -= var_8e07f40ae16b02a1;
    } else {
      var_f9073b9a68fe2fe = var_ed4547f6d2823bb3;
    }

    if(var_f9073b9a68fe2fe <= 0) {
      iprintlnbold("<dev string:x63>");

      utility::flag_set("flag_underground_completed");
      return;
    }
  }
}

function private function_ee2f8b3130d34026(v_origin, n_distance = 2048, var_6b553f8d178bee38 = 60) {
  var_d0c13c66bd8004f7 = [];
  var_dce79ddf9e318abd = ob_story_mission_utils::function_5d03384bb6625b2e();

  for(i = 0; i < var_dce79ddf9e318abd.size; i++) {
    player = var_dce79ddf9e318abd[i];

    if(player function_24875e209fe0726(v_origin, n_distance, var_6b553f8d178bee38)) {
      var_d0c13c66bd8004f7 = arraycombineunique(var_d0c13c66bd8004f7, [player]);
    }
  }

  return var_d0c13c66bd8004f7;
}

function private function_24875e209fe0726(v_origin, n_distance = 2000, var_6b553f8d178bee38 = 60) {
  if(n_distance && distancesquared(self.origin, v_origin) > squared(n_distance)) {
    return false;
  }

  if(utility::within_fov(self getEye(), self.angles, v_origin, cos(var_6b553f8d178bee38))) {
    return true;
  }

  return false;
}

function function_4d06fd5e4fa2ba68() {}

function private function_68874b089adab674() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  var_5ddb04f54e01ecc7 = getnodearray("nd_allyzombie_minecarts_exposed", #targetname);

  if(!isDefined(level.var_c5fdbf7b47e210ae)) {
    level.var_c5fdbf7b47e210ae = spawnStruct();

    if(!isDefined(level.var_c5fdbf7b47e210ae.ai_array)) {
      level.var_c5fdbf7b47e210ae.ai_array = [];
    }
  }

  activity_instance thread function_c4ef71ce40b1dba3("sat_sm04_gemini_ai_encounter_underground_allyzombies_lower_prio", var_5ddb04f54e01ecc7, 20);
  wait 1;
  activity_instance thread function_c4ef71ce40b1dba3("sat_sm04_gemini_ai_encounter_underground_allyzombies_initial", var_5ddb04f54e01ecc7, 20);
  wait 1;
  activity_instance thread function_c4ef71ce40b1dba3("sat_sm04_gemini_ai_encounter_underground_allyzombies_lower_prio2", var_5ddb04f54e01ecc7, 15);
  wait 1;
  activity_instance thread function_c4ef71ce40b1dba3("sat_sm04_gemini_ai_encounter_underground_allyzombies_lower_prio3", var_5ddb04f54e01ecc7, 15);
}

function private function_c4ef71ce40b1dba3(var_7041d95e5cefc289, var_5ddb04f54e01ecc7, var_939a6122b3f49ea1 = 15) {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  request_id = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_7041d95e5cefc289, 0, 1, 1, 2);
  namespace_76de21d55cf80789::function_52d1342183200a8f(request_id, &function_9a2d708d8aaa92e5, var_5ddb04f54e01ecc7);
  namespace_76de21d55cf80789::function_dcf6bdb6ee9d1ca0(request_id, &function_3123fdcf24fc2916);
  namespace_76de21d55cf80789::function_d33de057e760c97b(request_id, &function_1b4b50b33be3d324);

  while(!utility::flag("flag_underground_completed")) {
    var_6328a8d099c428c = getaicount();

    if(var_6328a8d099c428c <= var_939a6122b3f49ea1) {
      namespace_76de21d55cf80789::function_48582991402cac50(request_id, 1);
      break;
    }

    wait 1;
  }
}

function private function_a74cbb8f91b1db0() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  level utility::flag_wait("flag_trig_prison_underground_cells_approach");
  var_a04bb2ee5a102c01 = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2("sat_sm04_ai_encounter_underground_running_zombies_01", 0, 1, 1, 2);
  namespace_76de21d55cf80789::function_52d1342183200a8f(var_a04bb2ee5a102c01, &function_9a2d708d8aaa92e5);
  namespace_76de21d55cf80789::function_d33de057e760c97b(var_a04bb2ee5a102c01, &function_1b4b50b33be3d324);
  namespace_76de21d55cf80789::function_48582991402cac50(var_a04bb2ee5a102c01, 1);
}

function private function_d37912b810e7f7d4() {
  activity_instance = self;
  activity_instance thread namespace_3e6626bdf8d0fbba::function_b2e3b9ccdce5ec87("scene_prison_underground_ascent_feeding_zmb", undefined, undefined, undefined, "flag_trig_prison_minecarts_player_reached_midpoint");
  var_704f37bf85217934 = utility::getStructArray("scene_prison_underground_ascent_feeding_zmb", "targetname");

  foreach(index, s_scene in var_704f37bf85217934) {
    s_scene thread function_baad9ce773d11e4c(index, "flag_trig_prison_minecarts_player_reached_midpoint");
  }
}

function private function_baad9ce773d11e4c(index, flag_endon) {
  level endon(#"game_ended");
  var_12aadf5d8bbfdafd = createnavobstaclebybounds(self.origin, (32, 32, 32), (0, 0, 0));
  utility::waittill_any_ents(self, "scene_zombie_action", level, flag_endon);
  destroynavobstacle(var_12aadf5d8bbfdafd);
}

function private function_9a2d708d8aaa92e5(requestid, instance, agent, data) {
  level endon(#"game_ended");
  agent endon(#"death");
  agent thread namespace_3e6626bdf8d0fbba::function_7653e4bbe774fb50(level.var_c5fdbf7b47e210ae);
  agent namespace_3e6626bdf8d0fbba::function_376f4cf6d212ef9b(5, 6000);

  if(threatbiasgroupexists("threatbias_underground_prison_zombie")) {
    agent setthreatbiasgroup("threatbias_underground_prison_zombie");
  }

  agent childthread namespace_3e6626bdf8d0fbba::function_11266ff8ae084f14("flag_trig_prison_underground_cells_approach");
  utility::flag_wait("flag_prison_underground_soldiers_defeated");
  var_a8e62752ce428692 = getEnt("v_underground_zombies_barrier", #targetname);
  var_bb4c566ae5fb39a5 = getEnt("v_minecarts_soldiers_center", #targetname);

  if(utility::flag("flag_underground_barrier_01_opened")) {
    agent function_dd3b2de3b28ea995(0, var_bb4c566ae5fb39a5);
  } else {
    agent function_dd3b2de3b28ea995(0, var_a8e62752ce428692);
    utility::flag_wait("flag_underground_barrier_01_opened");
    agent clearbtgoal(0);
    waitframe();
    agent function_fa32376aaa88a7a2(var_bb4c566ae5fb39a5.origin, 4000);
    agent function_dd3b2de3b28ea995(0, var_bb4c566ae5fb39a5);
  }

  wait randomfloatrange(0.5, 1.5);
  agent namespace_3e6626bdf8d0fbba::ai_nerf(3, "run");
  agent thread namespace_2466a4c786927f0a::function_7ee00cab3090dfaa(1536, 1);
  agent thread function_4c5663a45060cb3b();

  while(!utility::flag("flag_prison_minecarts_barrier_destroyed") && !utility::flag("flag_prison_minecarts_soldiers_defeated")) {
    var_a97d79fac8e7a1c7 = utility::get_noteworthy_array("prison_minecarts_soldier");
    var_a97d79fac8e7a1c7 = utility::array_removedead_or_dying(var_a97d79fac8e7a1c7, 1);

    if(var_a97d79fac8e7a1c7.size > 0) {
      ai_target = function_47c86977a18df38b(var_a97d79fac8e7a1c7, agent.origin, 6400);

      if(isalive(ai_target) && !ai_target.ignoreme && ai_target.type != "zombie") {
        agent clearbtgoal(0);
        waitframe();
        agent function_f2fdf8ef124744e8(0, ai_target);
        ai_target utility::waittill_notify_or_timeout("death", 10);
        agent clearbtgoal(0);
      }
    }

    wait 1;
  }

  utility::flag_wait("flag_prison_minecarts_barrier_destroyed");
  agent clearbtgoal(0);
  var_69fa372320ed0115 = utility::getStruct("s_prison_armory_entrance_zombie_attractor", "targetname");
  agent function_fa32376aaa88a7a2(var_69fa372320ed0115.origin, 4000);
  agent namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(512, 1024);
}

function private function_4c5663a45060cb3b() {
  level endon(#"game_ended", #"flag_prison_minecarts_soldiers_defeated");

  if(utility::flag("flag_prison_minecarts_soldiers_defeated")) {
    return;
  }

  while(isalive(self)) {
    if(level.players.size > 2) {
      namespace_3e6626bdf8d0fbba::function_f53463c3213de6a1("s_minecarts_breakable_barrier", "flag_prison_minecarts_completed", 20, 10);
      wait randomfloatrange(1, 9);
      continue;
    }

    namespace_3e6626bdf8d0fbba::function_f53463c3213de6a1("s_minecarts_breakable_barrier", "flag_prison_minecarts_completed", 25, 15);
    wait randomfloatrange(5, 15);
  }
}

function private function_3123fdcf24fc2916(requestid, userdata) {
  var_6328a8d099c428c = getaicount();

  if(var_6328a8d099c428c > 20) {
    return false;
  }

  if(utility::flag("flag_underground_completed")) {
    return false;
  }

  return true;
}

function private function_1b4b50b33be3d324(requestid, userdata) {
  if(utility::flag("flag_underground_completed")) {
    return true;
  }

  return false;
}

function function_c64aa62f7150c263() {}

function private function_cc8a4fe130f2f402() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");

  if(!isDefined(level.var_c2a4639960e348fe)) {
    level.var_c2a4639960e348fe = spawnStruct();

    if(!isDefined(level.var_c2a4639960e348fe.ai_array)) {
      level.var_c2a4639960e348fe.ai_array = [];
    }
  }

  activity_instance namespace_3e6626bdf8d0fbba::function_51e3aaef58423855("sat_sm04_gemini_ai_encounter_underground_soldiers", &function_831e5f80b1b841f5, activity_instance, "flag_underground_completed", 2, 0, &function_a83cf708cf5b762, &function_14a5a19ebea017b7);
  waitframe();
  activity_instance childthread function_f9a6d549340d947();
}

function private function_831e5f80b1b841f5(requestid, activity_instance, agent, userdata) {
  level endon(#"game_ended");
  agent endon(#"death");
  agent thread namespace_3e6626bdf8d0fbba::function_7653e4bbe774fb50(level.var_c2a4639960e348fe);

  if(threatbiasgroupexists("threatbias_underground_prison_soldier")) {
    agent setthreatbiasgroup("threatbias_underground_prison_soldier");
  }

  agent.grenadeammo = 0;
  agent.script_noteworthy = "prison_underground_soldier";
  var_95b86e61b2c6a7 = utility::array_random(level.players);

  if(isDefined(var_95b86e61b2c6a7)) {
    agent getenemyinfo(var_95b86e61b2c6a7);
  }

  agent demeanoroverride("combat");
  waitframe();
  agent agent_utils::function_1874e18b42e6d814(&namespace_3e6626bdf8d0fbba::function_cb3d5af3567a0360);
  level utility::flag_wait_any("flag_underground_tunnel", "flag_underground_completed");
  agent namespace_3e6626bdf8d0fbba::ai_nerf();
  agent.var_2c744788eadd47bf = 3;
  wait 1;
  agent namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(512, 1024);
}

function private function_a83cf708cf5b762(requestid, userdata, wavenumber) {
  if(level utility::flag("flag_trig_prison_underground_cells_midpoint")) {
    ai_spawn_director::function_c0dbeea93ba5e2fe(requestid, 0);
    return false;
  }

  if(level utility::flag("flag_prison_underground_soldiers_reinforce")) {
    return true;
  }

  return false;
}

function private function_14a5a19ebea017b7(requestid, userdata) {
  utility::flag_set("flag_prison_underground_soldiers_spawned");
}

function private function_f9a6d549340d947() {
  activity_instance = self;
  utility::flag_wait("flag_prison_underground_soldiers_spawned");
  assert(isDefined(level.var_c2a4639960e348fe), "<dev string:xb2>");

  while(true) {
    waitframe();
    level.var_c2a4639960e348fe namespace_3e6626bdf8d0fbba::function_662bc797edfdfa9d("soldier");

    if(!utility::flag("flag_prison_underground_soldiers_reinforce") && level.var_c2a4639960e348fe.ai_array.size < 3) {
      utility::flag_set("flag_prison_underground_soldiers_reinforce");
      wait 1;
    }

    if(level.var_c2a4639960e348fe.ai_array.size <= 0) {
      break;
    }
  }

  utility::flag_set("flag_prison_underground_soldiers_defeated");

  iprintlnbold("<dev string:xe7>");
}

function function_671e5ee77b95466b() {}

function private function_1de5bf7a075b0ae9(attractor, zombie) {
  if(!isalive(zombie) || !isDefined(attractor)) {
    return false;
  }

  if(zombie utility::ent_flag("scene_active")) {
    return false;
  }

  if(zombie namespace_b76ff2659823e89d::is_crawling()) {
    return false;
  }

  return true;
}

function function_ecd3bffc0ceeaed9() {
  level endon(#"game_ended");
  var_ddbf287e41d23aa3 = 3;
  level thread namespace_60d9b3cbf41663fe::function_48d06e75c2be0143(var_ddbf287e41d23aa3);
  s_underground_breakable_barrier_01 = utility::getStruct("s_underground_breakable_barrier_01", "targetname");
  var_3f29c07af2f6e5e1 = utility::getStructArray("s_underground_breakable_barrier_01_att_point", "targetname");
  utility::flag_wait("flag_prison_underground_soldiers_defeated");
  var_e773fcebdd38c78c = zombie_attractor_manager::add_attractor(s_underground_breakable_barrier_01, 1, 3800, 0, undefined, &function_1de5bf7a075b0ae9, 0, "team_hundred_ninety");
  zombie_attractor_manager::function_a46b4b348405aec3(var_e773fcebdd38c78c, var_3f29c07af2f6e5e1);
  utility::flag_wait("flag_underground_tunnel_exit");
  function_28051c6685f523d4();
  utility::flag_wait("flag_underground_completed");
  var_fc5409dd673d9bca = getEntArray("e_underground_cart_door_static", "targetname");

  foreach(door in var_fc5409dd673d9bca) {
    door hide();
  }

  wait 4;
  level thread function_447d7e7527344ddc();
  utility::flag_set("flag_underground_barrier_01_opened");
  zombie_attractor_manager::remove_attractor(s_underground_breakable_barrier_01);
}

function function_447d7e7527344ddc() {
  var_99f07e23b3035df2 = getEnt("sm_underground_breakable_barrier_01", #targetname);
  var_e3469ba42a2060a = getEnt("sbm_underground_breakable_barrier_01", #targetname);
  var_2306284da47e028e = getEnt("sbm_underground_breakable_barrier_01_damaged", #targetname);

  if(isDefined(var_99f07e23b3035df2)) {
    var_99f07e23b3035df2 delete();
  }

  if(isDefined(var_e3469ba42a2060a)) {
    var_e3469ba42a2060a delete();
  }

  if(isDefined(var_2306284da47e028e)) {
    var_2306284da47e028e delete();
  }
}

function function_115095d40c3a0ddc() {}

function private function_4d16f4c9a98c1540(player) {
  player endon(#"disconnect");
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  foreach(obj_id in activity_instance.var_b8a81212f5cac515) {
    objective_removeclientfrommask(obj_id, player);
  }

  if(!isDefined(player.var_b562cf166ddfb76b)) {
    player.var_b562cf166ddfb76b = spawnStruct();
  }

  ob_story_mission_utils::function_689502f655e7322f("OB_GEMINI_PRISON_UNDERGROUND");
  player.var_b562cf166ddfb76b.obj_id = namespace_3e6626bdf8d0fbba::function_70fecc661764c00a("s_obj_prison_underground_01", player, undefined, undefined, undefined, "active");
  player utility::ent_flag_wait("flag_ent_underground_tunnel_exited");
  var_39c49a5c0ec0e80d = utility::getStruct("s_obj_prison_underground_02", "targetname");
  objidpoolmanager::update_objective_position(player.var_b562cf166ddfb76b.obj_id, var_39c49a5c0ec0e80d.origin + (0, 0, 48));
  level utility::flag_wait_all("flag_underground_barrier_01_opened", "flag_trig_prison_minecarts_player_entered");
  ob_story_mission_utils::function_356faab252b1720a(player.var_b562cf166ddfb76b.obj_id);
}