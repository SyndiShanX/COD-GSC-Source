/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\emp_grenade.gsc
*******************************************************/

#using script_2b51dca51198db31;
#using script_34d8cc089bba023e;
#using script_3c8ea7f78632414c;
#using script_4ca4a30b15eb95bb;
#using script_4f9ce8d249a99f4a;
#using script_6549c4611bbb9960;
#using script_6995a3eb7d571a9f;
#using script_7b1e082b2533e255;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\script;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\challenges;
#using scripts\mp\damagefeedback;
#using scripts\mp\emp_debuff;
#using scripts\mp\equipment;
#using scripts\mp\events;
#using scripts\mp\gamescore;
#using scripts\mp\telemetry_mp;
#using scripts\mp\weapons;

#namespace emp_grenade;

function private autoexec function_9a873145510534c5() {
  level callback::add("init_grenade", &emp_init);
}

function emp_init(params) {
  weapons::registerusedcallback("emp_grenade", &emp_grenade_used);
  weapons::function_2cd25260a11d5e40("emp_grenade", &function_11cc79404d9a20ad);
  level callback::add(#"hash_2709fd1dd4cef88d", &function_38cf8364e4d8e652);
  level callback::add(#"hash_eb54ccc016130a88", &function_6d7acbafb1f4d32d);

  if(!isDefined(level.empgrenadesettings)) {
    bundle = level.equipment.table["equip_emp"].bundle;
    level.empgrenadesettings = {};
    level.empgrenadesettings.var_8a2c2a952c83b5d6 = bundle.var_8a2c2a952c83b5d6 ?? 0;
    level.empgrenadesettings.var_9e836a45e10f7a06 = bundle.var_f58fb49064506aa ?? 0;
    level.empgrenadesettings.var_d6d91677cc8d3dac = bundle.var_d6d91677cc8d3dac;
  }
}

function function_11cc79404d9a20ad(params) {
  self.var_552a1754d1897caa = undefined;
  bundle = equipment::function_3637cad9a44ab42("equip_emp");

  if(bundle.var_e36b84555e7df1d3 && params.weaponobject hasattachmenthash(bundle.var_e36b84555e7df1d3)) {
    self setclientomnvar("ui_show_9bang_submunition_count", 1);
    self setclientomnvar("ui_9bang_submunition_count", 0);
    thread function_1bde04190dd472f0(bundle);
  }
}

function function_1bde04190dd472f0(bundle) {
  self endon(#"disconnect", #"hash_5ba67e0118c2dc6");
  childthread function_be1ae158dd132d49();
  var_8ab58f4b1e958429 = bundle.var_b7044fb08a562952 ?? [];
  timepassed = 0;

  for(i = 0; i < var_8ab58f4b1e958429.size; i++) {
    threshold = var_8ab58f4b1e958429[i].var_4b29cf9954060056;
    var_b18172b327a1026b = threshold - timepassed;
    wait var_b18172b327a1026b;
    timepassed += var_b18172b327a1026b;
    self setclientomnvar("ui_9bang_submunition_count", i + 1);
    self.var_552a1754d1897caa = i + 1;
  }
}

function function_be1ae158dd132d49() {
  self waittill(#"death");
  self setclientomnvar("ui_show_9bang_submunition_count", 0);
  self setclientomnvar("ui_9bang_submunition_count", 0);
  self notify(#"hash_5ba67e0118c2dc6");
}

function emp_grenade_used(grenade) {
  self endon(#"disconnect");
  grenade endon(#"explode_end");
  grenade thread script::notifyafterframeend("death", "explode_end");
  ref = equipment_mp::getequipmentreffromweapon(grenade.weapon_object);
  grenade.tableinfo = equipment_mp::getequipmenttableinfo(ref);
  bundle = grenade.tableinfo.bundle;
  grenade.owner = self;
  grenade setentityowner(self);
  grenade setotherent(self);
  grenade.var_9577343e6ed74769 = grenade getentitynumber();
  var_6ed30aec353fd4dc = bundle.var_11063a6198dbd08b ?? 0;

  if(var_6ed30aec353fd4dc) {
    grenade.var_7563c9e8d353ca9a = &function_7fc200565a3156d9;
  }

  if(grenade getscriptablepartstate("windup") == "inactive") {
    grenade setscriptablepartstate("windup", "active");
  }

  damageradius = grenade.weapon_object ? getgrenadedamageradius(grenade.weapon_object) : getgrenadedamageradius("emp_grenade_mp");
  grenade.detonation_radius = damageradius;

  if(bundle.var_c7709714d768097c && grenade.weapon_object hasattachmenthash(bundle.var_c7709714d768097c)) {
    var_b2df48f9f91e6cfb = bundle.var_de96864b85b581a6 ?? 1.2;
    grenade.detonation_radius *= var_b2df48f9f91e6cfb;
  }

  if(bundle.var_e36b84555e7df1d3 && grenade.weapon_object hasattachmenthash(bundle.var_e36b84555e7df1d3)) {
    grenade.scoreeventlist = [];
    var_75efa27f660c7c41 = 1;
  }

  if(!isweapondetonationtimed(grenade.weapon_object)) {
    fusetime = bundle.var_32ebde154664fc8a ?? (isai(self) ? getgrenadefusetimeai(grenade.weapon_object) : getgrenadefusetime(grenade.weapon_object)) * 0.001;

    if(var_75efa27f660c7c41) {
      self notify(#"hash_5ba67e0118c2dc6");
      self setclientomnvar("ui_show_9bang_submunition_count", 0);
      self setclientomnvar("ui_9bang_submunition_count", 0);
      thread function_f0d9ea22132f8caa(grenade, bundle, fusetime);
    } else {
      grenade thread function_ca91db4a2f5f2270(fusetime);
    }
  } else {
    assert(!var_75efa27f660c7c41, "<dev string:x24>");
  }

  grenade waittill(#"explode", position);
  var_939069e9b04b3fab = function_a87006e57305d085(grenade, position);

  if(var_939069e9b04b3fab < 1) {
    return;
  }

  challenges::function_3d7a169dbae062fb(ref, self, undefined, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"), var_939069e9b04b3fab);
}

function private function_ca91db4a2f5f2270(fusetime) {
  self notify(#"hash_11d71869d608e125");
  self endon(#"hash_11d71869d608e125");
  self endon(#"explode");
  wait fusetime;

  if(self) {
    self detonate();
  }
}

function function_a87006e57305d085(grenade, position, var_33336f93dcce45c9 = 0, var_d44328996103fb7b = 0, istactical = 1) {
  var_939069e9b04b3fab = 0;
  detonation_radius = grenade.detonation_radius ?? 390;
  ents = emp_debuff::empdebuff_get_emp_ents(position, detonation_radius);
  objweapon = makeweapon(grenade.weapon_object.basenamehash ?? "emp_grenade_mp");

  foreach(ent in ents) {
    entowner = ent.owner;

    if(isDefined(entowner)) {
      if(!player_utility::playersareenemies(self, entowner) && !player_utility::playersareenemies(self, ent)) {
        continue;
      }

      if(var_d44328996103fb7b && (entowner == self || isDefined(entowner.team) && isDefined(self.team) && entowner.team == self.team)) {
        continue;
      }
    } else if(isPlayer(ent)) {
      continue;
    }

    if(var_d44328996103fb7b && ent vehicle::is_vehicle() && isDefined(self.team)) {
      if(vehicle::function_977daeae4e2f0e30(ent, self.team)) {
        continue;
      }
    }

    callback::callback(#"hash_b99dff90394eb45e", {
      #objweapon: objweapon, #idamage: 0, #inflictor: self, #attacker: self, #victim: ent
    });
    data = damage_utility::packdamagedata(self, ent, 1, objweapon, "MOD_EXPLOSIVE", grenade, position);
    data.var_33336f93dcce45c9 = var_33336f93dcce45c9;
    data.var_9577343e6ed74769 = grenade.var_9577343e6ed74769;
    data.istactical = istactical;
    data.scoreevent = data.victim.bundle.empedscoreevent;

    if(data.victim && isent(data.victim) && isagent(data.victim)) {
      var_1e11ba5d1468d64f = grenade.bundle.var_110adeca7d528363;

      if(var_1e11ba5d1468d64f) {
        data.scoreevent = var_1e11ba5d1468d64f;
      }
    }

    thread function_8414fd72ca678da3(data);
    var_939069e9b04b3fab++;
  }

  if(var_939069e9b04b3fab >= 3) {
    thread points::doscoreevent(#"emp_triple_disrupt", objweapon);
  }

  players = getplayersinradius(position, detonation_radius);

  foreach(player in players) {
    if(var_d44328996103fb7b && player == self) {
      continue;
    }

    if(isDefined(player.perks["specialty_tac_mask"]) && isDefined(player.perks["specialty_emp_immunity"])) {
      if(level.gamemodebundle.var_7aa3d55e72a5c0d1 == #"right") {
        player perks::function_142df1226093bce0("specialty_tac_mask");
      } else {
        player perks::activateperk("specialty_tac_mask");
      }

      continue;
    } else if(isDefined(player.perks["specialty_emp_immunity"])) {
      player utility::callsharedfunc(#"specialty_emp_immunity", #"activate");
      continue;
    }

    if(!player emp_debuff::can_be_empd()) {
      continue;
    }

    if(player != self && !player_utility::playersareenemies(self, player)) {
      continue;
    }

    data = damage_utility::packdamagedata(self, player, 1, objweapon, "MOD_EXPLOSIVE", grenade, position);
    data.var_33336f93dcce45c9 = var_33336f93dcce45c9;
    data.var_9577343e6ed74769 = grenade.var_9577343e6ed74769;

    if(data.var_9577343e6ed74769 && player != self) {
      data.scoreevent = player.var_7cd86348fc758d00 ?? #"emped_player";
    }

    thread _emp_grenade_apply_player(data);
  }

  return var_939069e9b04b3fab;
}

function private function_f0d9ea22132f8caa(grenade, bundle, var_8ca2dc3570ead67f) {
  grenade endon(#"explode");
  self endon(#"disconnect");
  var_8ab58f4b1e958429 = bundle.var_b7044fb08a562952 ?? [];
  var_7901253450d5b04e = -1;
  var_87fc4d96fb78efe0 = min(self.var_552a1754d1897caa ?? 0, var_8ab58f4b1e958429.size);

  for(i = 0; i < var_87fc4d96fb78efe0; i++) {
    threshold = var_8ab58f4b1e958429[i].var_4b29cf9954060056;

    if(threshold > var_7901253450d5b04e) {
      interval = var_8ab58f4b1e958429[i].var_1e39bc6954955d87 ?? 0;

      if(interval > 0) {
        wait interval;
      }

      thread function_87231feb546a65e3(grenade, 0.01, (0, 0, 0));
      var_7901253450d5b04e = threshold;
      continue;
    }

    assertmsg("<dev string:x9e>");
  }

  self.var_552a1754d1897caa = undefined;

  if(var_7901253450d5b04e == -1) {
    interval = var_8ca2dc3570ead67f;
  } else {
    interval = bundle.var_cdd0b2ae1f1d23e6 ?? 0;
  }

  grenade thread function_ca91db4a2f5f2270(interval);
}

function private function_87231feb546a65e3(grenade, fusetime, launchvelocity) {
  grenade endon(#"explode");
  self endon(#"disconnect");

  if(grenade.origin) {
    var_fad30ec8a2f036ef = grenade.bundle.var_25880029ae607656;
    assert(var_fad30ec8a2f036ef, "<dev string:x122>");
    var_a145ac42cf6536d1 = magicgrenademanual(var_fad30ec8a2f036ef, grenade.origin, launchvelocity, fusetime, self);

    if(var_a145ac42cf6536d1) {
      var_a145ac42cf6536d1.owner = self;
      var_a145ac42cf6536d1 setentityowner(self);
      var_a145ac42cf6536d1 setotherent(self);
      var_a145ac42cf6536d1 waittill(#"explode", var_e9032dfaf64233f4);

      if(grenade) {
        function_a87006e57305d085(grenade, var_e9032dfaf64233f4, 1);
      }
    }
  }
}

function function_7fc200565a3156d9(data) {
  var_33336f93dcce45c9 = data.var_33336f93dcce45c9;
  event = data.scoreevent;

  if(data.attacker && data.victim && data.attacker != data.victim) {
    if(isent(data.victim)) {
      victimentnum = data.victim getentitynumber();
    }

    if(!isent(data.victim) || !isPlayer(data.victim)) {
      data.attacker thread damagefeedback::updatedamagefeedback("hitequip");
    }

    hitmarkersoundalias = utility::callsharedfunc(#"hud", #"hash_785d65fc31ffd85", 0);

    if(hitmarkersoundalias) {
      data.attacker playlocalsound(hitmarkersoundalias);
    }

    if(!event) {
      return;
    }

    if(var_33336f93dcce45c9) {
      if(data.inflictor.scoreeventlist) {
        if(!data.inflictor.scoreeventlist[victimentnum]) {
          if(data.inflictor) {
            data.inflictor.scoreeventlist[victimentnum] = 1;
          }

          data.attacker thread points::doscoreevent(event, data.objweapon);
        }
      }

      return;
    }

    if(data.inflictor.scoreeventlist) {
      if(!data.inflictor.scoreeventlist[victimentnum]) {
        if(data.inflictor) {
          data.inflictor.scoreeventlist[victimentnum] = 1;
        }

        data.attacker thread points::doscoreevent(event, data.objweapon);
      }

      return;
    }

    data.attacker thread points::doscoreevent(event, data.objweapon);
  }
}

function private function_8414fd72ca678da3(data) {
  if(isent(data.victim) && isagent(data.victim) && isPlayer(data.attacker) && data.istactical) {
    if(!isDefined(data.victim.var_406b99690f112c)) {
      data.victim.var_406b99690f112c = [];
    }

    data.victim.var_406b99690f112c[data.victim.var_406b99690f112c.size] = data.attacker.guid;
  }

  data.time = level.empgrenadesettings.var_8a2c2a952c83b5d6;
  emp_debuff::apply_emp_struct(data);

  if(isDefined(data.victim.owner) && player_utility::playersareenemies(data.victim.owner, self)) {
    if(data.victim vehicle::is_vehicle() && !data.victim vehicle::is_killstreak()) {
      killstreaks::givescoreforempedvehicle();
    }

    events::function_1d9f79096df1fbbd(data.victim, data.attacker, data.objweapon);
  }

  _emp_grenade_end_early(data, level.empgrenadesettings.var_8a2c2a952c83b5d6);

  if(isent(data.victim) && isagent(data.victim) && isPlayer(data.attacker) && data.victim.var_406b99690f112c) {
    data.victim.var_406b99690f112c = arrayremove(data.victim.var_406b99690f112c, data.attacker.guid);
  }

  if(isDefined(data.victim)) {
    data.victim emp_debuff::remove_emp();
  }
}

function private _emp_grenade_apply_player(data) {
  emp_debuff::apply_emp_struct(data, 0, 0, 1);
  data.victim emp_debuff::play_emp_scramble(5, 1);

  if(data.attacker != data.victim) {
    gamescore::trackdebuffassist(data.attacker, data.victim, data.objweapon.basename);
    data.victim.var_5fc9c035a82359d6 = {
      #weaponobj: data.objweapon
    };
    telemetry_mp::function_594cbdc6a4d8098a(data.victim, data.attacker, data.objweapon, data.var_9577343e6ed74769);
  }

  if(level.empgrenadesettings.var_d6d91677cc8d3dac) {
    data.victim shellshock_utility_cpmp::_shellshock(%"emp", #"stun", level.empgrenadesettings.var_9e836a45e10f7a06, 1);
  }

  _emp_grenade_end_early(data, level.empgrenadesettings.var_9e836a45e10f7a06 ?? 6);

  if(isDefined(data.victim)) {
    data.victim.var_5fc9c035a82359d6 = undefined;
    data.victim emp_debuff::remove_emp();
    data.victim emp_debuff::stop_emp_scramble(5, 1);

    if(data.attacker != data.victim) {
      telemetry_mp::function_edb43d25c7bd56c6(data.victim, data.objweapon, data.var_9577343e6ed74769);

      if(player::isreallyalive(data.attacker)) {
        gamescore::untrackdebuffassist(data.attacker, data.victim, data.objweapon.basename);
      }
    }
  }
}

function private _emp_grenade_end_early(data, duration) {
  data.victim endon(#"death_or_disconnect");
  level endon(#"game_ended");
  wait duration;
}

function private function_d20a0e50d34fbd9b(params) {
  attacker = self;
  victim = params.victim;

  if(!isDefined(victim) || !isPlayer(attacker)) {
    return;
  }

  foreach(attackerguid in victim.var_406b99690f112c) {
    if(attackerguid == attacker.guid) {
      attacker.var_c6835bd1faf41221 = 1;
    }
  }
}

function private function_38cf8364e4d8e652(params) {
  attacker = self;
  victim = params.victim;
  function_d20a0e50d34fbd9b(params);

  if(!isPlayer(victim) || !isPlayer(attacker)) {
    return;
  }

  if(!level.teambased) {
    return;
  }

  if(victim.team == attacker.team || !victim.var_5fc9c035a82359d6) {
    return;
  }

  attacker.modifiers["emp_finished"] = victim.var_5fc9c035a82359d6.weaponobj;
  empweapon = equipment_mp::getweaponfromequipmentref("equip_emp");

  foreach(var_f13db4ac907aa472 in victim.var_d67dc380fc0f8c7c[empweapon.basenamehash ?? "emp_grenade_mp"]) {
    var_379a0f39e0147743 = var_f13db4ac907aa472.attacker;

    if(var_379a0f39e0147743 == attacker) {
      attacker.var_c6835bd1faf41221 = 1;
      continue;
    }

    if(!isDefined(self.modifiers["EMPAssistList"])) {
      self.modifiers["EMPAssistList"] = [];
    }

    if(!function_978bde7975eb37(self.modifiers["EMPAssistList"], var_379a0f39e0147743)) {
      var_32687339cd7ffa62 = spawnStruct();
      var_32687339cd7ffa62.player = var_379a0f39e0147743;
      var_32687339cd7ffa62.empweapon = empweapon;
      self.modifiers["EMPAssistList"][self.modifiers["EMPAssistList"].size] = var_32687339cd7ffa62;
    }
  }
}

function function_9e4362841ea3a4fa(instance) {
  if(!isDefined(instance.equipmentref)) {
    return false;
  }

  return instance.equipmentref == "equip_emp";
}

function function_6d7acbafb1f4d32d(params) {
  if(self.modifiers["emp_finished"]) {
    thread points::doscoreevent(#"emp_finished", self.modifiers["emp_finished"]);
  }

  if(self.modifiers["EMPAssistList"].size > 0) {
    foreach(struct in self.modifiers["EMPAssistList"]) {
      struct.player thread points::doscoreevent(#"hash_b4cb181cdefd0ce1", struct.empweapon);
    }
  }
}

function function_978bde7975eb37(structarray, targetplayer) {
  foreach(struct in structarray) {
    if(struct.player == targetplayer) {
      return true;
    }
  }

  return false;
}