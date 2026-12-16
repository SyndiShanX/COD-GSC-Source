/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3d4b3584d0660f20.gsc
**********************************************/

#using scripts\mp\interaction.gsc;
#using script_2ac9beb1e2a3768f;
#using scripts\mp\agents\agent_utils.gsc;
#using script_5ee6e4822826d120;
#using script_61b40095fd0502f0;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using script_6cb474d53fa1382c;
#using script_b6e1b91bd537d5b;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\puzzles\connection_puzzle;
#using scripts\common\scene;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_leo\mp_sat_ob_leo_audio;
#using scripts\mp\mp_agent;
#using scripts\mp\objidpoolmanager;

#namespace namespace_4fae4dbdcfe7db94;

function player_setup(params) {
  ob_gametype_story_mission::function_bdbb24f577154fa7("sat_wingsuit_aries_ob", 1);
}

function function_3fb4857442cb6c8(trigger_targetname, position, var_4cc0d6c492112ce5, var_66983e9b7f1e4f98) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  trigger = getEnt(trigger_targetname, #targetname);

  if(!isDefined(trigger)) {
    return;
  }

  function_4408fb951c105cb4(trigger.targetname, var_4cc0d6c492112ce5, var_66983e9b7f1e4f98);
  objidpoolmanager::update_objective_position(self.var_8029d4363972e15, position);
}

function unlock_door(var_9f7b718265f3faf9) {
  trigger = getEnt(var_9f7b718265f3faf9, "script_noteworthy");

  if(isDefined(trigger)) {
    trigger scriptable_door_utility::simple_unlock_door();
  }
}

function lock_door(var_9f7b718265f3faf9) {
  trigger = getEnt(var_9f7b718265f3faf9, "script_noteworthy");

  if(isDefined(trigger)) {
    trigger scriptable_door_utility::function_ebbc2714ba8e6bd9("closing");
    trigger scriptable_door_utility::function_9e6f32944120e733();
    trigger utility::delaythread(0.25, &scriptable_door_utility::function_9e6f32944120e733);
  }
}

function close_door(var_9f7b718265f3faf9) {
  trigger = getEnt(var_9f7b718265f3faf9, "script_noteworthy");

  if(isDefined(trigger)) {
    trigger scriptable_door_utility::function_ebbc2714ba8e6bd9("closing");
  }
}

function open_door(var_9f7b718265f3faf9) {
  trigger = getEnt(var_9f7b718265f3faf9, "script_noteworthy");

  if(isDefined(trigger)) {
    trigger scriptable_door_utility::function_ebbc2714ba8e6bd9("opening");
  }
}

function function_4b32b6185197e615(var_9f7b718265f3faf9, delay) {
  trigger = getEnt(var_9f7b718265f3faf9, "script_noteworthy");

  if(isDefined(trigger)) {
    structs = utility::getStructArray(trigger.target, "targetname");

    foreach(struct in structs) {
      if(struct.script_noteworthy == "console_unlock") {
        prompt = gameobjects::createhintobject(struct.origin, "HINT_BUTTON", undefined, &"hash_e4f9f44bb8800d9");
        prompt waittill(#"trigger");
        prompt delete();

        if(isDefined(delay)) {
          thread function_780930a59145787e(trigger, delay);
          continue;
        }

        trigger scriptable_door_utility::simple_unlock_door();
      }
    }
  }
}

function function_723acdc6f1e26832(var_9f7b718265f3faf9, var_490060d47d9e122a) {
  function_f6fcff145d209ffa(var_490060d47d9e122a);
  trigger = getEnt(var_9f7b718265f3faf9, "script_noteworthy");

  if(isDefined(trigger)) {
    structs = utility::getStructArray(trigger.target, "targetname");

    foreach(index, struct in structs) {
      if(struct.script_noteworthy == "console_unlock") {
        struct.interact = interaction::register_interact(struct.origin, 64, &function_75188a7ccce84205, &"mp_dmz_locks/unlock_door");
        struct.interact.var_490060d47d9e122a = var_490060d47d9e122a;
        struct.interact thread ob_story_mission_utils::function_e89ed2a08ce38bbf("console_unlock_" + index, level.var_9cfbdfc2d57e1de8);
        level waittill(#"hash_e648e2ff3818cd72");
      }
    }
  }
}

function function_75188a7ccce84205(player) {
  if(player connection_puzzle::open(level.var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a)) {
    self makeunusable();
    finished = player utility::waittill_any_return("ConnectionPuzzleClosed", "ConnectionPuzzleCompleted", "death_or_disconnect");

    if(finished == "ConnectionPuzzleCompleted" || connection_puzzle::function_f0d5c9bf7a35bc2a(level.var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a)) {
      player connection_puzzle::close();
      level notify(#"hash_e648e2ff3818cd72");

      if(isDefined(self)) {
        self delete();
      }

      return;
    }

    waitframe();
    self makeusable();
  }
}

function function_f6fcff145d209ffa(var_490060d47d9e122a, var_3d410747e088bc43) {
  asset = hashcat(%"scriptedwidget:", "scripted_widget_connection_puzzle_3side_4player_sat_default");
  thread connection_puzzle::function_63faa73f96ef8b00(asset, var_490060d47d9e122a, var_490060d47d9e122a, undefined, var_3d410747e088bc43);
  level.var_9cfbdfc2d57e1de8 = asset;
  thread function_2e122204a2a9f941();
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

function function_780930a59145787e(trigger, delay) {
  wait delay;
  trigger scriptable_door_utility::simple_unlock_door();
}

function function_69a8cda9aa00992e(var_9f7b718265f3faf9) {
  trigger = getEnt(var_9f7b718265f3faf9, "script_noteworthy");

  if(isDefined(trigger)) {
    trigger scriptable_door_utility::simple_unlock_door();
    trigger scriptable_door_utility::function_ebbc2714ba8e6bd9("opening");
  }
}

function function_f20a9fe6c594f5b3(var_5310aea068a35a30) {
  if(var_5310aea068a35a30) {
    foreach(player in level.players) {
      foreach(player in level.players) {
        player val::set("cinematic", "hide", 1);
        player val::set("cinematic", "hide_viewmodel", 1);
        player val::set("cinematic", "allow_jump", 0);
        player val::set("cinematic", "allow_movement", 0);
        player val::set("cinematic", "crouch", 0);
        player val::set("cinematic", "prone", 0);
        player val::set("cinematic", "melee", 0);
        player val::set("cinematic", "offhand_primary_weapons", 0);
        player val::set("cinematic", "offhand_secondary_weapons", 0);
        player val::set("cinematic", "weapon", 0);
        player val::set("cinematic", "damage", 0);
        player val::set("cinematic", "killstreaks", 0);
        player val::set("cinematic", "ignoreme", 1);
        player val::set("cinematic", "freezecontrols", 1);
        player val::set("cinematic", "ads", 0);
        player val::set("cinematic", "weapon_switch", 0);
        player val::set("cinematic", "action_slot_weapon", 0);
        player val::set("cinematic", "armor", 0);
        player val::set("cinematic", "supers", 0);
      }
    }

    return;
  }

  foreach(player in level.players) {
    player val::reset_all("cinematic");
  }
}

function function_4408fb951c105cb4(trigger_targetname, var_4cc0d6c492112ce5, var_66983e9b7f1e4f98 = 1) {
  level endon(#"game_ended");
  var_5cba3aa7cba1a93c = getEntArray(trigger_targetname, #targetname);

  if(var_5cba3aa7cba1a93c.size == 0) {
    var_5cba3aa7cba1a93c = getnoentvolumearray(trigger_targetname, #targetname);

    if(!isDefined(var_5cba3aa7cba1a93c[0])) {
      iprintlnbold("<dev string:x24>" + trigger_targetname);

      return;
    }
  }

  var_f8178163be04ed2 = spawnStruct();
  var_f8178163be04ed2.var_66983e9b7f1e4f98 = var_66983e9b7f1e4f98;
  thread utility::array_thread(var_5cba3aa7cba1a93c, &function_6b33e6c248026b2c, var_f8178163be04ed2);
  var_f8178163be04ed2 waittill(#"hash_c6eae80684a9ed2b", player);

  if(isDefined(var_4cc0d6c492112ce5)) {
    level utility::flag_set(var_4cc0d6c492112ce5);
  }

  return player;
}

function private function_6b33e6c248026b2c(var_f8178163be04ed2) {
  while(true) {
    self waittill(#"trigger", data);

    if(var_f8178163be04ed2.var_66983e9b7f1e4f98) {
      if(isPlayer(data) && !isbot(data)) {
        break;
      }
    } else if(isPlayer(data)) {
      break;
    }

    waitframe();
  }

  var_f8178163be04ed2 notify(#"hash_c6eae80684a9ed2b", data);
}

function function_6c5b094da231fb60(var_5a2d888ab5e604d8, var_c81cc0f78b19e8dd) {
  var_9ea34d047f459f1d = [];
  var_263285fff9e45a22 = utility::getStructArray(var_5a2d888ab5e604d8);

  foreach(struct in var_263285fff9e45a22) {
    dawg = mp_agent::spawnnewagentaitype("sat_dawg_sm", struct.origin, struct.angles, "axis");
    var_9ea34d047f459f1d = arraycombineunique(var_9ea34d047f459f1d, [dawg]);
    var_345458a731640cf2 = utility::spawn_tag_origin(struct.origin, struct.angles);
    var_345458a731640cf2.team = "axis";
    waitframe();
    dawg dawg::function_870a7c5b157cdffb(var_345458a731640cf2);
    dawg.mode = var_c81cc0f78b19e8dd;
    dawg.var_128d0f326e6e2418.var_8734919236400cef = 0.25;
    dawg.var_128d0f326e6e2418.var_87117f9236199da1 = 0.5;
    dawg.var_128d0f326e6e2418.var_a7eb97550bc3e63c = 1;
    dawg.var_128d0f326e6e2418.var_a7c885550b9d76ee = 3;
    dawg.var_128d0f326e6e2418.var_908a4957f43e8a8a = 5;
  }

  return var_9ea34d047f459f1d;
}

function function_e336cddddcc844b0(struct_targetname) {
  [struct] = utility::getStructArray(struct_targetname, "targetname");

  if(isDefined(struct)) {
    foreach(player in level.players) {
      player.var_30ee31fc6dba492a = struct.origin;
      player.var_5acd906128ef37bd = struct.angles;
    }
  }
}

function function_df0396a50445e0c4(var_b441e339542b82c7, var_68b32a8bafee7061) {
  while(!utility::flag(var_68b32a8bafee7061)) {
    activateworldevent(var_b441e339542b82c7);
    wait 0.2;
    deactivateworldevent(var_b441e339542b82c7);
    wait 0.1;
    activateworldevent(var_b441e339542b82c7);
    wait 0.2;
    deactivateworldevent(var_b441e339542b82c7);
    wait 0.5;
  }
}

function function_eae6f210af41e04f(var_31a05a4408402347, period, var_68b32a8bafee7061) {
  while(!utility::flag(var_68b32a8bafee7061)) {
    level notify(var_31a05a4408402347);
    wait period;
  }
}

function function_1bab6e2d7971dbb0(alias, origin, var_31a05a4408402347, var_68b32a8bafee7061) {
  while(!utility::flag(var_68b32a8bafee7061)) {
    level waittill(var_31a05a4408402347);

    if(utility::flag(var_68b32a8bafee7061)) {
      break;
    }

    snd::play(alias, origin);
  }
}

function function_cfe31985b0b4a074() {
  if(getdvarint(@ "hash_d01f9382aa474535") == 1) {
    activateworldevent("biome_on_state");
    activateworldevent("presentation_on_state");
    return;
  }

  level utility::flag_wait("flag_presentation_puzzle_solved");
  thread namespace_ffc8435b0f244783::function_17dd2a88a8a7c3d2();
  wait 5;
  activateworldevent("biome_on_state");
  wait 5;
  activateworldevent("presentation_on_state");
}

function function_bc19dfd1e4b29cbd() {
  level utility::flag_wait("squad_play_begin");
  activateworldevent("presentation_on_state");
}

function function_5bc972408ebad07a() {
  level utility::flag_wait("squad_play_begin");
  deactivateworldevent("presentation_on_state");
  deactivateworldevent("biome_on_state");
  activateworldevent("exfil_skylights");
  activateworldevent("escape_2_off_lightstate");
  function_ad915db840c90fb3(256, 3);
  hwconfiguratoraddasset(%"hw_sat_ob_skyblend_1");
  scriptables = getentitylessscriptablearray("leo_desktop_monitor_on", #targetname);

  if(isDefined(scriptables)) {
    foreach(scriptable in scriptables) {
      if(scriptable getscriptableparthasstate("base", "escape_monitor")) {
        scriptable setscriptablepartstate("base", "escape_monitor");
      }
    }
  }
}

function function_96b32ff9e4b0fc4c() {
  level utility::flag_wait("squad_play_begin");
  deactivateworldevent("exfil_skylights");
  deactivateworldevent("cradlelights_stage1");
  deactivateworldevent("cradlelights_stage3");
  deactivateworldevent("trapped_emergency");
  hwconfiguratorremoveasset(%"hw_sat_ob_skyblend_1");
  hwconfiguratorremoveasset(%"hw_sat_ob_fogheightmapfade_1");
}

function function_81942b7272d9ec15() {
  var_c19001eff54b07f5 = getEnt("leo_burning_tree", "targetname");

  if(isDefined(var_c19001eff54b07f5)) {
    var_c19001eff54b07f5 utility::trigger_on();
  }

  var_44aa06ec7ed2800c = getEnt("nic_trip_lighting_blocker", #targetname);

  if(isDefined(var_44aa06ec7ed2800c)) {
    var_44aa06ec7ed2800c hide();
  }

  leo_wall_bink_01 = getEnt("leo_wall_bink_01", "targetname");

  if(isDefined(leo_wall_bink_01)) {
    leo_wall_bink_01 setModel("leo_02::sat_bink_sat_leo_wall_bink_01");
  }

  var_c281d451aeacbf08 = getEntArray("guild_exfil_destabilized", "targetname");

  foreach(geo in var_c281d451aeacbf08) {
    geo show();
  }

  atrium_skylight_glass = getEnt("atrium_skylight_glass", "targetname");

  if(isDefined(atrium_skylight_glass)) {
    atrium_skylight_glass delete();
  }

  utility::kill_exploder("facility_start_atrium_ambient");
}

function function_d2eaefb295692571() {
  var_c19001eff54b07f5 = getEnt("leo_burning_tree", "targetname");

  if(isDefined(var_c19001eff54b07f5)) {
    var_c19001eff54b07f5 utility::trigger_off();
  }

  var_44aa06ec7ed2800c = getEnt("nic_trip_lighting_blocker", #targetname);

  if(isDefined(var_44aa06ec7ed2800c)) {
    var_44aa06ec7ed2800c show();
  }

  var_c281d451aeacbf08 = getEntArray("guild_exfil_destabilized", "targetname");

  foreach(geo in var_c281d451aeacbf08) {
    geo hide();
  }

  utility::exploder("facility_start_atrium_ambient");
}

function function_7ef23a62d6556750() {
  if(isDefined(level.var_6e37e4867416dc04)) {
    return;
  }

  level.var_6e37e4867416dc04 = utility::getStructArray("mansion_courtyard_gate_struct", "script_noteworthy");

  if(!isDefined(level.var_6e37e4867416dc04) || isDefined(level.var_6e37e4867416dc04) && level.var_6e37e4867416dc04.size == 0) {
    return;
  }

  foreach(struct in level.var_6e37e4867416dc04) {
    var_2625efdafde82b32 = getEntArray(struct.target, #targetname);

    foreach(ent in var_2625efdafde82b32) {
      if(ent.model == "sat_door_spanish_gate_03") {
        ent.script_noteworthy = "right_gate";
        ent.animname = "right_gate";
        level.var_326edda0c9842ec2 = ent;
      }

      if(ent.model == "sat_door_spanish_gate_03b") {
        ent.script_noteworthy = "left_gate";
        ent.animname = "left_gate";
        level.var_77e9f36a18ae5ee1 = ent;
      }
    }
  }

  scene_struct = utility::getStruct("scene_nic_face_to_face", "targetname");

  if(isDefined(scene_struct)) {
    scene_struct thread scene::play([level.var_77e9f36a18ae5ee1, level.var_326edda0c9842ec2], "init");
  }
}

function function_b11f02a770404e83(var_ae740a76f0c8ef99 = 1, var_dc30140f96228c59) {
  if(!isDefined(level.var_6e37e4867416dc04)) {
    return;
  }

  if(var_ae740a76f0c8ef99) {
    if(!isDefined(level.var_4acdd47c94a8e277)) {
      if(!isDefined(var_dc30140f96228c59)) {
        var_dc30140f96228c59 = 3;
      }

      foreach(struct in level.var_6e37e4867416dc04) {
        if(issubstr(struct.targetname, "left")) {
          struct.tag_origin rotateTo((0, 90, 0), var_dc30140f96228c59);
          continue;
        }

        if(issubstr(struct.targetname, "right")) {
          struct.tag_origin rotateTo((0, -90, 0), var_dc30140f96228c59);
        }
      }

      level.var_4acdd47c94a8e277 = 1;
    }

    return;
  }

  if(isDefined(level.var_4acdd47c94a8e277)) {
    if(!isDefined(var_dc30140f96228c59)) {
      var_dc30140f96228c59 = 0.05;
    }

    foreach(struct in level.var_6e37e4867416dc04) {
      if(issubstr(struct.targetname, "left")) {
        struct.tag_origin rotateTo((0, -90, 0), var_dc30140f96228c59);
        continue;
      }

      if(issubstr(struct.targetname, "right")) {
        struct.tag_origin rotateTo((0, 90, 0), var_dc30140f96228c59);
      }
    }

    level.var_4acdd47c94a8e277 = undefined;
  }
}

function function_f98405b711a3e3d() {
  geo = getEnt("sun_shadow_stone", #script_noteworthy);

  if(isDefined(geo)) {
    level utility::flag_wait("flag_player_crests_hill");
    time = 40;
    geo show();
    geo moveTo((-549.5, -661.55, 3657.83), time);
    wait time;
    geo moveTo((16023.7, 32351, 2557.83), time);
    wait time;
    geo hide();
  }
}

function function_114cdd1a4d524d36() {
  geo = getEnt("sun_shadow_stone", #script_noteworthy);

  if(isDefined(geo)) {
    geo hide();
  }
}

function function_7e394c3ba4951646(struct_targetname, var_fc8657c239c81d15, var_4543b73abeb48410) {
  scene_struct = utility::getStruct(struct_targetname, "targetname");

  if(!isDefined(scene_struct)) {
    return;
  }

  var_35fda20e5a3e45c4 = removesubstr(var_fc8657c239c81d15, "_stop");
  var_ac4cb5f2b88da9f2 = removesubstr(var_35fda20e5a3e45c4, "flag_");
  var_1c648dcd70df6d16 = var_35fda20e5a3e45c4 + "_start_enter";
  var_f2d713dbffc81ee0 = var_35fda20e5a3e45c4 + "_start_exit";
  var_71c4c282d4772861 = var_ac4cb5f2b88da9f2 + "_start_enter_trig";
  trigger = getnoentvolumearray(var_71c4c282d4772861, #targetname)[0];

  if(isDefined(trigger)) {
    level utility::flag_wait(var_1c648dcd70df6d16);
  }

  var_93c3096cb74c8839 = var_35fda20e5a3e45c4 + "_enter_shot_complete";
  scene_struct thread function_6a840c40f5befd16("enter", var_fc8657c239c81d15, var_93c3096cb74c8839);
  waitframe();
  Menendez = scene_struct scene::get_entity("menendez");
  ents = scene_struct scene::get_entities();
  Menendez thread namespace_9ecaa3f24c4e395f::function_b14917005280c04e(var_4543b73abeb48410);
  result = utility::waittill_any_ents_return(level, var_93c3096cb74c8839, level, var_f2d713dbffc81ee0);

  if(isDefined(result)) {
    if(result == var_f2d713dbffc81ee0) {
      result = utility::waittill_any_ents_return(level, var_93c3096cb74c8839, level, var_fc8657c239c81d15);

      if(isDefined(result)) {
        if(result == var_fc8657c239c81d15) {
          scene_struct function_112d405d4c9d1f98();
          return;
        }
      }
    } else {
      scene_struct thread scene::play(ents, "idle");
    }
  } else {
    scene_struct function_112d405d4c9d1f98();
    return;
  }

  var_6e81bd4e0914dbf5 = var_ac4cb5f2b88da9f2 + "_start_exit_trig";
  trigger = getnoentvolumearray(var_6e81bd4e0914dbf5, #targetname)[0];

  if(isDefined(trigger)) {
    level utility::flag_wait(var_f2d713dbffc81ee0);
    var_93c3096cb74c8839 = var_35fda20e5a3e45c4 + "_enter_shot_complete";
    scene_struct thread function_6a840c40f5befd16("exit", var_fc8657c239c81d15, var_93c3096cb74c8839);
  }

  scene_struct scene::function_26e9262444e640fb(Menendez, "menendez_exit_start", "Types_Prop");
  scene_struct scene::function_26e9262444e640fb(Menendez, "end", "Types_Prop");
  result = utility::waittill_any_ents_return(Menendez, "menendez_exit_start", level, var_fc8657c239c81d15, level, var_93c3096cb74c8839);

  if(isDefined(result)) {
    if(result == var_fc8657c239c81d15) {
      scene_struct function_112d405d4c9d1f98();
      return;
    } else if(result == var_93c3096cb74c8839) {} else {
      Menendez waittill(#"end");
    }
  } else {
    scene_struct function_112d405d4c9d1f98();
    return;
  }

  scene_struct thread scene::cleanup(1);
  utility::array_delete(ents);
}

function function_6a840c40f5befd16(shot, var_68b32a8bafee7061, var_93c3096cb74c8839) {
  level endon(var_68b32a8bafee7061);
  scene::play(undefined, shot);
  level utility::flag_set(var_93c3096cb74c8839);
}

function function_112d405d4c9d1f98() {
  Menendez = scene::get_entity("menendez");
  ents = scene::get_entities();
  playFXOnTag(level._effect["menendez_disappear"], Menendez, "tag_origin");
  wait 0.5;
  thread scene::stop();
  thread scene::cleanup(1);
  utility::array_delete(ents);
}

function function_3b1db922e1a57bc8() {
  level endon(#"game_ended");
  level utility::flag_wait("story_mission_party_check_complete");
  var_4cdd3e0c7bc900e5 = getEntArray("leo_butterfly", #targetname);

  foreach(trigger in var_4cdd3e0c7bc900e5) {
    var_730797b3969a3049 = getscriptablearray(trigger.target, #targetname);

    foreach(Butterfly in var_730797b3969a3049) {
      Butterfly childthread function_c6d46f11df48de4c(trigger);
      Butterfly childthread function_77339c146e36bda5();
    }
  }
}

function private function_c6d46f11df48de4c(trigger) {
  self endon(#"hash_746d0dee35f4b7af");
  trigger waittill(#"damage");
  function_e6b7d2482ce8eb82();
}

function private function_77339c146e36bda5() {
  self endon(#"hash_746d0dee35f4b7af");
  self.var_d92244201002a11b = spawn("trigger_radius", self.origin, 0, 150, 150);

  while(true) {
    self.var_d92244201002a11b waittill(#"trigger", ent);

    if(isDefined(ent)) {
      break;
    }
  }

  function_e6b7d2482ce8eb82();
}

function private function_e6b7d2482ce8eb82() {
  if(!isent(self)) {
    return;
  }

  self setscriptablepartstate("butterfly", "takeoff");
  self notify(#"hash_746d0dee35f4b7af");

  if(isent(self.var_d92244201002a11b)) {
    self.var_d92244201002a11b delete();
  }

  self delete();
}

function function_46c7dd890b4e2bbb() {
  var_5b2d1689db4a52b9 = getEnt("mansion_courtyard_exterior", "script_noteworthy");
  var_da147a3b09114bc3 = getEnt("mansion_courtyard_interior", "script_noteworthy");
  structs = [{
    #angles: (0, 330, 0), #origin: (-3945, 5088, -470)
  }, {
    #angles: (0, 330, 0), #origin: (-3835, 5161, -470)
  }];
  level thread ob_story_mission_utils::function_b0bc4cf3be6ad752("trig_fail_falls", undefined, {
    #structs: structs, #fails: 2
  });

  if(isDefined(var_da147a3b09114bc3)) {
    var_da147a3b09114bc3 notify(#"hash_24928a6c9cd6611f");
    var_da147a3b09114bc3 delete();
  }

  if(isDefined(var_5b2d1689db4a52b9)) {
    var_5b2d1689db4a52b9 notify(#"hash_24928a6c9cd6611f");
    var_5b2d1689db4a52b9 delete();
  }
}

function function_f623e63eb7c1489d() {
  namespace_e9f211e55bd34cf6::function_7e4765db24e0ee73("on", "presentation_ff", #targetname);
  namespace_e9f211e55bd34cf6::function_7e4765db24e0ee73("off", "labs_security_ff", #targetname);
  namespace_e9f211e55bd34cf6::function_7e4765db24e0ee73("on", "quantum_computer_ff", #targetname);
  namespace_e9f211e55bd34cf6::function_7e4765db24e0ee73("off", "quantum_security_ff", #targetname);
}

function function_2194005ccd8c127c(var_de1b40e960fbeba0, key = #targetname, var_6d5a5fa8bcc535ea = 0) {
  var_bc6fa27befd14d8f = getEntArray(var_de1b40e960fbeba0, key);

  foreach(FF in var_bc6fa27befd14d8f) {
    FF namespace_e9f211e55bd34cf6::function_d2deadcab5418b58(undefined, var_6d5a5fa8bcc535ea);
  }
}

function function_738bc80c3f55c970(var_de1b40e960fbeba0, key = #targetname) {
  var_bc6fa27befd14d8f = getEntArray(var_de1b40e960fbeba0, key);

  foreach(FF in var_bc6fa27befd14d8f) {
    FF namespace_e9f211e55bd34cf6::function_cbc719669d04d96();
  }
}

function function_964f0734bd246983() {
  self.var_2fc3a5fb762afb6e = 1;
  level notify(#"hash_323ddea58a826636", undefined, [self]);
  self.ignoreall = 1;
  self.team = "team_hundred_ninety";
  self.var_24954f14e27b448d = 0;
  self.battlechatter.npcid = "1";
  var_bf1316595b384341 = self.health;
  self.health = 10;
  utility::ent_flag_wait("scene_active");
  utility::function_adae3a467e19ce3("scene_active");
  self.var_2fc3a5fb762afb6e = 0;
  level notify(#"hash_323ddea58a826636", undefined, [self]);
  self.ignoreall = 0;
  self.health = var_bf1316595b384341;
  self.var_24954f14e27b448d = 1;
  level waittill(#"hash_a39526b9e424524b");
  iprintln("CLEAN UP SCIENTISTS");
  wait 3;

  if(isDefined(self)) {
    self.nocorpse = 1;
    self.var_a13bed1ac47e1b2c = 1;
    self.dropweapon = 0;

    if(self.magic_bullet_shield) {
      ai::stop_magic_bullet_shield();
    }

    agent_utils::despawnagent();
  }
}

function function_ffe2fe0ce9e850f3() {
  self waittill(#"damage");
  iprintln("KILL SCIENTIST");

  if(isDefined(self)) {
    scene_struct = utility::getStruct(self.sceneobjectdata.sceneroot.targetname, "targetname");
    scene_ents = scene_struct scene::get_entities();

    foreach(ent in scene_ents) {
      ent notify(#"damage");
    }

    self.var_a13bed1ac47e1b2c = 1;
    self.dropweapon = 0;

    if(self.magic_bullet_shield) {
      ai::stop_magic_bullet_shield();
    }

    self kill();
  }
}

function function_2463b23bc69b1a0a(enemies, killcount, flag) {
  waittill_dead_or_dying(enemies, killcount);
  utility::flag_set(flag);
}

function function_ac9de8895f3e4a23(guys, vol) {
  guys = utility::array_removedead_or_dying(guys);
  goalvolume = getEnt(vol, "targetname");

  foreach(guy in guys) {
    if(isalive(guy)) {
      guy thread function_c04c50d8c93df4d3(goalvolume, 1.2, 2.7);
    }
  }
}

function function_c04c50d8c93df4d3(goalvolume, delay_min, delay_max) {
  if(isDefined(delay_min) && isDefined(delay_max)) {
    self endon(#"death");
    wait randomfloatrange(delay_min, delay_max);
  }

  if(isalive(self)) {
    self.forcegoal = 0;
    self.fixednode = 0;
    self cleargoalentity();
    self cleargoalvolume();
    self setgoalvolumeauto(goalvolume);
  }
}

function waittill_dead_or_dying(guys, num) {
  newarray = [];

  foreach(member in guys) {
    if(isalive(member) && !member.ignoreforfixednodesafecheck) {
      newarray[newarray.size] = member;
    }
  }

  guys = newarray;
  ent = spawnStruct();
  ent.count = guys.size;

  if(num < ent.count) {
    ent.count = num;
  }

  utility::array_thread(guys, &waittill_dead_or_dying_thread, ent);

  while(ent.count > 0) {
    ent waittill(#"waittill_dead_guy_dead_or_dying");
  }
}

function waittill_dead_or_dying_thread(ent) {
  utility::waittill_any("death", "long_death", "death_engaged");
  ent.count--;
  ent notify(#"waittill_dead_guy_dead_or_dying");
}

function function_3c8a17513e90ef86() {
  level callback::add(#"player_damaged", &onplayerdamaged);
}

function onplayerdamaged(params) {
  attacker = params.eattacker;

  if(isDefined(attacker.model) && issubstr(attacker.model, "machete")) {
    thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", 3, undefined, self, undefined, undefined, 1);
  }
}