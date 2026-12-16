/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\equipment\butterfly_mine.gsc
***************************************************/

#using scripts\mp\equipment\haywire.gsc;
#using scripts\common\ae_utility;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_mines;
#using scripts\common\weapon;
#using scripts\mp\challenges;
#using scripts\mp\damage;
#using scripts\mp\damagefeedback;
#using scripts\mp\emp_debuff;
#using scripts\mp\ent_manager;
#using scripts\mp\entityheadicons;
#using scripts\mp\equipment;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\perks\perkfunctions;
#using scripts\mp\spawnlogic;
#using scripts\mp\utility\damage;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\weapon;
#using scripts\mp\weapons;

#namespace butterfly_mine;

function autoexec main() {
  utility::registersharedfunc("equip_butterfly_mine", #"init", &butterfly_mine_init);
}

function butterfly_mine_init() {
  minetriggerdata = vehicle_mines::get_data("equip_butterfly_mine", 1);
  minetriggerdata.triggercallback = &function_96e298b6ed03eccb;
  level.var_aec6e5502dfcb566 = getdvarint(@ "hash_eb66ecc15316468f", 1);
  weapons::registerusedcallback("butterfly_mine", &butterfly_mine_used);
  equipment_mp::registercallback("equip_butterfly_mine", "onOwnerChanged", &function_527e51f26a309fd6);
}

function butterfly_mine_used(grenade) {
  grenade setotherent(self);
  grenade setCanDamage(0);
  grenade hudoutlinedisable();
  grenade setscriptablepartstate("visibility", "show", 0);
  grenade.playerhits = [];
  grenade.givenscore = 0;
  ref = equipment_mp::function_fdc4a655fbde0dec(grenade.weapon_name);
  grenade.tableinfo = weapon::getequipmenttableinfo(ref);

  if(!isDefined(grenade.tableinfo.bundle)) {
    assertmsg("<dev string:x24>");
  }

  launchangles = self getgunangles();
  launchtimems = gettime();
  launchvelocity = anglesToForward(launchangles) * 500 + anglestoup(launchangles) * 0;
  grenade waittill(#"missile_stuck", stuckto);
  grenade setscriptablepartstate("plant", "active", 0);
  traveltime = (gettime() - launchtimems) / 1000;
  impactvelocity = launchvelocity + (0, 0, -800 * traveltime);
  weapons::onequipmentplanted(grenade, "equip_butterfly_mine", &function_3ad11a42dd9cf271);
  wait grenade.tableinfo.bundle.scatterdelay;
  grenade butterfly_mine_spread(grenade, launchangles, impactvelocity);
  grenade setscriptablepartstate("launch", "land", 0);
  wait 0.25;
  grenade setscriptablepartstate("visibility", "hide", 0);
  grenade hide();
}

function butterfly_mine_spread(grenade, launchangles, impactvelocity) {
  grenade.ownedmines = [];
  grenade function_32a859cdbe8a2d85(grenade.tableinfo.bundle.damageweapons, 3, impactvelocity, 45, 120, 35, 360, 0);
}

function function_32a859cdbe8a2d85(minename, nummines, impactvelocity, stepstartradius, var_a761ed5c98c5f82f, launchangle, fandegrees, var_a84da0b4d2585b2c) {
  for(mineindex = 0; mineindex < nummines; mineindex++) {
    minenum = "0" + mineindex;
    launchlocation = self gettagorigin("j_mine_" + minenum, 1);

    if(!isDefined(launchlocation)) {
      continue;
    }

    launchdirection = vectorNormalize(launchlocation - self.origin);
    launchdirection = function_58967cd15ec7683e(launchdirection, launchlocation, 10);
    verticalangle = randomfloatrange(-1, 1) * 5 + launchangle;
    angledeviation = randomfloatrange(-1, 1) * 15;
    var_75416a4465bb5ef5 = 360 - verticalangle - angledeviation;
    targetradius = randomfloatrange(stepstartradius, var_a761ed5c98c5f82f);
    launchangles = vectortoangles(launchdirection) + (var_75416a4465bb5ef5, 0, 0);
    totalvelocity = sqrt(800 * targetradius / sin(2 * verticalangle));
    var_b4cccb42ec5e174e = vectorNormalize(anglesToForward(launchangles));
    velocityvec = totalvelocity * var_b4cccb42ec5e174e;

    if(isDefined(self) && isDefined(self.owner)) {
      scatteredmine = weapon::_launchgrenade(minename, launchlocation, velocityvec, self.tableinfo.bundle.scatterlifetime);
      function_dd7451455fa6e8c3(scatteredmine, self.owner, self);
      self.ownedmines[mineindex + var_a84da0b4d2585b2c] = scatteredmine;
      scatteredmine thread butterfly_mine_watchtrigger(self.tableinfo.bundle);

      if(utility::issharedfuncdefined(#"entity", #"hash_c7672f71e7dbfe82")) {
        [[utility::getsharedfunc(#"entity", #"hash_c7672f71e7dbfe82")]](scatteredmine, self.owner, "butterfly_mine");
        scatteredmine thread function_da2c7f8b3acda973();
        waitframe();
      }
    }
  }

  thread function_a4b9b164704b892e();
}

function function_a4b9b164704b892e() {
  level endon(#"game_ended");
  self.owner endon(#"disconnect");
  thread utility::delaythread(1, &challenges::function_3d7a169dbae062fb, "equip_butterfly_mine", self.owner, undefined, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
}

function function_58967cd15ec7683e(launchdirection, launchlocation, raycastdistance) {
  var_30adaa05203a0b0b = launchdirection;
  var_d45959a588908ba0 = (launchdirection[0], launchdirection[1], 0);
  var_f5452e54f414600 = self.origin + (0, 0, 1);
  var_900714756a603f1 = self.origin + (0, 0, 1) + var_d45959a588908ba0 * raycastdistance;
  raycastcontents = physics_createcontents(["physicscontents_clipshot", "physicscontents_missileclip", "physicscontents_glass", "physicscontents_vehicle", "physicscontents_characterproxy"]);
  hitents = physics_raycast(var_f5452e54f414600, var_900714756a603f1, raycastcontents, undefined, 0, "physicsquery_all");
  i = 0;
  var_fec454307af89050 = var_d45959a588908ba0;
  var_9e923ada72846065 = 0;

  while(hitents.size > 0 && i < 3) {
    var_f5452e54f414600 = self.origin + (0, 0, 1);
    var_900714756a603f1 = self.origin + (0, 0, 1) + var_fec454307af89050 * raycastdistance;

    if(hitents.size > 0) {
      if(i == 0) {
        var_fec454307af89050 = (var_d45959a588908ba0[0] * -1, var_d45959a588908ba0[1] * -1, 0);
        var_9e923ada72846065 = 1;
      } else if(i == 1) {
        var_fec454307af89050 = (var_d45959a588908ba0[0], var_d45959a588908ba0[1] * -1, 0);
        var_9e923ada72846065 = 1;
      } else if(i == 2) {
        var_fec454307af89050 = (var_d45959a588908ba0[0] * -1, var_d45959a588908ba0[1], 0);
        var_9e923ada72846065 = 1;
      }
    }

    i++;
  }

  if(var_9e923ada72846065) {
    return (var_fec454307af89050 + (0, 0, launchdirection[2]));
  }

  return var_30adaa05203a0b0b;
}

function function_dd7451455fa6e8c3(butterflymine, owner, sourcegrenade, lifetimeoverride) {
  butterflymine.owner = owner;
  butterflymine.team = owner.team;
  butterflymine.ownerid = owner getxuid();
  butterflymine.health = 99999;
  butterflymine.maxhealth = self.tableinfo.bundle.scatterhealth;
  butterflymine.lifetime = self.tableinfo.bundle.scatterlifetime;
  butterflymine.explosionradius = self.tableinfo.bundle.scatterexplosionradius;
  butterflymine.mindmg = self.tableinfo.bundle.var_d19d4966495e8837;
  butterflymine.maxdmg = self.tableinfo.bundle.var_3a188a92edc06d75;
  butterflymine.equipmentref = "equip_butterfly_mine";

  if(isDefined(lifetimeoverride)) {
    butterflymine.lifetime = lifetimeoverride;
  }

  if(isDefined(sourcegrenade)) {
    butterflymine.sourcegrenade = sourcegrenade;
  }

  butterflymine enableplayermarks("equipment");

  if(level.teambased) {
    butterflymine filteroutplayermarks(butterflymine.owner.team);
  } else {
    butterflymine filteroutplayermarks(butterflymine.owner);
  }

  butterflymine.damagetaken = 0;
  butterflymine ent_manager::registerspawn(1, &butterfly_mine_destroy);
  butterflymine.headiconid = entityheadicons::setheadicon_equipment(butterflymine);
  butterflymine setentityowner(owner);
  butterflymine setotherent(owner);
  butterflymine setCanDamage(1);
  butterflymine thread damage::monitordamage(1, "hitequip", &function_9a47728012b42b3f, &function_c6f40a6a783a080);
  emp_debuff::add_emp_ent(butterflymine);
  butterflymine emp_debuff::set_apply_emp_callback(&butterfly_mine_empapplied);

  if(level.killstreak_emp_initialized) {
    butterflymine.ksempapplycallback = &butterfly_mine_empapplied;
  }

  butterflymine.dangerzone = spawnlogic::addspawninfluencer(#"equipment_mine", butterflymine.origin, butterflymine.owner.team);
  butterflymine thread function_c2ced4f3f1cc12a6();
  butterflymine setscriptablepartstate("visibility", "show", 0);
  butterflymine haywire::function_7f69a1eb3d590f76(&butterfly_mine_haywire);
  butterflymine emp_debuff::set_start_emp_callback(&butterfly_mine_empstarted);

  if(level.killstreak_emp_initialized) {
    butterflymine.var_5b3dbacfeda0fd01 = &butterfly_mine_empstarted;
  }

  butterflymine emp_debuff::set_clear_emp_callback(&butterfly_mine_empcleared);

  if(level.killstreak_emp_initialized) {
    butterflymine.ksempclearcallback = &butterfly_mine_empcleared;
  }
}

function butterfly_mine_watchtrigger(bundle) {
  self endon(#"death");
  self endon(#"explode");
  level endon(#"game_ended");
  contents = physics_createcontents(["physicscontents_missileclip", "physicscontents_item", "physicscontents_vehicle", "physicscontents_glass", "physicscontents_water"]);
  wait bundle.var_f88b472657b51099;
  var_23a82edf24269a34 = isDefined(level.gametypebundle) && level.gametypebundle.var_23a82edf24269a34;

  while(true) {
    self setscriptablepartstate("arm", "active", 0);
    self waittill(#"trigger_grenade", entarr);
    assert(isDefined(entarr));

    foreach(ent in entarr) {
      if(ent.classname == "script_vehicle") {
        if(ent vehicle_mines::function_56d954c642e8acea(self)) {
          continue;
        }

        if(!vehicle_mines::function_60d53a1a3bd504cd(ent, self)) {
          continue;
        }

        vehicle_mines::trigger_mine(ent, self);
        break;
      }

      if(isagent(ent) || isPlayer(ent)) {
        if(isDefined(ent.vehicle)) {
          continue;
        }

        if(!player::isreallyalive(ent)) {
          continue;
        }

        if(var_23a82edf24269a34 && ent.spawnprotection) {
          continue;
        }

        up = anglestoup(self.angles);
        castorigin = self.origin + up * 35;
        ignorelist = [self];
        castresults = physics_raycast(castorigin, ent.origin, contents, ignorelist, 0, "physicsquery_closest", 1);

        if(castresults.size > 0) {
          continue;
        }

        thread function_2f8a1ae87d5a5cd0(ent);
        break;
      }
    }
  }
}

function function_2f8a1ae87d5a5cd0(attacker) {
  thread butterfly_mine_delete(5);

  if(isai(attacker)) {
    if(isPlayer(attacker)) {
      attackerid = attacker getxuid();
    } else {
      attackerid = attacker.unique_id;
    }
  } else if(attacker.classname == "script_vehicle") {
    attackerid = attacker vehicle::get_ref();
  } else {
    attackerid = attacker getxuid();
  }

  if(isPlayer(attacker)) {
    if(isDefined(attacker.perks["specialty_delaymine"])) {
      self setscriptablepartstate("trigger", "active", 0);
    }
  }

  weapons::explosivetrigger(attacker, 0);

  if(!isDefined(self)) {
    return;
  }

  if(isDefined(self.sourcegrenade.playerhits[attackerid])) {
    self.sourcegrenade.playerhits[attackerid] += 1;
  } else {
    self.sourcegrenade.playerhits[attackerid] = 1;
  }

  statestring = "";

  switch (self.sourcegrenade.playerhits[attackerid]) {
    case 1:
      statestring = "fromPlayer";
      break;
    case 2:
      statestring = "fromPlayerSecond";
      break;
    case 3:
      statestring = "fromPlayerThird";
      break;
  }

  if(game_utility::function_ae97372c83da7acc()) {
    statestring += "_hc";
  }

  if(isPlayer(attacker)) {
    self.sourcegrenade.owner damagefeedback::updatedamagefeedback("hitequip");
  }

  self setscriptablepartstate("arm", "neutral", 0);

  if(isbrgamemode()) {
    weaponname = isDefined(level.equipment.table["equip_butterfly_mine"]) && isDefined(level.equipment.table["equip_butterfly_mine"].bundle.useweapon) ? level.equipment.table["equip_butterfly_mine"].bundle.useweapon : "butterfly_mine_mp";
    self radiusdamage(self.origin, self.explosionradius, self.maxdmg, self.mindmg, self.owner, "MOD_EXPLOSIVE", weaponname);
    self setscriptablepartstate("explode", "fromPlayerBR", 0);
  } else {
    self setscriptablepartstate("explode", statestring, 0);
  }

  challenges::function_3d7a169dbae062fb("equip_butterfly_mine", self.sourcegrenade.owner, undefined, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"hit"));
}

function function_96e298b6ed03eccb(vehicle, mine) {
  mine thread function_2f8a1ae87d5a5cd0(vehicle);
}

function butterfly_mine_destroy(attacker) {
  thread butterfly_mine_delete(5);
  self setscriptablepartstate("arm", "neutral", 0);
  self setscriptablepartstate("destroy", "active", 0);
}

function function_b7f2150a0cbd0b8c() {
  thread butterfly_mine_delete(1, 1);

  if(isDefined(self)) {
    self setscriptablepartstate("arm", "neutral", 0);
    self setscriptablepartstate("visibility", "hide", 0);
  }
}

function butterfly_mine_delete(deletiondelay, var_a66d24074bd20f1b) {
  if(!isDefined(self)) {
    return;
  }

  self notify(#"death");
  self setCanDamage(0);

  if(isDefined(self.headiconid)) {
    entityheadicons::setheadicon_deleteicon(self.headiconid);
  }

  self.headiconid = undefined;

  if(isDefined(var_a66d24074bd20f1b)) {
    if(var_a66d24074bd20f1b) {
      self.exploding = 0;
    }
  } else {
    self.exploding = 1;
  }

  if(isDefined(self.dangerzone)) {
    spawnlogic::removespawninfluencer(self.dangerzone);
    self.dangerzone = undefined;
  }

  if(isDefined(self.sourcegrenade)) {
    if(isDefined(self.sourcegrenade.ownedmines)) {
      self.sourcegrenade.ownedmines = arrayremove(self.sourcegrenade.ownedmines, self);
    }
  }

  weapon::deregistermine();

  if(isDefined(deletiondelay)) {
    wait deletiondelay;

    if(!isDefined(self)) {
      return;
    }
  }

  ent_manager::deregisterspawn();

  if(isDefined(self.sourcegrenade)) {
    if(self.sourcegrenade.ownedmines.size == 0) {
      self.sourcegrenade function_3ad11a42dd9cf271();
    }
  }

  self delete();
}

function function_3ad11a42dd9cf271() {
  if(isDefined(self.ownedmines)) {
    foreach(mine in self.ownedmines) {
      mine thread function_b7f2150a0cbd0b8c();
    }
  }

  ent_manager::deregisterspawn();
  self delete();
}

function function_3cf62952a9d79766() {
  if(isDefined(self.ownedmines)) {
    foreach(mine in self.ownedmines) {
      mine thread butterfly_mine_destroy();
    }
  }

  ent_manager::deregisterspawn();
  self delete();
}

function function_c6f40a6a783a080(data) {
  attacker = data.attacker;
  objweapon = data.objweapon;
  meansofdeath = data.meansofdeath;
  damage = data.damage;

  if(utility::isbulletdamage(meansofdeath)) {
    if(isDefined(objweapon)) {
      hits = 1;

      if(damage >= weapons::minegettwohitthreshold()) {
        hits += 1;
      }

      if(damage::isfmjdamage(objweapon, meansofdeath)) {
        hits *= 2;
      }

      damage = hits * 5;
    }
  } else if(function_e5e9f6441583ca59(meansofdeath)) {
    damage = 1;
  }

  weapons::equipmenthit(self.owner, attacker, objweapon, meansofdeath);
  return damage;
}

function function_e5e9f6441583ca59(meansofdeath) {
  switch (meansofdeath) {
    case #"hash_66cb246f3e55fbe2":
    case #"hash_b1078ff213fddba6":
    case #"hash_c22b13f81bed11f0":
    case #"hash_d8646db4e6ee3658":
      return 1;
    default:
      return 0;
  }
}

function function_9a47728012b42b3f(data) {
  attacker = data.attacker;

  if(isDefined(attacker)) {
    if(player_utility::playersareenemies(self.owner, attacker)) {
      if(!self.sourcegrenade.givenscore) {
        attacker equipment_mp::function_ada7da3083a6c593(self, data.objweapon);
        self.sourcegrenade.givenscore = 1;
      }
    }

    if(utility::isbulletdamage(data.meansofdeath) || function_e5e9f6441583ca59(data.meansofdeath)) {
      thread function_84b17b71973aa385(self.sourcegrenade, self.origin);
    }
  }

  thread butterfly_mine_destroy();
}

function function_84b17b71973aa385(sourcegrenade, previousexplosionpoint) {
  wait 0.35;
  closestmine = self;
  closestdistsqr = 250000;
  minesinrange = 0;

  if(isDefined(sourcegrenade) && isDefined(sourcegrenade.ownedmines)) {
    foreach(mine in sourcegrenade.ownedmines) {
      if(!isDefined(mine)) {
        continue;
      }

      if(mine == self) {
        continue;
      }

      thisdistsqr = distancesquared(mine.origin, previousexplosionpoint);

      if(thisdistsqr < closestdistsqr) {
        closestmine = mine;
        closestdistsqr = thisdistsqr;
        minesinrange = 1;
      }
    }
  }

  if(minesinrange) {
    closestmine thread function_84b17b71973aa385(sourcegrenade, closestmine.origin);
    closestmine thread butterfly_mine_destroy();
  }
}

function butterfly_mine_empapplied(data) {
  if(!isDefined(self.owner)) {
    return;
  }

  attacker = data.attacker;

  if(player_utility::playersareenemies(self.owner, attacker)) {
    if(!self.sourcegrenade.givenscore) {
      attacker killstreaks::givescoreforequipment(self, undefined, 1);
      self.sourcegrenade.givenscore = 1;
    }
  }

  if(isPlayer(attacker)) {
    attacker damagefeedback::updatedamagefeedback("");
  }

  thread butterfly_mine_destroy();
}

function function_c2ced4f3f1cc12a6() {
  self endon(#"death");
  function_566087b713c9448c();

  if(isDefined(self)) {
    thread butterfly_mine_destroy();
  }
}

function function_566087b713c9448c() {
  self.owner endon(#"disconnect");
  self.owner endon(#"joined_team");
  self.owner endon(#"joined_spectators");
  level endon(#"game_ended");

  while(true) {
    waitframe();
  }
}

function function_da2c7f8b3acda973() {
  self endon(#"death");
  self waittill(#"hash_48859e1eba4d25f");

  if(isDefined(self)) {
    thread butterfly_mine_destroy();
  }
}

function butterfly_mine_haywire(data) {
  if(self.isexploding) {
    return 0;
  }

  if(isDefined(data.attacker)) {
    self setentityowner(data.attacker);
  }

  thread butterfly_mine_destroy();
}

function butterfly_mine_empstarted(data) {
  if(isDefined(self) && !self.isexploding) {
    self.isdisabled = 1;
    self setscriptablepartstate("empd", "active", 0);
  }
}

function butterfly_mine_empcleared(data) {
  if(isDefined(self) || !self.isexploding) {
    self.isdisabled = undefined;
    self setscriptablepartstate("empd", "neutral", 0);
  }
}

function function_4d2fa144de682a68(up, forward) {
  right = vectorNormalize(vectorcross(forward, up));
  forward = vectorcross(up, right);
  return axistoangles(forward, right, up);
}

function function_14f4aa494c7b7509(inflictor, attacker) {
  victim = self;

  if(isDefined(victim.perks["specialty_tac_resist"]) || isDefined(victim.perks["specialty_tac_resist_br"])) {
    return;
  }

  victim notify(#"hash_e54fe848d3100562");
  bundle = inflictor.sourcegrenade.bundle;

  if(isDefined(bundle) && bundle.var_99c12fab558bb2d) {
    if(isDefined(bundle.var_902c46565e123954)) {
      time = getdvarfloat(@ "hash_32be7e91632bbd2c", bundle.var_902c46565e123954);
    } else {
      time = getdvarfloat(@ "hash_32be7e91632bbd2c", 3);
    }

    attacker thread perkfunctions::ammodisabling_run(victim, 0, time);
    victim thread function_c5ad9a4c1172ae48(time);
  }
}

function private function_c5ad9a4c1172ae48(timer) {
  victim = self;
  victim endon(#"hash_e54fe848d3100562");
  victim endon(#"death_or_disconnect");
  victim thread function_9895196317ca0515(timer);

  if(level.var_aec6e5502dfcb566) {
    frequency = 1;

    while(isalive(victim) && timer > 0) {
      self function_2c28e7684376dcc6("vsp_fall");
      self function_190b2e3379f9a500("vsp_fall");
      wait frequency;
      timer -= frequency;
    }
  }
}

function private function_9895196317ca0515(timer) {
  self endon(#"hash_e54fe848d3100562");
  self endon(#"death_or_disconnect");

  if(utility::isusingremote()) {
    return;
  }

  if(isalive(self)) {
    self enableplayerbreathsystem(0);
    wait 1;

    while(timer > 0 && isalive(self)) {
      self playlocalsound("plr_breath_pain_init");
      timer -= 1.7;
      wait 1.7;
    }

    wait 0.5;
    self enableplayerbreathsystem(1);
  }
}

function function_527e51f26a309fd6(oldowner) {
  if(self.exploding) {
    return;
  }

  if(isDefined(self.owner)) {
    if(isDefined(self.ownedmines)) {
      foreach(submine in self.ownedmines) {
        submine.owner = self.owner;
        submine.team = self.owner.team;
        submine.ownerid = self.owner getxuid();
        submine setentityowner(self.owner);
        submine setotherent(self.owner);

        if(isDefined(submine.dangerzone)) {
          spawnlogic::removespawninfluencer(submine.dangerzone);
          submine.dangerzone = undefined;
        }

        submine.dangerzone = spawnlogic::addspawninfluencer(#"equipment_mine", submine.origin, submine.owner.team);

        if(level.teambased) {
          submine filteroutplayermarks(self.owner.team);
          continue;
        }

        submine filteroutplayermarks(self.owner);
      }
    }
  }
}