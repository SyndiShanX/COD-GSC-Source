/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_16703a7a81b5d957.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\mp\talking_gun.gsc;
#using script_1d23236f809ebb5f;
#using script_2b51dca51198db31;
#using script_2bf5529af94c9a0;
#using script_2d110487966779fc;
#using script_353e34c229ca1589;
#using script_376710f138a3aae7;
#using scripts\mp\common\equipment\snapshot_grenade.gsc;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_49e4a4c208f44b76;
#using script_4ca4a30b15eb95bb;
#using scripts\mp\uav_tower.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\loot\common_item_database.gsc;
#using script_5ad24b30e5045cbe;
#using script_5adc0ee463b8a974;
#using scripts\mp\br\gametypes\br_quest_util.gsc;
#using script_6995a3eb7d571a9f;
#using scripts\mp\common\equipment\gas_grenade.gsc;
#using script_734dce84c468439b;
#using script_762e73cd6088bff;
#using script_7af4b8f37e520205;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\script;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle_compass;
#using scripts\common\vehicle_occupancy;
#using scripts\common\weapon;
#using scripts\mp\archetypes\archassault;
#using scripts\mp\armor;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\class;
#using scripts\mp\damagefeedback;
#using scripts\mp\destructible;
#using scripts\mp\door;
#using scripts\mp\emp_debuff;
#using scripts\mp\entityheadicons;
#using scripts\mp\equipment;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\gamescore;
#using scripts\mp\gametypes\common;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\laststand;
#using scripts\mp\lightarmor;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\outline;
#using scripts\mp\playerhealth;
#using scripts\mp\rank;
#using scripts\mp\spawncamera;
#using scripts\mp\supers;
#using scripts\mp\teamrevive;
#using scripts\mp\weapons;

#namespace perkfunctions;

function sethealer() {
  thread radialhealer();
}

function radialhealer() {
  self endon(#"unset_healer");
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(!level.teambased) {
    return;
  }

  self.teammateswithhealperk = [];

  while(true) {
    if(player::isreallyalive()) {
      players = player_utility::script_getplayersinradius(self.origin, 350, self.team, self);

      foreach(player in players) {
        if(isDefined(player.perks["specialty_healer"])) {
          continue;
        }

        if(self.team == player.team && player player::isreallyalive() && !isDefined(player.healer)) {
          playerentitynum = player getentitynumber();

          if(self.teammateswithhealperk.size == 0) {
            hud_message::showmiscmessage(%"miscmessage:healing_players");
          }

          player.healer = self;
          self.teammateswithhealperk[playerentitynum] = 1;
          player perk::giveperk("specialty_regenfaster");
          player perk::giveperk("specialty_regen_delay_reduced");
          player hud_message::showmiscmessage(%"miscmessage:in_healing_range");
          givehealedoverlay(player);
          thread healerperkteammatewatcher(player);
          thread healerperkteammatedestructor(player);
        }
      }
    }

    wait 0.3;
  }
}

function healerperkteammatewatcher(player) {
  level endon(#"game_ended");
  self endon(#"unset_healer");
  self endon(#"death_or_disconnect");
  player endon(#"death_or_disconnect");

  while(true) {
    lim = 400;

    if(distancesquared(self.origin, player.origin) > lim * lim || player.team != self.team) {
      player notify(#"out_of_healing_range");
      return;
    }

    if(player.health < player.maxhealth && player.healedoverlay.alpha == player.healedoverlay.lowalpha) {
      player thread healedoverlayfade(player.healedoverlay, self, player.healedoverlay.highalpha);
    } else if(player.health == player.maxhealth) {
      player thread healedoverlayfade(player.healedoverlay, self, player.healedoverlay.lowalpha);
    }

    wait 0.1;
  }
}

function healerperkteammatedestructor(player) {
  level endon(#"game_ended");
  playerentitynum = player getentitynumber();
  utility::waittill_any_ents(self, "unset_healer", self, "death_or_disconnect", player, "death_or_disconnect", player, "out_of_healing_range");

  if(isDefined(player)) {
    player perk::removeperk("specialty_regenfaster");
    player perk::removeperk("specialty_regen_delay_reduced");
    player.healer = undefined;
    player hud_message::showmiscmessage(%"miscmessage:out_of_healing_range");
  }

  if(isDefined(self)) {
    self.teammateswithhealperk[playerentitynum] = undefined;

    if(self.teammateswithhealperk.size == 0) {
      hud_message::showmiscmessage(%"miscmessage:no_healing_players");
    }
  }
}

function unsethealer() {
  self notify(#"unset_healer");
}

function givehealedoverlay(player) {
  healedoverlay = newclienthudelem(player);
  healedoverlay.x = 0;
  healedoverlay.y = 0;
  healedoverlay setshader("overlay_healer", 640, 480);
  healedoverlay.alignx = "left";
  healedoverlay.aligny = "top";
  healedoverlay.horzalign = "fullscreen";
  healedoverlay.vertalign = "fullscreen";
  healedoverlay.alpha = 0;
  healedoverlay.lowalpha = 0;
  healedoverlay.highalpha = 0.75;
  player.healedoverlay = healedoverlay;
  player thread healedoverlayfade(healedoverlay, self, healedoverlay.lowalpha);
  player thread healedoverlaydestructor(healedoverlay, self);
}

function healedoverlayfade(healedoverlay, healer, final) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"out_of_healing_range");
  healer endon(#"death_or_disconnect");
  healer endon(#"unset_healer");
  healedoverlay fadeovertime(0.5);
  healedoverlay.alpha = final;
}

function healedoverlaydestructor(healedoverlay, healer) {
  utility::waittill_any_ents(level, "game_ended", healer, "unset_healer", healer, "death_or_disconnect", self, "death_or_disconnect", self, "out_of_healing_range");

  if(isDefined(healedoverlay)) {
    healedoverlay fadeovertime(1);
    healedoverlay.alpha = 0;
    wait 1;
    healedoverlay destroy();
  }
}

function setbreacher() {
  door::updatealldoorslockvisibilityforplayer(self, 1);
}

function unsetbreacher() {
  door::updatealldoorslockvisibilityforplayer(self, 0);
}

function setoffhandprovider() {
  thread offhandproviderthread();
}

function offhandproviderthread() {
  level endon(#"game_ended");
  self endon(#"unset_offhand_provider");
  self endon(#"death_or_disconnect");

  while(true) {
    players = player_utility::script_getplayersinradius(self.origin, 144, self.team, self);

    foreach(player in players) {
      if(!isDefined(player.ohpequipmentrefills)) {
        player.ohpequipmentrefills = [];
      }

      if(player equipmentusedbyslot("primary") == 0 && player equipmentusedbyslot("secondary") == 0) {
        continue;
      }

      if(!isDefined(player.ohpequipmentrefills[self getentitynumber()]) && player player::isreallyalive()) {
        player.ohpequipmentrefills[self getentitynumber()] = 1;
        equipmentfilled = player refillequipment();

        for(i = 0; i < equipmentfilled["primary"]; i++) {
          player thread ohpequipmentfillednotification(self.name, player equipment_mp::getcurrentequipment("primary"));
        }

        for(i = 0; i < equipmentfilled["secondary"]; i++) {
          player thread ohpequipmentfillednotification(self.name, player equipment_mp::getcurrentequipment("secondary"));
        }

        thread ohpallowuseonplayerdeath(player);
        player playsoundtoplayer("scavenger_pack_pickup", player);
      }
    }

    wait 0.1;
  }
}

function ohpallowuseonplayerdeath(player) {
  level endon(#"game_ended");
  player endon(#"disconnect");
  entnum = self getentitynumber();
  utility::waittill_any_ents_return(self, "disconnect", player, "death");
  player.ohpequipmentrefills[entnum] = undefined;
}

function unsetoffhandprovider() {
  self notify(#"unset_offhand_provider");
}

function refillequipment() {
  var_e4bbd8554b905b57 = [];
  var_e4bbd8554b905b57["primary"] = equipmentusedbyslot("primary", 1);
  var_e4bbd8554b905b57["secondary"] = equipmentusedbyslot("secondary", 1);
  return var_e4bbd8554b905b57;
}

function equipmentusedbyslot(slot, refill) {
  assert(slot == "<dev string:x24>" || slot == "<dev string:x2c>", "<dev string:x36>");

  if(!isDefined(refill)) {
    refill = 0;
  }

  eq = equipment_mp::getcurrentequipment(slot);
  eqcap = getequipmentstartammo(slot);
  eqammo = equipment_mp::getequipmentammo(eq);

  if(refill && eqcap - eqammo > 0) {
    equipment_mp::incrementequipmentammo(eq, eqcap - eqammo);
  }

  return eqcap - eqammo;
}

function getequipmentstartammo(slot) {
  assert(slot == "<dev string:x24>" || slot == "<dev string:x2c>", "<dev string:x36>");
  eq = equipment_mp::getcurrentequipment(slot);
  eqcap = equipment_mp::getequipmentstartammo(eq);

  if(equipment_mp::function_af93851266de71f3(slot)) {
    eqcap = equipment_mp::getequipmentmaxammo(eq);
  }

  return eqcap;
}

function ohpequipmentfillednotification(ohpname, equip) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(!isDefined(self.munitionsnotifications)) {
    self.munitionsnotifications = [];
  }

  size = self.munitionsnotifications.size;

  for(i = 0; i < size; i++) {
    if(i < 2) {
      thread movenotificationup(self.munitionsnotifications[i]);
      continue;
    }

    notif = self.munitionsnotifications[i];
    self.munitionsnotifications[i] = undefined;
    notif notify(#"delete_icon_elem");
  }

  finalx = 620;
  finaly = 360;
  x = 352;
  y = 264;
  iconelem = newclienthudelem(self);
  iconelem.x = x;
  iconelem.y = y;
  iconelem.alignx = "right";
  iconelem.aligny = "top";
  iconelem.sort = 2;
  iconelem.alpha = 0;
  equipinfo = equipment_mp::getequipmenttableinfo(equip);

  if(isDefined(equipinfo)) {
    iconelem setshader(equipinfo.image, 25, 25);
  }

  iconelem fadeovertime(0.15);
  iconelem moveovertime(0.35);
  iconelem.alpha = 1;
  iconelem.x = finalx;
  iconelem.y = finaly;
  arrayinsert(self.munitionsnotifications, iconelem, 0);
  iconelem endon(#"delete_icon_elem");
  thread ohpcleanupnotificationondeath(iconelem);
  iconelem.isanimating = 1;
  wait 0.35;
  iconelem.isanimating = 0;
  wait 3;
  iconelem fadeovertime(0.5);
  iconelem.alpha = 0;
  wait 0.5;
  iconelem notify(#"delete_icon_elem");
}

function ohpcleanupnotificationondeath(iconelem) {
  level endon(#"game_ended");
  utility::waittill_any_ents(self, "death_or_disconnect", iconelem, "delete_icon_elem");

  if(isDefined(self)) {
    self.munitionsnotifications = arrayremove(self.munitionsnotifications, iconelem);
  }

  iconelem destroy();
}

function movenotificationup(iconelem) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  iconelem endon(#"delete_icon_elem");

  if(!iconelem.isanimating) {
    iconelem moveovertime(0.35);
  }

  iconelem.y -= 25;
  wait 0.35;
}

function setoverkillpro() {}

function unsetoverkillpro() {}

function setempimmune() {}

function unsetempimmune() {}

function setautospot() {
  if(!isPlayer(self)) {
    return;
  }

  autospotadswatcher();
  autospotdeathwatcher();
}

function autospotdeathwatcher() {
  self waittill(#"death");
  self endon(#"disconnect");
  self endon(#"hash_ed9020c72eb52403");
  level endon(#"game_ended");
  self autospotoverlayoff();
}

function unsetautospot() {
  if(!isPlayer(self)) {
    return;
  }

  self notify(#"hash_ed9020c72eb52403");
  self autospotoverlayoff();
}

function autospotadswatcher() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_ed9020c72eb52403");
  level endon(#"game_ended");
  spotter = 0;

  for(;;) {
    waitframe();

    if(self isusingturret()) {
      self autospotoverlayoff();
      continue;
    }

    adslevel = self playerads();

    if(adslevel < 1 && spotter) {
      spotter = 0;
      self autospotoverlayoff();
    }

    if(adslevel < 1 && !spotter) {
      continue;
    }

    if(adslevel == 1 && !spotter) {
      spotter = 1;
      self autospotoverlayon();
    }
  }
}

function setregenfaster() {}

function unsetregenfaster() {}

function timeoutregenfaster() {
  self.hasregenfaster = undefined;
  perk::removeperk("specialty_regenfaster");
  self setclientdvar(@ "ui_regen_faster_end_milliseconds", 0);
  self notify(#"timeoutregenfaster");
}

function setsharpfocus() {
  thread monitorsharpfocus();
}

function monitorsharpfocus() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self endon(#"hash_f0b429cd62b2eaec");

  for(;;) {
    updatesharpfocus();
    self waittill(#"weapon_change");
  }
}

function updatesharpfocus() {
  newweapon = self.currentweapon;
  scale = undefined;
  flinchtype = weapon::weapongetflinchtype(newweapon);

  if(flinchtype == 4) {
    scale = 1;
  } else if(flinchtype == 3) {
    scale = 1;
  } else if(flinchtype == 1) {
    scale = 1;
  } else {
    scale = 1;
  }

  weapons::updateviewkickscale(scale);
}

function unsetsharpfocus() {
  self notify(#"hash_f0b429cd62b2eaec");
  weapons::updateviewkickscale(1);
}

function ammodisabling_run(victim, isthrowstar, additionaltime) {
  victim notify(#"hash_bffca8f96d616201");
  victim endon(#"hash_bffca8f96d616201");
  victim endon(#"disconnect");
  level endon(#"game_ended");

  if(!isDefined(victim.disabledspeedmod)) {
    victim.disabledspeedmod = -0.05;

    if(!victim common::function_8ff835bf23198a0("disabledSpeedMod")) {
      victim common::function_ac4bf3256b2545e3("disabledSpeedMod", -0.05);
      victim common::function_11a0a06c67c80f4d("disabledSpeedMod", 2);
    }

    victim weapons::updatemovespeedscale();
    victim ammodisabling_impair();
  }

  if(isthrowstar) {
    timer = 0.4;
  } else {
    timer = 0.2;
  }

  timer = utility::callsharedfunc(#"specialty_frangible_resist", #"hash_5a93f6e77e6f2e69", timer) ?? timer;

  if(isDefined(additionaltime)) {
    timer += additionaltime;
  }

  currtime = gettime();

  if(!isDefined(victim.disabledshocktime) || currtime - victim.disabledshocktime > 200 || isthrowstar) {
    if(isthrowstar) {
      duration = 0.4;
    } else {
      duration = 0.2;
    }

    victim shellshock("chargemode_mp", duration);
    victim.disabledshocktime = currtime;
  }

  while(isalive(victim) && timer > 0) {
    timer -= level.framedurationseconds;
    waitframe();
  }

  victim ammodisabling_impairend();
  victim.disabledspeedmod = undefined;
  victim.disabledshocktime = undefined;

  if(victim common::function_8ff835bf23198a0("disabledSpeedMod")) {
    victim common::function_d85a92c557ea5a52("disabledSpeedMod");
  }

  victim weapons::updatemovespeedscale();
}

function ammodisabling_impair() {
  val::set("ammoDisabling", "jog", 0);
  val::set("ammoDisabling", "sprint", 0);
  val::set("ammoDisabling", "slide", 0);
  val::set("ammoDisabling", "allow_jump", 0);
}

function ammodisabling_impairend() {
  val::reset_all("ammoDisabling");
}

function setviewkickoverride() {
  self.overrideviewkickscale = getdvarfloat(@ "hash_31381fbc6af88e90", 0.7);
  self.overrideviewkickscaledmr = getdvarfloat(@ "hash_d92f9fdbd9218170", 0.7);
  self.overrideviewkickscalesniper = getdvarfloat(@ "hash_7c78c2f583a1c0e", 0.7);
  self.overrideviewkickscalepistol = getdvarfloat(@ "hash_904eb284a2b8107e", 0.7);
  weapons::updateviewkickscale();
}

function unsetviewkickoverride() {
  self.overrideviewkickscale = undefined;
  self.overrideviewkickscaledmr = undefined;
  self.overrideviewkickscalesniper = undefined;
  self.overrideviewkickscalepistol = undefined;
  weapons::updateviewkickscale();
}

function setaffinityspeedboost() {
  self.weaponaffinityspeedboost = 0.08;
  weapons::updatemovespeedscale();
}

function unsetaffinityspeedboost() {
  self.weaponaffinityspeedboost = undefined;
  weapons::updatemovespeedscale();
}

function setaffinityextralauncher() {
  self.weaponaffinityextralauncher = 1;
  primary = weapon::buildweapon(self.loadoutprimary, self.loadoutprimaryattachments, self.loadoutprimarycamo, self.loadoutprimaryreticle, self.loadoutprimaryvariantid);
  secondary = weapon::buildweapon(self.loadoutsecondary, self.loadoutsecondaryattachments, self.loadoutsecondarycamo, self.loadoutsecondaryreticle, self.loadoutsecondaryvariantid);

  if(weapon::getweapongroup(primary.basename) == "weapon_projectile") {
    self setweaponammoclip(primary, weaponclipsize(primary));
  }

  if(weapon::getweapongroup(secondary.basename) == "weapon_projectile") {
    self setweaponammoclip(secondary, weaponclipsize(secondary));
  }

  if(level.tertiaryweaponslotenabled) {
    tertiary = weapon::buildweapon(self.loadouttertiary, self.var_c6ea1bb7cfd9e16e, self.loadouttertiarycamo, self.loadouttertiaryreticle, self.loadouttertiaryvariantid);

    if(weapon::getweapongroup(tertiary.basename) == "weapon_projectile") {
      self setweaponammoclip(tertiary, weaponclipsize(tertiary));
    }
  }
}

function unsetaffinityextralauncher() {
  self.weaponaffinityextralauncher = undefined;
}

function setdoubleload() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_e1205d903b23826f");
  level endon(#"game_ended");

  for(;;) {
    self waittill(#"hash_ef47b53296157ce6");
    weapons = self getweaponslist("primary");

    foreach(weapon in weapons) {
      ammoinclip = self getweaponammoclip(weapon);
      clipsize = weaponclipsize(weapon);
      difference = clipsize - ammoinclip;
      var_df834333637218ad = self getweaponammostock(weapon);

      if(ammoinclip != clipsize && var_df834333637218ad > 0) {
        if(ammoinclip + var_df834333637218ad >= clipsize) {
          self setweaponammoclip(weapon, clipsize);
          self setweaponammostock(weapon, var_df834333637218ad - difference);
          continue;
        }

        self setweaponammoclip(weapon, ammoinclip + var_df834333637218ad);

        if(var_df834333637218ad - difference > 0) {
          self setweaponammostock(weapon, var_df834333637218ad - difference);
          continue;
        }

        self setweaponammostock(weapon, 0);
      }
    }
  }
}

function unsetdoubleload() {
  self notify(#"hash_e1205d903b23826f");
}

function setmarksman(power) {}

function unsetmarksman() {}

function setfastcrouch() {
  thread watchfastcrouch();
  common::function_983eeeeb432f3d8("fastCrouchSpeedMod", 1, 1.2, 1.2, 1);
}

function watchfastcrouch() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_a56645e11db33bdb");

  while(true) {
    iscrouched = (self getstance() == "crouch" || self getstance() == "prone") && !self issprintsliding();

    if(!isDefined(self.fastcrouchspeedmod)) {
      if(iscrouched) {
        self.fastcrouchspeedmod = 0.2;
        weapons::updatemovespeedscale();
      }
    } else if(!iscrouched) {
      self.fastcrouchspeedmod = undefined;
      weapons::updatemovespeedscale();
    }

    waitframe();
  }
}

function unsetfastcrouch() {
  self notify(#"hash_a56645e11db33bdb");

  if(isDefined(self.fastcrouchspeedmod)) {
    self.fastcrouchspeedmod = undefined;
    weapons::updatemovespeedscale();
  }

  if(common::function_8ff835bf23198a0("fastCrouchSpeedMod")) {
    common::function_d85a92c557ea5a52("fastCrouchSpeedMod");
  }
}

function setrshieldradar() {
  self endon(#"unsetrshieldradar");
  wait 0.75;
  self makeportableradar();
  thread setrshieldradar_cleanup();
}

function setrshieldradar_cleanup() {
  self endon(#"unsetrshieldradar");
  self waittill(#"death_or_disconnect");

  if(isDefined(self)) {
    unsetrshieldradar();
  }
}

function unsetrshieldradar() {
  self clearportableradar();
  self notify(#"unsetrshieldradar");
}

function setrshieldscrambler() {
  self makescrambler();
  thread setrshieldscrambler_cleanup();
}

function setrshieldscrambler_cleanup() {
  self endon(#"unsetrshieldscrambler");
  self waittill(#"death_or_disconnect");

  if(isDefined(self)) {
    unsetrshieldscrambler();
  }
}

function unsetrshieldscrambler() {
  self clearscrambler();
  self notify(#"unsetrshieldscrambler");
}

function setweaponlaser() {
  if(isagent(self)) {
    return;
  }

  self endon(#"hash_db39fb072a9455c9");
  wait 0.5;
  thread setweaponlaser_internal();
}

function unsetweaponlaser() {
  self notify(#"hash_db39fb072a9455c9");

  if(isDefined(self.perkweaponlaseron) && self.perkweaponlaseron) {
    weapon::disableweaponlaser();
  }

  self.perkweaponlaseron = undefined;
  self.perkweaponlaseroffforswitchstart = undefined;
}

function setweaponlaser_waitforlaserweapon(weapon) {
  for(weapon = getweaponbasename(weapon); true; weapon = objweapon.basename) {
    if(isDefined(weapon) && (weapon == "iw6_kac_mp" || weapon == "iw6_arx160_mp")) {
      break;
    }

    self waittill(#"weapon_change", objweapon);
  }
}

function setweaponlaser_internal() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_db39fb072a9455c9");
  self.perkweaponlaseron = 0;
  weapon = self getcurrentweapon();

  while(true) {
    setweaponlaser_waitforlaserweapon(weapon);

    if(self.perkweaponlaseron == 0) {
      self.perkweaponlaseron = 1;
      weapon::enableweaponlaser();
    }

    childthread setweaponlaser_monitorads();
    childthread setweaponlaser_monitorweaponswitchstart(1);
    self.perkweaponlaseroffforswitchstart = undefined;
    self waittill(#"weapon_change");

    if(self.perkweaponlaseron == 1) {
      self.perkweaponlaseron = 0;
      weapon::disableweaponlaser();
    }
  }
}

function setweaponlaser_monitorweaponswitchstart(offtime) {
  self endon(#"weapon_change");

  while(true) {
    self waittill(#"weapon_switch_started");
    childthread setweaponlaser_onweaponswitchstart(offtime);
  }
}

function setweaponlaser_onweaponswitchstart(offtime) {
  self notify(#"setweaponlaser_onweaponswitchstart");
  self endon(#"setweaponlaser_onweaponswitchstart");

  if(self.perkweaponlaseron == 1) {
    self.perkweaponlaseroffforswitchstart = 1;
    self.perkweaponlaseron = 0;
    weapon::disableweaponlaser();
  }

  wait offtime;
  self.perkweaponlaseroffforswitchstart = undefined;

  if(self.perkweaponlaseron == 0 && self playerads() <= 0.6) {
    self.perkweaponlaseron = 1;
    weapon::enableweaponlaser();
  }
}

function setweaponlaser_monitorads() {
  self endon(#"weapon_change");

  while(true) {
    if(!isDefined(self.perkweaponlaseroffforswitchstart) || self.perkweaponlaseroffforswitchstart == 0) {
      if(self playerads() > 0.6) {
        if(self.perkweaponlaseron == 1) {
          self.perkweaponlaseron = 0;
          weapon::disableweaponlaser();
        }
      } else if(self.perkweaponlaseron == 0) {
        self.perkweaponlaseron = 1;
        weapon::enableweaponlaser();
      }
    }

    waitframe();
  }
}

function setsteadyaimpro() {
  self setaimspreadmovementscale(0.5);
}

function unsetsteadyaimpro() {
  self notify(#"end_steadyaimpro");
  self setaimspreadmovementscale(1);
}

function perkusedeathtracker() {
  self endon(#"disconnect");
  self waittill(#"death");
  self._useperkenabled = undefined;
}

function setendgame() {
  if(isDefined(self.endgame)) {
    return;
  }

  self.maxhealth = getmatchrulesdata("commonOption", "maxHealth") * 4;
  self.health = self.maxhealth;
  self.endgame = 1;
  self.attackertable[0] = "";
  self visionsetnakedforplayer("end_game", 5);
  thread endgamedeath(7);
  gamelogic_mp::sethasdonecombat(self, 1);
}

function unsetendgame() {
  self notify(#"stopendgame");
  self.endgame = undefined;
  player::restorebasevisionset(1);

  if(!isDefined(self.endgametimer)) {
    return;
  }

  self.endgametimer hud_util::destroyelem();
  self.endgameicon hud_util::destroyelem();
}

function endgamedeath(duration) {
  self endon(#"death_or_disconnect");
  self endon(#"joined_team");
  level endon(#"game_ended");
  self endon(#"stopendgame");
  wait duration + 1;
  damage::_suicide();
}

function setsaboteur() {
  self.objectivescaler = 1.2;
}

function unsetsaboteur() {
  self.objectivescaler = 1;
}

function setcombatspeed() {
  self endon(#"death_or_disconnect");
  self endon(#"unsetcombatspeed");
  self.incombatspeed = 0;
  unsetcombatspeedscalar();

  for(;;) {
    self waittill(#"damage", dmg, attacker);

    if(!isDefined(attacker.team)) {
      continue;
    }

    if(level.teambased && attacker.team == self.team) {
      continue;
    }

    if(self.incombatspeed) {
      continue;
    }

    setcombatspeedscalar();
    self.incombatspeed = 1;
    thread endofspeedwatcher();
  }
}

function endofspeedwatcher() {
  self notify(#"endofspeedwatcher");
  self endon(#"endofspeedwatcher");
  self endon(#"death_or_disconnect");
  self waittill(#"healed");
  unsetcombatspeedscalar();
  self.incombatspeed = 0;
}

function setcombatspeedscalar() {
  if(self.weaponspeed <= 0.8) {
    self.combatspeedscalar = 1.4;
  } else if(self.weaponspeed <= 0.9) {
    self.combatspeedscalar = 1.3;
  } else {
    self.combatspeedscalar = 1.2;
  }

  if(!common::function_8ff835bf23198a0("combatSpeedScalar")) {
    common::function_ac4bf3256b2545e3("combatSpeedScalar", self.combatspeedscalar - 1);
  } else {
    common::function_a0f5c85d465c5f0a("combatSpeedScalar", self.combatspeedscalar - 1);
  }

  weapons::updatemovespeedscale();
}

function unsetcombatspeedscalar() {
  self.combatspeedscalar = 1;

  if(common::function_8ff835bf23198a0("combatSpeedScalar")) {
    common::function_d85a92c557ea5a52("combatSpeedScalar");
  }

  weapons::updatemovespeedscale();
}

function unsetcombatspeed() {
  unsetcombatspeedscalar();
  self notify(#"unsetcombatspeed");
}

function setblackbox() {}

function unsetblackbox() {}

function setsteelnerves() {
  perk::giveperk("specialty_bulletaccuracy");
  perk::giveperk("specialty_holdbreath");
}

function unsetsteelnerves() {
  perk::removeperk("specialty_bulletaccuracy");
  perk::removeperk("specialty_holdbreath");
}

function setdelaymine() {
  if(isbrgamemode()) {
    self.var_c5bc305e9193319f = 1;
    self.var_358a13b001e2d054 = 1;
    self.minedelayseconds = level.delayminetime;
  }
}

function unsetdelaymine() {
  if(isbrgamemode()) {
    self.var_c5bc305e9193319f = undefined;
    self.var_358a13b001e2d054 = undefined;
    self.minedelayseconds = undefined;
  }
}

function setlocaljammer() {
  if(emp_debuff::is_empd()) {
    self makescrambler();
  }
}

function unsetlocaljammer() {
  self clearscrambler();
}

function setthermal() {
  self thermalvisionon();
}

function unsetthermal() {
  self thermalvisionoff();
}

function setonemanarmy() {
  thread onemanarmyweaponchangetracker();
}

function unsetonemanarmy() {
  self notify(#"hash_ee46ffa74e26a8a9");
}

function onemanarmyweaponchangetracker() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self endon(#"hash_ee46ffa74e26a8a9");

  for(;;) {
    self waittill(#"weapon_change", objweapon);

    if(objweapon.basename != "onemanarmy_mp") {
      continue;
    }

    thread selectonemanarmyclass();
  }
}

function isonemanarmymenu(menu) {
  if(menu == game["menu_onemanarmy"]) {
    return true;
  }

  if(menu == game["menu_onemanarmy_defaults_splitscreen"]) {
    return true;
  }

  if(menu == game["menu_onemanarmy_custom_splitscreen"]) {
    return true;
  }

  return false;
}

function selectonemanarmyclass() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  val::set("one_man_army", "weapon_switch", 0);
  val::set("one_man_army", "offhand_weapons", 0);
  val::set("one_man_army", "usability", 0);
  thread closeomamenuondeath();
  self waittill(#"menuresponse", menu, classname);
  val::reset_all("one_man_army");

  if(classname == "back" || !isonemanarmymenu(menu) || utility::isusingremote()) {
    currentweapon = self getcurrentweapon();

    if(currentweapon.basename == "onemanarmy_mp") {
      val::set("one_man_army", "weapon_switch", 0);
      val::set("one_man_army", "offhand_weapons", 0);
      val::set("one_man_army", "usability", 0);
      inventory_utility::_switchtoweapon(inventory::getlastweapon());
      self waittill(#"weapon_change");
      val::reset_all("one_man_army");
    }

    return;
  }

  thread giveonemanarmyclass(classname);
}

function closeomamenuondeath() {
  self endon(#"menuresponse");
  self endon(#"disconnect");
  level endon(#"game_ended");
  self waittill(#"death");
  val::reset_all("one_man_army");
}

function giveonemanarmyclass(classname) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(isDefined(self.perks["specialty_omaquickchange"])) {
    changeduration = 3;
    player_utility::function_2a104cfb275afa1b(self, "foly_onemanarmy_bag3_plr", "foly_onemanarmy_bag3_npc");
  } else {
    changeduration = 6;
    player_utility::function_2a104cfb275afa1b(self, "foly_onemanarmy_bag6_plr", "foly_onemanarmy_bag6_npc");
  }

  thread omausebar(changeduration);
  val::set("one_man_army", "weapon_switch", 0);
  val::set("one_man_army", "offhand_weapons", 0);
  val::set("one_man_army", "usability", 0);
  wait changeduration;
  val::reset_all("one_man_army");
  class::giveloadout(self.pers["team"], classname);

  if(isDefined(self.carryflag)) {
    self attach(self.carryflag, "J_spine4", 1);
  }

  self notify(#"changed_kit");
  level notify(#"changed_kit");
  rank::tryresetrankxp();
}

function omausebar(duration) {
  self endon(#"disconnect");
  usebar = hud_util::createprimaryprogressbar();
  var_b593d9f41a046171 = hud_util::createprimaryprogressbartext();
  var_b593d9f41a046171 settext(&"mpui_changing_kit");
  usebar hud_util::updatebar(0, 1 / duration);
  waitedtime = 0;

  while(waitedtime < duration && isalive(self) && !level.gameended) {
    wait 0.05;
    waitedtime += 0.05;
  }

  usebar hud_util::destroyelem();
  var_b593d9f41a046171 hud_util::destroyelem();
}

function setafterburner() {
  self energy_setrestorerate(0, game_utility_mp::isanymlgmatch() ? 600 : 1000);
  self energy_setresttimems(0, game_utility_mp::isanymlgmatch() ? 750 : 750);
}

function unsetafterburner() {
  self energy_setrestorerate(0, 400);
  self energy_setresttimems(0, 900);
}

function setfreefall() {}

function unsetfreefall() {}

function settacticalinsertion() {
  equipment_mp::giveequipment("equip_tac_insert", "secondary");
}

function unsettacticalinsertion() {}

function setpainted(attacker, duration) {
  if(isPlayer(self)) {
    outlinetime = duration ?? 0.5;

    if(!isDefined(self.perks["specialty_engineer"]) && !isDefined(self.perks["specialty_noscopeoutline"])) {
      self.painted = 1;
      id = outline::outlineenableforplayer(self, attacker, "outline_nodepth_orange", "perk");
      thread watchpainted(id, outlinetime);
      thread watchpaintedagain(id);
    }
  }
}

function watchpainted(id, timeout) {
  self notify(#"painted_again");
  self endon(#"painted_again");
  self endon(#"disconnect");
  level endon(#"game_ended");
  utility::waittill_any_timeout(timeout, "death");
  self.painted = 0;
  outline::outlinedisable(id, self);
  self notify(#"painted_end");
}

function watchpaintedagain(id) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  utility::waittill_any("painted_again", "painted_end");
  outline::outlinedisable(id, self);
}

function ispainted() {
  return isDefined(self.painted) && self.painted;
}

function setassists() {}

function unsetassists() {}

function setrefillgrenades() {
  if(isDefined(self.primarygrenade)) {
    self givemaxammo(self.primarygrenade);
  }

  if(isDefined(self.secondarygrenade)) {
    self givemaxammo(self.secondarygrenade);
  }
}

function unsetrefillgrenades() {}

function setrefillammo() {
  if(isDefined(self.primaryweapon)) {
    self givemaxammo(self.primaryweapon);
  }

  if(isDefined(self.secondaryweapon)) {
    self givemaxammo(self.secondaryweapon);
  }
}

function unsetrefillammo() {}

function setcomexp() {}

function unsetcomexp() {}

function settagger() {
  thread settaggerinternal();
}

function settaggerinternal() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_c2110f5fbb29eeb4");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"hash_fb789c3d20bc1686");
    var_6846bc37669eecd1 = self getplayerssightingme();

    foreach(otherplayer in var_6846bc37669eecd1) {
      if(level.teambased && otherplayer.team == self.team) {
        continue;
      }

      if(isalive(otherplayer) && otherplayer.sessionstate == "playing") {
        if(!isDefined(otherplayer.perkoutlined)) {
          otherplayer.perkoutlined = 0;
        }

        if(!otherplayer.perkoutlined) {
          otherplayer.perkoutlined = 1;
        }

        otherplayer thread outlinewatcher(self);
      }
    }
  }
}

function outlinewatcher(victim) {
  self endon(#"death_or_disconnect");
  self endon(#"eyesoff");
  level endon(#"game_ended");

  for(;;) {
    notwatching = 1;
    var_6846bc37669eecd1 = victim getplayerssightingme();

    foreach(otherplayer in var_6846bc37669eecd1) {
      if(otherplayer == self) {
        notwatching = 0;
        break;
      }
    }

    if(notwatching) {
      self.perkoutlined = 0;
      self notify(#"eyesoff");
    }

    wait 0.5;
  }
}

function unsettagger() {
  self notify(#"hash_c2110f5fbb29eeb4");
}

function setpitcher() {
  thread setpitcherinternal();
}

function setpitcherinternal() {
  self endon(#"death_or_disconnect");
  self endon(#"unsetpitcher");
  level endon(#"game_ended");

  for(;;) {
    self setgrenadethrowscale(function_9be554c4f2e99425());
    self waittill(#"grenade_pullback", objweapon);
    grenadename = objweapon.basename;

    if(grenadename == "airdrop_marker_mp" || grenadename == "deployable_vest_marker_mp" || grenadename == "deployable_weapon_crate_marker_mp") {
      self setgrenadethrowscale(1);
    }

    self waittill(#"grenade_fire", grenade, objweapon);
  }
}

function private function_9be554c4f2e99425() {
  var_241048aa3b248ebc = 1.25;

  if(isDefined(self.var_432aeb35bfd9cf59.bundle.var_95cfcbf1b34f881c)) {
    var_241048aa3b248ebc = self.var_432aeb35bfd9cf59.bundle.var_95cfcbf1b34f881c;
  }

  return var_241048aa3b248ebc;
}

function unsetpitcher() {
  self setgrenadecookscale(1);
  self setgrenadethrowscale(1);
  self notify(#"unsetpitcher");
}

function setboom() {}

function setboominternal(attacker) {
  self endon(#"death_or_disconnect");
  self endon(#"unsetboom");
  level endon(#"game_ended");
  attacker endon(#"death_or_disconnect");
  waitframe();
  triggerportableradarping(self.origin, attacker, 800, 1500);
  attacker boomtrackplayers(self.origin, self);
}

function boomtrackplayers(targetpos, victim) {
  boomplayers = utility::playersinsphere(targetpos, 700);

  foreach(player in boomplayers) {
    if(victim == player) {
      continue;
    }

    if(player_utility::isenemy(player) && isalive(player) && !isDefined(player.perks["specialty_gpsjammer"])) {}
  }
}

function boomtrackplayerdeath(attacker, id) {
  self endon(#"disconnect");
  attacker endon(#"removearchetype");
  msg = utility::waittill_any_timeout(7, "death");

  if(msg == "timeout" && isDefined(self.markedbyboomperk[id])) {
    self.markedbyboomperk[id] = undefined;
    return;
  }

  self waittill(#"spawned_player");
  self.markedbyboomperk = undefined;
}

function unsetboom() {
  self notify(#"unsetboom");
}

function customjuiced(waittime) {
  self endon(#"death_or_disconnect");
  self endon(#"faux_spawn");
  self endon(#"unset_custom_juiced");
  level endon(#"game_ended");
  self.isjuiced = 1;
  self.movespeedscaler = 1.1;

  if(!common::function_8ff835bf23198a0("moveSpeedScaler")) {
    common::function_983eeeeb432f3d8("moveSpeedScaler", self.movespeedscaler - 1);
  }

  weapons::updatemovespeedscale();
  perk::giveperk("specialty_fastreload");
  perk::giveperk("specialty_quickdraw");
  perk::giveperk("specialty_stalker");
  perk::giveperk("specialty_fastoffhand");
  perk::giveperk("specialty_fastsprintrecovery");
  perk::giveperk("specialty_quickswap");
  thread unsetcustomjuicedondeath();
  thread unsetcustomjuicedonride();
  thread unsetcustomjuicedonmatchend();
  wait waittime;
  unsetcustomjuiced();
}

function unsetcustomjuiced(death) {
  if(!isDefined(death)) {
    self.movespeedscaler = 1;

    if(common::function_8ff835bf23198a0("moveSpeedScaler")) {
      common::function_d85a92c557ea5a52("moveSpeedScaler");
    }

    if(isDefined(self.perks["specialty_lightweight"])) {
      self.movespeedscaler = perk::lightweightscalar();
      common::function_a0f5c85d465c5f0a("moveSpeedScaler", self.movespeedscaler - 1);
    }

    assert(isDefined(self.movespeedscaler));
    weapons::updatemovespeedscale();
  }

  perk::removeperk("specialty_fastreload");
  perk::removeperk("specialty_quickdraw");
  perk::removeperk("specialty_stalker");
  perk::removeperk("specialty_fastoffhand");
  perk::removeperk("specialty_fastsprintrecovery");
  perk::removeperk("specialty_quickswap");
  self.isjuiced = undefined;
  self notify(#"unset_custom_juiced");
}

function unsetcustomjuicedonride() {
  self endon(#"disconnect");
  self endon(#"unset_custom_juiced");

  while(true) {
    waitframe();

    if(utility::isusingremote()) {
      thread unsetcustomjuiced();
      break;
    }
  }
}

function unsetcustomjuicedondeath() {
  self endon(#"disconnect");
  self endon(#"unset_custom_juiced");
  utility::waittill_any("death", "faux_spawn");
  thread unsetcustomjuiced(1);
}

function unsetcustomjuicedonmatchend() {
  self endon(#"disconnect");
  self endon(#"unset_custom_juiced");
  level utility::waittill_any("round_end_finished", "game_ended");
  thread unsetcustomjuiced();
}

function settriggerhappy() {}

function settriggerhappyinternal() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_db906a264fa67bac");
  level endon(#"game_ended");
  objweapon = self.lastdroppableweaponobj;
  var_74b5405c276f4686 = self getweaponammostock(objweapon);
  var_5e3353a9c76cf2de = self getweaponammoclip(objweapon);
  self givestartammo(objweapon);
  var_359d1da29e4d6ac6 = self getweaponammoclip(objweapon);
  clipdifference = var_359d1da29e4d6ac6 - var_5e3353a9c76cf2de;
  var_f9ca647e0944b7fb = var_74b5405c276f4686 - clipdifference;

  if(clipdifference > var_74b5405c276f4686) {
    self setweaponammoclip(objweapon, var_5e3353a9c76cf2de + var_74b5405c276f4686);
    var_f9ca647e0944b7fb = 0;
  }

  self setweaponammostock(objweapon, var_f9ca647e0944b7fb);
  self playlocalsound("ammo_crate_use");
  self setclientomnvar("ui_trigger_happy", 1);
  wait 0.2;
  self setclientomnvar("ui_trigger_happy", 0);
}

function unsettriggerhappy() {
  self setclientomnvar("ui_trigger_happy", 0);
  self notify(#"hash_db906a264fa67bac");
}

function setincog() {}

function unsetincog() {}

function setblindeye() {}

function unsetblindeye() {}

function setquickswap() {}

function unsetquickswap() {}

function function_b171574387e7502e() {
  var_7634e6877c7e7f5f = self function_ca1904a5dd87fd53();

  if(var_7634e6877c7e7f5f) {
    weapons::function_937faff615744271(var_7634e6877c7e7f5f);
  }
}

function function_27bc83ee3dea9e27() {}

function setbattleslide() {}

function unsetbattleslide() {}

function setoverkill() {}

function unsetoverkill() {}

function setactivereload() {}

function unsetactivereload() {}

function setlifepack() {
  if(!isDefined(level._effect["life_pack_pickup"])) {
    level._effect["life_pack_pickup"] = undefined;
  }

  thread watchlifepackkills();
}

function watchlifepackkills() {
  self endon(#"death_or_disconnect");
  self notify(#"unset_lifepack");
  self endon(#"unset_lifepack");

  while(true) {
    self waittill(#"got_a_kill", victim, weapon, meansofdeath);
    spawnloc = self.origin;
    triggerradius = 20;
    triggerheight = 20;
    lifepack = spawn("script_model", self.origin + (0, 0, 10));
    lifepack setModel("weapon_life_pack");
    lifepack.owner = self;
    lifepack.team = self.team;
    lifepack hidefromplayer(self);
    var_90e48362f64c192b = spawn("trigger_radius", self.origin, 0, triggerradius, triggerheight);
    var_90e48362f64c192b thread watchlifepackuse(lifepack);
    var_90e48362f64c192b thread watchlifepackdeath(lifepack);
    lifepack thread hoverlifepack();
    lifepack rotateYaw(1000, 30, 0.2, 0.2);
    lifepack thread watchlifepacklifetime(10, var_90e48362f64c192b);
    lifepack thread watchlifepackowner();

    foreach(player in level.players) {
      lifepack setlifepackvisualforplayer(player);
    }
  }
}

function activatelifepackboost(owner, duration, disableondeath) {
  self.lifeboostactive = 1;

  if(duration > 0) {
    thread watchlifepackboostlifetime(duration);
  }

  if(disableondeath) {
    thread watchlifepackuserdeath();
  }

  perk::giveperk("specialty_regenfaster");
  self setclientomnvar("ui_life_link", 1);
  self notify(#"enabled_life_pack_boost");
  self.lifepackowner = owner;
  gamescore::trackbuffassist(owner, self, "medic_lifepack");
}

function watchlifepackboostlifetime(duration) {
  self endon(#"death_or_disconnect");
  wait duration;

  if(isDefined(self.lifeboostactive)) {
    disablelifepackboost();
  }
}

function disablelifepackboost() {
  if(isDefined(self) && isDefined(self.lifeboostactive)) {
    self.lifeboostactive = undefined;
    self setclientomnvar("ui_life_link", 0);
    self notify(#"disabled_life_pack_boost");
    perk::removeperk("specialty_regenfaster");
    gamescore::untrackbuffassist(self.lifepackowner, self, "medic_lifepack");
    self.lifepackowner = undefined;
  }
}

function setlifepackvisualforplayer(player) {
  if(level.teambased && player.team == self.team && player != self.owner) {
    setlifepackoutlinestate(player);
    self showtoplayer(player);
    thread watchlifepackoutlinestate(player);
    return;
  }

  self hidefromplayer(player);
}

function setlifepackoutlinestate(player) {
  if(isDefined(player.lifeboostactive)) {
    if(isDefined(player.lifepackoutlines) && player.lifepackoutlines.size > 0) {
      foreach(outline in player.lifepackoutlines) {
        if(self == outline.pack) {
          outline::outlinedisable(outline.id, outline.pack);
          player.lifepackoutlines = arrayremove(player.lifepackoutlines, outline);
          outline = undefined;
        }
      }
    }

    return;
  }

  if(!isDefined(player.lifepackoutlines)) {
    player.lifepackoutlines = [];
  }

  var_b2ef8847dfe1bf5 = spawnStruct();
  var_b2ef8847dfe1bf5.id = outline::outlineenableforplayer(self, player, "outline_depth_cyan", "equipment");
  var_b2ef8847dfe1bf5.pack = self;

  if(!isDefined(player.lifepackoutlines)) {
    player.lifepackoutlines = [];
  }

  player.lifepackoutlines[player.lifepackoutlines.size] = var_b2ef8847dfe1bf5;
}

function watchlifepackoutlinestate(player) {
  self endon(#"death");

  while(true) {
    player utility::waittill_any("enabled_life_pack_boost", "disabled_life_pack_boost");
    setlifepackoutlinestate(player);
  }
}

function hoverlifepack() {
  self endon(#"death");
  self endon(#"hash_c572d1fbe7da584a");
  originalposition = self.origin;

  while(true) {
    self moveTo(originalposition + (0, 0, 15), 1, 0.2, 0.2);
    wait 1;
    self moveTo(originalposition, 1, 0.2, 0.2);
    wait 1;
  }
}

function watchlifepackuse(lifepack) {
  self endon(#"death");

  while(true) {
    self waittill(#"trigger", player);

    if(!isPlayer(player)) {
      continue;
    }

    if(player.team != lifepack.team) {
      continue;
    }

    if(isDefined(player.lifeboostactive)) {
      continue;
    }

    if(player == lifepack.owner) {
      continue;
    }

    player activatelifepackboost(lifepack.owner, 5, 1);
    player playlocalsound("scavenger_pack_pickup");
    pickupfxent = spawnfx(utility::getfx("life_pack_pickup"), self.origin);
    triggerfx(pickupfxent);
    pickupfxent thread script::delayentdelete(2);

    foreach(otherplayer in level.players) {
      if(otherplayer.team == player.team) {
        continue;
      }

      pickupfxent hidefromplayer(otherplayer);
    }

    lifepack delete();
  }
}

function watchlifepackdeath(lifepack) {
  self endon(#"death");
  lifepack waittill(#"death");

  if(isDefined(self)) {
    self delete();
  }
}

function watchlifepacklifetime(lifetime, var_90e48362f64c192b) {
  self endon(#"death");
  wait lifetime;
  var_90e48362f64c192b delete();
  self delete();
}

function watchlifepackowner() {
  self endon(#"death");
  self.owner waittill(#"disconnect");

  if(isDefined(self)) {
    self delete();
  }
}

function watchlifepackuserdeath() {
  self endon(#"disconnect");
  self waittill(#"death");
  disablelifepackboost();
}

function unsetlifepack() {
  disablelifepackboost();
  self notify(#"unset_lifepack");
}

function settoughenup() {
  if(!isDefined(level._effect["toughen_up_screen"])) {
    level._effect["toughen_up_screen"] = loadfx("vfx/iw7/_requests/mp/vfx_toughen_up_scrn");
  }

  setdvarifuninitialized(@ "hash_ca00b7e167d0d57", 1);

  thread watchtoughenup();
}

function watchtoughenup() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_db774f1dceb32e73");
  level endon(#"game_ended");
  var_f3ac3a886ceda166 = 15;
  effectlifetime = 5;
  effecttype = 2;
  var_f1c8360f6ddf5f8 = [];

  if(!isDefined(var_f1c8360f6ddf5f8)) {
    var_f1c8360f6ddf5f8 = [];
  }

  var_f1c8360f6ddf5f8[var_f1c8360f6ddf5f8.size] = (35, 0, 10);

  if(!isDefined(var_f1c8360f6ddf5f8)) {
    var_f1c8360f6ddf5f8 = [];
  }

  var_f1c8360f6ddf5f8[var_f1c8360f6ddf5f8.size] = (0, 35, 10);

  if(!isDefined(var_f1c8360f6ddf5f8)) {
    var_f1c8360f6ddf5f8 = [];
  }

  var_f1c8360f6ddf5f8[var_f1c8360f6ddf5f8.size] = (-35, 0, 10);

  if(!isDefined(var_f1c8360f6ddf5f8)) {
    var_f1c8360f6ddf5f8 = [];
  }

  var_f1c8360f6ddf5f8[var_f1c8360f6ddf5f8.size] = (0, -35, 10);
  self waittill(#"spawned_player");

  while(true) {
    self waittill(#"got_a_kill", victim, weapon, meansofdeath);

    if(!isDefined(self.toughenedup)) {
      self.toughenedup = 1;
      screenfx = spawnfxforclient(utility::getfx("toughen_up_screen"), self getEye(), self);
      triggerfx(screenfx);
      thread attachtoughenuparmor("j_forehead", level.bulletstormshield["section"].friendlymodel);
      thread attachtoughenuparmor("tag_reflector_arm_le", level.bulletstormshield["section"].friendlymodel);
      thread attachtoughenuparmor("tag_reflector_arm_ri", level.bulletstormshield["section"].friendlymodel);
      thread attachtoughenuparmor("j_spineupper", level.bulletstormshield["section"].friendlymodel);
      thread attachtoughenuparmor("tag_shield_back", level.bulletstormshield["section"].friendlymodel);
      thread attachtoughenuparmor("j_hip_le", level.bulletstormshield["section"].friendlymodel);
      thread attachtoughenuparmor("j_hip_ri", level.bulletstormshield["section"].friendlymodel);

      if(effecttype == 1) {
        damage::sethealthshield(var_f3ac3a886ceda166);
        thread watchtoughenuplifetime(effectlifetime);
      } else {
        lightarmor::setlightarmorvalue(self, 100);
        thread watchtoughenuplightarmorend();
      }

      screenfx thread watchtoughenupplayerend(self);
      continue;
    }

    if(effecttype == 1) {
      self notify(#"toughen_up_reset");
      thread watchtoughenuplifetime(effectlifetime);
    }
  }
}

function attachtoughenuparmor(tag, model, originoverride, angleoverride, teamversion) {
  shieldorigin = self gettagorigin(tag);
  shieldmodel = spawn("script_model", shieldorigin);
  shieldmodel setModel(model);
  originoffset = (0, 0, 0);
  anglesoffset = (0, 0, 0);

  if(isDefined(originoverride)) {
    originoffset = originoverride;
  }

  if(isDefined(angleoverride)) {
    anglesoffset = angleoverride;
  }

  shieldmodel.angles = self.angles;
  shieldmodel linkTo(self, tag, originoffset, anglesoffset);
  shieldmodel thread watchtoughenupplayerend(self);
  shieldmodel thread watchtoughenupgameend();
  return shieldmodel;
}

function settoughenupmodel(var_3e5a1909757c2fd8, shieldoffset, shieldnumber, teamversion) {
  shieldmodel = spawn("script_model", self.origin + (0, 0, 50));
  shieldmodel.team = self.owner.team;

  if(teamversion == "friendly") {
    shieldmodel setModel(level.bulletstormshield["section"].friendlymodel);
  } else {
    shieldmodel setModel(level.bulletstormshield["section"].enemymodel);
  }

  shieldmodel linkTo(self, "tag_origin", shieldoffset, (0, 90 * (shieldnumber + 1), 0));
  shieldmodel hide();
  shieldmodel thread watchtoughenupplayerend(self.owner);
  shieldmodel thread watchtoughenupgameend();
  shieldmodel thread settoughenupvisiblestate(teamversion, self.owner);
}

function watchtoughenuplightarmorend() {
  self endon(#"disconnect");
  self waittill(#"remove_light_armor");
}

function watchtoughenupplayerend(owner) {
  self endon(#"death");
  owner utility::waittill_any("death_or_disconnect", "toughen_up_end");
  owner.toughenedup = undefined;

  if(owner lightarmor::haslightarmor(owner)) {
    owner unsetlightarmor();
  }

  if(isDefined(self)) {
    self delete();
  }
}

function watchtoughenupgameend() {
  self endon(#"death");
  level waittill(#"game_ended");

  if(isDefined(self)) {
    self delete();
  }
}

function watchtoughenuplifetime(lifetime) {
  self endon(#"death");
  self endon(#"toughen_up_reset");

  while(lifetime > 0) {
    lifetime -= 1;
    wait 1;
  }

  self notify(#"toughen_up_end");
}

function settoughenupvisiblestate(teamversion, owner) {
  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(player == owner) {
      continue;
    }

    if(canshowtoughenupshield(player, teamversion)) {
      self showtoplayer(player);
    }

    thread watchtoughenupplayerbegin(player, teamversion);
  }
}

function watchtoughenupplayerbegin(player, teamversion) {
  player endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    player waittill(#"spawned_player");
    self hidefromplayer(player);

    if(canshowtoughenupshield(player, teamversion)) {
      self showtoplayer(player);
    }
  }
}

function canshowtoughenupshield(player, teamversion) {
  var_f186829ad13b5b58 = 0;

  if(teamversion == "friendly" && player.team == self.team || teamversion == "enemy" && player.team != self.team) {
    var_f186829ad13b5b58 = 1;
  }

  return var_f186829ad13b5b58;
}

function unsettoughenup() {
  damage::clearhealthshield();
  unsetlightarmor();
  self notify(#"hash_db774f1dceb32e73");
}

function setscoutping() {
  thread updatescoutping();
}

function updatescoutping() {
  self endon(#"death_or_disconnect");
  self endon(#"unsetscoutping");
  baseradius = 50;
  var_70bdd712e075bdd8 = 1200;

  while(true) {
    pingradius = baseradius;
    var_9bcd355248029c73 = var_70bdd712e075bdd8;

    if(isDefined(self.scoutpingradius)) {
      pingradius = self.scoutpingradius;
    }

    if(isDefined(self.scoutsweeptime)) {
      var_9bcd355248029c73 = self.scoutsweeptime;
    }

    pingradius = int(pingradius);
    var_9bcd355248029c73 = int(var_9bcd355248029c73);

    if(pingradius != baseradius) {
      triggerportableradarpingteam(self.origin, self.team, pingradius, var_9bcd355248029c73);
    }

    wait var_70bdd712e075bdd8 / 1200;
  }
}

function updatescoutpingvalues(momentumstage) {
  modvalue = 0;
  pingradius = 150;
  sweeptime = 3000;

  if(isDefined(self.scoutpingmod)) {
    modvalue = self.scoutpingmod;
  }

  if(isDefined(self.scoutpingpreviousstage)) {
    if(momentumstage > self.scoutpingpreviousstage) {
      change = momentumstage - self.scoutpingpreviousstage;
      modvalue += change / 10;
    } else if(momentumstage < self.scoutpingpreviousstage) {
      change = self.scoutpingpreviousstage - momentumstage;
      modvalue -= change / 10;
    }
  }

  if(isDefined(self.scoutpingmod)) {
    if(modvalue > self.scoutpingmod || modvalue < self.scoutpingmod) {
      pingradius += pingradius * modvalue * 1.5;
      sweeptime -= sweeptime * modvalue / 1.5;
      self.scoutpingradius = pingradius;
      self.scoutsweeptime = sweeptime;
    }
  }

  if(momentumstage == 0) {
    self.scoutpingradius = undefined;
    self.scoutsweeptime = undefined;
  }

  self.scoutpingmod = modvalue;
  self.scoutpingpreviousstage = momentumstage;
}

function unsetscoutping() {
  self.scoutpingradius = undefined;
  self.scoutsweeptime = undefined;
  self.scoutpingmod = undefined;
  self.scoutpingpreviousstage = undefined;
  self notify(#"unsetscoutping");
}

function setphasespeed() {
  thread watchphasespeedshift();
  thread watchphasespeedendshift();
}

function watchphasespeedshift() {
  self endon(#"death_or_disconnect");

  while(true) {
    self waittill(#"phase_shift_start");
    self.phasespeedmod = 0.2;
    weapons::updatemovespeedscale();
  }
}

function watchphasespeedendshift() {
  self endon(#"death_or_disconnect");

  while(true) {
    self waittill(#"phase_shift_completed");
    self.phasespeedmod = undefined;
    weapons::updatemovespeedscale();
  }
}

function unsetphasespeed() {
  self.phasespeedmod = undefined;
}

function setdodge() {
  self allowdodge(1);
}

function unsetdodge() {
  self allowdodge(0);
}

function setextradodge() {
  self energy_setmax(1, 100);
  self energy_setenergy(1, 100);
}

function unsetextradodge() {
  self energy_setmax(1, 50);
  self energy_setenergy(1, 50);
}

function setenhancedsixthsense() {}

function unsetenhancedsixthsense() {}

function setcamoelite() {
  self endon(#"death_or_disconnect");
  self endon(#"removearchetype");

  while(true) {
    traces = 0;
    players = level.players;
    var_4be834fa60de1f85 = 0;

    foreach(otherplayer in players) {
      if(!isDefined(otherplayer) || !otherplayer player::isreallyalive()) {
        continue;
      }

      if(otherplayer.team == self.team) {
        continue;
      }

      if(isDefined(otherplayer.perks["specialty_empimmune"])) {
        continue;
      }

      fromotherplayer = self.origin - otherplayer.origin;
      otherplayeraim = anglesToForward(otherplayer getplayerangles());
      dot = vectordot(fromotherplayer, otherplayeraim);

      if(dot <= 0) {
        continue;
      }

      var_18964b465bd0e9eb = vectorNormalize(fromotherplayer);
      var_460bd69c9ed20eac = vectorNormalize(otherplayeraim);
      dot = vectordot(var_18964b465bd0e9eb, var_460bd69c9ed20eac);

      if(dot < 12) {
        continue;
      }

      traces++;
      tracestart = otherplayer getEye();
      traceend = self getEye();

      if(trace::ray_trace_passed(tracestart, traceend, self, trace::create_default_contents(1))) {
        var_4be834fa60de1f85 = 1;
        break;
      }

      if(traces >= 10) {
        waitframe();
        traces = 0;
      }
    }

    updatecamoeliteoverlay(var_4be834fa60de1f85);
    waitframe();
  }
}

function updatecamoeliteoverlay(visible) {}

function unsetcamoelite() {}

function setcarepackage() {
  thread killstreaks::givekillstreak("airdrop_assault", 0, 0);
}

function unsetcarepackage() {}

function setuav() {
  thread killstreaks::givekillstreak("uav", 0, 0);
}

function unsetuav() {}

function setjuiced(waittime) {
  self endon(#"death_or_disconnect");
  self endon(#"faux_spawn");
  self endon(#"hash_bd67a5c1656984e3");
  level endon(#"game_ended");
  self.isjuiced = 1;
  self.movespeedscaler = 1.25;
  common::function_a0f5c85d465c5f0a("moveSpeedScaler", self.movespeedscaler - 1);
  weapons::updatemovespeedscale();
  perk::giveperk("specialty_fastreload");
  perk::giveperk("specialty_quickdraw");
  perk::giveperk("specialty_stalker");
  perk::giveperk("specialty_fastoffhand");
  perk::giveperk("specialty_fastsprintrecovery");
  perk::giveperk("specialty_quickswap");
  thread unsetjuicedondeath();
  thread unsetjuicedonride();
  thread unsetjuicedonmatchend();

  if(!isDefined(waittime)) {
    waittime = 10;
  }

  wait waittime;
  unsetjuiced();
}

function unsetjuiced(death) {
  if(!isDefined(death)) {
    assert(isalive(self));
    self.movespeedscaler = 1;

    if(common::function_8ff835bf23198a0("moveSpeedScaler")) {
      common::function_d85a92c557ea5a52("moveSpeedScaler");
    }

    if(isDefined(self.perks["specialty_lightweight"])) {
      self.movespeedscaler = perk::lightweightscalar();
      common::function_78021bb179add5f3("moveSpeedScaler", self.movespeedscaler - 1);
    }

    assert(isDefined(self.movespeedscaler));
    weapons::updatemovespeedscale();
  }

  perk::removeperk("specialty_fastreload");
  perk::removeperk("specialty_quickdraw");
  perk::removeperk("specialty_stalker");
  perk::removeperk("specialty_fastoffhand");
  perk::removeperk("specialty_fastsprintrecovery");
  perk::removeperk("specialty_quickswap");
  self.isjuiced = undefined;
  self notify(#"hash_bd67a5c1656984e3");
}

function unsetjuicedonride() {
  self endon(#"disconnect");
  self endon(#"hash_bd67a5c1656984e3");

  while(true) {
    waitframe();

    if(utility::isusingremote()) {
      thread unsetjuiced();
      break;
    }
  }
}

function unsetjuicedondeath() {
  self endon(#"disconnect");
  self endon(#"hash_bd67a5c1656984e3");
  utility::waittill_any("death", "faux_spawn");
  thread unsetjuiced(1);
}

function unsetjuicedonmatchend() {
  self endon(#"disconnect");
  self endon(#"hash_bd67a5c1656984e3");
  level utility::waittill_any("round_end_finished", "game_ended");
  thread unsetjuiced();
}

function hasjuiced() {
  return isDefined(self.isjuiced);
}

function setcombathigh() {
  self endon(#"death_or_disconnect");
  self endon(#"unset_combathigh");
  level endon(#"end_game");
  self.damageblockedtotal = 0;

  if(level.splitscreen) {
    yoffset = 56;
    iconsize = 21;
  } else {
    yoffset = 112;
    iconsize = 32;
  }

  if(isDefined(self.juicedtimer)) {
    self.juicedtimer destroy();
  }

  if(isDefined(self.juicedicon)) {
    self.juicedicon destroy();
  }

  self.combathighoverlay = newclienthudelem(self);
  self.combathighoverlay.x = 0;
  self.combathighoverlay.y = 0;
  self.combathighoverlay.alignx = "left";
  self.combathighoverlay.aligny = "top";
  self.combathighoverlay.horzalign = "fullscreen";
  self.combathighoverlay.vertalign = "fullscreen";
  self.combathighoverlay setshader("combathigh_overlay", 640, 480);
  self.combathighoverlay.sort = -10;
  self.combathighoverlay.archived = 1;
  self.combathightimer = hud_util::createtimer("hudsmall", 1);
  self.combathightimer hud_util::setpoint("CENTER", "CENTER", 0, yoffset);
  self.combathightimer settimer(10);
  self.combathightimer.color = (0.8, 0.8, 0);
  self.combathightimer.archived = 0;
  self.combathightimer.foreground = 1;
  self.combathighicon = hud_util::createicon("specialty_painkiller", iconsize, iconsize);
  self.combathighicon.alpha = 0;
  self.combathighicon hud_util::setparent(self.combathightimer);
  self.combathighicon hud_util::setpoint("BOTTOM", "TOP");
  self.combathighicon.archived = 1;
  self.combathighicon.sort = 1;
  self.combathighicon.foreground = 1;
  self.combathighoverlay.alpha = 0;
  self.combathighoverlay fadeovertime(1);
  self.combathighicon fadeovertime(1);
  self.combathighoverlay.alpha = 1;
  self.combathighicon.alpha = 0.85;
  thread unsetcombathighondeath();
  thread unsetcombathighonride();
  wait 8;
  self.combathighicon fadeovertime(2);
  self.combathighicon.alpha = 0;
  self.combathighoverlay fadeovertime(2);
  self.combathighoverlay.alpha = 0;
  self.combathightimer fadeovertime(2);
  self.combathightimer.alpha = 0;
  wait 2;
  self.damageblockedtotal = undefined;
  perk::removeperk("specialty_combathigh");
}

function unsetcombathighondeath() {
  self endon(#"disconnect");
  self endon(#"unset_combathigh");
  self waittill(#"death");
  thread perk::removeperk("specialty_combathigh");
}

function unsetcombathighonride() {
  self endon(#"disconnect");
  self endon(#"unset_combathigh");

  for(;;) {
    waitframe();

    if(utility::isusingremote()) {
      thread perk::removeperk("specialty_combathigh");
      break;
    }
  }
}

function unsetcombathigh() {
  self notify(#"unset_combathigh");
  self.combathighoverlay destroy();
  self.combathighicon destroy();
  self.combathightimer destroy();
}

function setlightarmor() {
  lightarmor::setlightarmorvalue(self, 150);
}

function unsetlightarmor() {
  lightarmor::lightarmor_unset(self);
}

function setrevenge() {
  self notify(#"hash_ed558120ad736075");
  waitframe();

  if(!isDefined(self.lastkilledby)) {
    return;
  }

  if(level.teambased && self.team == self.lastkilledby.team) {
    return;
  }

  revengeparams = spawnStruct();
  revengeparams.showto = self;
  revengeparams.icon = "compassping_revenge";
  revengeparams.offset = (0, 0, 64);
  revengeparams.width = 10;
  revengeparams.height = 10;
  revengeparams.archived = 0;
  revengeparams.delay = 1.5;
  revengeparams.constantsize = 0;
  revengeparams.pintoscreenedge = 1;
  revengeparams.fadeoutpinnedicon = 0;
  revengeparams.is3d = 0;
  self.revengeparams = revengeparams;
  self.lastkilledby thread entityheadicons::setheadicon_singleimage(revengeparams.showto, revengeparams.icon, revengeparams.offset, undefined, undefined, undefined, revengeparams.delay);
  thread watchrevengedeath();
  thread watchrevengekill();
  thread watchrevengedisconnected();
  thread watchrevengevictimdisconnected();
  thread watchstoprevenge();
}

function watchrevengedeath() {
  self endon(#"hash_ed558120ad736075");
  self endon(#"disconnect");
  lastkilledby = self.lastkilledby;

  while(true) {
    lastkilledby waittill(#"spawned_player");
    lastkilledby thread entityheadicons::setheadicon_singleimage(self.revengeparams.showto, self.revengeparams.icon, self.revengeparams.offset, undefined, undefined, undefined, self.revengeparams.delay);
  }
}

function watchrevengekill() {
  self endon(#"hash_ed558120ad736075");
  self waittill(#"killed_enemy");
  self notify(#"hash_ed558120ad736075");
}

function watchrevengedisconnected() {
  self endon(#"hash_ed558120ad736075");
  self.lastkilledby waittill(#"disconnect");
  self notify(#"hash_ed558120ad736075");
}

function watchstoprevenge() {
  lastkilledby = self.lastkilledby;
  self waittill(#"hash_ed558120ad736075");

  if(!isDefined(lastkilledby)) {
    return;
  }

  foreach(headicon in lastkilledby.entityheadicons) {
    if(!isDefined(headicon)) {
      continue;
    }

    headicon destroy();
  }
}

function watchrevengevictimdisconnected() {
  objid = self.objidfriendly;
  lastkilledby = self.lastkilledby;
  lastkilledby endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"hash_ed558120ad736075");
  self waittill(#"disconnect");

  if(!isDefined(lastkilledby)) {
    return;
  }

  foreach(headicon in lastkilledby.entityheadicons) {
    if(!isDefined(headicon)) {
      continue;
    }

    headicon destroy();
  }
}

function unsetrevenge() {
  self notify(#"hash_ed558120ad736075");
}

function setphaseslide() {
  self.canphaseslide = 1;
}

function unsetphaseslide() {
  self.canphaseslide = 0;
}

function setteleslide() {
  self.canteleslide = 1;
}

function unsetteleslide() {
  self.canteleslide = 0;
}

function setphaseslashrephase() {
  self.hasrephase = 1;
}

function unsetphaseslashrephase() {
  self.hasrephase = 0;
}

function setphasefall() {}

function unsetphasefall() {}

function setextenddodge() {}

function unsetextenddodge() {}

function setauraquickswap() {
  archassault::auraquickswap_run();
}

function unsetauraquickswap() {}

function setauraspeed() {}

function unsetauraspeed() {}

function setmarktargets() {
  perk_mark_targets::marktarget_init();
}

function unsetmarktargets() {}

function setbatterypack() {}

function unsetbatterypack() {}

function setcamoclone() {}

function unsetcamoclone() {}

function setblockhealthregen() {
  self.healthregendisabled = 1;
  playerhealth::forcehealthregen(self, 0);
}

function unsetblockhealthregen() {
  self.healthregendisabled = undefined;
  playerhealth::forcehealthregen(self, 1, undefined, {
    #var_97c708515ebd0b28: 1
  });
}

function setscorestreakpack() {}

function unsetscorestreakpack() {}

function setsuperpack() {}

function unsetsuperpack() {}

function setspawncloak() {}

function unsetspawncloak() {}

function setdodgedefense() {
  damage_utility::adddamagemodifier("dodgeDefense", 0.5, 0, &dodgedefenseignorefunc);
}

function unsetdodgedefense() {
  damage_utility::removedamagemodifier("dodgeDefense", 0);
}

function dodgedefenseignorefunc(inflictor, attacker, victim, damage, meansofdeath, objweapon, hitloc) {
  if(!(isDefined(victim.dodging) && victim.dodging && isDefined(victim.perks["specialty_dodge_defense"]))) {
    return true;
  }

  return false;
}

function setdodgewave() {}

function unsetdodgewave() {}

function setgroundpound() {}

function unsetgroundpound() {}

function setmeleekill() {
  self giveweapon("iw7_fistsperk_mp");
  self assignweaponmeleeslot("iw7_fistsperk_mp");

  if(self hasweapon(level.defaultfist)) {
    currweap = self getcurrentweapon();
    inventory_utility::_takeweapon(level.defaultfist);
    self giveweapon("iw7_fistslethal_mp");

    if(currweap.basename == level.defaultfist) {
      inventory_utility::_switchtoweapon("iw7_fistslethal_mp");

      if(isDefined(self.spawnweaponobj) && self.gettingloadout && self.spawnweaponobj.basename == level.defaultfist) {
        self.spawnweaponobj = makeweapon("iw7_fistslethal_mp");
        self setspawnweapon(self.spawnweaponobj);
      }
    }
  }
}

function unsetmeleekill() {
  inventory_utility::_takeweapon("iw7_fistsperk_mp");

  if(self hasweapon("iw7_fistslethal_mp")) {
    currweap = self.currentweapon;
    inventory_utility::_takeweapon("iw7_fistslethal_mp");
    self giveweapon(level.defaultfist);

    if(currweap.basename == "iw7_fistslethal_mp") {
      inventory_utility::_switchtoweapon(level.defaultfist);
    }
  }
}

function setpowercell() {}

function unsetpowercell() {}

function setoverclock() {}

function unsetoverclock() {}

function setovercharge() {
  self setclientomnvar("ui_overcharge", 1);
}

function unsetovercharge() {
  self setclientomnvar("ui_overcharge", 0);
}

function setpersonaltrophy() {}

function unsetpersonaltrophy() {}

function setdisruptorpunch() {}

function unsetdisruptorpunch() {}

function setequipmentping() {
  if(!game_utility_mp::lpcfeaturegated()) {
    level.equipmentpingactive = 1;
  }
}

function unsetequipmentping() {}

function setmanatarms() {}

function unsetmanatarms() {}

function setnoscopeoutline() {
  if(!isDefined(level.noscopeoutlinesetnotifs)) {
    level.noscopeoutlinesetnotifs = [];
    level.noscopeoutlineunsetnotifs = [];
    level thread processnoscopeoutlinesetnotifs();
    level thread processnoscopeoutlineunsetnotifs();
  }

  level.noscopeoutlinesetnotifs[level.noscopeoutlinesetnotifs.size] = self;
}

function unsetnoscopeoutline() {
  level.noscopeoutlineunsetnotifs[level.noscopeoutlineunsetnotifs.size] = self;
}

function processnoscopeoutlinesetnotifs() {
  level endon(#"game_ended");

  while(true) {
    if(level.noscopeoutlinesetnotifs.size > 0) {
      i = 0;

      while(isDefined(level.noscopeoutlinesetnotifs[i])) {
        level notify(#"hash_cbcf60ecdeec27a9", level.noscopeoutlinesetnotifs[i]);
        level.noscopeoutlinesetnotifs[i] notify(#"hash_cbcf60ecdeec27a9");
        i++;
        waitframe();
      }

      level.noscopeoutlinesetnotifs = [];
      continue;
    }

    waitframe();
  }
}

function processnoscopeoutlineunsetnotifs() {
  level endon(#"game_ended");

  while(true) {
    if(level.noscopeoutlineunsetnotifs.size > 0) {
      i = 0;

      while(isDefined(level.noscopeoutlineunsetnotifs[i])) {
        level notify(#"hash_a717a6f2ce656476", level.noscopeoutlineunsetnotifs[i]);
        level.noscopeoutlineunsetnotifs[i] notify(#"hash_a717a6f2ce656476");
        i++;
        waitframe();
      }

      level.noscopeoutlineunsetnotifs = [];
      continue;
    }

    waitframe();
  }
}

function setcloak() {}

function unsetcloak() {}

function setwalllock() {}

function unsetwalllock() {}

function setrush() {}

function unsetrush() {
  self notify(#"hash_c82fc6b0f3357c29");
  self.speedonkillmod = undefined;
}

function sethover() {
  thread runhover();
}

function unsethover() {}

function setmomentum() {
  self.momentumspeedincrease = 0.05;
  common::function_ac4bf3256b2545e3("momentumSpeedIncrease", 0.05);
  common::function_11a0a06c67c80f4d("momentumSpeedIncrease", 2);
  weapons::updatemovespeedscale();
}

function unsetmomentum() {
  self.momentumspeedincrease = undefined;
  common::function_d85a92c557ea5a52("momentumSpeedIncrease");
  weapons::updatemovespeedscale();
}

function setscavengereqp() {}

function unsetscavengereqp() {}

function setspawnview() {}

function unsetspawnview() {
  foreach(player in level.players) {
    player notify(#"hash_f850e1329d3f3083");
  }
}

function setheadgear(power) {}

function unsetheadgear() {}

function setftlslide() {}

function unsetftlslide() {}

function setimprovedprone() {}

function unsetimprovedprone() {}

function setsupportkillstreaks() {
  self endon(#"disconnect");
  self waittill(#"hash_d3c2fc4c31a502ec");

  if(!isDefined(self.streakdata.streaks[1])) {
    foreach(streak in self.streakdata.streaks["killstreaks"]) {
      streak.earned = 0;
    }
  }
}

function unsetsupportkillstreaks() {
  self notify(#"hash_f4a0d94b6c54809e");
}

function setoverrideweaponspeed() {
  self.overrideweaponspeed_speedscale = 0.98;
  weapons::updatemovespeedscale();
}

function unsetoverrideweaponspeed() {
  self.overrideweaponspeed_speedscale = undefined;
}

function setcloakaerial() {}

function unsetcloakaerial() {}

function setspawnradar() {
  self.hasspawnradar = 1;
}

function unsetspawnradar() {
  self.hasspawnradar = 1;
}

function setimprovedmelee() {}

function unsetimprovedmelee() {}

function setthief() {}

function unsetthief() {}

function setadsawareness() {
  thread runadsawareness();
  self setscriptablepartstate("heightened_senses", "default");
}

function runadsawareness() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_d14c5726a4cac3a1");
  self.awarenessradius = 256;
  self.awarenessqueryrate = 2;
  thread awarenessmonitorstance();

  while(true) {
    wait self.awarenessqueryrate;

    foreach(player in level.players) {
      if(player.team == self.team) {
        continue;
      }

      if(isDefined(player.perks["specialty_coldblooded"])) {
        bundle = level.perkbundles["specialty_coldblooded"];

        if(!isDefined(bundle) || !bundle.var_d7cefdb3566b4447) {
          continue;
        }
      }

      if(player isonground() && !player issprinting() && !player iswallrunning() && !player issprintsliding()) {
        continue;
      }

      thread playincomingwarning(player);
    }
  }
}

function playincomingwarning(target) {
  self setscriptablepartstate("heightened_senses", "scrn_pulse");
  self playRumbleOnEntity("damage_heavy");
  target playsoundtoplayer("ghost_senses_ping", self);
  wait 0.2;

  if(isDefined(self)) {
    self setscriptablepartstate("heightened_senses", "default");

    if(player::isreallyalive()) {
      self playRumbleOnEntity("damage_heavy");

      if(isDefined(target) && target player::isreallyalive()) {
        target playsoundtoplayer("ghost_senses_ping", self);
      }
    }
  }
}

function awarenessmonitorstance() {
  self endon(#"death_or_disconnect");

  while(true) {
    stance = self getstance();
    velocity = self getvelocity();

    switch (stance) {
      case #"hash_c6775c88e38f7803":
        self.awarenessradius = 400;
        self.awarenessqueryrate = 2;
        break;
      case #"hash_3fed0cbd303639eb":
        self.awarenessradius = 650;
        self.awarenessqueryrate = 1;
        break;
      case #"hash_d91940431ed7c605":
        self.awarenessradius = 700;
        self.awarenessqueryrate = 0.5;
        break;
    }

    wait 0.01;
  }
}

function awarenessaudiopulse() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_f7e0277bf58265c3");

  while(true) {
    playsoundatpos(self.origin + (0, 0, 5), "ghost_senses_ping");
    wait 2;
  }
}

function unsetadsawareness() {
  self notify(#"hash_d14c5726a4cac3a1");
  self setscriptablepartstate("heightened_senses", "default");
}

function setrearguard() {}

function unsetrearguard() {
  self.hasrearguardshield = undefined;
}

function setsolobuddyboost() {
  self.hassolobuddyboost = 1;
}

function unsetsolobuddyboost() {
  self.hassolobuddyboost = undefined;
}

function setthrowingknifemelee() {
  if(!isDefined(self.throwingknifemelee)) {
    iprintln("<dev string:x68>");

    return;
  }

  self giveweapon(self.throwingknifemelee);
  self assignweaponmeleeslot(self.throwingknifemelee);
  thread watchthrowingknifescavenge();
}

function unsetthrowingknifemelee() {
  if(isDefined(self.throwingknifemelee) && self hasweapon(self.throwingknifemelee)) {
    self takeweapon(self.throwingknifemelee);
  }

  self notify(#"specialty_equip_throwingknife_end");
}

function watchthrowingkifefireswipe() {
  self endon(#"death_or_disconnect");
  self endon(#"specialty_equip_throwingknife_end");

  while(true) {
    self waittill(#"weapon_change", weapon);

    if(weapon.basename == "iw8_throwingknife_fire_melee_mp") {
      self setscriptablepartstate("equipFlamingKnife", "active");
      self waittill(#"weapon_change");
      self setscriptablepartstate("equipFlamingKnife", "neutral");
    }
  }
}

function killthrowingknifefire() {
  self setscriptablepartstate("equipFlamingKnife", "neutral");
}

function function_9aaa06d95df87a63() {
  self endon(#"death_or_disconnect");
  self endon(#"specialty_equip_throwingknife_end");

  while(true) {
    self waittill(#"weapon_change", weapon);

    if(weapon.basename == "iw8_throwingknife_electric_melee_mp") {
      self setscriptablepartstate("equipFlamingKnife", "active");
      self waittill(#"weapon_change");
      self setscriptablepartstate("equipFlamingKnife", "neutral");
    }
  }
}

function function_4bef82a572e9a5a4() {
  self setscriptablepartstate("equipFlamingKnife", "neutral");
}

function watchthrowingknifescavenge() {
  self endon(#"death_or_disconnect");
  self endon(#"specialty_equip_throwingknife_end");

  while(true) {
    self waittill(#"offhand_fired", weapon);

    if(weapon::isthrowingknife(weapon)) {
      ammo = self getammocount(weapon);

      if(ammo == 0) {
        if(isDefined(self.throwingknifemelee) && self hasweapon(self.throwingknifemelee)) {
          self takeweapon(self.throwingknifemelee);
        }
      }

      while(self getammocount(weapon) == 0) {
        wait 0.05;
      }

      self giveweapon(self.throwingknifemelee);
      self assignweaponmeleeslot(self.throwingknifemelee);
    }
  }
}

function setbulletoutline() {
  self.bulletoutline = spawnStruct();
  self.bulletoutline.player = self;
  self.bulletoutline.enemies = [];
  self.bulletoutline.enemyids = [];
  self.bulletoutline.enemyendtimes = [];
  self.bulletoutline thread watchbulletoutline();
  self.bulletoutline thread watchbulletoutlinecleanup();
}

function unsetbulletoutline() {
  self notify(#"unsetBulletOutline");
  self.bulletoutline = undefined;
}

function watchbulletoutline() {
  self.player endon(#"death_or_disconnect");
  self.player endon(#"unsetBulletOutline");

  while(isDefined(self.player)) {
    time = gettime();

    foreach(index, enemy in self.enemies) {
      if(!isDefined(enemy)) {
        bulletoutlineremoveenemy(undefined, index);
        continue;
      }

      if(isDefined(enemy.perks["specialty_noscopeoutline"])) {
        bulletoutlineremoveenemy(enemy, index);
        continue;
      }

      if(time >= self.enemyendtimes[index]) {
        bulletoutlineremoveenemy(enemy, index);
      }
    }

    waitframe();
  }
}

function watchbulletoutlinecleanup() {
  self.player utility::waittill_any("disconnect", "unsetBulletOutline");

  foreach(index, enemy in self.enemies) {
    if(isDefined(enemy)) {
      bulletoutlineremoveenemy(enemy, index);
    }
  }
}

function bulletoutlineaddenemy(enemy, duration, offensive) {
  entnum = enemy getentitynumber();
  endtime = gettime() + duration * 1000;
  self.enemies[entnum] = enemy;

  if(!isDefined(self.enemyids[entnum])) {
    self.enemyids[entnum] = outline::outlineenableforplayer(enemy, self.player, "outline_depth_red", "perk");
  }

  if(!(isDefined(self.enemyendtimes[entnum]) && isDefined(offensive)) || offensive) {
    self.enemyendtimes[entnum] = endtime;
  }
}

function bulletoutlineremoveenemy(enemy, index) {
  assert(isDefined(enemy) || isDefined(index));

  if(!isDefined(index)) {
    index = enemy getentitynumber();
  }

  self.enemies[index] = undefined;
  self.enemyendtimes[index] = undefined;

  if(isDefined(enemy)) {
    outline::outlinedisable(self.enemyids[index], enemy);
  }

  self.enemyids[index] = undefined;
}

function bulletoutlinecheck(attacker, victim, weapon, meansofdeath) {
  if(!isDefined(attacker.bulletoutline) && !isDefined(victim.bulletoutline)) {
    return;
  }

  if(!(meansofdeath == "MOD_HEAD_SHOT" || meansofdeath == "MOD_RIFLE_BULLET" || meansofdeath == "MOD_PISTOL_BULLET" || meansofdeath == "MOD_EXPLOSIVE_BULLET")) {
    return;
  }

  if(!isPlayer(attacker) || !isPlayer(victim)) {
    return;
  }

  if(!player_utility::playersareenemies(attacker.owner ?? attacker, victim.owner ?? victim)) {
    return;
  }

  if(outline::outlineoccluded(attacker getEye(), victim getEye())) {
    return;
  }

  if(isDefined(attacker.bulletoutline) && !isDefined(victim.perks["specialty_noscopeoutline"])) {
    attacker.bulletoutline bulletoutlineaddenemy(victim, 1);
  }

  if(isDefined(victim.bulletoutline) && !isDefined(attacker.perks["specialty_noscopeoutline"])) {
    victim.bulletoutline bulletoutlineaddenemy(attacker, 2, 0);
  }
}

function markempsignatures(target, id) {
  if(!isDefined(target.empmarked)) {
    target.empmarked = [];
  }

  if(target.empmarked[id] == "active") {
    return;
  }

  target.empmarked[id] = "active";
  thread empvfx(target, id);
  target utility::waittill_any("death", "cloak_end");
  target.empmarked[id] = undefined;
}

function empvfx(target, id) {
  target.empmarked[id] = undefined;
}

function function_43f07b5bbe813394(killstreaktimer) {
  delay = killstreaktimer ?? 0;

  if(delay > 0) {
    if(self.inspawncamera) {
      delay += spawncamera::getspawncamerablendtime();
    }

    wait delay;
  }
}

function function_972e127f16af366b() {
  if(level.var_f3d1cde89907a07a) {
    var_3ee9dcfa6415803a = 0;

    foreach(squadindex, squadarray in level.squaddata[self.team]) {
      var_3ee9dcfa6415803a += level.activeadvanceduavs[squadindex];
    }

    return (level.activeadvanceduavcount - var_3ee9dcfa6415803a > 0);
  }

  return level.activeadvanceduavcount - (level.activeadvanceduavs[self.team] ?? 0) > 0;
}

function function_b8987d13aaa62a17() {
  key = level.teambased ? self.team : self.guid;
  var_8b6b00b5a3da1a4b = level.activeadvanceduavs[key] ?? 0;
  return level.activeadvanceduavcount - var_8b6b00b5a3da1a4b > 0;
}

function function_d0626438f82f8443(minspeed) {
  var_9edbd654b8505573 = lengthsquared(self getvelocity()) >= squared(minspeed);

  if(var_9edbd654b8505573) {
    if(isDefined(self.var_da093905786118a2)) {
      self.var_da093905786118a2 = undefined;
    }

    return true;
  }

  if(self.isdefusing) {
    return true;
  }

  if(self.isplanting) {
    return true;
  }

  if(isDefined(self.vehicle_controlling) && isDefined(self.vehicle_controlling.streakinfo)) {
    return true;
  }

  if(utility::isusingremote()) {
    return true;
  }

  if(!isDefined(self.var_da093905786118a2)) {
    gracetime = getdvarfloat(@ "hash_5cf78be1abae9320", 2);
    self.var_da093905786118a2 = gettime() + gracetime * 1000;
    return true;
  }

  if(gettime() < self.var_da093905786118a2) {
    return true;
  }

  return false;
}

function removegpsjammer() {
  self notify(#"remove_gpsjammer");
  self setplayerghost(0);
  self setplayeradvanceduavdot(0);
}

function setgroundpoundshield() {
  level._effect["groundPoundShield_impact"] = loadfxasset("vfx_iw7_requests_mp_debug_warning");
}

function unsetgroundpoundshield() {
  self notify(#"hash_d9f300de96c9e4d3");
}

function groundpoundshield_onimpact(var_697dbc12ab8fceec) {
  thread groundpoundshield_raiseondelay();
}

function groundpoundshield_raiseondelay() {
  self endon(#"death_or_disconnect");
  self endon(#"groundPound_unset");
  self endon(#"hash_eef6b122bdeeabc9");
  wait 0.25;
  groundpoundshield_raise();
}

function groundpoundshield_raise() {
  if(isDefined(self.groundpoundshield)) {
    thread groundpoundshield_lower(self.groundpoundshield);
  }

  origin = self.origin + anglesToForward(self.angles) * 5;
  angles = self.angles + (0, 90, 0);
  xmodel = spawn("script_model", origin);
  xmodel.angles = angles;
  xmodel setModel("weapon_shinguard_col_wm");
  var_802105f2b141296b = spawn("script_model", origin);
  var_802105f2b141296b.angles = angles;
  var_802105f2b141296b setModel("weapon_shinguard_fr_wm");
  var_802105f2b141296b.outlineid = outline::outlineenableforall(var_802105f2b141296b, "outline_nodepth_cyan", "equipment");
  var_8024eff2b144eee0 = spawn("script_model", origin);
  var_8024eff2b144eee0.angles = angles;
  var_8024eff2b144eee0 setModel("weapon_shinguard_en_wm");
  var_8024eff2b144eee0.outlineid = outline::outlineenableforall(var_8024eff2b144eee0, "outline_nodepth_orange", "equipment");
  xmodel.visfr = var_802105f2b141296b;
  xmodel.visen = var_8024eff2b144eee0;
  xmodel.owner = self;
  xmodel setCanDamage(1);
  xmodel.health = 9999;
  xmodel.shieldhealth = 210;
  self.groundpoundshield = xmodel;
  players = level.characters;

  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    if(level.teambased && player.team == self.team) {
      var_8024eff2b144eee0 hidefromplayer(player);
      continue;
    }

    var_802105f2b141296b hidefromplayer(player);
  }

  thread groundpoundshield_monitorjoinedteam(xmodel);
  thread groundpoundshield_loweronleavearea(xmodel);
  thread groundpoundshield_lowerontime(xmodel, 3.25);
  thread groundpoundshield_loweronjump(xmodel);
  thread groundpoundshield_deleteondisconnect(xmodel);
  thread groundpoundshield_monitorhealth(xmodel);
  thread groundpound_raisefx();
  return xmodel;
}

function groundpoundshield_lower(xmodel) {
  self notify(#"groundpoundshield_end");

  if(!isDefined(xmodel)) {
    return;
  }

  thread groundpoundshield_lowerfx();
  thread groundpoundshield_deleteshield(xmodel);
}

function groundpoundshield_break(xmodel) {
  self notify(#"groundpoundshield_end");

  if(!isDefined(xmodel)) {
    return;
  }

  thread groundpoundshield_breakfx();
  thread groundpoundshield_deleteshield(xmodel);
}

function groundpoundshield_monitorhealth(xmodel) {
  self endon(#"death_or_disconnect");
  self endon(#"groundPound_unset");
  self endon(#"groundpoundshield_end");
  self endon(#"groundpoundshield_deleteshield");

  while(true) {
    xmodel waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, weapon);

    if(isDefined(attacker)) {
      if(attacker == self || attacker.team != self.team) {
        xmodel.shieldhealth -= damage;
      }
    }

    xmodel.health = 9999;
    thread groundpoundshield_damagedfx(attacker, point, direction_vec);

    if(xmodel.shieldhealth <= 0) {
      thread groundpoundshield_break(xmodel);
      return;
    }

    if(xmodel.shieldhealth <= 105) {
      if(xmodel.visfr.model != "weapon_shinguard_dam_wm") {
        xmodel.visfr setModel("weapon_shinguard_dam_wm");
        outline::outlinerefresh(xmodel.visfr);
      }

      if(xmodel.visen.model != "weapon_shinguard_dam_wm") {
        xmodel.visen setModel("weapon_shinguard_dam_wm");
        outline::outlinerefresh(xmodel.visen);
      }
    }
  }
}

function groundpoundshield_loweronjump(xmodel) {
  self endon(#"death_or_disconnect");
  self endon(#"groundPound_unset");
  self endon(#"groundpoundshield_end");
  self endon(#"groundpoundshield_deleteshield");
  self waittill(#"jump_begin");
  thread groundpoundshield_lower(xmodel);
}

function groundpoundshield_lowerontime(xmodel, time) {
  self endon(#"death_or_disconnect");
  self endon(#"groundPound_unset");
  self endon(#"groundpoundshield_end");
  self endon(#"groundpoundshield_deleteshield");
  wait time;
  thread groundpoundshield_lower(xmodel);
}

function groundpoundshield_loweronleavearea(xmodel) {
  self endon(#"death_or_disconnect");
  self endon(#"groundPound_unset");
  self endon(#"groundpoundshield_end");
  self endon(#"groundpoundshield_deleteshield");

  while(isDefined(xmodel)) {
    if(lengthsquared(xmodel.origin - self.origin) > 11664) {
      thread groundpoundshield_lower(xmodel);
      return;
    }

    waitframe();
  }
}

function groundpoundshield_deleteondisconnect(xmodel) {
  self endon(#"groundpoundshield_deleteshield");
  utility::waittill_any("death_or_disconnect", "groundPound_unset");
  thread groundpoundshield_deleteshield(xmodel);
}

function groundpoundshield_monitorjoinedteam(xmodel) {}

function groundpoundshield_deleteshield(xmodel) {
  self notify(#"groundpoundshield_deleteshield");
  outline::outlinedisable(xmodel.visen.outlineid, xmodel.visen);
  outline::outlinedisable(xmodel.visfr.outlineid, xmodel.visfr);
  xmodel.visfr delete();
  xmodel.visen delete();
  xmodel delete();
}

function groundpound_raisefx() {
  self endon(#"disconnect");
  self endon(#"groundPound_unset");
  self endon(#"groundpoundshield_end");
  self endon(#"groundpoundshield_deleteshield");
}

function groundpoundshield_lowerfx() {
  self endon(#"disconnect");
  self endon(#"groundPound_unset");
  self endon(#"groundpoundshield_end");
  self endon(#"groundpoundshield_deleteshield");
}

function groundpoundshield_damagedfx(attacker, point, direction_vec) {
  self endon(#"disconnect");
  self endon(#"groundPound_unset");
  self endon(#"groundpoundshield_end");
  self endon(#"groundpoundshield_deleteshield");
  playFX(utility::getfx("groundPoundShield_impact"), point, -1 * direction_vec);
  playsoundatpos(point, "ds_shield_impact");
  attacker damagefeedback::updatedamagefeedback("hitbulletstorm");
}

function groundpoundshield_breakfx() {
  self endon(#"disconnect");
  self endon(#"groundPound_unset");
  self endon(#"groundpoundshield_end");
  self endon(#"groundpoundshield_deleteshield");
}

function setgroundpoundshock() {
  level._effect["groundPoundShock_impact_sm"] = loadfxasset("vfx_iw7_requests_mp_debug_warning");
  level._effect["groundPoundShock_impact_lrg"] = loadfxasset("vfx_iw7_requests_mp_debug_warning");
}

function unsetgroundpoundshock() {
  self notify(#"hash_8dd0b8d7ddd90b74");
}

function groundpoundshock_onimpact(var_697dbc12ab8fceec) {
  self endon(#"death_or_disconnect");
  self endon(#"groundPound_unset");
  self endon(#"hash_8dd0b8d7ddd90b74");
  radius = undefined;
  effectid = undefined;

  switch (var_697dbc12ab8fceec) {
    case #"hash_845a1f955e7fce37":
      effectid = utility::getfx("groundPoundShock_impact_sm");
      radius = 144;
      break;
    case #"hash_845a1e955e7fcca4":
      effectid = utility::getfx("groundPoundShock_impact_sm");
      radius = 180;
      break;
    case #"hash_845a21955e7fd15d":
      effectid = utility::getfx("groundPoundShock_impact_lrg");
      radius = 216;
      break;
  }

  thread groundpoundshock_onimpactfx(radius, effectid);
  enemies = undefined;

  if(level.teambased) {
    enemies = teams::getenemyplayers(self.team, 1);
  } else {
    enemies = level.characters;
  }

  radiussqr = radius * radius;
  contents = trace::create_contents(0, 1, 0, 0, 1, 0, 0);

  foreach(enemy in enemies) {
    if(lengthsquared(enemy getEye() - self getEye()) > radiussqr) {
      continue;
    }

    castresult = physics_raycast(self getEye(), enemy getEye(), contents, undefined, 0, "physicsquery_closest");

    if(isDefined(castresult) && castresult.size > 0) {
      continue;
    }

    thread groundpoundshock_empplayer(enemy);
  }
}

function groundpoundshock_empplayer(victim) {
  victim endon(#"death_or_disconnect");
  gamescore::trackdebuffassist(self, victim, "groundpound_mp");
  wait 3;

  if(isDefined(self)) {
    gamescore::untrackdebuffassist(self, victim, "groundpound_mp");
  }
}

function groundpoundshock_onimpactfx(radius, effectid) {
  playFX(effectid, self.origin + (0, 0, 20), (0, 0, 1));
}

function setgroundpoundboost() {}

function unsetgroundpoundboost() {
  self notify(#"hash_f2df0512d18d74d9");
}

function groundpoundboost_onimpact(var_697dbc12ab8fceec) {
  utility::set_doublejumpenergy(self energy_getmax(0));
}

function setbattleslideshield() {
  level._effect["battleSlideShield_damage"] = loadfxasset("vfx_iw7_requests_mp_debug_warning");
  thread battleslideshield_monitor();
}

function unsetbattleslideshield() {
  self notify(#"battleslideshield_unset");
}

function battleslideshield_monitor() {
  self endon(#"death_or_disconnect");
  self endon(#"battleSlide_unset");
  self notify(#"battleslideshield_monitor");
  self endon(#"battleslideshield_monitor");

  while(true) {
    self waittill(#"sprint_slide_begin");
    thread battleslideshield_raise();
  }
}

function battleslideshield_monitorhealth(xmodel) {
  self endon(#"disconnect");
  self endon(#"battleSlide_unset");

  while(isDefined(xmodel)) {
    xmodel waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, weapon);
    thread battleslideshield_damagedfx(xmodel, attacker, point, direction_vec);

    if(xmodel.health <= 0) {
      thread battleslideshield_break(xmodel);
      xmodel delete();
      continue;
    }

    if(xmodel.health <= 125) {
      if(xmodel.model != "weapon_shinguard_dam_wm") {
        xmodel setModel("weapon_shinguard_dam_wm");
      }

      continue;
    }

    if(xmodel.model != "weapon_shinguard_wm") {
      xmodel setModel("weapon_shinguard_wm");
    }
  }
}

function battleslideshield_raise() {
  if(isDefined(self.battleslideshield)) {
    thread battleslideshield_lower(self.battleslideshield);
  }

  xmodel = utility::spawn_tag_origin();
  xmodel setModel("weapon_shinguard_wm");
  xmodel setCanDamage(1);
  xmodel.health = 250;
  xmodel linkTo(self, "tag_origin", (30, 0, 0), (0, 90, 0));
  xmodel show();
  self.battleslideshield = xmodel;
  thread battleslideshield_killonjumpfall(xmodel);
  thread battleslideshield_killonsprint(xmodel);
  thread battleslideshield_killontime(xmodel);
  thread battleslideshield_unlinkonstop(xmodel);
  thread battleslideshield_monitorhealth(xmodel);
  thread battleslideshield_killondeathdisconnectunset(xmodel);
  thread battleslideshield_raisefx(xmodel);
  return xmodel;
}

function battleslideshield_lower(xmodel) {
  self notify(#"battleslideshield_end");

  if(!isDefined(xmodel)) {
    return;
  }

  thread battleslideshield_lowerfx(xmodel);
  xmodel delete();
}

function battleslideshield_killondeathdisconnectunset(xmodel) {
  xmodel endon(#"death");
  utility::waittill_any("death_or_disconnect", "battleSlide_unset");
  xmodel delete();
}

function battleslideshield_killonjumpfall(xmodel) {
  self endon(#"death_or_disconnect");
  self endon(#"battleSlide_unset");
  self endon(#"hash_c6a22f6430871c8d");
  self endon(#"battleslideshield_end");
  xmodel endon(#"death");

  while(true) {
    if(!self isonground()) {
      xmodel delete();
      self notify(#"battleslideshield_end");
      return;
    }

    waitframe();
  }
}

function battleslideshield_killonsprint(xmodel) {
  self endon(#"death_or_disconnect");
  self endon(#"battleSlide_unset");
  self endon(#"hash_c6a22f6430871c8d");
  self endon(#"battleslideshield_end");
  xmodel endon(#"death");
  self waittill(#"sprint_begin");
  xmodel delete();
  self notify(#"battleslideshield_end");
}

function battleslideshield_loweronleavearea(xmodel) {
  self endon(#"death_or_disconnect");
  self endon(#"battleSlide_unset");
  self endon(#"battleslideshield_end");
  xmodel endon(#"death");

  while(true) {
    if(lengthsquared(xmodel.origin - self.origin) > 11664) {
      thread battleslideshield_lower(xmodel);
      return;
    }

    waitframe();
  }
}

function battleslideshield_lowerontime(xmodel) {
  self endon(#"death_or_disconnect");
  self endon(#"battleSlide_unset");
  self endon(#"battleslideshield_end");
  xmodel endon(#"death");
  wait 3.5;
  thread battleslideshield_lower(xmodel);
}

function battleslideshield_unlink(xmodel) {
  if(!isDefined(xmodel)) {
    return;
  }

  xmodel unlink();
  self notify(#"hash_c6a22f6430871c8d");
  thread battleslideshield_lowerontime(xmodel);
  thread battleslideshield_loweronleavearea(xmodel);
  self notify(#"hash_c6a22f6430871c8d");
}

function battleslideshield_killontime(xmodel) {
  self endon(#"death_or_disconnect");
  self endon(#"battleSlide_unset");
  self endon(#"hash_c6a22f6430871c8d");
  self endon(#"battleslideshield_end");
  xmodel endon(#"death");
  self waittill(#"sprint_slide_end");
  wait 0.75;
  xmodel delete();
  self notify(#"battleslideshield_end");
}

function battleslideshield_unlinkonstop(xmodel) {
  self endon(#"death_or_disconnect");
  self endon(#"battleSlide_unset");
  self endon(#"hash_c6a22f6430871c8d");
  self endon(#"battleslideshield_end");
  xmodel endon(#"death");
  self waittill(#"sprint_slide_end");

  while(true) {
    if(lengthsquared(self getvelocity()) < 100) {
      thread battleslideshield_unlink(xmodel);
      return;
    }

    waitframe();
  }
}

function battleslideshield_break(xmodel) {
  if(!isDefined(xmodel)) {
    return;
  }

  thread battleslideshield_breakfx(xmodel);
  self notify(#"battleslideshield_end");
}

function battleslideshield_raisefx(xmodel) {
  self endon(#"disconnect");
  self endon(#"battleSlide_unset");
  xmodel endon(#"death");
}

function battleslideshield_lowerfx(xmodel) {
  self endon(#"disconnect");
  self endon(#"battleSlide_unset");
  xmodel endon(#"death");
}

function battleslideshield_damagedfx(xmodel, attacker, point, direction_vec) {
  self endon(#"disconnect");
  self endon(#"battleSlide_unset");
  xmodel endon(#"death");
  playFX(utility::getfx("battleSlideShield_damage"), point, -1 * direction_vec);
  playsoundatpos(point, "ds_shield_impact");
  attacker damagefeedback::updatedamagefeedback("hitbulletstorm");
}

function battleslideshield_breakfx(xmodel) {}

function setbattleslideoffense() {}

function unsetbattleslideoffense() {}

function getbattleslideoffensedamage() {
  return 100;
}

function setthruster() {
  level._effect["thrusterRadFr"] = loadfx("vfx/iw7/core/mp/powers/thrust_blast/vfx_thrust_blast_radius_fr");
  level._effect["thrusterRadEn"] = loadfx("vfx/iw7/core/mp/powers/thrust_blast/vfx_thrust_blast_radius_en");
  thrusterwatchdoublejump();
}

function unsetthruster() {
  if(isDefined(self.thrustfxent)) {
    self.thrustfxent delete();
  }

  self notify(#"thruster_unset");
}

function thrusterwatchdoublejump() {
  self endon(#"death_or_disconnect");
  self endon(#"thruster_unset");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"doublejumpboostbegin");
    thread thrusterloop();
    thread thrusterdamageloop();
  }
}

function thrusterloop() {
  self endon(#"death_or_disconnect");
  self endon(#"thruster_unset");
  level endon(#"game_ended");
  self endon(#"doubleJumpBoostEnd");
  thread thrusterstopfx();

  if(!isDefined(self.thrustfxent)) {
    self.thrustfxent = spawn("script_model", self.origin);
    self.thrustfxent setModel("tag_origin");
  } else {
    self.thrustfxent.origin = self.origin;
  }

  waitframe();

  for(;;) {
    self playRumbleOnEntity("damage_light");
    earthquake(0.1, 0.3, self.origin, 120);
    groundposition = playerphysicstrace(self.origin + (0, 0, 10), self.origin - (0, 0, 600)) + (0, 0, 1);
    self.thrustfxent.origin = groundposition;
    self.thrustfxent.angles = (90, 0, 0);
    waitframe();
    wait 0.33;
  }
}

function thrusterdamageloop() {
  self endon(#"death_or_disconnect");
  self endon(#"thruster_unset");
  level endon(#"game_ended");
  self endon(#"doubleJumpBoostEnd");

  while(true) {
    damage::radiusplayerdamage(self.origin, 12, 64, 5, 12, self, undefined, "MOD_IMPACT", "thruster_mp", 1);
    wait 0.05;
  }
}

function thrusterstopfx() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  utility::waittill_any("doubleJumpBoostEnd", "thruster_unset");
  waitframe();
}

function runhover() {
  self endon(#"death_or_disconnect");
  self endon(#"removearchetype");
  level endon(#"game_ended");

  while(true) {
    if(self ishighjumping() && self playerads() > 0.3 && self energy_getenergy(0) > 0) {
      executehover();
      thread watchhoverend();
      self waittill(#"hash_9bf2b0b7092ae992");
      endhover();
    }

    wait 0.1;
  }
}

function watchhoverend() {
  self endon(#"death_or_disconnect");
  self endon(#"removearchetype");
  level endon(#"game_ended");
  self endon(#"walllock_ended");

  while(self playerads() > 0.3) {
    waitframe();
  }

  self notify(#"hash_9bf2b0b7092ae992");
}

function executehover() {
  self endon(#"death_or_disconnect");
  self endon(#"removearchetype");
  level endon(#"game_ended");
  self.ishovering = 1;
  self allowmovement(0);
  self allowjump(0);
  self playlocalsound("ghost_wall_attach");
  org = utility::spawn_tag_origin();
  self playerlinkTo(org);
  thread managetimeout(org);
}

function managetimeout(org) {
  self endon(#"death_or_disconnect");
  self endon(#"removearchetype");
  level endon(#"game_ended");
  oldrate = self energy_getrestorerate(0);
  self energy_setrestorerate(0, 1);
  wait 2;
  self notify(#"hash_9bf2b0b7092ae992");
  self energy_setrestorerate(0, oldrate);
  self energy_setenergy(0, 0);
}

function endhover() {
  self endon(#"death_or_disconnect");
  self endon(#"removearchetype");
  level endon(#"game_ended");
  self.ishovering = undefined;
  self allowmovement(1);
  self allowjump(1);
  self playlocalsound("ghost_wall_detach");
  self unlink();
}

function setadsmarktarget() {}

function unsetadsmarktarget() {}

function sethelmet() {}

function unsethelmet() {}

function setarmorvest() {
  self.tookvesthit = 0;
}

function unsetarmorvest() {}

function setdoorbreach() {
  destructible::allowplayertobreach(self);
  door::updatealldoorslockvisibilityforplayer(self, 1);
}

function unsetdoorbreach() {
  destructible::allowplayertobreach(self);
}

function setdoorsense() {
  if(!isDefined(level.playerswithdoorsense)) {
    level.playerswithdoorsense = 1;
    return;
  }

  level.playerswithdoorsense += 1;
}

function unsetdoorsense() {
  level.playerswithdoorsense -= 1;
}

function setworsenedgunkick() {
  updateweaponkick();
}

function unsetworsenedgunkick() {
  updateweaponkick(1);
}

function updateweaponkick(var_c3df8a3a3b6065e2) {
  if(!isDefined(self.weaponkickrecoil)) {
    self.weaponkickrecoil = 0;
  }

  recoil = -25;

  if(isDefined(self.perks["specialty_worsenedgunkick"]) && !var_c3df8a3a3b6065e2) {
    if(isDefined(self.currentweapon)) {
      switch (self.currentweapon.classname) {
        case #"hash_8cdaf2e4ecfe5b51":
          recoil = -20;
          break;
        case #"hash_fa24dff6bd60a12d":
          recoil = -20;
          break;
      }
    }
  } else {
    recoil = 0;
  }

  if(recoil != self.weaponkickrecoil) {
    utility::setrecoilscale(-1 * self.weaponkickrecoil);
    utility::setrecoilscale(recoil);
    self.weaponkickrecoil = recoil;
  }
}

function setkillstreaktoscorestreak() {
  if(level.gametypebundle.var_f92c278498819d44) {
    return;
  }

  if(level.gamemodebundle.streakearn == #"score") {
    return;
  }

  newpoints = undefined;

  if(self.pers[#"killstreaktoscorestreak_lifeid"] == self.lifeid) {
    newpoints = self.pers[#"hash_bb7b73e41bdb533a"];
    self.pers[#"hash_bb7b73e41bdb533a"] = undefined;
    self.pers[#"killstreaktoscorestreak_lifeid"] = undefined;
  } else {
    newpoints = killstreaktoscorestreak_killtoscore(self.streakpoints);
  }

  killstreaks::updatestreakcosts();
  killstreaks::setstreakpoints(newpoints);
  thread killstreaks::function_f1923f85651597e9(self.streakpoints);
}

function unsetkillstreaktoscorestreak() {
  if(level.gametypebundle.var_f92c278498819d44) {
    return;
  }

  if(level.gamemodebundle.streakearn == #"score") {
    return;
  }

  self.pers[#"hash_bb7b73e41bdb533a"] = self.streakpoints;
  self.pers[#"killstreaktoscorestreak_lifeid"] = self.lifeid;
  newpoints = killstreaktoscorestreak_scoretokill(self.streakpoints);
  killstreaks::updatestreakcosts();
  killstreaks::setstreakpoints(newpoints);
  thread killstreaks::function_f1923f85651597e9(self.streakpoints);
}

function killstreaktoscorestreak_killtoscore(streakpoints) {
  return streakpoints * 125;
}

function killstreaktoscorestreak_scoretokill(streakpoints) {
  return int(streakpoints / 125);
}

function setchainkillstreaks() {
  if(self.streakpoints <= 0) {
    self.pers["canKillChain"] = 1;
  }
}

function unsetchainkillstreaks() {
  if(!level.gameended) {
    self.pers["canKillChain"] = undefined;
  }
}

function setscrapweapons() {
  if(getdvarint(@ "perk_graverobber_enabled") == 1) {
    self setclientomnvar("ui_graverobber", 1);
  }
}

function unsetscrapweapons() {
  self setclientomnvar("ui_graverobber", 0);
}

function setdooralarm() {
  self.alarmeddoors = [];
  door::updatealldoorsalarmvisibilityforplayer(self, 1);
}

function unsetdooralarm() {
  foreach(alarmeddoor in self.alarmeddoors) {
    alarmeddoor door::removealarmdoor(0);
  }

  self.alarmeddoors = undefined;
  door::updatealldoorsalarmvisibilityforplayer(self, 0);
}

function setreviveuseweapon() {
  thread proximityrevivethink();
}

function proximityrevivethink() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"unset_revive_use_weapon");

  if(!isDefined(self.proximityrevivefauxtrigger)) {
    fauxtrigger = spawnStruct();
    fauxtrigger.usetime = level.laststandrevivetimer * 0.5;
    fauxtrigger.curprogress = 0;
    fauxtrigger.owner = undefined;
    fauxtrigger.id = "laststand_reviver";
    fauxtrigger.trigger = spawnStruct();
    fauxtrigger.trigger.id = "laststand_reviver";
    self.proximityrevivefauxtrigger = fauxtrigger;
  }

  fauxtrigger = self.proximityrevivefauxtrigger;

  if(!isDefined(self.hiddenreviveents)) {
    self.hiddenreviveents = [];
  }

  self.canrevivewithweapon = 1;

  if(isDefined(level.revivetriggers)) {
    foreach(entnum, ent in level.revivetriggers) {
      if(!isDefined(self.hiddenreviveents[entnum])) {
        ent.trigger disableplayeruse(self);
        self.hiddenreviveents[entnum] = ent.trigger;
      }
    }
  }

  foreach(entnum, ent in level.laststandreviveents) {
    if(!isDefined(self.hiddenreviveents[entnum])) {
      ent disableplayeruse(self);
      self.hiddenreviveents[entnum] = ent;
    }
  }

  while(true) {
    players = player_utility::script_getplayersinradius(self.origin, 150, self.team, self);

    foreach(player in players) {
      if(player.inlaststand && !player.stuckinlaststand && !player.laststandhealisactive && !player player::getbeingrevivedinternal() && !isDefined(fauxtrigger.owner)) {
        thread proximityrevive(player, fauxtrigger);
      }
    }

    if(isDefined(level.revivetriggers)) {
      foreach(useent in level.revivetriggers) {
        if(useent.ownerteam == self.team) {
          if(!useent.trigger.owner player::getbeingrevivedinternal() && !isDefined(fauxtrigger.owner)) {
            if(distancesquared(useent.trigger.origin, self.origin) <= 22500) {
              thread proximityrevive(useent.trigger.owner, fauxtrigger, useent);
            }
          }
        }
      }
    }

    wait 0.1;
  }
}

function proximityrevive(player, fauxtrigger, reviveent) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"unset_revive_use_weapon");
  player endon(#"death_or_disconnect");
  player endon(#"last_stand_exit");
  player player::setbeingrevivedinternal(1);
  fauxtrigger.owner = player;
  fauxtrigger.trigger.owner = player;
  thread watchproximityrevivefail(player, fauxtrigger, reviveent);

  if(isDefined(reviveent)) {
    reviveent.trigger hide();
    reviveent.trigger makeunusable();
    reviveent teamrevive::revivetriggerholdonusebegin(self, 1);
  } else if(isDefined(player.laststandreviveent)) {
    player.laststandreviveent hide();
    player.laststandreviveent makeunusable();
  }

  player laststand::function_a972f0e70d85b369();
  player player::_freezecontrols(1, undefined, "proximityRevive");

  while(fauxtrigger.curprogress < fauxtrigger.usetime) {
    if(distancesquared(self.origin, player.origin) > 90000) {
      self notify(#"prox_revive_fail");
      return;
    }

    gameobjects::updateuiprogress(fauxtrigger, 1);
    fauxtrigger.curprogress += level.framedurationseconds;
    waitframe();
  }

  gameobjects::updateuiprogress(fauxtrigger, 0);
  player gameobjects::updateuiprogress(fauxtrigger, 0);
  player player::_freezecontrols(0, undefined, "proximityRevive");
  fauxtrigger.curprogress = 0;
  fauxtrigger.owner = undefined;
  fauxtrigger.trigger.owner = undefined;

  if(player.inlaststand) {
    player laststand::exit("last_stand_revived", self);
    return;
  }

  reviveent teamrevive::revivetriggerholdonuseend(self.team, self, 1, 1);
  reviveent teamrevive::revivetriggerholdonuse(self);
}

function watchproximityrevivefail(player, fauxtrigger, reviveent) {
  level endon(#"game_ended");
  player endon(#"last_stand_exit");
  player endon(#"spawned_player");
  team = player.team;
  utility::waittill_any_ents_return(self, "death_or_disconnect", self, "unset_revive_use_weapon", self, "prox_revive_fail", player, "death_or_disconnect", player, "last_stand_exit");

  if(isDefined(reviveent)) {
    reviveent.trigger show();
    reviveent.trigger makeusable();
    reviveent teamrevive::revivetriggerholdonuseend(team, self, 0, 1);
  }

  if(isDefined(player)) {
    player player::setbeingrevivedinternal(0);
    player gameobjects::updateuiprogress(fauxtrigger, 0);
    player player::_freezecontrols(0, undefined, "proximityRevive");

    if(isDefined(player.laststandreviveent)) {
      player.laststandreviveent show();
      player.laststandreviveent makeusable();
    }

    player laststand::function_a972f0e70d85b369();
  }

  if(isDefined(self)) {
    fauxtrigger.owner = undefined;
    fauxtrigger.trigger.owner = undefined;
    fauxtrigger.curprogress = 0;
    gameobjects::updateuiprogress(fauxtrigger, 0);
  }
}

function unsetreviveuseweapon() {
  self notify(#"unset_revive_use_weapon");
  self.canrevivewithweapon = undefined;

  foreach(ent in self.hiddenreviveents) {
    if(isDefined(ent) && ent.owner != self) {
      ent showtoplayer(self);
      ent enableplayeruse(self);
    }
  }
}

function setremotedefuse() {}

function unsetremotedefuse() {}

function setalwaysminimap() {
  player::showminimap();
}

function unsetalwaysminimap() {
  player::hideminimap();
}

function supersprintkillrefresh_init() {
  level._effect["super_sprint_refresh"] = loadfxasset("vfx_iw8_mp_perk_hustle");
  level._effect["super_sprint_refresh_night"] = loadfxasset("vfx_iw8_mp_perk_hustle_night");
}

function supersprintkillrefresh_onkill() {
  sprintfraction = self getsprintmeterfraction();

  if(sprintfraction < 1) {
    perks::activateperk("specialty_super_sprint_kill_refresh");
    self refreshsprinttime();
  }
}

function setgasgrenaderesist() {
  if(player::isreallyalive()) {
    return;
  }

  gas_grenade::gas_updateplayereffects();
}

function unsetgasgrenaderesist() {
  if(player::isreallyalive()) {
    return;
  }

  gas_grenade::gas_updateplayereffects();
}

function setfastreloadlaunchers() {}

function unsetfastreloadlaunchers() {
  if(self.fastreloadlaunchers) {
    perk::removeperk("specialty_fastreload");
    self.fastreloadlaunchers = undefined;
  }
}

function markequipment_monitorlook() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"mark_equip_ended");
  flags::gameflagwait("prematch_done");

  if(!isDefined(self.markequipmentstate)) {
    self.markequipmentstate = spawnStruct();
    self.markequipmentstate.markingtime = 0;
    self.markequipmentstate.markingent = undefined;
    self.markequipmentstate.markedents = [];
    self.markequipmentstate.markedentindex = 0;
    self.markequipmentstate.pastmarkedents = [];
    self.markequipmentstate.pastmarkedentindex = 0;
  }

  while(true) {
    self waittill(#"marks_target_changed", ent);
    startmarking = isDefined(ent) && !isDefined(self.markequipmentstate.markingent);
    self.markequipmentstate.markingent = ent;
    self.markequipmentstate.markingtime = 0;

    if(startmarking) {
      thread markequipment_updatestate();
    }
  }
}

function markequipment_updatestate() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"mark_equip_ended");
  lasttime = gettime();
  maxdist = 0;

  if(self entityhasmark(#"air_killstreak", self.markequipmentstate.markingent)) {
    maxdist = getdvarint(@ "perk_see_air_killstreak_distance");
  } else if(self entityhasmark(#"killstreak", self.markequipmentstate.markingent)) {
    maxdist = getdvarint(@ "perk_see_killstreak_distance");
  } else if(self entityhasmark(#"equipment", self.markequipmentstate.markingent)) {
    maxdist = getdvarint(@ "perk_see_equipment_distance");
  } else {
    assert(0, "<dev string:xc7>");
  }

  maxdistsqrd = maxdist * maxdist;

  while(isDefined(self.markequipmentstate.markingent) && !self.ishacking) {
    if(self entitymarkfilteredin(self.markequipmentstate.markingent)) {
      break;
    }

    if(self.vehicle == self.markequipmentstate.markingent) {
      break;
    }

    if(vehicle_occupancy::function_3080323254ba6900(self) && !self isinvehicleleanout()) {
      break;
    }

    if(distancesquared(self.origin, self.markequipmentstate.markingent.origin) > maxdistsqrd) {
      break;
    }

    currenttime = gettime();
    deltatime = currenttime - lasttime;
    self.markequipmentstate.markingtime += deltatime;

    if(!arraycontains(self.markequipmentstate.markedents, self.markequipmentstate.markingent)) {
      if(player::isplayerads()) {
        markindex = self.markequipmentstate.markedentindex;
        ent = self.markequipmentstate.markedents[markindex];

        if(isDefined(ent)) {
          ent filterinplayermarks(undefined);
          outlinehelper_updateentityoutline(ent);
        }

        if(level.teambased) {
          self.markequipmentstate.markingent filterinplayermarks(self.team);
        } else {
          self.markequipmentstate.markingent filterinplayermarks(self);
        }

        outlinehelper_updateentityoutline(self.markequipmentstate.markingent);
        self playlocalsound("iw8_mp_perk_tactical_recon_marked");

        if(level.teambased && vehicle_compass::instance_is_registered(self.markequipmentstate.markingent)) {
          self.markequipmentstate.markingent.teammarkedfor = self.team;
          players = teams::getteamdata(self.markequipmentstate.markingent.teammarkedfor, "players");
          vehicle_compass::function_f43158fa5698deb9(self.markequipmentstate.markingent, players);
        }

        self.markequipmentstate.markedents[markindex] = self.markequipmentstate.markingent;
        self.markequipmentstate.markedentindex = (markindex + 1) % 999;

        if(!arraycontains(self.markequipmentstate.pastmarkedents, self.markequipmentstate.markingent)) {
          killstreaks::givescoreformarktarget(1);
          self.markequipmentstate.pastmarkedents[self.markequipmentstate.pastmarkedentindex] = self.markequipmentstate.markingent;
          self.markequipmentstate.pastmarkedentindex++;
        } else {
          killstreaks::givescoreformarktarget(0);
        }

        thread unmarkafterduration(self.markequipmentstate.markingent);
        break;
      }
    }

    lasttime = currenttime;
    waitframe();
  }

  if(!self.ishacking) {
    self setclientomnvar("ui_securing", 0);
    self setclientomnvar("ui_securing_progress", 0);
  }

  self.markequipmentstate.markingent = undefined;
  self.markequipmentstate.markingtime = 0;
}

function unmarkafterduration(markedent) {
  level endon(#"game_ended");
  self endon(#"mark_equip_ended");
  self endon("unmarkEnt_" + self getentitynumber());
  markedent endon(#"death");
  timeoutduration = getdvarint(@ "perk_mark_equipment_duration");
  utility::waittill_any_timeout_no_endon_death(timeoutduration, "disconnect");
  unmarkent(markedent);
}

function unmarkent(markedent) {
  markedent filterinplayermarks(undefined);

  if(isDefined(markedent.teammarkedfor)) {
    if(level.teambased && vehicle_compass::instance_is_registered(markedent)) {
      players = teams::getteamdata(markedent.teammarkedfor, "players");
      vehicle_compass::function_f43158fa5698deb9(markedent, players);
    }

    markedent.teammarkedfor = undefined;
  }

  if(isDefined(self)) {
    self.markequipmentstate.markedents = arrayremove(self.markequipmentstate.markedents, markedent);
    markedent notify("unmarkEnt_" + self getentitynumber());
  }
}

function setmarkequipment() {
  if(!level.teambased) {
    return;
  }

  self enabletargetmarks();
  thread markequipment_monitorlook();
}

function unsetmarkequipment() {
  if(!level.teambased) {
    return;
  }

  if(isDefined(self.markequipmentstate)) {
    foreach(ent in self.markequipmentstate.markedents) {
      if(isDefined(ent)) {
        unmarkent(ent);
      }
    }
  }

  self.markequipmentstate = undefined;
  self disabletargetmarks();
  self notify(#"mark_equip_ended");
}

function getchildoutlineents(ent) {
  if(!isDefined(ent)) {
    return [];
  }

  if(!isDefined(ent.childoutlineents)) {
    return [ent];
  }

  return ent.childoutlineents;
}

function outlinehelper_getallplayers(ent, outlinedata) {
  return level.players;
}

function outlinehelper_validplayer(player) {
  return true;
}

function outlinehelper_verifydata(outlinedata) {
  assert(isDefined(outlinedata));

  if(!isDefined(outlinedata.getplayers)) {
    outlinedata.getplayers = &outlinehelper_getallplayers;
  }

  if(!isDefined(outlinedata.validplayer)) {
    outlinedata.validplayer = &outlinehelper_validplayer;
  }

  if(!isDefined(outlinedata.hudoutlineassetname)) {
    outlinedata.hudoutlineassetname = "spotter_notarget";
  }

  if(!isDefined(outlinedata.prioritygroup)) {
    outlinedata.prioritygroup = "perk";
  }

  if(!isDefined(outlinedata.waittime)) {
    outlinedata.waittime = 0.1;
  }
}

function outlinehelper_updateentityoutline(ent) {
  if(isDefined(ent)) {
    entitynum = ent getentitynumber();
    outlinehelper_disableentityoutline(entitynum);
    outlinehelper_enableentityoutline(ent);
  }
}

function outlinehelper_enableentityoutline(ent) {
  if(!isDefined(ent)) {
    return;
  }

  entitynum = ent getentitynumber();
  entitydata = self.entityoutlines[entitynum];

  if(isDefined(entitydata)) {
    return;
  }

  outlinedata = undefined;

  if(self entitymarkfilteredin(ent)) {
    outlinedata = spawnStruct();
    outlinedata.prioritygroup = "perk_superior";
    outlinedata.hudoutlineassetname = "spotter_target";
    outlinehelper_verifydata(outlinedata);
  }

  bundle = self.var_f547ec965235d71a ?? level.perkbundles[level.gamemodebundle.var_82a98650f6df937e];
  ismarked = self entitymarkfilteredin(ent);

  if(self entityhasmark(#"air_killstreak", ent)) {
    if(!isDefined(ent.model)) {
      return;
    }

    outlinedata = spawnStruct();

    if(ismarked) {
      outlinedata.prioritygroup = "perk_superior";
      outlinedata.hudoutlineassetname = bundle.var_b23a22e7faf06c32 ?? "spotter_target_killstreak_air";
    } else {
      outlinedata.prioritygroup = "perk";
      outlinedata.hudoutlineassetname = bundle.var_af90df32a92766cd ?? "spotter_notarget_killstreak_air";
    }

    outlinehelper_verifydata(outlinedata);
  } else if(self entityhasmark(#"killstreak", ent)) {
    if(!isDefined(ent.model)) {
      return;
    }

    outlinedata = spawnStruct();

    if(ismarked) {
      outlinedata.prioritygroup = "perk_superior";
      outlinedata.hudoutlineassetname = bundle.var_c6cabf9b368038db ?? "spotter_target_killstreak";
    } else {
      outlinedata.prioritygroup = "perk";
      outlinedata.hudoutlineassetname = bundle.var_d0e792802af67048 ?? "spotter_notarget_killstreak";
    }

    outlinehelper_verifydata(outlinedata);
  } else if(self entityhasmark(#"equipment", ent)) {
    outlinedata = spawnStruct();

    if(ismarked) {
      outlinedata.prioritygroup = "perk_superior";
      outlinedata.hudoutlineassetname = bundle.var_6086d3a2d535eb59 ?? "spotter_target_equipment";
    } else {
      outlinedata.prioritygroup = "perk";
      outlinedata.hudoutlineassetname = bundle.var_b5f2b371930434fa ?? "spotter_notarget_equipment";
    }

    outlinehelper_verifydata(outlinedata);
  }

  if(isDefined(outlinedata)) {
    if(outlinedata.prioritygroup) {
      outlinedata.prioritygroup = getxhash(outlinedata.prioritygroup);
    }

    entitydata = spawnStruct();
    self.entityoutlines[entitynum] = entitydata;
    entitydata.list = [];
    entitydata.ent = ent;
    childents = getchildoutlineents(ent);

    foreach(child in childents) {
      child outline::hudoutline_add_channel_internal(outlinedata.prioritygroup, outline::outlineprioritygroupmap(outlinedata.prioritygroup), outlinedata.hudoutlineassetname);
      entoutlineid = outline::outlineenableforplayer(child, self, outlinedata.hudoutlineassetname, outlinedata.prioritygroup);
      outline = spawnStruct();
      outline.ent = child;
      outline.id = entoutlineid;
      childnum = child getentitynumber();
      entitydata.list[childnum] = outline;
      params = {
        #targetent: entitydata.ent, #var_c51019672dba8767: self
      };
      callback::callback(#"hash_e8b4ec317feca9a8", params);
    }
  }
}

function outlinehelper_disableentityoutline(entnum) {
  if(isDefined(entnum)) {
    entitydata = self.entityoutlines[entnum];

    if(isDefined(entitydata)) {
      foreach(outline in entitydata.list) {
        outline::outlinedisable(outline.id, outline.ent);
      }

      self.entityoutlines[entnum] = undefined;
    }
  }
}

function markedentities_removeentsbyindex(entarray, var_c2e0e7a4aa9c1eda) {
  resultarray = [];

  foreach(ent in entarray) {
    if(!isDefined(ent)) {
      continue;
    }

    entnum = ent getentitynumber();

    if(!arraycontains(var_c2e0e7a4aa9c1eda, entnum)) {
      resultarray[resultarray.size] = ent;
    }
  }

  return resultarray;
}

function markedentities_think() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self.entityoutlines = [];

  while(true) {
    self waittill(#"marks_changed", var_ce9009fa10727dba, var_86c56dba059eb666, var_1ee03bf8ec82dfac);

    if(isDefined(var_ce9009fa10727dba)) {
      foreach(var_9feb6f37ba459731 in var_ce9009fa10727dba) {
        outlinehelper_disableentityoutline(var_9feb6f37ba459731);
      }

      if(isDefined(self.markequipmentstate)) {
        self.markequipmentstate.markedents = markedentities_removeentsbyindex(self.markequipmentstate.markedents, var_ce9009fa10727dba);

        if(self.markequipmentstate.markedentindex > self.markequipmentstate.markedents.size) {
          self.markequipmentstate.markedentindex = self.markequipmentstate.markedents.size;
        }
      }
    }

    if(isDefined(var_86c56dba059eb666)) {
      foreach(var_7b03a5520ebd2d3d in var_86c56dba059eb666) {
        outlinehelper_disableentityoutline(var_7b03a5520ebd2d3d);
      }
    }

    if(isDefined(var_1ee03bf8ec82dfac)) {
      foreach(addedent in var_1ee03bf8ec82dfac) {
        outlinehelper_enableentityoutline(addedent);
      }
    }
  }
}

function setbettermissionrewards() {}

function unsetbettermissionrewards() {}

function setspecialistbonus() {
  if(!isbrgamemode()) {
    self setclientomnvar("ui_specialist_bonus_active", 1);
  }
}

function unsetspecialistbonus() {
  if(!isbrgamemode()) {
    self setclientomnvar("ui_specialist_bonus_active", 0);
  }
}

function setthirdpersonmode() {
  self.perkthirdperson = 1;
  class::setthirdpersonview();
}

function function_1a8b6c7b9a39972() {
  self.perkthirdperson = undefined;

  if(!level.gameended) {
    class::setthirdpersonview();
  }
}

function function_ae308b39bd0dafc2() {
  self notify(#"Undying");
  self.undying = 1;
}

function function_6c1008d4bb9541() {
  self notify(#"hash_57c7473e6cac95f4");
  self.undying = undefined;
}

function function_bb928106e5c3938d() {
  self setclientomnvar("ui_overcharge", 2);
}

function function_eefdec13a604ef48() {
  self setclientomnvar("ui_overcharge", 0);
}

function setarmored() {
  thread function_9d38ed5c13aaaada();
}

function unsetarmored() {}

function function_9d38ed5c13aaaada() {
  self endon(#"death_or_disconnect");
  waitframe();
  armor::givestartingarmor(50, 1);
}

function function_2c76c64834f172ac(perk) {
  if(!level.var_9666d7b4fb6ff13) {
    return;
  }

  switch (perk) {
    case #"hash_53b0051b1bb90222":
      function_bfc964d58208e7e3();
      break;
    case #"hash_f3b391e08ecec3c1":
      function_b26e026be0d02c0e();
      break;
  }
}

function function_a8f6f4b741b7d9ec() {
  super = supers_mp::getcurrentsuper();

  if(!isDefined(super)) {
    return false;
  }

  if(!isDefined(super.basepoints)) {
    return false;
  }

  if(!isDefined(super.extrapoints)) {
    return false;
  }

  if(!isDefined(super.staticdata.pointsneeded)) {
    return false;
  }

  return true;
}

function function_bfc964d58208e7e3() {
  if(!function_a8f6f4b741b7d9ec()) {
    return;
  }

  currentpoints = supers_mp::issuperready() || supers_mp::issuperinuse() ? supers_mp::getsuperpointsneeded() : supers_mp::getcurrentsuperpoints();
  maxpoints = supers_mp::getsuperpointsneeded();
  supers_mp::givesuperpoints(supers_mp::getsuperpointsneeded());
  self.overclockcharge = clamp(currentpoints, 0, maxpoints);

  if(!isDefined(self.var_ad3d5ed8f39cd225)) {
    self.var_ad3d5ed8f39cd225 = 1;
  }

  self.var_ad3d5ed8f39cd225 += 1;
}

function function_b26e026be0d02c0e() {
  triggerportableradarping(self.origin, self, 3000, 3000);
}

function function_d528d96ec5dc040() {
  self.pers["hasEarnedHardlineStreak"] = 0;
  killstreaks::givestreakpoints(#"perk_package_activate", 3, 0);
}

function function_4be34403fbdf958a() {
  equipment = self getweaponslistoffhands();

  foreach(item in equipment) {
    self givemaxammo(item);
  }
}

function function_2ef7527009eba08() {
  killstreaks::awardkillstreak("scrambler_drone_guard", "other");
}

function function_f82fcdb61151a80f() {
  playertargets = utility::function_1b1340a94b43b874(self.origin, 3000);
  outlinedata = snapshot_grenade::snapshot_grenade_createoutlinedata(self, self.origin);

  foreach(player in playertargets) {
    if(!player::isreallyalive(player)) {
      continue;
    }

    if(!player_utility::playersareenemies(self, player)) {
      continue;
    }

    snapshot_grenade::snapshot_grenade_applysnapshot(player, self, outlinedata, 2500, 1);
  }
}

function function_4190421520933e95() {
  if(isDefined(self.perks["specialty_armored"]) && self getammocount("bandage_br") < 1) {
    armor::function_164c824617d7e8d7(1);
  }
}

function setanteup() {
  self notify(#"hash_4747242a38af6a00");
  self endon(#"hash_4747242a38af6a00");
  self endon(#"death_or_disconnect");

  if(self.gettingloadout) {
    self waittill(#"giveloadout");
  }

  if(self.var_55a786dd61f7ab08) {
    return;
  }

  bundle = level.perkbundles["specialty_ante_up"];
  points = bundle.var_e22a02bc263271f7 ?? 0;
  waitframe();
  killstreaks::givestreakpoints("perk", 0, points);
  self.var_55a786dd61f7ab08 = 1;
}

function unsetanteup() {
  bundle = level.perkbundles["specialty_ante_up"];
  points = bundle.var_e22a02bc263271f7 ?? 0;

  if(self.var_55a786dd61f7ab08 && isDefined(self.streakpoints)) {
    params = {
      #scorepoints: -1 * points, #killpoints: 0, #type: "perk"};
    callback::callback(#"hash_62785a5e7e758499", params);
    killstreaks::setstreakpoints(self.streakpoints - points);
    killstreaks::updatestreakmeterui();
    self.var_55a786dd61f7ab08 = 0;
  }
}

function setcombatmedic() {
  self.var_5244874f5ae962e0 = 0;
}

function unsetcombatmedic() {
  self.var_5244874f5ae962e0 = undefined;
}

function function_dbb41248e5cce834() {
  thread function_41204405ee6bdb16();
}

function function_d84740731971dc17() {
  self notify(#"hash_27fb0cb7d5750a2b");

  if(self.var_2cde182e1c9a34ac.size > 0) {
    trackingarray = self.var_2cde182e1c9a34ac;
    self.var_2cde182e1c9a34ac = [];

    foreach(player in trackingarray) {
      player notify(#"disable_high_gain_effect");
    }
  }
}

function function_41204405ee6bdb16() {
  self endon(#"disconnect");
  self endon(#"hash_27fb0cb7d5750a2b");
  level endon(#"game_ended");

  if(!isDefined(self.var_2cde182e1c9a34ac)) {
    self.var_2cde182e1c9a34ac = [];
  }

  if(!level.teambased) {
    return;
  }

  var_2c5c44f5f4f8608a = isDefined(self.perks["specialty_cct_vest"]);

  while(true) {
    if(!player::isreallyalive(self)) {
      if(self.var_2cde182e1c9a34ac.size > 0) {
        trackingarray = self.var_2cde182e1c9a34ac;
        self.var_2cde182e1c9a34ac = [];

        foreach(player in trackingarray) {
          player notify(#"disable_high_gain_effect");
        }
      }

      wait 0.2;
      continue;
    }

    trackingarray = self.var_2cde182e1c9a34ac;
    targetallies = getplayersinradius(self.origin, 700, undefined, undefined, self, self.team);
    self.var_2cde182e1c9a34ac = targetallies;
    var_22529fed5740c96e = var_2c5c44f5f4f8608a;

    foreach(player in trackingarray) {
      if(!isDefined(player)) {
        continue;
      }

      if(arraycontains(targetallies, player)) {
        continue;
      }

      player notify(#"disable_high_gain_effect");
    }

    foreach(player in targetallies) {
      if(!isDefined(player)) {
        continue;
      }

      if(!var_22529fed5740c96e && isDefined(player.perks["specialty_cct_vest"])) {
        var_22529fed5740c96e = 1;
      }

      if(arraycontains(trackingarray, player)) {
        continue;
      }

      if(!isDefined(player.perks["specialty_high_gain_antenna"]) && !isDefined(player.perks["specialty_cct_vest"])) {
        player perk::giveperk("specialty_expanded_minimap");
      }

      player thread function_544740880d076a08(self);
    }

    self.var_3a737d2301b7e897 = var_22529fed5740c96e;

    foreach(player in targetallies) {
      var_df8628de8a2f1527 = isDefined(player.perks["specialty_acousticSensor"]);
      var_254c5e6858061fb9 = isDefined(player.perks["specialty_cct_vest"]);

      if(var_22529fed5740c96e && !var_df8628de8a2f1527) {
        player perk::giveperk("specialty_acousticSensor");
        continue;
      }

      if(!var_22529fed5740c96e && var_df8628de8a2f1527 && !var_254c5e6858061fb9) {
        player perk::removeperk("specialty_acousticSensor");
      }
    }

    wait 0.2;
  }
}

function function_75c3783d2f6770a(equipment) {
  if(!isDefined(self.var_c9c85537b8609fa6)) {
    self.var_c9c85537b8609fa6 = [];
  }

  self.var_c9c85537b8609fa6 = arraycombineunique(self.var_c9c85537b8609fa6, [equipment]);

  if(!isDefined(self.var_7eca6c66e513b2dd["specialty_signal_jammer"])) {
    return;
  }

  foreach(player in self.var_7eca6c66e513b2dd["specialty_signal_jammer"]) {
    objidpoolmanager::objective_playermask_addshowplayer(equipment.var_c05dbdb50625d58, player);
  }
}

function function_50c792db42de8362(equipment) {
  if(isDefined(self.var_c9c85537b8609fa6) && isDefined(equipment)) {
    self.var_c9c85537b8609fa6 = arrayremove(self.var_c9c85537b8609fa6, equipment);
  }

  if(!isDefined(self.var_7eca6c66e513b2dd["specialty_signal_jammer"])) {
    return;
  }

  foreach(player in self.var_7eca6c66e513b2dd["specialty_signal_jammer"]) {
    if(isDefined(equipment) && isDefined(equipment.var_c05dbdb50625d58)) {
      objidpoolmanager::objective_playermask_hidefrom(equipment.var_c05dbdb50625d58, player);
    }
  }
}

function function_8b22ba7733b2676b(var_c9aa39fc83b96db8) {
  if(!isDefined(self.var_c9c85537b8609fa6)) {
    return;
  }

  foreach(equipment in self.var_c9c85537b8609fa6) {
    if(isDefined(equipment) && isDefined(equipment.var_c05dbdb50625d58)) {
      objidpoolmanager::objective_playermask_addshowplayer(equipment.var_c05dbdb50625d58, var_c9aa39fc83b96db8);
    }
  }
}

function function_afc2673c79c65116(equipmentlist) {
  if(!isDefined(equipmentlist)) {
    return;
  }

  foreach(equipment in equipmentlist) {
    if(isDefined(equipment) && isDefined(equipment.var_c05dbdb50625d58)) {
      objidpoolmanager::objective_playermask_hidefrom(equipment.var_c05dbdb50625d58, self);
    }
  }
}

function function_544740880d076a08(sourceplayer) {
  self notify(#"hash_29f1d707ab96e5b1");
  self endon(#"hash_29f1d707ab96e5b1");

  if(!isDefined(self)) {
    return;
  }

  if(!isDefined(self.var_445522ad710f05c5)) {
    self.var_445522ad710f05c5 = [];
  }

  self.var_445522ad710f05c5[self.var_445522ad710f05c5.size] = sourceplayer;
  var_2c5c44f5f4f8608a = isDefined(self.perks["specialty_cct_vest"]);
  var_10f2855fc22a8bec = isDefined(self.perks["specialty_high_gain_antenna"]);

  while(true) {
    result = utility::waittill_any_return("death_or_disconnect", "disable_high_gain_effect");

    if(!isDefined(self)) {
      return;
    }

    if(!isDefined(result) || result == "death_or_disconnect") {
      if(!var_2c5c44f5f4f8608a && !var_10f2855fc22a8bec) {
        perk::removeperk("specialty_expanded_minimap");
      }

      if(!var_2c5c44f5f4f8608a) {
        perk::removeperk("specialty_acousticSensor");
      }

      self.var_445522ad710f05c5 = [];
      return;
    }

    if(result == "disable_high_gain_effect") {
      var_f786e84ae75e86f6 = 0;

      if(self.var_445522ad710f05c5.size == 1) {
        if(!var_2c5c44f5f4f8608a && !var_10f2855fc22a8bec) {
          perk::removeperk("specialty_expanded_minimap");
        }

        if(!var_2c5c44f5f4f8608a) {
          perk::removeperk("specialty_acousticSensor");
        }

        self.var_445522ad710f05c5 = [];
        return;
      }

      if(isDefined(self) && isDefined(self.var_2cde182e1c9a34ac)) {
        foreach(player in self.var_445522ad710f05c5) {
          if(!(isDefined(player) && isDefined(player.var_2cde182e1c9a34ac))) {
            continue;
          }

          if(arraycontains(player.var_2cde182e1c9a34ac, self) && isalive(player)) {
            if(player.var_3a737d2301b7e897) {
              var_f786e84ae75e86f6 = 1;
            }

            continue;
          }

          self.var_445522ad710f05c5 = arrayremove(self.var_445522ad710f05c5, player);
        }

        if(self.var_445522ad710f05c5.size == 0) {
          if(!var_2c5c44f5f4f8608a && !var_10f2855fc22a8bec) {
            perk::removeperk("specialty_expanded_minimap");
          }

          if(!var_2c5c44f5f4f8608a) {
            perk::removeperk("specialty_acousticSensor");
          }

          return;
        }

        if(!var_f786e84ae75e86f6 && !var_2c5c44f5f4f8608a && isDefined(self.perks["specialty_acousticSensor"])) {
          perk::removeperk("specialty_acousticSensor");
        }
      }
    }
  }
}

function function_9e794e825273081a() {
  if(getdvarint(@ "hash_a93a2419d7580413", 0) == 1) {
    return;
  }

  self.var_9a75394b90838539 = 0;
  self.var_60064ae1b00374a7 = 0;
  function_88b7e96ae06e67dd(0);
  function_332870c27adf18fb(0);
  playernum = self getentitynumber();
  level.lrdetector_players[playernum] = self;
  self.var_f3ec703c3d489cc4 = [];
}

function function_d623c365387b9533() {
  thread function_a49986b8d958739b();
}

function function_a49986b8d958739b() {
  self endon(#"disconnect");
  self.var_9a75394b90838539 = undefined;
  self.var_60064ae1b00374a7 = undefined;
  self.var_35237295ff45cabf = undefined;
  self.var_f3ec703c3d489cc4 = undefined;
  self.var_62ec24b9b4ae896f = undefined;
  self notify(#"hash_d8937c4ed2d8d269");
  playernum = self getentitynumber();
  level.lrdetector_players[playernum] = undefined;
  waitframe();
  function_88b7e96ae06e67dd(0);
  function_332870c27adf18fb(0);
}

function function_5edc18f34bbe0c42() {
  playernum = self getentitynumber();
  level.var_8281381596f65917[playernum] = self;
  level.delayminetime = 1.6;
  function_5d1ebac53638d86f(0);
}

function function_7df010d16458562f() {
  playernum = self getentitynumber();
  level.var_8281381596f65917[playernum] = undefined;
  function_5d1ebac53638d86f(0);
}

function function_a38118f90c3fdb8() {
  if(!isDefined(self.var_8f4684cdf987fd02)) {
    self.var_8f4684cdf987fd02 = 1;
    return;
  }

  self.var_8f4684cdf987fd02 += 1;
}

function function_20920d82ddd7f555() {
  if(!isDefined(self.var_8f4684cdf987fd02)) {
    return;
  }

  if(self.var_8f4684cdf987fd02 > 1) {
    self.var_8f4684cdf987fd02 -= 1;
    return;
  }

  self.var_8f4684cdf987fd02 = undefined;
}

function function_a682fbbdf1856e15(pickupent, fromkiosk, var_6432f32bb6fece8b, backpackequip) {
  var_846fe83b2ae66e94 = armor::function_7cab715322b410f3();
  var_a8cace2fa46c6fd9 = level.var_1bfbe247e8d32b1b;
  maxarmoramount = self.maxarmorhealth;

  if(pickupent.count > 0 && var_846fe83b2ae66e94 < maxarmoramount) {
    var_b5a4926a67303be2 = 0;
    var_aa9dc5dc49206268 = maxarmoramount - var_846fe83b2ae66e94;

    if(var_aa9dc5dc49206268 <= var_a8cace2fa46c6fd9) {
      var_b5a4926a67303be2 = 1;
    } else {
      var_b5a4926a67303be2 = ceil(var_aa9dc5dc49206268 / var_a8cace2fa46c6fd9);
    }

    if(var_b5a4926a67303be2 == pickupent.count) {
      pickupent.count = 0;
      armor::setarmorhealth(maxarmoramount);
      return 0;
    } else if(var_b5a4926a67303be2 < pickupent.count) {
      pickupent.count -= var_b5a4926a67303be2;
      armor::setarmorhealth(maxarmoramount);
      pickupremains = br_pickups::takeequipmentpickup(pickupent, fromkiosk, var_6432f32bb6fece8b, backpackequip);
      return pickupremains;
    } else {
      newarmoramount = min(pickupent.count * var_a8cace2fa46c6fd9, maxarmoramount);
      pickupent.count = 0;
      armor::setarmorhealth(newarmoramount);
      return 0;
    }

    return;
  }

  pickupremains = br_pickups::takeequipmentpickup(pickupent, fromkiosk, var_6432f32bb6fece8b, backpackequip);
  return pickupremains;
}

function function_4cd566e687b2f810(armor) {
  var_846fe83b2ae66e94 = armor::function_7cab715322b410f3();
  var_a8cace2fa46c6fd9 = level.var_1bfbe247e8d32b1b;
  maxarmoramount = self.maxarmorhealth;

  if(var_846fe83b2ae66e94 < maxarmoramount) {
    var_b5a4926a67303be2 = 0;
    var_aa9dc5dc49206268 = maxarmoramount - var_846fe83b2ae66e94;

    if(var_aa9dc5dc49206268 <= var_a8cace2fa46c6fd9) {
      var_b5a4926a67303be2 = 1;
    } else {
      var_b5a4926a67303be2 = ceil(var_aa9dc5dc49206268 / var_a8cace2fa46c6fd9);
    }

    if(var_b5a4926a67303be2 == 1) {
      armor::setarmorhealth(maxarmoramount);
      return true;
    } else {
      newarmoramount = min(var_a8cace2fa46c6fd9, maxarmoramount);
      armor::setarmorhealth(newarmoramount);
      return true;
    }
  }

  return false;
}

function setdurability() {
  healthscale = getdvarfloat(@ "hash_295c99a0f67c5f7d", 1.5);
  self.maxhealth = int(healthscale * getdvarfloat(@ "scr_player_maxhealth", 150));
  self.health = self.maxhealth;
}

function unsetdurability() {
  self.maxhealth = getdvarfloat(@ "scr_player_maxhealth", 150);
}

function function_edf5139edc2c71a8() {
  speedboost = getdvarfloat(@ "hash_94084550cb0f64e7", 2);
  self.var_54ae9e78b6a23b31 = self.movespeedscaler;
  self.movespeedscaler = speedboost;
  common::function_a0f5c85d465c5f0a("moveSpeedScaler", self.movespeedscaler - 1);
  weapons::updatemovespeedscale();
}

function function_999d7a81dd28c86d() {
  self.movespeedscaler = self.var_54ae9e78b6a23b31;
  common::function_a0f5c85d465c5f0a("moveSpeedScaler", self.var_54ae9e78b6a23b31 - 1);
  self.var_54ae9e78b6a23b31 = undefined;
  weapons::updatemovespeedscale();
}

function setoverwatch() {
  self.radarshowenemydirection = 1;
}

function unsetoverwatch() {
  if(isDefined(level.activeadvanceduavs)) {
    if(level.var_f3d1cde89907a07a && level.activeadvanceduavs[self.sessionsquadid] > 0) {
      return;
    } else if(level.activeadvanceduavs[self.team] > 0) {
      return;
    }
  }

  self.radarshowenemydirection = 0;
}

function function_ad8c1836182c9fd4() {
  self setgrenadethrowscale(1.15);
}

function function_753de29c5a277a37() {
  self setgrenadethrowscale(1);
}

function function_72fbe49594529b4a() {}

function function_a43e4b2108c33369() {}

function function_271ba0f1374e2e9c() {
  self.radarshowenemydirection = 1;

  if(game_utility::getgametype() == "dmz") {
    level thread overlord::function_e4b131025a62a0f9(self);
  }
}

function function_854fff275d22cb93() {
  if(!(isDefined(self) && isDefined(self.team))) {
    return 0;
  }

  if(game_utility::getgametype() == "dmz") {
    self notify(#"hash_93c1e3a2e9da1586");
  }

  if(level.var_f3d1cde89907a07a && level.activeadvanceduavs[self.sessionsquadid] > 0) {
    return;
  } else if(level.activeadvanceduavs[self.team] > 0) {
    return;
  }

  self.radarshowenemydirection = 0;
}

function function_454a06381c946fbb() {
  self.hasplatepouch = 1;
}

function function_4217611c148026a6() {
  self.hasplatepouch = 0;
}

function function_6dca985c6d9e4107() {
  talking_gun::talkinggun_removeplayer(self);
}

function function_36736e40b14d6fa6() {
  if(!getdvarint(@ "hash_18bf04d5c5766462")) {
    return;
  }

  talking_gun::function_7240e492db43ecc3(self, "announcer");
}

function function_36736d40b14d6d73() {
  if(!getdvarint(@ "hash_18bf04d5c5766462")) {
    return;
  }

  talking_gun::function_7240e492db43ecc3(self, "robot");
}

function function_36736c40b14d6b40() {
  if(!getdvarint(@ "hash_18bf04d5c5766462")) {
    return;
  }

  talking_gun::function_7240e492db43ecc3(self, "hypeman");
}

function function_36737340b14d7aa5() {
  if(!getdvarint(@ "hash_18bf04d5c5766462")) {
    return;
  }

  talking_gun::function_7240e492db43ecc3(self, "blackcell");
}

function function_6b2a299d4c0ef3c6() {
  talking_gun::function_7240e492db43ecc3(self, "announcer");
}

function function_db94b7f360ebac2d() {
  talking_gun::function_7240e492db43ecc3(self, "robot");
}

function function_17340d217eb1c8ad() {
  utility::callsharedfunc(#"hash_96bc6b58afcce2b", #"hash_d68f2d06fb5e63e9", self);
}

function function_90048b4936a8e84c() {
  utility::callsharedfunc(#"hash_96bc6b58afcce2b", #"hash_fd50b15c572cd0d8", self);
}

function function_f1a5673802636efb() {
  thread function_66c03efcded2baed();
}

function function_66c03efcded2baed() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_412bc3b804d90f1f");

  while(true) {
    if(self getcurrentweaponclipammo() == 1) {
      self.var_1d1e022a5aa5050b = 1;
    } else {
      self.var_1d1e022a5aa5050b = undefined;
    }

    self waittill(#"hash_ef47b53296157ce6");
  }
}

function function_96e5b4a1a159c7c2() {
  self notify(#"hash_412bc3b804d90f1f");
  self.var_1d1e022a5aa5050b = undefined;
}

function function_fcb31d30cc592200() {
  self setsuit("rex_divefire");
}

function function_52db86667efca3f9() {
  self setsuit(utility::function_f825237e0eda5adf());
}

function function_451bb0f2335700f7() {
  if(utility::issharedfuncdefined(#"hash_46c2e75432389c82", #"hash_cde5178393ac7618")) {
    self[[utility::getsharedfunc(#"hash_46c2e75432389c82", #"hash_cde5178393ac7618")]]();
  }
}

function function_214dadcb1c3f25a4() {
  if(utility::issharedfuncdefined(#"hash_46c2e75432389c82", #"hash_a3e103d57872e771")) {
    self[[utility::getsharedfunc(#"hash_46c2e75432389c82", #"hash_a3e103d57872e771")]]();
  }
}

function function_343e6628f48d83ce() {
  val::set("heavySniper", "jog", 0);
}

function function_66423ea5dee68a31() {
  self notify(#"hash_7d30d713cb918c55");
  val::set("heavySniper", "jog", 1);
}

function function_fe4bee78e7a77d39() {
  val::set("heavyLauncher", "jog", 0);
}

function function_90071494daf5b7de() {
  val::set("heavyLauncher", "jog", 1);
}

function function_50867caa9ef245ea() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_7d30d713cb918c55");

  while(true) {
    self waittill(#"weapon_fired");
    ads = self playerads();
    stance = self getstance();

    if(ads < 1 && stance != "prone") {
      var_8c9dcf116b7c52f6 = 22 * (1 - ads);

      if(stance == "crouch") {
        var_8c9dcf116b7c52f6 *= 0.5;
      }

      var_419293d4216a28e = getframeduration() / 490 * var_8c9dcf116b7c52f6;
      var_d2a5858d74987653 = getframeduration() / 10 * var_8c9dcf116b7c52f6;
      var_ea1c43d651ee2e5e = self getplayerangles(1);
      var_cecd7b799e179dd = -1 * anglesToForward(var_ea1c43d651ee2e5e);

      for(mag = 0; mag < var_8c9dcf116b7c52f6; mag = min(mag, var_8c9dcf116b7c52f6)) {
        self pushplayervector(var_cecd7b799e179dd * mag, 0);
        waitframe();
        mag += var_d2a5858d74987653;
      }

      while(mag > 0) {
        self pushplayervector(var_cecd7b799e179dd * mag, 0);
        waitframe();
        mag -= var_419293d4216a28e;
      }

      self pushplayervector((0, 0, 0), 0);
    }
  }
}

function function_ea485d50f776b740() {
  if(isstring(level.nvgvisionsetoverride)) {
    visionsetnight(level.nvgvisionsetoverride);
  } else {
    self visionsetnightforplayer(function_31cc474e01dd8f5d());
    self visionsetthermalforplayer("flir_2_color_gradient");
  }

  if(!isDefined(self.pers["killstreak_forcedNVGOff"])) {
    self.pers["killstreak_forcedNVGOff"] = 0;
  }

  thread function_922817bf86d02352(0);
  thread function_7e6a077e167989f8(2);
  self notifyonplayercommand("nods_button_down", "+usereload");
  self notifyonplayercommand("nods_button_up", "-usereload");
  self notifyonplayercommand("nods_kbm_button", "nightvision");
  thread function_f32c648e4a2aae8f();
}

function function_b6c959571b502ac1() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self notify(#"hash_d4821308748ca0d8");
  self notifyonplayercommandremove("nods_button_down", "+usereload");
  self notifyonplayercommandremove("nods_button_up", "-usereload");
  self notifyonplayercommandremove("nods_kbm_button", "nightvision");

  if(self.pers["useNVG"]) {
    wait 1;
    function_f7f9525ed9be4022();
  }
}

function function_31cc474e01dd8f5d() {
  value = getdvarint(@ "hash_35d51fe231a93ba9", 0);
  visionset = undefined;

  switch (value) {
    case 0:
      visionset = "nvg_base_mp";
      break;
    case 1:
      visionset = "flir_2_color_gradient";
      break;
    case 2:
      visionset = "nvg_base_color_nods_jup_test";
      break;
    case 3:
      visionset = "nvg_base_color_nods_jup_test_02";
      break;
    case 4:
      visionset = "nvg_base_color_nods_jup_test_03";
      break;
    case 5:
      visionset = "nvg_base_color_nods_jup_test_04";
      break;
    case 6:
      visionset = "nvg_base_color_nods_jup_test_05";
      break;
    default:
      visionset = "nvg_base_mp";
      break;
  }

  return visionset;
}

function function_f32c648e4a2aae8f() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_d4821308748ca0d8");

  while(true) {
    result = utility::waittill_any_return("nods_button_down", "nods_kbm_button");

    if(result == "nods_kbm_button" && !self usinggamepad()) {
      function_f7f9525ed9be4022();
      wait 1;
      continue;
    }

    if(result == "nods_button_down") {
      result = utility::waittill_any_timeout(0.5, "nods_button_up");
    }

    if(result != "nods_button_up") {
      function_f7f9525ed9be4022();
      wait 1;
    }
  }
}

function function_f7f9525ed9be4022() {
  if(self isonladder() || self ishanging() || self isthrowinggrenade()) {
    return;
  }

  if(isstring(level.nvgvisionsetoverride)) {
    visionsetnight(level.nvgvisionsetoverride);
  } else {
    self visionsetnightforplayer(function_31cc474e01dd8f5d());
    self visionsetthermalforplayer("flir_2_color_gradient");
  }

  var_2e457eb143d675a8 = getdvarint(@ "hash_787fb71bbd471c11", 3);

  if(self.pers["useNVG"]) {
    self notify(#"hash_789a752956b97dc2");

    if(var_2e457eb143d675a8 == 0 || var_2e457eb143d675a8 == 3) {
      self nightvisionviewoff();
      thread function_922817bf86d02352(0);

      if(var_2e457eb143d675a8 == 3) {
        thread function_c005e75a5eb656db(0.5);
      }
    } else if(var_2e457eb143d675a8 == 1) {
      player_utility::setthermalvision(0);
    }

    function_d027c8a5f08a645e();
    return;
  }

  thread function_a201e3a0b05f6a62();

  if(var_2e457eb143d675a8 == 0 || var_2e457eb143d675a8 == 3) {
    self nightvisionviewon();
    thread function_922817bf86d02352(1);

    if(var_2e457eb143d675a8 == 3) {
      thread nods_outlineplayers(0.6);
    }
  } else if(var_2e457eb143d675a8 == 1) {
    player_utility::setthermalvision(1, 12, 1000);
  }

  function_d027c8a5f08a645e();
}

function function_d027c8a5f08a645e() {
  if(!self.pers["useNVG"]) {
    self.pers["useNVG"] = 1;
    return;
  }

  if(self.pers["useNVG"] && !self.pers["killstreak_forcedNVGOff"]) {
    self.pers["useNVG"] = 0;
  }
}

function function_7e6a077e167989f8(delay, var_e5a4783c00385874) {
  if(!game["flags"]["prematch_done"]) {
    flags::gameflagwait("prematch_done");
  }

  wait delay;
  time = 4;

  if(isDefined(var_e5a4783c00385874) && (isint(var_e5a4783c00385874) || isfloat(var_e5a4783c00385874))) {
    time = var_e5a4783c00385874;
  }

  if(self usinggamepad()) {
    thread print::tutorialprint(&"jup_perks/nods_press_to_use", time);
    return;
  }

  thread print::tutorialprint(&"jup_perks/nods_press_to_use_kb", time);
}

function function_a201e3a0b05f6a62() {
  self endon(#"hash_789a752956b97dc2");
  self waittill(#"death_or_disconnect");
  self notify(#"hash_2ecb63dc4b3e862b");
  var_2e457eb143d675a8 = getdvarint(@ "hash_787fb71bbd471c11", 0);

  if(var_2e457eb143d675a8 == 0 || var_2e457eb143d675a8 == 3) {
    self nightvisionviewoff();
    waitframe();

    if(var_2e457eb143d675a8 == 3) {
      function_c005e75a5eb656db();
    }
  } else if(var_2e457eb143d675a8 == 1) {
    player_utility::setthermalvision(0);
  }

  function_d027c8a5f08a645e();
}

function function_922817bf86d02352(enabled) {
  if(getdvarint(@ "hash_1ffc5f854690aa28", 1) == 0) {
    return;
  }

  if(isDefined(self.nvg3rdpersonmodel)) {
    self detach(self.nvg3rdpersonmodel, "j_head");
    self.nvg3rdpersonmodel = undefined;
  }

  if(enabled) {
    modeldown = function_45aae1f77ea601a4();

    if(isDefined(modeldown)) {
      self.nvg3rdpersonmodel = modeldown;
      self attach(self.nvg3rdpersonmodel, "j_head");
    }

    return;
  }

  modelup = function_dc85bb44662e92cb();

  if(isDefined(modelup)) {
    self.nvg3rdpersonmodel = modelup;
    self attach(self.nvg3rdpersonmodel, "j_head");
  }
}

function function_45aae1f77ea601a4() {
  modeldown = undefined;

  if(isDefined(level.nvgheadoverrides[self.operatorcustomization.head])) {
    modeldown = level.nvgheadoverrides[self.operatorcustomization.head]["down"];
  }

  return modeldown;
}

function function_dc85bb44662e92cb() {
  modelup = undefined;

  if(isDefined(level.nvgheadoverrides[self.operatorcustomization.head])) {
    modelup = level.nvgheadoverrides[self.operatorcustomization.head]["up"];
  }

  return modelup;
}

function nods_outlineplayers(animdelay) {
  self endon(#"hash_789a752956b97dc2");
  self endon(#"hash_2ecb63dc4b3e862b");

  if(animdelay > 0) {
    wait animdelay;
  }

  distancechecks = getdvarint(@ "hash_b439df56cc1fc84c", 1);
  distancethreshold = getdvarint(@ "hash_aaccfa1cd779f68", 3000);
  distancethreshold *= distancethreshold;
  var_7d98054b482fa45c = getdvarint(@ "hash_1151abd1f1c19ee3", 1);
  outlineasset = undefined;

  while(true) {
    foreach(player in level.players) {
      if(player == self) {
        continue;
      }

      inrange = 1;

      if(distancechecks) {
        dist = distancesquared(self.origin, player.origin);

        if(dist >= distancethreshold) {
          inrange = 0;
        }
      }

      entnum = player getentitynumber();

      if(!isDefined(self.outlineents)) {
        self.outlineents = [];
      }

      if(isDefined(self.outlineents[entnum]) && inrange) {
        continue;
      } else if(isDefined(self.outlineents[entnum])) {
        outline::outlinedisable(self.outlineents[entnum], player);
        continue;
      }

      if(player.team == self.team) {
        if(var_7d98054b482fa45c) {
          outlineasset = "outline_depth_blue";
        }
      } else {
        outlineasset = "outline_depth_orange";
      }

      self.outlineents[entnum] = outline::outlineenableforplayer(player, self, outlineasset, "level_script");
    }

    wait 0.5;
  }
}

function function_c005e75a5eb656db(animdelay) {
  if(animdelay > 0) {
    wait animdelay;
  }

  foreach(player in level.players) {
    if(player == self) {
      continue;
    }

    entnum = player getentitynumber();

    if(!(isDefined(self.outlineents) && isDefined(self.outlineents[entnum]))) {
      continue;
    }

    outline::outlinedisable(self.outlineents[entnum], player);
  }

  self.outlineents = undefined;
}

function function_efbeb5e089c168f1(damage, attacker, victim) {
  dmgmod = clamp(getdvarfloat(@ "hash_3bb44b33b3bf5abd", 0.25), 0, 1);
  dmgclamp = clamp(getdvarfloat(@ "hash_36b8e20bff4b3196", 0.8), 0, 1);
  var_ed30eb0c259df2de = int(damage * dmgmod);

  if(attacker != victim) {
    var_ed30eb0c259df2de = int(clamp(var_ed30eb0c259df2de, 0, victim.maxhealth * dmgclamp));
  }

  return var_ed30eb0c259df2de;
}

function function_9a1ac6b245e03569(attacker, victim, objweapon, smeansofdeath, inflictor, hitloc) {
  if(smeansofdeath != "MOD_FIRE") {
    return true;
  }

  if(attacker == victim && !victim.var_144a0420512cccd9) {
    return true;
  }

  if(victim damage_utility::isstuckdamage(inflictor, smeansofdeath)) {
    return true;
  }

  if(function_c06e0a254dc4afe7(objweapon, hitloc)) {
    return true;
  }

  return false;
}

function function_c06e0a254dc4afe7(objweapon, hitloc) {
  if(weapon::issuperweapon(objweapon)) {
    return 1;
  }

  if(weapon::iskillstreakweapon(objweapon)) {
    return 1;
  }

  switch (objweapon.basenamehash) {
    case % "bomb_site_mp":
      return 1;
    default:
      return 0;
  }
}

function settaccom() {
  thread function_cbcf2fc790606dce();
}

function unsettaccom() {
  self notify(#"unset_perk_taccom");
}

function function_cbcf2fc790606dce() {
  self endon(#"death_or_disconnect");
  self endon(#"unset_perk_taccom");
  self.var_5028ab78137287a1 = spawnStruct();
  self.var_5028ab78137287a1.player = [];
  self.var_5028ab78137287a1.cooldown = [];
  requireads = getdvarint(@ "hash_87ea8b287cb730ea", 1);
  bundle = level.perkbundles["specialty_taccom_system"];

  while(true) {
    if(requireads && self playerads() < 1) {
      wait 0.1;
      continue;
    }

    targetedenemy = function_32074b9ddb5af01(bundle, targetedenemy);

    if(!isDefined(targetedenemy)) {
      if(isDefined(self.var_a49a814aeb48ec6a)) {
        self.var_a49a814aeb48ec6a = undefined;
        self.var_7670d9ca2da907d6 = undefined;
      }

      wait 0.1;
      continue;
    }

    if(self.var_a49a814aeb48ec6a != targetedenemy) {
      self.var_a49a814aeb48ec6a = targetedenemy;
      self.var_19a33ef3ec0185fe = gettime() + bundle.var_95a568fe28e52d26;
      wait 0.1;
    } else if(!isDefined(self.var_19a33ef3ec0185fe)) {
      self.var_19a33ef3ec0185fe = gettime() + bundle.var_95a568fe28e52d26;
    } else if(gettime() >= self.var_19a33ef3ec0185fe) {
      num = targetedenemy getentitynumber();

      if(self.var_5028ab78137287a1.player[num] == targetedenemy) {
        if(self.var_5028ab78137287a1.cooldown[num] > gettime()) {
          wait 0.1;
          continue;
        }
      }

      var_6b9b78226a00d5df = function_372ff24ea539ee8e();
      newpingindex = calloutmarkerping::function_a3f0d6526c09f579(var_6b9b78226a00d5df, self.var_a49a814aeb48ec6a.origin + (0, 0, 50));
      thread calloutmarkerping::function_3c501da3379eca0a(self, newpingindex, undefined, ["unset_perk_taccom", "disconnect"], bundle.var_96997552219a4fb7);
      perks::activateperk("specialty_taccom_system");
      self.var_19a33ef3ec0185fe = undefined;
      self.var_5028ab78137287a1.player[num] = targetedenemy;
      self.var_5028ab78137287a1.cooldown[num] = gettime() + bundle.var_f394398a5cbbb095;
      targetedenemy = undefined;
      wait bundle.var_b94b5b496e0c0936;
    }

    wait 0.1;
  }
}

function function_32074b9ddb5af01(bundle, var_ba1155d55be7900) {
  selfpos = self getvieworigin();
  selfaim = anglesToForward(self getplayerangles());
  targetedenemy = undefined;
  enemydist = undefined;

  foreach(player in level.players) {
    if(self.team == player.team) {
      continue;
    }

    if(!isalive(player)) {
      continue;
    }

    if(!isDefined(player getviewmodel())) {
      continue;
    }

    if(isDefined(player.perks["specialty_thermal_camo"])) {
      continue;
    }

    enemypos = player gettagorigin("j_spinelower");

    if(function_64c25953a7ef2015(self, enemypos, selfpos, selfaim, bundle)) {
      dist = distancesquared(selfpos, enemypos);
      maxdist = bundle.var_42518896e04e0360 * bundle.var_42518896e04e0360;

      if(dist > maxdist) {
        continue;
      }

      if(player == var_ba1155d55be7900) {
        return player;
      }

      if(!isDefined(targetedenemy)) {
        targetedenemy = player;
        enemydist = dist;
        continue;
      }

      if(dist < enemydist) {
        targetedenemy = player;
        enemydist = dist;
      }
    }
  }

  return targetedenemy;
}

function function_64c25953a7ef2015(player, enemypos, playerpos, playeraim, bundle) {
  fromplayer = enemypos - playerpos;
  dot = vectordot(fromplayer, playeraim);

  if(dot <= 0) {
    return 0;
  }

  var_adc3da373a08737f = length(fromplayer);
  var_667d2a328d71f2d9 = bundle.var_db68f56c66b8b50e;
  var_667d2a328d71f2d9 += bundle.var_ecfc7c419afdf037 * sqrt(var_adc3da373a08737f);
  var_90ca182e9394998e = math::degrees_to_radians(var_667d2a328d71f2d9);
  var_c31b64911d358ba7 = 1 - 0.5 * var_90ca182e9394998e * var_90ca182e9394998e;

  if(dot < var_c31b64911d358ba7 * var_adc3da373a08737f) {
    return 0;
  }

  if(function_57a5828640b4d649(playerpos, enemypos)) {
    return 1;
  }

  return 0;
}

function function_57a5828640b4d649(playerpos, enemypos) {
  raycastcontents = physics_createcontents(["physicscontents_vehicleclip", "physicscontents_item", "physicscontents_ainoshoot", "physicscontents_playernosight"]);
  var_79086acd34b2041d = physics_raycast(playerpos, enemypos, raycastcontents, undefined, 0, "physicsquery_any", 1);
  return !var_79086acd34b2041d;
}

function function_372ff24ea539ee8e() {
  var_6b9b78226a00d5df = 4;

  if(isDefined(self.perks["specialty_guardian"]) || isDefined(self.perks["specialty_ally_damage_warning"])) {
    var_6b9b78226a00d5df = getxhashasset(level.perkbundles["specialty_guardian"].calloutmarkerping);
  }

  return var_6b9b78226a00d5df;
}

function function_c33564fdb1204df2() {
  self.var_a5d6f4ed935e5707 = &function_82216a87afc58706;
}

function function_af8e0c9892ab706f() {
  self.var_a5d6f4ed935e5707 = undefined;
}

function function_82216a87afc58706() {
  perks::activateperk("specialty_compression_carrier");
}

function function_ae30c17379be69cd() {
  self setswimspeedscale(1.3);
}

function function_fba0a841ec46489a() {
  self setswimspeedscale(1);
}

function function_6a537b8942d4f8ea() {
  bundle = level.perkbundles["specialty_support_streaker"];

  if(!(isDefined(bundle) && isDefined(bundle.var_dd03dab4037c6a9e)) || isDefined(level.var_bee218a6459d6380)) {
    return;
  }

  var_d854148077bb9c71 = bundle.var_dd03dab4037c6a9e;
  level.var_bee218a6459d6380 = [];

  for(i = 0; i < var_d854148077bb9c71.size; i++) {
    streakbundle = var_d854148077bb9c71[i];
    overridesstruct = spawnStruct();
    overridesstruct.values = [];
    overridesstruct.values["support_streaker"] = streakbundle.cost;
    level.var_bee218a6459d6380[streakbundle.streakname] = overridesstruct;
  }
}

function function_d216200231680410() {
  if(!isDefined(level.var_bee218a6459d6380)) {
    return;
  }

  if(!isDefined(self.var_9dd169071832cb54) || self.var_9dd169071832cb54.size == 0) {
    self.var_9dd169071832cb54 = arraycopy(level.var_bee218a6459d6380);
  } else {
    foreach(streakname, var_cbf13e19ff25bb95 in level.var_bee218a6459d6380) {
      if(isDefined(self.var_9dd169071832cb54[streakname])) {
        self.var_9dd169071832cb54[streakname].values["support_streaker"] = var_cbf13e19ff25bb95.values["support_streaker"];
        continue;
      }

      self.var_9dd169071832cb54[streakname] = var_cbf13e19ff25bb95;
    }
  }

  function_7dac3b995579b1cb();
}

function function_1e1efff76d8a2fcf() {
  if(!(isDefined(self.var_9dd169071832cb54) && isDefined(level.var_bee218a6459d6380))) {
    return;
  }

  foreach(streakname, var_cbf13e19ff25bb95 in level.var_bee218a6459d6380) {
    if(self.var_9dd169071832cb54[streakname].values.size > 1) {
      self.var_9dd169071832cb54[streakname].values["support_streaker"] = undefined;
      continue;
    }

    self.var_9dd169071832cb54[streakname] = undefined;
  }

  if(self.var_9dd169071832cb54.size == 0) {
    self.var_9dd169071832cb54 = undefined;
  }

  function_7dac3b995579b1cb();
}

function function_7dac3b995579b1cb() {
  killstreaks::updatestreakcosts();
  thread killstreaks::function_f1923f85651597e9(self.streakpoints);
}

function signalJammer_think() {
  level endon(#"game_ended");
  level.var_8281381596f65917 = [];
  level.var_8cd5e4e8e4e8c9d7 = [];
  var_f2423b2e2c787eab = getdvarint(@ "hash_6cf8ef451d7eb086", 400);
  var_44e959bccbed21eb = float(var_f2423b2e2c787eab * var_f2423b2e2c787eab);
  var_a5bd7da424ad069f = getdvarint(@ "hash_9e837079460d2ffd", 2000);
  var_ebdc6d348380bcd5 = getdvarint(@ "hash_db6950720d7faa27", 1200);
  throttle = throttle::throttle_initialize_gate("signalJammer_think", 50);
  var_a5ffaec0ce234a1f = 0;

  while(true) {
    if(!var_a5ffaec0ce234a1f) {
      waitframe();
    } else {
      var_a5ffaec0ce234a1f = 0;
    }

    if(level.var_8281381596f65917.size == 0 && level.var_8cd5e4e8e4e8c9d7.size == 0) {
      continue;
    }

    equipmentarray = [[level.getactiveequipmentarray]]();

    foreach(objid, equipment in level.var_8cd5e4e8e4e8c9d7) {
      if(!arraycontains(equipmentarray, equipment)) {
        objidpoolmanager::returnobjectiveid(objid);
        level.var_8cd5e4e8e4e8c9d7[objid] = undefined;
      }
    }

    foreach(player in level.var_8281381596f65917) {
      foreach(equipment in equipmentarray) {
        if(isDefined(equipment) && isDefined(equipment.team) && isDefined(player) && isDefined(player.team) && equipment.team != player.team) {
          thisdistsqr = distancesquared(player.origin, equipment.origin);

          if(thisdistsqr < var_44e959bccbed21eb) {
            if(!isDefined(equipment.var_c05dbdb50625d58)) {
              objid = objidpoolmanager::requestobjectiveid();

              if(objid != -1) {
                objidpoolmanager::objective_add_objective(objid, "active", equipment.origin, "icon_navbar_signal_jammer", "icon_small");
                objective_setshowoncompass(objid, 1);
                function_2b8e3d3ae2a6414a(objid, 1);
                objective_setbackground(objid, 1);
                equipment.var_c05dbdb50625d58 = objid;
                level.var_8cd5e4e8e4e8c9d7[objid] = equipment;
              }
            }

            objidpoolmanager::objective_playermask_addshowplayer(equipment.var_c05dbdb50625d58, player);
            player thread function_75c3783d2f6770a(equipment);
            prop = thisdistsqr / var_44e959bccbed21eb;
            var_bb4ebdaa3dc8b7d1 = math::lerp(var_ebdc6d348380bcd5, var_a5bd7da424ad069f, prop);
            player function_5d1ebac53638d86f(var_bb4ebdaa3dc8b7d1, equipment);
          } else if(isDefined(equipment.var_c05dbdb50625d58)) {
            objective_removeclientfrommask(equipment.var_c05dbdb50625d58, player);
            player thread function_50c792db42de8362(equipment);
          }

          var_a5ffaec0ce234a1f |= throttle::function_793863e476bf1524(throttle);
        }
      }
    }
  }
}

function lrdetector_think() {
  level endon(#"game_ended");
  level.lrdetector_players = [];

  while(true) {
    waitframe();
    function_26cfd56413905537();
  }
}

function function_26cfd56413905537() {
  process = 0;
  var_bec930df44bed6d0 = 1;

  if(getdvarint(@ "hash_331b1ec774a4d54b", 0)) {
    var_bec930df44bed6d0 = 0;
  }

  foreach(num, player in level.lrdetector_players) {
    var_1ac82d49ca9fede5 = [];
    otherplayerlaser = undefined;
    var_6bb0cf79d6b0896b = undefined;
    var_1359f2ac5158009e = undefined;
    var_72cd2e4640c1f2b3 = 0;
    var_790699a003c3f6ff = undefined;

    if(!isDefined(player)) {
      level.lrdetector_players[num] = undefined;
      break;
    }

    var_f103cd961c74f5cf = player gettagorigin("j_spinelower");
    playeraim = anglesToForward(player getplayerangles());
    equipmentarray = [[level.getactiveequipmentarray]]();
    playerarray = level.players;
    streakarray = level.activekillstreaks;
    activeobjects = undefined;

    if(isDefined(equipmentarray) && isDefined(playerarray)) {
      activeobjects = arraycombineunique(playerarray, equipmentarray);
    } else {
      if(isDefined(equipmentarray)) {
        activeobjects = equipmentarray;
      }

      if(isDefined(playerarray)) {
        activeobjects = playerarray;
      }
    }

    if(isDefined(streakarray)) {
      var_e21da19762284217 = [];

      foreach(streak in streakarray) {
        switch (streak.streakname) {
          case #"hash_fa4536bde6f7ad9":
          case #"hash_ab5712e297cd430e":
          case #"hash_cf0ef5bef19a311b":
            var_e21da19762284217[var_e21da19762284217.size] = streak;
            break;
        }
      }

      activeobjects = arraycombineunique(activeobjects, var_e21da19762284217);
    }

    if(!isDefined(activeobjects)) {
      continue;
    }

    foreach(targetobj in activeobjects) {
      if(process >= 25) {
        process = 0;
        waitframe();
      }

      if(!isDefined(player)) {
        level.lrdetector_players[num] = undefined;
        break;
      }

      if(isPlayer(targetobj)) {
        if(!player function_6ec0ee103dc330f0(targetobj)) {
          continue;
        }

        process++;

        if(targetobj utility::isusingremote()) {
          var_1359f2ac5158009e = targetobj.origin;
        } else if(isPlayer(targetobj) || isagent(targetobj)) {
          var_1359f2ac5158009e = targetobj getEye();
        } else {
          var_1359f2ac5158009e = targetobj gettagorigin("j_spinelower");
        }

        otherplayeraim = anglesToForward(targetobj getplayerangles());
        otherplayerlaser = function_eacf9841b4b42e89(targetobj);
        var_6bb0cf79d6b0896b = player function_cef345cbad0a4fb9(targetobj, var_f103cd961c74f5cf);

        if(getdvarint(@ "hash_4a5e53c86be19882", 0) > 0) {
          otherplayerlaser = 1;
        }

        if(getdvarint(@ "hash_72de1d9c7d36f7e2", 0) > 0) {
          var_6bb0cf79d6b0896b = 1;
        }

        if(!otherplayerlaser && !var_6bb0cf79d6b0896b) {
          continue;
        }

        if(var_6bb0cf79d6b0896b) {
          var_72cd2e4640c1f2b3 = 1;
          var_1ac82d49ca9fede5[var_1ac82d49ca9fede5.size] = targetobj;
        } else if(player function_415ef2c2664c4499(targetobj, var_f103cd961c74f5cf, var_1359f2ac5158009e, otherplayeraim)) {
          castcontents = physics_createcontents(["physicscontents_ainosight"]);
          castresults = physics_raycast(var_f103cd961c74f5cf, var_1359f2ac5158009e, castcontents, [player, targetobj], 0, "physicsquery_closest");

          if(isDefined(castresults) && castresults.size > 0) {
            continue;
          } else {
            var_72cd2e4640c1f2b3 = 1;
            var_1ac82d49ca9fede5[var_1ac82d49ca9fede5.size] = targetobj;
          }
        }
      } else if(isDefined(targetobj)) {
        if(targetobj.exploding) {
          continue;
        }

        var_1359f2ac5158009e = targetobj.origin;
        process++;

        if(isDefined(targetobj.streakname)) {
          if(function_dc18220a740972e7(targetobj, player)) {
            var_72cd2e4640c1f2b3 = 1;
            var_1ac82d49ca9fede5[var_1ac82d49ca9fede5.size] = targetobj;
          }
        } else if(function_8de35e7a8f8158f7(targetobj, player)) {
          var_72cd2e4640c1f2b3 = 1;
          var_1ac82d49ca9fede5[var_1ac82d49ca9fede5.size] = targetobj;
        }
      } else {
        continue;
      }

      if(isDefined(targetobj) && !arraycontains(player.var_f3ec703c3d489cc4, targetobj) && arraycontains(var_1ac82d49ca9fede5, targetobj)) {
        var_790699a003c3f6ff = 1;
      }
    }

    var_1ac82d49ca9fede5 = player function_677f98e43b2a27f6(var_1ac82d49ca9fede5);
    player.var_f3ec703c3d489cc4 = var_1ac82d49ca9fede5;

    if(var_72cd2e4640c1f2b3) {
      dot = undefined;
      var_56141330b0cb3ab3 = getdvarfloat(@ "hash_176909c53ee0395e", 0.985);

      foreach(targetobj in var_1ac82d49ca9fede5) {
        if(!isDefined(dot)) {
          dot = function_e2088323efb0a069(playeraim, var_f103cd961c74f5cf, targetobj.origin);
          break;
        }

        tempdot = function_e2088323efb0a069(playeraim, var_f103cd961c74f5cf, targetobj.origin);

        if(tempdot > dot) {
          dot = tempdot;
        }
      }

      if(dot >= var_56141330b0cb3ab3) {
        var_bec930df44bed6d0 = 1;
      }
    }

    player thread function_4ee1aef067acc529(var_72cd2e4640c1f2b3, var_bec930df44bed6d0, var_790699a003c3f6ff);
  }
}

function function_677f98e43b2a27f6(var_1ac82d49ca9fede5) {
  if(!isDefined(750) || 0) {
    return var_1ac82d49ca9fede5;
  }

  if(!isDefined(self.var_62ec24b9b4ae896f)) {
    self.var_62ec24b9b4ae896f = [];
  }

  if(!isDefined(var_1ac82d49ca9fede5)) {
    var_1ac82d49ca9fede5 = [];
  }

  foreach(ent in self.var_f3ec703c3d489cc4) {
    if(!isDefined(ent)) {
      continue;
    }

    entdetected = arraycontains(var_1ac82d49ca9fede5, ent);
    var_a609bde66243383e = 0;
    var_bc3e40a32c748c1f = undefined;

    if(self.var_62ec24b9b4ae896f.size > 0) {
      for(index = 0; index < self.var_62ec24b9b4ae896f.size; index++) {
        if(self.var_62ec24b9b4ae896f[index].ent == ent) {
          var_bc3e40a32c748c1f = index;
          var_a609bde66243383e = 1;
          break;
        }
      }
    }

    if(entdetected && var_a609bde66243383e) {
      self.var_62ec24b9b4ae896f[var_bc3e40a32c748c1f] = undefined;

      if(isint(var_bc3e40a32c748c1f)) {
        function_cdc669dbc8ea2101(self.var_62ec24b9b4ae896f);
      }

      continue;
    }

    if(!entdetected && !var_a609bde66243383e) {
      newentry = spawnStruct();
      newentry.ent = ent;
      newentry.time = gettime();
      self.var_62ec24b9b4ae896f[self.var_62ec24b9b4ae896f.size] = newentry;
    }
  }

  removedelay = getdvarint(@ "hash_1418e2a60694ce70", 750);

  for(index = self.var_62ec24b9b4ae896f.size - 1; index >= 0; index--) {
    ent = self.var_62ec24b9b4ae896f[index];

    if(!isDefined(ent)) {
      self.var_62ec24b9b4ae896f[index] = undefined;

      if(isint(index)) {
        function_cdc669dbc8ea2101(self.var_62ec24b9b4ae896f);
      }

      continue;
    }

    entdetected = arraycontains(var_1ac82d49ca9fede5, ent.ent);

    if(!entdetected) {
      removetime = ent.time + removedelay;

      if(gettime() < removetime) {
        var_1ac82d49ca9fede5[var_1ac82d49ca9fede5.size] = ent.ent;
        continue;
      }

      self.var_62ec24b9b4ae896f[index] = undefined;

      if(isint(index)) {
        function_cdc669dbc8ea2101(self.var_62ec24b9b4ae896f);
      }
    }
  }

  return var_1ac82d49ca9fede5;
}

function function_4ee1aef067acc529(var_72cd2e4640c1f2b3, var_bec930df44bed6d0, var_790699a003c3f6ff) {
  if(var_72cd2e4640c1f2b3) {
    if(var_790699a003c3f6ff) {
      thread function_af88f9e6d1ca0522();
    }

    if(!isDefined(self.var_d2fd8a032becb2f7)) {
      self.var_d2fd8a032becb2f7 = gettime();
      function_88b7e96ae06e67dd(16);
      function_332870c27adf18fb(var_bec930df44bed6d0);
    } else {
      currtime = gettime();
      var_4f27f030b1fccb5c = undefined;

      switch (var_bec930df44bed6d0) {
        case 1:
          var_4f27f030b1fccb5c = 500;
          break;
      }

      if(currtime - var_4f27f030b1fccb5c >= self.var_d2fd8a032becb2f7) {
        function_88b7e96ae06e67dd(16);
        function_332870c27adf18fb(var_bec930df44bed6d0);
        self.var_d2fd8a032becb2f7 = currtime;
      } else if(!var_790699a003c3f6ff) {
        function_88b7e96ae06e67dd(0);
      }
    }

    return;
  }

  function_88b7e96ae06e67dd(0);
}

function function_8de35e7a8f8158f7(targetobj, player) {
  var_a3765bf0fc68e0ac = targetobj.owner;
  var_7abb8ea921e296dc = 1;

  if(var_7abb8ea921e296dc) {
    if(isDefined(var_a3765bf0fc68e0ac) && !player_utility::playersareenemies(player, var_a3765bf0fc68e0ac)) {
      return false;
    }
  }

  if(distancesquared(targetobj.origin, player.origin) > 202500) {
    return false;
  }

  var_d081bb167b020b4e = undefined;

  if(isDefined(targetobj.weapon_name)) {
    var_d081bb167b020b4e = targetobj.weapon_name;
  }

  if(!isDefined(var_d081bb167b020b4e) && isDefined(targetobj.weapon_object)) {
    var_d081bb167b020b4e = targetobj.weapon_object.basename;
  }

  if(isDefined(var_d081bb167b020b4e)) {
    if(var_d081bb167b020b4e == "claymore_mp" || var_d081bb167b020b4e == "jup_claymore_mp" || var_d081bb167b020b4e == "jup_claymore_cp") {
      if(player function_415ef2c2664c4499(targetobj, player.origin, targetobj.origin, anglesToForward(targetobj.angles), 25)) {
        castcontents = physics_createcontents(["physicscontents_ainosight"]);
        castresults = physics_raycast(player.origin, targetobj.origin, castcontents, [player, targetobj], 0, "physicsquery_closest");

        if(isDefined(castresults) && castresults.size > 0) {
          return false;
        }

        return true;
      }
    }
  }

  return false;
}

function function_dc18220a740972e7(killstreak, player) {
  streakname = killstreak.streakname;

  if(isDefined(streakname)) {
    if(streakname == "remote_turret" || streakname == "pac_sentry" || streakname == "sentry_turret") {
      if(isDefined(killstreak.owner) && !player_utility::playersareenemies(player, killstreak.owner)) {
        return false;
      }

      if(distancesquared(killstreak.origin, player.origin) > 36000000) {
        return false;
      }

      if(player function_415ef2c2664c4499(killstreak, player.origin, killstreak.origin, anglesToForward(killstreak.angles))) {
        traceloc = killstreak gettagorigin("tag_flash", 1);

        if(!isDefined(traceloc)) {
          traceloc = killstreak.origin + (0, 0, 6);
        }

        castcontents = physics_createcontents(["physicscontents_ainosight"]);
        castresults = physics_raycast(player.origin, traceloc, castcontents, [player, killstreak], 0, "physicsquery_closest");

        if(isDefined(castresults) && castresults.size > 0) {
          return false;
        }

        return true;
      }
    }
  }

  return false;
}

function function_6ec0ee103dc330f0(otherplayer) {
  if(!isDefined(self.perks["specialty_lr_detector"])) {
    return false;
  }

  if(!player::isreallyalive()) {
    return false;
  }

  if(!isDefined(otherplayer)) {
    return false;
  }

  if(!otherplayer player::isreallyalive()) {
    return false;
  }

  if(otherplayer.team == self.team) {
    return false;
  }

  if(otherplayer == self) {
    return false;
  }

  if(distancesquared(otherplayer.origin, self.origin) > 36000000) {
    return false;
  }

  if(!otherplayer val::get("fire")) {
    return false;
  }

  if(otherplayer utility::isusingremote()) {
    remotename = otherplayer player::getremotename();

    if(remotename == "gunship" || remotename == "radar_drone_recon" || remotename == "chopper_gunner" || remotename == "cruise_predator") {
      return false;
    }
  }

  return true;
}

function function_eacf9841b4b42e89(otherplayer) {
  equippedweapon = undefined;
  equippedweapon = otherplayer getcurrentweapon();

  if(isDefined(equippedweapon)) {} else {
    return false;
  }

  if(isDefined(equippedweapon.basename) && issubstr(equippedweapon.basename, "laser")) {
    return true;
  }

  if(function_180f246714b6c204(equippedweapon)) {
    return true;
  }

  if(function_7974b348bf7596e9(equippedweapon)) {
    return true;
  }

  if(function_38e455437698f6af(equippedweapon)) {
    return true;
  }

  return false;
}

function function_cef345cbad0a4fb9(otherplayer, var_f103cd961c74f5cf) {
  if(distancesquared(otherplayer.origin, self.origin) > 562500) {
    return 0;
  }

  if(otherplayer utility::isusingremote()) {
    remotename = otherplayer player::getremotename();

    if(remotename == "assault_drone" || remotename == "sentry_turret" || remotename == "recon_drone" || remotename == "tacCam" || remotename == "remote_turret" || remotename == "pac_sentry") {
      if(getdvarint(@ "hash_1440d4d37f1d5de5") == 1) {
        castcontents = physics_createcontents(["physicscontents_ainosight"]);
        castresults = physics_raycast(var_f103cd961c74f5cf, otherplayer.origin, castcontents, [self, otherplayer], 0, "physicsquery_closest");

        if(isDefined(castresults) && castresults.size > 0) {
          return 0;
        }

        return 1;
      } else {
        return 1;
      }
    } else {
      return 0;
    }

    return;
  }

  return 0;
}

function function_415ef2c2664c4499(otherplayer, playerpos, otherplayerpos, otherplayeraim, var_10fc129678e65e06) {
  fromotherplayer = playerpos - otherplayerpos;
  dot = vectordot(fromotherplayer, otherplayeraim);

  if(dot <= 0) {
    return false;
  }

  var_3c9c3b8a993e0c31 = length(fromotherplayer);

  if(isDefined(var_10fc129678e65e06)) {
    var_667d2a328d71f2d9 = var_10fc129678e65e06;
  } else {
    var_667d2a328d71f2d9 = 12;
  }

  var_667d2a328d71f2d9 += -0.15 * sqrt(var_3c9c3b8a993e0c31);
  var_90ca182e9394998e = math::degrees_to_radians(var_667d2a328d71f2d9);
  var_c31b64911d358ba7 = 1 - 0.5 * var_90ca182e9394998e * var_90ca182e9394998e;

  if(dot < var_c31b64911d358ba7 * var_3c9c3b8a993e0c31) {
    return false;
  }

  return true;
}

function function_e2088323efb0a069(playeraim, playerpos, otherplayerpos) {
  tootherplayer = otherplayerpos - playerpos;
  dot = vectordot(playeraim, vectorNormalize(tootherplayer));
  return dot;
}

function function_88b7e96ae06e67dd(vfxvalue) {
  if(vfxvalue == 0) {
    if(self.var_8a5b955f04d55304) {
      self setscriptablepartstate("lrDetector", "lrDetector_off", 0);
      self.var_8a5b955f04d55304 = 0;
    }

    return;
  }

  self setclientomnvar("ui_lr_detector", gettime());

  if(!self.var_8a5b955f04d55304) {
    self setscriptablepartstate("lrDetector", "lrDetector_on", 0);
    self.var_8a5b955f04d55304 = 1;
  }
}

function function_af88f9e6d1ca0522() {
  function_88b7e96ae06e67dd(16);
  self playsoundtoplayer("prk_lr_detector_first_beep", self);
  wait 0.1;
  function_88b7e96ae06e67dd(16);
  self playsoundtoplayer("prk_lr_detector_first_beep", self);
}

function function_332870c27adf18fb(var_bec930df44bed6d0) {
  if(var_bec930df44bed6d0 != 0) {
    self playsoundtoplayer("prk_lr_detector_beep", self);
  }
}

function function_5d1ebac53638d86f(var_5e1c15f03b56b021, fromentity) {
  if(var_5e1c15f03b56b021 > 0 && isDefined(fromentity)) {
    if(!isDefined(self.var_9cc6e35fea1f22bf)) {
      self.var_9cc6e35fea1f22bf = gettime();
      self playsoundtoplayer("prk_signal_jammer_beep", self, fromentity);
      return;
    }

    currtime = gettime();

    if(currtime - self.var_9cc6e35fea1f22bf >= var_5e1c15f03b56b021) {
      self.var_9cc6e35fea1f22bf = currtime;
      self playsoundtoplayer("prk_signal_jammer_beep", self, fromentity);
    }
  }
}

function settacmask() {
  bundle = level.perkbundles["specialty_tac_mask"];

  if(!(isDefined(bundle) && isDefined(bundle.var_bbafac0ab10c371))) {
    return;
  }

  self.var_73dbcc359d6c3c97 = [];

  foreach(index, var_b8a1092bf8fc12d6 in bundle.var_bbafac0ab10c371) {
    switch (var_b8a1092bf8fc12d6.trait_type) {
      case #"stun":
        if(isDefined(var_b8a1092bf8fc12d6.trait_setting)) {
          switch (var_b8a1092bf8fc12d6.trait_setting) {
            case #"hash_8b85ac7f081e7060":
              perks::_setperk("specialty_stun_resistance");
              self.var_73dbcc359d6c3c97[index] = "specialty_stun_resistance";
              break;
            case #"hash_db653a4972b3c13b":
            case #"hash_e3ea33954e1ac9f7":
            default:
              break;
          }
        }

        break;
      case #"emp":
        if(isDefined(var_b8a1092bf8fc12d6.trait_setting)) {
          switch (var_b8a1092bf8fc12d6.trait_setting) {
            case #"hash_8b85ac7f081e7060":
              perks::_setperk("specialty_emp_resist");
              self.var_73dbcc359d6c3c97[index] = "specialty_emp_resist";
              break;
            case #"hash_e3ea33954e1ac9f7":
              perks::_setperk("specialty_emp_immunity");
              perks::_setperk("specialty_empimmune");
              self.var_73dbcc359d6c3c97[index] = "specialty_emp_immunity";
              break;
            case #"hash_db653a4972b3c13b":
            default:
              break;
          }
        }

        break;
      case #"gas":
        if(isDefined(var_b8a1092bf8fc12d6.trait_setting)) {
          switch (var_b8a1092bf8fc12d6.trait_setting) {
            case #"hash_8b85ac7f081e7060":
              perks::_setperk("specialty_gas_grenade_resist");
              self.var_73dbcc359d6c3c97[index] = "specialty_gas_grenade_resist";
              break;
            case #"hash_e3ea33954e1ac9f7":
              perks::_setperk("specialty_gas_immunity");
              self.var_73dbcc359d6c3c97[index] = "specialty_gas_immunity";
            case #"hash_db653a4972b3c13b":
            default:
              break;
          }
        }

        break;
      case #"hallucination":
        if(isDefined(var_b8a1092bf8fc12d6.trait_setting)) {
          switch (var_b8a1092bf8fc12d6.trait_setting) {
            case #"hash_e3ea33954e1ac9f7":
              perks::_setperk("specialty_hallucination_immunity");
              self.var_73dbcc359d6c3c97[index] = "specialty_hallucination_immunity";
              break;
            case #"hash_8b85ac7f081e7060":
            case #"hash_db653a4972b3c13b":
            default:
              break;
          }
        }

        break;
      case #"shock":
        if(isDefined(var_b8a1092bf8fc12d6.trait_setting)) {
          switch (var_b8a1092bf8fc12d6.trait_setting) {
            case #"hash_e3ea33954e1ac9f7":
              perks::_setperk("specialty_shock_immunity");
              self.var_73dbcc359d6c3c97[index] = "specialty_shock_immunity";
              break;
            case #"hash_8b85ac7f081e7060":
            case #"hash_db653a4972b3c13b":
            default:
              break;
          }
        }
      case #"snapshot":
        if(isDefined(var_b8a1092bf8fc12d6.trait_setting)) {
          switch (var_b8a1092bf8fc12d6.trait_setting) {
            case #"hash_e3ea33954e1ac9f7":
              perks::_setperk("specialty_snapshot_immunity");
              self.var_73dbcc359d6c3c97[index] = "specialty_snapshot_immunity";
              break;
            case #"hash_8b85ac7f081e7060":
            case #"hash_db653a4972b3c13b":
            default:
              break;
          }
        }
      case #"hack":
        if(isDefined(var_b8a1092bf8fc12d6.trait_setting)) {
          switch (var_b8a1092bf8fc12d6.trait_setting) {
            case #"hash_8b85ac7f081e7060":
              break;
            case #"hash_e3ea33954e1ac9f7":
              if(level.var_104d17502c98b3b3) {
                perks::_setperk(level.var_104d17502c98b3b3);
                self.var_73dbcc359d6c3c97[index] = level.var_104d17502c98b3b3;
              }

              break;
            case #"hash_db653a4972b3c13b":
            default:
              break;
          }
        }

        break;
      default:
        break;
    }
  }
}

function unsettacmask() {
  if(!isDefined(self.var_73dbcc359d6c3c97)) {
    return;
  }

  foreach(var_c4cb56de27f7ef4e in self.var_73dbcc359d6c3c97) {
    if(isDefined(self.perks[var_c4cb56de27f7ef4e])) {
      perks::_unsetperk(var_c4cb56de27f7ef4e);
    }
  }

  self.var_73dbcc359d6c3c97 = undefined;
}

function function_f1b0da7787d1de76() {
  submix = "jup_mp_bone_conduction";
  var_517ab62266194468 = isbrgamemode();

  if(var_517ab62266194468) {
    submix = "wz_mp_bone_conduction";
  }

  self setsoundsubmix(submix, 0.2);
}

function function_951916310f2669b3() {
  submix = "jup_mp_bone_conduction";
  var_517ab62266194468 = isbrgamemode();

  if(var_517ab62266194468) {
    submix = "wz_mp_bone_conduction";
  }

  self clearsoundsubmix(submix, 0.2);
}

function setoutlander() {
  if(!isDefined(self.var_8ee8efc2c797c4a)) {
    self.var_8ee8efc2c797c4a = 0;
  }

  self.var_d97303c92e1e679 = 1;
  self.var_8ee8efc2c797c4a += getdvarfloat(@ "hash_50dc5065112199d7", -0.2);

  if(!getdvarint(@ "hash_e57295eeedbf41eb", 0)) {
    thread function_fe694ff7f5e798b8();
  }

  outlander_updatemovespeed();
}

function unsetoutlander() {
  self.var_d97303c92e1e679 = 0;
  self.var_8ee8efc2c797c4a -= getdvarfloat(@ "hash_50dc5065112199d7", -0.2);
  self notify(#"hash_ca8034a3edcfc16b");
  outlander_updatemovespeed();
}

function outlander_updatemovespeed() {
  if(!self.var_c7db4a5f206339af && self.var_d97303c92e1e679 && self.isincircle) {
    if(self.outlanderspeedmod != getdvarfloat(@ "hash_f12f9c3e925d6a69", 0.1)) {
      self.outlanderspeedmod = getdvarfloat(@ "hash_f12f9c3e925d6a69", 0.1);

      if(!common::function_8ff835bf23198a0("outlanderSpeedMod")) {
        common::function_ac4bf3256b2545e3("outlanderSpeedMod", self.outlanderspeedmod);
        common::function_11a0a06c67c80f4d("outlanderSpeedMod", 2);
      } else {
        common::function_a0f5c85d465c5f0a("outlanderSpeedMod", self.outlanderspeedmod);
        common::function_11a0a06c67c80f4d("outlanderSpeedMod", 2);
      }

      weapons::updatemovespeedscale();
      function_fd784ee883797b4b("outlander");
    }

    return;
  }

  if(isDefined(self.outlanderspeedmod) && self.outlanderspeedmod != 0) {
    self.outlanderspeedmod = 0;

    if(common::function_8ff835bf23198a0("outlanderSpeedMod")) {
      common::function_d85a92c557ea5a52("outlanderSpeedMod");
    }

    weapons::updatemovespeedscale();
    function_11ff2063f097a68f("outlander");
  }
}

function function_fe694ff7f5e798b8() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_ca8034a3edcfc16b");
  level endon(#"game_ended");

  while(true) {
    utility::waittill_any("powerup_apply_zombie_legs", "powerup_remove_zombie_legs");
    outlander_updatemovespeed();
  }
}

function function_1b294f1fd95a639c() {
  self.var_d33bc9b8c3cec4b1 = getdvarfloat(@ "hash_28d9e384824bc463", 0.2);
  thread function_bb5e3da0f2d1e369();
}

function function_d6a26ff0ffbcca13() {
  self.var_d33bc9b8c3cec4b1 = undefined;
}

function function_bb5e3da0f2d1e369() {
  self endon(#"death_or_disconnect");
  self notify(#"hash_6742bd3e02d6e925");
  self endon(#"hash_6742bd3e02d6e925");

  while(true) {
    message = utility::waittill_any_return("last_stand_enter", "last_stand_exit");

    if(message == "last_stand_enter") {
      if(!common::function_8ff835bf23198a0("last_stand_speed_mod")) {
        var_d33bc9b8c3cec4b1 = getdvarfloat(@ "hash_28d9e384824bc463", 0.2);
        common::function_983eeeeb432f3d8("last_stand_speed_mod", undefined, undefined, var_d33bc9b8c3cec4b1, undefined);
        weapons::updatemovespeedscale();
      }

      continue;
    }

    if(common::function_8ff835bf23198a0("last_stand_speed_mod")) {
      common::function_d85a92c557ea5a52("last_stand_speed_mod");
      weapons::updatemovespeedscale();
    }
  }
}

function function_fff7a0358ed34419() {
  self.var_77a21d85c8390691 = 1;
  common::function_ac4bf3256b2545e3("brMoveSpeed", 0);
  weapons::updatemovespeedscale();
}

function function_2536cd7a9a7c0c2() {
  self.var_77a21d85c8390691 = undefined;
  common::function_d85a92c557ea5a52("brMoveSpeed");
  weapons::updatemovespeedscale();
}

function function_bce2a7da8e9aaa18() {
  self.var_513f2c4fa2e259ee = getdvarfloat(@ "hash_d2139809963cc0c8", 0.8);
}

function function_a0eaacbeb295e85b() {
  self.var_513f2c4fa2e259ee = undefined;
}

function function_63dd61f2bb756611() {
  self.var_dab13b55173196a1 = getdvarfloat(@ "hash_c825c43c66abd9c7", 0.8);
}

function function_f763b10a60848216() {
  self.var_dab13b55173196a1 = undefined;
}

function function_d10786a48612f59f() {
  self.var_b1e841fd6ae912d7 = getdvarfloat(@ "hash_80d20097a357fa4b", 0.8);
}

function function_cadc32058803b5e() {
  self.var_b1e841fd6ae912d7 = undefined;
}

function function_97390db64b0bcff6() {
  self.resolutespeedmod = 0;
  self.var_f0a34c974e1623a5 = 1;
  thread function_d0ad73760f565619();
}

function function_1623f7e271aa7855() {
  self.resolutespeedmod = undefined;
}

function function_d0ad73760f565619() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  var_86e98d863571c950 = getdvarint(@ "hash_87db853764e7f565", 3000);
  var_7bbdef26a829d954 = getdvarfloat(@ "hash_240d7605dc136330", 0.15);
  var_6d47c0d4be510823 = getdvarint(@ "hash_af88e95e4b2803e7", 3000);

  if(!isDefined(self.var_5e8735663d0e6abb)) {
    self.var_5e8735663d0e6abb = [];
  }

  while(self.var_f0a34c974e1623a5) {
    speedmod = 0;
    timestamp = gettime();

    if(!self.var_c7db4a5f206339af && isDefined(self.lastshottime) && player::isreallyalive(self) && self.lastshottime + var_86e98d863571c950 >= timestamp) {
      speedmod = var_7bbdef26a829d954;
    }

    if(isDefined(self.resolutespeedmod) && speedmod != self.resolutespeedmod) {
      self.resolutespeedmod = speedmod;

      if(!common::function_8ff835bf23198a0("resoluteSpeedMod")) {
        common::function_ac4bf3256b2545e3("resoluteSpeedMod", speedmod);
      } else if(speedmod <= 0) {
        common::function_d85a92c557ea5a52("resoluteSpeedMod");
      }

      if(player::isreallyalive(self)) {
        weapons::updatemovespeedscale();
      }

      if(speedmod > 0) {
        function_fd784ee883797b4b("lightweight");
      } else {
        function_11ff2063f097a68f("lightweight");
        self.var_5e8735663d0e6abb = [];
      }
    }

    if(self.var_5e8735663d0e6abb.size > 0) {
      foreach(guid, ts in self.var_5e8735663d0e6abb) {
        if(timestamp >= ts + var_6d47c0d4be510823) {
          self.var_5e8735663d0e6abb[guid] = undefined;
        }
      }
    }

    waitframe();
  }

  self.var_5e8735663d0e6abb = undefined;

  if(isDefined(self.resolutespeedmod)) {
    self.resolutespeedmod = undefined;

    if(common::function_8ff835bf23198a0("resoluteSpeedMod")) {
      common::function_d85a92c557ea5a52("resoluteSpeedMod");
    }

    function_11ff2063f097a68f("lightweight");

    if(player::isreallyalive(self)) {
      weapons::updatemovespeedscale();
    }
  }

  self.lastshottime = undefined;
}

function function_fd784ee883797b4b(source) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  assert(isDefined(source), "<dev string:x123>");

  if(!isDefined(self.var_ae655eb63a7e3f0c)) {
    self.var_ae655eb63a7e3f0c = [];
  }

  if(!arraycontains(self.var_ae655eb63a7e3f0c, source)) {
    self.var_ae655eb63a7e3f0c[self.var_ae655eb63a7e3f0c.size] = source;
  }

  if(!self.var_444aa6da01789ac8) {
    self.var_444aa6da01789ac8 = 1;
    self lerpfovbypreset("zombiedefault");
    self setclientomnvar("ui_speedboost_overlay", 0);
  }

  waitframe();
}

function function_11ff2063f097a68f(source) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  assert(isDefined(source), "<dev string:x151>");

  if(!isDefined(self.var_ae655eb63a7e3f0c) || self.var_ae655eb63a7e3f0c.size <= 0) {
    return;
  }

  sources = self.var_ae655eb63a7e3f0c;

  if(arraycontains(sources, source)) {
    self.var_ae655eb63a7e3f0c = arrayremove(sources, source);
  }

  if(self.var_ae655eb63a7e3f0c.size <= 0) {
    if(self.var_444aa6da01789ac8) {
      self.var_444aa6da01789ac8 = undefined;
      childthread function_a33239d3fc27be21();
      self lerpfovbypreset("default_2seconds");
    }

    self.var_ae655eb63a7e3f0c = undefined;
  }

  waitframe();
}

function function_9a4f085a6e6f1eef(victim, attacker) {
  return victim.var_f61304f33083793e && isDefined(attacker) && isDefined(attacker.guid) && (!isDefined(victim.var_5e8735663d0e6abb) || !isDefined(victim.var_5e8735663d0e6abb[attacker.guid]));
}

function function_f248ab44cf241b4(victim, attacker) {
  if(victim.var_f61304f33083793e) {
    if(!isDefined(victim.var_5e8735663d0e6abb)) {
      victim.var_5e8735663d0e6abb = [];
    }

    victim.var_5e8735663d0e6abb[attacker.guid] = gettime();
  }
}

function private function_a33239d3fc27be21() {
  self setclientomnvar("ui_speedboost_overlay", 2);
  wait 1;

  if(isDefined(self)) {
    self setclientomnvar("ui_speedboost_overlay", -1);
  }
}

function function_9bbd59fb188c4958() {
  uav_tower::function_9033276b6b21c1e8("discount_perk", getdvarfloat(@ "hash_cf717cd86623a83e", 0.5));
}

function function_b18dc1eb47068b19() {
  uav_tower::function_fb0cabac970236c3("discount_perk");
}

function function_3c706efa8353065e() {
  function_6958800685937439();
}

function function_d23a839bdb7c5657() {
  function_6958800685937439();
}

function function_6958800685937439() {
  if(getdvarint(@ "hash_a50815ce2cfbefbc", 0)) {
    squad = player::getteamarray(self.team);

    if(isDefined(squad)) {
      foreach(player in squad) {
        player function_459650df764d857(br_quest_util::function_bf57ff81684bd6a(player));
      }
    }

    return;
  }

  function_459650df764d857(br_quest_util::function_bf57ff81684bd6a(self));
}

function function_459650df764d857(mod) {
  self setclientomnvar("ui_br_contract_plunder_mod", mod);
}

function function_a70f8409db6ea18d() {
  self.explosiveregenhalt = getdvarfloat(@ "hash_e7cd825be6986e79", 30);
}

function function_48af30f59426710c() {
  self.explosiveregenhalt = undefined;
}

function explosiveregenhalt_activate(victim) {
  level endon(#"game_ended");
  victim endon(#"death_or_disconnect");
  victim endon(#"hash_2065b6f88f3eecb4");
  attacker = self;

  if(getdvarfloat(@ "hash_3421a3bfb58341ec", 1) == 0) {
    return;
  }

  if(victim.var_38b344e3fc6d41d3) {
    return;
  }

  if(!player::isreallyalive(victim)) {
    return;
  }

  victim thread function_b03c0b14206c4d8c(attacker);
  victim thread function_27b6719d8f650f83();
  victim thread function_29d3e46aba8c0321();
}

function function_b03c0b14206c4d8c(attacker) {
  level endon(#"game_ended");
  victim = self;
  victim endon(#"death_or_disconnect");
  victim endon(#"hash_2065b6f88f3eecb4");
  victim.var_1bf40eeb0eeec0f4 = attacker.explosiveregenhalt;
  victim.var_38b344e3fc6d41d3 = 1;
  holdtime = getdvarfloat(@ "hash_50c83353fd8eba49", 0.75);
  hinttime = getdvarint(@ "hash_2b9ae035e8979b5c", 30);
  var_7c03ab22ca24f11a = getdvarint(@ "hash_9a274384ac61906", 1);

  if(victim usinggamepad()) {
    victim thread function_f8cee572dcdd845b(&"wz_perks/explosive_regen_halt_hold", hinttime);
  } else {
    victim thread function_f8cee572dcdd845b(&"wz_perks/explosive_regen_halt_hold_kb", hinttime);
  }

  while(true) {
    victim waittill(#"hash_23ee0b29f440d5b5");
    supers_mp::function_d629c90761cd2a1c("gesture_tracker_grenade_remove_mp", 1);
    victim thread function_ba0319299d77df33(holdtime);
    result = victim utility::waittill_any_timeout(holdtime, "continue_explosiveRegenHalt");

    if(result == "continue_explosiveRegenHalt") {
      victim setclientomnvar("ui_securing", 0);
      victim setclientomnvar("ui_securing_progress", 0);
      continue;
    }

    victim thread print::tutorialprint(&"wz_perks/explosive_regen_halt_end", var_7c03ab22ca24f11a);
    victim.var_38b344e3fc6d41d3 = undefined;
    victim notify(#"hash_2065b6f88f3eecb4");
  }
}

function function_27b6719d8f650f83() {
  level endon(#"game_ended");
  victim = self;
  victim endon(#"death_or_disconnect");
  victim endon(#"hash_2065b6f88f3eecb4");
  holdtimer = 0;

  while(true) {
    buttonpressed = victim reloadbuttonPressed();

    if(buttonpressed) {
      if(holdtimer > 0.3) {
        victim notify(#"hash_23ee0b29f440d5b5");
      }

      holdtimer += level.framedurationseconds;
    } else {
      holdtimer = 0;
      victim notify(#"continue_explosiveRegenHalt");
    }

    waitframe();
  }
}

function function_f8cee572dcdd845b(msg, hinttime) {
  victim = self;
  victim endon(#"hash_23ee0b29f440d5b5");
  victim endon(#"hash_2065b6f88f3eecb4");

  if(!isDefined(victim) || !player::isreallyalive(victim)) {
    return;
  }

  victim print::tutorialprint(msg, hinttime);
}

function function_ba0319299d77df33(holdtime) {
  level endon(#"game_ended");
  victim = self;
  victim endon(#"continue_explosiveRegenHalt");
  victim endon(#"death_or_disconnect");
  victim setclientomnvar("ui_securing", 29);
  timer = 0;

  while(timer < holdtime) {
    time = min(timer / holdtime, 1);
    victim setclientomnvar("ui_securing_progress", time);
    waitframe();
    timer += level.framedurationseconds;
  }

  victim setclientomnvar("ui_securing", 0);
  victim setclientomnvar("ui_securing_progress", 0);
}

function function_29d3e46aba8c0321() {
  level endon(#"game_ended");
  victim = self;
  victim waittill(#"hash_2065b6f88f3eecb4");
  victim thread print::tutorialprint(&"wz_perks/explosive_regen_halt_end", 1);
  victim.var_38b344e3fc6d41d3 = undefined;
}

function setscavenger() {
  utility::callsharedfunc(#"scavenger_bag", #"startwatchingforscavengercleanup");
}

function unsetscavenger() {
  utility::callsharedfunc(#"scavenger_bag", #"stopwatchingforscavengercleanup");
}

function function_28838db7975c4ab() {
  self.var_d0d222d2577ebcbf = getdvarfloat(@ "hash_2f47a9b7c7ebab97", 0.8);
}

function function_e25a8e4383767e44() {
  self.var_d0d222d2577ebcbf = undefined;
}

function function_8a08a6e976d284cf() {
  self.var_3e398b71be70e3c6 = getdvarfloat(@ "hash_d273a042e1a2ba0d", 0.75);
}

function function_41291b8a52213092() {
  self.var_3e398b71be70e3c6 = undefined;
}

function function_fe17e7cc69f2b047() {
  if(!isDefined(level.var_43aee273edb1cb64)) {
    level.var_43aee273edb1cb64 = [];
  }
}

function function_deeb2f40153920c7(weaponrootname, usefunc) {
  if(!isDefined(level.var_43aee273edb1cb64)) {
    level.var_43aee273edb1cb64 = [];
  }

  if(!isDefined(usefunc)) {
    usefunc = &weapons::_detonate;
  }

  level.var_43aee273edb1cb64[weaponrootname] = usefunc;
}

function function_11c3fafb448b240(weaponrootname, timeout, destroyfunc) {
  if(!isDefined(level.var_c305c49a7c7bc1e4)) {
    level.var_c305c49a7c7bc1e4 = [];
  }

  if(!isDefined(destroyfunc)) {
    destroyfunc = &function_f9dc2cb0aa924def;
  }

  var_76e6750156912e9c = spawnStruct();
  var_76e6750156912e9c.destroyfunc = destroyfunc;
  var_76e6750156912e9c.timeout = timeout;
  level.var_663ca3264dd82ca8[weaponrootname] = var_76e6750156912e9c;
}

function function_f9dc2cb0aa924def() {
  if(isDefined(self.headiconid)) {
    entityheadicons::setheadicon_deleteicon(self.headiconid);
  }

  self delete();
}

function function_f36e2e30ffc151f2() {
  self notify(#"hash_a52e20adcb81bc1f");
  thread function_e7b9f0412258c9ad();
}

function function_e7b9f0412258c9ad() {
  self endon(#"hash_a52e20adcb81bc1f");

  while(true) {
    self waittill(#"last_stand_enter");
    smoke = equipment_mp::getweaponfromequipmentref("equip_smoke");
    magicgrenademanual(smoke, self.origin, (0, 0, -10), 0.5);
  }
}

function function_f78a5439fa7b5357() {
  self notify(#"hash_a52e20adcb81bc1f");
}

function function_fa766b2eb1ff9cba() {
  utility::callsharedfunc(#"container", #"modifyplayerloottime", "searchKit", getdvarfloat(@ "hash_d25fe979acb8737c", 0.25));
}

function function_44d850ab2447eca9() {
  utility::callsharedfunc(#"container", #"modifyplayerloottime", "searchKit", 0);
}

function function_c775dc12e5354b5d() {
  self.hasplatepouch = 1;
}

function function_59a67331f0cb8998() {
  self.hasplatepouch = undefined;
}

function function_ef5a0d2383de5272(attacker) {
  self refreshsprinttime();
}

function function_ec48c8136d633d1e() {
  self.var_dbc1643a48094e30 = self.var_9842326056fd7207.var_dbc1643a48094e30;
}

function function_1e140a7cf0c1dd91() {
  self.var_dbc1643a48094e30 = undefined;
}

function function_a3f92efd68179bc7() {
  var_6751a5116c2e1e51 = getmatchrulesdata("arenaData", "equipmentChargeTime");
  var_9e3a353fd759b595 = equipment_mp::getcurrentequipment("primary");
  var_b07c2c360bca38f6 = equipment_mp::getcurrentequipment("secondary");

  if(!namespace_c4f25451211c72de::function_2c1d142864561f9a(var_9e3a353fd759b595)) {
    self.var_a9612a64bc77e7b8["primary"] = var_6751a5116c2e1e51;
    equipment_mp::setequipmentammo(var_9e3a353fd759b595, 0);
  }

  if(!namespace_c4f25451211c72de::function_2c1d142864561f9a(var_b07c2c360bca38f6)) {
    self.var_a9612a64bc77e7b8["secondary"] = var_6751a5116c2e1e51;
    equipment_mp::setequipmentammo(var_b07c2c360bca38f6, 0);
  }
}

function function_83dbfe8dfca4da8b() {
  if(gamelogic_mp::inprematch()) {
    return;
  }

  thread function_f90b78be566b1e90("super_utility_drop");

  if(getdvarint(@ "scr_swap_battle_ready_uav", 1) == 0) {
    thread function_f90b78be566b1e90("uav");
    return;
  }

  thread function_f90b78be566b1e90("supply_sweep");
}

function function_de1a45cc0c81a0c4() {}

function function_f90b78be566b1e90(item) {
  level endon(#"game_ended");
  player = self;
  player endon(#"death_or_disconnect");

  if(common_item::items_isenabled()) {
    itembundlename = common_item_database::function_a4f0a21951180013(item);
    itembundle = getscriptbundle(itembundlename);

    if(!itembundle.scriptable) {
      assertmsg("<dev string:x180>" + item);
      return;
    }

    fakeitem = spawnStruct();
    fakeitem.type = itembundle.scriptable;
    fakeitem.count = common_item::function_ea3b3088d82fd357(itembundle);
    fakeitem.fromcache = 1;
    var_272652150f2afb5a = player common_item::function_96119bed8ab4c5d9(fakeitem, 0, 1);
  }
}

function function_d9525de36df38ff6() {
  if(gamelogic_mp::inprematch()) {
    return;
  }

  thread function_900818c3fb7baa91("wz_consumable_satchel_ammo");
}

function function_c880969a37a9d621() {}

function function_900818c3fb7baa91(item) {
  level endon(#"game_ended");
  player = self;
  player endon(#"death_or_disconnect");

  if(common_item::items_isenabled()) {
    itembundlename = common_item_database::function_a4f0a21951180013(item);
    itembundle = getscriptbundle(itembundlename);
    scriptable_name = itembundle.scriptable;
    fakeitem = spawnStruct();
    fakeitem.type = scriptable_name;
    fakeitem.count = common_item::function_ea3b3088d82fd357(itembundle);
    fakeitem.fromcache = 1;
    var_272652150f2afb5a = player common_item::function_96119bed8ab4c5d9(fakeitem, 0, 1);
  }
}

function function_bc67eadf98fb969a(scriptablename) {
  if(!isDefined(scriptablename)) {
    return;
  }

  perkname = undefined;

  if(issubstr(scriptablename, "comms")) {
    perkname = "specialty_pc_comms";
  } else if(issubstr(scriptablename, "medic")) {
    perkname = "specialty_pc_medic";
  } else if(issubstr(scriptablename, "stealth")) {
    perkname = "specialty_pc_stealth";
  } else if(issubstr(scriptablename, "tempered")) {
    perkname = "specialty_pc_tempered";
  } else if(issubstr(scriptablename, "high_capacity")) {
    perkname = "specialty_pc_high_capacity";
  } else if(issubstr(scriptablename, "cqc")) {
    perkname = "specialty_pc_close_quarter";
  }

  return perkname;
}

function applystunresistence(attacker, victim, time) {
  if(isDefined(victim.perks["specialty_stun_resistance"]) && attacker != victim) {
    if(isDefined(victim.stunscalar) && isDefined(time)) {
      time *= victim.stunscalar;
    }

    attackerowner = attacker.owner ?? attacker;
    victimowner = victim.owner ?? victim;

    if(isPlayer(attackerowner) && attackerowner != victim) {
      attacker damagefeedback::updatedamagefeedback("hittacresist", undefined, undefined, undefined, 1);
    }

    if(player_utility::playersareenemies(attackerowner, victimowner)) {
      perks::activateperk("specialty_tac_resist");
    }
  } else if(!victim val::get("stunned")) {
    time = 0;
  }

  if(victim game_utility_mp::ismatchstartprotected()) {
    time *= 0.1;
  }

  return time;
}