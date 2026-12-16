/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_138fa02699d23967.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using script_27f04264fa1bb0cd;
#using script_318bf1750f5608d0;
#using script_31ee2a173f3499b7;
#using scripts\mp\agents\agent_utils.gsc;
#using script_407972ed40797fe5;
#using script_4f9ce8d249a99f4a;
#using script_5151aa1c43d055dc;
#using script_6137b1347e4f3445;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using script_778531fe28c80026;
#using script_79d6ac13cb9dfe42;
#using script_cc7edad3d14d7bf;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;

#namespace namespace_2d7c3917ca8e17d2;

function private autoexec __init__system__() {
  system::register(#"hash_8ea20fc04a2368f", undefined, undefined, &init);
}

function init() {
  thread function_90e8c0a5f12cb527();
}

function function_90e8c0a5f12cb527() {
  level utility::flag_wait("ztron_bonus_room_initialized");
  var_a8d8980c65b4b0de = namespace_296243f309bcb5e7::function_98dedbfc79dc3572("fall_100");
  assert(var_a8d8980c65b4b0de.size < 2, "<dev string:x24>");

  foreach(room in var_a8d8980c65b4b0de) {
    room function_9f9ae744a7cc1720();
    room.var_663f1e39277bee54 = &function_663f1e39277bee54;
    room.var_d822af3942fcbc3d = &function_66773d0d00e71f88;
    room.var_e1b2540e2c81f811 = 1;
    room.var_d4ea8a279b48a561 = 1;
  }
}

function function_663f1e39277bee54(room) {
  room function_4ba2ff1987353f42();
}

function function_9f9ae744a7cc1720() {
  self.var_feda109afe10f2ca = 1;
  self.var_2c90f07c53421d58 = [];
  self.var_d9c0e20ed9673ad6 = utility::getStructArray("bonus_fall_100_player_spawnpoint", "targetname");
  self.var_a53acb964c394742 = utility::getStruct("fall_100_left_top", "targetname").origin;
  self.var_a7e49d2967a4c5fb = utility::getStruct("fall_100_right_bottom", "targetname").origin;
  self.width = abs(self.var_a7e49d2967a4c5fb[1] - self.var_a53acb964c394742[1]);
  self.startpoint = (self.var_a7e49d2967a4c5fb[0] - 35, self.var_a7e49d2967a4c5fb[1], self.var_a53acb964c394742[2] - 100);
  self.var_39875e16dfd92c8f = int((self.startpoint[2] - self.var_a7e49d2967a4c5fb[2]) / 100);
  self.center = (self.var_a7e49d2967a4c5fb - self.var_a53acb964c394742) / 2 + self.var_a53acb964c394742;
  function_ce6353c5c17a5215();
}

function function_4ba2ff1987353f42() {
  self.entities = [];
  self.items = [];
  self.var_76f8bd8247ab508a = [];
  self.currentfloor = 0;
  self.var_a98263abbf823b4a = undefined;
  self.var_76a1c6d566d98aed = 1;
  namespace_52aba2f352ef9408::function_3303f688310cf755();
  level waittill(#"hash_d2ca1213084f29fa");
  level namespace_a9612201fa22447e::function_f5177e090dadd8f4(2);
  namespace_a9612201fa22447e::function_2bea9afab8148cc7(0);
  namespace_52aba2f352ef9408::function_1d3594e656e292e5();

  if(getdvarint(@ "hash_4a96e2b236d93908", 1) == 1) {
    level.ztron.var_d77b8b935a461811 = &function_e353c74adcbccfbe;
  } else {
    level.var_8972cc8b6869f399 = 1;
  }

  level.var_5ac542875a6578d7 = 1;
  level.ztron.var_8f5e1fd3d37076cc = getdvarfloat(@ "hash_9b69ad203cc64371", 1);
  setDvar(@ "hash_9b69ad203cc64371", 1.8);
  level.ztron.var_ffe07d19d8b6c7b = 5;
  level.ztron.var_71e541b75fbd7ce5 = &function_71e541b75fbd7ce5;
  level callback::add(#"player_laststand", &onplayerlaststand);
  setomnvar("topdown_camera_side_scroll", 1);
  level callback::add("on_zombie_ai_killed", &function_36e82b3eaa874d78);
  thread function_c0c2bd4595240498();
  thread function_1bc608c47c2cf062();
  thread function_58dc2242c9ee1517();
  thread function_50cdbd4410e99489();
  level waittill(#"hash_9d2492f7742c7564");
  thread function_c66da980a3899cbc();

  foreach(player in level.players) {
    player allowmovement(0);
    player.ztron.var_54df4fa299d172d2 = 1;
    player thread function_7e637310fbd439e4(self);
    player thread function_efef40449066469b();
  }

  thread function_742e1c516b636b();
  wait 4;
  setomnvar("ui_ztron_fall_hundred_current_state", 0);
  level namespace_c6844df2197438db::function_877f67a87f79e14d("countdown_tick");
  wait 1;
  level namespace_c6844df2197438db::function_877f67a87f79e14d("countdown_tick");
  wait 1;
  level namespace_c6844df2197438db::function_877f67a87f79e14d("countdown_tick");
  wait 1;
  level namespace_c6844df2197438db::function_877f67a87f79e14d("countdown_go");

  foreach(player in level.players) {
    player allowmovement(1);
    player.ztron.var_54df4fa299d172d2 = 0;
  }

  function_b3a11686c427d6eb();
  wait 5;
}

function function_b3a11686c427d6eb() {
  size = (self.width / 2, 100, 5);
  center = self.var_a7e49d2967a4c5fb + (0, self.width * -1 / 2, 0);
  trigger = spawn("trigger_box", center, 0, size, size);
  trigger.angles = vectortoangles(self.var_a7e49d2967a4c5fb - center);
  self.entities[self.entities.size] = trigger;
  self.var_a98263abbf823b4a = trigger;
  trigger thread function_5a148042076b504a(self);

  thread drawtrigger(trigger);
}

function function_58dc2242c9ee1517() {
  result = level utility::waittill_any_return("bonus_room_expired", "ztron_game_is_over");
  function_66773d0d00e71f88(self, 1);
  setDvar(@ "hash_9b69ad203cc64371", level.ztron.var_8f5e1fd3d37076cc ?? 1);
  level callback::remove(#"player_laststand", &onplayerlaststand);
  level callback::remove("on_zombie_ai_killed", &function_36e82b3eaa874d78);
  level.ztron.var_ffe07d19d8b6c7b = undefined;
  level.ztron.var_71e541b75fbd7ce5 = undefined;
  function_de7e2cb89601131c();
  setomnvar("topdown_camera_side_scroll", 0);
  setomnvar("ui_ztron_fall_hundred_current_state", -1);
  namespace_52aba2f352ef9408::function_cec54a2ec89448fa();
  level.var_8972cc8b6869f399 = 0;
  level.var_5ac542875a6578d7 = 0;
  level.ztron.var_d77b8b935a461811 = undefined;
  level namespace_a9612201fa22447e::function_f5177e090dadd8f4(0);
  namespace_a9612201fa22447e::function_2bea9afab8148cc7(1);
}

function function_de7e2cb89601131c() {
  foreach(entity in self.entities) {
    entity delete();
  }

  self.entities = [];

  foreach(item in self.items) {
    thread namespace_bf36a39c10a995db::function_80170eb99c373718(item);
  }

  self.items = [];

  foreach(var_15009f83146529fe in self.var_76f8bd8247ab508a) {
    foreach(platform in var_15009f83146529fe) {
      function_fe9837a915ab4260(platform);
    }
  }

  self.var_76f8bd8247ab508a = [];
}

function onplayerlaststand(params) {
  self notify(#"hash_41b799d6926e0e3b");
  self endon(#"hash_41b799d6926e0e3b");
  self allowmovement(0);
}

function function_71e541b75fbd7ce5() {
  self endon(#"disconnect");
  level endon(#"ztron_game_is_over");
  point = function_a86488ecc763b2a9();
  self setOrigin(point);
  self allowmovement(1);
  waitframe();
  thread namespace_5dacfe5e65973b06::function_5c03f61d421cb3ef(0, point, 0, 0);
}

function function_36e82b3eaa874d78(params) {
  if(isDefined(self.damagetrigger)) {
    self.damagetrigger delete();
    self.damagetrigger = undefined;
  }

  if(isDefined(self.platform)) {
    self.platform.enemy = undefined;
  }

  if(isPlayer(params.eattacker)) {
    room = self.platform.room;
    items = common_item::function_e36125b8d87d8baf(self.droplist ?? "ztron_item_fall_100_basic_zombie_droplist", 1);
    spawnoptions = common_item::function_65c7b093a7001815(self.origin + (0, 0, 35));
    spawnoptions.var_8934e0ace9b7d996 = 0;
    spawnoptions.var_8958d2ace9e03584 = 1;
    spawnoptions.var_d72f168a0f299753 = 0;
    spawnoptions.var_d7522c8a0f500f6d = 5;
    spawnoptions.var_2321e933cbdf46d8 = 0;
    item = namespace_bf36a39c10a995db::spawnitem(items[0], self.origin, 0, spawnoptions);
    self.platform.items[self.platform.items.size] = item;
  }

  thread function_3bcc7e71fb258aa8();
}

function function_3bcc7e71fb258aa8() {
  waitframe();
  corpse = self getcorpseentity();

  if(corpse) {
    corpse delete();
  }
}

function function_a86488ecc763b2a9() {
  room = level.ztron.var_8a9067aa4cd65369;
  var_ad63da734439f53a = function_192b6db187ac7f6d() + -5;

  if(!isDefined(self.var_941bc0ff788230be)) {
    self.var_941bc0ff788230be = var_ad63da734439f53a;
  }

  var_68d38035231c8767 = int(clamp(self.var_941bc0ff788230be - 3, var_ad63da734439f53a + 3, 99));
  var_cc1ae283ad8e6e55 = [];

  for(i = var_68d38035231c8767; i <= room.var_76f8bd8247ab508a.size; i++) {
    var_f203cfee3ce60551 = room.var_76f8bd8247ab508a[i];

    for(j = 0; j < var_f203cfee3ce60551.size; j++) {
      if(var_f203cfee3ce60551[j].issafe) {
        var_cc1ae283ad8e6e55[var_cc1ae283ad8e6e55.size] = j;
      }
    }

    if(var_cc1ae283ad8e6e55.size > 0) {
      var_68d38035231c8767 = i;
      break;
    }
  }

  safepoint = room.var_a98263abbf823b4a.origin;

  if(var_cc1ae283ad8e6e55.size > 0) {
    num = var_cc1ae283ad8e6e55[randomintrange(0, var_cc1ae283ad8e6e55.size)];
    safepoint = room.var_76f8bd8247ab508a[var_68d38035231c8767][num].origin + (0, 0, 0);
  } else {
    assertmsg("<dev string:x47>");
  }

  return safepoint;
}

function function_c0c2bd4595240498() {
  self notify(#"hash_a94acff4fe1fb0ac");
  self endon(#"hash_a94acff4fe1fb0ac");
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");

  while(isDefined(self)) {
    if(function_192b6db187ac7f6d() >= 5) {
      namespace_296243f309bcb5e7::function_9595e8f0926735a4(self);
      return;
    }

    waitframe();
  }
}

function function_efef40449066469b() {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  var_b3436aea225d875 = self.sessionuimemberindex;
  self waittill(#"disconnect");
  setomnvar("ui_ztron_fall_hundred_current_floor_" + var_b3436aea225d875, -1);
  setomnvar("ui_ztron_fall_hundred_rank_" + var_b3436aea225d875, -1);
}

function function_66773d0d00e71f88(room, var_4659d2db90ce8d11 = 0) {
  if(level utility::flag_exist("ztron_game_is_over")) {
    return;
  }

  foreach(player in level.players) {
    player namespace_50e888b3bf11cfc3::function_e53bf7020d2f155d(var_4659d2db90ce8d11 ? 0 : 3);

    if(!var_4659d2db90ce8d11 || !level.ztron.var_74a3707334cfe144) {
      player val::set("topdowncamera", "allow_jump", !var_4659d2db90ce8d11);
      player val::set("topdowncamera", "crouch", !var_4659d2db90ce8d11);
    }

    if(var_4659d2db90ce8d11) {
      if(player.inlaststand && isDefined(level.ztron.var_71e541b75fbd7ce5)) {
        player thread[[level.ztron.var_71e541b75fbd7ce5]]();
      }

      setomnvar("ui_ztron_fall_hundred_current_floor_" + player.sessionuimemberindex, -1);
      setomnvar("ui_ztron_fall_hundred_rank_" + player.sessionuimemberindex, -1);
      player setjumpheightscale(1);
      player setgravityscale(1);
      player.var_72d15d43cd7b22ea = undefined;
      player.var_941bc0ff788230be = undefined;
      player namespace_a9612201fa22447e::function_f7e6c4641e827bf8(0);
      continue;
    }

    setomnvar("ui_ztron_fall_hundred_current_floor_" + player.sessionuimemberindex, 0);
    player setjumpheightscale(5.5);
    player setgravityscale(0.8);
    player namespace_a9612201fa22447e::function_f7e6c4641e827bf8(1);
  }
}

function function_fef95c9e2240b031() {
  rewarddata = undefined;

  foreach(data in self.var_5f0b5fffa15f37bd) {
    if(data.var_bd2525ecaececbb8 == 100) {
      rewarddata = data;
      break;
    }
  }

  if(isDefined(rewarddata)) {
    foreach(data in rewarddata.data) {
      params = spawnStruct();
      params.overridelifetime = 9999;
      params.overrideangles = data.angles;
      params.scale = 1;
      params.var_5325ac948384b241 = 0;

      if(data.var_5d94300d10f1345d) {
        bundlename = namespace_bf36a39c10a995db::function_71e133b37011bee6(data.name);
        item = namespace_bf36a39c10a995db::spawnitem(bundlename, rewarddata.origin + data.relativepos, 0, undefined, params);
        self.items[self.items.size] = item;
      } else {
        if(!isDefined(var_144d371eb3935618)) {
          var_144d371eb3935618 = common_item::function_e36125b8d87d8baf(data.name, 1)[0];
        }

        item = namespace_bf36a39c10a995db::spawnitem(var_144d371eb3935618, rewarddata.origin + data.relativepos, 0, undefined, params);
        self.items[self.items.size] = item;
      }

      function_c88f336792c0efe2(item);
    }
  }
}

function function_5a148042076b504a(room) {
  self endon(#"death");
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");

  while(isDefined(self)) {
    self waittill(#"trigger", ent);

    if(isPlayer(ent) && !player::isinlaststand(ent)) {
      ent.var_941bc0ff788230be = 100;
      setomnvar("ui_ztron_fall_hundred_current_floor_" + ent.sessionuimemberindex, ent.var_941bc0ff788230be);
      room notify(#"hash_ba90110b6362c33a");
      return;
    }
  }
}

function function_20e3c39607338376() {
  self.var_5f0b5fffa15f37bd = utility::getStructArray("fall_100_platform", "targetname");

  foreach(platform in self.var_5f0b5fffa15f37bd) {
    platform.var_bd2525ecaececbb8 = 0;
    platform.var_c8cfbd116f91bf2 = 100;

    if(isDefined(platform.script_parameters)) {
      parameters = strtok(platform.script_parameters, ";");

      if(parameters.size > 0) {
        platform.var_bd2525ecaececbb8 = int(parameters[0]);

        if(parameters.size > 1) {
          platform.var_c8cfbd116f91bf2 = int(parameters[1]);
        }
      }
    }

    targets = utility::getStructArray(platform.target, "targetname");

    foreach(var_7c792fddae2d0fcb in targets) {
      var_5d94300d10f1345d = 1;

      if(var_7c792fddae2d0fcb.script_noteworthy == "item" || var_7c792fddae2d0fcb.script_noteworthy == "list") {
        data = spawnStruct();
        data.relativepos = var_7c792fddae2d0fcb.origin - platform.origin;
        data.name = var_7c792fddae2d0fcb.script_label;
        data.angles = var_7c792fddae2d0fcb.angles;
        data.var_5d94300d10f1345d = var_7c792fddae2d0fcb.script_noteworthy == "item";

        if(!isDefined(platform.data)) {
          platform.data = [];
        }

        platform.data[platform.data.size] = data;
      }
    }
  }
}

function function_492cfb0a83f23298() {
  num = 2;

  if(self.currentfloor > 40) {
    num = randomintrange(2, 4);
  }

  bounds = function_decb653c5689e4ca("sat_zm_ztron_platform_normal");
  halflength = bounds[1];
  var_80c40f3c2c4b386f = self.width / num;
  spawnpoints = [];
  startpoint = self.startpoint + (0, 0, self.currentfloor * -1 * self.var_39875e16dfd92c8f);
  var_495e90f756ea58a4 = [];

  for(i = 0; i < num; i++) {
    start = i * var_80c40f3c2c4b386f + halflength;
    end = (i + 1) * var_80c40f3c2c4b386f - halflength;

    foreach(floor in self.var_76f8bd8247ab508a[self.currentfloor - 1]) {
      range = floor.origin[1] - self.var_a53acb964c394742[1];
      var_3b105ab9d36dd44d = range - halflength;
      var_db6ae1a75c9fcad4 = range + halflength;

      if(!(var_db6ae1a75c9fcad4 < start || var_3b105ab9d36dd44d > end)) {
        var_ad2e9d14c1165ce6 = clamp(var_3b105ab9d36dd44d - start, 0, var_3b105ab9d36dd44d);
        var_ad2e9c14c1165ab3 = clamp(end - var_db6ae1a75c9fcad4, 0, end);

        if(var_ad2e9d14c1165ce6 > var_ad2e9c14c1165ab3) {
          end = start + var_ad2e9d14c1165ce6 - halflength;
          continue;
        }

        start = end - var_ad2e9c14c1165ab3 + halflength;
      }
    }

    if(start >= 0 && end > start) {
      var_495e90f756ea58a4[var_495e90f756ea58a4.size] = randomfloatrange(start, end);
    }
  }

  for(i = 0; i < var_495e90f756ea58a4.size - 1; i++) {
    dist = var_495e90f756ea58a4[i + 1] - var_495e90f756ea58a4[i];

    if(dist < 50 + halflength * 2) {
      var_495e90f756ea58a4[i + 1] = var_495e90f756ea58a4[i] + 50 + halflength * 2;
      continue;
    }

    if(dist > 1000 + halflength * 2) {
      var_495e90f756ea58a4[i + 1] = var_495e90f756ea58a4[i] + 1000 + halflength * 2;
    }
  }

  foreach(range in var_495e90f756ea58a4) {
    spawnpoints[spawnpoints.size] = (startpoint[0], self.var_a53acb964c394742[1] + range, startpoint[2]);
  }

  return spawnpoints;
}

function function_1bc608c47c2cf062() {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  currentheight = self.startpoint[2];

  while(currentheight > self.var_a7e49d2967a4c5fb[2] + self.var_39875e16dfd92c8f && self.currentfloor < 99) {
    self.currentfloor++;
    spawnpoints = function_492cfb0a83f23298();
    var_76f8bd8247ab508a = [];
    var_4846a271a4ea0131 = -1;

    if(spawnpoints.size > 0) {
      if(self.currentfloor % 3 == 0) {
        var_4846a271a4ea0131 = randomintrange(0, spawnpoints.size);
      }
    }

    for(i = 0; i < spawnpoints.size; i++) {
      platform = utility::spawn_model("sat_zm_ztron_platform_normal", spawnpoints[i], (0, 0, 0));
      platform.floor = self.currentfloor;
      platform.room = self;
      var_76f8bd8247ab508a[var_76f8bd8247ab508a.size] = platform;
      issafe = var_4846a271a4ea0131 == i ? 1 : 0;
      var_e2be371fc8ab13de = 4;

      if(self.currentfloor <= 10) {
        var_e2be371fc8ab13de = 0;
      } else if(self.currentfloor <= 20) {
        var_e2be371fc8ab13de = 1;
      } else if(self.currentfloor <= 40) {
        var_e2be371fc8ab13de = 2;
      } else if(self.currentfloor <= 80) {
        var_e2be371fc8ab13de = 3;
      }

      function_8da942c7ea2e2c14(platform, var_e2be371fc8ab13de, issafe);
      waitframe();
    }

    self.var_76f8bd8247ab508a[self.currentfloor] = var_76f8bd8247ab508a;

    foreach(platform in var_76f8bd8247ab508a) {
      if(platform.canmove) {
        targets = function_b770b6610752361d(platform);

        if(!isDefined(targets[0]) || !isDefined(targets[1])) {
          continue;
        }

        thread function_7ba98913c0d2be54(platform, targets[0], targets[1]);
        break;
      }
    }

    currentheight -= self.var_39875e16dfd92c8f;
  }

  function_fef95c9e2240b031();

  thread function_f4c77a981e1c2796();
}

function function_742e1c516b636b() {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  self endon(#"room_done");
  startpos = 0;

  while(true) {
    endpos = max(function_192b6db187ac7f6d() + -5, 0);

    if(endpos >= 0) {
      for(i = startpos; i < endpos; i++) {
        var_13d5cf00acce384b = self.var_76f8bd8247ab508a[i];

        foreach(platform in var_13d5cf00acce384b) {
          function_fe9837a915ab4260(platform);
        }
      }

      startpos = endpos;
    }

    wait 1;
  }
}

function function_ce6353c5c17a5215() {
  function_20e3c39607338376();
  function_e83b7da014fac6c3([30, 70, 70, 70, 70, 100, 100, 100]);
  function_e83b7da014fac6c3([22, 48, 48, 48, 58, 90, 100, 100]);
  function_e83b7da014fac6c3([20, 30, 30, 40, 55, 85, 100, 100]);
  function_e83b7da014fac6c3([20, 30, 45, 55, 65, 85, 95, 100]);
  function_e83b7da014fac6c3([20, 30, 45, 45, 55, 75, 85, 100]);

  foreach(var_218c528a4c50a44d in self.var_218c528a4c50a44d) {
    if(var_218c528a4c50a44d.issafe) {
      self.var_2c90f07c53421d58[self.var_2c90f07c53421d58.size] = var_218c528a4c50a44d;
    }
  }
}

function function_e83b7da014fac6c3(chances) {
  if(!isDefined(self.var_218c528a4c50a44d)) {
    self.var_218c528a4c50a44d = [];
    struct = spawnStruct();
    struct.chance = [];
    struct.func = &function_f2d845115689e541;
    self.var_218c528a4c50a44d[self.var_218c528a4c50a44d.size] = struct;
    struct = spawnStruct();
    struct.chance = [];
    struct.issafe = 1;
    struct.priority = "high";
    struct.func = &function_50fdfcf7abf842af;
    self.var_218c528a4c50a44d[self.var_218c528a4c50a44d.size] = struct;
    struct = spawnStruct();
    struct.chance = [];
    struct.func = &function_dbe50cebe2fefec7;
    self.var_218c528a4c50a44d[self.var_218c528a4c50a44d.size] = struct;
    struct = spawnStruct();
    struct.chance = [];
    struct.func = &function_11cdb353b111e2b6;
    self.var_218c528a4c50a44d[self.var_218c528a4c50a44d.size] = struct;
    struct = spawnStruct();
    struct.chance = [];
    struct.func = &function_5c7854f2c9e5c2e7;
    self.var_218c528a4c50a44d[self.var_218c528a4c50a44d.size] = struct;
    struct = spawnStruct();
    struct.chance = [];
    struct.issafe = 1;
    struct.func = &function_6335ecebf4fd23e7;
    self.var_218c528a4c50a44d[self.var_218c528a4c50a44d.size] = struct;
    struct = spawnStruct();
    struct.chance = [];
    struct.issafe = 1;
    struct.func = &function_c3a78607d759239d;
    self.var_218c528a4c50a44d[self.var_218c528a4c50a44d.size] = struct;
    struct = spawnStruct();
    struct.chance = [];
    struct.func = &function_7b8579d50eac050c;
    self.var_218c528a4c50a44d[self.var_218c528a4c50a44d.size] = struct;
  }

  assert(self.var_218c528a4c50a44d.size == chances.size, "<dev string:x63>");

  for(i = 0; i < self.var_218c528a4c50a44d.size; i++) {
    var_1a33ed1f369c35a5 = self.var_218c528a4c50a44d[i].chance;
    var_1a33ed1f369c35a5[var_1a33ed1f369c35a5.size] = chances[i];
    self.var_218c528a4c50a44d[i].chance = var_1a33ed1f369c35a5;
  }
}

function function_8da942c7ea2e2c14(platform, var_e2be371fc8ab13de, issafe = 0) {
  if(issafe && self.var_2c90f07c53421d58.size > 0) {
    var_218c528a4c50a44d = undefined;

    if(self.currentfloor >= 40) {
      for(i = 0; i < self.var_2c90f07c53421d58.size; i++) {
        if(self.var_2c90f07c53421d58[i].priority == "high") {
          var_218c528a4c50a44d = self.var_2c90f07c53421d58[i];
          break;
        }
      }
    } else {
      var_218c528a4c50a44d = self.var_2c90f07c53421d58[randomintrange(0, self.var_2c90f07c53421d58.size)];
    }

    self thread[[var_218c528a4c50a44d.func]](platform);
    return;
  }

  num = randomint(100);

  for(i = 0; i < self.var_218c528a4c50a44d.size; i++) {
    if(num < self.var_218c528a4c50a44d[i].chance[var_e2be371fc8ab13de]) {
      self thread[[self.var_218c528a4c50a44d[i].func]](platform);
      return;
    }
  }
}

function function_fe9837a915ab4260(platform) {
  if(isDefined(platform.enemy)) {
    if(isDefined(platform.enemy.damagetrigger)) {
      platform.enemy.damagetrigger delete();
      platform.enemy.damagetrigger = undefined;
    }

    platform.enemy agent_utils::despawnagent();
    platform.enemy = undefined;
  }

  if(isDefined(platform.items)) {
    foreach(item in platform.items) {
      thread namespace_bf36a39c10a995db::function_80170eb99c373718(item);
    }
  }

  if(isDefined(platform.traps)) {
    foreach(ent in platform.traps) {
      if(isstruct(ent)) {
        ent notify(#"destroy_hazard");
        continue;
      }

      if(isent(ent)) {
        ent delete();
      }
    }
  }

  if(isDefined(platform)) {
    platform delete();
  }
}

function function_11cdb353b111e2b6(platform) {
  var_470df22945e7701d = undefined;
  droplist = undefined;
  var_70c4c74d6049e5f2 = 0;
  platform.items = [];

  if(platform.floor < 40) {
    var_70c4c74d6049e5f2 = 10;
  } else if(platform.floor < 60) {
    var_70c4c74d6049e5f2 = 40;
  } else {
    var_70c4c74d6049e5f2 = 80;
  }

  num = randomintrange(0, 100);

  if(num <= var_70c4c74d6049e5f2) {
    var_470df22945e7701d = "light_armored_zombie";
    droplist = "ztron_item_fall_100_light_armored_zombie_droplist";
  } else {
    var_470df22945e7701d = "basic_zombie";
    droplist = "ztron_item_fall_100_basic_zombie_droplist";
  }

  var_d91670033bbce75 = namespace_652a29c8f9370278::function_96eea0d09d5640d1(var_470df22945e7701d);
  enemy = namespace_652a29c8f9370278::function_77e1bf43b991b4a(var_d91670033bbce75, 1, platform.origin + (-7, utility::cointoss() ? 45 : -45, 10), 0, undefined, undefined, undefined, undefined, undefined, undefined, 1, 1);

  if(!isDefined(enemy)) {
    return;
  }

  enemy.droplist = droplist;
  enemy.ignoreall = 1;
  bounds = enemy getboundshalfsize();
  damagetrigger = spawn("trigger_radius", enemy.origin, 0, bounds[0], bounds[2] * 2);
  damagetrigger enablelinkTo();
  damagetrigger linkTo(enemy);
  enemy.damagetrigger = damagetrigger;
  enemy.platform = platform;
  damagetrigger thread function_b57d268d1742622c();

  enemy thread drawtrigger(damagetrigger);

  platform.enemy = enemy;
}

function function_6335ecebf4fd23e7(platform) {
  platform.issafe = 1;

  if(platform.floor > 20) {
    platform.canmove = 1;
  }
}

function function_b770b6610752361d(platform, left, right) {
  var_f4d687d01ee96320 = function_decb653c5689e4ca("sat_zm_ztron_platform_normal");
  contentsoverride = trace::create_contents(0, 0, 0, 0, 1, 0, 0, 0, 1);
  lefttrace = trace::sphere_trace(platform.origin, platform.origin + (0, -800, 0), 5, platform, contentsoverride);

  if(isDefined(lefttrace["entity"])) {
    left = lefttrace["entity"].origin + (0, var_f4d687d01ee96320[1] * 2, 0);
  } else {
    left = (platform.origin[0], self.var_a53acb964c394742[1] + var_f4d687d01ee96320[1], platform.origin[2]);
  }

  if(platform.origin[1] - left[1] < 30 || platform.origin[1] - left[1] > 500) {
    left = undefined;
  }

  righttrace = trace::sphere_trace(platform.origin, platform.origin + (0, 800, 0), 5, platform, contentsoverride);

  if(isDefined(righttrace["entity"])) {
    right = righttrace["entity"].origin - (0, var_f4d687d01ee96320[1] * 2, 0);
  } else {
    right = (platform.origin[0], self.var_a7e49d2967a4c5fb[1] - var_f4d687d01ee96320[1], platform.origin[2]);
  }

  if(right[1] - platform.origin[1] < 30 || right[1] - platform.origin[1] > 500) {
    right = undefined;
  }

  return [left, right];
}

function function_7ba98913c0d2be54(platform, left, right) {
  platform endon(#"death");
  wait randomint(3);
  target = utility::cointoss() ? left : right;
  var_6fb4b62204ebf335 = 1;

  while(isDefined(platform)) {
    time = randomintrange(4, 7);

    if(var_6fb4b62204ebf335) {
      time = randomintrange(3, 5);
      var_6fb4b62204ebf335 = 0;
    }

    platform moveTo(target, time);
    wait time + randomintrange(1, 3);
    target = target == left ? right : left;
  }
}

function function_f2d845115689e541(platform) {
  platform setModel("sat_zm_ztron_platform_dmg");
  platform.isbroken = 1;
  platform.issafe = 0;
  platform.canmove = 0;
  var_7089410b4e99793d = self.currentfloor >= 20 && randomintrange(0, 100) > 60 || self.currentfloor > 60;

  if(var_7089410b4e99793d) {
    function_50fdfcf7abf842af(platform);
  }
}

function function_8adc4846bf5c0c7d(platform, var_5f0b5fffa15f37bd) {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  self endon(#"room_done");

  foreach(data in var_5f0b5fffa15f37bd) {
    if(!isDefined(platform)) {
      return;
    }

    item = undefined;
    params = spawnStruct();
    params.overridelifetime = 9999;
    params.scale = 1;
    params.var_5325ac948384b241 = 0;
    params.overrideangles = data.angles;

    if(data.var_5d94300d10f1345d) {
      bundlename = namespace_bf36a39c10a995db::function_71e133b37011bee6(data.name);
      item = namespace_bf36a39c10a995db::spawnitem(bundlename, platform.origin + data.relativepos, 0, undefined, params);
      platform.items[platform.items.size] = item;
    } else {
      if(!isDefined(var_144d371eb3935618)) {
        var_144d371eb3935618 = common_item::function_e36125b8d87d8baf(data.name, 1)[0];
      }

      item = namespace_bf36a39c10a995db::spawnitem(var_144d371eb3935618, platform.origin + data.relativepos, 0, undefined, params);
      platform.items[platform.items.size] = item;
    }

    function_c88f336792c0efe2(item);

    waitframe();
  }
}

function function_50fdfcf7abf842af(platform) {
  platform.issafe = platform.issafe ?? 1;
  platform.canmove = platform.canmove ?? 1;
  platform.items = [];
  var_3a8f01edb92fba6c = [];

  foreach(data in self.var_5f0b5fffa15f37bd) {
    if(self.currentfloor >= data.var_bd2525ecaececbb8 && self.currentfloor <= data.var_c8cfbd116f91bf2) {
      var_3a8f01edb92fba6c[var_3a8f01edb92fba6c.size] = data;
    }
  }

  if(var_3a8f01edb92fba6c.size == 0) {
    return;
  }

  var_5f0b5fffa15f37bd = var_3a8f01edb92fba6c[randomintrange(0, var_3a8f01edb92fba6c.size)].data;
  thread function_8adc4846bf5c0c7d(platform, var_5f0b5fffa15f37bd);
}

function function_dbe50cebe2fefec7(platform) {
  var_f4d687d01ee96320 = function_decb653c5689e4ca("sat_zm_ztron_platform_normal");
  var_ee914a8ab3927ad9 = function_decb653c5689e4ca("sat_zm_ztron_props_pungi_sticks");
  platform.traps = [];
  randomnumber = randomint(100);

  if(randomnumber >= 60) {
    pos = (platform.origin[0], platform.origin[1] - var_f4d687d01ee96320[1] + var_ee914a8ab3927ad9[1] + 5, platform.origin[2] + 10);
  } else {
    pos = (platform.origin[0], platform.origin[1] + var_f4d687d01ee96320[1] - var_ee914a8ab3927ad9[1], platform.origin[2] + 10);
  }

  spike = utility::spawn_model("sat_zm_ztron_props_pungi_sticks", pos);
  platform.traps[platform.traps.size] = spike;
  self.entities[self.entities.size] = spike;
  trigger = spawn("trigger_box", pos + (0, 0, 20), 0, var_ee914a8ab3927ad9, var_ee914a8ab3927ad9);

  if(isDefined(trigger)) {
    trigger thread function_91e092f9e9cb6afd();
    platform.traps[platform.traps.size] = trigger;
    self.entities[self.entities.size] = trigger;

    thread drawtrigger(trigger);
  }
}

function function_7b8579d50eac050c(platform) {
  trap = spawnStruct();
  trap.trigger_height = 100;
  namespace_350e41717c58f4d1::function_26b48882ff839ed7(trap, 0, platform.origin + (-25, 0, 0), (0, 0, 0));
  platform.traps = [];
  platform.traps[platform.traps.size] = trap;
  platform.issafe = 0;
  platform.canmove = 0;
  var_7089410b4e99793d = self.currentfloor >= 20 && randomintrange(0, 100) > 60 || self.currentfloor > 60;

  if(var_7089410b4e99793d) {
    function_50fdfcf7abf842af(platform);
  }
}

function function_5c7854f2c9e5c2e7(platform) {
  platform setModel("sat_zm_ztron_platform_spring");
  trap = spawnStruct();
  trap.origin = platform.origin + (10, 0, 0);
  trap.script_parameters = "velocity;0;0;450";
  trap.script_model = platform;
  trap.angles = (0, 0, 0);
  trap.triggerradius = 64;
  trap.triggerheight = 10;
  var_30e71bcd26a1f3eb = namespace_47c07e1713f6efbc::function_2d48b73f18001723(trap);
  platform.traps = [];
  platform.traps[platform.traps.size] = trap;
  params = spawnStruct();
  params.overridelifetime = 9999;
  params.scale = 1;
  params.var_5325ac948384b241 = 0;
  items = common_item::function_e36125b8d87d8baf("ztron_item_fall_100_powerups_spawnlist", 1);
  item = namespace_bf36a39c10a995db::spawnitem(items[0], platform.origin + (0, 0, self.var_39875e16dfd92c8f + 50), 0, undefined, params);
  platform.items = [];
  platform.items[platform.items.size] = item;
}

function function_c3a78607d759239d(platform) {
  platform setModel("sat_zm_ztron_platform_ice");
  platform.issafe = 1;
  platform.canmove = 1;
  var_7089410b4e99793d = randomintrange(0, 100) > 75;

  if(var_7089410b4e99793d) {
    function_50fdfcf7abf842af(platform);
  }
}

function function_50cdbd4410e99489() {
  self notify(#"hash_c43f6e8694294911");
  self endon(#"hash_c43f6e8694294911");
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  self waittill(#"hash_ba90110b6362c33a");
  EarlyExit = getomnvar("ui_ztron_fall_hundred_current_state") != 2;
  setomnvar("ui_ztron_fall_hundred_current_state", 1);
  var_e597c42e4b3e2137 = [];

  foreach(player in level.players) {
    rankinfo = {
      #player: player, #floor: player.var_941bc0ff788230be
    };
    var_e597c42e4b3e2137[var_e597c42e4b3e2137.size] = rankinfo;
  }

  var_e597c42e4b3e2137 = arraysort(var_e597c42e4b3e2137, undefined, &function_14d6c5bd6383da2b);

  for(i = 0; i < var_e597c42e4b3e2137.size; i++) {
    if(i > 3) {
      break;
    }

    player = var_e597c42e4b3e2137[i].player;

    if(isDefined(player)) {
      setomnvar("ui_ztron_fall_hundred_rank_" + player.sessionuimemberindex, i + 1);
    }
  }

  if(EarlyExit) {
    wait 20;
    self.exit notify(#"trigger");
  }
}

function private function_14d6c5bd6383da2b(var_dce4d3847abb0223, var_dce4d4847abb0456) {
  return var_dce4d3847abb0223.floor > var_dce4d4847abb0456.floor;
}

function function_c66da980a3899cbc() {
  self notify(#"hash_82b1dafb8d1890e0");
  self endon(#"hash_82b1dafb8d1890e0");
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");

  if(isDefined(self.timeout)) {
    waitingtime = clamp(self.timeout - 20, 0, self.timeout);
    wait waitingtime;

    if(getomnvar("ui_ztron_fall_hundred_current_state") != 1) {
      setomnvar("ui_ztron_fall_hundred_current_state", 2);
    }
  }
}

function function_1b720d070a163cd8(room) {
  self notify(#"hash_f2ff0588682c5c4e");
  self endon(#"hash_f2ff0588682c5c4e");
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  waittime = self.floor >= 50 ? 0.5 : 0.7;
  wait waittime;

  if(isDefined(self)) {
    forwardvec = room.var_a7e49d2967a4c5fb - room.var_a53acb964c394742;
    forwardvec = (forwardvec[0], forwardvec[1], 0);
    playFX(utility::getfx("ztron_fall_hundred_broken_platform"), self.origin, forwardvec);
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_fragile_platform_broken", self.origin);
    self delete();
  }
}

function function_7e637310fbd439e4(room) {
  self notify(#"hash_da3b3a54ddf87177");
  self endon(#"hash_da3b3a54ddf87177");
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  self endon(#"disconnect");
  self.var_941bc0ff788230be = 0;

  while(true) {
    waittillframeend();
    pos = self.origin + (0, 0, -5);
    contentsoverride = trace::create_contents(0, 0, 0, 0, 1, 0, 0, 0, 1);
    trace = trace::sphere_trace(self.origin, pos, 10, undefined, contentsoverride, 1, 1);
    ent = trace["entity"];

    if(isDefined(ent.floor)) {
      if(ent.isbroken && !ent.deleted) {
        ent.deleted = 1;
        ent thread function_1b720d070a163cd8(room);
      }

      if(ent.floor > self.var_941bc0ff788230be) {
        self.var_941bc0ff788230be = ent.floor;
        setomnvar("ui_ztron_fall_hundred_current_floor_" + self.sessionuimemberindex, self.var_941bc0ff788230be);
        score = self.var_941bc0ff788230be == 100 ? 10000 : 1000;
        namespace_bb872699c4855b6e::function_785f67d24e19bb27(score, #"hash_fc1df321f42d397");
      }
    }

    waitframe();
  }
}

function function_91e092f9e9cb6afd() {
  self notify(#"hash_7a9e083141d63ab0");
  self endon(#"hash_7a9e083141d63ab0");
  self endon(#"death");
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");

  while(isDefined(self)) {
    self waittill(#"trigger", ent);

    if(ent.var_3729e99427f12e73) {
      continue;
    }

    if(isPlayer(ent)) {
      ent dodamage(50, ent.origin, undefined, self, "MOD_IMPACT");
    }
  }
}

function function_b57d268d1742622c() {
  self notify(#"hash_4095ef4e009b624a");
  self endon(#"hash_4095ef4e009b624a");
  self endon(#"death");
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");

  while(isDefined(self)) {
    self waittill(#"trigger", ent);

    if(isPlayer(ent)) {
      ent dodamage(50, ent.origin, undefined, self, "MOD_IMPACT");
    }
  }
}

function private drawtrigger(trigger) {
  if(getdvarint(@ "hash_a22ca77838e630be", 0)) {
    level endon(#"ztron_game_is_over");
    level endon(#"bonus_room_expired");
    level endon(#"bonus_room_exit_taken");

    while(isDefined(trigger)) {
      drawtrigger(trigger, (0, 1, 0), 0, 0, 0, (0, 1, 0));
      waitframe();
    }
  }
}

function function_192b6db187ac7f6d() {
  var_ad63da734439f53a = 100;
  var_9a14b4abf1281fa3 = 0;

  foreach(player in level.players) {
    if(isDefined(player.var_941bc0ff788230be)) {
      var_9a14b4abf1281fa3 = 1;

      if(player.var_941bc0ff788230be < var_ad63da734439f53a) {
        var_ad63da734439f53a = player.var_941bc0ff788230be;
      }
    }
  }

  return var_9a14b4abf1281fa3 ? var_ad63da734439f53a : 0;
}

function function_e353c74adcbccfbe(idamage) {
  var_77eacb1a09c7953b = idamage * 0.45;

  if(var_77eacb1a09c7953b < 40) {
    var_77eacb1a09c7953b = 0;
  }

  return var_77eacb1a09c7953b;
}

function private function_c88f336792c0efe2(item) {
  if(!isDefined(self.var_bf1d7710e857cb90)) {
    self.var_bf1d7710e857cb90 = [];
  }

  if(item) {
    if(!isDefined(self.var_bf1d7710e857cb90[item.var_8593f17418a81b6e])) {
      self.var_bf1d7710e857cb90[item.var_8593f17418a81b6e] = 1;
      return;
    }

    self.var_bf1d7710e857cb90[item.var_8593f17418a81b6e]++;
  }
}

function private function_f4c77a981e1c2796() {
  if(getdvarint(@ "hash_a22ca77838e630be", 0)) {
    if(isDefined(self.var_bf1d7710e857cb90)) {
      x = 500;
      y = 500;

      foreach(item, count in self.var_bf1d7710e857cb90) {
        namespace_9b1aa3bb57fcf203::function_7a494955e7b24aa3(x, y, "<dev string:x9a>" + item + "<dev string:xa1>" + count, (1, 0, 0), 30, 2);
        y += 20;
      }
    }
  }
}

# /