/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\at_mine.gsc
***************************************************/

#using scripts\mp\common\equipment\claymore.gsc;
#using scripts\mp\chaff_debuff.gsc;
#using script_3c8ea7f78632414c;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\common\equipment\haywire.gsc;
#using script_5ad24b30e5045cbe;
#using script_734dce84c468439b;
#using script_7b1e082b2533e255;
#using script_f11689e279a5173;
#using scripts\common\callbacks;
#using scripts\common\elevators;
#using scripts\common\swim_common;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle_mines;
#using scripts\common\weapon;
#using scripts\mp\damagefeedback;
#using scripts\mp\emp_debuff;
#using scripts\mp\ent_manager;
#using scripts\mp\entityheadicons;
#using scripts\mp\equipment;
#using scripts\mp\equipment_interact;
#using scripts\mp\hud_message;
#using scripts\mp\movers;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\spawnlogic;
#using scripts\mp\weapons;

#namespace at_mine;

function autoexec main() {
  at_mine_init();
}

function at_mine_init() {
  utility::flag_wait("equipment_initialized");
  var_bfe1633523542785 = vehicle_mines::function_143a1628400aebb1("equip_at_mine", 1);
  var_bfe1633523542785.radius = 100;
  var_bfe1633523542785.triggercallback = &at_mine_vehicle_trigger;

  setdevdvarifuninitialized(@ "hash_e67a08119163320a", 0);
  level thread function_6a9cd2691c88e134();

  level thread function_ae67064345ea205e();
  weapons::registerusedcallback("at_mine", &at_mine_use);
  equipment_mp::registercallback("equip_at_mine", "onOwnerChanged", &at_mine_onownerchanged);
  equipment_mp::registercallback("equip_at_mine", "onDestroyedByTrophy", &at_mine_delete);
  level.var_d3ff65cbeaa3ff69[#"at_mine"] = &at_mine_modified_damage;
  level.var_d3ff65cbeaa3ff69[#"at_mine_ap"] = &at_mine_modified_damage;
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"train"][#"hash_2edafff898b3de81"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]](#"at_mine", &at_mine_destroy);
  }

  function_11477fda3d7e5956();
}

function function_11477fda3d7e5956() {
  bundle = level.equipment.table["equip_at_mine"].bundle;

  if(!bundle.equipmentinteractions) {
    return;
  }

  utility::registersharedfunc(getxhash("equip_at_mine"), #"interactdisable", &function_639bfb8ea92df0b0);
  utility::registersharedfunc(getxhash("equip_at_mine"), #"interactenable", &function_2a13da67a7caf273);
  utility::registersharedfunc(getxhash("equip_at_mine"), #"interactdestroy", &function_d7863ac5dfb59b46);
}

function function_2a13da67a7caf273(data) {
  self.isdisabled = 0;
  self setscriptablepartstate("empd", "neutral", 0);
}

function function_639bfb8ea92df0b0(data) {
  self.isdisabled = 1;
  self setscriptablepartstate("empd", "active", 0);
}

function function_d7863ac5dfb59b46(data) {
  at_mine_destroy(data.attacker);
}

function function_ae67064345ea205e() {
  bundle = equipment_mp::function_c90a9aa89b223dd7("equip_at_mine");
  level.equipment_at_mine = spawnStruct();
  level.equipment_at_mine.bundle = bundle;
  level.equipment_at_mine.equipref = "equip_at_mine";
  level.equipment_at_mine.weaponname = bundle.useweapon ?? "at_mine_mp";
}

function at_mine_use(grenade) {
  self endon(#"disconnect");
  grenade endon(#"death");
  grenade.var_736c0b69e68cc5a0 = isDefined(self.perks["specialty_rugged_equipment"]);

  if(isDefined(self.perks["specialty_rugged_eqp"])) {
    grenade.hasruggedeqp = 1;
  }

  grenade.var_4a4b0a500f4daecd = isDefined(grenade.bundle) && grenade.bundle.var_128ba815578acfd7;
  grenade ent_manager::registerspawn(2, &deletemine);
  thread weapons::monitordisownedgrenade(self, grenade);
  grenade thread at_mine_watch_game_end();
  grenade setscriptablepartstate("visibility", "show", 0);
  data = spawnStruct();
  data.endonstring = "mine_destroyed";
  data.skipdeath = 1;
  grenade thread movers::handle_moving_platform_touch(data);
  grenade waittill(#"missile_stuck", stuckto, hitent, surfacetype, velocity, position, normal);

  if(isDefined(level.var_59abd25eeb5b2fed)) {
    canplant = grenade[[level.var_59abd25eeb5b2fed]]();

    if(!canplant) {
      hud_message::showerrormessage(%"equipment/plant_failed");
      equipment_mp::incrementequipmentslotammo("primary");
      grenade delete();
      return;
    }
  }

  if(isDefined(stuckto)) {
    if(isent(stuckto) && utility::function_c88d082fda96f51b(stuckto)) {
      grenade.origin += (0, 0, 1.6);
      data.var_f07590e06f628942 = 1;
      grenade setmissileantilagged(1);
    }

    grenade linkTo(stuckto);
  }

  thread at_mine_plant(grenade, surfacetype, normal);
}

function at_mine_update_danger_zone() {
  if(level.dangerzoneskipequipment) {
    return;
  }

  if(isDefined(self.dangerzone)) {
    spawnlogic::removespawninfluencer(self.dangerzone);
  }

  self.dangerzone = spawnlogic::addspawninfluencer(#"equipment_mine", self.origin, self.owner.team);
}

function function_3f435475e4ea9664() {
  self endon(#"mine_destroyed");
  self endon(#"death");
  self waittill(#"missile_water_impact");
  self setscriptablepartstate("floats", "show", 0);
  self.hitwater = 1;
}

function at_mine_plant(grenade, surfacetype, normal) {
  grenade endon(#"mine_destroyed");
  grenade endon(#"death");
  grenade setotherent(self);
  grenade setentityowner(self);
  grenade missilethermal();

  if(!grenade.var_d6dc6d1d909f23fb) {
    grenade missileoutline();
  }

  grenade setnodeploy(1);
  grenade setscriptablepartstate("plant", "active", 0);
  self setscriptablepartstate("equipATMineFXView", "plant", 0);
  weapons::onequipmentplanted(grenade, "equip_at_mine", &at_mine_delete);
  thread weapons::monitordisownedequipment(self, grenade);
  grenade sentientpoolmanager::registersentient("Lethal_Static", grenade.owner, 1);
  grenade thread weapons::minedamagemonitor();
  grenade thread at_mine_watch_detonate();
  grenade emp_debuff::set_apply_emp_callback(&at_mine_empapplied);

  if(level.killstreak_emp_initialized) {
    grenade.ksempapplycallback = &at_mine_empapplied;
  }

  if(level.killstreak_emp_initialized) {
    grenade.ksempclearcallback = &at_mine_empcleared;
  }

  grenade chaff_debuff::function_3860212a5ec36b56(&function_b6d91b56187e683f);
  grenade chaff_debuff::function_324dd42a2703bc25(&function_adef69580fecafa6);
  grenade haywire::function_7f69a1eb3d590f76(&function_d06739a801e801b0);
  grenade function_a4ebfb83ec0621b9(&at_mine_destroy);

  if(isDefined(level.elevators)) {
    foreach(elevators in level.elevators) {
      elevators thread elevators::isentitytouchingdoortrigger(grenade);
    }
  }

  grenade at_mine_update_danger_zone();
  armtime = 1.5;

  if(isDefined(grenade.armtime)) {
    armtime = grenade.armtime;
  }

  wait armtime / 2;

  if(grenade.touchedmovingplatform) {
    grenade thread at_mine_movingplatform_update();
  }

  wait armtime / 2;
  grenade thread equipment_interact::remoteinteractsetup(&at_mine_explode_from_player_trigger, 1, 1);
  grenade setscriptablepartstate("arm", "active", 0);

  if(utility::issharedfuncdefined(#"chaff", #"add_ent_to_overlapping_chaff_triggers")) {
    grenade[[utility::getsharedfunc(#"chaff", #"add_ent_to_overlapping_chaff_triggers")]](grenade);
  }

  grenade thread at_mine_watch_trigger();

  if(game_utility::getgametype() != "mines") {
    if(level.gamemodebundle.var_738c716858d0a544) {
      grenade utility::callsharedfunc(#"hash_e47b78903231fa83", #"hash_34f9d09235c7b7df");
    } else {
      grenade thread weapons::makeexplosiveusabletag("tag_use", 1);
    }

    thread weapons::outlineequipmentforowner(grenade);
  }

  grenade.headiconid = entityheadicons::setheadicon_equipment(grenade);
  weapons::function_e9702cd6c6aeec0f(grenade, normal);
}

function function_6b25f3e063536779(var_47d44363cd7e271b) {
  if(isDefined(var_47d44363cd7e271b)) {
    self endon(#"death");
    remainingtime = self.flightendtime - gettime();
    self setscriptablepartstate("arm", "neutral", 0);
    self setscriptablepartstate("trigger", "neutral", 0);
    self setscriptablepartstate("hacked", "neutral", 0);
    self setscriptablepartstate("launch", "neutral", 0);

    if(remainingtime > 0) {
      remainingtime /= 1000;
      wait remainingtime;
    }

    thread function_78a6c826f41fe25f(var_47d44363cd7e271b);
    return;
  }

  thread at_mine_destroy();
}

function function_78a6c826f41fe25f(var_47d44363cd7e271b) {
  level endon(#"game_ended");

  if(!isDefined(var_47d44363cd7e271b)) {
    thread at_mine_destroy();
    return;
  }

  thread at_mine_delete(5);
  self setentityowner(self.owner);
  self clearscriptabledamageowner();
  bundle = equipment_mp::getequipmentbundlefromweaponname(self.weapon_name);

  if(bundle.var_435c007a9a9ac7f0) {
    utility::function_ce86ddbb7d60e9bd(self.origin, bundle.var_4441fcc4c44427a3, self.owner);
  }

  if(!self.var_4a4b0a500f4daecd) {
    self setscriptablepartstate("explode", "fromPlayer", 0);
    return;
  }

  self setscriptablepartstate("explode", "fromPlayer_noDamage", 0);
  function_883e92f50223cabb("fromPlayer");
}

function at_mine_explode_from_player_trigger(owner) {
  thread at_mine_delete(5);

  if(!isDefined(owner)) {
    owner = self.owner;
  }

  self setentityowner(owner);
  self clearscriptabledamageowner();
  self setscriptablepartstate("arm", "neutral", 0);
  self setscriptablepartstate("trigger", "neutral", 0);
  self setscriptablepartstate("hacked", "neutral", 0);
  bundle = equipment_mp::getequipmentbundlefromweaponname(self.weapon_name);

  if(bundle.var_435c007a9a9ac7f0) {
    utility::function_ce86ddbb7d60e9bd(self.origin, bundle.var_4441fcc4c44427a3, self.owner);
  }

  if(!self.var_4a4b0a500f4daecd) {
    self setscriptablepartstate("explode", "fromPlayer", 0);
    return;
  }

  self setscriptablepartstate("explode", "fromPlayer_noDamage", 0);
  function_883e92f50223cabb("fromPlayer");
}

function at_mine_explode_from_vehicle_trigger(vehicle) {
  level endon(#"game_ended");
  thread at_mine_explode_from_vehicle_trigger_internal();

  if(isDefined(vehicle)) {
    vehicledamage = 200;

    if(self.var_4a4b0a500f4daecd && isDefined(self.bundle.var_4730c95ac0560b6d)) {
      vehicledamage = self.bundle.var_4730c95ac0560b6d;
    }

    vehicle dodamage(vehicledamage, self.origin, self.owner, self, "MOD_EXPLOSIVE", makeweapon(self.bundle.useweapon));
    ignoredamageid = vehicle damage::non_player_add_ignore_damage_signature(self.owner, makeweapon(self.bundle.useweapon), self, "MOD_EXPLOSIVE");

    if(!self.var_4a4b0a500f4daecd) {
      waitframe();
    } else {
      thread function_883e92f50223cabb("fromVehicle");
      self waittill(#"damage_done");
    }

    vehicle damage::non_player_remove_ignore_damage_signature(ignoredamageid);
  }
}

function at_mine_explode_from_vehicle_trigger_internal() {
  thread at_mine_delete(5);

  if(isent(self)) {
    self setentityowner(self.owner);
    self clearscriptabledamageowner();
  }

  self setscriptablepartstate("arm", "neutral", 0);
  self setscriptablepartstate("launch", "neutral", 0);
  bundle = equipment_mp::getequipmentbundlefromweaponname(self.weapon_name);

  if(bundle.var_435c007a9a9ac7f0) {
    utility::function_ce86ddbb7d60e9bd(self.origin, bundle.var_4441fcc4c44427a3, self.owner);
  }

  if(!self.var_4a4b0a500f4daecd) {
    self setscriptablepartstate("explode", "fromVehicle", 0);
    return;
  }

  self setscriptablepartstate("explode", "fromVehicle_noDamage", 0);
}

function at_mine_explode_from_notify(attacker) {
  thread at_mine_delete(5);
  self setentityowner(attacker);
  self clearscriptabledamageowner();
  self setscriptablepartstate("arm", "neutral", 0);
  self setscriptablepartstate("launch", "neutral", 0);
  bundle = equipment_mp::getequipmentbundlefromweaponname(self.weapon_name);

  if(bundle.var_435c007a9a9ac7f0) {
    utility::function_ce86ddbb7d60e9bd(self.origin, bundle.var_4441fcc4c44427a3, self.owner);
  }

  if(!self.var_4a4b0a500f4daecd) {
    self setscriptablepartstate("explode", "fromDamage", 0);
    return;
  }

  self setscriptablepartstate("explode", "fromDamage_noDamage", 0);
  function_883e92f50223cabb("fromDamage");
}

function function_883e92f50223cabb(explosiontype) {
  switch (tolower(explosiontype)) {
    case #"hash_e483dd32e0fdb810":
      origin = self.origin;
      radius = self.bundle.var_515224719df7bc4d;
      innerdamage = self.bundle.var_71d90c8513135f5f;
      outerdamage = self.bundle.var_b9a9d62d877351ae;
      self radiusdamage(origin, radius, innerdamage, outerdamage, self.owner, "MOD_EXPLOSIVE", self.weapon_object);
      break;
    case #"hash_158ce4a7ce3563ff":
    case #"hash_75e0768a682372f0":
      origin = self.origin;
      radius = self.bundle.var_5bc497e55b664d59;
      innerdamage = self.bundle.var_cea9d06454c44d7b;
      outerdamage = self.bundle.var_1ea1d096e4ace2c2;
      self radiusdamage(origin, radius, innerdamage, outerdamage, self.owner, "MOD_EXPLOSIVE", self.weapon_object);
      break;
    default:
      return;
  }

  self notify(#"damage_done");
}

function at_mine_destroy(attacker) {
  self endon(#"death");
  self setscriptablepartstate("arm", "neutral", 0);
  self setscriptablepartstate("launch", "neutral", 0);
  self setscriptablepartstate("destroy", "active", 0);
  thread at_mine_delete(5);
}

function at_mine_delete(deletiondelay) {
  if(self.isdestroyed || !isDefined(self)) {
    return;
  }

  self.isdestroyed = 1;
  self notify(#"death");

  if(weapon::function_89d2d0588f2def25()) {
    weapon::deregistermine();
  }

  self setscriptablepartstate("hack_usable", "off");

  if(isent(self)) {
    self setCanDamage(0);

    if(level.gamemodebundle.var_738c716858d0a544) {
      utility::callsharedfunc(#"hash_e47b78903231fa83", #"hash_a48cc4029c1d44e1");
    } else {
      weapons::makeexplosiveunusuabletag();
    }
  }

  entityheadicons::setheadicon_deleteicon(self.headiconid);
  self.headiconid = undefined;
  self.exploding = 1;

  if(isDefined(self.dangerzone)) {
    spawnlogic::removespawninfluencer(self.dangerzone);
    self.dangerzone = undefined;
  }

  if(isDefined(self.owner)) {
    self.owner weapons::removeequip(self);
  }

  if(isDefined(self.dangericonent)) {
    self.dangericonent delete();
  }

  if(isent(self)) {
    linkedchildren = self getlinkedchildren();

    if(isDefined(linkedchildren)) {
      foreach(child in linkedchildren) {
        if(isDefined(child) && child.equipmentref == "equip_claymore" && !child.exploding) {
          child thread claymore::claymore_destroy();
        }
      }
    }
  }

  if(isDefined(deletiondelay)) {
    wait deletiondelay;
  }

  ent_manager::deregisterspawn();

  if(isent(self)) {
    self delete();
  }
}

function at_mine_movingplatform_update() {
  self endon(#"hash_a849f29c25ca6c9c");
  self endon(#"mine_destroyed");
  self endon(#"death");
  self.attachedvelocity = (0, 0, 0);
  update_interval = 0.2;

  while(true) {
    old_origin = self.origin;
    wait update_interval;
    self.attachedvelocity = 1 / update_interval * (self.origin - old_origin);
  }
}

function is_at_mine_moving(mine) {
  return isDefined(mine) && isDefined(mine.attachedvelocity) && length2dsquared(mine.attachedvelocity) > 0.01;
}

function at_mine_watch_trigger() {
  self endon(#"hash_a849f29c25ca6c9c");
  self endon(#"mine_destroyed");
  self endon(#"death");
  var_23a82edf24269a34 = isDefined(level.gametypebundle) && level.gametypebundle.var_23a82edf24269a34;

  while(true) {
    self waittill(#"trigger_grenade", entarr);
    assert(isDefined(entarr));

    if(self.isdisabled || self.chaffstunned) {
      continue;
    }

    foreach(ent in entarr) {
      if(!(isDefined(ent) && isDefined(ent.classname))) {
        continue;
      }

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

        thread at_mine_player_trigger(ent);
        break;
      }
    }
  }
}

function function_6a9cd2691c88e134() {
  level endon(#"game_ended");

  while(true) {
    debuglaunch = getdvarint(@ "hash_e67a08119163320a", 0);

    if(debuglaunch) {
      var_67c907dcd9d8feab = weapon::function_3aafcaf7ff6dea9e();

      foreach(mine in var_67c907dcd9d8feab) {
        if(mine.equipmentref == "<dev string:x24>") {
          mine thread at_mine_player_trigger(mine.owner);
        }
      }

      setDvar(@ "hash_e67a08119163320a", 0);
    }

    waitframe();
  }
}

function at_mine_player_trigger(ent) {
  self endon(#"mine_destroyed");
  self endon(#"death");
  bundle = equipment_mp::getequipmentbundlefromweaponname(self.weapon_name);
  self notify(#"hash_a849f29c25ca6c9c");
  self.triggeredbyplayer = 1;

  if(level.gamemodebundle.var_738c716858d0a544) {
    utility::callsharedfunc(#"hash_e47b78903231fa83", #"hash_a48cc4029c1d44e1");
  } else {
    weapons::makeexplosiveunusuabletag();
  }

  self setscriptablepartstate("arm", "neutral", 0);
  self setscriptablepartstate("trigger", "active", 0);
  weaponname = utility::function_d0cb6b33aff40a94(#"at_mine_ap");
  function_d8672fcb29964e7a(weaponname, 100);
  weapons::explosivetrigger(ent, 0.1);
  var_47d44363cd7e271b = undefined;

  if(bundle.var_11c4b25833bf3b75) {
    var_47d44363cd7e271b = ent;
  }

  thread at_mine_watch_flight(var_47d44363cd7e271b);
}

function function_d8672fcb29964e7a(var_55cef2838fbf6f77, fusetime) {
  dangericonent = weapon::_launchgrenade(var_55cef2838fbf6f77, self.origin, (0, 0, 0), fusetime, 1);
  dangericonent linkTo(self);
  thread at_mine_cleanup_danger_icon_ent(dangericonent);
  dangericonent.weapon_object = makeweapon(var_55cef2838fbf6f77);
  self.dangericonent = dangericonent;
}

function at_mine_vehicle_trigger(vehicle, mine) {
  mine endon(#"mine_destroyed");
  mine endon(#"death");
  mine.owner endon(#"disconnect");
  bundle = equipment_mp::getequipmentbundlefromweaponname(mine.weapon_name);
  mine notify(#"hash_a849f29c25ca6c9c");

  if(isent(mine)) {
    if(level.gamemodebundle.var_738c716858d0a544) {
      mine utility::callsharedfunc(#"hash_e47b78903231fa83", #"hash_a48cc4029c1d44e1");
    } else {
      mine weapons::makeexplosiveunusuabletag();
    }
  }

  mine setscriptablepartstate("arm", "neutral", 0);
  mine setscriptablepartstate("trigger", "active", 0);
  wait 0.2;

  if(bundle.var_a0550ba1eda795f8) {
    weaponname = utility::function_d0cb6b33aff40a94(#"at_mine_ap");
    mine function_d8672fcb29964e7a(weaponname, 100);
    mine thread at_mine_watch_flight(vehicle);
    return;
  }

  mine thread at_mine_explode_from_vehicle_trigger(vehicle);
}

function at_mine_watch_flight_mover(flighttime, enttarget) {
  self endon(#"death");
  thread function_ff39e11db8a145c(enttarget, flighttime);
  self.grenade utility::waittill_any_timeout(flighttime, "death", "mine_destroyed");

  if(isDefined(self.grenade)) {
    self moveTo(self.origin, 0.05, 0, 0);
  }

  while(isDefined(self.grenade)) {
    waitframe();
  }

  self delete();
}

function function_ff39e11db8a145c(targetent, flighttime) {
  if(!isDefined(targetent)) {
    return;
  }

  targetent endon(#"death");
  isplayertarget = isPlayer(targetent);

  if(isplayertarget) {
    targetent endon(#"disconnect");
  }

  self endon(#"death");
  bundle = equipment_mp::getequipmentbundlefromweaponname(self.grenade.weapon_name);

  if(isDefined(bundle.var_abd6a2c201be330)) {
    flighttime = bundle.var_abd6a2c201be330;
  }

  self.grenade.flightendtime = gettime() + flighttime * 1000;

  while(isDefined(self.grenade)) {
    if(function_ee3a6b435a538d9d(targetent)) {
      self.grenade unlink();
      self.grenade linkTo(targetent);
      self.grenade notify(#"stuck_to_target");
      var_81dba8da20704e2f = "on_vehicle";

      if(isplayertarget) {
        var_81dba8da20704e2f = "on_player";
      }

      self.grenade setscriptablepartstate("stuck", var_81dba8da20704e2f, 0);
      self delete();
      break;
    }

    waitframe();
  }
}

function function_ee3a6b435a538d9d(targetent) {
  canstick = 0;
  var_74ad35f774c4ecc2 = 0;
  var_d93ac5501e46f4a1 = 0;

  if(isPlayer(targetent)) {
    var_74ad35f774c4ecc2 = 1;
  } else {
    var_d93ac5501e46f4a1 = 1;
  }

  contentoverride = trace::create_contents(var_74ad35f774c4ecc2, 0, 0, 0, 0, var_d93ac5501e46f4a1);
  ignorelist = [self, self.grenade];
  traceresult = trace::sphere_trace(self.grenade.origin, self.grenade.origin, 5, ignorelist, contentoverride);

  if(traceresult["hittype"] != "hittype_none") {
    canstick = 1;
  }

  return canstick;
}

function deletemine() {
  at_mine_delete(0);
}

function at_mine_watch_flight(enttarget) {
  self endon(#"mine_destroyed");
  self endon(#"death");
  flighttime = 0.8;

  if(flighttime > 0) {
    flightdir = (0, 0, 1);
    flightdest = self.origin + flightdir * 64;
    contents = physics_createcontents(["physicscontents_glass", "physicscontents_water", "physicscontents_item", "physicscontents_vehicle", "physicscontents_missileclip"]);
    ignorelist = equipment::get_mine_ignore_list();
    caststart = self.origin;
    castend = flightdest;
    castresults = physics_raycast(caststart, castend, contents, ignorelist, 0, "physicsquery_closest", 1);

    if(castresults.size > 0) {
      castdist = vectordot(castresults[0]["position"] - caststart, flightdir);
      castdist = max(0, castdist - 1);
      flighttime = 0;
      flightdest = self.origin;

      if(castdist > 0) {
        flighttime = castdist / 64 * 0.8;
        flightdest = self.origin + flightdir * castdist;
      }
    }

    if(is_at_mine_moving(self)) {
      flightdest += self.attachedvelocity * flighttime;
    }

    if(flighttime > 0) {
      flighttimeremaining = flighttime;
      flightdeceltime = flighttimeremaining * 0.81;

      if(is_at_mine_moving(self)) {
        flightdeceltime *= 0.25;
      }

      flighttimeremaining -= flightdeceltime;
      flightacceltime = 0;

      if(flighttimeremaining > 0) {
        flightacceltime = flighttimeremaining * 0;
      }

      mover = spawn("script_model", self.origin);
      mover.angles = vectortoangles(anglesToForward(self.angles) * (1, 1, 0));
      mover setModel("tag_origin");
      self.mover = mover;
      mover.grenade = self;
      self linkTo(mover, "tag_origin", (0, 0, 0), (0, 0, 0));
      mover moveTo(flightdest, flighttime, flightacceltime, flightdeceltime);
      mover thread at_mine_watch_flight_mover(flighttime, enttarget);
      function_9a19fe76181d4e9c();
      childthread equipment::watch_flight_collision();
      result = utility::waittill_any_timeout(flighttime, "collision_with_platform", "stuck_to_target");

      if(result == "stuck_to_target") {
        thread function_6b25f3e063536779(enttarget);
        return;
      }

      thread at_mine_explode_from_player_trigger();
      return;
    }
  }
}

function function_9a19fe76181d4e9c() {
  launchstate = "land";

  if(self.hitwater) {
    launchstate = "water";
  }

  self setscriptablepartstate("launch", launchstate, 0);
}

function at_mine_empapplied(data) {
  attacker = data.attacker;

  if(player_utility::playersareenemies(self.owner, attacker)) {
    attacker equipment_mp::function_ada7da3083a6c593(self, data.objweapon);
  }

  if(isPlayer(attacker)) {
    attacker damagefeedback::updatedamagefeedback("");
  }

  thread at_mine_destroy(attacker);
}

function function_b6d91b56187e683f(data) {
  attacker = data.attacker;

  if(isPlayer(attacker)) {
    attacker damagefeedback::updatedamagefeedback("");
  }

  attacker thread points::doscoreevent(#"disabled_at_mine");
  self.chaffstunned = 1;
  self setscriptablepartstate("empd", "active", 0);
  self setscriptablepartstate("plant", "neutral", 0);
  self setscriptablepartstate("arm", "neutral", 0);
}

function function_adef69580fecafa6(data) {
  self.chaffstunned = 0;
  self setscriptablepartstate("empd", "neutral", 0);
  self setscriptablepartstate("plant", "active", 0);
  self setscriptablepartstate("arm", "active", 0);
}

function function_d06739a801e801b0(data) {
  attacker = data.attacker;

  if(player_utility::playersareenemies(self.owner, attacker)) {
    attacker equipment_mp::function_ada7da3083a6c593(self);
  }

  if(isPlayer(attacker)) {
    attacker damagefeedback::updatedamagefeedback("");
  }

  self notify(#"hash_e3701ace4b44fe80", attacker);
}

function at_mine_watch_detonate() {
  self endon(#"death");
  self waittill(#"hash_e3701ace4b44fe80", attacker);

  if(isDefined(attacker)) {
    thread at_mine_explode_from_notify(attacker);
    return;
  }

  if(isDefined(self.owner)) {
    thread at_mine_explode_from_notify(self.owner);
    return;
  }

  thread at_mine_destroy();
}

function at_mine_watch_game_end() {
  self endon(#"mine_destroyed");
  self endon(#"death");
  level utility::waittill_any("game_ended", "bro_shot_start");
  thread at_mine_destroy();
}

function at_mine_damage_vehicle_manually(vehicle) {
  vehicle dodamage(200, self.origin, self.owner, self, "MOD_EXPLOSIVE", makeweapon(self.bundle.useweapon));
  ignoredamageid = vehicle damage::non_player_add_ignore_damage_signature(self.owner, makeweapon(self.bundle.useweapon), self, "MOD_EXPLOSIVE");
  waitframe();

  if(isDefined(vehicle)) {
    vehicle damage::non_player_remove_ignore_damage_signature(ignoredamageid);
  }
}

function at_mine_modified_damage(victim, inflictor, objweapon, meansofdeath, damage) {
  if(!isDefined(inflictor)) {
    return damage;
  }

  if(meansofdeath != "MOD_EXPLOSIVE") {
    return damage;
  }

  if(!isDefined(objweapon)) {
    return damage;
  }

  if(isnullweapon(objweapon)) {
    return damage;
  }

  if(objweapon.basename != level.equipment_at_mine.weaponname && objweapon.basename != utility::function_d0cb6b33aff40a94(#"at_mine_ap")) {
    return damage;
  }

  up = anglestoup(inflictor.angles);
  btwn = inflictor.origin - self getEye();
  var_b42270b1edd83fac = vectordot(btwn, up);

  if(var_b42270b1edd83fac > 60) {
    return 0;
  }

  btwn = self.origin - inflictor.origin;
  var_54952b94c2beedeb = vectordot(btwn, up);

  if(var_54952b94c2beedeb > 60) {
    return 0;
  }

  if(objweapon.basename == utility::function_d0cb6b33aff40a94(#"at_mine_ap") || inflictor.triggeredbyplayer) {
    if(var_b42270b1edd83fac >= 0) {
      proneclamp = 35;
      crouchclamp = 35;

      if(isDefined(level.var_1de668bdb367b433[objweapon.basenamehash]) && isDefined(level.equipment.table[level.var_1de668bdb367b433[objweapon.basenamehash]])) {
        equipref = level.var_1de668bdb367b433[objweapon.basenamehash];
        bundle = level.equipment.table[equipref].bundle;

        if(bundle.var_128ba815578acfd7) {
          if(isDefined(bundle.var_5f37afa798e80ce7)) {
            crouchclamp = bundle.var_5f37afa798e80ce7;
          }

          if(isDefined(bundle.var_6d65cd4d4d98a695)) {
            proneclamp = bundle.var_6d65cd4d4d98a695;
          }
        }
      }

      stance = victim getstance();

      if(stance == "prone" || swim_common::isplayerunderwater()) {
        damage = int(min(damage, proneclamp));
      } else if(stance == "crouch" || self issprintsliding()) {
        damage = int(min(damage, crouchclamp));
      }
    }
  }

  if(isDefined(victim) && victim isdiving()) {
    if(damage >= victim.health) {
      damage = victim.health - 1;
    }
  }

  if(damage < victim.health) {
    if(stance == "prone" || stance == "crouch" || victim isdiving()) {
      callback::callback(#"hash_bb2b63d9cf172bfa", {
        #victim: victim
      });
    }
  }

  return damage;
}

function at_mine_cleanup_danger_icon_ent(dangericonent) {
  dangericonent endon(#"death");
  self waittill(#"death");
  dangericonent delete();
}

function at_mine_onownerchanged(oldowner) {
  self setscriptablepartstate("hacked", "active", 0);
  at_mine_update_danger_zone();
  sentientpool = self.sentientpool;
  sentientpoolmanager::unregistersentient(self.sentientpool, self.sentientpoolindex);
  sentientpoolmanager::registersentient(sentientpool, self.owner, 1);
  thread weapons::monitordisownedequipment(self.owner, self);
  thread weapons::outlineequipmentforowner(self);
}

function at_mine_disable(attacker) {
  self endon(#"death");
  attacker thread points::doscoreevent(#"disabled_at_mine");
  self.isdisabled = 1;
  self setscriptablepartstate("empd", "active", 0);

  if(!self.owner.ksempd) {
    wait 6;
    self.isdisabled = 0;
    self setscriptablepartstate("empd", "neutral", 0);
  }
}

function at_mine_empcleared(data) {
  self.isdisabled = 0;
  self setscriptablepartstate("empd", "neutral", 0);
}

function function_a4ebfb83ec0621b9(callbackfunction) {
  self.elevatordoorsclosecallback = callbackfunction;
}