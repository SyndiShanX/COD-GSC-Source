/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\vehicles\damage.gsc
******************************************/

#using script_2b51dca51198db31;
#using script_3528d80049ffbcc0;
#using script_353e34c229ca1589;
#using script_3c8ea7f78632414c;
#using script_5ad24b30e5045cbe;
#using script_629fd7d4479d556d;
#using script_6995a3eb7d571a9f;
#using script_734dce84c468439b;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_omnvar_utility;
#using scripts\mp\damage;
#using scripts\mp\damagefeedback;
#using scripts\mp\events;

#namespace damage;

function init() {
  if(!isDefined(level.vehicles)) {
    level.vehicles = spawnStruct();
  }

  init_damage_callback_data();
}

function init_damage_callback_data() {
  assert(isDefined(level.vehicles), "<dev string:x24>");
  level.vehicles.damagecallback = &callback_vehicledamage;
  level.vehicles.deathcallback = &callback_vehicledeath;
  data = spawnStruct();
  data.premoddamagecallbacks = [];
  data.postmoddamagecallbacks = [];
  data.deathcallbacks = [];
  data.var_4fd75520421f29dd = [];
  level.vehicles.damagecallbacks = data;
}

function get_pre_mod_damage_callback(ref) {
  assert(isDefined(level.vehicles), "<dev string:x6e>");
  assert(isDefined(level.vehicles.damagecallbacks), "<dev string:xb5>");
  return level.vehicles.damagecallbacks.premoddamagecallbacks[ref];
}

function get_post_mod_damage_callback(ref) {
  assert(isDefined(level.vehicles), "<dev string:x10c>");
  assert(isDefined(level.vehicles.damagecallbacks), "<dev string:x154>");
  return level.vehicles.damagecallbacks.postmoddamagecallbacks[ref];
}

function get_death_callback(ref) {
  assert(isDefined(level.vehicles), "<dev string:x1ac>");
  assert(isDefined(level.vehicles.damagecallbacks), "<dev string:x1ea>");
  return level.vehicles.damagecallbacks.deathcallbacks[ref];
}

function private function_e481109de5633970(ref) {
  assert(isDefined(level.vehicles), "<dev string:x238>");
  assert(isDefined(level.vehicles.damagecallbacks), "<dev string:x282>");
  return level.vehicles.damagecallbacks.var_4fd75520421f29dd[ref];
}

function set_pre_mod_damage_callback(ref, func) {
  assert(isDefined(level.vehicles), "<dev string:x2dc>");
  assert(isDefined(level.vehicles.damagecallbacks), "<dev string:x323>");
  level.vehicles.damagecallbacks.premoddamagecallbacks[ref] = func;
}

function set_post_mod_damage_callback(ref, func) {
  assert(isDefined(level.vehicles), "<dev string:x37a>");
  assert(isDefined(level.vehicles.damagecallbacks), "<dev string:x3c2>");
  level.vehicles.damagecallbacks.postmoddamagecallbacks[ref] = func;
}

function set_death_callback(ref, func) {
  assert(isDefined(level.vehicles), "<dev string:x41a>");
  assert(isDefined(level.vehicles.damagecallbacks), "<dev string:x458>");
  level.vehicles.damagecallbacks.deathcallbacks[ref] = func;
}

function function_9fa090b5ca027c76(ref, func) {
  assert(isDefined(level.vehicles), "<dev string:x41a>");
  assert(isDefined(level.vehicles.damagecallbacks), "<dev string:x458>");

  if(!isDefined(level.vehicles.damagecallbacks.var_4fd75520421f29dd[ref])) {
    level.vehicles.damagecallbacks.var_4fd75520421f29dd[ref] = [];
  }

  level.vehicles.damagecallbacks.var_4fd75520421f29dd[ref] = arraycombineunique(level.vehicles.damagecallbacks.var_4fd75520421f29dd[ref], [func]);
}

function callback_vehicledamage(inflictor, attacker, damage, dflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, attachtagname, partname, eventid) {
  self endon(#"death");
  data = damage_utility::packdamagedata(attacker, self, damage, objweapon, meansofdeath, inflictor, point, dir, modelindex, attachtagname, partname, undefined, dflags, eventid, hitloc);

  if(inflictor.superinfo) {
    data.var_2b24a6314418af4 = inflictor.superinfo;
  }

  if(inflictor.streakinfo) {
    data.var_9757ca0e774a004b = inflictor.streakinfo;
  }

  data.timeoffset = timeoffset;
  callback_vehicledamage_internal(data);
}

function callback_vehicledamage_internal(data) {
  if(isDefined(data.attacker) && data.attacker.classname == "worldspawn") {
    data.attacker = undefined;
  }

  if(!isPlayer(data.attacker)) {
    if(isDefined(data.attacker) && isDefined(data.attacker.owner)) {
      data.attacker = data.attacker.owner;
    } else if(isDefined(data.inflictor)) {
      if(isPlayer(data.inflictor)) {
        data.attacker = data.inflictor;
      } else {
        data.attacker = data.inflictor.owner;
      }
    } else {
      data.attacker = undefined;
    }
  }

  if(isDefined(level.hostmigrationtimer)) {
    return;
  }

  if(isDefined(data.attacker) && !isDefined(_validateattacker(data.attacker))) {
    return;
  }

  if(game_utility_mp::function_43d0b7eee27d70d(data.attacker) == "postgame") {
    return;
  }

  if(data.damage <= 0) {
    return;
  }

  if(vehicle::is_god()) {
    return;
  }

  if(should_filter_out_friendly_damage(data) && filter_out_friendly_damage(self, data.attacker)) {
    vehicle_damage::function_a964146d900cef25(self, data);
    return;
  }

  if(self.var_c82fdb1998fb5a8e) {
    vehicle_damage::function_eefd0f962152cc9f(self, data, data.damage);
    vehicle_damage::function_751760054809604d(data);
    return;
  }

  bulletdamage = utility::isbulletdamage(data.meansofdeath);

  if(bulletdamage) {
    if(isPlayer(data.attacker) && (!isDefined(data.inflictor) || data.inflictor == data.attacker || entity::isturret(data.inflictor))) {
      attackervehicle = data.attacker vehicle::get_vehicle();

      if(isDefined(data.attacker.externalvehicle)) {
        attackervehicle = data.attacker.externalvehicle;
      }

      if(!isDefined(level.var_90c6d74d480fb593)) {
        level.var_90c6d74d480fb593 = getdvarint(@ "hash_de6cc6ced551f5f7", 0);
      }

      if(attackervehicle == self && (level.var_90c6d74d480fb593 || !vehicle::function_8266feb1ae1c46bd(self, data.attacker))) {
        return;
      }
    }
  }

  if(isexplosivedamagemod(data.meansofdeath) && !vehicle_damage::function_f2a732b19943daa0(data)) {
    return;
  }

  if(self.bundle.equipmentinteractions) {
    utility::callsharedfunc(#"hash_969c382600ba3000", #"on_hit", self, data.attacker, data.inflictor, data.objweapon);
  }

  if(utility::callsharedfunc(#"hash_f83d1f091b9a1e8e", #"hash_66b1e84edc00b2fe", data.objweapon)) {
    return;
  }

  unmodifieddamage = data.damage;
  vehiclename = vehicle::get_ref();

  if(isDefined(vehiclename)) {
    premoddamagecallback = get_pre_mod_damage_callback(vehiclename);

    if(isDefined(premoddamagecallback)) {
      shouldcontinue = self[[premoddamagecallback]](data);

      if(!shouldcontinue) {
        vehicle_damage::function_a964146d900cef25(self, data);
        return;
      }
    }
  }

  if(non_player_should_ignore_damage(data.attacker, data.objweapon, data.inflictor, data.meansofdeath)) {
    return;
  }

  if(isDefined(level.modifyvehicledamage)) {
    data.damage = self[[level.modifyvehicledamage]](data);
  }

  if(isarray(level.var_6c2fb896a2ebe7d9)) {
    modified_damage = data.damage;

    foreach(func in level.var_6c2fb896a2ebe7d9) {
      new_damage = self[[func]](data);

      if(new_damage != -1) {
        modified_damage = new_damage;
      }
    }

    data.damage = modified_damage;
  }

  if(data.damage <= 0) {
    return;
  }

  var_81430703f4f6c83d = vehicle_damage::function_eefd0f962152cc9f(self, data, data.damage);
  vehicle_damage::modify_vehicle_damage(data);

  if(!level.var_deb9d2b3de25799b) {
    if(data.meansofdeath == "MOD_MELEE") {
      if(killstreak::function_17736ca3e3ad4382(vehiclename)) {} else {
        allowmeleedamage = 0;

        if(isDefined(vehiclename) && vehicle_damage::get_data(vehiclename).allowmeleedamage) {
          allowmeleedamage = 1;
        }

        if(!allowmeleedamage && isDefined(level.modeallowmeleevehicledamage)) {
          allowmeleedamage = self[[level.modeallowmeleevehicledamage]](data);
        }

        if(!allowmeleedamage) {
          data.damage = 0;
        }
      }
    } else if(data.meansofdeath == "MOD_IMPACT") {
      if(isDefined(vehiclename) && !vehicle_damage::get_data(vehiclename).allowimpactdamage) {
        if(killstreak::function_17736ca3e3ad4382(vehiclename) || vehiclename == "assault_drone" || vehiclename == "ground_drone_unit") {
          if(weapon::isthrowingknife(data.objweapon) || weapon::isthrowingstar(data.objweapon)) {
            data.damage = self.maxhealth;
          } else {
            data.damage = 0;
          }
        } else if(isDefined(vehiclename) && weapon::function_33e74163843b348e(data.objweapon)) {
          data.damage = vehicle_damage::get_mod_damage(data.damage, self, data.objweapon, data.attacker);
        } else {
          data.damage = 0;
        }
      }
    } else if(isexplosivedamagemod(data.meansofdeath) || data.meansofdeath == "MOD_FIRE") {
      if(isDefined(level.modeignorevehicleexplosivedamage) && self[[level.modeignorevehicleexplosivedamage]](data)) {
        data.damage = 0;
      } else if(issmallsplashdamage(data.objweapon) && !isDefined(self.streakinfo)) {
        data.damage = 0;
      } else if(data.meansofdeath == "MOD_EXPLOSIVE_BULLET" && isDefined(vehiclename)) {
        data.damage = vehicle_damage::get_mod_damage(data.damage, self, data.objweapon, data.attacker);
      } else if(isDefined(vehiclename)) {
        data.damage = vehicle_damage::get_hit_damage(data.damage, self, data.objweapon);
      }
    } else if(bulletdamage) {
      if(isspreadweapon(data.objweapon)) {
        data.damage = spreadshotdamagemod(self, data.attacker, data.objweapon, data.damage, data.idflags);

        if(isDefined(vehiclename)) {
          data.damage = vehicle_damage::get_mod_damage(data.damage, self, data.objweapon, data.attacker);
        }
      } else if(damage_utility::iscrossbowdamage(data.objweapon)) {
        if(isDefined(vehiclename) && (killstreak::function_17736ca3e3ad4382(vehiclename) || vehiclename == "assault_drone")) {
          data.damage = self.maxhealth;
        } else if(shouldcrossbowhitmarker(self, data)) {
          data.damage = 1;
        } else {
          data.damage = 0;
        }
      } else {
        var_c04d36d92a6f0731 = vehicle_damage::get_hit_damage(data.damage, self, data.objweapon);

        if(var_c04d36d92a6f0731 != data.damage) {
          data.damage = var_c04d36d92a6f0731;
        } else if(isDefined(vehiclename)) {
          data.damage = vehicle_damage::get_mod_damage(data.damage, self, data.objweapon, data.attacker ?? data.inflictor);
        }
      }
    }
  }

  if(vehicle::function_489676b1e572ee24()) {
    minhealth = vehicle_damage::function_8c4b44320250db18(self, vehiclename) + 1;
    maxdamage = self.health - minhealth;
    data.damage = min(maxdamage, data.damage);

    if(data.damage <= 0) {
      data.damage = 1;
      self.health += 1;
    }
  }

  if(data.damage != 0) {
    data.damage = max(1, data.damage * var_81430703f4f6c83d);
  }

  vehicle_damage::log_event(self, data);

  if(isDefined(vehiclename)) {
    postmoddamagecallback = get_post_mod_damage_callback(vehiclename);

    if(isDefined(postmoddamagecallback)) {
      shouldcontinue = self[[postmoddamagecallback]](data);

      if(!shouldcontinue) {
        return;
      }
    }
  }

  vehicleref = vehicle::get_ref();

  if(isDefined(vehicleref) && !vehicle::isvehiclehusk()) {
    vehicledata = vehicle_damage::get_data(vehicleref);

    if(isDefined(vehicledata) && vehicledata.scrapassist) {
      killstreaks::updatescrapassistdata(data.attacker, data.damage);
    }
  }

  shouldskipburndown = vehicle_damage::function_bbbc556bc9d51672(data);

  if(!shouldskipburndown) {
    damagestate = vehicle_damage::get_state();

    if(damagestate == "heavy") {
      damagemod = isexplosivedamagemod(data.meansofdeath) || data.meansofdeath == "MOD_FIRE" ? 0.15 : 0.25;
      data.damage *= damagemod;
    }
  }

  vehicle_damage::update_state(data, shouldskipburndown, 1);
  vehicle_damage::function_751760054809604d(data);
  vehicle_omnvar::function_ca8a66bb3a611610(self, data);
  thread vehicle_interact::on_damage(data);

  if(!isDefined(data.damage) || data.damage <= 0) {
    assert(isDefined(data.damage), "<dev string:x4a6>");
    return;
  }

  if(level.vehiclegod) {
    data.damage = 0;
  }

  non_player_log_attacker_data(data);

  if(vehicle::is_killstreak()) {
    function_5c52d54234e3d0(data);
  }

  modifieddamage = data.damage;
  modifieddamageratio = 1 - max(unmodifieddamage - modifieddamage, 0) / unmodifieddamage;
  damageisfatal = data.damage >= self.health;
  iscriticaldamage = data.isrearcriticaldamage || data.issidecriticaldamage;
  hitmarkertype = "hitequip";

  if(self.var_bdc51be80cbeef82) {
    hitmarkertype = "hitextrahealth";
  }

  if(getdvarint(@ "hash_1db87c3b655b5645", 0) == 1 && damageisfatal) {
    hitmarkertype = "hitveharmorbreak";
  } else if(level.projectbundle.var_4b0a96a3b624c9ec) {
    if(data.var_cb916f2feae7c8bd) {
      hitmarkertype = "vehicleengine";
    } else if(data.iswheeldamage) {
      hitmarkertype = "vehiclewheel";
    } else if(data.isdoordamage) {
      hitmarkertype = "vehicledoor";
    }

    if(data.var_1870b782aa5a399c) {
      hitmarkertype = "minigunmodule";
    } else if(data.var_dd3e9795a8b0c772) {
      hitmarkertype = "gasgrenademodule";
    } else if(data.var_41e6bccd18c3ff31) {
      hitmarkertype = "dronemodule";
    }

    if(data.var_82d2e439f09ab8e2) {
      hitmarkertype += data.var_82d2e439f09ab8e2;
    }
  }

  occupants = vehicle_occupancy::get_all_occupants(self, 0);

  if(occupants) {
    foreach(player in occupants) {
      if(isDefined(player.perks["specialty_repair_occupied_vehicle"])) {
        hitmarkertype = "hitvehiclerepair";
        break;
      }
    }
  }

  if(iscriticaldamage && isDefined(data.objweapon.basename)) {
    switch (data.objweapon.basename) {
      case #"hash_8c12df11df01f306":
        break;
      default:
        data.attacker thread points::givexpwithtext(#"critical_vehicle_damage");
        break;
    }
  }

  targetent = -1;

  if(getdvarint(@ "hash_1db87c3b655b5645", 0) == 1 && !vehicle::isvehiclehusk()) {
    if(damageisfatal) {
      deathpoint = spawn("script_model", self.origin);
      deathpoint setentityowner(data.attacker);
      deathpoint utility::delaycall(3, &delete);
      targetent = deathpoint getentitynumber();
    } else {
      targetent = self getentitynumber();
    }
  }

  if(isDefined(data.attacker)) {
    var_7731d58f6f82f082 = {
      #mod: data.meansofdeath, #direction_vec: data.direction_vec, #point: data.point, #objweapon: data.objweapon, #victim: self
    };
    data.attacker damagefeedback::updatedamagefeedback(hitmarkertype, damageisfatal, iscriticaldamage, "hitequip", undefined, 1, targetent, undefined, undefined, var_7731d58f6f82f082);
  }

  vehicle_occupancy::update_damage_feedback(data);
  callback::callback(#"vehicle_damage", data);

  if(damageisfatal) {
    if(!isent(self)) {
      return;
    }

    if(isDefined(self.deathcallback)) {
      self thread[[self.deathcallback]](data.inflictor, data.attacker, data.damage, data.idflags, data.meansofdeath, data.objweapon, data.point, data.direction_vec, data.hitloc, data.timeoffset, data.modelindex, data.partname);
      return;
    }

    if(isDefined(level.vehicles) && isDefined(level.vehicles.deathcallback)) {
      self thread[[level.vehicles.deathcallback]](data);
      return;
    }

    self vehicle_finishdamage(data.inflictor, data.attacker, int(data.damage), data.idflags, data.meansofdeath, data.objweapon, data.point, data.direction_vec, data.hitloc, data.timeoffset, data.modelname, #"tag_origin", data.partname);
    return;
  }

  self vehicle_finishdamage(data.inflictor, data.attacker, int(data.damage), data.damageflags, data.meansofdeath, data.objweapon, data.point, data.direction_vec, data.hitloc, data.timeoffset, data.modelname, data.attachtagname, data.partname);
}

function callback_vehicledeath(data) {
  if(!isDefined(data.attacker) && isDefined(self.burndownattacker)) {
    data.attacker = self.burndownattacker;
  }

  if((!isDefined(data.objweapon) || isnullweapon(data.objweapon)) && isDefined(self.burndownweapon)) {
    data.objweapon = self.burndownweapon;
  }

  vehiclename = vehicle::get_ref();

  if(isDefined(vehiclename)) {
    var_4fd75520421f29dd = function_e481109de5633970(vehiclename);

    if(isDefined(var_4fd75520421f29dd)) {
      foreach(callback in var_4fd75520421f29dd) {
        self thread[[callback]](data);
      }
    }

    deathcallback = get_death_callback(vehiclename);

    if(isDefined(deathcallback)) {
      shouldcontinue = self[[deathcallback]](data);

      if(!shouldcontinue) {
        if(isDefined(level.var_21c20150e6597b09)) {
          [[level.var_21c20150e6597b09]](vehiclename, data.victim.team, data.attacker);
        }

        return;
      }
    }
  }

  self.health = 0;
  vehicle_damage::set_can_damage(0);
  vehicle_damage::clear_visuals(undefined, undefined, 1);
  non_player_clear_attacker_data();
  events::vehiclekilled(data);

  if(isDefined(level.var_21c20150e6597b09)) {
    [[level.var_21c20150e6597b09]](vehiclename, data.team, data.attacker);
  }
}

function filter_out_friendly_damage(vehicle, attacker, team) {
  if(!isDefined(attacker) && !isDefined(team)) {
    return 0;
  }

  if(vehicle_damage::function_27edcd33039acc04(vehicle)) {
    if(attacker == vehicle.owner) {
      return 0;
    }
  }

  ffenabled = level.vehiclefriendlydamage || 0;

  if(level.teambased) {
    if(!ffenabled) {
      if(isDefined(team) && !isDefined(attacker)) {
        return vehicle::function_977daeae4e2f0e30(vehicle, team);
      } else {
        return vehicle::function_8957ae4cd340941c(vehicle, attacker);
      }
    }

    return 0;
  }

  if(!ffenabled) {
    if(isDefined(attacker)) {
      return vehicle::function_8957ae4cd340941c(vehicle, attacker);
    }

    return 0;
  }

  return 0;
}

function should_filter_out_friendly_damage(data) {
  if(isDefined(data.objweapon)) {
    basename = undefined;

    if(isstring(data.objweapon)) {
      basename = data.objweapon;
    } else {
      basename = data.objweapon.basename;
    }

    if(basename == "nuke_mp") {
      return false;
    }
  }

  return true;
}

function shouldcrossbowhitmarker(vehicle, data) {
  if(damage_utility::function_607262ae5e772af4(data.objweapon)) {
    return true;
  }

  tags = vehicle_damage::function_f983e067957101f2(vehicle, data);

  foreach(tagname in tags) {
    if(vehicle_damage::function_68a723ff2e305869(vehicle, tagname, 0)) {
      return true;
    }
  }

  return false;
}