/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_421ed14c38dd11e.gsc
*********************************************/

#using script_26449e17ccb5e71b;
#using script_27f04264fa1bb0cd;
#using script_2b51dca51198db31;
#using script_318bf1750f5608d0;
#using script_31ee2a173f3499b7;
#using script_3c01debcb22ddbda;
#using scripts\mp\zm\zm_utility.gsc;
#using script_407972ed40797fe5;
#using script_489951dd86bc3532;
#using script_49e4a4c208f44b76;
#using script_6137b1347e4f3445;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\mp\damage;
#using scripts\mp\vehicles\damage;

#namespace namespace_31ff9b79f857ed23;

function private autoexec __init__system__() {
  system::register(#"hash_6b5f76758828f168", undefined, undefined, &init);
}

function init() {
  thread function_9fea7e1262b3da0b();
}

function function_9fea7e1262b3da0b() {
  level utility::flag_wait("ztron_bonus_room_initialized");
  var_a8d8980c65b4b0de = namespace_296243f309bcb5e7::function_98dedbfc79dc3572("side_scroller_helo");

  if(var_a8d8980c65b4b0de.size > 0) {
    foreach(room in var_a8d8980c65b4b0de) {
      room function_6dcd23c5789ccae5();
      room.var_663f1e39277bee54 = &function_51431cbafeecf4fe;
      room.var_d822af3942fcbc3d = &function_435f0c71c3aa8605;
      room.var_d4ea8a279b48a561 = 1;
      room.var_a3f88f4d9c9c6b73 = 1;
      room.var_e1b2540e2c81f811 = 1;
    }
  }

  level thread function_ac7ee3673d6e340d();
}

function function_6dcd23c5789ccae5() {
  self.Freecam = 0;
  self.var_cbb1c8215c893086 = utility::getStruct("side_scroller2_cam_start", "script_noteworthy");
  self.var_12da17596cad7f66 = utility::getStructArray("bonus_" + self.name + "_helo_spawnpoint", "targetname");
  self.var_c6e91d5c2ae9021f = utility::getStructArray("bonus_" + self.name + "_spectator", "targetname");
  assert(self.var_c6e91d5c2ae9021f.size > 0, "<dev string:x24>");
}

function private function_e9ff6d46bd0aa8c2(reason) {
  level notify(#"hash_252b7b654a2256e0");

  if(isDefined(self.var_3f497c75a85b6183)) {
    self.var_3f497c75a85b6183 delete();
    self.var_3f497c75a85b6183 = undefined;
  }

  wait 5;

  if(isDefined(self.exit)) {
    self.exit notify(#"abort");
  }

  self notify(#"room_done");
}

function private function_6ed2c20377fc032b() {
  self notify(#"exit_god_mode");
}

function private function_e5af0856013545db(duration) {
  self endon(#"death");

  if(self.godmode) {
    return;
  }

  namespace_9b1aa3bb57fcf203::debugmsg("vehicleGodMode enter " + gettime());
  self.godmode = 1;
  var_911bf8491a240885 = utility::getfx("ztron_player_shield_short_sideView");
  playFXOnTag(var_911bf8491a240885, self, "tag_origin");
  utility::waittill_any_timeout(duration, "exit_god_mode");
  namespace_9b1aa3bb57fcf203::debugmsg("vehicleGodMode exit " + gettime());
  stopFXOnTag(var_911bf8491a240885, self, "tag_origin");
  self.godmode = 0;
}

function private function_7b917bdc574e77b4(inflictor, attacker, damage, dflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, attachtagname, partname, eventid) {
  if(self.godmode) {
    return;
  }

  if(self.owner.team == attacker.team) {
    return;
  }

  if(meansofdeath == "MOD_SUICIDE") {
    damage = self.maxhealth;
  } else {
    damage = damage > 0 ? 1 : 0;
  }

  if(self.health > 0) {
    self.health -= damage;
    self.health = int(clamp(self.health, 0, self.maxhealth));
    thread function_6f1ac9061eb3e907();
    function_c462b91b2a449e23();
  }

  if(attacker.classname == "worldspawn") {
    vfx = utility::getfx("ztron_player_heli_hit_damage_sideView");
    playFXOnTag(vfx, self, "tag_origin");
  }

  if(self.health == 0) {
    if(isDefined(self.owner)) {
      data = damage_utility::packdamagedata(attacker, self, damage, objweapon, meansofdeath, inflictor, point, dir, modelindex, attachtagname, partname, undefined, dflags, eventid, hitloc);
      self.owner notify(#"hash_323126e6acb1231e", data);
    }

    return;
  }

  thread function_e5af0856013545db(3);
}

function function_6f1ac9061eb3e907() {
  self endon(#"death");

  for(c = 0; c < 10; c++) {
    self setscriptablepartstate("damaged_received_animation", "on");
    wait 0.3;
    self setscriptablepartstate("damaged_received_animation", "off");
    waitframe();
  }
}

function private function_e32a3100b40e562(room) {
  self notify(#"hash_5ae7c7f8c511a73a");
  self endon(#"hash_5ae7c7f8c511a73a");
  self endon(#"disconnect");
  thread namespace_bf36a39c10a995db::function_bdebc9f850639d13("ztron_helicopter_side_scroller");
  self waittill(#"vehicle_enter", vehicle);
  vehicle thread namespace_52aba2f352ef9408::function_36239518d8da65f0(self, "disconnect");
  vehicle.health = 10;
  vehicle.maxhealth = 10;
  vehicle.fuel = 100;
  vehicle.var_770281861b1d4ec4 = 2;
  vehicle.maxfuel = 100;
  vehicle.ztron = spawnStruct();
  vehicle.damagecallback = &function_7b917bdc574e77b4;
  waitframe();
  idx = self.sessionuimemberindex;
  idx = clampint(idx, 0, room.var_12da17596cad7f66.size - 1);
  thread namespace_52aba2f352ef9408::teleport_player(room.var_12da17596cad7f66[idx].origin, room.var_12da17596cad7f66[idx].angles);
  namespace_a9612201fa22447e::function_ba4ed5d9b5ec4bae();
  thread function_dec5440938e182f1(vehicle);
  level notify(#"hash_a79dab85edc3b22a");
}

function private function_1a016194f954d14a() {
  self notify(#"hash_a81ecd9f8c5baff2");
  self endon(#"hash_a81ecd9f8c5baff2");
  self notify(#"hash_f3a9ebdebe8462ce");
}

function private function_fe20bf8120ae387() {
  foreach(var_4d080f710fb8349e in self.var_20eee2a5921c6537) {
    type = getxhash(var_4d080f710fb8349e.script_noteworthy);

    if(type == #"elec_pole") {
      var_4d080f710fb8349e.trigger_radius = 10;
      var_4d080f710fb8349e.trigger_height = 122;
    }
  }
}

function function_51431cbafeecf4fe(room) {
  level.ztron.var_41ed7b900e747c2a = 1;
  level.var_8972cc8b6869f399 = 1;
  level.ztron.var_8e96854cca0f779c = -20;
  level.ztron.var_6e99d2677d1c2965 = 40;
  room.var_76a1c6d566d98aed = 1;
  level namespace_a9612201fa22447e::function_f5177e090dadd8f4(2);
  room function_fe20bf8120ae387();
  room thread function_636da22bf7301a06();
  function_d9ffa07015cdc2d1(room);
  level callback::add("on_zombie_ai_killed", &function_36e82b3eaa874d78);
  level waittill(#"hash_9d2492f7742c7564");
  room thread function_2d97f9ee692eaaa7();
  room thread function_bc728afabc95ca95();
  room thread function_2349d2bb435ccf26();
}

function function_636da22bf7301a06() {
  level utility::waittill_any("bonus_room_expired", "ztron_game_is_over");
  function_de7e2cb89601131c();
  function_b1406bacd91e0b43();
  function_d08d3f1806c83361(self);
  namespace_52aba2f352ef9408::function_9fc51a12002e4f4f();
  level thread namespace_bf36a39c10a995db::function_25f69b2b896fd56();
  level callback::remove("on_zombie_ai_killed", &function_36e82b3eaa874d78);
  level.var_8972cc8b6869f399 = 0;
  level.ztron.var_41ed7b900e747c2a = 0;
  level.ztron.var_8e96854cca0f779c = undefined;
  level.ztron.var_6e99d2677d1c2965 = undefined;
  namespace_a9612201fa22447e::function_d43781ee65f990d();
  level namespace_a9612201fa22447e::function_f5177e090dadd8f4(0);
}

function function_b1406bacd91e0b43() {
  foreach(var_4d080f710fb8349e in self.var_5e825774eedf11d2) {
    var_4d080f710fb8349e notify(#"destroy_hazard");
  }

  self.var_5e825774eedf11d2 = undefined;
}

function private function_c8dbe80abc7ee07f(var_4659d2db90ce8d11 = 0) {
  self notify(#"hash_480a6e6c6573b665");
  self endon(#"hash_480a6e6c6573b665");
  thread function_9b25ae40b9b65f5b(var_4659d2db90ce8d11);
  thread function_410f9cd6f3e6e5cc();

  foreach(player in level.players) {
    if(!var_4659d2db90ce8d11) {
      player val::set("side_scroller_helo", "vehicle_exit", 0);
      player val::set("side_scroller_helo", "vehicle_seat_switch", 0);
      player thread function_e32a3100b40e562(self);
      thread function_582e2a33527cecea(player);
      continue;
    }

    player val::reset_all("side_scroller_helo");
    player thread function_1a016194f954d14a();
  }
}

function function_410f9cd6f3e6e5cc() {
  level endon(#"bonus_room_expired", #"bonus_room_exit_taken");

  while(true) {
    level waittill(#"hash_a79dab85edc3b22a");

    foreach(player in level.players) {
      if(!player.ztron.vehicle) {
        continue;
      }

      foreach(otherplayer in level.players) {
        if(player == otherplayer) {
          continue;
        }

        if(!otherplayer.ztron.vehicle) {
          continue;
        }

        player.ztron.vehicle function_4dbc83f34d013baf(otherplayer.ztron.vehicle);
      }
    }
  }
}

function function_435f0c71c3aa8605(room) {
  room thread function_c8dbe80abc7ee07f();

  foreach(player in level.players) {
    player.ztron.var_557a2e6d2ffa015c = 1;
  }
}

function function_d08d3f1806c83361(room) {
  room thread function_c8dbe80abc7ee07f(1);

  foreach(player in level.players) {
    player.ztron.var_557a2e6d2ffa015c = 0;
  }

  namespace_a9612201fa22447e::function_477495be638928c3();
}

function private function_c31c49e7934410ed() {
  self notify(#"hash_8b78d1c00f43f2c5");
  self endon(#"hash_8b78d1c00f43f2c5");
  wait 20;
  namespace_296243f309bcb5e7::function_9595e8f0926735a4(self);
}

function function_9b25ae40b9b65f5b(var_4659d2db90ce8d11 = 0) {
  level namespace_50e888b3bf11cfc3::function_672265518094104d(!var_4659d2db90ce8d11);

  if(!var_4659d2db90ce8d11) {
    if(!isDefined(self.var_3f497c75a85b6183)) {
      self.var_3f497c75a85b6183 = utility::spawn_model("tag_origin", self.var_cbb1c8215c893086.origin);
    }

    self.var_3f497c75a85b6183 forcenetfieldhighlod(1);
    self.var_3f497c75a85b6183 setmoverantilagged(1);
    size = (968, 968, 494);
    self.var_e6024bd9159f40db = spawn("trigger_box", self.var_3f497c75a85b6183.origin + (-128, 70, 80), 0, size, size);
    self.var_e6024bd9159f40db.angles = self.var_3f497c75a85b6183.angles;
    self.var_e6024bd9159f40db enablelinkTo();
    self.var_e6024bd9159f40db linkTo(self.var_3f497c75a85b6183);
    setDvar(@ "hash_fec85f3a23983407", self.var_3f497c75a85b6183 getentitynumber());

    if(getdvarint(@ "hash_5c20025dcf72c2bc", 0) > 0) {
      self.var_e6024bd9159f40db thread namespace_9b1aa3bb57fcf203::drawtrigger();
    }

    thread function_986e7d2519124875();
    thread function_c31c49e7934410ed();
  }

  foreach(player in level.players) {
    if(!var_4659d2db90ce8d11) {
      player.ztron.var_a98fd395d6cb8233.origin = self.var_3f497c75a85b6183.origin;
      player.ztron.var_a98fd395d6cb8233 linkTo(self.var_3f497c75a85b6183);
      player.ztron.var_a98fd395d6cb8233 forcenetfieldhighlod(1);
      self.var_e6024bd9159f40db thread function_df27ee94f3f918d(player);
    }
  }
}

function function_df27ee94f3f918d(player) {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  player endon(#"disconnect");

  while(isDefined(self)) {
    if(ispointinvolume(player.origin, self)) {
      pos = function_d3543bf299f0f471(player.origin);
    } else {
      pos = [-1, -1];
    }

    if(getdvarint(@ "hash_5c20025dcf72c2bc", 0) > 0) {
      thread utility::debugprinttoscreen("<dev string:x55>" + pos[0] + "<dev string:x64>" + pos[1], level.framedurationseconds, 300, 300);
    }

    waitframe();
  }
}

function function_d3543bf299f0f471(pos) {
  var_905652bfc335786a = (self.origin[0], self.origin[1] - 968, self.origin[2] - 494);
  var_9c71ac7050d4d523 = abs((pos[1] - var_905652bfc335786a[1]) / 1936);
  var_9c71ab7050d4d2f0 = abs((pos[2] - var_905652bfc335786a[2]) / 988);
  return [var_9c71ac7050d4d523, var_9c71ab7050d4d2f0];
}

function private function_4db47c90e69b66a() {
  self notify(#"hash_41b2c0e2664b3d20");
  self endon(#"hash_41b2c0e2664b3d20");

  while(isDefined(self.var_3f497c75a85b6183)) {
    thread namespace_9b1aa3bb57fcf203::drawsphere(self.var_3f497c75a85b6183.origin + (-100, 0, 0), 5, 0.05, (1, 0, 0));
    waitframe();
  }
}

function function_986e7d2519124875() {
  self.var_3f497c75a85b6183.curspeed = 0.1;
  self.var_3f497c75a85b6183.dir = (0, 0, 0);
  self.var_3f497c75a85b6183 thread function_d197039cc35729e7(self.var_cbb1c8215c893086);

  if(getdvarint(@ "hash_5c20025dcf72c2bc", 0) > 0) {
    thread function_4db47c90e69b66a();
  }
}

function function_d197039cc35729e7(nexttarget) {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  self endon(#"death");

  if(!(isDefined(nexttarget) && isDefined(self))) {
    return;
  }

  if(isDefined(nexttarget.script_parameters)) {
    var_cd3237099efebe4c = strtok(nexttarget.script_parameters, ";");
    delay = float(var_cd3237099efebe4c[1]);

    if(!isDefined(delay) || delay == -1) {
      return;
    }

    if(delay > 0) {
      wait delay;
      self.curspeed = 0.1;
    }

    speed = float(var_cd3237099efebe4c[0]);

    if(speed != 0) {
      target = utility::getStruct(nexttarget.target, "targetname");

      if(isDefined(target)) {
        self.dir = vectorNormalize(target.origin - self.origin);
        function_7fa9bd587f6fda45(speed, 2, target.origin);
        time = distance(self.origin, target.origin) / speed;
        self moveTo(target.origin, time);
        wait time;
        thread function_d197039cc35729e7(target);
      }
    }
  }
}

function function_7fa9bd587f6fda45(var_fa355155a315e761, time, targetpos) {
  if(self.curspeed == var_fa355155a315e761) {
    return;
  }

  var_4b5a665c5f6bba21 = self.curspeed;
  targettime = gettime() + utility::function_4b74c15943231980(time);
  starttime = gettime();

  while(gettime() < targettime) {
    timefrac = math::normalize_value(starttime, targettime, gettime());
    self.curspeed = math::lerp(var_4b5a665c5f6bba21, var_fa355155a315e761, timefrac);
    time = distance(self.origin, targetpos) / self.curspeed;
    self moveTo(targetpos, time);
    waitframe();
  }
}

function function_2349d2bb435ccf26() {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");

  if(isDefined(self.var_3f497c75a85b6183)) {
    self.var_5e825774eedf11d2 = [];
    var_8111a19ada70ec8f = namespace_52aba2f352ef9408::function_2d9de5c7b97db39(self.name + "_hazard_trigger", #targetname);

    foreach(trigger in var_8111a19ada70ec8f) {
      trigger childthread function_d6e26cc071e85e95(self);
    }

    self.var_3f497c75a85b6183 childthread function_b11a789c6cd075b4(self);
  }
}

function function_d6e26cc071e85e95(room) {
  while(isDefined(room.var_3f497c75a85b6183)) {
    if(room.var_3f497c75a85b6183 istouching(self)) {
      var_20eee2a5921c6537 = utility::getStructArray(self.target, "targetname");

      foreach(var_4d080f710fb8349e in var_20eee2a5921c6537) {
        room.var_5e825774eedf11d2[room.var_5e825774eedf11d2.size] = var_4d080f710fb8349e;
        type = getxhash(var_4d080f710fb8349e.script_noteworthy);
        thread namespace_8fc6e0acc4895634::function_ed33fea23f0d8109(type, #"create", var_4d080f710fb8349e);
      }

      return;
    }

    waitframe();
  }
}

function function_b11a789c6cd075b4(room) {
  while(isDefined(self)) {
    foreach(var_4d080f710fb8349e in room.var_5e825774eedf11d2) {
      if(function_e6f2939774d55d7d(var_4d080f710fb8349e.origin) && distancesquared(var_4d080f710fb8349e.origin, self.origin) > squared(2000)) {
        var_4d080f710fb8349e notify(#"destroy_hazard");
        room.var_5e825774eedf11d2 = arrayremove(room.var_5e825774eedf11d2, var_4d080f710fb8349e);
      }
    }

    wait 1;
  }
}

function function_e6f2939774d55d7d(pos) {
  return vectordot(pos - self.origin, self.dir) < 0;
}

function function_d9ffa07015cdc2d1(room) {
  room.paths = [];

  for(i = 1; isDefined(utility::getStruct("path" + i, "targetname")); i++) {
    pathstr = "path" + i;
    pathstruct = utility::getStruct(pathstr, "targetname");

    if(!isDefined(pathstruct)) {
      break;
    }

    var_1990342785db52aa = [];
    var_1990342785db52aa[0] = pathstruct.origin;

    while(isDefined(pathstruct.target)) {
      pathstruct = utility::getStruct(pathstruct.target, "targetname");
      var_1990342785db52aa[var_1990342785db52aa.size] = pathstruct.origin;
    }

    room.paths[pathstr] = var_1990342785db52aa;
  }
}

function private function_bc728afabc95ca95() {
  foreach(var_a03f3ef026355506 in self.var_a06cdf24074af04f) {
    var_a03f3ef026355506 thread function_5271dda5f56c0864(self);
    var_a03f3ef026355506 triggerenable();
  }
}

function private function_5271dda5f56c0864(room) {
  self notify(#"hash_2a6418dc146fe64a");
  self endon(#"hash_2a6418dc146fe64a");
  self endon(#"death");
  self endon(#"disable_trigger");

  while(true) {
    self waittill(#"trigger", ent);

    if(isDefined(ent) && ent vehicle::is_vehicle() && self function_b0b72d20769d0233()) {
      thread function_93a4433e536b3b38(room);
      break;
    }
  }

  self triggerdisable();
}

function private function_93a4433e536b3b38(room) {
  assert(isDefined(self.target));
  var_f0ad9529fc17dd4e = utility::getStructArray(self.target, "targetname");

  foreach(point in var_f0ad9529fc17dd4e) {
    level thread function_95798efa90d78671(room, point);
  }
}

function private function_95798efa90d78671(room, point) {
  level endon(#"bonus_room_expired", #"bonus_room_exit_taken");
  var_a0d929685cbc62d0 = strtok(point.script_noteworthy, ";");

  if(var_a0d929685cbc62d0[0] == "turret") {
    room thread function_b30aff62be61734a(point);
    return;
  }

  var_d91670033bbce75 = namespace_652a29c8f9370278::function_96eea0d09d5640d1(var_a0d929685cbc62d0[0]);
  enemycount = int(var_a0d929685cbc62d0[1]);
  var_3aa44e835196c3d = var_a0d929685cbc62d0[2];

  for(i = 0; i < enemycount; i++) {
    enemyai = namespace_652a29c8f9370278::function_77e1bf43b991b4a(var_d91670033bbce75, 1, point.origin, 0, undefined, undefined, undefined, level.ztron.var_9b6f9b0f3846ad94, undefined, undefined, 1, 1);
    enemyai.ignoreall = 1;
    enemyai.maxhealth = 200 + (level.players.size - 1) * 0.8 * 200;
    enemyai.health = enemyai.maxhealth;
    enemyai.var_3f497c75a85b6183 = utility::spawn_model("tag_origin", enemyai.origin, point.angles);
    enemyai.var_3f497c75a85b6183.owner = enemyai;
    enemyai linkTo(enemyai.var_3f497c75a85b6183);
    enemyai thread function_5b9244e26edb491(room, var_3aa44e835196c3d);
    enemyai thread function_9b63522ed25588cb();
    enemyai thread function_af53ded974960f6e(room);
    wait 0.5;
  }
}

function function_af53ded974960f6e(room) {
  self endon(#"death");
  level endon(#"bonus_room_expired", #"bonus_room_exit_taken");

  while(isDefined(room.var_e6024bd9159f40db) && !ispointinvolume(self.origin, room.var_e6024bd9159f40db)) {
    wait 0.5;
  }

  wait randomintrange(2, 5);

  while(isDefined(room.var_e6024bd9159f40db) && ispointinvolume(self.origin, room.var_e6024bd9159f40db)) {
    bullet = utility::spawn_model("t10_zm_parasite_spit_attack", self.origin, self.angles);
    bounds = bullet getboundshalfsize();
    bullet.trigger = spawn("trigger_radius", bullet.origin, 0, bounds[0], bounds[2] * 2);
    bullet.trigger enablelinkTo();
    bullet.trigger linkTo(bullet);
    bullet.trigger thread namespace_52aba2f352ef9408::function_f7544bfa701db406(bullet);
    bullet thread function_a7c681350a502884(room);
    wait randomintrange(5, 10);
  }
}

function private function_de3704b0ea49ef5a() {
  players = [];

  foreach(player in level.players) {
    if(player.ztron.vehicle) {
      players[players.size] = player;
    }
  }

  if(players.size > 0) {
    return players[randomint(players.size)];
  }

  return level.players[0];
}

function private function_a7c681350a502884(room) {
  self endon(#"death");
  utility::function_32b24db3127bff40("spit", "aerial");
  thread function_45ff1ed185183866();
  dir = vectorNormalize(anglesToForward(self.angles));
  targetplayer = function_de3704b0ea49ef5a();

  if(isDefined(targetplayer)) {
    var_2e499a238244f803 = vectorNormalize(anglesToForward(targetplayer.angles));
    var_63cb3ad3ab4d09c4 = room.var_e6024bd9159f40db function_d3543bf299f0f471(targetplayer.origin);
    var_1284028c7482215b = var_63cb3ad3ab4d09c4[0] > 0.5 ? -1 : 1;
    predictedorigin = targetplayer.origin + 200 * var_2e499a238244f803 * var_1284028c7482215b;
    dir = vectorNormalize(predictedorigin - self.origin);
  }

  deathtime = gettime() + utility::function_4b74c15943231980(10);

  while(gettime() < deathtime) {
    results = trace::ray_trace(self.origin, self.origin + dir * 10000, undefined, trace::create_world_contents());

    if(!isDefined(results["position"])) {
      break;
    }

    var_47658126e219ff83 = distance(results["position"], self.origin) / 200;

    if(var_47658126e219ff83 > 0) {
      self moveTo(results["position"], var_47658126e219ff83);
      self waittill(#"movedone");
    }

    if(results["hittype"] == "hittype_world") {
      var_62e858c45bbf3f11 = utility::getfx("parasite_spit_attack_impact_fx");

      if(isDefined(var_62e858c45bbf3f11)) {
        playFX(var_62e858c45bbf3f11, self.origin);
      }

      break;
    }

    wait 0.1;
  }

  self delete();
}

function private function_b30aff62be61734a(var_ae553e46ea7d3739) {
  level endon(#"bonus_room_expired", #"bonus_room_exit_taken");
  turret = spawnturret("misc_turret", var_ae553e46ea7d3739.origin, "sat_ztron_sentry_turret_side2");
  turret setModel("jup_wm_zm_defend_turret");
  turret.angles = var_ae553e46ea7d3739.angles;
  turret.maxhealth = 400 + (level.players.size - 1) * 0.8 * 400;
  turret.health = turret.maxhealth;
  turret.var_184c25daff35740e = 1;
  turret makeunusable();
  turret setmode("sentry");
  turret setturretteam(zm_utility::function_bd2c15d9f0354e97());
  turret setleftarc(360);
  turret setrightarc(360);
  turret setbottomarc(90);
  turret settoparc(90);
  targetplayer = function_de3704b0ea49ef5a();
  targetent = targetplayer.ztron.vehicle;
  turret function_65d8c379574cfca2();
  turret thread function_b0e44e159a8f2f27();
  turret thread function_c698bcc5146d85c5();

  if(isDefined(targetent)) {
    turret settargetentity(targetent);
    turret thread function_f7e7b2e54faedca(self);
  }
}

function private function_65d8c379574cfca2() {
  self notify(#"monitordamageend");
  thread damage::monitordamage(self.maxhealth, "hitequip", &sentry_gun_mp::sentryturret_handledeathdamage, &sentry_gun_mp::sentryturret_modifydamage, 1);
  thread function_1ab66b886d993e47();
}

function private function_1ab66b886d993e47() {
  self endon(#"death");

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath);

    if(isDefined(attacker) && damage > 0) {
      playerattacker = namespace_52aba2f352ef9408::function_da4039e4c338f818(attacker);

      if(isDefined(playerattacker)) {
        var_3f23721405e49c19 = damage > self.health ? self.health : damage;
        namespace_52aba2f352ef9408::function_eb8ba16055d6da7c(playerattacker, self, "none", meansofdeath, undefined, var_3f23721405e49c19, point, undefined, undefined, 0, 0);
      }
    }
  }
}

function private function_c698bcc5146d85c5() {
  self endon(#"death");
  level utility::waittill_any("bonus_room_expired", "ztron_game_is_over");
  self notify(#"kill_turret", 1, 0);
}

function private function_b0e44e159a8f2f27() {
  self waittill(#"kill_turret", skipshutdown, wasdestroyed);
  self setturretholdstill(1);
  self setscriptablepartstate("explode", "violent");
  namespace_c6844df2197438db::function_877f67a87f79e14d("fuel_tank_destroyed");
  playFX(utility::getfx("fuel_tank_explosion"), self.origin);
  wait 1;

  if(wasdestroyed) {
    params = spawnStruct();
    params.overrideangles = (0, 0, 0);
    params.scale = 1;
    itembundlename = level.ztron.var_3d47c37a446a0d92["ztron_gem_green"];
    dir = vectorNormalize(anglestoup(self.angles));
    namespace_bf36a39c10a995db::function_af944a15bb37bdc9(itembundlename, self.origin + dir * 30, 0, undefined, params);
  }

  if(isDefined(self)) {
    self setscriptablepartstate("visibility", "hide");
    self delete();
  }
}

function private function_f7e7b2e54faedca(room) {
  self endon(#"kill_turret", #"death");
  level endon(#"bonus_room_expired", #"bonus_room_exit_taken");

  while(true) {
    self waittill(#"turretstatechange");
    thread function_eb7ba34bc5d4fffa(room);
  }
}

function private function_eb7ba34bc5d4fffa(room) {
  self endon(#"kill_turret", #"death");
  level endon(#"bonus_room_expired", #"bonus_room_exit_taken");

  while(isDefined(room.var_e6024bd9159f40db) && !ispointinvolume(self.origin, room.var_e6024bd9159f40db)) {
    wait 0.5;
  }

  while(isDefined(room.var_e6024bd9159f40db) && ispointinvolume(self.origin, room.var_e6024bd9159f40db)) {
    targetplayer = function_de3704b0ea49ef5a();
    targetent = targetplayer.ztron.vehicle;

    if(isDefined(targetent)) {
      self settargetentity(targetent);
      prefiretime = self prefireturret();

      if(prefiretime > 0) {
        wait prefiretime;
      }

      for(i = 0; i < 3 && !self.overheated; i++) {
        self shootturret(#"tag_flash");
        wait 0.5;
      }
    }

    wait randomintrange(3, 5);
  }
}

function private function_45ff1ed185183866() {
  self endon(#"death");
  level endon(#"bonus_room_expired", #"bonus_room_exit_taken");
  assert(isDefined(self.trigger));

  while(true) {
    self.trigger waittill(#"trigger", ent);

    if(isDefined(ent) && ent vehicle::is_vehicle()) {
      ent dodamage(1, ent.origin, self, self);
      var_62e858c45bbf3f11 = utility::getfx("parasite_spit_attack_impact_fx");

      if(isDefined(var_62e858c45bbf3f11)) {
        playFX(var_62e858c45bbf3f11, self.origin);
      }

      break;
    }
  }

  self delete();
}

function private function_5b9244e26edb491(room, pathtype) {
  self endon(#"death");
  level endon(#"bonus_room_expired", #"bonus_room_exit_taken");

  if(!isDefined(pathtype) || pathtype == "") {
    return;
  }

  var_1990342785db52aa = room.paths[pathtype];

  if(!isDefined(var_1990342785db52aa) || var_1990342785db52aa.size < 2) {
    return;
  }

  for(i = 0; isDefined(var_1990342785db52aa[i + 1]); i++) {
    duration = distance(var_1990342785db52aa[i + 1], var_1990342785db52aa[i]) / 160;
    var_4a9add9d9b0f9fa8 = var_1990342785db52aa[i + 1] - var_1990342785db52aa[i];
    targetpos = self.origin + var_4a9add9d9b0f9fa8;
    self.var_3f497c75a85b6183 moveTo(targetpos, duration);
    self.var_3f497c75a85b6183 waittill(#"movedone");
  }

  thread namespace_52aba2f352ef9408::function_2dcb2513692d8ffa(0.5);
}

function private function_9b63522ed25588cb() {
  self endon(#"death");
  level endon(#"bonus_room_expired", #"bonus_room_exit_taken");
  bounds = self getboundshalfsize();
  trigger = spawn("trigger_radius", self.origin, 0, bounds[0], bounds[2] * 2);
  trigger enablelinkTo();
  trigger linkTo(self);
  self.var_7d4bf6abd0498ea0 = trigger;
  thread function_2e422fbb273b3520();
}

function private function_2e422fbb273b3520() {
  self endon(#"death");

  while(true) {
    self.var_7d4bf6abd0498ea0 waittill(#"trigger", ent);

    if(isDefined(ent) && ent vehicle::is_vehicle()) {
      ent dodamage(1, ent.origin, self, self);
      thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(0.1);
      break;
    }
  }
}

function function_36e82b3eaa874d78(params) {
  if(isDefined(self.var_7d4bf6abd0498ea0)) {
    self.var_7d4bf6abd0498ea0 delete();
    self.var_7d4bf6abd0498ea0 = undefined;
  }

  if(isDefined(self.var_3f497c75a85b6183)) {
    self.var_3f497c75a85b6183 delete();
    self.var_3f497c75a85b6183 = undefined;
  }

  if(isDefined(params.eattacker)) {
    params = spawnStruct();
    params.scale = 1;
    params.overrideangles = (0, 0, 0);
    itembundlename = level.ztron.var_3d47c37a446a0d92["ztron_gem_red"];
    namespace_bf36a39c10a995db::function_af944a15bb37bdc9(itembundlename, self.origin, 0, undefined, params);
  }

  thread function_f5b0182fd953ead6();
}

function function_f5b0182fd953ead6() {
  level endon(#"bonus_room_expired", #"bonus_room_exit_taken");
  waitframe();
  corpse = self getcorpseentity();

  if(isDefined(corpse)) {
    corpse startragdollfromimpact("torso_lower", (0, 0, -1000));
  }
}

function private function_721588ded11f1ead(veh) {
  self notify(#"hash_cf34cef533cbd10f");
  self endon(#"hash_cf34cef533cbd10f");
  level endon(#"bonus_room_expired");
  level endon(#"hash_252b7b654a2256e0");
  veh endon(#"death", #"hash_f82c52baf4cf6e1e");
  var_ba4c804da776d979 = level.framedurationseconds * veh.var_770281861b1d4ec4;
  wait 3;

  while(veh.fuel > 0) {
    var_b14365457422f75d = veh.fuel < 30 ? 0.5 : 1;
    veh.fuel -= var_ba4c804da776d979 * var_b14365457422f75d;

    if(veh.fuel <= 0) {
      veh.fuel = 0;
      thread function_df4554fafb73bfce(veh);
    }

    namespace_a9612201fa22447e::function_76bcd958c9d09b8c();
    waitframe();
  }

  if(isDefined(veh)) {
    veh function_6ed2c20377fc032b();
    waitframe();
    veh dodamage(veh.maxhealth, veh.origin, self, veh, "MOD_SUICIDE");
  }
}

function function_df4554fafb73bfce(veh) {
  self notify(#"hash_718da92ce43eab40");
  self endon(#"hash_718da92ce43eab40");
  level endon(#"bonus_room_expired");
  level endon(#"hash_252b7b654a2256e0");
  veh endon(#"death");
  veh notify(#"hash_f82c52baf4cf6e1e");
  veh playSound(#"hash_2c99cc52314f1243");

  while(veh.fuel <= 0) {
    veh.health -= 1;

    if(veh.health <= 0 && isDefined(veh)) {
      veh.health = 0;
      veh function_6ed2c20377fc032b();
      waitframe();
      veh dodamage(veh.maxhealth, veh.origin, self, veh, "MOD_SUICIDE");
    }

    veh function_c462b91b2a449e23();
    wait 0.5;
  }

  thread function_721588ded11f1ead(veh);
}

function private function_c462b91b2a449e23() {
  currentstate = self getscriptablepartstate(#"hash_d2e7bfcb9c33a673");
  nextstate = currentstate;

  if(self.health <= 3) {
    nextstate = #"on";
  } else {
    nextstate = #"off";
  }

  if(currentstate != nextstate) {
    self setscriptablepartstate(#"hash_d2e7bfcb9c33a673", nextstate);
  }

  if(isDefined(self.owner)) {
    self.owner namespace_a9612201fa22447e::function_ba4ed5d9b5ec4bae();
  }
}

function private function_2d97f9ee692eaaa7() {
  self notify(#"hash_4dffff5937ce07ef");
  self endon(#"hash_4dffff5937ce07ef");
  level endon(#"bonus_room_expired");
  level endon(#"hash_252b7b654a2256e0");
  aliveplayer = 1;

  while(aliveplayer) {
    aliveplayer = 0;

    foreach(player in level.players) {
      if(isDefined(player.ztron.vehicle)) {
        aliveplayer = 1;
        break;
      }
    }

    waitframe();
  }

  thread function_e9ff6d46bd0aa8c2(0);
}

function function_de7e2cb89601131c() {
  if(isDefined(self.var_3f497c75a85b6183)) {
    self.var_3f497c75a85b6183 delete();
    self.var_3f497c75a85b6183 = undefined;
  }

  if(isDefined(self.var_e6024bd9159f40db)) {
    self.var_e6024bd9159f40db delete();
    self.var_e6024bd9159f40db = undefined;
  }
}

function private function_dff1556389fb6c4(deathdata) {
  self notify(#"hash_62d636424edb93d4");
  self endon(#"hash_62d636424edb93d4");
  vehicle = self.ztron.vehicle;

  if(isDefined(vehicle)) {
    vehicle thread vehicle_damage::explode();
    vehiclename = vehicle vehicle::get_ref();

    if(isDefined(vehiclename)) {
      deathcallback = damage::get_death_callback(vehiclename);
      vehicle[[deathcallback]](deathdata);
    }
  }

  waitframe();
  self notify(#"hash_f3a9ebdebe8462ce");
}

function private function_c1a6b3e262c5457b() {
  self endon(#"disconnect");

  if(self.ztron.var_a98fd395d6cb8233) {
    var_57ecee6e0b54fa8d = -150;
    offsets = [(var_57ecee6e0b54fa8d, -150, 0), (var_57ecee6e0b54fa8d, -50, 0), (var_57ecee6e0b54fa8d, 50, 0), (var_57ecee6e0b54fa8d, 150, 0)];
    index = self.sessionuimemberindex ?? 0;
    offset = offsets[index % offsets.size];

    if(!isDefined(self.var_9249e869c44cfde3)) {
      self.var_9249e869c44cfde3 = utility::spawn_model("tag_origin");
    }

    self.var_9249e869c44cfde3 thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "bonus_room_completed");
    self.var_9249e869c44cfde3 thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "ztron_game_is_over");
    self.var_9249e869c44cfde3 enablelinkTo();
    waitframe();

    if(self.ztron.var_a98fd395d6cb8233) {
      self.var_9249e869c44cfde3 linkTo(self.ztron.var_a98fd395d6cb8233, "tag_origin", offset, (0, 0, 0));
      self playerlinkTo(self.var_9249e869c44cfde3);
    }
  } else {
    room = level.ztron.var_8a9067aa4cd65369;
    idx = clampint(self.sessionuimemberindex, 0, room.var_c6e91d5c2ae9021f.size - 1);
    origin = room.var_c6e91d5c2ae9021f[idx].origin;
    angles = room.var_c6e91d5c2ae9021f[idx].angles;
    thread namespace_52aba2f352ef9408::teleport_player(origin, angles);
  }

  thread namespace_52aba2f352ef9408::function_bc948fc39bbbb4bc(1, "side_scroller_helo");
  namespace_a9612201fa22447e::function_1c7f07676f1a155b();
  level utility::waittill_any("bonus_room_expired");
  self unlink();
  thread namespace_a9612201fa22447e::function_a4f9663d5b871640();
  thread namespace_52aba2f352ef9408::function_bc948fc39bbbb4bc(0, "side_scroller_helo");
}

function private function_e9af63d71193236b(deathdata) {
  self endon(#"disconnect");
  thread function_dff1556389fb6c4(deathdata);
  self.ztron.vehicle waittill(#"death");
  thread function_c1a6b3e262c5457b();
}

function private function_dec5440938e182f1(veh) {
  self notify(#"hash_36bb25f9972fd37e");
  self endon(#"hash_36bb25f9972fd37e");
  level endon(#"bonus_room_expired");
  level endon(#"hash_252b7b654a2256e0");
  self endon(#"disconnect");
  room = level.ztron.var_8a9067aa4cd65369;
  thread function_721588ded11f1ead(veh);
  thread function_4143ee33e5d8beeb(room);
  self waittill(#"hash_323126e6acb1231e", deathdata);
  thread function_e9af63d71193236b(deathdata);

  if(self.ztron.var_a98fd395d6cb8233) {
    self.ztron.var_a98fd395d6cb8233 unlink();
    wait 2;

    if(isDefined(room.var_3f497c75a85b6183)) {
      fade_time = 0.3;
      thread game_utility::fadetoblackforplayerkeepui(self, 1, fade_time);
      wait fade_time;

      if(isDefined(self.ztron.var_a98fd395d6cb8233) && isDefined(room.var_3f497c75a85b6183)) {
        self.ztron.var_a98fd395d6cb8233.origin = room.var_3f497c75a85b6183.origin;
        self.ztron.var_a98fd395d6cb8233 linkTo(room.var_3f497c75a85b6183);
      }

      waitframe();
      thread game_utility::fadetoblackforplayerkeepui(self, 0, fade_time);
    }
  }
}

function private function_4143ee33e5d8beeb(room) {
  self notify(#"hash_86e1b1ee675ff49b");
  self endon(#"hash_86e1b1ee675ff49b");

  if(!isDefined(self.ztron.vehicle)) {
    return;
  }

  veh = self.ztron.vehicle;
  level endon(#"bonus_room_expired", #"hash_252b7b654a2256e0");
  veh endon(#"death");
  var_cff8dd05c9da18ee = getdvarint(@ "hash_64f5af1fdb8525dd", 750);
  var_cff8dc05c9da16bb = getdvarint(@ "hash_73690070f5640b94", 350);
  content = 0;
  contentcache = level.create_contents_cache ?? trace::function_63b69288208a3639();
  content |= contentcache._world | contentcache.vehicle | contentcache.playerclip | contentcache.vehicleclip;
  var_2ee93613e395ba53 = 50;
  var_c56d0b8368c45dd4 = [];

  foreach(player in level.players) {
    var_c56d0b8368c45dd4[var_c56d0b8368c45dd4.size] = player;
    vehicle = player.ztron.vehicle;

    if(isDefined(vehicle)) {
      var_c56d0b8368c45dd4[var_c56d0b8368c45dd4.size] = vehicle;
    }
  }

  while(true) {
    if(isDefined(room.var_3f497c75a85b6183)) {
      var_4571954f67b8f5f4 = room.var_3f497c75a85b6183.origin;
      var_e2f0ccb5caf7c31b = veh.origin;
      dir = room.var_3f497c75a85b6183.dir;
      var_468fe26da7803bd6 = var_e2f0ccb5caf7c31b[1] - var_4571954f67b8f5f4[1];
      zdiff = var_e2f0ccb5caf7c31b[2] - var_4571954f67b8f5f4[2];
      var_3f7e897d087072de = [var_e2f0ccb5caf7c31b, var_e2f0ccb5caf7c31b + (0, 0, 15), var_e2f0ccb5caf7c31b + (0, 0, -15)];
      var_f95253989118394 = (1, 0, 0);

      if(abs(dir[2]) > 0.1) {
        for(i = 0; i < var_3f7e897d087072de.size; i++) {
          var_b6fbe4e7e4520a86 = rotatepointaroundvector(var_f95253989118394, var_3f7e897d087072de[i] - var_e2f0ccb5caf7c31b, 90);
          var_3f7e897d087072de[i] = var_b6fbe4e7e4520a86 + var_e2f0ccb5caf7c31b;
        }
      }

      if(getdvarint(@ "hash_c30407850bfa541", 0) == 1) {
        foreach(var_e2cb7370147a0fd9 in var_3f7e897d087072de) {
          thread namespace_9b1aa3bb57fcf203::drawsphere(var_e2cb7370147a0fd9, 5, 0.05, (0, 1, 0));
        }
      }

      var_3fd0b4c657322c67 = var_468fe26da7803bd6 * dir[1] < 0 && abs(var_468fe26da7803bd6) > var_cff8dd05c9da18ee;
      var_4c47f9d4c4557a98 = zdiff * dir[2] < 0 && abs(zdiff) > var_cff8dc05c9da16bb;
      var_ec9f5b5e0b24cfba = function_decb653c5689e4ca(veh.model);
      var_94f4b7ae98bb6904 = 0;

      if(abs(var_468fe26da7803bd6) > var_cff8dd05c9da18ee && abs(abs(var_468fe26da7803bd6) - var_cff8dd05c9da18ee) > var_ec9f5b5e0b24cfba[0] * 2) {
        var_94f4b7ae98bb6904 = 1;
      }

      if(abs(zdiff) > var_cff8dc05c9da16bb && abs(abs(zdiff) - var_cff8dc05c9da16bb) > var_ec9f5b5e0b24cfba[2] * 2) {
        var_94f4b7ae98bb6904 = 1;
      }

      if(var_3fd0b4c657322c67 || var_4c47f9d4c4557a98) {
        var_7344c2f804f63677 = 1;

        foreach(var_e2cb7370147a0fd9 in var_3f7e897d087072de) {
          passed = trace::ray_trace_passed(var_e2cb7370147a0fd9, var_e2cb7370147a0fd9 + dir * var_2ee93613e395ba53, var_c56d0b8368c45dd4, content);

          if(getdvarint(@ "hash_c30407850bfa541", 0) == 1) {
            thread namespace_9b1aa3bb57fcf203::drawline(var_e2cb7370147a0fd9, var_e2cb7370147a0fd9 + dir * var_2ee93613e395ba53, 0.05, passed ? (0, 1, 0) : (1, 0, 0));
          }

          if(passed) {
            var_7344c2f804f63677 = 0;
            break;
          }
        }

        if(var_7344c2f804f63677) {
          veh function_6ed2c20377fc032b();
          waitframe();
          veh dodamage(veh.maxhealth, veh.origin, undefined, veh, "MOD_SUICIDE");
          namespace_9b1aa3bb57fcf203::debugmsg("sideHeliScrollerPositionWatch: stucked by obstacle, destroy vehilce");
          break;
        }
      }

      if(var_94f4b7ae98bb6904) {
        veh function_6ed2c20377fc032b();
        waitframe();
        veh dodamage(veh.maxhealth, veh.origin, undefined, veh, "MOD_SUICIDE");
        namespace_9b1aa3bb57fcf203::debugmsg("sideHeliScrollerPositionWatch: forceCrah, destroy vehilce");
        break;
      }
    }

    waitframe();
  }
}

function function_582e2a33527cecea(player) {
  level endon(#"bonus_room_completed", #"ztron_game_is_over", #"bonus_room_exit_taken", #"bonus_room_expired");
  self endon(#"room_done");
  player endon(#"hash_323126e6acb1231e", #"disconnect");
  timeout = self.timeout ?? 8;
  duration = clampint(timeout, 0, 1023);

  if(timeout == 999) {
    while(true) {
      player namespace_a9612201fa22447e::function_787d89891b886acf("HELI_SIDE_ROCKET_BOMB_HINT", duration, 1);
      wait 1023;
    }

    return;
  }

  player namespace_a9612201fa22447e::function_787d89891b886acf("HELI_SIDE_ROCKET_BOMB_HINT", duration, 1);
}

function private function_1def0424ef9d5219() {
  foreach(player in level.players) {
    vehicle = player.ztron.vehicle;

    if(isDefined(vehicle)) {
      vehicle.health = int(clamp(vehicle.health + 1, 0, vehicle.maxhealth));
      vehicle function_c462b91b2a449e23();
    }
  }
}

function private function_4f01e3e84bb6d283() {
  foreach(player in level.players) {
    vehicle = player.ztron.vehicle;

    if(isDefined(vehicle)) {
      vehicle.fuel = clamp(vehicle.fuel + 30, 0, vehicle.maxfuel);
    }
  }
}

function function_ac7ee3673d6e340d() {
  categoryname = namespace_296243f309bcb5e7::function_26fbf99313eff547("<dev string:x66>");
  devgui::function_9082edeb5db93280("<dev string:x75>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x89>" + categoryname + "<dev string:x99>", "<dev string:xa8>", &function_1def0424ef9d5219);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x89>" + categoryname + "<dev string:xbe>", "<dev string:xd0>", &function_4f01e3e84bb6d283);
  devgui::function_77df7fe7dd273e10();
}

# /