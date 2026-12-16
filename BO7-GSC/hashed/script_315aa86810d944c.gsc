/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_315aa86810d944c.gsc
*********************************************/

#using script_18c2f6d91cbc576a;
#using script_1c6bb6c699d4cbdc;
#using script_1e4b34c6e2079318;
#using script_22f61a68d5c6190b;
#using script_3aef13b8bdda78d2;
#using script_49e4a4c208f44b76;
#using script_4ca4a30b15eb95bb;
#using script_4f7cbc7a2a2ba890;
#using script_4f9ce8d249a99f4a;
#using script_50689c1d9e3ef00a;
#using script_5305dc48048e0b08;
#using script_56e2519a4d33f9a2;
#using script_6995a3eb7d571a9f;
#using script_728c42c3a24edb82;
#using script_762e73cd6088bff;
#using scripts\anim\shared;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\swim_common;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\ai_behavior;
#using scripts\mp\mp_agent;

#namespace namespace_ea83ef75335221dd;

function function_4a78a434bc9d818c(dvarname, dvarvalue) {
  return dvarname;
}

function isdevbuild() {
  return true;

  return false;
}

function function_768d305ebadbe8fb(duration_seconds, var_40c11cec962a8a3 = undefined, var_51c617130de176a9 = undefined) {
  zone = spawnStruct();
  zone.duration_seconds = duration_seconds;
  zone.var_40c11cec962a8a3 = var_40c11cec962a8a3;
  zone.var_51c617130de176a9 = var_51c617130de176a9;
  return zone;
}

function function_6ab87ad1143eed0b(zone_info_array) {
  if(zone_info_array.size > 0) {
    var_ea589ffd0987ac8b = zone_info_array[0].duration_seconds;

    for(i = 1; i < zone_info_array.size; i++) {
      var_ea589ffd0987ac8b = var_ea589ffd0987ac8b << 5 | zone_info_array[i].duration_seconds;
    }

    var_ea589ffd0987ac8b = var_ea589ffd0987ac8b << 5 | zone_info_array.size;
    setomnvar("ui_benchmark_create_zones", var_ea589ffd0987ac8b);
  }
}

function function_424726511ca50e8a(player, zone_info_array) {
  if(!player) {
    return;
  }

  player endon(#"disconnect");

  for(i = 0; i < zone_info_array.size; i++) {
    if(isDefined(zone_info_array[i].var_40c11cec962a8a3)) {
      thread[[zone_info_array[i].var_40c11cec962a8a3]](zone_info_array[i].duration_seconds, player);
    }

    function_87f27a2fe82b85da(i, zone_info_array[i].duration_seconds);
    wait zone_info_array[i].duration_seconds;

    if(isDefined(zone_info_array[i].var_51c617130de176a9)) {
      thread[[zone_info_array[i].var_51c617130de176a9]](player);
    }
  }
}

function function_87f27a2fe82b85da(zone_index, var_59a74273cb1b40cf) {
  setomnvar("benchmark_zone_change", (zone_index << 8) + var_59a74273cb1b40cf);
}

function function_a4f2152b5f2cf03c() {
  if(isDefined(level.black_overlay)) {
    return level.black_overlay;
  }

  black_overlay = newhudelem();
  black_overlay.x = 0;
  black_overlay.y = 0;
  black_overlay setshader("black", 640, 480);
  black_overlay.alignx = "left";
  black_overlay.aligny = "top";
  black_overlay.sort = 1;
  black_overlay.horzalign = "fullscreen";
  black_overlay.vertalign = "fullscreen";
  black_overlay.foreground = 1;
  level.black_overlay = black_overlay;
  return level.black_overlay;
}

function function_1575e6db0bcbad11(time_seconds) {
  black_overlay = function_a4f2152b5f2cf03c();

  if(time_seconds <= 0) {
    black_overlay.alpha = 1;
    return;
  }

  black_overlay.alpha = 0;
  black_overlay fadeovertime(time_seconds);
  black_overlay.alpha = 1;
}

function function_157210286b7849ce(time_seconds) {
  black_overlay = function_a4f2152b5f2cf03c();

  if(time_seconds <= 0) {
    black_overlay.alpha = 0;
    return;
  }

  black_overlay.alpha = 1;
  black_overlay fadeovertime(time_seconds);
  black_overlay.alpha = 0;
}

function function_2c03773097b86c22(player_rig = undefined) {
  if(!isDefined(level.player)) {
    assertmsg("<dev string:x24>");
    return;
  }

  level.player swim_common::function_6c0a071348a7629b();
  level.player playlocalsound("mvmt_swim_plunging_plr_fast");

  if(isDefined(player_rig)) {
    playFXOnTag(utility::getfx("swim_enter_water"), player_rig, "tag_camera");
  } else {
    playFXOnTag(utility::getfx("swim_enter_water"), level.player, "tag_eye");
  }

  level.player childthread swim_common::function_51208b2efbedb7b3();
  level.player childthread swim_common::playerswimming();
  level.player setclientomnvar("swim_under_water", level.player.swim.underwater);
}

function function_c1c32536f7a7b08d(player_rig = undefined) {
  if(!isDefined(level.player)) {
    assertmsg("<dev string:x24>");
    return;
  }

  level.player swim_common::function_b44a6c747454efce();
  level.player playlocalsound("mvmt_swim_surfacing_plr_sprint_gasping");

  if(isDefined(player_rig)) {
    playFXOnTag(utility::getfx("swim_exit_water"), player_rig, "tag_camera");
  } else {
    playFXOnTag(utility::getfx("swim_exit_water"), level.player, "tag_eye");
  }

  level.player childthread swim_common::function_1fcc272380ba6e7b();
  level.player childthread swim_common::function_1d34a8e960ba182d();
  level.player setclientomnvar("swim_under_water", level.player.swim.underwater);
}

function playerexitwater(player_rig) {
  if(!isDefined(level.player)) {
    assertmsg("<dev string:x24>");
    return;
  }

  level.player playlocalsound("mvmt_swim_exitwater_plr");
}

function function_9d0c19a37c65e7b8(var_a2e42d5911e22bce, percentage, time_seconds) {
  if(isdedicatedserver()) {
    return;
  }

  level endon(#"game_ended");
  level.player endon(#"death_or_disconnect");
  percentage = clamp(percentage, 0, 1);
  time_seconds = max(time_seconds, 0);
  var_511c5caf4131f2f2 = var_a2e42d5911e22bce * percentage;

  if(time_seconds <= 0) {
    setDvar(@ "r_fogheightmapfade", var_511c5caf4131f2f2);
    return;
  }

  var_d66093548fd710cf = getdvarfloat(@ "r_fogheightmapfade");
  var_c369eabf0cda27fa = var_d66093548fd710cf;
  start_time = gettime();
  end_time = start_time + time_seconds * 1000;

  while(gettime() < end_time) {
    var_c369eabf0cda27fa = math::lerp(var_d66093548fd710cf, var_511c5caf4131f2f2, gettime() / end_time);
    setDvar(@ "r_fogheightmapfade", var_c369eabf0cda27fa);

    printtoscreen2d(400, 500, "<dev string:x3f>" + var_c369eabf0cda27fa, (1, 0, 0), 1.5, 1);

    waitframe();
  }

  setDvar(@ "r_fogheightmapfade", var_511c5caf4131f2f2);
}

function function_dd5bd0d8de316d61(player_rig) {
  setomnvar("ui_benchmark_show_weapon_reticle", 1);
}

function function_dcc9df71435841da(player_rig) {
  setomnvar("ui_benchmark_show_weapon_reticle", 0);
}

function function_8c760061f967230c(player_rig) {
  if(!isDefined(level.player)) {
    return;
  }

  level.player lerpfov(65, 0.05);
  setglobalsoundcontext("ads", "", 0.1);
}

function function_f54e4f773b7d8e39(player_rig) {
  if(!isDefined(level.player)) {
    return;
  }

  level.player lerpfov(70, 0.05);
  setglobalsoundcontext("ads", "on", 0.1);
}

function function_bbd5e9a9fc65bd91(var_daf0ffa89c867c9f, time_seconds) {
  if(getdvarint(@ "hash_e1311698a7df7122") == 1) {
    return;
  }

  function_f9d0dfe3ff7db515();
  level.var_d84ed83c42dc5cfc = var_daf0ffa89c867c9f;
  function_592878987c62a1a9(var_daf0ffa89c867c9f, time_seconds * 1000);
}

function function_f9d0dfe3ff7db515() {
  if(isDefined(level.var_d84ed83c42dc5cfc)) {
    hwconfiguratorremoveasset(level.var_d84ed83c42dc5cfc);
    level.var_d84ed83c42dc5cfc = undefined;
  }
}

function function_4fdb6b453eec8705(callbackfunction, player) {
  if(!isDefined(level.endgamecallbacks)) {
    level.endgamecallbacks = [];
  }

  level.endgamecallbacks[level.endgamecallbacks.size] = callbackfunction;

  if(!level.var_bebc4c484993c9f8) {
    level.var_bebc4c484993c9f8 = 1;
    thread function_c7f5e98c3dd76be8(player);
  }
}

function function_1213863ac8d76692() {
  return getdvarint(@ "hash_71a71ac17d1fc665", 0) == 1;
}

function function_47dbd9fd27e108cb() {
  setDvar(@ "hash_c11db9baa9e5bc9b", 1);
  setDvar(@ "scr_skip_infils", 1);
  setDvar(@ "scr_game_graceperiod", 0);
  setDvar(@ "scr_game_matchstarttime", 0);
  setDvar(@ "scr_game_disableannouncer", 1);
  setDvar(@ "hash_2a4f08bc79265550", 1);
  setDvar(@ "player_sustainammo", 1);
  level.blocknukekills = 1;
  level.nosuspensemusic = 1;
}

function spawnnuke(player, var_468233604538850d, var_d0a9d177707a4448, var_f3f2c6fe6f05a8f7) {
  nuke_streakinfo = killstreak_utility::createstreakinfo("nuke_multi", player);
  nuke_streakinfo.streakname = "nuke_multi";
  nuke_streakinfo.debug_state = "begin_use";
  nuke_streakinfo.var_9065341eff512952 = 1;
  nuke_streakinfo.var_9d7850c81d7e0d81 = 1;
  nuke_streakinfo.var_30a453e5257cf0c8 = 1;
  nuke_streakinfo.mpstreaksysteminfo = killstreaks::createstreakitemstruct(nuke_streakinfo.streakname);
  player nuke::nuke_start(nuke_streakinfo, 0, var_468233604538850d, var_d0a9d177707a4448, 0, var_f3f2c6fe6f05a8f7, "nuke_multi_mp", level.streakglobals.streakbundles["nuke_multi"]);
}

function function_58455b481846aefc(guititle, path, commandcallback, var_550c32cdc941b8a9) {
  if(!isDefined(level.var_aa91986a8293701)) {
    level.var_aa91986a8293701 = [];
  }

  if(path[path.size - 1] != "<dev string:x52>") {
    path += "<dev string:x52>";
  }

  if(!isDefined(commandcallback)) {
    commandcallback = &function_c54873b2989b59d6;
  }

  command_struct = spawnStruct();
  command_struct.guititle = guititle;
  command_struct.path = path;
  command_struct.commandcallback = commandcallback;
  command_struct.var_550c32cdc941b8a9 = var_550c32cdc941b8a9;

  if(!isDefined(level.var_aa91986a8293701[path])) {
    level.var_aa91986a8293701[path] = [];
  }

  var_610ca93c4950914b = level.var_aa91986a8293701[path].size;
  level.var_aa91986a8293701[path][var_610ca93c4950914b] = command_struct;
}

function function_abeeb86ec4c08184(player) {
  if(!isDefined(level.var_aa91986a8293701)) {
    return;
  }

  var_dcffa07e1fd2af01 = [];

  foreach(pathkey, var_c4f09f13815dea45 in level.var_aa91986a8293701) {
    devgui::function_9082edeb5db93280(pathkey);

    foreach(command_struct in var_c4f09f13815dea45) {
      var_a8826da8026e2788 = command_struct.guititle;

      if(isDefined(command_struct.var_550c32cdc941b8a9)) {
        shortcut_struct = spawnStruct();
        shortcut_struct.var_691337767d0abefb = 0;
        shortcut_struct.var_550c32cdc941b8a9 = command_struct.var_550c32cdc941b8a9;
        shortcut_struct.commandcallback = command_struct.commandcallback;
        var_dcffa07e1fd2af01[var_dcffa07e1fd2af01.size] = shortcut_struct;
        key_strings = "<dev string:x54>";

        for(i = 0; i < command_struct.var_550c32cdc941b8a9.size; i++) {
          key_strings += command_struct.var_550c32cdc941b8a9[i] + "<dev string:x55>";
        }

        var_a8826da8026e2788 = key_strings + command_struct.guititle;
        shortcut_struct.var_5a1cd2fad065c0a9 = var_a8826da8026e2788;
      }

      devgui::function_502a7d5e4d9dfa5b(var_a8826da8026e2788, command_struct.guititle, command_struct.commandcallback);
    }

    devgui::function_77df7fe7dd273e10();
  }

  level.var_aa91986a8293701 = undefined;
  thread function_2fe2778f08edd219(player, var_dcffa07e1fd2af01);
}

function private function_2fe2778f08edd219(player, var_768c139125d5765b) {
  level endon(#"game_ended");
  player endon(#"disconnect");

  if(!isDefined(var_768c139125d5765b) || var_768c139125d5765b.size == 0) {
    return;
  }

  var_5a6e1fbe8a4d4895 = 20;
  var_8faad59c20e1bdb4 = 30;

  for(;;) {
    var_6b4bf35a7d2f1c2 = 400;

    foreach(shortcut_struct in var_768c139125d5765b) {
      if(isDefined(shortcut_struct.var_5a1cd2fad065c0a9)) {
        printtoscreen2d(var_5a6e1fbe8a4d4895, var_6b4bf35a7d2f1c2, shortcut_struct.var_5a1cd2fad065c0a9, (0, 1, 0), 1.2, 1);
        var_6b4bf35a7d2f1c2 += var_8faad59c20e1bdb4;
      }

      var_324ad4f4bcd84bc6 = 0;

      if(isDefined(shortcut_struct.var_550c32cdc941b8a9)) {
        for(i = 0; i < shortcut_struct.var_550c32cdc941b8a9.size; i++) {
          if(player buttonPressed(shortcut_struct.var_550c32cdc941b8a9[i])) {
            var_324ad4f4bcd84bc6 = 1;
            continue;
          }

          var_324ad4f4bcd84bc6 = 0;
          break;
        }
      }

      if(var_324ad4f4bcd84bc6) {
        if(!shortcut_struct.var_691337767d0abefb && isDefined(shortcut_struct.commandcallback)) {
          [[shortcut_struct.commandcallback]]();
        }

        shortcut_struct.var_691337767d0abefb = 1;
        continue;
      }

      shortcut_struct.var_691337767d0abefb = 0;
    }

    waitframe();
  }
}

function private function_c54873b2989b59d6() {
  iprintlnbold("<dev string:x57>");
}

function function_a4e58f745509cd1d() {
  setDvar(function_4a78a434bc9d818c(@ "hash_71a71ac17d1fc665", 0), 1);
  adddebugcommand("<dev string:x71>");
}

function function_f935ed3c639215ed() {
  setDvar(function_4a78a434bc9d818c(@ "hash_71a71ac17d1fc665", 0), 0);
  adddebugcommand("<dev string:x71>");
}

function function_6f4cc32a47b35564() {
  adddebugcommand("<dev string:x7e>");
}

function private function_c7f5e98c3dd76be8(player) {
  while(true) {
    player waittill(#"luinotifyserver", msg);

    if(msg == "end_game") {
      break;
    }
  }

  if(isDefined(level.endgamecallbacks)) {
    for(i = 0; i < level.endgamecallbacks.size; i++) {
      thread[[level.endgamecallbacks[i]]](player);
    }
  }
}

function function_8cc9c9da58868fb2(player, entity, var_f4f8a2576734b3ee, wait_time, var_2428ad4b9aa93df5 = 0.5) {
  if(isDefined(entity)) {
    entity endon(#"death");
  }

  wait wait_time;

  if(soundexists(var_f4f8a2576734b3ee)) {
    neworigin = player.origin;

    if(isDefined(entity)) {
      playerorigin = player.origin;
      entityorigin = entity.origin;
      var_2428ad4b9aa93df5 = clamp(var_2428ad4b9aa93df5, 0, 1);
      neworigin = vectorlerp(playerorigin, entityorigin, var_2428ad4b9aa93df5);
    }

    playsoundatpos(neworigin, var_f4f8a2576734b3ee);
    return;
  }

  assertmsg("<dev string:x86>" + var_f4f8a2576734b3ee + "<dev string:x9b>");
}

function function_9c60fba11cd3395c(var_759a0e06cdaa6c68, wait_time, var_2428ad4b9aa93df5 = 0.5) {
  vo_struct = spawnStruct();
  vo_struct.alias = var_759a0e06cdaa6c68;
  vo_struct.wait_time = wait_time;
  vo_struct.percentage = var_2428ad4b9aa93df5;
  return vo_struct;
}

function function_8550afed58d9513c(player, name, origin, radius, triggercallback, var_d1731c1c5c658b97 = undefined, var_bbced3a4c056841 = 1, var_5c6cf7b8db65a693 = undefined) {
  level endon(#"game_ended");
  player endon(#"disconnect");
  trigger = spawn("trigger_radius", origin, 0, radius, radius);

  if(isDefined(var_d1731c1c5c658b97)) {
    var_d1731c1c5c658b97.trigger = trigger;
  }

  trigger.radius = radius;
  thread function_d5486cfc2d0aa2c5(trigger, player, triggercallback, var_bbced3a4c056841, var_5c6cf7b8db65a693);

  trigger.var_a3088ac5691cd3a1 = (1, 0, 0);
  thread function_9c0c21d25d0722c7(player, trigger, name, origin, radius, var_bbced3a4c056841);
}

function private function_d5486cfc2d0aa2c5(trigger, player, triggercallback, var_bbced3a4c056841, var_5c6cf7b8db65a693 = undefined) {
  trigger endon(#"delete");
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");

  for(;;) {
    trigger waittill(#"trigger", ent);

    if(isPlayer(ent) && ent == player) {
      trigger notify(#"hash_8def5d570f0f106", player);

      trigger.var_a3088ac5691cd3a1 = (0, 1, 0);

      if(isDefined(var_5c6cf7b8db65a693)) {
        thread[[triggercallback]](player, var_5c6cf7b8db65a693);
      } else {
        thread[[triggercallback]](player);
      }

      if(var_bbced3a4c056841) {
        trigger delete();
      } else {
        thread function_e1e99f170ff0908b(player, trigger, triggercallback, var_5c6cf7b8db65a693);
      }

      break;
    }
  }
}

function private function_e1e99f170ff0908b(player, trigger, triggercallback, var_5c6cf7b8db65a693 = undefined) {
  trigger endon(#"delete");
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  playerradius = player physics_getcharactercollisioncapsule()["radius"];

  for(;;) {
    var_3046415a82974a3 = distance(trigger.origin, player.origin);

    if(var_3046415a82974a3 > playerradius + trigger.radius + 5) {
      trigger.var_a3088ac5691cd3a1 = (1, 0, 0);

      thread function_d5486cfc2d0aa2c5(trigger, player, triggercallback, 0, var_5c6cf7b8db65a693);
      break;
    }

    waitframe();
  }
}

function function_2544b8c262fb0f68() {
  setomnvarforallclients("post_game_state", 0);
  function_1575e6db0bcbad11(1);
  wait 1.2;
  setomnvar("ui_show_benchmark_report", 1);
}

function function_1d4329e5a1e40b20(var_a24e09134b4e72) {
  if(isDefined(level.var_6a29bf5ccb6a9fe5) && level.var_6a29bf5ccb6a9fe5.size > 0) {
    assertmsg("<dev string:xaf>");
    return;
  }

  level.var_5a7122875ed48e7f = [];
  level.var_6a29bf5ccb6a9fe5 = [];
  level.var_90c5504ae27dcda9 = [];
  level.var_a8589eb8e39aee9 = 0;

  level.var_9812c0e87e1960c6 = [];

  foreach(enemy_group, enemy_array in var_a24e09134b4e72) {
    level.var_9812c0e87e1960c6[string(enemy_group)] = 0;

    var_a26a91ae80135418 = 0;

    foreach(struct_array in enemy_array) {
      if(struct_array.size > 0 && !struct_array[0].non_player_death) {
        struct_array[0].var_a26a91ae80135418 = var_a26a91ae80135418;
        var_a26a91ae80135418++;
      }

      for(j = 0; j < struct_array.size; j++) {
        struct = struct_array[j];

        if(j + 1 < struct_array.size) {
          struct.target = struct_array[j + 1].targetname;
        }
      }
    }
  }

  var_fca64981f6a15d77 = [];

  foreach(group, enemy_struct_array in var_a24e09134b4e72) {
    var_fca64981f6a15d77[group] = [];

    foreach(struct_array in enemy_struct_array) {
      var_fca64981f6a15d77[group][var_fca64981f6a15d77[group].size] = struct_array[0];
    }
  }

  level.var_6a29bf5ccb6a9fe5 = var_fca64981f6a15d77;
}

function function_1d8f6f11879b79a5(targetname, origin, angles, non_player_death = 0, var_ac7168b74c37be45 = 0, var_24f5ddfc05b0982 = "stand", movement_speed = 160, var_dcf81d3c8cf60ba9 = &basic_agent, var_11768ca889e2609e = undefined) {
  script_struct = spawn("script_origin", origin);
  script_struct.targetname = targetname;
  script_struct.origin = origin;
  script_struct.angles = angles;
  script_struct.goalradius = 3;
  script_struct.modelscale = "1";
  script_struct.script_parameters = var_24f5ddfc05b0982;
  script_struct.script_forcegoal = 1;
  script_struct.var_ac7168b74c37be45 = var_ac7168b74c37be45;
  script_struct.non_player_death = non_player_death;
  script_struct.movement_speed = movement_speed;

  if(non_player_death) {
    script_struct.var_a26a91ae80135418 = -1;
  } else {
    script_struct.var_a26a91ae80135418 = -9999;
  }

  script_struct.var_dcf81d3c8cf60ba9 = var_dcf81d3c8cf60ba9;
  script_struct.var_11768ca889e2609e = var_11768ca889e2609e;
  return script_struct;
}

function function_e1dbf0f401a5e201(targetname, body_model = undefined, head_model = undefined, hat_model = undefined) {
  assert(isDefined(targetname));
  var_fca64981f6a15d77 = level.var_6a29bf5ccb6a9fe5[targetname];

  if(!isDefined(var_fca64981f6a15d77) || var_fca64981f6a15d77.size == 0) {
    assertmsg("<dev string:xdf>" + targetname);
    return;
  }

  var_12fecbbf66ea0686 = undefined;
  var_d6b651ee3c4dd919 = -1;
  enemy_struct_array = [];

  foreach(agentstruct in var_fca64981f6a15d77) {
    agent = undefined;

    if(isDefined(agentstruct.var_dcf81d3c8cf60ba9)) {
      agent = [[agentstruct.var_dcf81d3c8cf60ba9]](agentstruct, body_model, head_model, hat_model);
    } else {
      agent = basic_agent(agentstruct, body_model, head_model, hat_model);
    }

    if(isDefined(agentstruct.var_11768ca889e2609e)) {
      thread function_8cc9c9da58868fb2(level.player, agent, agentstruct.var_11768ca889e2609e.alias, agentstruct.var_11768ca889e2609e.wait_time, agentstruct.var_11768ca889e2609e.percentage);
    }

    agent.var_a26a91ae80135418 = agentstruct.var_a26a91ae80135418;
    agent.var_e404556cbd0d36fd = &function_2d459ce49ce8b45e;
    level.var_90c5504ae27dcda9[level.var_90c5504ae27dcda9.size] = agent;

    if(isDefined(agentstruct.target) || agent.var_fde0289221b9b9cd) {
      agent.ignoreme = 1;
      agent.ignoreall = 1;
    }

    if(!isDefined(agentstruct.modelscale)) {
      agentstruct.modelscale = "1";
    }

    if(!isDefined(agentstruct.goalradius)) {
      agentstruct.goalradius = 3;
    }

    if(!isDefined(agentstruct.var_ac7168b74c37be45) || agentstruct.var_ac7168b74c37be45 < 0) {
      agentstruct.var_ac7168b74c37be45 = 0;
    }

    utility::delaythread(agentstruct.var_ac7168b74c37be45, &function_922b6e5e519c6302, agent, agentstruct);

    thread function_dc39bc4458611a3f(agent, agentstruct.var_a26a91ae80135418);

    enemy_struct_array[enemy_struct_array.size] = agentstruct;
    agentstruct.enemy_ref = agent;
    thread function_5b4ddf719f1a4604(agent, agentstruct);

    if(agentstruct.var_a26a91ae80135418 != -1 && agentstruct.var_a26a91ae80135418 >= var_d6b651ee3c4dd919) {
      var_d6b651ee3c4dd919 = agentstruct.var_a26a91ae80135418;
      var_12fecbbf66ea0686 = agent;
    }
  }

  if(isDefined(var_12fecbbf66ea0686)) {
    level.var_5a7122875ed48e7f[level.var_5a7122875ed48e7f.size] = enemy_struct_array;
    thread function_1e1cda259caa52be(var_12fecbbf66ea0686);
  }
}

function basic_agent(agentstruct, body_model = undefined, head_model = undefined, hat_model = undefined) {
  agent = mp_agent::spawnnewagentaitype(level.var_178a5d26de1a42ca.var_d6febfefd8e549a5 ? level.var_178a5d26de1a42ca.var_d6febfefd8e549a5 : "enemy_mp_benchmark_base", agentstruct.origin, agentstruct.angles);
  agent.health = 1;
  agent.disablebulletwhizbyreaction = 1;
  agent setcanusecover(0);
  agent.var_410b2aed39fa6f40 = 0;
  agent.disabledodge = 1;
  agent.aggressivemode = 0;
  agent.favoriteenemy = level.player;
  agent.allowlongdeath = 0;
  agent.var_1bf926518b0cb33 = 1;
  agent utility::set_movement_speed(agentstruct.movement_speed);
  function_95efd1fa46b6e839(agent, body_model, head_model, hat_model);
  return agent;
}

function function_50caa57b4077d26f(origin, angles, var_dc2b082141996a1, body_model = undefined, head_model = undefined, hat_model = undefined) {
  agent = mp_agent::spawnnewagentaitype(level.var_178a5d26de1a42ca.var_d6febfefd8e549a5 ? level.var_178a5d26de1a42ca.var_d6febfefd8e549a5 : " enemy_mp_benchmark_base", origin, angles);

  if(!isDefined(agent)) {
    assertmsg("<dev string:x11b>");
    return;
  }

  if(var_dc2b082141996a1) {
    agent shared::dropaiweapon();
  }

  agent enabletraversals(0);
  agent.dontevershoot = 1;
  agent.bt.cannotmelee = 1;
  agent utility::set_movement_speed(0);
  agent enabletraversals(0);
  agent allowedstances("stand");
  agent.aggressivemode = 0;
  agent function_2ef9eb3349906d00(600);
  agent.favoriteenemy = undefined;
  agent.ignoreme = 1;
  agent.ignoreall = 1;
  agent.disablebulletwhizbyreaction = 1;
  agent setcanusecover(0);
  agent.var_410b2aed39fa6f40 = 0;
  agent.disabledodge = 1;
  agent.scripted_mode = 1;
  function_95efd1fa46b6e839(agent, body_model, head_model, hat_model);
  return agent;
}

function private function_95efd1fa46b6e839(agent, body_model = undefined, head_model = undefined, hat_model = undefined) {
  if(isDefined(head_model)) {
    if(isDefined(agent.headmodel)) {
      agent detach(agent.headmodel);
      agent.headmodel = undefined;
    }

    agent attach(head_model, "", 1);
    agent.headmodel = head_model;
  }

  if(isDefined(hat_model)) {
    if(isDefined(agent.hatmodel)) {
      agent detach(agent.hatmodel);
      agent.hatmodel = undefined;
    }

    agent attach(hat_model, "", 1);
    agent.hatmodel = hat_model;
  }

  if(isDefined(body_model)) {
    agent setModel(body_model);
  }
}

function function_db2483a05fc6044(weapon_model) {
  if(!level.player) {
    return;
  }

  if(level.var_5a7122875ed48e7f.size == 0) {
    assertmsg("<dev string:x151>");
    return;
  }

  var_93cafb300142975e = level.var_5a7122875ed48e7f[0];
  var_d46dcd6cc51dde2e = undefined;

  foreach(enemy_struct in var_93cafb300142975e) {
    if(!isDefined(enemy_struct)) {
      assertmsg("<dev string:x1a9>");
      continue;
    }

    if(isDefined(enemy_struct.var_a26a91ae80135418) && enemy_struct.var_a26a91ae80135418 != -9999) {
      if(enemy_struct.var_a26a91ae80135418 == level.var_a8589eb8e39aee9) {
        var_d46dcd6cc51dde2e = enemy_struct.enemy_ref;
        break;
      }

      continue;
    }

    assertmsg("<dev string:x1e9>");
  }

  if(isDefined(var_d46dcd6cc51dde2e)) {
    if(utility::is_dead_or_dying(var_d46dcd6cc51dde2e)) {
      assertmsg("<dev string:x250>");
    }

    var_e517d624d60cca44 = level.player.origin + (0, 0, 35);
    var_66461fac64a62564 = utility::getfx("vfx_muzzle_flash");

    if(isDefined(weapon_model) && isDefined(var_66461fac64a62564) && var_66461fac64a62564 != 0) {
      if(modelhastag(weapon_model.model, "tag_flash")) {
        playFXOnTag(var_66461fac64a62564, weapon_model, "tag_flash");
        var_e517d624d60cca44 = weapon_model gettagorigin("tag_flash");
      } else {
        playFX(var_66461fac64a62564, var_e517d624d60cca44);
      }
    }

    var_aed8dd86fcf9016f = var_d46dcd6cc51dde2e gettagorigin("tag_eye");

    if(isDefined(level.var_178a5d26de1a42ca.player_weapon)) {
      magicbullet(level.var_178a5d26de1a42ca.player_weapon, var_e517d624d60cca44, var_aed8dd86fcf9016f, level.player, undefined, undefined, 1, 1);
    }

    thread utility::draw_line_for_time(var_e517d624d60cca44, var_aed8dd86fcf9016f, 0, 1, 0, 3);

    isenemydead = 0;

    if(utility::is_dead_or_dying(var_d46dcd6cc51dde2e)) {
      isenemydead = 1;
      iprintlnbold("KILL!");
    } else if(function_1213863ac8d76692()) {
      iprintlnbold("MISS!");
    } else {
      thread function_d15e442eb4f39571(var_d46dcd6cc51dde2e);
    }

    if(level.var_7a9ffc6436164c69) {
      playsoundatpos(var_aed8dd86fcf9016f, utility::array_random(level.var_7a9ffc6436164c69));
    }

    if(!function_1213863ac8d76692() || isenemydead) {
      level.var_a8589eb8e39aee9++;
    }

    return;
  }

  assertmsg("<dev string:x288>");
}

function function_d15e442eb4f39571(enemy) {
  level endon(#"game_ended");
  wait 0.5;

  if(utility::is_dead_or_dying(enemy)) {
    iprintlnbold("KILL!");
    return;
  }

  assertmsg("<dev string:x2cd>");
}

function function_9e1d9ebec2036990(weapon_model) {
  if(!level.player) {
    return;
  }

  var_e517d624d60cca44 = level.player.origin + (0, 0, 35);
  var_66461fac64a62564 = utility::getfx("vfx_muzzle_flash");

  if(isDefined(weapon_model) && isDefined(var_66461fac64a62564) && var_66461fac64a62564 != 0) {
    if(modelhastag(weapon_model.model, "tag_flash")) {
      playFXOnTag(var_66461fac64a62564, weapon_model, "tag_flash");
      var_e517d624d60cca44 = weapon_model gettagorigin("tag_flash");
    } else {
      playFX(var_66461fac64a62564, var_e517d624d60cca44);
    }
  }

  var_aed8dd86fcf9016f = level.var_e30c2edfda2e876c[0];

  if(isDefined(level.var_178a5d26de1a42ca.player_weapon)) {
    magicbullet(level.var_178a5d26de1a42ca.player_weapon, var_e517d624d60cca44, var_aed8dd86fcf9016f, level.player, undefined, undefined, 1, 1);
    glassradiusdamage(var_aed8dd86fcf9016f, 35, 35, 35);

    thread utility::draw_line_for_time(var_e517d624d60cca44, var_aed8dd86fcf9016f, 0, 1, 0, 993);

    level.var_e30c2edfda2e876c[0] = undefined;

    if(isint(0)) {
      function_cdc669dbc8ea2101(level.var_e30c2edfda2e876c);
    }
  }

  thread utility::draw_line_for_time(var_e517d624d60cca44, var_aed8dd86fcf9016f, 0, 1, 0, 3);
}

function private function_922b6e5e519c6302(agent, agentstruct) {
  agent thread ai_behavior::function_d51a816fd9f14805(agentstruct);
  agent thread function_c1fb4529e03f8861();
}

function private function_2d459ce49ce8b45e(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf) {
  is_player_kill = self.var_a26a91ae80135418 != -1;

  if(is_player_kill && einflictor != level.player && !utility::isbulletdamage(smeansofdeath)) {
    return 0;
  }

  return idamage;
}

function private function_5b4ddf719f1a4604(enemy, spawn_struct) {
  enemy waittill(#"death");
  spawn_struct.enemy_ref = undefined;
}

function private function_c1fb4529e03f8861() {
  self endon(#"death");
  self waittill(#"reached_path_end");
  utility::set_movement_speed(0);

  if(!self.var_fde0289221b9b9cd) {
    self.ignoreme = 0;
    self.ignoreall = 0;
  }

  self.baimedataimtarget = 1;

  if(isDefined(self.currentnode) && arraycontains(["stand", "crouch", "prone"], self.currentnode.script_parameters)) {
    self allowedstances(self.currentnode.script_parameters);
  }

  thread function_ee65f9df88b12cf9();
}

function private function_ee65f9df88b12cf9() {
  if(!level.player) {
    return;
  }

  level endon(#"used_nuke");
  self endon(#"death");
  level.player endon(#"disconnect");
  wait_array = [];
  index = 0;

  if(isDefined(self.var_8dd941bbf840b431)) {
    wait_array = self.var_8dd941bbf840b431;
  } else {
    wait_array = [0.4, 0.2, 0.1];
  }

  while(isalive(self) && level.player) {
    if(self tagexists("tag_flash") == 0) {
      return;
    }

    start = self gettagorigin("tag_flash");
    end = level.player getEye();
    gun_forward = anglesToForward(self gettagangles("tag_flash"));
    var_1c9067e445eb0e4b = vectorNormalize(end - start);

    if(function_1e92dba6b31be0d6(gun_forward, var_1c9067e445eb0e4b) || self.var_6af0f1ba5e03f52b) {
      if(!self.var_897ef656605d4cc3) {
        var_47da99db0bfbb09c = self gettagangles("tag_flash");
        var_66461fac64a62564 = utility::getfx("vfx_muzzle_flash");

        if(isDefined(var_66461fac64a62564) && var_66461fac64a62564 != 0) {
          playFX(var_66461fac64a62564, start, anglesToForward(var_47da99db0bfbb09c), anglestoup(var_47da99db0bfbb09c));
        }

        magicbullet(self.primaryweapon, start, end + (-20, 0, 0), self);
      } else {
        self shoot();
      }

      wait wait_array[index % wait_array.size];
      index++;
      continue;
    }

    wait 0.05;
  }
}

function private function_1e1cda259caa52be(var_72fef578c615a7df) {
  if(!isDefined(var_72fef578c615a7df)) {
    assertmsg("<dev string:x2db>");
    return;
  }

  var_72fef578c615a7df waittill(#"death");

  if(level.var_5a7122875ed48e7f.size > 0) {
    level.var_5a7122875ed48e7f[0] = undefined;
    function_cdc669dbc8ea2101(level.var_5a7122875ed48e7f);
    level.var_a8589eb8e39aee9 = 0;
    iprintlnbold("Last enemy in group killed");
    return;
  }

  assertmsg("<dev string:x304>");
}

function private function_1e92dba6b31be0d6(gun_forward, var_462ecf9e2a6e896b) {
  max_angle = 12;
  var_4f92e93903b38c5f = math::anglebetweenvectors(gun_forward, var_462ecf9e2a6e896b);
  return var_4f92e93903b38c5f < max_angle;
}

function private function_dc39bc4458611a3f(agent, var_611c4b63cc4ec4d3) {
  agent endon(#"death");
  level.player endon(#"death_or_disconnect");

  if(!isDefined(var_611c4b63cc4ec4d3)) {
    var_611c4b63cc4ec4d3 = "<dev string:x31f>";
  }

  if(var_611c4b63cc4ec4d3 == -1) {
    var_611c4b63cc4ec4d3 = "<dev string:x33f>";
  } else if(var_611c4b63cc4ec4d3 == -9999) {
    var_611c4b63cc4ec4d3 = "<dev string:x350>";
  }

  while(true) {
    textposition = agent gettagorigin("<dev string:x370>");
    print3d(textposition, var_611c4b63cc4ec4d3, (1, 0, 0), 1, 1, 1);
    waitframe();
  }
}

function function_5417055af82bab24(player) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  buttondown = 0;

  while(true) {
    var_6fc71a3bb30db666 = getdvarint(@ "hash_eb1fe583508df55f", 0) == 1;

    if(var_6fc71a3bb30db666 && player buttonPressed("<dev string:x378>")) {
      if(!buttondown) {
        if(isDefined(level.var_5a7122875ed48e7f) && level.var_5a7122875ed48e7f.size > 0) {
          function_db2483a05fc6044(undefined);
        }
      }

      buttondown = 1;
    } else {
      buttondown = 0;
    }

    if(function_1213863ac8d76692() && var_6fc71a3bb30db666 && isDefined(level.var_9812c0e87e1960c6)) {
      i = 1;

      foreach(enemy_group_name, var_e628cd58f5934155 in level.var_9812c0e87e1960c6) {
        if(player buttonPressed(string(i))) {
          if(!var_e628cd58f5934155) {
            function_e1dbf0f401a5e201(enemy_group_name);
          }

          level.var_9812c0e87e1960c6[enemy_group_name] = 1;
          break;
        } else {
          level.var_9812c0e87e1960c6[enemy_group_name] = 0;
        }

        i++;
      }
    }

    waitframe();
  }
}

function private function_9c0c21d25d0722c7(player, trigger, name, origin, radius, var_bbced3a4c056841) {
  trigger endon(#"delete");
  level endon(#"game_ended");
  player endon(#"disconnect");

  if(var_bbced3a4c056841) {
    trigger endon(#"hash_8def5d570f0f106");
  }

  for(;;) {
    if(!isDefined(trigger)) {
      break;
    }

    textscale = 1;

    if(getdvarint(@ "hash_90dfd1b7dc84670e", 0) == 1) {
      sphere(origin, radius, trigger.var_a3088ac5691cd3a1, 0, 1);
    } else {
      textscale = 0.5;
      line(origin, origin + (0, 0, 30), trigger.var_a3088ac5691cd3a1, 1, 0, 1);
    }

    print3d(origin, name, trigger.var_a3088ac5691cd3a1, 1, textscale, 1, 1);
    waitframe();
  }
}

function function_f4bbfeaac557412c(player) {
  level endon(#"game_ended");
  player endon(#"hash_93019aa57580b71");
  sfx_file = "<dev string:x37d>";
  buttondown = 0;

  while(true) {
    if(player buttonPressed("<dev string:x394>")) {
      if(!buttondown) {
        fileid = openfile(sfx_file, "<dev string:x39a>");

        if(fileid == -1) {
          fileid = openfile(sfx_file, "<dev string:x39f>");
          closefile(fileid);
        } else {
          filecontent = function_34c9c07bc2a5ff96(fileid);
          function_8cc9c9da58868fb2(player, undefined, filecontent, 1);
          closefile(fileid);
        }

        buttondown = 1;
      }
    } else {
      buttondown = 0;
    }

    waitframe();
  }
}

function validateplayer(player) {
  if(!isDefined(player)) {
    if(isDefined(level.player)) {
      player = level.player;
    } else {
      while(true) {
        level waittill(#"player_spawned", spawned_player);

        if(!isPlayer(spawned_player)) {
          continue;
        }

        player = spawned_player;
        break;
      }
    }
  }

  return player;
}

function function_309c07effd44c8f1(player) {
  if(!isDefined(player)) {
    player = undefined;
  }

  setdevdvar(@ "scr_devchangetimelimit", 0);
  setDvar(@ "scr_skip_infils", 1);
  setDvar(@ "scr_game_graceperiod", 0);
  setDvar(@ "scr_game_matchstarttime", 0);
  setDvar(@ "scr_game_disableannouncer", 1);
  setDvar(@ "hash_2a4f08bc79265550", 1);
  setDvar(@ "player_sustainammo", 1);
  setDvar(@ "hash_256c32636f3dcef2", 1);
  setdvarifuninitialized(@ "hash_f2571c58dbe1ba35", 0);

  if(!isDefined(level.player)) {
    if(isDefined(player)) {
      level.player = player;
    } else {
      level.player = validateplayer(level.player);
      player = level.player;
    }
  }

  player.team = "<dev string:x3a5>";
  player.safefromnuke = 1;
  player.magic_bullet_shield = 1;
  player allowmovement(1);
  player allowfire(1);
  player allowjump(1);
  player allowmelee(1);
  player allowsprint(1);
  player enableoffhandweapons();
  player enableoffhandprimaryweapons();
  player enableoffhandsecondaryweapons();
  player enableoffhandspecialweapons();
  adddebugcommand("<dev string:x3ac>");
  function_6d778e3befe26811();
  function_e921e44aeeb73adb(player);
  function_e1cdfa3757e33d27();
  thread namespace_a4e869218d89862b::function_18eb5a324873d647(player, 0);
  namespace_a4e869218d89862b::function_f0396df5e1bddae9(&function_22c8c7c8bfb69023);
  thread namespace_6826532b84b72321::function_eccd82ae06166efe(player, 0);
  namespace_65874e704742c645::function_b4d340c670f105dd();
  function_22c8c7c8bfb69023(player);
  namespace_6826532b84b72321::function_b42a7f4dd13597d5(&function_22c8c7c8bfb69023);
  var_631f70a27462d1f7 = player perks::getavailableperks();

  foreach(perkname in var_631f70a27462d1f7) {
    if(perks::function_ae69f867e887ac4a(perkname)) {
      player perk::giveperk(perkname);
    }
  }

  namespace_4517d7469a87050b::function_90114e43914d1001("<dev string:x3b0>", "<dev string:x3c2>", "<dev string:x3de>", &namespace_1fd4452aa332cfa1::function_af8076a398f00983, &namespace_1fd4452aa332cfa1::function_b0ecf413fdb8413e);
  namespace_4517d7469a87050b::function_90114e43914d1001("<dev string:x3e3>", "<dev string:x3f5>", "<dev string:x3de>", &namespace_a4e869218d89862b::function_516c60097c3c8f11, &namespace_a4e869218d89862b::function_7361c9ea28191f1f, &namespace_a4e869218d89862b::function_3c5088361ceee0f4);
  namespace_4517d7469a87050b::function_90114e43914d1001("<dev string:x40d>", "<dev string:x423>", "<dev string:x3de>", &namespace_6826532b84b72321::function_6dc927311172d69, &namespace_6826532b84b72321::function_c3cf4ac7c2003e80);
  namespace_4517d7469a87050b::function_90114e43914d1001("<dev string:x43f>", "<dev string:x45a>", "<dev string:x3de>", &namespace_65874e704742c645::function_5a5281810874254f, &namespace_65874e704742c645::function_bc8c91f3b418514a, &namespace_65874e704742c645::function_2db5ebdfbe0ed451);
  namespace_4517d7469a87050b::function_8c0c83920890aa02();
}

function function_e921e44aeeb73adb(player) {
  function_58455b481846aefc("<dev string:x47b>", "<dev string:x48c>", &function_a4e58f745509cd1d, ["<dev string:x49c>"]);
  function_58455b481846aefc("<dev string:x49f>", "<dev string:x48c>", &function_f935ed3c639215ed, ["<dev string:x4b1>"]);
  function_58455b481846aefc("<dev string:x4b4>", "<dev string:x48c>", &function_6f4cc32a47b35564, ["<dev string:x4c2>"]);
  function_58455b481846aefc("<dev string:x4c4>", "<dev string:x48c>", &function_6d90b52e7f66709a, ["<dev string:x4df>"]);
  function_58455b481846aefc("<dev string:x4e6>", "<dev string:x48c>", &function_6cf247353c5bcf3, ["<dev string:x394>"]);
  function_58455b481846aefc("<dev string:x506>", "<dev string:x48c>", &function_a7dd34380de169ca);
  function_58455b481846aefc("<dev string:x51a>", "<dev string:x48c>", &function_6d778e3befe26811);
  function_abeeb86ec4c08184(player);
}

function function_a7dd34380de169ca() {
  adddebugcommand("<dev string:x52a>");
}

function function_6d778e3befe26811() {
  adddebugcommand("<dev string:x538>");
  adddebugcommand("<dev string:x54b>");
}

function function_6d90b52e7f66709a() {
  player = level.player;
  player_origin = player getorigin();
  string_position = "<dev string:x55f>" + int(player_origin[0]) + "<dev string:x561>" + int(player_origin[1]) + "<dev string:x561>" + int(player_origin[2]) + "<dev string:x564>";
  function_3bc604f9c0efa918(string_position);
  iprintlnbold("<dev string:x566>");
}

function function_6cf247353c5bcf3() {
  player = level.player;
  start = player getEye();
  end = start + vectorNormalize(anglesToForward(player getplayerangles())) * 2000;
  raycast_results = physics_raycast(start, end, trace::create_default_contents(), player, 0, "<dev string:x58b>");
  var_87c2f2b6e964f3d6 = raycast_results.size > 0 && isDefined(raycast_results[0]["<dev string:x5a0>"]);

  if(var_87c2f2b6e964f3d6) {
    display_time = 15;
    hit_position = raycast_results[0]["<dev string:x5a0>"];
    hit_position = (int(hit_position[0]), int(hit_position[1]), int(hit_position[2]));
    thread debug::sphere(hit_position, 20, (0, 1, 0), display_time);
    thread debug::print3d(hit_position, "<dev string:x5a9>" + hit_position, (1, 0, 0), display_time, undefined, undefined, 1, 0.7);
    function_3bc604f9c0efa918(hit_position);
    iprintlnbold("<dev string:x5b2>");
  }
}

function private function_22c8c7c8bfb69023(player) {
  namespace_65874e704742c645::function_a1d4c1249f95b42e();
  function_79d37959141dbed8("<dev string:x5cf>", "<dev string:x5da>", &debug_nuke);
  function_79d37959141dbed8("<dev string:x5df>", "<dev string:x5eb>", &debug_tomastrike);
  function_79d37959141dbed8("<dev string:x5f9>", "<dev string:x604>", &function_3df21a5d91e5c829);
  function_79d37959141dbed8("<dev string:x60e>", "<dev string:x620>", &function_7ab5e06e3494c1ce);
  function_79d37959141dbed8("<dev string:x632>", "<dev string:x644>", &function_da39e8192d763d93);
  function_79d37959141dbed8("<dev string:x656>", "<dev string:x667>", &function_35b4ac7104c8bfcd);
  function_79d37959141dbed8("<dev string:x678>", "<dev string:x683>", &function_c2cb31c55c34271);
  function_7b08e36f08cf3c1();
  function_569c6ff061098eba();
}

function private function_79d37959141dbed8(streakname, displayname, callback) {
  if(killstreaks::function_b5fe8b8e8c5ce798(streakname)) {
    namespace_65874e704742c645::function_c99d3717aef15779(displayname, callback);
  }
}

function private function_e1cdfa3757e33d27() {
  namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x68e>", "<dev string:x695>", (0, 0, 0));
  namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x68e>", "<dev string:x6a3>", "<dev string:x6af>");
  namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x68e>", "<dev string:x6b4>", "<dev string:x6bc>");
  namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x6c2>", "<dev string:x6c5>", 100);
  namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x5da>", "<dev string:x6cc>", 10);
  namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x5da>", "<dev string:x6dd>", (0, 0, 0));
  namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x6ef>", "<dev string:x6fd>", (0, 0, 0));
  namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x6ef>", "<dev string:x706>", 2500);
  namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x6ef>", "<dev string:x70d>", 0);
  namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x5eb>", "<dev string:x6fd>", (0, 0, 0));
  namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x5eb>", "<dev string:x717>", 200);
  namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x5eb>", "<dev string:x724>", 15);
  namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x5eb>", "<dev string:x734>", 0.7);
  namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x5eb>", "<dev string:x74d>", 0);
  namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x604>", "<dev string:x6fd>", (0, 0, 0));
  namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x604>", "<dev string:x759>", 200);
  namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x604>", "<dev string:x706>", 3000);
  namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x604>", "<dev string:x70d>", 0);
  namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x620>", "<dev string:x75f>", (1000, 1000, 5000));
  namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x620>", "<dev string:x76d>", (0, 0, 0));
  namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x620>", "<dev string:x759>", 200);

  if(killstreaks::function_b5fe8b8e8c5ce798("<dev string:x632>")) {
    namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x644>", "<dev string:x6fd>", (0, 0, 0));
    namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x644>", "<dev string:x779>", 0);
    namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x644>", "<dev string:x786>", 0);
  }

  if(killstreaks::function_b5fe8b8e8c5ce798("<dev string:x656>")) {
    namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x667>", "<dev string:x6fd>", (0, 0, 0));
    namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x667>", "<dev string:x779>", 0);
  }

  if(killstreaks::function_b5fe8b8e8c5ce798("<dev string:x678>")) {
    namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x683>", "<dev string:x6fd>", (0, 0, 0));
    namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x683>", "<dev string:x790>", level.var_7ad4199154e6fc90.initialradius ?? 4000);
    namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x683>", "<dev string:x79c>", level.var_7ad4199154e6fc90.finalradius ?? 800);
    namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x683>", "<dev string:x7a8>", level.var_7ad4199154e6fc90.var_8bf4ac2a46c4e331 ?? 18);
    namespace_1fd4452aa332cfa1::function_cf35ac7ba2861345("<dev string:x683>", "<dev string:x7bd>", level.var_7ad4199154e6fc90.var_8440257504ad2a6a ?? 7);
  }

  namespace_1fd4452aa332cfa1::function_82df6c443205500d(&function_11b5c3e78eff5b44);
  thread namespace_1fd4452aa332cfa1::function_8293db8aedeb9b3a("<dev string:x7d2>");
}

function private function_7b08e36f08cf3c1() {
  if(namespace_6826532b84b72321::function_51c7ab8d7da34b21()) {
    var_ad8dc4ded175dd8 = namespace_6826532b84b72321::function_4fc61d0fc10f1cd1();

    for(i = 0; i < var_ad8dc4ded175dd8; i++) {
      var_f4d2bacd08e681af = spawnStruct();
      var_f4d2bacd08e681af.vfx_sequence_index = i;
      namespace_65874e704742c645::function_c99d3717aef15779("<dev string:x7e9>" + int(i + 1), &function_4011f9fe73102411, var_f4d2bacd08e681af);
    }
  }
}

function private function_4011f9fe73102411(player, var_5c6cf7b8db65a693) {
  if(isDefined(var_5c6cf7b8db65a693) && isDefined(var_5c6cf7b8db65a693.vfx_sequence_index)) {
    thread namespace_6826532b84b72321::function_86b322634bc7159c(player, var_5c6cf7b8db65a693.vfx_sequence_index);
  }
}

function private function_3a704708f6da8868(player, var_5c6cf7b8db65a693) {
  if(isDefined(var_5c6cf7b8db65a693) && isDefined(var_5c6cf7b8db65a693.var_929c450c7d29c4e0)) {
    namespace_a4e869218d89862b::function_699c2ae3a530d919(var_5c6cf7b8db65a693.var_929c450c7d29c4e0);
  }
}

function private function_569c6ff061098eba() {
  if(!namespace_a4e869218d89862b::function_f9a574a419cf108c()) {
    return;
  }

  var_80c7d677ccc85c10 = namespace_a4e869218d89862b::function_afacc4827d5a0c17();

  for(i = 0; i < var_80c7d677ccc85c10; i++) {
    var_f4d2bacd08e681af = spawnStruct();
    var_f4d2bacd08e681af.var_929c450c7d29c4e0 = i;
    namespace_65874e704742c645::function_c99d3717aef15779("<dev string:x7ef>" + int(i + 1), &function_3a704708f6da8868, var_f4d2bacd08e681af);
  }
}

function private function_11b5c3e78eff5b44(player) {
  spawn_location = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x68e>", "<dev string:x695>", (0, 0, 0));

  if(spawn_location != (0, 0, 0)) {
    player setOrigin(namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x68e>", "<dev string:x695>", (0, 0, 0)));
  }

  if(namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x68e>", "<dev string:x6a3>", 1)) {
    player player::hideminimap(1);
  } else {
    player player::showminimap();
  }

  player setclientomnvar("<dev string:x7fa>", namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x68e>", "<dev string:x6b4>", 0));
}

function private debug_airstrike(player) {
  airstrike_streakinfo = killstreak_utility::createstreakinfo("<dev string:x806>", player);
  airstrike_streakinfo.targetoverride = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x81a>", "<dev string:x6fd>", (0, 0, 0));
  airstrike_streakinfo.planeflyheightoverride = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x81a>", "<dev string:x706>", 1000);
  airstrike_streakinfo.var_c8000fc9c5002f1e = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x81a>", "<dev string:x824>", 1.6);
  airstrike_streakinfo.directionyawoverride = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x81a>", "<dev string:x70d>", 0.75);
  player airstrike::tryuseairstrikefromstruct(airstrike_streakinfo);
}

function private debug_nuke(player) {
  nuke_time = int(namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x5da>", "<dev string:x6cc>", 10));

  if(nuke_time < 3) {
    nuke_time = 3;
  }

  var_faf8fd7837f42ac = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x5da>", "<dev string:x6dd>", (0, 0, 0));
  spawnnuke(player, player.origin + (0, 0, 900), var_faf8fd7837f42ac, nuke_time);
}

function private debug_tomastrike(player) {
  overrideposition = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x5eb>", "<dev string:x6fd>", (0, 0, 0));
  strikeradius = int(namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x5eb>", "<dev string:x717>", 40));
  var_acf68f5b675943d1 = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x5eb>", "<dev string:x724>", 15);
  var_c2eadb1b75127750 = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x5eb>", "<dev string:x734>", 0.7);
  launchdelay = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x5eb>", "<dev string:x74d>", 0);
  player thread toma_strike::function_bc1265319f0001e1(overrideposition, strikeradius, undefined, var_acf68f5b675943d1, var_c2eadb1b75127750, launchdelay);
}

function private function_3df21a5d91e5c829(player) {
  origin = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x604>", "<dev string:x6fd>", (0, 0, 0));
  angles = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x604>", "<dev string:x70d>", 0);
  flyheight = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x604>", "<dev string:x706>", 3000);
  speedoverride = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x604>", "<dev string:x759>", 200);
  thread auto_drone::function_cf4745ec4a7b893b(player, origin, angles, flyheight, speedoverride);
}

function private function_7ab5e06e3494c1ce(player) {
  startlocation = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x620>", "<dev string:x75f>", (1000, 1000, 5000));
  endlocation = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x620>", "<dev string:x76d>", (0, 0, 0));
  speedoverride = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x620>", "<dev string:x759>", 200);
}

function private function_da39e8192d763d93(player) {
  if(!utility::issharedfuncdefined(#"drill_charge_bomb", #"hash_70a804bd0929991e")) {
    return;
  }

  location = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x644>", "<dev string:x6fd>", (0, 0, 0));
  locationoverride = location != (0, 0, 0) ? location : undefined;
  launchheight = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x644>", "<dev string:x779>", 0);
  launchheight = launchheight > 0 ? launchheight : 50;
  var_bbdb032015d1aa47 = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x644>", "<dev string:x786>", 0);
  var_71c1d4739b27b457 = var_bbdb032015d1aa47 > 0 ? var_bbdb032015d1aa47 : undefined;
  level[[utility::getsharedfunc(#"drill_charge_bomb", #"hash_70a804bd0929991e")]](player, locationoverride, launchheight, var_71c1d4739b27b457);
}

function private function_35b4ac7104c8bfcd(player) {
  if(!utility::issharedfuncdefined(#"sticky_artillery", #"hash_70a804bd0929991e")) {
    return;
  }

  location = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x667>", "<dev string:x6fd>", (0, 0, 0));
  locationoverride = location != (0, 0, 0) ? location : undefined;
  launchheight = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x667>", "<dev string:x779>", 0);
  var_65fb1d47a0ebb38e = launchheight > 0 ? launchheight : undefined;
  level[[utility::getsharedfunc(#"sticky_artillery", #"hash_70a804bd0929991e")]](player, locationoverride, var_65fb1d47a0ebb38e);
}

function private function_c2cb31c55c34271(player) {
  streakinfo = killstreak_utility::createstreakinfo("<dev string:x678>", player);
  streakinfo.locationoverride = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x683>", "<dev string:x6fd>", (0, 0, 0));
  streakinfo.var_6f4deb730c0e1d9c = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x683>", "<dev string:x790>", level.var_7ad4199154e6fc90.initialradius);
  streakinfo.var_c3c4d1c2e7d20554 = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x683>", "<dev string:x79c>", level.var_7ad4199154e6fc90.finalradius);
  streakinfo.var_bc066946c94c8f21 = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x683>", "<dev string:x7a8>", level.var_7ad4199154e6fc90.var_8bf4ac2a46c4e331);
  streakinfo.var_13d48fdb8c265002 = namespace_1fd4452aa332cfa1::function_61aca03884a23108("<dev string:x683>", "<dev string:x7bd>", level.var_7ad4199154e6fc90.var_8440257504ad2a6a);
  var_47c7d7b94556b287 = killstreaks::function_ade2a126ec3053a8("<dev string:x678>");

  if(isDefined(var_47c7d7b94556b287)) {
    player thread[[var_47c7d7b94556b287]](streakinfo);
  }
}

function function_dc6ca849abef4a37(player, display_text, min, max, allow_cancel) {
  if(!isDefined(min)) {
    min = undefined;
  }

  if(!isDefined(max)) {
    max = undefined;
  }

  if(!isDefined(allow_cancel)) {
    allow_cancel = 1;
  }

  keymap = [];
  keymap["<dev string:x836>"] = ["<dev string:x836>", 0];
  keymap["<dev string:x838>"] = ["<dev string:x838>", 0];
  keymap["<dev string:x83a>"] = ["<dev string:x83a>", 0];
  keymap["<dev string:x83c>"] = ["<dev string:x83c>", 0];
  keymap["<dev string:x83e>"] = ["<dev string:x83e>", 0];
  keymap["<dev string:x4c2>"] = ["<dev string:x4c2>", 0];
  keymap["<dev string:x840>"] = ["<dev string:x840>", 0];
  keymap["<dev string:x842>"] = ["<dev string:x842>", 0];
  keymap["<dev string:x844>"] = ["<dev string:x844>", 0];
  keymap["<dev string:x846>"] = ["<dev string:x846>", 0];
  keymap["<dev string:x848>"] = ["<dev string:x836>", 0];
  keymap["<dev string:x84d>"] = ["<dev string:x838>", 0];
  keymap["<dev string:x852>"] = ["<dev string:x83a>", 0];
  keymap["<dev string:x857>"] = ["<dev string:x83c>", 0];
  keymap["<dev string:x85c>"] = ["<dev string:x83e>", 0];
  keymap["<dev string:x861>"] = ["<dev string:x4c2>", 0];
  keymap["<dev string:x866>"] = ["<dev string:x840>", 0];
  keymap["<dev string:x86b>"] = ["<dev string:x842>", 0];
  keymap["<dev string:x870>"] = ["<dev string:x844>", 0];
  keymap["<dev string:x875>"] = ["<dev string:x846>", 0];
  keymap["<dev string:x87a>"] = ["<dev string:x87a>", 0];
  keymap["<dev string:x87c>"] = ["<dev string:x87a>", 0];
  keymap["<dev string:x882>"] = ["<dev string:x54>", 0];

  for(validinput = 0; !validinput; validinput = validinput && (!isDefined(max) || floatvalue <= max)) {
    currentinput = "<dev string:x54>";

    for(;;) {
      if(player buttonPressed("<dev string:x88c>")) {
        break;
      }

      if(allow_cancel && player buttonPressed("<dev string:x892>")) {
        return;
      }

      foreach(key, value in keymap) {
        if(player buttonPressed(key)) {
          if(!value[1]) {
            if(key == "<dev string:x882>") {
              newinput = "<dev string:x54>";

              for(i = 0; i < currentinput.size - 1; i++) {
                newinput += currentinput[i];
              }

              currentinput = newinput;
            } else {
              currentinput += value[0];
            }
          }

          keymap[key][1] = 1;
          continue;
        }

        keymap[key][1] = 0;
      }

      minstring = isDefined(min) ? "<dev string:x899>" + float(min) : "<dev string:x54>";
      maxstring = isDefined(max) ? "<dev string:x89f>" + float(max) : "<dev string:x54>";
      printtoscreen2d(500, 250, "<dev string:x8a5>", (0, 1, 0), 1.3, 1);

      if(allow_cancel) {
        printtoscreen2d(500, 275, "<dev string:x8c2>", (0, 1, 0), 1.3, 1);
      }

      printtoscreen2d(500, 300, "<dev string:x8db>", (0, 1, 0), 1.3, 1);
      printtoscreen2d(500, 350, minstring + "<dev string:x55>" + maxstring, (0, 1, 0), 1.3, 1);
      printtoscreen2d(500, 375, display_text + currentinput, (0, 1, 0), 1.3, 1);
      waitframe();
    }

    if(currentinput == "<dev string:x54>") {
      continue;
    }

    floatvalue = float(currentinput);
    validinput = isnumber(floatvalue);
    validinput = validinput && (!isDefined(min) || floatvalue >= min);
  }

  return floatvalue;
}

function function_5f9b63ec7a92782b(file_name, Extension, var_533be0d456f90d39) {
  if(!isDefined(var_533be0d456f90d39)) {
    var_533be0d456f90d39 = undefined;
  }

  var_357d49a883caa4f3 = file_name + Extension;
  fileid = function_b70280649f0c0c0d(var_357d49a883caa4f3, "<dev string:x39f>", var_533be0d456f90d39);

  if(fileid == -1) {
    assertmsg("<dev string:x903>");
    return;
  }

  function_9c33c17f1c093741(fileid);
  return var_357d49a883caa4f3;
}

function function_52defaf90913e64f(var_60b130a43dd2bbf1, var_71b576de5937fe2, var_2b07e7738353dabc, var_a3a90d6684f9d940, var_a0395a5fce2f6511, var_777e35bbad5dd4c5) {
  if(!getdvarint(@ "hash_f2571c58dbe1ba35", 1)) {
    return;
  }

  if(!isDefined(level.var_a5b8c6a7124de681)) {
    level.var_a5b8c6a7124de681 = [];
  }

  var_d4618b5cb744f32f = {
    #var_71b576de5937fe2: var_71b576de5937fe2, #var_777e35bbad5dd4c5: var_777e35bbad5dd4c5, #var_60b130a43dd2bbf1: var_60b130a43dd2bbf1, #var_a0395a5fce2f6511: var_a0395a5fce2f6511, #var_a3a90d6684f9d940: var_a3a90d6684f9d940, #var_2b07e7738353dabc: var_2b07e7738353dabc
  };
  devgui::function_9082edeb5db93280(var_60b130a43dd2bbf1);
  devgui::function_cd4e263c1f3018ae("<dev string:x93a>", var_71b576de5937fe2 + "<dev string:x94a>" + level.var_a5b8c6a7124de681.size, &function_d011a33fcc91c401);
  devgui::function_77df7fe7dd273e10();
  function_b0e8468d2000b3df(var_60b130a43dd2bbf1, var_71b576de5937fe2, var_a3a90d6684f9d940, var_a0395a5fce2f6511, var_777e35bbad5dd4c5);
  level.var_a5b8c6a7124de681[level.var_a5b8c6a7124de681.size] = var_d4618b5cb744f32f;
}

function private function_d011a33fcc91c401(params) {
  index = int(params[0]);
  var_d4618b5cb744f32f = level.var_a5b8c6a7124de681[index];
  var_2b07e7738353dabc = var_d4618b5cb744f32f.var_2b07e7738353dabc;
  var_a3a90d6684f9d940 = var_d4618b5cb744f32f.var_a3a90d6684f9d940;
  var_a0395a5fce2f6511 = var_d4618b5cb744f32f.var_a0395a5fce2f6511;
  var_60b130a43dd2bbf1 = var_d4618b5cb744f32f.var_60b130a43dd2bbf1;
  var_777e35bbad5dd4c5 = var_d4618b5cb744f32f.var_777e35bbad5dd4c5;
  var_71b576de5937fe2 = var_d4618b5cb744f32f.var_71b576de5937fe2;
  Files = function_73796ddfbc223146(var_a0395a5fce2f6511, "<dev string:x95c>" + var_a3a90d6684f9d940, 1);
  var_357d49a883caa4f3 = function_5847501232705d38(var_2b07e7738353dabc, var_a3a90d6684f9d940, var_a0395a5fce2f6511);
  var_357d49a883caa4f3 = function_5f9b63ec7a92782b(var_357d49a883caa4f3, var_a3a90d6684f9d940, var_a0395a5fce2f6511);
  function_b0e8468d2000b3df(var_60b130a43dd2bbf1, var_71b576de5937fe2, var_a3a90d6684f9d940, var_a0395a5fce2f6511, var_777e35bbad5dd4c5);
  iprintlnbold("<dev string:x95e>");
}

function function_5847501232705d38(var_2b07e7738353dabc, var_a3a90d6684f9d940, var_a0395a5fce2f6511) {
  Files = function_73796ddfbc223146(var_a0395a5fce2f6511, "<dev string:x95c>" + var_a3a90d6684f9d940, 1);
  var_583885f5a9b06abd = [];

  foreach(file_name in Files) {
    var_583885f5a9b06abd[file_name] = 1;
  }

  var_ff0389572302758c = 1;
  mapname = game_utility::getmapname();
  var_357d49a883caa4f3 = mapname + "<dev string:x97a>" + var_2b07e7738353dabc + "<dev string:x97a>" + var_ff0389572302758c;

  while(var_583885f5a9b06abd[var_357d49a883caa4f3]) {
    var_357d49a883caa4f3 = mapname + "<dev string:x97a>" + var_2b07e7738353dabc + "<dev string:x97a>" + var_ff0389572302758c;
    var_ff0389572302758c++;
  }

  return var_357d49a883caa4f3;
}

function private function_b0e8468d2000b3df(var_60b130a43dd2bbf1, var_71b576de5937fe2, var_a3a90d6684f9d940, var_9c3e25dea6db7daa, var_777e35bbad5dd4c5) {
  Files = function_73796ddfbc223146(var_9c3e25dea6db7daa, "<dev string:x95c>" + var_a3a90d6684f9d940);

  for(i = 0; i < Files.size; i++) {
    devgui::function_cd4e263c1f3018ae(var_60b130a43dd2bbf1 + Files[i], var_71b576de5937fe2 + "<dev string:x97c>" + Files[i], var_777e35bbad5dd4c5, 0, i + 1);
  }
}

# /