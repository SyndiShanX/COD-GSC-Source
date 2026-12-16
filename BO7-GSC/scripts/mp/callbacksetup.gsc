/****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\callbacksetup.gsc
****************************************/

#using scripts\common\callbacks;
#using scripts\common\damage_tuning;
#using scripts\common\telemetry_utils;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace callbacksetup;

function event_handler[start_gametype] codecallback_startgametype() {
  if(getdvarint(@ "hash_e6afce2cf5cf7515") == 1) {
    level waittill(#"eternity");
  }

  if(!level.gametypestarted) {
    [[level.callbackstartgametype]]();
    level.gametypestarted = 1;
  }
}

function event_handler[player_active] player_active(data) {
  if(getdvarint(@ "hash_e6afce2cf5cf7515") == 1) {
    level waittill(#"eternity");
  }

  self endon(#"disconnect");

  if(isDefined(level.callbackplayeractive)) {
    [[level.callbackplayeractive]]();
  }
}

function event_handler[player_connect] player_connect(data) {
  if(getdvarint(@ "hash_e6afce2cf5cf7515") == 1) {
    level waittill(#"eternity");
  }

  self endon(#"disconnect");
  function_9d9ee863596cdc91();
  [[level.callbackplayerconnect]]();
  callback::callback(#"player_connect");
  function_b71f4e11fde6c146();
}

function private function_9d9ee863596cdc91() {
  var_30060f0d9bbf3770 = level.var_e50620d524b12629[self.entnum ?? utility::get_entity_number(self)] ?? #"just_connecting";

  switch (var_30060f0d9bbf3770) {
    case #"just_connecting":
    case #"disconnected":
      break;
    case #"connecting":
      assertmsg("<dev string:x24>");
      break;
    case #"connected":
      assertmsg("<dev string:x54>");
      break;
    case #"disconnecting":
      assertmsg("<dev string:x9d>");
      break;
    default:
      assertmsg("<dev string:xd9>");
      break;
  }

  level.var_e50620d524b12629[self.entnum ?? utility::get_entity_number(self)] = #"connecting";
}

function private function_b71f4e11fde6c146() {
  level.var_e50620d524b12629[self.entnum ?? utility::get_entity_number(self)] = #"connected";
}

function event_handler[player_disconnect] player_disconnect(data) {
  reason = data.reason;
  self notify(#"disconnect");
  self notify(#"death_or_disconnect");
  self.isdisconnecting = 1;
  function_f51414240894150d();
  var_46d8c510a04d7126 = self function_c9980b59cc6aa434();

  if(var_46d8c510a04d7126) {
    isplayerreloading = self isreloading();

    if(isplayerreloading) {
      telemetrydata = spawnStruct();
      telemetrydata.player = self;
      telemetrydata.reloadcanceltime = getsystemtimeinmicroseconds();
      telemetrydata.cancelreason = "DISCONNECT";
      telemetry_utils::function_af2d366f9522f76f("callback_on_reload_cancel", telemetrydata);
    }
  }

  callback::callback(#"hash_28245a6d2061f779", {
    #reason: reason
  });
  [[level.callbackplayerdisconnect]](reason);
  callback::callback(#"player_disconnect", {
    #reason: reason
  });
  function_ac6878cfb1e39cb0();
}

function private function_f51414240894150d() {
  var_30060f0d9bbf3770 = level.var_e50620d524b12629[self.entnum ?? utility::get_entity_number(self)] ?? #"unknown";

  switch (var_30060f0d9bbf3770) {
    case #"connecting":
      break;
    case #"connected":
      break;
    case #"disconnecting":
      assertmsg("<dev string:x10c>");
      break;
    case #"disconnected":
      assertmsg("<dev string:x148>");
      break;
    case #"unknown":
    default:
      if(self) {
        assertmsg("<dev string:x183>");
      } else {
        assertmsg("<dev string:x1bb>");
      }

      break;
  }

  level.var_e50620d524b12629[self.entnum ?? utility::get_entity_number(self)] = #"disconnecting";
}

function private function_ac6878cfb1e39cb0() {
  level.var_e50620d524b12629[self.entnum ?? utility::get_entity_number(self)] = #"disconnected";
}

function event_handler[event_50c7ab561db8987d] function_50c7ab561db8987d(data) {
  self endon(#"disconnect");
  self[[level.var_c6a23d27f33a948c]](data.weapon);
}

function event_handler[player_damage] player_damage(data) {
  self endon(#"disconnect");
  objweapon = data.objweapon;
  profilestart();

  if(isDefined(level.weaponmapfunc)) {
    objweapon = [[level.weaponmapfunc]](objweapon, data.einflictor);
  }

  [[level.callbackplayerdamage]](data.einflictor, data.eattacker, data.idamage, data.idflags, data.smeansofdeath, data.fdistance, objweapon, data.vpoint, data.vdir, data.shitloc, data.timeoffset, data.modelindex, data.partname, data.var_2300d396e46c0fe7, data.var_cdd29ad5d1362c2, data.var_6e998899533df3cf, data.willknockdown, data.additionalparams);
  profilestop();
}

function codecallback_playerdamagescore(einflictor, eattacker, idamage, idflags, smeansofdeath, fdistance, objweapon, vpoint, vdir, shitloc, lightarmordamage, heavyarmordamage) {
  self endon(#"disconnect");
  return [[level.callbackplayerdamagescore]](einflictor, eattacker, idamage, idflags, smeansofdeath, fdistance, objweapon, vpoint, vdir, shitloc, lightarmordamage, heavyarmordamage);
}

function event_handler[event_c7e6e4bcd5614d04] function_c7e6e4bcd5614d04(data) {
  self endon(#"disconnect");
  [[level.callbackplayerdamageeffects]](data.idamage, undefined, data.eattacker, data.evictim, data.smeansofdeath, data.vpoint, data.lightarmordamage, data.objweapon, data.shitloc);
}

function event_handler[event_1e73235e5ccb5b99] function_1e73235e5ccb5b99(data) {
  self endon(#"disconnect");
  objoldweapon = data.oldweapon;
  objnewweapon = data.newweapon;

  if(isDefined(level.weaponmapfunc)) {
    [[level.weaponmapfunc]](objoldweapon);
    [[level.weaponmapfunc]](objnewweapon);
  }

  if(isDefined(level.callbackfinishweaponchange)) {
    [[level.callbackfinishweaponchange]](objnewweapon, objoldweapon, objnewweapon.isalternate, objoldweapon.isalternate);
  }
}

function event_handler[event_6a1884bd07294e62] function_6a1884bd07294e62(data) {
  self endon(#"disconnect");

  if(isDefined(level.weaponmapfunc)) {
    [[level.weaponmapfunc]](data.weapon);
  }

  [[level.callbackplayerimpaled]](data.eattacker, data.weapon, data.vpointclient, data.vpoint, data.vdir, data.shitloc, data.spartname, data.var_56243ba4fafee4a5, data.var_ea333e2537a8fa73, data.var_2e6727b4a3db5100);
}

function event_handler[event_37fcb8899abfe63a] function_37fcb8899abfe63a(data) {
  self endon(#"disconnect");

  if(isDefined(level.weaponmapfunc)) {
    [[level.weaponmapfunc]](data.weapon);
  }

  [[level.var_8f62eac141f8bdb6]](data.eattacker, data.weapon, data.vdir, data.magnitude, data.shitloc, 0);
}

function event_handler[player_killed] player_killed(data) {
  self endon(#"disconnect");
  objweapon = data.objweapon;

  if(isDefined(level.weaponmapfunc)) {
    objweapon = [[level.weaponmapfunc]](objweapon, data.einflictor);
  }

  [[level.callbackplayerkilled]](data.einflictor, data.eattacker, data.idamage, data.idflags, data.smeansofdeath, objweapon, data.vdir, data.shitloc, data.timeoffset, data.deathanimduration);
}

function event_handler[vehicle_damage] vehicle_damage(data) {
  partname = vehicle::function_d88b357b027cbaed(data.partname);
  attachtagname = vehicle::function_d88b357b027cbaed(data.attachtagname);
  inflictor = data.inflictor;
  attacker = data.attacker;
  damage = data.damage;
  dflags = data.dflags;
  meansofdeath = data.meansofdeath;
  objweapon = data.objweapon;
  point = data.point;
  dir = data.dir;
  hitloc = data.hitloc;
  timeoffset = data.timeoffset;
  modelindex = data.modelindex;
  eventid = data.eventid;

  if(isDefined(self.nullownerdamagefunc)) {
    nulldamage = [[self.nullownerdamagefunc]](attacker);

    if(nulldamage) {
      return;
    }
  }

  if(isDefined(level.weaponmapfunc)) {
    objweapon = [[level.weaponmapfunc]](objweapon, inflictor);
  }

  if(isDefined(self.var_20cb8f4e47f3353e)) {
    damage = damage_tuning::getmodifieddamageusingdamagetuning(attacker, objweapon, meansofdeath, damage, self.maxhealth, self.var_20cb8f4e47f3353e, {
      #iskillstreak: self.iskillstreak, #inflictor: inflictor
    });
  }

  if(isDefined(self.damagecallback)) {
    self[[self.damagecallback]](inflictor, attacker, damage, dflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, attachtagname, partname, eventid);
    return;
  }

  if(isDefined(level.vehicles) && isDefined(level.vehicles.damagecallback) && isDefined(self.vehiclename)) {
    self[[level.vehicles.damagecallback]](inflictor, attacker, damage, dflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, attachtagname, partname, eventid);
    return;
  }

  self vehicle_finishdamage(inflictor, attacker, damage, dflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, attachtagname, partname);
}

function codecallback_playerlaststand(einflictor, eattacker, idamage, smeansofdeath, objweapon, vdir, shitloc, timeoffset, deathanimduration, idflags) {
  self endon(#"disconnect");

  if(isDefined(self.perks["specialty_pistoldeath"]) || isDefined(self.perks["specialty_survivor"]) || level.var_28e3415171f7169b || self.var_bce8e0615c3c4ecf) {
    if(isDefined(level.weaponmapfunc)) {
      [[level.weaponmapfunc]](objweapon, einflictor);
    }

    return [[level.callbackplayerlaststand]](einflictor, eattacker, idamage, idflags ?? 0, smeansofdeath, objweapon, vdir, shitloc, timeoffset, deathanimduration);
  }

  if(isDefined(eattacker) && isDefined(eattacker.team)) {
    level notify("down_enemy_laststand_" + eattacker.team, eattacker, self);
  }

  return 0;
}

function event_handler[event_ea73909e3959f6ba] function_ea73909e3959f6ba(data) {
  if(isDefined(level.callbackspawnpointprecalc)) {
    [[level.callbackspawnpointprecalc]](data.team);
  }
}

function codecallback_spawnpointscore(player, spawnpoint, team) {
  if(isDefined(level.callbackspawnpointscore)) {
    return player[[level.callbackspawnpointscore]](spawnpoint, team);
  }

  return 0;
}

function codecallback_spawnpointcritscore(player, spawnpoint, team) {
  result = "primary";

  if(isDefined(level.callbackspawnpointcritscore)) {
    result = player[[level.callbackspawnpointcritscore]](spawnpoint, team);
  }

  if(result == "primary") {
    return 100;
  } else if(result == "secondary") {
    return 50;
  }

  return 0;
}

function event_handler[event_19007301ab74a4c3] function_19007301ab74a4c3(data) {
  self endon(#"disconnect");
  [[level.callbackplayermigrated]]();
}

function event_handler[host_migration] host_migration(data) {
  [[level.callbackhostmigration]]();
}

function event_handler[event_14663b629d6d1fe] function_14663b629d6d1fe(data) {
  if(getdvarint(@ "hash_e6afce2cf5cf7515") == 1) {
    level waittill(#"eternity");
  }

  self endon(#"disconnect");
  [[level.var_4524771918fe585f]]();
}

function event_handler[event_e3c92c691d06984c] function_e3c92c691d06984c(data) {
  self notify(#"hash_fdaaf8222e36fe9d");
  [[level.var_880cfcfec57ca836]](data.reason);
}

function event_handler[event_3ea86965a4fc1885] function_3ea86965a4fc1885(tasktype, success) {
  self[[level.var_8260bd7eb144d78]](tasktype, success);
}

function event_handler[event_72a02e80ec2737db] function_72a02e80ec2737db(achievementid, progressdata) {
  self[[level.var_16eab40d8f2ae445]](achievementid, progressdata);
}

function function_42c350929ba6a5e6() {
  if(!isDefined(level.autopilot)) {
    return 0;
  }

  assert(isDefined(level.autopilot.var_c4f4308cd814658d));
  return [[level.autopilot.var_c4f4308cd814658d]]();
}

function event_handler[event_694368205b650616] function_694368205b650616(data) {
  [[level.autopilot.var_3564d4561f8e39f6]]();
}

function event_handler[event_a61a96dc93fed444] function_a61a96dc93fed444(data) {
  [[level.autopilot.var_94abf03bbaf9fe40]]();
}

function abortlevel() {
  println("<dev string:x1e5>");
  level.callbackstartgametype = &callbackvoid;
  level.callbackplayeractive = &callbackvoid;
  level.callbackplayerconnect = &callbackvoid;
  level.callbackplayerdisconnect = &callbackvoid;
  level.callbackplayerdamage = &callbackvoid;
  level.callbackplayerimpaled = &callbackvoid;
  level.var_8f62eac141f8bdb6 = &callbackvoid;
  level.callbackplayerkilled = &callbackvoid;
  level.callbackplayerlaststand = &callbackvoid;
  level.callbackplayermigrated = &callbackvoid;
  level.callbackhostmigration = &callbackvoid;
  level.var_4524771918fe585f = &callbackvoid;
  level.var_880cfcfec57ca836 = &callbackvoid;
  level.gametype = undefined;
  exitlevel(0);
}

function callbackvoid() {}

function function_62798d1a2c45f983() {}