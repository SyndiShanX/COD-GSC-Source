/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_509ede0e14af6ac2.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\gamelogic;

#namespace namespace_db65df962cb5e2f;

function autoexec init() {
  if(getdvarint(@ "hash_dae0631dad1fcd73", 0) == 1) {
    return;
  }

  level.var_ee980b280f978ae = 1;
  callback::add(#"game_ended", &ongameended);
  callback::add(#"player_disconnect", &onplayerdisconnect);
  callback::add(#"grenade_fire", &function_64af816bf48b7fa0);
  callback::add(#"player_damaged", &onplayerdamaged);
  utility::registersharedfunc(#"analytics", #"hash_eb9d0dae8f38111f", &function_7c9e3b05d4d51759);
  utility::registersharedfunc(#"analytics", #"hash_22a37c3ed1cf5035", &function_929352f964cfc255);
  utility::registersharedfunc(#"analytics", #"hash_e348d92f8fdade0c", &function_f462d80e58c15dac);
  utility::registersharedfunc(#"analytics", #"hash_c7076e2f7f3569a0", &function_ca516d0e3a73dcc0);
  utility::registersharedfunc(#"analytics", #"hash_8a1c3c9f6fc3016", &function_8b6c1753f5c7714e);
  level.var_ef574efbcf64fb43 = 0;
  level.var_c06e0855fd99b957 = getdvarint(@ "hash_6f3839556ced3114", 0);
}

function private function_d2a213a701678c9b() {
  level.var_ef574efbcf64fb43++;
  return level.var_ef574efbcf64fb43;
}

function private function_7c9e3b05d4d51759(params) {
  if(!isDefined(level.var_6b4168f64ed0ac1f)) {
    level.var_6b4168f64ed0ac1f = [];
  }

  if(!params.equipref) {
    return;
  }

  level.var_6b4168f64ed0ac1f[params.equipref] = [];

  if(params.var_5552a43f1597f9ff) {
    level.var_6b4168f64ed0ac1f[params.equipref][level.var_6b4168f64ed0ac1f[params.equipref].size] = "start";
  }

  if(params.customhit) {
    level.var_6b4168f64ed0ac1f[params.equipref][level.var_6b4168f64ed0ac1f[params.equipref].size] = "hit";
  }

  if(params.var_b130132e5ed6d96a) {
    level.var_6b4168f64ed0ac1f[params.equipref][level.var_6b4168f64ed0ac1f[params.equipref].size] = "end";
  }

  if(params.var_e7d8089975495767) {
    if(!isDefined(level.var_ac7e180ce19fc13d)) {
      level.var_ac7e180ce19fc13d = [];
    }

    level.var_ac7e180ce19fc13d[params.equipref] = {
      #var_e7d8089975495767: params.var_e7d8089975495767
    };
  }

  return 1;
}

function private function_929352f964cfc255(params) {
  if(gamelogic_mp::inprematch() && !level.var_c06e0855fd99b957) {
    return;
  }

  var_88004cda2e94763c = function_24e7add2fe5a229(params);

  if(!function_c7b1a656bcc1862d(var_88004cda2e94763c, "start")) {
    return;
  }

  data = var_88004cda2e94763c.owner function_4fb68036b3f28338(var_88004cda2e94763c);
  return data;
}

function private function_f462d80e58c15dac(params) {
  if(gamelogic_mp::inprematch() && !level.var_c06e0855fd99b957) {
    return;
  }

  var_88004cda2e94763c = function_24e7add2fe5a229(params);

  if(!var_88004cda2e94763c.owner) {
    return;
  }

  if(!function_c7b1a656bcc1862d(var_88004cda2e94763c, "end")) {
    return;
  }

  data = var_88004cda2e94763c.owner function_d31021d22ae9d3a(var_88004cda2e94763c);

  if(data) {
    data.deathtimestamp = gettime();
    data.deathorigin = var_88004cda2e94763c.position;
    wait 1;
    var_88004cda2e94763c.owner function_df9cddcfc3bbad55(data);
    return 1;
  }
}

function private function_ca516d0e3a73dcc0(params) {
  if(gamelogic_mp::inprematch() && !level.var_c06e0855fd99b957) {
    return;
  }

  var_88004cda2e94763c = function_24e7add2fe5a229(params);

  if(!function_c7b1a656bcc1862d(var_88004cda2e94763c, "hit")) {
    return;
  }

  return function_1d3218ab226b9d7a(var_88004cda2e94763c);
}

function private function_c7b1a656bcc1862d(params, type) {
  var_88004cda2e94763c = function_24e7add2fe5a229(params);
  var_d0f965d30c2c0c26 = function_9589a51c75254f75(var_88004cda2e94763c, type);
  assert(var_d0f965d30c2c0c26, "<dev string:x24>" + type + "<dev string:x59>" + (var_88004cda2e94763c.equipref ?? "<dev string:x68>") + "<dev string:x70>");
  return var_d0f965d30c2c0c26;
}

function private function_9589a51c75254f75(params, type) {
  var_88004cda2e94763c = function_24e7add2fe5a229(params);
  equipref = var_88004cda2e94763c.equipref;
  return equipref && level.var_6b4168f64ed0ac1f[equipref] && arraycontains(level.var_6b4168f64ed0ac1f[equipref], type);
}

function private function_64af816bf48b7fa0(params) {
  if(gamelogic_mp::inprematch() && !level.var_c06e0855fd99b957) {
    return;
  }

  var_88004cda2e94763c = function_24e7add2fe5a229(params);

  if(isvalidgrenade(var_88004cda2e94763c.ent)) {
    if(!function_9589a51c75254f75(var_88004cda2e94763c, "start")) {
      function_4fb68036b3f28338(var_88004cda2e94763c);
    }

    if(!function_9589a51c75254f75(var_88004cda2e94763c, "end")) {
      thread function_89bfaa23f64b7de2(var_88004cda2e94763c);
    }
  }
}

function private onplayerdamaged(params, additional_params) {
  if(gamelogic_mp::inprematch() && !level.var_c06e0855fd99b957) {
    return;
  }

  var_88004cda2e94763c = function_24e7add2fe5a229(params);

  if(!function_9589a51c75254f75(var_88004cda2e94763c, "hit")) {
    function_1d3218ab226b9d7a(var_88004cda2e94763c);
  }
}

function private onplayerdisconnect(params) {
  if(gamelogic_mp::inprematch() && !level.var_c06e0855fd99b957) {
    return;
  }

  if(self.var_b2d22f0552f330f4 || !self.var_282f154140c2a661) {
    return;
  }

  self.var_b2d22f0552f330f4 = 1;

  foreach(data in arraycopy(self.var_282f154140c2a661)) {
    function_df9cddcfc3bbad55(data);
  }
}

function private ongameended(params) {
  if(gamelogic_mp::inprematch() && !level.var_c06e0855fd99b957) {
    return;
  }

  foreach(player in level.players) {
    if(!player || player.var_b2d22f0552f330f4 || !player.var_282f154140c2a661) {
      continue;
    }

    player.var_b2d22f0552f330f4 = 1;

    foreach(data in arraycopy(player.var_282f154140c2a661)) {
      player function_df9cddcfc3bbad55(data);
    }
  }
}

function private function_4fb68036b3f28338(params) {
  var_88004cda2e94763c = function_24e7add2fe5a229(params);

  if(!var_88004cda2e94763c.equipbundle) {
    return;
  }

  if(!isDefined(var_88004cda2e94763c.owner.var_282f154140c2a661)) {
    var_88004cda2e94763c.owner.var_282f154140c2a661 = [];
  }

  id = function_d2a213a701678c9b();

  if(isent(var_88004cda2e94763c.ent) && var_88004cda2e94763c.ent.type != "weapon") {
    var_88004cda2e94763c.ent.eventid = id;
  }

  player = var_88004cda2e94763c.owner;

  if(!isDefined(player.var_282f154140c2a661)) {
    player.var_282f154140c2a661 = [];
  }

  data = {
    #type: var_88004cda2e94763c.equipbundle.equipmenttype, #equipbundle: var_88004cda2e94763c.equipbundle, #eventid: id, #playerdamagedata: [], #equipref: var_88004cda2e94763c.equipref, #ref: var_88004cda2e94763c.itemref, #playerorigin: player.origin, #timestamp: gettime(), #ent: var_88004cda2e94763c.ent, #owner: var_88004cda2e94763c.owner, #var_e73d1866abb04275: 1
  };
  player.var_282f154140c2a661[player.var_282f154140c2a661.size] = data;
  return data;
}

function private function_1d3218ab226b9d7a(params) {
  var_88004cda2e94763c = function_24e7add2fe5a229(params);
  attacker = var_88004cda2e94763c.owner;
  victim = var_88004cda2e94763c.victim;
  ent = var_88004cda2e94763c.ent;

  if(attacker && victim) {
    lifetimedata = attacker function_d31021d22ae9d3a(var_88004cda2e94763c);

    if(lifetimedata) {
      if(!isDefined(lifetimedata.playerdamagedata)) {
        lifetimedata.playerdamagedata = [];
      }

      id = "";

      if(isPlayer(victim)) {
        id = victim getxuid();
      } else if(isbot(victim)) {
        id = victim getplayerunoid();
      }

      guid = attacker getguid();
      var_e92d4b90338af943 = victim.inlaststand && (victim.laststanddowneddata.inflictor == lifetimedata.ent || victim.laststanddowneddata.inflictor.eventid == lifetimedata.eventid);
      var_68819ca065cc7c83 = victim.inlaststand && !var_e92d4b90338af943;

      if(guid && victim.attackerdata[guid] && victim.attackerdata[guid].attackerent && victim.attackerdata[guid].attackerent == attacker) {
        var_5731d2416862bf51 = victim.attackerdata[guid].inflictor && (victim.attackerdata[guid].inflictor == lifetimedata.ent || victim.attackerdata[guid].inflictor.eventid == lifetimedata.eventid);
        killed = var_5731d2416862bf51 && victim.attackerdata[guid].killedby;
      }

      var_baf0b74c0bf419cf = (var_88004cda2e94763c.healthdamage ? max(var_88004cda2e94763c.healthdamage, 0) : 0) ?? 0;
      var_c847361ec1e7bb8c = (var_88004cda2e94763c.armordamage ? max(var_88004cda2e94763c.armordamage, 0) : 0) ?? 0;

      if(!lifetimedata.playerdamagedata[id]) {
        damagedata = {
          #hits: var_88004cda2e94763c.hits ?? 1, #killed: killed ?? 0, #var_e92d4b90338af943: var_e92d4b90338af943 ?? 0, #var_77b864909d82bb43: var_68819ca065cc7c83 ? var_baf0b74c0bf419cf + var_c847361ec1e7bb8c : 0, #victimpos: victim.origin ?? (0, 0, 0), #victim: id, #totaldamage: var_baf0b74c0bf419cf + var_c847361ec1e7bb8c ?? 0, #armordamage: !var_68819ca065cc7c83 ? var_c847361ec1e7bb8c : 0, #healthdamage: !var_68819ca065cc7c83 ? var_baf0b74c0bf419cf : 0
        };
        lifetimedata.playerdamagedata[id] = damagedata;
      } else {
        damagedata = lifetimedata.playerdamagedata[id];

        if(!var_68819ca065cc7c83) {
          damagedata.healthdamage += var_baf0b74c0bf419cf ?? 0;
          damagedata.armordamage += var_c847361ec1e7bb8c ?? 0;
          damagedata.totaldamage = damagedata.healthdamage + (damagedata.armordamage ?? 0);
        } else {
          damagedata.var_77b864909d82bb43 += var_baf0b74c0bf419cf + (var_c847361ec1e7bb8c ?? 0);
        }

        damagedata.var_e92d4b90338af943 |= var_e92d4b90338af943 ?? 0;
        damagedata.killed |= killed ?? 0;
        damagedata.hits++;
      }

      return damagedata;
    }
  }
}

function private function_89bfaa23f64b7de2(params) {
  var_88004cda2e94763c = function_24e7add2fe5a229(params);
  player = var_88004cda2e94763c.owner;
  level endon(#"game_ended");
  player endon(#"disconnect");
  data = function_d31021d22ae9d3a(var_88004cda2e94763c);

  if(!data) {
    return;
  }

  data notify(#"hash_fc18c3737943e269");
  data endon(#"hash_fc18c3737943e269");
  childthread watchfordeath(var_88004cda2e94763c.ent, data);

  if(isvalidgrenade(var_88004cda2e94763c.ent)) {
    childthread watchforexplode(var_88004cda2e94763c.ent, data);
    childthread function_68e79e8e0f7b1e3b(var_88004cda2e94763c.ent, data);
  }

  data waittill(#"hash_498271ae1f8f2b6c", pos);
  data.deathorigin = level.var_ac7e180ce19fc13d[data.equipref].var_e7d8089975495767 ? player.origin : pos ?? data.deathorigin;
  data.deathtimestamp = gettime();
  wait 1;
  function_df9cddcfc3bbad55(data);
}

function private watchfordeath(ent, data) {
  data endon(#"hash_498271ae1f8f2b6c");
  ent utility::waittill_any("death", "entitydeleted");
  waitframe();
  data notify(#"hash_498271ae1f8f2b6c", ent.origin);
}

function private watchforexplode(grenade, data) {
  data endon(#"hash_498271ae1f8f2b6c");
  grenade waittill(#"explode", pos);
  data notify(#"hash_498271ae1f8f2b6c", pos);
}

function private function_68e79e8e0f7b1e3b(grenade, data) {
  data endon(#"hash_498271ae1f8f2b6c");
  grenade waittill(#"exploded");
  data notify(#"hash_498271ae1f8f2b6c", grenade.origin);
}

function private function_24e7add2fe5a229(params) {
  if(params.var_88004cda2e94763c) {
    return params;
  }

  entity = params.ent ?? params.grenade ?? params.einflictor ?? params.inflictor;
  owner = params.eattacker ?? params.attacker ?? params.owner ?? entity.owner ?? params.player;
  eventid = params.eventid ?? entity.eventid;
  data = function_d31021d22ae9d3a({
    #eventid: eventid, #ent: entity, #owner: owner
  });
  struct = {
    #hits: params.hits, #position: params.position ?? params.origin, #equipref: params.equipref ?? data.equipref, #armordamage: params.lightarmordamage ?? params.armordamage ?? 0, #healthdamage: params.idamage ?? params.damage ?? params.healthdamage ?? 0, #victim: params.victim, #ent: entity ?? data.ent, #owner: owner, #var_88004cda2e94763c: 1
  };

  if(!isDefined(entity)) {
    entity = data.ent;
  }

  struct.eventid = eventid ?? data.eventid;

  if(entity) {
    if(!isDefined(struct.owner)) {
      struct.owner = data.owner ?? struct.ent.owner;
    }

    struct.itemref = params.itemref ?? data.ref ?? entity.basename ?? entity.weapon_name ?? entity.weapon_object.basename ?? entity.streakinfo.superref;

    if(!isDefined(struct.equipref)) {
      struct.equipref = data.equipref ?? function_b82216aa9154e9d3(entity);
    }

    struct.equipbundle = level.equipment.table[struct.equipref].bundle ?? utility::callsharedfunc(#"equipment", #"getequipmentbundlefromweaponname", struct.itemref);
  }

  return struct;
}

function private function_b82216aa9154e9d3(var) {
  if(!isDefined(var)) {
    return;
  }

  var_36316d0a07687c92 =
    var.equipref ??
    var.equipmentref ??
    var.einflictor.equipmentref ?? utility::callsharedfunc(#"equipment", #"getequipmentreffromweapon", var.grenade.weapon_object ??
      var.grenade ??
      var.einflictor ??
      var);

  if((!var_36316d0a07687c92 || var_36316d0a07687c92 == "") &&
    var.basename) {
    var_36316d0a07687c92 = utility::callsharedfunc(#"equipment", #"getequipmentreffromweapon", makeweapon(var.basename));
  }

  return var_36316d0a07687c92;
}

function private isvalidgrenade(grenade) {
  equipbundle = utility::callsharedfunc(#"equipment", #"getequipmentbundlefromweaponname", grenade.weapon_name ?? grenade.basename ?? grenade.weapon_object.basename);
  return equipbundle && equipbundle.equipmenttype == "lethal" || equipbundle.equipmenttype == "tactical" || equipbundle.equipmenttype == "super" || equipbundle.equipmenttype == "equipment_other";
}

function private function_d31021d22ae9d3a(params) {
  player = params.owner;

  if(player.var_282f154140c2a661) {
    foreach(data in player.var_282f154140c2a661) {
      if(data.eventid == params.eventid || data.ent == params.ent) {
        return data;
      }
    }
  }
}

function private function_8b6c1753f5c7714e(params) {
  var_88004cda2e94763c = function_24e7add2fe5a229(params);
  data = function_d31021d22ae9d3a(var_88004cda2e94763c);

  if(isDefined(data)) {
    data.ent = params.newent;
    data.ent.eventid = data.eventid;
  }

  if(!function_9589a51c75254f75(var_88004cda2e94763c, "end")) {
    thread function_89bfaa23f64b7de2(var_88004cda2e94763c);
  }
}

function private function_df9cddcfc3bbad55(data) {
  if(!self) {
    return;
  }

  var_ec2a3770ea5293ca = [];

  if(function_97de808fe549b3b7()) {
    if(data.playerdamagedata) {
      foreach(id, vdata in data.playerdamagedata) {
        var_655682e2379cabff = [12: vdata.killed ?? 0, 11: vdata.var_e92d4b90338af943 ?? 0, 10: vdata.var_77b864909d82bb43 ?? 0, 9: vdata.hits ?? 0, 8: vdata.armordamage ?? 0, 7: vdata.healthdamage ?? 0, vdata.totaldamage ?? 0, 5: distance(data.deathorigin ?? (0, 0, 0), vdata.victimpos ?? (0, 0, 0)), 4: float(vdata.victimpos[2] ?? 0), 3: float(vdata.victimpos[1] ?? 0), 2: float(vdata.victimpos[0] ?? 0), 1: vdata.victim ?? -1];
        var_ec2a3770ea5293ca[var_ec2a3770ea5293ca.size] = var_655682e2379cabff;
      }
    }

    self function_ad05aed95a44741e(-6426291541207035023, [14: data.type ?? "<missing>", 13: data.deathtimestamp ?? 0, 12: data.timestamp ?? 0, 11: float(data.deathorigin[2] ?? 0), 10: float(data.deathorigin[1] ?? 0), 9: float(data.deathorigin[0] ?? 0), 8: data.ref ?? "<missing>", float(data.playerorigin[2] ?? 0), 6: float(data.playerorigin[1] ?? 0), 5: float(data.playerorigin[0] ?? 0), 4: var_ec2a3770ea5293ca ?? []]);
  } else {
    if(data.playerdamagedata) {
      foreach(id, vdata in data.playerdamagedata) {
        var_655682e2379cabff = ["victim_uno_id", vdata.victim ?? -1, "victim_x", float(vdata.victimpos[0] ?? 0), "victim_y", float(vdata.victimpos[1] ?? 0), "victim_z", float(vdata.victimpos[2] ?? 0), "distance", distance(data.deathorigin ?? (0, 0, 0), vdata.victimpos ?? (0, 0, 0)), "damage", vdata.totaldamage ?? 0, "health_damage", vdata.healthdamage ?? 0, "armor_damage", vdata.armordamage ?? 0, "hits", vdata.hits ?? 0, "last_stand_damage", vdata.var_77b864909d82bb43 ?? 0, "put_into_last_stand", vdata.var_e92d4b90338af943 ?? 0, "killed", vdata.killed ?? 0];
        var_ec2a3770ea5293ca[var_ec2a3770ea5293ca.size] = var_655682e2379cabff;
      }
    }

    self dlog_recordplayerevent("dlog_event_equipment_lifetime", ["victim_data", var_ec2a3770ea5293ca ?? [], "player_x", float(data.playerorigin[0] ?? 0), "player_y", float(data.playerorigin[1] ?? 0), "player_z", float(data.playerorigin[2] ?? 0), "item_name", data.ref ?? "<missing>", "expire_x", float(data.deathorigin[0] ?? 0), "expire_y", float(data.deathorigin[1] ?? 0), "expire_z", float(data.deathorigin[2] ?? 0), "throw_timestamp", data.timestamp ?? 0, "expire_timestamp", data.deathtimestamp ?? 0, "type", data.type ?? "<missing>"]);
  }

  if(self.var_282f154140c2a661) {
    self.var_282f154140c2a661 = arrayremove(self.var_282f154140c2a661, data);
  }
}