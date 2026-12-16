/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_648d6db075416416.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_21f6168ac622f17e;
#using script_2304453c69e996e2;
#using script_2a9058c1321cd25d;
#using script_33603468db56cdce;
#using script_389453bced5e788e;
#using scripts\mp\agents\agent_utils.gsc;
#using script_5a7f5653d552ce86;
#using script_5fe72c07c7c7fc91;
#using script_636bd827a012af12;
#using script_bc583bbfb8daf6b;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_interact;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\outofbounds;

#namespace namespace_325e21231ce5a0e0;

function private autoexec __init__system__() {
  system::register(#"hash_94035570a5e3d88", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_GEMINI_PRISON_TOPSIDE";
  activity_common::registeractivitytype("OB_GEMINI_PRISON_TOPSIDE", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_PRISON_TOPSIDE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_PRISON_TOPSIDE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_PRISON_TOPSIDE", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_GEMINI_PRISON_TOPSIDE");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_9d9e0761ceca731();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance function_2f94bfd565694072();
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
    activity_instance thread function_9912637112429888(player);
  }
}

function function_9d9e0761ceca731() {
  activity_instance = self;
  sbm_minecarts_breakable_barrier = getEnt("sbm_minecarts_breakable_barrier", #targetname);
  sm_minecarts_breakable_barrier = getEnt("sm_minecarts_breakable_barrier", #targetname);
  sbm_minecarts_breakable_barrier hide();
  sbm_minecarts_breakable_barrier connectpaths();
  sm_minecarts_breakable_barrier setscriptablepartstate("main", "dead_nofx");
  utility::flag_set("flag_trig_prison_topside_spawn_zombies");
  utility::flag_set("flag_prison_armory_complete");
  namespace_3e6626bdf8d0fbba::function_34a3d0cff5de2d7d();
  namespace_3e6626bdf8d0fbba::function_dfcbf5f9b3b2e6a0();
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_armory_weapon", undefined, 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_armory_equipment", undefined, 1);
  activity_instance thread ob_story_mission_utils::function_e6799e9a19df2365("s_prison_armory_cache");
  activity_instance thread namespace_31b2bab150bfb17a::function_e879f3e7b663d371();
}

function function_2f94bfd565694072() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  level.var_d53163b0ef2a4488 = 1;
  activity_instance childthread function_5e9eddeb41a2b4d7();
  activity_instance childthread function_d777c22ec9110368();
  activity_instance childthread function_3c6ef4db7eb04ab7();
  activity_instance childthread function_9c5924de5ad05bf();
  activity_instance childthread namespace_e4f4a2557fbf8285::function_3659422881b9539b();
  level.onplayerdamaged = &namespace_3e6626bdf8d0fbba::function_24410a0d29b3ba36;
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_topside_armory_weapon", undefined, 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_prison_topside_equipment", undefined, 1);
  activity_instance thread function_f87366f66596a16a();
  waitframe();
  activity_instance thread function_fe77f971d20e0cda();
  waitframe();
  activity_instance thread function_6a1f7d6d9bbb0a73();
  waitframe();
  activity_instance thread function_721c48645685c147();
  level utility::flag_wait("flag_prison_topside_completed");
}

function function_9912637112429888(player) {
  activity_instance = self;
  player thread namespace_3e6626bdf8d0fbba::function_bbf656a0b4c64354();

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    player thread namespace_3e6626bdf8d0fbba::function_96a0e2a80ed29132("flag_gemini_exfil_igc_begin");
    player thread namespace_3e6626bdf8d0fbba::function_a1f6804b27ef0d0e();
  }
}

function private function_a997d4a88b73ae09() {
  level endon(#"game_ended", #"flag_trig_prison_topside_advance");
  activity_instance = self;
  var_3c3c0b29fd0f0eda = utility::getStructArray("s_prison_topside_enter_magic_grenade", "targetname");
  wait 1;

  while(!utility::flag("flag_trig_prison_topside_advance")) {
    if(var_3c3c0b29fd0f0eda.size == 0) {
      break;
    }

    n_wait = 1;
    temparray = function_aa72fc373c82d642(var_3c3c0b29fd0f0eda);

    if(temparray.size > 1) {
      var_d542438151972d9b = level.var_de1f81b0d63071e9.ai_array[0];

      if(isDefined(var_d542438151972d9b)) {
        zombie = temparray[0];
        var_f29cbbf82d90ef7e = temparray[1];
        var_d542438151972d9b launchgrenade("sat_frag_grenade_mp", zombie.origin + (0, 0, 10), (0, 0, 0), 0.05);

        if(utility::flag("flag_prison_armory_complete")) {
          var_3c3c0b29fd0f0eda = arrayremove(var_3c3c0b29fd0f0eda, var_f29cbbf82d90ef7e);
          n_wait = randomfloatrange(5, 15);
        } else {
          n_wait = randomfloatrange(2, 8);
        }
      }
    }

    wait n_wait;
  }
}

function private function_f531838f1e93111f() {
  level endon(#"game_ended", #"flag_prison_topside_completed");
  activity_instance = self;
  var_3c3c0b29fd0f0eda = utility::getStructArray("s_prison_topside_exit_magic_grenade", "targetname");
  wait 1;

  while(!utility::flag("flag_prison_topside_completed")) {
    if(var_3c3c0b29fd0f0eda.size == 0) {
      break;
    }

    n_wait = 1;
    temparray = function_aa72fc373c82d642(var_3c3c0b29fd0f0eda);

    if(temparray.size > 1) {
      var_d542438151972d9b = level.var_a089036921d6d51a.ai_array[0];

      if(isDefined(var_d542438151972d9b)) {
        zombie = temparray[0];
        var_f29cbbf82d90ef7e = temparray[1];
        var_d542438151972d9b launchgrenade("sat_frag_grenade_mp", zombie.origin + (0, 0, 10), (0, 0, 0), 0.05);
        n_wait = randomfloatrange(2, 8);
      }
    }

    wait n_wait;
  }
}

function private function_aa72fc373c82d642(var_3c3c0b29fd0f0eda) {
  var_3c3c0b29fd0f0eda = arrayrandomize(var_3c3c0b29fd0f0eda);
  a_players = ob_story_mission_utils::function_5d03384bb6625b2e();
  var_2a2088d2fea72e50 = [];

  for(i = 0; i < var_3c3c0b29fd0f0eda.size; i++) {
    var_d0bf10f61a87b364 = getaiarrayinradius(var_3c3c0b29fd0f0eda[i].origin, 256, a_players[0].team);

    if(var_d0bf10f61a87b364.size > 1) {
      var_d0bf10f61a87b364 = function_628bac9faa9d1e86(var_d0bf10f61a87b364, var_3c3c0b29fd0f0eda[i].origin);
      return [var_d0bf10f61a87b364[0], var_3c3c0b29fd0f0eda[i]];
    }

    waitframe();
  }

  return var_2a2088d2fea72e50;
}

function function_5e9eddeb41a2b4d7() {
  level endon(#"game_ended");

  if(level utility::flag("flag_prison_topside_oob_enabled")) {
    return;
  }

  var_c2265297e3ffaee3 = getEntArray("v_oob_topside", #script_noteworthy);

  foreach(vol in var_c2265297e3ffaee3) {
    outofbounds::function_ea64b5c2bd16e0f5(vol);
  }

  level utility::flag_set("flag_prison_topside_oob_enabled");
}

function function_d777c22ec9110368() {
  if(!isDefined(level.var_d9600188c0b05bac)) {
    level.var_d9600188c0b05bac = utility::getent_or_struct_array("sm_armory_battle_setdressing", "targetname");
  }

  if(level.var_d9600188c0b05bac.size > 0) {
    foreach(item in level.var_d9600188c0b05bac) {
      item delete();
    }
  }

  level.var_d9600188c0b05bac = undefined;
}

function function_bd35a25defaa37c7() {}

function private function_fe77f971d20e0cda() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  activity_instance thread function_562cb2caf28424d8("sat_sm04_gemini_ai_encounter_topside_allyzombies_lowerprio", 25);
  wait 1;
  activity_instance thread function_562cb2caf28424d8("sat_sm04_gemini_ai_encounter_topside_allyzombies_left", 25);
  wait 1;
  activity_instance thread function_562cb2caf28424d8("sat_sm04_gemini_ai_encounter_topside_allyzombies_right", 25);
  wait 1;
  activity_instance thread function_562cb2caf28424d8("sat_sm04_gemini_ai_encounter_topside_allyzombies_lowerprio2", 25);
  wait 1;
  activity_instance thread function_562cb2caf28424d8("sat_sm04_gemini_ai_encounter_topside_allyzombies_lowerprio3", 20);
  wait 1;
  activity_instance thread function_562cb2caf28424d8("sat_sm04_gemini_ai_encounter_topside_allyzombies_lowerprio4", 20);
}

function private function_562cb2caf28424d8(var_7041d95e5cefc289, var_939a6122b3f49ea1 = 20) {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  request_id = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_7041d95e5cefc289, 0, 1, 1, 2);
  namespace_76de21d55cf80789::function_52d1342183200a8f(request_id, &function_25b62ee6cc97bbb0);
  namespace_76de21d55cf80789::function_dcf6bdb6ee9d1ca0(request_id, &function_f9638e72e954a215);
  namespace_76de21d55cf80789::function_d33de057e760c97b(request_id, &function_cd1c30ee2467f095);

  while(!utility::flag("flag_prison_topside_completed")) {
    var_6328a8d099c428c = getaicount();

    if(var_6328a8d099c428c <= var_939a6122b3f49ea1) {
      namespace_76de21d55cf80789::function_48582991402cac50(request_id, 1);
      break;
    }

    wait 1;
  }
}

function private function_25b62ee6cc97bbb0(requestid, instance, agent, userdata) {
  level endon(#"game_ended");
  agent endon(#"death");
  agent namespace_3e6626bdf8d0fbba::function_376f4cf6d212ef9b(5);
  agent childthread namespace_3e6626bdf8d0fbba::function_11266ff8ae084f14("flag_trig_prison_topside_advance");
  agent childthread function_eaf062a41330a592();

  if(!isDefined(level.vol_topside_soldier_fallback)) {
    level.vol_topside_soldier_fallback = getEnt("vol_topside_soldier_fallback", #targetname);
  }

  if(!isDefined(level.vol_finalpush_soldier_main)) {
    level.vol_finalpush_soldier_main = getEnt("vol_finalpush_soldier_main", #targetname);
  }

  agent.var_18df753f0509540c = 0;

  while(!utility::flag("flag_topside_soldiers_defeated")) {
    if(agent.directorspawndata.script_noteworthy == "zombie_topside_left" && level.var_e5810ebf65166f.ai_array.size > 0) {
      agent function_8ea5fa7096858b27("left");
    } else if(agent.directorspawndata.script_noteworthy == "zombie_topside_right" && level.var_bb6a3e8c28c97160.ai_array.size > 0) {
      agent function_8ea5fa7096858b27("right");
    } else {
      agent function_8ea5fa7096858b27("default");
    }

    wait 1;
  }

  agent namespace_3e6626bdf8d0fbba::ai_nerf(undefined, "run");
  utility::flag_wait("flag_topside_soldiers_defeated");
  agent clearbtgoal(0);
  waitframe();
  agent function_fa32376aaa88a7a2(level.vol_finalpush_soldier_main.origin, 6000);
  agent function_dd3b2de3b28ea995(0, level.vol_finalpush_soldier_main);
  utility::flag_wait("flag_prison_topside_completed");
  agent thread namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(768, 1536);
}

function private function_eaf062a41330a592() {
  level endon(#"game_ended", #"flag_topside_soldiers_defeated");

  if(utility::flag("flag_topside_soldiers_defeated")) {
    return;
  }

  while(isalive(self)) {
    if(level.players.size > 2) {
      namespace_3e6626bdf8d0fbba::function_f53463c3213de6a1("s_finalpush_breakable_barrier", "flag_prison_topside_completed", 20, 10);
      wait randomfloatrange(1, 9);
      continue;
    }

    namespace_3e6626bdf8d0fbba::function_f53463c3213de6a1("s_finalpush_breakable_barrier", "flag_prison_topside_completed", 25, 15);
    wait randomfloatrange(5, 15);
  }
}

function private function_8ea5fa7096858b27(var_a6ae733f458b04f0) {
  self endon(#"death");
  level.var_de1f81b0d63071e9 namespace_3e6626bdf8d0fbba::function_662bc797edfdfa9d("soldier");
  var_3fd89bd4d3f2e0a4 = level.var_de1f81b0d63071e9.ai_array;

  switch (var_a6ae733f458b04f0) {
    case #"hash_c9b3133a17a3b2d0":
      level.var_e5810ebf65166f namespace_3e6626bdf8d0fbba::function_662bc797edfdfa9d("soldier");
      var_3fd89bd4d3f2e0a4 = level.var_e5810ebf65166f.ai_array;
      break;
    case #"hash_96815ce4f2a3dbc5":
      level.var_bb6a3e8c28c97160 namespace_3e6626bdf8d0fbba::function_662bc797edfdfa9d("soldier");
      var_3fd89bd4d3f2e0a4 = level.var_bb6a3e8c28c97160.ai_array;
      break;
    default:
      break;
  }

  var_d580eedbdb7a2967 = undefined;

  if(var_3fd89bd4d3f2e0a4.size > 0) {
    var_fc08d8e25c485238 = function_47c86977a18df38b(var_3fd89bd4d3f2e0a4, self.origin, 6400);

    if(isalive(var_fc08d8e25c485238) && var_fc08d8e25c485238.basearchetype == "soldier" && !var_fc08d8e25c485238.var_da12c7c0e90eae41) {
      var_d580eedbdb7a2967 = var_fc08d8e25c485238;
    }
  }

  if(isDefined(var_d580eedbdb7a2967)) {
    self.var_18df753f0509540c = 0;
    self clearbtgoal(0);
    waitframe();
    self function_f2fdf8ef124744e8(0, var_d580eedbdb7a2967);
    var_d580eedbdb7a2967 utility::waittill_notify_or_timeout("death", 10);
    self clearbtgoal(0);
    return;
  }

  if(!self.var_18df753f0509540c) {
    self clearbtgoal(0);
    waitframe();

    if(utility::flag("flag_topside_soldiers_reinforcements_spawned")) {
      self function_fa32376aaa88a7a2(level.vol_finalpush_soldier_main.origin, 6000);
      self function_dd3b2de3b28ea995(0, level.vol_finalpush_soldier_main);
    } else {
      self function_fa32376aaa88a7a2(level.vol_topside_soldier_fallback.origin, 6000);
      self function_dd3b2de3b28ea995(0, level.vol_topside_soldier_fallback);
    }

    self.var_18df753f0509540c = 1;
  }
}

function private function_f9638e72e954a215(requestid, userdata) {
  var_6328a8d099c428c = getaicount();

  if(!utility::flag("flag_trig_prison_topside_advance")) {
    if(var_6328a8d099c428c > 20) {
      return false;
    }
  } else if(var_6328a8d099c428c > 25) {
    return false;
  }

  return true;
}

function private function_cd1c30ee2467f095(requestid, userdata) {
  if(utility::flag("flag_prison_topside_completed")) {
    return true;
  }

  return false;
}

function function_75a45b38e9980e4c() {}

function function_b6045eb9534192d2() {
  if(!isDefined(level.var_de1f81b0d63071e9)) {
    level.var_de1f81b0d63071e9 = spawnStruct();

    if(!isDefined(level.var_de1f81b0d63071e9.ai_array)) {
      level.var_de1f81b0d63071e9.ai_array = [];
    }
  }

  if(!isDefined(level.var_e5810ebf65166f)) {
    level.var_e5810ebf65166f = spawnStruct();

    if(!isDefined(level.var_e5810ebf65166f.ai_array)) {
      level.var_e5810ebf65166f.ai_array = [];
    }
  }

  if(!isDefined(level.var_bb6a3e8c28c97160)) {
    level.var_bb6a3e8c28c97160 = spawnStruct();

    if(!isDefined(level.var_bb6a3e8c28c97160.ai_array)) {
      level.var_bb6a3e8c28c97160.ai_array = [];
    }
  }

  if(!isDefined(level.var_a089036921d6d51a)) {
    level.var_a089036921d6d51a = spawnStruct();

    if(!isDefined(level.var_a089036921d6d51a.ai_array)) {
      level.var_a089036921d6d51a.ai_array = [];
    }
  }
}

function function_f87366f66596a16a() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  function_b6045eb9534192d2();
  waitframe();
  activity_instance thread function_a997d4a88b73ae09();
  activity_instance namespace_3e6626bdf8d0fbba::function_51e3aaef58423855("sat_sm04_gemini_ai_encounter_topside_soldiers_sniper", &function_44fd60df8323e320, undefined, "flag_prison_topside_completed", 2, 0, undefined, &function_6410262e160e569c);
  waitframe();
  activity_instance namespace_3e6626bdf8d0fbba::function_51e3aaef58423855("sat_sm04_gemini_ai_encounter_topside_soldiers_right", &function_44fd60df8323e320, undefined, "flag_prison_topside_completed", 2, 0, &function_74b07db499b710d7, &function_6273915f31b6515);
  waitframe();
  activity_instance namespace_3e6626bdf8d0fbba::function_51e3aaef58423855("sat_sm04_gemini_ai_encounter_topside_soldiers_left", &function_44fd60df8323e320, undefined, "flag_prison_topside_completed", 2, 0, &function_74b07db499b710d7, &function_fb5c851b5eee604a);
  waitframe();
  activity_instance thread function_3e694b3d197fa30b();
}

function private function_6410262e160e569c(requestid, userdata) {
  utility::flag_set("flag_prison_topside_sniper_soldiers_spawned");
}

function private function_fb5c851b5eee604a(requestid, userdata) {
  utility::flag_set("flag_prison_topside_left_soldiers_spawned");
}

function private function_6273915f31b6515(requestid, userdata) {
  utility::flag_set("flag_prison_topside_right_soldiers_spawned");
}

function private function_74b07db499b710d7(requestid, userdata, wavenumber) {
  if(utility::flag("flag_trig_prison_topside_assault")) {
    ai_spawn_director::function_c0dbeea93ba5e2fe(requestid, 0);
    return false;
  }

  data = function_9b649316adcccbaa(requestid);

  if(data.ai.size <= 2) {
    return true;
  }

  return false;
}

function private function_6a1f7d6d9bbb0a73() {
  activity_instance = self;
  level endon(#"game_ended");
  function_b6045eb9534192d2();
  waitframe();
  msg = utility::flag_wait_any_return("flag_trig_prison_topside_convergence_left", "flag_trig_prison_topside_convergence_right", "flag_prison_topside_completed");
  utility::flag_set("flag_topside_soldiers_reinforcements");

  if(utility::flag("flag_trig_prison_topside_convergence_left")) {
    function_415dce586b759c1b("sat_sm04_gemini_ai_encounter_topside_soldiers_vehicleright");
    wait 1.5;
    function_415dce586b759c1b("sat_sm04_gemini_ai_encounter_topside_soldiers_vehicleleft");
  } else {
    function_415dce586b759c1b("sat_sm04_gemini_ai_encounter_topside_soldiers_vehicleleft_alt");
    wait 1.5;

    if(!utility::flag("flag_prison_topside_completed")) {
      function_415dce586b759c1b("sat_sm04_gemini_ai_encounter_topside_soldiers_vehicleright_alt");
    }
  }

  utility::flag_set("flag_topside_soldiers_reinforcements_spawned");
  activity_instance thread function_7d63433fe9d05ee3();
  utility::flag_wait_any("flag_topside_soldiers_defeated", "flag_prison_topside_completed");

  if(!utility::flag("flag_prison_topside_completed")) {
    activity_instance thread function_f531838f1e93111f();
  }
}

function private function_415dce586b759c1b(var_bd3dc139b2001bb2) {
  level endon(#"game_ended");
  request_id = ai_spawn_director::function_80502e55e6a8229a(var_bd3dc139b2001bb2);
  ai_spawn_director::function_b28d0dc6aeb87f0b(request_id, &function_9898c16aa4dd47ac);
  ai_spawn_director::function_71b3c575c1426546(request_id, &function_44fd60df8323e320);
  function_ef57f478f96b050c(request_id, 1);
  level thread function_f63705e0e58b0c8(request_id);
}

function private function_f63705e0e58b0c8(request_id) {
  level endon(#"game_ended");
  utility::flag_wait("flag_gemini_exfil_igc_begin");
  ai_spawn_director::function_c0dbeea93ba5e2fe(request_id, 0, 0);
}

function private function_9898c16aa4dd47ac(requestid, userdata, vehicle, data) {
  vehicle_interact::allow_use(vehicle, 0);
  vehicle vehicle_turnengineon();
}

function private function_44fd60df8323e320(requestid, instance, agent, userdata) {
  level endon(#"game_ended");
  agent endon(#"death");

  if(agent.basearchetype == "zombie_base") {
    iprintlnbold("<dev string:x24>");
  }

  agent agent_utils::function_1874e18b42e6d814(&namespace_3e6626bdf8d0fbba::function_cb3d5af3567a0360);
  agent.binvehicle = 0;

  if(isDefined(agent.directorspawndata.script_noteworthy)) {
    switch (agent.directorspawndata.script_noteworthy) {
      case #"hash_abcf18db72a33953":
        agent.binvehicle = 1;
      case #"hash_5798a4eae2f06f4e":
        agent thread namespace_3e6626bdf8d0fbba::function_7653e4bbe774fb50(level.var_de1f81b0d63071e9);
        agent thread namespace_3e6626bdf8d0fbba::function_7653e4bbe774fb50(level.var_e5810ebf65166f);
        break;
      case #"hash_d5c1a11c7c62bdc":
        agent.binvehicle = 1;
      case #"hash_7c58ac3b1c5ca9a3":
        agent thread namespace_3e6626bdf8d0fbba::function_7653e4bbe774fb50(level.var_de1f81b0d63071e9);
        agent thread namespace_3e6626bdf8d0fbba::function_7653e4bbe774fb50(level.var_bb6a3e8c28c97160);
        break;
      case #"hash_953decc7f31226d1":
        agent.var_da12c7c0e90eae41 = 1;
        agent ai::set_ignoreme(1);
      default:
        agent thread namespace_3e6626bdf8d0fbba::function_7653e4bbe774fb50(level.var_de1f81b0d63071e9);
        break;
    }
  }

  if(agent.classname == "actor_sat_ob_enemy_specialist_sniper") {
    agent thread function_735283302c4b438e();
  }

  utility::flag_wait("flag_topside_soldiers_reinforcements_spawned");

  if(!isDefined(level.vol_topside_soldier_fallback)) {
    level.vol_topside_soldier_fallback = getEnt("vol_topside_soldier_fallback", #targetname);
  }

  if(!agent.binvehicle) {
    pos = agent getclosestreachablepointonnavmesh(level.vol_topside_soldier_fallback.origin, 0);

    if(isDefined(pos)) {
      agent setgoalvolumeauto(level.vol_topside_soldier_fallback);
    } else {
      agent namespace_3e6626bdf8d0fbba::ai_nerf();
    }
  } else {
    agent.bisincombat = 1;
    agent.vehiclerunexit = 1;
  }

  level utility::flag_wait_any("flag_prison_topside_completed", "flag_topside_soldiers_almost_defeated");
  agent namespace_3e6626bdf8d0fbba::ai_nerf();
  waitframe();

  if(!isDefined(level.vol_finalpush_soldier_main)) {
    level.vol_finalpush_soldier_main = getEnt("vol_finalpush_soldier_main", #targetname);
  }

  pos = agent getclosestreachablepointonnavmesh(level.vol_finalpush_soldier_main.origin, 0);

  if(isDefined(pos)) {
    agent setgoalvolumeauto(level.vol_finalpush_soldier_main);
  }

  level utility::flag_wait("flag_prison_topside_completed");
  agent thread namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(768, 1536);
}

function private function_735283302c4b438e() {
  level endon(#"game_ended");
  self endon(#"death");
  self.var_5af6c7d6e3c9b5aa = 128;
  self.var_63f1ffef1eafa4e4 = 1;
  self function_2ef9eb3349906d00(6400);
  self.maxsightdistsqrd = 64000000;
  self.maxvisibledist = 8192;

  while(true) {
    self waittill(#"damage", amount, attacker);

    if(isPlayer(attacker) || isPlayer(attacker.owner)) {
      self.favoriteenemy = attacker;
    }

    waitframe();
  }
}

function private function_3e694b3d197fa30b() {
  level endon(#"game_ended", #"flag_topside_soldiers_reinforcements");
  activity_instance = self;
  assert(isDefined(level.var_de1f81b0d63071e9), "<dev string:x3f>");
  utility::flag_wait_all("flag_prison_topside_sniper_soldiers_spawned", "flag_prison_topside_left_soldiers_spawned", "flag_prison_topside_right_soldiers_spawned");

  while(level.var_de1f81b0d63071e9.ai_array.size > 0) {
    waitframe();
    level.var_de1f81b0d63071e9 namespace_3e6626bdf8d0fbba::function_662bc797edfdfa9d("soldier");
  }

  activity_instance thread namespace_3e6626bdf8d0fbba::function_b8a6e5d594fbfcc3("s_prison_topside_blockade_zombie_attractor", undefined, "flag_topside_soldiers_reinforcements_spawned", 1);
}

function private function_7d63433fe9d05ee3() {
  level endon(#"game_ended");
  activity_instance = self;
  assert(isDefined(level.var_de1f81b0d63071e9), "<dev string:x3f>");

  while(level.var_de1f81b0d63071e9.ai_array.size > 0) {
    waitframe();
    level.var_de1f81b0d63071e9 namespace_3e6626bdf8d0fbba::function_662bc797edfdfa9d("soldier");

    if(!utility::flag("flag_topside_soldiers_almost_defeated") && level.var_de1f81b0d63071e9.ai_array.size <= 2) {
      utility::flag_set("flag_topside_soldiers_almost_defeated");
    }
  }

  utility::flag_set("flag_topside_soldiers_defeated");

  iprintlnbold("<dev string:x70>");

  activity_instance thread namespace_3e6626bdf8d0fbba::function_b8a6e5d594fbfcc3("s_prison_topside_end_zombie_attractor", undefined, "flag_prison_topside_completed", 1);
}

function private function_721c48645685c147() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  function_b6045eb9534192d2();
  waitframe();
  utility::flag_wait("flag_topside_soldiers_defeated");
  request_id = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2("sat_sm04_gemini_ai_encounter_topside_soldiers_exit", 0, 1, 1, 2);
  namespace_76de21d55cf80789::function_52d1342183200a8f(request_id, &function_212d94ce01513065);
  namespace_76de21d55cf80789::function_dcf6bdb6ee9d1ca0(request_id, &function_d9ea29e3f40f9996);
  namespace_76de21d55cf80789::function_d33de057e760c97b(request_id, &function_6a75f91884a764a4);
  namespace_76de21d55cf80789::function_48582991402cac50(request_id, 1);
}

function private function_d9ea29e3f40f9996(requestid, userdata) {
  if(utility::flag("flag_prison_topside_completed")) {
    return false;
  }

  return true;
}

function private function_6a75f91884a764a4(requestid, userdata) {
  if(utility::flag("flag_prison_topside_completed")) {
    ai_spawn_director::function_c0dbeea93ba5e2fe(requestid, 0);
    return true;
  }

  return false;
}

function private function_212d94ce01513065(requestid, instance, agent, userdata) {
  level endon(#"game_ended");
  agent endon(#"death");

  if(agent.basearchetype == "zombie_base") {
    iprintlnbold("<dev string:x24>");
  }

  agent agent_utils::function_1874e18b42e6d814(&namespace_3e6626bdf8d0fbba::function_cb3d5af3567a0360);
  agent thread namespace_3e6626bdf8d0fbba::function_7653e4bbe774fb50(level.var_a089036921d6d51a);
  level utility::flag_wait("flag_prison_topside_completed");
  agent namespace_3e6626bdf8d0fbba::ai_nerf();
  level utility::flag_wait("flag_prison_finalpush_completed");
  agent thread namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(768, 1536);
}

function function_6b9fa3bffcbaa353() {}

function function_eea391bcf10c81d4() {
  activity_instance = self;
  namespace_ce85cc21d0b1c0d8::function_fb53b392296c145c();
  ob_story_mission_utils::function_f763d2e9e3ba5eba(75, 75, 12, 20);
  activity_instance.var_4997bdbdb15de60b = utility::getStruct("prison_topside_vtol", "targetname");

  if(isDefined(activity_instance.var_4997bdbdb15de60b)) {
    activity_instance.var_2a47db6ce749f4a9 = activity_instance namespace_5c47254d680f05a::spawn_vtol(activity_instance.var_4997bdbdb15de60b.origin, activity_instance.var_4997bdbdb15de60b.angles, &function_57dd050414127706);

    iprintlnbold("<dev string:x96>");

    activity_instance.var_2a47db6ce749f4a9 setmaxpitchroll(15, 15);
    activity_instance.var_2a47db6ce749f4a9 setneargoalnotifydist(128);
    activity_instance.var_2a47db6ce749f4a9 setturningability(0.02);
    activity_instance.var_2a47db6ce749f4a9.var_3385081c0a479f21 = 0;
    activity_instance.var_2a47db6ce749f4a9.var_cba0a291b124c7cb = 0;
    activity_instance.var_2a47db6ce749f4a9.heightoffset = (0, 0, 0);
    activity_instance.var_2a47db6ce749f4a9.damagestate = 0;
    activity_instance.var_2a47db6ce749f4a9.var_24954f14e27b448d = 0;
    activity_instance.var_2a47db6ce749f4a9.var_25ced6dafb5b15f0 = 1.5;
    activity_instance.var_2a47db6ce749f4a9.pathgoaldistance = 128;
    level utility::flag_wait("flag_trig_prison_topside_spawn_zombies");
    activity_instance.var_2a47db6ce749f4a9 thread function_c0518952ddceeb6b();
    activity_instance function_edd4b3f9a4a38f69(activity_instance.var_4997bdbdb15de60b, 80, 20, 20);
  }
}

function function_edd4b3f9a4a38f69(path_start, var_305eb0d761a45d91, var_70d13f6518fdae42, var_5fa7b6ce2a88222f) {
  self endon(#"activity_ended");
  self.var_2a47db6ce749f4a9 endon(#"death");
  var_2356daabba8966ee = utility::getStruct(path_start.target, "targetname");

  if(isDefined(var_2356daabba8966ee)) {
    iprintlnbold("<dev string:xa4>");

    self.var_2a47db6ce749f4a9 notify(#"takeoff");
    self.var_2a47db6ce749f4a9 setyawspeed(var_305eb0d761a45d91, var_70d13f6518fdae42, var_5fa7b6ce2a88222f, 0.1);
    self.var_2a47db6ce749f4a9.var_66985f8f48b0cef7 = 0;
    self.var_2a47db6ce749f4a9 namespace_28acf6540b1bc740::function_7fb408948b1225e0(var_2356daabba8966ee, 0, undefined, 1, self.var_2a47db6ce749f4a9.angles[1], 0, var_305eb0d761a45d91, var_70d13f6518fdae42);
    self.var_2a47db6ce749f4a9 setscriptablepartstate("engine", "on_all", 0);
    self.var_2a47db6ce749f4a9 setscriptablepartstate("thrusters", "horizontal", 0);
    self.var_2a47db6ce749f4a9.speed = var_305eb0d761a45d91;
    self.var_2a47db6ce749f4a9 vehicle_setspeed(var_305eb0d761a45d91, var_70d13f6518fdae42, var_5fa7b6ce2a88222f);
    self.var_2a47db6ce749f4a9 thread namespace_28acf6540b1bc740::function_5960ece031d4d1de(var_2356daabba8966ee, undefined, var_305eb0d761a45d91);
    self.var_2a47db6ce749f4a9 utility::waittill_any("leaving", "follow_path_complete");
    self.var_2a47db6ce749f4a9 setscriptablepartstate("engine", "booster", 0);
    self.var_2a47db6ce749f4a9 thread vehicle::godon();
  }

  waitframe();
  self notify(#"heli_escaped");
  self.var_2a47db6ce749f4a9.var_3385081c0a479f21 = 1;
  self.var_2a47db6ce749f4a9 namespace_ce85cc21d0b1c0d8::function_ec2bfddde8f4bf8d();

  iprintlnbold("<dev string:xb1>");
}

function function_57dd050414127706() {
  self endon(#"death", #"flyaway", #"crashing");
  self notify(#"hash_a35e08874766d610");
  self endon(#"hash_a35e08874766d610");

  if(!isDefined(range)) {
    range = 5000;
  }

  if(!isDefined(firetime)) {
    firetime = 5;
  }

  if(!isDefined(spread)) {
    spread = 1;
  }

  var_d054540fde679672 = utility::getStruct("prison_topside_vtol_target", "targetname");

  if(!isDefined(var_d054540fde679672)) {
    return;
  }

  var_2bfa32fe39815457 = utility::getStruct(var_d054540fde679672.target, "targetname");
  self.var_a648afea39238b85 = utility::spawn_script_origin(var_d054540fde679672.origin);
  self.var_a648afea39238b85.health = 9999;
  self.var_a648afea39238b85 makeentitysentient("team_hundred_ninety");
  self.var_a648afea39238b85.ignoreme = 1;
  self setturrettargetEnt(self.var_a648afea39238b85, (0, 0, 0));
  self setturrettargetvec(self.var_a648afea39238b85.origin);
  self setturretscriptcontrolled(1, 0);
  self setturretaispread(spread);
  level utility::flag_wait("flag_trig_prison_topside_spawn_zombies");
  wait firetime * 0.2;

  while(true) {
    if(namespace_5c47254d680f05a::function_ae76c5946c15d272(self.var_a648afea39238b85.origin, range) && namespace_5c47254d680f05a::function_43ac45f2bf4fe748(self.var_a648afea39238b85.origin)) {
      iprintlnbold("<dev string:xbf>");

      self.var_a648afea39238b85 moveTo(var_2bfa32fe39815457.origin, firetime, 1, 1);
      childthread function_20077065d855ade(self.var_a648afea39238b85, firetime * 0.15);
      namespace_5c47254d680f05a::function_12afeddc73d1dda4(self.var_a648afea39238b85, firetime);
      break;
    }

    waitframe();
  }

  wait 1;
  self.var_a648afea39238b85 delete();
}

function function_20077065d855ade(var_a648afea39238b85, delay) {
  self endon(#"death");
  wait delay;

  while(isDefined(var_a648afea39238b85)) {
    if(namespace_5c47254d680f05a::function_ae5efa8add232784(var_a648afea39238b85.origin, 0.6)) {
      iprintlnbold("<dev string:xd1>");

      namespace_5c47254d680f05a::function_e6a8b588772b6c63(var_a648afea39238b85, 2);
      break;
    }

    waitframe();
  }
}

function private function_c0518952ddceeb6b() {
  self endon(#"death", #"heli_escaped");
  level.var_122bf6634835c678 = 0;
  var_8ab114bf7048c120 = self.health;

  if(!isDefined(var_17b2d57cb7e0e4ba)) {
    var_17b2d57cb7e0e4ba = 0;
  }

  while(true) {
    self waittill(#"damage", amount, var_de4e7421cbff35f7, var_de4e7421cbff35f7, var_de4e7421cbff35f7, var_de4e7421cbff35f7, var_de4e7421cbff35f7, var_de4e7421cbff35f7, var_de4e7421cbff35f7, var_de4e7421cbff35f7, objweapon);

    if(isDefined(objweapon)) {
      if(isDefined(objweapon.classname)) {
        switch (objweapon.classname) {
          case #"hash_8cdaf2e4ecfe5b51":
          case #"hash_fa18d2f6bd57925a":
            var_17b2d57cb7e0e4ba = 10;
            break;
          case #"hash_900cb96c552c5e8e":
          case #"hash_fa50b9f6bd82f79d":
            var_17b2d57cb7e0e4ba = 8;
            break;
          case #"hash_690c0d6a821b42e":
            var_17b2d57cb7e0e4ba = 6;
            break;
          case #"hash_fa24dff6bd60a12d":
            var_17b2d57cb7e0e4ba = 16;
            break;
          case #"hash_f4b0076c03d93738":
          case #"hash_fa0ed9f6bd4f4e9a":
            var_17b2d57cb7e0e4ba = 12;
            break;
          case #"hash_e224d0b635d0dadd":
            var_17b2d57cb7e0e4ba = 120;
            break;
          case #"hash_6191aaef9f922f96":
            var_17b2d57cb7e0e4ba = 70;
            break;
          case #"hash_719417cb1de832b6":
            var_17b2d57cb7e0e4ba = 6;
            break;
          case #"hash_61e969dacaaf9881":
          case #"hash_ba39cac9c099d4f1":
          case #"hash_fa27bdf6bd62aa3e":
            var_17b2d57cb7e0e4ba = 500;
            break;
          default:

            iprintln("<dev string:xe9>" + objweapon.classname + "<dev string:xff>");

            var_17b2d57cb7e0e4ba = 10;
            break;
        }
      } else {
        iprintlnbold("<dev string:x108>" + objweapon + "<dev string:x115>");

        var_17b2d57cb7e0e4ba = 200;
      }
    }

    level.var_122bf6634835c678 += var_17b2d57cb7e0e4ba;

    iprintlnbold("<dev string:x120>" + level.var_122bf6634835c678);

    self.health = var_8ab114bf7048c120;
  }
}

function function_3600fd1b7721698e() {}

function private function_3c6ef4db7eb04ab7() {
  ob_story_mission_utils::function_689502f655e7322f("OB_GEMINI_PRISON_TOPSIDE");
  level utility::flag_wait("flag_prison_topside_completed");
  ob_story_mission_utils::function_df17069800bcd43();
}

function private function_9c5924de5ad05bf() {
  activity_instance = self;

  if(!activity_instance.additionalspawndata.var_df38c15053330cc6) {
    namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d("s_obj_prison_armory_exit");
  }

  var_f5594f9951890a3d = utility::getStruct("s_obj_topside_gate_tower", "targetname");

  foreach(player in level.players) {
    activity_instance thread namespace_3e6626bdf8d0fbba::function_8ff6409d7606f259(player, var_f5594f9951890a3d.origin, undefined, undefined, level, "flag_prison_topside_completed", undefined, 3000);
  }
}