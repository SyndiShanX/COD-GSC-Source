/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_389453bced5e788e.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_21f6168ac622f17e;
#using script_2399696a9d953451;
#using script_2a9058c1321cd25d;
#using script_33603468db56cdce;
#using scripts\mp\agents\agent_utils.gsc;
#using script_5fe72c07c7c7fc91;
#using script_636bd827a012af12;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\outofbounds;

#namespace namespace_31b2bab150bfb17a;

function private autoexec __init__system__() {
  system::register(#"hash_b64e12bd7ce07f62", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_GEMINI_PRISON_ARMORY";
  activity_common::registeractivitytype("OB_GEMINI_PRISON_ARMORY", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_PRISON_ARMORY", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_PRISON_ARMORY", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_PRISON_ARMORY", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_GEMINI_PRISON_ARMORY");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_e04dc9c6e4e77937();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance function_73411066a8e86c00();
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
    activity_instance thread function_2f9bbbf8ef64bc66(player);
  }
}

function function_e04dc9c6e4e77937() {
  activity_instance = self;
  sbm_minecarts_breakable_barrier = getEnt("sbm_minecarts_breakable_barrier", #targetname);
  sm_minecarts_breakable_barrier = getEnt("sm_minecarts_breakable_barrier", #targetname);
  sbm_minecarts_breakable_barrier hide();
  sbm_minecarts_breakable_barrier connectpaths();
  sm_minecarts_breakable_barrier setscriptablepartstate("main", "dead_nofx");
  namespace_3e6626bdf8d0fbba::function_34a3d0cff5de2d7d();
  namespace_3e6626bdf8d0fbba::function_dfcbf5f9b3b2e6a0();
  activity_instance thread function_b317ecf8c6509b49();
  activity_instance thread function_4c86d412ebfdbccd();
  level thread function_c28c596cbfcd0e22();
  level utility::flag_set("flag_prison_minecarts_completed");
}

function function_73411066a8e86c00() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  level.var_d53163b0ef2a4488 = 1;
  activity_instance thread function_e879f3e7b663d371();
  activity_instance childthread namespace_e4f4a2557fbf8285::function_7277bfe20071c789();
  activity_instance childthread function_cbeb04c4cf0a9881();
  activity_instance childthread function_4ea083f049eea61d();
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_armory_weapon", undefined, 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_armory_equipment", undefined, 1);
  activity_instance thread ob_story_mission_utils::function_e6799e9a19df2365("s_prison_armory_cache");
  activity_instance thread function_2ce89151f0355b48();
  activity_instance thread function_5032e3d9f99a39d0();
  waitframe();
  activity_instance thread function_f93dfadbfc0c2b91();
  waitframe();
  activity_instance thread function_357fedf1dceb6d56();
  waitframe();
  activity_instance thread function_6e9ef02bb13a0a53();
  level utility::flag_wait_any("flag_prison_armory_complete", "flag_prison_armory_ambush_soldiers_defeated", "flag_trig_prison_topside_armory_ambush_enter");
  level utility::flag_wait("flag_trig_prison_topside_armory_lockers_exit");
  level utility::flag_set("flag_prison_armory_complete");
}

function function_2f9bbbf8ef64bc66(player) {
  activity_instance = self;

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    player thread namespace_3e6626bdf8d0fbba::function_96a0e2a80ed29132("flag_gemini_exfil_igc_begin");
    player thread namespace_3e6626bdf8d0fbba::function_a1f6804b27ef0d0e();
  }
}

function function_e879f3e7b663d371() {
  level endon(#"game_ended");

  if(level utility::flag("flag_prison_armory_oob_enabled")) {
    return;
  }

  var_402002104ec1b47d = getEntArray("v_oob_armory", #script_noteworthy);

  foreach(vol in var_402002104ec1b47d) {
    outofbounds::function_ea64b5c2bd16e0f5(vol);
  }

  level utility::flag_set("flag_prison_armory_oob_enabled");
}

function function_c28c596cbfcd0e22() {
  level utility::flag_wait("scriptables_ready");
  var_d10cc5d624952e85 = ["e_prison_minecarts_building1_gate_interact", "e_prison_minecarts_building2_gate_interact"];

  foreach(targetname in var_d10cc5d624952e85) {
    interact = namespace_3e6626bdf8d0fbba::get_scriptable(targetname);
    interact function_7653c765b6c7b815();
  }
}

function function_bd35a25defaa37c7() {}

function private function_5032e3d9f99a39d0() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  activity_instance thread function_1ef211d956dbb53a("sat_sm05_gemini_ai_encounter_topside_allyzombies_armory_entrance_lower_prio", 20);
  wait 1;
  activity_instance thread function_1ef211d956dbb53a("sat_sm05_gemini_ai_encounter_topside_allyzombies_armory_entrance_lower_prio2", 20);
  wait 1;
  activity_instance thread function_1ef211d956dbb53a("sat_sm05_gemini_ai_encounter_topside_allyzombies_armory_entrance_lower_prio3", 15);
  wait 1;
  activity_instance thread function_1ef211d956dbb53a("sat_sm05_gemini_ai_encounter_topside_allyzombies_armory_entrance_lower_prio4", 15);
}

function private function_1ef211d956dbb53a(var_7041d95e5cefc289, var_939a6122b3f49ea1 = 15) {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  request_id = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_7041d95e5cefc289, 0, 1, 1, 2);
  namespace_76de21d55cf80789::function_52d1342183200a8f(request_id, &function_f0a9b100ec8b5f6);
  namespace_76de21d55cf80789::function_dcf6bdb6ee9d1ca0(request_id, &function_faf6a98b1fd28693);
  namespace_76de21d55cf80789::function_d33de057e760c97b(request_id, &function_940d36a63b61d833, "flag_trig_prison_topside_spawn_zombies");

  while(!utility::flag("flag_trig_prison_topside_armory_lockers_alert")) {
    var_6328a8d099c428c = getaicount();

    if(var_6328a8d099c428c <= var_939a6122b3f49ea1) {
      namespace_76de21d55cf80789::function_48582991402cac50(request_id, 1);
      break;
    }

    wait 1;
  }
}

function function_f93dfadbfc0c2b91() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  utility::flag_wait("flag_trig_prison_topside_armory_lockers_alert");
  var_bf97c041cacb44f5 = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2("sat_sm05_gemini_ai_encounter_topside_allyzombies_armory_ambush", 0, 1, 1, 2);
  namespace_76de21d55cf80789::function_52d1342183200a8f(var_bf97c041cacb44f5, &function_f0a9b100ec8b5f6);
  namespace_76de21d55cf80789::function_dcf6bdb6ee9d1ca0(var_bf97c041cacb44f5, &function_5b8910b422e48ce0);
  namespace_76de21d55cf80789::function_d33de057e760c97b(var_bf97c041cacb44f5, &function_343d10092212696e, "flag_trig_prison_topside_spawn_zombies");

  while(!utility::flag("flag_trig_prison_topside_spawn_zombies")) {
    var_6328a8d099c428c = getaicount();

    if(var_6328a8d099c428c <= 20) {
      namespace_76de21d55cf80789::function_48582991402cac50(var_bf97c041cacb44f5, 1);
      break;
    }

    wait 1;
  }
}

function private function_f0a9b100ec8b5f6(requestid, instance, agent, userdata) {
  level endon(#"game_ended");
  agent endon(#"death");
  agent namespace_3e6626bdf8d0fbba::function_376f4cf6d212ef9b(5);
  agent childthread namespace_3e6626bdf8d0fbba::function_11266ff8ae084f14("flag_trig_prison_topside_armory_encounter_approach");
  agent childthread function_abfa65aad675e168();

  if(threatbiasgroupexists("armory_entrance_zombies")) {
    agent setthreatbiasgroup("armory_entrance_zombies");
  }

  if(!utility::flag("flag_prison_armory_ambush_soldiers_spawned")) {
    var_69fa372320ed0115 = utility::getStruct("s_prison_armory_entrance_zombie_attractor", "targetname");
    agent function_fa32376aaa88a7a2(var_69fa372320ed0115.origin, 6400);

    if(isDefined(level.var_6f1e76adcacad587)) {
      while(isDefined(level.var_6f1e76adcacad587) && level.var_6f1e76adcacad587.ai_array.size > 0) {
        ai_target = function_47c86977a18df38b(level.var_6f1e76adcacad587.ai_array, agent.origin, 6400);

        if(isalive(ai_target) && ai_target.type != "zombie") {
          agent function_f2fdf8ef124744e8(0, ai_target);
          ai_target utility::waittill_notify_or_timeout("death", 10);
          agent clearbtgoal(0);
        }

        wait 1;
      }
    }

    utility::flag_wait("flag_prison_armory_entrance_soldiers_defeated");
    var_fd02c127fb956feb = utility::getStruct("s_prison_armory_ambush_zombie_attractor", "targetname");
    agent function_fa32376aaa88a7a2(var_fd02c127fb956feb.origin, 6400);
  }

  utility::flag_wait("flag_prison_armory_topfloor_soldiers_defeated");

  if(isDefined(level.var_3a4610cde3168675)) {
    while(isDefined(level.var_3a4610cde3168675) && level.var_3a4610cde3168675.ai_array.size > 0) {
      ai_target = function_47c86977a18df38b(level.var_3a4610cde3168675.ai_array, agent.origin, 6400);

      if(isalive(ai_target) && ai_target.type != "zombie") {
        agent function_f2fdf8ef124744e8(0, ai_target);
        ai_target utility::waittill_notify_or_timeout("death", 10);
        agent clearbtgoal(0);
      }

      wait 1;
    }
  }

  utility::flag_wait("flag_prison_armory_ambush_soldiers_defeated");
  agent clearbtgoal(0);
  var_d223d9a0dc2876e4 = utility::getStruct("s_prison_armory_end_zombie_attractor", "targetname");
  agent function_fa32376aaa88a7a2(var_d223d9a0dc2876e4.origin, 4000);
  agent thread namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(768, 1536);
}

function private function_abfa65aad675e168() {
  level endon(#"game_ended", #"flag_prison_armory_ambush_soldiers_defeated");

  if(utility::flag("flag_prison_armory_ambush_soldiers_defeated")) {
    return;
  }

  while(isalive(self)) {
    namespace_3e6626bdf8d0fbba::function_f53463c3213de6a1("s_prison_armory_end_zombie_attractor", "flag_prison_armory_ambush_soldiers_spawned", 20, 10);

    if(level.players.size > 2) {
      wait randomfloatrange(1, 5);
      continue;
    }

    wait randomfloatrange(1, 9);
  }
}

function private function_faf6a98b1fd28693(requestid, userdata) {
  var_6328a8d099c428c = getaicount();

  if(var_6328a8d099c428c > 20) {
    return false;
  }

  if(utility::flag("flag_trig_prison_topside_armory_lockers_alert")) {
    return false;
  }

  return true;
}

function private function_940d36a63b61d833(requestid, userdata) {
  if(utility::flag("flag_trig_prison_topside_armory_lockers_alert")) {
    return true;
  }

  return false;
}

function private function_5b8910b422e48ce0(requestid, userdata) {
  var_6328a8d099c428c = getaicount();

  if(var_6328a8d099c428c > 20) {
    return false;
  }

  if(utility::flag("flag_trig_prison_topside_spawn_zombies")) {
    return false;
  }

  return true;
}

function private function_343d10092212696e(requestid, userdata) {
  if(utility::flag("flag_trig_prison_topside_spawn_zombies")) {
    return true;
  }

  return false;
}

function function_75a45b38e9980e4c() {}

function function_88caaa909a57c15a() {
  if(!isDefined(level.var_6f1e76adcacad587)) {
    level.var_6f1e76adcacad587 = spawnStruct();

    if(!isDefined(level.var_6f1e76adcacad587.ai_array)) {
      level.var_6f1e76adcacad587.ai_array = [];
    }
  }

  if(!isDefined(level.var_9deba1900cbce730)) {
    level.var_9deba1900cbce730 = spawnStruct();

    if(!isDefined(level.var_9deba1900cbce730.ai_array)) {
      level.var_9deba1900cbce730.ai_array = [];
    }
  }

  if(!isDefined(level.var_7591deaf87d32672)) {
    level.var_7591deaf87d32672 = spawnStruct();

    if(!isDefined(level.var_7591deaf87d32672.ai_array)) {
      level.var_7591deaf87d32672.ai_array = [];
    }
  }

  if(!isDefined(level.var_3a4610cde3168675)) {
    level.var_3a4610cde3168675 = spawnStruct();

    if(!isDefined(level.var_3a4610cde3168675.ai_array)) {
      level.var_3a4610cde3168675.ai_array = [];
    }
  }
}

function function_4c86d412ebfdbccd() {
  activity_instance = self;
  level endon(#"game_ended");
  function_88caaa909a57c15a();
  activity_instance namespace_3e6626bdf8d0fbba::function_51e3aaef58423855("sat_sm04_gemini_ai_encounter_topside_soldiers_armory_entrance", &function_96f6d9c16cdc775d, undefined, "flag_trig_prison_topside_armory_lockers_exit", 2, 0, undefined, &function_99dd2ca38a8e408f);
  waitframe();
  activity_instance childthread function_630092c7c4c0766c();
  activity_instance childthread function_9f718d8036c66ef4();
}

function private function_357fedf1dceb6d56() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  function_88caaa909a57c15a();
  level utility::flag_wait_any("flag_prison_minecarts_completed", "flag_trig_prison_topside_armory_encounter_approach");
  activity_instance namespace_3e6626bdf8d0fbba::function_51e3aaef58423855("sat_sm04_gemini_ai_encounter_topside_soldiers_armory_topfloor", &function_a49a30b07521a31a, undefined, "flag_trig_prison_topside_armory_lockers_exit", 2, 0, undefined, &function_eaf1221a422a22fe);
  waitframe();
  activity_instance childthread function_c95f8d2c45910877();
}

function private function_6e9ef02bb13a0a53() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  function_88caaa909a57c15a();
  utility::flag_wait_any("flag_trig_prison_topside_armory_lockers_entrance", "flag_prison_armory_entrance_soldiers_defeated");
  activity_instance namespace_3e6626bdf8d0fbba::function_51e3aaef58423855("sat_sm04_gemini_ai_encounter_topside_soldiers_armory_ambush", &function_52bb0c3030467dab, undefined, "flag_trig_prison_topside_spawn_zombies", 2, 0, &function_dcf138133db65c94, &function_eab38c35737b550d);
  waitframe();
  activity_instance childthread function_76ad9539a4e2c1c2();
}

function private function_dcf138133db65c94(requestid, userdata, wavenumber) {
  if(utility::flag("flag_trig_prison_topside_armory_ambush_enter")) {
    return false;
  }

  data = function_9b649316adcccbaa(requestid);

  if(data.ai.size <= 2) {
    return true;
  }

  return false;
}

function private function_99dd2ca38a8e408f(requestid, userdata) {
  utility::flag_set("flag_prison_armory_entrance_soldiers_spawned");
}

function private function_eaf1221a422a22fe(requestid, userdata) {
  utility::flag_set("flag_prison_armory_topfloor_soldiers_spawned");
}

function private function_eab38c35737b550d(requestid, userdata) {
  utility::flag_set("flag_prison_armory_ambush_soldiers_spawned");
}

function private function_96f6d9c16cdc775d(requestid, instance, agent, userdata) {
  level endon(#"game_ended");
  agent endon(#"death");

  if(agent.basearchetype != "zombie_base") {
    agent thread namespace_3e6626bdf8d0fbba::function_7653e4bbe774fb50(level.var_6f1e76adcacad587);
  }

  if(isDefined(agent.directorspawndata.script_noteworthy)) {
    switch (agent.directorspawndata.script_noteworthy) {
      case #"hash_c9ce32066612c729":
        agent.var_ee914ad666562200 = 1;
        agent.dontmeleeme = 0;
        childthread function_4572e24f114ee387();
        agent agent_utils::function_1874e18b42e6d814(&namespace_3e6626bdf8d0fbba::function_cb3d5af3567a0360);
        agent thread namespace_3e6626bdf8d0fbba::function_7653e4bbe774fb50(level.var_9deba1900cbce730);
        break;
      case #"hash_c6e5431e8d48296d":
        if(threatbiasgroupexists("armory_entrance_door_soldiers")) {
          agent setthreatbiasgroup("armory_entrance_door_soldiers");
        }
      default:
        agent agent_utils::function_1874e18b42e6d814(&namespace_3e6626bdf8d0fbba::function_cb3d5af3567a0360);
        break;
    }
  }
}

function private function_a49a30b07521a31a(requestid, instance, agent, userdata) {
  level endon(#"game_ended");
  agent endon(#"death");

  if(agent.basearchetype != "zombie_base") {
    agent thread namespace_3e6626bdf8d0fbba::function_7653e4bbe774fb50(level.var_7591deaf87d32672);
  }

  if(isDefined(agent.directorspawndata.script_noteworthy)) {
    switch (agent.directorspawndata.script_noteworthy) {
      case #"hash_e74d0511a87c87dc":
        agent childthread function_4f6cba02127c4928();
      default:
        agent agent_utils::function_1874e18b42e6d814(&namespace_3e6626bdf8d0fbba::function_cb3d5af3567a0360);
        break;
    }
  }
}

function private function_52bb0c3030467dab(requestid, instance, agent, userdata) {
  level endon(#"game_ended");
  agent endon(#"death");

  if(agent.basearchetype != "zombie_base") {
    agent thread namespace_3e6626bdf8d0fbba::function_7653e4bbe774fb50(level.var_3a4610cde3168675);
  }

  if(isDefined(agent.directorspawndata.script_noteworthy)) {
    switch (agent.directorspawndata.script_noteworthy) {
      case #"hash_4ad475e6e15635bd":
        agent.dontmeleeme = 0;
        agent.goalradius = 384;
        break;
      default:
        agent agent_utils::function_1874e18b42e6d814(&namespace_3e6626bdf8d0fbba::function_cb3d5af3567a0360);
        break;
    }
  }
}

function private function_4572e24f114ee387() {
  utility::flag_wait("flag_trig_armory_entrance_blockade_free");
  wait randomfloatrange(1, 3);

  iprintln("<dev string:x24>");

  self.var_ee914ad666562200 = 0;
  self.goalradius = 64;
}

function private function_630092c7c4c0766c() {
  activity_instance = self;
  utility::flag_wait("flag_prison_armory_entrance_soldiers_spawned");
  assert(isDefined(level.var_6f1e76adcacad587), "<dev string:x37>");

  while(level.var_6f1e76adcacad587.ai_array.size > 0) {
    waitframe();
    level.var_6f1e76adcacad587 namespace_3e6626bdf8d0fbba::function_662bc797edfdfa9d("soldier");
  }

  utility::flag_set("flag_prison_armory_entrance_soldiers_defeated");

  iprintlnbold("<dev string:x67>");

  activity_instance thread namespace_3e6626bdf8d0fbba::function_b8a6e5d594fbfcc3("s_prison_armory_ambush_zombie_attractor", undefined, "flag_prison_topside_armory_lockers_combat", 1);
}

function private function_9f718d8036c66ef4() {
  activity_instance = self;
  utility::flag_wait("flag_prison_armory_entrance_soldiers_spawned");
  assert(isDefined(level.var_9deba1900cbce730), "<dev string:x37>");

  while(level.var_9deba1900cbce730.ai_array.size > 0) {
    waitframe();
    level.var_9deba1900cbce730 namespace_3e6626bdf8d0fbba::function_662bc797edfdfa9d("soldier");
  }

  utility::flag_set("flag_prison_armory_entrance_riotshields_defeated");

  iprintlnbold("<dev string:x95>");
}

function private function_c95f8d2c45910877() {
  activity_instance = self;
  utility::flag_wait("flag_prison_armory_topfloor_soldiers_spawned");
  assert(isDefined(level.var_7591deaf87d32672), "<dev string:xc6>");

  while(level.var_7591deaf87d32672.ai_array.size > 0) {
    waitframe();
    level.var_7591deaf87d32672 namespace_3e6626bdf8d0fbba::function_662bc797edfdfa9d("soldier");
  }

  utility::flag_set("flag_prison_armory_topfloor_soldiers_defeated");

  iprintlnbold("<dev string:xfd>");
}

function private function_76ad9539a4e2c1c2() {
  activity_instance = self;
  utility::flag_wait("flag_prison_armory_ambush_soldiers_spawned");
  assert(isDefined(level.var_3a4610cde3168675), "<dev string:x12b>");

  while(level.var_3a4610cde3168675.ai_array.size > 0) {
    waitframe();
    level.var_3a4610cde3168675 namespace_3e6626bdf8d0fbba::function_662bc797edfdfa9d("soldier");
  }

  utility::flag_set("flag_prison_armory_ambush_soldiers_defeated");

  iprintlnbold("<dev string:x15c>");

  activity_instance thread namespace_3e6626bdf8d0fbba::function_b8a6e5d594fbfcc3("s_prison_armory_end_zombie_attractor", undefined, "flag_trig_prison_topside_spawn_zombies", 1);
}

function private function_4f6cba02127c4928() {
  self endon(#"death");

  if(!isDefined(level.var_7591deaf87d32672)) {
    level.var_7591deaf87d32672 = spawnStruct();

    if(!isDefined(level.var_7591deaf87d32672.ai_array)) {
      level.var_7591deaf87d32672.ai_array = [];
    }
  }

  thread namespace_3e6626bdf8d0fbba::function_7653e4bbe774fb50(level.var_7591deaf87d32672);
  self.ignoreall = 1;
  self.ignoreme = 1;
  childthread function_1919cf9c0272c017();
  childthread function_72dc2b07aff2dd68();
  utility::flag_wait("flag_trig_prison_topside_armory_lockers_entrance");
  self.ignoreme = 0;
  utility::waittill_any("damage", "bulletwhizby", "notify_armory_secondfloor_player_presence", "grenade danger", "proximity", "ally_damaged", "ally_killed");
  utility::flag_set("flag_prison_topside_armory_lockers_combat");
  self notify(#"hash_915fa10aa5181997");

  foreach(guy in level.var_7591deaf87d32672.ai_array) {
    if(isalive(guy)) {
      guy thread utility::delay_notify(randomfloatrange(0.5, 1.5), "notify_armory_secondfloor_player_presence", "death");
    }
  }

  self.ignoreall = 0;

  while(level.var_7591deaf87d32672.ai_array.size > 1) {
    level.var_7591deaf87d32672 namespace_3e6626bdf8d0fbba::function_662bc797edfdfa9d("soldier");
    waitframe();
  }

  vol_armory_exit = getEnt("vol_armory_exit", #targetname);
  self setgoalvolumeauto(vol_armory_exit);
}

function private function_72dc2b07aff2dd68() {
  self endon(#"death", #"hash_915fa10aa5181997");
  level utility::flag_wait("flag_trig_prison_topside_armory_lockers_alert");
  var_3e56e244bac93487 = gettime() + utility::function_4b74c15943231980(randomfloatrange(4, 6));

  while(gettime() < var_3e56e244bac93487) {
    a_players = getplayersinradius(self.origin, 128);

    if(a_players.size > 0) {
      break;
    }

    wait 1;
  }

  self notify(#"notify_armory_secondfloor_player_presence");
}

function private function_1919cf9c0272c017() {
  self endon(#"death", #"hash_915fa10aa5181997");
  var_b691beb95f0bfacc = utility::getStructArray("s_armory_topfloor_set_dressing_shootat_target", "targetname");

  if(!isDefined(var_b691beb95f0bfacc) || var_b691beb95f0bfacc.size <= 0) {
    iprintlnbold("<dev string:x188>");

    return;
  }

  var_8984d7884c36c7b0 = utility::array_random(var_b691beb95f0bfacc);
  var_db535fce4e9b23a3 = randomintrange(20, 45);

  for(shots_fired = 0; true; shots_fired = 0) {
    if(shots_fired < var_db535fce4e9b23a3) {
      self shoot(1, var_8984d7884c36c7b0.origin, 1, 1, 0);
      shots_fired += 1;
      wait 0.125;
      continue;
    }

    wait 1.5;
    var_8984d7884c36c7b0 = utility::array_random(var_b691beb95f0bfacc);
  }
}

function private function_2ce89151f0355b48() {
  iprintlnbold("<dev string:x1c4>");

  if(isDefined(level.var_e0dd2d1dd76b9c3f)) {
    level.var_e0dd2d1dd76b9c3f namespace_3e6626bdf8d0fbba::function_662bc797edfdfa9d("soldier");

    if(level.var_e0dd2d1dd76b9c3f.ai_array.size > 0) {
      foreach(guy in level.var_e0dd2d1dd76b9c3f.ai_array) {
        if(isalive(guy)) {
          guy namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(512, 1024);
        }
      }
    }
  }

  if(isDefined(level.var_c5fdbf7b47e210ae)) {
    level.var_c5fdbf7b47e210ae namespace_3e6626bdf8d0fbba::function_662bc797edfdfa9d("zombie_base");

    if(level.var_c5fdbf7b47e210ae.ai_array.size > 0) {
      foreach(var_95e210b9b3228eab in level.var_c5fdbf7b47e210ae.ai_array) {
        if(isalive(var_95e210b9b3228eab)) {
          var_95e210b9b3228eab namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(512, 1024);
        }
      }
    }
  }
}

function function_4152716244a63d96() {}

function function_b317ecf8c6509b49() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  var_43921ea2e3c00c52 = utility::getStructArray("scene_armory_feeding_zmb", "targetname");
  var_ff36a3dc12531aee = var_43921ea2e3c00c52.size * 3;
  var_d34f383fd9317e14 = getaispeciesarray("all", "zombie");
  var_5314729e5483f43a = 0;

  foreach(guy in var_d34f383fd9317e14) {
    var_f912c3050ae9e947 = guy namespace_3e6626bdf8d0fbba::function_d4451e723cacc364();

    if(!var_f912c3050ae9e947) {
      guy namespace_3e6626bdf8d0fbba::function_6db88e9571f4e393();
      var_5314729e5483f43a += 1;
      var_d34f383fd9317e14 = arrayremove(var_d34f383fd9317e14, guy);
    }

    if(var_5314729e5483f43a >= var_ff36a3dc12531aee) {
      break;
    }
  }

  activity_instance thread namespace_3e6626bdf8d0fbba::function_b2e3b9ccdce5ec87("scene_armory_feeding_zmb", undefined, undefined, undefined, "flag_prison_armory_complete");
  utility::flag_set("flag_armory_setdressing_initiated");
  level.var_d9600188c0b05bac = utility::getent_or_struct_array("sm_armory_battle_setdressing", "targetname");
}

function function_f5427601b43a8b8b() {}

function private function_4ea083f049eea61d() {
  ob_story_mission_utils::function_689502f655e7322f("OB_GEMINI_PRISON_ARMORY");
  namespace_261e6593c1f614bf::function_759924b87215156b(0, 1, level.players);
  level utility::flag_wait("flag_trig_prison_topside_armory_lockers_exit");
  waitframe();
  ob_story_mission_utils::function_689502f655e7322f("OB_GEMINI_PRISON_TOPSIDE");
}

function private function_cbeb04c4cf0a9881() {
  activity_instance = self;
  activity_instance.var_81c59024e0ba036 = spawnStruct();
  activity_instance.var_81c59024e0ba036.objective = "sat_ob_objectivemarker_storymissionmain";
  activity_instance.var_81c59024e0ba036.waypoint = "sat_ob_objectivemarker_location";
  activity_instance thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "s_obj_prison_armory_lockers", activity_instance.var_81c59024e0ba036, "notify_prison_armory_waypoint_lockers", undefined, undefined, 1);
  level utility::flag_wait("flag_trig_prison_armory_lockers_approach");
  namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d("s_obj_prison_armory_lockers");
  waitframe();
  activity_instance thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "s_obj_prison_armory_exit", "sat_ob_objectivemarker_location", "notify_prison_armory_waypoint_exit", undefined, undefined, 1);
}