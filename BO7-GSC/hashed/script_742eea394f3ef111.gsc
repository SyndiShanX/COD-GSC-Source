/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_742eea394f3ef111.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\agents\agent_utils.gsc;
#using script_55b30772fa27258;
#using script_636bd827a012af12;
#using script_6b10011ac07f7291;
#using script_6cb474d53fa1382c;
#using script_74256c1eb0dd700f;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_audio;

#namespace namespace_6764bf62edd0d121;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_dbe1138713009340", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LIBRA_BOSS_1";
  activity_common::registeractivitytype("OB_LIBRA_BOSS_1", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_BOSS_1", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_BOSS_1", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_BOSS_1", 3, &function_d4acef179eb9f9b2);
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance start();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  function_78297b0cd5211dea();
  activity_instance_common::endactivity(self, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_92a18d0f692a346b() {
  ob_story_mission_utils::function_689502f655e7322f("OB_LIBRA_BOSS_1");
  level.var_6fe05155beb36355 = 0;
  ob_story_mission_utils::function_315d79883d962ba7(level.var_6fe05155beb36355, 3);
}

function function_7b253d2a921e4cbd() {}

function start() {
  thread namespace_4759598db99787a0::function_b7d4027a74dde1f1();
}

function function_78297b0cd5211dea() {
  level thread namespace_e9f211e55bd34cf6::function_cf3e18e44adf3387(1);
  thread namespace_4759598db99787a0::function_265bd78c35b9b392();
  thread namespace_4759598db99787a0::function_ae870145fa18889e();
  thread namespace_4759598db99787a0::function_2d37e08140a1a007();
  activity_instance = self;
  activity_instance function_92a18d0f692a346b();
  thread namespace_4759598db99787a0::function_d809107d214b0382();
  activateworldevent("VFX_Libra_Boss_Arena_Ambient");
  thread namespace_4759598db99787a0::function_6ee49cd9718a9edf();
  level thread namespace_275c1ca75ab16d5::function_8a1846a4c3c224f8();
  level utility::flag_wait("story_mission_party_check_complete");
  wait 3;
  namespace_4759598db99787a0::function_45df75d7cdcb6f3d();
  var_9fa78644dbbd278a = getEnt("boss_rotator_1", #targetname);
  level.var_2fbbf8868ac8ced9 = var_9fa78644dbbd278a;
  var_a72175da8072b605 = utility::spawn_tag_origin(var_9fa78644dbbd278a.origin, var_9fa78644dbbd278a.angles);
  level thread namespace_e9f211e55bd34cf6::function_4f33c858a708f9d4("boss_vista_spinning_sphere", 1, 4, 5, 10, "script_noteworthy", "stage3_done", 1, 1);
  level.var_16bcb99dd9df160c = getEntArray("boss_floaties_outer", "targetname");

  foreach(Floater in level.var_16bcb99dd9df160c) {
    Floater linkTo(var_a72175da8072b605);
  }

  var_a72175da8072b605 thread namespace_4759598db99787a0::function_e5fb51e234237279((0, -90, 0), (0, 0, 32), 60, "stage1_done");
  var_41e81b3f57664dac = utility::getStruct("mech_drop_spot", "targetname");
  var_dd96f6c8f7cc42e4 = utility::getStructArray("mech_pos_1", "targetname");
  var_bc2fb4331f4527a8 = [];
  thread function_7737e2bb31afd58();

  foreach(pos in var_dd96f6c8f7cc42e4) {
    base = undefined;
    var_4d6f01b1013881f0 = namespace_49f5e05301c3fe38::function_6d64ceb4ab52eb6f(var_41e81b3f57664dac.origin, var_41e81b3f57664dac.angles, undefined, "rocket", 0);
    var_4d6f01b1013881f0.goalradius = 128;
    var_4d6f01b1013881f0.radius = 128;
    var_4d6f01b1013881f0 aisetdesiredspeed(100);
    var_4d6f01b1013881f0.disabledstate = 1;
    var_4d6f01b1013881f0 namespace_49f5e05301c3fe38::function_2c974c80f565eb6a();
    var_bc2fb4331f4527a8[var_bc2fb4331f4527a8.size] = var_4d6f01b1013881f0;
    var_62c2572cbb9b7018 = utility::getStruct("igc_boss_phase1_end", "targetname");
    var_4d6f01b1013881f0 thread namespace_4759598db99787a0::function_f70ed84fe274b1b6(pos.origin, base, self, "stage1_done", 0, var_62c2572cbb9b7018, 1, "sat_libra_debris_overlook_01");
    var_4d6f01b1013881f0 waittill(#"landed");
    var_4d6f01b1013881f0.var_8029d4363972e15 = namespace_4759598db99787a0::function_9ef33ab8ff32a8b0(var_4d6f01b1013881f0, 256);
    break;
  }

  level.var_9cd8c10faa1a46f7 = 0;
  var_bc2fb4331f4527a8[0] thread namespace_4759598db99787a0::function_22aab5bb430883d9(self, "kill_mech1a");
  var_bc2fb4331f4527a8[0].var_e09ea0a8e4ba4790 = var_bc2fb4331f4527a8[1];
  level.var_bc2fb4331f4527a8 = var_bc2fb4331f4527a8;
  thread function_292134d32390169d();
  level waittill(#"hash_42bf2389a88d055f");
  wait 1;
  thread namespace_4759598db99787a0::function_9bedda19f128fc83();
  wait 10;

  var_6d7ec15e22b6b01c = getdvarint(@ "hash_996b1afb6b81eeb1", 0);

  if(!var_6d7ec15e22b6b01c) {
    requestid = namespace_76de21d55cf80789::function_92b671064b0b1ce2("ai_encounter_libra_boss_grunts1", 1, 1, 1, 1);
    ai_spawn_director::function_71b3c575c1426546(requestid, &function_362ba0c29a0174a0);
    function_ef57f478f96b050c(requestid, 1);
    namespace_76de21d55cf80789::function_d33de057e760c97b(requestid, &namespace_4759598db99787a0::function_d2c2b06ddeb71db5, "stage1_done");
    requestid = namespace_76de21d55cf80789::function_92b671064b0b1ce2("ai_encounter_libra_boss_grunts1_large_squad", 1, 1, 1, 1);
    ai_spawn_director::function_71b3c575c1426546(requestid, &function_362ba0c29a0174a0);
    function_ef57f478f96b050c(requestid, 1);
    namespace_76de21d55cf80789::function_d33de057e760c97b(requestid, &namespace_4759598db99787a0::function_d2c2b06ddeb71db5, "stage1_done");
  }

  utility::flag_wait("stage1_done");
}

function function_7737e2bb31afd58() {
  wait 2;
  level waittill(#"hash_e684436f9ec295d9");
  thread namespace_bb2bd5f5af696f59::function_fdbb57d6323bca97();
  thread namespace_bb2bd5f5af696f59::function_7238a3a74c67a4c0(25, "boss1_taunt1", "mech_in_middle");
  level waittill(#"mech_in_middle");
  thread namespace_bb2bd5f5af696f59::function_7238a3a74c67a4c0(5, "boss1_taunt2", "finish_mech");
  level waittill(#"finish_mech");
  wait 3;
  namespace_bb2bd5f5af696f59::function_7f07652fa306495b();
  namespace_bb2bd5f5af696f59::function_2b55c178656b6fa7("stage1_done_use", "finish_mech1", ["finish_mech1_nag1", "finish_mech1_nag2", "finish_mech_nag1", "finish_mech_nag2"]);
}

function function_362ba0c29a0174a0(requestid, userdata, agent, data) {
  agent thread namespace_4759598db99787a0::function_12cfdd9aff763010();
}

function function_292134d32390169d() {
  utility::flag_wait("stage1_done_use");
  utility::flag_set("pause_minions");
  enemies = getaiarray();
  enemies = arrayremove(enemies, level.var_bc2fb4331f4527a8[0]);
  utility::array_thread(enemies, &agent_utils::despawnagent);
}