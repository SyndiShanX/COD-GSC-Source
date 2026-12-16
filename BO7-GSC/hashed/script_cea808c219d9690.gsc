/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_cea808c219d9690.gsc
*********************************************/

#using script_148f412c569f3293;
#using script_17ecb46df92fab1;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using script_3016732d4c7eef02;
#using script_400030cfadc03f31;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_49e4a4c208f44b76;
#using script_50689c1d9e3ef00a;
#using script_50fb9476adfdc82b;
#using script_56e2519a4d33f9a2;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using script_61b40095fd0502f0;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using scripts\mp\ob\ob_soldier_util.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using script_86dd12fbdc320b2;
#using script_dfecf18a43ad5ed;
#using scripts\common\callbacks;
#using scripts\common\gasmask;
#using scripts\common\hints;
#using scripts\common\hud_util;
#using scripts\common\math;
#using scripts\common\puzzles\connection_puzzle;
#using scripts\common\puzzles\keypad_puzzle;
#using scripts\common\scene;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_tracking;
#using scripts\mp\coop;
#using scripts\mp\equipment;
#using scripts\mp\gamelogic;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\maps\mp_sat_ob_virgo\mp_sat_ob_virgo_audio;
#using scripts\mp\mp_agent;
#using scripts\mp\supers;
#using scripts\mp\vehicles\damage;

#namespace namespace_61df759ff4848e08;

function function_fd651f20ec8fbe98(activity_name, bink_name) {
  if(isDefined(bink_name)) {
    structs = ob_story_mission_utils::function_d1036f8fc4599286(activity_name);
    level thread coop::function_dd1f5272db910886(bink_name, {
      #structs: structs
    });
    return;
  }

  level thread ob_story_mission_utils::function_2686bb512b355040(activity_name);
}

function function_9f82575f71dc8cf7(wait_time, var_e517c2e5d5524292 = 1) {
  player = self;
  player endon(#"death");

  if(var_e517c2e5d5524292) {
    player lerpfovbypreset("hellstorm_missile_zoom_out");
    player hud_util::fade_out(wait_time, "white");
    wait wait_time;
    player lerpfovbypreset("default");
    wait wait_time;
    player hud_util::fade_in(wait_time, "white");
  }
}

function function_3b20405596335ee5(time) {
  foreach(player in level.players) {
    player thread hud_util::fade_out(0, "white");
  }

  wait time;
}

function function_92a18d0f692a346b(var_de383384b4cc343d) {
  ob_story_mission_utils::function_689502f655e7322f(var_de383384b4cc343d);
}

function function_3fbaca3bceae7dfb(var_5061eb3a4e45f27e) {
  ob_story_mission_utils::function_689502f655e7322f(var_5061eb3a4e45f27e);
}

function function_9b6adf1cce23cc19(ent, flag) {
  ent.complete_flag = flag;
  captime = ent.captime ?? 40;
  radius = ent.radius ?? 196;
  capture_zone = namespace_89ee5cd54d80ca21::function_40df18d63bc4331a(ent.targetname, self, undefined, captime, undefined, undefined, undefined, 1, 1, ent);
  capture_zone namespace_89ee5cd54d80ca21::function_732739bf2b9ef79f("CALLBACK_CAPTURE_ZONE_COMPLETE", &zoneonuse);
  thread namespace_89ee5cd54d80ca21::function_7d67c057ae88b5a0(capture_zone, radius, 1);
  return capture_zone;
}

function private zoneonuse(capture_zone) {
  level notify(#"hash_c843da3ea08b0512");
  level notify(#"zone_captured");
  level utility::flag_set(self.complete_flag);
}

function function_d1cab9a6f04295c7(zone, point) {
  zone endon(#"death");
  zone.trigger endon(#"death");
  captime = point.captime ?? 40;

  while(true) {
    if(isDefined(zone.curprogress)) {
      print3d(zone.trigger.origin + (0, 0, 64), "<dev string:x24>" + zone.curprogress / 1000 + "<dev string:x25>" + captime, (1, 0, 0), 1, 1, 1, 1);
    }

    waitframe();
  }
}

function function_62429e1b1c34454c() {
  level.iconneutral = "waypoint_captureneutral";
  level.iconcapture = "waypoint_capture";
  level.icondefend = "waypoint_defend";
  level.iconcontested = "waypoint_contested";
  level.icontaking = "waypoint_taking";
  level.iconlosing = "waypoint_losing";
  level.icondefending = "waypoint_defending";
  gamelogic_mp::setwaypointiconinfo("waypoint_taking_a", 0, "friendly", "MP_INGAME_ONLY/OBJ_TAKING_CAPS", "icon_waypoint_overtime", 1);
  gamelogic_mp::setwaypointiconinfo("waypoint_capture_a", 0, "enemy", "MP_INGAME_ONLY/OBJ_CAPTURE_CAPS", "icon_waypoint_overtime", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_defend_a", 0, "friendly", "MP_INGAME_ONLY/OBJ_DEFEND_CAPS", "icon_waypoint_overtime", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_defending_a", 0, "friendly", "MP_INGAME_ONLY/OBJ_DEFENDING_CAPS", "icon_waypoint_overtime", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_blocking_a", 0, "friendly", "MP_INGAME_ONLY/OBJ_BLOCKING_CAPS", "icon_waypoint_overtime", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_blocked_a", 0, "friendly", "MP_INGAME_ONLY/OBJ_BLOCKED_CAPS", "icon_waypoint_overtime", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_losing_a", 0, "enemy", "MP_INGAME_ONLY/OBJ_LOSING_CAPS", "icon_waypoint_overtime", 1);
  gamelogic_mp::setwaypointiconinfo("waypoint_captureneutral_a", 0, "neutral", "MP_INGAME_ONLY/OBJ_CAPTURE_CAPS", "icon_waypoint_overtime", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_contested_a", 0, "contest", "MP_INGAME_ONLY/OBJ_CONTESTED_CAPS", "icon_waypoint_overtime", 1);
}

function function_70674852bcdd6cd3(var_dc6a4b4b351da087, flag_name, var_c65d7af13cce3674 = &"sat_ob_story_missions/virgo_interact_generic", var_490060d47d9e122a, var_aed80bef6d8508a8, offset = (0, 0, 0)) {
  if(isstring(var_dc6a4b4b351da087)) {
    struct = utility::getStruct(var_dc6a4b4b351da087, "targetname");
  } else {
    struct = var_dc6a4b4b351da087;
  }

  interact = interaction::register_interact(struct.origin + offset, 64, &function_34b06fc37e740f4b, var_c65d7af13cce3674);
  interact.var_f66fb40d294f8ff3 = flag_name;
  interact setCursorHint("HINT_BUTTON");

  if(isDefined(var_490060d47d9e122a)) {
    interact.var_490060d47d9e122a = var_490060d47d9e122a;
  }

  return struct;
}

function function_c344e89174400419(var_dc6a4b4b351da087, flag_name, var_ffd9fa787e7c6c98, var_c65d7af13cce3674 = &"sat_ob_story_missions/virgo_interact_generic", scene_struct, shot_name) {
  if(isstring(var_dc6a4b4b351da087)) {
    struct = utility::getStruct(var_dc6a4b4b351da087, "targetname");
  } else {
    struct = var_dc6a4b4b351da087;
  }

  interact = interaction::register_interact(struct.origin + (0, 0, -16), 64, &function_a6098b556f78ac59, var_c65d7af13cce3674);
  interact.var_f66fb40d294f8ff3 = flag_name;
  interact.scene_struct = scene_struct;
  interact.scene_shot = shot_name;
  interact.var_ffd9fa787e7c6c98 = var_ffd9fa787e7c6c98;
  interact setCursorHint("HINT_BUTTON");
}

function function_6ea3f4119abadf06(robot, var_c65d7af13cce3674 = &"sat_ob_story_missions/virgo_interact_generic") {
  var_490060d47d9e122a = "virgo_hack_1";
  spot = spawnStruct();
  spot.origin = robot.origin + 16 * anglesToForward(robot.angles) + (0, 0, 40);
  level utility::flag_wait("flag_start_garden_countdown");
  interact = interaction::register_interact(spot.origin, 64, &function_717f9c82f9fb0139, var_c65d7af13cce3674);
  interact.robot = robot;
  thread function_f2ebeef954fe90e6(spot, "flag_start_garden_combat", robot);
  level utility::flag_wait("flag_japan_fight_combat_start");
  interact makeunusable();
}

function function_717f9c82f9fb0139(player) {
  self makeunusable();
  self.robot.hacked = 1;
  self.robot notify(#"robot_shutdown");
}

function function_9c84195f092c0e2b(var_dc6a4b4b351da087, flag_name, var_c65d7af13cce3674 = &"sat_ob_story_missions/virgo_interact_generic", var_490060d47d9e122a, text) {
  struct = utility::getStruct(var_dc6a4b4b351da087, "targetname");
  interact = interaction::register_interact(struct.origin, 64, &function_75188a7ccce84205, var_c65d7af13cce3674);
  interact.var_490060d47d9e122a = var_490060d47d9e122a;
  level.var_38dde64c346d1c59 = flag_name;
  thread function_144604a50795e58f(var_dc6a4b4b351da087, flag_name, undefined);
}

function function_c583ea2129de25d2(var_dc6a4b4b351da087, flag_name, var_c65d7af13cce3674, var_2cbfbe5d2834438c, var_5ce8a261d3d91d6c, number) {
  keypad_puzzle::function_c4ebca8f7435b099();

  if(isstring(var_dc6a4b4b351da087)) {
    struct = utility::getStruct(var_dc6a4b4b351da087, "targetname");
  } else {
    struct = var_dc6a4b4b351da087;
  }

  interact = interaction::register_interact(struct.origin, 64, &function_ae818561664ab925, var_c65d7af13cce3674, undefined, undefined, undefined, "HINT_BUTTON");
  interact.var_f66fb40d294f8ff3 = flag_name;
  interact.var_5ce8a261d3d91d6c = var_5ce8a261d3d91d6c;
  interact.var_c65d7af13cce3674 = var_c65d7af13cce3674;

  if(isDefined(var_2cbfbe5d2834438c)) {
    [interact.keypad] = getEntArray("script_model_puzzle_keypad", #classname);
    interact.keypad.var_2cbfbe5d2834438c = var_2cbfbe5d2834438c;
    interact.var_358bd1d15937c0b5 = number;
    interact.keypad thread function_37df50447da40a8e(var_5ce8a261d3d91d6c);
  }
}

function function_ae818561664ab925(player) {
  self makeunusable();
  level utility::flag_set(self.var_f66fb40d294f8ff3);
  self.keypad.keypad_puzzle.seed = self.var_358bd1d15937c0b5;
  self.keypad.keypad_puzzle.chances = 0;
  self.keypad.keypad_puzzle.blacklight_usable = 0;
  finished = "";

  if(isautopilot(player)) {
    level utility::flag_set(self.var_5ce8a261d3d91d6c);
    return;
  }

  if(isDefined(self.keypad)) {
    self.keypad.keypad_puzzle.param = self.keypad.var_2cbfbe5d2834438c;
    player keypad_puzzle::function_8e9c784db97ea8fa(self.keypad);

    if(player keypad_puzzle::is_active()) {
      finished = self.keypad utility::waittill_any_return("keypad_puzzle_success", "keypad_puzzle_fail", "keypad_puzzle_closed");
    }

    if(level utility::flag(self.var_5ce8a261d3d91d6c)) {
      player keypad_puzzle::function_f94db7815fb20875();
      return;
    }

    if(finished == "keypad_puzzle_success") {
      player keypad_puzzle::function_f94db7815fb20875();
      level utility::flag_set(self.var_5ce8a261d3d91d6c);
      return;
    }

    player keypad_puzzle::function_f94db7815fb20875();

    if(level utility::flag(self.var_5ce8a261d3d91d6c)) {
      return;
    }

    self makeusable();
    interaction::function_af52852574b123e1(&"sat_ob_story_missions/interact_unlock");
    self setCursorHint("HINT_BUTTON");
  }
}

function function_37df50447da40a8e(var_5ce8a261d3d91d6c) {
  self notify(#"hash_580611685a69e6be");
  self endon(#"hash_580611685a69e6be");
  self waittill(#"keypad_puzzle_success");
  level utility::flag_set(var_5ce8a261d3d91d6c);
  waitframe();
  self makeunusable();
}

function private function_2e122204a2a9f941() {
  level notify(#"hash_a6742864fb90f4ac");
  level endon(#"hash_a6742864fb90f4ac");
  level endon(#"death");

  while(true) {
    level waittill(#"ConnectionPuzzleCompleted", data);

    foreach(player in data.players) {
      player notify(#"ConnectionPuzzleCompleted");
    }
  }
}

function function_34b06fc37e740f4b(player) {
  if(!val::get("allow_connection_puzzle")) {
    return;
  }

  self makeunusable();
  level.var_6bec893c892ba40c = player;

  if(isDefined(self.var_490060d47d9e122a)) {
    player thread function_7b150d2dee852092("struct_puzzle_scene");
    level utility::flag_set("flag_virgo_puzzle_interact_used");

    if(player connection_puzzle::open(level.var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a)) {
      var_9f21b4a305ba424c = getscriptablearray("puzzle_console", "targetname");

      foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
        var_190f59357d8260f7 setscriptablepartstate(#"base", #"rtt3");
      }

      foreach(spectator in level.players) {
        if(spectator != player) {
          spectator thread connection_puzzle::open(level.var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a, 1);
        }
      }

      finished = player utility::waittill_any_return("ConnectionPuzzleClosed", "ConnectionPuzzleCompleted", "death_or_disconnect");
      player function_d68eec31414afe2e("struct_puzzle_scene");

      if(finished == "ConnectionPuzzleCompleted" || connection_puzzle::function_f0d5c9bf7a35bc2a(level.var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a)) {
        var_9f21b4a305ba424c = getscriptablearray("puzzle_console", "targetname");

        foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
          var_190f59357d8260f7 setscriptablepartstate(#"base", #"circuit_operational");
        }

        foreach(member in level.players) {
          if(member == player) {
            player connection_puzzle::close();
            continue;
          }

          member connection_puzzle::function_73502b96c5f19f68(level.var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a);
        }

        level utility::flag_set(self.var_f66fb40d294f8ff3);
      } else {
        var_9f21b4a305ba424c = getscriptablearray("puzzle_console", "targetname");

        foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
          var_190f59357d8260f7 setscriptablepartstate(#"base", #"circuit_interrupted");
        }

        foreach(member in level.players) {
          if(member == player) {
            player connection_puzzle::close();
            continue;
          }

          member connection_puzzle::function_73502b96c5f19f68(level.var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a);
        }

        waitframe();
        self makeusable();
        interaction::function_af52852574b123e1(&"sat_ob_story_missions/interact_hack");
        self setCursorHint("HINT_BUTTON");
      }
    } else {
      waitframe();

      if(isPlayer(player)) {
        player function_d68eec31414afe2e("struct_puzzle_scene");
      }

      self makeusable();
      interaction::function_af52852574b123e1(&"sat_ob_story_missions/interact_hack");
    }

    return;
  }

  if(isDefined(self.keypad)) {
    player keypad_puzzle::function_8e9c784db97ea8fa(self.keypad);
    finished = self.keypad utility::waittill_any_return("keypad_puzzle_success", "keypad_puzzle_fail", "keypad_puzzle_closed", "death_or_disconnect");

    if(finished == "keypad_puzzle_success") {
      level utility::flag_set(self.var_f66fb40d294f8ff3);
    } else {
      waitframe();
      self makeusable();
      interaction::function_af52852574b123e1(&"sat_ob_story_missions/interact_unlock");
    }

    return;
  }

  level utility::flag_set(self.var_f66fb40d294f8ff3);
}

function function_75188a7ccce84205(player) {
  self makeunusable();
}

function function_7b150d2dee852092(var_47ae2c72d5af89a5) {
  self endon(#"death_or_disconnect");
  self endon(#"last_stand_enter");
  player = self;
  scene_struct = utility::getStruct(var_47ae2c72d5af89a5);

  if(!isDefined(scene_struct)) {
    return;
  }

  scene_struct scene::play(player, "enter");

  if(isalive(player)) {
    scene_struct thread scene::play(player, "idle");
  }
}

function function_d68eec31414afe2e(var_47ae2c72d5af89a5) {
  player = self;
  scene_struct = utility::getStruct(var_47ae2c72d5af89a5);

  if(!isDefined(scene_struct)) {
    return;
  }

  scene_struct scene::stop();
  scene_struct scene::play(player, "exit");
}

function function_a6098b556f78ac59(player) {
  self makeunusable();
  level utility::flag_set(self.var_f66fb40d294f8ff3);
  scene_struct = self.scene_struct;
  scene_struct thread function_4bd4a542456c5ca1(player);
  scene_struct scene::play(player, self.scene_shot);
  level utility::flag_set(self.var_ffd9fa787e7c6c98);
}

function function_4bd4a542456c5ca1(player) {
  level endon(#"flag_hack_waves_cleared");
  computer = scene::get_entity("Computer");

  while(true) {
    computer waittill(#"drone_hack_rumble");
    player playRumbleOnEntity("damage_heavy");
  }
}

function correct_callback() {
  level utility::flag_set(level.var_38dde64c346d1c59);
}

function incorrect_callback() {}

function close_callback() {}

function function_1415e67b35bab88e(triggername, flag_name) {
  etrigger = getEnt(triggername, "targetname");
  etrigger waittill(#"trigger", eother);
  level utility::flag_set(flag_name);
}

function function_144604a50795e58f(var_dc6a4b4b351da087, flag_name, offset = (0, 0, 16)) {
  if(isstring(var_dc6a4b4b351da087)) {
    struct = utility::getStruct(var_dc6a4b4b351da087, "targetname");
  } else {
    struct = var_dc6a4b4b351da087;
  }

  if(!isDefined(self.var_8029d4363972e15)) {
    self.var_8029d4363972e15 = [];
  }

  var_7755c399b0e4de3c = self.var_8029d4363972e15.size;
  self.var_8029d4363972e15[var_7755c399b0e4de3c] = ob_story_mission_utils::function_b9cb179f9577f32a(struct.origin + offset);
  level function_19e36a7a5aaa759c(flag_name);
  ob_story_mission_utils::function_356faab252b1720a(self.var_8029d4363972e15[var_7755c399b0e4de3c]);
}

function function_19e36a7a5aaa759c(flag_name) {
  level endon(#"hash_2ca212cd3fce0055");
  level utility::flag_wait(flag_name);
}

function function_f2ebeef954fe90e6(struct, flag_name, robot) {
  if(!isDefined(self.var_8029d4363972e15)) {
    self.var_8029d4363972e15 = [];
  }

  var_7755c399b0e4de3c = self.var_8029d4363972e15.size;
  self.var_8029d4363972e15[var_7755c399b0e4de3c] = ob_story_mission_utils::function_b9cb179f9577f32a(struct.origin, 8);
  robot function_b986e9e98abb8bfa(flag_name);
  ob_story_mission_utils::function_356faab252b1720a(self.var_8029d4363972e15[var_7755c399b0e4de3c]);
}

function function_b986e9e98abb8bfa(flag_name) {
  self endon(#"robot_shutdown");
  level utility::flag_wait(flag_name);
}

function function_39e414cb1157c478(ent, flag_name) {
  if(!isDefined(self.var_8029d4363972e15)) {
    self.var_8029d4363972e15 = [];
  }

  var_7755c399b0e4de3c = self.var_8029d4363972e15.size;
  self.var_8029d4363972e15[var_7755c399b0e4de3c] = ob_story_mission_utils::function_804834359f20ef5a(ent);
  level utility::flag_wait(flag_name);
  ob_story_mission_utils::function_356faab252b1720a(self.var_8029d4363972e15[var_7755c399b0e4de3c]);
}

function function_eed67ae4eff902e7(var_dc6a4b4b351da087, flag_name) {
  struct = utility::getStruct(var_dc6a4b4b351da087, "targetname");
  self.var_5c0a8b5070a62dbd = ob_story_mission_utils::function_b9cb179f9577f32a(struct.origin, 8);
  level utility::flag_wait(flag_name);
  ob_story_mission_utils::function_356faab252b1720a(self.var_5c0a8b5070a62dbd);
}

function function_ff8dc9bcbccc8557(var_41122ce3a1689bde, encounter_name) {
  utility::flag_wait(var_41122ce3a1689bde);

  iprintlnbold("<dev string:x2a>");

  var_bd3dc139b2001bb2 = encounter_name;
  request_id = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_bd3dc139b2001bb2, 1, 1, 1, 1);
  function_ef57f478f96b050c(request_id, 1);
}

function function_d93f34b367f44d1d(var_41122ce3a1689bde, encounter_name) {
  if(isDefined(var_41122ce3a1689bde)) {
    level utility::flag_wait(var_41122ce3a1689bde);
  }

  iprintlnbold("<dev string:x2a>");

  var_bd3dc139b2001bb2 = encounter_name;
  request_id = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_bd3dc139b2001bb2, 1, 1, 1, 1);
  function_ef57f478f96b050c(request_id, 1);
}

function function_46e2bf5e03bae81e(struct, flag_name) {
  var_44bb5e2d2f5251d7 = spawnStruct();
  var_44bb5e2d2f5251d7.origin = struct.origin;
  var_44bb5e2d2f5251d7.angles = struct.angles;
  var_44bb5e2d2f5251d7.health = 4000;
  var_44bb5e2d2f5251d7.maxhealth = 4000;
  var_44bb5e2d2f5251d7.weaponinfo = "sat_quadtank_turret";
  var_44bb5e2d2f5251d7.modelbaseground = "veh_sat_mil_drone_quadtank_blockout";
  turret = namespace_b5d6686c7416637::function_9cd8cc32adbf26c6(var_44bb5e2d2f5251d7);

  if(isDefined(flag_name)) {
    turret thread function_594e39c36cfec0f9(flag_name);
  }

  offset = (0, 0, 128);
  thread function_144604a50795e58f(var_44bb5e2d2f5251d7, flag_name, offset);
}

function function_594e39c36cfec0f9(flag_name) {
  self waittill(#"death");
  level utility::flag_set(flag_name);
}

function function_4691a6627babd3a(var_571de51250f2e341, var_9043d4f329045aed) {
  ent = spawn("script_model", var_9043d4f329045aed);
  ent setModel(var_571de51250f2e341);
  ent setCanDamage(0);
  return ent;
}

function function_f6f169f3d6ca1c26(var_23cf36d048f327ea) {
  self.origin = var_23cf36d048f327ea.origin;
  self.angles = var_23cf36d048f327ea.angles;
  var_a6a3b4d14e79982e = randomintrange(2, 3);
  var_ad949cf71cf68c13 = utility::getStruct(var_23cf36d048f327ea.target, "targetname");
  self moveTo(var_ad949cf71cf68c13.origin, var_a6a3b4d14e79982e);
  self waittill(#"movedone");
  self delete();
}

function function_16dee57f79f70043(var_23cf36d048f327ea) {
  self.origin = var_23cf36d048f327ea.origin;
  self.angles = var_23cf36d048f327ea.angles;
  var_a6a3b4d14e79982e = randomintrange(14, 15);
  var_ad949cf71cf68c13 = utility::getStruct(var_23cf36d048f327ea.target, "targetname");
  self moveTo(var_ad949cf71cf68c13.origin, var_a6a3b4d14e79982e);
  self waittill(#"movedone");
  self delete();
}

function function_6c5b094da231fb60(var_5a2d888ab5e604d8, var_c81cc0f78b19e8dd) {
  var_9ea34d047f459f1d = [];
  var_263285fff9e45a22 = utility::getStructArray(var_5a2d888ab5e604d8);

  foreach(struct in var_263285fff9e45a22) {
    dawg = mp_agent::spawnnewagentaitype("sat_dawg_sm", struct.origin, struct.angles, "team_hundred_ninety");
    var_9ea34d047f459f1d = arraycombineunique(var_9ea34d047f459f1d, [dawg]);
    dawg thread function_a2a93a5c24206854();
  }

  return var_9ea34d047f459f1d;
}

function function_a2a93a5c24206854() {
  self endon(#"death");
  waitframe();
  owner = utility::spawn_tag_origin(self.origin, self.angles);
  owner.team = self.team;
  self.var_c940c352da6770aa = owner;
  dawg::function_870a7c5b157cdffb(owner);
}

function function_6d6d770fb4abded1(var_fe74b8c73bd3fb6a) {
  var_d1dccb67d3159a35 = [];
  var_711b0ea9c47a7f59 = utility::getStructArray(var_fe74b8c73bd3fb6a);

  foreach(struct in var_711b0ea9c47a7f59) {
    ai_soldier = mp_agent::spawnnewagentaitype("sat_ob_enemy_basic_grunt_short", struct.origin, struct.angles, "team_hundred_ninety");
    var_d1dccb67d3159a35 = arraycombineunique(var_d1dccb67d3159a35, [ai_soldier]);
  }

  return var_d1dccb67d3159a35;
}

function function_c73c9e2be27951cf(var_9958d11062737a54) {
  var_c7265d97a2ccaa9d = [];
  var_6800f375518e1ff7 = utility::getStructArray(var_9958d11062737a54);

  foreach(struct in var_6800f375518e1ff7) {
    var_6aa25395592bfbbd = mp_agent::spawnnewagentaitype("sat_ob_enemy_hvt_jugg_minigun", struct.origin, struct.angles, "team_hundred_ninety");
    var_c7265d97a2ccaa9d = arraycombineunique(var_c7265d97a2ccaa9d, [var_6aa25395592bfbbd]);
  }

  return var_c7265d97a2ccaa9d;
}

function function_80e31eb26043f18a(var_b669615e45e2d6c1) {
  var_8654afeb6d2955df = [];
  var_2d1a421e8ab186fb = utility::getStructArray(var_b669615e45e2d6c1);

  foreach(struct in var_2d1a421e8ab186fb) {
    ai_sniper = mp_agent::spawnnewagentaitype("sat_ob_enemy_specialist_sniper", struct.origin, struct.angles, "team_hundred_ninety");
    var_8654afeb6d2955df = arraycombineunique(var_8654afeb6d2955df, [ai_sniper]);
  }

  return var_8654afeb6d2955df;
}

function function_a0e0770d82cf393c(var_2baf63342644c847, goal, flag_name = "flag_virgo_harper_boss_3") {
  var_447b2312f33dfc9 = utility::getStructArray(var_2baf63342644c847);

  foreach(struct in var_447b2312f33dfc9) {
    playFX(level._effect["enemy_vanish"], struct.origin);
    Rusher = mp_agent::spawnnewagentaitype("sat_ob_enemy_specialist_rusher", struct.origin, struct.angles, "team_hundred_ninety");
    Rusher setgoalpos(goal, 128);

    if(isDefined(flag_name)) {
      Rusher thread function_329b17d4bde3fe00(flag_name);
    }
  }
}

function function_329b17d4bde3fe00(flag_name) {
  self endon(#"death");
  level utility::flag_wait(flag_name);
  wait randomfloatrange(0, 0.25);
  playFX(level._effect["enemy_vanish"], self.origin);
  self kill();
}

function function_ffc0904c7e1d97b0(var_e3f9bd1dd3e18f7f, count) {
  var_54d41dbf5903a277 = [];
  var_adae4bc24d47644a = utility::getStructArray(var_e3f9bd1dd3e18f7f);

  for(i = 0; i < count; i++) {
    playFX(level._effect["enemy_vanish"], var_adae4bc24d47644a[i].origin);
    jugg = mp_agent::spawnnewagentaitype("sat_juggerbot", var_adae4bc24d47644a[i].origin, var_adae4bc24d47644a[i].angles, "team_hundred_ninety");
    var_54d41dbf5903a277 = arraycombineunique(var_54d41dbf5903a277, [jugg]);
  }

  return var_54d41dbf5903a277;
}

function function_2987bea0e44c9a52(struct) {
  minion = mp_agent::spawnnewagentaitype("sat_ob_enemy_basic_grunt_short", struct.origin, struct.angles, "team_hundred_ninety");
  minion invisiblenotsolid();
  return minion;
}

function function_80ec39a335250bac() {
  sm_destroyed_ambulance_echo = getEnt("sm_destroyed_ambulance_echo", "targetname");

  if(isDefined(sm_destroyed_ambulance_echo)) {
    sm_destroyed_ambulance_echo hide();
  }

  var_cbaacd5e4ea66761 = getEntArray("memory_jump_models", "script_noteworthy");

  foreach(var_d003efdbfd294720 in var_cbaacd5e4ea66761) {
    if(isDefined(var_d003efdbfd294720)) {
      var_d003efdbfd294720 hide();
    }
  }
}

function init_vehicles() {}

function function_e68ea7f6b97ccd83(stop_flag) {
  utility::flag_wait("toma_strike_initialized");
  var_28ed962522598df3 = toma_strike::function_2828cb52fc7c81ef();
  toma_strike::function_3d12a331ff768e38(var_28ed962522598df3);
  level.toma_weapon_name = "toma_proj_sat_ob_virgo";
  level.var_d2057eb693bfdb83 = "ks_toma_strike_cluster_sat_ob_virgo";
  num_shots = 5;

  if(level utility::flag(stop_flag)) {
    return;
  }

  if(level utility::flag("flag_stun_harper")) {
    return;
  }

  struct = utility::getStruct("struct_fake_agent", "targetname");

  if(!isDefined(level.Wizard)) {
    level.Wizard = function_2987bea0e44c9a52(struct);
  }

  owner = level.Wizard;

  foreach(player in level.players) {
    level thread utility::play_sound_in_space("evt_plr_incoming_cradle_attack_01", player.origin + (0, 0, 600));
    level thread utility::play_sound_in_space("maaws_reticle_locked", player.origin);
    level thread function_2fdf91cd073f2509(owner, player, num_shots, 64, 256);
  }
}

function function_2fdf91cd073f2509(owner, player, var_5b98b9c4e91a8ec0 = 1, var_e04b8226e0fedca3 = 0, var_b5342819efc54845 = 64) {
  owner endon(#"death");
  streakname = "toma_strike";
  striketype = 1;
  streakinfo = killstreak_utility::createstreakinfo(streakname, owner);
  var_147ece74855f6277 = (0, 0, 0);
  ownerforward = (0, 0, 0);
  ownerright = (0, 0, 0);
  origin = player.origin;

  if(var_e04b8226e0fedca3) {
    origin = player.origin + (randomfloatrange(-1 * var_e04b8226e0fedca3, var_e04b8226e0fedca3), randomfloatrange(-1 * var_e04b8226e0fedca3, var_e04b8226e0fedca3), 0);
  }

  level thread function_ba77161cc021d53e(origin + (0, 0, 8), (0, 0, 0), 4);
  killstreak_utility::killstreak_dangernotifyplayersinrange(owner, owner.team, 1024, streakname, origin);

  for(j = 0; j < var_5b98b9c4e91a8ec0; j++) {
    var_4d99e8552caf305a = owner toma_strike::findunobstructedfiringinfo(origin, var_b5342819efc54845, var_147ece74855f6277, ownerforward, ownerright);
    owner thread toma_strike::tomastrike_firestrike(striketype, var_4d99e8552caf305a, streakinfo);
    wait randomfloatrange(0.25, 0.5);
  }
}

function function_ba77161cc021d53e(origin, angles, duration) {
  if(level utility::flag("flag_virgo_harper_boss_3")) {
    return;
  }

  tag = level utility::function_1808878d1c511ce8(origin, angles);
  waitframe();
  playFXOnTag(level._effect["harper_killstreak"], tag, "tag_origin");
  level utility::flag_wait_or_timeout("flag_virgo_harper_boss_3", duration);
  stopFXOnTag(level._effect["harper_killstreak"], tag, "tag_origin");
  tag delete();
}

function function_4a82b1209ee9286c(var_cc8021337dce0be5 = 2) {
  wait 4;

  while(var_cc8021337dce0be5 > 0) {
    foreach(player in level.players) {
      while(isalive(player) && player killstreak_utility::function_a5054fd7c6a8fbf8(1)) {
        wait 1;
      }

      if(isalive(player)) {
        var_cc8021337dce0be5--;
        spawnpoint = player.origin + anglesToForward(player.angles) * 512 + (0, 0, 500);
        crate = airdrop::dropkillstreakcrate(player, "allies", "airdrop", spawnpoint, (0, randomint(360), 0), spawnpoint);
        break;
      }
    }

    wait 20;
  }
}

function function_2cf4aa180095060f(var_dc6a4b4b351da087, var_46f1327fcd04fb1e) {
  if(isDefined(var_46f1327fcd04fb1e)) {
    level utility::flag_wait(var_46f1327fcd04fb1e);
  }

  struct = utility::getStruct(var_dc6a4b4b351da087, "targetname");
  player = level.players[0];
  spawn_point = struct.origin + (0, 0, 1000);
  var_38ac8fa3bff07172 = [%"hash_35298bd2d2aff71f", %"hash_530e8de563ad2546", %"hash_2ddcc6f3a52fa283"];

  switch (level.players.size) {
    case 1:
      break;
    case 2:
      break;
    case 3:
      var_38ac8fa3bff07172[var_38ac8fa3bff07172.size] = % "hash_35298bd2d2aff71f";
      var_38ac8fa3bff07172[var_38ac8fa3bff07172.size] = % "hash_530e8de563ad2546";
      break;
    case 4:
      var_38ac8fa3bff07172[var_38ac8fa3bff07172.size] = % "hash_35298bd2d2aff71f";
      var_38ac8fa3bff07172[var_38ac8fa3bff07172.size] = % "hash_530e8de563ad2546";
      var_38ac8fa3bff07172[var_38ac8fa3bff07172.size] = % "hash_2ddcc6f3a52fa283";
      var_38ac8fa3bff07172[var_38ac8fa3bff07172.size] = % "hash_2ddcc6f3a52fa283";
      break;
    default:
      break;
  }

  crate = ob_story_mission_utils::function_53ca684fc4aa8af3(player, spawn_point, var_38ac8fa3bff07172, 1, 0, 1);
  crate hudoutlineenable("outline_depth_purple");

  foreach(player in level.players) {
    level thread utility::play_sound_in_space("mp_arms_new_objective", player.origin);
  }
}

function function_2cf4ab1800950842(var_dc6a4b4b351da087, var_46f1327fcd04fb1e) {
  if(isDefined(var_46f1327fcd04fb1e)) {
    level utility::flag_wait(var_46f1327fcd04fb1e);
  }

  struct = utility::getStruct(var_dc6a4b4b351da087, "targetname");
  player = level.players[0];
  spawn_point = struct.origin + (0, 0, 1000);
  var_38ac8fa3bff07172 = [%"hash_35298bd2d2aff71f", %"hash_1f9d4339f18de3bd"];

  switch (level.players.size) {
    case 1:
      break;
    case 2:
      var_38ac8fa3bff07172[var_38ac8fa3bff07172.size] = % "hash_1f9d4339f18de3bd";
      break;
    case 3:
      var_38ac8fa3bff07172[var_38ac8fa3bff07172.size] = % "hash_1f9d4339f18de3bd";
      var_38ac8fa3bff07172[var_38ac8fa3bff07172.size] = % "hash_1f9d4339f18de3bd";
      break;
    case 4:
      var_38ac8fa3bff07172[var_38ac8fa3bff07172.size] = % "hash_35298bd2d2aff71f";
      var_38ac8fa3bff07172[var_38ac8fa3bff07172.size] = % "hash_1f9d4339f18de3bd";
      var_38ac8fa3bff07172[var_38ac8fa3bff07172.size] = % "hash_1f9d4339f18de3bd";
      var_38ac8fa3bff07172[var_38ac8fa3bff07172.size] = % "hash_1f9d4339f18de3bd";
      break;
    default:
      break;
  }

  crate = ob_story_mission_utils::function_53ca684fc4aa8af3(player, spawn_point, var_38ac8fa3bff07172, 1, 0, 1);
  crate hudoutlineenable("outline_depth_purple");

  foreach(player in level.players) {
    level thread utility::play_sound_in_space("mp_arms_new_objective", player.origin);
  }
}

function function_a99d13af2370eddb() {}

function function_74568e1a469e1eba(struct_targetname, var_b60496d5b429ae0f) {
  thread ob_story_mission_utils::function_74568e1a469e1eba(struct_targetname, var_b60496d5b429ae0f, 1);
}

function function_958a0d193f39ddaa(struct_targetname, var_b60496d5b429ae0f) {
  thread ob_story_mission_utils::function_958a0d193f39ddaa(struct_targetname, var_b60496d5b429ae0f, 1);
}

function function_3101add945789597(origin) {
  itembundle = getscriptbundle("itemspawnentry:" + level.var_c29d903007598945.ammopouchitem);
  spawnoptions = common_item::function_65c7b093a7001815(origin);
  spawnoptions.spawningent = self;
  item = common_item::function_61c2c0251e742ffd(itembundle, 1, spawnoptions);
}

function function_3af329f7a69f7b06() {
  level thread ob_story_mission_utils::function_b0bc4cf3be6ad752("trig_fail_falls");
}

function function_e38df884ac672c35() {
  while(true) {
    self waittill(#"trigger", player);
    function_4050ce12d85a804e(player);
  }
}

function function_4050ce12d85a804e(player) {
  level endon(#"hash_f72ef04e6918916a");

  iprintlnbold("<dev string:x44>");

  wait_time = 0.25;
  player hud_util::fade_out(wait_time, "white");
  player freezecontrols(1);
  wait wait_time;
  var_b58eec5c045d9679 = utility::getStruct(self.target, "targetname");
  player dontinterpolate();
  player setOrigin(var_b58eec5c045d9679.origin, 1);
  player setplayerangles(var_b58eec5c045d9679.angles, 1);
  wait wait_time;
  player freezecontrols(0);
  player hud_util::fade_in(wait_time, "white");
}

function function_4408fb951c105cb4(trigger_targetname, var_4cc0d6c492112ce5, var_66983e9b7f1e4f98 = 1) {
  level endon(#"game_ended");
  var_5cba3aa7cba1a93c = getEntArray(trigger_targetname, #targetname);

  if(var_5cba3aa7cba1a93c.size == 0) {
    var_5cba3aa7cba1a93c = getnoentvolumearray(trigger_targetname, #targetname);

    if(!isDefined(var_5cba3aa7cba1a93c[0])) {
      iprintlnbold("<dev string:x68>" + trigger_targetname);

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

function function_ac8a27a537d8ac9c(params) {
  level endon(#"game_ended");
  self skydive_setbasejumpingstatus(0);
  self skydive_setdeploymentstatus(0);
  self skydive_autodeployoff();
}

function function_a966881c39aa6bad(point, type) {
  special = mp_agent::spawnnewagentaitype(type, point.origin, point.angles, "team_hundred_ninety");
  return special;
}

function function_7ee93ae119e3f312(var_490060d47d9e122a) {
  asset = hashcat(%"scriptedwidget:", "scripted_widget_connection_puzzle_3side_4player_sat_default");
  connection_puzzle::function_63faa73f96ef8b00(asset, var_490060d47d9e122a, var_490060d47d9e122a, 0, "scripted_widget_connection_puzzle_3side_4player_sat_default_spectator");
  level.var_9cfbdfc2d57e1de8 = asset;
  level thread function_2e122204a2a9f941();
}

function function_d7b66ae5a4715213(var_e9a2f811a2ae6be8) {
  vspeed = 100;
  node = utility::getStruct(var_e9a2f811a2ae6be8, "targetname");
  spawnnode = spawnStruct();
  spawnnode.origin = node.origin;
  spawnnode.angles = node.angles;
  spawnnode.vehicletype = "veh_hover_warship_ob_phys";
  spawnnode.modelname = "veh_sat_mil_air_vtol_buzzard_ob";
  spawnnode.targetname = "japan_vtol";
  faildata = spawnStruct();
  vtol = vehicle_tracking::spawn_vehicle(spawnnode, faildata);
  vtol.var_d543261e69382d13 = 0;
  vtol.vehiclename = "veh_hover_warship_ob_phys";
  vtol.maxhealth = 1000;
  vtol.health = vtol.maxhealth;
  vtol.team = "team_hundred_ninety";
  vtol setvehicleteam("team_hundred_ninety");
  vehicle_tracking::register_instance(vtol, undefined, vtol.team);
  vtol vehicle_damage::set_can_damage(1);
  vtol.var_300686ebe3a78e39 = 1;
  vtol damage::set_death_callback("veh_hover_warship_ob_phys", &function_b68424a3a74c409d);
  vtol function_d2b8ee2e1275daaf(1);
  vtol.exitnode = node;

  if(vtol.var_d543261e69382d13) {
    vtol addcomponent("p2p");
  }

  vtol vehicle_setspeed(vspeed / 2, vspeed / 4, vspeed / 4);
  vtol setvehgoalpos(node.origin, 1);
  return vtol;
}

function private function_b68424a3a74c409d(data) {
  thread function_e9bf374dd83f91e3(data);
  return true;
}

function private function_e9bf374dd83f91e3(data) {
  vtol_crash(150, data.objweapon);
  thread function_157766a53eeb2321(data);
}

function private vtol_crash(speed, weaponkilledby) {
  self endon(#"explode");
  self clearlookatent();
  self notify(#"crashing");
  self setscriptablepartstate(#"engine_explosion", #"on", 0);
  self vehicle_setspeed(speed, 30, 60);

  if(!self.var_d543261e69382d13) {
    self setmaxpitchroll(10, 50);
    self setneargoalnotifydist(100);
  }

  glassdamagestate = #"missile_damage";
  self setscriptablepartstate(#"glass", glassdamagestate, 0);
  function_157766a53eeb2321();
}

function private function_157766a53eeb2321(data) {
  self notify(#"explode");

  if(isDefined(self.owner)) {
    self radiusdamage(self.origin, 1000, 200, 200, self.owner, "MOD_EXPLOSIVE", "chopper_gunner_turret_mp");
  }

  self setscriptablepartstate(#"explode", #"on", 0);
  self setscriptablepartstate(#"explode_smoke", #"on", 0);
  wait 0.35;
  callback::callback(#"hash_5f04bed91965f0ec", data);
  function_4b939ee7049a6c6b();
}

function private function_4b939ee7049a6c6b() {
  if(isDefined(self.turret)) {
    self.turret setentityowner(undefined);

    if(isDefined(self.turret.firetarget)) {
      self.turret.firetarget delete();
    }
  }

  if(isDefined(self.var_795c9a23417e649c)) {
    self.var_795c9a23417e649c setentityowner(undefined);
    self.var_795c9a23417e649c delete();
  }

  if(isDefined(self.var_bf973a4d1cadadc9)) {
    self.var_bf973a4d1cadadc9 setentityowner(undefined);
    self.var_bf973a4d1cadadc9 delete();
  }

  vehicle_tracking::deregister_instance(self);
  vehicle_tracking::delete_vehicle(self);
}

function function_56cb0e32a61e4863(super, var_ca908a6a83b8fb50 = "story_mission_party_check_complete", play_sound = 0) {
  if(isDefined(var_ca908a6a83b8fb50)) {
    level utility::flag_wait(var_ca908a6a83b8fb50);
  }

  level utility::flag_wait("story_mission_party_check_complete");

  foreach(player in level.players) {
    player equipment_mp::giveequipment("equip_super_teleport", "secondary");

    if(play_sound) {
      level thread utility::play_sound_in_space("mp_arms_new_objective", player.origin);
    }
  }
}

function function_3f71b984669ccaa7() {
  level utility::flag_wait("story_mission_party_check_complete");

  foreach(player in level.players) {
    player ob_story_mission_utils::function_288fdad79fa2a11();
  }
}

function function_3e7b757585481fd0(var_1d700db5b7348742) {
  self endon(#"death");
  vol = getnoentvolumearray(var_1d700db5b7348742, #targetname)[0];

  if(!isDefined(vol)) {
    return;
  }

  wait randomfloatrange(0.2, 0.5);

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

function function_6db88e9571f4e393() {
  enemies = getaiarray("team_hundred_ninety");

  foreach(guy in enemies) {
    guy kill();
  }
}

function function_259506da220dcdb2(startstruct, n_speed, var_3471cfda50727386) {
  self endon(#"disconnect");
  self endon(#"death");
  self freezecontrols(1);
  self disableweapons();
  current_pos = startstruct;
  hud_util::fade_out(0.1, "white");

  if(!isDefined(var_3471cfda50727386)) {
    var_c7144aacde832e03 = utility::function_1808878d1c511ce8(startstruct.origin);
    level.player playerlinkTo(var_c7144aacde832e03, "tag_origin", 1, 45, 45, 30, 30);
  } else {
    var_c7144aacde832e03 = utility::function_1808878d1c511ce8(startstruct.origin);
    level.player playerlinkTo(var_c7144aacde832e03, "tag_origin", 1);
  }

  wait 0.1;
  hud_util::fade_in(0.1, "white");

  while(isDefined(current_pos.target)) {
    var_f370b69d0d8846ba = utility::getStruct(current_pos.target, "targetname");

    if(!isDefined(var_f370b69d0d8846ba)) {
      break;
    }

    traveltime = distance(current_pos.origin, var_f370b69d0d8846ba.origin) / n_speed;
    var_c7144aacde832e03 moveTo(var_f370b69d0d8846ba.origin, traveltime, 0);
    wait traveltime;
    current_pos = var_f370b69d0d8846ba;
  }

  self freezecontrols(0);
  self enableweapons();
  self unlink();

  if(isDefined(level.var_7a7231443fffc839)) {
    level.var_7a7231443fffc839++;
  }
}

function function_b1fc65a6ea673a38() {
  if(!isDefined(level._effect)) {
    level._effect = [];
  }

  level._effect["enemy_death_cleanup"] = loadfxasset("vfx_sat_wc_ai_cradle_soldier_death_01");
  level._effect["harper_killstreak"] = loadfxasset("vfx_sat_wc_vgo_boss_attack_target_01");
  level._effect["enemy_vanish"] = loadfxasset("vfx_sat_wc_ai_cradle_spawn_burst_med_01");
  level._effect["harper_slam"] = loadfxasset("vfx_sat_wc_vgo_boss_hand_aoe_ring_01");
  level._effect["harper_missile_trail"] = loadfxasset("vfx_sat_wc_vgo_crr_boss_attack_mouth_projectile_trail");
  level._effect["blinking_red"] = loadfxasset("vfx_sat_drone_blinking_light_red");
  level._effect["harper_impact"] = loadfxasset("vfx_sat_wc_vgo_crr_boss_dmg_impact_01");
  level._effect["harper_bubble_impact"] = loadfxasset("vfx_sat_wc_vgo_crr_boss_dmg_impact_02");
  level._effect["harper_fatal_impact"] = loadfxasset("vfx_sat_wc_vgo_crr_boss_dmg_impact_03");
  level._effect["echo_burst"] = loadfxasset("vfx_sat_wc_vgo_echo_chr_burst_01");
  level._effect["body_fx_head"] = loadfxasset("vfx_sat_wc_vgo_echo_chr_head_01");
  level._effect["body_fx_torso"] = loadfxasset("vfx_sat_wc_vgo_echo_chr_torso_01");
  level._effect["body_fx_arms"] = loadfxasset("vfx_sat_wc_vgo_echo_chr_arm_01");
  level._effect["body_fx_leg"] = loadfxasset("vfx_sat_wc_vgo_echo_chr_leg_01");
  level._effect["body_fx_foot"] = loadfxasset("vfx_sat_wc_vgo_echo_chr_foot_01");
  level._effect["frogger_bike_trail"] = loadfxasset("vfx_sat_wc_vgo_pkr_cradle_bike_trail_1");
  level._effect["frogger_bike_spawn"] = loadfxasset("vfx_sat_wc_vgo_pkr_cradle_bike_spawn_1");
  level._effect["frogger_veh_trail"] = loadfxasset("vfx_sat_wc_vgo_pkr_cradle_car_trail_1");
  level._effect["frogger_veh_spawn"] = loadfxasset("vfx_sat_wc_vgo_pkr_cradle_car_spawn_1");
  level._effect["cradle_bamf"] = loadfxasset("vfx_sat_wc_vgo_cradle_warp_portal_char_bamf");
}

function function_29164af2d4d89658() {
  waitframe();
  var_c3a3e0a86e5ddce0 = [];
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "Civ1";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "Civ2";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "Civ3";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "Civ4";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "Civ5";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "Civ6";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "Crashsite_Civ1";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "Crashsite_Civ2";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "Crashsite_Civ3";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "echo_harper";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "echo_president";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "echo_samuels";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "echo_soldier";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "Figure1_Harper";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "Figure2_Samuels";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "Figure3_President";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "Figure4_Escort";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "Player";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "fiftyfifty";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "lamarck";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "soldier01";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "soldier03";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "civ01";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "civ02";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "civ";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "cop";
  var_c3a3e0a86e5ddce0[var_c3a3e0a86e5ddce0.size] = "medic";

  foreach(name in var_c3a3e0a86e5ddce0) {
    ent = scene::get_entity(name);

    if(!isDefined(ent)) {
      continue;
    }

    ent thread function_357b1006de18716b();
  }
}

function function_357b1006de18716b() {
  self endon(#"death");
  self endon(#"disconnect");
  self endon(#"hash_c7d9f46e1f89a502");

  iprintln("<dev string:x8b>");

  self waittill(#"hash_e37043748df843d3");
  playFXOnTag(level._effect["body_fx_head"], self, "j_head");
  playFXOnTag(level._effect["body_fx_torso"], self, "j_spinelower");
  waitframe();
  playFXOnTag(level._effect["body_fx_arms"], self, "j_elbow_ri");
  playFXOnTag(level._effect["body_fx_arms"], self, "j_elbow_le");
  waitframe();
  playFXOnTag(level._effect["body_fx_leg"], self, "j_knee_ri");
  playFXOnTag(level._effect["body_fx_leg"], self, "j_knee_le");
  waitframe();
  playFXOnTag(level._effect["body_fx_foot"], self, "j_ankle_ri");
  playFXOnTag(level._effect["body_fx_foot"], self, "j_ankle_le");
  thread function_b5f25c1a6f9a7b0f();
}

function function_b5f25c1a6f9a7b0f() {
  self endon(#"death");
  self endon(#"disconnect");
  self endon(#"hash_c7d9f46e1f89a502");
  self waittill(#"hash_797a69451f8a94c1");
  stopFXOnTag(level._effect["body_fx_head"], self, "j_head");
  stopFXOnTag(level._effect["body_fx_torso"], self, "j_spinelower");
  waitframe();
  stopFXOnTag(level._effect["body_fx_arms"], self, "j_elbow_ri");
  stopFXOnTag(level._effect["body_fx_arms"], self, "j_elbow_le");
  waitframe();
  stopFXOnTag(level._effect["body_fx_leg"], self, "j_knee_ri");
  stopFXOnTag(level._effect["body_fx_leg"], self, "j_knee_le");
  waitframe();
  stopFXOnTag(level._effect["body_fx_foot"], self, "j_ankle_ri");
  stopFXOnTag(level._effect["body_fx_foot"], self, "j_ankle_le");
}

function function_88d17055dbbf5a84(var_3c28c5327875e3e, delay = 0) {
  self endon(#"death");
  playFXOnTag(level._effect["body_fx_leg"], self, "j_elbow_ri");
  playFXOnTag(level._effect["body_fx_leg"], self, "j_elbow_le");
  waitframe();
  playFXOnTag(level._effect["body_fx_leg"], self, "j_knee_ri");
  playFXOnTag(level._effect["body_fx_leg"], self, "j_knee_le");
  waitframe();
  playFXOnTag(level._effect["body_fx_foot"], self, "j_ankle_ri");
  playFXOnTag(level._effect["body_fx_foot"], self, "j_ankle_le");
  level utility::flag_wait(var_3c28c5327875e3e);

  if(isDefined(delay)) {
    wait delay;
  }

  stopFXOnTag(level._effect["body_fx_leg"], self, "j_elbow_ri");
  stopFXOnTag(level._effect["body_fx_leg"], self, "j_elbow_le");
  waitframe();
  stopFXOnTag(level._effect["body_fx_leg"], self, "j_knee_ri");
  stopFXOnTag(level._effect["body_fx_leg"], self, "j_knee_le");
  waitframe();
  stopFXOnTag(level._effect["body_fx_foot"], self, "j_ankle_ri");
  stopFXOnTag(level._effect["body_fx_foot"], self, "j_ankle_le");
}

function function_5d37d49bdad4eadd(var_6f179ea8bc574e4b, harper_point) {
  self notify(#"hash_dff0fd999c383f1d");
  self endon(#"hash_dff0fd999c383f1d");

  if(!isDefined(var_6f179ea8bc574e4b)) {
    var_6f179ea8bc574e4b = [{
      #origin: (38500, 28400, -70)
    }, {
      #origin: (39500, 30700, -70)
    }, {
      #origin: (39000, 32500, -70)
    }, {
      #origin: (39500, 30700, -70)
    }];
  }

  if(!isDefined(harper_point)) {
    harper_point = (37500, 31250, -70);
  }

  radius = clamp(distance(var_6f179ea8bc574e4b[0].origin, harper_point), 512, 4096);
  circle = function_52654c12f38e0189(var_6f179ea8bc574e4b[0].origin, radius);
  circle thread function_41b171fd1a9d480a(var_6f179ea8bc574e4b, harper_point);
}

function function_41b171fd1a9d480a(struct_array, var_3724d54b6c6d49c7) {
  var_54edd0ae784745a7 = 0;
  var_4a3a6d08bb28242d = 1200;
  var_4a3a6d08bb28242d = 4096;
  max_radius = 8096;

  while(!level utility::flag("flag_virgo_harper_boss_3")) {
    dist = distance(struct_array[var_54edd0ae784745a7 % struct_array.size].origin, struct_array[(var_54edd0ae784745a7 + 1) % struct_array.size].origin);
    time = dist / 120;
    iter = int(time / 2);
    var_1e37b47b499c9500 = 1 / iter;

    for(i = 1; i <= iter; i++) {
      moveto = vectorlerp(struct_array[var_54edd0ae784745a7 % struct_array.size].origin, struct_array[(var_54edd0ae784745a7 + 1) % struct_array.size].origin, var_1e37b47b499c9500 * i);

      if(isvector(var_3724d54b6c6d49c7)) {
        radius = clamp(distance(moveto, var_3724d54b6c6d49c7), 512, 4096);
      } else {
        radius = var_4a3a6d08bb28242d;
      }

      self brcirclemoveTo(moveto[0], moveto[1], radius, 2);
      level thread function_1ba5643bacfcc530(self, self.origin, moveto, var_4a3a6d08bb28242d, radius, 2);

      if(isDefined(self.mapcircle)) {
        game_utility::questcircle_move(moveto);
        game_utility::function_d46d8731ed9d281(radius);
      }

      wait 2;
    }

    var_54edd0ae784745a7++;
  }

  level notify(#"hash_4c3ae759ed22e567");

  if(isDefined(level.var_f7af54e3a4e17c28.mapcircle)) {
    level.var_f7af54e3a4e17c28 game_utility::questcircle_delete();
  }

  level.var_f7af54e3a4e17c28 delete();
  level.var_f7af54e3a4e17c28 = undefined;
}

function function_8a4b5830e567ba87(current_struct) {
  harper_point = utility::getStruct("harper_point", "targetname");
  radius = 6000;
  var_631693a2a75f9966 = 10;
  var_556c8b233a9cc422 = radius;
  circle = function_52654c12f38e0189(current_struct.origin, radius);
  wait var_631693a2a75f9966;
  circle thread function_762c6014a6a892c8(current_struct, harper_point, radius, var_631693a2a75f9966, var_556c8b233a9cc422);
  level utility::flag_wait("flag_virgo_harper_boss_3");
  level notify(#"hash_4c3ae759ed22e567");

  if(isDefined(level.var_f7af54e3a4e17c28.mapcircle)) {
    level.var_f7af54e3a4e17c28 game_utility::questcircle_delete();
  }

  level.var_f7af54e3a4e17c28 delete();
  level.var_f7af54e3a4e17c28 = undefined;
}

function function_762c6014a6a892c8(current_struct, harper_point, radius, var_631693a2a75f9966, var_556c8b233a9cc422) {
  level endon(#"hash_4c3ae759ed22e567");
  circle = self;

  while(!level utility::flag("flag_virgo_harper_boss_3")) {
    next_struct = utility::getStruct(current_struct.target, "targetname");
    radius = distance(next_struct.origin, harper_point.origin);
    circle brcirclemoveTo(next_struct.origin[0], next_struct.origin[1], radius, var_631693a2a75f9966);
    level thread function_1ba5643bacfcc530(circle, current_struct.origin, next_struct.origin, var_556c8b233a9cc422, radius, var_631693a2a75f9966);
    wait var_631693a2a75f9966;
    var_556c8b233a9cc422 = radius;
    current_struct = next_struct;
  }
}

function f(circle, var_2fb1f5d5090fd05c) {
  wait 1;

  while(!isPlayer(level.players[0])) {
    waitframe();
  }

  player = level.players[0];

  for(iter = 0; !level utility::flag("flag_virgo_harper_boss_3"); iter++) {
    moveto = player.origin + (randomfloatrange(100, 512), randomfloatrange(100, 512), 0);

    if(isDefined(var_2fb1f5d5090fd05c)) {
      radius = distance(moveto, var_2fb1f5d5090fd05c);
    } else {
      radius = 1024 / (iter % 2 + 1) * (level.players.size + 1) / 2;
    }

    circle brcirclemoveTo(moveto[0], moveto[1], radius, 2);

    if(isDefined(circle.mapcircle)) {
      circle game_utility::questcircle_move(moveto);
      circle game_utility::function_d46d8731ed9d281(radius);
    }

    out = "Radius: " + radius;
    wait 2;
  }

  level notify(#"hash_4c3ae759ed22e567");

  if(isDefined(circle.mapcircle)) {
    circle game_utility::questcircle_delete();
  }

  circle delete();
  level.var_f7af54e3a4e17c28 = undefined;
}

function function_a5ceb6bc67af423e(struct, radius = 2048, var_9acab94e457d6e61 = 8, close_time = 15) {
  level thread namespace_a445344683b95f2d::function_fbd3cba5676d4a00(undefined, "event_la_freeway_br_circle_1");
  level thread namespace_a445344683b95f2d::function_fbd3cba5676d4a00(close_time / 2, "event_la_freeway_br_circle_2");
  level thread namespace_a445344683b95f2d::function_fbd3cba5676d4a00(close_time, "event_la_freeway_br_circle_3");
  circle = function_52654c12f38e0189(struct.origin, radius);
  circle brcirclemoveTo(struct.origin[0], struct.origin[1], var_9acab94e457d6e61, close_time);
  thread function_1ba5643bacfcc530(circle, struct.origin, undefined, radius, var_9acab94e457d6e61, close_time);
  wait close_time;
  level utility::flag_set("flag_drone_circle_closed");

  if(isDefined(circle.mapcircle)) {
    circle game_utility::questcircle_delete();
  }

  circle delete();
}

function function_ff8219359b61ca66(struct, radius = 2048, var_9acab94e457d6e61, close_time = 15) {
  level thread namespace_a445344683b95f2d::function_fbd3cba5676d4a00(undefined, "event_la_freeway_br_circle_1");
  level thread namespace_a445344683b95f2d::function_fbd3cba5676d4a00(close_time / 2, "event_la_freeway_br_circle_2");
  level thread namespace_a445344683b95f2d::function_fbd3cba5676d4a00(close_time, "event_la_freeway_br_circle_3");
  br_circle_position_01 = utility::getStruct("br_circle_position_01", "targetname");
  circle = function_52654c12f38e0189(br_circle_position_01.origin, 1500);
  level utility::flag_wait("flag_collapse_circle_01");
  var_49849b1723fc777e = 1;
  var_8098e5fa64ce762c = 1500;
  circle brcirclemoveTo(br_circle_position_01.origin[0], br_circle_position_01.origin[1], var_8098e5fa64ce762c, var_49849b1723fc777e);
  level thread function_1ba5643bacfcc530(circle, br_circle_position_01.origin, br_circle_position_01.origin, radius, var_8098e5fa64ce762c, var_49849b1723fc777e);
  wait var_49849b1723fc777e;
  level utility::flag_wait("flag_collapse_circle_02");
  var_de9130f562309ca = 1;
  var_bab919f24c479d30 = 800;
  br_circle_position_02 = utility::getStruct("br_circle_position_02", "targetname");
  circle brcirclemoveTo(br_circle_position_02.origin[0], br_circle_position_02.origin[1], var_bab919f24c479d30, var_de9130f562309ca);
  level thread function_1ba5643bacfcc530(circle, br_circle_position_01.origin, br_circle_position_02.origin, var_8098e5fa64ce762c, var_bab919f24c479d30, var_de9130f562309ca);
  wait var_de9130f562309ca;
  level utility::flag_wait("flag_collapse_circle_03");
  var_a81e83a6da41844f = 15;
  var_24788fb83b3a2ac5 = 500;
  br_circle_position_03 = utility::getStruct("br_circle_position_03", "targetname");
  circle brcirclemoveTo(br_circle_position_03.origin[0], br_circle_position_03.origin[1], var_24788fb83b3a2ac5, var_a81e83a6da41844f);
  level thread function_1ba5643bacfcc530(circle, br_circle_position_02.origin, br_circle_position_03.origin, var_bab919f24c479d30, var_24788fb83b3a2ac5, var_a81e83a6da41844f);
  wait var_a81e83a6da41844f;
  var_3a52f4176b804144 = 15;
  var_39cde171a80fe45a = 0;
  br_circle_position_03 = utility::getStruct("main_drone_interact", "targetname");
  circle brcirclemoveTo(br_circle_position_03.origin[0], br_circle_position_03.origin[1], var_39cde171a80fe45a, var_3a52f4176b804144);
  level thread function_1ba5643bacfcc530(circle, br_circle_position_03.origin, br_circle_position_03.origin, var_24788fb83b3a2ac5, 1, var_3a52f4176b804144);
  wait var_3a52f4176b804144;
  level notify(#"hash_4c3ae759ed22e567");
  level utility::flag_set("flag_drone_circle_closed");

  if(isDefined(circle.mapcircle)) {
    circle game_utility::questcircle_delete();
  }

  circle delete();
}

function function_374a43deed4cfbf4(start_point, time, hold_time = 0, stop_flag, var_f4b9352f2f0bc8dd = 1024, delay) {
  start_radius = 4096;
  var_af20df805aa22681 = 50;

  if(isDefined(delay)) {
    wait delay;
  }

  circle = function_52654c12f38e0189(start_point, start_radius, var_af20df805aa22681);
  circle brcirclemoveTo(start_point[0], start_point[1], var_f4b9352f2f0bc8dd, time);
  level thread function_1ba5643bacfcc530(circle, start_point, undefined, start_radius, var_f4b9352f2f0bc8dd, time);
  struct = spawnStruct();
  struct.origin = start_point;
  thread function_144604a50795e58f(struct, stop_flag, (0, 0, 96));
  level utility::flag_wait_any_timeout(time + hold_time, stop_flag, "flag_stun_harper");
  level notify(#"hash_2ca212cd3fce0055");
  level notify(#"hash_4c3ae759ed22e567");

  if(isDefined(circle.mapcircle)) {
    circle game_utility::questcircle_delete();
  }

  circle delete();
}

function function_ae00d27f5d8a0519(struct, radius = 4096, var_9acab94e457d6e61 = 400, close_time = 20, hold_time = 30, var_817aca4f72906644) {
  level utility::flag_clear("flag_circle_event_done");
  thread function_144604a50795e58f(struct, "flag_circle_event_done", (0, 0, 96));
  level thread namespace_a445344683b95f2d::function_fbd3cba5676d4a00(undefined, "event_carrier_br_circle_1");
  level thread namespace_a445344683b95f2d::function_fbd3cba5676d4a00(close_time / 2, "event_carrier_br_circle_2");
  level thread namespace_a445344683b95f2d::function_fbd3cba5676d4a00(close_time, "event_carrier_br_circle_3");
  circle = function_52654c12f38e0189(struct.origin, radius);
  circle brcirclemoveTo(struct.origin[0], struct.origin[1], var_9acab94e457d6e61, close_time);
  thread function_1ba5643bacfcc530(circle, struct.origin, undefined, radius, var_9acab94e457d6e61, close_time);
  wait close_time;
  level utility::flag_wait_or_timeout(var_817aca4f72906644, hold_time);
  level notify(#"hash_4c3ae759ed22e567");
  circle brcirclemoveTo(struct.origin[0], struct.origin[1], 4096, 3);
  level utility::flag_set("flag_circle_event_done");
  wait 3;

  if(isDefined(circle.mapcircle)) {
    circle game_utility::questcircle_delete();
  }

  circle delete();
}

function function_52654c12f38e0189(v_origin, radius = 1024, var_af20df805aa22681 = 9) {
  level.var_f7af54e3a4e17c28 = spawnbrcircle(v_origin[0], v_origin[1], radius);
  level.var_f7af54e3a4e17c28 show();
  level.var_f7af54e3a4e17c28 game_utility::questcircle_create("testCircle_cyan", v_origin, radius);
  level.var_f7af54e3a4e17c28 game_utility::questcircle_showtoall();
  level.var_1c1949126f0fee1c = var_af20df805aa22681;
  level.var_f7af54e3a4e17c28 thread function_ab910e1001a78bbe();

  foreach(player in level.players) {
    player thread function_bdea713c2a20721e();
  }

  return level.var_f7af54e3a4e17c28;
}

function function_bdea713c2a20721e() {
  self endon(#"death");
  self endon(#"disconnect");
  self waittill(#"hash_5454b33220509c33");
  thread hints::function_877f39954b831832("virgo_hint_brcircle", &"sat_ob_story_missions/virgo_hint_harper_ring", 4);
}

function function_653179aadae80f96() {
  if(isDefined(level.var_f7af54e3a4e17c28)) {
    level notify(#"hash_4c3ae759ed22e567");
    level.var_f7af54e3a4e17c28 hide(1);

    if(isDefined(level.var_f7af54e3a4e17c28.mapcircle)) {
      level.var_f7af54e3a4e17c28 game_utility::questcircle_hidefromall();
    }
  }
}

function function_dc862777278cd3() {
  if(isDefined(level.var_f7af54e3a4e17c28)) {
    level.var_f7af54e3a4e17c28 show();
    level.var_f7af54e3a4e17c28 thread function_ab910e1001a78bbe();

    if(isDefined(level.var_f7af54e3a4e17c28.mapcircle)) {
      level.var_f7af54e3a4e17c28 game_utility::questcircle_showtoall();
    }
  }
}

function function_1ba5643bacfcc530(circle, start_pos, end_pos, start_radius, end_radius, duration) {
  assert(isDefined(circle.mapcircle), "<dev string:x97>");
  assert(end_radius > 0, "<dev string:xe4>");
  assert(start_radius > 0, "<dev string:xe4>");
  circle.mapcircle endon(#"death");
  circle endon(#"death");
  start_time = gettime();
  end_time = gettime() + duration * 1000;

  while(gettime() < end_time) {
    frac = math::lerp_fraction(start_time, end_time, gettime());
    radius = math::lerp(start_radius, end_radius, frac);

    if(isDefined(start_pos) && isDefined(end_pos)) {
      pos = vectorlerp(start_pos, end_pos, frac);
      circle game_utility::questcircle_move(pos);
    }

    circle game_utility::function_d46d8731ed9d281(radius);
    wait 0.05;
  }
}

function function_ab910e1001a78bbe() {
  level endon(#"game_ended");
  level endon(#"hash_4c3ae759ed22e567");
  var_16fa12dd34d85976 = br_circle::function_60fec44444cbd5d2();

  while(true) {
    if(isDefined(level.var_f7af54e3a4e17c28)) {
      damagetick = level.var_1c1949126f0fee1c;

      if(isDefined(level.circledamagemultiplier)) {
        damagetick = int(damagetick * level.circledamagemultiplier);
      }

      if(damagetick > 0) {
        dangercircleorigin = level.var_f7af54e3a4e17c28.origin;
        dangercircleradius = level.var_f7af54e3a4e17c28.origin[2];

        foreach(player in level.players) {
          if(!(isDefined(player) && isDefined(player.origin))) {
            continue;
          }

          var_d3d5e207911ff294 = 0;

          if(distance2dsquared(dangercircleorigin, player.origin) > dangercircleradius * dangercircleradius) {
            if(isalive(player)) {
              var_d3d5e207911ff294 = 1;
              player notify(#"hash_5454b33220509c33");

              if(!isDefined(player.var_2f8b6417bc00b4a0)) {
                player.var_2f8b6417bc00b4a0 = gettime();
              }

              modifieddamagetick = player br_circle::function_eaac348121cbeb8c(var_16fa12dd34d85976, damagetick);

              if(gasmask::hasgasmask(player)) {
                if(gasmask::function_e949a578c3db30d(player)) {
                  if(!player.gasmaskequipped) {
                    player br_circle::function_b591cdbc3dcd9112(modifieddamagetick);
                  }

                  player gasmask::processdamage(modifieddamagetick);
                } else if(player.gasmaskhealth <= 0) {
                  player playsoundtoplayer("br_gas_mask_break_plr", player);
                  player br_pickups::function_5375ae93bfe708df();
                  player br_pickups::function_219547e563ff9527();
                } else {
                  if(isDefined(level.var_548004405d16dcf8)) {
                    player[[level.var_548004405d16dcf8]]("aether_gas");
                  }

                  player gasmask::processdamage(modifieddamagetick);
                }
              } else {
                player br_circle::function_b591cdbc3dcd9112(modifieddamagetick);
              }
            } else {
              player.var_2f8b6417bc00b4a0 = undefined;
            }

            continue;
          }

          player.var_2f8b6417bc00b4a0 = undefined;

          if(gasmask::hasgasmask(player)) {
            if(gasmask::function_e949a578c3db30d(player)) {
              continue;
            }

            if(player.gasmaskhealth <= 0) {
              player playsoundtoplayer("br_gas_mask_break_plr", player);
              player br_pickups::function_5375ae93bfe708df();
              continue;
            }

            player br_pickups::function_1c7e4aca3fe152c0("br_circle");
          }
        }
      }
    }

    wait 1;
  }
}

function function_ce81cd0a94fb3d8f(bink_name, flag_name, duration) {
  coop::function_dd1f5272db910886(bink_name, {
    #timeout: duration, #flag: flag_name
  });
}

function function_6c6cd04099ff6cfd(agent, struct, travel_time = 2, delay_time = 1) {
  agent endon(#"death");
  wait delay_time;
  move_up = 1;
  start = agent.origin;
  end = struct.origin;
  tag = utility::function_1808878d1c511ce8(start, agent.angles);
  agent invisiblenotsolid();
  playFX(level._effect["enemy_vanish"], start);
  playFXOnTag(level._effect["harper_missile_trail"], tag, "tag_origin");
  waitframe();
  agent forceteleport(end, agent.angles);
  tag moveTo(start + (0, 0, 96), move_up, 0.5, 0.5);
  wait move_up;
  tag moveTo(end, travel_time, 0.5, 0.5);
  wait travel_time;
  stopFXOnTag(level._effect["harper_missile_trail"], tag, "tag_origin");
  tag delete();
  playFX(level._effect["enemy_vanish"], end);
  agent visiblesolid();
}

function function_b231c81d76200f10(var_c15ee5e7aff347e6) {
  bundle = killstreak::function_85b2d8e857ab4898("ground_drone_unit");
  streakinfo = spawnStruct();
  streakinfo.owner = self;
  streakinfo.streakname = "ground_drone_unit";
  streakinfo.team = self.team;
  streakinfo.var_fc297c214692ba76 = 1;
  streakinfo.var_2cf65238266c20bc = 30;
  streakinfo.var_b60175dee49da226 = 30;
  streakinfo.bundle = bundle;
  ground_drone_unit_mp::function_bf849300daf6e7da(self, self.team, var_c15ee5e7aff347e6.origin, streakinfo, undefined);
}

function function_5012a6974dd80c0d(var_e5ca8555823fdc68) {
  var_e5ca8555823fdc68.owner.var_c6ee3e42cdb9da0f = 1;
}

function function_8099635f87b4d57c(flag_name = "flag_stop_bobbing", scalar = 1) {
  self endon(#"hash_fbdbfc8941ec04b0");
  self endon(#"death");
  ent_model = self;
  var_b4ed5972537be028 = (5, 5, 5);
  var_b4ed5972537be028 *= scalar;
  var_a7366c88d4fc995d = 25 * scalar;
  ent_model.ogorigin = ent_model.origin;
  ent_model.var_4cb8ecc59af64ddc = ent_model.angles;

  while(!level utility::flag(flag_name)) {
    ent_model rotateby(var_b4ed5972537be028, 3, 1.5, 1.5);
    ent_model movez(-1 * var_a7366c88d4fc995d, 3, 1.5, 1.5);
    wait 2 + randomfloat(1);
    ent_model rotateby(var_b4ed5972537be028 * -1, 3, 1.5, 1.5);
    ent_model movez(var_a7366c88d4fc995d, 3, 1.5, 1.5);
    wait 2 + randomfloat(1);
  }
}

function function_11d07f77a9d36d89(var_1f727fc6db558e07, offset = (0, 0, 0), delay, type = "turret", var_b60496d5b429ae0f) {
  if(!isDefined(level.var_3d0e64bfc40b241b)) {
    function_79df100f27105d0b();
  }

  if(isDefined(delay)) {
    wait delay;
  }

  spawn_points = utility::getStructArray(var_1f727fc6db558e07, "targetname");
  count = spawn_points.size;
  self.var_81ee8ad5a3acae8 = spawn_points.size;

  for(index = 0; index < count; index++) {
    thread function_1a31b67da78a2af0(type, offset, spawn_points[index], var_b60496d5b429ae0f);
  }
}

function function_d2442860326599f1(movedistance = 64, var_6f8e1815c814e080 = 96, var_6f6b0e15c7ee82ca = 64, var_3416f07ffe6613e3 = 1, var_3a68c0422a84c874 = 1, var_7d8f0434357faafa = 1, var_c48a311adb63f5da = 0.5, var_7a09c045385eacee = 0.5, var_f1228992dbd300e1 = 2, var_4f9479db21cbaf60 = 2) {
  var_b608e101c59bdee0 = spawnStruct();
  var_b608e101c59bdee0.movedistance = movedistance;
  var_b608e101c59bdee0.var_6f8e1815c814e080 = var_6f8e1815c814e080;
  var_b608e101c59bdee0.var_6f6b0e15c7ee82ca = var_6f6b0e15c7ee82ca;
  var_b608e101c59bdee0.var_3416f07ffe6613e3 = var_3416f07ffe6613e3;
  var_b608e101c59bdee0.var_3a68c0422a84c874 = var_3a68c0422a84c874;
  var_b608e101c59bdee0.var_7d8f0434357faafa = var_7d8f0434357faafa;
  var_b608e101c59bdee0.var_c48a311adb63f5da = var_c48a311adb63f5da;
  var_b608e101c59bdee0.var_7a09c045385eacee = var_7a09c045385eacee;
  var_b608e101c59bdee0.var_f1228992dbd300e1 = var_f1228992dbd300e1;
  var_b608e101c59bdee0.var_4f9479db21cbaf60 = var_4f9479db21cbaf60;
  var_b608e101c59bdee0.memory = {
    #var_81bb986a1433bb6c: [], #var_2a5c0d88e54aec6b: []
  };
  return var_b608e101c59bdee0;
}

function function_79df100f27105d0b() {
  level.var_3d0e64bfc40b241b = throttle::throttle_initialize("ob_drone_move", 1, level.framedurationseconds ?? 0.1);
  namespace_afd630c962d60666::function_a04a87ce2edcdd82();
}

function function_7c91f56fa8065a89(type, offset, struct, var_b608e101c59bdee0, var_b60496d5b429ae0f) {
  var_7f0f284a1230caaf = [struct.origin + offset];
  drone = namespace_afd630c962d60666::function_b6314e90da277a0b(type, level.players[0], var_7f0f284a1230caaf);
  drone.movedistance = var_b608e101c59bdee0.movedistance;
  drone.var_6f8e1815c814e080 = var_b608e101c59bdee0.var_6f8e1815c814e080;
  drone.var_6f6b0e15c7ee82ca = var_b608e101c59bdee0.var_6f6b0e15c7ee82ca;
  drone.var_3416f07ffe6613e3 = var_b608e101c59bdee0.var_3416f07ffe6613e3;
  drone.var_3a68c0422a84c874 = var_b608e101c59bdee0.var_3a68c0422a84c874;
  drone.var_7d8f0434357faafa = var_b608e101c59bdee0.var_7d8f0434357faafa;
  drone.var_c48a311adb63f5da = var_b608e101c59bdee0.var_c48a311adb63f5da;
  drone.var_7a09c045385eacee = var_b608e101c59bdee0.var_7a09c045385eacee;
  drone.var_f1228992dbd300e1 = var_b608e101c59bdee0.var_f1228992dbd300e1;
  drone.var_4f9479db21cbaf60 = var_b608e101c59bdee0.var_4f9479db21cbaf60;
  drone.memory = var_b608e101c59bdee0.memory;

  if(isDefined(var_b60496d5b429ae0f)) {
    drone thread function_de15b1fe5f750ea2(var_b60496d5b429ae0f);
  }

  drone thread namespace_afd630c962d60666::function_dbc3536438aea5e0();
  drone thread namespace_afd630c962d60666::function_ca8bc107d17150f6();
}

function function_1a31b67da78a2af0(type, offset, struct, var_b60496d5b429ae0f) {
  var_7f0f284a1230caaf = [struct.origin + offset];
  var_b608e101c59bdee0 = function_d2442860326599f1();
  var_9324dbdc8a9851e6 = spawnStruct();
  var_9324dbdc8a9851e6.activationdelay = 0.3;
  var_9324dbdc8a9851e6.movedistance = var_b608e101c59bdee0.movedistance;
  var_9324dbdc8a9851e6.var_6f8e1815c814e080 = var_b608e101c59bdee0.var_6f8e1815c814e080;
  var_9324dbdc8a9851e6.var_6f6b0e15c7ee82ca = var_b608e101c59bdee0.var_6f6b0e15c7ee82ca;
  var_9324dbdc8a9851e6.var_3416f07ffe6613e3 = var_b608e101c59bdee0.var_3416f07ffe6613e3;
  var_9324dbdc8a9851e6.var_3a68c0422a84c874 = var_b608e101c59bdee0.var_3a68c0422a84c874;
  var_9324dbdc8a9851e6.var_7d8f0434357faafa = var_b608e101c59bdee0.var_7d8f0434357faafa;
  var_9324dbdc8a9851e6.var_c48a311adb63f5da = var_b608e101c59bdee0.var_c48a311adb63f5da;
  var_9324dbdc8a9851e6.var_7a09c045385eacee = var_b608e101c59bdee0.var_7a09c045385eacee;
  var_9324dbdc8a9851e6.var_f1228992dbd300e1 = var_b608e101c59bdee0.var_f1228992dbd300e1;
  var_9324dbdc8a9851e6.var_4f9479db21cbaf60 = var_b608e101c59bdee0.var_4f9479db21cbaf60;
  var_9324dbdc8a9851e6.memory = var_b608e101c59bdee0.memory;
  var_9324dbdc8a9851e6.hackable = 1;
  drone = namespace_afd630c962d60666::function_b6314e90da277a0b(type, level.players[0], var_7f0f284a1230caaf, undefined, var_9324dbdc8a9851e6);

  if(isDefined(var_b60496d5b429ae0f)) {
    drone thread function_de15b1fe5f750ea2(var_b60496d5b429ae0f);
  }
}

function function_de15b1fe5f750ea2(var_b60496d5b429ae0f) {
  drone = self;
  drone endon(#"main_drone_destroyed");
  drone endon(#"hash_84941674cca5e76d");
  drone endon(#"drone_cleaned_up");
  drone endon(#"death");
  level utility::flag_wait(var_b60496d5b429ae0f);
  drone delete();
}

function function_4bc6557dc8ff5dac(struct) {
  drone = self;
  drone endon(#"main_drone_destroyed");
  drone endon(#"hash_84941674cca5e76d");
  drone endon(#"drone_cleaned_up");
  drone endon(#"death");

  while(isDefined(struct.target)) {
    struct = utility::getStruct(struct.target, "targetname");
    drone function_ec33665e633e73f0(struct.origin);
  }
}

function private function_ec33665e633e73f0(var_b1dd718a8fbb3c1c, fly_speed = 10) {
  drone = self;
  drone rotateTo(vectortoangles((var_b1dd718a8fbb3c1c[0], var_b1dd718a8fbb3c1c[1], drone.origin[2]) - drone.origin), 0.5);
  wait 0.5;
  v_diff = vectorNormalize(var_b1dd718a8fbb3c1c - drone.origin);
  var_d90c62a13a1d87e6 = vectordot(v_diff, anglesToForward(drone.angles));
  var_999d2f0daa335631 = vectordot(v_diff, anglestoright(drone.angles));
  cross = vectorcross(v_diff, (0, 0, 1));
  move_time = distance(drone.origin, var_b1dd718a8fbb3c1c) / fly_speed;
  accel_time = move_time * drone.var_c48a311adb63f5da / 100;
  var_af19742ed09a0a72 = move_time * drone.var_7a09c045385eacee / 100;
  yawangle = vectortoangles(var_b1dd718a8fbb3c1c - drone.origin)[1];
  drone moveTo(var_b1dd718a8fbb3c1c, move_time, accel_time, var_af19742ed09a0a72);

  if(length(cross) <= 0.1) {
    yawangle = drone.angles[1];
    drone rotateTo((0, yawangle, 0), accel_time);
  } else {
    drone rotateby((30 * var_d90c62a13a1d87e6, 0, 30 * var_999d2f0daa335631), accel_time);
  }

  wait move_time;
  drone rotateTo((0, yawangle, 0), var_af19742ed09a0a72);
  wait var_af19742ed09a0a72;
}

function function_fdd5b4c27ba17b79(scale = "light", duration = 0.5, players = level.players) {
  namespace_a350a26c6d662a6a::function_9ac30cec520d32b6(scale, duration, undefined, players, undefined, undefined, 1);
}

function function_4ec71c3da6905745() {
  self notify(#"hash_b89e13453dbe2060");
  self endon(#"hash_b89e13453dbe2060");
  scene_struct = utility::getStruct("struct_scene_ambient_drone", "targetname");

  if(isDefined(scene_struct)) {
    scene_struct thread scene::play();
    level thread namespace_2e934bd8682aa640::function_3000468f399a5b2d();
    level utility::flag_wait("flag_void_1_bink_done");
    scene_struct scene::stop();
  }
}

function function_d05a0e33c28b8063(origin) {
  self notify(#"hash_6971f9aac71d7192");
  self endon(#"hash_6971f9aac71d7192");
  level endon(#"hash_86df7ddbf33d3ea4");

  while(true) {
    foreach(player in level.players) {
      player predictstreamposuntilcleared(origin);
    }

    waitframe();
  }
}

function function_764ab44db9a7fa96(activity_instance, var_5af01301985e0214, structname, var_a358f253741006e2, var_b3b65227e010c7f3, var_f4137d46cfd7ab62 = 1, var_1a8526972769667c) {
  var_dfbb5db58a63738d = activity_instance function_70674852bcdd6cd3(structname, var_a358f253741006e2, &"sat_ob_story_missions/virgo_interact_echo", undefined, undefined, (0, 0, -16));

  if(!isDefined(var_dfbb5db58a63738d.origin)) {
    return;
  }

  level thread function_d05a0e33c28b8063(ob_story_mission_utils::function_d1036f8fc4599286(var_5af01301985e0214)[0].origin);
  level utility::flag_wait(var_a358f253741006e2);
  level thread function_fdd5b4c27ba17b79("light");
  coop::function_164d95b45992525({
    #triggerradius: var_1a8526972769667c, #var_30215d8ee868ab1b: 5, #var_cd36d07b9fd39207: var_f4137d46cfd7ab62, #var_9172157ef0919145: 0, #Initiator: level.var_6bec893c892ba40c
  });
  groundorigin = getgroundposition(var_dfbb5db58a63738d.origin, 0);
  structangles = var_dfbb5db58a63738d.angles;
  playerorigin = groundorigin + anglesToForward(structangles) * 100;
  playerangles = structangles + (0, 180, 0);

  foreach(player in level.players) {
    player clearpredictedstreampos();
    player coop::function_bc948fc39bbbb4bc(1, "echo_fragment", 0);

    if(player.sessionstate == "playing") {
      player setOrigin(playerorigin);
      player setplayerangles(playerangles);
    }

    pbgpostfxbundlestart(player, %"sat_ob_cradle_portal_in");
    player lerpfovbypreset("hellstorm_missile_zoom_out");
  }

  wait 0.3;

  foreach(player in level.players) {
    player lerpfovbypreset("hellstorm_missile_zoom_in");
  }

  wait 0.25;
  structs = ob_story_mission_utils::function_d1036f8fc4599286(var_5af01301985e0214);
  level coop::function_dd1f5272db910886("sat_virgo_cradle_wormhole_transition", {
    #timeout: 1, #var_44c84d5e4144e704: 1, #var_6365704237b3e0fc: "white", #var_17e6d63e925355f9: "none", #var_f30dcea9829795ca: 1, #countdown: 0, #skip: 0, #flag: var_b3b65227e010c7f3, #structs: structs
  });

  foreach(player in level.players) {
    player lerpfovbypreset("default_200ms");
    pbgpostfxbundlestart(player, %"sat_ob_cradle_portal_out");
  }

  wait 0.25;

  foreach(player in level.players) {
    player coop::function_bc948fc39bbbb4bc(0, "echo_fragment");
  }

  level notify(#"hash_86df7ddbf33d3ea4");
}

function function_a3d301fb23f69fa2() {
  struct = utility::getStruct("struct_crashsite_ability_case", "targetname");

  if(isDefined(struct)) {
    thread namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(struct.origin, "super_war_machine", "super_active_camo", #"default", struct.angles, undefined, 1);
  }
}

function function_9f5a4a38ccd4c7a3() {
  struct = utility::getStruct("struct_garden_ability_case", "targetname");

  if(isDefined(struct)) {
    thread namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(struct.origin, "super_teleport", "super_portal_summon", #"tactical", struct.angles, undefined, 1);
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

function function_4d8d0c30eb33cc73() {
  assert(isthreaded());
  level utility::exploder("fx_carrier_intro");
}

function function_5585684359fbcac0() {
  self waittill(#"hash_33d7f8b16bfb9976");
  playFX(level._effect["cradle_bamf"], self.origin);
}

function function_dbc4595e2e99750() {
  var_dcc9d3f2a89ed042 = getEntArray("trig_multiple_fire", "targetname");

  foreach(var_3ce10107c23a451 in var_dcc9d3f2a89ed042) {
    var_3ce10107c23a451 thread function_156209604ef1c553();
  }
}

function function_156209604ef1c553() {
  while(true) {
    self waittill(#"trigger", ent);

    if(isPlayer(ent)) {
      ent dodamage(12, ent.origin, ent, ent, "MOD_FIRE");
      ent playRumbleOnEntity("damage_heavy");
      playsoundatpos(ent.origin, #"hash_e154b3219b4ef628");
      wait 0.5;
    }
  }
}

function function_b8af5219aca805ba() {
  foreach(player in level.players) {
    if(player.inlaststand) {
      player laststand::function_75e6bc3d39e1f2bb(player, "last_stand_revived");
    }
  }
}

function function_f8c90a6db244c560(scene_struct, var_101bc5e990568fd3) {
  waitframe();
  ent = scene_struct scene::get_entity(var_101bc5e990568fd3);
  ent.team = level.players[0].team;
  level notify(#"hash_323ddea58a826636", ent.team, [ent]);
}

function function_5014ebb9978c03b2(var_1bb1f29fb2e8e4cb, var_9f254670dddc6ae5, hint_string) {
  foreach(player in level.players) {
    player thread function_baf8c50f9eb7cb60(var_1bb1f29fb2e8e4cb, var_9f254670dddc6ae5, hint_string);
  }
}

function function_baf8c50f9eb7cb60(var_1bb1f29fb2e8e4cb, var_9f254670dddc6ae5, hint_string) {
  player = self;
  self endon(#"death");
  self endon(#"disconnect");
  var_7914e699d956feed = 0;

  while(!level utility::flag(var_1bb1f29fb2e8e4cb) && !var_7914e699d956feed) {
    weapons = player getweaponslistall();

    foreach(item in weapons) {
      if(issubstr(item.basename, var_9f254670dddc6ae5)) {
        player thread function_f057eb8eb57396ba("virgo_hint_" + var_9f254670dddc6ae5, hint_string);
        var_7914e699d956feed = 1;
        break;
      }
    }

    wait 0.1;
  }
}

function function_f057eb8eb57396ba(hint_ref, hint_string) {
  self notify(#"hash_423f107297a98765");
  self endon(#"hash_423f107297a98765");
  thread hints::function_877f39954b831832(hint_ref, hint_string, 4);
}

function function_cc6d564ea2eb6880() {
  wait 4;

  foreach(player in level.players) {
    player thread function_b2bc9839552385c9();
  }
}

function function_b2bc9839552385c9() {
  self endon(#"death");
  self endon(#"disconnect");
  var_b051061169e4a1ea = 0;

  while(!supers_mp::issuperready()) {
    waitframe();
  }

  if(utility::is_player_gamepad_enabled()) {
    thread function_f057eb8eb57396ba("virgo_hint_annihilator", &"sat_ob_story_missions/virgo_annihilator_hint_gamepad");
    return;
  }

  thread function_f057eb8eb57396ba("virgo_hint_annihilator", &"sat_ob_story_missions/virgo_annihilator_hint");
}

function function_b9f55012c46396c2(struct, radius = 1024) {
  function_fdd5b4c27ba17b79("heavy");
  wait 1;
  struct namespace_83b3fe93c7a4b9b4::function_f50a10314e72caa1();
  struct namespace_83b3fe93c7a4b9b4::function_66e81c3fd801351d();
  circle = function_52654c12f38e0189(struct.origin, radius);
  playFX(level._effect["enemy_death_cleanup"], struct.origin);
  level.var_4275bb4a33aafde3 = mp_agent::spawnnewagentaitype("sat_ob_enemy_basic_soldier", struct.origin, struct.angles, "team_hundred_ninety");
  level.var_4275bb4a33aafde3 setModel("body_c_sat_usa_pl_black_horde_sp");

  if(isDefined(level.var_4275bb4a33aafde3.headmodel)) {
    level.var_4275bb4a33aafde3 detach(level.var_4275bb4a33aafde3.headmodel);
  }

  level.var_4275bb4a33aafde3 attach("head_c_sat_usa_pl_black_base_cradle");
  level.var_4275bb4a33aafde3.headmodel = "head_c_sat_usa_pl_black_base_cradle";
  level.var_4275bb4a33aafde3.maxhealth = 15000;
  level.var_4275bb4a33aafde3.health = 15000;
  level.var_d084144714e08adc = spawnStruct();
  level.var_d084144714e08adc.health = level.var_4275bb4a33aafde3.health;
  level.var_d084144714e08adc.maxhealth = level.var_4275bb4a33aafde3.maxhealth;

  foreach(player in level.players) {
    player ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_harper", level.var_d084144714e08adc);
  }

  level.var_4275bb4a33aafde3 function_61f50ce8f428bf0d();

  if(isDefined(circle.mapcircle)) {
    circle game_utility::questcircle_delete();
  }

  circle delete();

  foreach(player in level.players) {
    player ob_story_mission_utils::function_3b2d60bb28baec16();
  }

  function_fdd5b4c27ba17b79("heavy");
}

function function_61f50ce8f428bf0d() {
  self endon(#"death");

  while(true) {
    self waittill(#"damage");
    level callback::callback("on_boss_progress_updated", {
      #maxhealth: self.maxhealth, #health: self.health
    });
  }
}