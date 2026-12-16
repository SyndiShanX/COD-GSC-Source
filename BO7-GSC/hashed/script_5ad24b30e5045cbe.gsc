/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5ad24b30e5045cbe.gsc
**********************************************/

#using script_1180c859f9cc1fbc;
#using scripts\mp\dragonsbreath.gsc;
#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_6276e85e5a96fa38;
#using script_629fd7d4479d556d;
#using script_734dce84c468439b;
#using script_7b1e082b2533e255;
#using scripts\common\damage_effects;
#using scripts\common\string;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\armor;
#using scripts\mp\damage;
#using scripts\mp\heavyarmor;

#namespace damage;

function get_damageable_player(player, playerpos) {
  newent = spawnStruct();
  newent.isplayer = 1;
  newent.isadestructable = 0;
  newent.entity = player;
  newent.damagecenter = playerpos;
  return newent;
}

function get_damageable_sentry(sentry, sentrypos) {
  newent = spawnStruct();
  newent.isplayer = 0;
  newent.isadestructable = 0;
  newent.issentry = 1;
  newent.entity = sentry;
  newent.damagecenter = sentrypos;
  return newent;
}

function get_damageable_grenade(grenade, entpos) {
  newent = spawnStruct();
  newent.isplayer = 0;
  newent.isadestructable = 0;
  newent.entity = grenade;
  newent.damagecenter = entpos;
  return newent;
}

function get_damageable_mine(mine, entpos) {
  newent = spawnStruct();
  newent.isplayer = 0;
  newent.isadestructable = 0;
  newent.entity = mine;
  newent.damagecenter = entpos;
  return newent;
}

function get_damageable_player_pos(player) {
  return player.origin + (0, 0, 32);
}

function get_damageable_grenade_pos(grenade) {
  return grenade.origin;
}

function istacticaldamage(objweapon, smeansofdeath) {
  if(!isDefined(objweapon)) {
    return 0;
  }

  if(!isDefined(smeansofdeath) || smeansofdeath == "MOD_IMPACT") {
    return 0;
  }

  var_ebc014404044afa7 = level.sharedfuncs[#"equipment"][#"getequipmentbundlefromweaponname"];

  if(isDefined(var_ebc014404044afa7)) {
    equipbundle = [[var_ebc014404044afa7]](objweapon.basename);
    return (equipbundle.equipmenttype == "tactical");
  }

  switch (objweapon.basename) {
    case #"hash_1ecab60787f72ae":
    case #"hash_34e7a4cd11aed6bc":
    case #"hash_954bb5f200a1b95a":
    case #"hash_9f73f49d822d9acc":
    case #"hash_aec9c140fca96664":
    case #"hash_cac2107b8e726d9d":
    case #"hash_d072a0adddda0068":
    case #"hash_e3575fdd14663ca9":
      return 1;
    default:
      return 0;
  }
}

function function_17032bfefd0f2bff(weapon, smeansofdeath, attacker) {
  if(weapon_utility::isbulletweapon(weapon)) {
    if(isDefined(attacker) && isDefined(attacker.perks["specialty_incendiary"])) {
      return true;
    }

    if(isDefined(weapon) && dragonsbreath::function_7feebca326ca7376(weapon)) {
      return true;
    }
  }

  return false;
}

function function_c9250d055b095b66(weapon, attacker) {
  if(weapon_utility::isbulletweapon(weapon)) {
    if(isDefined(attacker) && isDefined(attacker.perks["specialty_explosivebullet"])) {
      return true;
    }
  }

  return false;
}

function isfmjdamage(weapon, smeansofdeath) {
  if(isDefined(weapon) && isDefined(smeansofdeath) && utility::isbulletdamage(smeansofdeath)) {
    if(getweaponhasperk(weapon, "specialty_armorpiercing")) {
      return true;
    }
  }

  return false;
}

function function_7e7e4fed88045f3e(smeansofdeath, attacker) {
  if(!isPlayer(attacker)) {
    return false;
  }

  return utility::isbulletdamage(smeansofdeath) && attacker super_suppression_rounds::suppressionrounds_hasaprrounds();
}

function function_a76bfa0c2b49b5c5(attacker, victim, smeansofdeath, idflags) {
  if(super_suppression_rounds::function_e6b3ada0b717e4ce(attacker)) {
    return false;
  }

  var_e1852df15b08c312 = function_7e7e4fed88045f3e(smeansofdeath, attacker);

  if(var_e1852df15b08c312) {
    if(isPlayer(victim) || isagent(victim)) {
      if(armor::isbulletpenetration(idflags)) {
        return true;
      }

      if(isDefined(victim.vehicle)) {
        return true;
      }

      if(victim armor::hasarmor()) {
        return true;
      }

      if(victim.isjuggernaut) {
        return true;
      }
    }
  }

  return false;
}

function islethalmeleeweapon(attacker, victim, objweapon, smeansofdeath) {
  if(smeansofdeath != "MOD_MELEE") {
    return false;
  }

  if(!isPlayer(victim)) {
    return false;
  }

  if(victim heavyarmor::hasheavyarmor()) {
    return false;
  }

  if(!val::get("one_hit_melee_victim")) {
    return false;
  }

  if(weapon::isfistsonly(objweapon.basename)) {
    return false;
  }

  if(weapon::function_e93a21a657377115(objweapon)) {
    return true;
  }

  if(weapon_utility::isknifeonly(objweapon.basename)) {
    return true;
  }

  if(weapon::isballweapon(objweapon)) {
    return true;
  }

  if(objweapon.basename == "iw8_defibrillator_mp") {
    return true;
  }

  if(weapon::function_33e74163843b348e(objweapon.basename) && attacker getweaponammoclip(objweapon) > 0) {
    return true;
  }

  foreach(attachment in objweapon.attachments) {
    if(isstartstr(attachment, "bayonet") || isstartstr(attachment, "tacknife")) {
      return true;
    }
  }

  return false;
}

function attackerishittingteam(victim, attacker, turretindex) {
  if(!level.teambased) {
    return false;
  }

  if(!attacker || !victim) {
    return false;
  }

  isvehicle = attacker vehicle::is_vehicle();

  if(isvehicle && turretindex) {
    var_ea663a88b36f65ef = attacker function_9cd430b77c27eb1b(turretindex);

    if(var_ea663a88b36f65ef) {
      attacker = var_ea663a88b36f65ef;
    }
  }

  if(isDefined(attacker.owner)) {
    if(victim == attacker.owner && isDefined(attacker.streakinfo.streakname) && killstreak::function_debef5ec569c4557(attacker.streakinfo.streakname)) {
      return true;
    }

    attacker = attacker.owner;
  }

  if(!(isDefined(victim.team) && isDefined(attacker.team))) {
    return false;
  }

  if(victim == attacker) {
    return false;
  }

  if(isDefined(attacker.teamchangedthisframe) && game_utility::isinfectedgametype()) {
    if(victim.pers["team"] == attacker.team) {
      return false;
    }

    if(victim.pers["team"] != attacker.team) {
      return true;
    }
  }

  if(attacker.scrambled) {
    return false;
  }

  if(player::isplayerproxyagent(victim, attacker)) {
    return false;
  }

  if(isagent(victim)) {
    if(victim.skipfriendlyfire) {
      return false;
    }

    if(victim.owner == attacker) {
      return false;
    }
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c3feadabb9698ca3"][#"hash_c96c38e2c1dbf64d"];

  if(var_32dbca3143d9c4a5 && self[[var_32dbca3143d9c4a5]](attacker, victim)) {
    return false;
  }

  if(victim.team == attacker.team) {
    return true;
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_c3feadabb9698ca3"][#"hash_7a56a72be10adcea"];

  if(var_32dbca3143d9c4a5 && self[[var_32dbca3143d9c4a5]](attacker, victim)) {
    return true;
  }

  if(function_baa09a9e75d8726c(attacker, victim)) {
    return true;
  }

  return false;
}

function function_baa09a9e75d8726c(eattacker, victim) {
  return isPlayer(eattacker) && isPlayer(victim) && isDefined(victim.var_f88b9da23f6ee74b) && eattacker.var_f88b9da23f6ee74b === victim.var_f88b9da23f6ee74b;
}

function _validateattacker(eattacker, einflictor) {
  if(isagent(eattacker)) {
    if(!eattacker.isactive) {
      return;
    }

    if(!isDefined(eattacker.classname)) {
      return;
    }

    if(isDefined(einflictor) && isPlayer(einflictor.owner)) {
      return einflictor.owner;
    }
  }

  return eattacker;
}

function _validatevictim(victim) {
  if(!victim player::isreallyalive()) {
    return;
  }

  return victim;
}

function _radiusdamage(origin, range, maxdamage, mindamage, attacker, meansofdeath, weapon) {
  self radiusdamage(origin, range, maxdamage, mindamage, attacker, meansofdeath, weapon);
}

function radiusplayerdamage(origin, minradius, maxradius, mindamage, maxdamage, attacker, inflictor, meansofdeath, weaponname, ignoreattacker) {
  assert(isDefined(origin) && isDefined(minradius) && isDefined(maxradius) && isDefined(mindamage) && isDefined(maxdamage) && isDefined(attacker) && isDefined(meansofdeath));

  if(!isDefined(ignoreattacker)) {
    ignoreattacker = 0;
  }

  var_22736568541dd936 = trace::create_character_contents();
  castcontents = trace::create_contents(0, 1, 1, 0, 1, 0);
  ignorelist = [];

  foreach(character in level.characters) {
    if(!isDefined(character)) {
      continue;
    }

    if(!character player::isreallyalive()) {
      ignorelist[ignorelist.size] = character;
      continue;
    }

    if(ignoreattacker && character == attacker) {
      ignorelist[ignorelist.size] = character;
      continue;
    }

    if(level.teambased && character.team == attacker.team) {
      ignorelist[ignorelist.size] = character;
    }
  }

  var_dca2d78dc0797f1a = physics_querypoint(attacker.origin, maxradius, var_22736568541dd936, ignorelist, "physicsquery_all");

  if(var_dca2d78dc0797f1a.size > 0) {
    for(i = 0; i < var_dca2d78dc0797f1a.size; i++) {
      ent = var_dca2d78dc0797f1a[i]["entity"];
      dist = var_dca2d78dc0797f1a[i]["distance"];
      point = var_dca2d78dc0797f1a[i]["position"];

      if(!isDefined(ent)) {
        continue;
      }

      castresults = physics_raycast(origin, point, castcontents, undefined, 0, "physicsquery_closest");

      if(castresults.size > 0) {
        continue;
      }

      distratio = max(dist, minradius) / maxradius;
      damage = mindamage + (maxdamage - mindamage) * distratio;
      ent dodamage(damage, origin, attacker, inflictor, meansofdeath, weaponname);
    }
  }
}

function hashealthshield(player) {
  return isDefined(player.healthshield);
}

function gethealthshielddamage(damage) {
  assert(isDefined(self.healthshieldmod), "<dev string:x24>");
  return int(damage * self.healthshieldmod);
}

function sethealthshield(shieldvalue) {
  self.healthshield = 1;

  if(!isDefined(self.healthshieldmod)) {
    self.healthshieldmod = 1;
  }

  shieldvalue = int(clamp(shieldvalue, 0, 100));
  var_a6f2701f9886040e = (100 - shieldvalue) / 100;

  if(var_a6f2701f9886040e < self.healthshieldmod) {
    self.healthshieldmod = var_a6f2701f9886040e;
  }
}

function clearhealthshield() {
  self.healthshield = undefined;
  self.healthshieldmod = undefined;
}

function _suicide(checkremote, var_b81970474665ea57, damageflags = 0) {
  if(self.sessionstate != "playing") {
    println("<dev string:x9f>");
    return;
  }

  var_9f6c2811bc9b9ac6 = playershoulddofauxdeath(checkremote);

  if(var_9f6c2811bc9b9ac6 && !isDefined(self.fauxdead)) {
    thread playerkilled_internal(self, self, self, 10000, damageflags, "MOD_SUICIDE", nullweapon(), (0, 0, 0), "none", 0, 1116, 1);
    return;
  }

  if(!var_9f6c2811bc9b9ac6 && !isDefined(self.fauxdead) && (!isDefined(self.vehicle) || var_b81970474665ea57)) {
    self suicide(damageflags);
  }
}

function suicide_on_end_remote() {
  self endon(#"death");
  self endon(#"disconnect");
  level endon(#"game_ended");
  self waittill(#"stopped_using_remote");
  thread suicide_on_alive();
}

function suicide_on_alive() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self notify(#"hash_a9d0cb677e1581bb");
  self endon(#"hash_a9d0cb677e1581bb");

  while(!player::isreallyalive(self) || self.sessionstate != "playing") {
    waitframe();
  }

  _suicide();
}

function playershoulddofauxdeath(checkremote = 1) {
  if(self.isusingcamera) {
    return false;
  }

  var_c2002c0bd0ade935 = level.gametypebundle.var_c2002c0bd0ade935;

  if(checkremote && utility::isusingremote() && (var_c2002c0bd0ade935 || !game_utility_mp::islifelimited())) {
    bundle = level.streakglobals.streakbundles[self.usingremote];

    if(!bundle) {
      bundle = level.equipment.table[self.usingremote].bundle;

      if(bundle) {
        return (!bundle.var_217264015ae88213 && !self.var_1df90882c6490925);
      }
    }

    var_a8eda09bf487c604 = !bundle.var_217264015ae88213;

    if(var_a8eda09bf487c604 && !self.var_1df90882c6490925) {
      return true;
    }
  }

  if(isDefined(level.modeshoulddofauxdeathfunc) && self[[level.modeshoulddofauxdeathfunc]]()) {
    return true;
  }

  return false;
}

function isprojectiledamage(meansofdeath) {
  projdamage = "MOD_PROJECTILE MOD_IMPACT MOD_GRENADE MOD_HEAD_SHOT";

  if(issubstr(projdamage, meansofdeath)) {
    return true;
  }

  return false;
}

function non_player_log_attacker_data(data, attacker) {
  if(data.damage == 0) {
    return;
  }

  if(!isDefined(attacker)) {
    attacker = data.attacker;
  }

  if(!isPlayer(attacker)) {
    inflictor = data.inflictor;

    if(isDefined(inflictor)) {
      if(isPlayer(inflictor)) {
        attacker = inflictor;
      } else {
        attacker = inflictor.owner;
      }
    } else {
      attacker = undefined;
    }
  }

  if(!isPlayer(attacker)) {
    return;
  }

  if(isDefined(self.owner)) {
    if(!player_utility::playersareenemies(self.owner, attacker)) {
      return;
    }
  } else if(level.teambased && isDefined(self.team) && self.team == attacker.team) {
    return;
  }

  non_player_add_attacker_data(data, attacker);
}

function non_player_add_attacker_data(data, attacker = data.attacker) {
  firsttimedamaged = undefined;
  attackerdata = non_player_get_attacker_data(attacker);

  if(!isDefined(attackerdata)) {
    attackerdata = non_player_get_attacker_data(attacker, 1);
    firsttimedamaged = gettime();
  }

  attackerdata.damage += data.damage;
  attackerdata.objweapon = data.objweapon;
  attackerdata.point = data.point;
  attackerdata.direction = data.direction_vec;
  attackerdata.partname = data.partname;
  attackerdata.meansofdeath = data.meansofdeath;
  attackerdata.firsttimedamaged = firsttimedamaged ?? attackerdata.firsttimedamaged;
  attackerdata damage_effects::updatefirsttimedamaged();
  attackerdata.lasttimedamaged = gettime();

  if(vehicle::function_df978a2fa3318bbd() && isPlayer(attacker) && bots_util::function_deef484b5b3a3977()) {
    driver = vehicle_occupancy::get_driver(self, 1);

    if(isbot(driver) || isautopilot(driver)) {
      if(!isDefined(attacker.guid)) {
        attacker.guid = attacker player::getuniqueid();
      }

      if(!isDefined(attackerdata.attackerent)) {
        attackerdata.attackerent = attacker;
      }

      driver function_a413e91ba3513105(string::to_string(attacker.guid), attackerdata);
    }
  }
}

function non_player_get_attacker_data(attacker, create) {
  attackerdata = undefined;

  if(create) {
    if(!isDefined(self.attackerdata)) {
      self.attackerdata = [];
    }
  }

  if(isDefined(self.attackerdata)) {
    guid = attacker.guid;

    if(isDefined(guid)) {
      attackerdata = self.attackerdata[guid];

      if(isDefined(attackerdata)) {
        if(attackerdata.isvalid || level.teambased && isDefined(attacker.team) && isDefined(attackerdata.team) && attacker.team != attackerdata.team) {
          attackerdata = undefined;
          self.attackerdata[guid] = undefined;
        }
      }

      if(!isDefined(attackerdata) && create) {
        attackerdata = spawnStruct();
        attackerdata.attacker = attacker;
        attackerdata.team = attacker.team;
        attackerdata.guid = guid;
        attackerdata.isvalid = 1;
        attackerdata.damage = 0;
        attackerdata.hitcount = 0;
        attackerdata.firsttimehit = gettime();
        self.attackerdata[guid] = attackerdata;
      }
    }
  }

  return attackerdata;
}

function non_player_clear_attacker_data() {
  self.attackerdata = undefined;
}

function non_player_should_ignore_damage(attacker, objweapon, inflictor, meansofdeath) {
  if(non_player_should_ignore_damage_signature(attacker, objweapon, inflictor, meansofdeath)) {
    return true;
  }

  if(utility::callsharedfunc(#"hash_969c382600ba3000", #"ignore_damage", self, attacker, inflictor, objweapon)) {
    return true;
  }

  if(isDefined(objweapon.basename)) {
    if(meansofdeath != "MOD_MELEE") {
      switch (objweapon.basename) {
        case #"hash_405f9521b5ee8402":
        case #"hash_807ae3204119bd41":
          return true;
      }
    }

    if(meansofdeath == "MOD_IMPACT") {
      switch (objweapon.basename) {
        case #"hash_e5bd5c73b30f4a5":
        case #"hash_435258fc47768fa7":
        case #"hash_4b87af60037f526f":
        case #"hash_4c7de5619284e175":
        case #"hash_56ee829cc162271a":
        case #"hash_5e8f81314553dd36":
        case #"hash_6a2e4f9c54756dc7":
        case #"hash_d6565ec12efca627":
          return true;
      }
    } else {
      switch (objweapon.basename) {
        case #"hash_1ecab60787f72ae":
        case #"hash_34e7a4cd11aed6bc":
        case #"hash_aec9c140fca96664":
        case #"hash_b2a8e1829f433bd7":
        case #"hash_c7ce3f77814f7950":
        case #"hash_cac2107b8e726d9d":
        case #"hash_d072a0adddda0068":
          return true;
      }
    }
  }

  return false;
}

function non_player_add_ignore_damage_signature(attacker, objweapon, inflictor, meansofdeath) {
  if(!isDefined(self.ignoredamageid)) {
    self.ignoredamageid = 0;
  }

  if(!isDefined(self.ignoredamagesignatures)) {
    self.ignoredamagesignatures = [];
  }

  id = self.ignoredamageid;
  self.ignoredamageid++;

  if(isstring(objweapon)) {
    objweapon = makeweapon(objweapon);
  }

  signature = spawnStruct();
  signature.id = id;
  signature.attacker = attacker;
  signature.objweapon = objweapon;
  signature.inflictor = inflictor;
  signature.meansofdeath = meansofdeath;
  signature.checkattacker = isDefined(attacker);
  signature.checkobjweapon = isDefined(objweapon) && !isnullweapon(objweapon);
  signature.checkinflictor = isDefined(inflictor);
  signature.checkmeansofdeath = isDefined(meansofdeath);
  self.ignoredamagesignatures[id] = signature;
  return id;
}

function non_player_remove_ignore_damage_signature(id) {
  if(!isDefined(self.ignoredamagesignatures)) {
    return;
  }

  self.ignoredamagesignatures[id] = undefined;
}

function non_player_clear_ignore_damage_signatures() {
  self.ignoredamagesignatures = undefined;
}

function non_player_should_ignore_damage_signature(attacker, objweapon, inflictor, meansofdeath) {
  if(!isDefined(self.ignoredamagesignatures)) {
    return false;
  }

  if(isstring(objweapon)) {
    objweapon = makeweapon(objweapon);
  }

  foreach(signature in self.ignoredamagesignatures) {
    if(!isDefined(signature)) {
      return false;
    }

    if(signature.checkattacker) {
      if(!isDefined(signature.attacker)) {
        non_player_remove_ignore_damage_signature(signature.id);
        continue;
      } else if(!isDefined(attacker)) {
        continue;
      } else if(attacker != signature.attacker) {
        continue;
      }
    }

    if(signature.checkobjweapon) {
      if(!isDefined(objweapon) || isnullweapon(objweapon)) {
        continue;
      } else if(objweapon.basename != signature.objweapon.basename) {
        continue;
      }
    }

    if(signature.checkinflictor) {
      if(!isDefined(signature.inflictor)) {
        non_player_remove_ignore_damage_signature(signature.id);
        continue;
      } else if(!isDefined(inflictor)) {
        continue;
      } else if(inflictor != signature.inflictor) {
        continue;
      }
    }

    if(signature.checkmeansofdeath) {
      if(!isDefined(meansofdeath)) {
        continue;
      } else if(meansofdeath != signature.meansofdeath) {
        continue;
      }
    }

    return true;
  }

  return false;
}

function islauncherdirectimpactdamage(objweapon, meansofdeath, var_8e54b077e4a4e203) {
  if(objweapon.type != "projectile") {
    return false;
  }

  if(var_8e54b077e4a4e203 && objweapon.isalternate && isDefined(objweapon.underbarrel)) {
    return false;
  }

  return meansofdeath == "MOD_IMPACT" || meansofdeath == "MOD_PROJECTILE" || meansofdeath == "MOD_GRENADE" || meansofdeath == "MOD_HEAD_SHOT" && weaponclass(objweapon) == "rocketlauncher";
}