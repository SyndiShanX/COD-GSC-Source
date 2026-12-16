/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\claymore.gsc
****************************************************/

#using scripts\mp\chaff_debuff.gsc;
#using script_2d110487966779fc;
#using script_3c8ea7f78632414c;
#using script_4bc071ceee4f6a86;
#using scripts\mp\scripted_weapons.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\common\equipment\haywire.gsc;
#using script_5ad24b30e5045cbe;
#using script_7b1e082b2533e255;
#using script_f11689e279a5173;
#using scripts\common\elevators;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_mines;
#using scripts\common\weapon;
#using scripts\mp\damagefeedback;
#using scripts\mp\emp_debuff;
#using scripts\mp\ent_manager;
#using scripts\mp\entityheadicons;
#using scripts\mp\equipment;
#using scripts\mp\equipment_interact;
#using scripts\mp\hud_message;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\spawnlogic;
#using scripts\mp\weapons;

#namespace claymore;

function autoexec claymore_init() {
  level thread function_2c6f8297f69a3013();
  utility::flag_wait("equipment_initialized");
  level._effect["claymore_explode"] = loadfxasset("vfx_iw9_core_equip_claymore_trigger");

  if(game["isLaunchChunk"]) {
    return;
  }

  minetriggerdata = vehicle_mines::function_143a1628400aebb1("equip_claymore", 1);
  minetriggerdata.triggercallback = &claymore_triggerfromvehicle;
  weapons::registerusedcallback("claymore", &claymore_use);
  equipment_mp::registercallback("equip_claymore", "onOwnerChanged", &claymore_onownerchanged);
  equipment_mp::registercallback("equip_claymore", "onDestroyedByTrophy", &claymore_delete);
  level.var_d3ff65cbeaa3ff69[#"claymore"] = &claymore_modifieddamage;
  level.var_d3ff65cbeaa3ff69[#"claymore_radial"] = &claymore_modifieddamage;
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"train"][#"hash_2edafff898b3de81"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]](#"claymore", &sweepclaymore);
  }

  function_11477fda3d7e5956();
}

function private function_2c6f8297f69a3013() {
  level endon(#"game_ended");
  utility::flag_wait("loadEquipmentBundles_finished");
  damageweaponname = scripted_weapons::function_caecacdee1ff27f4(#"claymore_radial").basenamehash;
  equipment_mp::function_e08050aec5516278("equip_claymore", damageweaponname);
}

function function_11477fda3d7e5956() {
  bundle = level.equipment.table["equip_claymore"].bundle;

  if(!bundle.equipmentinteractions || !bundle.useweapon) {
    return;
  }

  utility::registersharedfunc(getxhash("equip_claymore"), #"interactdisable", &function_93c735c4951d1283);
  utility::registersharedfunc(getxhash("equip_claymore"), #"interactenable", &function_f15b2e8d1e5871bf);
  utility::registersharedfunc(getxhash("equip_claymore"), #"interactdestroy", &function_f2f768b368caf965);
}

function function_93c735c4951d1283(data) {
  function_def0a32d99f5c680(data.attacker);
}

function function_f2f768b368caf965(data) {
  claymore_destroy();
}

function claymore_use(grenade) {
  self endon(#"death_or_disconnect");
  grenade endon(#"death");

  if(isDefined(self.perks["specialty_rugged_eqp"])) {
    grenade.hasruggedeqp = 1;
  }

  grenade.exploding = 1;
  thread weapons::monitordisownedgrenade(self, grenade);

  if(isDefined(vehicle::get_vehicle())) {
    hud_message::showerrormessage(grenade.bundle.claymore_errormessage);
    thread equipment_mp::incrementequipmentammo("equip_claymore", 1);
    waitframe();
    grenade delete();
  }

  plantdata = spawnStruct();
  plantdata.throwspeedforward = 100;
  plantdata.throwspeedup = -50;
  plantdata.castdivisions = 3;
  plantdata.castmaxtime = grenade.bundle.var_beaeecf6acdd9e09 ?? 0.5;
  plantdata.castdetail = 1;
  plantdata.plantmaxtime = grenade.bundle.var_beaeecf6acdd9e09 ?? 0.5;
  plantdata.plantmaxroll = 15;
  plantdata.plantmindistbeloweye = 12;
  plantdata.plantmaxdistbelowownerfeet = 20;
  plantdata.plantmindisteyetofeet = 45;
  plantdata.plantnormalcos = 0.342;
  plantdata.plantoffsetz = 3;
  plantdata.var_7d250c296decddc9 = grenade.bundle.var_df420141f8a06386 ?? 0;

  if(train_utility::player_standing_on_train()) {
    plantdata.plantoffsetz += 2;
    plantdata.contents = train_utility::function_d2c2c502947f8c4a();
  } else {
    plantdata.contents = physics_createcontents(["physicscontents_missileclip", "physicscontents_item", "physicscontents_vehicle", "physicscontents_glass"]);
  }

  if(grenade.bundle.var_7d1ea16f3b7d5843) {
    grenade setscriptablepartstate("visibility", "show", 0);
  }

  plantresult = equipment::plant(grenade, plantdata);

  if(!plantresult.result) {
    hud_message::showerrormessage(grenade.bundle.claymore_errormessage);
    thread equipment_mp::incrementequipmentammo("equip_claymore", 1);
    grenade delete();
    return;
  }

  if(isDefined(level.var_59abd25eeb5b2fed)) {
    canplant = grenade[[level.var_59abd25eeb5b2fed]]();

    if(!canplant) {
      hud_message::showerrormessage(grenade.bundle.claymore_errormessage);
      equipment_mp::incrementequipmentslotammo("primary");
      grenade delete();
      return;
    }
  }

  linkedparent = grenade getlinkedparent();

  if(isDefined(linkedparent)) {
    grenade weapons::explosivehandlemovers(linkedparent);
  }

  grenade.exploding = 0;
  grenade thread claymore_plant();

  if(utility::issharedfuncdefined(#"entity", #"hash_c7672f71e7dbfe82")) {
    [[utility::getsharedfunc(#"entity", #"hash_c7672f71e7dbfe82")]](grenade, self, "claymore");
    grenade thread function_2474022e594dd10e();
  }
}

function claymore_plant() {
  self endon(#"hash_a849f29c25ca6c9c");
  self endon(#"mine_destroyed");
  self endon(#"death");
  owner = self.owner;
  ent_manager::registerspawn(1, &sweepclaymore);
  sentientpoolmanager::registersentient("Lethal_Static", owner, 1);

  if(level.gamemodebundle.var_738c716858d0a544) {
    utility::callsharedfunc(#"hash_e47b78903231fa83", #"hash_34f9d09235c7b7df");
  } else {
    thread weapons::makeexplosiveusabletag("tag_use", 1);
  }

  owner weapons::onequipmentplanted(self, "equip_claymore", &claymore_delete);
  thread weapons::monitordisownedequipment(owner, self);
  self missilethermal();
  self missileoutline();
  self setentityowner(owner);
  self setotherent(owner);
  self setnodeploy(1);
  self.headiconid = entityheadicons::setheadicon_equipment(self);
  thread weapons::outlineequipmentforowner(self);
  thread weapons::minedamagemonitor();
  thread claymore_explodeonnotify();
  emp_debuff::set_apply_emp_callback(&claymore_empapplied);

  if(level.killstreak_emp_initialized) {
    self.ksempapplycallback = &function_80494632513116ee;
  }

  if(level.killstreak_emp_initialized) {
    self.ksempclearcallback = &function_f15b2e8d1e5871bf;
  }

  chaff_debuff::function_3860212a5ec36b56(&function_d1d2442ce72487c);
  chaff_debuff::function_324dd42a2703bc25(&function_35bab643d011eecd);
  haywire::function_7f69a1eb3d590f76(&function_a0bd3217832fded7);
  function_a4ebfb83ec0621b9(&claymore_destroy);

  if(isDefined(level.elevators)) {
    foreach(elevators in level.elevators) {
      elevators thread elevators::isentitytouchingdoortrigger(self);
    }
  }

  claymore_updatedangerzone();
  self setscriptablepartstate("plant", "active", 0);
  owner setscriptablepartstate("equipClaymoreFXView", "plant", 0);
  thread claymore_forceclampangles();
  wait self.bundle.claymore_armtime;
  self setscriptablepartstate("arm", "active", 0);

  if(utility::issharedfuncdefined(#"chaff", #"add_ent_to_overlapping_chaff_triggers")) {
    self[[utility::getsharedfunc(#"chaff", #"add_ent_to_overlapping_chaff_triggers")]](self);
  }

  thread claymore_watchfortrigger();
  thread equipment_interact::remoteinteractsetup(&claymore_trigger, 1, 1);
  owner weapons::function_e9702cd6c6aeec0f(self, (0, 0, 1));
}

function claymore_updatedangerzone() {
  if(level.dangerzoneskipequipment) {
    return;
  }

  if(isDefined(self.dangerzone)) {
    spawnlogic::removespawninfluencer(self.dangerzone);
  }

  self.dangerzone = spawnlogic::addspawninfluencer(#"equipment_mine", self.origin, self.owner.team);
}

function claymore_forceclampangles() {
  self endon(#"hash_a3197a501f7b99e7");
  self endon(#"death");
  endtime = gettime() + 2000;

  while(endtime > gettime()) {
    yawonly = (0, self.angles[1], 0);
    maxdiff = 15;
    self.angles = anglelerpquat(yawonly, self.angles, maxdiff);
    waitframe();
  }
}

function claymore_watchfortrigger() {
  self endon(#"hash_a849f29c25ca6c9c");
  self endon(#"mine_destroyed");
  self endon(#"death");
  contents = physics_createcontents(["physicscontents_missileclip", "physicscontents_item", "physicscontents_vehicle", "physicscontents_glass", "physicscontents_water"]);
  var_23a82edf24269a34 = isDefined(level.gametypebundle) && level.gametypebundle.var_23a82edf24269a34;

  while(true) {
    self waittill(#"trigger_grenade", entarr);
    assert(isDefined(entarr));

    if(self.stunned || self.chaffstunned) {
      continue;
    }

    foreach(ent in entarr) {
      if(isDefined(ent.classname)) {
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
          if(!player::isreallyalive(ent)) {
            continue;
          }

          if(var_23a82edf24269a34 && ent.spawnprotection) {
            continue;
          }

          forward = anglesToForward(self.angles);
          up = anglestoup(self.angles);
          castorigin = self.origin + up * 0;

          if(isent(self)) {
            ignorelist = equipment::get_mine_ignore_list();
          } else {
            ignorelist = [];
          }

          if(ent utility::hastag(ent.model, "j_mainroot")) {
            var_c61cd1b15eeee03c = ent gettagorigin("j_mainroot");
          } else {
            var_c61cd1b15eeee03c = ent.origin;
          }

          eorigins = [var_c61cd1b15eeee03c];
          btwn = castorigin - var_c61cd1b15eeee03c;
          eorigin = ent.origin;

          if(vectordot(btwn, (0, 0, 1)) >= 0) {
            eorigin = ent gettagorigin("j_spineupper", 1) ?? eorigin;
          }

          eorigins[eorigins.size] = eorigin;
          handled = 0;

          foreach(eorigin in eorigins) {
            btwn = eorigin - self.origin;
            var_5d36b0dd458f541d = vectordot(btwn, forward);

            if(var_5d36b0dd458f541d > 90) {
              continue;
            }

            var_e0c5702bc28fce7d = vectordot(btwn, up);

            if(abs(var_e0c5702bc28fce7d) > 32) {
              continue;
            }

            var_da5b527c1a410a9f = vectorNormalize(btwn);
            var_5a089502e5e472f7 = vectordot(var_da5b527c1a410a9f, forward);

            if(var_5a089502e5e472f7 < 0.86602) {
              continue;
            }

            castresults = physics_raycast(castorigin, eorigin, contents, ignorelist, 0, "physicsquery_closest", 1);

            if(castresults.size > 0) {
              continue;
            }

            handled = 1;
            thread claymore_trigger(ent);
          }

          if(handled) {
            break;
          }
        }
      }
    }
  }
}

function claymore_trigger(ent, attacker) {
  self endon(#"mine_destroyed");
  self endon(#"death");
  self.owner endon(#"disconnect");

  if(isDefined(attacker)) {
    attacker endon(#"disconnect");
  } else {
    attacker = self.owner;
  }

  self notify(#"hash_a849f29c25ca6c9c");

  print::printgameaction("<dev string:x24>", self.owner);

  if(isent(self)) {
    if(level.gamemodebundle.var_738c716858d0a544) {
      utility::callsharedfunc(#"hash_e47b78903231fa83", #"hash_a48cc4029c1d44e1");
    } else {
      weapons::makeexplosiveunusuabletag();
    }
  }

  self setscriptablepartstate("arm", "neutral", 0);
  self setscriptablepartstate("trigger", "active", 0);
  graceperiod = self.bundle.claymore_graceperiod ?? 0;
  weapons::explosivetrigger(ent, graceperiod);
  thread claymore_explode(attacker);
}

function claymore_triggerfromvehicle(vehicle, mine) {
  mine endon(#"mine_destroyed");
  mine endon(#"death");
  mine.owner endon(#"disconnect");
  mine notify(#"hash_a849f29c25ca6c9c");

  if(level.gamemodebundle.var_738c716858d0a544) {
    mine utility::callsharedfunc(#"hash_e47b78903231fa83", #"hash_a48cc4029c1d44e1");
  } else {
    mine weapons::makeexplosiveunusuabletag();
  }

  mine setscriptablepartstate("arm", "neutral", 0);
  mine setscriptablepartstate("trigger", "active", 0);
  wait mine.bundle.var_dbc09cc14dde3f2e;
  mine thread claymore_explodefromvehicletrigger(vehicle);
}

function claymore_explodefromvehicletrigger(vehicle) {
  vehicle dodamage(self.bundle.var_510ba0bb7a34b473 ?? 0, self.origin, self.owner, self, "MOD_EXPLOSIVE", makeweapon(%"claymore_mp"));
  ignoredamageid = vehicle damage::non_player_add_ignore_damage_signature(self.owner, makeweapon(%"claymore_mp"), self, "MOD_EXPLOSIVE");
  thread claymore_explode();
  waitframe();

  if(isDefined(vehicle)) {
    vehicle damage::non_player_remove_ignore_damage_signature(ignoredamageid);
  }
}

function claymore_explode(attacker) {
  self setscriptablepartstate("plant", "neutral", 0);
  self setscriptablepartstate("trigger", "neutral", 0);
  self setscriptablepartstate("explode", "active", 0);

  if(self getscriptablehaspart("health")) {
    self setscriptablepartstate("health", "ignore_damage", 0);
  }

  if(isent(self)) {
    weapon::deregistermine();
    self setCanDamage(0);
    ent_manager::deregisterspawn();

    if(level.gamemodebundle.var_738c716858d0a544) {
      utility::callsharedfunc(#"hash_e47b78903231fa83", #"hash_a48cc4029c1d44e1");
    } else {
      weapons::makeexplosiveunusuabletag();
    }
  }

  if(isDefined(self.useobj)) {
    self.useobj delete();
  }

  self.exploding = 1;
  owner = self.owner;

  if(isDefined(self.owner)) {
    owner weapons::removeequip(self);
  }

  entityheadicons::setheadicon_deleteicon(self.headiconid);

  if(isent(self)) {
    var_93b6396aac7a14a6 = self;
  } else if(isent(owner)) {
    var_93b6396aac7a14a6 = owner;

    if(!isDefined(owner.var_183e97ad0a703f17)) {
      owner.var_183e97ad0a703f17 = [];
    }

    if(!isDefined(owner.var_183e97ad0a703f17[%"claymore_mp"])) {
      owner.var_183e97ad0a703f17[%"claymore_mp"] = [];
    }

    owner.var_183e97ad0a703f17[%"claymore_mp"][owner.var_183e97ad0a703f17[%"claymore_mp"].size] = self.index;
  }

  waitframe();
  earthquake(0.45, 0.7, self.origin, 800);

  if(isDefined(var_93b6396aac7a14a6)) {
    weaponname = self.bundle.damageweapons ?? scripted_weapons::function_caecacdee1ff27f4(#"claymore_radial") ?? % "claymore_radial_mp";
    var_93b6396aac7a14a6 radiusdamage(self.origin, self.bundle.var_5203bd2b9eade662, self.bundle.var_3286a1243c1b2d1, self.bundle.var_34b5c1243e7dbbf, self.owner, "MOD_EXPLOSIVE", weaponname);
  }

  if(isent(self)) {
    self detonate(attacker);
  }
}

function claymore_explodeonnotify() {
  self endon(#"death");
  level endon(#"game_ended");
  self waittill(#"hash_e3701ace4b44fe80", attacker);
  self.detonatingplayer = attacker;
  self setscriptablepartstate("arm", "neutral", 0);
  self setscriptablepartstate("trigger", "active", 0);
  self notify(#"hash_a849f29c25ca6c9c");
  thread claymore_explode(attacker);
}

function sweepclaymore() {
  claymore_destroy();
}

function claymore_destroy(destroydelay = 0) {
  self setscriptablepartstate("destroy", "active", 0);
  thread claymore_delete(destroydelay + 0.2);
}

function claymore_empapplied(data) {
  attacker = data.attacker;

  if(player_utility::playersareenemies(self.owner, attacker)) {
    attacker equipment_mp::function_ada7da3083a6c593(self);
  }

  attacker thread points::doscoreevent(#"hash_63de6daee74ed86f");
  damagefeedback = "";

  if(self.hasruggedeqp) {
    damagefeedback = "hitequip";
  }

  if(isPlayer(attacker)) {
    attacker damagefeedback::updatedamagefeedback(damagefeedback);
  }

  thread claymore_destroy();
}

function function_80494632513116ee(data) {
  attacker = data.attacker;

  if(player_utility::playersareenemies(self.owner, attacker)) {
    attacker equipment_mp::function_ada7da3083a6c593(self, data.objweapon);
  }

  damagefeedback = "";

  if(self.hasruggedeqp) {
    damagefeedback = "hitequip";
  }

  if(isPlayer(attacker)) {
    attacker damagefeedback::updatedamagefeedback(damagefeedback);
  }

  thread function_17884d9e89025637(attacker);
}

function function_d1d2442ce72487c(data) {
  attacker = data.attacker;

  if(player_utility::playersareenemies(self.owner, attacker) || getdvarint(@ "hash_a9351075975417a", 0)) {
    attacker equipment_mp::function_ada7da3083a6c593(self);
  }

  damagefeedback = "";

  if(self.hasruggedeqp) {
    damagefeedback = "hitequip";
  }

  if(isPlayer(attacker)) {
    attacker damagefeedback::updatedamagefeedback(damagefeedback);
  }

  self setscriptablepartstate("empd", "active", 0);
  self setscriptablepartstate("arm", "neutral", 0);
  attacker thread points::doscoreevent(#"disabled_claymore");
  self.chaffstunned = 1;
}

function function_35bab643d011eecd(data) {
  self setscriptablepartstate("empd", "neutral", 0);
  self setscriptablepartstate("arm", "active", 0);
  self.chaffstunned = 0;
}

function function_a0bd3217832fded7(data) {
  attacker = data.attacker;

  if(player_utility::playersareenemies(self.owner, attacker)) {
    attacker equipment_mp::function_ada7da3083a6c593(self);
  }

  damagefeedback = "";

  if(self.hasruggedeqp) {
    damagefeedback = "hitequip";
  }

  if(isPlayer(attacker)) {
    attacker damagefeedback::updatedamagefeedback(damagefeedback);
  }

  claymore_explode(attacker);
}

function function_9a7c71dee883d589(attacker) {
  self endon(#"death");
  self setscriptablepartstate("empd", "active", 0);
  claymore_stunned(attacker, 6);
  self setscriptablepartstate("empd", "neutral", 0);
}

function function_17884d9e89025637(attacker) {
  self endon(#"death");
  self setscriptablepartstate("empd", "active", 0);
  function_def0a32d99f5c680(attacker);
}

function claymore_delete(deletiondelay = 0) {
  self setscriptablepartstate("hack_usable", "off");
  self notify(#"death");
  ent_manager::deregisterspawn();

  if(isent(self)) {
    weapon::deregistermine();
    self setCanDamage(0);

    if(level.gamemodebundle.var_738c716858d0a544) {
      utility::callsharedfunc(#"hash_e47b78903231fa83", #"hash_a48cc4029c1d44e1");
    } else {
      weapons::makeexplosiveunusuabletag();
    }
  } else if(isDefined(level.var_5d17f61f979072ee[self.index])) {
    level.var_5d17f61f979072ee[self.index] = undefined;
  }

  entityheadicons::setheadicon_deleteicon(self.headiconid);
  self.headiconid = undefined;
  self.exploding = 1;

  if(isDefined(self.dangerzone)) {
    spawnlogic::removespawninfluencer(self.dangerzone);
    self.dangerzone = undefined;
  }

  owner = self.owner;

  if(isDefined(self.owner)) {
    owner weapons::removeequip(self);
  }

  if(isDefined(deletiondelay)) {
    wait deletiondelay;
  }

  if(!isDefined(self)) {
    return;
  }

  if(isent(self)) {
    self delete();
    return;
  }

  self freescriptable();
}

function claymore_modifieddamage(victim, inflictor, objweapon, meansofdeath, damage) {
  if(!isDefined(inflictor)) {
    return damage;
  }

  if(isnullweapon(objweapon)) {
    return damage;
  }

  if(!equipment_mp::function_ae4237ff60a6e452("equip_claymore")) {
    return damage;
  }

  tableinfo = equipment_mp::getequipmenttableinfo("equip_claymore");
  bundle = tableinfo.bundle;

  if(isDefined(inflictor.owner)) {
    attacker = inflictor.owner;
    claymoreorigin = inflictor.origin;
    claymoreangles = inflictor.angles;
  } else if(isDefined(inflictor.team) && isagent(inflictor) && objweapon.basenamehash == (bundle.var_f22fea20f0956588 ?? % "claymore_radial_mp")) {
    attacker = inflictor;

    if(isDefined(attacker.var_183e97ad0a703f17[%"claymore_mp"])) {
      foreach(explosiveid in attacker.var_183e97ad0a703f17[%"claymore_mp"]) {
        explosive = level.var_5d17f61f979072ee[explosiveid];
        claymoreorigin = explosive.origin;
        claymoreangles = explosive.angles;
        attacker.var_183e97ad0a703f17[%"claymore_mp"] = arrayremove(attacker.var_183e97ad0a703f17[%"claymore_mp"], explosiveid);
        break;
      }
    } else {
      assertmsg("<dev string:x37>");
    }
  }

  if(objweapon.basenamehash == % "claymore_mp") {
    if(isDefined(self.claymoreshitby)) {
      foreach(claymore in self.claymoreshitby) {
        if(claymore == inflictor) {
          return 0;
        }
      }
    }
  } else if(objweapon.basenamehash == (bundle.var_f22fea20f0956588 ?? % "claymore_radial_mp")) {
    if(!player_utility::playersareenemies(victim, attacker)) {
      return 0;
    }

    thread claymore_blockdamageuntilframeend(inflictor);
  } else {
    return damage;
  }

  if(isbrgamemode()) {
    return damage;
  }

  if(!isexplosivedamagemod(meansofdeath)) {
    return damage;
  }

  btwn = victim.origin - claymoreorigin;
  dist = vectordot(btwn, anglestoup(claymoreangles));

  if(dist > 65) {
    return 0;
  }

  btwn = claymoreorigin - victim getEye();
  dist = vectordot(btwn, anglestoup(claymoreangles));

  if(dist > 65) {
    return 0;
  }

  forward = anglesToForward(claymoreangles);
  forward = (forward[0], forward[1], 0);
  disp = victim.origin - claymoreorigin;
  disp = (disp[0], disp[1], 0);
  dot = vectordot(forward, disp);

  if(dot < 0) {
    return 0;
  }

  dist = distance2d(claymoreorigin, victim.origin);
  ratio = 1 - clamp((dist - bundle.var_2daa25b0ee59dcfb) / (bundle.var_2d871bb0ee337f45 - bundle.var_2daa25b0ee59dcfb), 0, 1);
  damage = bundle.var_34b5c1243e7dbbf + (bundle.var_2d871bb0ee337f45 - bundle.var_2daa25b0ee59dcfb) * ratio;

  if(isDefined(inflictor.detonatingplayer)) {
    var_6d1e81e8b22484b5 = inflictor.detonatingplayer == inflictor.owner;
    var_2e4aad7b2d82fffa = inflictor.detonatingplayer == victim;

    if(!var_6d1e81e8b22484b5 && var_2e4aad7b2d82fffa) {
      damage = min(damage, 80);
    }
  }

  return damage;
}

function claymore_blockdamageuntilframeend(inflictor) {
  self endon(#"disconnect");
  self notify(#"claymore_blockdamageuntilframeend");
  self endon(#"claymore_blockdamageuntilframeend");

  if(!isDefined(self.claymoreshitby)) {
    self.claymoreshitby = [];
  }

  self.claymoreshitby[self.claymoreshitby.size] = inflictor;
  waittillframeend();
  self.claymoreshitby = undefined;
}

function claymore_onownerchanged(oldowner) {
  self setscriptablepartstate("hacked", "active", 0);
  claymore_updatedangerzone();
  sentientpool = self.sentientpool;
  sentientpoolmanager::unregistersentient(self.sentientpool, self.sentientpoolindex);
  sentientpoolmanager::registersentient(sentientpool, self.owner, 1);
  thread weapons::monitordisownedequipment(self.owner, self);
  thread weapons::outlineequipmentforowner(self);
}

function claymore_stunned(attacker, duration) {
  self endon(#"death");

  if(!isDefined(duration)) {
    duration = self.bundle.claymore_stunduration;
  }

  if(isPlayer(attacker)) {
    attacker damagefeedback::updatedamagefeedback("hitequip");
  }

  self notify(#"hash_cd779a5272613c0d");
  self endon(#"hash_cd779a5272613c0d");
  attacker thread points::doscoreevent(#"disabled_claymore");
  self setscriptablepartstate("arm", "neutral", 0);
  self.stunned = 1;
  wait duration;
  self.stunned = 0;
  self setscriptablepartstate("arm", "active", 0);
}

function function_def0a32d99f5c680(attacker) {
  self endon(#"death");

  if(isPlayer(attacker)) {
    attacker damagefeedback::updatedamagefeedback("hitequip");
  }

  self notify(#"hash_cd779a5272613c0d");
  self endon(#"hash_cd779a5272613c0d");
  attacker thread points::doscoreevent(#"disabled_claymore");
  self setscriptablepartstate("arm", "neutral", 0);
  self.stunned = 1;
}

function function_f15b2e8d1e5871bf(data) {
  self.stunned = 0;
  self setscriptablepartstate("arm", "active", 0);
}

function function_a4ebfb83ec0621b9(callbackfunction) {
  self.elevatordoorsclosecallback = callbackfunction;
}

function function_53854bd4f3d033d3() {
  self endon(#"mine_destroyed");
  self endon(#"death");
  level utility::waittill_any("game_ended", "bro_shot_start");
  thread claymore_destroy();
}

function function_2474022e594dd10e() {
  self endon(#"mine_destroyed");
  self endon(#"death");
  self waittill(#"hash_48859e1eba4d25f");
  claymore_destroy();
}