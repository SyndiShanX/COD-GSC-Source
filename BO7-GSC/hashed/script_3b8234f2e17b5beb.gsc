/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3b8234f2e17b5beb.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using script_27f04264fa1bb0cd;
#using script_318bf1750f5608d0;
#using script_31ee2a173f3499b7;
#using script_407972ed40797fe5;
#using script_4610d4deaba537e;
#using script_46a67238111daff0;
#using script_5151aa1c43d055dc;
#using script_6137b1347e4f3445;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;

#namespace namespace_64a1b6091ba569c6;

function private autoexec __init__system__() {
  system::register(#"hash_28ddeca662e0295f", undefined, undefined, &init);
}

function init() {
  thread function_6de8debc61ff791e();
}

function function_6de8debc61ff791e() {
  level utility::flag_wait("ztron_bonus_room_initialized");
  var_a8d8980c65b4b0de = namespace_296243f309bcb5e7::function_98dedbfc79dc3572("racing");

  if(var_a8d8980c65b4b0de.size > 0) {
    foreach(room in var_a8d8980c65b4b0de) {
      room function_a694d688d7c0d5fe();
    }
  }

  namespace_c6844df2197438db::function_4ac735395b173fe("race_lose", "evt_ztron_moto_lose");
  namespace_c6844df2197438db::function_4ac735395b173fe("race_win", "evt_ztron_moto_lose");
  utility::add_fx("ztron_racing_finish_sparkler", "vfx_sat_zm_racing_fireworks_sparklers_ztron");
  utility::add_fx("ztron_racing_finish_firework", "vfx_sat_zm_racing_shooting_fireworks_ztron");

  level thread function_ac7ee3673d6e340d();
}

function private function_b8ca4a67e46eaaa6(mode) {
  switch (mode) {
    case 6:
      return 0.2;
    default:
      return;
  }
}

function private function_903ad0895928478e(mode) {
  switch (mode) {
    case 6:
      return 1450;
    default:
      return;
  }
}

function function_a934d979987778ee() {
  if(level.players.size > 1) {
    return self.config.var_308dd2cb207f117f;
  }

  return self.config.var_c19085b8da352d56;
}

function function_773e16c0c9b7db9d() {
  if(level.players.size > 1) {
    return self.config.var_7248206645f57342;
  }

  return self.config.maxtime;
}

function function_a694d688d7c0d5fe() {
  self.checkpoints = [];

  for(var_13711e0aaedb4fef = 1; true; var_13711e0aaedb4fef++) {
    trigger = namespace_52aba2f352ef9408::function_95ca81ff822c3de4("bonus_" + self.name + "_checkpoint_" + var_13711e0aaedb4fef, #targetname);

    if(!isDefined(trigger)) {
      break;
    }

    self.checkpoints[self.checkpoints.size] = trigger;
  }

  self.var_6b503f0963ddfd09 = namespace_52aba2f352ef9408::function_2d9de5c7b97db39("bouns_" + self.name + "_trigger_decelerate", #targetname);
  self.var_f53dcf1cbea71eaa = utility::getStructArray(self.name + "_enemy_spawn", "targetname");
  self.var_cc880e54222672c2 = utility::getStructArray("bonus_" + self.name + "_pickup_lap", "targetname");
  self.var_117137ae9dce540c = namespace_652a29c8f9370278::function_96eea0d09d5640d1("riser_zombie");
  self.var_1cc61434ff08a13e = getdvarfloat(@ "hash_f09ab43897541ef5", 15);
  self.var_ef6776695c535c6c = 1;
  self.var_7ea107d140fc9891 = 1;
  self.var_6b2a50c8a5ac28ec = getdvarfloat(@ "hash_887b901d05c89a4e", 0.5) * 1000;
  self.var_663f1e39277bee54 = &function_2cca82c308604e9d;
  self.var_d822af3942fcbc3d = &function_df7c238a227306;
  function_f24881c00f3afc0f("basic_zombie", 50);
  level thread function_93906a8ed9c0d6f8();

  if(self.name == "racing2") {
    self.config = {
      #var_3d7c36918c1f5733: #"racing_motor", #var_7248206645f57342: getdvarint(@ "hash_dc18f4097ea9f4dc", 115), #maxtime: getdvarint(@ "hash_c1940c497c905c06", 135), #var_308dd2cb207f117f: getdvarint(@ "hash_7c1f81d8588fe6d3", 3), #var_c19085b8da352d56: getdvarint(@ "hash_f2b0b07de297d559", 3), #var_ef21ef6d127fea02: 2
    };
    return;
  }

  var_8d64eaf484601d1f = getdvarint(@ "hash_12202845e7a09a61", 0) == 1 ? #"racing_fps" : #"racing";
  self.config = {
    #var_3d7c36918c1f5733: var_8d64eaf484601d1f, #var_7248206645f57342: getdvarint(@ "hash_c2c8a9a07fb4e0dc", 65), #maxtime: getdvarint(@ "hash_2421421f4bc6a806", 85), #var_308dd2cb207f117f: getdvarint(@ "hash_62cf376f599ad2d3", 5), #var_c19085b8da352d56: getdvarint(@ "hash_553de653b1ce2159", 5)
  };
}

function function_f24881c00f3afc0f(name, weight) {
  if(!isDefined(self.var_e1c0678af171a7c4)) {
    self.var_e1c0678af171a7c4 = [];
  }

  var_fab3abfc27889d5f = spawnStruct();
  var_fab3abfc27889d5f.name = name;
  var_fab3abfc27889d5f.weight = weight;
  self.var_e1c0678af171a7c4[self.var_e1c0678af171a7c4.size] = var_fab3abfc27889d5f;
}

function function_efda273ce793e5e8() {
  while(true) {
    self waittill(#"trigger", ent);

    if(isent(ent) && self function_b0b72d20769d0233()) {
      if(isPlayer(ent)) {
        return ent;
      }

      if(ent vehicle::is_vehicle()) {
        return ent.owner;
      }
    }
  }
}

function function_d79cecd86fe9aca9() {
  self notify(#"hash_c1125608125da5e");
  self endon(#"hash_c1125608125da5e");
  room = self;

  foreach(player in level.players) {
    player thread function_c26e438adcc633cb(room);
  }
}

function function_2db667aebb5ce8b0(var_13711e0aaedb4fef = 1) {
  if(var_13711e0aaedb4fef > 0 && var_13711e0aaedb4fef <= self.checkpoints.size) {
    return self.checkpoints[var_13711e0aaedb4fef - 1];
  }
}

function function_c26e438adcc633cb(room) {
  self notify(#"hash_22741b669929ada4");
  self endon(#"hash_22741b669929ada4");
  level endon(#"bonus_room_expired", #"bonus_room_exit_taken");
  self endon(#"hash_251fe8bfc1831f72", #"death_or_disconnect");
  var_13711e0aaedb4fef = 1;

  for(trigger = room function_2db667aebb5ce8b0(var_13711e0aaedb4fef); trigger; trigger = room function_2db667aebb5ce8b0(var_13711e0aaedb4fef)) {
    trigger triggerenable();
    player = trigger function_efda273ce793e5e8();

    if(player == self) {
      var_6b95443a076acf83 = var_13711e0aaedb4fef == room.checkpoints.size;

      if(var_6b95443a076acf83) {
        var_13711e0aaedb4fef = 1;
        level notify(#"hash_80159d2dceecdcaa", self);
        continue;
      }

      var_13711e0aaedb4fef += 1;
    }
  }
}

function function_f22bdc4ea8b3151d() {
  thread function_894a1475a4cf32a7();
  thread function_98d6b09d2f701a49();
}

function function_894a1475a4cf32a7() {
  while(true) {
    self waittill(#"hash_cd4b7e27f519c92");
    var_ba91c5e2711c9c23 = self.var_6a112e8d04145dd2 + 1 == self.var_c19085b8da352d56;

    if(var_ba91c5e2711c9c23) {
      wait 5;
      var_32f0362dceb3e027 = [];
      var_5609d54fd64109b2 = utility::getStructArray("bonus_" + self.name + "_firework_slope", "targetname");

      foreach(spot in var_5609d54fd64109b2) {
        fx = namespace_b477ed59276103f8::function_574a3236c59da7d8("ztron_racing_finish_sparkler", spot.origin);
        fx thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "bonus_room_completed");
        var_32f0362dceb3e027[var_32f0362dceb3e027.size] = fx;
      }

      self waittill(#"hash_251fe8bfc1831f72", reason);

      if(reason != "complete") {
        foreach(fx in var_32f0362dceb3e027) {
          namespace_b477ed59276103f8::stopfx(fx);
        }
      }

      break;
    }
  }
}

function function_98d6b09d2f701a49() {
  self waittill(#"hash_251fe8bfc1831f72", reason);

  if(reason == "complete") {
    var_32f0362dceb3e027 = [];
    var_235968c1a230fc55 = utility::getStructArray("bonus_" + self.name + "_firework_end", "targetname");

    foreach(spot in var_235968c1a230fc55) {
      fx = namespace_b477ed59276103f8::function_574a3236c59da7d8("ztron_racing_finish_firework", spot.origin);
      fx thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "bonus_room_completed");
      var_32f0362dceb3e027[var_32f0362dceb3e027.size] = fx;
    }
  }
}

function function_5fcc9bda148300e5(reason) {
  self notify(#"hash_7ee0abeb669afd22");
  self endon(#"hash_7ee0abeb669afd22");
  namespace_a9612201fa22447e::function_9e17b295214b44f6();
  self notify(#"hash_251fe8bfc1831f72", reason);
  namespace_52aba2f352ef9408::function_9fc51a12002e4f4f();

  if(reason == "complete") {
    wait 2;
  }

  level thread namespace_bf36a39c10a995db::function_25f69b2b896fd56();
  wait 10;
  self notify(#"room_done");
}

function function_218e5d8f6fa89a92() {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  self endon(#"hash_251fe8bfc1831f72");
  var_6f6b352605192da8 = getdvarint(@ "hash_1d4dba36bfcaca1a", 1);
  var_6060c4b5870217c6 = [];

  while(true) {
    level waittill(#"hash_80159d2dceecdcaa", player);
    player playSound("evt_ztron_moto_lap_complete");
    player function_4a181a7d350c37a6(self);
    player function_e43c9d934f4e2372(var_6f6b352605192da8);

    if(player.ztron.var_d3035cf6583e04fb > self.var_6a112e8d04145dd2) {
      self.var_6a112e8d04145dd2 = player.ztron.var_d3035cf6583e04fb;
      self notify(#"hash_cd4b7e27f519c92");
      function_c58c62ed2d45a66a(self.var_6a112e8d04145dd2, self.var_c19085b8da352d56);
    }

    if(!var_6060c4b5870217c6[self.var_6a112e8d04145dd2]) {
      function_cd5774363154c247(getdvarint(@ "hash_84c35813e76776b4", 4));
      var_6060c4b5870217c6[self.var_6a112e8d04145dd2] = 1;
    }

    if(self.var_6a112e8d04145dd2 >= self.var_c19085b8da352d56) {
      namespace_c6844df2197438db::function_877f67a87f79e14d("race_win");
      thread function_66e839ff0d760b56(player);
      thread function_738dba8133e3697c(player);
      thread function_5fcc9bda148300e5("complete");
      break;
    }
  }
}

function function_bd3a5142e2a2e9d6(var_d7c0643926904bfe, chance = 30) {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  self endon(#"hash_251fe8bfc1831f72");
  var_c20e37b31199d027 = getdvarint(@ "hash_62ca61192f4b2e17", 50);

  while(true) {
    wait randomfloatrange(5, 10);
    function_a826c35ecc42c6f4(var_d7c0643926904bfe);
    var_410cf583d632eec7 = self.var_117137ae9dce540c;

    if(!isDefined(var_410cf583d632eec7)) {
      continue;
    }

    roll = randomint(100);
    currentenemy = namespace_52aba2f352ef9408::function_cdd411b0cc1f9d80().size;

    if(currentenemy >= self.var_1cc61434ff08a13e) {
      continue;
    }

    if(roll < chance) {
      namespace_9b1aa3bb57fcf203::debugmsg("spawnEnemyAtSpot " + var_d7c0643926904bfe.var_a627b2efd7f2bc9c);
      ai = namespace_652a29c8f9370278::function_acee91c445fafd29(var_410cf583d632eec7, var_d7c0643926904bfe.origin, undefined, undefined, 1, 1);

      if(isDefined(ai)) {
        ai.var_c837be1b82645ee5 = 1;
        ai.var_d910b0444df26d0a = (0, 0, 64);
        ai.var_d1da80fea1e9d5b7 = 80000;
        ai.ignoreall = randomint(100) < var_c20e37b31199d027;
        ai animmode("normal");
      }
    }
  }
}

function function_a826c35ecc42c6f4(var_d7c0643926904bfe) {
  totalweight = 0;

  foreach(var_fab3abfc27889d5f in self.var_e1c0678af171a7c4) {
    totalweight += var_fab3abfc27889d5f.weight;
  }

  var_333494b95e5cb965 = randomint(totalweight);
  sumweight = 0;

  foreach(var_fab3abfc27889d5f in self.var_e1c0678af171a7c4) {
    sumweight += var_fab3abfc27889d5f.weight;

    if(var_333494b95e5cb965 <= sumweight) {
      var_d7c0643926904bfe.var_a627b2efd7f2bc9c = var_fab3abfc27889d5f.name;
      break;
    }
  }
}

function function_eefa07785c38ef3d() {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  self endon(#"hash_251fe8bfc1831f72");
  self waittill(#"hash_cd4b7e27f519c92");

  foreach(var_d7c0643926904bfe in self.var_f53dcf1cbea71eaa) {
    thread function_bd3a5142e2a2e9d6(var_d7c0643926904bfe);
  }
}

function function_cfae50a88e8c42f5() {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  self endon(#"hash_251fe8bfc1831f72");
  level waittill(#"hash_a41416bce603e07");
  var_8260f0f996dc9927 = self.var_cc880e54222672c2;

  foreach(point in var_8260f0f996dc9927) {
    ref = point.script_label;

    if(issubstr(ref, "gem")) {
      point.var_44d31ed2976857d5 = 2;
    }
  }

  namespace_bf36a39c10a995db::function_6607be6e510e8f54(var_8260f0f996dc9927);

  while(true) {
    self waittill(#"hash_cd4b7e27f519c92");
    wait 5;
    namespace_bf36a39c10a995db::function_6607be6e510e8f54(var_8260f0f996dc9927);
  }
}

function function_66e839ff0d760b56(player) {
  player endon(#"disconnect");
  player waittill(#"round_begin");
  player.ztron.var_5ef717c9a93891c3 = 1;
  item = player namespace_bf36a39c10a995db::function_d2dd7af394ebdbdd("scripted_weapon_sat_lm_ztronjetgun");
  item utility::waittill_any("item_bombed", "death");
  player utility::waittill_any_timeout(0.5, "new_weapon_pack");
  player.ztron.var_41622d4a61117eb5 = % "hash_7b269d83e9f2bfac";
  player thread namespace_5dacfe5e65973b06::function_a805ab71bab33406("round_over");
  player waittill(#"round_over");
  player.ztron.var_5ef717c9a93891c3 = 0;
}

function function_93906a8ed9c0d6f8() {
  self notify(#"hash_710a14d3e7c5ae25");
  self endon(#"hash_710a14d3e7c5ae25");
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  level.ztron.var_ba63d1919e189979 = [0, 0, 0, 0, 0, 0];
  assert(level.ztron.var_ba63d1919e189979.size == 6);
  idx = 0;
  var_f4b90dca76c03c6 = 0;

  while(true) {
    level waittill(#"hash_a5e05e14886b4ce3");
    var_a55dcc72b40ae14b = gettime();
    level.ztron.var_ba63d1919e189979[idx] = (var_a55dcc72b40ae14b - var_f4b90dca76c03c6) / 1000;
    var_f4b90dca76c03c6 = var_a55dcc72b40ae14b;
    idx = (idx + 1) % 6;
  }
}

function function_2d0e72355efa5110() {
  var_ac0a4814166d8fe5 = 0;
  var_d29ad8be341522be = 0;

  for(i = 0; i < 6; i++) {
    if(level.ztron.var_ba63d1919e189979[i] > 0) {
      var_d29ad8be341522be += level.ztron.var_ba63d1919e189979[i];
      var_ac0a4814166d8fe5++;
    }
  }

  if(var_ac0a4814166d8fe5 == 0) {
    return true;
  }

  avg = var_d29ad8be341522be / var_ac0a4814166d8fe5;
  namespace_9b1aa3bb57fcf203::debugmsg("Redins Clock Credit avg is:" + avg);
  return avg > 2.5;
}

function function_6ed4bb386145f46(params) {
  playerattacker = namespace_52aba2f352ef9408::function_da4039e4c338f818(params.eattacker);

  if(isDefined(playerattacker)) {
    playerattacker function_1ad422387c987de4();
    playerattacker function_e43c9d934f4e2372(getdvarint(@ "hash_5a76c996a7068d39", 1));
    room = level.ztron.var_8a9067aa4cd65369;

    if(isDefined(room)) {
      level notify(#"hash_a5e05e14886b4ce3");
      waittillframeend();
      namespace_9b1aa3bb57fcf203::debugmsg("AI was run over");

      if(function_2d0e72355efa5110()) {
        room function_cd5774363154c247(getdvarint(@ "hash_b85bf39310657a34", 1));
        namespace_9b1aa3bb57fcf203::debugmsg("Redins Clock time bonus was given");
      } else {
        namespace_9b1aa3bb57fcf203::debugmsg("Redins Clock time bonus was NOT given");
      }

      if(room.var_e68a8c489de53202 > 0) {
        thread function_4c047b50a640febf(self.origin);
        room.var_e68a8c489de53202--;
        return;
      }

      namespace_9b1aa3bb57fcf203::debugmsg("Coin drop skipped due to too many coins being pulled from AI");
    }
  }
}

function function_3b65527f0d644808(room) {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  room endon(#"hash_251fe8bfc1831f72");
  self.ztron.var_3d071c4fb28f7921 = 0;

  while(true) {
    vehicle = self.ztron.vehicle;

    if(isDefined(vehicle)) {
      var_3d071c4fb28f7921 = 0;

      foreach(decelerateTrigger in room.var_6b503f0963ddfd09) {
        if(vehicle istouching(decelerateTrigger)) {
          var_3d071c4fb28f7921 = 1;
          break;
        }
      }

      if(self.ztron.var_3d071c4fb28f7921 != var_3d071c4fb28f7921) {
        self.ztron.var_3d071c4fb28f7921 = var_3d071c4fb28f7921;
        var_d1cd6c2d8086cdb = "decelerateTrigger";

        if(var_3d071c4fb28f7921) {
          vehicle notify(#"hash_13103ab133cfbea9");
          utility::ent_flag_init("vehicle_change_speed");
          vehicle thread namespace_52aba2f352ef9408::function_5bd5e2f5c01a2138(getdvarfloat(@ "hash_4b6266e48525ccaf", 0.4), 1, var_d1cd6c2d8086cdb);
        } else if(!utility::ent_flag("vehicle_change_speed")) {
          vehicle thread namespace_52aba2f352ef9408::function_5bd5e2f5c01a2138(undefined, 0.5, var_d1cd6c2d8086cdb);
        }
      }
    }

    waitframe();
  }
}

function function_25af042b108dbe76() {
  foreach(player in level.players) {
    player thread function_3b65527f0d644808(self);
  }
}

function function_5c1f11e0a9cb61cc(room) {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  room endon(#"hash_251fe8bfc1831f72");
  var_fff481de2cd633f2 = 10;
  room.var_58594b52ce901c1c = 0;

  var_fff481de2cd633f2 = getdvarfloat(@ "hash_8c0e32744fdd13a4", 10);

  wait var_fff481de2cd633f2;

  if(!room.config.var_ef21ef6d127fea02 && !(getdvarint(@ "hash_12202845e7a09a61", 0) == 1)) {
    level thread namespace_a9612201fa22447e::function_6e791be3702fa2a8("CAMERA_HINT", 0, 10, 1);
  }

  level thread namespace_a9612201fa22447e::function_96897bdfbaa6298b();
  wait 3;
  namespace_a9612201fa22447e::function_d03865600d43ade();
  room.var_58594b52ce901c1c = 1;

  foreach(player in level.players) {
    player namespace_52aba2f352ef9408::fade_in();
  }

  room notify(#"hash_81db7678101ed9de");
  room.var_5aaac6ae7212dcf9 = gettime();
  room function_cd5774363154c247();

  while(true) {
    wait 1;
    curtime = gettime();
    endtime = room function_41d8c7d2489f3868();

    if(curtime >= endtime) {
      namespace_c6844df2197438db::function_877f67a87f79e14d("race_lose");
      namespace_a9612201fa22447e::function_37aad40e39a9fdfe("racing_failed");
      room thread function_5fcc9bda148300e5("timeout");
      break;
    }
  }
}

function function_2cca82c308604e9d(room) {
  level.ztron.var_bcfb9c8ab89ea6e6 = &namespace_a9612201fa22447e::function_767b331f1efd12c9;
  level.ztron.var_51d579634a79a25d = &function_f7a0d2fd496882ba;

  if(room.name == "racing2") {
    level.ztron.var_465e06d2221e50da = &function_b8ca4a67e46eaaa6;
    level.ztron.var_c8e8ffbf87a3fba = &function_903ad0895928478e;
  }

  room.var_c19085b8da352d56 = room function_a934d979987778ee();
  room.maxtime = room function_773e16c0c9b7db9d();
  room.var_5aaac6ae7212dcf9 = 0;
  room.timebonus = 0;
  room.var_6a112e8d04145dd2 = 0;
  room.var_76a1c6d566d98aed = 1;
  room thread function_25af042b108dbe76();
  room thread function_d79cecd86fe9aca9();
  room thread function_218e5d8f6fa89a92();
  room thread function_cfae50a88e8c42f5();
  room thread function_eefa07785c38ef3d();
  room thread function_f22bdc4ea8b3151d();
  level thread function_b45cdc31992c3c(room);
  level callback::add("on_zombie_ai_killed", &function_6ed4bb386145f46);
  level function_dd7e1d9564b05fb6(room);
  namespace_a9612201fa22447e::function_4f292e068db3b5ab();
  namespace_a9612201fa22447e::function_47fba147a5ea5291(room.config.var_3d7c36918c1f5733);
  level waittill(#"hash_9d2492f7742c7564");
  level thread function_5c1f11e0a9cb61cc(room);
}

function function_b45cdc31992c3c(room) {
  result = level utility::waittill_any_return("bonus_room_expired", "ztron_game_is_over", "bonus_room_exit_taken");
  room.var_5aaac6ae7212dcf9 = 0;
  level.ztron.var_bcfb9c8ab89ea6e6 = undefined;
  level.ztron.var_ccad830a7a66e349 = undefined;
  level.ztron.var_51d579634a79a25d = undefined;
  level.ztron.var_465e06d2221e50da = undefined;
  level.ztron.var_c8e8ffbf87a3fba = undefined;
  function_6c5f1efdb7e097f7();
  namespace_a9612201fa22447e::function_44e8216813f94f57();
  namespace_a9612201fa22447e::function_f07e07779189a689();
  level callback::remove("on_zombie_ai_killed", &function_6ed4bb386145f46);

  if(isDefined(self.var_d26649f6e6749ed8)) {
    self.var_d26649f6e6749ed8 triggerdisable();
  }

  if(isDefined(self.var_925d4d195bd3b88b)) {
    self.var_925d4d195bd3b88b triggerdisable();
  }
}

function function_ee38de75db3e903e(room) {
  self notify(#"hash_751999e66974c986");
  self endon(#"hash_751999e66974c986");

  if(isbot(self)) {
    return;
  }

  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  room endon(#"hash_251fe8bfc1831f72");
  player = self;
  player notifyonplayercommand("ztron_racing_input_switch_camera", "+weapnext");

  if(!isDefined(player.ztron.var_a2ffbb8c10b1bfe0)) {
    player.ztron.var_a2ffbb8c10b1bfe0 = 0;
  }

  while(true) {
    player waittill(#"ztron_racing_input_switch_camera");
    currenttime = gettime();

    if(currenttime - player.ztron.var_a2ffbb8c10b1bfe0 > room.var_6b2a50c8a5ac28ec) {
      player.ztron.var_a2ffbb8c10b1bfe0 = currenttime;
      player function_d326597589d919cb(room);
    }

    waitframe();
  }
}

function function_d326597589d919cb(room, camera) {
  if(isDefined(room.config.var_ef21ef6d127fea02)) {
    camera = room.config.var_ef21ef6d127fea02;
  } else if(!isDefined(camera)) {
    if(!isDefined(self.ztron.var_e32ccb5e3fd5e60f)) {
      camera = 0;
    } else {
      camera = self.ztron.var_e32ccb5e3fd5e60f + 1;

      if(camera > 2) {
        camera = 0;
      }
    }
  }

  self.ztron.var_e32ccb5e3fd5e60f = camera;

  if(camera == 0) {
    namespace_50e888b3bf11cfc3::function_79d64be315aa51c9(5);
    return;
  }

  if(camera == 1) {
    namespace_50e888b3bf11cfc3::function_e53bf7020d2f155d(4);
    return;
  }

  if(camera == 2) {
    namespace_50e888b3bf11cfc3::function_79d64be315aa51c9(4);

    if(self.ztron.var_6c9316880701de57) {
      self.ztron.var_6c9316880701de57 = 0;
      thread function_15e447a2584c3c16();
    }
  }
}

function function_15e447a2584c3c16() {
  if(!isDefined(self)) {
    return;
  }

  playerforward = anglesToForward(self.angles);
  targetpos = self.origin + playerforward * 295 + (0, 0, 20);
  var_4a7abb2df607f5ef = spawn("script_model", targetpos);
  var_4a7abb2df607f5ef setModel("tag_origin");
  self function_2c809dbea97c1579(var_4a7abb2df607f5ef);
  wait 1;

  if(self) {
    self function_2c809dbea97c1579();
  }

  var_4a7abb2df607f5ef delete();
}

function function_ee029d5797912179(player) {
  player thread function_ee38de75db3e903e(self);
}

function private function_7b917bdc574e77b4(inflictor, attacker, damage, dflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, attachtagname, partname, eventid) {}

function private function_7c25e6fd0125dd67() {
  if(self.name == "racing2") {
    return "ztron_motorcycle";
  }

  return "ztron_sat_firefly_pluto";
}

function private function_e32a3100b40e562(room) {
  self notify(#"hash_82b3e5f3dc7f464f");
  self endon(#"hash_82b3e5f3dc7f464f");
  self endon(#"disconnect");
  vehicleref = room function_7c25e6fd0125dd67();
  thread namespace_bf36a39c10a995db::function_bdebc9f850639d13(vehicleref);
  self waittill(#"vehicle_enter", vehicle);
  self.ztron.var_6c9316880701de57 = 1;
  vehicle.damagecallback = &function_7b917bdc574e77b4;
  thread function_929a0d20e8ad318f();
}

function private function_e5da3a2f36c44024() {
  self notify(#"hash_1fd9512c2da55af1");
  self endon(#"hash_1fd9512c2da55af1");
  self endon(#"disconnect");
  self endon(#"laststand");
  self endon(#"death");
  wait 1;
  namespace_3d206415c2287a2b::function_45920a7a5797b159();
}

function function_929a0d20e8ad318f() {
  self notify(#"hash_70d6a194c53c765d");
  self endon(#"hash_70d6a194c53c765d");
  vehicle = self.ztron.vehicle;
  vehicle endon(#"death", #"vehicle_exit");
  function_3c89c110a80d86fd();

  while(vehicle) {
    vehicle waittill(#"hash_bb79d9019a5cc3bb");
    vehicle playSound("evt_ztron_moto_boost_engaged");
    function_3c89c110a80d86fd();

    if(self.var_1bf50acd54cd5bf6) {
      function_e43c9d934f4e2372();
    }
  }
}

function function_df7c238a227306(room) {
  room.var_e68a8c489de53202 = getdvarint(@ "hash_7d4040f40083170a", 50);
  thread function_9e6261cf71706fe3(room);

  foreach(player in level.players) {
    player val::set("bonus_room_racing", "vehicle_exit", 0);
    player val::set("bonus_room_racing", "vehicle_seat_switch", 0);
    player.ztron.var_8a46e28ad02229a8 = 1;
    player thread function_e32a3100b40e562(room);
    player thread function_e5da3a2f36c44024();
    player function_d326597589d919cb(room, 0);
    player namespace_50e888b3bf11cfc3::function_1873609edbd36982();
    player.ztron.var_d3035cf6583e04fb = 0;
    player.ztron.var_64b82f77cc71cbb = getdvarint(@ "hash_27a87455409fb7a5", 3);
    player.ztron.var_f1dedafb1b347117 = 0;
    player.ztron.var_cfe773ca48833d0c = 0;
    player.ztron.var_c39d24cfdc84189a = 0;
    player.ztron.var_8a9067aa4cd65369 = room;
    player function_c2d179ec3b8ec13(room);
    room function_ee029d5797912179(player);
  }
}

function function_9e6261cf71706fe3(room) {
  result = level utility::waittill_any_return("bonus_room_expired", "bonus_room_exit_taken");

  foreach(player in level.players) {
    player val::reset_all("bonus_room_racing");
    player namespace_50e888b3bf11cfc3::function_e53bf7020d2f155d(0);
    player namespace_50e888b3bf11cfc3::function_9d2ce447580a6290();
    player notify(#"hash_f3a9ebdebe8462ce");
    player.ztron.var_68bd5f2934f99c7e = 0;
    player.ztron.var_d3035cf6583e04fb = undefined;
    player.ztron.var_f1dedafb1b347117 = undefined;
    player.ztron.var_64b82f77cc71cbb = undefined;
    player.ztron.var_cfe773ca48833d0c = undefined;
    player.ztron.var_c39d24cfdc84189a = undefined;
    player.ztron.var_8a9067aa4cd65369 = undefined;

    if(!isbot(player)) {
      player notifyonplayercommandremove("ztron_racing_input_booster", "+gostand");
      player notifyonplayercommandremove("ztron_racing_input_switch_camera", "+weapnext");
    }
  }
}

function private function_c58c62ed2d45a66a(var_cfffa56f6d85dbb6, var_c19085b8da352d56) {
  if(var_cfffa56f6d85dbb6 == var_c19085b8da352d56 - 1) {
    namespace_a9612201fa22447e::function_37aad40e39a9fdfe("racing_last_lap");
  }
}

function private function_738dba8133e3697c(var_5fef21b1cd5936d0) {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  namespace_a9612201fa22447e::function_16f36d279c740aa(var_5fef21b1cd5936d0);
  wait 5;
  namespace_a9612201fa22447e::function_37aad40e39a9fdfe("racing_complete");
}

function private function_dd7e1d9564b05fb6(room) {
  var_a9fd009c96fde6fc = {};
  var_a9fd009c96fde6fc.var_c19085b8da352d56 = room.var_c19085b8da352d56;
  var_a9fd009c96fde6fc.var_b91cda526e6e2023 = room.maxtime;
  var_a9fd009c96fde6fc.var_6f328661d639ec04 = getdvarint(@ "hash_27a87455409fb7a5", 3);
  namespace_a9612201fa22447e::function_6447749c19d2e5ac(var_a9fd009c96fde6fc);
}

function private function_c2d179ec3b8ec13(room) {
  namespace_a9612201fa22447e::function_f262d9b2b1d0c583(room.var_c19085b8da352d56 - self.ztron.var_d3035cf6583e04fb);
  namespace_a9612201fa22447e::function_3ff205a35de1fb9d(self.ztron.var_f1dedafb1b347117);
  namespace_a9612201fa22447e::function_2c4a59567887a7dc(self.ztron.var_c39d24cfdc84189a);
}

function private function_4a181a7d350c37a6(room, var_cfffa56f6d85dbb6 = 1) {
  if(isDefined(self.ztron.var_d3035cf6583e04fb)) {
    self.ztron.var_d3035cf6583e04fb += var_cfffa56f6d85dbb6;
    namespace_a9612201fa22447e::function_f262d9b2b1d0c583(room.var_c19085b8da352d56 - self.ztron.var_d3035cf6583e04fb);
  }
}

function private function_3c89c110a80d86fd() {
  vehicle = self.ztron.vehicle;

  if(isDefined(vehicle)) {
    var_879f9c6e1348316e = vehicle function_b7849eea71b4a5ef();
    namespace_a9612201fa22447e::function_30b8cab14b533909(var_879f9c6e1348316e);
  }
}

function private function_e43c9d934f4e2372(var_d4d947f5aca423a4 = 1) {
  vehicle = self.ztron.vehicle;

  if(isDefined(vehicle) && var_d4d947f5aca423a4 > 0) {
    var_879f9c6e1348316e = vehicle function_b7849eea71b4a5ef();
    var_879f9c6e1348316e = int(clamp(var_879f9c6e1348316e + var_d4d947f5aca423a4, 0, self.ztron.var_64b82f77cc71cbb));
    vehicle function_6d2086d31b79dc2b(var_879f9c6e1348316e);
    namespace_a9612201fa22447e::function_30b8cab14b533909(var_879f9c6e1348316e);
  }
}

function private function_1ad422387c987de4(var_128e29d50c05bab9 = 1) {
  if(isDefined(self.ztron.var_f1dedafb1b347117)) {
    self.ztron.var_f1dedafb1b347117 += var_128e29d50c05bab9;
    namespace_a9612201fa22447e::function_3ff205a35de1fb9d(self.ztron.var_f1dedafb1b347117);
  }
}

function private function_a10e79bde51fc2d1(var_f82d724e8912d0e5 = 1) {
  if(isDefined(self.ztron.var_cfe773ca48833d0c)) {
    self.ztron.var_cfe773ca48833d0c += var_f82d724e8912d0e5;
    namespace_a9612201fa22447e::function_2c4a59567887a7dc(self.ztron.var_cfe773ca48833d0c);
  }
}

function private function_d32a11e7bd71f3b6() {
  function_a10e79bde51fc2d1();
}

function private function_96ab8e3b5bca3301(var_f00dce2e4ba82322 = 1) {
  if(isDefined(self.ztron.var_c39d24cfdc84189a)) {
    self.ztron.var_c39d24cfdc84189a += var_f00dce2e4ba82322;
    namespace_a9612201fa22447e::function_2c4a59567887a7dc(self.ztron.var_c39d24cfdc84189a);
  }
}

function private function_f7a0d2fd496882ba() {
  function_a10e79bde51fc2d1();
}

function function_4c047b50a640febf(spot) {
  waittillframeend();
  pos = spot + (0, 0, 30);
  spawnoptions = namespace_bf36a39c10a995db::function_41854e96b8bf4a06(pos);
  var_146b3cf4c45b9232 = 1;
  namespace_bf36a39c10a995db::function_ab394596dd3619f2(level.ztron.var_7833ff35a7f394ec, pos, var_146b3cf4c45b9232, 36, spawnoptions);
}

function private function_41d8c7d2489f3868() {
  return self.var_5aaac6ae7212dcf9 + (self.maxtime + self.timebonus) * 1000;
}

function private function_cd5774363154c247(var_86ad7425cab2578d = 0) {
  self.timebonus += var_86ad7425cab2578d;
  endtimems = function_41d8c7d2489f3868();
  namespace_a9612201fa22447e::function_55784a0916b0cb86(endtimems, var_86ad7425cab2578d);
}

function private function_6c5f1efdb7e097f7() {
  namespace_a9612201fa22447e::function_55784a0916b0cb86(0, 0);
}

function function_86b2a55f469f17db() {
  room = level.ztron.var_8a9067aa4cd65369;

  if(room.checkpoints.size > 0) {
    var_43074bb2945bb0a4 = room.checkpoints[room.checkpoints.size - 1];

    if(isDefined(var_43074bb2945bb0a4)) {
      foreach(player in level.players) {
        player namespace_52aba2f352ef9408::teleport_player(var_43074bb2945bb0a4.origin + (0, 0, 100), player.angles);
      }
    }
  }
}

function function_209bdb2332da4791() {
  foreach(player in level.players) {
    player.var_1bf50acd54cd5bf6 = !player.var_1bf50acd54cd5bf6;
  }
}

function function_5c26b665553a2fec() {
  foreach(player in level.players) {
    level notify(#"hash_80159d2dceecdcaa", player);
    break;
  }
}

function function_a241976322c4a22f() {
  room = level.ztron.var_8a9067aa4cd65369;

  foreach(trigger in room.checkpoints) {
    trigger thread namespace_9b1aa3bb57fcf203::drawtrigger();
  }
}

function function_30e9a25f39ba6d7d() {
  room = level.ztron.var_8a9067aa4cd65369;
  room function_cd5774363154c247(30);
}

function function_ac7ee3673d6e340d() {
  categoryname = namespace_296243f309bcb5e7::function_26fbf99313eff547("<dev string:x24>");
  devgui::function_9082edeb5db93280("<dev string:x2b>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3f>" + categoryname + "<dev string:x4f>", "<dev string:x6c>", &function_86b2a55f469f17db);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3f>" + categoryname + "<dev string:x8e>", "<dev string:xa0>", &function_209bdb2332da4791);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3f>" + categoryname + "<dev string:xb7>", "<dev string:xc7>", &function_5c26b665553a2fec);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3f>" + categoryname + "<dev string:xdc>", "<dev string:xee>", &function_a241976322c4a22f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3f>" + categoryname + "<dev string:x105>", "<dev string:x114>", &function_30e9a25f39ba6d7d);
  devgui::function_77df7fe7dd273e10();
}

# /