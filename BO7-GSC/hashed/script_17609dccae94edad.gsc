/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_17609dccae94edad.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_21f6168ac622f17e;
#using script_3edd59d0d3fc3262;
#using script_49e4a4c208f44b76;
#using script_4c1e16e1162d066f;
#using script_4d274cc4ff5bdb5;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\objective_marker_bundle_helper_mp.gsc;
#using script_5fe72c07c7c7fc91;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using script_7b1e082b2533e255;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\chyron;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\armor;
#using scripts\mp\emp_debuff;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_gemini\mp_sat_ob_gemini_audio;
#using scripts\mp\objidpoolmanager;

#namespace namespace_5c78ef15c79ef44d;

function private autoexec __init__system__() {
  system::register(#"hash_792054be573dbf03", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_GEMINI_TUNNELS_SOLITARY";
  activity_common::registeractivitytype("OB_GEMINI_TUNNELS_SOLITARY", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_TUNNELS_SOLITARY", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_TUNNELS_SOLITARY", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_TUNNELS_SOLITARY", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_GEMINI_TUNNELS_SOLITARY");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_95f947e5d98f3b12();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  namespace_299913de46d0a77::mark_complete(level.players, #"gemini_launch");
  activity_instance function_a67d97ced926ee43();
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
    activity_instance thread function_bf2813192faa681(player);
  }
}

function function_95f947e5d98f3b12() {
  activity_instance = self;
  ob_story_mission_utils::function_6314f03dfe2adbc5();
}

function function_a67d97ced926ee43() {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  setomnvar("ui_hide_player_icons", 1);
  level thread namespace_3e6626bdf8d0fbba::function_f9055beb163c061a();
  level thread namespace_82ef26b728b2fd29::function_d071030e47c8fc54();
  waitframe();

  activity_instance thread namespace_3e6626bdf8d0fbba::function_d6c199899ef5b468("<dev string:x24>", "<dev string:x3f>", "<dev string:x69>");

  waitframe();
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_tunnels_solitary_equipment", "flag_tunnels_prison_complete", 1);

  if(!isDefined(level.var_87039cca8c9b5715) || !isDefined(level.var_f5a8deca21f506fe)) {
    level.var_87039cca8c9b5715 = [];
    level.var_f5a8deca21f506fe = [];
  }

  activity_instance thread function_9eedae0039850e0d("grn_01", "grn");
  activity_instance thread function_9eedae0039850e0d("grn_02", "grn");
  activity_instance thread function_9eedae0039850e0d("yel_01", "yel");
  activity_instance thread function_9eedae0039850e0d("yel_02", "yel");
  waitframe();
  activity_instance childthread namespace_e4f4a2557fbf8285::function_e0aa5fb9dfd7613e();
  activity_instance childthread function_be9b48510f60a333();
  level utility::flag_wait("flag_tunnels_solitary_checkpoint_complete");
}

function function_bf2813192faa681(player) {
  activity_instance = self;
  activity_instance notify(#"hash_bed19467fcceb7cc");
  player thread namespace_3e6626bdf8d0fbba::function_96a0e2a80ed29132("flag_tunnels_pit_complete");
  player thread namespace_3e6626bdf8d0fbba::function_22bc129d80ed2fc7(2);
  player thread namespace_3e6626bdf8d0fbba::function_eac36da555a7ceb4();
  player thread namespace_3e6626bdf8d0fbba::function_8f5ecb74b92331c(5, "flag_trig_tunnels_solitary_begin");
  player thread function_1cb7a30a0173035c();
  player utility::ent_flag_wait_or_timeout("ob_sm_player_in_position", 5);
  callback::callback(#"hash_131977a65232ba05", {
    #player: player
  });
  player thread namespace_3e6626bdf8d0fbba::function_87124b79a77abfe2("flag_tunnels_prison_complete");
  player thread function_d554ed4594635b57();
  player armor::function_b359444c252374fc(0);
  player armor::setarmorhealth(0, 1, 1);
}

function function_3f9921ac2bcc8ab7() {}

function function_be9b48510f60a333() {
  activity_instance = self;
  wait 1;
  activity_instance thread chyron::function_d41002779543c80e();
  utility::flag_wait_or_timeout("flag_tunnels_solitary_intro_vo_complete", 30);
  ob_story_mission_utils::function_689502f655e7322f("OB_GEMINI_TUNNELS_SOLITARY");
}

function function_9eedae0039850e0d(str_direction, var_f4123474f7922401) {
  level endon(#"game_ended", #"flag_tunnels_anteroom_doors_locked");
  activity_instance = self;
  activity_instance thread function_fd4b2e7323df679d(str_direction, var_f4123474f7922401);
  level waittill("tunnels_solitary_" + str_direction + "_spawn", player);
  player thread function_f4755946b0ce1fd2(str_direction);
  activity_instance thread function_b8cfc052185(str_direction, "door_tunnels_solitary_" + str_direction + "_begin", 1, 0, 1);
  activity_instance thread function_ddbf1897ae4eadcd(str_direction, var_f4123474f7922401);
  activity_instance thread namespace_3e6626bdf8d0fbba::function_b2e3b9ccdce5ec87("scene_tunnels_solitary_half_eaten_zmb_" + str_direction, undefined, undefined, undefined, "flag_tunnels_solitary_cell_cleanup_" + str_direction, 1);
  thread function_31603421167db68c(str_direction);
  level utility::flag_wait("flag_trig_tunnels_solitary_" + str_direction + "_begin");
  level utility::flag_set("flag_tunnels_solitary_" + var_f4123474f7922401 + "_begin");
  level utility::flag_set("flag_tunnels_solitary_begin");
  activity_instance thread function_b315fb5e480c87b3(str_direction, "s_tunnels_solitary_scene_" + str_direction, 0, undefined, "flag_tunnels_solitary_cell_cleanup_" + str_direction);
  level utility::flag_wait("flag_trig_tunnels_solitary_" + str_direction + "_midpoint");
  level utility::flag_set("flag_tunnels_solitary_" + var_f4123474f7922401 + "_midpoint");
  level utility::flag_set("flag_tunnels_solitary_midpoint");

  if(!level utility::flag("flag_tunnels_solitary_checkpoint_" + var_f4123474f7922401 + "_setup")) {
    level utility::flag_set("flag_tunnels_solitary_checkpoint_" + var_f4123474f7922401 + "_setup");
    level thread ob_story_mission_utils::function_b0bc4cf3be6ad752("trig_tunnels_solitary_fall_teleport", "flag_tunnels_anteroom_doors_locked");
    activity_instance thread namespace_3e6626bdf8d0fbba::function_bad374b9f21345b("e_tunnels_solitary_checkpoint_gate_" + var_f4123474f7922401, "flag_tunnels_solitary_checkpoint_gate_" + var_f4123474f7922401 + "_open", "flag_tunnels_solitary_checkpoint_gate_" + var_f4123474f7922401 + "_interact", "flag_tunnels_anteroom_doors_locked", "flag_tunnels_solitary_checkpoint_gate_" + var_f4123474f7922401 + "_close");
    activity_instance thread function_6bf0d9dea2dda840("e_tunnels_solitary_checkpoint_gate_" + var_f4123474f7922401 + "_interact", "flag_trig_tunnels_solitary_checkpoint_" + var_f4123474f7922401 + "_begin", "flag_trig_tunnels_solitary_checkpoint_" + var_f4123474f7922401 + "_gate", "flag_tunnels_solitary_checkpoint_gate_" + var_f4123474f7922401 + "_interact");
    activity_instance thread function_e14d8ba932de8fdc(var_f4123474f7922401);
    activity_instance thread function_751eaec22dd52a0f(var_f4123474f7922401);
    activity_instance thread function_4ebe0d3678aae66(var_f4123474f7922401);
    activity_instance thread function_86347a5f439c5e25(var_f4123474f7922401);
    level thread function_229a5c2fb17019d9(var_f4123474f7922401);
  }

  level utility::flag_wait("flag_trig_tunnels_solitary_" + str_direction + "_complete");
  level utility::flag_set("flag_tunnels_solitary_" + var_f4123474f7922401 + "_complete");
  level utility::flag_set("flag_tunnels_solitary_complete");
  player thread namespace_9ab9a6b7a34223f8::function_f3355e02d4652f66(var_f4123474f7922401);
  level utility::flag_wait("flag_trig_tunnels_solitary_checkpoint_" + var_f4123474f7922401 + "_begin");
  level utility::flag_set("flag_tunnels_solitary_checkpoint_begin");
  level utility::flag_wait("flag_trig_tunnels_solitary_checkpoint_" + var_f4123474f7922401 + "_midpoint");
  level utility::flag_set("flag_tunnels_solitary_checkpoint_midpoint");
  level utility::flag_wait("flag_trig_tunnels_solitary_checkpoint_" + var_f4123474f7922401 + "_complete");
  level utility::flag_set("flag_tunnels_solitary_checkpoint_complete");
}

function function_fd4b2e7323df679d(str_direction, var_f4123474f7922401) {
  level endon(#"game_ended", #"flag_tunnels_anteroom_doors_locked");
  activity_instance = self;

  if(level utility::flag("flag_tunnels_anteroom_doors_locked")) {
    return;
  }

  trigger_targetname = "trig_tunnels_solitary_" + str_direction + "_spawn";
  var_626cc4f7c4470e4e = getEntArray(trigger_targetname, #targetname);
  var_e8a7038c985f5b9b = getnoentvolumearray(trigger_targetname, #targetname);
  var_5cba3aa7cba1a93c = arraycombine(var_626cc4f7c4470e4e, var_e8a7038c985f5b9b);

  if(var_5cba3aa7cba1a93c.size == 0) {
    assertmsg("<dev string:x85>" + trigger_targetname);
    return;
  }

  trig = var_5cba3aa7cba1a93c[0];
  var_487c92d29d9345d5 = [];

  while(true) {
    trig waittill(#"trigger", data);

    if(isPlayer(data) && !arraycontains(var_487c92d29d9345d5, data)) {
      player = data;
      var_487c92d29d9345d5 = arraycombineunique(var_487c92d29d9345d5, [player]);

      if(var_f4123474f7922401 == "yel") {
        level.var_87039cca8c9b5715 = arraycombineunique(level.var_87039cca8c9b5715, [player]);
      } else {
        level.var_f5a8deca21f506fe = arraycombineunique(level.var_f5a8deca21f506fe, [player]);
      }

      player.var_a4e7c98c5f9cf831 = str_direction;
      activity_instance thread namespace_e4f4a2557fbf8285::function_8022702ab5ef4b4a(player, var_f4123474f7922401);
      player thread namespace_3e6626bdf8d0fbba::function_a91d3ea2a794cb12("s_obj_start_tunnels_solitary_" + str_direction);
      player utility::ent_flag_set("flag_trig_tunnels_solitary_" + var_f4123474f7922401 + "_spawn");
      level utility::flag_set("flag_tunnels_solitary_" + str_direction + "_spawn");
      level utility::flag_set("flag_tunnels_solitary_spawn", player);
      level notify("tunnels_solitary_" + str_direction + "_spawn", player);
    }

    waitframe();
  }
}

function function_6bf0d9dea2dda840(var_a215efb33367e147, var_3745fadee8d65fed, var_9ff9e7405f364af3, var_f66fb40d294f8ff3) {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");
  var_8713485142ad4620 = namespace_3e6626bdf8d0fbba::get_scriptable(var_a215efb33367e147);
  level utility::flag_wait(var_3745fadee8d65fed);

  if(utility::flag("flag_tunnels_prison_complete") || getdvarint(@ "hash_ba456a5b60ed68f8", 0)) {
    var_9cdb275ab462ba95 = 3;
    var_9cff115ab48b04eb = 1;
  } else {
    var_9cdb275ab462ba95 = 30;
    var_9cff115ab48b04eb = 10;
  }

  level utility::flag_wait_or_timeout(var_9ff9e7405f364af3, var_9cdb275ab462ba95);
  wait var_9cff115ab48b04eb;

  if(!utility::flag(var_f66fb40d294f8ff3)) {
    a_players = [];

    foreach(player in level.players) {
      if(isalive(player) && player utility::ent_flag(var_3745fadee8d65fed)) {
        a_players = arraycombineunique(a_players, [player]);
      }
    }

    if(a_players.size > 0) {
      obj_id = objective_marker_bundle_helper_mp::mp_createobjectivemarkerfrombundlexhash(%"hash_54796e5f69270506");
      objidpoolmanager::objective_set_play_intro(obj_id, 0);
      objidpoolmanager::objective_set_play_outro(obj_id, 0);
      objidpoolmanager::update_objective_position(obj_id, var_8713485142ad4620.origin + (0, 0, 52) + (0, 0, 16));
      objidpoolmanager::function_47538e88c008b84b(obj_id);
      function_2b8e3d3ae2a6414a(obj_id, 0);
      ob_story_mission_utils::function_e7dea8423bedc2b6(obj_id, level.players);
      waitframe();

      foreach(player in a_players) {
        if(isalive(player)) {
          objidpoolmanager::objective_playermask_addshowplayer(obj_id, player);
        }
      }

      utility::flag_wait(var_f66fb40d294f8ff3);
      ob_story_mission_utils::function_6c52650cb36dd9d3(obj_id, a_players);

      if(!objidpoolmanager::function_fb05d646a96ed99e(obj_id)) {
        objidpoolmanager::returnobjectiveid(obj_id);
      }
    }
  }
}

function function_e14d8ba932de8fdc(var_f4123474f7922401) {
  level endon(#"game_ended");
  activity_instance = self;
  level namespace_3e6626bdf8d0fbba::function_401a0ddccdf00715("tunnels_solitary_screen_01_" + var_f4123474f7922401);
  activity_instance thread namespace_3e6626bdf8d0fbba::function_60475284edbb43a8(1, "sat_gemini_monitor_alex_1", "bink1", 0, "tunnels_solitary_screen_01_" + var_f4123474f7922401, "flag_tunnels_solitary_checkpoint_gate_" + var_f4123474f7922401 + "_interact");
}

function function_4ebe0d3678aae66(var_f4123474f7922401) {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance thread namespace_3e6626bdf8d0fbba::function_b04c2801b2760aff("s_tunnels_solitary_mason_ghost_01_" + var_f4123474f7922401);
  level utility::flag_wait_any("flag_trig_tunnels_solitary_checkpoint_" + var_f4123474f7922401 + "_midpoint", "flag_tunnels_solitary_checkpoint_gate_" + var_f4123474f7922401 + "_interact", "flag_tunnels_solitary_zombie_killed_" + var_f4123474f7922401);
  level utility::flag_set("flag_tunnels_solitary_mason_ghost_move_" + var_f4123474f7922401);
}

function function_ddbf1897ae4eadcd(str_direction, var_f4123474f7922401) {
  activity_instance = self;
  struct_targetname = "scene_tunnels_solitary_prop_zmb_" + str_direction;
  var_b60496d5b429ae0f = "flag_trig_tunnels_solitary_checkpoint_" + var_f4123474f7922401 + "_complete";
  var_c67386002804b3ab = getnoentvolumearray("trig_tunnels_solitary_" + var_f4123474f7922401, #targetname)[0];
  var_704f37bf85217934 = utility::getStructArray(struct_targetname, "targetname");

  if(var_704f37bf85217934.size > 0) {
    var_704f37bf85217934 = utility::array_random_slice(var_704f37bf85217934, randomintrange(1, 3));

    foreach(s_scene in var_704f37bf85217934) {
      s_scene thread function_a2e5fa4d8972ed38(activity_instance, var_b60496d5b429ae0f, var_c67386002804b3ab);
      waitframe();
    }
  }
}

function function_86347a5f439c5e25(var_f4123474f7922401) {
  activity_instance = self;
  struct_targetname = "scene_tunnels_solitary_floating_zmb_" + var_f4123474f7922401;
  var_b60496d5b429ae0f = "flag_trig_tunnels_solitary_checkpoint_" + var_f4123474f7922401 + "_complete";
  var_c67386002804b3ab = getnoentvolumearray("trig_tunnels_solitary_" + var_f4123474f7922401, #targetname)[0];
  var_704f37bf85217934 = utility::getStructArray(struct_targetname, "targetname");

  if(var_704f37bf85217934.size > 0) {
    foreach(s_scene in var_704f37bf85217934) {
      s_scene thread function_a2e5fa4d8972ed38(activity_instance, var_b60496d5b429ae0f, var_c67386002804b3ab);
      waitframe();
    }
  }
}

function function_a2e5fa4d8972ed38(activity_instance, var_b60496d5b429ae0f, var_c67386002804b3ab) {
  level endon(#"game_ended");
  self endon(#"hash_dd2833e68cb66f88");
  wait randomfloatrange(0.1, 0.9);

  if(level utility::flag(var_b60496d5b429ae0f)) {
    return;
  }

  level endon(var_b60496d5b429ae0f);
  thread function_2de8e0107c042c04(var_b60496d5b429ae0f, var_c67386002804b3ab);

  if(self.script_scenescriptbundle == "sat_cin_ob_gemini_zombie_floating_prop") {
    shot = utility::array_random(["looping_idle_b", "looping_idle_l", "looping_idle_r"]);
  } else {
    shot = "looping_idle";
  }

  thread scene::play(undefined, [shot]);
  thread namespace_3e6626bdf8d0fbba::function_1f3f685c332568e2("Prop 1");
}

function function_2de8e0107c042c04(var_b60496d5b429ae0f, var_c67386002804b3ab) {
  level endon(#"game_ended");
  level utility::flag_wait_any(var_b60496d5b429ae0f, "flag_tunnels_anteroom_doors_locked");

  while(!utility::flag("flag_tunnels_anteroom_doors_locked")) {
    if(!var_c67386002804b3ab namespace_3e6626bdf8d0fbba::function_73bd7925ab7e8a36(0)) {
      break;
    }

    wait 1;
  }

  scene::cleanup(1);
  self notify(#"hash_dd2833e68cb66f88");
}

function function_f4755946b0ce1fd2(str_direction) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  level utility::flag_wait("scriptables_ready");
  var_c85ce640ddf98f27 = namespace_3e6626bdf8d0fbba::get_scriptable("security_door_solitary_exit_" + str_direction);
  var_5cba3aa7cba1a93c = getnoentvolumearray("trig_tunnels_solitary_" + str_direction, #targetname);

  if(var_5cba3aa7cba1a93c.size == 0) {
    return;
  }

  trig = var_5cba3aa7cba1a93c[0];
  utility::ent_flag_wait("flag_trig_tunnels_solitary_checkpoint_begin");

  while(true) {
    players = ob_story_mission_utils::function_5d03384bb6625b2e();
    var_e318a553d1d911e0 = 0;

    if(players.size > 0) {
      foreach(player in players) {
        if(player istouching(trig)) {
          var_e318a553d1d911e0 = 1;
        }
      }
    }

    if(!var_e318a553d1d911e0) {
      break;
    }

    wait 0.5;
  }

  if(!var_c85ce640ddf98f27 scriptabledoorisclosed()) {
    var_c85ce640ddf98f27 scriptabledoorclose();
    waitframe();

    while(true) {
      if(var_c85ce640ddf98f27 scriptabledoorisclosed()) {
        break;
      }

      waitframe();
    }
  }

  waitframe();
  var_c85ce640ddf98f27 function_c418bbc62bf5558e();
  waitframe();
  var_c85ce640ddf98f27 scriptabledoorfreeze();
  level utility::flag_set("flag_tunnels_solitary_cell_cleanup_" + str_direction);
}

function function_229a5c2fb17019d9(var_f4123474f7922401) {
  level endon(#"game_ended");
  var_5cba3aa7cba1a93c = getnoentvolumearray("trig_tunnels_solitary_" + var_f4123474f7922401, #targetname);

  if(var_5cba3aa7cba1a93c.size == 0) {
    return;
  }

  trig = var_5cba3aa7cba1a93c[0];
  level utility::flag_wait("flag_trig_tunnels_prison_hilo_begin_" + var_f4123474f7922401);

  while(true) {
    players = ob_story_mission_utils::function_5d03384bb6625b2e();
    var_e318a553d1d911e0 = 0;

    if(players.size > 0) {
      foreach(player in players) {
        if(player istouching(trig)) {
          var_e318a553d1d911e0 = 1;
        }
      }
    }

    if(!var_e318a553d1d911e0) {
      break;
    }

    wait 0.5;
  }

  waitframe();
  level utility::flag_set("flag_tunnels_solitary_checkpoint_gate_" + var_f4123474f7922401 + "_close");
}

function function_31603421167db68c(str_direction) {
  level endon(#"game_ended", #"flag_tunnels_anteroom_doors_locked");
  activity_instance = self;
  level utility::flag_wait("scriptables_ready");
  door_targetname = "security_door_solitary_closet_" + str_direction;
  a_doors = namespace_3e6626bdf8d0fbba::function_d5f3a036e837913(door_targetname);

  if(a_doors.size == 0) {
    return;
  }

  a_doors = arrayrandomize(a_doors);
  a_doors[0] namespace_3e6626bdf8d0fbba::function_9dbbbdb290e452b8(1);
  var_c59934f4197aba4b = getEnt("tunnels_solitary_closet_light_" + str_direction, #targetname);
  waitframe();
  var_e8f8b381002bb5b3 = a_doors[1];
  var_704f37bf85217934 = var_e8f8b381002bb5b3 utility::get_linked_structs();

  if(var_704f37bf85217934.size > 0) {
    var_6ee9ef0e4f1ea64b = utility::array_random(var_704f37bf85217934);
    var_6ee9ef0e4f1ea64b thread scene::play();
    var_6ee9ef0e4f1ea64b thread namespace_3e6626bdf8d0fbba::function_1f3f685c332568e2();
    waitframe();
    var_258c4b5f40f2294c = utility::getStruct(var_6ee9ef0e4f1ea64b.target, "targetname");
    var_e8f8b381002bb5b3 namespace_3e6626bdf8d0fbba::function_c961de572d334f4a("away", 1, var_258c4b5f40f2294c.origin);
    function_ed7bcdbb61a7a166(str_direction);
    var_e8f8b381002bb5b3 function_7b2546fb062f24e1(var_c59934f4197aba4b);
    wait 1;
    var_6ee9ef0e4f1ea64b thread namespace_3e6626bdf8d0fbba::function_d4c8d9645e7b9d92("flag_trig_tunnels_solitary_" + str_direction + "_midpoint");
  }
}

function function_ed7bcdbb61a7a166(str_direction) {
  level endon(#"game_ended", "flag_trig_tunnels_solitary_" + str_direction + "_midpoint");
  trig = getnoentvolumearray("trig_tunnels_solitary_" + str_direction + "_no_sprint", #targetname)[0];

  if(isDefined(trig)) {
    trig waittill(#"trigger", player);

    while(true) {
      if(utility::flag("flag_trig_tunnels_solitary_" + str_direction + "_midpoint")) {
        break;
      }

      if(isDefined(player) && player istouching(trig) && player issprinting()) {
        break;
      }

      waitframe();
    }

    return;
  }

  level utility::flag_wait("flag_trig_tunnels_solitary_" + str_direction + "_midpoint");
}

function function_7b2546fb062f24e1(var_c59934f4197aba4b) {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");

  if(!self scriptabledoorisclosed()) {
    self scriptabledoorclose();
    waitframe();

    while(true) {
      if(self scriptabledoorisclosed()) {
        break;
      }

      waitframe();
    }
  }

  players = getplayersinradius(self.origin, 800);

  if(players.size > 0) {
    foreach(player in players) {
      player thread namespace_3e6626bdf8d0fbba::function_9623f1811bc192b4();
    }
  } else {
    earthquake(0.2, 0.2, self.origin, 800);
    playrumbleonposition("damage_light", self.origin);
  }

  waitframe();
  self function_c418bbc62bf5558e();

  if(isDefined(var_c59934f4197aba4b)) {
    var_c59934f4197aba4b setlightintensity(0);
  }
}

function function_1508020ffff15f63(var_f4123474f7922401) {
  var_ced4d2c8d78c9b9b = namespace_111eb8cee3707891::function_47e86714392d46b4("s_tunnels_solitary_checkpoint_adz_" + var_f4123474f7922401);
  var_ced4d2c8d78c9b9b thread namespace_111eb8cee3707891::function_f0f0de6800121e38("flag_tunnels_prison_complete", var_ced4d2c8d78c9b9b.var_e57a27720b8d6564);
}

function function_5934fb64e7bae25d(var_f4123474f7922401) {
  activity_instance = self;
  s_scene = utility::getStruct("s_scene_tunnels_solitary_checkpoint_zombie_" + var_f4123474f7922401, "targetname");
  s_scene.var_15b54d3283f6b232 = "flag_tunnels_solitary_zombie_killed_" + var_f4123474f7922401;
  s_scene thread namespace_3e6626bdf8d0fbba::function_b2756775cf47c934(activity_instance, "flag_tunnels_solitary_checkpoint_" + var_f4123474f7922401 + "_complete");
}

function function_751eaec22dd52a0f(var_f4123474f7922401) {
  activity_instance = self;
  s_scene = utility::getStruct("s_scene_tunnels_solitary_checkpoint_zombie_alt_" + var_f4123474f7922401, "targetname");
  s_scene.var_15b54d3283f6b232 = "flag_tunnels_solitary_zombie_killed_" + var_f4123474f7922401;
  s_scene scene::add_spawn_function(&function_d9468e538e3fa257, "_object_all_");
  s_scene thread namespace_3e6626bdf8d0fbba::function_dc1fe98b2ae81f42(activity_instance, "flag_tunnels_solitary_checkpoint_" + var_f4123474f7922401 + "_complete", "flag_tunnels_solitary_checkpoint_" + var_f4123474f7922401 + "_inmates_alerted", "flag_tunnels_solitary_checkpoint_" + var_f4123474f7922401 + "_inmates_dead");
  activity_instance thread function_f593640d02c716c6(s_scene);
}

function function_d9468e538e3fa257() {
  self endon(#"death");

  if(!isalive(self) || !isai(self)) {
    return;
  }

  if(self.sceneobjectdata.sceneobject.variant_object.name == "Actor 3") {
    self.skipbloodpool = 1;
  }

  level utility::flag_wait("flag_tunnels_prison_cellblock_a_begin");
}

function function_b315fb5e480c87b3(str_direction, var_9c1a5bf92e81ce5b, var_d7a9cd292af293ce, var_6761390ea63cd7c0, var_b60496d5b429ae0f) {
  activity_instance = self;
  var_5fa90f1a51250bbf = utility::getStructArray(var_9c1a5bf92e81ce5b, "script_noteworthy");

  if(var_5fa90f1a51250bbf.size == 0) {
    return;
  }

  var_5fa90f1a51250bbf = arrayrandomize(var_5fa90f1a51250bbf);

  if(getdvarint(@ "hash_72d2792673f49b64", 0) == 1 || !isDefined(var_6761390ea63cd7c0)) {
    var_6761390ea63cd7c0 = var_5fa90f1a51250bbf.size;
  } else {
    var_6761390ea63cd7c0 = maxint(var_5fa90f1a51250bbf.size, var_6761390ea63cd7c0);
  }

  var_25973b759fe8ba45 = [];
  var_d613767111ff6f28 = [];

  for(i = 0; i < var_5fa90f1a51250bbf.size; i++) {
    struct = var_5fa90f1a51250bbf[i];

    if(isDefined(struct.script_linkto) && var_6761390ea63cd7c0 > 0) {
      if(getdvarint(@ "hash_72d2792673f49b64", 0) == 1) {
        var_704f37bf85217934 = struct utility::get_linked_structs();

        for(j = 0; j < var_704f37bf85217934.size; j++) {
          s_scene = var_704f37bf85217934[j];
          var_d613767111ff6f28[var_d613767111ff6f28.size] = s_scene;

          switch (s_scene.script_scenescriptbundle) {
            case #"hash_f0025066efacaf32":
              s_scene scene::add_spawn_function(&function_f35fc1442ae2a06e, "_object_all_");
              s_scene thread namespace_3e6626bdf8d0fbba::function_cdd368c95024c04f(activity_instance, "flag_tunnels_solitary_zmb_attack_" + str_direction, "flag_tunnels_solitary_zmb_attack_" + str_direction, undefined, var_b60496d5b429ae0f, randomfloatrange(0.5, 1.5), i * randomfloatrange(0.5, 1.5));
              break;
            case #"hash_92ffeaad2bba0bf8":
            case #"hash_a83f766dcc79c9bb":
            case #"hash_e7d99fba56c9fa3a":
              s_scene thread namespace_3e6626bdf8d0fbba::function_cdd368c95024c04f(activity_instance, undefined, undefined, undefined, var_b60496d5b429ae0f, randomfloatrange(0.5, 1.5));
              break;
            case #"hash_4a0e0b29fcf166d6":
              s_scene thread namespace_3e6626bdf8d0fbba::function_b2756775cf47c934(activity_instance, undefined, undefined, undefined, var_b60496d5b429ae0f, randomfloatrange(0.5, 1.5));
              break;
            case #"hash_cfe3cfa8e6a1626a":
              s_scene thread namespace_3e6626bdf8d0fbba::function_cb83c9da238555e9(activity_instance, undefined, undefined, undefined, var_b60496d5b429ae0f, randomfloatrange(0.5, 1.5));
              break;
            case #"hash_9476279e94ab8baf":
              s_scene thread namespace_3e6626bdf8d0fbba::function_4848ed56c271729e(activity_instance, undefined, undefined, undefined, var_b60496d5b429ae0f, randomfloatrange(0.5, 1.5));
              break;
            case #"hash_a5d60201596c9592":
              s_scene thread namespace_3e6626bdf8d0fbba::function_f7cc57005c8a6db9(activity_instance, undefined, undefined, undefined, var_b60496d5b429ae0f, randomfloatrange(0.5, 1.5));
              break;
            default:
              break;
          }

          waitframe();
        }
      } else {
        s_scene = struct function_6e060983f1c39a57(var_25973b759fe8ba45);

        if(isDefined(s_scene)) {
          var_d613767111ff6f28[var_d613767111ff6f28.size] = s_scene;

          switch (s_scene.script_scenescriptbundle) {
            case #"hash_f0025066efacaf32":
              s_scene scene::add_spawn_function(&function_f35fc1442ae2a06e, "_object_all_");
              s_scene thread namespace_3e6626bdf8d0fbba::function_cdd368c95024c04f(activity_instance, "flag_tunnels_solitary_zmb_attack_" + str_direction, "flag_tunnels_solitary_zmb_attack_" + str_direction, undefined, var_b60496d5b429ae0f, randomfloatrange(0.5, 1.5), i * randomfloatrange(0.5, 1.5));
              break;
            case #"hash_92ffeaad2bba0bf8":
            case #"hash_a83f766dcc79c9bb":
            case #"hash_e7d99fba56c9fa3a":
              s_scene thread namespace_3e6626bdf8d0fbba::function_cdd368c95024c04f(activity_instance, undefined, undefined, undefined, var_b60496d5b429ae0f, randomfloatrange(0.5, 1.5));
              break;
            case #"hash_4a0e0b29fcf166d6":
              s_scene thread namespace_3e6626bdf8d0fbba::function_b2756775cf47c934(activity_instance, undefined, undefined, undefined, var_b60496d5b429ae0f, randomfloatrange(0.5, 1.5));
              break;
            case #"hash_cfe3cfa8e6a1626a":
              s_scene thread namespace_3e6626bdf8d0fbba::function_cb83c9da238555e9(activity_instance, undefined, undefined, undefined, var_b60496d5b429ae0f, randomfloatrange(0.5, 1.5));
              break;
            case #"hash_9476279e94ab8baf":
              s_scene thread namespace_3e6626bdf8d0fbba::function_4848ed56c271729e(activity_instance, undefined, undefined, undefined, var_b60496d5b429ae0f, randomfloatrange(0.5, 1.5));
              break;
            case #"hash_a5d60201596c9592":
              s_scene thread namespace_3e6626bdf8d0fbba::function_f7cc57005c8a6db9(activity_instance, undefined, undefined, undefined, var_b60496d5b429ae0f, randomfloatrange(0.5, 1.5));
              break;
            default:
              break;
          }

          var_6761390ea63cd7c0--;

          if(s_scene.script_noteworthy != "scene_zombie_no_action") {
            var_25973b759fe8ba45[var_25973b759fe8ba45.size] = s_scene.script_scenescriptbundle;
          }
        }
      }
    }

    waitframe();
  }

  foreach(s_scene in var_d613767111ff6f28) {
    activity_instance thread function_f593640d02c716c6(s_scene);
    waitframe();
  }
}

function function_f593640d02c716c6(s_scene) {
  level endon(#"game_ended");
  level utility::flag_wait("flag_tunnels_prison_cellblock_a_begin");

  if(level.is_squad_size_small && level.players.size == 1) {
    s_scene notify(#"hash_aa02ab980add9ec4");
    return;
  }

  fov = cos(45);

  while(!utility::flag("flag_tunnels_anteroom_doors_locked")) {
    a_players = getplayersinradius(s_scene.origin, 2048);

    if(a_players.size == 0) {
      var_c2216b35269f71e = namespace_3e6626bdf8d0fbba::within_fov_of_players(s_scene.origin, fov);

      if(!var_c2216b35269f71e) {
        break;
      }
    }

    wait 1;
  }

  s_scene notify(#"hash_aa02ab980add9ec4");
}

function function_b8cfc052185(str_direction, door_targetname, var_d7a9cd292af293ce = 1, var_6761390ea63cd7c0, var_d8baec258df27736 = 1) {
  a_doors = namespace_3e6626bdf8d0fbba::function_d5f3a036e837913(door_targetname);

  if(a_doors.size == 0) {
    return;
  }

  if(var_d7a9cd292af293ce) {
    a_doors = arraysort(a_doors, undefined, &function_5440bf71cab0e564);
    var_51d4122d3a68e3a0 = a_doors[0];
    a_doors = arrayremove(a_doors, a_doors[0]);
    a_doors = arrayrandomize(a_doors);
    a_doors = arraycombine([var_51d4122d3a68e3a0], a_doors);
  } else {
    a_doors = arrayrandomize(a_doors);
  }

  for(i = 0; i < a_doors.size; i++) {
    door = a_doors[i];

    if(var_d7a9cd292af293ce && i == 0) {
      door function_24eab5a6e061f8e0();
    } else if(utility::cointoss() && var_d8baec258df27736 > 0) {
      door thread function_e2d7031d14914a7b(1);
      var_d8baec258df27736--;
    } else {
      n_rand = randomfloat(100);

      if(n_rand > 75) {
        door function_24eab5a6e061f8e0();

        if(utility::cointoss() && var_d8baec258df27736 > 0) {
          door thread function_e2d7031d14914a7b(0);
          var_d8baec258df27736--;
        }
      } else if(n_rand > 25) {
        door thread function_8b37e077253a27a3();
      }
    }

    waitframe();
  }
}

function function_f35fc1442ae2a06e() {
  self endon(#"death");

  if(!isalive(self) || !isai(self)) {
    return;
  }

  utility::ent_flag_wait("zombie_scene_action");
  thread namespace_3e6626bdf8d0fbba::function_ed27c47ead3f108a(2);
}

function function_6e060983f1c39a57(var_25973b759fe8ba45) {
  var_704f37bf85217934 = utility::get_linked_structs();
  s_scene = undefined;

  if(var_704f37bf85217934.size > 0) {
    var_704f37bf85217934 = arraysort(var_704f37bf85217934, undefined, &function_d2a12aa3eb24a30e);

    for(i = 0; i < var_704f37bf85217934.size; i++) {
      s_scene = var_704f37bf85217934[i];

      if(isDefined(s_scene.script_scenescriptbundle)) {
        if(var_25973b759fe8ba45.size < randomintrange(4, 6)) {
          return s_scene;
        }

        if(s_scene.script_noteworthy == "scene_zombie_no_action") {
          return s_scene;
        }
      }
    }
  }
}

function private function_d2a12aa3eb24a30e(a, b) {
  if(!isDefined(b.script_priority)) {
    return true;
  } else if(!isDefined(a.script_priority)) {
    return false;
  }

  return a.script_priority >= b.script_priority;
}

function function_e2d7031d14914a7b(var_ae740a76f0c8ef99 = 1) {
  while(true) {
    n_radius = randomfloatrange(192, 384);
    var_147f36b70a2f8293 = getplayersinradius(self.origin, n_radius);

    if(var_147f36b70a2f8293.size > 0) {
      break;
    }

    wait 1;
  }

  if(var_ae740a76f0c8ef99) {
    function_24eab5a6e061f8e0();
    return;
  }

  thread function_8b37e077253a27a3();
}

function function_5440bf71cab0e564(a, b) {
  if(a.script_noteworthy == "door_tunnels_solitary_cell_player") {
    return true;
  }

  if(isDefined(b.script_noteworthy) && b.script_noteworthy != "door_tunnels_solitary_cell_player") {
    return false;
  }

  return false;
}

function function_c1cefe5fcc723fc9() {}

function function_1cb7a30a0173035c() {
  self endon(#"death_or_disconnect");
  player::_freezecontrols(1);
  player::_freezelookcontrols(1);
  level utility::flag_wait_or_timeout("story_mission_party_check_complete", 15);
  wait 0.1;

  if(self getclientomnvar("ui_world_fade") > 0) {
    game_utility::fadetoblackforplayerkeepui(self, 0, 1.5);
  }

  if(self getclientomnvar("ui_total_fade") > 0) {
    game_utility::fadetoblackforplayer(self, 0, 1.5);
  }

  player::_freezecontrols(0);
  player::_freezelookcontrols(0);
}

function function_d554ed4594635b57() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  level endon(#"flag_tunnels_prison_complete");
  thread namespace_3e6626bdf8d0fbba::function_b89408bec75f5c14("flag_tunnels_prison_complete", 1, 3, 1, "low", 0.6);
  val::set("solitary_intro", "sprint", 0);
  waitframe();
  thread function_499f80b02ecb0122();
  thread function_7d5f73d34c82d683();
  utility::ent_flag_wait_or_timeout("flag_trig_tunnels_solitary_begin", 10);
  self notify(#"hash_a74b20c9dd43e5dc");

  if(!utility::ent_flag("flag_trig_tunnels_solitary_begin")) {
    namespace_3e6626bdf8d0fbba::function_e81a960fc2c1cfe0(2);
  }

  utility::ent_flag_wait("flag_trig_tunnels_solitary_begin");
  namespace_3e6626bdf8d0fbba::function_e81a960fc2c1cfe0(1.5);
  self notify(#"hash_ede4fd47b51b964");
  thread namespace_3e6626bdf8d0fbba::function_3d53a678a99e1268(0.75, 3);
  val::set("solitary_intro", "sprint", 1);
  utility::ent_flag_wait("flag_trig_tunnels_solitary_midpoint");
  namespace_3e6626bdf8d0fbba::function_e81a960fc2c1cfe0(1);
  self notify(#"hash_ede4fd47b51b964");
  thread namespace_3e6626bdf8d0fbba::function_3d53a678a99e1268(0.85, 3);
  utility::ent_flag_wait("flag_trig_tunnels_solitary_checkpoint_begin");
  thread namespace_3e6626bdf8d0fbba::function_16357e04a0cbe73d();
}

function function_499f80b02ecb0122() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  utility::ent_flag_wait_any("flag_trig_tunnels_solitary_grn_spawn", "flag_trig_tunnels_solitary_yel_spawn");
  var_550963bbb003c756 = (0, 0, 0);

  if(getdvarint(@ "hash_ccecb2781660d0fc") == 1) {
    if(utility::ent_flag("flag_trig_tunnels_solitary_grn_spawn")) {
      var_550963bbb003c756 = (0, 0, -4);
    } else if(utility::ent_flag("flag_trig_tunnels_solitary_yel_spawn")) {
      var_550963bbb003c756 = (0, 0, 4);
    }
  } else if(utility::ent_flag("flag_trig_tunnels_solitary_grn_spawn")) {
    var_550963bbb003c756 = (0, 0, -8);
  } else if(utility::ent_flag("flag_trig_tunnels_solitary_yel_spawn")) {
    var_550963bbb003c756 = (0, 0, 8);
  }

  self.var_550963bbb003c756 = var_550963bbb003c756;
}

function function_7d5f73d34c82d683() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("medium", 6, undefined, [self]);
  player_utility::function_99d180c3f0ca93b8(self, "player_soundveil_shake_reduced_mp", 2);
  var_1d38d06d1b0dc98 = 5;
  emp_debuff::play_emp_scramble(var_1d38d06d1b0dc98);
  earthquake(0.2, 3, self.origin, 512);
  namespace_3e6626bdf8d0fbba::function_1cdd28af12b71f9c(-15, 0);
  utility::ent_flag_wait_or_timeout("flag_trig_tunnels_solitary_begin", 3);

  if(utility::ent_flag("flag_trig_tunnels_solitary_begin")) {
    wait 1;
  }

  player_utility::function_c14762bb6e0b4edb(self);
  emp_debuff::stop_emp_scramble(var_1d38d06d1b0dc98);
  waitframe();
  var_1d38d06d1b0dc98 = 3;
  emp_debuff::play_emp_scramble(var_1d38d06d1b0dc98);
  earthquake(0.1, 2, self.origin, 512);
  namespace_3e6626bdf8d0fbba::function_5b4fdb83fe3bc736(6);
  utility::ent_flag_wait_or_timeout("flag_trig_tunnels_solitary_begin", 3);

  if(utility::ent_flag("flag_trig_tunnels_solitary_begin")) {
    wait 1;
  }

  emp_debuff::stop_emp_scramble(var_1d38d06d1b0dc98);
  waitframe();
  var_1d38d06d1b0dc98 = 1;
  emp_debuff::play_emp_scramble(var_1d38d06d1b0dc98);
  utility::ent_flag_wait_or_timeout("flag_trig_tunnels_solitary_begin", 3);
  player_utility::function_c14762bb6e0b4edb(self);
  emp_debuff::stop_emp_scramble(var_1d38d06d1b0dc98);
  waitframe();
  emp_debuff::clear_emp_scramble();
}

function function_699a1289ad7f47c5() {}

function function_6e5ecebc0a0d79cc() {
  level utility::flag_wait("scriptables_ready");
  utility::function_7c10ea82c1e305b8("prison_door", "open");
}

function function_b10e0217b85171f0(b_immediate = 0) {
  level utility::flag_wait("scriptables_ready");

  if(!b_immediate && !utility::function_9f2c41c1dcc8c94("prison_door", "closed")) {
    utility::function_9f2c41c1dcc8c94("prison_door", "closing");
    return;
  }

  utility::function_7c10ea82c1e305b8("prison_door", "closed");
}

function function_8b37e077253a27a3(b_freeze = 1) {
  level utility::flag_wait("scriptables_ready");

  if(!utility::function_9f2c41c1dcc8c94("prison_door", "closed")) {
    function_b10e0217b85171f0();
    waitframe();

    while(!utility::function_9f2c41c1dcc8c94("prison_door", "closed")) {
      waitframe();
    }
  }

  utility::function_7c10ea82c1e305b8("prison_door", "locked");

  if(b_freeze) {
    waitframe();
    utility::function_7c10ea82c1e305b8("prison_door", "frozen");
  }
}

function function_9e7714da2096e388() {
  level utility::flag_wait("scriptables_ready");
  utility::function_7c10ea82c1e305b8("prison_door", "unlocked");
}

function function_24eab5a6e061f8e0() {
  level utility::flag_wait("scriptables_ready");
  utility::function_7c10ea82c1e305b8("prison_door", "ajar");
}