/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\equipment\iodine_pills.gsc
*************************************************/

#using script_2d9d24f7c63ac143;
#using scripts\mp\scripted_weapons.gsc;
#using scripts\common\gasmask;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\armor;
#using scripts\mp\equipment;
#using scripts\mp\gametypes\br_circle;
#using scripts\mp\gametypes\br_jugg_common;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\killstreak;
#using scripts\mp\utility\loot;
#using scripts\mp\weapons;

#namespace iodine_pills;

function autoexec iodinepills_init() {
  utility::flag_wait("equipment_initialized");
  val::group_register("iodineUse", ["usability", "killstreaks", "supers", "gesture", "weapon_switch", "melee", "armor"]);
  weapons::registerusedcallback("iodine_pills", &function_7a744405785fd9e8);
  equipment_mp::registercallback("equip_iodine_pills", "onGive", &function_43611857f8c4edf1);
  equipment_mp::registercallback("equip_iodine_pills", "onTake", &function_310aea969e05e4db);
}

function function_43611857f8c4edf1(equipmentref, equipmentslot, variantid, attachments) {
  if(equipmentref != "equip_iodine_pills") {
    return;
  }
}

function function_310aea969e05e4db(equipmentref, equipmentslot) {
  if(equipmentref != "equip_iodine_pills") {
    return;
  }
}

function iodinepills_onuse(grenade, lootpickup) {
  equipuse = undefined;

  if(!isDefined(grenade)) {
    equipuse = 0;
  } else {
    equipuse = 1;
  }

  thread function_360fcac375f17d05(equipuse, lootpickup);
}

function function_360fcac375f17d05(equipuse, lootpickup) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(!function_eacf829d4f76e04c()) {
    return;
  }

  if(!equipuse) {
    if(isDefined(lootpickup)) {
      lootid = loot::function_d3e3bcaea591a6a2(lootpickup.scriptablename);
      namespace_b89e5a196c93a093::function_f0398a1e115d3553(lootid, 1);
    }

    thread function_a0a16ba2033b8b2();
    weaponobj = scripted_weapons::function_caecacdee1ff27f4(#"iodine_pills");
    self giveandfireoffhand(weaponobj);
    self waittill(#"grenade_fire", grenade, objweapon);
  }

  var_a1d7698aaa464052 = 0;

  if(function_4ac5fefa68717ddd(self)) {
    var_a1d7698aaa464052 = 1;
  } else {
    self.radiationblock = 1;
  }

  thread function_f535fc9ce8829850(var_a1d7698aaa464052);
}

function function_a880610ef6c2556d(duration, var_73fbe15fa3047a95) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  var_a1d7698aaa464052 = 0;

  if(function_4ac5fefa68717ddd(self)) {
    var_a1d7698aaa464052 = 1;
  } else {
    self.radiationblock = 1;
  }

  thread function_f60bc1c09e11804e(var_a1d7698aaa464052, duration, var_73fbe15fa3047a95);
}

function function_f60bc1c09e11804e(var_a1d7698aaa464052, var_47658126e219ff83, maxduration) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self notify(#"hash_d71282db0241ec76");
  self endon(#"hash_d71282db0241ec76");
  effectduration = var_47658126e219ff83 ?? 120;
  var_ae71d435fab9d59d = maxduration ?? 240;

  if(var_a1d7698aaa464052) {
    if(isDefined(self.var_d2c551eb3d7c6058)) {
      remainingduration = self.var_d2c551eb3d7c6058;
      newduration = effectduration + remainingduration;
      effectduration = min(newduration, var_ae71d435fab9d59d);

      iprintlnbold("<dev string:x24>" + effectduration);
    }
  }

  while(effectduration > 0) {
    if(!isalive(self)) {
      break;
    }

    self.var_d2c551eb3d7c6058 = effectduration;
    effectduration -= 0.05;
    wait 0.05;
  }

  self.radiationblock = undefined;
  self.var_a644f3c4a539efc8 = undefined;

  iprintlnbold("<dev string:x6b>");
}

function function_eacf829d4f76e04c() {
  if(vehicle_occupancy::function_3080323254ba6900(self)) {
    return false;
  }

  if(utility::isusingremote()) {
    return false;
  }

  if(self.insertingarmorplate) {
    return false;
  }

  if(self isswitchingweapon() || inventory_utility::isanymonitoredweaponswitchinprogress()) {
    return false;
  }

  if(self isinfreefall() || self isparachuting()) {
    return false;
  }

  if(self isreloading() || self ismantling() || self isthrowinggrenade() || self israisingweapon() || self ismeleeing() || self isgestureplaying()) {
    return false;
  }

  if(self islinked()) {
    return false;
  }

  if(!val::get("offhand_weapons")) {
    return false;
  }

  return true;
}

function function_a0a16ba2033b8b2() {
  self endon(#"disconnect");
  val::group_set("iodineUse", 0);
  utility::waittill_any("grenade_fire", "death", "last_stand_enter", "enter_live_ragdoll");
  val::group_reset("iodineUse");
}

function function_7a744405785fd9e8(grenade) {
  if(isDefined(grenade)) {
    grenade delete();
  }
}

function function_f535fc9ce8829850(var_a1d7698aaa464052, var_47658126e219ff83, maxduration) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self notify(#"hash_d71282db0241ec76");
  self endon(#"hash_d71282db0241ec76");
  effectduration = var_47658126e219ff83 ?? 120;
  var_ae71d435fab9d59d = maxduration ?? 240;

  if(var_a1d7698aaa464052) {
    if(isDefined(self.var_d2c551eb3d7c6058)) {
      remainingduration = self.var_d2c551eb3d7c6058;
      newduration = effectduration + remainingduration;
      effectduration = min(newduration, var_ae71d435fab9d59d);

      iprintlnbold("<dev string:xba>" + effectduration);
    }
  }

  while(effectduration > 0) {
    if(!isalive(self)) {
      break;
    }

    self setclientomnvar("ui_iodine_pills", int(ceil(effectduration)));
    self.var_d2c551eb3d7c6058 = effectduration;
    effectduration -= 0.05;
    wait 0.05;
  }

  self setclientomnvar("ui_iodine_pills", 0);
  self.radiationblock = undefined;
  self.var_a644f3c4a539efc8 = undefined;

  iprintlnbold("<dev string:xfc>");
}

function function_46beb04b73f111a7(damage) {
  if(isDefined(self.var_a644f3c4a539efc8)) {
    var_ee79f9039ba5e8b6 = self.var_a644f3c4a539efc8 + 2000;

    if(gettime() < var_ee79f9039ba5e8b6) {
      return 0;
    }
  }

  player = self;

  if(player killstreak::isjuggernaut()) {
    damage = br_jugg_common::modifybrgasdamage(damage);
  }

  damage = max(1, int(damage * 0.5));
  self.var_a644f3c4a539efc8 = gettime();

  if(gasmask::hasgasmask(player)) {
    return damage;
  }

  player dodamage(damage, player.origin, player, undefined, "MOD_TRIGGER_HURT", "danger_circle_br");
  player armor::damagearmor(damage);
  player thread br_circle::tryplaycoughaudio(randomintrange(7000, 10000));
  return damage;
}

function function_4ac5fefa68717ddd(player) {
  return istrue(player.radiationblock);
}