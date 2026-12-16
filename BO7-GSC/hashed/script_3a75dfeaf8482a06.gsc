/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3a75dfeaf8482a06.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_32ef8d49c67aaef5;
#using script_33e3590e7eb028f3;
#using script_35ea2ad71d73089b;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_56e2519a4d33f9a2;
#using script_596b87215f1ff115;
#using script_5e0cc00f069082d4;
#using script_629fd7d4479d556d;
#using script_6995a3eb7d571a9f;
#using script_6b56b541550363b5;
#using script_86dd12fbdc320b2;
#using scripts\common\callbacks;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_tracking;
#using scripts\mp\damage;
#using scripts\mp\emp_debuff;
#using scripts\mp\gameobjects;

#namespace radiation_blast;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(getxhash("radiation_blast"), &function_cd77d690ae0c4563);
}

function private function_cd77d690ae0c4563() {
  bundle = level.streakglobals.streakbundles["radiation_blast"];
  killstreak_utility::registervisibilityomnvarforkillstreak("radiation_blast", "on", 29);
  killstreaks::registerkillstreak("radiation_blast", &function_e676c47d6809057f);
  level._effect["vfx_sat_core_strk_gammacore_screen_dist"] = loadfxasset("vfx_sat_core_strk_gammacore_screen_dist");
  utility::registersharedfunc(#"radiation_blast", #"createhintobject", &createhintobject);
  utility::registersharedfunc(#"radiation_blast", #"gettargetmarker", &gettargetmarker);
  utility::registersharedfunc(#"radiation_blast", #"allowpickupofturret", &function_93ca4f09d0d5e3f8);
  utility::registersharedfunc(#"radiation_blast", #"handlemovingplatform", &manual_turret_mp::manual_turret_handlemovingplatform);
  utility::registersharedfunc(#"radiation_blast", #"attachxrays", &function_e47b1649f2520b60);
  utility::registersharedfunc(#"radiation_blast", #"hack", &hack);
  level.sentrysettings["radiation_blast"] = spawnStruct();
  level.sentrysettings["radiation_blast"].health = 999999;
  level.sentrysettings["radiation_blast"].lockstrength = 6;
  level.sentrysettings["radiation_blast"].sentrymodeon = "sentry";
  level.sentrysettings["radiation_blast"].sentrymodeoff = "sentry_offline";
  level.sentrysettings["radiation_blast"].spinuptime = 0.65;
  level.sentrysettings["radiation_blast"].overheattime = 8;
  level.sentrysettings["radiation_blast"].cooldowntime = 0.3;
  level.sentrysettings["radiation_blast"].fxtime = 0.3;
  level.sentrysettings["radiation_blast"].streakname = "radiation_blast";
  level.sentrysettings["radiation_blast"].weaponinfo = bundle.spawnweapon ?? "sat_radiation_blast";
  level.sentrysettings["radiation_blast"].playerweaponinfo = bundle.deployweapon ?? "sat_deploy_radiation_blast_mp";
  level.sentrysettings["radiation_blast"].modelbaseground = bundle.var_8a813d89709d46a5 ?? "streak_sat_wm_radiation_blast_turret";
  level.sentrysettings["radiation_blast"].modeldestroyedground = bundle.var_5ede6a1098a35799 ?? "streak_sat_wm_radiation_blast_turret";
  level.sentrysettings["radiation_blast"].var_82765fcc48b457dc = bundle.var_30508d94d8d55a09;
  level.sentrysettings["radiation_blast"].var_8639f03182946365 = bundle.var_59750b2550aba598 ?? #"tag_flash";
  level.sentrysettings["radiation_blast"].mod = bundle.means_of_death ?? "MOD_FIRE";
  level.sentrysettings["radiation_blast"].placementhintstring = &"killstreaks_hints/radiation_blast_place";
  level.sentrysettings["radiation_blast"].ownerusehintstring = &"killstreaks_hints/radiation_blast_use";
  level.sentrysettings["radiation_blast"].otherusehintstring = &"hash_22edd4c0469a442c";
  level.sentrysettings["radiation_blast"].dismantlehintstring = &"killstreaks_hints/radiation_blast_dismantle";
  level.sentrysettings["radiation_blast"].headicon = 1;
  level.sentrysettings["radiation_blast"].destroyedsplash = "callout_destroyed_sentry_gun";
  level.sentrysettings["radiation_blast"].shouldsplash = 1;
  level.sentrysettings["radiation_blast"].votimeout = "sentry_gun_teamleader_crash";
  level.sentrysettings["radiation_blast"].vodestroyed = "sentry_gun_teamleader_crash";
  level.sentrysettings["radiation_blast"].scorepopup = "destroyed_sentry";
  level.sentrysettings["radiation_blast"].lightfxtag = "tag_fx";
  level.sentrysettings["radiation_blast"].iskillstreak = 1;
  level.sentrysettings["radiation_blast"].headiconoffset = (0, 0, 75);
  level.sentrysettings["radiation_blast"].var_6aafebc8092b3e23 = (bundle.var_4938d5a5660348d9 ?? 0) * 1000 + level.spawnprotectiontimer * 1000;
  level.var_4ee6fb337a3c7ac[level.sentrysettings["radiation_blast"].weaponinfo] = 1;
  val::group_register("radiation_blast_deploy", ["allow_movement", "allow_jump", "usability", "melee", "offhand_weapons", "supers", "killstreaks"]);
  callback::add(#"player_spawned", &on_player_spawned);
  utility::registersharedfunc(#"radiation_blast", #"gettargetmarker", &gettargetmarker);
  utility::flag_set("radiation_blast_initialized");

  setdevdvarifuninitialized(@ "hash_eafda08f2957ff20", 0);
}

function on_player_spawned(params) {
  self.var_2f5b6588a453ae1d = gettime() + int(level.sentrysettings["radiation_blast"].var_6aafebc8092b3e23);
}

function createhintobject(hintpos, hinttype, hinticon, hintstring, priority, duration, onobstruction, hintdist, hintfov, usedist, usefov) {
  return gameobjects::createhintobject(hintpos, hinttype, hinticon, hintstring, priority, duration, onobstruction, hintdist, hintfov, usedist, usefov);
}

function handledeathdamage(data) {
  attacker = data.attacker;
  objweapon = data.objweapon;
  type = data.meansofdeath;
  damage = data.damage;
  config = level.sentrysettings["radiation_blast"];
  notifyattacker = damage::onkillstreakkilled(config.streakname, attacker, objweapon, type, damage, config.scorepopup, config.vodestroyed, config.destroyedsplash);
  self notify(#"hash_59d20f63d8740ef8", attacker);
  explosivedamage = 0;

  if(type == "MOD_EXPLOSIVE" || type == "MOD_PROJECTILE" || type == "MOD_PROJECTILE_SPLASH" || type == "MOD_GRENADE_SPLASH" || type == "MOD_CRUSH") {
    explosivedamage = 1;
  }

  self notify(#"kill_turret", explosivedamage, 1, 0, 0, attacker);
}

function modifydamage(data) {
  bundle = level.streakglobals.streakbundles["radiation_blast"];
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

  if(isDefined(objweapon) && objweapon.basename == "throwstar_mp") {
    modifieddamage = 0;
  }

  return modifieddamage;
}

function function_93ca4f09d0d5e3f8() {
  return false;
}

function function_e47b1649f2520b60(turret) {
  turret setentityhudoutlinedata(3, turret.team);
  return turret;
}

function gettargetmarker(streakinfo, ignorecancel) {
  assert(isPlayer(self), "<dev string:x24>");
  return target_marker::gettargetmarker(streakinfo, ignorecancel);
}

function function_e676c47d6809057f(streakinfo) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  bundle = killstreak::function_85b2d8e857ab4898("radiation_blast");

  if(!isDefined(streakinfo.weaponname)) {
    streakinfo.weaponname = bundle.deployweapon;
  }

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  weapon_utility::saveweaponstates();
  endonnotify = "sentry_placement_failed";
  weaponobj = makeweapon(bundle.deployweapon);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"weapons"][#"watchforplacementfirestate"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self thread[[var_32dbca3143d9c4a5]](streakinfo, endonnotify, weaponobj);
  }

  deployresult = killstreakdeploy::streakdeploy_doweaponswitchdeploy(streakinfo, weaponobj, 1, undefined, undefined, &function_f3f553f06f22790e);

  if(!deployresult) {
    self notify(endonnotify);
    return false;
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      self notify(endonnotify);
      return false;
    }
  }

  if(!CARRY(streakinfo, 0)) {
    return false;
  }

  return true;
}

function private function_f3f553f06f22790e(streakinfo, switchresult, weaponobj) {
  if(!switchresult) {
    killstreakdeploy::getridofkillstreakdeployweapon(weaponobj);
  }
}

function private CARRY(streakinfo, var_ff3ad3c9d65b87ae) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  thread function_e797cf54c5e7471d(2);
  val::set("radiation_blast", "ladder", 0);
  marker = function_ad137095f80dfc4e(streakinfo, var_ff3ad3c9d65b87ae);

  if(!marker) {
    val::reset("radiation_blast", "ladder");
    return false;
  }

  val::group_set("radiation_blast_deploy", 0);
  player::_freezecontrols(1);
  thread unfreezecontrolsonroundend();
  var_1f928b160f6c87c3 = create(streakinfo, marker, 1.4);

  if(var_1f928b160f6c87c3) {
    place(streakinfo, var_1f928b160f6c87c3);
  } else {
    assertmsg("<dev string:x58>");
  }

  val::group_reset("radiation_blast_deploy");
  val::reset("radiation_blast", "ladder");
  self notify(#"hash_2a49ce094d3a7dcf");
  player::_freezecontrols(0);
  return isDefined(var_1f928b160f6c87c3);
}

function private unfreezecontrolsonroundend() {
  self endon(#"disconnect", #"hash_2a49ce094d3a7dcf");
  level waittill(#"round_switch");
  player::_freezecontrols(0);
}

function private function_e797cf54c5e7471d(delaytime) {
  self endon(#"death_or_disconnect");
  self endon(#"turret_placement_finished");
  level endon(#"game_ended");
  wait delaytime;
  self setclientomnvar("ui_turret_placement", 1);
  thread manual_turret::manualturret_clearplacementinstructions("death");
  thread manual_turret::manualturret_clearplacementinstructions("turret_placement_finished");
}

function private create(streakinfo, marker, delayspawntime) {
  bundle = killstreak::function_85b2d8e857ab4898("radiation_blast");

  if(!isDefined(delayspawntime)) {
    delayspawntime = 0;
  }

  var_4eef7d688f9f1db5 = bundle.deployedvehicle ?? "veh_remote_turret";
  spawndata = {
    #owner: self, #angles: marker.angles, #targetname: var_4eef7d688f9f1db5, #vehicletype: var_4eef7d688f9f1db5, #origin: marker.location
  };
  faildata = spawnStruct();
  turret = vehicle_tracking::spawn_vehicle(spawndata, faildata);

  if(!turret) {
    assertmsg("<dev string:x79>");
    return;
  }

  turret thread function_44cc4da12ed3031(self);
  turret.team = self.team;
  turret.teamfriendlyto = self.team;
  turret.owner = self;
  turret setotherent(turret.owner);
  turret setvehicleteam(turret.team);
  turret setnodeploy(1);
  turret.streakinfo = streakinfo;
  turret.turrettype = "radiation_blast";
  turret.shouldsplash = 1;
  turret.timeout = bundle.var_217db254ca29ec8f ?? 120;
  turret.lifetimeendtime = int(turret.timeout * 1000 + gettime());
  turret.maxtimeout = turret.timeout;
  turret.health = bundle.maxhealth ?? 900;
  turret.maxhealth = turret.health;
  turret.var_4c529b31a9f56a22 = turret.maxhealth * 2 / 3;
  turret.lowhealth = turret.maxhealth / 3;
  turret setCanDamage(0);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"radiation_blast"][#"attachxrays"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    turret = self[[var_32dbca3143d9c4a5]](turret);
  } else {
    turret = undefined;
  }

  turret.dangerzone = namespace_9d8e359c3b1041e5::addspawninfluencersharedfunc(#"hash_e83d99fb3357b241", turret.origin, turret.team, turret.owner, turret);

  var_ae24eaad32921ae2 = getdvarint(@ "hash_2c01d701bac5d9d3", 0);

  if(var_ae24eaad32921ae2) {
    turret.timeout = 9999;
  }

  turret setscriptablepartstate(#"visibility", #"hide");
  turret function_7f2194db8c3af979();
  turret emp_debuff::allow_emp(0);
  turretweapon = turret getturretweapon();

  if(turretweapon) {
    killstreaks::registerkillstreakdamagedealingweapon(turret.streakinfo.streakname, turretweapon.basename, #"medium");
  }

  if(isDefined(bundle.alertfulllength)) {
    turret thread killstreak_shared::function_585fb909f40d8659(turret.lifetimeendtime, bundle.alertfulllength, bundle.var_c3193942aa25f78, bundle.var_28e5801bce7f4815, bundle.var_b84c3eae995cb030, bundle.var_ed6c729701a7f3ed);
  }

  turret.colmodel = spawn("script_model", turret.origin);
  turret.colmodel.team = turret.team;
  turret.colmodel.owner = turret.owner;
  turret.colmodel setModel("streak_sat_vm_radiation_blast_turret_invis_base");
  turret.colmodel dontinterpolate();
  turret.colmodel hide();

  if(bundle.var_d4395803edd6f6c6) {
    turret.navbounds = createnavobstaclebybounds(turret.origin, (1, 1, 1) * bundle.var_d4395803edd6f6c6, turret.angles);
  }

  turret.marker = marker;

  if(self hasweapon(bundle.deployweapon)) {
    killstreak_utility::killstreak_switchbacklastweapon(bundle.deployweapon, 1, delayspawntime);
  }

  callback::callback("remote_sentry_deployed", {
    #player: self
  });
  utility::function_969f9f5596dba07a(turret, &function_fb3b9c035597125d);
  turret function_c3e9b183d05b5599();
  return turret;
}

function private function_44cc4da12ed3031(owner) {
  self endon(#"hash_db521cf8a268eb0a");
  owner waittill(#"death_or_disconnect");

  if(self) {
    vehicle_tracking::delete_vehicle(self);
  }
}

function private function_c3e9b183d05b5599() {
  killcament = spawn("script_model", self.origin);
  killcament setModel("tag_origin");
  killcament namespace_9d8e359c3b1041e5::setscriptmoverkillcamsharedfunc("turret");
  self.killcament = killcament;
  thread function_59337f2bee508e2(killcament);
}

function private function_59337f2bee508e2(killcament) {
  self endon(#"death");
  var_912453fa91d3563e = 0.22;
  var_f98c92f7975262e2 = 0.25;
  var_16d1bbec56a55ca4 = 10;
  var_2b296534a949828 = 0;

  while(true) {
    if(!isDefined(self)) {
      break;
    } else if(self.var_98a282a9d4f398d4) {
      dirvector = self.var_98a282a9d4f398d4 getcentroid() - killcament.origin;
      targetangles = vectortoangles(dirvector);
      targetangles = angleclamp180(targetangles);
      targetangles = (clamp(targetangles[0], -45, 45), targetangles[1], 0);
      killcament rotateTo(targetangles, var_912453fa91d3563e);
    } else if(!var_2b296534a949828) {
      targetangles = (var_16d1bbec56a55ca4, self.angles[1], 0);
      killcament rotateTo(targetangles, var_912453fa91d3563e);
      var_2b296534a949828 = 1;
    }

    killcamoffset = (-30, 0, 35);
    targetorigin = self.origin + rotatevector(killcamoffset, targetangles);
    killcament moveTo(targetorigin, var_f98c92f7975262e2);
    waitframe();
  }
}

function private function_fb3b9c035597125d() {
  self notify(#"kill_turret", 1, 0, 0);
}

function private place(streakinfo, turret) {
  bundle = killstreak::function_85b2d8e857ab4898("radiation_blast");
  turret.empapplycallback = &empstarted;
  turret.empremovecallback = &empremoved;

  if(!isDefined(self.placedsentries)) {
    self.placedsentries = [];
  }

  if(!isDefined(self.placedsentries[turret.turrettype])) {
    self.placedsentries[turret.turrettype] = [];
  }

  if(turret.shouldsplash) {
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"sound"][#"playkillstreakdeploydialog"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      self[[var_32dbca3143d9c4a5]](turret.streakinfo.streakname);
    }

    var_32dbca3143d9c4a5 = level.sharedfuncs[#"hud"][#"teamplayercardsplash"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      level thread[[var_32dbca3143d9c4a5]]("used_radiation_blast", self);
    }

    turret.shouldsplash = 0;
  }

  turret setCanDamage(1);
  turret setscriptablepartstate(#"visibility", #"show");
  turret dontinterpolate();
  marker = turret.marker;

  if(isDefined(marker.moving_platform)) {
    turret.moving_platform = marker.moving_platform;
    turret.moving_platform_offset = marker.moving_platform_offset;
    turret.moving_platform_angles_offset = marker.moving_platform_angles_offset;

    if(isDefined(turret.moving_platform.vehicletype)) {
      turret linkTo(turret.moving_platform);
    }
  }

  turret vehicle_teleport(marker.location, marker.angles, 0);
  turret setturrettargetlocalangles(marker.angles, 0, 1);
  turret clearturrettarget();
  turret setscriptablepartstate(#"turret_carry_state", #"turret_plant");
  turret setscriptablepartstate(#"lights", #"blinking");
  turret laseron();
  turret.colmodel show();
  turret.colmodel.angles = turret.angles;
  turret.colmodel.origin = turret.origin;
  turret.colmodel linkTo(turret);
  turret.streakref = turret.streakinfo.streakname;
  turret function_ff39707e077a7cc2();
  turret.owner.var_e73f627a785541a2[turret.streakinfo.streakname] = 0;
  self.placedsentries[turret.turrettype] = function_5713d46873b29625(self.placedsentries[turret.turrettype]);
  turretcount = self.placedsentries[turret.turrettype].size;

  if(turretcount + 1 > 1) {
    self.placedsentries[turret.turrettype][0] notify(#"kill_turret", 0, 0);
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"addtoactivekillstreaklist"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    turret[[var_32dbca3143d9c4a5]](turret.streakinfo.streakname, "Killstreak_Ground", self, 0, 1, undefined, undefined);
  }

  if(utility::issharedfuncdefined(#"game", #"handlemovingplatforms")) {
    data = spawnStruct();
    data.deathoverridecallback = &function_16e6287fee33b5c7;
    data.validateaccuratetouching = 1;
    var_756db33d31c779b9 = self getcurrentweapon();
    var_f84aff65ea873760 = var_756db33d31c779b9 function_11cf642482e762bc();

    if(var_f84aff65ea873760) {
      data.var_222269e8fc78589a = 1;
      var_ccafcd29cb34dad = 1.125;
      var_f8d962eedd0b6eb2 = 2.5;
      cylinderradius = var_f84aff65ea873760.var_79ac3e3bfe82e755 - var_f8d962eedd0b6eb2;
      cylinderheight = var_f84aff65ea873760.var_5e0312e37bd104d8;
      data.var_d2bee931242e8231 = (0, 0, cylinderheight / 2 + var_ccafcd29cb34dad);
      data.var_cd3c7db1377478bd = (cylinderradius, cylinderradius, cylinderheight / 2);

      if(getdvarint(@ "hash_a7065cc93537e1be", 0) == 1) {
        start = marker.location + (0, 0, var_ccafcd29cb34dad);
        end = start + (0, 0, cylinderheight);
        cylinder(start, end, cylinderradius, (1, 0, 0), 0, 300);
        start = marker.location + (0, 0, var_ccafcd29cb34dad + cylinderradius);
        end = start + (0, 0, cylinderheight - 2 * cylinderradius);
        capsule(start, end, cylinderradius, (0, 1, 0), 0, 300);
      }
    }

    if(isDefined(turret.moving_platform)) {
      data.linkparent = turret.moving_platform;
      data.linkoffset = turret.moving_platform_offset;
      data.angleoffset = turret.moving_platform_angles_offset;

      if(utility::function_c88d082fda96f51b(turret.moving_platform)) {
        data.var_f07590e06f628942 = 1;
      }
    }

    turret thread[[utility::getsharedfunc(#"game", #"handlemovingplatforms")]](data);
  }

  turret emp_debuff::allow_emp(1);
  thread function_a4ab66e278b719bc(turret, marker);
  turret thread function_7b6a98dfd8fb8441(self);
  turret function_38d0ec7d574b1095(turret.streakinfo.streakname);
  thread function_b4dd10d0f86f1a43(turret);
  thread function_c3b770691f1a9620(turret);
  thread function_2b474ed2a1cc3c91(turret);
  thread watchgameend(turret);
  thread watchdamage(turret);

  if(level.gametypebundle.var_711e33239e4c9925) {
    thread watchcancel(turret);
  }

  turret utility::ent_flag_set("remote_sentry_deployed");
  self.placedsentries[turret.turrettype][turretcount] = turret;

  if(!isDefined(level.var_80c6e313f9c36e80)) {
    level.var_80c6e313f9c36e80 = [];
  }

  level.var_80c6e313f9c36e80[level.var_80c6e313f9c36e80.size] = turret;
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"radiation_blast"][#"munitionused"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]]();
  }

  turret thread function_52234c4101999057(streakinfo);
  turret notify(#"hash_db521cf8a268eb0a");
}

function watchdamage(turret) {
  turret endon(#"kill_turret");
  self endon(#"disconnect");
  level endon(#"game_ended");
  monitordamage(turret);
}

function monitordamage(turret) {
  assert(isPlayer(self), "<dev string:x24>");

  if(utility::issharedfuncdefined(#"damage", #"monitordamage")) {
    turret notify(#"monitordamageend");
    turret thread[[utility::getsharedfunc(#"damage", #"monitordamage")]](turret.maxhealth, "hitequip", &handledeathdamage, &modifydamage, 1);
  }
}

function private function_ad137095f80dfc4e(streakinfo, var_ff3ad3c9d65b87ae) {
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"radiation_blast"][#"watchforplayerenteringlaststand"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self thread[[var_32dbca3143d9c4a5]]();
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"radiation_blast"][#"gettargetmarker"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    marker = self[[var_32dbca3143d9c4a5]](streakinfo, var_ff3ad3c9d65b87ae);
  } else {
    marker = undefined;
  }

  self notify(#"turret_placement_finished");

  if(marker.string == "equip_deploy_end" || marker.string == "equip_deploy_cancel") {
    if(player::isreallyalive()) {
      killstreak_utility::killstreak_switchbacklastweapon(streakinfo.bundle.deployweapon);
    }

    return;
  }

  assert(marker.location, "<dev string:x98>");
  return marker;
}

function private function_ff39707e077a7cc2() {
  if(self && game_utility::function_985c90b550503e0d()) {
    return;
  }

  game_utility::questcircle_create("Radiation_Blast", self.origin, 0, self.owner);
  game_utility::questcircle_showtoall();
  thread function_9e352e1e03aafafa();
}

function private function_9e352e1e03aafafa() {
  self notify(#"hash_f31080f65357f86");
  self endon(#"hash_f31080f65357f86");

  while(self && game_utility::function_985c90b550503e0d()) {
    if(self.radiationradius) {
      game_utility::questcircle_move(self.origin);
      game_utility::function_d46d8731ed9d281(self.radiationradius);
    }

    waitframe();
  }
}

function private function_7f2194db8c3af979() {
  if(self && game_utility::function_985c90b550503e0d()) {
    game_utility::questcircle_hidefromall();
    game_utility::questcircle_delete();
  }
}

function private empstarted(data) {
  disable();
  self setscriptablepartstate(#"empd", #"on", 0);
}

function private empremoved() {
  enable();

  if(self.var_7568cab78e4268cc <= 0) {
    self setscriptablepartstate(#"empd", #"off", 0);
  }
}

function private function_16e6287fee33b5c7(data) {
  self notify(#"kill_turret", 1, 1, 0);
}

function private function_a4ab66e278b719bc(turret, marker) {
  turret endon(#"kill_turret");
  level endon(#"game_ended");
  wait 0.25;

  if(marker.visual) {
    marker.visual delete();
  }
}

function private function_7b6a98dfd8fb8441(owner) {
  self notify(#"hash_ee4252d1f2055714");
  self endon(#"hash_ee4252d1f2055714");
  turret = self;
  turret endon(#"death");
  turret endon(#"hash_e78a81b571901528");

  while(true) {
    var_c3bb3c0be331bbf3 = owner function_a365f47836f472d2();

    if(turret.var_b36da400d4dde102 && !var_c3bb3c0be331bbf3) {
      turret.var_b36da400d4dde102 = undefined;
    } else if(var_c3bb3c0be331bbf3) {
      turret.var_b36da400d4dde102 = 1;
    }

    wait 0.1;
  }
}

function private function_a365f47836f472d2() {
  return !player::isreallyalive() || player::isinlaststand(self);
}

function function_38d0ec7d574b1095(streakname) {
  killstreakvehicle = self;
  scorepopup = "destroyed_" + streakname;
  vodestroyed = "destroyed_" + streakname;
  destroyedsplash = "callout_destroyed_" + streakname;
  premoddamagecallback = &premoddamagecallback;
  deathcallback = &handledeathdamage;
  namespace_9d8e359c3b1041e5::killstreak_setupvehicledamagefunctionalitysharedfunc(streakname, killstreakvehicle, scorepopup, vodestroyed, destroyedsplash, undefined, undefined, premoddamagecallback, undefined, deathcallback);
  vehicle_tracking::register_instance(self, self.owner, self.owner.team);
  vehicle_occupancy::register_instance(self);
}

function premoddamagecallback(data) {
  if(data.meansofdeath == "MOD_TRIGGER_HURT") {
    return false;
  }

  if(level.var_deb9d2b3de25799b && utility::issharedfuncdefined(#"killstreak", #"getmodifieddamageusingdamagetuning")) {
    bundle = self.streakinfo.bundle;
    data.iskillstreak = 1;
    data.damage = self[[utility::getsharedfunc(#"killstreak", #"getmodifieddamageusingdamagetuning")]](data.attacker, data.objweapon, data.meansofdeath, data.damage, self.maxhealth, bundle.var_20cb8f4e47f3353e, data);
  }

  if(!isDefined(self.damagetaken)) {
    self.damagetaken = 0;
  }

  remaininghealth = self.maxhealth - self.damagetaken - data.damage;

  if(remaininghealth < self.var_4c529b31a9f56a22 && !self.damagedstate) {
    self.damagedstate = 1;
    self setscriptablepartstate(#"turret_damage", #"damaged_light", 0);
  } else if(remaininghealth < self.lowhealth && self.damagedstate != 2) {
    self.damagedstate = 2;
    self setscriptablepartstate(#"turret_damage", #"damaged_heavy", 0);
  }

  return true;
}

function private function_b4dd10d0f86f1a43(turret) {
  turret endon(#"hash_e78a81b571901528");
  turret waittill(#"kill_turret", skipshutdown, wasdestroyed, var_fb6856e26b007506, var_d8d5272b051a15ee, attacker);
  turret notify(#"remote_sentry_death");
  turret notify(#"death");
  turret function_a568b2cd41495e07(skipshutdown, wasdestroyed, var_fb6856e26b007506, var_d8d5272b051a15ee, attacker);
  delay = skipshutdown && var_fb6856e26b007506 ? 0 : 0.2;
  turret function_c92f9aee25ff6fe8(delay);
}

function private function_c92f9aee25ff6fe8(delay) {
  turret = self;
  turret utility::ent_flag_clear("remote_sentry_deployed");

  if(isDefined(turret.killcament)) {
    turret.killcament delete();
  }

  if(isDefined(turret.useownerobj)) {
    turret.useownerobj delete();
  }

  if(isDefined(turret.useotherobj)) {
    turret.useotherobj delete();
  }

  if(isDefined(turret.colmodel)) {
    turret.colmodel delete();
  }

  if(isDefined(turret.navbounds)) {
    destroynavobstacle(turret.navbounds);
    turret.navbounds = undefined;
  }

  if(isDefined(turret.dangerzone)) {
    turret.dangerzone = undefined;
  }

  if(delay) {
    wait delay;
  }

  if(turret) {
    vehicle_occupancy::deregister_instance(turret);
    vehicle_tracking::deregister_instance(turret);
    turret vehicle_tracking::delete_vehicle(turret);
  }
}

function private function_a568b2cd41495e07(skipshutdown, wasdestroyed, var_fb6856e26b007506, var_d8d5272b051a15ee = 0, attacker) {
  turret = self;
  owner = turret.owner;

  if(turret) {
    turret setscriptablepartstate(#"sfx", #"neutral");
  }

  if(owner) {
    if(!turret.var_a634fe6f7264e95d) {
      turret.streakinfo.expiredbydeath = istrue(wasdestroyed);
      owner killstreak_utility::recordkillstreakendstats(turret.streakinfo);
    }
  }

  if(wasdestroyed && !turret.var_a634fe6f7264e95d && attacker != owner) {
    owner killstreak_utility::playkillstreakteamleaderdialog(turret.streakinfo, undefined, #"destroyed");
  }

  turret.var_c3c4d711e69d5ab9 = 1;
  turret function_7f2194db8c3af979();
  turret function_3d11c2e226e80767();

  if(!skipshutdown) {
    turret setscriptablepartstate(#"shutdown", #"on");
    turret setscriptablepartstate(#"turret_carry_state", #"off");
    turret setCanDamage(0);
    turret setscriptablepartstate(#"explode", #"regular");
    turret setscriptablepartstate(#"vfx", #"neutral");
    turret setscriptablepartstate(#"pulse sfx", #"neutral");
    turret setscriptablepartstate(#"sfx", #"neutral");

    if(isDefined(turret.colmodel)) {
      turret.colmodel delete();
    }

    wait 2;
  } else if(!var_fb6856e26b007506) {
    var_8a191f37d248ee77 = var_d8d5272b051a15ee ? "regular" : "violent";
    turret setscriptablepartstate(#"explode", var_8a191f37d248ee77);
    turret setscriptablepartstate(#"vfx", #"neutral");
    turret setscriptablepartstate(#"pulse sfx", #"neutral");
    turret setscriptablepartstate(#"sfx", #"neutral");
  }

  if(!turret.var_a634fe6f7264e95d) {
    level callback::callback(#"killstreak_finish_use", {
      #streakinfo: turret.streakinfo
    });
  }
}

function private function_c3b770691f1a9620(turret) {
  turret endon(#"kill_turret");
  turret endon(#"hash_e78a81b571901528");
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(turret.maxtimeout < 0) {
    return;
  }

  var_f1d0df94595a00fa = gettime();

  while(turret.timeout > 0) {
    if(!self.var_71b8d0f973d4bc71) {
      var_4c5d15cdeda35583 = gettime() - var_f1d0df94595a00fa;
      turret.timeout -= var_4c5d15cdeda35583 * 0.001;
      var_21622e853a32f8a4 = clamp(turret.timeout / turret.maxtimeout, 0, 1);
      self setclientomnvar("ui_killstreak_lifetime", var_21622e853a32f8a4);
      self setclientomnvar("ui_killstreak_countdown", int(100 * var_21622e853a32f8a4));
      var_f1d0df94595a00fa = gettime();
    }

    waitframe();
  }

  turret function_3d11c2e226e80767();
  killstreak_utility::playkillstreakteamleaderdialog(turret.streakinfo, undefined, #"leave");
  turret notify(#"kill_turret", 0, 0, 0);
}

function private function_2b474ed2a1cc3c91(turret) {
  turret endon(#"kill_turret");
  turret endon(#"hash_e78a81b571901528");
  utility::waittill_any("disconnect", "joined_team", "joined_spectators");
  turret notify(#"kill_turret", 0, 0, 0);
}

function private watchcancel(turret) {
  turret endon(#"kill_turret");
  turret endon(#"hash_e78a81b571901528");
  self waittill(#"killstreak_cancel");
  turret notify(#"kill_turret", 1, 0, 1);
}

function private watchgameend(turret) {
  turret endon(#"kill_turret");
  level waittill(#"game_ended");

  if(self && turret.streakinfo) {
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"hash_bf17c172d25e8b3d"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      self[[var_32dbca3143d9c4a5]](turret.streakinfo);
    }
  }

  turret notify(#"kill_turret", 0, 0, 0);
}

function private disable() {
  if(!isDefined(self.var_7568cab78e4268cc)) {
    self.var_7568cab78e4268cc = 0;
  }

  self.var_7568cab78e4268cc++;
  self.radiationradius = 0;

  if(self.var_7568cab78e4268cc == 1) {
    self setscriptablepartstate(#"lid", #"closed", 0);
  }

  function_9e8ecd1994c190d1(self);
}

function private enable() {
  if(!isDefined(self.var_7568cab78e4268cc)) {
    self.var_7568cab78e4268cc = 1;
  }

  self.var_7568cab78e4268cc--;

  if(self.var_7568cab78e4268cc <= 0) {
    self setscriptablepartstate(#"lid", #"open", 0);
  }
}

function private hack(hackeffect, attacker) {
  if(hackeffect.var_30e7de3d76d5a085) {
    STEAL(hackeffect, attacker);
    return;
  }

  disable();
  self setscriptablepartstate(#"hacked", #"hacked", 0);
  self endon(#"death", #"kill_turret", #"hash_e78a81b571901528");
  wait(hackeffect.hackduration ?? 10000) * 0.001;

  if(self) {
    enable();
    self setscriptablepartstate(#"hacked", #"off", 0);
  }
}

function private STEAL(hackeffect, attacker) {
  bundle = killstreak::function_85b2d8e857ab4898("radiation_blast");
  self setscriptablepartstate(#"hacked", #"stolen", 0);
  turret = self;
  oldowner = turret.owner;
  newowner = attacker;
  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: self.streakinfo
  });
  turret utility::callsharedfunc(#"killstreak", #"removefromactivekillstreaklist", turret.entnum ?? utility::get_entity_number(turret));
  vehicle_occupancy::deregister_instance(turret);
  vehicle_tracking::deregister_instance(turret);
  turret notify(#"hash_e78a81b571901528");
  turret.team = newowner.team;
  turret.teamfriendlyto = newowner.team;
  turret.owner = newowner;
  turret.colmodel.team = turret.team;
  turret.colmodel.owner = turret.owner;
  turret setotherent(turret.owner);
  turret setvehicleteam(turret.team);
  turret.timeout = bundle.var_217db254ca29ec8f ?? 120;
  turret.maxtimeout = turret.timeout;
  turret.health = bundle.maxhealth ?? 900;
  turret.maxhealth = turret.health;
  turret.var_4c529b31a9f56a22 = turret.maxhealth * 2 / 3;
  turret.lowhealth = turret.maxhealth / 3;
  turret.damagetaken = 0;
  turret.damagedstate = undefined;
  turret.var_a634fe6f7264e95d = 1;
  turret clearturrettarget();
  oldowner.placedsentries[turret.turrettype] = arrayremove(oldowner.placedsentries[turret.turrettype], turret);

  if(!isDefined(newowner.placedsentries)) {
    newowner.placedsentries = [];
  }

  if(!isDefined(newowner.placedsentries[turret.turrettype])) {
    newowner.placedsentries[turret.turrettype] = [];
  }

  newowner.placedsentries[turret.turrettype] = function_5713d46873b29625(newowner.placedsentries[turret.turrettype]);
  turretcount = newowner.placedsentries[turret.turrettype].size;
  newowner.placedsentries[turret.turrettype][turretcount] = turret;

  if(turretcount + 1 > 1) {
    newowner.placedsentries[turret.turrettype][0] notify(#"kill_turret", 0, 0);
  }

  vehicle_tracking::register_instance(turret, newowner, newowner.team);
  vehicle_occupancy::register_instance(turret);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"addtoactivekillstreaklist"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    turret[[var_32dbca3143d9c4a5]](turret.streakinfo.streakname, "Killstreak_Ground", newowner, 0, 1, undefined, undefined);
  }

  turret thread function_7b6a98dfd8fb8441(newowner);
  newowner thread function_b4dd10d0f86f1a43(turret);
  newowner thread function_c3b770691f1a9620(turret);
  newowner thread function_2b474ed2a1cc3c91(turret);
  newowner thread watchdamage(turret);
  turret setscriptablepartstate(#"empd", #"off", 0);
  turret setscriptablepartstate(#"vfx", #"neutral", 0);
  turret setscriptablepartstate(#"pulse sfx", #"neutral", 0);
  turret setscriptablepartstate(#"sfx", #"neutral", 0);
  turret setscriptablepartstate(#"turret_damage", #"off", 0);
  turret function_7f2194db8c3af979();
  turret.var_7568cab78e4268cc = undefined;
  turret thread function_52234c4101999057(turret.streakinfo);
}

function private function_52234c4101999057(streakinfo) {
  self notify(#"hash_e623fb4336d222e5");
  self endon(#"hash_e623fb4336d222e5");
  self endon(#"death", #"kill_turret", #"hash_e78a81b571901528");
  self.owner endon(#"disconnect");
  level endon(#"game_ended");
  bundle = self.owner killstreak::function_85b2d8e857ab4898("radiation_blast");
  var_f0d9b344951523e = bundle.var_944515cb25322e0b ?? 0;
  waitsec = bundle.var_99cccb02705f4535 ?? 2;
  var_bc73c21283a494b5 = 0.15;
  var_506251a01caeb897 = bundle.var_d15726a12ca3d919 ?? 8;
  var_4fdc305531e3e8d6 = bundle.var_b426bb14b3cfebc3 ?? 25;
  var_a8dedea8f13f5860 = (bundle.var_3dacbf0db61eb165 ?? 1) * var_4fdc305531e3e8d6;
  var_a1deee610926dba = (bundle.var_e354c400bc296929 ?? 0.25) * 1000;
  var_8eb462983119734d = var_506251a01caeb897 * 1000;
  var_4fec39d6bafcb3fd = 3.3;
  var_d0eec4b6a5acd92e = var_506251a01caeb897 - var_4fec39d6bafcb3fd;
  var_d0da9bd70a13b68 = [[0, 0], [0.105, 0.32], [0.203, 0.557], [0.315, 0.75], [0.415, 0.883], [0.517, 0.963], [0.6, 1], [1, 1]];
  self.radiationradius = 0;
  var_886d54d9be8eaac = bundle.var_21231bb72f9daf03 ?? 1000;

  if(self) {
    self setscriptablepartstate(#"sfx", #"active");
  }

  wait var_f0d9b344951523e;

  while(self) {
    self setscriptablepartstate(#"vfx", #"active");
    self setscriptablepartstate(#"pulse sfx", #"active");
    thread function_67af32967f79ec36(var_d0eec4b6a5acd92e);
    function_43626612808ab66c();

    foreach(entry in self.var_c0d9eb119c60f3b8) {
      entry.var_f5171632a192cd55 playLoopSound(#"kls_gamma_core_shell_lp");
    }

    var_defe2d0089c0ddeb = gettime();
    endtime = var_defe2d0089c0ddeb + var_8eb462983119734d;

    while(gettime() < endtime && self) {
      if(self.var_7568cab78e4268cc > 0) {
        self.radiationradius = 0;
        var_defe2d0089c0ddeb = gettime();
        endtime = var_defe2d0089c0ddeb + var_8eb462983119734d;
      } else {
        currenttime = gettime();
        var_81728c0aa9b2df46 = (currenttime - var_defe2d0089c0ddeb) / var_8eb462983119734d;
        radiuspercent = function_edbdbcee2a4a42c9(var_d0da9bd70a13b68, var_81728c0aa9b2df46);
        self.radiationradius = radiuspercent * var_886d54d9be8eaac;
      }

      if(self.streakinfo.bundle.var_2dc110e91b803712) {
        function_d3abff7c5b0f7f5a();
      } else {
        function_c46d9d1b8ee7481b();
      }

      function_2aa7673adb74eb42(self.validtargets, self.radiationradius, var_a1deee610926dba, var_4fdc305531e3e8d6, var_a8dedea8f13f5860);
      function_9e8ecd1994c190d1(self);
      waitframe();
    }

    if(self) {
      foreach(entry in self.var_c0d9eb119c60f3b8) {
        entry.var_f5171632a192cd55 stoploopsound();
      }

      self.radiationradius = 0;

      if(self.streakinfo.bundle.var_2dc110e91b803712) {
        function_d3abff7c5b0f7f5a();
      } else {
        function_c46d9d1b8ee7481b();
      }

      function_9e8ecd1994c190d1(self);
    }

    wait waitsec - var_bc73c21283a494b5;

    if(self) {
      self setscriptablepartstate(#"lid", #"open");
    }

    wait var_bc73c21283a494b5;
  }
}

function private function_c46d9d1b8ee7481b() {
  if(!self || self.var_e0d70eb2bb7d7258) {
    return;
  }

  function_43626612808ab66c();

  if(!isDefined(self.validtargets)) {
    self.validtargets = [];
  }

  var_f7431e5df9ddae47 = [];
  var_9f4dee856f969412 = [];

  if(level.teambased && isDefined(self.team)) {
    enemyteam = team_utility::getenemyteams(self.team);
  }

  var_f7431e5df9ddae47 = self.validtargets;
  var_9f4dee856f969412 = isDefined(enemyteam) ? getplayersinradius(self.origin, self.radiationradius, undefined, undefined, undefined, enemyteam) : getplayersinradius(self.origin, self.radiationradius, undefined, undefined, self.owner);
  var_84660ef85fae3fd9 = [];

  foreach(target in var_9f4dee856f969412) {
    if(!target.isjuggernaut) {
      var_84660ef85fae3fd9[var_84660ef85fae3fd9.size] = target;
    }
  }

  self.validtargets = var_84660ef85fae3fd9;

  foreach(player in var_84660ef85fae3fd9) {
    if(!arraycontains(var_f7431e5df9ddae47, player)) {
      player function_fd4d6538dffb3db6(self);
    }
  }

  foreach(player in var_f7431e5df9ddae47) {
    if(!arraycontains(var_84660ef85fae3fd9, player)) {
      player function_7d36f2a1142c2142(self);
    }
  }
}

function private function_d3abff7c5b0f7f5a() {
  if(!self || self.var_e0d70eb2bb7d7258) {
    return;
  }

  if(!isDefined(self.validtargets)) {
    self.validtargets = [];
  }

  var_9f4dee856f969412 = [];

  if(level.teambased && isDefined(self.team)) {
    enemyteam = team_utility::getenemyteams(self.team);
  }

  var_9f4dee856f969412 = isDefined(enemyteam) ? getplayersandaiarrayinradius(self.origin, self.radiationradius, enemyteam) : getplayersandaiarrayinradius(self.origin, self.radiationradius);
  self.validtargets = var_9f4dee856f969412;
}

function private function_fd4d6538dffb3db6(turret) {
  if(!isPlayer(self)) {
    return;
  }

  bundle = killstreak::function_85b2d8e857ab4898("radiation_blast");

  if(bundle.var_941f3a5f9d2d2684) {
    [[level.sharedfuncs[#"fullscreenfx"][#"hash_382df7654f0561bd"]]]({
      #postfxbundlename: bundle.var_941f3a5f9d2d2684
    }, 1, 1);
  }

  self setscriptablepartstate(#"radiation_blast_fx", #"radiation_blast_fx_on", 0);
}

function private function_7d36f2a1142c2142(turret) {
  if(!isPlayer(self)) {
    return;
  }

  bundle = killstreak::function_85b2d8e857ab4898("radiation_blast");
  self.var_8a080ef2dc068f97 = undefined;

  if(bundle.var_941f3a5f9d2d2684) {
    [[level.sharedfuncs[#"fullscreenfx"][#"hash_494b07757cd511a5"]]]({
      #postfxbundlename: bundle.var_941f3a5f9d2d2684
    });
  }

  self setscriptablepartstate(#"radiation_blast_fx", #"radiation_blast_fx_deactivate", 0);
}

function private function_3d11c2e226e80767() {
  foreach(player in self.validtargets) {
    player function_7d36f2a1142c2142(self);
  }

  if(self) {
    self.validtargets = undefined;
  }

  foreach(entry in self.var_c0d9eb119c60f3b8) {
    entry.var_f5171632a192cd55 delete();
  }

  self.var_c0d9eb119c60f3b8 = undefined;
  self.var_e0d70eb2bb7d7258 = 1;
}

function private function_fde95fad20cb8ac3(targets) {
  besttarget = undefined;

  foreach(ent in targets) {
    if(isPlayer(ent)) {
      if(!besttarget || besttarget.health > ent.health) {
        besttarget = ent;
      }
    }
  }

  self.var_98a282a9d4f398d4 = besttarget ?? self.var_98a282a9d4f398d4;
}

function private function_2aa7673adb74eb42(targets, radius, var_a1deee610926dba, var_cd3c16cf48d2d22f, var_9bb5404243fafc31) {
  if(!(self.var_7568cab78e4268cc > 0)) {
    currenttime = gettime();

    if(!self.var_897f7811ba537a3e || self.var_897f7811ba537a3e <= currenttime) {
      function_fde95fad20cb8ac3(targets);
      self.var_897f7811ba537a3e = currenttime + 1200;
    }

    foreach(ent in targets) {
      if(ent.var_2f5b6588a453ae1d > currenttime) {
        continue;
      }

      if(!ent.var_8a080ef2dc068f97 || ent.var_8a080ef2dc068f97 <= currenttime) {
        if(isPlayer(ent)) {
          if(ent ismeatshieldvictim()) {
            ent stopmeatshield(9);
          }
        }

        if(isPlayer(ent) && isDefined(ent.perks["specialty_gas_immunity"])) {
          ent dodamage(var_9bb5404243fafc31, self.origin, self.owner, self, "MOD_FIRE", level.sentrysettings["radiation_blast"].weaponinfo, "torso_lower");
        } else {
          if(self.streakinfo.bundle.var_2dc110e91b803712) {
            var_314c5461b6c49c0f = ent.origin;
          }

          if(!isDefined(var_314c5461b6c49c0f)) {
            var_314c5461b6c49c0f = self.origin;
          }

          ent dodamage(var_cd3c16cf48d2d22f, var_314c5461b6c49c0f, self.owner, self, level.sentrysettings["radiation_blast"].mod, level.sentrysettings["radiation_blast"].weaponinfo, "torso_lower");
        }

        ent.var_8a080ef2dc068f97 = currenttime + var_a1deee610926dba;
      }
    }
  }
}

function private function_9e8ecd1994c190d1(turret) {
  if(turret) {
    if(turret.radiationradius > 0) {
      turret setscriptablepartstate(#"vfx", #"active");
      turret setscriptablepartstate(#"pulse sfx", #"active");

      if(!turret.var_7568cab78e4268cc) {
        turret function_ff39707e077a7cc2();
      }
    } else {
      turret setscriptablepartstate(#"vfx", #"neutral");
      turret setscriptablepartstate(#"pulse sfx", #"neutral");
      turret function_7f2194db8c3af979();
    }
  }

  if(getdvarint(@ "hash_eafda08f2957ff20") > 0 && turret) {
    if(!(self.var_7568cab78e4268cc > 0)) {
      thread debug_utility::drawsphere(turret.origin, turret.radiationradius, 0.0166667, (1, 0, 0));
    }
  }

}

function private function_67af32967f79ec36(var_d0eec4b6a5acd92e) {
  wait var_d0eec4b6a5acd92e;

  if(self) {
    self setscriptablepartstate(#"lid", #"closed");
  }
}

function private function_43626612808ab66c() {
  if(!self) {
    return;
  }

  if(!isDefined(self.var_388a7c1f578a6431)) {
    self.var_388a7c1f578a6431 = [];
  }

  var_f7431e5df9ddae47 = [];
  var_9f4dee856f969412 = [];
  var_f7431e5df9ddae47 = self.var_388a7c1f578a6431;
  var_9f4dee856f969412 = getplayersinradius(self.origin, 2000);
  self.var_388a7c1f578a6431 = var_9f4dee856f969412;

  foreach(player in var_9f4dee856f969412) {
    if(!arraycontains(var_f7431e5df9ddae47, player)) {
      player function_b88e64ca59c3d374(self);
    }
  }

  foreach(player in var_f7431e5df9ddae47) {
    if(!arraycontains(var_9f4dee856f969412, player)) {
      player function_cc772be46d874848(self);
    }
  }

  function_c8e520a780df1455();
}

function private function_c8e520a780df1455() {
  foreach(entry in self.var_c0d9eb119c60f3b8) {
    if(self.radiationradius > 0 && entry.player && entry.var_f5171632a192cd55) {
      entry.var_f5171632a192cd55.origin = self.origin + vectorNormalize(entry.player getEye() - self.origin) * self.radiationradius;
    }
  }
}

function private function_b88e64ca59c3d374(turret) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(turret.var_c0d9eb119c60f3b8)) {
    turret.var_c0d9eb119c60f3b8 = [];
  }

  playerid = self getentitynumber();
  var_f5171632a192cd55 = spawn("script_origin", turret.origin);
  var_f5171632a192cd55 showonlytoplayer(self);

  if(turret.radiationradius > 0) {
    var_f5171632a192cd55 playLoopSound(#"kls_gamma_core_shell_lp");
  }

  turret.var_c0d9eb119c60f3b8[playerid] = {
    #var_f5171632a192cd55: var_f5171632a192cd55, #player: self
  };
}

function private function_cc772be46d874848(turret) {
  if(!isPlayer(self)) {
    return;
  }

  playerid = self getentitynumber();

  if(turret.var_c0d9eb119c60f3b8[playerid]) {
    turret.var_c0d9eb119c60f3b8[playerid].var_f5171632a192cd55 delete();
    turret.var_c0d9eb119c60f3b8[playerid] = undefined;
  }
}

function private function_edbdbcee2a4a42c9(points, var_81728c0aa9b2df46) {
  if(!isDefined(points) || !points.size) {
    return 0;
  }

  var_3d58ca4e1c544750 = points[0][0];
  var_3d58cb4e1c544983 = points[0][1];
  var_3f8314e9ac8ca3fe = points[points.size - 1][0];
  var_3f8315e9ac8ca631 = points[points.size - 1][1];

  if(var_81728c0aa9b2df46 <= var_3d58ca4e1c544750) {
    return var_3d58cb4e1c544983;
  }

  if(var_81728c0aa9b2df46 >= var_3f8314e9ac8ca3fe) {
    return var_3f8315e9ac8ca631;
  }

  for(i = 0; i < points.size - 1; i++) {
    var_e84dbb253d793c86 = points[i][0];
    var_3d5e49b844dcca3b = points[i][1];
    x1 = points[i + 1][0];
    y1 = points[i + 1][1];

    if(var_81728c0aa9b2df46 <= x1) {
      if(x1 == var_e84dbb253d793c86) {
        return y1;
      }

      t = (var_81728c0aa9b2df46 - var_e84dbb253d793c86) / (x1 - var_e84dbb253d793c86);
      return (var_3d5e49b844dcca3b + (y1 - var_3d5e49b844dcca3b) * t);
    }
  }

  return var_3f8315e9ac8ca631;
}