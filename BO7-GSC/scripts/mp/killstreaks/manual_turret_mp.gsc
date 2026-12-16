/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\manual_turret_mp.gsc
*******************************************************/

#using scripts\mp\killstreaks\manual_turret.gsc;
#using scripts\common\utility;
#using scripts\mp\damage;
#using scripts\mp\equipment;
#using scripts\mp\gameobjects;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\killstreaks\target_marker;
#using scripts\mp\movers;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\teams;

#namespace manual_turret_mp;

function init() {
  killstreaks::registerkillstreak("manual_turret", &manual_turret::tryusemanualturretfromstruct);
  init_manual_turret_settings();
  init_manual_turret_vo();
  utility::registersharedfunc(#"manual_turret", #"monitordamage", &manual_turret_monitordamage);
  utility::registersharedfunc(#"manual_turret", #"createhintobject", &manual_turret_createhintobject);
  utility::registersharedfunc(#"manual_turret", #"gettargetmarker", &manual_turret_gettargetmarker);
  utility::registersharedfunc(#"manual_turret", #"watchforplayerenteringlaststand", &manual_turret_laststandwatcher);
  utility::registersharedfunc(#"manual_turret", #"handlemovingplatform", &manual_turret_handlemovingplatform);
  utility::registersharedfunc(#"manual_turret", #"allowpickupofturret", &manual_turret_canpickup);
}

function init_manual_turret_settings() {
  level.sentrysettings["manual_turret"] = spawnStruct();
  level.sentrysettings["manual_turret"].health = 999999;
  level.sentrysettings["manual_turret"].maxhealth = 650;
  level.sentrysettings["manual_turret"].burstmin = 20;
  level.sentrysettings["manual_turret"].burstmax = 120;
  level.sentrysettings["manual_turret"].pausemin = 0.15;
  level.sentrysettings["manual_turret"].pausemax = 0.35;
  level.sentrysettings["manual_turret"].sentrymodeon = "manual";
  level.sentrysettings["manual_turret"].sentrymodeoff = "sentry_offline";
  level.sentrysettings["manual_turret"].ammo = 200;
  level.sentrysettings["manual_turret"].timeout = getdvarfloat(@ "hash_9775c39c335aab23", 90);
  level.sentrysettings["manual_turret"].spinuptime = 0.05;
  level.sentrysettings["manual_turret"].overheattime = 8;
  level.sentrysettings["manual_turret"].cooldowntime = 0.1;
  level.sentrysettings["manual_turret"].fxtime = 0.3;
  level.sentrysettings["manual_turret"].streakname = "manual_turret";
  level.sentrysettings["manual_turret"].weaponinfo = "manual_turret_mp";
  level.sentrysettings["manual_turret"].playerweaponinfo = "manual_turret_mp";
  level.sentrysettings["manual_turret"].scriptable = "ks_manual_turret_mp";
  level.sentrysettings["manual_turret"].modelbasecover = "killstreak_wm_mounted_turret";
  level.sentrysettings["manual_turret"].modelbaseground = "weapon_wm_mg_mobile_turret";
  level.sentrysettings["manual_turret"].modeldestroyedcover = "killstreak_wm_mounted_turret";
  level.sentrysettings["manual_turret"].modeldestroyedground = "weapon_wm_mg_mobile_turret";
  level.sentrysettings["manual_turret"].placementhintstring = &"killstreaks_hints/sentry_place";
  level.sentrysettings["manual_turret"].ownerusehintstring = &"killstreaks_hints/sentry_owner_use";
  level.sentrysettings["manual_turret"].otherusehintstring = &"killstreaks_hints/sentry_other_use";
  level.sentrysettings["manual_turret"].dismantlehintstring = &"killstreaks_hints/sentry_dismantle";
  level.sentrysettings["manual_turret"].headicon = 1;
  level.sentrysettings["manual_turret"].teamsplash = "used_manual_turret";
  level.sentrysettings["manual_turret"].destroyedsplash = "callout_destroyed_manual_turret";
  level.sentrysettings["manual_turret"].shouldsplash = 1;
  level.sentrysettings["manual_turret"].votimeout = "timeout_manual_turret";
  level.sentrysettings["manual_turret"].vodestroyed = "destroyed_manual_turret";
  level.sentrysettings["manual_turret"].scorepopup = "destroyed_manual_turret";
  level.sentrysettings["manual_turret"].lightfxtag = "tag_fx";
  level.sentrysettings["manual_turret"].iskillstreak = 1;
  level.sentrysettings["manual_turret"].headiconoffset = (0, 0, 75);
}

function init_manual_turret_vo() {
  game["dialog"]["manual_turret_low_ammo"] = "manual_turret_ammo_low";
  game["dialog"]["manual_turret_no_ammo"] = "manual_turret_no_ammo";
}

function manual_turret_equipment_wrapper(ref, slot, objweapon) {
  equipment_mp::takeequipment(slot);
  used = manual_turret::tryusemanualturret("manual_turret");

  if(!used) {
    equipment_mp::giveequipment("equip_shieldturret", slot);
    return;
  }

  init_manual_turret_settings();
  init_manual_turret_vo();
  utility::registersharedfunc(#"manual_turret", #"monitordamage", &manual_turret_monitordamage);
  utility::registersharedfunc(#"manual_turret", #"createhintobject", &manual_turret_createhintobject);
  utility::registersharedfunc(#"manual_turret", #"gettargetmarker", &manual_turret_gettargetmarker);
}

function manual_turret_gettargetmarker(streakinfo, ignorecancel) {
  assert(isPlayer(self), "<dev string:x24>");
  return target_marker::gettargetmarker(streakinfo, ignorecancel);
}

function manual_turret_createhintobject(hintpos, hinttype, hinticon, hintstring, priority, duration, onobstruction, hintdist, hintfov, usedist, usefov) {
  return gameobjects::createhintobject(hintpos, hinttype, hinticon, hintstring, priority, duration, onobstruction, hintdist, hintfov, usedist, usefov);
}

function manual_turret_monitordamage(maxhealth, damagefeedback, ondeathfunc, var_80e8ad8441f364d3, biskillstreak, rumble, resetdamagetaken) {
  damage::monitordamage(maxhealth, damagefeedback, ondeathfunc, var_80e8ad8441f364d3, biskillstreak, rumble, resetdamagetaken);
}

function manual_turret_getenemyplayers(team) {
  return teams::getenemyplayers(team);
}

function manual_turret_handlemovingplatform(turret) {
  if(isDefined(turret.moving_platform)) {
    data = spawnStruct();
    data.linkparent = turret.moving_platform;
    data.linkoffset = turret.moving_platform_offset;
    data.angleoffset = turret.moving_platform_angles_offset;
    data.endonstring = "carried";
    data.deathoverridecallback = &manualturret_moving_platform_death;
    turret thread movers::handle_moving_platforms(data);
  }
}

function manualturret_moving_platform_death(data) {
  self notify(#"death");
}

function manual_turret_laststandwatcher() {
  self endon(#"death_or_disconnect");
  self notify(#"hash_87c24a6587ec1a08");
  self endon(#"hash_87c24a6587ec1a08");
  self endon(#"turret_placement_finished");
  thread manual_turret::manualturret_clearplacementinstructions("last_stand_enter");
  self waittill(#"last_stand_enter");
  self notify(#"equip_deploy_cancel");
}

function manual_turret_canpickup() {
  if(inventory_utility::isanymonitoredweaponswitchinprogress()) {
    return false;
  }

  if(killstreak_utility::iskillstreakdeployweapon(self getcurrentweapon())) {
    return false;
  }

  return true;
}