/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\equipment\proximity_alarm.gsc
****************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\challenges;
#using scripts\mp\damage;
#using scripts\mp\entityheadicons;
#using scripts\mp\equipment;
#using scripts\mp\equipment_interact;
#using scripts\mp\gamelogic;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\rank;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\telemetry_mp;
#using scripts\mp\utility\equipment_utility;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\outline;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\points;
#using scripts\mp\utility\squad_utility;
#using scripts\mp\utility\teams;
#using scripts\mp\weapons;

#namespace proximity_alarm;

function autoexec main() {
  utility::flag_wait("equipment_initialized");
  level callback::add(#"player_spawned", &function_534d3532b4ad3a50);
  level callback::add(#"player_laststand", &function_f3a47093d3bd868a);
  level callback::add(#"hash_244314ef9125e636", &function_f29b51de356d6120);
  weapons::function_345fed126ca0b41d("proximity_alarm", &proximity_alarm_destroy);
  weapons::registerusedcallback("proximity_alarm", &proximity_alarm_used);
  equipment_mp::registercallback("equip_proximity_alarm", "onOwnerChanged", &function_54f86178a3a0c682);
  thread utility::callsharedfunc(#"analytics", #"hash_eb9d0dae8f38111f", {
    #customhit: 1, #equipref: "equip_proximity_alarm"});
  utility::registersharedfunc(#"prox_alarm", #"hack", &hack);
}

function private hack(hackeffect, attacker) {
  if(!hackeffect.var_30e7de3d76d5a085) {
    return;
  }

  self.owner thread equipment_utility::function_364a1a0e0c018518(self.equipmentref, #"stolen_hacked");
  equipment_mp::hackequipment(attacker, hackeffect.var_fe6111ff085b2063);
  self setscriptablepartstate(#"hacked", #"active", 0);
}

function proximity_alarm_used(grenade) {
  grenade endon(#"death");

  if(!isDefined(self.var_ea6cbc6058faff89)) {
    self.var_ea6cbc6058faff89 = [];
  }

  if(!isDefined(self.var_3d621f40a39d8966)) {
    self.var_3d621f40a39d8966 = [];
  }

  for(i = 0; i < 3; i++) {
    status = self getclientomnvar("ui_proximity_alarm_status_" + i);

    if(status == 0) {
      self setclientomnvar("ui_proximity_alarm_status_" + i, 1);
      self.var_ea6cbc6058faff89[grenade getentitynumber()] = i;
      break;
    }
  }

  ref = equipment_mp::function_fdc4a655fbde0dec(grenade.weapon_name);
  grenade.tableinfo = weapon::getequipmenttableinfo(ref);
  weapons::onequipmentplanted(grenade, "equip_proximity_alarm", &proximity_alarm_destroy);

  if(!isDefined(grenade.tableinfo.bundle)) {
    assertmsg("<dev string:x24>");
  }

  if(utility::issharedfuncdefined(#"jamming_system", #"hash_ca0042e3cac99672")) {
    grenade[[utility::getsharedfunc(#"jamming_system", #"hash_ca0042e3cac99672")]](grenade);
  }

  if(!isDefined(self.proximity_alarms)) {
    self.proximity_alarms = [];
    callback::add("onPlayerSpawn_destroyEquipment", &function_d3982679953cfd53);
  }

  if(!isDefined(grenade.usedcount)) {
    grenade.usedcount = 0;
  }

  self.proximity_alarms[self.proximity_alarms.size] = grenade;
  grenade thread function_8831b35693d001cb(0.05);
  stuckdata = grenade function_e32823b6349a2dd6();
  wait grenade.tableinfo.bundle.var_78d8c2c1c9d8d6c0;

  if(!isDefined(self)) {
    grenade thread proximity_alarm_destroy();
    return;
  }

  grenade sentientpoolmanager::registersentient("Tactical_Static", grenade.owner);
  grenade namespace_9d8e359c3b1041e5::function_9b4fb0a03905926d(grenade, &function_a9d717a35fa628b2);
  grenade.var_30656af96b2ac2a4 = [];
  grenade.add_buff = &add_buff;
  grenade.remove_buff = &remove_buff;
  grenade thread equipment_interact::remoteinteractsetup(&proximity_alarm_destroy, 0, 1);
  grenade thread damage::monitordamage(1, "hitequip", &function_9da9fc0162131e4b, undefined);
  grenade thread function_958d0cd541bd27c0();
  grenade thread function_b001f085d1f9c59();
  grenade thread function_93b885ae5bf2baef();
  grenade.headiconid = entityheadicons::setheadicon_equipment(grenade);
  utility::function_969f9f5596dba07a(grenade, &proximity_alarm_destroy);
}

function function_8831b35693d001cb(delaytime) {
  if(self isscriptable()) {
    wait delaytime;

    if(isDefined(self)) {
      self setscriptablepartstate(#"visibility", #"show", 0);
    }
  }
}

function function_381468fbd43c5b0c(minimapicon, alarmradius) {
  objectid = objidpoolmanager::requestobjectiveid(1);
  objidpoolmanager::objective_add_objective(objectid, "invisible", self.origin, minimapicon);
  objidpoolmanager::function_e4d6a71507372662(objectid, 0);
  objective_setminimapiconsize(objectid, "icon_medium");
  objidpoolmanager::objective_mask_showtoplayerteam(objectid, self.owner);
  objective_setbackground(objectid, 1);
  objective_setplayintro(objectid, 0);
  objective_onentity(objectid, self);
  objective_settint(objectid, 255, 230, 7);
  function_ac9886e0e2860e18(objectid, 20000, 15000);
  function_3759e26b1b750f5(objectid, function_1e200dd4c96f2c6b());
  objective_disableping(objectid, 1);

  if(!isDefined(self.var_8b0d359a4366f3b5)) {
    self.var_8b0d359a4366f3b5 = {};
  }

  if(!isDefined(self.var_da852884b5d5c76c)) {
    self.var_da852884b5d5c76c = {};
  }

  self.var_da852884b5d5c76c game_utility::questcircle_create("ProximityAlarmFriendly", self.origin, alarmradius);
  self.var_da852884b5d5c76c game_utility::questcircle_hidefromall();
  self.var_8b0d359a4366f3b5 game_utility::questcircle_create("ProximityAlarmEnemy", self.origin, alarmradius);
  self.var_8b0d359a4366f3b5 game_utility::questcircle_hidefromall();
  return objectid;
}

function function_40f4d21225eb8b6(player, triggeringent) {
  if(isai(player)) {
    player getenemyinfo(triggeringent, self.origin);
  }
}

function function_958d0cd541bd27c0() {
  self endon(#"death");
  bundle = self.tableinfo.bundle;
  alarmradius = bundle.proximity_alarm_radius ?? 50;
  alarmheight = bundle.proximity_alarm_height ?? 100;
  var_985ce8f3061dd18f = bundle.proximity_alarm_angle ?? 100;
  var_7448894cd4470a0 = bundle.var_cbba862ad55c4ed4 ?? 45;
  var_2318f1c8d1611fab = math::degrees_to_radians(var_7448894cd4470a0);
  var_b986e26ad42ed40 = bundle.var_cbb8a188a47ae2f2 ?? 0;
  upvector = anglestoup(self.angles);
  forwardvector = anglesToForward(self.angles);
  minimapicon = bundle.minimapicon ?? "ui_icon_minimap_alarm";
  self.uiobjid = function_381468fbd43c5b0c(minimapicon, alarmradius);

  while(true) {
    loopstarttime = gettime();

    if(self.isjammed) {
      alarmduration = 0;
      self.pingduration = bundle.var_1ea00ea513e012f7 ?? 2;
      var_5ae39c2d019fa267 = undefined;
    } else {
      alarmduration = bundle.var_3b1c11e0100be537 ?? 2;
      self.pingduration = bundle.var_887be2abc03da656 ?? 2;
      var_5ae39c2d019fa267 = function_cb89a40b21fa60a(alarmheight, alarmradius, var_985ce8f3061dd18f, forwardvector, upvector, var_2318f1c8d1611fab, var_b986e26ad42ed40);
    }

    if(isDefined(var_5ae39c2d019fa267)) {
      if(!self.var_bd7bd9a9984578a4) {
        self.var_bd7bd9a9984578a4 = 1;

        if(!isDefined(self.var_69497665d1a4dfd9)) {
          if(isDefined(var_5ae39c2d019fa267.var_1c34a1ae16f45161[self getentitynumber()])) {
            if(loopstarttime - var_5ae39c2d019fa267.var_1c34a1ae16f45161[self getentitynumber()] >= 3000) {
              var_5ae39c2d019fa267.var_1c34a1ae16f45161[self getentitynumber()] = undefined;
            }
          }

          if(!isDefined(var_5ae39c2d019fa267.var_1c34a1ae16f45161[self getentitynumber()])) {
            if(isDefined(self.owner) && isDefined(self.owner.var_3d621f40a39d8966) && self.owner player::isreallyalive()) {
              if(self.owner.var_3d621f40a39d8966[var_5ae39c2d019fa267 getentitynumber()] == loopstarttime) {
                basepoints = rank::getscoreinfovalue(#"hash_fcebac49c58b0122") ?? 0;
                finalpoints = self.var_d8d4ac6eb0fb08e7 ? self.var_d8d4ac6eb0fb08e7 * basepoints : basepoints;
                self.owner thread points::doscoreevent(#"hash_fcebac49c58b0122", self.tableinfo.objweapon, finalpoints);
                self.var_69497665d1a4dfd9 = 3000;
                var_5ae39c2d019fa267.var_1c34a1ae16f45161[self getentitynumber()] = loopstarttime;
                self.owner.var_3d621f40a39d8966[var_5ae39c2d019fa267 getentitynumber()] -= 1;
                self.usedcount++;
                challenges::function_3d7a169dbae062fb("equip_proximity_alarm", self.owner, undefined, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"hit"));
              }
            }
          }
        }
      }

      self.alarmstarttime = loopstarttime;
      objective_state(self.uiobjid, "current");
      function_e665541370a8d1ef(1, var_5ae39c2d019fa267);
      self setscriptablepartstate(#"alarm", #"active");

      if(isDefined(self.owner) && isDefined(self.owner.var_ea6cbc6058faff89) && self.owner player::isreallyalive()) {
        index = self.owner.var_ea6cbc6058faff89[self getentitynumber()];

        if(isDefined(index)) {
          self.owner setclientomnvar("ui_proximity_alarm_status_" + index, 2);
        }
      }
    } else {
      self.var_bd7bd9a9984578a4 = undefined;

      if(isDefined(self.owner) && !self.fadeout && utility::time_has_passed(self.alarmstarttime, self.pingduration)) {
        fadetime = bundle.var_fb47a52006043d50 ?? 0;
        self.var_8b0d359a4366f3b5 game_utility::function_c6672ab2d442f695(fadetime);
        self.fadeout = 1;
      }

      if(self.fadeout && utility::time_has_passed(self.alarmstarttime, self.pingduration + fadetime)) {
        objective_state(self.uiobjid, "invisible");

        if(isDefined(self.owner) && self.owner player::isreallyalive()) {
          self.var_8b0d359a4366f3b5 game_utility::function_12b83090e6a63b86();
          self.var_8b0d359a4366f3b5 game_utility::questcircle_hidefromplayer(self.owner);
          self.fadeout = 0;
        }

        function_e665541370a8d1ef(0);
      }

      if(utility::time_has_passed(self.alarmstarttime, alarmduration)) {
        self setscriptablepartstate(#"alarm", #"idle");
        index = self.owner.var_ea6cbc6058faff89[self getentitynumber()];

        if(isDefined(index) && isDefined(self.owner)) {
          self.owner setclientomnvar("ui_proximity_alarm_status_" + index, 1);
        }
      }
    }

    waitframe();

    if(isDefined(self.var_69497665d1a4dfd9)) {
      timedelta = gettime() - loopstarttime;
      self.var_69497665d1a4dfd9 -= timedelta;

      if(self.var_69497665d1a4dfd9 <= 0) {
        self.var_69497665d1a4dfd9 = undefined;
      }
    }
  }
}

function function_cb89a40b21fa60a(alarmheight, alarmradius, var_985ce8f3061dd18f, forwardvector, upvector, var_2318f1c8d1611fab, var_b986e26ad42ed40) {
  var_daff95c6fc25deec = vectordot(upvector, (0, 0, 1));
  isonfloor = abs(var_daff95c6fc25deec) > var_2318f1c8d1611fab;
  anglecheck = !isonfloor && !var_b986e26ad42ed40;
  var_6511a540416498df = level.sharedfuncs[#"perceptive"][#"incrementcount"];
  var_7ac4550afe2c353 = level.sharedfuncs[#"perceptive"][#"decrementcount"];
  var_e27d32ef47f1c9ea = undefined;
  currtime = gettime();
  alarmentnum = self.entnum ?? utility::get_entity_number(self);

  if(!isDefined(self.enemies_detected)) {
    self.enemies_detected = [];
  }

  var_98affc41adf7e943 = arraycopy(self.enemies_detected);
  ents = utility::function_f754506ecfae9afb(self.origin, alarmradius, self.owner ?? undefined, alarmheight);

  foreach(ent in ents) {
    var_eee3e9c4c75199be = 1;

    if(!isDefined(ent)) {
      continue;
    }

    if(player_utility::isfriendly(self.team, ent)) {
      continue;
    }

    if(isDefined(ent.perks["specialty_lightfoot"])) {
      continue;
    }

    if(isDefined(ent.perks["specialty_ghost"])) {
      var_eee3e9c4c75199be = 0;
      ent utility::callsharedfunc(#"perk", #"activateperk", "specialty_ghost");
    }

    if(ent.var_ff102e941e8065c) {
      var_6814ea48363b4e56 = equipment_mp::function_84f2f5566ba29655(ent, ent.var_ff102e941e8065c, alarmradius, &function_48a1fba2880097f8);

      if(var_6814ea48363b4e56) {
        continue;
      }
    }

    if(ent ismeatshieldvictim()) {
      var_eee3e9c4c75199be = 0;
    }

    if(ent.spawnprotection) {
      continue;
    }

    entposition = ent utility::function_f02ebab438642e16();
    var_b500af9bdb1cade8 = ent getentitynumber();

    if(var_eee3e9c4c75199be && function_bccdf60ac2d583af(entposition, self.origin, alarmheight, alarmradius, upvector, forwardvector, anglecheck, var_985ce8f3061dd18f) && proximity_alarm_canseetarget(ent)) {
      if(!self.enemies_detected[var_b500af9bdb1cade8]) {
        thread utility::callsharedfunc(#"analytics", #"hash_c7076e2f7f3569a0", {
          #victim: ent, #attacker: self.owner, #grenade: self
        });
      }

      self.enemies_detected[var_b500af9bdb1cade8] = ent;

      if(!isDefined(var_e27d32ef47f1c9ea)) {
        var_e27d32ef47f1c9ea = ent;
      }

      ent.var_1a28d2aca55547f9[self.owner.team] = gettime();

      if(isDefined(var_98affc41adf7e943[var_b500af9bdb1cade8])) {
        var_98affc41adf7e943[var_b500af9bdb1cade8] = undefined;
      }

      if(self.bundle.var_e000a9bf54d9e5aa) {
        function_5fcbc8e502e5e6e9(ent);
      }

      if(isDefined(self.owner) && isDefined(self.owner.var_3d621f40a39d8966)) {
        if(!isDefined(self.owner.var_3d621f40a39d8966[var_b500af9bdb1cade8])) {
          self.owner.var_3d621f40a39d8966[var_b500af9bdb1cade8] = currtime;
        }
      }

      if(!isDefined(ent.var_31d3aa921f75646d[alarmentnum])) {
        ent.var_31d3aa921f75646d[alarmentnum] = self;
        ent notify(#"hash_60b7a7f5b22f9d8e");

        if(isDefined(var_6511a540416498df)) {
          ent[[var_6511a540416498df]](alarmentnum);
        }
      }
    }
  }

  foreach(entnum, ent in var_98affc41adf7e943) {
    if(isDefined(self.enemies_detected[entnum])) {
      if(self.bundle.var_e000a9bf54d9e5aa) {
        function_3c80fa3b48b4c1dc(ent);
      }

      self.enemies_detected[entnum] = undefined;
    }

    if(isDefined(ent.var_31d3aa921f75646d[alarmentnum])) {
      ent.var_31d3aa921f75646d[alarmentnum] = undefined;
      ent notify(#"hash_109a6ce8719e9377");

      if(isDefined(var_7ac4550afe2c353) && isDefined(self)) {
        ent[[var_7ac4550afe2c353]](alarmentnum);
      }
    }

    if(isDefined(self.owner) && isDefined(self.owner.var_3d621f40a39d8966[entnum])) {
      self.owner.var_3d621f40a39d8966[entnum] = undefined;
    }
  }

  return var_e27d32ef47f1c9ea;
}

function function_e665541370a8d1ef(showtoplayers, var_b075bf5fecbc413) {
  foreach(player in teams::getfriendlyplayers(self.team)) {
    if(!isDefined(player) || !player player::isreallyalive()) {
      continue;
    }

    circle = player === self.owner ? self.var_8b0d359a4366f3b5 : self.var_da852884b5d5c76c;

    if(showtoplayers) {
      circle game_utility::questcircle_showtoplayer(player);
      function_40f4d21225eb8b6(player, var_b075bf5fecbc413);
      continue;
    }

    circle game_utility::questcircle_hidefromplayer(player);
  }
}

function function_a9d717a35fa628b2(data) {
  if(player_utility::playersareenemies(self.owner, data.attacker)) {
    data.attacker equipment_mp::function_ada7da3083a6c593(self);
  }

  self notify(#"hash_59d20f63d8740ef8", data.attacker);
  thread proximity_alarm_destroy();
}

function add_buff(params) {
  if(isarray(self.var_30656af96b2ac2a4)) {
    self.var_30656af96b2ac2a4[self.var_30656af96b2ac2a4.size] = params.combatlink;

    if(!self.var_2695e71ddf32816c[params.combatlink.owner getentitynumber()]) {
      basepoints = rank::getscoreinfovalue(#"hash_7b3268716b13eeec") ?? 0;
      params.combatlink.owner thread points::doscoreevent(#"hash_7b3268716b13eeec", params.combatlink.weapon_object, basepoints * params.combatlink.var_352099d9d2836866);

      if(!isDefined(self.var_2695e71ddf32816c)) {
        self.var_2695e71ddf32816c = [];
      }

      self.var_2695e71ddf32816c[params.combatlink.owner getentitynumber()] = 1;
    }

    if(params.combatlink.owner != self.owner && !self.var_2b2f786d6b12c032) {
      self.owner thread points::doscoreevent(#"hash_25e1629f3588e56f", params.combatlink.weapon_object);
      self.var_2b2f786d6b12c032 = 1;
    }

    if(self.var_30656af96b2ac2a4.size == 1) {
      if(isDefined(self.headiconid) && isDefined(self.bundle.buffedheadicon)) {
        setheadiconimage(self.headiconid, self.bundle.buffedheadicon, 1);
      }

      self.var_d8d4ac6eb0fb08e7 = params.bundle.var_d8d4ac6eb0fb08e7 ?? undefined;
    }
  }
}

function remove_buff(params) {
  if(isarray(self.var_30656af96b2ac2a4)) {
    if(arraycontains(self.var_30656af96b2ac2a4, params.combatlink)) {
      self.var_30656af96b2ac2a4 = arrayremove(self.var_30656af96b2ac2a4, params.combatlink);

      if(self.var_30656af96b2ac2a4.size <= 0) {
        if(isDefined(self.headiconid) && isDefined(level.gamemodebundle.var_b96d2dfbabc4742d)) {
          setheadiconimage(self.headiconid, level.gamemodebundle.var_b96d2dfbabc4742d, 1);
        }

        self.var_d8d4ac6eb0fb08e7 = undefined;
      }
    }
  }
}

function function_d3982679953cfd53(params) {
  if(isDefined(self.proximity_alarms)) {
    foreach(proximity_alarm in self.proximity_alarms) {
      if(isDefined(proximity_alarm.team) && player_utility::isfriendly(proximity_alarm.team, self)) {
        proximity_alarm thread proximity_alarm_destroy();
      }
    }

    self.proximity_alarms = [];
  }
}

function function_93b885ae5bf2baef() {
  self endon(#"death");
  self.owner waittill(#"disconnect");
  thread proximity_alarm_destroy();
}

function function_b001f085d1f9c59() {
  self endon(#"death");
  level utility::waittill_any("game_ended", "bro_shot_start");
  thread proximity_alarm_destroy();
}

function proximity_alarm_destroy() {
  if(self.destroyed) {
    return;
  }

  equipment_interact::function_d5794740325fbfd4();
  self.destroyed = 1;
  self setscriptablepartstate(#"destroy", #"active", 0);
  self notify(#"death");
  var_98affc41adf7e943 = [];

  if(isDefined(self.owner) && isDefined(self.owner.var_3d621f40a39d8966)) {
    foreach(key, value in self.owner.var_3d621f40a39d8966) {
      ent = getentbynum(key);

      if(!isDefined(ent.var_31d3aa921f75646d)) {
        continue;
      }

      var_ed9c434c776d7b8a = 0;

      foreach(alarm in ent.var_31d3aa921f75646d) {
        if(alarm == self || alarm.owner != self.owner) {
          continue;
        }

        var_ed9c434c776d7b8a = 1;
        break;
      }

      if(!var_ed9c434c776d7b8a) {
        var_98affc41adf7e943[var_98affc41adf7e943.size] = key;
      }
    }

    foreach(num in var_98affc41adf7e943) {
      self.owner.var_3d621f40a39d8966[num] = undefined;
    }
  }

  if(isDefined(self.enemies_detected)) {
    var_7ac4550afe2c353 = level.sharedfuncs[#"perceptive"][#"decrementcount"];

    foreach(enemy in self.enemies_detected) {
      if(isDefined(enemy)) {
        enemy.var_31d3aa921f75646d[self getentitynumber()] = undefined;
        enemy notify(#"hash_109a6ce8719e9377");

        if(isDefined(var_7ac4550afe2c353) && isDefined(self)) {
          enemy[[var_7ac4550afe2c353]](self.entnum ?? utility::get_entity_number(self));
        }
      }
    }
  }

  if(utility::issharedfuncdefined(#"jamming_system", #"hash_c33ceb91d0ca7a9d")) {
    self[[utility::getsharedfunc(#"jamming_system", #"hash_c33ceb91d0ca7a9d")]](self);
  }

  challenges::function_3d7a169dbae062fb("equip_proximity_alarm", self.owner, undefined, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"end"), self.usedcount);
  namespace_9d8e359c3b1041e5::emp_debuff_deregister_sharedfunc(self);
  index = self.owner.var_ea6cbc6058faff89[self getentitynumber()];

  if(isDefined(self.owner) && isDefined(index)) {
    self.owner setclientomnvar("ui_proximity_alarm_status_" + index, 0);
    self.owner.var_ea6cbc6058faff89[self getentitynumber()] = undefined;

    if(self.owner.var_ea6cbc6058faff89.size == 0) {
      self.owner.var_ea6cbc6058faff89 = undefined;
    }
  }

  endtimems = (self.alarmstarttime ?? 0) + (self.pingduration ?? 0) * 1000;
  icondelaytimesec = max(endtimems - gettime(), 0) * 0.001;
  thread function_7adc36ca8aa2620b(icondelaytimesec, self.uiobjid);
  entityheadicons::setheadicon_deleteicon(self.headiconid);

  if(self.bundle.var_e000a9bf54d9e5aa) {
    thread function_9d70f22beeb2e308(self.enemies_detected);
  }

  wait 0.1;

  if(isDefined(self)) {
    self delete();
  }
}

function function_7adc36ca8aa2620b(delaytimesec, id) {
  var_da852884b5d5c76c = self.var_da852884b5d5c76c;
  var_8b0d359a4366f3b5 = self.var_8b0d359a4366f3b5;
  wait delaytimesec;

  if(isDefined(id)) {
    objidpoolmanager::returnobjectiveid(id);
  }

  if(isDefined(var_da852884b5d5c76c)) {
    var_da852884b5d5c76c game_utility::questcircle_delete();
  }

  if(isDefined(var_8b0d359a4366f3b5)) {
    var_8b0d359a4366f3b5 game_utility::questcircle_delete();
  }
}

function function_9da9fc0162131e4b(data) {
  self notify(#"hash_59d20f63d8740ef8", data.attacker);
  function_81b50fe1aad905f7(data.attacker, data.objweapon);
  thread proximity_alarm_destroy();
}

function function_81b50fe1aad905f7(attacker, objweapon) {
  if(player_utility::playersareenemies(self.owner, attacker)) {
    attacker thread points::doscoreevent(#"proximity_alarm_destroyed");
  }
}

function function_e32823b6349a2dd6() {
  self endon(#"death");
  level endon(#"game_ended");
  self.owner endon(#"disconnect");
  stuckdata = spawnStruct();
  childthread function_5335dc7e5a14e1a1(stuckdata);
  self waittill(#"missile_impact");
  return stuckdata;
}

function function_5335dc7e5a14e1a1(stuckdata) {
  self endon(#"missile_impact");
  self waittill(#"missile_stuck", stuckto);

  if(isDefined(stuckto)) {
    stuckdata.stuckto = stuckto;
  }

  self notify(#"missile_impact");
}

function proximity_alarm_canseetarget(target) {
  if(!isDefined(target)) {
    return false;
  }

  tracecontents = trace::create_contents(0, 1, 0, 1, 1, 1, 0, 1);
  defaultorigin = target.origin;
  tracepoints = [defaultorigin];

  if(isPlayer(target)) {
    headpos = (0, 0, 0);

    if(player::isreallyalive(target)) {
      headpos = target utility::function_f02ebab438642e16();
    }

    centerpos = (0, 0, 0);

    if(player::isreallyalive(target)) {
      centerpos = target utility::function_68061c3d21a6d57a();
    }

    tracepoints = [headpos, centerpos, defaultorigin];
  } else if(isagent(target)) {
    tracepoints = [defaultorigin + (0, 0, 1)];
  }

  ignorelist = [self, target];

  for(i = 0; i < tracepoints.size; i++) {
    if(!trace::ray_trace_passed(self.origin, tracepoints[i], ignorelist, tracecontents)) {
      return false;
    }

    return true;
  }

  return false;
}

function private function_534d3532b4ad3a50(params) {
  self.var_31d3aa921f75646d = undefined;
}

function private function_f3a47093d3bd868a(deathdata) {
  victim = deathdata.victim;
  attacker = deathdata.attacker;

  if(!function_b11036677b44984(victim, attacker)) {
    return;
  }

  if(!isDefined(deathdata.var_fbe5b36f4b7287d3)) {
    deathdata.var_fbe5b36f4b7287d3 = [];
  }

  var_ec16c6fd83592a02 = [];

  foreach(enemyalarm in victim.var_31d3aa921f75646d) {
    if(!isDefined(var_7b9da4b35d11a88b)) {
      var_7b9da4b35d11a88b = enemyalarm.weapon_object;
    }

    owner = enemyalarm.owner;

    if(!isDefined(owner)) {
      continue;
    }

    var_13891b5c5f700edc = owner getentitynumber();
    var_a53e8970c410606d = {};
    var_ec16c6fd83592a02[var_13891b5c5f700edc] = var_a53e8970c410606d;
    var_a53e8970c410606d.owner = owner;
    var_a53e8970c410606d.weaponobj = enemyalarm.weapon_object;
    deathdata.var_fbe5b36f4b7287d3[var_13891b5c5f700edc] = owner;

    if(attacker == owner) {
      owner thread gamelogic_mp::threadedsetweaponstatbyname(enemyalarm.weapon_object, 1, "debuff_kills");
      owner telemetry_mp::function_89a5d8fb8ed3a4fe(deathdata, owner, enemyalarm.birthtime, enemyalarm.weapon_object);
      owner.var_45726d48cb2933af = 1;
    } else {
      var_a53e8970c410606d.var_c09dde49284b36fb = 1;
      owner thread gamelogic_mp::threadedsetweaponstatbyname(enemyalarm.weapon_object, 1, "debuff_assists");
    }

    if(victim != attacker.var_a1d9cdbc40bf0afc) {
      function_7c85bd4742cf0192(attacker, victim);

      if(attacker.var_82691d97f38848f8 > 1 && attacker.var_82691d97f38848f8 % 2 == 0) {
        var_a53e8970c410606d.var_e1fe8abb37a5cc23 = 1;
      }
    }
  }

  if(!isDefined(deathdata.callbackeventdata)) {
    deathdata.callbackeventdata = [];
  }

  deathdata.callbackeventdata["proximity_alarm"] = var_ec16c6fd83592a02;

  if(isDefined(var_7b9da4b35d11a88b)) {
    victim thread gamelogic_mp::threadedsetweaponstatbyname(var_7b9da4b35d11a88b, 1, "killed_while_debuffed_by", undefined, attacker);
  }

  attacker thread cleankillcount();
}

function private function_f29b51de356d6120(deathdata) {
  victim = deathdata.victim;
  attacker = deathdata.attacker;

  if(victim.inlaststand) {
    laststandattacker = victim.laststanddowneddata.attacker;
    var_ec16c6fd83592a02 = victim.laststanddowneddata.callbackeventdata["proximity_alarm"];

    if(isDefined(var_ec16c6fd83592a02)) {
      foreach(var_a53e8970c410606d in var_ec16c6fd83592a02) {
        if(var_a53e8970c410606d.var_c09dde49284b36fb) {
          var_a53e8970c410606d.owner thread points::doscoreevent(#"proximity_alarm_assist", var_a53e8970c410606d.weaponobj);
        }

        if(var_a53e8970c410606d.var_e1fe8abb37a5cc23) {
          laststandattacker thread points::doscoreevent(#"double_prox_alarm", var_a53e8970c410606d.weaponobj);
        }
      }
    }
  } else if(!function_b11036677b44984(victim, attacker)) {
    return;
  }

  if(!isDefined(deathdata.var_fbe5b36f4b7287d3)) {
    deathdata.var_fbe5b36f4b7287d3 = [];
  }

  var_7b9da4b35d11a88b = undefined;

  foreach(enemyalarm in victim.var_31d3aa921f75646d) {
    if(!isDefined(var_7b9da4b35d11a88b)) {
      var_7b9da4b35d11a88b = enemyalarm.weapon_object;
    }

    owner = enemyalarm.owner;

    if(!isDefined(owner)) {
      continue;
    }

    var_13891b5c5f700edc = owner getentitynumber();
    deathdata.var_fbe5b36f4b7287d3[var_13891b5c5f700edc] = owner;

    if(attacker == owner) {
      basepoints = rank::getscoreinfovalue(#"hash_4149d820a2bb5048") ?? 0;
      finalpoints = enemyalarm.var_d8d4ac6eb0fb08e7 ? enemyalarm.var_d8d4ac6eb0fb08e7 * basepoints : basepoints;
      owner thread points::doscoreevent(#"hash_4149d820a2bb5048", enemyalarm.weapon_object, finalpoints);
      owner thread gamelogic_mp::threadedsetweaponstatbyname(enemyalarm.weapon_object, 1, "debuff_kills");
      owner telemetry_mp::function_89a5d8fb8ed3a4fe(deathdata, owner, enemyalarm.birthtime, enemyalarm.weapon_object);
      owner.var_45726d48cb2933af = 1;
    } else {
      owner thread points::doscoreevent(#"proximity_alarm_assist", enemyalarm.weapon_object);
      owner thread gamelogic_mp::threadedsetweaponstatbyname(enemyalarm.weapon_object, 1, "debuff_assists");
    }

    if(victim != attacker.var_a1d9cdbc40bf0afc) {
      function_7c85bd4742cf0192(attacker, victim);

      if(attacker.var_82691d97f38848f8 > 1 && attacker.var_82691d97f38848f8 % 2 == 0) {
        attacker thread points::doscoreevent(#"double_prox_alarm", enemyalarm.weapon_object);
      }
    }
  }

  if(isDefined(var_7b9da4b35d11a88b)) {
    victim thread gamelogic_mp::threadedsetweaponstatbyname(var_7b9da4b35d11a88b, 1, "killed_while_debuffed_by", undefined, attacker);
  }

  attacker thread cleankillcount();
}

function private function_b11036677b44984(victim, attacker) {
  if(!(victim.var_31d3aa921f75646d.size > 0)) {
    return false;
  }

  if(!isDefined(attacker)) {
    return false;
  }

  if(!player_utility::playersareenemies(attacker, victim)) {
    return false;
  }

  return true;
}

function private function_7c85bd4742cf0192(attacker, victim) {
  attacker.var_a1d9cdbc40bf0afc = victim;

  if(!isDefined(attacker.var_82691d97f38848f8)) {
    attacker.var_82691d97f38848f8 = 0;
  }

  attacker.var_82691d97f38848f8++;
}

function private cleankillcount() {
  self notify("6ebe725df83cb1bf");
  self endon("6ebe725df83cb1bf");
  self endon(#"death_or_disconnect");
  wait 2;
  self.var_82691d97f38848f8 = undefined;
  self.var_a1d9cdbc40bf0afc = undefined;
}

function function_54f86178a3a0c682(oldowner) {
  if(isDefined(self.var_8b0d359a4366f3b5.mapcircle)) {
    self.var_8b0d359a4366f3b5 game_utility::questcircle_hidefromplayer(oldowner);
  }

  if(isDefined(self.var_da852884b5d5c76c.mapcircle)) {
    foreach(player in teams::getfriendlyplayers(oldowner.team)) {
      if(!isDefined(player)) {
        continue;
      }

      self.var_da852884b5d5c76c game_utility::questcircle_hidefromplayer(player);
    }
  }

  objidpoolmanager::objective_mask_showtoplayerteam(self.uiobjid, self.owner);
}

function function_5fcbc8e502e5e6e9(victiment) {
  if(!isDefined(victiment.var_58308f67640961fe)) {
    if(squad_utility::shouldmodesetsquads()) {
      victiment.var_58308f67640961fe = outline::outlineenableforsquad(victiment, self.owner.team, self.owner.sessionsquadid, self.bundle.var_b646234b318f60cc, "equipment_lesser");
      return;
    }

    victiment.var_58308f67640961fe = outline::outlineenableforteam(victiment, self.owner.team, self.owner.sessionsquadid, self.bundle.var_b646234b318f60cc, "equipment_lesser");
  }
}

function function_3c80fa3b48b4c1dc(victiment) {
  if(isDefined(victiment.var_58308f67640961fe)) {
    outline::outlinedisable(victiment.var_58308f67640961fe, victiment);
  }

  victiment.var_58308f67640961fe = undefined;
}

function function_9d70f22beeb2e308(enemies_detected) {
  if(!isDefined(enemies_detected)) {
    return;
  }

  foreach(ent in enemies_detected) {
    function_3c80fa3b48b4c1dc(ent);
  }
}

function private function_48a1fba2880097f8(ent, delay, alarmradius) {
  self endon(#"death");
  equipment_mp::function_d1d291c51aa6d760(ent);
  thread function_10515716580363c1(ent, alarmradius);
  wait delay;

  if(equipment_mp::function_d84c6f0cac9c8a7(ent)) {
    equipment_mp::function_40ac4616989324cf(ent);
  }
}

function private function_10515716580363c1(ent, alarmradius) {
  self endon(#"death");

  while(true) {
    wait 0.1;

    if(function_b3f76427672a25a3(ent, alarmradius) && equipment_mp::function_543aba88a2550fe7(ent)) {
      equipment_mp::function_1a58b9ed0d786c51(ent);
      return;
    }
  }
}

function private function_b3f76427672a25a3(ent, radius) {
  return distance2dsquared(self.origin, ent.origin) > radius * radius;
}