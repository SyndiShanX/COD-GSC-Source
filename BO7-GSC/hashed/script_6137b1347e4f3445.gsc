/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6137b1347e4f3445.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using script_27f04264fa1bb0cd;
#using script_2b3f8b011222f912;
#using script_318bf1750f5608d0;
#using script_31ee2a173f3499b7;
#using script_380ce71bf263d28b;
#using script_407972ed40797fe5;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_5151aa1c43d055dc;
#using script_54a05cbb2455bc6f;
#using script_678806a161fee2b3;
#using script_7390fc30ef0c4bdc;
#using script_764cab28b23ab290;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\objidpoolmanager;

#namespace namespace_296243f309bcb5e7;

function init() {
  level.ztron.var_5d04905c74592c73 = [];
  level.ztron.var_add97c5e82e892bf = [];
  level.ztron.var_5a4f8972e996f97c = getdvarint(@ "hash_4700b25cb53e7303");
  var_a8d8980c65b4b0de = utility::getStructArray("bonus", "targetname");

  foreach(room in var_a8d8980c65b4b0de) {
    room.name = room.script_noteworthy;
    room.type = room.script_label ?? room.name;
    room.var_fa9a51dd119c1a34 = 0;
    room.var_4531c71eb9d51f6c = 999;
    room.var_feda109afe10f2ca = 0;
    room.var_493abb21b24e0a1a = 0;
    room.cooldownms = 1800000;

    if(isDefined(room.script_parameters)) {
      args = strtok(room.script_parameters, ";");
      room.Freecam = int(args[0]);

      if(args.size > 1) {
        room.var_feda109afe10f2ca = int(args[1]);
      }

      if(args.size > 2) {
        room.var_f590dfe3023ae34 = int(args[2]);
      }

      if(args.size > 3) {
        room.var_5288565f3dded6f5 = int(args[3]);
      }

      if(args.size > 4) {
        room.timeout = int(args[4]);
      }

      if(args.size > 5) {
        room.lightstate = int(args[5]);
      }

      if(args.size > 6) {
        room.var_4531c71eb9d51f6c = int(args[6]);
      }

      if(args.size > 7) {
        room.var_fa9a51dd119c1a34 = int(args[7]);
      }

      if(args.size > 8) {
        room.var_acecf1de8ec2250a = int(args[8]);
      }

      if(args.size > 9) {
        room.cooldownms = int(args[9] * 1000);
      }
    }

    room.var_b67846cbb36ed549 = utility::getStructArray("bonus_" + room.name + "_player_spawnpoint", "targetname");
    room.var_20eee2a5921c6537 = utility::getStructArray("bonus_" + room.name + "_hazard", "targetname");
    room.var_8260f0f996dc9927 = utility::getStructArray("bonus_" + room.name + "_pickup", "targetname");
    room.var_c729714f49d5788e = utility::getStructArray("bonus_" + room.name + "_enemy_spawn", "targetname");
    room.var_5290e343e7cabade = utility::getStruct("bonus_" + room.name + "_room_center");
    room.exit = namespace_52aba2f352ef9408::function_95ca81ff822c3de4("bonus_" + room.name + "_exit", #targetname);
    room.abort = namespace_52aba2f352ef9408::function_95ca81ff822c3de4("bonus_" + room.name + "_abort", #targetname);
    room.checkpoints = namespace_52aba2f352ef9408::function_2d9de5c7b97db39("bonus_" + room.name + "_checkpoint", #targetname);
    room.var_44fb97b127082ecb = namespace_52aba2f352ef9408::function_2d9de5c7b97db39("bonus_" + room.name + "_deadzone", #targetname);
    room.var_fa8d8a6bab814752 = namespace_52aba2f352ef9408::function_2d9de5c7b97db39("bonus_" + room.name + "_camera_tweak", #targetname);
    room.var_a06cdf24074af04f = namespace_52aba2f352ef9408::function_2d9de5c7b97db39(room.name + "_enemy_trigger", #targetname);
    room.var_c2e91bb8ce2d6df0 = 0;
    room.var_a3c70bcae0c8c86d = 0;
    var_190e5fd247eb323e = getEnt("bonus_" + room.name + "_heli_height_lock", #targetname);

    if(var_190e5fd247eb323e && var_190e5fd247eb323e.classname == "script_brushmodel") {
      var_190e5fd247eb323e notsolid();
      room.var_bd9df22b9216b2af = var_190e5fd247eb323e;
    }

    room.var_a6fb8def3d6b72e9 = 0;

    if(room.name == "plunder" || room.name == "shadow_vault" || room.name == "fate" || room.name == "rail_shooter" || room.name == "racing2" || room.name == "nuke_vault" || room.name == "fall_100") {
      room.var_c1f9cc99cbb13d41 = 1;
    }

    if(room.name == "fate" || room.name == "eggxit" || room.name == "shadow_vault" || room.name == "nuke_vault") {
      room.var_c2e91bb8ce2d6df0 = 1;
      room.var_4eaf327a7cf50e64 = 1;
    }

    if(room.name == "racing" || room.name == "racing2" || room.name == "side_scroller1" || room.name == "side_scroller2" || room.name == "side_scroller3" || room.name == "eggxit" || room.name == "shadow_vault" || room.name == "nuke_vault" || room.name == "fate" || room.name == "fall_100") {
      room.var_a6fb8def3d6b72e9 = 1;
    }

    level.ztron.var_5d04905c74592c73[room.name] = room;
  }

  utility::flag_set("ztron_bonus_room_initialized", 1);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_travel_warning", "evt_ztron_travel_warning");
  level.ztron.var_a583cea4fa0bd2f9 = ["plunder", "shadow_vault", "nuke_vault"];
  level.ztron.var_10a012e15e4f420e = ["duck_farm", "boom_room", "treasure", "power_room", "hangar", "armory"];
  level.ztron.var_3fc307370ce6c061 = level.ztron.var_10a012e15e4f420e;
  level.ztron.var_bc4e90116753fae1 = ["fall_100", "racing2", "racing", "side_scroller1", "side_scroller2", "side_scroller3", "rail_shooter"];
  level.ztron.var_fd9556652429d73 = ["shadow_vault", "fate", "eggxit", "nuke_vault"];

  level thread function_ac7ee3673d6e340d();
  level thread function_27f2ca27d747d0ea();
}

function main() {
  self notify(#"hash_7ecb55d2bc03de8e");
  self endon(#"hash_7ecb55d2bc03de8e");
  level.ztron.var_8a9067aa4cd65369 = undefined;
  level.ztron.var_86ab4cc5041791bb = undefined;
  level.ztron.var_cd883d69dafbcaba = 1;

  foreach(room in level.ztron.var_5d04905c74592c73) {
    room.var_29c5b23bc801d004 = 0;
    room.var_493abb21b24e0a1a = 0;
  }

  level.ztron.var_b669c00c4c0cdf55 = 20;

  if(level.ztron.var_95d8c7a469393957) {
    level.ztron.var_b669c00c4c0cdf55 = 4;
  }
}

function function_3397393d2126b3fb(name) {
  foreach(room in level.ztron.var_5d04905c74592c73) {
    if(room.name == name) {
      return room;
    }
  }
}

function function_411cd9152bb19dd9(roundnumber = level.ztron.roundnumber) {
  var_5ca9f1c46652dd5a = [];

  foreach(room in level.ztron.var_5d04905c74592c73) {
    if(room.var_4531c71eb9d51f6c != 999 && room.var_4531c71eb9d51f6c <= 0) {
      continue;
    }

    if(room.var_493abb21b24e0a1a > gettime()) {
      continue;
    }

    if(roundnumber < room.var_fa9a51dd119c1a34) {
      continue;
    }

    if(roundnumber >= room.var_acecf1de8ec2250a) {
      continue;
    }

    if(room.var_a3c70bcae0c8c86d) {
      continue;
    }

    if(room.var_c1f9cc99cbb13d41) {
      continue;
    }

    if(room.var_dae1e10123957bb5) {
      continue;
    }

    if(level.ztron.var_95d8c7a469393957) {
      if(issubstr(room.name, "racing")) {
        continue;
      }
    }

    var_5ca9f1c46652dd5a[var_5ca9f1c46652dd5a.size] = room;
  }

  if(var_5ca9f1c46652dd5a.size == 0) {
    return;
  }

  return var_5ca9f1c46652dd5a[randomint(var_5ca9f1c46652dd5a.size)];
}

function function_98dedbfc79dc3572(type) {
  var_740b55dcca2962e7 = [];

  foreach(room in level.ztron.var_5d04905c74592c73) {
    if(room.type == type) {
      var_740b55dcca2962e7[var_740b55dcca2962e7.size] = room;
    }
  }

  return var_740b55dcca2962e7;
}

function function_cc95fac45228eccd() {
  if(level.ztron.var_3fc307370ce6c061.size <= 0) {
    level.ztron.var_3fc307370ce6c061 = level.ztron.var_10a012e15e4f420e;
  }

  for(room = level.ztron.var_3fc307370ce6c061[randomint(level.ztron.var_3fc307370ce6c061.size)]; level.ztron.var_50aba2982d27f7a5 == room; room = level.ztron.var_3fc307370ce6c061[randomint(level.ztron.var_3fc307370ce6c061.size)]) {}

  level.ztron.var_3fc307370ce6c061 = arrayremove(level.ztron.var_3fc307370ce6c061, room);
  level.ztron.var_50aba2982d27f7a5 = room;
  return room;
}

function function_1804325e677e0fc8(name, round = 0) {
  room = function_3397393d2126b3fb(name);

  if(isDefined(room) && round > 0) {
    level.ztron.var_add97c5e82e892bf[round] = room;
  }
}

function function_b018ee630661e155(name) {
  if(level.ztron.var_821569a51a0437ae) {
    return;
  }

  namespace_9b1aa3bb57fcf203::debugmsg("^^^^^^^^^^^^^ ZTRON forcing bonus room to: " + name + " Current World State = " + level.ztron.var_291105dfc6b5a9b8);
  level.ztron.var_86ab4cc5041791bb = name;
  room = function_3397393d2126b3fb(level.ztron.var_86ab4cc5041791bb);
  assert(isDefined(room), "<dev string:x24>");
  level thread namespace_e8cf454f51a4286b::function_3f42f859ddaaacdb(room.var_b67846cbb36ed549[0].origin, 1, undefined, undefined, "ztron_round_stopped_spawning", "round_over");
}

function function_93b4a149aa740e42() {
  level.ztron.var_86ab4cc5041791bb = undefined;
}

function function_5420aba3a322972d() {
  if(isDefined(level.ztron.var_86ab4cc5041791bb)) {
    room = function_3397393d2126b3fb(level.ztron.var_86ab4cc5041791bb);
  }

  if(!isDefined(room)) {
    room = level.ztron.var_add97c5e82e892bf[level.ztron.roundnumber];
  }

  return room;
}

function function_7e1e5feb0aa2cd09() {
  room = function_5420aba3a322972d();

  if(isDefined(room)) {
    if(!room.var_dae1e10123957bb5) {
      return room;
    }
  }

  if(level.ztron.var_4b6834fb472ff3dc) {
    return;
  }

  if(level.ztron.roundnumber < level.ztron.var_b669c00c4c0cdf55) {
    return;
  }

  level.ztron.var_59e36a5ae1929a41 = function_411cd9152bb19dd9();
  return level.ztron.var_59e36a5ae1929a41;
}

function function_f0074a88198bb785(player, var_192e1c7c0fb527d) {
  if(level.ztron.var_821569a51a0437ae) {
    return false;
  }

  room = function_5420aba3a322972d();

  if(isDefined(room)) {
    if(room.var_dae1e10123957bb5) {
      return false;
    }

    level thread function_12c91cc22a71e66f(room, var_192e1c7c0fb527d);
    return true;
  }

  if(level.ztron.var_4b6834fb472ff3dc) {
    return false;
  }

  if(level.ztron.roundnumber < level.ztron.var_b669c00c4c0cdf55) {
    return false;
  }

  var_bf9611110d3c96d6 = level.ztron.roundnumber - level.ztron.var_cd883d69dafbcaba;
  var_d174ea2735de47ec = var_bf9611110d3c96d6 * 6;

  if(isDefined(player) && player namespace_8ab6993a2b4bab2::function_c93d5c389d532c34(2, 1)) {
    var_d174ea2735de47ec += getdvarint(@ "hash_f52da643dc958014", 22);
  }

  var_e645ac0dd4ad1597 = int(clamp(100 - var_d174ea2735de47ec, 15, 100));
  roll = randomint(var_e645ac0dd4ad1597);

  if(roll < 15) {
    room = level.ztron.var_59e36a5ae1929a41;

    if(!isDefined(room)) {
      return false;
    }

    level.ztron.var_59e36a5ae1929a41 = undefined;
    level thread function_12c91cc22a71e66f(room, var_192e1c7c0fb527d);
    return true;
  }

  return false;
}

function function_8366aa370d503825(trigger, var_cbc289019b590daf = 0, icon = "ui_hud_ztron_icon_round_exit", text = &"ztron_hud/exit") {
  level notify(#"bonusRoomExitSet");
  objectiveindex = objidpoolmanager::requestobjectiveid();

  if(objectiveindex != -1) {
    var_37871f69fcddf182 = (0, 0, 80);
    objidpoolmanager::objective_add_objective(objectiveindex, "current", trigger.origin + var_37871f69fcddf182, icon);
    objidpoolmanager::update_objective_setbackground(objectiveindex, 1);
    objidpoolmanager::objective_playermask_showtoall(objectiveindex);
    objidpoolmanager::objective_showdistance(objectiveindex, 0);
    objidpoolmanager::objective_set_play_intro(objectiveindex, 0);
    objidpoolmanager::objective_set_play_outro(objectiveindex, 0);
    objidpoolmanager::update_objective_setfriendlylabel(objectiveindex, text);
    objidpoolmanager::update_objective_setneutrallabel(objectiveindex, text);
    objidpoolmanager::update_objective_setenemylabel(objectiveindex, text);

    if(var_cbc289019b590daf) {
      objidpoolmanager::function_de3fb937d4f45f38(objectiveindex, 512, 1024);
    }
  }

  return objectiveindex;
}

function function_96dda45c77d80d18(room) {
  self notify(#"hash_be029fe5380b15c6");
  self endon(#"hash_be029fe5380b15c6");
  level utility::waittill_any_return("bonus_room_expired");
  level.ztron.var_e1b2540e2c81f811 = undefined;
  level.var_823f78c605f46c5c = istrue(level.ztron.var_74a3707334cfe144);

  foreach(player in level.players) {
    player namespace_50e888b3bf11cfc3::function_9d2ce447580a6290();
    player.ztron.var_8a46e28ad02229a8 = undefined;
  }
}

function function_85a66f6a1d0a37ba(room) {
  player = self;

  if(!player namespace_5dacfe5e65973b06::function_a120489ddd3aa5ce()) {
    return;
  }

  if(player namespace_5dacfe5e65973b06::isplayerspectating()) {
    return;
  }

  player namespace_e8cf454f51a4286b::function_793958a7b608eb74(1);

  if(room.Freecam != 2) {
    if(room.Freecam == 0) {
      if(player.ztron.var_a4c2f70bbc713f98 && !level.ztron.var_74a3707334cfe144) {
        player notify(#"hash_463ac41b7bf90869");
      }

      player namespace_50e888b3bf11cfc3::function_79d64be315aa51c9(5);
    } else if(room.Freecam == 1) {
      if(player.ztron.var_a4c2f70bbc713f98 && !level.ztron.var_74a3707334cfe144) {
        player notify(#"hash_463ac41b7bf90869");
      }

      player namespace_50e888b3bf11cfc3::function_45b3c6e393d142a7();
    }

    player.ztron.var_8a46e28ad02229a8 = room.Freecam == 0;
    player namespace_50e888b3bf11cfc3::function_1873609edbd36982();
  }
}

function function_9b800a2fabd66102(room) {
  level.ztron.var_e1b2540e2c81f811 = room.var_e1b2540e2c81f811;

  if(level.ztron.var_74a3707334cfe144) {
    level.var_823f78c605f46c5c = !level.ztron.var_e1b2540e2c81f811;
  }

  foreach(player in level.players) {
    player function_85a66f6a1d0a37ba(room);
  }
}

function function_69fec77c1f7f7038(room) {
  namespace_50e888b3bf11cfc3::function_90951f3fca05e46a(room.origin, room.angles);

  foreach(player in level.players) {
    if(!player namespace_5dacfe5e65973b06::function_a120489ddd3aa5ce()) {
      continue;
    }

    if(player namespace_5dacfe5e65973b06::isplayerspectating()) {
      continue;
    }

    player notify(#"hash_f3a9ebdebe8462ce");
    player notify(#"hash_300f8a6522f247bf");
  }

  waitframe();

  foreach(player in level.players) {
    if(!player namespace_5dacfe5e65973b06::function_a120489ddd3aa5ce()) {
      continue;
    }

    if(player namespace_5dacfe5e65973b06::isplayerspectating()) {
      continue;
    }

    var_84d5476b183e9ffd = room.var_b67846cbb36ed549[player.sessionuimemberindex];
    player thread namespace_52aba2f352ef9408::teleport_player(var_84d5476b183e9ffd.origin, var_84d5476b183e9ffd.angles ?? (0, 0, 0));
    player namespace_5dacfe5e65973b06::function_e914a81b9f8ce0c8(var_84d5476b183e9ffd.origin);
  }

  namespace_5dacfe5e65973b06::function_28d3a926aa4df460();
  waitframe();
  level notify(#"hash_a41416bce603e07");
  function_9b800a2fabd66102(room);

  if(isDefined(room.var_d822af3942fcbc3d)) {
    [[room.var_d822af3942fcbc3d]](room);
  }

  thread function_96dda45c77d80d18(room);
  level namespace_50e888b3bf11cfc3::function_517f03fc102b896d(1);
  wait 1;
  level namespace_50e888b3bf11cfc3::function_517f03fc102b896d(0);
  Unfreeze = !room.var_7ea107d140fc9891;

  foreach(player in level.players) {
    player namespace_52aba2f352ef9408::fade_in(Unfreeze);
  }

  level utility::flag_clear("ztron_screen_faded");
}

function function_f7a8bdcd439072ca(room) {
  level notify(#"hash_685602fba23c98c5");

  if(!isDefined(room)) {
    return;
  }

  function_93b4a149aa740e42();
  namespace_52aba2f352ef9408::function_9fc51a12002e4f4f();
  var_1e463889d28f9647 = [room.exit, room.abort];

  foreach(exit in var_1e463889d28f9647) {
    if(isDefined(exit.objectiveindex)) {
      objidpoolmanager::returnobjectiveid(exit.objectiveindex);
      exit.objectiveindex = undefined;
    }
  }

  namespace_52aba2f352ef9408::function_9fc51a12002e4f4f();
  level thread namespace_bf36a39c10a995db::function_25f69b2b896fd56();

  foreach(trap in room.var_20eee2a5921c6537) {
    trap notify(#"destroy_hazard");
  }

  if(isDefined(room.checkpoints)) {
    foreach(checkpoint in room.checkpoints) {
      checkpoint triggerdisable();
      checkpoint notify(#"disable_trigger");
    }
  }

  if(isDefined(room.var_44fb97b127082ecb)) {
    foreach(deadzone in room.var_44fb97b127082ecb) {
      deadzone triggerdisable();
      deadzone notify(#"disable_trigger");
    }
  }

  if(isDefined(room.var_fa8d8a6bab814752)) {
    foreach(var_c132c17bb1fbf5f0 in room.var_fa8d8a6bab814752) {
      var_c132c17bb1fbf5f0 notify(#"deactivate");
    }
  }

  if(isDefined(room.cleanupcallback)) {
    level thread[[room.cleanupcallback]](room);
  }

  namespace_a9612201fa22447e::function_881375a170813656();
  level notify(#"hash_7dd47c99b7707b1c");

  foreach(player in level.players) {
    player notify(#"hash_7dd47c99b7707b1c");

    if(player isonascender()) {
      player dropoffascender();
    }
  }

  level.ztron.var_8a9067aa4cd65369 = undefined;
  function_e9aa3623cb56435e();
  namespace_a9612201fa22447e::function_559d7c88c3ffd811();
  room.var_29c5b23bc801d004++;
  room.var_a3c70bcae0c8c86d = 0;
  room.var_493abb21b24e0a1a = room.cooldownms + gettime();

  if(room.var_4531c71eb9d51f6c > 0 && room.var_4531c71eb9d51f6c != 999) {
    room.var_4531c71eb9d51f6c--;
  }

  level.ztron.var_519604ae28900909 = room;
}

function function_db191e373bb0ad9d(labels) {
  self notify(#"hash_3a84bd483e301749");
  self endon(#"hash_3a84bd483e301749");
  level endon(#"hash_7dd47c99b7707b1c", #"ztron_game_is_over", #"hash_76b2b68d590f4ab0");
  level endon(#"hash_f2619979ad27faf3");
  self endon(#"death");
  playerscount = 0;

  while(true) {
    if(self function_b0b72d20769d0233() && self.objectiveindex != -1 && namespace_52aba2f352ef9408::function_9bb4cd8565cc00() > 1) {
      players = namespace_52aba2f352ef9408::function_a5baa3e740328ff1();

      if(players.size != playerscount) {
        if(players.size == 1) {
          leavingplayer = players[0];
          leavingplayer namespace_a9612201fa22447e::function_e5c28b773c483dbb("MULTIPLAYER_LEAVE");
        }

        playerscount = players.size;
        var_9683ab7d09b25350 = clampint(playerscount, 0, labels.size);
        label = labels[var_9683ab7d09b25350];
        objidpoolmanager::update_objective_setfriendlylabel(self.objectiveindex, label);
        objidpoolmanager::update_objective_setneutrallabel(self.objectiveindex, label);
        objidpoolmanager::update_objective_setenemylabel(self.objectiveindex, label);
      }
    }

    wait 0.5;
  }
}

function function_fb8865f100227f3c(room) {
  self notify(#"hash_cf91d5ed3d5e447d");
  self endon(#"hash_cf91d5ed3d5e447d");
  level endon(#"hash_7dd47c99b7707b1c", #"ztron_game_is_over", #"hash_76b2b68d590f4ab0");
  self.objectiveindex = function_8366aa370d503825(self, room.var_d4ea8a279b48a561, "ui_hud_ztron_icon_abort_exit", &"ztron_hud/abort");
  labels = [ &"ztron_hud/abort", &"ztron_hud/abort_12", &"ztron_hud/abort_22"];
  thread function_db191e373bb0ad9d(labels);

  while(room.exit) {
    self waittill(#"trigger");

    if(!namespace_52aba2f352ef9408::function_615c5e65f63b006a(self)) {
      wait 0.1;
      continue;
    }

    if(self function_b0b72d20769d0233() && room.exit function_b0b72d20769d0233()) {
      room.exit notify(#"abort");
      break;
    }
  }
}

function private function_7cad3967445641d8(sec) {
  level endon(#"hash_593a6814c28d14e7", #"game_reset", #"game_over", #"ztron_game_is_over");
  wait sec;

  foreach(player in level.players) {
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_travel_warning", undefined, player);
  }
}

function function_ca17ce0e05c6a943() {
  self triggerdisable();
  wait 5;
  self triggerenable();
  self.objectiveindex = function_8366aa370d503825(self);
}

function function_9595e8f0926735a4(room) {
  if(isDefined(room.abort.objectiveindex)) {
    objidpoolmanager::returnobjectiveid(room.abort.objectiveindex);
    room.abort.objectiveindex = undefined;
  }

  level notify(#"hash_76b2b68d590f4ab0");
}

function function_928916d5ea295c3c() {
  foreach(player in level.players) {
    if(player.var_d9f82b082e1118d3) {
      return true;
    }
  }

  return false;
}

function function_13d291f7bfd1febe(room) {
  timeout = room.timeout ?? 120;

  if(room.abort) {
    room.abort thread function_fb8865f100227f3c(room);
  }

  if(isDefined(room.exit)) {
    if(!room.var_1fbfe6996f3460d9) {
      if(room.var_76a1c6d566d98aed) {
        room.exit.objectiveindex = function_8366aa370d503825(room.exit);
      } else {
        room.exit thread function_ca17ce0e05c6a943();
      }
    }

    labels = [ &"ztron_hud/exit", &"ztron_hud/exit_12", &"ztron_hud/exit_22"];
    room.exit thread function_db191e373bb0ad9d(labels);
    var_2462fb78077b135e = 0;

    if(timeout == 999 || level.ztron.var_5a4f8972e996f97c) {
      while(true) {
        result = room.exit utility::waittill_any_return("trigger", "abort", "lost", "won");

        if(room.exit function_b0b72d20769d0233()) {
          if(result == "lost" || result == "won") {
            break;
          }

          if(!room.abort) {
            if(!namespace_52aba2f352ef9408::function_615c5e65f63b006a(room.exit)) {
              wait 0.1;
              continue;
            }
          }

          if(function_928916d5ea295c3c() == 0) {
            break;
          }

          if(gettime() > var_2462fb78077b135e) {
            level thread namespace_a9612201fa22447e::function_6e791be3702fa2a8("STORE_PLAYER_IS_BROWSNING_HINT", 0, 8, 1);
            var_2462fb78077b135e = gettime() + 12000;
          }

          wait 0.1;
          continue;
        }
      }
    } else {
      if(!room.var_a3f88f4d9c9c6b73) {
        namespace_a9612201fa22447e::function_f41315c660256627(timeout * 1000);
        level thread function_7cad3967445641d8(timeout - 10);
      }

      endtime = gettime() + timeout * 1000;

      while(endtime > gettime()) {
        result = room.exit utility::waittill_any_timeout(1, "trigger", "abort", "lost", "won");

        if(result == "timeout") {
          continue;
        }

        if(room.exit function_b0b72d20769d0233()) {
          if(result == "lost" || result == "won") {
            win = result == "won";
            level notify(#"hash_26543e77189e41db", {
              #success: win
            });
            break;
          }

          if(!room.abort) {
            if(!namespace_52aba2f352ef9408::function_615c5e65f63b006a(room.exit)) {
              continue;
            }
          }

          if(function_928916d5ea295c3c() == 0) {
            win = result == "abort" ? 0 : 1;
            level notify(#"hash_26543e77189e41db", {
              #success: win
            });
            break;
          }

          if(gettime() > var_2462fb78077b135e) {
            level thread namespace_a9612201fa22447e::function_6e791be3702fa2a8("STORE_PLAYER_IS_BROWSNING_HINT", 0, 8, 1);
            var_2462fb78077b135e = gettime() + 12000;
          }

          continue;
        }
      }
    }
  } else if(room.var_ef6776695c535c6c) {
    room waittill(#"room_done");
  } else {
    namespace_a9612201fa22447e::function_f41315c660256627(timeout * 1000);
    room utility::waittill_any_timeout(timeout, "room_done");
  }

  foreach(player in level.players) {
    player notify(#"hash_5549530c2dd5f851");
  }

  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_travel_doors_chosen");
}

function function_6365d67128b01ae5(room) {
  level.ztron.var_8a9067aa4cd65369 = room;
  level.ztron.var_f7b816a2c01df30a = gettime();
  level.ztron.var_cd883d69dafbcaba = level.ztron.roundnumber;
  level.ztron.slayer.var_bdaa8e9852b4ac59 = undefined;
  namespace_fc6a66b92e03bbb8::function_7a2117987200404f(0);
  level.ztron.itemdef.var_a6fb8def3d6b72e9 = room.var_a6fb8def3d6b72e9;

  if(isDefined(room.var_5290e343e7cabade)) {
    namespace_50e888b3bf11cfc3::function_740408a841dcb4a5(room.var_5290e343e7cabade.origin);
    level.ztron.var_b25ff0c59f404fc9 = 1;
  }

  if(isDefined(room.var_663f1e39277bee54)) {
    level thread[[room.var_663f1e39277bee54]](room);
  }

  if(isDefined(room.var_bd9df22b9216b2af)) {
    setDvar(@ "hash_535b4826432520f3", room.var_bd9df22b9216b2af getentitynumber());
  } else {
    setDvar(@ "hash_535b4826432520f3", -1);
  }

  function_e9aa3623cb56435e();
}

function function_12c91cc22a71e66f(room, var_192e1c7c0fb527d) {
  level endon(#"ztron_game_is_over", #"hash_7dd47c99b7707b1c");
  level notify(#"hash_7270a59e1f502d96", {
    #room: room
  });
  namespace_9b1aa3bb57fcf203::debugmsg("^^^^^^^^^^^^^ ZTRON activating bonus room to: " + room.name + " Current World State = " + level.ztron.var_291105dfc6b5a9b8);
  namespace_52aba2f352ef9408::function_9fc51a12002e4f4f();
  namespace_a9612201fa22447e::function_f6f4dd304ac8569b();
  namespace_a9612201fa22447e::function_4eb411ba146450();
  returnstate = namespace_609fd939f61b7ae1::function_6cacd29a4f2b9588(3);
  assert(returnstate == 1, "<dev string:x38>" + returnstate);

  foreach(player in level.players) {
    player thread namespace_5dacfe5e65973b06::function_ca24a0915072a8f6(room.var_b67846cbb36ed549[0].origin, 0);

    if(room.var_c2e91bb8ce2d6df0) {
      player namespace_5dacfe5e65973b06::function_dac9f20d4461a130();
    }
  }

  function_6365d67128b01ae5(room);
  thread function_47ff16843850e089(room);
  thread function_efa785634083003c(room);
  waitframe();
  level notify(#"hash_d2ca1213084f29fa");

  foreach(player in level.players) {
    player notify(#"hash_d2ca1213084f29fa");
  }

  namespace_c6844df2197438db::function_ac1e49175da7897d("bonusRoomEvent", "bonusRoomActivated", room.name);
  var_d68e466e8b39d60f = level.ztron.var_8b805d05c346798f;
  namespace_e8cf454f51a4286b::function_f2e9dd5fcbd74bd(room.var_feda109afe10f2ca);
  function_69fec77c1f7f7038(room);
  function_c7cfaa398ac28daf(room.name);
  function_7b857b0389dcb1c4(room);
  function_4e59d7aaccaa9a5(room);
  function_2b795f92ecc5fd9(room);
  level notify(#"hash_9d2492f7742c7564");
  level thread namespace_e8cf454f51a4286b::function_8ece8896a459622e(1, 10, var_192e1c7c0fb527d, "bonusRoomExitSet");
  var_4ba2514616c6eacb = gettime();
  function_13d291f7bfd1febe(room);
  namespace_a9612201fa22447e::function_ce7fbecb1ea8d56f();

  if(!room.var_a7b2c2fcaaf65d9b) {
    namespace_52aba2f352ef9408::function_9ecee6f38c56d30f(1);
  }

  if(!room.var_15fa3a91a0532c84) {
    level notify(#"bonus_room_expired");
  }

  namespace_c6844df2197438db::function_ac1e49175da7897d("bonusRoomEvent", "bonusRoomDeactivated", room.name);
  level notify(#"hash_593a6814c28d14e7");
  waittillframeend();
  namespace_609fd939f61b7ae1::function_6cacd29a4f2b9588(returnstate);
  namespace_50e888b3bf11cfc3::function_b75a71ef33e0e6cc();

  if(!room.var_a7b2c2fcaaf65d9b) {
    if(isDefined(var_d68e466e8b39d60f)) {
      namespace_e8cf454f51a4286b::function_f2e9dd5fcbd74bd(var_d68e466e8b39d60f);
    }
  }

  var_73d14bf25269a649 = int((gettime() - var_4ba2514616c6eacb) / 1000);

  foreach(player in level.players) {
    player thread namespace_5dacfe5e65973b06::function_402a17b12b263a82();
    namespace_5dacfe5e65973b06::function_9137f806254e5d71(player, var_73d14bf25269a649);
  }

  waittillframeend();
  level thread function_f7a8bdcd439072ca(room);
}

function private function_7b857b0389dcb1c4(room) {
  if(!isDefined(room.checkpoints) || room.checkpoints.size == 0) {
    return;
  }

  foreach(checkpoint in room.checkpoints) {
    checkpoint thread function_a8fbb01ab7811a92();
    checkpoint triggerenable();
  }
}

function private function_a8fbb01ab7811a92() {
  self notify(#"hash_533660f0293e8986");
  self endon(#"hash_533660f0293e8986");
  self endon(#"death");
  self endon(#"disable_trigger");

  while(true) {
    self waittill(#"trigger", ent);

    if(self function_b0b72d20769d0233()) {
      if(isPlayer(ent)) {
        player = ent;
      } else if(ent vehicle::is_vehicle() && isPlayer(ent.owner)) {
        player = ent.owner;
      }

      if(player) {
        var_2250ebe4044d4159 = self.origin;

        if(self.target) {
          target = utility::getStruct(self.target, "targetname");
          var_2250ebe4044d4159 = target.origin;
        }

        player namespace_5dacfe5e65973b06::function_e914a81b9f8ce0c8(var_2250ebe4044d4159);
      }
    }
  }
}

function private function_4e59d7aaccaa9a5(room) {
  if(!isDefined(room.var_44fb97b127082ecb) || room.var_44fb97b127082ecb.size == 0) {
    return;
  }

  foreach(deadzone in room.var_44fb97b127082ecb) {
    deadzone thread function_cd7c44e17ade9ff4();
    deadzone triggerenable();
  }
}

function private function_2b795f92ecc5fd9(room) {
  if(!isDefined(room.var_fa8d8a6bab814752) || room.var_fa8d8a6bab814752.size == 0) {
    return;
  }

  foreach(var_c132c17bb1fbf5f0 in room.var_fa8d8a6bab814752) {
    var_c132c17bb1fbf5f0 thread namespace_e8cf454f51a4286b::function_78148da55f00880e();
  }
}

function private function_cd7c44e17ade9ff4() {
  self notify(#"hash_7a7be39b56c634bb");
  self endon(#"hash_7a7be39b56c634bb");
  self endon(#"death");
  self endon(#"disable_trigger");

  while(true) {
    self waittill(#"trigger", ent);

    if(!self function_b0b72d20769d0233()) {
      continue;
    }

    player = undefined;

    if(isPlayer(ent)) {
      player = ent;

      if(!player namespace_5dacfe5e65973b06::function_b22546586c836fe9()) {
        continue;
      }
    } else if(ent vehicle::is_vehicle() && isPlayer(ent.owner)) {
      player = ent.owner;
    }

    if(!isDefined(player)) {
      continue;
    }

    if(player.ztron.var_752bd0f0c94ae04a) {
      continue;
    }

    player thread function_60904095c36f2500(self);
  }
}

function private function_60904095c36f2500(trigger) {
  self notify(#"hash_bfe2970947bfb8df");
  self endon(#"hash_bfe2970947bfb8df");
  self endon(#"disconnect");
  self.ztron.var_752bd0f0c94ae04a = 1;

  if(!self.ztron.vehicle && !self.isjuggernaut) {
    self.ztron.var_b228cef2930a663a = gettime();
    self dodamage(self.health + 100, self.origin, trigger);
  }

  wait 1;
  namespace_5dacfe5e65973b06::function_d078263c76543d67();
  self.ztron.var_752bd0f0c94ae04a = 0;
}

function private function_47ff16843850e089(room) {
  self notify(#"hash_485ab9a0324fd91c");
  self endon(#"hash_485ab9a0324fd91c");
  level endon(#"hash_7dd47c99b7707b1c", #"ztron_game_is_over");
  level waittill(#"hash_a41416bce603e07");

  if(!room.var_6a5f366ee6f9f320) {
    room thread namespace_bf36a39c10a995db::function_6607be6e510e8f54();
  }
}

function private function_efa785634083003c(room) {
  self notify(#"hash_b7978051aeb0c0cf");
  self endon(#"hash_b7978051aeb0c0cf");
  level endon(#"hash_7dd47c99b7707b1c", #"ztron_game_is_over");
  level waittill(#"hash_a41416bce603e07");
  namespace_8fc6e0acc4895634::function_ff91beb643f81d0b(room.var_20eee2a5921c6537);
}

function private function_c7cfaa398ac28daf(var_432837c73cc5752) {
  if(isDefined(level.ztron.var_bcfb9c8ab89ea6e6)) {
    [[level.ztron.var_bcfb9c8ab89ea6e6]](var_432837c73cc5752);
  } else {
    namespace_a9612201fa22447e::function_c970ade722a495c3(function_cde77f9397691a61(var_432837c73cc5752), var_432837c73cc5752);
  }

  function_e74307718f343ff9(var_432837c73cc5752);
}

function function_bd3a5142e2a2e9d6(var_d7c0643926904bfe, var_465991bdb1b256f3 = 0, interval = 0, healthscale = 0, var_ad6e19dfdd790b25 = 0, var_d7d81175c40a2d3f = 0) {
  level endon(#"bonus_room_expired");
  level endon(#"hash_26543e77189e41db");

  if(!isDefined(var_d7c0643926904bfe.script_noteworthy)) {
    return;
  }

  var_d7c0643926904bfe.targetplayer = var_d7c0643926904bfe namespace_52aba2f352ef9408::function_2f4d27d87e05d778();
  radius = 30;
  minradius = 10;

  if(isDefined(var_d7c0643926904bfe.radius)) {
    radius = var_d7c0643926904bfe.radius;
  }

  if(radius <= minradius) {
    minradius = 0;
  }

  var_4b4891281d5dcd82 = int(var_d7c0643926904bfe.script_parameters ?? 0);

  switch (var_4b4891281d5dcd82) {
    case 1:
      var_4b4891281d5dcd82 = "walk";
      break;
    case 2:
      var_4b4891281d5dcd82 = "run";
      break;
    case 3:
      var_4b4891281d5dcd82 = "sprint";
      break;
    case 0:
    default:
      var_4b4891281d5dcd82 = undefined;
      break;
  }

  var_588fb2984e5a8417 = strtok(var_d7c0643926904bfe.script_noteworthy, "|");

  foreach(enemydata in var_588fb2984e5a8417) {
    args = strtok(enemydata, ";");
    name = args[0];

    if(!isDefined(name)) {
      continue;
    }

    count = 1;

    if(args.size > 1) {
      count = int(args[1]);
    }

    var_410cf583d632eec7 = namespace_652a29c8f9370278::function_96eea0d09d5640d1(name);

    if(!isDefined(var_410cf583d632eec7)) {
      continue;
    }

    namespace_9b1aa3bb57fcf203::debugmsg("spawn" + self.name + "Enemies: " + name + " count: " + count + " minRadius: " + minradius + " radius: " + radius);

    if(isDefined(self.var_95b0aa96f613ed63)) {
      self.var_95b0aa96f613ed63++;
    }

    for(i = 0; i < count; i++) {
      pos = var_d7c0643926904bfe.origin + anglesToForward((0, randomfloat(360), 0)) * (minradius + randomfloat(radius - minradius));
      enemy = namespace_652a29c8f9370278::function_acee91c445fafd29(var_410cf583d632eec7, pos, var_d7c0643926904bfe.targetplayer, undefined, 1, 1);

      if(healthscale > 0) {
        basehealth = (clamp(enemy.maxhealth - level.ztron.var_f1569c16a29ffcbf, 0, 35000) + 90) * healthscale;
        overridehealth = basehealth + basehealth * (level.players.size - 1) * var_ad6e19dfdd790b25;
        enemy ztron_ai_zombie::function_c2855d9e890d2005(overridehealth);
      }

      if(var_4b4891281d5dcd82) {
        enemy.var_361a087ab08adc1c = var_4b4891281d5dcd82;
      }

      if(var_465991bdb1b256f3) {
        enemy notify(#"kill_think");
      }

      if(var_d7d81175c40a2d3f > 0 && !enemy.ztron.boss) {
        enemy thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(var_d7d81175c40a2d3f);
      }

      if(interval > 0) {
        wait interval;
      }
    }

    if(isDefined(self.var_95b0aa96f613ed63)) {
      self.var_95b0aa96f613ed63--;
    }
  }
}

function private function_e9aa3623cb56435e() {
  roomindex = -1;

  if(isDefined(level.ztron.var_8a9067aa4cd65369)) {
    roomindex = namespace_a9612201fa22447e::function_fc76def703d56598(%"hash_4433117c19d41455", level.ztron.var_8a9067aa4cd65369.name);
  }

  setomnvar("ui_ztron_current_bonus_room", roomindex);
}

function private function_e74307718f343ff9(var_432837c73cc5752) {
  var_4b6d3128810fce2a = undefined;

  switch (var_432837c73cc5752) {
    case #"hash_39f2e38de2fe6593":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4sbchrr";
      break;
    case #"hash_7baf29a6546e13bd":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4sbchca";
      break;
    case #"hash_d432550773b20b34":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4sbchf100";
      break;
    case #"hash_9cbfc152ded8c43":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4sbchrofcl";
      var_4b6d3128810fce2a = "dx_zm_ztr4_anno_anz4_d4rofhn";
      break;
    case #"hash_37c1d95c5679fc73":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4sbchmrmc";
      break;
    case #"hash_7365391eec7c2427":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4sbchie";
      break;
    case #"hash_4f76b82b53e822a":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4sbchhosb";
      break;
    case #"hash_46102be38855bbb7":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4bnrmarm";
      break;
    case #"hash_6ee2104b177eb8f9":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4bnrmcp";
      break;
    case #"hash_2a7f3b90f14d4a48":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4bnrmkbrm";
      break;
    case #"hash_3d9ccd28b21cb88e":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4bnrmvhdpt";
      break;
    case #"hash_b51c5d96fa396084":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4bnrmtrs";
      break;
    case #"hash_7baf26a6546e0f04":
    case #"hash_7baf28a6546e122a":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4bnarplt";
      break;
    case #"hash_59b8e9d05b31ff9":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4bnrmpln";
      break;
    case #"hash_96ca15781128c35c":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4bnrmut";
      break;
    case #"hash_30ba56d4c28ea166":
    case #"hash_dbff2d1db59baa17":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4dngadci";
      break;
    default:
      var_c82423790623f31f = undefined;
      break;
  }

  roomtype = function_cde77f9397691a61(var_432837c73cc5752);
  var_b58349c7fa3fc59f = roomtype;

  switch (roomtype) {
    case #"hash_a70a4916a979acbe":
      var_8a4c45fef27f6a80 = "dx_zm_ztr4_anno_anz4_d4bnrmdsc";
      break;
    case #"hash_72c977f0f668d52d":
      var_8a4c45fef27f6a80 = "dx_zm_ztr4_anno_anz4_d4rcinf";
      break;
    case #"hash_a740b56a6e7ad838":
      var_8a4c45fef27f6a80 = "dx_zm_ztr4_anno_anz4_d4sbchhz";
      break;
    default:
      var_8a4c45fef27f6a80 = undefined;
      break;
  }

  namespace_c6844df2197438db::function_877f67a87f79e14d(var_b58349c7fa3fc59f);
  namespace_52aba2f352ef9408::function_40ad6a6cc144aa3f(var_8a4c45fef27f6a80);
  namespace_52aba2f352ef9408::function_40ad6a6cc144aa3f(var_c82423790623f31f, 1);
  namespace_52aba2f352ef9408::function_40ad6a6cc144aa3f(var_4b6d3128810fce2a, 1);
}

function function_cde77f9397691a61(ref) {
  var_5d04905c74592c73 = ["duck_farm", "boom_room", "plunder", "treasure", "power_room", "hangar", "armory"];
  var_7062ed0eca52b9c2 = ["fall_100", "racing2", "racing", "side_scroller1", "side_scroller2", "side_scroller3", "rail_shooter"];
  var_d4157a6d6de7d719 = ["shadow_vault", "fate", "eggxit", "nuke_vault"];

  if(arraycontains(var_5d04905c74592c73, ref)) {
    return "bonus_room";
  } else if(arraycontains(var_7062ed0eca52b9c2, ref)) {
    return "silverback_challenge";
  } else if(arraycontains(var_d4157a6d6de7d719, ref)) {
    return "hazard_zone";
  }

  return "uncategorized";
}

function function_98fd2d009c0a5115() {
  self notify(#"hash_55069a7f2fa449fd");
  self endon(#"hash_55069a7f2fa449fd");
  var_4df4c6e43640d625 = level.ztron.var_9b6f9b0f3846ad94;
  roundsleft = clampint(level.ztron.var_655747f80ba601d9, 1, 4);
  namespace_e8cf454f51a4286b::function_6fc50167bb958c08(1);
  namespace_52aba2f352ef9408::function_9fc51a12002e4f4f();
  namespace_52aba2f352ef9408::function_494e6b73ea596cc7(3);
  namespace_52aba2f352ef9408::function_9ecee6f38c56d30f(1);

  if(isDefined(var_4df4c6e43640d625)) {
    var_4df4c6e43640d625 namespace_e8cf454f51a4286b::function_88c5627b236319bf();
    var_4df4c6e43640d625 namespace_e8cf454f51a4286b::function_221d68c3fc140fa3();
    var_4df4c6e43640d625 thread namespace_e8cf454f51a4286b::function_39573751c5fb7f43();
    waitframe();
  }

  namespace_e8cf454f51a4286b::function_db224292347b1b3d();
  namespace_52aba2f352ef9408::function_9ecee6f38c56d30f(1);
  function_f0074a88198bb785(level.players[0], namespace_fc6a66b92e03bbb8::function_8bfe19c4541053f2());
  level utility::waittill_any("<dev string:x7b>");

  if(isDefined(var_4df4c6e43640d625)) {
    level thread namespace_e8cf454f51a4286b::function_69fe8a9947caddcd(var_4df4c6e43640d625.id, roundsleft);
    return;
  }

  level thread namespace_e8cf454f51a4286b::function_69fe8a9947caddcd(0, 4);
}

function function_36b7464cef2d4bbb(params) {
  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 3) {
    function_cbdc7523e6d1f3b();
    wait 2;
  }

  name = params[0];
  function_b018ee630661e155(name);
  thread function_98fd2d009c0a5115();
}

function function_1748d46bedd66532(params) {
  index = int(params[0]);
  room = level.ztron.var_8a9067aa4cd65369;

  if(isDefined(room)) {
    checkpoint = room.checkpoints[index % room.checkpoints.size];

    foreach(player in level.players) {
      player thread namespace_52aba2f352ef9408::teleport_player(checkpoint.origin, checkpoint.angles ?? player.angles);
    }
  }
}

function function_cbdc7523e6d1f3b() {
  room = level.ztron.var_8a9067aa4cd65369;

  if(isDefined(room)) {
    room notify(#"room_done");

    if(isDefined(room.exit)) {
      room.exit notify(#"lost", level.players[0]);
    }
  }
}

function function_5c3bcf67070481b3() {
  var_bd8add1d3badd314 = [];
  var_bd8add1d3badd314["<dev string:x90>"] = "<dev string:x9c>";
  var_bd8add1d3badd314["<dev string:xa6>"] = "<dev string:xae>";
  var_bd8add1d3badd314["<dev string:xb7>"] = "<dev string:xc2>";
  var_bd8add1d3badd314["<dev string:xcc>"] = "<dev string:xdb>";
  var_bd8add1d3badd314["<dev string:xe3>"] = "<dev string:xf6>";
  var_bd8add1d3badd314["<dev string:xfe>"] = "<dev string:x10a>";
  var_bd8add1d3badd314["<dev string:x111>"] = "<dev string:x11c>";
  var_bd8add1d3badd314["<dev string:x121>"] = "<dev string:x12d>";
  var_bd8add1d3badd314["<dev string:x13c>"] = "<dev string:x148>";
  var_bd8add1d3badd314["<dev string:x157>"] = "<dev string:x172>";
  var_bd8add1d3badd314["<dev string:x181>"] = "<dev string:x18f>";
  var_bd8add1d3badd314["<dev string:x198>"] = "<dev string:x1a4>";
  var_bd8add1d3badd314["<dev string:x1af>"] = "<dev string:x1bc>";
  var_bd8add1d3badd314["<dev string:x1c3>"] = "<dev string:x1cf>";
  return var_bd8add1d3badd314;
}

function function_a3d5eeab59a68ff9(var_4c230cd425c4844e) {
  var_bd8add1d3badd314 = function_5c3bcf67070481b3();

  foreach(displayname, ref in var_bd8add1d3badd314) {
    if(ref == var_4c230cd425c4844e) {
      return displayname;
    }
  }

  return var_4c230cd425c4844e ?? "<dev string:x1d6>";
}

function function_72803b16e108580(displayname) {
  return "<dev string:x1e2>" + displayname;
}

function function_26fbf99313eff547(ref) {
  displayname = function_a3d5eeab59a68ff9(ref);
  return function_72803b16e108580(displayname);
}

function function_a83ec139a79f9d7e(ref) {
  category = function_cde77f9397691a61(ref);

  switch (category) {
    case #"hash_a70a4916a979acbe":
      return "<dev string:x1fa>";
    case #"hash_72c977f0f668d52d":
      return "<dev string:x21a>";
    case #"hash_a740b56a6e7ad838":
      return "<dev string:x23b>";
    default:
      return "<dev string:x247>";
  }
}

function function_dbd4bafdb005d916() {
  foreach(ref, room in level.ztron.var_5d04905c74592c73) {
    displayname = function_a3d5eeab59a68ff9(ref);
    devgui::function_cd4e263c1f3018ae("<dev string:x255>" + function_a83ec139a79f9d7e(ref) + "<dev string:x267>" + displayname, "<dev string:x269>" + ref, &function_36b7464cef2d4bbb);
    categoryname = function_72803b16e108580(displayname);

    for(i = 0; i < room.checkpoints.size; i++) {
      devgui::function_cd4e263c1f3018ae("<dev string:x286>" + categoryname + "<dev string:x296>" + i, "<dev string:x2b1>" + i, &function_1748d46bedd66532);
    }
  }
}

function function_ac7ee3673d6e340d() {
  devgui::function_9082edeb5db93280("<dev string:x2cc>");
  function_dbd4bafdb005d916();
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2e0>", "<dev string:x2fd>", &function_cbdc7523e6d1f3b);
  devgui::function_77df7fe7dd273e10();
}

function function_27f2ca27d747d0ea() {
  foreach(name, room in level.ztron.var_5d04905c74592c73) {
    namespace_9b1aa3bb57fcf203::debugmsg("<dev string:x318>" + name + "<dev string:x32d>" + room.type + "<dev string:x336>" + (room.var_4531c71eb9d51f6c ?? "<dev string:x344>") + "<dev string:x34e>" + (room.var_fa9a51dd119c1a34 ?? "<dev string:x35b>") + "<dev string:x35d>" + (room.var_acecf1de8ec2250a ?? "<dev string:x36a>"));
  }
}

# /