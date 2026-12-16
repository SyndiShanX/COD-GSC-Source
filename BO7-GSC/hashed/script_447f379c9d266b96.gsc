/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_447f379c9d266b96.gsc
**********************************************/

#using script_1369f66fa8958a74;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using script_33603468db56cdce;
#using script_3d4b3584d0660f20;
#using script_60cd1c57e94be8d7;
#using script_636bd827a012af12;
#using script_7e49e414c2648d6f;
#using script_b6e1b91bd537d5b;
#using scripts\common\activity_nexus\activity_progress_tracking.gsc;
#using script_c445446891e2e86;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_leo\mp_sat_ob_leo_audio;
#using scripts\mp\objidpoolmanager;

#namespace namespace_97b5b8dc02c7f9b2;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_d9bf800911d18b05", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LEO_FACILITY_MACGUFFIN_CORE";
  activity_common::registeractivitytype("OB_LEO_FACILITY_MACGUFFIN_CORE", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_MACGUFFIN_CORE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_MACGUFFIN_CORE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_MACGUFFIN_CORE", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_LEO_FACILITY_MACGUFFIN_CORE");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_5f409d04ebb686e9();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  activity_instance thread function_5d17bc2314fa948a();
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

function function_5f409d04ebb686e9() {
  thread namespace_4fae4dbdcfe7db94::function_96b32ff9e4b0fc4c();
  thread namespace_4fae4dbdcfe7db94::function_d2eaefb295692571();
  thread namespace_fc92da645acfbbdc::function_1b86168fadcfb49d();
  namespace_4fae4dbdcfe7db94::unlock_door("central_to_lower_atrium_door");
  namespace_4fae4dbdcfe7db94::unlock_door("central_to_junction_door");
  namespace_4fae4dbdcfe7db94::unlock_door("junction_to_central_door");
  namespace_4fae4dbdcfe7db94::function_2194005ccd8c127c("presentation_ff", "targetname", 1);
  namespace_4fae4dbdcfe7db94::function_2194005ccd8c127c("quantum_computer_ff", "targetname", 1);
  level utility::flag_set("facility_macguffin_item_ready");
  thread namespace_5f9a6cbc0f6e9aac::function_b4441871ab6a51a1();
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_facility_macguffin_weapon", "facility_to_jungle_complete", 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_facility_macguffin_equipment", "facility_to_jungle_complete", 1);
}

function function_5d17bc2314fa948a() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  level thread namespace_9ecaa3f24c4e395f::function_e809568876c590f8();
  thread function_f6dd86d38cfa8d0f();
  thread function_570d8c02105c6539();
  level utility::flag_wait("facility_macguffin_core_explosives_planted");
  level utility::flag_set("facility_macguffin_core_complete");
  activity_instance_common::endactivity(self, 1);
}

function function_f6dd86d38cfa8d0f() {
  level.var_baff5e76b586a008 = self;
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_55fde58c2a2b319f");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "quantum_hatch_struct", undefined, "", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
  interact_struct = utility::getStruct("quantum_hatch_struct", "script_noteworthy");
  level utility::flag_wait("facility_macguffin_item_ready");
  interact = interaction::register_interact(interact_struct.origin, 64, &function_8025f9b7dcc10133, &"sat_ob_story_missions/leo_interact_take", undefined, undefined, undefined, "HINT_BUTTON");
  interact.activity_instance = self;
  level utility::flag_wait("facility_macguffin_core_item_acquired");
  namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d("quantum_hatch_struct");
  wait 1;
  ob_story_mission_utils::function_689502f655e7322f(%"hash_60a27c7d47197c69");
  level utility::flag_wait("flag_qc_guild_bots_dead");
  wait 1;
  level utility::flag_set("facility_macguffin_core_start_plant");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_731a8ac21a66b951");
  self.var_1019f53cb44ccf2d = [];
  self.var_1019f53cb44ccf2d = utility::getStructArray("facility_macguffin_explosives_interact", "targetname");
  flag_array = [];
  count = 0;
  level.var_d244d4842991ca1 = 0;

  foreach(struct in self.var_1019f53cb44ccf2d) {
    struct.var_8029d4363972e15 = namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_storymissionmain", 0, 1);
    objidpoolmanager::update_objective_position(struct.var_8029d4363972e15, struct.origin + (0, 0, 16));
    struct thread function_322efc2b8fe3bfd2();
    struct.flag = "flag_" + struct.script_noteworthy + count;
    flag_array[flag_array.size] = struct.flag;
    struct.interact = interaction::register_interact(struct.origin, 64, &function_42d29a9b2bf27c5a, &"sat_ob_story_missions/leo_interact_plant", undefined, undefined, undefined, "HINT_BUTTON");
    struct.interact.activity_instance = self;
    struct.interact.script_noteworthy = struct.script_noteworthy;
    count++;
  }

  while(true) {
    ret = utility::function_b50230bef1a7445a(flag_array);

    if(isDefined(ret)) {
      flag_array = arrayremove(flag_array, ret);
      i = int(removesubstr(ret, "flag_facility_macguffin_explosives_interact"));
      var_8029d4363972e15 = self.var_1019f53cb44ccf2d[i].var_8029d4363972e15;
      ob_story_mission_utils::function_315d79883d962ba7(level.var_d244d4842991ca1, 4);

      if(flag_array.size == 0) {
        break;
      }
    }

    waitframe();
  }

  wait 0.5;
  namespace_4fae4dbdcfe7db94::unlock_door("junction_to_macguffin_door");
  level utility::flag_set("facility_macguffin_core_explosives_planted");
}

function function_322efc2b8fe3bfd2() {
  level waittill(self.script_noteworthy);
  level.var_baff5e76b586a008 namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.var_8029d4363972e15);
}

function function_8025f9b7dcc10133(player) {
  self makeunusable();
  level utility::flag_set("facility_macguffin_core_interacted_with");
  hatch = getEnt("quantum_hatch", "targetname");
  hatch.animname = "hatch";
  chip = getEnt("quantum_chip", "targetname");
  chip.animname = "chip";
  thread function_2e65c63e85c33b9c();
  scene_sat_cin_leo_quantum_core = utility::getStruct("scene_sat_cin_leo_quantum_core", "targetname");

  if(isDefined(scene_sat_cin_leo_quantum_core)) {
    namespace_6d6019dc2e6fcbab::function_70013396bb42f6cc([player], "scene_sat_cin_leo_quantum_core");
    scene_sat_cin_leo_quantum_core scene::play([player, hatch, chip]);
    namespace_6d6019dc2e6fcbab::function_52bc8194809997e8([player], "scene_sat_cin_leo_quantum_core");
  }

  level utility::flag_set("facility_macguffin_core_item_acquired");

  if(isDefined(chip)) {
    chip delete();
  }

  if(isDefined(self)) {
    self delete();
  }
}

function function_2e65c63e85c33b9c() {
  button = getEnt("quantum_core_button", "targetname");
  wait 2;
  button setModel("sat_leo_electronics_quantumn_pc_controller_on");
}

function function_42d29a9b2bf27c5a(player) {
  foreach(struct in self.activity_instance.var_1019f53cb44ccf2d) {
    if(struct.interact == self) {
      self makeunusable();
      level notify(self.script_noteworthy);
      scene_struct = utility::getStruct(struct.script_noteworthy, "targetname");
      player val::set("c4_plant", "damage", 0);
      scene_struct scene::play(player);
      player val::reset_all("c4_plant");
      level.var_d244d4842991ca1++;
      level utility::flag_set(struct.flag);

      if(level.var_d244d4842991ca1 == 1) {
        level utility::flag_set("flag_quantum_one_explosive_planted");
      }

      if(level.var_d244d4842991ca1 == 2) {
        level utility::flag_set("flag_quantum_two_explosives_planted");
      }

      if(level.var_d244d4842991ca1 == 3) {
        level utility::flag_set("flag_quantum_three_explosives_planted");
      }

      if(level.var_d244d4842991ca1 == 4) {
        level utility::flag_set("flag_quantum_all_explosives_planted");
      }

      if(isDefined(self)) {
        self delete();
      }
    }
  }
}

function function_ea52a0c15d33dc04() {
  level utility::flag_wait("facility_cradle_complete");

  if(isDefined(self)) {
    self delete();
  }
}

function function_570d8c02105c6539() {
  level utility::flag_wait("facility_macguffin_core_item_acquired");
  level utility::flag_set("facility_macguffin_core_encounter_start");
  level thread function_bcba8ecc6f9a2bfc();
  level utility::flag_wait("flag_quantum_two_explosives_planted");
  level.var_86b4f924b6d54f57 = [];
  level.var_aec9130f0f025a65 = namespace_76de21d55cf80789::function_92b671064b0b1ce2("encounter_facility_macguffin_core", 1, 1, 1, 2);
  function_ef57f478f96b050c(level.var_aec9130f0f025a65, 1);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(level.var_aec9130f0f025a65, &function_c884b57b217ef1da);
  ai_spawn_director::function_71b3c575c1426546(level.var_aec9130f0f025a65, &function_255b6ca6434bcf2b);
  ai_spawn_director::function_a49c35b72d6b6fea(level.var_aec9130f0f025a65, &function_76f7b94542d2db89);
  level utility::flag_wait("flag_macguffin_core_enemies_spawned");
  namespace_4fae4dbdcfe7db94::unlock_door("qc_2nd_floor");
  namespace_4fae4dbdcfe7db94::unlock_door("qc_3rd_floor");
  namespace_4fae4dbdcfe7db94::unlock_door("macguffin_to_junction_door");
  thread namespace_ffc8435b0f244783::function_5e92f369f16985e0();
  namespace_45ef22ffd1bf8e55::function_82d854bb84c20512("atrium_kill_progress_tracker", level.var_86b4f924b6d54f57, &function_5882cb401234ee7a);
  level utility::flag_wait("facility_macguffin_core_complete");
}

function function_bcba8ecc6f9a2bfc() {
  for(tick = 0; tick < 6; tick++) {
    playsoundatpos((14830, -4273, -4590), "amb_emt_security_alarm_1");
    wait 1.5;
  }
}

function function_c884b57b217ef1da(requestid, activity_instance, agent) {
  level utility::flag_set("flag_macguffin_core_enemies_spawned");
}

function function_255b6ca6434bcf2b(requestid, instance, agent, ai_data) {
  level.var_86b4f924b6d54f57[level.var_86b4f924b6d54f57.size] = agent;
}

function function_76f7b94542d2db89(requestid, userdata, var_ed6db8a39c3296d8) {
  level utility::flag_set("flag_macguffin_core_encounter_done");
  iprintln("macguffin_core encounter complete!");
  ai_spawn_director::function_c0dbeea93ba5e2fe(level.var_aec9130f0f025a65);
}

function function_5882cb401234ee7a(requestid, activity_instance, agent) {
  level.var_86b4f924b6d54f57 = utility::array_removedead_or_dying(level.var_86b4f924b6d54f57);

  if(level.var_86b4f924b6d54f57.size < 4) {
    iprintln("enemies retreat / rush player");

    foreach(agent in level.var_86b4f924b6d54f57) {
      players = ob_story_mission_utils::function_5d03384bb6625b2e();
      closest_player = function_47c86977a18df38b(players, agent.origin);

      if(isDefined(closest_player)) {
        agent setgoalentity(closest_player);
      }
    }
  }
}