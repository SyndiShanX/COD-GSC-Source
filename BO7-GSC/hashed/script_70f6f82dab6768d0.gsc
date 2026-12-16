/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_70f6f82dab6768d0.gsc
**********************************************/

#using script_187126f2318df171;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\agents\agent_utils.gsc;
#using script_4d6ddd547bcd9399;
#using script_636bd827a012af12;
#using script_6cb474d53fa1382c;
#using script_74256c1eb0dd700f;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\puzzles\connection_puzzle;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_audio;
#using scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_lighting;

#namespace namespace_abbef56318e51c26;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_f85efbe63099eab1", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LIBRA_PROCESSING_PUMP";
  activity_common::registeractivitytype("OB_LIBRA_PROCESSING_PUMP", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_PROCESSING_PUMP", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_PROCESSING_PUMP", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_PROCESSING_PUMP", 3, &function_d4acef179eb9f9b2);
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance start_func();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  activity_instance thread main_func();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_92a18d0f692a346b() {
  ob_story_mission_utils::function_689502f655e7322f("OB_LIBRA_PROCESSING_PUMP");
}

function function_7b253d2a921e4cbd() {}

function start_func() {
  namespace_e9f211e55bd34cf6::function_8f97ea6ececa5d();
  namespace_23a5805143aa7eed::function_b17cd469a5651621("sphere_raise_pos");
  activateworldevent("LGT_PROC_DESIGN");
  thread namespace_7a2ce45e3dff299a::function_2bd21e5bfd850bd0();
  thread namespace_7a2ce45e3dff299a::function_288d889fb17fd166();
  level.cradle_sphere thread namespace_7a2ce45e3dff299a::function_70a171f22b600bac();
  level thread function_e8b8f14b227b3c43();
  thread namespace_e9f211e55bd34cf6::function_3404036aa1432445("proc_pump_room_door");
  thread namespace_eee6457f670d8545::function_2fd33a3b1faebfe0();
  level thread namespace_e9f211e55bd34cf6::function_2bc2cecd260a5613(["hoist_interact_scene_a", "hoist_interact_scene_b"]);
  thread namespace_e9f211e55bd34cf6::function_7c6f64dfa8ae940c();
  thread namespace_e9f211e55bd34cf6::function_3404036aa1432445("processing_alt_door", 1, 0, 1);
  utility::flag_set("processing_last_phase");
  level thread namespace_e9f211e55bd34cf6::function_32b80bf22f39a811("processing_fan", "roll", 2, "flag_boss_intro_regroup_countdown_finished", %"electronics_fan_box_lg_01_blade");
  level thread namespace_e9f211e55bd34cf6::function_9886d86be8c62744();
}

function private function_e8b8f14b227b3c43() {
  level utility::flag_wait("scriptables_ready");
  thread namespace_e9f211e55bd34cf6::function_3404036aa1432445("processing_main_door");
}

function main_func() {
  thread function_52d6330a30d7b596();
  function_398bc9ee922d91fd("BossPressure", 0);
  level thread namespace_275c1ca75ab16d5::function_fb418899097f8fb7();
  sight_blocker = getEnt("sight_blocker", "targetname");

  if(isDefined(sight_blocker)) {
    sight_blocker solid();
  }

  function_f6fcff145d209ffa();
  var_a77f4942e4b12b26 = utility::getStruct("pump_interact_a", "targetname");
  var_a77f4942e4b12b26 thread ob_story_mission_utils::function_e89ed2a08ce38bbf("pump_console", level.var_9cfbdfc2d57e1de8);
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  function_92a18d0f692a346b();
  level thread namespace_e9f211e55bd34cf6::cooling_pool_hurt_trigger();
  namespace_bb2bd5f5af696f59::function_7971a48152dded39();
  thread function_c291cc47ab307cb9();
  thread function_4ed930991c7d358d();
  utility::flag_wait_all("pump_a_done", "pump_b_done");
  var_a77f4942e4b12b26 thread ob_story_mission_utils::function_b0619f8519b7f826();
  namespace_bb2bd5f5af696f59::function_80ccc9db84f77767();
  function_a8f3e645c67a8330();
  activity_instance_common::endactivity(self, 1);
}

function function_66d0644a6a67ad93() {
  level.var_e04c0425c57a325 = {};
  level.var_e04c0425c57a325.health = 0;
  level.var_e04c0425c57a325.maxhealth = 100;
  ob_story_mission_utils::function_315d79883d962ba7(0, 100);
}

function function_3f52c8dcdc152260(var_d4edcd7a5e62bd9b, time) {
  level notify(#"hash_d9d479702b3e9447");
  level endon(#"hash_d9d479702b3e9447");
  level endon(#"hash_f139803f5753c3d1");

  while(!isDefined(level.var_e04c0425c57a325.health)) {
    waitframe();
  }

  steps = time * 2;
  var_1d780ba4a9003623 = var_d4edcd7a5e62bd9b / steps;
  var_f4b7a80bfd9fa81 = level.var_e04c0425c57a325.health;
  var_2680a353e733a382 = level.var_e04c0425c57a325.health;
  level thread namespace_275c1ca75ab16d5::function_e8b498a5e90c78af();

  for(i = 0; i <= steps; i++) {
    var_f4b7a80bfd9fa81 += var_1d780ba4a9003623;
    function_ff8390ef483c9364(var_2680a353e733a382, level.var_e04c0425c57a325.health);
    wait 0.25;

    if(utility::flag("pump_pressure_complete")) {
      return;
    }

    level.var_e04c0425c57a325.health = int(var_f4b7a80bfd9fa81);
    ob_story_mission_utils::function_315d79883d962ba7(level.var_e04c0425c57a325.health, 100);
    namespace_275c1ca75ab16d5::function_1de68d9f3cdb878d();
    function_ff8390ef483c9364(var_2680a353e733a382, level.var_e04c0425c57a325.health);
    var_2680a353e733a382 = level.var_e04c0425c57a325.health;
    wait 0.25;
  }
}

function function_ff8390ef483c9364(var_fb2f98f9e8f799fa, new_health) {
  if(var_fb2f98f9e8f799fa < 25 && new_health >= 25) {
    level notify(#"hash_636aae69f2173d8f");
  }

  if(var_fb2f98f9e8f799fa < 50 && new_health >= 50) {
    level notify(#"hash_b6ddec61831339a3");
  }

  if(var_fb2f98f9e8f799fa < 75 && new_health >= 75) {
    level notify(#"hash_da7d2c131250d9fa");
  }
}

function function_a8f3e645c67a8330() {
  level notify(#"hash_f139803f5753c3d1");
  utility::flag_set("pump_pressure_complete");
  level.var_e04c0425c57a325 = undefined;
}

function function_aeb815305731650e() {
  if(!isDefined(level.var_bddf5b7a6b428f58)) {
    level.var_bddf5b7a6b428f58 = 0;
  }

  if(level.var_bddf5b7a6b428f58 == 0) {
    namespace_bb2bd5f5af696f59::function_45785d097f377c77();
  } else {
    namespace_bb2bd5f5af696f59::function_458e51097f4f9546();
  }

  level.var_bddf5b7a6b428f58++;
}

function function_4ed930991c7d358d() {
  thread function_43378e83ed6de7ef();
  function_a23dd5ebaee861f5("pump_interact_b", "pump_b_done", "pump_a_puzzle", "terminal_interact_scene_b", "pump_intro_vo_done");
  level notify(#"hash_2bcddc421db4c94");
  namespace_bb2bd5f5af696f59::function_4596e2097f58bfd7();
  level notify(#"hash_2a0dcc7eeca909ad");
  var_9f21b4a305ba424c = getscriptablearray("proc_pressure_console", "targetname");

  foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
    var_190f59357d8260f7 setscriptablepartstate(#"base", #"circuit_interrupted");
  }

  utility::flag_set("pump_enemies_lull");
  function_a23dd5ebaee861f5("pump_interact_a", "pump_a_done", "pump_b_puzzle", "terminal_interact_scene_b");
}

function function_43378e83ed6de7ef() {
  var_5ef74561360279e = getscriptbundle("dtanimtemplate:scene_sat_cin_libra_cradle_meltdown");
  cradle_sphere = getEnt("cradle_sphere", "targetname");
  thread namespace_bb2bd5f5af696f59::function_8947cee07a7554a2("pump_interact_b_used");
  utility::flag_wait("pump_interact_b_used");
  var_9f21b4a305ba424c = getscriptablearray("proc_pressure_console", "targetname");

  foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
    var_190f59357d8260f7 utility::delaycall(1.5, &setscriptablepartstate, #"base", #"circuit_interrupted");
  }

  level thread namespace_275c1ca75ab16d5::function_2a58c67eb62af6ef();
  namespace_bb2bd5f5af696f59::function_a5027a254aa3bd02();
  utility::flag_set("pump_intro_vo_done");
  utility::flag_waitopen("pump_interact_b_used");

  while(!utility::flag("pump_interact_b_on")) {
    namespace_bb2bd5f5af696f59::function_f805165af02db7e3("pump_interact_b_used");
    utility::flag_waitopen("pump_interact_b_used");
  }

  function_66d0644a6a67ad93();
  namespace_bb2bd5f5af696f59::function_8126d4010be8df17();
  wait 2;
  namespace_bb2bd5f5af696f59::function_107afadd588c97dd();
  cradle_sphere thread scene::play([cradle_sphere], "phase_01", "scene_sat_cin_libra_cradle_meltdown");
  wait 5;
  namespace_bb2bd5f5af696f59::function_a925e2f81d88fa6b();

  if(level.players.size > 1) {
    utility::flag_wait("pump_interact_b_ready");
    thread namespace_bb2bd5f5af696f59::function_8947cee07a7554a2("pump_interact_b_restarted");
  }

  utility::flag_wait("pump_interact_b_restarted");
  cradle_sphere thread scene::play([cradle_sphere], "phase_03", "scene_sat_cin_libra_cradle_meltdown");
  function_a25acb62ddab20e2("pump_pre_cradle", 0);
  function_a25acb62ddab20e2("pump_post_cradle", 1);
  utility::delaythread(0.5, &namespace_e9f211e55bd34cf6::function_bf06941991e5f14, cradle_sphere.origin - (0, 0, 200), "artillery_rumble_heavy", "large");
  utility::delaythread(5, &utility::exploder, "libra_processing_meltdown_01_vfx");
  utility::flag_wait("pump_b_done");
  level waittill(#"hash_2a0dcc7eeca909ad");
  utility::flag_waitopen("pump_interact_a_used");

  while(!utility::flag("pump_interact_a_on")) {
    namespace_bb2bd5f5af696f59::function_6eef5d7f759f2d0f("pump_interact_a_used");
    utility::flag_waitopen("pump_interact_a_used");
  }

  namespace_bb2bd5f5af696f59::function_107afadd588c97dd();
  cradle_sphere thread scene::play([cradle_sphere], "phase_03", "scene_sat_cin_libra_cradle_meltdown");
  utility::delaythread(0.5, &namespace_e9f211e55bd34cf6::function_bf06941991e5f14, cradle_sphere.origin - (0, 0, 200), "artillery_rumble_heavy", "large");
  utility::delaythread(5, &utility::exploder, "libra_processing_meltdown_02_vfx");
  utility::delaythread(2, &namespace_bb2bd5f5af696f59::function_a5781b54eadb64ef);

  foreach(player in level.players) {
    pbgpostfxbundlestart(player, %"mp_sat_ob_libra_fxgrade_processing_overload");
  }

  if(level.players.size > 1) {
    utility::flag_wait("pump_interact_a_ready");
    thread namespace_bb2bd5f5af696f59::function_4b06d8d9452f636d("pump_interact_a_restarted");
  }

  utility::flag_wait("pump_interact_a_restarted");
  cradle_sphere thread scene::play([cradle_sphere], "phase_04", "scene_sat_cin_libra_cradle_meltdown");
  utility::delaythread(0.5, &namespace_e9f211e55bd34cf6::function_bf06941991e5f14, cradle_sphere.origin - (0, 0, 200), "artillery_rumble_heavy", "large");
  utility::delaythread(5, &utility::exploder, "libra_processing_meltdown_03_vfx");
  utility::flag_wait("pump_a_done");
  utility::delaythread(5, &utility::exploder, "libra_processing_meltdown_04_vfx");
}

function function_c291cc47ab307cb9() {
  utility::flag_wait("flag_near_pump_room");
  requestid = namespace_76de21d55cf80789::function_92b671064b0b1ce2("ai_encounter_libra_processing_pre_wave3", 1, 1, 1, 1);
  function_ef57f478f96b050c(requestid, 1);
  namespace_76de21d55cf80789::function_d33de057e760c97b(requestid, &function_ddd1413de57b347c);
  level.var_400b44c398b1e1d7[requestid] = spawnStruct();
  level.var_400b44c398b1e1d7[requestid].fncallback = &function_f5cd2530e9bfc5b;
  level.var_400b44c398b1e1d7[requestid].fallback_goal = getnode("backtrack_retreat_node", #targetname);
  utility::flag_wait("pump_interact_b_on");
  function_a25acb62ddab20e2("pump_pre_cradle", 1);
  requestid = namespace_76de21d55cf80789::function_92b671064b0b1ce2("ai_encounter_libra_processing_wave3", 1, 1, 1, 1);
  function_ef57f478f96b050c(requestid, 1);
  namespace_76de21d55cf80789::function_d33de057e760c97b(requestid, &function_ddd1413de57b347c);
  level.var_400b44c398b1e1d7[requestid] = spawnStruct();
  level.var_400b44c398b1e1d7[requestid].fncallback = &function_f5cd2530e9bfc5b;
  level.var_400b44c398b1e1d7[requestid].fallback_goal = getnode("backtrack_retreat_node", #targetname);
  var_8bda1922db495b = namespace_76de21d55cf80789::function_92b671064b0b1ce2("ai_encounter_libra_processing_wave3_large_squad", 1, 1, 1, 1);
  function_ef57f478f96b050c(var_8bda1922db495b, 1);
  namespace_76de21d55cf80789::function_d33de057e760c97b(var_8bda1922db495b, &function_ddd1413de57b347c);
  level.var_400b44c398b1e1d7[var_8bda1922db495b] = spawnStruct();
  level.var_400b44c398b1e1d7[var_8bda1922db495b].fncallback = &function_f5cd2530e9bfc5b;
  level.var_400b44c398b1e1d7[requestid].fallback_goal = getnode("backtrack_retreat_node", #targetname);
  level thread namespace_275c1ca75ab16d5::function_d5a3f261295838b1();
  utility::flag_wait_all("pump_a_done", "pump_b_done");
  function_42319057a16481e(requestid);
  function_42319057a16481e(var_8bda1922db495b);
}

function function_f5cd2530e9bfc5b(fallback_goal, check_sight, var_adc97ec15b3ff2e8, var_bceab7b31cc35dd0) {
  self endon(#"death");
  self.armorhealth = 0;
  newhealth = randomintrange(1, 30);
  self.health = newhealth;
  self.maxhealth = newhealth;
  self.grenadeammo = 0;

  if(issubstr(self.classname, "guild_bot") || issubstr(self.classname, "_cradle_")) {
    return;
  }

  self.set_forcedgoal = 1;
  self cleargoalentity();
  self cleargoalvolume();
  wait randomfloatrange(0.1, 2);

  if(!isalive(self) || !isDefined(fallback_goal)) {
    return;
  }

  self.goalradius = 300;
  self demeanoroverride("sprint");
  self setgoalnode(fallback_goal);
  self waittill(#"goal");
  self.var_b6fba264632f0984 = "despawn";
  self.nocorpse = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.dropweapon = 0;
  thread agent_utils::despawnagent();
}

function function_ddd1413de57b347c(requestid, userdata) {
  return utility::flag("pump_a_done") && utility::flag("pump_b_done");
}

function function_a23dd5ebaee861f5(var_dc6a4b4b351da087, var_9df04f6598d8cc28, var_490060d47d9e122a, var_4e849c3ae91eb8aa, var_a16566084952fb7e) {
  var_27be64b6dba8da95 = 1;
  var_10a53b86618110f9 = [20, 20];

  if(level.players.size == 1) {
    var_10a53b86618110f9 = [30, 30];
    var_27be64b6dba8da95 = 0;
  }

  var_f6c756651eddf28a = var_dc6a4b4b351da087 + "_on";
  var_2d88105b342f5aa4 = var_dc6a4b4b351da087 + "_ready";
  var_3f71bce9515bb9b8 = var_dc6a4b4b351da087 + "_restarted";
  var_5d571ba7175e475e = var_dc6a4b4b351da087 + "_used";
  function_6f45f62c9eacee7d(var_dc6a4b4b351da087, var_9df04f6598d8cc28, var_490060d47d9e122a, var_4e849c3ae91eb8aa, var_a16566084952fb7e);
  utility::flag_wait(var_f6c756651eddf28a);
  level notify(#"hash_82b12167039fe27f");
  ob_story_mission_utils::function_689502f655e7322f("ob_libra_processing_pump_pressure");
  var_9f21b4a305ba424c = getscriptablearray("proc_pressure_console", "targetname");

  for(i = 0; i < var_27be64b6dba8da95; i++) {
    thread function_3f52c8dcdc152260(25, var_10a53b86618110f9[i]);
    wait var_10a53b86618110f9[i];
    function_aeb815305731650e();

    foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
      var_190f59357d8260f7 setscriptablepartstate(#"base", #"circuit_interrupted");
    }

    utility::flag_set(var_2d88105b342f5aa4);
    level thread ob_story_mission_utils::function_56960723e6738b6c(undefined, var_dc6a4b4b351da087, undefined, var_dc6a4b4b351da087 + "_waypoint_done", undefined, undefined, 1, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
    level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46(var_3f71bce9515bb9b8, var_dc6a4b4b351da087);
    namespace_e9f211e55bd34cf6::function_c58a10af89e58f3f(var_dc6a4b4b351da087, var_3f71bce9515bb9b8, &"sat_ob_story_missions/interact_activate");
    ob_story_mission_utils::function_689502f655e7322f("ob_libra_processing_pump");
    utility::flag_wait(var_3f71bce9515bb9b8);
    ob_story_mission_utils::function_689502f655e7322f("ob_libra_processing_pump_pressure");
    level notify(#"hash_7ffc162a779f85e2");
    level thread namespace_275c1ca75ab16d5::function_e209a231f05103a1(var_dc6a4b4b351da087);

    foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
      var_190f59357d8260f7 setscriptablepartstate(#"base", #"circuit_operational");
    }

    level notify(#"hash_82b12167039fe27f");
  }

  if(level.players.size == 1) {
    thread function_3f52c8dcdc152260(50, var_10a53b86618110f9[i]);
  } else {
    thread function_3f52c8dcdc152260(25, var_10a53b86618110f9[i]);
  }

  wait var_10a53b86618110f9[i] / 2;
  utility::flag_set(var_3f71bce9515bb9b8);
  wait var_10a53b86618110f9[i] / 2;
  utility::flag_set(var_9df04f6598d8cc28);
  level notify(#"hash_82b12167039fe27f");
}

function function_6f45f62c9eacee7d(var_dc6a4b4b351da087, var_9df04f6598d8cc28, var_490060d47d9e122a, var_4e849c3ae91eb8aa, var_a16566084952fb7e) {
  button = utility::getStruct(var_dc6a4b4b351da087, "targetname");
  var_f6c756651eddf28a = var_dc6a4b4b351da087 + "_on";
  var_2d88105b342f5aa4 = var_dc6a4b4b351da087 + "_ready";
  var_3f71bce9515bb9b8 = var_dc6a4b4b351da087 + "_restarted";
  var_5d571ba7175e475e = var_dc6a4b4b351da087 + "_used";
  var_c65d7af13cce3674 = &"sat_ob_story_missions/interact_hack";

  if(!isDefined(level.var_56953aaf1d2c7314)) {
    var_c65d7af13cce3674 = &"sat_ob_story_missions/interact_activate";
    level.var_56953aaf1d2c7314 = 1;
  }

  ob_story_mission_utils::function_689502f655e7322f("ob_libra_processing_pump");
  interact = interaction::register_interact(button.origin, 64, &function_c1607e279973ddf7, var_c65d7af13cce3674, undefined, undefined, undefined, "HINT_BUTTON");
  interact.var_f6c756651eddf28a = var_f6c756651eddf28a;
  interact.var_5d571ba7175e475e = var_5d571ba7175e475e;
  interact.var_1883dbcec9f5c5cc = self;
  interact.var_4e849c3ae91eb8aa = var_4e849c3ae91eb8aa;
  interact.var_490060d47d9e122a = var_490060d47d9e122a;
  interact.var_dc6a4b4b351da087 = var_dc6a4b4b351da087;
  interact.var_a16566084952fb7e = var_a16566084952fb7e;
  interact sethintdisplayrange(128);
  interact sethintdisplayfov(360);
  interact setusefov(45);
  level thread ob_story_mission_utils::function_56960723e6738b6c(undefined, var_dc6a4b4b351da087, undefined, var_dc6a4b4b351da087 + "_waypoint_done", undefined, undefined, 1, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46(var_5d571ba7175e475e, var_dc6a4b4b351da087);
}

function function_c1607e279973ddf7(player) {
  if(!player val::get("allow_connection_puzzle")) {
    return;
  }

  if(isDefined(self.var_1883dbcec9f5c5cc)) {
    self.var_1883dbcec9f5c5cc ob_story_mission_utils::function_356faab252b1720a(self.var_8029d4363972e15);
  }

  utility::flag_set(self.var_5d571ba7175e475e);
  player thread namespace_275c1ca75ab16d5::function_d014452496a2e975();
  self makeunusable();
  var_1a2f8e3da9a7f8e2 = getdvarint(@ "hash_381b0cc00993bf9b", 0);
  var_9f21b4a305ba424c = getscriptablearray("proc_pressure_console", "targetname");

  if(var_1a2f8e3da9a7f8e2 != 0 || isautopilot(player)) {
    finished = "ConnectionPuzzleCompleted";
    wait 2;
  } else {
    player thread namespace_e9f211e55bd34cf6::function_7b150d2dee852092(self.var_4e849c3ae91eb8aa);

    if(isDefined(self.var_a16566084952fb7e)) {
      utility::flag_wait(self.var_a16566084952fb7e);
    }

    if(player connection_puzzle::open(level.var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a)) {
      foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
        var_190f59357d8260f7 setscriptablepartstate(#"base", #"rtt3");
      }

      foreach(spectator in level.players) {
        if(spectator != player) {
          spectator thread connection_puzzle::open(level.var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a, 1);
        }
      }

      if(level.players.size == 1) {
        thread namespace_e9f211e55bd34cf6::function_3404036aa1432445("proc_pump_room_door", 1, 1, 1);
      }

      finished = player utility::waittill_any_return("ConnectionPuzzleClosed", "ConnectionPuzzleCompleted", "death_or_disconnect");

      if(level.players.size == 1) {
        utility::delaythread(2, &namespace_e9f211e55bd34cf6::function_3404036aa1432445, "proc_pump_room_door", 0, 1, 1);
      }

      foreach(p in level.players) {
        if(p != player) {
          p connection_puzzle::function_73502b96c5f19f68(level.var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a);
        }
      }
    }

    if(player) {
      player namespace_e9f211e55bd34cf6::function_d68eec31414afe2e(self.var_4e849c3ae91eb8aa);
    }
  }

  utility::flag_clear(self.var_5d571ba7175e475e);

  if(finished == "ConnectionPuzzleCompleted" || connection_puzzle::function_f0d5c9bf7a35bc2a(level.var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a)) {
    utility::flag_set(self.var_f6c756651eddf28a);

    foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
      var_190f59357d8260f7 setscriptablepartstate(#"base", #"circuit_operational");
    }

    player connection_puzzle::close();
    wait 1;
    utility::flag_clear("pump_enemies_lull");
    iprintlnbold("BIOREACTOR PRESSURE INCREASING");
    return;
  }

  thread function_6f45f62c9eacee7d(self.var_dc6a4b4b351da087, self.var_f6c756651eddf28a, self.var_490060d47d9e122a, self.var_4e849c3ae91eb8aa);

  foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
    var_190f59357d8260f7 setscriptablepartstate(#"base", #"circuit_interrupted");
  }

  foreach(p in level.players) {
    if(p != player) {
      p connection_puzzle::function_73502b96c5f19f68(level.var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a);
    }
  }
}

function private function_f6fcff145d209ffa() {
  asset = hashcat(%"scriptedwidget:", "scripted_widget_connection_puzzle_3side_4player_sat_default");

  var_eb8f9b2b12a1a8d5 = getdvarint(@ "hash_638167c2bbc5e8b4", 0);

  var_9f21b4a305ba424c = getscriptablearray("proc_pressure_console", "targetname");

  foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
    var_190f59357d8260f7 setscriptablepartstate(#"base", #"circuit_operational");
  }

  if(level.players.size == 1 && !var_eb8f9b2b12a1a8d5) {
    connection_puzzle::function_63faa73f96ef8b00(asset, "libra_processing_1p_1", "pump_a_puzzle", 1, "scripted_widget_connection_puzzle_3side_4player_sat_default_spectator");
  } else if(level.players.size == 2 && !var_eb8f9b2b12a1a8d5) {
    connection_puzzle::function_63faa73f96ef8b00(asset, "libra_processing_2p_1", "pump_a_puzzle", 1, "scripted_widget_connection_puzzle_3side_4player_sat_default_spectator");
  } else {
    connection_puzzle::function_63faa73f96ef8b00(asset, "libra_processing_3p_1", "pump_a_puzzle", 1, "scripted_widget_connection_puzzle_3side_4player_sat_default_spectator");
  }

  if(level.players.size == 1 && !var_eb8f9b2b12a1a8d5) {
    connection_puzzle::function_63faa73f96ef8b00(asset, "libra_processing_1p_2", "pump_b_puzzle", 1, "scripted_widget_connection_puzzle_3side_4player_sat_default_spectator");
  } else if(level.players.size == 2 && !var_eb8f9b2b12a1a8d5) {
    connection_puzzle::function_63faa73f96ef8b00(asset, "libra_processing_2p_2", "pump_b_puzzle", 1, "scripted_widget_connection_puzzle_3side_4player_sat_default_spectator");
  } else {
    connection_puzzle::function_63faa73f96ef8b00(asset, "libra_processing_3p_2", "pump_b_puzzle", 1, "scripted_widget_connection_puzzle_3side_4player_sat_default_spectator");
  }

  level.var_9cfbdfc2d57e1de8 = asset;
  thread function_2e122204a2a9f941();
  thread namespace_275c1ca75ab16d5::function_8ef60b68c8765c11();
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

function function_52d6330a30d7b596() {
  level utility::flag_wait("scriptables_ready");
  wait 1;
  var_8de035d90b7c500e = getscriptablearray("proc_sphere_screen1", "targetname");
  var_8dd325d90b6e1859 = getscriptablearray("proc_sphere_screen2", "targetname");
  utility::flag_wait("pump_interact_b_used");

  foreach(screen in var_8de035d90b7c500e) {
    var_b663fc67159f514d = screen getscriptablepartstate(#"base", 1);

    if(issubstr(var_b663fc67159f514d, "dead")) {
      screen setscriptablepartstate(#"base", #"safe_dead", 0);
      continue;
    }

    screen setscriptablepartstate(#"base", #"safe");
  }

  utility::flag_wait("pump_interact_b_restarted");

  foreach(screen in var_8de035d90b7c500e) {
    var_b663fc67159f514d = screen getscriptablepartstate(#"base", 1);

    if(issubstr(var_b663fc67159f514d, "dead")) {
      screen setscriptablepartstate(#"base", #"warning_dead", 0);
      continue;
    }

    screen setscriptablepartstate(#"base", #"warning");
  }

  utility::flag_wait("pump_interact_a_on");

  foreach(screen in var_8de035d90b7c500e) {
    var_b663fc67159f514d = screen getscriptablepartstate(#"base", 1);

    if(issubstr(var_b663fc67159f514d, "dead")) {
      screen setscriptablepartstate(#"base", #"danger_dead", 0);
      continue;
    }

    screen setscriptablepartstate(#"base", #"danger");
  }

  utility::flag_wait("pump_a_done");

  foreach(screen in var_8de035d90b7c500e) {
    var_b663fc67159f514d = screen getscriptablepartstate(#"base", 1);

    if(issubstr(var_b663fc67159f514d, "dead")) {
      screen setscriptablepartstate(#"base", #"critical_dead", 0);
      continue;
    }

    screen setscriptablepartstate(#"base", #"critical");
  }

  foreach(screen in var_8dd325d90b6e1859) {
    var_b663fc67159f514d = screen getscriptablepartstate(#"base", 1);

    if(issubstr(var_b663fc67159f514d, "dead")) {
      screen setscriptablepartstate(#"base", #"save_yourself_dead", 0);
      continue;
    }

    screen setscriptablepartstate(#"base", #"save_yourself");
  }
}