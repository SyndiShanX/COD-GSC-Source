/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_b0586c858a6797a.gsc
*********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using script_33603468db56cdce;
#using scripts\mp\agents\agent_utils.gsc;
#using script_3d4b3584d0660f20;
#using script_50ee493a72a5e95b;
#using script_5417edbf06e2d70b;
#using script_636bd827a012af12;
#using script_72c560c01b74f3db;
#using scripts\mp\ob\systems\ob_humans.gsc;
#using script_b6e1b91bd537d5b;
#using scripts\common\activity_nexus\activity_progress_tracking.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_aianim;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_paths;
#using scripts\common\vehicle_spawn;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_leo\mp_sat_ob_leo_audio;
#using scripts\mp\mp_agent;

#namespace namespace_1146e44035fa967c;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_3d43b4227ebd8ddd", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LEO_JUNGLE_VILLAGE";
  activity_common::registeractivitytype("OB_LEO_JUNGLE_VILLAGE", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LEO_JUNGLE_VILLAGE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LEO_JUNGLE_VILLAGE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LEO_JUNGLE_VILLAGE", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_LEO_JUNGLE_VILLAGE");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_aee5ae5557063857();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  level.request_ids = [];
  activity_instance thread function_88317859e79afba0();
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
  player thread ob_story_mission_utils::function_a1cd17816bae5f6();
  player thread ob_story_mission_utils::function_f7d0042d74a8305e();
}

function function_aee5ae5557063857() {
  level thread namespace_4fae4dbdcfe7db94::function_46c7dd890b4e2bbb();
  level thread namespace_4fae4dbdcfe7db94::function_3c8a17513e90ef86();
  level utility::flag_set("ob_leo_jungle_village_start");
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_jungle_intro_weapon", "jungle_mansion_complete", 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_jungle_intro_equipment", "jungle_mansion_complete", 1);
  utility::exploder("leo_nic_rocks_falling");
}

function function_88317859e79afba0() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  thread namespace_9ecaa3f24c4e395f::function_d80456549097a669();
  thread function_565c0b37d6259925();
  thread namespace_9ecaa3f24c4e395f::function_8cf7281eaa34cdc4();
  thread function_39123b6fff1c32e9();
  thread function_e7d8a9dc1fa2616e();
  thread machete_attack();
  thread function_f7752c67e633724c();
  level utility::flag_wait("flag_jungle_village_center_approach_enc_retreat");
  namespace_debc83c5256fe721::function_f38f8f5363d70696(1);
  level utility::flag_wait("jungle_village_combat_done");
  level utility::flag_wait("mansion_courtyard_gate_interacted");
  level utility::flag_set("jungle_village_complete");
  level notify(#"hash_5c9dae018fffee1f");
  activity_instance_common::endactivity(self, 1);
}

function function_565c0b37d6259925() {
  level utility::flag_wait("flag_jungle_village_hill_top_enc_spawn");
  thread namespace_9ecaa3f24c4e395f::function_4bce3beb25d647f9("jungle_menendez_taunt_2");
  level utility::flag_wait("flag_jungle_village_center_approach_enc_spawn");
  thread namespace_9ecaa3f24c4e395f::function_4bce3beb25d647f9("jungle_menendez_taunt_3");
}

function function_e7d8a9dc1fa2616e() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  namespace_4fae4dbdcfe7db94::function_7ef23a62d6556750();
  level utility::flag_wait("jungle_village_combat_done");
  struct = utility::getStruct("jungle_village_obj_marker_end", "targetname");
  struct.interact = interaction::register_interact(struct.origin, 64, &function_446a5f9c8c509394, &"sat_ob_story_missions/leo_interact_open_gate", undefined, undefined, undefined, "HINT_BUTTON");
  struct.interact.activity_instance = self;
  level utility::flag_wait("mansion_courtyard_gate_interacted");
}

function function_446a5f9c8c509394(player) {
  level.var_a0fee1447220b47b = player;
  level utility::flag_set("mansion_courtyard_gate_interacted");
  self makeunusable();

  if(isDefined(self)) {
    self delete();
  }

  level.var_a0fee1447220b47b = player;
}

function machete_attack() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_1216222fa6e8d9c8 = getentitylessscriptablearray("machete_target", #targetname);

  if(!isDefined(var_1216222fa6e8d9c8) || isDefined(var_1216222fa6e8d9c8) && var_1216222fa6e8d9c8.size == 0) {
    return;
  }

  level utility::flag_wait_any("flag_jungle_village_hill_enc_retreat", "flag_jungle_village_start_first_machete_attack");
  level utility::flag_set("flag_nica_machete_nightmare_transition");
  var_43535a0cd101c76b = utility::function_30dbabe3200518b("machete_target_tutorial", #targetname);
  namespace_abd9cac0d6bfeb1d::function_bfee43bcb0dcc192(var_43535a0cd101c76b);
  level thread namespace_ffc8435b0f244783::function_e710af4789205a58(var_43535a0cd101c76b);
  var_a958830ccdf2a447 = var_1216222fa6e8d9c8;

  while(!level utility::flag("jungle_village_combat_done")) {
    machete_target = function_3d44eca67f67fabb(var_a958830ccdf2a447);

    if(isDefined(machete_target)) {
      if(!isDefined(self.var_1517dd6b9850031e)) {
        self.var_1517dd6b9850031e = 1;
        utility::delaythread(1, &utility::flag_set, "flag_jungle_village_second_machete_attack");
      }

      namespace_abd9cac0d6bfeb1d::function_bfee43bcb0dcc192(machete_target);
      var_a958830ccdf2a447 = arrayremove(var_a958830ccdf2a447, machete_target);
    }

    waitframe();
  }
}

function function_3d44eca67f67fabb(var_ae2aa4d41eafe120) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  min_dist = squared(300);
  the_target = undefined;

  while(!level utility::flag("jungle_village_combat_done")) {
    foreach(player in level.players) {
      foreach(machete_target in var_ae2aa4d41eafe120) {
        dist = distancesquared(player.origin, machete_target.origin);

        if(dist <= min_dist) {
          the_target = machete_target;
          break;
        }
      }

      if(isDefined(the_target)) {
        break;
      }
    }

    if(isDefined(the_target)) {
      break;
    }

    waitframe();
  }

  return the_target;
}

function function_f7752c67e633724c() {
  level utility::flag_wait("flag_jungle_village_combat_start");
  level.var_1d8c644d0124fbb3 = [];
  level.var_f7e0d69c9db308d = [];
  level.var_1d29ec271f60cab2 = [];
  var_bd3dc139b2001bb2 = "leo_jungle_village_hill_enc";
  level.var_1f3872781ab418ac = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_bd3dc139b2001bb2, 1, 1, 1, 1);
  function_ef57f478f96b050c(level.var_1f3872781ab418ac, 1);
  ai_spawn_director::function_71b3c575c1426546(level.var_1f3872781ab418ac, &function_91180689c832047b);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(level.var_1f3872781ab418ac, &function_ab561aeae27b111b, self);
  level utility::flag_wait("flag_jungle_hill_enemies_spawned");
  level.audio.var_25e584ceb1945db6["jungle_hill"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["jungle_hill"] thread namespace_ffc8435b0f244783::function_a005f32d57da9939(level.var_1d8c644d0124fbb3, "jungle_hill", "dxx_leo_cradled_soldier_combat_ext", 3, 8, 4);
  namespace_45ef22ffd1bf8e55::function_82d854bb84c20512("hill_progress_tracker", level.var_1d8c644d0124fbb3, &function_cddc1d7cb12c37d7);
  level utility::flag_wait("flag_player_crests_hill");
  level.var_1d8c644d0124fbb3 = utility::array_removedead_or_dying(level.var_1d8c644d0124fbb3);
  namespace_45ef22ffd1bf8e55::function_3ff7386bdfd71aca("hill_progress_tracker");
  var_bd3dc139b2001bb2 = "leo_jungle_village_hill_top_enc";
  level.var_9e632e3f708ddc88 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_bd3dc139b2001bb2, 1, 1, 1, 1);
  function_ef57f478f96b050c(level.var_9e632e3f708ddc88, 1);
  ai_spawn_director::function_71b3c575c1426546(level.var_9e632e3f708ddc88, &function_ae96dbc7ad269ed7);
  ai_spawn_director::function_b28d0dc6aeb87f0b(level.var_9e632e3f708ddc88, &function_9cdcafab0df8975d);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(level.var_9e632e3f708ddc88, &function_a8a15ad03b18aaaf, self);
  ai_spawn_director::function_5c8b22954b3bfa37(level.var_9e632e3f708ddc88, &function_9e98d10f418daaea);
  level utility::flag_wait("flag_jungle_hill_top_enemies_spawned");
  struct = utility::getStruct("player_catchup_jungle_village", "targetname");
  level.audio.var_25e584ceb1945db6["jungle_hill_top"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["jungle_hill_top"] thread namespace_ffc8435b0f244783::function_a005f32d57da9939(level.var_f7e0d69c9db308d, "jungle_hill_top", "dxx_leo_cradled_soldier_combat_ext", 2, 7, 3, undefined, 500);
  thread function_e5f742c3bd17a3ee();
  level utility::flag_wait("flag_jungle_village_center_approach_enc_spawn");
  level.var_f7e0d69c9db308d = utility::array_removedead_or_dying(level.var_f7e0d69c9db308d);
  level.var_f7e0d69c9db308d = arrayremoveduplicates(level.var_f7e0d69c9db308d);
  utility::array_thread(level.var_f7e0d69c9db308d, &function_3e7b757585481fd0, "jungle_village_center_approach_vol");
  var_bd3dc139b2001bb2 = "leo_jungle_village_center_approach_enc";
  level.var_e501735ed26eafa1 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_bd3dc139b2001bb2, 1, 1, 1, 1);
  function_ef57f478f96b050c(level.var_e501735ed26eafa1, 1);
  ai_spawn_director::function_71b3c575c1426546(level.var_e501735ed26eafa1, &function_ae96dbc7ad269ed7);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(level.var_e501735ed26eafa1, &function_14f13e4f2fadfd94);
  level utility::flag_wait("flag_jungle_center_approach_enemies_spawned");
  level.audio.var_25e584ceb1945db6["jungle_center_approach"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["jungle_center_approach"] thread namespace_ffc8435b0f244783::function_a005f32d57da9939(level.var_1d8c644d0124fbb3, "jungle_center_approach", "dxx_leo_cradled_soldier_combat_ext", 2, 7, 3, undefined, 400);
  namespace_45ef22ffd1bf8e55::function_82d854bb84c20512("center_approach_progress_tracker", level.var_1d8c644d0124fbb3, &function_26dfc8cbb9d40e06);
  level utility::flag_wait("flag_jungle_village_center_enc_spawn");
  level.var_1d29ec271f60cab2 = utility::array_removedead_or_dying(level.var_1d29ec271f60cab2);
  level.var_1d29ec271f60cab2 = arrayremoveduplicates(level.var_1d29ec271f60cab2);
  utility::array_thread(level.var_1d29ec271f60cab2, &function_3e7b757585481fd0, "jungle_village_center_approach_vol");
  var_bd3dc139b2001bb2 = "leo_jungle_village_center_enc";
  level.var_b1ff4395435f5576 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_bd3dc139b2001bb2, 1, 1, 1, 1);
  function_ef57f478f96b050c(level.var_b1ff4395435f5576, 1);
  ai_spawn_director::function_71b3c575c1426546(level.var_b1ff4395435f5576, &function_ae96dbc7ad269ed7);
  ai_spawn_director::function_b28d0dc6aeb87f0b(level.var_b1ff4395435f5576, &function_9cdcafab0df8975d);
  ai_spawn_director::function_5c8b22954b3bfa37(level.var_b1ff4395435f5576, &function_efa4bff329d83144);
  level thread function_630bc92a30242556();

  if(!isstruct(level.audio.var_25e584ceb1945db6["jungle_center_approach"])) {
    level.audio.var_25e584ceb1945db6["jungle_village_center"] = spawnStruct();
    level.audio.var_25e584ceb1945db6["jungle_village_center"] thread namespace_ffc8435b0f244783::function_a005f32d57da9939(level.var_1d8c644d0124fbb3, "jungle_village_center", "dxx_leo_coordinated_ext", 2, 7, 3, undefined, 300);
  }

  level utility::flag_wait("flag_jungle_village_center_approach_enc_retreat");
  level.var_1d8c644d0124fbb3 = utility::array_removedead_or_dying(level.var_1d8c644d0124fbb3);
  utility::array_thread(level.var_1d8c644d0124fbb3, &function_3e7b757585481fd0, "jungle_village_center_vol");

  while(level.var_1d8c644d0124fbb3.size > 5) {
    waitframe();
    level.var_1d8c644d0124fbb3 = utility::array_removedead_or_dying(level.var_1d8c644d0124fbb3);
  }

  level.var_1d8c644d0124fbb3 = utility::array_removedead_or_dying(level.var_1d8c644d0124fbb3);
  utility::array_thread(level.var_1d8c644d0124fbb3, &function_3e7b757585481fd0, "jungle_village_center_vol_2");

  while(level.var_1d8c644d0124fbb3.size > 3) {
    waitframe();
    level.var_1d8c644d0124fbb3 = utility::array_removedead_or_dying(level.var_1d8c644d0124fbb3);
  }

  level.var_fcdb3a8a83e67da8 = arraycombine(level.var_1d8c644d0124fbb3, level.var_f7e0d69c9db308d, level.var_1d29ec271f60cab2);

  foreach(agent in level.var_fcdb3a8a83e67da8) {
    players = ob_story_mission_utils::function_5d03384bb6625b2e();
    closest_player = function_47c86977a18df38b(players, agent.origin);

    if(isDefined(closest_player)) {
      if(isDefined(agent)) {
        agent notify(#"hash_7f736a7206eacbbc");
        agent setgoalentity(closest_player);
        agent thread function_8fd8bfd2a5c6fff2();
      }
    }
  }

  while(level.var_1d8c644d0124fbb3.size > 0) {
    waitframe();
    level.var_1d8c644d0124fbb3 = utility::array_removedead_or_dying(level.var_1d8c644d0124fbb3);
  }

  level utility::flag_set("jungle_village_combat_done");
}

function function_8fd8bfd2a5c6fff2() {
  self endon(#"death");
  self endon(#"damage");
  wait randomfloatrange(10, 20);

  if(isalive(self)) {
    self.nocorpse = 1;
    playFX(level._effect["menendez_disappear"], self.origin);
    utility::delaythread(0.5, &agent_utils::despawnagent);
  }
}

function function_630bc92a30242556() {
  village_center_squad = ai_spawn_director::array_spawn_targetname("village_center_squad");
  var_90dd60545b8c2245 = [];

  foreach(guy in village_center_squad) {
    level.var_1d8c644d0124fbb3[level.var_1d8c644d0124fbb3.size] = guy;

    if(guy.script_noteworthy == "shield_squad_anchor") {
      var_216baae8265fb6a = guy;
    }

    if(guy.script_noteworthy == "shield_squad_tether") {
      var_90dd60545b8c2245[var_90dd60545b8c2245.size] = guy;
    }
  }

  namespace_6280c51a6036a58a::function_6198eaa0deba2b53(var_216baae8265fb6a, var_90dd60545b8c2245);
}

function function_ab561aeae27b111b(requestid, activity_instance, agent) {
  level utility::flag_set("flag_jungle_hill_enemies_spawned");
}

function function_cddc1d7cb12c37d7(requestid, activity_instance, agent) {
  level.var_1d8c644d0124fbb3 = utility::array_removedead_or_dying(level.var_1d8c644d0124fbb3);
  level.var_f7e0d69c9db308d = utility::array_removedead_or_dying(level.var_f7e0d69c9db308d);
  level.var_1d29ec271f60cab2 = utility::array_removedead_or_dying(level.var_1d29ec271f60cab2);

  if(!level utility::flag("flag_jungle_village_first_kill")) {
    level utility::flag_set("flag_jungle_village_first_kill");
  }

  if(level.var_1d8c644d0124fbb3.size <= 5) {
    if(!level utility::flag("flag_jungle_village_start_first_machete_attack")) {
      level utility::flag_set("flag_jungle_village_start_first_machete_attack");
    }
  }
}

function function_e5f742c3bd17a3ee() {
  level endon(#"flag_jungle_village_center_approach_enc_retreat");

  while(true) {
    level.var_1d8c644d0124fbb3 = utility::array_removedead_or_dying(level.var_1d8c644d0124fbb3);
    level.var_f7e0d69c9db308d = utility::array_removedead_or_dying(level.var_f7e0d69c9db308d);
    level.var_1d29ec271f60cab2 = utility::array_removedead_or_dying(level.var_1d29ec271f60cab2);

    if(level.var_1d8c644d0124fbb3.size <= 3) {
      if(!level utility::flag("flag_jungle_village_hill_top_reinforcements")) {
        level utility::flag_set("flag_jungle_village_hill_top_reinforcements");
        wait 0.5;
      } else {
        level utility::flag_set("flag_jungle_village_center_approach_enc_spawn");
        break;
      }
    }

    wait 0.1;
  }
}

function function_a8a15ad03b18aaaf(requestid, activity_instance, agent) {
  level utility::flag_set("flag_jungle_hill_top_enemies_spawned");
}

function function_6b46f39761896593(requestid, activity_instance, agent) {
  level.var_1d8c644d0124fbb3 = utility::array_removedead_or_dying(level.var_1d8c644d0124fbb3);
  level.var_f7e0d69c9db308d = utility::array_removedead_or_dying(level.var_f7e0d69c9db308d);
  level.var_1d29ec271f60cab2 = utility::array_removedead_or_dying(level.var_1d29ec271f60cab2);

  if(level.var_1d8c644d0124fbb3.size <= 3) {
    if(!level utility::flag("flag_jungle_village_hill_top_reinforcements")) {
      level utility::flag_set("flag_jungle_village_hill_top_reinforcements");
      return;
    }

    level utility::flag_set("flag_jungle_village_center_approach_enc_spawn");
  }
}

function function_9e98d10f418daaea(requestid, userdata, wavenumber) {
  if(level utility::flag("flag_jungle_village_hill_top_reinforcements")) {
    return true;
  }

  return false;
}

function function_9a9453cfc7a54742(requestid, userdata, var_ed6db8a39c3296d8) {
  requestdata = function_9b649316adcccbaa(requestid);
  requestdata namespace_45ef22ffd1bf8e55::function_3ff7386bdfd71aca("hill_top_progress_tracker");
}

function function_ae96dbc7ad269ed7(requestid, userdata, agent, data) {
  agent endon(#"death");
  level.var_1d8c644d0124fbb3[level.var_1d8c644d0124fbb3.size] = agent;

  if(requestid == level.var_9e632e3f708ddc88) {
    if(!arraycontains(level.var_f7e0d69c9db308d, agent)) {
      level.var_f7e0d69c9db308d[level.var_f7e0d69c9db308d.size] = agent;
    }
  }

  if(requestid == level.var_e501735ed26eafa1) {
    if(!arraycontains(level.var_1d29ec271f60cab2, agent)) {
      level.var_1d29ec271f60cab2[level.var_1d29ec271f60cab2.size] = agent;
    }
  }

  if(utility::cointoss()) {
    agent.grenadeammo = 0;
  }
}

function function_9cdcafab0df8975d(requestid, userdata, vehicle) {
  vehicle endon(#"death");
  level childthread namespace_ffc8435b0f244783::function_6a9b8b35cfb04c6e(vehicle);
  vehicle_occupancy::set_team(vehicle, "team_hundred_ninety");
  vehicle_interact::allow_use(vehicle, 0);
  vehicle utility::waittill_any_timeout(8, "goal", "near_goal", "path_blocked");
  vehicle function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(0));
  vehicle vehicle_setspeedimmediate(0, 1, 1);
  vehicle vehicle_cleardrivingstate();

  if(vehicle hascomponent("p2p")) {
    vehicle removecomponent("p2p");
  }

  if(vehicle hascomponent("path")) {
    vehicle removecomponent("path");
  }

  if(vehicle hascomponent("animator")) {
    vehicle removecomponent("animator");
  }

  vehicle vehphys_parkingbrake(1);
}

function function_91180689c832047b(requestid, userdata, agent, data) {
  agent endon(#"death");
  level.var_f7e0d69c9db308d[level.var_f7e0d69c9db308d.size] = agent;
  level.var_1d8c644d0124fbb3[level.var_1d8c644d0124fbb3.size] = agent;
  players = ob_story_mission_utils::function_5d03384bb6625b2e();
  closest_player = function_47c86977a18df38b(players, agent.origin);
  agent getenemyinfo(closest_player);
  agent forcethreatupdate();
  agent function_fa32376aaa88a7a2(closest_player.origin, 10000);
  agent function_2ef9eb3349906d00(5000);

  if(utility::cointoss()) {
    agent.grenadeammo = 0;
  }

  level utility::flag_wait("flag_jungle_village_hill_enc_retreat");
  wait 1;

  if(isDefined(data.script_noteworthy)) {
    if(data.script_noteworthy == "jungle_hill_machete_tutorial_enemy") {
      level utility::flag_wait("flag_scene_menendez_sighting_02_start_exit");

      if(!level utility::flag("flag_jungle_village_hill_top_reinforcements")) {
        agent thread function_3e7b757585481fd0("jungle_village_hill_top_vol");
      } else {
        agent thread function_3e7b757585481fd0("jungle_village_hill_top_reinforcements_vol");
      }
    }

    return;
  }

  agent thread function_3e7b757585481fd0("jungle_village_hill_top_vol");
}

function function_14f13e4f2fadfd94(requestid, activity_instance, agent) {
  level utility::flag_set("flag_jungle_center_approach_enemies_spawned");
}

function function_26dfc8cbb9d40e06(requestid, activity_instance, agent) {
  level.var_1d8c644d0124fbb3 = utility::array_removedead_or_dying(level.var_1d8c644d0124fbb3);

  if(level.var_1d8c644d0124fbb3.size < 4) {
    level utility::flag_set("flag_jungle_village_center_enc_spawn");
  }
}

function function_efa4bff329d83144(requestid, userdata, wavenumber) {
  if(level utility::flag("flag_jungle_village_center_approach_enc_retreat")) {
    return true;
  }

  return false;
}

function function_3e7b757585481fd0(var_1d700db5b7348742) {
  self endon(#"death");
  self endon(#"hash_7f736a7206eacbbc");
  vol = getnoentvolumearray(var_1d700db5b7348742, #targetname)[0];

  if(!isDefined(vol)) {
    return;
  }

  wait randomfloatrange(0.5, 1);

  if(utility::cointoss()) {
    val::set("retreat", "ignoreall", 1);
  }

  if(utility::cointoss()) {
    self.sprint = 1;
    utility::demeanor_override("sprint");
  }

  self setgoalvolumeauto(vol);

  if(val::get("ignoreall")) {
    utility::waittill_notify_or_timeout("goal", 5);
    val::reset_all("retreat");
  }

  if(isDefined(self.sprint)) {
    utility::clear_demeanor_override();
  }
}

function function_d0681ad420a8d7ab() {
  startnode = getvehiclenode("jungle_village_vehicle_1_start", "targetname");

  if(!isDefined(startnode)) {
    return;
  }

  spawndata = spawnStruct();
  spawndata.origin = startnode.origin;
  spawndata.angles = startnode.angles;
  spawndata.initai = 1;
  spawndata vehicle_spawn::prevent_respawn();
  vehicle = vehicle::spawn(%"hash_56311b5cc8c94835", spawndata);
  waitframe();

  if(!isDefined(vehicle)) {
    return;
  }

  vehicle_occupancy::set_team(vehicle, "team_hundred_ninety");
  vehicle_interact::allow_use(vehicle, 0);
  vehicle vehicle_paths::function_53e592e2d38c05ca(0, 1, 1, 1, 30);
  endnode = getvehiclenode("jungle_village_vehicle_1_end", "targetname");

  if(isDefined(endnode)) {
    vehicle function_eb88c4e66edbc855("p2p", "goalPoint", endnode.origin);
  }

  vehicle vehicle_paths::vehicle_init_path_radiant(50);
  vehicle thread vehicle::attach_vehicle_and_gopath(startnode);
  vehicle vehicle_turnengineon();
  var_e060b1928b0814d3 = mp_agent::spawnnewagentaitype("sat_ob_enemy_basic_soldier_long", (0, 0, 0), (0, 0, 0), "team_hundred_ninety");

  if(isDefined(var_e060b1928b0814d3)) {
    var_e060b1928b0814d3.script_startingposition = 0;
    vehicle thread vehicle_aianim::guy_enter(var_e060b1928b0814d3);
    level.var_1d8c644d0124fbb3[level.var_1d8c644d0124fbb3.size] = var_e060b1928b0814d3;
  }

  vehicle endon(#"death");
  vehicle utility::waittill_any_timeout(8, "goal", "near_goal", "path_blocked");
  vehicle function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(0));
  vehicle vehicle_setspeedimmediate(0, 1, 1);
  vehicle vehicle_cleardrivingstate();

  if(vehicle hascomponent("p2p")) {
    vehicle removecomponent("p2p");
  }

  if(vehicle hascomponent("path")) {
    vehicle removecomponent("path");
  }

  if(vehicle hascomponent("animator")) {
    vehicle removecomponent("animator");
  }

  vehicle vehphys_parkingbrake(1);
}

function function_d0681bd420a8d9de() {
  startnode = getvehiclenode("jungle_village_vehicle_2_start", "targetname");

  if(!isDefined(startnode)) {
    return;
  }

  spawndata = spawnStruct();
  spawndata.origin = startnode.origin;
  spawndata.angles = startnode.angles;
  spawndata.initai = 1;
  spawndata vehicle_spawn::prevent_respawn();
  vehicle = vehicle::spawn(%"hash_532658b12d3530d5", spawndata);
  waitframe();

  if(!isDefined(vehicle)) {
    return;
  }

  vehicle_occupancy::set_team(vehicle, "team_hundred_ninety");
  vehicle_interact::allow_use(vehicle, 0);
  vehicle vehicle_paths::function_53e592e2d38c05ca(0, 1, 1, 1, 30);
  endnode = getvehiclenode("jungle_village_vehicle_2_end", "targetname");

  if(isDefined(endnode)) {
    vehicle function_eb88c4e66edbc855("p2p", "goalPoint", endnode.origin);
  }

  vehicle vehicle_paths::vehicle_init_path_radiant(50);
  vehicle thread vehicle::attach_vehicle_and_gopath(startnode);
  vehicle vehicle_turnengineon();
  var_e060b1928b0814d3 = mp_agent::spawnnewagentaitype("sat_ob_enemy_basic_soldier_long", (0, 0, 0), (0, 0, 0), "team_hundred_ninety");

  if(isDefined(var_e060b1928b0814d3)) {
    var_e060b1928b0814d3.script_startingposition = 0;
    vehicle thread vehicle_aianim::guy_enter(var_e060b1928b0814d3);
    level.var_1d8c644d0124fbb3[level.var_1d8c644d0124fbb3.size] = var_e060b1928b0814d3;
  }

  var_e060b2928b081706 = mp_agent::spawnnewagentaitype("sat_ob_enemy_basic_soldier_long", (0, 0, 0), (0, 0, 0), "team_hundred_ninety");

  if(isDefined(var_e060b2928b081706)) {
    var_e060b2928b081706.script_startingposition = 2;
    vehicle thread vehicle_aianim::guy_enter(var_e060b2928b081706);
    level.var_1d8c644d0124fbb3[level.var_1d8c644d0124fbb3.size] = var_e060b2928b081706;
  }

  var_e060b3928b081939 = mp_agent::spawnnewagentaitype("sat_ob_enemy_basic_soldier_long", (0, 0, 0), (0, 0, 0), "team_hundred_ninety");

  if(isDefined(var_e060b3928b081939)) {
    var_e060b3928b081939.script_startingposition = 3;
    vehicle thread vehicle_aianim::guy_enter(var_e060b3928b081939);
    level.var_1d8c644d0124fbb3[level.var_1d8c644d0124fbb3.size] = var_e060b3928b081939;
  }

  vehicle endon(#"death");
  vehicle utility::waittill_any_timeout(8, "goal", "near_goal", "path_blocked");
  vehicle function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(0));
  vehicle vehicle_setspeedimmediate(0, 1, 1);
  vehicle vehicle_cleardrivingstate();

  if(vehicle hascomponent("p2p")) {
    vehicle removecomponent("p2p");
  }

  if(vehicle hascomponent("path")) {
    vehicle removecomponent("path");
  }

  if(vehicle hascomponent("animator")) {
    vehicle removecomponent("animator");
  }

  vehicle vehphys_parkingbrake(1);
}

function function_39123b6fff1c32e9() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_4194f104fb0af16c");
  level utility::flag_wait("flag_jungle_hill_enemies_spawned");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_60a27c7d47197c69");
  level utility::flag_wait("jungle_village_combat_done");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_4194f104fb0af16c");
  level utility::flag_wait("jungle_village_combat_done");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "jungle_village_obj_marker_end", undefined, "", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
  level utility::flag_wait("mansion_courtyard_gate_interacted");
  namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d("jungle_village_obj_marker_end");
}