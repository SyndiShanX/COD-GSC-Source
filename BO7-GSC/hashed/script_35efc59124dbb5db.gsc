/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_35efc59124dbb5db.gsc
**********************************************/

#using script_1c64a2d2dbfae714;
#using scripts\mp\zm\systems\time_travel.gsc;
#using script_61b40095fd0502f0;
#using scripts\mp\common\equipment\smart_seeker.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\objidpoolmanager;

#namespace namespace_a7211835085600d5;

function private autoexec __init__system__() {
  system::register(#"hash_fba963fcf056176a", undefined, &function_d2a0d54ef47ef9bb, undefined);
}

function function_a68f63eef3fbdba7(quest_ref, target, name, z_offset = 0, var_60539d3c92d58fe7 = 1, var_e140e58a2b70a3dd) {
  var_d33aaea2cec8f3ec = undefined;

  if(isent(target)) {
    var_d33aaea2cec8f3ec = &zm_quest::function_dc297429579c6e7f;
  } else if(isvector(target)) {
    var_d33aaea2cec8f3ec = &zm_quest::function_b98d4144845ffc13;
  }

  if(!isDefined(var_d33aaea2cec8f3ec)) {
    return;
  }

  var_d8497b7c9dc3d4a3 = [[var_d33aaea2cec8f3ec]](name, 1, "ui_icon_zm_objective", "icon_small_medium", "current", target, z_offset);
  thread function_72c6aaca6d2e931f(var_d8497b7c9dc3d4a3, target, z_offset, quest_ref, var_60539d3c92d58fe7, var_e140e58a2b70a3dd);

  if(isDefined(quest_ref)) {
    if(!isDefined(level.var_33141fc833673a63)) {
      level.var_33141fc833673a63 = [];
    }

    if(!isDefined(level.var_33141fc833673a63[quest_ref])) {
      level.var_33141fc833673a63[quest_ref] = [];
    }

    level.var_33141fc833673a63[quest_ref][level.var_33141fc833673a63[quest_ref].size] = var_d8497b7c9dc3d4a3;
  }

  return var_d8497b7c9dc3d4a3;
}

function private function_72c6aaca6d2e931f(var_d8497b7c9dc3d4a3, target, z_offset, quest_ref, var_60539d3c92d58fe7, var_e140e58a2b70a3dd) {
  level endon("end_mark_on_distance_" + var_d8497b7c9dc3d4a3);

  while(!objidpoolmanager::function_fb05d646a96ed99e(var_d8497b7c9dc3d4a3)) {
    target_origin = isvector(target) ? target : target.origin;

    if(!isDefined(target_origin)) {
      return;
    }

    if(level utility::flag("exfil_active")) {
      objidpoolmanager::objective_playermask_hidefromall(var_d8497b7c9dc3d4a3);
      level utility::flag_waitopen("exfil_active");
      objidpoolmanager::objective_playermask_showtoall(var_d8497b7c9dc3d4a3);
    }

    if(level utility::flag("timetravel_ongoing")) {
      objidpoolmanager::objective_playermask_hidefromall(var_d8497b7c9dc3d4a3);
      level utility::flag_waitopen("timetravel_ongoing");
      objidpoolmanager::objective_playermask_showtoall(var_d8497b7c9dc3d4a3);
    }

    foreach(player in level.players) {
      if(!isDefined(player) || player.sessionstate != "playing") {
        continue;
      }

      if(distancesquared(player.origin, target_origin) > squared(5000)) {
        if(var_60539d3c92d58fe7) {
          var_c8af9a6c7b850671 = namespace_24edb5d87524aa7f::function_cb7ba3042359d924(player.origin);
          var_f1cf00aeb3bc3ac3 = namespace_45988aed0166403c::function_7b4162b8c772a518().name;
          objidpoolmanager::update_objective_position(var_d8497b7c9dc3d4a3, var_c8af9a6c7b850671.origin + (0, 0, 110 - z_offset));

          if(isDefined(var_e140e58a2b70a3dd)) {
            var_b8acd07eb7e38c4e = var_f1cf00aeb3bc3ac3 == "past" ? var_e140e58a2b70a3dd.var_b8acd07eb7e38c4e.past : var_e140e58a2b70a3dd.var_b8acd07eb7e38c4e.future;
            thread zm_quest::update_guidance(undefined, quest_ref, var_b8acd07eb7e38c4e, 1);
          }
        } else {
          objidpoolmanager::objective_playermask_hidefrom(var_d8497b7c9dc3d4a3, player);
        }

        continue;
      }

      if(var_60539d3c92d58fe7) {
        objidpoolmanager::update_objective_position(var_d8497b7c9dc3d4a3, target_origin);

        if(isDefined(var_e140e58a2b70a3dd)) {
          thread zm_quest::update_guidance(undefined, quest_ref, var_e140e58a2b70a3dd.var_7be076c9078045aa, 1);
        }

        continue;
      }

      objidpoolmanager::objective_playermask_addshowplayer(var_d8497b7c9dc3d4a3, player);
    }

    wait 1;
  }
}

function function_db4d51a2aeb2492a(quest_ref) {
  foreach(var_d8497b7c9dc3d4a3 in level.var_33141fc833673a63[quest_ref]) {
    if(!isDefined(var_d8497b7c9dc3d4a3)) {
      continue;
    }

    level notify("end_mark_on_distance_" + var_d8497b7c9dc3d4a3);
    zm_quest::function_935902a323ff8f4a(var_d8497b7c9dc3d4a3);
  }
}

function function_45750fc2b2afc77b(var_31f936ed7dcceb79, var_6d6f630ef5ad0570 = []) {
  level endon(#"game_ended");
  level endon(#"open_sesame");
  var_3a3e5a4b731e9905 = [];
  var_cd7a11b100c02a5d = [];

  foreach(path in var_31f936ed7dcceb79) {
    doors = function_ee02c937eb2e96e1(path[0]);

    if(!isDefined(doors)) {
      assertmsg("<dev string:x24>" + path[0] + "<dev string:x4d>");
      continue;
    }

    foreach(door in doors) {
      door.path = path;
      var_d8497b7c9dc3d4a3 = function_a68f63eef3fbdba7(door.origin, "door_objective_mark");
      var_3a3e5a4b731e9905 = arraycombineunique(var_3a3e5a4b731e9905, [door]);
      var_6d6f630ef5ad0570[var_6d6f630ef5ad0570.size] = var_d8497b7c9dc3d4a3;
    }
  }

  while(var_cd7a11b100c02a5d.size <= 0) {
    level waittill(#"door_opened", opened_door);

    foreach(door in var_3a3e5a4b731e9905) {
      if(opened_door.script_flag_set == door.script_flag_set) {
        door.path[0] = undefined;

        if(isint(0)) {
          function_cdc669dbc8ea2101(door.path);
        }

        function_db4d51a2aeb2492a(var_6d6f630ef5ad0570);

        if(door.path.size <= 0) {
          return;
        }

        var_cd7a11b100c02a5d = arraycombineunique(var_cd7a11b100c02a5d, [door.path]);
      }
    }
  }

  function_45750fc2b2afc77b(var_cd7a11b100c02a5d);
}

function private function_ee02c937eb2e96e1(script_flag_set) {
  doors = [];

  foreach(door in level.a_s_doorbuys) {
    if(door.script_flag_set == script_flag_set) {
      doors[doors.size] = door;
    }
  }

  return doors;
}

function function_7a9d3f3b4a49e7b8(origin, radius, force) {
  nearby_players = getplayersinradius(origin, radius);

  foreach(player in nearby_players) {
    knockback = vectorNormalize(player.origin - origin);
    player knockback(knockback, force);
  }
}

function function_1997be7d3c81b025(rounds) {
  for(i = 0; i < rounds; i++) {
    level waittill(#"on_round_end");
    wait 1;
  }
}

function function_47c84fef8317b8f1(a, b) {
  var_552d1b115e9abeb5 = a.origin[0] + a.origin[1] + a.origin[2];
  var_9c9f040ba7c62558 = b.origin[0] + b.origin[1] + b.origin[2];
  return var_552d1b115e9abeb5 > var_9c9f040ba7c62558;
}

function function_e524e3a82390272(origin, radius) {
  level endon(#"game_ended");
  var_5da372bdcdfd7eb7 = function_15c22b3b8fb5cfa8(origin, radius);

  foreach(equipment in var_5da372bdcdfd7eb7) {
    if(equipment.equipmentref == "equip_mini_sentry") {
      equipment childthread utility::callsharedfunc(#"mini_sentry", #"destroy");
      continue;
    }

    if(equipment.streakname == "dawg") {
      equipment.owner notify(#"killstreak_cancel");
      equipment childthread dawg::function_f98e1e6151761c09();
      continue;
    }

    if(equipment.streakname == "remote_turret") {
      equipment.owner notify(#"killstreak_cancel");
      equipment notify(#"kill_turret", 1, 1, 0, 1);
      continue;
    }

    if(equipment.streakname == "rcxd") {
      equipment.owner notify(#"killstreak_cancel");
      equipment childthread utility::callsharedfunc(#"killstreak_rcxd", #"explode");
      continue;
    }

    if(equipment.equipmentref == "equip_smart_seeker") {
      equipment childthread smart_seeker::function_16e1c3f278107106();
    }
  }
}

function private function_15c22b3b8fb5cfa8(origin, radius) {
  var_574b1eded9a40341 = level.activekillstreaks;
  var_574b1eded9a40341 = arraycombineunique(var_574b1eded9a40341, weapon::function_3aafcaf7ff6dea9e());

  if(!var_574b1eded9a40341 || var_574b1eded9a40341.size < 1) {
    return;
  }

  var_574b1eded9a40341 = sortbydistancecullbyradius(var_574b1eded9a40341, origin, radius);
  var_5da372bdcdfd7eb7 = [];

  foreach(equipment in var_574b1eded9a40341) {
    if(equipment.equipmentref == "equip_mini_sentry") {
      var_5da372bdcdfd7eb7[var_5da372bdcdfd7eb7.size] = equipment;
      continue;
    }

    if(equipment.streakname == "dawg") {
      var_5da372bdcdfd7eb7[var_5da372bdcdfd7eb7.size] = equipment;
      continue;
    }

    if(equipment.streakname == "remote_turret") {
      var_5da372bdcdfd7eb7[var_5da372bdcdfd7eb7.size] = equipment;
      continue;
    }

    if(equipment.streakname == "rcxd") {
      var_5da372bdcdfd7eb7[var_5da372bdcdfd7eb7.size] = equipment;
      continue;
    }

    if(equipment.equipmentref == "equip_smart_seeker") {
      var_5da372bdcdfd7eb7[var_5da372bdcdfd7eb7.size] = equipment;
    }
  }

  return var_5da372bdcdfd7eb7;
}

function function_d5a2c6e5a0e2040e(item, var_95b3a4fa478b8c5c, var_9051746d08982397) {
  level endon(#"game_ended");

  while(isDefined(item)) {
    frequency = 0.7;

    foreach(player in level.players) {
      var_fc87d1de1dc1a06b = distancesquared(player.origin, item.origin);

      if(var_fc87d1de1dc1a06b < squared(80)) {
        player playRumbleOnEntity(var_9051746d08982397);
        player.var_2a010bf55f972ee3 = var_9051746d08982397;
        frequency = 0.35;
        continue;
      }

      if(var_fc87d1de1dc1a06b < squared(220)) {
        player playRumbleOnEntity(var_95b3a4fa478b8c5c);
        player.var_2a010bf55f972ee3 = var_95b3a4fa478b8c5c;
        continue;
      }

      if(var_fc87d1de1dc1a06b >= squared(80) && player.var_2a010bf55f972ee3) {
        player stoprumble(player.var_2a010bf55f972ee3);
        player.var_2a010bf55f972ee3 = undefined;
      }
    }

    wait frequency;
  }
}

function function_d2a0d54ef47ef9bb() {
  if(!zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  setdvarifuninitialized(@ "hash_614c73605c999a65", "directed_mode_timetravel");
  setdvarifuninitialized(@ "hash_2185a348d3e2a74b", 0);
  setdvarifuninitialized(@ "hash_cae386dc274b4c2e", "papq_truck_keys_picked_up");
  setdvarifuninitialized(@ "hash_aa5de2f19d89c8a2", "directed_mode_deactivate_timewarps");
  setdvarifuninitialized(@ "hash_a76bba0bd306ca6", 0);
  setdvarifuninitialized(@ "hash_2cd8051593e6964a", 15);
  setdvarifuninitialized(@ "hash_d37b2335f30a90f", 75);
  setdvarifuninitialized(@ "hash_5964fab32d307bc3", 3);
  setdvarifuninitialized(@ "hash_876eeec0635806b8", 0.003);
  setdvarifuninitialized(@ "hash_931d69cae570f208", 0.5);
}

function function_670daf9bf33064ab(quest_ref, var_ad7131e218e43ddf, var_12bebcba26ae4bdc) {
  thread function_9c1a5158b8a94595(var_ad7131e218e43ddf);

  foreach(var_ae03dc8c616040c7 in var_12bebcba26ae4bdc) {
    var_f1fda4194b5323db = zm_quest::function_878e500f7d327f32(quest_ref, var_ae03dc8c616040c7.var_fe0e62bba060478e);

    if(var_f1fda4194b5323db.completed) {
      continue;
    }

    var_f1fda4194b5323db childthread[[var_ae03dc8c616040c7.execute]]();
    var_f1fda4194b5323db waittill(#"hash_2c4eefaf7e2b24b6");
    function_db4d51a2aeb2492a(var_ad7131e218e43ddf);
    wait 1;
  }
}

function private function_9c1a5158b8a94595(var_ad7131e218e43ddf) {
  level utility::waittill_any("start_boss_fight");
  function_db4d51a2aeb2492a(var_ad7131e218e43ddf);
}