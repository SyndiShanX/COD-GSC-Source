/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_c445446891e2e86.gsc
*********************************************/

#using script_1369f66fa8958a74;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_2b130da9c9a8b980;
#using script_33603468db56cdce;
#using script_3d4b3584d0660f20;
#using script_60cd1c57e94be8d7;
#using script_636bd827a012af12;
#using script_6cb474d53fa1382c;
#using script_b6e1b91bd537d5b;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\hints;
#using scripts\common\puzzles\connection_puzzle;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_leo\mp_sat_ob_leo_audio;
#using scripts\mp\objidpoolmanager;

#namespace namespace_5f9a6cbc0f6e9aac;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_93f6a4b0f6618ff9", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LEO_FACILITY_MACGUFFIN";
  activity_common::registeractivitytype("OB_LEO_FACILITY_MACGUFFIN", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_MACGUFFIN", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_MACGUFFIN", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_MACGUFFIN", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_LEO_FACILITY_MACGUFFIN");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_e3560a4c23145c77();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  activity_instance thread function_4d0a997efef53c40();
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

function function_e3560a4c23145c77() {
  thread namespace_4fae4dbdcfe7db94::function_96b32ff9e4b0fc4c();
  thread namespace_4fae4dbdcfe7db94::function_d2eaefb295692571();
  thread namespace_fc92da645acfbbdc::function_1b86168fadcfb49d();
  namespace_4fae4dbdcfe7db94::unlock_door("central_to_lower_atrium_door");
  namespace_4fae4dbdcfe7db94::unlock_door("central_to_junction_door");
  namespace_4fae4dbdcfe7db94::unlock_door("junction_to_central_door");
  namespace_4fae4dbdcfe7db94::function_2194005ccd8c127c("presentation_ff", "targetname", 1);
  namespace_4fae4dbdcfe7db94::function_738bc80c3f55c970("quantum_security_ff");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "facility_macguffin_door_interact", undefined, "", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
  thread namespace_ffc8435b0f244783::function_bc40e6924ff15f17();
  thread namespace_ffc8435b0f244783::function_e0e6a157fbbbfcea();
  namespace_42f25eb087152c68::function_21c11446d5839b48();
}

function function_4d0a997efef53c40() {
  a_spawn_points = utility::getStructArray("facility_macguffin_teleport");
  ob_story_mission_utils::function_951c981f223e8243(a_spawn_points);
  function_f6fcff145d209ffa();
  level thread function_9bc4dd40e9e4f95d();
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_facility_macguffin_weapon", "facility_to_jungle_complete", 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_facility_macguffin_equipment", "facility_to_jungle_complete", 1);
  level.var_b7d4bcabaacc1f47 = 2;
  level thread namespace_9ecaa3f24c4e395f::function_78d45029af357e6a();
  thread function_54bfc2a8ae41089();
  thread function_b4441871ab6a51a1();

  foreach(player in level.players) {
    player thread jailbreak_hint();
  }

  level utility::flag_wait("button_puzzle_complete");
  thread namespace_ffc8435b0f244783::function_52eae48a78348120();
  level utility::flag_set("facility_macguffin_complete");
  ob_story_mission_utils::function_951c981f223e8243(undefined);
  activity_instance_common::endactivity(self, 1);
}

function function_9bc4dd40e9e4f95d() {
  var_41d3d405fb309263 = getEnt("trig_jailbreak_tutorial", "targetname");

  if(ob::nightmare()) {
    return;
  }

  var_816926b4b2d4b31d = [];

  while(true) {
    var_41d3d405fb309263 waittill(#"trigger", var_b075bf5fecbc413);

    if(var_816926b4b2d4b31d[var_b075bf5fecbc413 getentitynumber()] || isautopilot(var_b075bf5fecbc413)) {
      continue;
    }

    var_816926b4b2d4b31d[var_b075bf5fecbc413 getentitynumber()] = 1;
    var_b075bf5fecbc413 utility::callsharedfunc(#"hint", #"add_wait", "jailbreak_hint", undefined, undefined, "hint_close_anim_complete", undefined, undefined, 0, ["HintDisplay", "DialogueSpeaker", "JailBreak"]);
  }
}

function function_54bfc2a8ae41089() {
  level.var_ff3c071aa8fa81d6 = self;
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_49801ae1739ded3c");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "quantum_hatch_struct", undefined, "", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
  interact_struct = utility::getStruct("quantum_hatch_struct", "script_noteworthy");
  interact = interaction::register_interact(interact_struct.origin, 64, &function_8025f9b7dcc10133, &"sat_ob_story_missions/leo_interact_take", undefined, undefined, undefined, "HINT_BUTTON");
  interact.activity_instance = self;
  level utility::flag_wait("facility_macguffin_core_tried");
  ob_story_mission_utils::function_356faab252b1720a(self.var_8029d4363972e15);
  level.var_10d75011e48c8e9a = 0;
  self.var_1019f53cb44ccf2d = utility::getStructArray("facility_macguffin_console_interact", "script_noteworthy");
  flag_array = [];
  count = 0;

  foreach(struct in self.var_1019f53cb44ccf2d) {
    struct.var_8029d4363972e15 = namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_storymissionmain", 0, 1);
    objidpoolmanager::update_objective_position(struct.var_8029d4363972e15, struct.origin + (0, 0, 16));
    struct thread function_a35e3aa3a4870fc0();
    struct.flag = "flag_" + struct.script_noteworthy + count;
    flag_array[flag_array.size] = struct.flag;
    struct.interact = interaction::register_interact(struct.origin, 64, &function_bce74442be4aa197, &"sat_ob_story_missions/leo_interact_console", undefined, undefined, undefined, "HINT_BUTTON");
    struct.interact.activity_instance = self;
    struct.interact.var_490060d47d9e122a = struct.targetname;

    if(struct.interact.var_490060d47d9e122a == "facility_macguffin_console_interact_2") {
      struct.interact thread ob_story_mission_utils::function_e89ed2a08ce38bbf(struct.interact.var_490060d47d9e122a, "scripted_widget_connection_puzzle_3side_4player_sat_2");
    } else {
      struct.interact thread ob_story_mission_utils::function_e89ed2a08ce38bbf(struct.interact.var_490060d47d9e122a, "scripted_widget_connection_puzzle_3side_4player_sat_default");
    }

    count++;
  }

  while(true) {
    ret = utility::function_b50230bef1a7445a(flag_array);

    if(isDefined(ret)) {
      flag_array = arrayremove(flag_array, ret);
      i = int(removesubstr(ret, "flag_facility_macguffin_console_interact"));
      var_8029d4363972e15 = self.var_1019f53cb44ccf2d[i].var_8029d4363972e15;

      if(flag_array.size == 0) {
        break;
      }
    }

    waitframe();
  }

  level utility::flag_set("facility_macguffin_item_ready");
}

function function_9f6591c65bcd38a() {
  var_55fb688e1d94c6a7 = utility::getStruct("facility_macguffin_console_interact_1");
  var_55fb698e1d94c8da = utility::getStruct("facility_macguffin_console_interact_2");
  var_55fb688e1d94c6a7.var_8029d4363972e15 = level.var_ff3c071aa8fa81d6 namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_storymissionmain", 0, 1);
  objidpoolmanager::update_objective_position(var_55fb688e1d94c6a7.var_8029d4363972e15, var_55fb688e1d94c6a7.origin);
  var_55fb698e1d94c8da.var_8029d4363972e15 = level.var_ff3c071aa8fa81d6 namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_storymissionmain", 0, 1);
  objidpoolmanager::update_objective_position(var_55fb698e1d94c8da.var_8029d4363972e15, var_55fb698e1d94c8da.origin);
  var_55fb688e1d94c6a7 thread function_a35e3aa3a4870fc0();
  var_55fb698e1d94c8da thread function_a35e3aa3a4870fc0();
}

function function_a35e3aa3a4870fc0() {
  level waittill(self.targetname);
  level.var_ff3c071aa8fa81d6 namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.var_8029d4363972e15);
}

function function_8025f9b7dcc10133(player) {
  self makeunusable();
  level utility::flag_set("facility_macguffin_core_tried");
  thread namespace_ffc8435b0f244783::function_200b39fe20626e5b();
  namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d("quantum_hatch_struct");
}

function function_bce74442be4aa197(player) {
  if(!val::get("allow_connection_puzzle")) {
    return;
  }

  self makeunusable();
  var_9cfbdfc2d57e1de8 = hashcat(%"scriptedwidget:", "scripted_widget_connection_puzzle_3side_4player_sat_default");

  if(self.var_490060d47d9e122a == "facility_macguffin_console_interact_2") {
    var_9cfbdfc2d57e1de8 = hashcat(%"scriptedwidget:", "scripted_widget_connection_puzzle_3side_4player_sat_2");
  }

  player thread namespace_e9f211e55bd34cf6::function_7b150d2dee852092(self.var_490060d47d9e122a + "_scene");

  if(player connection_puzzle::open(var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a)) {
    if(self.var_490060d47d9e122a == "facility_macguffin_console_interact_2") {
      var_9f21b4a305ba424c = getscriptablearray("macguffin_console_2", "targetname");

      foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
        var_190f59357d8260f7 setscriptablepartstate(#"base", #"rtt4");
      }
    } else {
      var_9f21b4a305ba424c = getscriptablearray("macguffin_console_1", "targetname");

      foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
        var_190f59357d8260f7 setscriptablepartstate(#"base", #"rtt3");
      }
    }

    level utility::flag_set("flag_quantum_one_console_interacted");

    foreach(spectator in level.players) {
      if(spectator != player) {
        spectator thread connection_puzzle::open(var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a, 1);
      }
    }

    finished = player utility::waittill_any_return("ConnectionPuzzleClosed", "ConnectionPuzzleCompleted", "death_or_disconnect");

    if(isPlayer(player)) {
      player namespace_e9f211e55bd34cf6::function_d68eec31414afe2e(self.var_490060d47d9e122a + "_scene");
      player connection_puzzle::close();
    }

    foreach(p in level.players) {
      if(p != player) {
        p connection_puzzle::function_73502b96c5f19f68(var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a);
      }
    }

    if(finished == "ConnectionPuzzleCompleted" || connection_puzzle::function_f0d5c9bf7a35bc2a(var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a)) {
      level notify(self.var_490060d47d9e122a);
      level.var_10d75011e48c8e9a++;

      foreach(struct in self.activity_instance.var_1019f53cb44ccf2d) {
        if(struct.interact == self) {
          level utility::flag_set(struct.flag);
        }
      }

      if(!level utility::flag("start_button_timer")) {
        level utility::flag_set("start_button_timer");
      }

      iprintlnbold(level.var_10d75011e48c8e9a + "<dev string:x24>");

      level utility::flag_set("flag_quantum_one_console_overriden");
      ob_story_mission_utils::function_b0619f8519b7f826();

      if(level.var_10d75011e48c8e9a == level.var_b7d4bcabaacc1f47) {
        iprintlnbold("<dev string:x38>");

        level utility::flag_set("button_puzzle_complete");

        if(isDefined(self)) {
          self delete();
        }
      }

      if(self.var_490060d47d9e122a == "facility_macguffin_console_interact_2") {
        var_9f21b4a305ba424c = getscriptablearray("macguffin_console_2", "targetname");

        foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
          var_190f59357d8260f7 setscriptablepartstate(#"base", #"circuit_operational");
        }
      } else {
        var_9f21b4a305ba424c = getscriptablearray("macguffin_console_1", "targetname");

        foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
          var_190f59357d8260f7 setscriptablepartstate(#"base", #"circuit_operational");
        }
      }
    } else {
      waitframe();
      self makeusable();
      interaction::function_af52852574b123e1(&"sat_ob_story_missions/leo_interact_console");

      if(self.var_490060d47d9e122a == "facility_macguffin_console_interact_2") {
        var_9f21b4a305ba424c = getscriptablearray("macguffin_console_2", "targetname");

        foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
          var_190f59357d8260f7 setscriptablepartstate(#"base", #"circuit_interrupted");
        }
      } else {
        var_9f21b4a305ba424c = getscriptablearray("macguffin_console_1", "targetname");

        foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
          var_190f59357d8260f7 setscriptablepartstate(#"base", #"circuit_interrupted");
        }
      }
    }

    return;
  }

  waitframe();

  if(isPlayer(player)) {
    player namespace_e9f211e55bd34cf6::function_d68eec31414afe2e(self.var_490060d47d9e122a + "_scene");
  }

  self makeusable();
  interaction::function_af52852574b123e1(&"sat_ob_story_missions/leo_interact_console");
}

function private function_f6fcff145d209ffa() {
  var_9f21b4a305ba424c = getscriptablearray("macguffin_console_1", "targetname");

  foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
    var_190f59357d8260f7 setscriptablepartstate(#"base", #"circuit_interrupted");
  }

  var_9f21b4a305ba424c = getscriptablearray("macguffin_console_2", "targetname");

  foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
    var_190f59357d8260f7 setscriptablepartstate(#"base", #"circuit_interrupted");
  }

  asset = hashcat(%"scriptedwidget:", "scripted_widget_connection_puzzle_3side_4player_sat_default");
  var_e6c54d8c35373fc3 = hashcat(%"scriptedwidget:", "scripted_widget_connection_puzzle_3side_4player_sat_2");
  thread connection_puzzle::function_63faa73f96ef8b00(asset, "leo_qc_1", "facility_macguffin_console_interact_1", undefined, "scripted_widget_connection_puzzle_3side_4player_sat_default_spectator");
  thread connection_puzzle::function_63faa73f96ef8b00(var_e6c54d8c35373fc3, "leo_qc_2", "facility_macguffin_console_interact_2", undefined, "scripted_widget_connection_puzzle_3side_4player_sat_default_spectator_2");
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

function function_b4441871ab6a51a1() {
  level.var_3655f3d1e424e3e1 = [];
  function_910a1b55baa1d04b(["qc_bot_00", "qc_bot_01", "qc_bot_02", "qc_bot_03", "qc_bot_04", "qc_bot_05"]);
  var_888c6f7f2aae9d6e = level.players.size;

  if(var_888c6f7f2aae9d6e > 2) {
    function_910a1b55baa1d04b(["qc_bot_00_a", "qc_bot_01_a", "qc_bot_02_a", "qc_bot_03_a", "qc_bot_04_a"]);
  }

  thread function_b1d05b9531f3d6cc();
  level utility::flag_wait("facility_macguffin_core_item_acquired");
  wait 2;
  function_ad0c2947e3d2c6d2(["qc_bot_00", "qc_bot_05"]);
  thread namespace_ffc8435b0f244783::function_24c0f8ec1f7e2162();

  if(var_888c6f7f2aae9d6e > 2) {
    function_ad0c2947e3d2c6d2(["qc_bot_00_a", "qc_bot_04_a"]);
  }

  wait 4;
  function_ad0c2947e3d2c6d2(["qc_bot_01", "qc_bot_04"]);
  thread namespace_ffc8435b0f244783::function_24c0f7ec1f7e1f2f();

  if(var_888c6f7f2aae9d6e > 2) {
    function_ad0c2947e3d2c6d2(["qc_bot_01_a", "qc_bot_03_a"]);
  }

  wait 4;
  function_ad0c2947e3d2c6d2(["qc_bot_02", "qc_bot_03"]);
  thread namespace_ffc8435b0f244783::function_24c0f6ec1f7e1cfc();

  if(var_888c6f7f2aae9d6e > 2) {
    function_ad0c2947e3d2c6d2(["qc_bot_02_a"]);
  }
}

function function_910a1b55baa1d04b(var_f5d61977cb3b9be2) {
  foreach(struct in var_f5d61977cb3b9be2) {
    scene_struct = utility::getStruct(struct, "targetname");
    scene_struct scene::add_spawn_function(&function_4449ac3ff68fe56c, "Types_Actor");
    scene_struct thread scene::play(undefined, "idle");
  }
}

function function_ad0c2947e3d2c6d2(var_f5d61977cb3b9be2) {
  foreach(struct in var_f5d61977cb3b9be2) {
    scene_struct = utility::getStruct(struct, "targetname");
    bots = scene_struct scene::get_entities();

    foreach(bot in bots) {
      bot notify(#"hash_992479d4601226ab");
    }

    scene_struct thread scene::play(undefined, "exit_0" + randomintrange(1, 5));
  }
}

function function_4449ac3ff68fe56c() {
  level.var_3655f3d1e424e3e1[level.var_3655f3d1e424e3e1.size] = self;
  self.team = "team_hundred_ninety";
  self.ignoreall = 1;
  namespace_e9f211e55bd34cf6::function_90c440460dba0ba2(0);
  self.var_24954f14e27b448d = 0;
  val::set("qc_guild_bot_spawn", "ignoreme", 1);
  self waittill(#"hash_992479d4601226ab");
  wait 2;
  self.var_24954f14e27b448d = 1;
  self.ignoreall = 0;
  val::reset("qc_guild_bot_spawn", "ignoreme");
  self waittill(#"death");
  function_622400a8495e19b6();
}

function function_622400a8495e19b6() {
  level.var_3655f3d1e424e3e1 = utility::array_removedead_or_dying(level.var_3655f3d1e424e3e1);

  if(level.var_3655f3d1e424e3e1.size < 1) {
    level utility::flag_set("flag_qc_guild_bots_dead");
  }
}

function function_b1d05b9531f3d6cc() {
  level utility::flag_wait("facility_macguffin_core_interacted_with");
  wait 11;
  var_ddd7a8600b8df356 = getEnt("sbm_quantum_bot_door_l", "targetname");
  var_a7deccc0298edfaf = getEnt("quantum_bot_door_l", "targetname");
  var_f4b319b4598f19dc = getEnt("sbm_quantum_bot_door_r", "targetname");
  var_a7dec2c0298ec9b1 = getEnt("quantum_bot_door_r", "targetname");
  var_ddd7a8600b8df356 connectpaths();
  var_f4b319b4598f19dc connectpaths();
  var_ddd7a8600b8df356 moveTo(var_ddd7a8600b8df356.origin + (208, 0, 0), 3, 1, 1);
  var_a7deccc0298edfaf moveTo(var_a7deccc0298edfaf.origin + (208, 0, 0), 3, 1, 1);
  var_f4b319b4598f19dc moveTo(var_f4b319b4598f19dc.origin + (-208, 0, 0), 3, 1, 1);
  var_a7dec2c0298ec9b1 moveTo(var_a7dec2c0298ec9b1.origin + (-208, 0, 0), 3, 1, 1);
  level thread namespace_ffc8435b0f244783::function_9f2ae7bd84918dfd(var_a7deccc0298edfaf, var_a7dec2c0298ec9b1);
}

function jailbreak_hint() {
  level endon(#"flag_leo_cradle_cinematic_start");

  if(ob::nightmare()) {
    return;
  }

  scriptables = getentitylessscriptablearray("leo_jailbreak", "script_noteworthy");

  if(isDefined(scriptables) && scriptables.size > 0) {
    jailbreak_machine = scriptables[0];

    if(isDefined(jailbreak_machine)) {
      jailbreak_machine.tag_origin = utility::function_1808878d1c511ce8(jailbreak_machine.origin, jailbreak_machine.angles);
      thread hints::function_ccd82ecebe5d387e(jailbreak_machine.tag_origin, "jailbreak_machine_waypoint", undefined, "scripted_widget_anchor_overhead_obstructed_ingame_tutorial", undefined, 0, undefined, undefined, "jbm_used");
    }
  }

  thread function_7f26004c1c7858c8();
  self waittill(#"jbm_used");
  hints::function_877f39954b831832("leo_jailbreak_hint", &"sat_ob_story_missions/leo_jailbreak_hint", 10);
}

function function_7f26004c1c7858c8() {
  level utility::flag_wait("flag_leo_cradle_cinematic_start");
  self notify(#"jbm_used");
}