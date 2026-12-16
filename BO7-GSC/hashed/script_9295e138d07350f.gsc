/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_9295e138d07350f.gsc
*********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\agents\agent_utils.gsc;
#using script_55b30772fa27258;
#using script_636bd827a012af12;
#using script_6b10011ac07f7291;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_6cb474d53fa1382c;
#using script_74256c1eb0dd700f;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_6764bd62edd0ccbb;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_dbe11587130096a6", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LIBRA_BOSS_3";
  activity_common::registeractivitytype("OB_LIBRA_BOSS_3", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_BOSS_3", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_BOSS_3", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_BOSS_3", 3, &function_d4acef179eb9f9b2);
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
  function_a1b658b96ac4e950();
  activity_instance_common::endactivity(self, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_92a18d0f692a346b() {
  ob_story_mission_utils::function_689502f655e7322f("OB_LIBRA_BOSS_3");
  level.var_6fe05155beb36355 = 2;
  ob_story_mission_utils::function_315d79883d962ba7(level.var_6fe05155beb36355, 3);
}

function function_7b253d2a921e4cbd() {}

function start() {
  thread namespace_4759598db99787a0::function_b7d4027a74dde1f1();
  thread namespace_4759598db99787a0::function_45df75d7cdcb6f3d();
  thread namespace_4759598db99787a0::function_6ee49cd9718a9edf();
  thread namespace_4759598db99787a0::function_d809107d214b0382();
  thread namespace_4759598db99787a0::function_265bd78c35b9b392();
  thread namespace_4759598db99787a0::function_ae870145fa18889e();
  thread namespace_4759598db99787a0::function_2d37e08140a1a007();
  level thread namespace_e9f211e55bd34cf6::function_cf3e18e44adf3387(1);
  utility::flag_set("skip_boss_ff_fx");
  utility::flag_set("show_ffs");
  activateworldevent("VFX_Libra_Boss_Arena_Ambient");
  level utility::flag_wait("story_mission_party_check_complete");
}

function function_a1b658b96ac4e950() {
  activity_instance = self;
  activity_instance function_92a18d0f692a346b();
  thread function_e499be1b34e15f8b();
  thread namespace_4759598db99787a0::function_9bedda19f128fc83();
  var_9fa78644dbbd278a = getEnt("boss_rotator_1", #targetname);
  level.var_2fbbf8868ac8ced9 = var_9fa78644dbbd278a;
  var_a72175da8072b605 = utility::spawn_tag_origin(var_9fa78644dbbd278a.origin, var_9fa78644dbbd278a.angles);
  level thread namespace_e9f211e55bd34cf6::function_4f33c858a708f9d4("boss_vista_spinning_sphere", 1, 4, 5, 10, "script_noteworthy", "stage3_done", 1, 1);
  level.var_16bcb99dd9df160c = getEntArray("boss_floaties_outer", "targetname");

  foreach(Floater in level.var_16bcb99dd9df160c) {
    Floater linkTo(var_a72175da8072b605);
  }

  var_a72175da8072b605 thread namespace_4759598db99787a0::function_e5fb51e234237279((0, -90, 0), (0, 0, 32), 60, "stage3_done");
  wait 5;
  utility::flag_set("enable_boss_cradle_crates");
  wait 15;
  utility::flag_clear("pause_minions");
  var_41e81b3f57664dac = utility::getStruct("mech_drop_spot", "targetname");
  var_dd96f6c8f7cc42e4 = utility::getStructArray("mech_pos_3", "targetname");
  var_bc2fb4331f4527a8 = [];

  foreach(pos in var_dd96f6c8f7cc42e4) {
    base = undefined;
    var_4d6f01b1013881f0 = namespace_49f5e05301c3fe38::function_6d64ceb4ab52eb6f(var_41e81b3f57664dac.origin, var_41e81b3f57664dac.angles, "laser", "rocket", 0);
    var_4d6f01b1013881f0 aisetdesiredspeed(400);
    var_4d6f01b1013881f0.disabledstate = 1;
    var_bc2fb4331f4527a8[var_bc2fb4331f4527a8.size] = var_4d6f01b1013881f0;
    var_4d6f01b1013881f0 thread namespace_4759598db99787a0::function_f70ed84fe274b1b6(pos.origin, base, self, "stage3_done", 2);
    var_4d6f01b1013881f0 waittill(#"landed");
    level notify(#"hash_f2d704b39cae17a3");
    var_4d6f01b1013881f0.var_8029d4363972e15 = namespace_4759598db99787a0::function_9ef33ab8ff32a8b0(var_4d6f01b1013881f0, 256);
    break;
  }

  level.var_9cd8c10faa1a46f7 = 0;
  var_bc2fb4331f4527a8[0] thread namespace_4759598db99787a0::function_22aab5bb430883d9(self, "kill_mech3a");
  level.var_bc2fb4331f4527a8 = var_bc2fb4331f4527a8;
  thread function_292134d32390169d();
  var_c800c214d5088464 = getEntArray("temp_mech_backer_panel", "targetname");

  foreach(panel in var_c800c214d5088464) {
    panel delete();
  }

  thread namespace_4759598db99787a0::function_f0b83a2a1383da24(var_9fa78644dbbd278a, "stage3_done");
  wait 10;
  requestid = namespace_76de21d55cf80789::function_92b671064b0b1ce2("ai_encounter_libra_boss_grunts3", 1, 1, 1, 1);
  ai_spawn_director::function_71b3c575c1426546(requestid, &function_362ba0c29a0174a0);
  function_ef57f478f96b050c(requestid, 1);
  namespace_76de21d55cf80789::function_d33de057e760c97b(requestid, &namespace_4759598db99787a0::function_d2c2b06ddeb71db5, "stage3_done");
  requestid = namespace_76de21d55cf80789::function_92b671064b0b1ce2("ai_encounter_libra_boss_grunts3_large_squad", 1, 1, 1, 1);
  ai_spawn_director::function_71b3c575c1426546(requestid, &function_362ba0c29a0174a0);
  function_ef57f478f96b050c(requestid, 1);
  namespace_76de21d55cf80789::function_d33de057e760c97b(requestid, &namespace_4759598db99787a0::function_d2c2b06ddeb71db5, "stage3_done");
  utility::flag_wait("stage3_done");
  deactivateworldevent("VFX_Libra_Boss_Arena_Ambient");
  level notify(#"hash_fb2b24978142a68");
  level notify(#"hash_75fca2b07f009805");
  fade_time = 0.25;

  foreach(player in level.players) {
    player thread coop::player_fade_with_shader(1, fade_time, "black");
  }

  wait fade_time;
}

function function_e499be1b34e15f8b() {
  namespace_bb2bd5f5af696f59::function_f85e8aa5701e1b63();
  level waittill(#"hash_e684436f9ec295d9");
  wait 2;
  thread namespace_bb2bd5f5af696f59::function_cc4426d0b7af07c9();
  thread namespace_bb2bd5f5af696f59::function_7238a3a74c67a4c0(10, "boss3_taunt1", "mech_in_middle");
  thread namespace_bb2bd5f5af696f59::function_7238a3a74c67a4c0(20, "boss_banter3", "finish_mech");
  level waittill(#"mech_in_middle");
  thread namespace_bb2bd5f5af696f59::function_7238a3a74c67a4c0(5, "boss3_taunt2", "finish_mech");
  level waittill(#"finish_mech");
  wait 3;
  namespace_bb2bd5f5af696f59::function_a7b2055ea7b8d29d();
  namespace_bb2bd5f5af696f59::function_2b55c178656b6fa7("stage3_done_use", "finish_mech3", ["finish_mech3_nag1", "finish_mech3_nag2", "finish_mech_nag5", "finish_mech_nag6"]);
}

function function_362ba0c29a0174a0(requestid, userdata, agent, data) {
  if(agent.unittype == "zombie") {
    if(isalive(level.var_bc2fb4331f4527a8[0]) && level.var_bc2fb4331f4527a8[0].health / level.var_bc2fb4331f4527a8[0].maxhealth > 0.5) {
      agent zombie_utils::function_a8ce00e0448cb6f0("sprint", "difficulty_region", 1);
    } else {
      agent zombie_utils::function_a8ce00e0448cb6f0("super_sprint", "difficulty_region", 1);
    }
  }

  agent thread namespace_4759598db99787a0::function_12cfdd9aff763010();
}

function function_292134d32390169d() {
  utility::flag_wait("stage3_done_use");
  utility::flag_set("pause_minions");
  enemies = getaiarray();
  enemies = arrayremove(enemies, level.var_bc2fb4331f4527a8[0]);
  utility::array_thread(enemies, &agent_utils::despawnagent);
}