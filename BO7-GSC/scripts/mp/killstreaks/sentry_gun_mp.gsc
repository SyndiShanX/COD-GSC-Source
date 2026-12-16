/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\sentry_gun_mp.gsc
****************************************************/

#using scripts\common\utility;
#using scripts\killstreaks\sentry_gun;
#using scripts\mp\damage;
#using scripts\mp\gameobjects;
#using scripts\mp\hud_message;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\killstreaks\manual_turret_mp;
#using scripts\mp\killstreaks\target_marker;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\killstreak;
#using scripts\mp\utility\killstreak_utility;

#namespace sentry_gun_mp;

function init() {
  killstreaks::registerkillstreak("sentry_gun", &sentry_gun::tryusesentryturretfromstruct);
  utility::registersharedfunc(#"sentry_gun", #"monitordamage", &sentryturret_monitordamage, 1);
  utility::registersharedfunc(#"sentry_gun", #"createhintobject", &sentryturret_createhintobject);
  utility::registersharedfunc(#"sentry_gun", #"gettargetmarker", &sentryturret_gettargetmarker);
  utility::registersharedfunc(#"sentry_gun", #"initsentrysettings", &sentryturret_initsentrysettings);
  utility::registersharedfunc(#"sentry_gun", #"allowpickupofturret", &sentryturret_canpickup);
  utility::registersharedfunc(#"sentry_gun", #"handlemovingplatform", &manual_turret_mp::manual_turret_handlemovingplatform);
  utility::registersharedfunc(#"sentry_gun", #"empstarted", &sentryturret_empstarted);
  utility::registersharedfunc(#"sentry_gun", #"empcleared", &sentryturret_empcleared);
  utility::registersharedfunc(#"sentry_gun", #"attachxrays", &sentryturret_attachxrays);
}

function sentryturret_gettargetmarker(streakinfo, ignorecancel) {
  assert(isPlayer(self), "<dev string:x24>");
  return target_marker::gettargetmarker(streakinfo, ignorecancel);
}

function sentryturret_createhintobject(hintpos, hinttype, hinticon, hintstring, priority, duration, onobstruction, hintdist, hintfov, usedist, usefov) {
  return gameobjects::createhintobject(hintpos, hinttype, hinticon, hintstring, priority, duration, onobstruction, hintdist, hintfov, usedist, usefov);
}

function sentryturret_monitordamage(turret) {
  assert(isPlayer(self), "<dev string:x24>");
  turret notify(#"monitordamageend");
  turret thread damage::monitordamage(turret.maxhealth, "hitequip", &sentryturret_handledeathdamage, &sentryturret_modifydamage, 1);
}

function sentryturret_handledeathdamage(data) {
  attacker = data.attacker;
  objweapon = data.objweapon;
  type = data.meansofdeath;
  damage = data.damage;
  config = level.sentrysettings[self.turrettype];
  notifyattacker = damage::onkillstreakkilled(config.streakname, attacker, objweapon, type, damage, config.scorepopup, config.vodestroyed, config.destroyedsplash);
  self notify(#"hash_59d20f63d8740ef8", attacker);
  explosivedamage = 0;

  if(type == "MOD_EXPLOSIVE" || type == "MOD_PROJECTILE" || type == "MOD_PROJECTILE_SPLASH" || type == "MOD_GRENADE_SPLASH" || type == "MOD_CRUSH") {
    explosivedamage = 1;
  }

  self notify(#"kill_turret", explosivedamage, 1);
}

function sentryturret_modifydamage(data) {
  var_8e762fda3a98df83 = level.sentrysettings["sentry_turret"];
  bundle = level.streakglobals.streakbundles["sentry_gun"];
  attacker = data.attacker;
  objweapon = data.objweapon;
  type = data.meansofdeath;
  damage = data.damage;
  modifieddamage = damage;

  if(level.var_deb9d2b3de25799b && utility::issharedfuncdefined(#"killstreak", #"getmodifieddamageusingdamagetuning")) {
    modifieddamage = self[[utility::getsharedfunc(#"killstreak", #"getmodifieddamageusingdamagetuning")]](attacker, objweapon, type, modifieddamage, self.maxhealth, bundle.var_20cb8f4e47f3353e, data);
  } else {
    modifieddamage = killstreak::getmodifiedantikillstreakdamage(attacker, objweapon, type, modifieddamage, self.maxhealth, 2, 3, 4, 12, 400);
  }

  if(!isDefined(self.damagetaken)) {
    self.damagetaken = 0;
  }

  if(isDefined(objweapon) && objweapon.basename == "throwstar_mp") {
    modifieddamage = 0;
  }

  var_9f6142336d9d2052 = self.damagetaken + modifieddamage;

  if(var_9f6142336d9d2052 >= var_8e762fda3a98df83.lowhealth && !self.damagedstate) {
    self.damagedstate = 1;
    self setscriptablepartstate("turret_damage", "on", 0);
  }

  return modifieddamage;
}

function sentryturret_initsentrysettings() {
  bundle = level.streakglobals.streakbundles["sentry_gun"];

  if(!isDefined(bundle)) {
    return;
  }

  assert(isDefined(bundle.maxhealth));
  assert(isDefined(bundle.sentrylowhealth));
  assert(isDefined(bundle.spawnweapon));
  level.sentrysettings["sentry_turret"] = spawnStruct();
  level.sentrysettings["sentry_turret"].health = 999999;
  level.sentrysettings["sentry_turret"].maxhealth = bundle.maxhealth ?? 650;
  level.sentrysettings["sentry_turret"].lowhealth = bundle.sentrylowhealth ?? level.sentrysettings["sentry_turret"].maxhealth * 0.5;
  level.sentrysettings["sentry_turret"].burstmin = 35;
  level.sentrysettings["sentry_turret"].burstmax = 70;
  level.sentrysettings["sentry_turret"].pausemin = 0.15;
  level.sentrysettings["sentry_turret"].pausemax = 0.25;
  level.sentrysettings["sentry_turret"].lockstrength = 6;
  level.sentrysettings["sentry_turret"].sentrymodeon = "sentry";
  level.sentrysettings["sentry_turret"].sentrymodeoff = "sentry_offline";
  level.sentrysettings["sentry_turret"].timeout = bundle.sentrytimeout ?? 120;
  level.sentrysettings["sentry_turret"].spinuptime = 0.65;
  level.sentrysettings["sentry_turret"].overheattime = 8;
  level.sentrysettings["sentry_turret"].cooldowntime = 0.3;
  level.sentrysettings["sentry_turret"].fxtime = 0.3;
  level.sentrysettings["sentry_turret"].streakname = "sentry_gun";
  level.sentrysettings["sentry_turret"].weaponinfo = bundle.spawnweapon ?? "sentry_turret_mp";
  level.sentrysettings["sentry_turret"].playerweaponinfo = "sentry_turret_mp";
  level.sentrysettings["sentry_turret"].modelbaseground = bundle.sentrymodelbaseground ?? "wpn_wm_p45_mg_auto_sentry_v0_mp";
  level.sentrysettings["sentry_turret"].modeldestroyedground = bundle.var_d9bd50c66af5083a ?? "wpn_wm_p45_mg_auto_sentry_v0_mp";
  level.sentrysettings["sentry_turret"].var_82765fcc48b457dc = bundle.var_30508d94d8d55a09;
  level.sentrysettings["sentry_turret"].var_8639f03182946365 = bundle.var_59750b2550aba598 ?? #"tag_flash";
  level.sentrysettings["sentry_turret"].placementhintstring = &"killstreaks_hints/sentry_gun_place";
  level.sentrysettings["sentry_turret"].ownerusehintstring = &"killstreaks_hints/sentry_use";
  level.sentrysettings["sentry_turret"].otherusehintstring = &"killstreaks_hints/sentry_other_use";
  level.sentrysettings["sentry_turret"].dismantlehintstring = &"killstreaks_hints/sentry_dismantle";
  level.sentrysettings["sentry_turret"].headicon = 1;
  level.sentrysettings["sentry_turret"].teamsplash = "used_sentry_gun";
  level.sentrysettings["sentry_turret"].destroyedsplash = "callout_destroyed_sentry_gun";
  level.sentrysettings["sentry_turret"].shouldsplash = 1;
  level.sentrysettings["sentry_turret"].votimeout = "sentry_gun_teamleader_crash";
  level.sentrysettings["sentry_turret"].vodestroyed = "sentry_gun_teamleader_crash";
  level.sentrysettings["sentry_turret"].scorepopup = "destroyed_sentry";
  level.sentrysettings["sentry_turret"].lightfxtag = "tag_fx";
  level.sentrysettings["sentry_turret"].iskillstreak = 1;
  level.sentrysettings["sentry_turret"].headiconoffset = (0, 0, 75);
}

function sentryturret_canpickup() {
  if(inventory_utility::isanymonitoredweaponswitchinprogress()) {
    return false;
  }

  if(killstreak_utility::iskillstreakdeployweapon(self getcurrentweapon())) {
    return false;
  }

  if(self.isjuggernaut) {
    hud_message::showerrormessage(%"killstreaks/jugg_cannot_be_picked_up");
    return false;
  }

  if(self isswimming()) {
    hud_message::showerrormessage(%"killstreaks/cannot_be_picked_up_water");
    return false;
  }

  if(!self isonground()) {
    return false;
  }

  if(self.oob) {
    return false;
  }

  return true;
}

function sentryturret_empstarted() {
  self setscriptablepartstate("empd", "active", 0);
}

function sentryturret_empcleared() {
  self setscriptablepartstate("empd", "neutral", 0);
}

function sentryturret_attachxrays(turret) {
  turret setentityhudoutlinedata(3, turret.team);
  return turret;
}