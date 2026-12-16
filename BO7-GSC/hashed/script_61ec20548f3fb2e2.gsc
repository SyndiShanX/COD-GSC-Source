/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_61ec20548f3fb2e2.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_16d8789bae43669e;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_21f6168ac622f17e;
#using script_2a9058c1321cd25d;
#using script_389453bced5e788e;
#using scripts\mp\agents\agent_utils.gsc;
#using script_3baaedef64f29ab7;
#using script_3edd59d0d3fc3262;
#using script_5fc1b76d5342bc8c;
#using script_5fe72c07c7c7fc91;
#using script_636bd827a012af12;
#using script_648d6db075416416;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using script_bc583bbfb8daf6b;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\hud_util;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\visibility_mode;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\outofbounds;

#namespace namespace_876a8ceeff77ab5c;

function private autoexec __init__system__() {
  system::register(#"hash_200236ef42fe7844", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_GEMINI_PRISON_FINALPUSH";
  activity_common::registeractivitytype("OB_GEMINI_PRISON_FINALPUSH", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_PRISON_FINALPUSH", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_PRISON_FINALPUSH", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_PRISON_FINALPUSH", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_GEMINI_PRISON_FINALPUSH");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_388ba560bdb3d699();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance function_69d44982cacbcf9a();
  namespace_299913de46d0a77::mark_complete(level.players, #"gemini_complete");
  namespace_b451b5202140ccde::completed(level.players);
  activity_instance thread namespace_60d9b3cbf41663fe::function_851e601bc3ae7892();
  level utility::flag_wait("flag_gemini_exfil_igc_complete");

  if(ob::nightmare()) {
    ob_story_mission_utils::function_f20a9fe6c594f5b3(0);

    foreach(player in level.players) {
      player thread hud_util::fade_in(0.5, "black");
      player utility::callsharedfunc(#"hash_561b73e89e879cb7", #"hash_3fa3c8cca94e4308", "gemini");
    }

    origin = (-55664, 4426, -100);
    angles = (0, 130, 0);
    ob_story_mission_utils::function_e1f7ae6f70c4b0c1(origin, angles, undefined, "OB_GEMINI_PRISON_FINALPUSH");
  }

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
    activity_instance thread function_d003d6fa1b77fe70(player);
  }
}

function function_388ba560bdb3d699() {
  activity_instance = self;
  namespace_3e6626bdf8d0fbba::function_34a3d0cff5de2d7d();
  namespace_3e6626bdf8d0fbba::function_dfcbf5f9b3b2e6a0();
  namespace_325e21231ce5a0e0::function_d777c22ec9110368();
  level.onplayerdamaged = &namespace_3e6626bdf8d0fbba::function_24410a0d29b3ba36;
  activity_instance thread namespace_31b2bab150bfb17a::function_e879f3e7b663d371();
  activity_instance thread namespace_325e21231ce5a0e0::function_5e9eddeb41a2b4d7();
}

function function_69d44982cacbcf9a() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  level.var_d53163b0ef2a4488 = 1;

  if(!isDefined(level.var_122bf6634835c678)) {
    level.var_122bf6634835c678 = 0;
  }

  player_list = ob_story_mission_utils::function_5d03384bb6625b2e();
  level callback::add(#"player_spawned", &function_f71d6f2babaf0b7b);
  createthreatbiasgroup("threatbias_prison_soldier");
  createthreatbiasgroup("threatbias_prison_zombie");
  setthreatbias("threatbias_prison_zombie", "threatbias_prison_soldier", 1000);

  if(!isDefined(level.var_324f5fd6eb8ad75)) {
    level.var_324f5fd6eb8ad75 = spawnStruct();

    if(!isDefined(level.var_324f5fd6eb8ad75.ai_array)) {
      level.var_324f5fd6eb8ad75.ai_array = [];
    }
  }

  if(!isDefined(level.var_12336cd7b84a33dd)) {
    level.var_12336cd7b84a33dd = spawnStruct();

    if(!isDefined(level.var_12336cd7b84a33dd.ai_array)) {
      level.var_12336cd7b84a33dd.ai_array = [];
    }
  }

  activity_instance function_fdc9e03eabad95d2();
  activity_instance function_e679a3b77f51e252();
  waitframe();
  activity_instance childthread function_81f1d55ce5ad4a92();
  waitframe();
  activity_instance childthread function_787faa913a72abf7();
  activity_instance thread function_deaee867d40697e9();
  activity_instance thread function_3bccaedc16c222ba();
  activity_instance childthread function_50473185e4347f1c();
  activity_instance childthread namespace_e4f4a2557fbf8285::function_af9f9f93f3b61bc3();
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_finalpush_weapon", undefined, 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_finalpush_equipment", undefined, 1);
  activity_instance thread function_6fe05474c822f5be();
  level.onplayerdamaged = undefined;
  activity_instance childthread function_f0dce3309e80c62f();
  level utility::flag_wait_all("flag_finalpush_barrier_threshold_reached", "flag_prison_finalpush_outro_vo_end");
  namespace_299913de46d0a77::mark_complete(level.players, #"gemini_complete");
  namespace_299913de46d0a77::function_a9b2a1107e88fc7f(level.players, "sat_wc_mission8and9", [#"cancer_outro", #"gemini_complete"]);
  wait 4;
  level utility::flag_set("flag_gemini_exfil_igc_begin");
  level thread namespace_3e6626bdf8d0fbba::function_33f225491d1d6e10(1);
}

function function_d003d6fa1b77fe70(player) {
  activity_instance = self;

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    player thread namespace_3e6626bdf8d0fbba::function_96a0e2a80ed29132("flag_gemini_exfil_igc_begin");
    player thread namespace_3e6626bdf8d0fbba::function_a1f6804b27ef0d0e();
    player thread namespace_3e6626bdf8d0fbba::function_bbf656a0b4c64354();
  }
}

function private function_fdc9e03eabad95d2() {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance thread function_4e66a7e2349534ff();

  if(!isDefined(var_4aa2e1d2f3e4da4a)) {
    var_4aa2e1d2f3e4da4a = [];
  }

  var_cfdde791f058f707 = utility::getStruct("player_catchup_prison_finalpush", "targetname");

  foreach(player in level.players) {
    if(distance2d(player.origin, var_cfdde791f058f707.origin) > 2000) {
      if(isDefined(player)) {
        var_4aa2e1d2f3e4da4a = arraycombineunique(var_4aa2e1d2f3e4da4a, [player]);
      }
    }
  }

  if(var_4aa2e1d2f3e4da4a.size <= 0) {
    return;
  }

  activity_instance thread namespace_1f3f9eb1e9681da5::function_5c3509d0ef194141(activity_instance, "player_catchup_prison_finalpush", "flag_finalpush_player_catchup_complete", var_4aa2e1d2f3e4da4a);
}

function private function_4e66a7e2349534ff() {
  level endon(#"game_ended");

  if(!isDefined(level.var_55debfdcf33e2ec0)) {
    level.var_55debfdcf33e2ec0 = getEntArray("v_oob_finalpush", #script_noteworthy);
  }

  foreach(vol in level.var_55debfdcf33e2ec0) {
    outofbounds::function_ea64b5c2bd16e0f5(vol);
  }

  waitframe();
}

function private function_f0dce3309e80c62f() {
  level utility::flag_wait_all("flag_prison_finalpush_completed", "flag_prison_blockade_defeated");
  level utility::flag_set("flag_finalpush_all_enemies_cleared");
}

function function_bd35a25defaa37c7() {}

function private function_81f1d55ce5ad4a92() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  activity_instance thread function_e6728281745fd7d0("sat_sm04_gemini_ai_encounter_finalpush_allyzombies", 20, 0);
  wait 1;
  activity_instance thread function_e6728281745fd7d0("sat_sm04_gemini_ai_encounter_finalpush_allyzombies_lowerprio", 20, 1);
  wait 1;
  activity_instance thread function_e6728281745fd7d0("sat_sm04_gemini_ai_encounter_finalpush_allyzombies_lowerprio2", 15, 0);
  wait 1;
  activity_instance thread function_e6728281745fd7d0("sat_sm04_gemini_ai_encounter_finalpush_allyzombies_lowerprio3", 15, 1);
  wait 1;
  activity_instance thread function_e6728281745fd7d0("sat_sm04_gemini_ai_encounter_finalpush_allyzombies_lowerprio4", 15, 0);
}

function function_787faa913a72abf7() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  utility::flag_wait("flag_finalpush_barrier_attractor_start");
  var_ed2af0b701bd5b7e = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2("sat_sm04_gemini_ai_encounter_finalpush_allyzombies_flooding", 0, 1, 1, 1);
  namespace_76de21d55cf80789::function_52d1342183200a8f(var_ed2af0b701bd5b7e, &function_ffc77b91e71c5258);
  namespace_76de21d55cf80789::function_dcf6bdb6ee9d1ca0(var_ed2af0b701bd5b7e, &function_9919d1e940edcfd);
  namespace_76de21d55cf80789::function_d33de057e760c97b(var_ed2af0b701bd5b7e, &function_9f2292f7261322bd);
  function_bbd192652d1a9e18(var_ed2af0b701bd5b7e, 4);
  function_a748fd0f51127844(var_ed2af0b701bd5b7e, 3);
  namespace_76de21d55cf80789::function_48582991402cac50(var_ed2af0b701bd5b7e, 1);
  activity_instance thread function_678a60eea3fd8472(var_ed2af0b701bd5b7e);
  utility::flag_wait("flag_finalpush_barrier_attractor_escalate");
  function_bbd192652d1a9e18(var_ed2af0b701bd5b7e, 6);
  function_a748fd0f51127844(var_ed2af0b701bd5b7e, 1);
}

function private function_e6728281745fd7d0(var_7041d95e5cefc289, var_939a6122b3f49ea1 = 15, var_20848bca0889b709 = 1) {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  request_id = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_7041d95e5cefc289, 0, 1, 1, 1);
  namespace_76de21d55cf80789::function_52d1342183200a8f(request_id, &function_ffc77b91e71c5258);
  namespace_76de21d55cf80789::function_dcf6bdb6ee9d1ca0(request_id, &function_9919d1e940edcfd);
  namespace_76de21d55cf80789::function_d33de057e760c97b(request_id, &function_9f2292f7261322bd);

  while(!utility::flag("flag_gemini_exfil_igc_begin")) {
    var_6328a8d099c428c = getaicount();

    if(var_6328a8d099c428c <= var_939a6122b3f49ea1) {
      namespace_76de21d55cf80789::function_48582991402cac50(request_id, 1);
      break;
    }

    wait 5;
  }

  if(!utility::flag("flag_gemini_exfil_igc_begin") && var_20848bca0889b709 == 1) {
    activity_instance thread function_678a60eea3fd8472(request_id);
  }
}

function private function_ffc77b91e71c5258(requestid, instance, agent, userdata) {
  level endon(#"game_ended");
  agent endon(#"death");
  agent namespace_3e6626bdf8d0fbba::function_376f4cf6d212ef9b(5);
  agent setthreatbiasgroup("threatbias_prison_zombie");
  agent childthread namespace_3e6626bdf8d0fbba::function_11266ff8ae084f14("flag_prison_blockade_half_defeated");
  agent childthread function_813d4b3d43ae001a();

  if(!isDefined(level.vol_finalpush_soldier_main)) {
    level.vol_finalpush_soldier_main = getEnt("vol_finalpush_soldier_main", #targetname);
  }

  agent function_fa32376aaa88a7a2(level.vol_finalpush_soldier_main.origin, 3000);
  level utility::flag_wait_any("flag_prison_finalpush_completed", "flag_prison_blockade_half_defeated");

  if(utility::flag("flag_prison_finalpush_completed")) {
    level utility::flag_wait("flag_prison_blockade_half_defeated");
  } else {
    level utility::flag_wait_any("flag_finalpush_vtol_half_dead", "flag_prison_blockade_defeated");
  }

  agent notify(#"hash_755d26458a238372");
  agent.attackeraccuracy = 0.1;
  level utility::flag_wait("flag_prison_blockade_defeated");
  agent clearbtgoal(0);
  waitframe();

  if(!isDefined(level.vol_finalpush_soldier_fallback)) {
    level.vol_finalpush_soldier_fallback = getEnt("vol_finalpush_soldier_fallback", #targetname);
  }

  agent function_dd3b2de3b28ea995(0, level.vol_finalpush_soldier_fallback);
}

function private function_813d4b3d43ae001a() {
  level endon(#"game_ended", #"flag_prison_finalpush_completed");
  self endon(#"death", #"hash_755d26458a238372");

  if(utility::flag("flag_prison_finalpush_completed")) {
    return;
  }

  while(isalive(self)) {
    if(!utility::flag("flag_prison_blockade_defeated") || level.players.size > 2) {
      namespace_3e6626bdf8d0fbba::function_f53463c3213de6a1("s_finalpush_breakable_barrier", undefined, 20, 10);
      wait randomfloatrange(1, 9);
      continue;
    }

    namespace_3e6626bdf8d0fbba::function_f53463c3213de6a1("s_finalpush_breakable_barrier", undefined, 25, 15);
    wait randomfloatrange(5, 15);
  }
}

function private function_9919d1e940edcfd(requestid, userdata) {
  var_6328a8d099c428c = getaicount();
  n_count = 15;

  if(utility::flag("flag_prison_blockade_defeated") || utility::flag("flag_prison_finalpush_completed")) {
    if(utility::flag("flag_prison_blockade_defeated")) {
      n_count = 25;
    } else {
      n_count = 20;
    }
  }

  if(var_6328a8d099c428c > n_count) {
    return false;
  }

  return true;
}

function private function_9f2292f7261322bd(requestid, userdata) {
  if(utility::flag("flag_gemini_exfil_igc_begin")) {
    return true;
  }

  return false;
}

function function_678a60eea3fd8472(requestid) {
  activity_instance = self;
  level endon(#"game_ended");
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(utility::flag("flag_gemini_exfil_igc_begin")) {
    return;
  }

  level endon(#"flag_gemini_exfil_igc_begin");
  s_finalpush_breakable_barrier = utility::getStruct("s_finalpush_breakable_barrier", "targetname");
  var_70f83d0893b6973a = s_finalpush_breakable_barrier.origin;
  var_21c07b93c64cefc8 = 512;

  while(!utility::flag("flag_finalpush_barrier_attractor_start")) {
    var_22b65f6dbdf06919 = utility::function_4325398d215ecda5(var_70f83d0893b6973a, activity_instance.playerparticipants);
    function_28fe15d9e2bfab0d(requestid);

    if(!isent(var_22b65f6dbdf06919) || !isPlayer(var_22b65f6dbdf06919)) {
      wait 2;
      continue;
    }

    function_c505198907e0d306(requestid, var_22b65f6dbdf06919, 1);
    activity_instance function_f1ec9a465a773086(var_70f83d0893b6973a, var_22b65f6dbdf06919, var_21c07b93c64cefc8, requestid);
    wait 2;
  }

  waitframe();
  s_finalpush_zombie_floodfill_front = utility::getStruct("s_finalpush_zombie_floodfill_front", "targetname");

  if(isDefined(s_finalpush_zombie_floodfill_front)) {
    spawn_pos = s_finalpush_zombie_floodfill_front.origin;
    radius = 512;
  } else {
    spawn_pos = var_70f83d0893b6973a;
    radius = 768;
  }

  function_1ac3703e7bc56a8(requestid, spawn_pos, radius, 1);
}

function private function_f1ec9a465a773086(var_70f83d0893b6973a, var_22b65f6dbdf06919, var_21c07b93c64cefc8, requestid) {
  var_1f30ece26f79f525 = distance2d(var_70f83d0893b6973a, var_22b65f6dbdf06919.origin) + var_21c07b93c64cefc8;
  data = function_9b649316adcccbaa(requestid);
  var_749152df177d1cee = 0;

  if(data.ai.size > 3) {
    var_749152df177d1cee = 1;
  }

  foreach(ai in data.ai) {
    if(isDefined(ai)) {
      players = getplayersinradius(ai.origin, 256);

      if(players.size > 0) {
        waitframe();
        continue;
      }

      var_778463950afa2a8e = distance2d(var_70f83d0893b6973a, ai.origin);

      if(var_778463950afa2a8e > var_1f30ece26f79f525) {
        ai namespace_3e6626bdf8d0fbba::function_f1ca11d6adaef60e();

        if(var_749152df177d1cee) {
          wait randomfloatrange(0.1, 0.9);
        } else {
          wait randomfloatrange(0.5, 1.5);
        }
      }
    }

    waitframe();
  }
}

function function_75a45b38e9980e4c() {}

function private function_e679a3b77f51e252() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  var_c0e3177183366f75 = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2("sat_sm04_gemini_ai_encounter_finalpush_soldiers_blockade", 0, 1, 1, 2);
  namespace_76de21d55cf80789::function_52d1342183200a8f(var_c0e3177183366f75, &function_98f298244f432b18, level.var_12336cd7b84a33dd);
  namespace_76de21d55cf80789::function_48582991402cac50(var_c0e3177183366f75, 1);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(var_c0e3177183366f75, &function_d2c8b523f9361448);
  var_86af6cf354cb96f9 = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2("sat_sm04_gemini_ai_encounter_finalpush_soldiers", 0, 1, 1, 2);
  waitframe();
  activity_instance childthread function_ac029bb9c53e044c();
  waitframe();
  namespace_76de21d55cf80789::function_52d1342183200a8f(var_86af6cf354cb96f9, &function_98f298244f432b18, level.var_324f5fd6eb8ad75);
  namespace_76de21d55cf80789::function_dcf6bdb6ee9d1ca0(var_86af6cf354cb96f9, &function_9297e038b51aaabd);
  namespace_76de21d55cf80789::function_d33de057e760c97b(var_86af6cf354cb96f9, &function_a44b21f2c76f407d);
  namespace_76de21d55cf80789::function_48582991402cac50(var_86af6cf354cb96f9, 1);
  level thread function_d369f50da5bdaaa4(var_86af6cf354cb96f9);
}

function private function_9297e038b51aaabd(requestid, userdata) {
  if(utility::flag("flag_prison_finalpush_completed")) {
    return false;
  }

  return true;
}

function private function_a44b21f2c76f407d(requestid, userdata) {
  if(utility::flag("flag_prison_finalpush_completed")) {
    ai_spawn_director::function_c0dbeea93ba5e2fe(requestid, 0);
    return true;
  }

  return false;
}

function private function_98f298244f432b18(requestid, instance, agent, userdata) {
  level endon(#"game_ended");
  agent endon(#"death");

  if(isstruct(instance)) {
    agent thread namespace_3e6626bdf8d0fbba::function_7653e4bbe774fb50(instance);
  }

  agent setthreatbiasgroup("threatbias_prison_soldier");
  agent.noragdoll = 0;
  agent agent_utils::function_1874e18b42e6d814(&namespace_3e6626bdf8d0fbba::function_cb3d5af3567a0360);

  if(isDefined(agent.directorspawndata.script_noteworthy)) {
    switch (agent.directorspawndata.script_noteworthy) {
      case #"hash_c9ce32066612c729":
        agent.var_ee914ad666562200 = 1;
        agent.dontmeleeme = 0;
        agent thread function_903a26c4866ff08();
        agent thread namespace_3e6626bdf8d0fbba::function_7653e4bbe774fb50(level.var_12336cd7b84a33dd);
        break;
      case #"hash_5750d6ce52be2eda":
        agent.ignoreme = 1;
        agent thread function_58941304f7698c06();
        agent thread namespace_3e6626bdf8d0fbba::function_7653e4bbe774fb50(level.var_324f5fd6eb8ad75);
        break;
      default:
        break;
    }
  } else {
    agent thread namespace_3e6626bdf8d0fbba::function_7653e4bbe774fb50(level.var_324f5fd6eb8ad75);
  }

  level utility::flag_wait("flag_prison_finalpush_completed");
  agent namespace_3e6626bdf8d0fbba::ai_nerf();
  agent.var_2c744788eadd47bf = 3;
}

function private function_d369f50da5bdaaa4(requestid) {
  level endon(#"game_ended");
  level utility::flag_wait("flag_prison_finalpush_completed");
  ai_spawn_director::function_c0dbeea93ba5e2fe(requestid, 0);
  level utility::flag_set("flag_finalpush_soldiers_defeated");
}

function private function_d2c8b523f9361448(requestid, userdata) {
  utility::flag_set("flag_prison_blockade_spawned");
}

function private function_ac029bb9c53e044c() {
  activity_instance = self;
  utility::flag_wait("flag_prison_blockade_spawned");
  assert(isDefined(level.var_12336cd7b84a33dd), "<dev string:x24>");
  var_c66b1cb0f8ad3bd3 = level.var_12336cd7b84a33dd.ai_array.size;
  var_8914a6e73b1971cd = int(var_c66b1cb0f8ad3bd3 * 0.5) + 1;

  while(level.var_12336cd7b84a33dd.ai_array.size > 0) {
    waitframe();
    level.var_12336cd7b84a33dd namespace_3e6626bdf8d0fbba::function_662bc797edfdfa9d("soldier");

    if(!utility::flag("flag_prison_blockade_half_defeated") && level.var_12336cd7b84a33dd.ai_array.size <= var_8914a6e73b1971cd) {
      utility::flag_set("flag_prison_blockade_half_defeated");
    }
  }

  utility::flag_set("flag_prison_blockade_defeated");

  iprintlnbold("<dev string:x60>");
}

function private function_903a26c4866ff08() {
  self endon(#"death");
  level endon(#"game_ended");
  utility::flag_wait("flag_prison_finalpush_completed");
  namespace_3e6626bdf8d0fbba::ai_nerf();
  self.var_ee914ad666562200 = 0;
  wait randomfloatrange(1, 9);

  if(!isDefined(level.vol_finalpush_soldier_fallback)) {
    level.vol_finalpush_soldier_fallback = getEnt("vol_finalpush_soldier_fallback", #targetname);
  }

  self setgoalvolumeauto(level.vol_finalpush_soldier_fallback);
}

function private function_58941304f7698c06() {
  self endon(#"death");
  utility::flag_wait("flag_barrels_exploded");
  forward_vector = anglesToForward(self.angles);
  self kill();
  corpse = self getcorpseentity();

  if(corpse) {
    corpse startragdollfromimpact("torso_upper", forward_vector * 9000);
  }
}

function function_2876cdab424714e0() {}

function function_6fe05474c822f5be() {
  activity_instance = self;
  level.s_finalpush_breakable_barrier = utility::getStruct("s_finalpush_breakable_barrier", "targetname");
  level.s_finalpush_breakable_barrier.var_99f07e23b3035df2 = getEnt("sm_finalpush_breakable_barrier", #targetname);
  level.s_finalpush_breakable_barrier.var_e3469ba42a2060a = getEnt("sbm_finalpush_breakable_barrier", #targetname);
  level.s_finalpush_breakable_barrier.var_5726d1f0f4c7a0d7 = utility::getStructArray("s_finalpush_breakable_barrier_att_points", "targetname");
  level.s_finalpush_breakable_barrier.var_db4919a4ebd1797f = 0;
  level utility::flag_wait_any("flag_prison_finalpush_completed", "flag_prison_blockade_defeated");

  if(utility::flag("flag_prison_finalpush_completed")) {
    level utility::flag_wait("flag_prison_blockade_half_defeated");
  }

  level.onplayerdamaged = undefined;
  activity_instance thread function_41a9b2fa98c26b45(level.s_finalpush_breakable_barrier);
  activity_instance thread function_3cee6c8b67681c47();
  activity_instance thread function_b493b3c6a3cabd36();
}

function private function_b493b3c6a3cabd36() {
  level endon(#"game_ended");
  utility::flag_wait("flag_prison_finalpush_outro_vo_end");

  iprintlnbold("<dev string:x88>" + 5);

  n_start_time = gettime();
  var_355aa9f02125ac58 = 0;
  n_timeout = 5;
  var_db921c40879d9501 = 10;

  while(true) {
    if(getdvarint(@ "hash_90b8a0d6d446704a", 0)) {
      iprintlnbold("<dev string:xae>" + level.var_1aca9388b6f0b5ab.var_db4919a4ebd1797f);
    }

    if(gettime() > n_start_time + utility::function_4b74c15943231980(n_timeout)) {
      var_355aa9f02125ac58 = 1;
      break;
    }

    if(level.var_1aca9388b6f0b5ab.var_db4919a4ebd1797f >= var_db921c40879d9501) {
      break;
    }

    wait 0.5;
  }

  if(var_355aa9f02125ac58) {
    iprintlnbold("<dev string:xd0>");
  } else {
    iprintlnbold("<dev string:xef>");
  }

  utility::flag_set("flag_finalpush_barrier_threshold_reached");
}

function private function_41a9b2fa98c26b45(var_dff548c3090b7c3b, var_a2d856f418c07d6a) {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  var_99f07e23b3035df2 = var_dff548c3090b7c3b.var_99f07e23b3035df2;
  var_e3469ba42a2060a = var_dff548c3090b7c3b.var_e3469ba42a2060a;
  var_a2d856f418c07d6a = var_dff548c3090b7c3b.var_5726d1f0f4c7a0d7;
  activity_instance thread function_223605a945dab083(var_dff548c3090b7c3b);
  activity_instance thread function_4d9933e62d488427(var_dff548c3090b7c3b);
  activity_instance thread function_6b72d569313dfaa1(var_99f07e23b3035df2);

  iprintlnbold("<dev string:x121>");

  utility::flag_set("flag_finalpush_barrier_attractor_start");
  var_e773fcebdd38c78c = zombie_attractor_manager::add_attractor(var_dff548c3090b7c3b, 3, 3072, 1, undefined, &function_95fb8291b63b4dec, 0, "team_hundred_ninety");
  zombie_attractor_manager::function_4c34b0f066a9d9fe(var_e773fcebdd38c78c, 90);
  zombie_attractor_manager::function_a46b4b348405aec3(var_e773fcebdd38c78c, var_a2d856f418c07d6a);
  zombie_attractor_manager::function_e8b05e26d8b2ede(var_e773fcebdd38c78c, var_99f07e23b3035df2);

  foreach(slot in var_a2d856f418c07d6a) {
    level thread function_4c0b33ed5e18655e(slot);
  }
}

function private function_4c0b33ed5e18655e(slot) {
  level endon(#"game_ended");

  if(getdvarint(@ "hash_90b8a0d6d446704a", 0)) {
    level childthread function_377b8cb5ab38737f(slot);
  }

  while(isDefined(slot)) {
    if(isDefined(slot.var_80be1da0fa595ce1)) {
      slot.var_80be1da0fa595ce1 utility::ent_flag_set("zombie_moving_to_finalpush_attractor");
      var_1f40d481e32db471 = distance2dsquared(slot.var_80be1da0fa595ce1.origin, slot.origin);

      if(var_1f40d481e32db471 < 1024) {
        slot.var_80be1da0fa595ce1 utility::ent_flag_set("zombie_at_finalpush_attractor");
        function_b28de3d1de3019c3(slot);
      }
    }

    wait 1;
  }
}

function private function_b28de3d1de3019c3(slot) {
  level endon(#"game_ended");
  level.s_finalpush_breakable_barrier.var_db4919a4ebd1797f++;

  if(isDefined(slot.var_80be1da0fa595ce1)) {
    agent = slot.var_80be1da0fa595ce1;

    while(true) {
      if(!isDefined(agent) || agent.var_7982889c1b941171 != slot) {
        break;
      }

      waitframe();
    }
  }

  level.s_finalpush_breakable_barrier.var_db4919a4ebd1797f--;
}

function private function_377b8cb5ab38737f(slot, var_3a4d29d60ac0501a = 0) {
  level endon(#"game_ended");

  if(var_3a4d29d60ac0501a) {
    var_6afa951bc83c4967 = (0, 1, 1);
    var_78066293df6a15d = (0.5, 0, 1);
  } else {
    var_6afa951bc83c4967 = (0, 0, 1);
    var_78066293df6a15d = (1, 0, 0);
  }

  index = slot.script_index;

  while(true) {
    if(!isDefined(slot.var_80be1da0fa595ce1)) {
      wait 0.1;
      continue;
    }

    if(slot.var_80be1da0fa595ce1 utility::ent_flag("zombie_at_finalpush_attractor")) {
      slot.var_80be1da0fa595ce1 thread namespace_3e6626bdf8d0fbba::function_927b709d63180a7c(slot.origin, 32, 0.1, var_78066293df6a15d);
      slot.var_80be1da0fa595ce1 thread namespace_3e6626bdf8d0fbba::function_c00e991359ce19d9("<dev string:x148>" + index, slot.var_80be1da0fa595ce1.origin + (0, 0, 72), var_78066293df6a15d, 1, 0.5, 0.1);
      slot.var_80be1da0fa595ce1 thread namespace_3e6626bdf8d0fbba::function_c00e991359ce19d9(index, slot.origin + (0, 0, 96), var_78066293df6a15d, 1, 1, 0.1);
    } else {
      slot.var_80be1da0fa595ce1 thread namespace_3e6626bdf8d0fbba::function_222891e317a3f843(slot.var_80be1da0fa595ce1.origin, slot.origin, 0.1, var_6afa951bc83c4967);
      slot.var_80be1da0fa595ce1 thread namespace_3e6626bdf8d0fbba::function_927b709d63180a7c(slot.origin, 32, 0.1, var_6afa951bc83c4967);
      slot.var_80be1da0fa595ce1 thread namespace_3e6626bdf8d0fbba::function_c00e991359ce19d9("<dev string:x158>" + index, slot.var_80be1da0fa595ce1.origin + (0, 0, 72), var_6afa951bc83c4967, 1, 0.5, 0.1);
      slot.var_80be1da0fa595ce1 thread namespace_3e6626bdf8d0fbba::function_c00e991359ce19d9(index, slot.origin + (0, 0, 96), var_6afa951bc83c4967, 1, 1, 0.1);
    }

    wait 0.1;
  }
}

function private function_3cee6c8b67681c47() {
  level endon(#"game_ended");
  utility::flag_wait_all("flag_finalpush_vtol_half_dead", "flag_finalpush_barrier_attractor_start");
  var_7a16dcf417e37dc5 = utility::getStruct("s_finalpush_spectator", "targetname");
  var_18abf64ea4bec417 = utility::getStructArray("s_finalpush_spectator_slot", "targetname");

  if(!isDefined(var_7a16dcf417e37dc5)) {
    return;
  }

  var_4f0d1d5d1123b6cc = zombie_attractor_manager::add_attractor(var_7a16dcf417e37dc5, 0, 4500, 0, undefined, &function_f19a58a9133df926, 0, "team_hundred_ninety", 0);
  zombie_attractor_manager::function_a46b4b348405aec3(var_4f0d1d5d1123b6cc, var_18abf64ea4bec417);

  if(getdvarint(@ "hash_90b8a0d6d446704a", 0)) {
    foreach(slot in var_18abf64ea4bec417) {
      level thread function_377b8cb5ab38737f(slot, 1);
    }
  }

}

function function_223605a945dab083(var_dff548c3090b7c3b) {
  level endon(#"game_ended");
  utility::flag_wait_all("flag_finalpush_vtol_half_dead", "flag_prison_blockade_half_defeated");

  iprintlnbold("<dev string:x168>");

  utility::flag_set("flag_finalpush_barrier_attractor_escalate");
}

function private function_4d9933e62d488427(var_dff548c3090b7c3b) {
  level endon(#"game_ended");
  var_d5dfc49b010c3ea6 = getaiarrayinradius(var_dff548c3090b7c3b.origin, 1024, level.players[0].team);

  if(var_d5dfc49b010c3ea6.size > 8) {
    level utility::flag_set_delayed("flag_finalpush_barrier_attractor_expand", 5);
    return;
  }

  if(var_d5dfc49b010c3ea6.size > 4) {
    level utility::flag_set_delayed("flag_finalpush_barrier_attractor_expand", 2);
    return;
  }

  level utility::flag_set("flag_finalpush_barrier_attractor_expand");
}

function private function_6b72d569313dfaa1(var_34983608850fadfe) {
  level endon(#"game_ended");
  var_34983608850fadfe setCanDamage(1);
  var_34983608850fadfe.health = 999999;

  while(true) {
    var_34983608850fadfe waittill(#"damage", amount, attacker);
    var_34983608850fadfe.health += amount;
    var_34983608850fadfe playSound("evt_sat_gem_zombies_end_gate_impacts");
    waitframe();
  }
}

function private function_95fb8291b63b4dec(attractor, zombie) {
  if(!isalive(zombie) || !isDefined(attractor)) {
    return false;
  }

  if(zombie namespace_b76ff2659823e89d::is_crawling()) {
    return false;
  }

  if(zombie utility::ent_flag("scene_active")) {
    return false;
  }

  if(isDefined(zombie.enemy) && !utility::flag("flag_finalpush_barrier_attractor_escalate") && utility::cointoss()) {
    return false;
  }

  if(!utility::flag("flag_finalpush_barrier_attractor_expand")) {
    s_finalpush_breakable_barrier = utility::getStruct("s_finalpush_breakable_barrier", "targetname");

    if(distance2dsquared(zombie.origin, s_finalpush_breakable_barrier.origin) > 1048576) {
      return false;
    }
  }

  return true;
}

function private function_f19a58a9133df926(attractor, zombie) {
  if(!isalive(zombie) || !isDefined(attractor)) {
    return false;
  }

  if(zombie namespace_b76ff2659823e89d::is_crawling()) {
    return false;
  }

  if(zombie utility::ent_flag("scene_active")) {
    return false;
  }

  if(isDefined(zombie.enemy)) {
    return false;
  }

  if(zombie utility::ent_flag("zombie_at_finalpush_attractor") || zombie utility::ent_flag("zombie_moving_to_finalpush_attractor")) {
    return false;
  }

  return true;
}

function function_17e84949aa616916() {}

function private function_50473185e4347f1c() {
  activity_instance = self;

  while(!isDefined(level.var_842278c0ea00b803)) {
    waitframe();
  }

  ob_story_mission_utils::function_689502f655e7322f("OB_GEMINI_PRISON_FINALPUSH_VTOL");
  level utility::flag_wait("flag_finalpush_vtol_spinout");
  activity_instance.obj_id = namespace_3e6626bdf8d0fbba::function_70fecc661764c00a("s_finalpush_breakable_barrier", undefined, 128, "targetname", "sat_ob_objectivemarker_storymissionmain");

  if(!utility::flag("flag_prison_blockade_defeated")) {
    ob_story_mission_utils::function_689502f655e7322f("OB_GEMINI_PRISON_FINALPUSH_RIOTSHIELDS");
  }

  level utility::flag_wait_all("flag_prison_finalpush_completed", "flag_prison_blockade_defeated");
  waitframe();
  ob_story_mission_utils::function_689502f655e7322f("OB_GEMINI_PRISON_FINALPUSH_ESCAPE");
  level utility::flag_wait("flag_gemini_exfil_igc_begin");
  ob_story_mission_utils::function_df17069800bcd43();
  ob_story_mission_utils::function_356faab252b1720a(activity_instance.obj_id);
}

function function_cab4d716bfbdb51e() {}

function private function_deaee867d40697e9() {
  activity_instance = self;
  activity_instance.start = utility::getStruct("s_finale_vtol", "targetname");
  level.var_59e1d7f72751378 = 1;

  if(isDefined(activity_instance.start)) {
    activity_instance.var_4997bdbdb15de60b = activity_instance.start;
    instance = spawnStruct();
    instance.activity = activity_instance;
    instance.boss = instance namespace_5c47254d680f05a::spawn_vtol(activity_instance.var_4997bdbdb15de60b.origin, activity_instance.var_4997bdbdb15de60b.angles, &function_daffd91f1d5f8a8a);
    level.var_842278c0ea00b803 = instance.boss;
    instance.boss thread function_4766bae7f179444f();
    instance.boss.var_563077355ebfb20d = utility::getStruct("s_vtol_crash_pos", "targetname");
    instance.boss thread function_b57700a46dbbd528();
    instance.boss thread function_143f9faa6feae964();
    level.var_842278c0ea00b803 function_203d32fb82378362();
    instance.boss thread namespace_5c47254d680f05a::function_4dc701cb9e6fd618(activity_instance);
    instance.boss thread namespace_5c47254d680f05a::function_edb779e7900b04ed();
    instance.boss thread namespace_5c47254d680f05a::function_b33a1bb5cd2fb8ba(["flag_finalpush_vtol_half_dead", "flag_finalpush_soldiers_defeated"]);
    instance.boss val::set("gemini_vtol_boss", "show_healthbar", 0);
    level utility::flag_set("flag_finalpush_vtol_initialized");
    return;
  }

  iprintlnbold("<dev string:x191>");

  utility::flag_set("flag_prison_finalpush_completed");
}

function private function_203d32fb82378362() {
  self endon(#"death", #"crashing");
  self.animname = "vtol";
  animnode = utility::getStruct("sat_cin_gem_prison_boss", "targetname");
  var_7b4b8530ea8bd61e = [self];
  level utility::flag_set("flag_finalpush_vtol_intro");
  animnode thread scene::play(var_7b4b8530ea8bd61e, "enter");
  self waittill(#"Launch Missiles!");

  iprintlnbold("<dev string:x1c2>");

  var_d054540fde679672 = utility::getStruct("s_finalpush_vtol_entrance_missile_target", "targetname");
  self.var_dee8aa2a97ab2c59 = utility::spawn_tag_origin(var_d054540fde679672.origin);
  self.var_dee8aa2a97ab2c59 show();
  self.var_521099eccef67894 = 1;
  visibility_mode::function_3afc3bc470c80e61(self, self.team);
  level notify(#"hash_323ddea58a826636", self.team, [self]);
  thread function_81c1ae4b847076ec(var_d054540fde679672, self.var_dee8aa2a97ab2c59);

  if(isDefined(self.var_dee8aa2a97ab2c59)) {
    thread namespace_5c47254d680f05a::function_e6a8b588772b6c63(self.var_dee8aa2a97ab2c59, 4);
  } else {
    iprintlnbold("<dev string:x1d1>");

    thread namespace_5c47254d680f05a::function_e6a8b588772b6c63(level.players[0], 4);
  }

  self waittill(#"vtol_enter_ended");
  animnode thread scene::play(var_7b4b8530ea8bd61e, "loop");
}

function private function_81c1ae4b847076ec(var_d054540fde679672, var_dee8aa2a97ab2c59) {
  level endon(#"game_ended");
  self endon(#"death", #"flyaway", #"crashing");
  self waittill(#"hash_254eda5441a7dd0f");

  if(isDefined(var_d054540fde679672.target)) {
    var_2bfa32fe39815457 = utility::getStruct(var_d054540fde679672.target, "targetname");
    var_dee8aa2a97ab2c59 moveTo(var_2bfa32fe39815457.origin, 1.5, 0.3, 0.3);
  }

  self waittill(#"hash_a6595ad3010ea2ba");
  wait 1;
  var_dee8aa2a97ab2c59 delete();
}

function private function_daffd91f1d5f8a8a() {
  level endon(#"game_ended");
  self endon(#"death", #"flyaway", #"crashing");
  var_5990ce3727e634d1 = utility::getStruct("s_finalpush_vtol_entrance_missile_target", "targetname");
  self setturrettargetvec(var_5990ce3727e634d1.origin);
  self setturretscriptcontrolled(1, 0);
}

function function_b57700a46dbbd528() {
  var_842278c0ea00b803 = self;
  var_842278c0ea00b803 namespace_83b3fe93c7a4b9b4::function_66e81c3fd801351d();

  foreach(player in level.players) {
    player ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_guild_vtol", var_842278c0ea00b803);
  }
}

function function_f71d6f2babaf0b7b(params) {
  if(isDefined(level.var_842278c0ea00b803)) {
    level.var_842278c0ea00b803 function_a88301fee80fb07b();
  }
}

function function_143f9faa6feae964() {
  self endon(#"death");

  while(self.health > 0) {
    self waittill(#"damage", amount, attacker, direction_vec, damagelocation, damagetype);

    if(isPlayer(attacker) || isPlayer(attacker.owner)) {
      thread function_3e85148568a0661(attacker);
      function_a88301fee80fb07b();
    }

    waitframe();
  }
}

function function_3e85148568a0661(attacker) {
  self notify(#"hash_90d7b891bede6934");
  self endon(#"hash_90d7b891bede6934");
  self endon(#"death");

  if(!isPlayer(attacker)) {
    return;
  }

  if(isDefined(attacker.owner) && !isPlayer(attacker.owner)) {
    return;
  }

  self.last_attacker = attacker;
  attacker.var_b608cdcc4dbe9100 = gettime();
  attacker.var_da152e2a1fe57d57 = 0;
  attacker utility::waittill_notify_or_timeout("death", 5);

  if(isDefined(attacker)) {
    attacker.var_b608cdcc4dbe9100 = gettime();
  }

  self.last_attacker = undefined;
}

function function_a88301fee80fb07b() {
  if(self.health > 0) {
    health_frac = self.health / self.maxhealth;

    if(!utility::flag("flag_finalpush_vtol_half_dead") && health_frac <= 0.5) {
      level utility::flag_set("flag_finalpush_vtol_half_dead");
      var_8a91c0f41f940c16 = ob_story_mission_utils::function_5d03384bb6625b2e();

      if(var_8a91c0f41f940c16.size <= 2 || level.is_squad_size_small) {
        var_ff8597a8a4dd5d0c = 3;
      } else {
        var_ff8597a8a4dd5d0c = 5;
      }

      thread namespace_5c47254d680f05a::function_6476ef0efa9565c0(2, var_ff8597a8a4dd5d0c, -64);
    }

    foreach(player in level.players) {
      player ob_story_mission_utils::function_e231206f1628d4c6(1, health_frac * 100, 100);
    }

    return;
  }

  foreach(player in level.players) {
    player ob_story_mission_utils::function_3b2d60bb28baec16();
  }

  level callback::remove(#"player_spawned", &function_f71d6f2babaf0b7b);
}

function private function_4766bae7f179444f() {
  level endon(#"game_ended");
  self waittill(#"death");
  utility::flag_set("flag_prison_finalpush_completed");

  foreach(player in level.players) {
    player ob_story_mission_utils::function_e231206f1628d4c6(1, 0, 100);
    player ob_story_mission_utils::function_3b2d60bb28baec16();
  }

  wait 3;

  if(isDefined(level.var_842278c0ea00b803)) {
    level.var_842278c0ea00b803 = undefined;
  }
}

function function_ed49ae2f4cc0f66d() {}

function private function_3bccaedc16c222ba() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  level waittill(#"hash_c1f1090117120e59");
  var_cf094c014df7cf33 = namespace_3e6626bdf8d0fbba::function_eaeca15280e0ec7e("finalpush_explosive_barrel", #targetname);

  if(var_cf094c014df7cf33) {
    foreach(barrel in var_cf094c014df7cf33) {
      delay = randomfloatrange(0.1, 0.9);
      wait delay;

      if(barrel) {
        magicbullet("sat_la_polis_mp", barrel.origin + (0, 0, 5), barrel.origin, level.players[0]);
      }
    }
  }

  utility::flag_set("flag_barrels_exploded");
}