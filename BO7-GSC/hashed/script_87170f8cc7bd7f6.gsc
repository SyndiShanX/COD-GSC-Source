/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_87170f8cc7bd7f6.gsc
*********************************************/

#using script_27f04264fa1bb0cd;
#using script_31ee2a173f3499b7;
#using script_6137b1347e4f3445;
#using script_6d87e612fb874e64;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_d157d48573335b99;

function private autoexec __init__system__() {
  system::register(#"hash_f3fe20e2bd227922", undefined, undefined, &init);
}

function init() {
  level thread function_9288225f201b79f9();
}

function function_9288225f201b79f9() {
  level utility::flag_wait("ztron_bonus_room_initialized");
  var_a8d8980c65b4b0de = namespace_296243f309bcb5e7::function_98dedbfc79dc3572("vault");

  foreach(room in var_a8d8980c65b4b0de) {
    room.var_663f1e39277bee54 = &function_a6fd1fc06d1f6c4f;
    room.cleanupcallback = &function_61ca1816d0a8df3a;
    room.var_2c482fe40c873005 = utility::getStructArray("bonus_" + room.name + "_coinChest", "targetname");
    room.var_df9c8d1dc98a30d5 = utility::getStructArray("bonus_" + room.name + "_slayerMart", "targetname");
    room.timeout = 300;
  }
}

function function_61ca1816d0a8df3a(room) {
  level.var_8972cc8b6869f399 = 0;
  level notify(#"hash_3da687f7d8abd648");

  if(!level.ztron.var_95d8c7a469393957) {
    foreach(player in level.players) {
      player namespace_a9612201fa22447e::function_f7e6c4641e827bf8(0);
    }
  }
}

function function_a6fd1fc06d1f6c4f(room) {
  level endon(#"ztron_game_is_over");
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  level waittill(#"hash_9d2492f7742c7564");
  level.var_8972cc8b6869f399 = 1;

  if(!isDefined(room.var_c729714f49d5788e)) {
    return;
  }

  foreach(point in room.var_c729714f49d5788e) {
    room thread namespace_296243f309bcb5e7::function_bd3a5142e2a2e9d6(point);
  }

  foreach(var_76a777433f39fc94 in room.var_2c482fe40c873005) {
    level thread function_fb961359a846b86a(var_76a777433f39fc94);
  }

  if(!level.ztron.var_95d8c7a469393957) {
    foreach(var_eeec243ecd6e48a4 in room.var_df9c8d1dc98a30d5) {
      level thread namespace_ddd5a5669abed3a6::function_148cea3ddc1d8653(var_eeec243ecd6e48a4, (0, 0, 0), 0, 0, room.timeout);
    }

    foreach(player in level.players) {
      player namespace_a9612201fa22447e::function_f7e6c4641e827bf8(1);
    }
  }
}

function function_e170348529786a9a() {
  level endon(#"bonus_room_completed");
  trigger = spawn("trigger_radius", self.origin, 0, 60, 64);
  trigger thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "bonus_room_completed");
  trigger waittill(#"trigger");
  trigger delete();
  self notify(#"activated");
}

#using_animtree("script_model");

function function_fb961359a846b86a(spot, var_46e4fdbe0358d7d8, var_d10c869522c10a02) {
  model = "sat_zm_ztron_props_treasure_chest_02_fxanim";
  var_8f179ea29aa3cb71 = 1;
  var_6a9c091c44179d2e = "sat_fxanim_zm_ztron_props_treasure_chest_mid";
  animlength = getanimlength(%sat_fxanim_zm_ztron_props_treasure_chest_mid);
  var_bc1bf648e8aea1f0 = (0, 0, 96);
  origin = spot.origin;
  angles = spot.angles;
  var_12beda6b076c8c99 = 700;

  if(isDefined(spot.script_parameters)) {
    args = strtok(spot.script_parameters, ";");
    var_12beda6b076c8c99 = int(args[0]);
  }

  var_46e4fdbe0358d7d8 = var_46e4fdbe0358d7d8 ?? 30;
  var_d10c869522c10a02 = var_d10c869522c10a02 ?? 5;
  chest = utility::spawn_model(model, origin + (0, 0, 10), angles);

  if(isDefined(chest)) {
    chest thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "bonus_room_completed");
    chest thread function_e170348529786a9a();
    chest waittill(#"activated");
    wait 1;
    chest playSound("evt_ztron_pickup_treasure_chest_activation");
    chest scriptmodelplayanim(var_6a9c091c44179d2e);
    playFXOnTag(utility::getfx("ztron_radial_purple_128"), chest, "tag_origin");
    chest playSound("evt_ztron_pickup_treasure_chest_purple_glowy");
    curtime = gettime();
    finishtime = curtime + animlength * 1000;
    var_c5ed952d7e61d3c6 = curtime + int(animlength * 0.75 * 1000);
    var_a6c763d12d573728 = 0;

    do {
      waitframe();
      curtime = gettime();

      if(curtime > var_c5ed952d7e61d3c6 && !var_a6c763d12d573728) {
        var_a6c763d12d573728 = 1;

        if(isDefined(chest)) {
          playFX(utility::getfx("ztron_radial_purple_256"), chest.origin + var_bc1bf648e8aea1f0);
          chest playSound("evt_ztron_pickup_treasure_chest_purple_glowy");
        }
      }
    }
    while(finishtime > curtime);

    if(isDefined(chest)) {
      var_602e340ee1627051 = chest.origin;
      chest delete();
      playFX(utility::getfx("ztron_explo_gold"), var_602e340ee1627051);
      playFX(utility::getfx("ztron_explo_gold"), var_602e340ee1627051 + (0, 0, 40));
      playFX(utility::getfx("ztron_explo_purple"), var_602e340ee1627051 + (40, 0, 40));
      playFX(utility::getfx("ztron_explo_purple"), var_602e340ee1627051 + (0, 40, 40));
      spawnoptions = namespace_bf36a39c10a995db::function_41854e96b8bf4a06(var_602e340ee1627051 + (0, 0, 28));
      namespace_bf36a39c10a995db::function_d3d82aa8c393b166(var_602e340ee1627051, var_46e4fdbe0358d7d8, 140, spawnoptions);
      params = spawnStruct();
      params.launchforce = (randomintrange(-20, 20), randomintrange(-20, 20), var_12beda6b076c8c99);
      namespace_bf36a39c10a995db::function_d0a061baefd87906(var_602e340ee1627051 + (0, 0, 28), var_d10c869522c10a02, 48, undefined, params);
    }
  }
}