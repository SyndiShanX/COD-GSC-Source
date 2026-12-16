/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5417edbf06e2d70b.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_3d4b3584d0660f20;
#using script_636bd827a012af12;
#using script_7e49e414c2648d6f;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\hud_util;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_debc83c5256fe721;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_c0fa4b82e568b164", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LEO_JUNGLE_MANSION";
  activity_common::registeractivitytype("OB_LEO_JUNGLE_MANSION", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LEO_JUNGLE_MANSION", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LEO_JUNGLE_MANSION", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LEO_JUNGLE_MANSION", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_LEO_JUNGLE_MANSION");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_25aad8c325a6edd6();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  level.request_ids = [];
  activity_instance thread function_3d662e009711a9bf();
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

function function_25aad8c325a6edd6() {
  level thread namespace_4fae4dbdcfe7db94::function_46c7dd890b4e2bbb();
  level thread namespace_4fae4dbdcfe7db94::function_3c8a17513e90ef86();
  utility::exploder("leo_nic_rocks_falling");
  namespace_4fae4dbdcfe7db94::function_7ef23a62d6556750();
  ob_story_mission_utils::function_689502f655e7322f(%"hash_4194f104fb0af16c");
  struct = utility::getStruct("jungle_village_obj_marker_end", "targetname");
  self.var_8029d4363972e15 = ob_story_mission_utils::function_b9cb179f9577f32a(struct.origin + (0, 0, 16), undefined, undefined, "sat_ob_objectivemarker_storymissionmain");
  function_f38f8f5363d70696(1);
  thread function_a6e812588e8549f8();
}

function function_a6e812588e8549f8() {
  struct = utility::getStruct("jungle_village_obj_marker_end", "targetname");
  struct.interact = interaction::register_interact(struct.origin, 64, &function_3bb7121643cbda72, &"sat_ob_story_missions/leo_interact_open_gate", undefined, undefined, undefined, "HINT_BUTTON");
}

function function_3bb7121643cbda72(player) {
  level utility::flag_set("flag_jungle_mansion_courtyard_gate_interacted_with");
  level notify(#"hash_5c9dae018fffee1f");
  self makeunusable();

  if(isDefined(self)) {
    self delete();
  }

  level.var_a0fee1447220b47b = player;
}

function function_3d662e009711a9bf() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(!level utility::flag("jungle_village_complete")) {
    level utility::flag_wait("flag_jungle_mansion_courtyard_gate_interacted_with");
  }

  coop::function_164d95b45992525({
    #Initiator: level.var_a0fee1447220b47b
  });
  level notify(#"hash_204e5b1988c774ad");
  jungle_village_cradle_wall = getEnt("jungle_village_cradle_wall", #targetname);

  if(isDefined(jungle_village_cradle_wall)) {
    jungle_village_cradle_wall delete();
  }

  level thread namespace_6d6019dc2e6fcbab::function_70013396bb42f6cc(level.players, "scene_nic_face_to_face");
  level utility::flag_set("flag_nm_mansion_scene");
  function_f38f8f5363d70696(0);
  level utility::flag_set("jungle_mansion_complete");
  level utility::flag_set("machete_covernode_cleanup");
  level thread namespace_6d6019dc2e6fcbab::function_52bc8194809997e8(level.players, "scene_nic_face_to_face");
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_f38f8f5363d70696(prestream) {
  scene_struct = utility::getStruct("scene_nic_face_to_face", "targetname");

  if(!isDefined(scene_struct)) {
    if(!prestream) {
      function_3f85241591cd3fb3();
    }

    return;
  }

  var_3fa2b369f2b1df90 = arrayremove(scene_struct scene::function_837e044d37c5d180(), "init");
  entities = [level.var_77e9f36a18ae5ee1, level.var_326edda0c9842ec2];

  if(prestream) {
    scene_struct utility::delaythread(0.1, &scene::pre_stream, entities, var_3fa2b369f2b1df90, -1);
    return;
  }

  namespace_4fae4dbdcfe7db94::function_f20a9fe6c594f5b3(1);
  activity_name = "OB_LEO_JUNGLE_MANSION_DEFEND";
  a_spawn_points = getspawnarray("mp_ob_spawn_start");
  a_s_start = [];

  foreach(spawn_point in a_spawn_points) {
    if(spawn_point.script_noteworthy == activity_name) {
      a_s_start[a_s_start.size] = spawn_point;
    }
  }

  a_s_start = arrayrandomize(a_s_start);

  if(a_s_start.size == 0) {
    iprintln("<dev string:x24>");

    return;
  }

  coop::teleport_players(level.players, a_s_start);

  if(!ob::nightmare()) {
    scene_struct scene::play(entities, var_3fa2b369f2b1df90);
  } else {
    scene_struct scene::play(entities, var_3fa2b369f2b1df90, "scene_sat_wc_s2_cin_nic_face_to_face");
  }

  ents = scene_struct scene::get_entities();
  scene_struct scene::cleanup(1);
  utility::array_delete(ents);
  scene_struct thread scene::play(undefined, "init");
  namespace_4fae4dbdcfe7db94::function_f20a9fe6c594f5b3(0);
}

function function_3f85241591cd3fb3() {
  level notify(#"hash_204e5b1988c774ad");

  foreach(player in level.players) {
    player thread hud_util::fade_out(1, "black");
  }

  wait 1;
  namespace_4fae4dbdcfe7db94::function_f20a9fe6c594f5b3(1);
  iprintlnbold("IGC HERE WITH MENENDEZ REVEAL");
  wait 3;
  activity_name = "OB_LEO_JUNGLE_MANSION_DEFEND";
  a_spawn_points = getspawnarray("mp_ob_spawn_start");
  a_s_start = [];

  foreach(spawn_point in a_spawn_points) {
    if(spawn_point.script_noteworthy == activity_name) {
      a_s_start[a_s_start.size] = spawn_point;
    }
  }

  a_s_start = arrayrandomize(a_s_start);

  if(a_s_start.size == 0) {
    iprintln("<dev string:x24>");

    return;
  }

  for(i = 0; i < level.players.size; i++) {
    level.players[i] setOrigin(a_s_start[i].origin + (0, 0, 32));
    level.players[i] setplayerangles(a_s_start[i].angles);
  }

  foreach(player in level.players) {
    player thread hud_util::fade_in(0.5, "black");
  }

  namespace_4fae4dbdcfe7db94::function_f20a9fe6c594f5b3(0);
}