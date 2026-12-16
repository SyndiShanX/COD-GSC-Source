/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\equipment\armor_plate.gsc
************************************************/

#using scripts\mp\killstreaks\killstreakdeploy.gsc;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\challenges;
#using scripts\mp\equipment;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\hud_message;
#using scripts\mp\supers;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\player_utility;

#namespace armor_plate;

function br_armor_plate_used() {
  assert(self.br_maxarmorhealth > 0);
  armorammo = equipment_mp::getequipmentslotammo("health");

  if(armorammo <= 0) {
    return;
  }

  if(self isparachuting()) {
    self notify(#"br_try_armor_cancel");
    return;
  }

  if(isDefined(self.armorqueued)) {
    self.armorqueued--;
  }

  var_3c4b3ef26764ec25 = self.br_armorhealth + 5;
  var_2dd7c88bb63c3ced = clamp(var_3c4b3ef26764ec25, 0, self.br_maxarmorhealth);
  var_3b4517e2840c4873 = max(1, getdvarint(@ "scr_br_armor_heal_amount", 50));
  var_2dd7c88bb63c3ced = int(var_2dd7c88bb63c3ced / var_3b4517e2840c4873) * var_3b4517e2840c4873 + var_3b4517e2840c4873;
  self.br_armorhealth = clamp(var_2dd7c88bb63c3ced, 0, self.br_maxarmorhealth);
  br_armor_plate_amount_equipped_set(self.br_armorhealth);
  equipment_mp::decrementequipmentslotammo("health", 1);
  challenges::function_4cfe18f48cc7a55c(self, undefined, level.armorref ?? "equip_armorplate");
  self notify(#"hash_8f8206a1b5bfc45c");
}

function br_armor_plate_broken_remove() {
  var_3c4b3ef26764ec25 = self.br_armorhealth + 5;
  var_2dd7c88bb63c3ced = clamp(var_3c4b3ef26764ec25, 0, self.br_maxarmorhealth);
  var_3b4517e2840c4873 = max(1, getdvarint(@ "scr_br_armor_heal_amount", 50));
  var_2dd7c88bb63c3ced = int(var_2dd7c88bb63c3ced / var_3b4517e2840c4873) * var_3b4517e2840c4873;
  armorafter = clamp(var_2dd7c88bb63c3ced, 0, self.br_maxarmorhealth);

  if(armorafter >= self.br_armorhealth) {
    return;
  } else {
    self.br_armorhealth = armorafter;
  }

  br_armor_plate_amount_equipped_set(self.br_armorhealth);
}

function br_armor_plate_amount_equipped_set(armorvalue) {
  self setclientomnvar("ui_armor_percent", int(armorvalue));
  br_public::updatebrscoreboardstat("armorHealthRatio", int(armorvalue));
  squadmemberindex = self.sessionuimemberindex;

  if(!(isDefined(squadmemberindex) && isDefined(self.team))) {
    return;
  }

  squadmates = level.teamdata[self.team]["players"];

  if(isDefined(level.squaddata[self.team][self.sessionsquadid])) {
    squadmates = level.squaddata[self.team][self.sessionsquadid].players;
  }

  foreach(player in squadmates) {
    player setclientomnvar("ui_armor_squad_index_" + squadmemberindex, int(armorvalue));
  }
}

function br_use_armor_plate(item, itemcount) {
  self endon(#"disconnect");

  if(itemcount == 0) {
    return;
  } else if(self.insertingarmorplate) {
    return;
  } else if(self isswitchingweapon()) {
    return;
  }

  if(!br_is_allowed_armor_insert()) {
    return;
  }

  weaponobj = makeweapon("armor_plate_deploy_mp");
  streakinfo = killstreak_utility::createstreakinfo("", self);
  streakinfo.armorweapon = weaponobj;
  br_toggle_armor_allows(1);
  thread br_watch_armor_cancel_notifys();
  switchresult = killstreakdeploy::switchtodeployweapon(weaponobj, streakinfo, &br_insert_armor, undefined, undefined, undefined, undefined, 0);
}

function br_watch_armor_cancel_notifys() {
  self endon(#"hash_9b36be00d6abe5b1");
  self endon(#"disconnect");
  br_add_player_commands();
  thread br_watch_armor_weapon();
  self.stoparmorinsert = 0;
  utility::waittill_any("death", "mantle_start", "last_stand_enter", "scr_change_swim_state", "special_weapon_fired", "br_try_armor_cancel", "br_armor_plate_done");
  self notify(#"cancel_all_killstreak_deployments");
  self.stoparmorinsert = 1;
  thread br_armor_repair_end();
}

function br_watch_armor_weapon() {
  self endon(#"disconnect");
  self endon(#"hash_9b36be00d6abe5b1");

  while(isDefined(self.currentweapon) && isDefined(self.currentweapon.basename) && self.currentweapon.basename != "armor_plate_deploy_mp") {
    if(self isonladder()) {
      self notify(#"br_try_armor_cancel");
    }

    waitframe();
  }

  while(isDefined(self.currentweapon) && self.currentweapon.basename == "armor_plate_deploy_mp") {
    if(self isonladder()) {
      self notify(#"br_try_armor_cancel");
    }

    waitframe();
  }

  self notify(#"br_try_armor_cancel");
}

function br_toggle_armor_allows(isusingarmor) {
  if(isusingarmor) {
    val::set("using_armor", "melee", 0);
    val::set("using_armor", "killstreaks", 0);
    val::set("using_armor", "crate_use", 0);
    val::set("using_armor", "equipment_primary", 0);
    val::set("using_armor", "equipment_secondary", 0);
    val::set("using_armor", "offhand_weapons", 0);
    val::set("using_armor", "offhand_throwback", 0);
  } else {
    val::reset_all("using_armor");
  }

  self.insertingarmorplate = isusingarmor;
}

function br_insert_armor(streakinfo) {
  self endon(#"disconnect");
  self endon(#"hash_9b36be00d6abe5b1");

  if(!br_is_allowed_armor_insert() || self.stoparmorinsert) {
    return;
  }

  currenttime = gettime();
  var_1c5456e57812327c = currenttime + 1860;
  var_b3e5db6969dd616e = 2000;
  armorendtime = 1860;

  while(currenttime < var_1c5456e57812327c) {
    if(streakinfo.armorweapon != self getcurrentweapon()) {
      return;
    }

    waitframe();
    currenttime = gettime();
  }

  br_armor_plate_used();
  var_5517460be53dde17 = (var_b3e5db6969dd616e - armorendtime) / 1000;
  wait var_5517460be53dde17;

  while(br_should_continue_adding_armor()) {
    itemname = self.equipment["health"];
    itemcount = equipment_mp::getequipmentslotammo("health");

    if(isDefined(itemname) && isDefined(itemcount) && itemcount > 0 && self.br_armorhealth < self.br_maxarmorhealth) {
      var_11624a363f806b48 = gettime() + 1250;

      while(gettime() < var_11624a363f806b48) {
        if(streakinfo.armorweapon != self getcurrentweapon()) {
          return;
        }

        waitframe();
      }

      br_armor_plate_used();
      var_3da70c5c0d9aa785 = 0.25;
      wait var_3da70c5c0d9aa785;
      continue;
    }

    break;
  }

  self notify(#"br_armor_plate_done");
}

function br_is_allowed_armor_insert() {
  if(isDefined(self.vehicle)) {
    seat = vehicle_occupancy::function_338f50d73ebf6fe4(self.vehicle, self);

    if(seat == "driver") {
      return false;
    }
  }

  var_9c61278e70197e5e = self isskydiving() || self isonladder() || self isswimming();
  var_2b1d9ef7ce5e665c = player_utility::function_cdedd9a19069ca4c(self) || self.isjuggernaut || supers_mp::issuperinuse() && self.super.staticdata.ref != "super_deadsilence";

  if(var_9c61278e70197e5e || var_2b1d9ef7ce5e665c) {
    return false;
  }

  if(self.br_armorhealth == self.br_maxarmorhealth) {
    hud_message::showerrormessage(level.br_pickups.br_pickupdenyarmorfull);
    return false;
  }

  return true;
}

function br_should_continue_adding_armor() {
  isholdinggamepad = utility::is_player_gamepad_enabled() && self weaponswitchbuttonPressed();
  hasarmorqueue = self.armorqueued > 0;
  return isholdinggamepad || hasarmorqueue;
}

function br_add_player_commands() {
  self notifyonplayercommand("br_try_armor_cancel", "+weapnext");
  self notifyonplayercommand("br_try_armor_cancel", "+weapprev");
  self notifyonplayercommand("br_try_armor_cancel", "+attack");
  self notifyonplayercommand("br_try_armor_cancel", "+smoke");
  self notifyonplayercommand("br_try_armor_cancel", "+frag");
  self notifyonplayercommand("br_try_armor_cancel", "+melee_zoom");
}

function br_remove_player_commands() {
  self notifyonplayercommandremove("br_try_armor_cancel", "+weapnext");
  self notifyonplayercommandremove("br_try_armor_cancel", "+weapprev");
  self notifyonplayercommandremove("br_try_armor_cancel", "+attack");
  self notifyonplayercommandremove("br_try_armor_cancel", "+smoke");
  self notifyonplayercommandremove("br_try_armor_cancel", "+frag");
  self notifyonplayercommandremove("br_try_armor_cancel", "+melee_zoom");
}

function br_armor_repair_end() {
  self endon(#"disconnect");
  self notify(#"hash_9b36be00d6abe5b1");
  br_remove_player_commands();

  while(isDefined(self.currentweapon) && self.currentweapon.basename == "armor_plate_deploy_mp") {
    waitframe();
  }

  waitframe();

  if(self.armorqueued) {
    self.armorqueued = 0;
  }

  br_toggle_armor_allows(0);
}