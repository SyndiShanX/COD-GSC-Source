/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_34b50456e3922412.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using script_16ea1b94f0f381b3;
#using script_2399696a9d953451;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using script_2ac9beb1e2a3768f;
#using scripts\mp\common\equipment\mini_sentry.gsc;
#using script_3016732d4c7eef02;
#using script_3455b106458253e7;
#using script_3c8ea7f78632414c;
#using script_3ec57c71b0b61f00;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_48619caa0ec627d8;
#using scripts\mp\common\equipment\shock_stick.gsc;
#using script_49e4a4c208f44b76;
#using script_4a9c301d3918fc47;
#using script_4d0423a04b5e07d6;
#using script_4f9ce8d249a99f4a;
#using script_50689c1d9e3ef00a;
#using script_5560f3066718e34c;
#using script_56e2519a4d33f9a2;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using script_5f4167d72f7173b;
#using script_61b40095fd0502f0;
#using script_6259287daff1e33b;
#using script_636bd827a012af12;
#using script_6549c4611bbb9960;
#using script_66878054d141dbc0;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\ob\ob_soldier_util.gsc;
#using script_6e05fdc2c6f5fa06;
#using script_6e06c9de0f7c1b09;
#using script_71d46d098c1ba864;
#using script_759295c47621f000;
#using scripts\common\activity_nexus\activity_progress_tracking.gsc;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\gasmask;
#using scripts\common\hud_util;
#using scripts\common\math;
#using scripts\common\scene;
#using scripts\common\scriptable;
#using scripts\common\trace;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\visibility_mode;
#using scripts\common\weapon;
#using scripts\mp\armor;
#using scripts\mp\coop;
#using scripts\mp\damagefeedback;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\juggernaut;
#using scripts\mp\laststand;
#using scripts\mp\mp_agent;
#using scripts\mp\supers;

#namespace namespace_f2edc2f859db17b9;

function function_44bcd5233c8a155d(var_15991fe2fe594f5b, var_939510aadf063eb4, var_39e71488b26648ed, var_a0f4370f0aa57f19, radius = 400, var_7919b072847a36f2 = 0, var_fe1f2d43c5caacde) {
  function_dedbe8ae66600dd7("nm_overlord_br_start", "nm_wave_start");
  var_fcb964ac6f23a112 = utility::getStruct(var_15991fe2fe594f5b, "targetname");
  obj = var_fe1f2d43c5caacde ?? % "hash_534dd2659adb451b";
  ob_story_mission_utils::function_689502f655e7322f(obj);
  var_840387d6971a0933 = 10;
  level utility::flag_set("flag_killcount_event");
  start_radius = 4096;
  circle = function_21689e5c8bddd87c(var_fcb964ac6f23a112.origin, start_radius);
  circle brcirclemoveTo(var_fcb964ac6f23a112.origin[0], var_fcb964ac6f23a112.origin[1], radius, var_840387d6971a0933);
  level thread function_1ba5643bacfcc530(circle, var_fcb964ac6f23a112.origin, var_fcb964ac6f23a112.origin, start_radius, radius, var_840387d6971a0933);
  wait var_840387d6971a0933;
  current_struct = var_fcb964ac6f23a112;
  var_3cfb25919f56dcd1 = function_3fc7f1f10018b737(360);
  ob_story_mission_utils::function_52b66f28b690b7cd(var_3cfb25919f56dcd1);
  level thread function_87419a1eee31a836(var_3cfb25919f56dcd1);
  level.var_bf854f45c48b4f6f = 0;
  level.var_9a7facf0cbad27fd = &function_51ac155be471a4fb;

  for(i = 0; i < var_939510aadf063eb4.size; i++) {
    if(i != 0) {
      function_d0432fb12eb868b("nm_circle_moving");
    }

    level thread function_70467d6be224da52("nm_overlord_br_moving");
    next_struct = utility::getStruct(var_939510aadf063eb4[i], "targetname");
    level.var_7970c2d7c1911118 = next_struct;
    obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(next_struct.origin, 96);
    wait 5;
    circle brcirclemoveTo(next_struct.origin[0], next_struct.origin[1], radius, var_a0f4370f0aa57f19[i]);
    level thread function_1ba5643bacfcc530(circle, current_struct.origin, next_struct.origin, radius, radius, var_a0f4370f0aa57f19[i]);
    wait var_a0f4370f0aa57f19[i];
    current_struct = next_struct;
    thread function_c0849cf1fb7dcd6a(var_39e71488b26648ed[i], "flag_circle_event_done_" + i, var_7919b072847a36f2, 3);
    level.var_d94a8b418a9c1345 ob_story_mission_utils::function_315d79883d962ba7(level.var_bf854f45c48b4f6f, level.var_3e32ff3121dd8dbf);
    chunk = level.var_3e32ff3121dd8dbf / var_939510aadf063eb4.size;

    while(level.var_bf854f45c48b4f6f < (i + 1) * chunk) {
      waitframe();
    }

    level notify(#"hash_f8318a5d48451de5");
    level utility::flag_set("flag_circle_event_done_" + i);
    ob_story_mission_utils::function_db37c902cddcf209(obj_id);

    if(isDefined(level.var_193d16d74af520ea)) {
      level.var_193d16d74af520ea -= 0.5;
      level.var_193d16d74af520ea = clamp(level.var_193d16d74af520ea, 0.5, 4);

      if(isDefined(level.var_c48036a3bf28dd4f)) {
        function_a748fd0f51127844(level.var_c48036a3bf28dd4f, level.var_193d16d74af520ea);
      }
    }

    wait 0.5;
  }

  level notify(#"hash_aefc5c470125baf8");
  level utility::flag_clear("flag_killcount_event");
  level.var_bf854f45c48b4f6f = 0;
  level thread function_70467d6be224da52("nm_overlord_br_complete");
  level notify(#"stop_circle");

  if(isDefined(circle)) {
    if(isDefined(circle.mapcircle)) {
      circle game_utility::questcircle_delete();
    }

    circle delete();
  }

  level.var_7970c2d7c1911118 = var_939510aadf063eb4[0];
  function_8ceb8d68eef92e5c(undefined, "nm_wave_complete");
}

function function_51ac155be471a4fb(spectatedplayer, locationoverride) {
  if(!isDefined(level.var_7970c2d7c1911118)) {
    location = level.var_a84a0b127c7aae01;
    struct = ob_story_mission_utils::function_d1036f8fc4599286(location)[0];
    return struct;
  }

  var_f0bb93d443737388 = utility::randomvectorrange(32, 64);
  struct = spawnStruct();
  struct.origin = getclosestpointonnavmesh(level.var_7970c2d7c1911118.origin + var_f0bb93d443737388);
  struct.angles = level.var_7970c2d7c1911118.angles;
  return struct;
}

function function_853f99319605fdf8(encounter_name, var_fe1f2d43c5caacde, var_7919b072847a36f2) {
  function_dedbe8ae66600dd7("nm_overlord_br_start", "nm_wave_threat_start");
  obj = var_fe1f2d43c5caacde ?? % "hash_534dd2659adb451b";
  ob_story_mission_utils::function_689502f655e7322f(obj);
  level utility::flag_set("flag_killcount_event");
  level utility::flag_clear("flag_killcount_event_done");
  var_3cfb25919f56dcd1 = function_3fc7f1f10018b737(360);
  ob_story_mission_utils::function_52b66f28b690b7cd(var_3cfb25919f56dcd1);
  level thread function_87419a1eee31a836(var_3cfb25919f56dcd1);
  level.var_bf854f45c48b4f6f = 0;
  thread function_c0849cf1fb7dcd6a(encounter_name, "flag_killcount_event_done", var_7919b072847a36f2);

  if(level.var_3e32ff3121dd8dbf <= 100) {
    level.var_d94a8b418a9c1345 ob_story_mission_utils::function_315d79883d962ba7(level.var_bf854f45c48b4f6f, level.var_3e32ff3121dd8dbf);
  } else {
    fraction = level.var_bf854f45c48b4f6f / level.var_3e32ff3121dd8dbf;
    percent = int(fraction * 100);
    level.var_d94a8b418a9c1345 ob_story_mission_utils::function_315d79883d962ba7(percent, 100);
  }

  while(level.var_bf854f45c48b4f6f < level.var_3e32ff3121dd8dbf) {
    waitframe();
  }

  level utility::flag_set("flag_killcount_event_done");
  level notify(#"hash_aefc5c470125baf8");
  level utility::flag_clear("flag_killcount_event");
  level.var_bf854f45c48b4f6f = 0;
  level thread function_70467d6be224da52("nm_overlord_br_complete");
  level notify(#"stop_circle");
  function_8ceb8d68eef92e5c(undefined, "nm_wave_threat_end");
}

function function_cec6aa1de224526d(var_15991fe2fe594f5b, var_39e71488b26648ed, var_39a1eeee7c416677, var_f300f90ceeebe26d, var_7919b072847a36f2 = 0) {
  function_dedbe8ae66600dd7(undefined, "nm_wave_start");
  level utility::flag_set("flag_killcount_event");
  level utility::flag_clear("flag_defend_done");
  level.var_39dbf9e22fa482f4 = 0;
  level.var_bf854f45c48b4f6f = 0;
  radius = 1200;
  var_840387d6971a0933 = 30;
  start_radius = 4096;
  var_fcb964ac6f23a112 = utility::getStruct(var_15991fe2fe594f5b, "targetname");
  circle = function_21689e5c8bddd87c(var_fcb964ac6f23a112.origin, start_radius);
  circle brcirclemoveTo(var_fcb964ac6f23a112.origin[0], var_fcb964ac6f23a112.origin[1], radius, var_840387d6971a0933);
  level thread function_1ba5643bacfcc530(circle, var_fcb964ac6f23a112.origin, var_fcb964ac6f23a112.origin, start_radius, radius, var_840387d6971a0933);
  ob_story_mission_utils::function_689502f655e7322f(%"hash_534dd2659adb451b");
  var_3cfb25919f56dcd1 = function_3fc7f1f10018b737(360);
  ob_story_mission_utils::function_52b66f28b690b7cd(var_3cfb25919f56dcd1);

  for(i = 0; i < var_39e71488b26648ed.size; i++) {
    level.var_39dbf9e22fa482f4++;
    supply_drop(var_39a1eeee7c416677[i]);
    wait 3;
    level utility::flag_set("flag_defend_event_start_" + i);
    thread function_c0849cf1fb7dcd6a(var_39e71488b26648ed[i], "flag_defend_event_done_" + i, var_7919b072847a36f2);
    var_d341be73208e8a67 = level.var_3e32ff3121dd8dbf / var_39e71488b26648ed.size;
    var_ed71689621a5bcd2 = (i + 1) * var_d341be73208e8a67;
    level thread function_45de2e71fe331260(var_d341be73208e8a67, var_ed71689621a5bcd2);

    while(level.var_bf854f45c48b4f6f < var_ed71689621a5bcd2) {
      waitframe();
    }

    level notify(#"hash_f8318a5d48451de5");
    level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", 3, undefined, level.players, undefined, undefined, 1);
    level utility::flag_set("flag_defend_event_done_" + i);
  }

  level notify(#"stop_circle");

  if(isDefined(circle)) {
    if(isDefined(circle.mapcircle)) {
      circle game_utility::questcircle_delete();
    }

    circle delete();
  }

  level utility::flag_clear("flag_killcount_event");
  level.var_bf854f45c48b4f6f = 0;
  level utility::flag_set("flag_defend_done");
  function_8ceb8d68eef92e5c(undefined, "nm_wave_complete");
}

function supply_drop(var_dc6a4b4b351da087, var_38ac8fa3bff07172 = [%"hash_483c1904e1e455b"]) {
  if(level.var_39dbf9e22fa482f4 == 1) {
    var_38ac8fa3bff07172 = [%"hash_35298bd2d2aff71f"];
  } else if(level.var_39dbf9e22fa482f4 == 2) {
    var_38ac8fa3bff07172 = [%"hash_1e23d25496def26b"];
  } else if(level.var_39dbf9e22fa482f4 == 3) {
    var_38ac8fa3bff07172 = [%"hash_483c1904e1e455b"];
  }

  struct = utility::getStruct(var_dc6a4b4b351da087, "targetname");
  player = level.players[0];
  spawn_point = struct.origin + (0, 0, 1000);
  crate = ob_story_mission_utils::function_53ca684fc4aa8af3(player, spawn_point, var_38ac8fa3bff07172, 1, 0, 1);
  crate hudoutlineenable("outline_depth_purple");

  foreach(player in level.players) {
    level thread utility::play_sound_in_space("mp_arms_new_objective", player.origin);
  }
}

function function_45de2e71fe331260(var_d341be73208e8a67, var_ed71689621a5bcd2) {
  var_45bb2f08f1b91e7f = var_ed71689621a5bcd2 - 0.5 * var_d341be73208e8a67;

  while(level.var_bf854f45c48b4f6f < var_45bb2f08f1b91e7f) {
    waitframe();
  }

  level thread function_e68ea7f6b97ccd83();
}

function function_d961f9d2b3a4bae5() {
  utility::add_fx("laser", "vfx_sat_strk_dawg_turret_laser");
  var_d05dd0d284363b58 = utility::getStructArray("struct_laser_trap", "targetname");

  for(i = 0; i < var_d05dd0d284363b58.size; i++) {
    level thread function_9d4f19770614a08d(var_d05dd0d284363b58[i]);
    waitframe();
  }
}

function function_9d4f19770614a08d(start_struct) {
  var_fe41cd39c047e1b9 = utility::getStruct(start_struct.target, "targetname");
  angles = vectortoangles(var_fe41cd39c047e1b9.origin - start_struct.origin);
  tag = utility::function_1808878d1c511ce8(start_struct.origin, angles);
  playFXOnTag(level._effect["laser"], tag, "tag_origin");
  level waittill(#"hash_aaf714e9280cd392");
  stopFXOnTag(level._effect["laser"], tag, "tag_origin");
  waitframe();
  tag delete();
}

function function_332a6bdf2c77969f(var_1b8989732c9773af, encounter_name, var_7919b072847a36f2 = 0, var_fe1f2d43c5caacde) {
  function_dedbe8ae66600dd7("nm_overlord_shard_start", "nm_shard_start");
  obj = var_fe1f2d43c5caacde ?? % "hash_1249e3216f40d87d";
  ob_story_mission_utils::function_689502f655e7322f(obj);
  waitframe();
  ob_story_mission_utils::function_52b66f28b690b7cd(300);
  level thread function_87419a1eee31a836(300);
  utility::add_fx("shard_vfx", "vfx_sat_wc_gameplay_nightmare_shards_01");
  utility::add_fx("score_vfx", "vfx_sat_zm_weapons_fireworks_burst_ch_yellow");
  utility::add_fx("deposit_zone", "vfx_sat_zm_weapons_fireworks_fire_wheel_yellow");
  utility::add_fx("deposit_beam", "vfx_sat_saw_avalon_cradle_warp_portal_sky_beam");
  level.var_539d3054debcb785 = 1;
  level.var_2e07a4798d97c706 = 0;
  level.var_21dad968d4c9653e = 8 * level.players.size;
  level.var_99f5df355fd6eae7 = 0;
  level.var_1ef1f0ffc84a0e17 = 0;
  level utility::flag_set("flag_shard_round");
  thread function_eb25c500af3b4827(var_1b8989732c9773af[0], var_1b8989732c9773af[1]);
  thread function_c0849cf1fb7dcd6a(encounter_name, "flag_shard_event_done", var_7919b072847a36f2);
  ob_story_mission_utils::function_315d79883d962ba7(level.var_1ef1f0ffc84a0e17, level.var_21dad968d4c9653e);

  while(level.var_1ef1f0ffc84a0e17 < level.var_21dad968d4c9653e) {
    waitframe();
  }

  level notify(#"hash_aefc5c470125baf8");
  level utility::flag_clear("flag_shard_round");
  level utility::flag_set("flag_shard_event_done");
  level notify(#"hash_295cbb891b4afb5d");

  foreach(player in level.players) {
    player notify(#"stop_shard_hint");
  }

  function_8ceb8d68eef92e5c("nm_overlord_shard_end", "nm_shard_collected");
}

function function_b0b090d62ab61c29(var_fcb964ac6f23a112) {
  while(level.var_1ef1f0ffc84a0e17 < level.var_21dad968d4c9653e * 0.5) {
    waitframe();
  }

  structs = utility::getStructArray("taurus_boss_01", "targetname");
  spot = utility::array_random(structs);
  spawn_pos = getclosestpointonnavmesh(spot.origin);
  playFX(level._effect["enemy_vfx"], spawn_pos);
  var_fa803fa3d91a61d = mp_agent::spawnnewagentaitype("sat_ob_enemy_cradle_hvt_jugg_minigun", spawn_pos, spot.angles, "team_hundred_ninety");
  var_fa803fa3d91a61d thread function_e86240e66825cb9("flag_shard_event_done");

  while(level.var_1ef1f0ffc84a0e17 < level.var_21dad968d4c9653e * 0.75) {
    waitframe();
  }

  radius = 1200;
  var_840387d6971a0933 = 15;
  start_radius = 4096;
  center_struct = utility::getStruct(var_fcb964ac6f23a112, "targetname");
  circle = function_21689e5c8bddd87c(center_struct.origin, start_radius);
  circle brcirclemoveTo(center_struct.origin[0], center_struct.origin[1], radius, var_840387d6971a0933);
  level thread function_1ba5643bacfcc530(circle, center_struct.origin, center_struct.origin, start_radius, radius, var_840387d6971a0933);
  level utility::flag_wait("flag_shard_event_done");
  level notify(#"stop_circle");

  if(isDefined(circle)) {
    if(isDefined(circle.mapcircle)) {
      circle game_utility::questcircle_delete();
    }

    circle delete();
  }
}

function function_7b2fb84695fd02a(origin) {
  Shard = spawn("script_model", origin + (0, 0, 32));
  Shard endon(#"cleanup");
  Shard setModel("tag_origin");
  playFXOnTag(level._effect["shard_vfx"], Shard, "tag_origin");
  Shard.trigger = spawn("trigger_radius", origin, 0, 64, 64);
  level.var_2e07a4798d97c706++;
  Shard.trigger function_ec05cf19fb86e1e5();

  if(!isDefined(Shard)) {
    return;
  }

  stopFXOnTag(level._effect["shard_vfx"], Shard, "tag_origin");
  Shard delete();
}

function function_399b9dd1747daaae(enemy) {
  if(level.var_2e07a4798d97c706 >= 20) {
    return false;
  }

  type = "sniper";

  if(isDefined(level.var_1849a8df916fb57e)) {
    type = level.var_1849a8df916fb57e;
  }

  if(!issubstr(enemy.classname, type)) {
    return false;
  }

  return true;
}

function function_eb25c500af3b4827(var_953b22bfef7479fb, var_953b23bfef747c2e) {
  thread function_69440cdd1ebd425a(var_953b22bfef7479fb, "stop_dropoff_1");

  while(level.var_1ef1f0ffc84a0e17 < level.var_21dad968d4c9653e) {
    waitframe();
  }

  level notify(#"stop_dropoff_1");

  if(isarray(level.var_3da29412e8cac16a)) {
    for(i = 0; i < level.var_3da29412e8cac16a.size; i++) {
      level.var_3da29412e8cac16a[i] setscriptablepartstate("chevron", "off");
    }
  }

  level notify(#"stop_all_dropoffs");
}

function function_30533bd3780661e4(var_12c18e9c306c806b, end_notify = "stop_all_dropoffs") {
  level endon(end_notify);
  level.var_ecbb0be4b63f5774 = utility::getStruct(var_12c18e9c306c806b, "targetname");

  foreach(player in level.players) {
    if(player.var_f6166baf925dee5d) {
      level.var_bd2748e149a8024b thread function_d73e018ec2d04bf3(player);
    }
  }

  level endon(#"hash_295cbb891b4afb5d");
  radius = 128;
  struct = utility::getStruct(var_12c18e9c306c806b, "targetname");
  trigger = spawn("trigger_radius", struct.origin, 0, radius, radius);
  level.var_3da29412e8cac16a = [];
  var_2620f5269da136b3 = 16;
  var_5ec3ba15b2917d51 = 360 / var_2620f5269da136b3;
  level thread function_c8f8578db06927de(struct);
  level thread function_7179a75bd246a1f(struct);

  for(i = 0; i < var_2620f5269da136b3; i++) {
    var_738b5e1306edaa79 = anglesToForward((0, var_5ec3ba15b2917d51 * i, 0)) * radius;

    if(!isDefined(struct.angles)) {
      struct.angles = (0, 0, 0);
    }

    var_1b838ea3aaad9d30 = coordtransform(var_738b5e1306edaa79, struct.origin, struct.angles);
    var_755274a3ed85f55e = vectortoangles(var_1b838ea3aaad9d30 - struct.origin);
    level.var_3da29412e8cac16a[i] = spawnscriptable("ob_sat_capture_zone_chevron_contestable", var_1b838ea3aaad9d30, var_755274a3ed85f55e);
    level.var_3da29412e8cac16a[i] setscriptablepartstate("chevron", "active_contested");
  }

  while(!level utility::flag("flag_shard_event_done")) {
    trigger waittill(#"trigger", ent);

    if(isPlayer(ent)) {
      if(ent.var_f6166baf925dee5d) {
        ent notify(#"stop_shard_hint");
        ent.var_f6166baf925dee5d = 0;
        level.var_1ef1f0ffc84a0e17++;
        level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", 1, undefined, ent, undefined, undefined, 1);
        level.var_bd2748e149a8024b ob_story_mission_utils::function_315d79883d962ba7(level.var_1ef1f0ffc84a0e17, level.var_21dad968d4c9653e);
        level thread utility::play_sound_in_space("uin_sat_nightmare_shard_deposit", struct.origin);
        ent playRumbleOnEntity("damage_heavy");
      }
    }
  }
}

function function_f3b3fd6f65cff3e7() {
  level notify(#"hash_c7fb63310dd3a7b2");
  level endon(#"hash_c7fb63310dd3a7b2");
  level utility::flag_set("flag_weaken_boss");
  wait 15;
  level utility::flag_clear("flag_weaken_boss");
}

function function_69440cdd1ebd425a(var_12c18e9c306c806b, end_notify = "stop_all_dropoffs") {
  level endon(end_notify);
  level.var_ecbb0be4b63f5774 = utility::getStruct(var_12c18e9c306c806b, "targetname");

  foreach(player in level.players) {
    if(player.var_f6166baf925dee5d) {
      level.var_bd2748e149a8024b thread function_d73e018ec2d04bf3(player);
    }
  }

  level endon(#"hash_295cbb891b4afb5d");
  radius = 128;
  struct = utility::getStruct(var_12c18e9c306c806b, "targetname");
  trigger = spawn("trigger_radius", struct.origin, 0, radius, radius);
  level.var_3da29412e8cac16a = [];
  var_2620f5269da136b3 = 16;
  var_5ec3ba15b2917d51 = 360 / var_2620f5269da136b3;
  level thread function_c8f8578db06927de(struct);
  level thread function_7179a75bd246a1f(struct);

  for(i = 0; i < var_2620f5269da136b3; i++) {
    var_738b5e1306edaa79 = anglesToForward((0, var_5ec3ba15b2917d51 * i, 0)) * radius;

    if(!isDefined(struct.angles)) {
      struct.angles = (0, 0, 0);
    }

    var_1b838ea3aaad9d30 = coordtransform(var_738b5e1306edaa79, struct.origin, struct.angles);
    var_755274a3ed85f55e = vectortoangles(var_1b838ea3aaad9d30 - struct.origin);
    level.var_3da29412e8cac16a[i] = spawnscriptable("ob_sat_capture_zone_chevron_contestable", var_1b838ea3aaad9d30, var_755274a3ed85f55e);
    level.var_3da29412e8cac16a[i] setscriptablepartstate("chevron", "active_contested");
  }

  while(!level utility::flag("flag_shard_event_done")) {
    trigger waittill(#"trigger", ent);

    if(isPlayer(ent)) {
      if(ent.var_f6166baf925dee5d) {
        ent notify(#"stop_shard_hint");
        ent.var_f6166baf925dee5d = 0;
        level.var_1ef1f0ffc84a0e17++;
        level.var_bd2748e149a8024b ob_story_mission_utils::function_315d79883d962ba7(level.var_1ef1f0ffc84a0e17, level.var_21dad968d4c9653e);
        level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", 1, undefined, ent, undefined, undefined, 1);
        level thread utility::play_sound_in_space("uin_sat_nightmare_shard_deposit", struct.origin);
        ent playRumbleOnEntity("damage_heavy");
      }
    }
  }
}

function function_c8f8578db06927de(struct) {
  offset = (0, 0, 0);
  tag_origin = utility::function_1808878d1c511ce8(struct.origin + offset, struct.angles);
  playFXOnTag(level._effect["deposit_zone"], tag_origin, "tag_origin");
  level utility::flag_wait("flag_shard_event_done");
  stopFXOnTag(level._effect["deposit_zone"], tag_origin, "tag_origin");
}

function function_7179a75bd246a1f(struct) {
  offset = (0, 0, -40);
  angle = (-90, 0, 0);
  tag_origin = utility::function_1808878d1c511ce8(struct.origin + offset);
  playFXOnTag(level._effect["deposit_beam"], tag_origin, "tag_origin");
  level utility::flag_wait("flag_shard_event_done");
  stopFXOnTag(level._effect["deposit_beam"], tag_origin, "tag_origin");
}

function function_ec05cf19fb86e1e5() {
  level endon(#"hash_295cbb891b4afb5d");

  while(!level utility::flag("flag_shard_event_done")) {
    self waittill(#"trigger", ent);

    if(isPlayer(ent)) {
      if(!ent.var_f6166baf925dee5d) {
        level.var_2e07a4798d97c706--;
        ent.var_f6166baf925dee5d = 1;
        ent utility::callsharedfunc(#"hint", #"add_simple", "hint_aries_nightmare_growth", &"sat_ob/hint_nm_shard", 0, undefined, "stop_shard_hint");
        level.var_bd2748e149a8024b thread function_d73e018ec2d04bf3(ent);
        thread function_d0432fb12eb868b("nm_shard_deposit", undefined, ent);
        ent playRumbleOnEntity("damage_heavy");
        break;
      }
    }
  }
}

function function_d73e018ec2d04bf3(player) {
  obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(level.var_ecbb0be4b63f5774.origin, 96, [player]);
  function_4acfb3ee90cb87a4(player);
  ob_story_mission_utils::function_356faab252b1720a(obj_id);
}

function function_4acfb3ee90cb87a4(player) {
  level endon(#"hash_c7f7c92782384c02");

  while(!level utility::flag("flag_shard_event_done") && player.var_f6166baf925dee5d) {
    waitframe();
  }
}

function function_eb9665b1554abc27() {
  return true;
}

function function_ed2fc0a561e47f(var_b17f6dae1a6fddcc, var_ba6e3b253b8d6774, var_7919b072847a36f2 = 0, var_fe1f2d43c5caacde) {
  function_dedbe8ae66600dd7("nm_overlord_crate_start", "nm_wave_start");
  obj = var_fe1f2d43c5caacde ?? % "hash_2e5e769ec4a03bbd";
  ob_story_mission_utils::function_689502f655e7322f(obj);
  waitframe();
  level.var_bc30025255a14f35 = 0;
  level.var_d80782906943f6df = 1;
  ob_story_mission_utils::function_315d79883d962ba7(level.var_bc30025255a14f35, level.var_d80782906943f6df);
  utility::add_fx("crate_vfx", "vfx_sat_wc_ai_cradle_spawn_burst_med_01");
  timer = 180;
  ob_story_mission_utils::function_52b66f28b690b7cd(timer);
  level utility::flag_set("nightmare_encouter_active");
  thread function_c0849cf1fb7dcd6a(var_b17f6dae1a6fddcc, "flag_shutdown_event_done", var_7919b072847a36f2, undefined, undefined, 0);
  level.scene_jungle_rhino_crate = utility::getStruct("scene_jungle_rhino_crate", "targetname");

  if(level.scene_jungle_rhino_crate) {
    level.scene_jungle_rhino_crate thread scene::play(undefined, "Pre-Hack");
    level.scene_jungle_rhino_crate scene::function_26e9262444e640fb(level, "drone_hack_rumble", "Types_Prop", 1);
    level.scene_jungle_rhino_crate thread function_f2ae6c65ec4484cd();
  }

  interact_struct = utility::getStruct("struct_jungle_rhino_crate_interact", "targetname");

  for(i = 0; i < level.var_d80782906943f6df; i++) {
    if(interact_struct) {
      thread function_3a21679ac3c4ce42(interact_struct, "flag_vent_" + i + "_closed");
    }
  }

  level utility::flag_wait("flag_all_crates_interacted_with");
  level notify(#"hash_64413f8853d99e37");
  level utility::flag_clear("nightmare_encouter_active");
  level utility::flag_set("flag_shutdown_event_done");
  function_8ceb8d68eef92e5c("nm_overlord_crate_end", "nm_wave_complete");
}

function function_ba12ecf1c780ade7() {
  for(i = 1; i <= level.players.size; i++) {
    scene_struct = utility::getStruct("scene_jungle_rhino_crate_" + i, "targetname");
    interact_struct = utility::getStruct("scene_jungle_rhino_crate_interact_" + i, "targetname");

    if(scene_struct && interact_struct) {
      scene_struct thread function_f2ae6c65ec4484cd();
      interact_struct thread function_3721174118b6e5ef(scene_struct);
    }
  }
}

function function_3721174118b6e5ef(scene_struct) {
  model = spawn("script_model", self.origin);
  model.angles = self.angles;
  model setModel(%"eqp_sat_wm_tablet");
  interact = interaction::register_interact(self.origin + (0, 0, 2), 32, &function_765f8a9a7c3f30ca, &"sat_ob_story_missions/rhino_crate_interact", undefined, undefined, undefined, "HINT_BUTTON");
  interact setuseholdduration(0);
  interact function_2e7823efdf3dfc69();
  interact makeunusable();
  model delete();
}

function function_2e7823efdf3dfc69() {
  self endon(#"hash_b5158dce28b99133");
  level utility::flag_wait("flag_disable_rhino_crates");
}

function function_765f8a9a7c3f30ca(var_9d64a5e2cee72c8f) {
  self notify(#"hash_b5158dce28b99133");
  var_9d64a5e2cee72c8f thread function_3a4f92f29a599876();
}

function function_f2ae6c65ec4484cd() {
  level utility::flag_wait("flag_killcount_event");
  ents = scene::get_entities();

  if(ents[0]) {
    level thread utility::play_loopsound_in_space("emt_sat_nightmare_crate_hum", ents[0].origin);
  }
}

function function_3a21679ac3c4ce42(struct, flag_name) {
  offset = (0, 0, 0);
  button = struct;
  interact = interaction::register_interact(button.origin + offset, 64, &function_34b06fc37e740f4b, &"sat_ob_story_missions/should_shutdown");
  interact.var_f66fb40d294f8ff3 = flag_name;
  interact setCursorHint("HINT_BUTTON");
  interact setuseholdduration(0);

  if(!isDefined(self.var_8029d4363972e15)) {
    self.var_8029d4363972e15 = [];
  }

  var_7755c399b0e4de3c = self.var_8029d4363972e15.size;
  self.var_8029d4363972e15[var_7755c399b0e4de3c] = ob_story_mission_utils::function_b9cb179f9577f32a(struct.origin, 24);
  function_2b8e3d3ae2a6414a(self.var_8029d4363972e15[var_7755c399b0e4de3c], 0);
  level utility::flag_wait(flag_name);
  snd::play("cin_sat_virgo_cradle_wormhole_open", struct.origin);
  ob_story_mission_utils::function_356faab252b1720a(self.var_8029d4363972e15[var_7755c399b0e4de3c]);
  level.var_bc30025255a14f35++;
  ob_story_mission_utils::function_315d79883d962ba7(level.var_bc30025255a14f35, level.var_d80782906943f6df);

  if(level.var_bc30025255a14f35 >= level.var_d80782906943f6df) {
    utility::flag_set("flag_all_crates_interacted_with");
    return;
  }

  function_70467d6be224da52("nm_overlord_crate_next");
}

function function_9e34569a4d2ea550(team = "team_hundred_ninety") {
  self.maxhealth = 1250;
  turret = namespace_b5d6686c7416637::function_9cd8cc32adbf26c6(self);
  waitframe();
  level.sentrysettings["ai_sentry_turret"].targetrange = 10000;
  level.sentrysettings["ai_sentry_turret"].burstmin = 55;
  level.sentrysettings["ai_sentry_turret"].burstmax = 60;
  level.sentrysettings["ai_sentry_turret"].pausemin = 0.2;
  level.sentrysettings["ai_sentry_turret"].pausemax = 0.4;
  level.sentrysettings["ai_sentry_turret"].spinuptime = 0.2;
  turret.isactive = 1;
  turret.team = team;
  visibility_mode::function_3afc3bc470c80e61(turret, turret.team);
  level notify(#"hash_323ddea58a826636", turret.team, [turret]);
  turret thread function_82f89f1886500a8d();
}

function function_bd6063946e66442c(player, timer = undefined) {
  self.maxhealth = 1250;
  turret = namespace_b5d6686c7416637::function_9cd8cc32adbf26c6(self);
  waitframe();
  level.sentrysettings["ai_sentry_turret"].targetrange = 10000;
  level.sentrysettings["ai_sentry_turret"].burstmin = 100;
  level.sentrysettings["ai_sentry_turret"].burstmax = 105;
  level.sentrysettings["ai_sentry_turret"].pausemin = 0.1;
  level.sentrysettings["ai_sentry_turret"].pausemax = 0.2;
  level.sentrysettings["ai_sentry_turret"].spinuptime = 0.1;
  turret.isactive = 1;
  turret.team = player.team;
  turret.var_3761ee502c4a6baa = 100000;
  turret hudoutlineenable("outline_nodepth_cyan");
  visibility_mode::function_3afc3bc470c80e61(turret, turret.team);
  level notify(#"hash_323ddea58a826636", turret.team, [turret]);

  if(isDefined(timer)) {
    turret thread function_e19e78c8e1c7475b(timer);
  }

  turret thread function_82f89f1886500a8d();
  turret.var_24954f14e27b448d = 0;
  turret setCanDamage(0);
}

function function_e19e78c8e1c7475b(timer) {
  self endon(#"death");
  level endon(#"hash_23dc72c206f93882");
  wait timer;
  self notify(#"hash_7c6aa09f86394538");
  self notify(#"kill_turret");
}

function function_82f89f1886500a8d() {
  self endon(#"death");
  self endon(#"hash_7c6aa09f86394538");
  level waittill(#"hash_23dc72c206f93882");
  self notify(#"kill_turret");
}

function spawn_dawg(var_c81cc0f78b19e8dd) {
  dawg = mp_agent::spawnnewagentaitype("sat_dawg_ob", self.origin, self.angles, "axis");
  var_345458a731640cf2 = utility::spawn_tag_origin(self.origin, self.angles);
  var_345458a731640cf2.team = "axis";
  waitframe();
  dawg dawg::function_870a7c5b157cdffb(var_345458a731640cf2);
  dawg.mode = var_c81cc0f78b19e8dd;
}

function function_d9ecb2d6f0703793(objective_info) {
  level utility::flag_wait("flag_crate_fail");
  self delete();
  ob_story_mission_utils::function_356faab252b1720a(objective_info);
}

function function_34b06fc37e740f4b(var_9d64a5e2cee72c8f) {
  self makeunusable();
  level utility::play_sound_in_space("equip_suitcase_defuse_button", self.origin);

  if(level.scene_jungle_rhino_crate) {
    level.scene_jungle_rhino_crate scene::play(var_9d64a5e2cee72c8f, "Hack");
  }
}

function function_5457286dafa242e4(var_b17f6dae1a6fddcc, var_fe1f2d43c5caacde) {
  function_dedbe8ae66600dd7("nm_overlord_flower_start", "nm_flower_start");
  obj = var_fe1f2d43c5caacde ?? % "hash_9a794525687e8e4";
  ob_story_mission_utils::function_689502f655e7322f(obj);
  var_3cfb25919f56dcd1 = function_3fc7f1f10018b737(120);
  ob_story_mission_utils::function_52b66f28b690b7cd(var_3cfb25919f56dcd1);
  level thread function_87419a1eee31a836(var_3cfb25919f56dcd1);
  waitframe();
  level utility::flag_set("nightmare_encouter_active");
  thread function_c0849cf1fb7dcd6a(var_b17f6dae1a6fddcc, "flag_flowers_killed");
  flowers = [];
  flowers[flowers.size] = "macguffin_flower_a";
  flowers[flowers.size] = "macguffin_flower_b";
  flowers[flowers.size] = "macguffin_flower_c";
  flowers[flowers.size] = "macguffin_flower_d";
  flowers[flowers.size] = "macguffin_flower_e";
  flowers[flowers.size] = "macguffin_flower_f";
  flowers[flowers.size] = "macguffin_flower_g";
  flowers[flowers.size] = "macguffin_flower_h";
  flowers[flowers.size] = "macguffin_flower_i";
  flowers[flowers.size] = "macguffin_flower_j";
  flowers[flowers.size] = "macguffin_flower_k";
  flowers[flowers.size] = "macguffin_flower_l";
  level.var_6d9a23107f9757f4 = 0;
  level.var_3bc8f455e56fda5 = 10;
  ob_story_mission_utils::function_315d79883d962ba7(level.var_6d9a23107f9757f4, level.var_3bc8f455e56fda5);

  for(i = 0; i < flowers.size; i++) {
    thread function_9b0cb421f6954d0(flowers[i]);
  }

  while(level.var_6d9a23107f9757f4 < 10) {
    wait 0.5;
  }

  level notify(#"hash_64413f8853d99e37");
  level utility::flag_clear("nightmare_encouter_active");
  level utility::flag_set("flag_flowers_killed");
  level notify(#"hash_aefc5c470125baf8");
  level notify(#"stop_circle");
  function_8ceb8d68eef92e5c("nm_overlord_flower_end", "nm_flower_complete");
}

function function_9b0cb421f6954d0(targetname, var_4975f0c972c2d80 = "outline_depth_red", team = "team_hundred_ninety") {
  iprintlnbold(targetname);

  var_4b86d93f7f57c529 = namespace_43842f1ced49a5cb::function_de2c4d2ad5187aa6(targetname, "closed", 500);
  spawn_struct = utility::getStruct(targetname, "script_noteworthy");

  if(isDefined(spawn_struct)) {
    playFX(level._effect["enemy_vfx"], spawn_struct.origin);
  }

  var_4b86d93f7f57c529.var_c14920fc47f00eb7[0] hudoutlineenable(var_4975f0c972c2d80);

  if(!isDefined(var_4b86d93f7f57c529)) {
    return;
  }

  wait 1;
  var_4b86d93f7f57c529 namespace_43842f1ced49a5cb::function_478504906294daf9("opening");

  if(!isDefined(level.ob.cysts)) {
    level.ob.cysts = [];
  }

  level.ob.cysts[level.ob.cysts.size] = var_4b86d93f7f57c529.var_c14920fc47f00eb7[0];
  var_4b86d93f7f57c529 function_c369d41857a6d522();
  level utility::flag_set(targetname);
  level.var_6d9a23107f9757f4++;
  var_4b86d93f7f57c529 namespace_43842f1ced49a5cb::function_478504906294daf9("dead");

  if(level.var_6d9a23107f9757f4 <= 10) {
    ob_story_mission_utils::function_315d79883d962ba7(level.var_6d9a23107f9757f4, level.var_3bc8f455e56fda5);

    if(isDefined(spawn_struct)) {
      angles = spawn_struct.angles;
      origin = spawn_struct.origin;
    } else {
      angles = (0, 0, 0);
      origin = var_4b86d93f7f57c529.var_c14920fc47f00eb7[0].origin;
    }

    if(level.var_6d9a23107f9757f4 <= 9) {
      playFX(level._effect["enemy_vfx"], origin);
      Parasite = mp_agent::spawnnewagentaitype("sat_spawner_zombie_parasite_ob", origin, angles, team);
      Parasite thread function_e86240e66825cb9("flag_flowers_killed");
      health = Parasite.health;
      new_health = health * 3;
      new_health = int(new_health);
      Parasite mp_agent::set_agent_health(new_health);
      wait 1;
      playFX(level._effect["enemy_vfx"], origin);
      Parasite = mp_agent::spawnnewagentaitype("sat_spawner_zombie_parasite_ob", origin, angles, team);
      Parasite thread function_e86240e66825cb9("flag_flowers_killed");
      health = Parasite.health;
      new_health = health * 3;
      new_health = int(new_health);
      Parasite mp_agent::set_agent_health(new_health);
    }
  }
}

function function_c369d41857a6d522() {
  self endon(#"weak_point_destroyed");
  level utility::flag_wait("flag_flowers_killed");
}

function function_d8646b4354e0e12a(var_fcb964ac6f23a112, var_e04c0425c57a325, radius = 1500, var_5e77624b2a04adb5, var_12f46ccabd8d331d = undefined, var_b17f6dae1a6fddcc, var_eb045fef9bcda4b8, var_1cd67039bb7e233d, var_fe1f2d43c5caacde) {
  function_dedbe8ae66600dd7("nm_overlord_boss_start", "nm_miniboss_start");
  var_fcb964ac6f23a112 = utility::getStruct(var_fcb964ac6f23a112, "targetname");
  var_e04c0425c57a325 = utility::getStructArray(var_e04c0425c57a325, "targetname");
  var_e04c0425c57a325 = arrayrandomize(var_e04c0425c57a325);
  level utility::flag_clear("nightmare_encouter_done");
  obj = var_fe1f2d43c5caacde ?? % "hash_58ceb76ce380e3be";
  ob_story_mission_utils::function_689502f655e7322f(obj);
  waitframe();
  var_a688b480c07f60ae = level.players.size;
  level.var_6e647fb3a5766b09 = var_a688b480c07f60ae;
  level.var_ff552d2355510bb7 = 0;
  ob_story_mission_utils::function_315d79883d962ba7(0, 1);
  wait 1;

  if(isDefined(var_12f46ccabd8d331d)) {
    var_631693a2a75f9966 = 20;
    start_radius = 6000;
    circle = function_21689e5c8bddd87c(var_fcb964ac6f23a112.origin, start_radius);
    circle brcirclemoveTo(var_fcb964ac6f23a112.origin[0], var_fcb964ac6f23a112.origin[1], radius, var_631693a2a75f9966);
    level thread function_1ba5643bacfcc530(circle, var_fcb964ac6f23a112.origin, var_fcb964ac6f23a112.origin, start_radius, radius, var_631693a2a75f9966);
    obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(var_fcb964ac6f23a112.origin, 24);
    wait var_631693a2a75f9966;
    ob_story_mission_utils::function_db37c902cddcf209(obj_id);

    if(level utility::flag("flag_disciple_circle")) {
      level thread function_3a869839c1e8160(circle);
    }
  }

  var_3cfb25919f56dcd1 = function_3fc7f1f10018b737(360);
  ob_story_mission_utils::function_52b66f28b690b7cd(var_3cfb25919f56dcd1);
  level thread function_87419a1eee31a836(var_3cfb25919f56dcd1);
  spawn_pos = getclosestpointonnavmesh(var_e04c0425c57a325[0].origin);
  playFX(level._effect["enemy_vfx"], spawn_pos + (0, 0, 32));
  level.var_765bfbd40bbe7f1f = mp_agent::spawnnewagentaitype("sat_spawner_zombie_disciple_skoll_hvt", spawn_pos, var_e04c0425c57a325[0].angles, "team_two_hundred");
  level.var_765bfbd40bbe7f1f.var_be5ccf6d16f6b59e = 1;
  level.var_765bfbd40bbe7f1f thread function_634b2e50345a3762("sat_spawner_zombie_disciple_skoll_hvt", self);
  thread function_71a629495c527f04(level.var_765bfbd40bbe7f1f);
  level utility::flag_set("nightmare_encouter_active");
  thread function_c0849cf1fb7dcd6a(var_b17f6dae1a6fddcc, "nightmare_encouter_done");
  level utility::delaycall(5, &utility::flag_set, "disciple_phase_01");
  level.var_765bfbd40bbe7f1f waittill(#"death");
  level notify(#"hash_64413f8853d99e37");
  level notify(#"hash_aefc5c470125baf8");
  level utility::flag_clear("nightmare_encouter_active");
  level utility::flag_set("nightmare_encouter_done");
  level notify(#"stop_circle");

  if(isDefined(circle)) {
    if(isDefined(circle.mapcircle)) {
      circle game_utility::questcircle_delete();
    }

    circle delete();
  }

  self.var_9be376218db54aba = undefined;
  function_8ceb8d68eef92e5c("nm_overlord_boss_dead");
}

function function_7610ada426867407(var_fcb964ac6f23a112, var_e04c0425c57a325, radius = 1500, var_5e77624b2a04adb5 = "sat_spawner_zombie_mimic_ob", var_12f46ccabd8d331d = undefined, var_b17f6dae1a6fddcc, var_eb045fef9bcda4b8 = 0, var_1cd67039bb7e233d = 1, var_fe1f2d43c5caacde) {
  function_dedbe8ae66600dd7("nm_overlord_boss_start", "nm_miniboss_start");
  var_fcb964ac6f23a112 = utility::getStruct(var_fcb964ac6f23a112, "targetname");
  var_e04c0425c57a325 = utility::getStructArray(var_e04c0425c57a325, "targetname");
  var_e04c0425c57a325 = arrayrandomize(var_e04c0425c57a325);
  level utility::flag_clear("nightmare_encouter_done");
  obj = var_fe1f2d43c5caacde ?? % "hash_58ceb76ce380e3be";
  ob_story_mission_utils::function_689502f655e7322f(obj);
  var_3cfb25919f56dcd1 = function_3fc7f1f10018b737(360);
  ob_story_mission_utils::function_52b66f28b690b7cd(var_3cfb25919f56dcd1);
  level thread function_87419a1eee31a836(var_3cfb25919f56dcd1);
  waitframe();
  var_a688b480c07f60ae = level.players.size;
  level.var_6e647fb3a5766b09 = var_a688b480c07f60ae;
  level.var_ff552d2355510bb7 = 0;
  ob_story_mission_utils::function_315d79883d962ba7(level.var_ff552d2355510bb7, level.var_6e647fb3a5766b09);
  wait 1;

  if(isDefined(var_12f46ccabd8d331d)) {
    var_631693a2a75f9966 = 20;
    start_radius = 6000;
    circle = function_21689e5c8bddd87c(var_fcb964ac6f23a112.origin, start_radius);
    circle brcirclemoveTo(var_fcb964ac6f23a112.origin[0], var_fcb964ac6f23a112.origin[1], radius, var_631693a2a75f9966);
    level thread function_1ba5643bacfcc530(circle, var_fcb964ac6f23a112.origin, var_fcb964ac6f23a112.origin, start_radius, radius, var_631693a2a75f9966);
    obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(var_fcb964ac6f23a112.origin, 24);
    wait var_631693a2a75f9966;
    ob_story_mission_utils::function_db37c902cddcf209(obj_id);

    if(level utility::flag("flag_disciple_circle")) {
      level thread function_3a869839c1e8160(circle);
    }
  }

  level.var_8dc544962712d2ff = [];

  for(i = 0; i < level.players.size; i++) {
    if(isarray(var_5e77624b2a04adb5)) {
      enemy_type = var_5e77624b2a04adb5[i];
    } else {
      enemy_type = var_5e77624b2a04adb5;
    }

    if(issubstr(enemy_type, "zom")) {
      team = "team_two_hundred";
    } else {
      team = "team_hundred_ninety";
    }

    spawn_pos = getclosestpointonnavmesh(var_e04c0425c57a325[i].origin);
    playFX(level._effect["enemy_vfx"], spawn_pos + (0, 0, 32));
    level.var_8dc544962712d2ff[i] = mp_agent::spawnnewagentaitype(enemy_type, spawn_pos, var_e04c0425c57a325[i].angles, team);
    level.var_8dc544962712d2ff[i] thread function_634b2e50345a3762(enemy_type, self);

    if(!var_eb045fef9bcda4b8) {
      thread function_71a629495c527f04(level.var_8dc544962712d2ff[i]);
    }

    waitframe();
  }

  level utility::flag_set("nightmare_encouter_active");

  if(var_1cd67039bb7e233d) {
    thread function_c0849cf1fb7dcd6a(var_b17f6dae1a6fddcc, "nightmare_encouter_done");
  }

  while(level.var_8dc544962712d2ff.size) {
    level.var_8dc544962712d2ff = utility::array_removedead_or_dying(level.var_8dc544962712d2ff);
    wait 0.5;
  }

  level notify(#"hash_64413f8853d99e37");
  level notify(#"hash_aefc5c470125baf8");
  level utility::flag_clear("nightmare_encouter_active");
  level utility::flag_set("nightmare_encouter_done");
  level notify(#"stop_circle");

  if(isDefined(circle)) {
    if(isDefined(circle.mapcircle)) {
      circle game_utility::questcircle_delete();
    }

    circle delete();
  }

  self.var_9be376218db54aba = undefined;
  function_8ceb8d68eef92e5c("nm_overlord_boss_dead");
}

function function_3a869839c1e8160(circle) {
  level utility::flag_wait("disciple_phase_01");
  var_631693a2a75f9966 = 1;
  var_d3fb25b30951cc1e = 1500;
  radius = 1200;
  nm_church_interior = utility::getStruct("nm_church_interior", "targetname");
  circle brcirclemoveTo(nm_church_interior.origin[0], nm_church_interior.origin[1], radius, var_631693a2a75f9966);
  level thread function_1ba5643bacfcc530(circle, nm_church_interior.origin, nm_church_interior.origin, var_d3fb25b30951cc1e, radius, var_631693a2a75f9966);
  obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(nm_church_interior.origin, 24);
  wait var_631693a2a75f9966;
  ob_story_mission_utils::function_db37c902cddcf209(obj_id);
  level utility::flag_wait("disciple_phase_04");
  var_d3fb25b30951cc1e = 900;
  radius = 500;
  circle brcirclemoveTo(nm_church_interior.origin[0], nm_church_interior.origin[1], radius, var_631693a2a75f9966);
  level thread function_1ba5643bacfcc530(circle, nm_church_interior.origin, nm_church_interior.origin, var_d3fb25b30951cc1e, radius, var_631693a2a75f9966);
  obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(nm_church_interior.origin, 24);
  wait var_631693a2a75f9966;
  ob_story_mission_utils::function_db37c902cddcf209(obj_id);
}

function function_634b2e50345a3762(enemy_type, activity_instance) {
  switch (enemy_type) {
    case #"hash_7f17897ddebdb20b":
      function_d2101c607d6cab99(0.35);
      break;
    case #"hash_1725650eddbaac48":
      function_d2101c607d6cab99(0.5);
      break;
    case #"hash_5c8766ad02e29c79":
      self setModel("c_sat_ava_opforce_shocktroop_guild_body_1_b");

      if(isDefined(self.headmodel)) {
        self detach(self.headmodel);
      }

      self attach("c_sat_ava_opforce_shocktroop_guild_head_1_b");
      self.headmodel = "c_sat_ava_opforce_shocktroop_guild_head_1_b";
      function_d2101c607d6cab99(2);
      break;
    case #"hash_c47491593874be01":
      thread function_a60cd6315c37bac1();
      function_d2101c607d6cab99(1.5);
      break;
    case #"hash_e01cc337296e937":
      function_d2101c607d6cab99(0.75);
      break;
    case #"hash_fa16cbd09529412a":
      function_f2f3e02b9264fb20(0.2);
      thread function_f9938e7cc8cb67f0(activity_instance);
      break;
    case #"hash_206eb6dd893d4121":
      health = 2 + level.players.size * 0.5;
      function_d2101c607d6cab99(health);
      thread function_fd105ccf5977ab37(activity_instance);
    default:
      break;
  }
}

function function_f2f3e02b9264fb20(scalar) {
  if(isDefined(level.var_f84850bd17008892)) {
    var_e160610e2a0a8062 = level.var_f84850bd17008892.health;
    new_health = var_e160610e2a0a8062 * level.players.size * scalar;
    new_health = int(new_health);
    level.var_f84850bd17008892 mp_agent::set_agent_health(new_health);
  }
}

function function_d2101c607d6cab99(scalar) {
  var_889cd022ed1c6e75 = self.health;
  new_health = var_889cd022ed1c6e75 * scalar;
  new_health = int(new_health);
  mp_agent::set_agent_health(new_health);
}

function function_f9938e7cc8cb67f0(activity_instance) {
  level.var_f84850bd17008892 = self;
  level._effect["harper_slam"] = loadfxasset("vfx_sat_wc_vgo_boss_hand_aoe_ring_01");
  level.var_f84850bd17008892 thread function_757b5d0d38b05c58();
  level.var_f84850bd17008892 thread function_35b59581023acd87();
}

function function_35b59581023acd87() {
  while(isalive(level.var_f84850bd17008892)) {
    level.var_f84850bd17008892 waittill(#"hash_f7c1c0c22149ff40");

    iprintlnbold(level.var_abbebdb114e4f57f);

    switch (level.var_abbebdb114e4f57f) {
      case 1:
        break;
      case 2:

        iprintlnbold("<dev string:x24>");

        level utility::flag_set("disciple_phase_01");
        function_987f9468628946a0();
        break;
      case 3:

        iprintlnbold("<dev string:x36>");

        level utility::flag_set("disciple_phase_02");
        function_987f9468628946a0();
        break;
      case 4:
        level utility::flag_set("disciple_phase_03");

        iprintlnbold("<dev string:x48>");

        function_987f9468628946a0();
        break;
      case 5:

        iprintlnbold("<dev string:x5a>");

        level utility::flag_set("disciple_phase_04");
        function_987f9468628946a0();
        break;
    }
  }
}

function function_12b9914c7e9a2d60() {
  level.var_f84850bd17008892 endon(#"death");
  level.var_f84850bd17008892.ignoreme = 1;
  level.var_f84850bd17008892.ignoreall = 1;
  level.var_f84850bd17008892 thread function_fa2a4a74d04185e(level.var_f84850bd17008892.origin);
  agents = getaiarray();

  foreach(var_9413a6189a45c7de in agents) {
    if(issubstr(var_9413a6189a45c7de.classname, "disciple") || issubstr(var_9413a6189a45c7de.classname, "mangler")) {
      continue;
    }

    playFX(level._effect["enemy_vfx"], var_9413a6189a45c7de.origin);
    var_9413a6189a45c7de kill();
  }

  wait 2;
  playFX(level._effect["enemy_vfx"], level.var_f84850bd17008892.origin);
  nm_miniboss_teleport = utility::getStruct("nm_miniboss_teleport", "targetname");
  var_caf65dc7e460dcf4 = level utility::function_1808878d1c511ce8(level.var_f84850bd17008892.origin, level.var_f84850bd17008892.angles);
  level.var_f84850bd17008892 linkTo(var_caf65dc7e460dcf4);
  playFXOnTag(level._effect["disciple_trail_vfx"], level.var_f84850bd17008892, "tag_origin");
  n_speed = 1.2;
  var_caf65dc7e460dcf4 moveTo(nm_miniboss_teleport.origin, n_speed);
  var_caf65dc7e460dcf4 waittill(#"movedone");
  wait 2;
  level.var_f84850bd17008892 thread function_fa2a4a74d04185e(level.var_f84850bd17008892.origin);
  function_d0432fb12eb868b("nm_incoming_strike");
  snd::play("CHURCH_SIREN_SFX_ALIAS", (4907, -3447, 5389));
  level thread function_e68ea7f6b97ccd83();
  wait 5;
  nm_miniboss_teleport_end = utility::getStruct("nm_miniboss_teleport_end", "targetname");
  var_caf65dc7e460dcf4 moveTo(nm_miniboss_teleport_end.origin, n_speed);
  var_caf65dc7e460dcf4 waittill(#"movedone");
  level.var_f84850bd17008892 unlink();
  level.var_f84850bd17008892.ignoreme = 0;
  level.var_f84850bd17008892.ignoreall = 0;
  level.var_f84850bd17008892 setCanDamage(1);
  var_caf65dc7e460dcf4 delete();
  stopFXOnTag(level._effect["disciple_trail_vfx"], level.var_f84850bd17008892, "tag_origin");
}

function function_987f9468628946a0() {
  level.var_f84850bd17008892 endon(#"death");
  level.var_f84850bd17008892.ignoreme = 1;
  level.var_f84850bd17008892.ignoreall = 1;
  level.var_f84850bd17008892 thread function_fa2a4a74d04185e(level.var_f84850bd17008892.origin);
  agents = getaiarray();

  foreach(var_9413a6189a45c7de in agents) {
    if(issubstr(var_9413a6189a45c7de.classname, "disciple") || issubstr(var_9413a6189a45c7de.classname, "mangler")) {
      continue;
    }

    playFX(level._effect["enemy_vfx"], var_9413a6189a45c7de.origin);
    var_9413a6189a45c7de kill();
  }

  wait 2;
  playFX(level._effect["enemy_vfx"], level.var_f84850bd17008892.origin);
  nm_miniboss_teleport = utility::getStruct("nm_miniboss_teleport", "targetname");

  if(isDefined(nm_miniboss_teleport)) {
    var_caf65dc7e460dcf4 = level utility::function_1808878d1c511ce8(level.var_f84850bd17008892.origin, level.var_f84850bd17008892.angles);
    level.var_f84850bd17008892 linkTo(var_caf65dc7e460dcf4);
  }

  playFXOnTag(level._effect["disciple_trail_vfx"], level.var_f84850bd17008892, "tag_origin");
  n_speed = 1.2;
  var_caf65dc7e460dcf4 moveTo(nm_miniboss_teleport.origin, n_speed);
  var_caf65dc7e460dcf4 waittill(#"movedone");
  wait 2;
  level.var_f84850bd17008892 thread function_fa2a4a74d04185e(level.var_f84850bd17008892.origin);
  function_d0432fb12eb868b("nm_incoming_strike");
  snd::play("evt_aries_nightmare_barge_airstrike_siren", (4907, -3447, 5389));
  level thread function_3e4a1b748b1f57aa();
  wait 7;
  nm_miniboss_teleport_end = utility::getStruct("nm_miniboss_teleport_end", "targetname");

  if(isDefined(nm_miniboss_teleport_end)) {
    var_caf65dc7e460dcf4 moveTo(nm_miniboss_teleport_end.origin, n_speed);
    var_caf65dc7e460dcf4 waittill(#"movedone");
  }

  level.var_f84850bd17008892 unlink();
  level.var_f84850bd17008892.ignoreme = 0;
  level.var_f84850bd17008892.ignoreall = 0;
  var_caf65dc7e460dcf4 delete();
  stopFXOnTag(level._effect["disciple_trail_vfx"], level.var_f84850bd17008892, "tag_origin");
}

function function_3e4a1b748b1f57aa(owner) {
  utility::flag_wait("toma_strike_initialized");
  utility::add_fx("toma_strike_target", "vfx_sat_wc_vgo_boss_attack_target_01");
  var_28ed962522598df3 = toma_strike::function_2828cb52fc7c81ef();
  toma_strike::function_3d12a331ff768e38(var_28ed962522598df3);
  level.toma_weapon_name = "toma_proj_sat_ob_virgo";
  level.var_d2057eb693bfdb83 = "ks_toma_strike_cluster_sat_ob_virgo";
  num_shots = 4;

  if(!isDefined(owner)) {
    owner = level.var_f84850bd17008892;
  }

  nm_church_toma_pos_01 = utility::getStructArray("nm_church_toma_pos_01", "targetname");
  nm_church_toma_pos_02 = utility::getStructArray("nm_church_toma_pos_02", "targetname");
  nm_church_toma_pos_03 = utility::getStructArray("nm_church_toma_pos_03", "targetname");
  nm_church_toma_pos_04 = utility::getStructArray("nm_church_toma_pos_04", "targetname");
  level.var_f84850bd17008892 thread function_fa2a4a74d04185e(level.var_f84850bd17008892.origin);

  foreach(var_c2fef4b9ecec49b0 in nm_church_toma_pos_01) {
    var_710f1e0baf1c29ff = level utility::function_1808878d1c511ce8(var_c2fef4b9ecec49b0.origin, var_c2fef4b9ecec49b0.origin);
    level thread utility::play_sound_in_space("evt_plr_incoming_cradle_attack_01", var_710f1e0baf1c29ff.origin + (0, 0, 600));
    level thread utility::play_sound_in_space("maaws_reticle_locked", var_710f1e0baf1c29ff.origin);
    level thread function_22126bf9e438ead6(owner, var_710f1e0baf1c29ff, num_shots, 64, 256);
  }

  wait 2;
  level.var_f84850bd17008892 thread function_fa2a4a74d04185e(level.var_f84850bd17008892.origin);

  foreach(var_c2fef4b9ecec49b0 in nm_church_toma_pos_02) {
    var_710f1e0baf1c29ff = level utility::function_1808878d1c511ce8(var_c2fef4b9ecec49b0.origin, var_c2fef4b9ecec49b0.origin);
    level thread utility::play_sound_in_space("evt_plr_incoming_cradle_attack_01", var_710f1e0baf1c29ff.origin + (0, 0, 600));
    level thread utility::play_sound_in_space("maaws_reticle_locked", var_710f1e0baf1c29ff.origin);
    level thread function_22126bf9e438ead6(owner, var_710f1e0baf1c29ff, num_shots, 64, 256);
  }

  wait 2;
  level.var_f84850bd17008892 thread function_fa2a4a74d04185e(level.var_f84850bd17008892.origin);

  foreach(var_c2fef4b9ecec49b0 in nm_church_toma_pos_03) {
    var_710f1e0baf1c29ff = level utility::function_1808878d1c511ce8(var_c2fef4b9ecec49b0.origin, var_c2fef4b9ecec49b0.origin);
    level thread utility::play_sound_in_space("evt_plr_incoming_cradle_attack_01", var_710f1e0baf1c29ff.origin + (0, 0, 600));
    level thread utility::play_sound_in_space("maaws_reticle_locked", var_710f1e0baf1c29ff.origin);
    level thread function_22126bf9e438ead6(owner, var_710f1e0baf1c29ff, num_shots, 64, 256);
  }

  wait 2;
  level.var_f84850bd17008892 thread function_fa2a4a74d04185e(level.var_f84850bd17008892.origin);

  foreach(var_c2fef4b9ecec49b0 in nm_church_toma_pos_04) {
    var_710f1e0baf1c29ff = level utility::function_1808878d1c511ce8(var_c2fef4b9ecec49b0.origin, var_c2fef4b9ecec49b0.origin);
    level thread utility::play_sound_in_space("evt_plr_incoming_cradle_attack_01", var_710f1e0baf1c29ff.origin + (0, 0, 600));
    level thread utility::play_sound_in_space("maaws_reticle_locked", var_710f1e0baf1c29ff.origin);
    level thread function_22126bf9e438ead6(owner, var_710f1e0baf1c29ff, num_shots, 64, 256);
  }

  wait 5;
}

function function_757b5d0d38b05c58() {
  var_f84850bd17008892 = self;
  var_bf1316595b384341 = var_f84850bd17008892.health;
  var_46d1b44fc5e4eb7b = 5;
  level.var_abbebdb114e4f57f = 1;

  while(isalive(var_f84850bd17008892)) {
    var_f84850bd17008892 waittill(#"damage");

    while(level.var_abbebdb114e4f57f < var_46d1b44fc5e4eb7b + 1) {
      var_1b427daee5caa57c = var_bf1316595b384341 - var_bf1316595b384341 / var_46d1b44fc5e4eb7b * level.var_abbebdb114e4f57f;

      while(var_f84850bd17008892.health > var_1b427daee5caa57c) {
        waitframe();
      }

      var_f84850bd17008892 notify(#"hash_f7c1c0c22149ff40");
      level.var_abbebdb114e4f57f++;
    }
  }
}

function function_fd105ccf5977ab37(activity_instance) {
  var_d5b3222075908a28 = self;
  var_d5b3222075908a28.mode = "attack";
  var_d5b3222075908a28 hudoutlineenable("outline_nodepth_red");
  var_d5b3222075908a28.turret hudoutlineenable("outline_nodepth_red");
  var_d5b3222075908a28.var_128d0f326e6e2418.var_d28e878d2a0e2811 = 0.25;
  var_d5b3222075908a28.var_128d0f326e6e2418.var_88ee7431f26db99a = 0.25;
  var_d5b3222075908a28.var_128d0f326e6e2418.var_661ea1fdb3b0e70d = 1;
  var_d5b3222075908a28.var_128d0f326e6e2418.var_eba7e927c5c2c8df = 0.375;
  var_d5b3222075908a28.var_128d0f326e6e2418.missilecooldown = 7.5;
  var_d5b3222075908a28.var_128d0f326e6e2418.var_93d81c17f963b491 = 0.75;
  var_d5b3222075908a28.var_128d0f326e6e2418.var_5d8f188f4860eb1e = 175;
  var_d5b3222075908a28.var_128d0f326e6e2418.var_10444dd5203a45b0 = 1;
  var_d5b3222075908a28.var_128d0f326e6e2418.dawglifetime = -1;
  var_d5b3222075908a28.var_128d0f326e6e2418.walkanimrate = 2;
  var_d5b3222075908a28 thread function_b451e773aa533a4f();
  var_d5b3222075908a28 thread function_50e6dab9cb1cae8d();

  while(isalive(var_d5b3222075908a28)) {
    var_d5b3222075908a28 waittill(#"hash_734fd6daea877688");

    if(var_d5b3222075908a28.mode == "attack") {
      var_d5b3222075908a28.mode = "sentry";
      var_d5b3222075908a28 thread function_116da08143fd1219(activity_instance);
      continue;
    }

    var_d5b3222075908a28.mode = "attack";
    var_d5b3222075908a28.ignoreme = 0;
  }
}

function function_b451e773aa533a4f() {
  var_d5b3222075908a28 = self;
  utility::add_fx("dawg_vfx", "vfx_sat_wc_gameplay_nightmare_shards_01");
  utility::add_fx("dawg_grenade_vfx", "vfx_sat_core_smktrail_st_grenade");
  utility::add_fx("adds_vfx", "vfx_sat_wc_ai_cradle_spawn_burst_med_01");

  while(isalive(var_d5b3222075908a28)) {
    playFXOnTag(level._effect["dawg_vfx"], var_d5b3222075908a28, "tag_origin");
    wait 10;
  }
}

function function_50e6dab9cb1cae8d() {
  var_d5b3222075908a28 = self;
  var_bf1316595b384341 = var_d5b3222075908a28.health;
  var_46d1b44fc5e4eb7b = 5;
  var_abbebdb114e4f57f = 1;

  while(isalive(var_d5b3222075908a28)) {
    while(var_abbebdb114e4f57f < var_46d1b44fc5e4eb7b + 1) {
      var_1b427daee5caa57c = var_bf1316595b384341 - var_bf1316595b384341 / var_46d1b44fc5e4eb7b * var_abbebdb114e4f57f;

      while(var_d5b3222075908a28.health > var_1b427daee5caa57c) {
        waitframe();
      }

      var_d5b3222075908a28 notify(#"hash_734fd6daea877688");
      var_abbebdb114e4f57f++;
    }
  }
}

function function_116da08143fd1219(activity_instance) {
  var_d5b3222075908a28 = self;
  var_d5b3222075908a28 endon(#"death");
  var_a805fb57e117365 = var_d5b3222075908a28.origin;
  var_3f889b1942191f4e = utility::spawn_model("eqp_sat_wm_bubble_shield_razor", var_a805fb57e117365, var_d5b3222075908a28.angles);
  var_3f889b1942191f4e setscriptablepartstate(#"visibility", #"show");
  var_3f889b1942191f4e setscriptablepartstate(#"active", #"active");
  var_d5b3222075908a28 childthread utility::delete_on_death(var_3f889b1942191f4e);
  activity_instance thread bubble_shield(var_3f889b1942191f4e, var_d5b3222075908a28);
  activity_instance thread function_208f70a257f47dcb(var_d5b3222075908a28);
  var_d5b3222075908a28 childthread function_9ed864247ce8fd9c();
  var_d5b3222075908a28 childthread function_3575580a91f5392f();
  level utility::flag_set("flag_dawg_shield");
  level waittill(#"hash_e95ced04f8eba21a");
  level utility::flag_clear("flag_dawg_shield");

  if(var_d5b3222075908a28.mode == "sentry" || var_d5b3222075908a28.mode == "inactive") {
    var_d5b3222075908a28 notify(#"hash_734fd6daea877688");
  }
}

function function_9ed864247ce8fd9c() {
  level endon(#"hash_e95ced04f8eba21a");
  var_d5b3222075908a28 = self;
  var_5e943102167d6e16 = 10000;

  while(true) {
    wait randomfloatrange(3, 5);
    [closest_player] = sortbydistance(level.players, var_d5b3222075908a28.origin);

    if(closest_player) {
      distance_squared = distancesquared(closest_player.origin, var_d5b3222075908a28.origin);
      var_f5036a6bd93a7a6 = sqrt(distance_squared);

      if(distance_squared < var_5e943102167d6e16 * var_5e943102167d6e16) {
        level thread utility::play_sound_in_space("weap_mortar_fire_dist_aries", var_d5b3222075908a28.origin);
        var_464f09d1ca1324d6 = vectorNormalize(closest_player.origin - var_d5b3222075908a28.origin);
        var_b3f6098a923ac98a = vectorNormalize(var_d5b3222075908a28.origin + (0, 0, 32) - var_d5b3222075908a28.origin);
        normalized_velocity = var_464f09d1ca1324d6 + var_b3f6098a923ac98a;
        velocity = normalized_velocity * (var_f5036a6bd93a7a6 * 0.4 + 200);
        grenade = magicgrenademanual("sat_cluster_grenade_ob", var_d5b3222075908a28.origin + (0, 0, 48), velocity, 2, var_d5b3222075908a28);

        foreach(player in level.players) {
          player thread function_de19cd86440d720c();
        }

        playFXOnTag(level._effect["dawg_vfx"], grenade, "tag_origin");
        playFXOnTag(level._effect["dawg_grenade_vfx"], grenade, "tag_origin");
      }
    }
  }
}

function function_de19cd86440d720c() {
  self notify(#"hash_fce8b161b387ecc");
  self endon(#"hash_fce8b161b387ecc");
  level endon(#"hash_e95ced04f8eba21a");
  self endon(#"death");

  while(true) {
    self waittill(#"grenade_fire", grenade, objweapon, tickpercent, originalowner);
    grenade.originalowner = originalowner;
  }
}

function function_3575580a91f5392f() {
  level endon(#"hash_e95ced04f8eba21a");
  var_d5b3222075908a28 = self;
  var_e41db6ea11f523e7 = 125;

  while(true) {
    [closest_player] = sortbydistance(level.players, var_d5b3222075908a28.origin);

    if(distancesquared(closest_player.origin, var_d5b3222075908a28.origin) < var_e41db6ea11f523e7 * var_e41db6ea11f523e7) {
      var_d5b3222075908a28.mode = "sentry";
      var_d5b3222075908a28.ignoreme = 0;
    } else {
      var_d5b3222075908a28.mode = "inactive";
      var_d5b3222075908a28.ignoreme = 1;
    }

    waitframe();
  }
}

function function_466b5596b86398f5() {
  var_d5b3222075908a28 = self;
  var_a75df5d59bae0829 = 160;
  var_cbebfc6feff183e9 = [(0, var_a75df5d59bae0829, 0), (var_a75df5d59bae0829, 0, 0), (0, var_a75df5d59bae0829 * -1, 0), (var_a75df5d59bae0829 * -1, 0, 0)];
  wait 1;

  for(i = 0; i < level.players.size; i++) {
    spawn_pos = getclosestpointonnavmesh(var_d5b3222075908a28.origin + var_cbebfc6feff183e9[i]);
    playFX(level._effect["adds_vfx"], spawn_pos + (0, 0, 32));
    bot = mp_agent::spawnnewagentaitype("sat_ob_enemy_guild_bot", spawn_pos, undefined, "team_hundred_ninety");
    bot thread function_e86240e66825cb9("aries_big_dawg_killed");
  }
}

function function_208f70a257f47dcb(var_d5b3222075908a28) {
  var_8be60dae09e4903d = self;
  var_d5b3222075908a28 waittill(#"hash_734fd6daea877688");
  BubbleShield = var_8be60dae09e4903d.shield;

  if(arraycontains(level.var_a0dcc921bb9a5edb, BubbleShield)) {
    var_8be60dae09e4903d bubble_shield_end(BubbleShield);
  }
}

function function_71a629495c527f04(boss) {
  obj_id = ob_story_mission_utils::function_804834359f20ef5a(boss, 96);
  function_2b8e3d3ae2a6414a(obj_id, 0);
  boss waittill(#"death");
  ob_story_mission_utils::function_356faab252b1720a(obj_id);
  function_d0432fb12eb868b("nm_miniboss_defeated");

  if(isDefined(level.var_ff552d2355510bb7)) {
    level.var_ff552d2355510bb7++;
    ob_story_mission_utils::function_315d79883d962ba7(level.var_ff552d2355510bb7, level.var_6e647fb3a5766b09);
  }
}

function function_42e91f7f01c13c97(var_db648a65d028f89c, killstreak_name, encounter_name, var_fe1f2d43c5caacde) {
  var_98370c41fcf4f1ac = 420;
  level utility::flag_set("flag_killcount_event");
  obj = var_fe1f2d43c5caacde ?? % "hash_3cff3470e9aafa2b";
  ob_story_mission_utils::function_689502f655e7322f(obj);
  ob_story_mission_utils::function_52b66f28b690b7cd(var_98370c41fcf4f1ac);
  level thread function_87419a1eee31a836(var_98370c41fcf4f1ac);

  if(!isDefined(level.var_bf854f45c48b4f6f)) {
    level.var_bf854f45c48b4f6f = 0;
  }

  if(level.var_3e32ff3121dd8dbf > 100) {
    level.var_d94a8b418a9c1345 ob_story_mission_utils::function_315d79883d962ba7(0, 100);
  } else {
    level.var_d94a8b418a9c1345 ob_story_mission_utils::function_315d79883d962ba7(0, level.var_3e32ff3121dd8dbf);
  }

  function_7051cb86bab546da();

  if(level.var_3e32ff3121dd8dbf > 100) {
    level.var_d94a8b418a9c1345 ob_story_mission_utils::function_315d79883d962ba7(100, 100);
  } else {
    level.var_d94a8b418a9c1345 ob_story_mission_utils::function_315d79883d962ba7(level.var_3e32ff3121dd8dbf, level.var_3e32ff3121dd8dbf);
  }

  wait 0.5;
  level utility::flag_set("flag_killstreak_frenzy_complete");
  level utility::flag_clear("flag_killcount_event");
  level notify(#"hash_aefc5c470125baf8");
  function_8ceb8d68eef92e5c(undefined, "nm_wave_complete");
}

function function_7051cb86bab546da() {
  function_d0432fb12eb868b("nm_wave_threat_start");
  level thread function_b6d3a782679229ae("first_wave_smoke", "flag_killcount_round_1_done");
  round = 1;
  thread function_c0849cf1fb7dcd6a("encounter_nm_jungle_activity_first_wave", "flag_killcount_round_1_done", undefined, 3);

  while(level.var_bf854f45c48b4f6f < level.var_3e32ff3121dd8dbf / 3) {
    waitframe();
  }

  level notify(#"hash_f8318a5d48451de5");
  waitframe();
  level utility::flag_set("flag_killcount_round_1_done");
  var_ad30c944bbd232d7 = 1.5;
  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", var_ad30c944bbd232d7, undefined, level.players, undefined, undefined, 1);
  function_d0432fb12eb868b("nm_wave_threat_end");
  wait 8;
  level utility::flag_set("flag_killcount_event");
  waitframe();
  level utility::flag_set("flag_enable_super_sprint");
  function_d0432fb12eb868b("nm_wave_threat_start");
  level thread function_b6d3a782679229ae("second_wave_smoke", "flag_killcount_round_2_done");
  round = 2;
  thread function_c0849cf1fb7dcd6a("encounter_nm_jungle_activity_second_wave", "flag_killcount_round_2_done", undefined, 3);

  while(level.var_bf854f45c48b4f6f < 0.666667 * level.var_3e32ff3121dd8dbf) {
    waitframe();
  }

  level notify(#"hash_f8318a5d48451de5");
  waitframe();
  level utility::flag_clear("flag_enable_super_sprint");
  level utility::flag_set("flag_killcount_round_2_done");
  var_ad30c944bbd232d7 = 1.5;
  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", var_ad30c944bbd232d7, undefined, level.players, undefined, undefined, 1);
  function_d0432fb12eb868b("nm_wave_threat_end");
  wait 8;
  level utility::flag_set("flag_killcount_event");
  function_d0432fb12eb868b("nm_wave_threat_start");
  level thread function_b6d3a782679229ae("first_wave_smoke", "flag_killcount_round_3_done");
  level thread function_b6d3a782679229ae("second_wave_smoke", "flag_killcount_round_3_done");
  level thread function_584503c73da6c757("first_wave_smoke", "sat_spawner_zombie_mangler_ob");
  level thread function_584503c73da6c757("second_wave_smoke", "sat_spawner_zombie_mangler_ob");
  round = 3;
  thread function_c0849cf1fb7dcd6a("encounter_nm_jungle_activity_final_wave", "flag_killcount_round_3_done", undefined, 3);

  while(level.var_bf854f45c48b4f6f < level.var_3e32ff3121dd8dbf) {
    waitframe();
  }

  level notify(#"hash_f8318a5d48451de5");
  waitframe();
  level utility::flag_set("flag_killcount_round_3_done");
}

function function_b6d3a782679229ae(struct, var_5ef721c0a6115cda, vfx_name = "spawn_smoke") {
  offset = (0, 0, 0);
  var_63333fc56644e6d1 = utility::getStruct(struct, "targetname");

  if(!isDefined(var_63333fc56644e6d1)) {
    return;
  }

  tag = utility::function_1808878d1c511ce8(var_63333fc56644e6d1.origin + offset, var_63333fc56644e6d1.angles);
  playFXOnTag(level._effect[vfx_name], tag, "tag_origin");
  level utility::flag_wait(var_5ef721c0a6115cda);
  stopFXOnTag(level._effect[vfx_name], tag, "tag_origin");
  tag delete();
}

function function_c840b1ed9fc15180(ent, var_5ef721c0a6115cda, vfx_name = "spawn_smoke") {
  if(!isDefined(ent)) {
    return;
  }

  playFXOnTag(level._effect[vfx_name], ent, "tag_origin");
  level utility::flag_wait(var_5ef721c0a6115cda);
  stopFXOnTag(level._effect[vfx_name], ent, "tag_origin");
}

function function_584503c73da6c757(var_dc6a4b4b351da087, spawner, delay = 3) {
  struct = utility::getStruct(var_dc6a4b4b351da087, "targetname");
  wait delay;
  Mauler = mp_agent::spawnnewagentaitype(spawner, struct.origin, struct.angles, "team_two_hundred");
  playFX(level._effect["enemy_vfx"], struct.origin + (0, 0, 32));
  Mauler thread function_e86240e66825cb9("flag_killcount_round_3_done");
}

function function_3a4f92f29a599876() {
  player = self;
  player val::set("remote_robot", "damage", 0);
  player utility::delaythread(5, &val::reset, "remote_robot", "damage");
  streakinfo = killstreak_utility::createstreakinfo("remote_robot", player);
  player remote_robot::function_f71b4ae9d3d63954(streakinfo);
  player.var_86184f3722256cb4 = 1;
  player thread function_1eee3e0a19286f50();
}

function function_a692124aa18ee7e1(wait_time) {
  wait 10;

  foreach(player in level.players) {
    var_ad30c944bbd232d7 = 1.5;

    if(player.var_86184f3722256cb4) {
      level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", var_ad30c944bbd232d7, undefined, level.players, undefined, undefined, 1);
      player thread juggernaut::jugg_removejuggernaut();
      player.var_86184f3722256cb4 = 0;
    }
  }
}

function function_d70116dfa7c8c8f3() {
  wait 20;
  level notify(#"hash_88a5c9221727633d");
}

function function_fd61f758c65ef98d() {
  player = self;
  player thread function_488727fe39444616(player.origin);
  player val::set("hellstorm_missile", "damage", 0);
  player utility::delaythread(15, &val::reset_all, "hellstorm_missile");
  streakinfo = killstreak_utility::createstreakinfo("hellstorm_missile", player);
  player hellstorm_missile::function_1562fb0708734323(streakinfo, player.origin);
  level thread function_d70116dfa7c8c8f3();
}

function function_a8ba693773d8fd99() {
  player = self;
  player thread function_488727fe39444616(player.origin);
  player val::set("vtol_warship", "damage", 0);
  player utility::delaythread(5, &val::reset_all, "vtol_warship");
  streakinfo = killstreak_utility::createstreakinfo("vtol_warship", player);
  player vtol_warship::function_f912c4bac1ef4021(streakinfo);
  level thread function_d70116dfa7c8c8f3();
}

function function_1eee3e0a19286f50() {
  player = self;
  player waittill(#"remote_robot_ended");
  player val::set("post_remote_robot", "damage", 0);
  player utility::delaythread(5, &val::reset_all, "post_remote_robot");
}

function function_bad3def5cf63c2b9(var_fcb964ac6f23a112, var_e04c0425c57a325, radius = 1500, var_5e77624b2a04adb5 = "sat_spawner_zombie_mimic_ob", var_12f46ccabd8d331d = undefined, team = "team_two_hundred", var_4ca5593fc67f8119 = 0) {
  function_dedbe8ae66600dd7("nm_overlord_boss_start", "nm_boss_start");
  self.var_9be376218db54aba = "sat_ob_objectivemarker_nm_big_boss";
  var_fcb964ac6f23a112 = utility::getStruct(var_fcb964ac6f23a112, "targetname");
  var_e04c0425c57a325 = utility::getStructArray(var_e04c0425c57a325, "targetname");
  var_e04c0425c57a325 = arrayrandomize(var_e04c0425c57a325);
  level utility::flag_clear("nightmare_encouter_done");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_1d6c1f3ae5d084d5");
  var_a688b480c07f60ae = 1;
  level.var_6e647fb3a5766b09 = var_a688b480c07f60ae;
  level.var_ff552d2355510bb7 = 0;
  wait 1;

  if(isDefined(var_12f46ccabd8d331d)) {
    if(var_4ca5593fc67f8119 == 1) {
      var_631693a2a75f9966 = 8;
    } else {
      var_631693a2a75f9966 = 20;
    }

    start_radius = 6000;
    circle = function_21689e5c8bddd87c(var_fcb964ac6f23a112.origin, start_radius);
    circle brcirclemoveTo(var_fcb964ac6f23a112.origin[0], var_fcb964ac6f23a112.origin[1], radius, var_631693a2a75f9966);
    level thread function_1ba5643bacfcc530(circle, var_fcb964ac6f23a112.origin, var_fcb964ac6f23a112.origin, start_radius, radius, var_631693a2a75f9966);
    obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(var_fcb964ac6f23a112.origin, 24);
    wait var_631693a2a75f9966;
    ob_story_mission_utils::function_db37c902cddcf209(obj_id);
  }

  var_3cfb25919f56dcd1 = function_3fc7f1f10018b737(300);
  ob_story_mission_utils::function_52b66f28b690b7cd(var_3cfb25919f56dcd1);
  level thread function_87419a1eee31a836(var_3cfb25919f56dcd1);
  playFX(level._effect["enemy_vfx"], var_e04c0425c57a325[0].origin);
  boss = mp_agent::spawnnewagentaitype(var_5e77624b2a04adb5, var_e04c0425c57a325[0].origin, var_e04c0425c57a325[0].angles, team);
  level utility::flag_set("nightmare_encouter_active");

  switch (var_5e77624b2a04adb5) {
    case #"hash_bc3f46237cb7be49":
      level.var_165dbdc05ddd1253 = boss;
      level.var_165dbdc05ddd1253 setscriptablepartstate("spawn_reveal", "spawn_reveal");
      level thread function_7765b4716ee79fd7();
      level.var_165dbdc05ddd1253 thread function_56c531401028d79a();
      level.var_165dbdc05ddd1253 thread function_f27116fc277b79b6();
      level.var_165dbdc05ddd1253.var_4da43c6a7a1311e9 = &function_3ebc912a6dd3ee42;
      wait 1;
      level.var_165dbdc05ddd1253.var_5bb702870a3dbe4d makeunusable();
      break;
    case #"hash_70ba65ee4a5aafc7":
      level.RAZOR = boss;
      level.RAZOR allowvehiclepredictiveragdoll(0);
      level.RAZOR.var_2e7cd1e5b6deabc7 = 0;
      level.RAZOR.var_be5ccf6d16f6b59e = 1;
      level function_53d442c8454b9844();
      utility::add_fx("war_machine_warning_startup", "vfx_sat_light_razors_warmachine_charge_up_flash");
      utility::add_fx("war_machine_warning_loop", "vfx_sat_light_razors_warmachine_charge_up");
      level._effect["harper_slam"] = loadfxasset("vfx_sat_wc_vgo_boss_hand_aoe_ring_01");
      level.RAZOR thread function_a37dc7b93aef05bf();
      level.var_109b5ecb86e31b8a = ai_spawn_director::function_e19f6a00c4bb7490("boss_zombie_spawn", 0, 1, 0, 0, 3);
      ai_spawn_director::function_35aa3b1d92cd8207("OnSpawned", level.var_109b5ecb86e31b8a, &function_b019dda3a8e747fe);
      level thread function_44de213cc1ec0fdb(level.RAZOR.health, level.RAZOR.maxhealth);
      obj_id = ob_story_mission_utils::function_804834359f20ef5a(boss);
      function_2b8e3d3ae2a6414a(obj_id, 0);
      level thread function_5af3439176098dbe();
      level thread function_4874c9860b48338a();
      break;
    case #"hash_aa812e6404613b2c":
      level.var_708b855859e4538b = boss;
      level.var_708b855859e4538b.var_24954f14e27b448d = 0;
      level.var_708b855859e4538b thread function_b83d12f9d8a34899(level.var_708b855859e4538b.health, level.var_708b855859e4538b.maxhealth, "ob_boss_nm_callisto");
      obj_id = ob_story_mission_utils::function_804834359f20ef5a(boss);
      function_2b8e3d3ae2a6414a(obj_id, 0);
      break;
    default:
      break;
  }

  boss waittill(#"death");

  if(isDefined(obj_id)) {
    ob_story_mission_utils::function_356faab252b1720a(obj_id);
  }

  level thread function_70467d6be224da52("nm_overlord_boss_dead");
  level notify(#"hash_64413f8853d99e37");
  level utility::flag_clear("nightmare_encouter_active");
  level utility::flag_set("nightmare_encouter_done");
  level notify(#"hash_aefc5c470125baf8");
  level notify(#"stop_circle");

  if(isDefined(circle)) {
    if(isDefined(circle.mapcircle)) {
      circle game_utility::questcircle_delete();
    }

    circle delete();
  }

  self.var_9be376218db54aba = undefined;

  if(utility::flag("rozar_dead")) {
    utility::flag_wait("rozar_death_done");
  }

  function_8ceb8d68eef92e5c(undefined, "nm_boss_end");
}

function function_7aaf721ebedc051c() {
  self endon(#"death");

  while(true) {
    self waittill(#"damage");
    level callback::callback("on_boss_progress_updated", {
      #maxhealth: self.maxhealth, #health: self.health
    });
  }
}

function function_21689e5c8bddd87c(v_origin, radius = 1024, var_af20df805aa22681 = 9) {
  level.var_f7af54e3a4e17c28 = spawnbrcircle(v_origin[0], v_origin[1], radius);
  level.var_f7af54e3a4e17c28 show();
  level.var_f7af54e3a4e17c28 game_utility::questcircle_create("testCircle_cyan", v_origin, radius);
  level.var_f7af54e3a4e17c28 game_utility::questcircle_showtoall();
  level.var_1c1949126f0fee1c = var_af20df805aa22681;
  level.var_f7af54e3a4e17c28 thread function_ab910e1001a78bbe();
  return level.var_f7af54e3a4e17c28;
}

function function_b8e678b7fa8c71da(circle, var_90f6cbbcf87aa92c, var_5bf76cc1ea360f43, start_radius, radius, duration) {
  circle brcirclemoveTo(var_5bf76cc1ea360f43.origin[0], var_5bf76cc1ea360f43.origin[1], radius, duration);
  level thread function_1ba5643bacfcc530(circle, var_90f6cbbcf87aa92c.origin, var_5bf76cc1ea360f43.origin, start_radius, radius, duration);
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

          if(distance2dsquared(dangercircleorigin, player.origin) > dangercircleradius * dangercircleradius) {
            if(isalive(player)) {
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

function function_1ba5643bacfcc530(circle, start_pos, end_pos, start_radius, end_radius, duration) {
  assert(isDefined(circle.mapcircle), "<dev string:x6c>");
  assert(end_radius > 0, "<dev string:xb9>");
  assert(start_radius > 0, "<dev string:xb9>");
  circle.mapcircle endon(#"death");
  circle endon(#"death");
  circle endon(#"hash_13f6e13328c0a077");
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

function function_514c7d239fd65ca9(current_struct, radius, var_631693a2a75f9966 = 10, var_29150254ce71743e = 10) {
  level endon(#"stop_circle");
  level endon(#"hash_196a58dc25475ec6");
  var_897ead34f1758f70 = utility::getStruct(current_struct.target, "targetname");
  var_c5e9b188b4b8af3e = utility::getStruct(var_897ead34f1758f70.target, "targetname");
  circle = self;
  var_27902b25364fa2ec = var_897ead34f1758f70;
  wait var_29150254ce71743e;

  while(true) {
    if(!level utility::flag(var_c5e9b188b4b8af3e.script_noteworthy) && var_27902b25364fa2ec != var_c5e9b188b4b8af3e) {
      function_d0432fb12eb868b("nm_circle_moving");

      if(isDefined(level.var_7f607565085a9158)) {
        level.var_d94a8b418a9c1345 ob_story_mission_utils::function_356faab252b1720a(level.var_7f607565085a9158);
      }

      wait 5;
      circle brcirclemoveTo(var_c5e9b188b4b8af3e.origin[0], var_c5e9b188b4b8af3e.origin[1], radius, var_631693a2a75f9966);
      level thread function_1ba5643bacfcc530(circle, var_27902b25364fa2ec.origin, var_c5e9b188b4b8af3e.origin, radius, radius, var_631693a2a75f9966);
      level.var_7f607565085a9158 = level.var_d94a8b418a9c1345 ob_story_mission_utils::function_b9cb179f9577f32a(var_c5e9b188b4b8af3e.origin);
      wait var_631693a2a75f9966 + var_29150254ce71743e;
      var_27902b25364fa2ec = var_c5e9b188b4b8af3e;
    }

    if(!level utility::flag(var_897ead34f1758f70.script_noteworthy) && var_27902b25364fa2ec != var_897ead34f1758f70) {
      function_d0432fb12eb868b("nm_circle_moving");

      if(isDefined(level.var_7f607565085a9158)) {
        level.var_d94a8b418a9c1345 ob_story_mission_utils::function_356faab252b1720a(level.var_7f607565085a9158);
      }

      wait 5;
      circle brcirclemoveTo(var_897ead34f1758f70.origin[0], var_897ead34f1758f70.origin[1], radius, var_631693a2a75f9966);
      level thread function_1ba5643bacfcc530(circle, var_27902b25364fa2ec.origin, var_897ead34f1758f70.origin, radius, radius, var_631693a2a75f9966);
      level.var_7f607565085a9158 = level.var_d94a8b418a9c1345 ob_story_mission_utils::function_b9cb179f9577f32a(var_897ead34f1758f70.origin);
      wait var_631693a2a75f9966 + var_29150254ce71743e;
      var_27902b25364fa2ec = var_897ead34f1758f70;
    }

    waitframe();
  }
}

function function_d7d93537a638e68f(flag_name, index, var_cb34c97f4beb7f2f, var_ad30c944bbd232d7 = 1, delay) {
  if(isDefined(flag_name)) {
    level utility::flag_wait(flag_name);
  }

  if(isDefined(delay)) {
    wait delay;
  }

  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", var_ad30c944bbd232d7, undefined, level.players, undefined, undefined, 1);
}

function function_e13000c77dbe515(flag_name) {
  if(isDefined(flag_name)) {
    level utility::flag_wait(flag_name);
  }

  level thread ob_story_mission_utils::function_ecbb860d6714e9f3(0, 1, 1);
}

function nightmare_teleport(location, ref) {
  level thread function_d0f6400ab7b0809e(ob_story_mission_utils::function_d1036f8fc4599286(location)[0].origin);
  ob_gametype_story_mission::function_b69ee4ccc5e7a2ae(location);

  foreach(player in level.players) {
    player ob::function_2b9dde49097a039e();
  }

  wait 5;

  if(isDefined(ref)) {
    function_70467d6be224da52(ref);
  }

  function_d0432fb12eb868b("nm_sector_end");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_6ccba38da51dc48a");
  wait 10;
  var_ad30c944bbd232d7 = 1.5;
  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", var_ad30c944bbd232d7, undefined, level.players, undefined, undefined, 1);

  foreach(player in level.players) {
    player notify(#"hash_9c08d5f252cee90d");
    player val::set("nightmare_teleport", "allow_movement", 0);
    player val::set("nightmare_teleport", "allow_teleport", 0);
    player val::set("nightmare_teleport", "allow_gadgets", 0);
    player utility::delaythread(3, &val::reset_all, "nightmare_teleport");
  }

  wait var_ad30c944bbd232d7;
  level thread function_b2df4178a4626376();
  waitframe();
  level notify(#"hash_f72ef04e6918916a");
  structs = ob_story_mission_utils::function_d1036f8fc4599286(location);
  level coop::function_dd1f5272db910886("sat_nm_wormhole", {
    #timeout: 1, #var_44c84d5e4144e704: 1, #var_6365704237b3e0fc: "white", #var_17e6d63e925355f9: "none", #var_f30dcea9829795ca: 1, #countdown: 0, #skip: 0, #structs: structs
  });

  foreach(player in level.players) {
    player lerpfovbypreset("default_200ms");
    player clearpredictedstreampos();
    pbgpostfxbundlestart(player, %"sat_ob_cradle_portal_out");
  }

  ob_story_mission_utils::function_94bd9141862a4ba6(level.players);
  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", var_ad30c944bbd232d7, undefined, level.players, undefined, undefined, 1);
  level notify(#"hash_88a5c9221727633d");
}

function function_b2df4178a4626376() {
  foreach(player in level.players) {
    if(player vehicle::is_in_vehicle()) {
      vehicle = player vehicle::get_vehicle();
      seat = vehicle_occupancy::function_338f50d73ebf6fe4(vehicle, player);
      vehicle_occupancy::exit(vehicle, seat, player);
    }
  }
}

function function_d0f6400ab7b0809e(origin) {
  self notify(#"hash_90f2f8645e51e10c");
  self endon(#"hash_90f2f8645e51e10c");
  level endon(#"hash_88a5c9221727633d");

  while(true) {
    foreach(player in level.players) {
      player predictstreamposuntilcleared(origin);
    }

    waitframe();
  }
}

function function_488727fe39444616(origin) {
  self endon(#"death");
  level endon(#"hash_88a5c9221727633d");

  while(true) {
    self predictstreamposuntilcleared(origin);
    waitframe();
  }
}

function function_eb13df91776f9391(alias) {
  agents = getaiarray();

  foreach(var_9413a6189a45c7de in agents) {
    var_9413a6189a45c7de kill();
  }

  function_70467d6be224da52("nm_overlord_glitch_end_1");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_74b4e6a072e34d04");
  wait 5;
  function_d0432fb12eb868b("nm_reward_area");
  wait 5;
  ui::lui_registercallback("splash_hidden", &function_710bf270533aeaae);

  if(isDefined(alias)) {
    level thread overlord::playconversation(alias);
  }
}

function function_b29acce1fd6f8161() {
  foreach(player in level.players) {
    player points::doscoreevent(#"wc_nightmare_step_complete");
  }
}

function private function_710bf270533aeaae(param) {
  level thread ob_story_mission_utils::function_c49b55e09c319e01(level.players, level.var_22e593ce3c4004c2 ?? 0);
}

function function_84459efff01fab5f(timer = 10) {
  ob_story_mission_utils::function_689502f655e7322f(%"hash_5d225874b0380a76");
  wait timer;
  ob_story_mission_utils::function_94bd9141862a4ba6(level.players);
  wait 0.5;
}

function function_a98422f368e1c2c(var_37e3ecfdfec94ac1, var_b17f6dae1a6fddcc, var_7919b072847a36f2 = 0, var_8197c7e374550e7a = [], var_fe1f2d43c5caacde) {
  function_dedbe8ae66600dd7("nm_overlord_capture_start", undefined, undefined);
  obj = var_fe1f2d43c5caacde ?? % "hash_3cff3470e9aafa2b";
  ob_story_mission_utils::function_689502f655e7322f(obj);
  var_3cfb25919f56dcd1 = function_3fc7f1f10018b737(300);
  ob_story_mission_utils::function_52b66f28b690b7cd(var_3cfb25919f56dcd1);
  level thread function_87419a1eee31a836(var_3cfb25919f56dcd1);
  waitframe();
  var_5d149d6906f605b8 = 0;
  ob_story_mission_utils::function_315d79883d962ba7(var_5d149d6906f605b8, 3);
  level utility::flag_clear("flag_capture_zone_event_complete");
  level utility::flag_set("nightmare_encouter_active");
  a_structs = utility::getStructArray(var_37e3ecfdfec94ac1, "targetname");
  a_structs = arrayrandomize(a_structs);
  a_structs = function_628bac9faa9d1e86(a_structs, a_structs[0].origin);
  var_cd81b0565646e7cc = [a_structs[0], a_structs[4], a_structs[2]];
  thread function_c0849cf1fb7dcd6a(var_b17f6dae1a6fddcc, "flag_capture_zone_event_complete", var_7919b072847a36f2);

  for(i = 0; i < 3; i++) {
    function_70467d6be224da52("nm_overlord_capture_next");
    function_d0432fb12eb868b("nm_capture_zone_start");
    var_b752c99efe14d6cc = function_b484cb1cc50eab74(var_cd81b0565646e7cc[i], "nightmare_capture_zone_" + i);

    if(isarray(var_8197c7e374550e7a)) {
      if(isDefined(var_8197c7e374550e7a[i])) {
        spawn_pos = getclosestpointonnavmesh(var_b752c99efe14d6cc.origin);
        playFX(level._effect["enemy_vfx"], spawn_pos);
        var_fa803fa3d91a61d = mp_agent::spawnnewagentaitype(var_8197c7e374550e7a[i], spawn_pos, var_b752c99efe14d6cc.angles, "team_hundred_ninety");
        var_fa803fa3d91a61d thread function_e86240e66825cb9("flag_capture_zone_event_complete");
      }
    }

    level.var_d94a8b418a9c1345 namespace_261e6593c1f614bf::function_d84701041f6f95c2(1, 0, 100);
    function_27b6e8fc4f843b8d(var_b752c99efe14d6cc, "flag_capture_complete" + i, 1);
    level.var_d94a8b418a9c1345 namespace_261e6593c1f614bf::function_d84701041f6f95c2(1, 100, 100);
    var_5d149d6906f605b8++;
    ob_story_mission_utils::function_315d79883d962ba7(var_5d149d6906f605b8, 3);

    if(isDefined(level.var_193d16d74af520ea)) {
      level.var_193d16d74af520ea -= 0.5;
      level.var_193d16d74af520ea = clamp(level.var_193d16d74af520ea, 0.5, 4);

      if(isDefined(level.var_c48036a3bf28dd4f)) {
        function_a748fd0f51127844(level.var_c48036a3bf28dd4f, level.var_193d16d74af520ea);
      }
    }

    if(var_5d149d6906f605b8 == 3) {
      continue;
    }

    function_d0432fb12eb868b("nm_capture_zone_end");
    wait 5;
  }

  wait 2;
  level notify(#"hash_aefc5c470125baf8");
  level notify(#"hash_64413f8853d99e37");
  level utility::flag_set("flag_capture_zone_event_complete");
  level utility::flag_clear("nightmare_encouter_active");
  function_8ceb8d68eef92e5c("nm_overlord_capture_end", "nm_capture_zone_complete");
}

function function_3c06bea68f7652a6(var_fd340dfd364a1628, var_37e3ecfdfec94ac1, var_f7c77935af8470ec, var_a1b9d8e711879acc, var_7919b072847a36f2 = 0, var_fe1f2d43c5caacde) {
  function_dedbe8ae66600dd7("nm_overlord_capture_start", undefined, undefined);
  obj = var_fe1f2d43c5caacde ?? % "hash_3cff3470e9aafa2b";
  level utility::flag_set("flag_multi_capture_event");
  level utility::flag_set("nightmare_encouter_active");
  var_55fb678e1d94c474 = utility::getStruct(var_37e3ecfdfec94ac1[0], "targetname");
  var_55fb688e1d94c6a7 = utility::getStruct(var_37e3ecfdfec94ac1[1], "targetname");
  a_structs = [var_55fb678e1d94c474, var_55fb688e1d94c6a7];
  level.var_5d149d6906f605b8 = 0;
  struct = utility::getStruct(var_fd340dfd364a1628);

  if(isDefined(struct)) {
    start_radius = 4000;
    radius = 2000;
    circle = function_21689e5c8bddd87c(struct.origin, start_radius);
    circle brcirclemoveTo(struct.origin[0], struct.origin[1], radius, 5);
    level thread function_1ba5643bacfcc530(circle, struct.origin, struct.origin, start_radius, radius, 5);
  }

  wait 5;
  thread function_c0849cf1fb7dcd6a(var_f7c77935af8470ec[0], a_structs[0].script_noteworthy, var_7919b072847a36f2);
  thread function_c0849cf1fb7dcd6a(var_f7c77935af8470ec[1], a_structs[1].script_noteworthy, var_7919b072847a36f2);
  ob_story_mission_utils::function_689502f655e7322f(obj);
  var_3cfb25919f56dcd1 = function_3fc7f1f10018b737(300);
  ob_story_mission_utils::function_52b66f28b690b7cd(var_3cfb25919f56dcd1);
  level thread function_87419a1eee31a836(var_3cfb25919f56dcd1);
  var_5d149d6906f605b8 = 0;
  ob_story_mission_utils::function_315d79883d962ba7(var_5d149d6906f605b8, 2);

  if(isDefined(var_a1b9d8e711879acc)) {
    for(i = 0; i < a_structs.size; i++) {
      if(isDefined(var_a1b9d8e711879acc[i])) {
        spawn_pos = getclosestpointonnavmesh(a_structs[i].origin + (randomfloatrange(-128, 128), randomfloatrange(-128, 128), 0));
        playFX(level._effect["enemy_vfx"], spawn_pos + (0, 0, 32));
        var_fa803fa3d91a61d = mp_agent::spawnnewagentaitype(var_a1b9d8e711879acc[i], spawn_pos, a_structs[i].angles, "team_hundred_ninety");
        var_fa803fa3d91a61d thread function_e86240e66825cb9("flag_capture_zone_event_complete");
      }
    }
  }

  function_d0432fb12eb868b("nm_capture_zone_start");
  level thread function_74ec1163b0a276ce(a_structs[0], a_structs[1]);

  for(i = 0; i < a_structs.size; i++) {
    thread function_b45619f920fc6f8f(a_structs[i], i + 1);
  }

  while(level.var_5d149d6906f605b8 < 2) {
    waitframe();
  }

  if(isDefined(circle)) {
    if(isDefined(circle.mapcircle)) {
      circle game_utility::questcircle_delete();
    }

    circle delete();
  }

  function_d0432fb12eb868b("nm_capture_zone_end");
  level.var_5d149d6906f605b8 = 0;
  level notify(#"hash_aefc5c470125baf8");
  level notify(#"hash_64413f8853d99e37");
  level notify(#"stop_circle");
  level utility::flag_set("flag_capture_zone_event_complete");
  level utility::flag_clear("nightmare_encouter_active");
  level utility::flag_clear("flag_multi_capture_event");
  function_8ceb8d68eef92e5c("nm_overlord_capture_end", "nm_capture_zone_complete");
}

function function_e8685503a125727a(var_e2e1e646166d2536) {
  var_840387d6971a0933 = 5;
  radius = 1200;
  start_radius = 4096;
  circle = function_21689e5c8bddd87c(var_e2e1e646166d2536.origin, start_radius);
  circle brcirclemoveTo(var_e2e1e646166d2536.origin[0], var_e2e1e646166d2536.origin[1], radius, var_840387d6971a0933);
  level thread function_1ba5643bacfcc530(circle, var_e2e1e646166d2536.origin, var_e2e1e646166d2536.origin, start_radius, radius, var_840387d6971a0933);
  wait var_840387d6971a0933;
  current_struct = var_e2e1e646166d2536;
  circle thread function_514c7d239fd65ca9(current_struct, radius, 15, 10);
  level utility::flag_wait("flag_capture_zone_event_complete");
  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_356faab252b1720a(level.var_7f607565085a9158);

  if(isDefined(circle)) {
    if(isDefined(circle.mapcircle)) {
      circle game_utility::questcircle_delete();
    }

    circle delete();
  }
}

function function_b45619f920fc6f8f(point, var_520c9934b18378df, var_be9476bf579e3b40) {
  var_b752c99efe14d6cc = function_b484cb1cc50eab74(point, point.script_noteworthy);
  function_27b6e8fc4f843b8d(var_b752c99efe14d6cc, point.script_noteworthy, var_520c9934b18378df);

  if(isDefined(level.var_5d149d6906f605b8)) {
    level.var_5d149d6906f605b8++;

    if(level.var_5d149d6906f605b8 < 2) {
      function_d0432fb12eb868b("nm_capture_zone_end");
    }

    level.var_d94a8b418a9c1345 ob_story_mission_utils::function_315d79883d962ba7(level.var_5d149d6906f605b8, 2);
  } else if(level utility::flag("flag_killcount_event")) {
    if(!isDefined(level.var_df6266debdf5098e)) {
      level.var_df6266debdf5098e = 0;
    }

    level.var_df6266debdf5098e++;

    if(!level utility::flag("flag_killstreak_frenzy_complete")) {
      waitframe();
      function_d0432fb12eb868b("nm_ks_earned");
    }
  }

  level.var_d94a8b418a9c1345 namespace_261e6593c1f614bf::function_d84701041f6f95c2(var_520c9934b18378df, 100, 100);
}

function function_74ec1163b0a276ce(var_55fb688e1d94c6a7, var_55fb698e1d94c8da, enemy_type = "sat_ob_enemy_cradle_hvt_jugg_minigun") {
  level utility::flag_wait_any(var_55fb688e1d94c6a7.script_noteworthy, var_55fb698e1d94c8da.script_noteworthy);

  if(!level utility::flag(var_55fb688e1d94c6a7.script_noteworthy)) {
    spawn_pos = var_55fb688e1d94c6a7.origin;
    playFX(level._effect["enemy_vfx"], spawn_pos + (0, 0, 32));
    var_fa803fa3d91a61d = mp_agent::spawnnewagentaitype(enemy_type, spawn_pos, var_55fb688e1d94c6a7.angles, "team_hundred_ninety");
    var_fa803fa3d91a61d thread function_e86240e66825cb9("flag_capture_zone_event_complete");
    return;
  }

  spawn_pos = var_55fb698e1d94c8da.origin;
  playFX(level._effect["enemy_vfx"], spawn_pos + (0, 0, 32));
  var_fa803fa3d91a61d = mp_agent::spawnnewagentaitype(enemy_type, spawn_pos, var_55fb698e1d94c8da.angles, "team_hundred_ninety");
  var_fa803fa3d91a61d thread function_e86240e66825cb9("flag_capture_zone_event_complete");
}

function function_87419a1eee31a836(timer) {
  level endon(#"hash_aefc5c470125baf8");
  wait timer - 90;
  thread function_d0432fb12eb868b("nm_end_90_seconds");
  thread function_70467d6be224da52("nm_overlord_timer_90");
  wait 30;
  thread function_d0432fb12eb868b("nm_end_60_seconds");
  thread function_70467d6be224da52("nm_overlord_timer_60");
  wait 30;
  thread function_d0432fb12eb868b("nm_end_30_seconds");
  thread function_70467d6be224da52("nm_overlord_timer_30");
  wait 30;
  function_70467d6be224da52("nm_overlord_timer_done");

  if(getdvarint(@ "hash_e84ea0d344a80ce3", 0)) {
    return;
  }

  foreach(player in level.players) {
    player kill();
  }
}

function function_b484cb1cc50eab74(struct, var_a97b587f247117e2) {
  var_b752c99efe14d6cc = spawnStruct();
  var_b752c99efe14d6cc.struct = struct;
  vols = getnoentvolumearray(struct.target, "targetname");

  if(isDefined(vols)) {
    var_b752c99efe14d6cc.vol = vols[0];
  }

  var_b752c99efe14d6cc.origin = struct.origin;
  var_b752c99efe14d6cc.angles = (0, 0, 0);
  var_b752c99efe14d6cc.targetname = var_a97b587f247117e2;
  utility::addstruct(var_b752c99efe14d6cc);
  return var_b752c99efe14d6cc;
}

function function_27b6e8fc4f843b8d(var_b752c99efe14d6cc, flag_name, var_62499c7b56d89a2c = 1, radius) {
  level.var_a1381384d2c1cee7 = utility::array_removedead_or_dying(level.var_a1381384d2c1cee7);

  foreach(minion in level.var_a1381384d2c1cee7) {
    if(isDefined(var_b752c99efe14d6cc.vol) && function_8b22711cacde4bb5(minion)) {
      minion setgoalvolumeauto(var_b752c99efe14d6cc.vol);
      continue;
    }

    minion setgoalpos(var_b752c99efe14d6cc.origin, 512);
  }

  if(radius) {
    var_b752c99efe14d6cc.radius = radius;
  }

  var_5d0973a41b2c1a81 = thread function_9b6adf1cce23cc19(var_b752c99efe14d6cc, flag_name, var_62499c7b56d89a2c);
  snd::play("uin_sat_nightmare_capture_spawn", var_b752c99efe14d6cc.origin);
  level utility::flag_wait_any(flag_name, "flag_stop_all_capture_zones");

  if(level utility::flag("flag_stop_all_capture_zones")) {
    var_5d0973a41b2c1a81 namespace_89ee5cd54d80ca21::function_7c5ed66e72d4985b();
  }
}

function function_9b6adf1cce23cc19(ent, flag, var_62499c7b56d89a2c = 1) {
  ent.complete_flag = flag;
  radius = ent.radius ?? 196;
  var_6cc673577bcfb308 = spawnStruct();
  var_6cc673577bcfb308.var_fc86768f71aa63d1 = 2048;
  var_6cc673577bcfb308.var_8f04646f7f1bd1da = "none";
  scalar = level.var_ef60075745b69ef9 ?? 15;
  var_c61a2284c5526ca0 = 30 + level.players.size * scalar;
  capture_zone = namespace_89ee5cd54d80ca21::function_40df18d63bc4331a(ent.targetname, self, undefined, var_c61a2284c5526ca0, 1.33, 1.66, 2, 0, undefined, var_6cc673577bcfb308);
  capture_zone.obj_id = capture_zone.activity_instance ob_story_mission_utils::function_b9cb179f9577f32a(ent.origin, 72);
  capture_zone namespace_89ee5cd54d80ca21::function_732739bf2b9ef79f("CALLBACK_CAPTURE_ZONE_COMPLETE", &zoneonuse);
  level.var_d7bd10f7059628ad = ent;
  function_2b8e3d3ae2a6414a(capture_zone.obj_id, 0);
  thread namespace_89ee5cd54d80ca21::function_7d67c057ae88b5a0(capture_zone, radius, 1);

  if(level utility::flag("flag_multi_capture_event")) {
    thread function_fd75703329846a16(capture_zone, var_62499c7b56d89a2c, flag);
  }

  return capture_zone;
}

function function_fd75703329846a16(capture_zone, var_520c9934b18378df, end_flag) {
  capture_zone.var_62e46f7d044c1a4f = 0;
  level.var_d94a8b418a9c1345 namespace_261e6593c1f614bf::function_d84701041f6f95c2(var_520c9934b18378df, 0, 100);
  level.var_d94a8b418a9c1345 thread function_ffbab50a1d2b128f(capture_zone, var_520c9934b18378df, end_flag);
}

function function_ffbab50a1d2b128f(capture_zone, var_520c9934b18378df, end_flag) {
  while(!level utility::flag(end_flag)) {
    if(isDefined(capture_zone.var_62e46f7d044c1a4f)) {
      var_1bfd230c2aef8892 = int(floor(capture_zone.var_62e46f7d044c1a4f * 100));

      iprintln(var_1bfd230c2aef8892);

      level.var_d94a8b418a9c1345 namespace_261e6593c1f614bf::function_d84701041f6f95c2(var_520c9934b18378df, var_1bfd230c2aef8892, 100);
    }

    wait 1;
  }
}

function private function_72604052599c5f92(capture_zone, ent) {
  capture_zone.activity_instance ob_story_mission_utils::function_d5c26a8718a339cd(capture_zone.obj_id, [ent]);
}

function private function_17741a67ef2bf204(capture_zone, ent) {
  capture_zone.activity_instance ob_story_mission_utils::function_bf67716fb8dfd3d4(capture_zone.obj_id, [ent]);
}

function private zoneonuse(capture_zone) {
  level notify(#"hash_c843da3ea08b0512");
  level notify(#"zone_captured");
  level utility::flag_set(self.complete_flag);

  foreach(chevron in self.var_a1a45ddbce7918a5) {
    chevron setscriptablepartstate("chevron", "off");
  }
}

function function_c0849cf1fb7dcd6a(var_bd3dc139b2001bb2, var_5ef721c0a6115cda, var_7919b072847a36f2 = 0, var_96271da25f7fbcf9 = 1.75, var_4ce2be89357100be, var_f0858942b2670889 = 1) {
  if(var_7919b072847a36f2) {
    var_6d73ad8f5f595d84 = [];
    var_6d73ad8f5f595d84[var_6d73ad8f5f595d84.size] = "nm_minion_cradle";
    var_6d73ad8f5f595d84[var_6d73ad8f5f595d84.size] = "nm_minion_zombie";
    var_6d73ad8f5f595d84[var_6d73ad8f5f595d84.size] = "nm_minion_guild";
    var_16af5821011fb742 = utility::array_random(var_6d73ad8f5f595d84);

    iprintlnbold(var_16af5821011fb742);

    function_a25acb62ddab20e2(var_16af5821011fb742, 1);
  }

  var_fb14724f5fad775f = level.var_6300fea966601734 ?? [8, 12, 16, 20];
  count = function_f5b0366062f60961(var_fb14724f5fad775f);
  level.var_a1381384d2c1cee7 = [];
  level utility::flag_clear("flag_minion_bucket_spawned");
  level.var_d943d51220b7e510 = count;
  var_df01db616777586 = level.var_193d16d74af520ea ?? var_96271da25f7fbcf9;
  request_id = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_bd3dc139b2001bb2, 1, 1, 1, 1);
  level.var_c48036a3bf28dd4f = request_id;
  function_bbd192652d1a9e18(request_id, count);
  function_a748fd0f51127844(request_id, var_df01db616777586);
  ai_spawn_director::function_71b3c575c1426546(request_id, &function_b53ea05f5728ec9a, var_5ef721c0a6115cda);
  namespace_76de21d55cf80789::function_dcf6bdb6ee9d1ca0(request_id, &function_fc66862e53caa44e, count);
  namespace_76de21d55cf80789::function_d33de057e760c97b(request_id, &function_ac2c0e91632a8300, var_5ef721c0a6115cda);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(request_id, &function_450c4217af509796, self);
  function_ef57f478f96b050c(request_id, 1);
  level utility::flag_wait("flag_minion_bucket_spawned");

  if(var_f0858942b2670889) {
    namespace_45ef22ffd1bf8e55::function_82d854bb84c20512(var_bd3dc139b2001bb2, level.var_a1381384d2c1cee7, &function_6dd7e1ab5af8dfca);
  }

  level utility::flag_wait(var_5ef721c0a6115cda);
  function_17ee483eb76a9759(request_id);
  level.var_d7bd10f7059628ad = undefined;

  if(isDefined(var_16af5821011fb742)) {
    function_a25acb62ddab20e2(var_16af5821011fb742, 0);
  }
}

function function_6220fab481566436(var_58a43cb986e93fd1) {
  var_fb14724f5fad775f = level.var_6300fea966601734 ?? [8, 12, 16, 20];
  count = function_f5b0366062f60961(var_fb14724f5fad775f);
  count += var_58a43cb986e93fd1;
  function_bbd192652d1a9e18(level.var_c48036a3bf28dd4f, count);
}

function function_6fa594e75b30e873() {
  level endon(#"hash_f8318a5d48451de5");
  self waittill(#"death");
  level.var_bf854f45c48b4f6f++;

  iprintln(level.var_bf854f45c48b4f6f);

  if(level.var_3e32ff3121dd8dbf <= 100) {
    level.var_d94a8b418a9c1345 ob_story_mission_utils::function_315d79883d962ba7(level.var_bf854f45c48b4f6f, level.var_3e32ff3121dd8dbf);
    return;
  }

  fraction = level.var_bf854f45c48b4f6f / level.var_3e32ff3121dd8dbf;
  percent = int(fraction * 100);
  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_315d79883d962ba7(percent, 100);
}

function function_f5b0366062f60961(var_fb14724f5fad775f) {
  switch (level.players.size) {
    case 1:
      count = var_fb14724f5fad775f[0];
      break;
    case 2:
      count = var_fb14724f5fad775f[1];
      break;
    case 3:
      count = var_fb14724f5fad775f[2];
      break;
    case 4:
      count = var_fb14724f5fad775f[3];
      break;
    default:
      count = 20;
      break;
  }

  return count;
}

function function_450c4217af509796(requestid, activity_instance, agent) {
  level utility::flag_set("flag_minion_bucket_spawned");
}

function function_6dd7e1ab5af8dfca(requestid, activity_instance, agent) {
  level.var_a1381384d2c1cee7 = utility::array_removedead_or_dying(level.var_a1381384d2c1cee7);
}

function function_b53ea05f5728ec9a(requestid, userdata, agent, data) {
  agent endon(#"death");
  level.var_a1381384d2c1cee7[level.var_a1381384d2c1cee7.size] = agent;
  agent function_fa32376aaa88a7a2(agent.origin, 10000);

  if(level utility::flag("flag_remote_robot_event")) {
    agent thread function_f72baa9afd45f6e();
  }

  if(level utility::flag("flag_turret_round")) {
    agent thread function_68a39af6810a21ee();
  }

  if(level utility::flag("flag_killstreak_event")) {
    agent thread function_1ea42ea2bfd570eb();
  }

  if(level utility::flag("flag_killcount_event")) {
    agent thread function_6fa594e75b30e873();
  }

  if(level utility::flag("power_hunt_event")) {
    agent function_90c440460dba0ba2(0);
  }

  if(isDefined(level.var_e95a3fefc2986a9f)) {
    if(function_8b22711cacde4bb5(agent)) {
      agent setgoalvolumeauto(level.var_e95a3fefc2986a9f);
    }
  }

  if(level utility::flag("flag_zombify_the_dead")) {
    if(!issubstr(agent.classname, "zom") && !issubstr(agent.classname, "bot")) {
      agent thread function_8b3f9e4978e83c99(userdata);
    }
  }

  if(isDefined(level.var_d7bd10f7059628ad)) {
    if(isDefined(level.var_d7bd10f7059628ad.vol) && function_8b22711cacde4bb5(agent)) {
      agent setgoalvolumeauto(level.var_d7bd10f7059628ad.vol);
    }
  }

  if(level utility::flag("flag_enable_super_sprint")) {
    if(issubstr(agent.classname, "zom")) {
      agent zombie_utils::function_a8ce00e0448cb6f0("super_sprint", "super_sprint_fight", 99);
    }
  }

  if(isDefined(level.var_e062b8a5481dc1ed)) {
    if(issubstr(agent.classname, "bot")) {
      vols = getnoentvolumearray("nm_jungle_center_vol", "targetname");

      if(isDefined(vols)) {
        vols.vol = vols[0];
      }

      agent setgoalvolumeauto(vols.vol);
    }
  }

  if(level utility::flag("flag_shard_round")) {
    agent thread function_9bc7ff4e2e65c12b();
  }

  if(level utility::flag("flag_soul_event")) {
    agent thread function_5d8b6d15b5f5cda9();
  }

  level utility::flag_wait(userdata);
  wait randomfloatrange(0.1, 0.3);
  playFX(level._effect["enemy_vfx"], agent.origin);
  agent kill();
}

function function_8b3f9e4978e83c99(var_fb271790770b79a9) {
  self.nocorpse = 1;
  self waittill(#"death");

  if(!level utility::flag(var_fb271790770b79a9)) {
    playFX(level._effect["enemy_vfx"], self.origin);
    Undead = mp_agent::spawnnewagentaitype("sat_spawner_zombie_base_ob", self.origin, (0, 0, 0), "team_hundred_ninety");
    Undead thread function_e86240e66825cb9(var_fb271790770b79a9);
    Undead zombie_utils::function_a8ce00e0448cb6f0("super_sprint", "super_sprint_fight", 99);
  }
}

function function_e86240e66825cb9(flag_name, origin) {
  self endon(#"death");
  self function_fa32376aaa88a7a2(self.origin, 10000);

  if(isDefined(origin)) {
    self setgoalpos(origin, 256);
  }

  if(level utility::flag("flag_killcount_event")) {
    thread function_6fa594e75b30e873();
  }

  level utility::flag_wait(flag_name);
  wait randomfloatrange(0.1, 0.3);
  playFX(level._effect["enemy_vfx"], self.origin);
  self kill();
}

function function_f72baa9afd45f6e() {
  self endon(#"death");

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, type, modelname, tagname, partname, idflags, weapon);

    if(isDefined(weapon) && weapon.basename == "sat_remote_robot_arm_gun_mp") {
      damage_scalar = 20;
      scaled_damage = damage * damage_scalar;

      if(self.health - scaled_damage > 0) {
        self.health -= scaled_damage;
        continue;
      }

      self.health = 1;
    }
  }
}

function function_68a39af6810a21ee() {
  self endon(#"death");

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, type, modelname, tagname, partname, idflags, weapon);

    if(isDefined(weapon) && issubstr(weapon.basename, "turret")) {
      self kill();
    }
  }
}

function function_1ea42ea2bfd570eb() {
  self endon(#"death");

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, type, modelname, tagname, partname, idflags, weapon);

    if(isDefined(weapon) && is_killstreak(weapon.basename)) {
      if(weapon.basename == "sat_remote_robot_arm_gun_mp") {
        damage_scalar = 20;
        scaled_damage = damage * damage_scalar;

        if(self.health - scaled_damage > 0) {
          self.health -= scaled_damage;
        } else {
          self.health = 1;
        }

        continue;
      }

      self dodamage(self.health + 100, attacker.origin, attacker);
    }
  }
}

function is_killstreak(weapon_name) {
  var_41269e5a9f48d9fd = [];
  var_41269e5a9f48d9fd[var_41269e5a9f48d9fd.size] = "robot";
  var_41269e5a9f48d9fd[var_41269e5a9f48d9fd.size] = "storm";
  var_41269e5a9f48d9fd[var_41269e5a9f48d9fd.size] = "vtol";
  var_41269e5a9f48d9fd[var_41269e5a9f48d9fd.size] = "turret";

  for(i = 0; i < var_41269e5a9f48d9fd.size; i++) {
    if(issubstr(weapon_name, var_41269e5a9f48d9fd[i])) {
      return true;
    }
  }

  return false;
}

function function_9bc7ff4e2e65c12b() {
  level endon(#"hash_295cbb891b4afb5d");

  if(function_399b9dd1747daaae(self)) {
    self hudoutlineenable("outline_nodepth_yellow");
    thread function_977e40eb0c7fafff();
  } else {
    return;
  }

  self waittill(#"death");
  level thread function_7b2fb84695fd02a(self.origin);
}

function function_977e40eb0c7fafff() {
  self endon(#"death");
  level utility::flag_wait("flag_shard_event_done");
  self hudoutlinedisable();
}

function function_ac2c0e91632a8300(request_id, userdata) {
  if(level utility::flag(userdata)) {
    return true;
  }

  return false;
}

function function_fc66862e53caa44e(request_id, userdata) {
  return true;
}

function function_3ebc912a6dd3ee42(boss, var_864032e43e9729ed) {
  var_864032e43e9729ed = arrayrandomize(var_864032e43e9729ed);
  var_6b64ee88f680e931 = self.nearbyplayers.size;
  num_to_spawn = 4 * var_6b64ee88f680e931;

  switch (level.players.size) {
    case 1:
      var_dd1ec8f49d4a4046 = 12;
      break;
    case 2:
      var_dd1ec8f49d4a4046 = 16;
      break;
    case 3:
      var_dd1ec8f49d4a4046 = 20;
      break;
    case 4:
      var_dd1ec8f49d4a4046 = 24;
      break;
    default:
      var_dd1ec8f49d4a4046 = 24;
      break;
  }

  aitype = function_b3988325430ce242("zombie_base");

  if(isDefined(self.var_183395a55b9ebcf4)) {
    aitype = [[self.var_183395a55b9ebcf4]]();
  }

  while(num_to_spawn > 0) {
    foreach(spawn_point in var_864032e43e9729ed) {
      if(num_to_spawn <= 0) {
        break;
      }

      self.var_56c57836c3b34998 = function_46f9072493651dc9(self.var_56c57836c3b34998);

      if(self.var_56c57836c3b34998.size < var_dd1ec8f49d4a4046) {
        zombie = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(aitype, spawn_point, (0, 0, 0), self.team);

        if(isDefined(zombie)) {
          zombie thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("spawn", "spawn_end", undefined, undefined, "spawn_animating");
          zombie zombie_utils::function_b9f07a39b299f9d6(zombie_utils::function_4bf8f8029470b1a(), 1, 1);
          zombie utility::ent_flag_set("phobos_spawn");

          if(isDefined(self.var_7b6457a80abc9e9c)) {
            zombie.var_50c96a5c56dab386 = self.var_7b6457a80abc9e9c;
          }

          zombie.no_powerups = 1;
          speed = utility::cointoss() ? "run" : "walk";

          if(isDefined(self.var_32ea6ebf8381db91)) {
            speed = zombie[[self.var_32ea6ebf8381db91]]();
          }

          zombie zombie_utils::function_a8ce00e0448cb6f0(speed, "phobos_base", 6);

          if(!isDefined(self.var_56c57836c3b34998)) {
            self.var_56c57836c3b34998 = [];
          }

          self.var_56c57836c3b34998[self.var_56c57836c3b34998.size] = zombie;
          params = spawnStruct();
          params.zombie = zombie;
          zombie callback::callback("on_zombie_phobos_spawn_roared", params);
          num_to_spawn--;
        }
      }

      wait 0.1;
    }

    waitframe();
  }
}

function function_7765b4716ee79fd7() {
  if(isDefined(level.var_165dbdc05ddd1253)) {
    var_889cd022ed1c6e75 = level.var_165dbdc05ddd1253.health;

    switch (level.players.size) {
      case 1:
        new_health = var_889cd022ed1c6e75 * 0.125;
        break;
      case 2:
        new_health = var_889cd022ed1c6e75 * 0.24;
        break;
      case 3:
        new_health = var_889cd022ed1c6e75 * 0.3;
        break;
      case 4:
        new_health = var_889cd022ed1c6e75 * 0.375;
        break;
      default:
        new_health = var_889cd022ed1c6e75 * 0.15;
        break;
    }

    new_health = int(new_health);
    level.var_165dbdc05ddd1253 mp_agent::set_agent_health(new_health);
  }

  if(isDefined(level.RAZOR)) {
    var_889cd022ed1c6e75 = level.RAZOR.health;

    switch (level.players.size) {
      case 1:
        new_health = 200000;
        break;
      case 2:
        new_health = 250000;
        break;
      case 3:
        new_health = 360000;
        break;
      case 4:
        new_health = 500000;
        break;
      default:
        new_health = 200000;
        break;
    }

    new_health = int(new_health);
    level.RAZOR.maxhealth = new_health;
    level.RAZOR.health = level.RAZOR.maxhealth;
    level.RAZOR mp_agent::set_agent_health(new_health);
  }
}

function function_1f2648b3b22d9816(timer = 20, ref) {
  if(isDefined(ref)) {
    function_70467d6be224da52(ref);
  }

  function_d0432fb12eb868b("nm_sector_start");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_5d225874b0380a76");
  wait timer;
  ob_story_mission_utils::function_94bd9141862a4ba6(level.players);
  wait 0.5;
}

function function_8b22711cacde4bb5(ai) {
  if(issubstr(ai.classname, "bot")) {
    return false;
  }

  if(issubstr(ai.classname, "zom")) {
    return false;
  }

  if(issubstr(ai.classname, "shield")) {
    return false;
  }

  if(issubstr(ai.classname, "jugg")) {
    return false;
  }

  return true;
}

function function_f27116fc277b79b6() {
  self endon(#"death");
  level endon(#"game_ended");
  wait 2;
  var_4a11420693a218a0 = utility::getStruct("struct_zrex_circle_static", "targetname");
  var_62eb70d5699615c1 = var_4a11420693a218a0.origin[2] - 300;

  while(true) {
    if(self.origin[2] < var_62eb70d5699615c1) {
      iprintlnbold("<dev string:xec>");

      childthread function_c6e9e5579176321b();
      wait 1;
    }

    waitframe();
  }
}

function private function_56c531401028d79a() {
  self endon(#"death");
  level endon(#"game_ended");

  while(true) {
    utility::ent_flag_wait("in_phobos_leap");

    if(getdvarint(@ "hash_e85fb5e2398920eb", 0)) {
      if(self._blackboard.var_497e751941b50bed) {
        sphere(self._blackboard.var_497e751941b50bed, 2, (1, 0, 1), 0, 300);
      }

      sphere(self.origin, 2, (0, 0.5, 0.5), 0, 300);
    }

    utility::ent_flag_waitopen_or_timeout("in_phobos_leap", 10);
    self.var_c3c26fd223625df0 = 0;
    childthread function_c6e9e5579176321b();
  }
}

function private function_349ed2fdf856e361() {
  self endon(#"death");
  level endon(#"game_ended");
  wait getdvarfloat(@ "hash_7c989361609e524b", 0.2);
  self.var_c3c26fd223625df0 = 1;
}

function private function_c6e9e5579176321b() {
  self notify(#"hash_a6a41cb57a210aa6");
  self endon(#"hash_a6a41cb57a210aa6");
  self endon(#"in_phobos_leap");
  var_1c89641f20dddc4f = 0;
  var_cabfa898bbf55d6a = getdvarfloat(@ "hash_b94469c2aff41023", 0.5);
  var_44fc5698bbfcebd2 = getdvarfloat(@ "hash_8396c7a077a22223", 8);
  var_6c0f9495799d7de8 = getdvarint(@ "hash_50d961bc0af2ede1", 100);
  var_f520a021c6d440a5 = getdvarint(@ "hash_42d55a2b8a0a670f", 30);

  while(var_1c89641f20dddc4f <= var_44fc5698bbfcebd2) {
    var_7d7836ec3b55ab23 = self.origin + (0, 0, var_6c0f9495799d7de8);
    groundpos = getgroundposition(var_7d7836ec3b55ab23, var_f520a021c6d440a5);

    if(getdvarint(@ "hash_e85fb5e2398920eb", 0)) {
      sphere(self.origin, 1, (0, 0.5, 0.5), 0, 300);
      sphere(groundpos, 1, (1, 1, 1), 0, 300);
      sphere(var_7d7836ec3b55ab23, 1, (0, 0, 0), 0, 300);
      cylinder(self.origin, groundpos, var_f520a021c6d440a5, (1, 1, 1), 0, 300);
    }

    if(self.origin[2] < groundpos[2] && abs(self.origin[2] - groundpos[2]) > 0.1) {
      teleportpos = getclosestpointonnavmesh(groundpos, self);

      if(!teleportpos) {
        var_97858203822f35e7 = getdvarint(@ "hash_fc57dbff717e1c2a", 20);
        newz = groundpos[2] + var_97858203822f35e7;
        teleportpos = (self.origin[0], self.origin[1], newz);
      }

      iprintlnbold("<dev string:x113>");

      if(getdvarint(@ "hash_e85fb5e2398920eb", 0)) {
        sphere(teleportpos, 3, (1, 0, 0), 0, 300);
      }

      self setOrigin(teleportpos, 1);
      return;
    }

    var_1c89641f20dddc4f += var_cabfa898bbf55d6a;
    wait var_cabfa898bbf55d6a;
  }
}

function function_d0432fb12eb868b(var_930bd298a1235e7d, var_7537b3bf92e77396, player) {
  if(isDefined(var_7537b3bf92e77396)) {
    level thread snd::play(var_7537b3bf92e77396);
  }

  if(!isDefined(player)) {
    hud_util::showsplashtoall(var_930bd298a1235e7d);
    return;
  }

  player hud_message::showsplash(var_930bd298a1235e7d);
}

function function_e68ea7f6b97ccd83(owner) {
  utility::flag_wait("toma_strike_initialized");
  utility::add_fx("toma_strike_target", "vfx_sat_wc_vgo_boss_attack_target_01");
  var_28ed962522598df3 = toma_strike::function_2828cb52fc7c81ef();
  toma_strike::function_3d12a331ff768e38(var_28ed962522598df3);
  level.toma_weapon_name = "toma_proj_sat_ob_virgo";
  level.var_d2057eb693bfdb83 = "ks_toma_strike_cluster_sat_ob_virgo";
  num_shots = 4;

  if(!isDefined(owner)) {
    owner = getaiarray()[0];
  }

  foreach(player in level.players) {
    level thread utility::play_sound_in_space("evt_plr_incoming_cradle_attack_01", player.origin + (0, 0, 600));
    level thread utility::play_sound_in_space("maaws_reticle_locked", player.origin);

    if(!isDefined(owner)) {
      owner = player;
    }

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

  killstreak_utility::killstreak_dangernotifyplayersinrange(owner, "team_hundred_ninety", 1024, streakname, origin);

  for(j = 0; j < var_5b98b9c4e91a8ec0; j++) {
    var_4d99e8552caf305a = owner toma_strike::findunobstructedfiringinfo(origin, var_b5342819efc54845, var_147ece74855f6277, ownerforward, ownerright);

    iprintln(var_4d99e8552caf305a.sourcepos);

    owner thread toma_strike::tomastrike_firestrike(striketype, var_4d99e8552caf305a, streakinfo);
    wait randomfloatrange(0.25, 0.5);
  }
}

function function_22126bf9e438ead6(owner, target_ent, var_5b98b9c4e91a8ec0 = 1, var_e04b8226e0fedca3 = 0, var_b5342819efc54845 = 64) {
  if(!isDefined(level.var_f84850bd17008892)) {
    return;
  }

  level.var_f84850bd17008892 endon(#"death");
  streakname = "toma_strike";
  striketype = 1;
  streakinfo = killstreak_utility::createstreakinfo(streakname, owner);
  var_147ece74855f6277 = (0, 0, 0);
  ownerforward = (0, 0, 0);
  ownerright = (0, 0, 0);
  origin = target_ent.origin;

  if(var_e04b8226e0fedca3) {
    origin = target_ent.origin + (randomfloatrange(-1 * var_e04b8226e0fedca3, var_e04b8226e0fedca3), randomfloatrange(-1 * var_e04b8226e0fedca3, var_e04b8226e0fedca3), 0);
  }

  killstreak_utility::killstreak_dangernotifyplayersinrange(level.var_f84850bd17008892, "team_hundred_ninety", 1024, streakname, origin);

  for(j = 0; j < var_5b98b9c4e91a8ec0; j++) {
    var_4d99e8552caf305a = level.var_f84850bd17008892 toma_strike::findunobstructedfiringinfo(origin, var_b5342819efc54845, var_147ece74855f6277, ownerforward, ownerright);

    iprintln(var_4d99e8552caf305a.sourcepos);

    level.var_f84850bd17008892 thread toma_strike::tomastrike_firestrike(striketype, var_4d99e8552caf305a, streakinfo);
    wait randomfloatrange(0.25, 0.5);
  }
}

function function_ba77161cc021d53e(origin, angles, duration) {
  tag = level utility::function_1808878d1c511ce8(origin, angles);
  waitframe();
  playFXOnTag(level._effect["toma_strike_target"], tag, "tag_origin");
  wait duration;
  stopFXOnTag(level._effect["toma_strike_target"], tag, "tag_origin");
  tag delete();
}

function function_a60cd6315c37bac1() {
  val::set("bot", "prone", 0);
  val::set("bot", "pain", 0);
  self.disablebulletwhizbyreaction = 1;
  self.disabledodge = 1;
  self.var_85723cc4de5b8147 = int(4000);
  self.paincooldown = int(5000);
  self.grenadeawareness = 0;
  self.disablegrenaderesponse = 1;
  self.var_b73c033f1d73bd80 = 1;
  self.var_2f7b28254901f8d6 = 1;
}

function function_44de213cc1ec0fdb(health, maxhealth) {
  level.RAZOR hudoutlineenable("outline_nodepth_red");
  var_d084144714e08adc = spawnStruct();
  var_d084144714e08adc.health = health;
  var_d084144714e08adc.maxhealth = maxhealth;

  foreach(player in level.players) {
    player thread ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_aries_nm_rozar", var_d084144714e08adc);
  }

  level.var_d084144714e08adc = var_d084144714e08adc;
  level.RAZOR waittill(#"death");

  foreach(player in level.players) {
    player ob_story_mission_utils::function_5a707116af438c92();
  }
}

function private function_68eb2f3b0a8d487b(damage) {
  if(!isDefined(self)) {
    return;
  }

  if(isDefined(level.var_d084144714e08adc)) {
    level.var_d084144714e08adc.health = max(self.health, 0);

    foreach(player in level.players) {
      player ob_story_mission_utils::function_e231206f1628d4c6(1);
    }
  }
}

function function_a37dc7b93aef05bf(params) {
  thread function_2a0b1f6cf376e836();
  level.RAZOR.var_fcad186e2c469201 = 0;
  level.RAZOR.var_284295d15924d5e2 = 0;
  level.RAZOR.var_fbfd19c92fa30b2a = 0;
  level.RAZOR.var_ffe8650b1759974c = 0;
  level.RAZOR callback::add(#"on_ai_damaged", &function_79cc214536b14036);
  level.RAZOR callback::add(#"on_ai_killed", &function_dc976377b39c05fb);
  level.RAZOR callback::add(#"hash_20f2195a792fe267", &function_1aebfd41d1eb146a);
  level.RAZOR callback::add(#"hash_77581cf1ebaf5f7b", &function_f77df7086f745d85);
  level.RAZOR callback::add(#"hash_ea491f8bd85b22e0", &function_f5b65e4858a43e07);
  level.RAZOR callback::add(#"hash_743a17b5d2cdff27", &function_966a7f10cd110958);
  level.RAZOR callback::add(#"hash_d1496b2ebd724dcb", &function_eddd5be5346bbc04);
  level.RAZOR callback::add(#"hash_c6a9aa40faded202", &function_1bbbbfdbf5ac4ebf);
  level.RAZOR callback::add(#"hash_f095f31175704c94", &function_95002684b6906b85);
  level.RAZOR callback::add(#"hash_e77d2088d2c8e47b", &function_d2b05b641beec7b2);
  level.RAZOR val::set("razor", "prone", 0);
  level.RAZOR val::set("razor", "pain", 0);
  level.RAZOR.disablebulletwhizbyreaction = 1;
  level.RAZOR.disabledodge = 1;
  level.RAZOR.var_85723cc4de5b8147 = int(4000);
  level.RAZOR.paincooldown = int(5000);
  level.RAZOR.battlechatterallowed = 0;
  level.RAZOR.grenadeawareness = 0;
  level.RAZOR.disablegrenaderesponse = 1;
  level.RAZOR.var_b73c033f1d73bd80 = 1;
  level.RAZOR.var_2f7b28254901f8d6 = 1;
  level.RAZOR.var_a3533d900f6c3499 = 0;
  level.RAZOR thread function_ef10c51c4520d828();
}

function function_2a0b1f6cf376e836() {
  switch (level.players.size) {
    case 1:
      level.var_8b85425a7273abe5 = 4000;
      break;
    case 2:
      level.var_8b85425a7273abe5 = 10000;
      break;
    case 3:
      level.var_8b85425a7273abe5 = 18000;
      break;
    case 4:
      level.var_8b85425a7273abe5 = 28000;
      break;
    default:
      level.var_8b85425a7273abe5 = 4000;
      break;
  }
}

function private function_79cc214536b14036(params) {
  RAZOR = self;
  level thread function_6648278b99e2936b();

  if(!isDefined(RAZOR.var_771f5c9f4604f150)) {
    RAZOR function_68eb2f3b0a8d487b();
    return;
  }

  if(RAZOR.health < RAZOR.var_771f5c9f4604f150) {
    RAZOR.health = RAZOR.var_771f5c9f4604f150;
  }

  if(RAZOR.health <= RAZOR.var_771f5c9f4604f150 && !RAZOR.var_6a1a1236b27c50eb) {
    RAZOR.var_6a1a1236b27c50eb = 1;
    RAZOR val::set("razor_phase_delay", "damage", 0);
    RAZOR.health = RAZOR.var_771f5c9f4604f150;
    RAZOR thread function_1e7eccac82575c2e(RAZOR.var_e642d6154e116a91);
  }

  RAZOR function_68eb2f3b0a8d487b();
  logstring("[TAURUS_BOSS_FIGHT] - Squad " + self.activity_instance.playerparticipants[0].sessionsquadid + " - new boss health: " + self.health);
}

function private function_dc976377b39c05fb(params) {
  RAZOR = self;
  level utility::flag_set("rozar_dead");

  if(RAZOR.drone_launcher || RAZOR.var_bb76fda8247c793d && RAZOR.var_bb76fda8247c793d.size > 0) {
    RAZOR callback::callback(#"hash_c01295ba6fceedef");
  }

  level.var_bceb4defa877a28b = 0;
  time = 1;

  if(level utility::flag("flag_skip_rozar_death")) {
    return;
  }

  foreach(player in level.players) {
    player thread function_8458da9e14bace5b(time);
  }

  function_f20a9fe6c594f5b3(1);
  wait time;
  animnode = spawnStruct();
  animnode.origin = (-18404, 22636, 2198);
  animnode.angles = (0, 270, 0);
  animnode scene::set_scriptbundle("scene_sat_nm_s3_rozar_death");
  animnode thread scene::play(undefined, ["shot_010", "shot_020", "shot_030"], "scene_sat_nm_s3_rozar_death");
  wait 9.5;

  foreach(player in level.players) {
    player thread function_8458da9e14bace5b(time);
  }

  wait time;
  function_f20a9fe6c594f5b3(0);
  wait time;
  level utility::flag_set("rozar_death_done");
}

function function_8458da9e14bace5b(time = 0.5) {
  namespace_a350a26c6d662a6a::function_10887bb6792fea1c(self, "heavy", 0, "cradle_influence_vfx_heavy");
  hud_util::fade_out(time, "white");
  wait time;
  hud_util::fade_in(time, "white");
}

function function_6648278b99e2936b() {
  activity_instance = self;

  if(level.var_bceb4defa877a28b == 1) {
    var_a210c32b01101c5b = activity_instance.shield;
    var_15f6c90aba19016a = activity_instance.shield.radius;

    foreach(player in level.players) {
      if(isDefined(player) && isDefined(var_a210c32b01101c5b) && isDefined(var_15f6c90aba19016a)) {
        var_3573d20ad2b8b4d6 = utility::playerwithindistance(player, var_a210c32b01101c5b.origin, var_15f6c90aba19016a);

        if(var_3573d20ad2b8b4d6) {
          activity_instance.shield notify(#"bubble_shield_end");
        }
      }
    }
  }
}

function private function_1aebfd41d1eb146a(params) {
  RAZOR = self;
  var_78b9f658d7f1e5fc = params.var_78b9f658d7f1e5fc;

  if(RAZOR utility::ent_flag("teleport_disable")) {
    return false;
  }

  if(RAZOR utility::ent_flag("force_teleport_pending")) {
    assert(isDefined(RAZOR.var_a79858a9f4df59a5));
    return true;
  }

  if(gettime() < var_78b9f658d7f1e5fc + 2000) {
    return false;
  }

  if(RAZOR.var_b5a766d4bfae0926 && gettime() < RAZOR.var_b5a766d4bfae0926) {
    return false;
  }

  if(isDefined(level.RAZOR.marker)) {
    min_dist = squared(400);

    if(distancesquared(RAZOR.origin, level.RAZOR.marker.origin) < min_dist) {
      return true;
    }
  }

  var_e16400de2dc108b7 = RAZOR.var_e16400de2dc108b7 ?? RAZOR.maxhealth;

  if(var_e16400de2dc108b7 - RAZOR.health > level.var_8b85425a7273abe5) {
    return true;
  }

  return false;
}

function private function_f77df7086f745d85(params) {
  RAZOR = self;
  target_loc = params.var_43718e5d70973abe;

  if(RAZOR utility::ent_flag("force_teleport_pending")) {
    assert(isDefined(RAZOR.var_a79858a9f4df59a5));
    params.var_75279a674dedfdeb = RAZOR.var_a79858a9f4df59a5;
    params.var_4b02ab0c40324c03 = RAZOR.var_85e153619e5f94cd;

    if(getdvarint(@ "hash_e9b0e88454e8bf21", 0)) {
      sphere(params.var_75279a674dedfdeb, 3, (1, 1, 0), 0, 400);
      line(RAZOR.origin, params.var_75279a674dedfdeb, (1, 1, 0), 1, 0, 400);
      print3d(params.var_75279a674dedfdeb, "<dev string:x141>", (1, 1, 0), 1, 0.75, 400, 0);
    }

    return true;
  }

  if(utility::percent_chance(25) || !target_loc || utility::playerwithindistance(RAZOR, target_loc, 256)) {
    teleport_struct = level function_bca3d29631e7a365(level.boss_teleport_structs);
    params.var_75279a674dedfdeb = teleport_struct.origin;

    if(teleport_struct.script_noteworthy == "boss_teleport_structs") {
      params.var_4b02ab0c40324c03 = 1;
    }

    if(getdvarint(@ "hash_e9b0e88454e8bf21", 0)) {
      sphere(params.var_75279a674dedfdeb, 3, (1, 1, 0), 0, 400);
      line(RAZOR.origin, params.var_75279a674dedfdeb, (1, 1, 0), 1, 0, 400);
      print3d(params.var_75279a674dedfdeb, "<dev string:x150>", (1, 1, 0), 1, 0.75, 400, 0);
    }

    return true;
  }

  return false;
}

function function_bca3d29631e7a365(struct_array) {
  teleport_struct = utility::array_random(struct_array);
  var_617399512183e890 = [];
  min_dist = squared(256);

  foreach(teleport_struct in struct_array) {
    foreach(player in level.players) {
      if(distancesquared(teleport_struct.origin, player.origin) > min_dist && !utility::playerwithindistance(level.RAZOR, teleport_struct.origin, 256)) {
        var_617399512183e890[var_617399512183e890.size] = teleport_struct;
      }
    }
  }

  teleport_struct = utility::array_random(var_617399512183e890);

  if(isDefined(level.var_c9076aaa9d6dcb98)) {
    if(level.var_c9076aaa9d6dcb98 == teleport_struct) {
      arrayremove(var_617399512183e890, level.var_c9076aaa9d6dcb98);
      teleport_struct = utility::array_random(var_617399512183e890);
    }
  }

  if(!isDefined(teleport_struct)) {
    iprintlnbold("<dev string:x162>");

    teleport_struct = utility::array_random(struct_array);
  }

  level.var_c9076aaa9d6dcb98 = teleport_struct;
  return teleport_struct;
}

function private function_d5e895388c0cdf13(var_b5a766d4bfae0926) {
  RAZOR = self;
  RAZOR.var_e16400de2dc108b7 = RAZOR.health;
  RAZOR.var_b5a766d4bfae0926 = var_b5a766d4bfae0926;
}

function private function_f5b65e4858a43e07(params) {
  RAZOR = self;
  RAZOR notify(#"Razor_Teleport");

  if(RAZOR.var_284295d15924d5e2) {
    var_5e943102167d6e16 = 180;

    foreach(player in level.players) {
      if(distancesquared(player.origin, RAZOR.origin) < var_5e943102167d6e16 * var_5e943102167d6e16) {
        RAZOR function_b3c3716e2fedee4b(RAZOR.origin + (0, 0, 5), RAZOR.origin + (0, 0, 64), 2);
        break;
      }
    }
  }
}

function private function_966a7f10cd110958(params) {
  RAZOR = self;
  RAZOR function_d5e895388c0cdf13();
  RAZOR.var_fcad186e2c469201++;
  var_799263dc920c5ca0 = 1;

  if(RAZOR utility::ent_flag("force_teleport_pending")) {
    RAZOR utility::ent_flag_clear("force_teleport_pending");
    RAZOR.var_a79858a9f4df59a5 = undefined;
    var_799263dc920c5ca0 = istrue(RAZOR.var_36cd0b35247165ee);

    if(isDefined(RAZOR.var_9f3d4a54fa18cfcf)) {
      RAZOR notify(RAZOR.var_9f3d4a54fa18cfcf);
    }

    if(isDefined(RAZOR.var_814f68b17a6eab46)) {
      RAZOR thread function_2c7a806fe75f1e7(RAZOR.var_814f68b17a6eab46);
    }
  }

  if(var_799263dc920c5ca0 && !getdvarint(@ "hash_27845278616984bc", 0)) {
    RAZOR thread function_e8b15e54fea6e08f();
  }
}

function private function_e8b15e54fea6e08f() {
  self notify(#"hash_d144e8268cee52af");
  self endon(#"hash_d144e8268cee52af");
  RAZOR = self;
  RAZOR endon(#"death", #"Razor_Teleport");
  RAZOR thread function_850514b11463cb87();
  var_4b57246eaf76c8c8 = gettime();
  var_3c629d62e2943359 = var_4b57246eaf76c8c8 + randomfloatrange(1500, 3000);

  if(RAZOR.var_ace4896b0731607.var_4b02ab0c40324c03) {
    if(getdvarint(@ "hash_e9b0e88454e8bf21", 0)) {
      print3d(RAZOR.origin, "<dev string:x187>", (1, 1, 0), 1, 1, 400);
    }

    var_3c629d62e2943359 = var_4b57246eaf76c8c8 + randomintrange(5000, 8000);
  }

  while(true) {
    var_1326515b7bd5e5ff = 1;

    if(gettime() > var_3c629d62e2943359) {
      if(getdvarint(@ "hash_e9b0e88454e8bf21", 0)) {
        print3d(RAZOR getEye(), "<dev string:x198>", (1, 0.3, 0.3), 1, 1, 400);
      }

      var_1326515b7bd5e5ff = 0;
    } else {
      var_b027474e52c87c20 = gettime() - var_4b57246eaf76c8c8;
      var_e64a264226a86b16 = RAZOR._blackboard.shootparams_lastshoottime ?? 0;
      var_e64a264226a86b16 = max(var_e64a264226a86b16, var_4b57246eaf76c8c8);
      var_b883f5691d00fb67 = gettime() - var_e64a264226a86b16;

      if(var_b883f5691d00fb67 > 3000) {
        if(getdvarint(@ "hash_e9b0e88454e8bf21", 0)) {
          print3d(RAZOR getEye(), "<dev string:x1af>", (1, 0.3, 0.3), 1, 1, 400);
        }

        var_1326515b7bd5e5ff = 0;
      }
    }

    if(var_1326515b7bd5e5ff) {
      RAZOR setgoalpos(RAZOR.origin, 8);
      wait 0.1;
      continue;
    }

    break;
  }

  RAZOR setgoalpos(RAZOR.origin, 800);
  RAZOR notify(#"razor_post_teleport_release");
}

function private function_850514b11463cb87() {
  self notify(#"hash_346cef43cdc4d484");
  self endon(#"hash_346cef43cdc4d484");
  RAZOR = self;
  RAZOR endon(#"death");
  RAZOR notify(#"hash_27b56bded285a50a");
  RAZOR utility::waittill_any("razor_post_teleport_release", "razor_teleport");

  if(getdvarint(@ "hash_e9b0e88454e8bf21", 0)) {
    print3d(RAZOR getEye() + (0, 0, -15), "<dev string:x1da>", (1, 0.3, 0.3), 1, 1, 400);
  }
}

function private function_2c7a806fe75f1e7(flag) {
  RAZOR = self;
  RAZOR endon(#"death");
  RAZOR utility::ent_flag_set("teleport_disable");
  RAZOR utility::function_adae3a467e19ce3(flag);
  RAZOR utility::ent_flag_clear("teleport_disable");
}

function private function_b13fbfca816682f8(var_52c4f551e99d04c0, var_814491e062de715c, var_84a7c8af08c0afa5, var_118c57a17951a6d4) {
  RAZOR = self;

  if(isvector(var_52c4f551e99d04c0)) {
    RAZOR.var_a79858a9f4df59a5 = var_52c4f551e99d04c0;
    RAZOR.var_85e153619e5f94cd = 0;
  } else {
    RAZOR.var_a79858a9f4df59a5 = var_52c4f551e99d04c0.origin;
    RAZOR.var_85e153619e5f94cd = var_52c4f551e99d04c0.script_noteworthy == "boss_teleport_structs";
  }

  RAZOR.var_9f3d4a54fa18cfcf = var_814491e062de715c;
  RAZOR.var_814f68b17a6eab46 = var_84a7c8af08c0afa5;
  RAZOR.var_36cd0b35247165ee = var_118c57a17951a6d4;
  RAZOR utility::ent_flag_set("force_teleport_pending");
}

function private function_ef10c51c4520d828() {
  RAZOR = self;
  RAZOR endon(#"death");
  var_1f3d2b8b55007652 = 2500;
  var_dc6a4b4b351da087 = level.var_510e7bb49d87e486 ?? "nightmare_aries_razor_boss_struct";
  struct = utility::getStruct(var_dc6a4b4b351da087, "targetname");

  while(true) {
    if(isDefined(level.boss_teleport_structs)) {
      max_distance = squared(var_1f3d2b8b55007652);

      if(distancesquared(RAZOR.origin, struct.origin) > max_distance) {
        teleport_struct = level function_bca3d29631e7a365(level.boss_teleport_structs);
        RAZOR function_b13fbfca816682f8(teleport_struct);
      }
    }

    wait 1;
  }
}

function function_6582602a0f68fd95(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf) {
  return idamage;
}

function function_b161705ab2ec5e2a(damage) {
  if(damage > 350) {
    if(self.activity_instance.playerparticipants.size < 2) {
      damage = 250;
    } else {
      damage = 350;
    }
  }

  return damage;
}

function function_7ed0005c355c6869() {
  cap = 10000;
  return cap;
}

function function_440d2a7bd500801b(var_fcb964ac6f23a112, radius, var_631693a2a75f9966) {
  radius = 3000;
  last_radius = radius;
  level waittill(#"hash_c5bfcb24aa5fb5b1");
  radius -= 1000;
  self brcirclemoveTo(var_fcb964ac6f23a112.origin[0], var_fcb964ac6f23a112.origin[1], radius, var_631693a2a75f9966);
  level thread function_1ba5643bacfcc530(self, var_fcb964ac6f23a112.origin, var_fcb964ac6f23a112.origin, last_radius, radius, var_631693a2a75f9966);
  last_radius = radius;
  level waittill(#"hash_c5bfca24aa5fb3fe");
  radius -= 700;
  self brcirclemoveTo(var_fcb964ac6f23a112.origin[0], var_fcb964ac6f23a112.origin[1], radius, var_631693a2a75f9966);
  level thread function_1ba5643bacfcc530(self, var_fcb964ac6f23a112.origin, var_fcb964ac6f23a112.origin, last_radius, radius, var_631693a2a75f9966);
}

function private function_4874c9860b48338a() {
  assert(isDefined(level.RAZOR));
  level.RAZOR endon(#"death");

  if(!isDefined(level.bubble_shield_teleport_structs) || isDefined(level.bubble_shield_teleport_structs) && level.bubble_shield_teleport_structs.size == 0) {
    return;
  }

  var_ecc516716509b577 = 20;
  var_6c1e68f1b60bece1 = level.health_threshold_1;
  level function_9acb3bd7e71bfd47(var_6c1e68f1b60bece1, var_ecc516716509b577);

  iprintlnbold("<dev string:x1ee>");

  logstring("[TAURUS_BOSS_FIGHT] PHASE 2 START for squad: " + level.playerparticipants[0].sessionsquadid);
  level function_9acb3cd7e71bff7a(level.var_3bc9af44c80b4d3e);

  iprintlnbold("<dev string:x1fc>");

  logstring("[TAURUS_BOSS_FIGHT] PHASE 3 START for squad: " + level.playerparticipants[0].sessionsquadid);
  level.RAZOR.var_284295d15924d5e2 = 1;
  level function_9acb3dd7e71c01ad(level.var_3bc9b244c80b53d7);
}

function private function_9acb3bd7e71bfd47(var_c9b1bbb785d009e7, var_e3a5075273a650b4) {
  activity_instance = self;
  assert(isDefined(level.RAZOR));
  level.RAZOR endon(#"death");
  activity_instance notify(#"hash_c5bfc824aa5fb098");

  while(level.RAZOR.health > var_c9b1bbb785d009e7) {
    if(level.RAZOR.health <= var_c9b1bbb785d009e7 || level.RAZOR.var_fcad186e2c469201 > var_e3a5075273a650b4) {
      break;
    }

    waitframe();
  }
}

function private function_9acb3cd7e71bff7a(var_c9b1bbb785d009e7) {
  assert(isDefined(level.RAZOR));
  level.RAZOR endon(#"death");
  level notify(#"hash_c5bfcb24aa5fb5b1");

  while(true) {
    level function_bc7cf11dc82a083e();
    var_1f4357b0ee25cdcb = gettime() + randomintrange(8000, 10000);

    while(gettime() < var_1f4357b0ee25cdcb) {
      if(level.RAZOR.health <= var_c9b1bbb785d009e7) {
        return;
      }

      waitframe();
    }
  }
}

function private function_9acb3dd7e71c01ad(var_c9b1bbb785d009e7) {
  activity_instance = self;
  assert(isDefined(level.RAZOR));
  level.RAZOR endon(#"death");
  activity_instance notify(#"hash_c5bfca24aa5fb3fe");
  var_cfd01053bd757843 = [0, 1];
  var_996d6d70fe40e090 = [50, 50];

  while(level.RAZOR.health > 0) {
    var_f1cac850679fe7c = utility::random_weighted(var_cfd01053bd757843, var_996d6d70fe40e090);
    cooldown_time = randomfloatrange(8, 10);

    if(level.RAZOR.health <= var_c9b1bbb785d009e7) {
      cooldown_time = randomfloatrange(7, 8);
    }

    switch (var_f1cac850679fe7c) {
      case 0:
        activity_instance function_bc7cf11dc82a083e();
        break;
      case 1:
        activity_instance bubble_shield_teleport(0);
        break;
      default:
        assertmsg("<dev string:x20a>" + var_f1cac850679fe7c);
        break;
    }

    wait cooldown_time;
  }
}

function private function_9acb36d7e71bf248(var_c9b1bbb785d009e7) {
  activity_instance = self;
  assert(isDefined(level.RAZOR));
  level.RAZOR endon(#"death");
  activity_instance notify(#"hash_c5bfcd24aa5fb917");
  count = 0;
  max_time = 600;
  var_cfd01053bd757843 = [0, 1];
  var_996d6d70fe40e090 = [30, 70];

  while(level.RAZOR.health > var_c9b1bbb785d009e7 || count < max_time) {
    var_f1cac850679fe7c = utility::random_weighted(var_cfd01053bd757843, var_996d6d70fe40e090);
    cooldown_time = randomfloatrange(4, 8);

    switch (var_f1cac850679fe7c) {
      case 0:
        activity_instance function_bc7cf11dc82a083e();
        break;
      case 1:
        activity_instance bubble_shield_teleport(var_c9b1bbb785d009e7);
        break;
      default:
        assertmsg("<dev string:x20a>" + var_f1cac850679fe7c);
        break;
    }

    if(level.RAZOR.health <= var_c9b1bbb785d009e7) {
      cooldown_time = 1;
    }

    wait cooldown_time;
    count++;
    waitframe();
  }

  teleport_struct = utility::array_random(level.bubble_shield_teleport_structs);
  var_617399512183e890 = [];
  min_dist = squared(256);

  foreach(teleport_struct in level.bubble_shield_teleport_structs) {
    foreach(player in self.playerparticipants) {
      if(distancesquared(teleport_struct.origin, player.origin) > min_dist) {
        var_617399512183e890[var_617399512183e890.size] = teleport_struct;
      }
    }
  }

  teleport_struct = utility::array_random(var_617399512183e890);

  if(!isDefined(teleport_struct)) {
    iprintlnbold("<dev string:x230>");

    teleport_struct = utility::array_random(level.bubble_shield_teleport_structs);
  }

  teleport_struct.radius = 32;

  foreach(player in level.players) {
    player ob_story_mission_utils::function_e231206f1628d4c6(1);
    player ob_story_mission_utils::function_8461cd72518a3a5b();
  }

  level.RAZOR utility::ent_flag_clear("big_boss_hide");
}

function private function_9acb37d7e71bf47b() {
  activity_instance = self;
  assert(isDefined(level.RAZOR));
  level.RAZOR endon(#"death");
  wait 1;
  wait 5;
  activity_instance.var_a1b05901ea89932e = 1;
  activity_instance notify(#"hash_c5bfcc24aa5fb764");
  var_cfd01053bd757843 = [0, 1, 2];
  var_a04c9e27cc30177a = 50;
  var_346dc2a06799a4b5 = 20;
  var_994324430bfafc92 = 30;
  var_bcaa8cd0b4bcecf6 = [var_a04c9e27cc30177a, var_346dc2a06799a4b5, var_994324430bfafc92];
  var_996d6d70fe40e090 = arraycopy(var_bcaa8cd0b4bcecf6);

  while(true) {
    var_f1cac850679fe7c = utility::random_weighted(var_cfd01053bd757843, var_996d6d70fe40e090);

    foreach(var_3df0bb51e760c566, var_5031d18f5ddb55fb in var_996d6d70fe40e090) {
      if(var_3df0bb51e760c566 == var_f1cac850679fe7c) {
        var_fb00f779ddbbeb85 = int(var_996d6d70fe40e090[var_3df0bb51e760c566] * 0.5);
        var_996d6d70fe40e090[var_3df0bb51e760c566] = max(var_fb00f779ddbbeb85, 5);
        continue;
      }

      var_996d6d70fe40e090[var_3df0bb51e760c566] = var_bcaa8cd0b4bcecf6[var_3df0bb51e760c566];
    }

    cooldown_time = randomfloatrange(2, 5);

    switch (var_f1cac850679fe7c) {
      case 0:
        activity_instance function_bc7cf11dc82a083e();
        break;
      case 1:
        activity_instance bubble_shield_teleport(0);
        break;
      case 2:
        success = activity_instance function_968e8f8e79b0ddc6();

        if(!success) {
          cooldown_time = 0.5;
        }

        break;
      default:
        assertmsg("<dev string:x267>" + var_f1cac850679fe7c);
        break;
    }

    wait cooldown_time;
  }
}

function private function_76a669a782c346f0(var_d00d527c90eba19d) {
  RAZOR = self;
  RAZOR endon(#"death", #"end_stay_in_shield");

  while(true) {
    RAZOR setgoalpos(var_d00d527c90eba19d, 32);
    RAZOR.fixednode = 1;
    wait 0.5;
  }
}

function private function_1d6ce4c5b4240b9d(minhealth) {
  activity_instance = self;
  shield = activity_instance.shield;
  assert(shield);
  level.RAZOR endon(#"death");
  shield endon(#"death");

  while(true) {
    if(level.RAZOR.health <= minhealth) {
      activity_instance notify(#"razor_bubble_shield_interrupt");
    }

    waitframe();
  }
}

function private function_5628fd1cdf4748eb() {
  RAZOR = self;
  RAZOR endon(#"death");
  RAZOR waittill(#"end_stay_in_shield");
  newweapon = weapon_utility::function_d2c8356dc369d9ce(RAZOR.var_8f92cbd3ff8d3175.basename);
  RAZOR.weapon = newweapon;
  RAZOR utility::initweapon(newweapon);
  RAZOR giveweapon(newweapon);
  RAZOR setspawnweapon(newweapon);
  RAZOR.primaryweapon = newweapon;
}

function private function_e16e83f7e46ed269(shield, var_58dc2db5b9d8a507) {
  RAZOR = self;
  RAZOR endon(#"death", #"end_stay_in_shield");

  if(shield) {
    shield endon(#"death");
  }

  var_92e857b04f5111db = 2.5;
  initial_delay = var_58dc2db5b9d8a507 - var_92e857b04f5111db;

  if(initial_delay > 0) {
    wait initial_delay;
  }

  var_93c9079bec8ece92 = 0;
  var_7998f87f299c14df = 0;

  while(true) {
    delaytime = RAZOR function_fa51b1f4b7a829fe();

    if(delaytime == 0) {
      if(var_93c9079bec8ece92) {
        killfxontag(utility::getfx("war_machine_warning_startup"), RAZOR, "tag_weapon_right");
        var_93c9079bec8ece92 = 0;
      }

      if(!var_7998f87f299c14df) {
        playFXOnTag(utility::getfx("war_machine_warning_loop"), RAZOR, "tag_weapon_right");
        var_7998f87f299c14df = 1;
      }
    } else if(delaytime <= var_92e857b04f5111db) {
      if(!var_93c9079bec8ece92) {
        playFXOnTag(utility::getfx("war_machine_warning_startup"), RAZOR, "tag_weapon_right");
        var_93c9079bec8ece92 = 1;
      }
    } else {
      if(var_93c9079bec8ece92) {
        killfxontag(utility::getfx("war_machine_warning_startup"), RAZOR, "tag_weapon_right");
        var_93c9079bec8ece92 = 0;
      }

      if(var_7998f87f299c14df) {
        killfxontag(utility::getfx("war_machine_warning_loop"), RAZOR, "tag_weapon_right");
        var_7998f87f299c14df = 0;
      }
    }

    waitframe();
  }
}

function private function_264e3dda5056dca7(shield, var_58dc2db5b9d8a507) {
  RAZOR = self;
  RAZOR function_e16e83f7e46ed269(shield, var_58dc2db5b9d8a507);

  if(isalive(RAZOR)) {
    killfxontag(utility::getfx("war_machine_warning_startup"), RAZOR, "tag_weapon_right");
    killfxontag(utility::getfx("war_machine_warning_loop"), RAZOR, "tag_weapon_right");
  }
}

function private function_2c4a011b9a84f664(shield) {
  RAZOR = self;
  RAZOR endon(#"death", #"end_stay_in_shield");
  shield endon(#"death");
  RAZOR.var_8f92cbd3ff8d3175 = RAZOR.primaryweapon;
  newweapon = weapon_utility::function_d2c8356dc369d9ce("war_machine_razor_sat_ob");
  RAZOR.weapon = newweapon;
  RAZOR utility::initweapon(newweapon);
  RAZOR giveweapon(newweapon);
  RAZOR setspawnweapon(newweapon);
  RAZOR.primaryweapon = newweapon;
  var_58dc2db5b9d8a507 = 2;
  RAZOR thread function_22d00184f533125f(var_58dc2db5b9d8a507);
  RAZOR thread function_264e3dda5056dca7(shield, var_58dc2db5b9d8a507);
  RAZOR thread function_5628fd1cdf4748eb();
}

function bubble_shield_teleport(minhealth) {
  activity_instance = self;
  level.RAZOR endon(#"death");
  level.RAZOR utility::ent_flag_set("big_boss_attack");
  teleport_struct = utility::array_random(level.bubble_shield_teleport_structs);
  var_617399512183e890 = [];
  min_dist = squared(256);

  foreach(teleport_struct in level.bubble_shield_teleport_structs) {
    foreach(player in level.players) {
      if(distancesquared(teleport_struct.origin, player.origin) > min_dist) {
        var_617399512183e890[var_617399512183e890.size] = teleport_struct;
      }
    }
  }

  teleport_struct = utility::array_random(var_617399512183e890);

  if(isDefined(activity_instance.var_dbe8004bae378861)) {
    if(activity_instance.var_dbe8004bae378861 == teleport_struct) {
      arrayremove(var_617399512183e890, activity_instance.var_dbe8004bae378861);
      teleport_struct = utility::array_random(var_617399512183e890);
    }
  }

  if(!isDefined(teleport_struct)) {
    iprintlnbold("<dev string:x230>");

    teleport_struct = utility::array_random(level.bubble_shield_teleport_structs);
  }

  activity_instance.var_dbe8004bae378861 = teleport_struct;
  teleport_struct.radius = 32;
  level.RAZOR function_b13fbfca816682f8(teleport_struct, "bubble_shield_teleport", "big_boss_attack");
  level.RAZOR waittill(#"bubble_shield_teleport");
  var_a0e4dc67a15b6ee = teleport_struct.origin;
  var_549d3e66dbad96c9 = utility::spawn_model("eqp_sat_wm_bubble_shield_razor", var_a0e4dc67a15b6ee, teleport_struct.angles);
  var_549d3e66dbad96c9 setscriptablepartstate(#"visibility", #"show");
  var_549d3e66dbad96c9 setscriptablepartstate(#"active", #"active");
  level.RAZOR thread utility::delete_on_death(var_549d3e66dbad96c9);
  level.RAZOR notify(#"hash_27b56bded285a50a");
  level.RAZOR thread function_76a669a782c346f0(teleport_struct.origin);
  activity_instance bubble_shield(var_549d3e66dbad96c9, level.RAZOR);
  activity_instance thread function_7e7a59c6146f57c8();
  activity_instance thread function_1d6ce4c5b4240b9d(minhealth);
  level.var_bceb4defa877a28b = 1;
  level thread function_537886403edffca();

  if(level.RAZOR.var_fbfd19c92fa30b2a) {
    level.RAZOR thread function_1cb0df0e704933c();
  }

  level.RAZOR thread function_2c4a011b9a84f664(activity_instance.shield);
  result = utility::waittill_any_ents_return(activity_instance.shield, "bubble_shield_end", activity_instance.shield, "bubble_shield_broken", activity_instance.shield, "bubble_shield_overridden", activity_instance, "razor_bubble_shield_interrupt");
  level.RAZOR notify(#"end_stay_in_shield");

  if(isDefined(result)) {
    if(result == "razor_bubble_shield_interrupt") {
      activity_instance.shield notify(#"bubble_shield_end");
    }
  }

  var_549d3e66dbad96c9 setscriptablepartstate(#"destroy", #"active");
  level.RAZOR.fixednode = 0;
  level.RAZOR setgoalentity(var_549d3e66dbad96c9);

  foreach(player in level.players) {
    player ob_story_mission_utils::function_8461cd72518a3a5b();
  }

  level.var_bceb4defa877a28b = 0;
  wait 1;
  level.RAZOR cleargoalentity();
  var_549d3e66dbad96c9 delete();
  teleport_struct = level function_bca3d29631e7a365(level.boss_teleport_structs);
  level.RAZOR function_b13fbfca816682f8(teleport_struct, "teleport_after_big_boss_attack", "big_boss_attack", 1);
  level.RAZOR utility::ent_flag_clear("big_boss_attack");
}

function function_537886403edffca() {
  level.RAZOR endon(#"death");
  function_d0432fb12eb868b("nm_incoming_strike");

  while(level.var_bceb4defa877a28b == 1) {
    level thread function_e68ea7f6b97ccd83();
    cooldown_time = randomfloatrange(7, 8);
    wait cooldown_time;
  }
}

function private function_22d00184f533125f(var_9f3bc39e1f4b516d) {
  RAZOR = self;
  RAZOR.dontevershoot = 1;
  RAZOR utility::waittill_any_timeout(var_9f3bc39e1f4b516d, "death", "end_stay_in_shield");
  RAZOR.dontevershoot = 0;
}

function bubble_shield(var_549d3e66dbad96c9, var_b21ebaf0ac62987a) {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_bubble_shield");
  level.shield_health = 100000;
  bundle.bubbleshieldhealth = 100000;
  bundle.var_3080e759a26cd844 = 33000;
  bundle.var_6ed782b00e2247f = 66000;

  if(var_b21ebaf0ac62987a.agent_type == "actor_sat_dawg_ob_nm") {
    level.shield_health = 100000;
    bundle.bubbleshieldhealth = 100000;
    bundle.var_3080e759a26cd844 = 33000;
    bundle.var_6ed782b00e2247f = 66000;
  } else if(level utility::flag("flag_klaus_fight")) {
    base = 150000;
    level.shield_health = level.players.size * base;
    bundle.bubbleshieldhealth = level.shield_health;
    bundle.var_3080e759a26cd844 = 100000;
    bundle.var_6ed782b00e2247f = 200000;
  } else if(level utility::flag("flag_rhino_la_fight")) {
    base = 150000;
    level.shield_health = level.players.size * base;
    bundle.bubbleshieldhealth = level.shield_health;
    bundle.var_3080e759a26cd844 = level.shield_health * 0.6;
    bundle.var_6ed782b00e2247f = level.shield_health * 0.3;
  }

  assert(isDefined(bundle), "<dev string:x28d>");

  if(bundle.var_1bff71f32e38282c) {
    players = getplayersinradius(var_549d3e66dbad96c9.origin, 500);

    foreach(player in players) {
      player prestreamasset("model", bundle.var_1bff71f32e38282c, 500);
      player thread function_c3ce29ab93cae117(bundle.var_1bff71f32e38282c, var_549d3e66dbad96c9);
    }
  }

  if(isDefined(level.RAZOR)) {
    level.shield_health = level.players.size * 30000;
  }

  init_data();
  shield = function_31c2c3f7530be71b(var_549d3e66dbad96c9, var_b21ebaf0ac62987a);
  self.shield = shield;
  thread function_a9b73497aea883d8(shield, var_b21ebaf0ac62987a);

  if(var_b21ebaf0ac62987a.agent_type == "actor_sat_dawg_ob_nm") {
    shield thread function_345da524948089f8(var_549d3e66dbad96c9);
    return;
  }

  if(level utility::flag("flag_klaus_fight")) {
    shield thread function_345da524948089f8(var_549d3e66dbad96c9);
    return;
  }

  if(level utility::flag("flag_rhino_la_fight")) {
    shield thread function_345da524948089f8(var_549d3e66dbad96c9);
  }
}

function function_345da524948089f8(grenade) {
  self waittill(#"hash_e95ced04f8eba21a");

  if(grenade) {
    grenade delete();
  }
}

function private function_7e7a59c6146f57c8() {
  activity_instance = self;
  var_a210c32b01101c5b = activity_instance.shield;
  var_15f6c90aba19016a = activity_instance.shield.radius;
  level.RAZOR endon(#"death", #"end_stay_in_shield");
  var_8a8336bd0bc966b3 = 2000;
  var_3c271829d1a03dbd = gettime();
  var_eb9705697b0d091 = [];

  while(isDefined(var_a210c32b01101c5b)) {
    activity_instance.var_bceb4defa877a28b = utility::playerwithindistance(level.RAZOR, var_a210c32b01101c5b.origin, var_15f6c90aba19016a);

    if(activity_instance.var_bceb4defa877a28b) {
      var_3c271829d1a03dbd = gettime();
    } else {
      var_f8bf8cfdd99a37c7 = gettime() - var_3c271829d1a03dbd;

      if(var_f8bf8cfdd99a37c7 > var_8a8336bd0bc966b3) {
        activity_instance notify(#"razor_bubble_shield_interrupt");
        break;
      }
    }

    foreach(player in level.players) {
      var_3573d20ad2b8b4d6 = utility::playerwithindistance(player, var_a210c32b01101c5b.origin, var_15f6c90aba19016a);
      var_44d33f520d75a4ee = activity_instance.var_bceb4defa877a28b && !var_3573d20ad2b8b4d6;

      if(!isDefined(var_eb9705697b0d091[player.guid]) || var_eb9705697b0d091[player.guid] != var_44d33f520d75a4ee) {
        if(var_44d33f520d75a4ee) {
          player ob_story_mission_utils::function_c3ec2281422ef667();
        } else {
          player ob_story_mission_utils::function_8461cd72518a3a5b();
        }
      }

      var_eb9705697b0d091[player.guid] = var_44d33f520d75a4ee;
    }

    waitframe();
  }
}

function private init_data() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_bubble_shield");
  data = {};
  data.var_7ff2b15d178975ed = bundle.var_24f0532b0a0098f8 ?? 0;
  data.health = level.shield_health;
  data.lifetime = supers_mp::function_b302d192481449e7(level.superglobals.staticsuperdata["super_bubble_shield"]);
  data.var_3080e759a26cd844 = bundle.var_446db2ad6d1ca831;
  data.var_6ed782b00e2247f = bundle.var_b8ef4ce26234af32;
  data.var_48afd0d39aecdecc = bundle.var_b9092e554648f288 ?? 1;
  data.var_69fccb1b1188f88c = bundle.var_82b0075c1a3056fd ?? 10;
  data.var_130a5cdc70c98749 = bundle.var_74e2daa5af97f986;
  data.xmodel = bundle.var_1bff71f32e38282c;
  data.var_f7f3c29a983ac216 = bundle.var_f7f3c29a983ac216 ?? 1000;
  data.var_c272397339d03bc2 = bundle.var_ef38ec7471ff4caf;
  data.var_7466ff13ec4679d4 = bundle.var_9416a2eea30b924b;
  data.var_3f469df3353cc979 = bundle.var_8b579fc538551ca0;
  data.var_366598a7478a3ab5 = bundle.var_7c7b182f000fd78;
  data.var_130a5cdc70c98749 = 0;
  self.var_76d21985b86ceb6d = data;
}

function private function_31c2c3f7530be71b(grenade, var_b21ebaf0ac62987a) {
  assert(grenade, "<dev string:x2ea>");
  data = self.var_76d21985b86ceb6d;
  assert(isDefined(data.xmodel), "<dev string:x311>");
  var_7c170ceae0649b57 = [#"teamselect", var_b21ebaf0ac62987a.team];
  scriptable::scriptable_adddamagedcallback(&function_4f4873403a781676);
  shield = spawnscriptable("super_bubble_shield_enemy", grenade.origin, (0, 0, 0), undefined, var_7c170ceae0649b57);
  shield.connectedplayer = self;
  shield.var_3080e759a26cd844 = data.var_3080e759a26cd844;
  shield.var_6ed782b00e2247f = data.var_6ed782b00e2247f;
  shield.maxhealth = max(data.health, 1);
  shield.health = data.health;
  shield.radius = function_decb653c5689e4ca(data.xmodel)[1];
  shield.var_c272397339d03bc2 = data.var_c272397339d03bc2;
  shield.var_7466ff13ec4679d4 = data.var_7466ff13ec4679d4;
  shield.var_3f469df3353cc979 = data.var_3f469df3353cc979;
  shield.var_cd361b3d06fd5f62 = data.var_366598a7478a3ab5 ? shield.radius * data.var_366598a7478a3ab5 : shield.radius;
  shield.var_f7f3c29a983ac216 = data.var_f7f3c29a983ac216;

  if(data.var_130a5cdc70c98749) {
    shield.var_9812589bfcf2d959 = function_8bf6c5fe849106c4(grenade.origin, shield.angles, 8, 1.5 * shield.radius, shield.radius);

    if(grenade getlinkedparent()) {
      grenade thread function_17bb190e2627faed(shield);
    }
  }

  if(!isDefined(level.var_a0dcc921bb9a5edb)) {
    level.var_a0dcc921bb9a5edb = [];
  }

  level.var_a0dcc921bb9a5edb[level.var_a0dcc921bb9a5edb.size] = shield;

  if(!isDefined(self.var_6c00fba3cff48bda)) {
    self.var_6c00fba3cff48bda = [];
  }

  self.var_6c00fba3cff48bda[self.var_6c00fba3cff48bda.size] = shield;
  shield.var_e0fea5cb3722761c = shield;
  shield.var_a16ffdbb5f30f3c3 = 0;
  return shield;
}

function function_4f4873403a781676(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!(isDefined(instance) && isDefined(instance.type)) || instance.type != "super_bubble_shield_enemy") {
    return;
  }

  if(isDefined(objweapon) && objweapon.basename == "sat_remote_robot_arm_gun_mp") {
    damage_scalar = 20;
    idamage *= damage_scalar;
  }

  if(smeansofdeath == "MOD_MELEE") {
    if(!instance.var_6708353a02eb3e88 || !isagent(eattacker)) {
      return;
    }
  }

  if(level utility::flag("flag_dawg_shield")) {
    if(isweapon(objweapon) && objweapon.basename == "sat_cluster_grenade_ob") {
      if(einflictor.threwback && isDefined(einflictor.originalowner) && issubstr(einflictor.originalowner.classname, "dawg")) {
        idamage *= 10000;
        var_3c9a2fa0fb35b91b = [eattacker];

        iprintln("<dev string:x32a>");

        level callback::callback(#"hash_968ba3fff62b366c", {
          #players: var_3c9a2fa0fb35b91b
        });
      }
    }
  }

  if(!utility::playerwithindistance(eattacker, instance.origin, instance.radius)) {
    instance.health -= idamage;
    eattacker damagefeedback::updatedamagefeedback("hitequip", instance.health <= 0, 0, undefined, undefined, 1, undefined, undefined, undefined, undefined, undefined);

    if(isPlayer(instance.connectedplayer) && utility::issharedfuncdefined(#"challenges", #"hash_331a82c13105b9dd")) {
      bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_bubble_shield");
      instance.connectedplayer[[utility::getsharedfunc(#"challenges", #"hash_331a82c13105b9dd")]]({
        #lootid: bundle.lootid, #idamage: idamage
      });
    }
  }

  healthpercent = instance.health / instance.maxhealth;

  if(instance.health <= 0) {
    bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_bubble_shield");
    eattacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(bundle.var_afb5519f3a738c44);
    instance notify(#"bubble_shield_broken");
  } else if(healthpercent <= instance.var_6ed782b00e2247f) {
    instance function_4c933c70377b9554("shield_heavy_damaged");
  } else if(healthpercent <= instance.var_3080e759a26cd844) {
    instance function_4c933c70377b9554("shield_light_damaged");
  }

  if(!instance.var_de268bc611446f83 && instance.maxhealth - instance.health >= instance.var_f7f3c29a983ac216) {
    bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_bubble_shield");
    instance.connectedplayer namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(bundle.var_fe8c837b55f4d149);
    instance.var_de268bc611446f83 = 1;
  }
}

function private function_17bb190e2627faed(shield) {
  while(true) {
    if(shield.var_9812589bfcf2d959) {
      destroynavobstacle(shield.var_9812589bfcf2d959);
    }

    if(self) {
      shield.var_9812589bfcf2d959 = function_8bf6c5fe849106c4(shield.origin, shield.angles, 8, 1.5 * shield.radius, shield.radius);
    } else {
      return;
    }

    waitframe();
  }
}

function private function_5c8bd21a54425f4b(lifetime) {
  self endon(#"hash_e95ced04f8eba21a");
  wait lifetime;
  self notify(#"bubble_shield_end");
}

function private function_17e3d2b7a35618a7(time) {
  self endon(#"hash_e95ced04f8eba21a");
  wait time;
  function_4c933c70377b9554("shield_heavy_damaged");
}

function private function_a9b73497aea883d8(BubbleShield, var_b21ebaf0ac62987a) {
  BubbleShield endon(#"death");
  result = utility::waittill_any_ents_return(BubbleShield, "bubble_shield_end", BubbleShield, "bubble_shield_broken", BubbleShield, "bubble_shield_overridden", var_b21ebaf0ac62987a, "death", level, "stop_scripted_shield");
  bubble_shield_end(BubbleShield);
}

function private bubble_shield_end(BubbleShield, var_cdc765ea8454942 = 0) {
  if(!var_cdc765ea8454942) {
    BubbleShield.var_e0fea5cb3722761c setscriptablepartstate("shield_base", "shield_destroyed");
  }

  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_bubble_shield");
  BubbleShield notify(#"hash_e95ced04f8eba21a");
  level notify(#"hash_e95ced04f8eba21a");

  if(isDefined(BubbleShield.var_9812589bfcf2d959)) {
    destroynavobstacle(BubbleShield.var_9812589bfcf2d959);
    BubbleShield.var_9812589bfcf2d959 = undefined;
  }

  assert(arraycontains(level.var_a0dcc921bb9a5edb, BubbleShield), "<dev string:x339>");
  level.var_a0dcc921bb9a5edb = arrayremove(level.var_a0dcc921bb9a5edb, BubbleShield);

  if(BubbleShield.connectedplayer) {
    BubbleShield.connectedplayer.var_6c00fba3cff48bda = arrayremove(BubbleShield.connectedplayer.var_6c00fba3cff48bda, BubbleShield);
  }

  BubbleShield.var_de268bc611446f83 = undefined;

  if(!var_cdc765ea8454942) {
    wait 1;
  }

  BubbleShield.var_e0fea5cb3722761c freescriptable();
  BubbleShield.var_e0fea5cb3722761c = undefined;
}

function private function_c3ce29ab93cae117(var_2c8bae8aeb289cc1, grenade) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  wait 2;
  self prestreamasset("model", var_2c8bae8aeb289cc1, -1);
}

function private function_4c933c70377b9554(new_state) {
  var_87705ec7eac1724b = self getscriptablepartstate("shield_base");

  if(var_87705ec7eac1724b != new_state) {
    self setscriptablepartstate("shield_base", new_state);
  }
}

function private function_eddd5be5346bbc04(params) {
  RAZOR = self;

  if(RAZOR utility::ent_flag("razor_scripted_mega_jumps")) {
    if(RAZOR.var_436d85c3fa135df6) {
      return (gettime() > params.var_3b0e88701692e2de + 100);
    }

    return (gettime() > params.var_3b0e88701692e2de + 2000);
  }

  return false;
}

function private function_1bbbbfdbf5ac4ebf(params) {
  RAZOR = self;

  if(RAZOR.var_436d85c3fa135df6) {
    params.var_eb4fa5ef492fcbeb = 0;
    params.var_c32f1dabd0a40652 = RAZOR.var_436d85c3fa135df6[0];
    params.var_61eb9e7b72b14237 = RAZOR.var_436d85c3fa135df6[1];
    RAZOR.var_436d85c3fa135df6 = undefined;
  } else {
    level function_d4485ee4aeb0e70f(params);
  }

  return true;
}

function private function_95002684b6906b85(params) {
  RAZOR = self;
  RAZOR endon(#"death");
  RAZOR notify(#"Razor_Teleport");

  if(RAZOR.var_ffe8650b1759974c) {
    wait 1.5;
    var_80d912b322c791b9 = anglesToForward((0, RAZOR.angles[1], 0));
    var_9dd41c98183c3514 = 16384;
    var_7c4df563cb5625b6 = 25000000;
    var_6bd24b5908983b7e = 60;
    var_6f277c6717c1733d = cos(var_6bd24b5908983b7e);
    var_4b390795688cbed1 = arraycopy(level.players);

    foreach(player in var_4b390795688cbed1) {
      if(!isalive(player)) {
        continue;
      }

      var_432605291f2cb6e9 = distancesquared(player.origin, params.jump_end);

      if(var_432605291f2cb6e9 <= var_9dd41c98183c3514) {
        continue;
      }

      var_23e55f91a5a9f5ee = distancesquared(player.origin, RAZOR.origin);

      if(var_23e55f91a5a9f5ee > var_7c4df563cb5625b6) {
        continue;
      }

      var_eb6684aa34a63d0f = vectornormalize2(player.origin - RAZOR.origin);
      var_685dcddaa76d6f32 = vectordot(var_80d912b322c791b9, var_eb6684aa34a63d0f);

      if(var_685dcddaa76d6f32 < var_6f277c6717c1733d) {
        continue;
      }

      RAZOR function_b3c3716e2fedee4b(RAZOR.origin, player.origin, 3);
      wait 0.1;
    }
  }
}

function private function_d2b05b641beec7b2(params) {
  RAZOR = self;
  RAZOR notify(#"mega_jump_done");
}

function private function_5cfd84c20e94e1b2(var_f47a191be88e41ef, target_point) {
  var_9b29474c307e8c9c = 16384;
  var_eef34eebe53b91da = 3240000;
  var_c04454b446a533d3 = distance2dsquared(var_f47a191be88e41ef, target_point);
  return var_c04454b446a533d3 > var_9b29474c307e8c9c && var_c04454b446a533d3 < var_eef34eebe53b91da;
}

function private function_5416a4b3b09fb827(activity_instance) {
  RAZOR = self;
  var_c35a8d063792e83a = [];

  foreach(player in level.players) {
    potential_target = getclosestpointonnavmesh(player.origin);
    var_acb388f4a19b0818 = level.var_815693d31ba0184a ?? 650;
    var_b647018b2d624684 = potential_target + (0, 0, var_acb388f4a19b0818);
    var_de1ccfa13154a3fd = potential_target + (0, 0, -100);
    trace_result = RAZOR trace::ai_trace(var_b647018b2d624684, var_de1ccfa13154a3fd, undefined, [player, RAZOR]);

    if(trace_result["fraction"] > 0.95) {
      continue;
    }

    var_a817bdcdf488eda8 = trace_result["shape_position"];

    if(var_a817bdcdf488eda8[2] - player.origin[2] > 100) {
      continue;
    }

    var_c35a8d063792e83a[var_c35a8d063792e83a.size] = var_a817bdcdf488eda8;
  }

  return var_c35a8d063792e83a;
}

function private function_d45fc0d8a6f5f84b(starting_pos, var_a817bdcdf488eda8, activity_instance) {
  var_4a16b12b459935b0 = 60;

  var_fd15319d4621523a = 20;
  var_8857832290e905a8 = var_fd15319d4621523a * 2;
  var_f0b9ebb3a03994e4 = starting_pos - var_a817bdcdf488eda8;

  if(length2d(var_f0b9ebb3a03994e4) > 0) {
    var_b747624055b1917 = vectornormalize2(var_f0b9ebb3a03994e4);
    var_d5eac5e9e21c4e0e = var_a817bdcdf488eda8 + var_b747624055b1917 * var_8857832290e905a8;
    var_fbee9060f99165c9 = var_d5eac5e9e21c4e0e + (0, 0, 650);
    var_d50c7a5e62bb2d38 = var_d5eac5e9e21c4e0e + (0, 0, -100);
    trace_result = trace::sphere_trace(var_fbee9060f99165c9, var_d50c7a5e62bb2d38, var_fd15319d4621523a, activity_instance.playerparticipants);

    if(getdvarint(@ "hash_fe1c45c378010b9d", 0)) {
      line(var_fbee9060f99165c9, var_d50c7a5e62bb2d38, (1, 1, 1), 1, 0, var_4a16b12b459935b0);
    }

    var_90e69e5eec27f33b = trace_result["position"];

    if(abs(var_90e69e5eec27f33b[2] - var_a817bdcdf488eda8[2]) > 5) {
      if(getdvarint(@ "hash_fe1c45c378010b9d", 0)) {
        cylinder(var_90e69e5eec27f33b, var_90e69e5eec27f33b + (0, 0, 32), var_fd15319d4621523a, (1, 0, 0), 0, var_4a16b12b459935b0);
      }

      return true;
    } else {
      if(getdvarint(@ "hash_fe1c45c378010b9d", 0)) {
        cylinder(var_90e69e5eec27f33b, var_90e69e5eec27f33b + (0, 0, 32), var_fd15319d4621523a, (0, 1, 0), 0, var_4a16b12b459935b0);
      }
    }
  }

  return false;
}

function private function_120a444c59c41919(landingpos) {
  RAZOR = self;
  var_25214b3188d90aee = (0, 0, -1);
  gravity = getgravity();
  move_time = 2.5;
  delta = landingpos - RAZOR.origin;
  drop = 0.5 * gravity * squared(move_time);
  drop *= var_25214b3188d90aee;
  launch_velocity = (delta - drop) / move_time;
  var_654bd66f947de151 = 400;
  trace_start = RAZOR.origin + vectorNormalize(launch_velocity) * 5;
  trace_end = RAZOR.origin + vectorNormalize(launch_velocity) * var_654bd66f947de151;
  var_f2c61c5d3b0ac3d1 = trace::create_solid_ai_contents(1);
  trace_result = RAZOR trace::ai_trace(trace_start, trace_end, undefined, RAZOR, var_f2c61c5d3b0ac3d1);

  if(trace_result["fraction"] < 0.95) {
    return 0;
  }

  return 1;
}

function private function_81f29517d4ea81d4(activity_instance, var_6917a1a13a3ef4be) {
  RAZOR = self;
  var_643dea988edc292a = var_6917a1a13a3ef4be[0];
  var_ed74471f44b5efe2 = 1700;

  foreach(var_194a3772ae49e0f in var_6917a1a13a3ef4be) {
    if(var_194a3772ae49e0f[2] >= var_ed74471f44b5efe2) {
      var_643dea988edc292a = var_194a3772ae49e0f;
      break;
    }
  }

  if(function_5cfd84c20e94e1b2(RAZOR.origin, var_643dea988edc292a) && !RAZOR function_d45fc0d8a6f5f84b(RAZOR.origin, var_643dea988edc292a) && !RAZOR function_120a444c59c41919(var_643dea988edc292a)) {
    if(getdvarint(@ "hash_fe1c45c378010b9d", 0)) {
      iprintlnbold("<dev string:x364>");
    }

    return [RAZOR.origin, var_643dea988edc292a];
  }

  var_28a54381c8d403f0 = arrayrandomize(level.boss_mega_jump_structs);
  var_cdf60087c76d54a7 = arrayrandomize(level.boss_mega_jump_structs);

  foreach(start_struct in var_28a54381c8d403f0) {
    foreach(var_fe41cd39c047e1b9 in var_cdf60087c76d54a7) {
      if(function_5cfd84c20e94e1b2(start_struct.origin, var_fe41cd39c047e1b9.origin)) {
        if(getdvarint(@ "hash_fe1c45c378010b9d", 0)) {
          iprintlnbold("<dev string:x385>");
        }

        return [start_struct.origin, var_fe41cd39c047e1b9.origin];
      }
    }
  }
}

function private function_105c2a18996320ad(activity_instance) {
  RAZOR = self;
  var_342ea920f91c7dc9 = 0;
  var_80fca5618361e816 = RAZOR.origin;
  var_d8ac1dec21839783 = RAZOR trace::ai_trace(RAZOR.origin + (0, 0, 5), RAZOR.origin + (0, 0, 650), undefined, [RAZOR]);

  if(var_d8ac1dec21839783["fraction"] < 1) {
    min_dist = 9999;

    foreach(var_d80eedd7e54c15c2 in level.boss_mega_jump_structs) {
      curr_dist = distance(RAZOR.origin, var_d80eedd7e54c15c2.origin);

      if(curr_dist < min_dist) {
        var_342ea920f91c7dc9 = 1;
        var_80fca5618361e816 = var_d80eedd7e54c15c2.origin;
        min_dist = curr_dist;
      }
    }
  }

  var_95710648a8c1a89d = 5;
  var_e67d2b409143afde = arrayrandomize(level.boss_mega_jump_structs);

  foreach(var_ed92d3edd3eded9 in var_e67d2b409143afde) {
    if(function_5cfd84c20e94e1b2(var_80fca5618361e816, var_ed92d3edd3eded9.origin)) {
      if(!var_342ea920f91c7dc9 && !RAZOR function_120a444c59c41919(var_ed92d3edd3eded9.origin)) {
        var_95710648a8c1a89d--;

        if(var_95710648a8c1a89d <= 0) {
          break;
        } else {
          continue;
        }
      }

      if(getdvarint(@ "hash_fe1c45c378010b9d", 0)) {
        iprintlnbold("<dev string:x3a8>");
      }

      return [var_80fca5618361e816, var_ed92d3edd3eded9.origin];
    }
  }
}

function private function_d4485ee4aeb0e70f(params) {
  activity_instance = self;
  params.var_eb4fa5ef492fcbeb = 0;

  if(!params.var_6917a1a13a3ef4be) {
    var_6917a1a13a3ef4be = level.RAZOR function_5416a4b3b09fb827(activity_instance);
    params.var_6917a1a13a3ef4be = arrayrandomize(var_6917a1a13a3ef4be);
    params.var_eb4fa5ef492fcbeb = 1;
    return;
  }

  var_6917a1a13a3ef4be = params.var_6917a1a13a3ef4be;

  if(var_6917a1a13a3ef4be.size > 0) {
    var_c1ea8b98c273941c = params.var_5d18b4a4c790b5cc ?? 0;

    if(var_c1ea8b98c273941c < var_6917a1a13a3ef4be.size) {
      var_942cd634ae969b3a = var_6917a1a13a3ef4be[var_c1ea8b98c273941c];
      var_2c24a20606b60e40 = 3;
      var_58ff8df189e76d0f = arrayrandomize(level.boss_mega_jump_structs);

      foreach(current_struct in var_58ff8df189e76d0f) {
        if(!function_5cfd84c20e94e1b2(current_struct.origin, var_942cd634ae969b3a)) {
          continue;
        }

        if(level.RAZOR function_d45fc0d8a6f5f84b(current_struct.origin, var_942cd634ae969b3a, activity_instance)) {
          var_2c24a20606b60e40--;

          if(var_2c24a20606b60e40 <= 0) {
            break;
          }

          continue;
        }

        if(getdvarint(@ "hash_fe1c45c378010b9d", 0)) {
          iprintlnbold("<dev string:x3c7>");
        }

        params.var_c32f1dabd0a40652 = current_struct.origin;
        params.var_61eb9e7b72b14237 = var_942cd634ae969b3a;
        return;
      }

      params.var_5d18b4a4c790b5cc = var_c1ea8b98c273941c + 1;
      params.var_eb4fa5ef492fcbeb = 1;
      return;
    } else {
      var_1a8d4ebdec9faee6 = level.RAZOR function_81f29517d4ea81d4(activity_instance, var_6917a1a13a3ef4be);

      if(isDefined(var_1a8d4ebdec9faee6)) {
        params.var_c32f1dabd0a40652 = var_1a8d4ebdec9faee6[0];
        params.var_61eb9e7b72b14237 = var_1a8d4ebdec9faee6[1];
      }

      return;
    }

    return;
  }

  var_160a6154a3b3dbc9 = level.RAZOR function_105c2a18996320ad(activity_instance);

  if(isDefined(var_160a6154a3b3dbc9)) {
    params.var_c32f1dabd0a40652 = var_160a6154a3b3dbc9[0];
    params.var_61eb9e7b72b14237 = var_160a6154a3b3dbc9[1];
  }

  return;
}

function private function_bc7cf11dc82a083e(var_213fa1f384d2a4a9) {
  level.RAZOR endon(#"death");
  level.RAZOR utility::ent_flag_set("big_boss_attack");
  var_f00a9529c1f078f8 = var_213fa1f384d2a4a9 ?? 1;

  for(var_6ab4eb7fecd7cc74 = 0; var_6ab4eb7fecd7cc74 < var_f00a9529c1f078f8; var_6ab4eb7fecd7cc74++) {
    if(var_6ab4eb7fecd7cc74 > 0) {
      var_887c61941305730d = level.RAZOR.origin;
      jump_end = undefined;
      var_6917a1a13a3ef4be = level.RAZOR function_5416a4b3b09fb827(level);

      if(var_6917a1a13a3ef4be.size > 0) {
        var_6917a1a13a3ef4be = arrayrandomize(var_6917a1a13a3ef4be);

        foreach(location in var_6917a1a13a3ef4be) {
          if(function_5cfd84c20e94e1b2(var_887c61941305730d, location)) {
            jump_end = location;
            break;
          }
        }
      }

      if(!isDefined(jump_end)) {
        var_e67d2b409143afde = arrayrandomize(level.boss_mega_jump_structs);

        foreach(var_ed92d3edd3eded9 in var_e67d2b409143afde) {
          if(function_5cfd84c20e94e1b2(var_887c61941305730d, var_ed92d3edd3eded9.origin)) {
            jump_end = var_ed92d3edd3eded9.origin;
            break;
          }
        }
      }

      if(!isDefined(jump_end)) {
        var_afe275f3230ec4c9 = arrayrandomize(level.boss_mega_jump_structs);

        foreach(var_ed92d3edd3eded9 in var_afe275f3230ec4c9) {
          if(function_5cfd84c20e94e1b2(var_887c61941305730d, var_ed92d3edd3eded9.origin)) {
            jump_end = var_ed92d3edd3eded9.origin;
            break;
          }
        }
      }

      if(!isDefined(jump_end)) {
        break;
      } else {
        level.RAZOR.var_436d85c3fa135df6 = [var_887c61941305730d, jump_end];
      }
    }

    level.RAZOR utility::ent_flag_set("razor_scripted_mega_jumps");
    result = level.RAZOR utility::waittill_any_timeout(10, "mega_jump_done");
    level.RAZOR utility::ent_flag_clear("razor_scripted_mega_jumps");

    if(result != "mega_jump_done") {
      logstring("[RAZOR] mega_jump_attack timed out waiting for mega_jump_done");
      level.RAZOR motionwarpcancel();
      level.RAZOR utility::ent_flag_clear("big_boss_attack");
      return false;
    } else {
      level.RAZOR thread function_fa2a4a74d04185e(level.RAZOR.origin);
      thread function_e9df31530b2163f9();
    }

    level.RAZOR function_d5e895388c0cdf13(gettime() + randomintrange(550, 800));
    level.RAZOR thread function_4f1235c57b026135();
  }

  level.RAZOR utility::ent_flag_clear("big_boss_attack");
  return true;
}

function function_e9df31530b2163f9() {
  var_209d98dbafca80c = spawnStruct();
  var_209d98dbafca80c.origin = level.RAZOR.origin;
  var_209d98dbafca80c.angles = (0, 0, 0);
  level namespace_f30fb2b864275a6a::function_715467b4b7feb05a(var_209d98dbafca80c, 1);
  thread function_5971865d50338f18(var_209d98dbafca80c.origin, var_209d98dbafca80c.angles, level.players.size, "sat_spawner_zombie_base_ob");
  wait 5;
  namespace_f30fb2b864275a6a::function_ad1c37731b23fb82(var_209d98dbafca80c);
}

function function_b019dda3a8e747fe(request_id, data, agent, ai_data) {
  agent endon(#"death");

  if(!isDefined(level.var_78d93e14198dfcbb)) {
    level.var_78d93e14198dfcbb = [];
  }

  level.var_78d93e14198dfcbb[level.var_78d93e14198dfcbb.size] = agent;
}

function function_5971865d50338f18(origin, angles, count = 1, var_d104c74d459b0076 = "sat_spawner_zombie_base_ob") {
  if(!isDefined(level.var_78d93e14198dfcbb)) {
    level.var_78d93e14198dfcbb = [];
  }

  if(!isDefined(level.var_109b5ecb86e31b8a)) {
    level.var_109b5ecb86e31b8a = ai_spawn_director::function_e19f6a00c4bb7490("boss_zombie_spawn", 0, 1, 1, 0, 3);
    ai_spawn_director::function_35aa3b1d92cd8207("OnSpawned", level.var_109b5ecb86e31b8a, &function_b019dda3a8e747fe);
  }

  var_25968e87e65d6312 = level.var_6300fea966601734 ?? [6, 8, 10, 12];
  cap = function_f5b0366062f60961(var_25968e87e65d6312);
  wait 1;
  level.var_78d93e14198dfcbb = utility::array_removedead_or_dying(level.var_78d93e14198dfcbb);
  remaining = cap - level.var_78d93e14198dfcbb.size;

  if(remaining <= 0) {
    return;
  }

  if(count > remaining) {
    count = remaining;
  }

  for(i = 0; i < count; i++) {
    spawn_pos = getclosestpointonnavmesh(origin);
    playFX(level._effect["enemy_vfx"], spawn_pos);
    ai_spawn_director::function_9893a28f1d682a28(level.var_109b5ecb86e31b8a, var_d104c74d459b0076, spawn_pos, angles, 1, 0, 1, level.RAZOR.team);
  }
}

function private function_4f1235c57b026135() {
  self notify(#"hash_8c5ba7281f054f9a");
  self endon(#"hash_8c5ba7281f054f9a");
  RAZOR = self;
  RAZOR endon(#"death", #"Razor_Teleport");
  wait 5;
  teleport_struct = level function_bca3d29631e7a365(level.boss_teleport_structs);
  RAZOR function_b13fbfca816682f8(teleport_struct, undefined, undefined, 1);
}

function private function_1cb0df0e704933c(launchorigin, var_139ce90b9e096f2c) {
  RAZOR = self;
  RAZOR endon(#"death");
  var_a98cb6d17a72550d = 5000;
  var_8c33d36d010ba0f4 = RAZOR.var_e394d1e674023dd1 ?? 0;

  if(gettime() < var_8c33d36d010ba0f4 + var_a98cb6d17a72550d) {
    return false;
  }

  if(RAZOR.var_bb76fda8247c793d && RAZOR.var_bb76fda8247c793d.size > 0) {
    foreach(drone in RAZOR.var_bb76fda8247c793d) {
      if(drone) {
        drone drone_launcher::function_66eeda40c88833f();
      }
    }

    wait 0.1;
    RAZOR callback::callback(#"hash_c01295ba6fceedef");
  }

  var_ee7873751a1ab517 = RAZOR drone_launcher::begin_use();

  if(!var_ee7873751a1ab517) {
    return false;
  }

  if(!isDefined(RAZOR.plantedsuperequip)) {
    RAZOR.plantedsuperequip = [];
  }

  var_3b035b7204475b94 = launchorigin ?? RAZOR.origin + (0, 0, 32);
  var_1c53d5ae2e2de845 = var_139ce90b9e096f2c ?? anglesToForward(RAZOR.angles) * 64;
  Launcher = magicgrenademanual("sat_drone_launcher_ob", var_3b035b7204475b94, var_1c53d5ae2e2de845, 0, RAZOR);
  RAZOR.var_e394d1e674023dd1 = gettime();
  Launcher.var_4cd3e9607eb21843 = {
    #var_b6942603b770a629: 200, #var_ce5b6ca4e6c2675c: 100, #drone_model: "veh_sat_mil_air_drone_launcher_quad_razor"};
  Launcher waittill(#"death");
  return true;
}

function private function_968e8f8e79b0ddc6() {
  level.RAZOR endon(#"death");
  level.RAZOR utility::ent_flag_set("big_boss_attack");
  teleport_struct = utility::array_random(level.bubble_shield_teleport_structs);
  level.RAZOR function_b13fbfca816682f8(teleport_struct, "drone_launcher_teleport_done");
  var_a698e366dc8d1cc4 = 1;

  if(var_a698e366dc8d1cc4) {
    level.var_dc09059128b92634 waittill(#"drone_launcher_teleport_done");
  }

  success = level.RAZOR function_1cb0df0e704933c();
  level.RAZOR utility::function_adae3a467e19ce3("force_teleport_pending");
  level.RAZOR utility::ent_flag_clear("big_boss_attack");
  return success;
}

function function_9e4534d6e265cf5b() {
  level.RAZOR waittill(#"Razor_Teleport");

  if(!isDefined(level.var_c9076aaa9d6dcb98)) {
    return;
  }

  if(level.aisentryturrets.spawnedturrets.size > level.players.size) {
    return;
  }

  if(!isDefined(level.aisentryturrets)) {
    level.aisentryturrets = [];
  }

  if(level.aisentryturrets.spawnedturrets.size < level.players.size) {
    level.var_c9076aaa9d6dcb98 thread function_9e34569a4d2ea550();
  }
}

function function_70467d6be224da52(ref) {
  overlord::function_be2d6dc71f97faa6(ref);
}

function function_53d442c8454b9844() {
  level thread function_7765b4716ee79fd7();
  level thread function_dbbf34eef382d5c8();
  level.boss_teleport_structs = utility::getStructArray("boss_teleport_structs", "script_noteworthy");
  level.bubble_shield_teleport_structs = utility::getStructArray("bubble_shield_teleport_structs", "script_noteworthy");
  level.boss_mega_jump_structs = utility::getStructArray("boss_mega_jump_structs", "script_noteworthy");
  level.boss_block_traversal_structs = utility::getStructArray("boss_block_traversal_structs", "script_noteworthy");
}

function function_dbbf34eef382d5c8() {
  level utility::flag_set("razor_scene_start");
  scene_struct = utility::getStruct("razor_scene_struct", "targetname");
  waitframe();

  if(isDefined(scene_struct)) {
    scene_struct scene::play(level.RAZOR, "spawn_jelly_01", "sat_ai_spawn_air");
    level utility::flag_set("razor_scene_end");
  }
}

function function_5af3439176098dbe() {
  level.var_1b427daee5caa57c = int(level.RAZOR.maxhealth / 5);
  level.health_threshold_1 = int(level.RAZOR.maxhealth - level.var_1b427daee5caa57c);
  level.health_threshold_2 = int(level.health_threshold_1 - level.var_1b427daee5caa57c);
  level.var_3bc9af44c80b4d3e = int(level.health_threshold_2 - level.var_1b427daee5caa57c);
  level.var_3bc9b244c80b53d7 = int(level.var_3bc9af44c80b4d3e - level.var_1b427daee5caa57c);
  level.var_3bc9b144c80b51a4 = int(level.var_3bc9b244c80b53d7 - level.var_1b427daee5caa57c / 2);
  level.var_3bc9b444c80b583d = int(level.var_3bc9b144c80b51a4 - level.var_1b427daee5caa57c / 2);
  waitframe();
  thread function_223ae88cb05609f();
}

function function_223ae88cb05609f() {
  assert(isDefined(level.RAZOR));
  level.RAZOR.var_1e562e6847201882 = 1;
  level.RAZOR.var_771f5c9f4604f150 = level.health_threshold_1;
  level.RAZOR.var_e642d6154e116a91 = 1;
  level.RAZOR.var_6a1a1236b27c50eb = 0;
}

function private function_1e7eccac82575c2e(delay) {
  RAZOR = self;
  RAZOR endon(#"death");
  RAZOR.health = RAZOR.var_771f5c9f4604f150;
  RAZOR function_68eb2f3b0a8d487b();
  wait delay;
  RAZOR.var_1e562e6847201882++;

  if(RAZOR.var_1e562e6847201882 == 2) {
    RAZOR.var_771f5c9f4604f150 = level.health_threshold_2;
  }

  if(RAZOR.var_1e562e6847201882 == 3) {
    RAZOR.var_771f5c9f4604f150 = level.var_3bc9af44c80b4d3e;
  }

  if(RAZOR.var_1e562e6847201882 == 4) {
    RAZOR.var_771f5c9f4604f150 = level.var_3bc9b244c80b53d7;
  }

  if(RAZOR.var_1e562e6847201882 == 5) {
    RAZOR.var_771f5c9f4604f150 = level.var_3bc9b144c80b51a4;
  }

  if(RAZOR.var_1e562e6847201882 >= 6) {
    RAZOR.var_771f5c9f4604f150 = level.var_3bc9b444c80b583d;
  }

  RAZOR val::reset_all("razor_phase_delay");
  RAZOR.var_6a1a1236b27c50eb = 0;
}

function function_fa2a4a74d04185e(originpoint) {
  var_d3fb25b30951cc1e = 0;
  earthquake(0.7, 0.3, originpoint, 6000);
  playFX(level._effect["harper_slam"], originpoint);
  playsoundatpos(originpoint, #"hash_6209a92ec21468be");
  thread function_619612726bb47e08(originpoint, 6000, 1800);
  level thread function_d187490115083a94(originpoint);

  while(true) {
    max_radius = 6000;

    max_radius = getdvarfloat(@ "hash_eb0728328b9612a0", 6000);

    var_ccf9a72ba0ac0132 = 1800;

    var_ccf9a72ba0ac0132 = getdvarfloat(@ "hash_9ae12f01fd46d8a0", 1800);

    var_909f114c0f95c78a = var_d3fb25b30951cc1e;
    var_d3fb25b30951cc1e += var_ccf9a72ba0ac0132 * level.framedurationseconds;

    if(getdvarint(@ "hash_82adc06924887d53", 0)) {
      cylinder(originpoint, originpoint + (0, 0, 10), var_d3fb25b30951cc1e, (1, 1, 0), 1, 1);
    }

    player_radius = 16;

    player_radius = getdvarfloat(@ "hash_bb65ec1ec6eb3ceb", 16);

    radius_max = var_d3fb25b30951cc1e;
    radius_min = var_909f114c0f95c78a;

    foreach(player in level.players) {
      if(player::isreallyalive(player) && player.sessionstate == "playing") {
        if(!player function_dd48b56c28acb2e3(player_radius, originpoint, var_909f114c0f95c78a, var_d3fb25b30951cc1e)) {
          continue;
        }

        if(player.isstunned) {
          continue;
        }

        if(player function_140ff2f94c205438(originpoint)) {
          continue;
        }

        if(player function_1e4001eaded5fce8(originpoint)) {
          continue;
        }

        if(player isonground()) {
          if(getdvarint(@ "hash_82adc06924887d53", 0)) {
            cylinder(player.origin, player.origin + (0, 0, 2), player_radius, (1, 0, 0), 0, 400);
            var_ac26e3818b7168a8 = vectornormalize2(player.origin - originpoint);
            var_d791d1e26b912fad = (originpoint[0], originpoint[1], player.origin[2]);
            var_4d5d4e179e2ae0ad = var_d791d1e26b912fad + var_ac26e3818b7168a8 * var_909f114c0f95c78a;
            var_3055b5bbc6767dbe = var_d791d1e26b912fad + var_ac26e3818b7168a8 * var_d3fb25b30951cc1e;
            line(var_4d5d4e179e2ae0ad, var_3055b5bbc6767dbe, (1, 0, 0), 1, 0, 400);
          }

          player thread function_ce258bccf32cf64b(originpoint);
        }
      }
    }

    if(var_d3fb25b30951cc1e > max_radius) {
      break;
    }

    waitframe();
  }
}

function function_ce258bccf32cf64b(originpoint) {
  player = self;
  stun_duration = 1;
  player utility::setplayerstunned();

  iprintlnbold("<dev string:x3e3>");

  if(player.var_237aa371dbe99155 == 1) {
    player.var_237aa371dbe99155 = 0;
  }

  if(level utility::flag("flag_lethal_slam")) {
    player dodamage(50, originpoint, player);
    armor_damage = player.maxarmorhealth ?? 200;
    player armor::damagearmor(armor_damage);
    player thread weapon_utility::cleanupconcussionstun(stun_duration);
    player thread shellshock_utility_cpmp::_shellshock(%"sat_ob_virgo_harper_slam", #"stun", stun_duration, 1, 500);
    level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("medium", 1, undefined, player, undefined, undefined, 0);
    player playRumbleOnEntity("damage_heavy");
    return;
  }

  player dodamage(30, originpoint, player);
  player thread weapon_utility::cleanupconcussionstun(stun_duration);
  player thread shellshock_utility_cpmp::_shellshock(%"sat_ob_virgo_harper_slam", #"stun", stun_duration, 1, 500);
  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("medium", 1, undefined, player, undefined, undefined, 0);
  player playRumbleOnEntity("damage_heavy");
}

function private function_140ff2f94c205438(originpoint) {
  player = self;

  if(!isDefined(originpoint)) {
    return false;
  }

  if(!isDefined(player.origin)) {
    return false;
  }

  z_dist = player.origin[2] - originpoint[2];

  if(z_dist > 32) {
    return true;
  }

  return false;
}

function private function_1e4001eaded5fce8(originpoint) {
  player = self;

  if(level utility::flag("flag_skip_slam_below_check")) {
    return false;
  }

  if(!isDefined(originpoint)) {
    return false;
  }

  if(!isDefined(player.origin)) {
    return false;
  }

  z_dist = originpoint[2] - player.origin[2];

  if(z_dist > 32) {
    return true;
  }

  return false;
}

function private function_dd48b56c28acb2e3(var_aab082f582e79636, var_f643e5e392270751, var_ea37701f14081978, var_aa226a6b39c78a6a) {
  ent = self;
  var_b3f50ca949e18afc = distance2d(ent.origin, var_f643e5e392270751);
  var_54af80c7a7204cff = var_b3f50ca949e18afc - var_aab082f582e79636;
  var_548c8ec7a6fa2411 = var_b3f50ca949e18afc + var_aab082f582e79636;
  return !(var_aa226a6b39c78a6a < var_54af80c7a7204cff || var_ea37701f14081978 > var_548c8ec7a6fa2411);
}

function function_d187490115083a94(originpoint) {
  var_563c84cd7c4fb595 = getEntArray("veh_sat_mini_sentry", "targetname");

  foreach(turret in var_563c84cd7c4fb595) {
    if(turret utility::ent_flag("mini_sentry_deployed")) {
      turret thread function_93221f8e48fc3c75(originpoint);
    }
  }
}

function function_93221f8e48fc3c75(originpoint) {
  self endon(#"death");
  dist = distance(self.origin, originpoint);
  var_3d7bf33cc2cc22d2 = 3 * dist / 6000;
  wait var_3d7bf33cc2cc22d2;
  thread mini_sentry::function_ec8447ff35a8ead4(undefined);
}

function function_619612726bb47e08(originpoint, max_radius, max_speed) {
  max_radius = getdvarfloat(@ "hash_eb0728328b9612a0", max_radius);

  var_ccf9a72ba0ac0132 = max_speed;

  var_ccf9a72ba0ac0132 = getdvarfloat(@ "hash_9ae12f01fd46d8a0", max_speed);

  foreach(player in level.players) {
    if(player::isreallyalive(player) && player.sessionstate == "playing") {
      var_955a679f57c867b3 = distance(originpoint, player.origin);
      var_a25c34876e5bb299 = vectorNormalize(player.origin - originpoint);
      sound_ent = spawn("script_model", originpoint);
      sound_ent setModel("tag_origin");
      player playsoundtoplayer("evt_rozar_shockwave", player, sound_ent);
      end_point = originpoint + var_a25c34876e5bb299 * max_radius;
      travel_time = max_radius / var_ccf9a72ba0ac0132;
      sound_ent moveTo(end_point, travel_time);
      sound_ent thread function_8304881221dcdec4(travel_time + 0.5);
    }
  }
}

function function_8304881221dcdec4(time) {
  self endon(#"death");
  wait time;
  self delete();
}

function function_8ceb8d68eef92e5c(var_937bb8893d6bb1a9, splash, sound) {
  level thread function_b8af5219aca805ba();
  level thread function_b29acce1fd6f8161();
  ob_story_mission_utils::function_94bd9141862a4ba6(level.players);

  if(isDefined(splash)) {
    function_d0432fb12eb868b(splash, sound);
  }

  function_e13000c77dbe515();
  wait 1.5;

  if(isDefined(var_937bb8893d6bb1a9)) {
    function_70467d6be224da52(var_937bb8893d6bb1a9);
  }
}

function function_dedbe8ae66600dd7(var_937bb8893d6bb1a9, splash, sound) {
  var_ad30c944bbd232d7 = 1;

  if(isDefined(splash)) {
    function_d0432fb12eb868b(splash, sound);
  }

  function_d7d93537a638e68f(undefined, 3, 1, var_ad30c944bbd232d7);
  wait var_ad30c944bbd232d7 + 0.5;

  if(isDefined(var_937bb8893d6bb1a9)) {
    function_70467d6be224da52(var_937bb8893d6bb1a9);
  }
}

function function_b8af5219aca805ba() {
  foreach(player in level.players) {
    if(player.inlaststand) {
      player ob::function_2b9dde49097a039e();
      player laststand::function_75e6bc3d39e1f2bb(player, "last_stand_revived");
    }
  }
}

function function_3fc7f1f10018b737(value) {
  if(level.players.size == 1) {
    return (value * 2.5);
  }

  if(level.players.size == 2) {
    return (value * 1.5);
  }

  if(level.players.size == 3) {
    return (value * 1);
  }

  if(level.players.size == 4) {
    return (value * 1);
  }

  return value;
}

function function_8e2d750d9b38b96a(var_dc6a4b4b351da087, encounter_name, var_fcb964ac6f23a112) {
  function_dedbe8ae66600dd7("nm_overlord_boss_start", "nm_boss_start");
  self.var_9be376218db54aba = "sat_ob_objectivemarker_boss";

  if(isDefined(var_fcb964ac6f23a112)) {
    var_fcb964ac6f23a112 = utility::getStruct(var_fcb964ac6f23a112, "targetname");
  }

  level utility::flag_clear("nightmare_encouter_done");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_1d6c1f3ae5d084d5");
  var_3cfb25919f56dcd1 = function_3fc7f1f10018b737(300);
  ob_story_mission_utils::function_52b66f28b690b7cd(var_3cfb25919f56dcd1);
  level thread function_87419a1eee31a836(var_3cfb25919f56dcd1);
  level.var_a51e7c76bc4bf6e3 = function_57047d22f1ff3ac1(var_dc6a4b4b351da087);
  level.var_a51e7c76bc4bf6e3 thread function_b103014f8ff76a0b();
  thread function_c0849cf1fb7dcd6a(encounter_name, "flag_vtol_boss_dead", 1, 3, 1);
  level.var_a51e7c76bc4bf6e3 waittill(#"death");
  level utility::flag_set("flag_vtol_boss_dead");

  foreach(player in level.players) {
    player ob_story_mission_utils::function_3b2d60bb28baec16();
  }

  level thread function_70467d6be224da52("nm_overlord_boss_dead");
  level notify(#"hash_64413f8853d99e37");
  level utility::flag_clear("nightmare_encouter_active");
  level utility::flag_set("nightmare_encouter_done");
  level notify(#"hash_aefc5c470125baf8");
  level notify(#"stop_circle");
  function_8ceb8d68eef92e5c();
}

function function_57047d22f1ff3ac1(var_dc6a4b4b351da087) {
  namespace_f2445a4de17ee25::function_316cb76449f3acf7("vtol", &function_d158eacdf2995e22);
  namespace_a3ded3dd139b27f7::chopper_init();
  function_b4e57201bf2904e3();
  var_e8fcf8ac16ac26a9 = utility::getStruct(var_dc6a4b4b351da087, "targetname");
  var_5a7e3e179363b41b = var_e8fcf8ac16ac26a9 namespace_be3150865da9d2f1::get_linked_struct();
  var_27e831c98e50e8f8 = spawnStruct();
  var_27e831c98e50e8f8.var_b2596b0f06a9e7a1 = [];
  var_27e831c98e50e8f8.bossname = "chopper";
  var_27e831c98e50e8f8.var_cb5c81589a3b29d2 = "veh_sat_mil_vtol_ob_gunship_capricorn";
  var_27e831c98e50e8f8.spawned = 0;
  var_27e831c98e50e8f8.activity = self;
  var_27e831c98e50e8f8.var_8c78435105a9f582 = 1;
  var_27e831c98e50e8f8.spawnloc = var_e8fcf8ac16ac26a9.origin;
  var_27e831c98e50e8f8.patrolpath = var_5a7e3e179363b41b;
  var_27e831c98e50e8f8 namespace_a3ded3dd139b27f7::chopper_spawn();
  waitframe();
  var_27e831c98e50e8f8.boss function_9bc266c82649deef();
  var_27e831c98e50e8f8.chopper setturningability(1);
  var_27e831c98e50e8f8.chopper setyawspeed(250, 100, 50, 0.1);
  var_27e831c98e50e8f8.chopper.spawndata = var_27e831c98e50e8f8;
  vehicle_occupancy::register_instance(var_27e831c98e50e8f8.chopper);
  var_27e831c98e50e8f8.chopper.damagecallback = &function_cf93665547ce031d;
  var_27e831c98e50e8f8.chopper.flaresreservecount = 0;
  var_27e831c98e50e8f8.chopper function_dd1f33638eed1c98(0);
  var_27e831c98e50e8f8.chopper.var_9bd743060e96497e = 1;
  var_27e831c98e50e8f8.boss.var_39ecac29b0a5f2b = 1;
  var_27e831c98e50e8f8.boss.var_eb1bfd65428b7b41 = 1;
  var_27e831c98e50e8f8.boss.var_359ce29c63efe084 = [0.7, 0.05, 0.02];
  var_27e831c98e50e8f8.boss.minheight = var_e8fcf8ac16ac26a9.origin[2];
  var_27e831c98e50e8f8.boss.var_19a36b17776e8e85 = 1;
  var_27e831c98e50e8f8.boss.var_28183f43f947bb56 = 0;
  var_27e831c98e50e8f8.boss.originalspeed = 100;
  var_27e831c98e50e8f8.boss.originalaccel = 50;
  var_27e831c98e50e8f8.boss vehicle_setspeed(var_27e831c98e50e8f8.boss.originalspeed, var_27e831c98e50e8f8.boss.originalaccel);
  var_27e831c98e50e8f8.chopper.missileweapon = makeweapon("sat_la_ztron_fireball_virgo");
  var_27e831c98e50e8f8.boss utility::callsharedfunc(#"gametype", #"hash_cbc683d4d23144e5", "veh_sat_mil_vtol_ob_gunship_capricorn");
  return var_27e831c98e50e8f8.boss;
}

function private function_d158eacdf2995e22(einflictor, victim, eattacker, idamage, smeansofdeath, objweapon, vpoint, vdir, shitloc, idflags, var_cdd29ad5d1362c2) {
  return idamage;
}

function private function_b4e57201bf2904e3() {
  var_5ac598bdbe7b1e66 = level.players.size > 0 ? level.players.size : 1;
  level.var_adaaa86b7b5a18b6 = 100000 * var_5ac598bdbe7b1e66;
  level.var_db391e86c6c1bbc2 = 250;
  level.var_c582f0f1f598788e = 2;
  level.var_da9d0112ff45d16b = 6;
  level.var_1c413c0f520b77a1 = 1000;
  level.var_ef819189ba3c6250 = 15000;
  level.var_1b807c86f79fc8d6 = 32;
  level.var_c15d0d0ad1e767fb = 18;
  level.var_3375c4f7793b4ccb = 8;
  level.var_be17f6f2696e1d1a = 2500;
  level.var_1be27c807e9e9d09 = 5.75;
  level.var_679b2cb4aec6cf81 = 0.7;
  level.var_9275920438b54a87 = 4;
  level.var_9298800438db6aa9 = 4;
  level.var_99790c03689d056 = 1.75;
  level.var_146d94309e2e75bb = 2;
  level.var_c915f7191eab3985 = 155;
  level.var_c915f4191eab32ec = 75;
  level.var_c915f5191eab351f = 10;
  level.var_e05429687d6711be = 1;
  level.var_9b32f3255542d1f7 = 12000;
  level.var_89ef72f6589587f0 = 0;
  level.var_99cc0ae0a9c90f54 = 1;
  level.var_a9f499aba9fe4113 = 0;
  level.var_59e1d7f72751378 = 1;
  level.var_6f9c69487979a715 = 1;
  level.var_ac384fdf4664f6cc = 1;
}

function function_9bc266c82649deef() {
  foreach(player in level.players) {
    player thread ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_advanced_guild_vtol", self);
    player ob_story_mission_utils::function_e231206f1628d4c6(1);
  }
}

function private function_cf93665547ce031d(inflictor, attacker, damage, dflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, attachtagname, partname, eventid) {
  if(namespace_7161222aac9ca916::function_bcc82514dd1dd6ff()) {
    if(level.var_9fe4187b1b7cd52e) {
      attacker damagefeedback::updatedamagefeedback("hitimmune", 0, 0);
    }

    return;
  }

  if(attacker == self) {
    return;
  }

  damage *= 20;
  [[level.vehicles.damagecallback]](inflictor, attacker, damage, dflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, attachtagname, partname, eventid);
}

function function_dd1f33638eed1c98(value) {
  namespace_cf9a4f547edbca10::function_495220db898177a0(value);

  foreach(player in level.players) {
    if(value) {
      player ob_story_mission_utils::function_c3ec2281422ef667();
      continue;
    }

    player ob_story_mission_utils::function_8461cd72518a3a5b();
  }
}

function function_b103014f8ff76a0b(var_22ef1bb6bef5ba13, var_22ef1cb6bef5bc46, var_83cc04b6ba0d775) {
  level endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"damage", amount, attacker, direction_vec, point, type, modelname, attachtagname, partname, dflags, objweapon);
    function_395ca69e4bd74f7b(amount, self.max_health);
  }
}

function function_395ca69e4bd74f7b(damage, max_health) {
  health_frac = self.health / self.maxhealth;

  foreach(player in level.players) {
    if(self.health > 0) {
      player ob_story_mission_utils::function_e231206f1628d4c6(1, health_frac * 100, 100);
      continue;
    }

    player ob_story_mission_utils::function_3b2d60bb28baec16();
  }
}

function function_31614cedc0634762() {
  structs = utility::getStructArray("teleport_struct", "targetname");

  foreach(teleport_point in structs) {
    teleport_point thread function_1487104cac424c2a();
  }
}

function function_1487104cac424c2a() {
  teleport_start = self;
  teleport_end = utility::getStruct(teleport_start.target, "targetname");
  trigger = spawn("trigger_radius", teleport_start.origin, 0, 64, 64);
  portal = spawn("script_model", teleport_start.origin + (0, 0, 40));
  portal.angles = teleport_start.angles;
  portal setModel("sat_destruction_sim_wc_portal_05");

  while(true) {
    trigger waittill(#"trigger", ent);

    if(isPlayer(ent)) {
      function_6dff218747458ed1(ent, teleport_end);
    }
  }
}

function function_6dff218747458ed1(player, var_b58eec5c045d9679) {
  playFX(level._effect["enemy_vfx"], player.origin);
  wait_time = 0.25;
  player hud_util::fade_out(wait_time, "white");
  player freezecontrols(1);
  coop::teleport_player(player, var_b58eec5c045d9679);
  playFX(level._effect["enemy_vfx"], var_b58eec5c045d9679.origin);
  wait wait_time;
  player hud_util::fade_in(wait_time, "white");
}

function function_cc4e7da9c9aa8cb1(var_c6afa4132e646279, var_6a02108301e17dc = 250, offset) {
  setdvarifuninitialized(@ "hash_b6f86ed8c140d85", var_6a02108301e17dc);
  owner = spawn("script_origin", var_c6afa4132e646279[0].origin);

  foreach(struct in var_c6afa4132e646279) {
    mine = namespace_b5d6686c7416637::function_9e645c16d9c070a7(struct.origin + offset, undefined, owner, undefined, struct.angles, 1);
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

function function_b83d12f9d8a34899(health, maxhealth, var_df5f7f02012c5c4d) {
  callback::add(#"on_ai_damaged", &function_3855d080b54c8a03);
  var_d084144714e08adc = spawnStruct();
  var_d084144714e08adc.health = health;
  var_d084144714e08adc.maxhealth = maxhealth;

  foreach(player in level.players) {
    player thread ob_story_mission_utils::function_16e0adef86e5d052(var_df5f7f02012c5c4d, var_d084144714e08adc);
  }

  level.var_d084144714e08adc = var_d084144714e08adc;
  self waittill(#"death");

  foreach(player in level.players) {
    player ob_story_mission_utils::function_5a707116af438c92();
  }
}

function function_255e21ed34b285e4(frac) {
  boss = self;
  boss endon(#"death");
  amount = int(boss.maxhealth * frac);
  var_973cb876d4968036 = int(boss.health + amount);
  boss.health = clamp(var_973cb876d4968036, 0, int(boss.maxhealth));
  boss function_68eb2f3b0a8d487b();
}

function private function_3855d080b54c8a03(params) {
  boss = self;
  boss function_68eb2f3b0a8d487b();
}

function function_7e4765db24e0ee73(state = "off", var_de1b40e960fbeba0, key = #targetname, var_6d5a5fa8bcc535ea) {
  level utility::flag_wait("scriptables_ready");

  if(!level.var_ad5a2bd25598da74) {
    scriptable::scriptable_addnotifycallback("force_field_death", &function_84cd530c034b3adb);
    level.var_ad5a2bd25598da74 = 1;
  }

  var_bc6fa27befd14d8f = getEntArray(var_de1b40e960fbeba0, key);

  foreach(FF in var_bc6fa27befd14d8f) {
    FF function_167016d5d5b8a44c();

    if(state == "off") {
      FF function_d2deadcab5418b58(1, var_6d5a5fa8bcc535ea);
      continue;
    }

    FF function_cbc719669d04d96();
  }
}

function function_167016d5d5b8a44c() {
  FF = self;
  FF hide(1);
  FF notsolid();

  if(FF.inited) {
    return;
  }

  FF.var_51d890fe4a0d83c9 = getscriptablearray(FF.target, #targetname);
  isdestroyed = 0;

  if(isDefined(FF.var_51d890fe4a0d83c9)) {
    foreach(scriptable in FF.var_51d890fe4a0d83c9) {
      if(scriptable.script_noteworthy == "power_supply") {
        FF.power_supply = scriptable;

        if(!isDefined(scriptable.FF)) {
          scriptable.FF = [];
        }

        isdestroyed = scriptable getscriptablepartstate("force_field_power_supply", 1) == "destroyed";
        scriptable.FF[scriptable.FF.size] = FF;
      }
    }
  }

  if(isDefined(FF.script_linkto)) {
    FF.var_7c4a63493e09272c = FF utility::function_e1bb0bf82dab729e();

    if(isDefined(FF.var_7c4a63493e09272c[0])) {
      FF.var_2e77759b696d866c = FF.var_7c4a63493e09272c[0];
    }
  }

  FF.targetents = getEntArray(FF.target, "targetname");

  if(isDefined(FF.targetents)) {
    foreach(ent in FF.targetents) {
      if(ent.script_noteworthy == "power_cable") {
        FF.power_cable = ent;

        if(!isDefined(FF.power_supply.power_cable)) {
          tokens = strtok(ent.model, "::");

          if(isDefined(tokens[1])) {
            ent.var_c2abe5517437b6d = tokens[1];
          }

          FF.power_supply.power_cable = ent;
        }
      }
    }
  }

  if(isdestroyed) {
    FF.inited = 1;
    FF function_d2deadcab5418b58();
    return;
  }

  FF.targetstructs = utility::getStructArray(FF.target, "targetname");

  if(isDefined(FF.targetstructs)) {
    foreach(struct in FF.targetstructs) {
      if(struct.script_noteworthy == "interact") {
        FF.interact_struct = struct;

        if(!isDefined(struct.FF)) {
          struct.FF = [];
        }

        struct.FF[struct.FF.size] = FF;

        if(!isDefined(struct.interact)) {
          struct.interact = interaction::register_interact(struct.origin, 32, &function_fb4826422bc54835, &"sat_ob_story_missions/interact_toggle", undefined, undefined, undefined, "HINT_BUTTON");
          struct.interact sethintdisplayrange(100);
        }

        if(!isDefined(struct.interact.FF)) {
          struct.interact.FF = [];
        }

        struct.interact.FF[struct.interact.FF.size] = FF;
        FF.interact = struct.interact;
      }
    }
  }

  FF.inited = 1;
}

function function_cbc719669d04d96() {
  FF = self;

  if(isDefined(FF.on)) {
    return;
  }

  if(isDefined(FF.var_51d890fe4a0d83c9)) {
    foreach(scriptable in FF.var_51d890fe4a0d83c9) {
      if(scriptable.script_noteworthy == "power_supply") {
        if(scriptable getscriptablepartstate("force_field_power_supply", 1) == "destroyed") {
          return;
        }
      }
    }
  }

  FF show();
  FF solid();

  if(isDefined(FF.power_supply.power_cable)) {
    FF.power_supply.power_cable function_4fdecaa2fa5ed383(1);
  }

  FF.var_2e77759b696d866c setscriptablepartstate("main", "startup");
  var_7e3993c4ec572b61 = getEnt(FF.script_parameters, #script_noteworthy);

  if(var_7e3993c4ec572b61) {
    FF.var_12aadf5d8bbfdafd = function_aafd9c2a00b86dba(var_7e3993c4ec572b61, "custom_default_on");
  } else {
    FF.var_12aadf5d8bbfdafd = function_aafd9c2a00b86dba(FF, "custom_default_on");
  }

  if(isDefined(FF.script_fxid)) {
    utility::exploder(FF.script_fxid);
  }

  if(!isDefined(FF.audio_loop)) {
    FF.audio_loop = snd::play("amb_force_field_lp", FF.origin);
    snd::play("amb_force_field_switch_on", FF.origin);
  }

  if(isDefined(FF.interact)) {
    snd::play("uin_force_field_switch_on", FF.interact.origin);
    FF.interact setHintString(&"sat_ob_story_missions/interact_toggle");
  }

  FF.on = 1;
}

function function_d2deadcab5418b58(var_51927a6c9c538486, var_6d5a5fa8bcc535ea = 0) {
  FF = self;

  if(isDefined(FF.power_supply.power_cable)) {
    FF.power_supply.power_cable function_4fdecaa2fa5ed383(0);
  }

  if(var_6d5a5fa8bcc535ea) {
    FF.power_supply setscriptablepartstate("force_field_power_supply", "off");
  }

  FF notsolid();
  FF hide(1);

  if(var_51927a6c9c538486) {
    FF.var_2e77759b696d866c setscriptablepartstate("main", "off");
  } else {
    FF.var_2e77759b696d866c setscriptablepartstate("main", "shut down");
  }

  if(isDefined(FF.var_12aadf5d8bbfdafd)) {
    destroynavobstacle(FF.var_12aadf5d8bbfdafd);
  }

  if(isDefined(FF.script_fxid)) {
    utility::stop_exploder(FF.script_fxid);
  }

  if(isDefined(FF.audio_loop)) {
    snd::stop(FF.audio_loop);
    FF.audio_loop = undefined;
    snd::play("amb_force_field_switch_off", FF.origin);
  }

  if(isDefined(FF.interact)) {
    snd::play("uin_force_field_switch_off", FF.interact.origin);
    FF.interact setHintString(&"sat_ob_story_missions/interact_toggle");
  }

  if(!var_51927a6c9c538486) {
    if(isDefined(FF.script_flag_set)) {
      level utility::flag_set(FF.script_flag_set);
    }
  }

  FF.on = undefined;
}

function function_90c440460dba0ba2(var_ab4b4c27b2c67244) {
  if(isDefined(var_ab4b4c27b2c67244)) {
    self function_78a8bbd6805e6296("custom_default_on", var_ab4b4c27b2c67244);
  }
}

function function_84cd530c034b3adb(instance, note, param, var_64ffacba090c91be) {
  if(isDefined(instance.entity.FF)) {
    foreach(FF in instance.entity.FF) {
      if(isDefined(FF.interact)) {
        FF.interact delete();
      }

      FF function_d2deadcab5418b58();
    }
  }
}

function function_4fdecaa2fa5ed383(var_e619071b03ea2479) {
  if(var_e619071b03ea2479) {
    variant = "on::";
    self setModel(variant + self.var_c2abe5517437b6d);
    return;
  }

  variant = "base::";
  self setModel(variant + self.var_c2abe5517437b6d);
}

function function_fb4826422bc54835(player) {
  self endon(#"death");

  if(isDefined(self.FF)) {
    foreach(FF in self.FF) {
      if(FF.on) {
        FF function_d2deadcab5418b58();
        continue;
      }

      FF function_cbc719669d04d96();
    }
  }
}

function function_db7cf7071d24ebf0(var_91ecc1f4281e4c4a = 60, var_b6d7528c4d6c5d44 = 90, var_edfa0262c7463172 = 120, var_1a82891cde6bb86 = 150) {
  count = 100;

  if(level.players.size == 1) {
    count = var_91ecc1f4281e4c4a;
  }

  if(level.players.size == 2) {
    count = var_b6d7528c4d6c5d44;
  }

  if(level.players.size == 3) {
    count = var_edfa0262c7463172;
  }

  if(level.players.size == 4) {
    count = var_1a82891cde6bb86;
  }

  return count;
}

function function_fa12be8cccf8e03() {
  self notify(#"hash_a6cb5393bc0809f2");
  self endon(#"hash_a6cb5393bc0809f2");
  level endon(#"game_ended");
  level.var_49940117feb022ef = 1;

  while(true) {
    if(level.players.size > 0) {
      if(!isDefined(var_eafa9ffebca51ce3)) {
        var_eafa9ffebca51ce3 = level.players[0].guid;
      }

      if(level.players.size > 1 || level.players[0].guid != var_eafa9ffebca51ce3) {
        level.var_49940117feb022ef = undefined;
        return;
      }
    }

    wait 1;
  }
}

function function_5d8b6d15b5f5cda9() {
  thread function_e3e378a5bfd0e84c();
  result = utility::waittill_any_return("death", "soul_vfx_abort");

  if(result == "soul_vfx_abort") {
    return;
  }

  var_46063ece3767f60b = self.origin + (0, 0, 32);
  endpos = level.endpos;

  if(!isDefined(endpos)) {
    endpos = var_46063ece3767f60b + (0, 0, 200);
    level.endpos = endpos;
  }

  function_72282522248ae734(var_46063ece3767f60b, endpos);
}

function private function_e3e378a5bfd0e84c() {
  self endon(#"death");
  self endon(#"soul_vfx_abort");

  if(level utility::flag("nightmare_encouter_done") || !level utility::flag("nightmare_encouter_active")) {
    self notify(#"soul_vfx_abort");
    return;
  }

  level waittill(#"hash_f8318a5d48451de5");
  self notify(#"soul_vfx_abort");
}

function function_72282522248ae734(startpos, endpos) {
  var_dfe4d93886d943ee = function_fdee9f19da89757d(startpos, endpos);
  function_2bcff8b80bc30d8(startpos, endpos, var_dfe4d93886d943ee.var_fa89de9e91018c8e, var_dfe4d93886d943ee.var_76159ce1b836c436, var_dfe4d93886d943ee.var_a7ad03a41b5c6eec, var_dfe4d93886d943ee.var_f93a6e65a08021db);
}

function private function_fdee9f19da89757d(startpos, endpos) {
  var_a7ad03a41b5c6eec = randomintrange(50, 151);
  var_be45aa444243dd60 = randomintrange(-50, 51);
  var_724163bd4b3d2439 = randomintrange(30, 91);
  var_473a4a2e7060cbdd = vectortoangles(endpos - startpos);
  var_c7f1904230e9da61 = int(var_473a4a2e7060cbdd[1] - var_724163bd4b3d2439);
  var_fa89de9e91018c8e = endpos + (var_a7ad03a41b5c6eec * cos(var_c7f1904230e9da61), var_a7ad03a41b5c6eec * sin(var_c7f1904230e9da61), 0) + (0, 0, var_be45aa444243dd60);
  var_16b36c997f81e1e = var_c7f1904230e9da61 + 90;
  var_76159ce1b836c436 = var_fa89de9e91018c8e + anglesToForward((0, var_16b36c997f81e1e, 0)) * -0.5 * distance(startpos, endpos) + (0, 0, var_be45aa444243dd60);
  var_f93a6e65a08021db = var_fa89de9e91018c8e[2] - endpos[2];
  return {
    #var_f93a6e65a08021db: var_f93a6e65a08021db, #var_a7ad03a41b5c6eec: var_a7ad03a41b5c6eec, #var_76159ce1b836c436: var_76159ce1b836c436, #var_fa89de9e91018c8e: var_fa89de9e91018c8e
  };
}

function private function_2bcff8b80bc30d8(startpos, endpos, var_afe5725c4f71c353, var_c0928efeefd64222, radius, var_f93a6e65a08021db) {
  var_b304159877816eb9 = distancesquared(startpos, var_afe5725c4f71c353);
  var_58c89811f3b06a50 = mapfloat(0, 360000, 0.35, 0.65, var_b304159877816eb9);
  var_324fd5ce37eb5bfa = max(1, 3.14159 * radius / 500);
  level.var_ff4fb4d0bfef4af9 = var_324fd5ce37eb5bfa;

  if(!isDefined(self.var_8b45b0401d2cc8a3)) {
    self.var_8b45b0401d2cc8a3 = 0;
  }

  if(self.var_8b45b0401d2cc8a3 >= 15 || distance2d(startpos, endpos) >= 2000) {
    wait var_58c89811f3b06a50 + 2 + 0.2;
    return;
  }

  self.var_8b45b0401d2cc8a3++;
  mover = utility::spawn_model("tag_origin", startpos, (0, 0, 0));
  var_40b6ca8a4b46d231 = 0;

  if(getdvarint(@ "hash_b1ab1359416a2026", 0)) {
    var_40b6ca8a4b46d231 = 1;
    thread function_4e1052cf54a5a800(startpos, endpos, var_afe5725c4f71c353, var_c0928efeefd64222, radius, var_f93a6e65a08021db, mover, var_324fd5ce37eb5bfa);
  }

  scriptable = spawnscriptable(%"sat_ob_red_flood_cradle_collect_fx", startpos);
  scriptable utility::scriptable_setparententity(mover);
  mover utility::function_8001268940441423(startpos, var_afe5725c4f71c353, var_c0928efeefd64222, var_58c89811f3b06a50, var_40b6ca8a4b46d231, 1);
  mover utility::follow_spiral(radius, 0, (0, 0, 1), var_f93a6e65a08021db * -1, var_324fd5ce37eb5bfa, endpos, 1, 0);

  if(var_40b6ca8a4b46d231) {
    mover.var_e2fd305459d7c640 = 1;
  }

  scriptable setscriptablepartstate(#"body", #"impact");
  wait 0.2;
  scriptable freescriptable();
  mover delete();
  self.var_8b45b0401d2cc8a3--;
}

function private function_4e1052cf54a5a800(startpos, endpos, var_afe5725c4f71c353, var_c0928efeefd64222, radius, var_f93a6e65a08021db, mover, var_324fd5ce37eb5bfa) {
  level endon(#"game_ended");
  mover endon(#"death");
  sphere(startpos, 5, (0, 1, 0), 0, int(10 / level.framedurationseconds));
  sphere(endpos, 5, (0, 1, 0), 0, int(10 / level.framedurationseconds));
  sphere(var_afe5725c4f71c353, 5, (1, 0, 0), 0, int(10 / level.framedurationseconds));
  sphere(var_c0928efeefd64222, 5, (0, 0, 1), 0, int(10 / level.framedurationseconds));
  line(var_afe5725c4f71c353, var_c0928efeefd64222, (1, 1, 1), 1, 0, int(10 / level.framedurationseconds));
  mover waittill(#"hash_63c37028d5d0eecc");

  for(oldpos = mover.origin; !mover.var_e2fd305459d7c640; oldpos = mover.origin) {
    waitframe();
    mover thread utility::draw_line_for_time(mover.origin, oldpos, 1, 1, 1, var_324fd5ce37eb5bfa * 10);
  }
}

function function_5dd43e7cb0682d57(var_dc6a4b4b351da087, location, offset = (0, 0, 48)) {
  level.var_929f04ae09bbe43a = ob_story_mission_utils::function_d1036f8fc4599286(location);
  utility::add_fx("teleport_point", "vfx_sat_wc_gameplay_nightmare_gateway_loop");
  wait 1;
  button = utility::getStructArray(var_dc6a4b4b351da087, "targetname")[0];
  playFX(level._effect["teleport_point"], button.origin);
  interact = interaction::register_interact(button.origin + offset, 80, &function_bfd2a4299dc2b2fc, &"sat_ob_story_missions/interact_activate");
  interact setCursorHint("HINT_BUTTON");
  interact setuseholdduration(0);
}

function function_bfd2a4299dc2b2fc(player) {
  player val::set("nightmare_teleport", "allow_movement", 0);
  player val::set("nightmare_teleport", "allow_teleport", 0);
  player val::set("nightmare_teleport", "allow_gadgets", 0);
  player utility::delaythread(2, &val::reset_all, "nightmare_teleport");
  player ob::function_2b9dde49097a039e();
  structs = level.var_929f04ae09bbe43a;
  squad = [player];
  level coop::teleport_player(player, structs[0]);
  player lerpfovbypreset("default_200ms");
  player clearpredictedstreampos();
  pbgpostfxbundlestart(player, %"sat_ob_cradle_portal_out");
  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", 1.5, undefined, [player], undefined, undefined, 1);
}

function function_3b33d641fd3a8730(ent, number = 1, max = 3) {
  if(!isDefined(ent.var_2db42cf2b39085c1)) {
    ent.var_2db42cf2b39085c1 = 0;
  }

  var_8b0c4e78c85d9963 = randomfloat(360);

  for(i = 0; i < number; i++) {
    if(ent.var_2db42cf2b39085c1 >= max) {
      break;
    }

    var_374b2994374fef27 = randomintrange(350, 700);
    var_a3031508254beebf = randomintrange(75, 150);
    var_776adb24dadcf602 = vectorNormalize(anglesToForward((0, function_63a2ef74ebcc6413(var_8b0c4e78c85d9963 + 120 * i), 0)));
    shockstick = magicgrenademanual("shock_stick_mp", ent.origin + var_776adb24dadcf602 * 30 + (0, 0, 128), var_776adb24dadcf602 * var_374b2994374fef27 + (0, 0, var_a3031508254beebf));
    shockstick setscriptablepartstate("electric", "active", 0);
    shockstick setscriptablepartstate("detonate", "detonate", 0);
    ent.var_2db42cf2b39085c1++;
    shockstick thread function_394f12a68648f1f5(ent);
  }
}

function private function_394f12a68648f1f5(ent) {
  self endon(#"death");
  var_5f1fe77dfc376ae4 = [];
  var_99734d34b9b3181c = 0;
  lifespan = level.var_234e5722481abc4c ?? 50;

  while(var_99734d34b9b3181c <= lifespan) {
    var_fc34ba2af1bf33a4 = getplayersinradius(self.origin, 128);

    foreach(player in var_fc34ba2af1bf33a4) {
      if(arraycontains(var_5f1fe77dfc376ae4, player) || player isvehicleactive()) {
        continue;
      }

      thread function_d90ec76e938c0430(player);
      var_5f1fe77dfc376ae4[var_5f1fe77dfc376ae4.size] = player;
    }

    wait 0.1;
    var_99734d34b9b3181c++;
  }

  if(ent) {
    if(ent.var_2db42cf2b39085c1) {
      ent.var_2db42cf2b39085c1--;
    }
  }

  shock_stick::shockstick_destroy();
}

function function_d90ec76e938c0430(victim) {
  if(isPlayer(victim)) {
    gestureref = "vm_ges_shockstick_react";
    curweapon = victim getcurrentweapon();

    if(weapon::isfistweapon(curweapon)) {
      gestureref = "vm_ges_shockstick_react_fists";
    }
  }

  function_587b716c0017a582(victim, gestureref);
  function_31824bd75805628(victim, gestureref);
}

function private function_587b716c0017a582(victim, gestureref) {
  if(!player::isreallyalive(victim)) {
    return;
  }

  victim endon(#"death_or_disconnect");
  victim utility::ent_flag_set("flag_fail_shock_challenge");
  victim shock_stick::function_904e61c3aefb61c2(1);

  if(victim.revivingteammate) {
    victim.var_45ab03788f1a0a4d = 1;
  }

  victim setscriptablepartstate("shockStickVfx", "vfx_start", 0);
  victim setscriptablepartstate("harvesterOrbSfx", "sfx_start", 0);
  currentweapon = victim getcurrentweapon();

  if(gestureref && currentweapon && !isnullweapon(currentweapon)) {
    while(!victim isgestureplaying(gestureref)) {
      victim forceplaygestureviewmodel(gestureref);
      waitframe();
    }
  }

  victim startforcedfire();
  victim shock_stick::function_ef03efbecb279b8a(1);
  victim setmovespeedscale(0.8);
  victim setempjammed(1);
  wait 4;
}

function private function_31824bd75805628(victim, gestureref) {
  if(!victim) {
    return;
  }

  victim shock_stick::function_904e61c3aefb61c2(0);
  victim stopgestureviewmodel(gestureref);
  victim stopforcedfire();
  victim setscriptablepartstate("shockStickVfx", "off", 0);
  victim setscriptablepartstate("harvesterOrbSfx", "sfx_done", 0);
  victim shock_stick::function_ef03efbecb279b8a(0);
  victim setmovespeedscale(1);
  victim setempjammed(0);
}