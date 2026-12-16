/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\killstreaks\remote_turret.gsc
*************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\killstreaks\manual_turret.gsc;
#using scripts\mp\killstreaks\killstreakdeploy.gsc;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\turret;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle_compass;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_tracking;
#using scripts\killstreaks\killstreak_shared;
#using scripts\mp\emp_debuff;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\rank;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\points;
#using scripts\mp\utility\weapon_utility;

#namespace remote_turret;

function autoexec main() {}

function private init() {
  assert(1, "<dev string:x24>");
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"remote_turret"][#"init"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]]();
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"remote_turret"][#"initsentrysettings"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]]();
  }

  utility::registersharedfunc(#"remote_turret", #"hack", &function_6ec84baefbec79a2);
  killstreak_utility::registervisibilityomnvarforkillstreak("remote_turret", "on", 16);
  val::group_register("remoteTurretUse", ["allow_movement", "usability", "killstreaks", "supers", "reload", "offhand_weapons", "melee"]);
  utility::flag_set("remote_turret_initialized");
}

function function_a5a9708459b927f9(streakinfo, switchresult, weaponobj) {
  if(!switchresult) {
    killstreakdeploy::getridofkillstreakdeployweapon(weaponobj);
  }
}

function tryuseremoteturret(streakname) {
  streakinfo = killstreak_utility::createstreakinfo(streakname, self);
  return function_dffc10d1e7460e97(streakinfo);
}

function function_dffc10d1e7460e97(streakinfo) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  bundle = level.streakglobals.streakbundles["remote_turret"];

  if(!isDefined(streakinfo.weaponname)) {
    streakinfo.weaponname = bundle.deployweapon;
  }

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      self.bgivensentry = 0;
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

  deployresult = killstreakdeploy::streakdeploy_doweaponswitchdeploy(streakinfo, weaponobj, 1, undefined, undefined, &function_a5a9708459b927f9);

  if(!deployresult) {
    self.bgivensentry = 0;
    self notify(endonnotify);
    return false;
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      self.bgivensentry = 0;
      return false;
    }
  }

  turret = remoteturret_watchplacement(streakinfo, 0, 1.25);

  if(!isDefined(turret.marker)) {
    self.bgivensentry = 0;
    return false;
  }

  turret emp_debuff::set_start_emp_callback(&remoteturret_empstarted);
  turret.empremovecallback = &empremoved;

  if(level.killstreak_emp_initialized) {
    turret.ksempapplycallback = &function_8fcb60e7e36b3536;
  }

  if(level.killstreak_emp_initialized) {
    turret.ksempclearcallback = &function_950ddee650b31dbb;
  }

  utility::callsharedfunc(#"jamming_system", #"hash_ca0042e3cac99672", turret, &function_f2fdd019aa1d97a6, &function_655bd8caffa5d850);
  remoteturret_setplaced(turret, streakinfo);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"remote_turret"][#"munitionused"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]]();
  }

  self.remoteturretactive = 1;
  return true;
}

function remoteturret_watchplacement(streakinfo, ignorecancel, var_c6c7c3535d7e7bda) {
  bundle = level.streakglobals.streakbundles["remote_turret"];
  self.bgivensentry = 1;
  thread remoteturret_delayplacementinstructions(var_c6c7c3535d7e7bda);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"remote_turret"][#"watchforplayerenteringlaststand"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self thread[[var_32dbca3143d9c4a5]]();
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"remote_turret"][#"gettargetmarker"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    marker = self[[var_32dbca3143d9c4a5]](streakinfo, ignorecancel);
  } else {
    marker = undefined;
  }

  self notify(#"turret_placement_finished");

  if(!(isDefined(marker) && isDefined(marker.location))) {
    if(player::isreallyalive()) {
      killstreak_utility::killstreak_switchbacklastweapon(bundle.deployweapon);
    }

    return;
  }

  turret = remoteturret_create("remote_turret", streakinfo);

  if(!isDefined(turret)) {
    if(player::isreallyalive()) {
      killstreak_utility::killstreak_switchbacklastweapon(bundle.deployweapon);
    }

    return;
  }

  turret.marker = marker;
  turret thread manual_turret::manualturret_disablefire(self, 1, 1);

  if(self hasweapon(bundle.deployweapon)) {
    thread killstreak_utility::killstreak_switchbacklastweapon(bundle.deployweapon, 1, 1);
  }

  delayspawntime = 0.85;
  wait delayspawntime;

  if(!turret) {
    return;
  }

  params = spawnStruct();
  params.player = self;
  callback::callback("remote_turret_deployed", params);
  utility::function_969f9f5596dba07a(turret, &function_fb3b9c035597125d);
  return turret;
}

function remoteturret_delayplacementinstructions(delaytime) {
  self endon(#"death_or_disconnect");
  self endon(#"turret_placement_finished");
  level endon(#"game_ended");
  wait delaytime;
  self setclientomnvar("ui_turret_placement", 1);
  thread manual_turret::manualturret_clearplacementinstructions("death");
  thread manual_turret::manualturret_clearplacementinstructions("turret_placement_finished");
}

function remoteturret_create(turrettype, streakinfo) {
  config = level.sentrysettings[turrettype];
  var_e91d40ad7ffc1bf6 = streakinfo.bundle.deployedvehicle ?? "veh_remote_turret";
  spawndata = {
    #owner: self, #angles: (0, 0, 0), #targetname: var_e91d40ad7ffc1bf6, #vehicletype: var_e91d40ad7ffc1bf6, #origin: self.origin
  };
  faildata = spawnStruct();
  turret = vehicle_tracking::spawn_vehicle(spawndata, faildata);
  vehicle_tracking::register_instance(turret);
  vehicle_occupancy::register_instance(turret);
  turret.team = self.team;
  turret.owner = self;
  turret setotherent(turret.owner);
  turret setvehicleteam(turret.team);
  turret setnodeploy(1);
  turret.streakinfo = streakinfo;
  turret.turrettype = turrettype;
  turret.shouldsplash = 1;
  turret.timeout = config.timeout;
  turret.var_aadc7fa8ab5c6601 = 0;
  turret.maxhealth = int(max(1, config.maxhealth ?? 0));
  turret setCanDamage(0);
  turret vehicle_damage::function_f22ce6c0cf2d903b(turret);
  turret turret::function_fa954b6b6aadaec0();
  turret turret::function_2e0a246d12d5e047(&function_d327ab4c0ad1af1);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"remote_turret"][#"attachxrays"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    turret = self[[var_32dbca3143d9c4a5]](turret);
  } else {
    turret = undefined;
  }

  var_ae24eaad32921ae2 = getdvarint(@ "hash_2c01d701bac5d9d3", 0);

  if(var_ae24eaad32921ae2) {
    turret.timeout = 9999;
  } else if(isdvardefined(@ "hash_d17291ec1b4e806e")) {
    turret.timeout = getdvarint(@ "hash_d17291ec1b4e806e");
  }

  if(!isDefined(turret.timeout)) {
    turret.timeout = 120;
  }

  turret.maxtimeout = turret.timeout;
  turret.carriedby = self;
  turret setscriptablepartstate("visibility", "hide");
  turret function_43f074733c63d2d3();
  imageoverride = self.var_30656af96b2ac2a4.size > 0 ? turret.streakinfo.bundle.buffedheadicon : undefined;
  turret emp_debuff::allow_emp(0);
  turretweapon = turret getturretweapon();

  if(turretweapon) {
    killstreaks::registerkillstreakdamagedealingweapon(turret.streakinfo.streakname, turretweapon.basename, #"medium");
  }

  bundle = turret.streakinfo.bundle;

  if(isDefined(bundle.alertfulllength)) {
    endtime = gettime() + int(turret.timeout * 1000);
    turret thread killstreak_shared::function_585fb909f40d8659(endtime, bundle.alertfulllength, bundle.var_c3193942aa25f78, bundle.var_28e5801bce7f4815, bundle.var_b84c3eae995cb030, bundle.var_ed6c729701a7f3ed);
  }

  bundle = streakinfo.bundle;
  originoffset = (bundle.var_15869b5e2c380579 ?? 0, bundle.var_15869a5e2c380346 ?? 0, bundle.var_1586995e2c380113 ?? 0);
  killcament = spawn("script_model", turret.origin + originoffset);
  killcament linkTo(turret);
  turret.killcament = killcament;
  turret.colmodel = spawn("script_model", turret.origin);
  turret.colmodel.team = turret.team;
  turret.colmodel.owner = turret.owner;
  turret.colmodel setModel("wm_jup_2h_remote_turret_00_invis_base");
  turret.colmodel dontinterpolate();
  turret.colmodel hide();
  killstreak_utility::function_79acee879fb17c4a(self, turret.streakinfo.streakname);
  turret.var_30656af96b2ac2a4 = [];
  turret.add_buff = &function_80adbb8ef0fb6c92;
  turret.remove_buff = &function_4e76c4fa82e4442d;
  return turret;
}

function function_80adbb8ef0fb6c92(params) {
  if(isarray(self.var_30656af96b2ac2a4)) {
    self.var_30656af96b2ac2a4[self.var_30656af96b2ac2a4.size] = params.combatlink;

    if(!self.owner.var_e80e4a20752f898[self.streakinfo.id]) {
      basepoints = rank::getscoreinfovalue(#"hash_1871d75d82d51f83") ?? 0;
      params.combatlink.owner thread points::doscoreevent(#"hash_1871d75d82d51f83", params.combatlink.weapon_object, basepoints * params.combatlink.var_352099d9d2836866);

      if(params.combatlink.owner != self.owner) {
        self.owner thread points::doscoreevent(#"hash_16c0af7021e4a987", params.combatlink.weapon_object);
      }

      self.owner.var_e80e4a20752f898[self.streakinfo.id] = 1;

      if(!isDefined(self.owner.var_e80e4a20752f898)) {
        self.owner.var_e80e4a20752f898 = [];
      }
    }

    if(self.var_30656af96b2ac2a4.size == 1) {
      if(isDefined(self.headiconid) && isDefined(self.streakinfo.bundle.buffedheadicon)) {
        setheadiconimage(self.headiconid, self.streakinfo.bundle.buffedheadicon, 1);
      }
    }

    var_5131a1ab27961d5e = params.bundle.var_176181366c8eb5f1 ?? 1;
    shouldstack = params.bundle.var_a08a237d27780cdd ?? 0;

    if(shouldstack) {
      self function_cc3104fbc8530bd8(self.var_30656af96b2ac2a4.size * var_5131a1ab27961d5e);
      return;
    }

    self function_cc3104fbc8530bd8(var_5131a1ab27961d5e);
  }
}

function function_4e76c4fa82e4442d(params) {
  if(isarray(self.var_30656af96b2ac2a4)) {
    if(arraycontains(self.var_30656af96b2ac2a4, params.combatlink)) {
      self.var_30656af96b2ac2a4 = arrayremove(self.var_30656af96b2ac2a4, params.combatlink);

      if(self.var_30656af96b2ac2a4.size <= 0) {
        if(isDefined(self.headiconid) && isDefined(level.gamemodebundle.var_345ef9e4a8b98096)) {
          setheadiconimage(self.headiconid, level.gamemodebundle.var_345ef9e4a8b98096, 1);
        }

        self function_cc3104fbc8530bd8(1);
        return;
      }

      var_5131a1ab27961d5e = params.bundle.var_176181366c8eb5f1 ?? 1;
      shouldstack = params.bundle.var_a08a237d27780cdd ?? 0;

      if(shouldstack) {
        self function_cc3104fbc8530bd8(self.var_30656af96b2ac2a4.size * var_5131a1ab27961d5e);
        return;
      }

      self function_cc3104fbc8530bd8(var_5131a1ab27961d5e);
    }
  }
}

function remoteturret_setplaced(turret, streakinfo) {
  if(!turret) {
    assertmsg("<dev string:xc9>");
    return;
  }

  bundle = streakinfo.bundle;
  config = level.sentrysettings[turret.turrettype];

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

    splashname = config.teamsplash;
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"hud"][#"teamplayercardsplash"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      level thread[[var_32dbca3143d9c4a5]](splashname, self);
    }

    turret.shouldsplash = 0;
  }

  turret setCanDamage(1);
  turret setscriptablepartstate("visibility", "show");
  turret dontinterpolate();
  turret.carriedby = undefined;
  marker = turret.marker;

  if(isDefined(marker.moving_platform)) {
    turret.moving_platform = marker.moving_platform;
    turret.moving_platform_offset = marker.moving_platform_offset;
    turret.moving_platform_angles_offset = marker.moving_platform_angles_offset;
  }

  turret vehicle_teleport(marker.location, self.angles, 0);
  turret setturrettargetlocalangles(self.angles, 0, 1);
  turret clearturrettarget();
  self.bgivensentry = 0;
  turret setscriptablepartstate("turret_carry_state", "turret_plant");
  turret setscriptablepartstate("lights", "daytime");
  turret.colmodel show();
  turret.colmodel.angles = turret.angles;
  turret.colmodel.origin = turret.origin;
  turret.colmodel linkTo(turret);
  turret function_8bcf8f582a411674();
  turretcount = self.placedsentries[turret.turrettype].size;

  if(turretcount + 1 > 1) {
    self.placedsentries[turret.turrettype][0] notify(#"kill_turret", 0, 0);
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"addtoactivekillstreaklist"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    turret[[var_32dbca3143d9c4a5]](turret.turrettype, "Killstreak_Ground", self, 0, 1, undefined, "carried");
  }

  hintpos = turret gettagorigin("tag_turret");

  if(!isDefined(turret.useownerobj)) {
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"remote_turret"][#"createhintobject"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      turret.useownerobj = self[[var_32dbca3143d9c4a5]](hintpos, "HINT_BUTTON", undefined, config.ownerusehintstring, undefined, undefined, "show");
    } else {
      turret.useownerobj = undefined;
    }
  } else {
    hintpos = turret gettagorigin("tag_turret");
    turret.useownerobj setusableenabled(1);
    turret.useownerobj dontinterpolate();
    turret.useownerobj.origin = hintpos;
  }

  turret.useownerobj linkTo(turret, "tag_turret");

  foreach(guy in level.players) {
    if(guy != turret.owner) {
      turret.useownerobj disableplayeruse(guy);
    }
  }

  if(turret.streakinfo.bundle.var_f0d26d16d3b38e1) {
    turret killstreak_utility::function_92b58f17af03198f(turret.streakinfo.streakname, self, &"killstreaks_hints/remote_turret_use", #"remote_control", 1);
    turret thread function_8004d1ccff3f3aec();
  }

  if(utility::issharedfuncdefined(#"game", #"handlemovingplatforms")) {
    data = spawnStruct();
    data.deathoverridecallback = &function_dc98da18f653671c;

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

  if(!turret.owner.ksempd) {
    turret remoteturret_empupdate();

    if(!turret.var_7568cab78e4268cc) {
      turret thread function_67269135cff268b4();
    } else {
      function_a2e263ee0a04a97d(turret);
    }
  }

  function_7571750c169de883(killstreak_utility::function_3244fa2d2d2dac67("remote_turret"));
  thread remoteturret_delaydeletemarker(turret, marker);
  thread remoteturret_watchpickup(turret);
  thread remoteturret_disableplayeruseonconnect(turret, turret.useownerobj);

  if(!turret.owner.ksempd && turret.streakinfo.bundle.var_f0d26d16d3b38e1) {
    thread function_ff3376352b32f9fe(turret, bundle);
  }

  turret thread function_13d16b2053c35584(self, bundle);

  if(!turret.damagemonitored) {
    thread remoteturret_watchdamage(turret);
  }

  thread function_5f7480996bdbf4b4(turret);
  thread remoteturret_watchtimeout(turret);
  thread remoteturret_watchdisown(turret);
  thread remoteturret_watchgameend(turret);

  if(level.gametypebundle.var_711e33239e4c9925) {
    thread function_3d376cf5db39f39c(turret);
  }

  turret.isplaced = 1;
  self.placedsentries[turret.turrettype][turretcount] = turret;
  turret notify(#"hash_db521cf8a268eb0a");
}

function function_7571750c169de883(killstreakid) {
  assert(isDefined(killstreakid), "<dev string:xdb>");

  if(killstreakid == 0) {
    self setclientomnvar("ui_killstreak_use_widget", killstreakid);
    self.parkedwidgetid = undefined;
    return;
  }

  self setclientomnvar("ui_killstreak_use_widget", killstreakid);
  self.parkedwidgetid = killstreakid;
}

function function_8004d1ccff3f3aec() {
  self notify(#"hash_b1d5dc2a40b05188");
  self endon(#"hash_b1d5dc2a40b05188");
  self endon(#"death");
  self endon(#"kill_turret");
  self endon(#"carried");
  self endon(#"hash_e78a81b571901528");
  level endon(#"game_ended");
  self.useobj enableplayeruse(self.owner);
  self.useobj setuseholdduration(500);
  useobjdisabled = 0;

  while(true) {
    if(self.owner utility::isusingremote() && !useobjdisabled && self.owner.usingremote != "remote_turret") {
      self.useobj disableplayeruse(self.owner);
      useobjdisabled = 1;
    } else if(useobjdisabled && !self.owner utility::isusingremote()) {
      wait 1;
      self.useobj enableplayeruse(self.owner);
      useobjdisabled = 0;
    }

    wait 0.1;
  }
}

function function_ff3376352b32f9fe(turret, bundle) {
  self notify("1c26b7cd410c9d8f");
  self endon("1c26b7cd410c9d8f");
  self endon(#"remote_turret_empd");
  turret endon(#"remote_turret_death");
  turret endon(#"hash_e26721e391f4828");
  turret endon(#"kill_turret");
  turret endon(#"carried");
  turret endon(#"hash_e78a81b571901528");
  turret.useobj waittill(#"trigger", player);

  if(!function_db153696ed4c4712()) {
    thread function_ff3376352b32f9fe(turret, bundle);
    return;
  }

  if(!turret.isplaced || turret.owner.ksempd || utility::isusingremote() || !function_db153696ed4c4712()) {
    return;
  }

  self.deployingremoteturret = 1;
  self disableweaponswitch();
  val::group_set("remoteTurretUse", 0);
  self notify(#"using_remote");
  turret setscriptablepartstate("turret_mode", "turret_mode_pre_manual");
  turret turret::function_9a0fa09f3acbc0cd();
  turret notify(#"hash_177d78298fe6737b");
  thread function_b197ff96ab1ea15a(turret, turret.var_aadc7fa8ab5c6601, bundle);
  remoteturret_deploytablet(turret, bundle);

  if(!turret.var_aadc7fa8ab5c6601) {
    wait 2;
    turret.var_aadc7fa8ab5c6601 = 1;
  } else {
    wait 1;
  }

  thread function_d8ac4f5ac8559ac5(turret);
  self waittill(#"hash_94de8186570a0318");
  killstreak_shared::function_7ef9535e2b5c605b();
  turret.var_cf5011b794080978 = 1;
  player::setusingremote("remote_turret", 1, 1);
  ai::set_ignoreme(1);
  turret notify(#"hash_a3f1ec1ce4305762");

  if(self.isjuggernaut) {
    self notify(#"hash_a3f1ec1ce4305762");
  }

  turret setscriptablepartstate("turret_mode", "turret_mode_manual");
  turret setscriptablepartstate("lights", "remoted", 0);
  turret remoteturret_applyoverlay(self);

  if(function_db153696ed4c4712() && player::isreallyalive(self) && !player::isinlaststand(self)) {
    turret setturretscriptcontrolled(0, 0);
    self.restoreangles = self getplayerangles();
    self usevehicle(turret, 0, 0);
    thread function_566f3f57f2a3470d(turret, bundle);
    self.deployingremoteturret = undefined;
    return;
  }

  if(!turret.isplaced) {
    return;
  }

  turret.var_cf5011b794080978 = undefined;

  if(utility::isusingremote()) {
    player::clearusingremote();
  }

  ai::set_ignoreme(0);
  turret notify(#"hash_500a142f61b9d974");

  if(self.isjuggernaut) {
    self notify(#"hash_500a142f61b9d974");
  }

  turret setscriptablepartstate("turret_mode", "turret_mode_sentry");
  turret setscriptablepartstate("lights", "daytime", 0);
  turret remoteturret_removeoverlay(self);
  inventory_utility::_switchtoweapon(self.primaryweaponobj);
  self enableweaponswitch();
  turret thread function_67269135cff268b4();
  wait 1;

  if(isDefined(turret.tabletweaponobj)) {
    self takeweapon(turret.tabletweaponobj);
    turret.tabletweaponobj = undefined;
  }

  val::group_reset("remoteTurretUse");
  self.deployingremoteturret = undefined;
  thread function_ff3376352b32f9fe(turret, bundle);
}

function function_b197ff96ab1ea15a(turret, var_aadc7fa8ab5c6601, bundle) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  hasendedearly = 0;
  result = utility::waittill_any_ents_return(self, "remoteTurret_deployTabletFinished", self, "remote_turret_empd", turret, "remote_turret_death", turret, "kill_turret", turret, "carried");
  hasendedearly = result != "remoteTurret_deployTabletFinished";

  if(!hasendedearly) {
    timeout = !var_aadc7fa8ab5c6601 ? 2 : 1;
    result = utility::waittill_any_ents_or_timeout_return(timeout, self, "remote_turret_empd", turret, "remote_turret_death", turret, "kill_turret", turret, "carried");
    hasendedearly = result != "timeout";
  }

  if(!hasendedearly) {
    self waittill(#"hash_94de8186570a0318", issuccess);
    hasendedearly = !issuccess;
  }

  if(hasendedearly) {
    killstreak_shared::function_7ef9535e2b5c605b();
    currentweapon = self getcurrentweapon().basename;

    if(currentweapon == (bundle.deployweaponname ?? "ks_remote_device_mp")) {
      inventory_utility::_switchtoweapon(self.primaryweaponobj);
    }

    self enableweaponswitch();

    if(isDefined(turret.tabletweaponobj)) {
      self takeweapon(turret.tabletweaponobj);
      turret.tabletweaponobj = undefined;
    }

    val::group_reset("remoteTurretUse");

    if(utility::isusingremote()) {
      player::clearusingremote();
    }
  }
}

#using_animtree("script_model");

function remoteturret_deploytablet(turret, bundle) {
  turret endon(#"kill_turret");
  turret endon(#"remote_turret_death");
  weaponobj = makeweapon(bundle.deployweaponname ?? "ks_remote_device_mp");
  deployanim = % vm_ks_tablet_tap_raise;
  inventory_utility::_giveweapon(weaponobj, 0, 0, 1);
  turret.tabletweaponobj = weaponobj;
  switchresult = inventory_utility::domonitoredweaponswitch(weaponobj, 0);
  killstreak_shared::starttabletscreen(turret.streakinfo.streakname, 0);
  killstreak_shared::function_7ef9535e2b5c605b();
  self notify(#"remoteTurret_deployTabletFinished");
}

function function_d8ac4f5ac8559ac5(turret) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  turretmodepartstate = turret getscriptablepartstate("turret_mode");

  if(turretmodepartstate == "turret_mode_manual") {
    turret setscriptablepartstate("turret_mode_fade", "turret_mode_manualtosentry_fadestart");
  } else {
    turret setscriptablepartstate("turret_mode_fade", "turret_mode_sentrytomanual_fadestart");
  }

  level thread game_utility::fadetoblackforplayer(self, 1, 0.3);
  result = utility::waittill_any_ents_or_timeout_return(0.7, self, "remote_turret_empd", turret, "remote_turret_death", self, "death", turret, "kill_turret", turret, "carried");
  issuccess = result == "timeout";

  if(!issuccess) {
    turret utility::function_7c10ea82c1e305b8("turret_mode_fade", "turret_mode_sentrytomanual_fadeinterrupted");
  }

  level thread game_utility::fadetoblackforplayer(self, 0, 0.3);
  self notify(#"hash_94de8186570a0318", issuccess);
}

function function_db153696ed4c4712() {
  if(self isswimming() || self.isridingvehicle || self isjumping() || self isinfreefall() || self ishanging() || self isparachuting()) {
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"hud"][#"showerrormessage"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      self[[var_32dbca3143d9c4a5]]("KILLSTREAKS/REMOTE_TURRET_NOT_AVAILABLE");
    }

    return false;
  }

  return true;
}

function function_e0a3b6d393526e24(turret) {
  if(self) {
    if(turret.var_cf5011b794080978) {
      self.remoteturretactive = undefined;

      if(self isvehicleactive()) {
        self leavevehicle(0, 1);
      }

      self setplayerangles(self.restoreangles);
      turret remoteturret_removeoverlay(self);

      if(utility::isusingremote()) {
        player::clearusingremote();
      }

      ai::set_ignoreme(0);

      if(self.isjuggernaut) {
        self notify(#"hash_500a142f61b9d974");
      }

      inventory_utility::_switchtoweapon(self.primaryweaponobj);
      self enableweaponswitch();
      val::group_reset("remoteTurretUse");
    }

    self.placedsentries[turret.turrettype] = arrayremove(self.placedsentries[turret.turrettype], turret);
  }

  turret.var_cf5011b794080978 = undefined;
  turret notify(#"hash_500a142f61b9d974");
  turret setscriptablepartstate("turret_mode", "turret_mode_sentry");
  turret setscriptablepartstate("lights", "daytime", 0);
}

function function_566f3f57f2a3470d(turret, bundle) {
  self endon(#"remote_turret_empd");
  turret endon(#"remote_turret_death");
  turret endon(#"kill_turret");
  turret endon(#"carried");
  turret endon(#"hash_e78a81b571901528");
  thread function_b96f262796b77898(turret, 0.75);
  self waittill(#"hash_597999d7b5a801e2");

  if(turret.isplaced) {
    if(getdvarint(@ "hash_8cb86e86af6483b0", 0) == 1) {
      thread function_3d3ef2611a5dbca0(turret);
    }

    thread function_d8ac4f5ac8559ac5(turret);
    self waittill(#"hash_94de8186570a0318");
    function_e0a3b6d393526e24(turret);
    turret thread function_67269135cff268b4();
    wait 1;

    if(isDefined(turret.tabletweaponobj)) {
      self takeweapon(turret.tabletweaponobj);
      turret.tabletweaponobj = undefined;
    }

    thread function_ff3376352b32f9fe(turret, bundle);
  }
}

function private function_b96f262796b77898(turret, overrideholdtime) {
  if(!(isDefined(self) && isDefined(turret))) {
    return;
  }

  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"end_remote");
  self endon(#"hash_3be8b7397bc9e847");
  turret endon(#"death");

  while(self useButtonPressed()) {
    waitframe();
  }

  holdtime = 0.75;

  if(isDefined(overrideholdtime)) {
    holdtime = overrideholdtime;
  }

  updaterate = level.framedurationseconds;
  timerdirty = 1;

  while(true) {
    timeused = 0;

    if(timerdirty == 1) {
      self setclientomnvar("ui_exit_progress", 0);
      timerdirty = 0;
    }

    while(self useButtonPressed()) {
      if(!self usinggamepad() && !self getuseholdkbmprofile()) {
        self notify(#"hash_597999d7b5a801e2");
        return;
      }

      timeused += updaterate;
      timerdirty = 1;
      self setclientomnvar("ui_exit_progress", timeused / holdtime);

      if(timeused > holdtime) {
        self notify(#"hash_597999d7b5a801e2");
        return;
      }

      wait updaterate;
    }

    wait updaterate;
  }
}

function remoteturret_setcarried(turret) {
  turret endon(#"kill_turret");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  bundle = level.streakglobals.streakbundles["remote_turret"];
  turret setCanDamage(0);

  if(turret.moving_platform) {
    turret.moving_platform = undefined;
    turret.moving_platform_offset = undefined;
    turret.moving_platform_angles_offset = undefined;
    turret unlink();
  }

  turret emp_debuff::allow_emp(0);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"game"][#"unregistersentient"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    turret[[var_32dbca3143d9c4a5]](turret.sentientpool, turret.sentientpoolindex);
  }

  linkedchildren = turret getlinkedchildren();

  foreach(child in linkedchildren) {
    if(child) {
      child unlink();
    }
  }

  turret function_43f074733c63d2d3();
  turret.colmodel unlink();
  turret.colmodel hide();
  remoteturret_setinactive(turret);
  turret setscriptablepartstate("turret_carry_state", "turret_pickup");
  function_7571750c169de883(0);
  killstreak_utility::function_79acee879fb17c4a(self, turret.streakinfo.streakname);
  turret.carriedby = self;
  turret notify(#"carried");
  weapon_utility::saveweaponstates();
  endonnotify = "sentry_placement_failed";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"weapons"][#"watchforplacementfirestate"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self thread[[var_32dbca3143d9c4a5]](turret.streakinfo, endonnotify);
  }

  weaponobj = makeweapon(bundle.deployweapon);
  inventory_utility::_giveweapon(weaponobj);
  waitframe();
  streakinfo = turret.streakinfo;
  self.placedsentries[turret.turrettype] = arrayremove(self.placedsentries[turret.turrettype], turret);
  turret function_43f074733c63d2d3();
  turret function_4730715f424770ec();
  switchsuccess = inventory_utility::domonitoredweaponswitch(weaponobj, 1);

  if(!switchsuccess) {
    return 0;
  }

  manual_turret::manualturret_toggleallowplacementactions(0);
  turret = remoteturret_watchplacement(streakinfo, 1, 2);
  manual_turret::manualturret_toggleallowplacementactions(1);

  if(!turret.marker) {
    self.bgivensentry = 0;
    return 0;
  }

  remoteturret_setplaced(turret);
}

function remoteturret_setinactive(turret) {
  turret.isplaced = undefined;
  turret turret::function_9a0fa09f3acbc0cd();
  turret.useownerobj setusableenabled(0);
  turret.useownerobj unlink();
}

function remoteturret_delaydeletemarker(turret, marker) {
  turret endon(#"kill_turret");
  level endon(#"game_ended");
  wait 0.25;

  if(marker.visual) {
    marker.visual delete();
  }
}

function remoteturret_disableplayeruseonconnect(turret, useobj) {
  turret endon(#"hash_e78a81b571901528");

  if(turret) {
    turret endon(#"kill_turret");
    turret endon(#"carried");
  }

  self endon(#"disconnect");
  level endon(#"game_ended");

  while(true) {
    level waittill(#"connected", player);
    useobj disableplayeruse(player);
  }
}

function remoteturret_watchpickup(turret) {
  turret endon(#"kill_turret");
  turret endon(#"carried");
  turret endon(#"hash_e78a81b571901528");
  turret endon(#"death");
  self endon(#"disconnect");
  level endon(#"game_ended");

  while(isDefined(turret)) {
    turret.useownerobj waittill(#"trigger", player);

    if(player != turret.owner) {
      continue;
    }

    if(self.ishaywire || turret emp_debuff::is_empd()) {
      continue;
    }

    if(utility::issharedfuncdefined(#"remote_turret", #"allowpickupofturret")) {
      if(!player[[utility::getsharedfunc(#"remote_turret", #"allowpickupofturret")]]()) {
        continue;
      }
    }

    turret.useownerobj setusableenabled(0);
    remoteturret_setinactive(turret);
    turret.owner.placedsentries[turret.turrettype] = arrayremove(turret.owner.placedsentries[turret.turrettype], turret);
    turret.owner thread remoteturret_setcarried(turret);
    waitframe();
  }
}

function remoteturret_watchdamage(turret) {
  turret endon(#"kill_turret");
  turret endon(#"carried");
  self endon(#"disconnect");
  level endon(#"game_ended");
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"remote_turret"][#"monitordamage"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](turret);
  }

  turret.damagemonitored = 1;
}

function private function_a2e263ee0a04a97d(var_88a194085bf16b44) {
  if(var_88a194085bf16b44.var_7568cab78e4268cc) {
    var_88a194085bf16b44 turret::function_9a0fa09f3acbc0cd();
    var_88a194085bf16b44 setscriptablepartstate("empd", "on");
    return;
  }

  var_88a194085bf16b44 thread function_67269135cff268b4();
  var_88a194085bf16b44 setscriptablepartstate("empd", "off");
}

function private function_f2fdd019aa1d97a6(var_88a194085bf16b44) {
  if(!isDefined(var_88a194085bf16b44.var_7568cab78e4268cc)) {
    var_88a194085bf16b44.var_7568cab78e4268cc = 0;
  }

  var_88a194085bf16b44.var_7568cab78e4268cc++;
  function_a2e263ee0a04a97d(var_88a194085bf16b44);
}

function private function_655bd8caffa5d850(var_88a194085bf16b44) {
  var_88a194085bf16b44.var_7568cab78e4268cc--;
  function_a2e263ee0a04a97d(var_88a194085bf16b44);
}

function remoteturret_empstarted(data) {
  if(data.attacker) {
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"player"][#"doscoreevent"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      data.attacker thread[[var_32dbca3143d9c4a5]](#"disabled_sentry_gun");
    }

    var_32dbca3143d9c4a5 = level.sharedfuncs[#"remote_turret"][#"empstarted"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      self[[var_32dbca3143d9c4a5]]();
    }
  }

  if(!isDefined(self.var_7568cab78e4268cc)) {
    self.var_7568cab78e4268cc = 0;
  }

  self.var_7568cab78e4268cc++;
  function_a2e263ee0a04a97d(self);
}

function empremoved(isdeath) {
  if(isdeath) {
    return;
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"remote_turret"][#"empcleared"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]]();
  }

  self.var_7568cab78e4268cc--;
  function_a2e263ee0a04a97d(self);
}

function function_8fcb60e7e36b3536(data) {
  if(data.attacker) {
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"player"][#"doscoreevent"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      data.attacker thread[[var_32dbca3143d9c4a5]]("disabled_sentry_gun", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, 1);
    }

    var_32dbca3143d9c4a5 = level.sharedfuncs[#"remote_turret"][#"empstarted"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      self[[var_32dbca3143d9c4a5]]();
    }
  }

  if(self.useobj) {
    self.useobj disableplayeruse(self.useobj.owner);
    self.useobj.activeuseobject = 0;
  }

  self.owner notify(#"hash_e22e68cb2672e26e");
  self.owner notify(#"remote_turret_empd");
  self setscriptablepartstate("turret_mode", "turret_mode_sentry");

  if(self.var_cf5011b794080978) {
    if(self.owner utility::isusingremote()) {
      self.owner player::clearusingremote();
    }

    self.owner ai::set_ignoreme(0);
    self notify(#"hash_500a142f61b9d974");

    if(self.owner.isjuggernaut) {
      self.owner notify(#"hash_500a142f61b9d974");
    }

    self setscriptablepartstate("lights", "daytime", 0);
    remoteturret_removeoverlay(self.owner);

    if(isDefined(self.owner)) {
      self.owner inventory_utility::_switchtoweapon(self.owner.primaryweaponobj);
      self.owner enableweaponswitch();
      wait 1;
      val::group_reset("remoteTurretUse");
    }
  }
}

function function_950ddee650b31dbb(data) {
  bundle = level.streakglobals.streakbundles["remote_turret"];
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"remote_turret"][#"empcleared"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]]();
  }

  if(self.useobj) {
    self.useobj enableplayeruse(self.useobj.owner);
    self.useobj.activeuseobject = 1;
  }

  if(self.isplaced) {
    if(self.streakinfo.bundle.var_f0d26d16d3b38e1) {
      self.owner thread function_ff3376352b32f9fe(self, bundle);
    }

    thread function_67269135cff268b4();
  }
}

function private function_3d3ef2611a5dbca0(turret) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  turret endon(#"death");
  wait 0.3;
  turret function_8fcb60e7e36b3536({});
  wait 4;
  turret function_950ddee650b31dbb({});
}

function remoteturret_empupdate() {
  if(emp_debuff::is_empd()) {
    turret::function_9a0fa09f3acbc0cd();
    self setscriptablepartstate("empd", "on");
    return;
  }

  thread function_67269135cff268b4();
  self setscriptablepartstate("empd", "off");
}

function function_863f81d3f08ff16f(owner) {
  self endon(#"death");
  self endon(#"hash_e78a81b571901528");

  while(true) {
    if(owner player::isreallyalive() && !player::isinlaststand(owner)) {
      self.var_1c0e480c4d931c51 = undefined;
      break;
    }

    wait 0.1;
  }
}

function function_13d16b2053c35584(owner, bundle) {
  self endon(#"death");
  self endon(#"carried");
  self endon(#"hash_e78a81b571901528");
  self.owner endon(#"death");

  while(true) {
    if(!owner player::isreallyalive() || player::isinlaststand(owner)) {
      if(!self.var_1c0e480c4d931c51) {
        thread function_67269135cff268b4();
        self notify(#"hash_e26721e391f4828");
        self.var_1c0e480c4d931c51 = 1;
        thread function_863f81d3f08ff16f(owner);
        owner thread function_ff3376352b32f9fe(self, bundle);
      }
    }

    wait 0.1;
  }
}

function function_4730715f424770ec(delay) {
  turret = self;

  if(isDefined(turret.damagemonitored)) {
    turret.damagemonitored = undefined;
  }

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

  if(delay) {
    wait delay;
  }

  if(turret) {
    vehicle_occupancy::deregister_instance(turret);
    vehicle_tracking::deregister_instance(turret);
    turret vehicle_tracking::delete_vehicle(turret);
  }
}

function function_5f7480996bdbf4b4(turret) {
  turret endon(#"carried");
  turret endon(#"hash_e78a81b571901528");
  turret waittill(#"kill_turret", skipshutdown, wasdestroyed, var_e528a49d467f5a88);
  turret notify(#"remote_turret_death");
  turret notify(#"death");
  waitframe();
  utility::callsharedfunc(#"jamming_system", #"hash_c33ceb91d0ca7a9d", self);

  if(turret.var_cf5011b794080978) {
    function_e0a3b6d393526e24(turret);
  }

  if(isDefined(self)) {
    remoteturret_setinactive(turret);
    function_7571750c169de883(0);
    turret.streakinfo.expiredbydeath = istrue(wasdestroyed);
    killstreak_utility::recordkillstreakendstats(turret.streakinfo);
  }

  if(wasdestroyed) {
    killstreak_utility::playkillstreakteamleaderdialog(turret.streakinfo, turret.streakinfo.streakname + "_teamleader_destroyed", #"destroyed");
  }

  if(!skipshutdown) {
    turret setscriptablepartstate("shutdown", "on");
    turret setscriptablepartstate("turret_carry_state", "off");
    wait 2;
    turret setscriptablepartstate("explode", "regular");
  } else if(!var_e528a49d467f5a88) {
    turret setscriptablepartstate("explode", "violent");
  }

  turret.owner.var_e80e4a20752f898[turret.streakinfo.id] = undefined;

  if(!turret.owner.var_e80e4a20752f898.size) {
    turret.owner.var_e80e4a20752f898 = undefined;
  }

  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: turret.streakinfo
  });
  turret function_43f074733c63d2d3();
  turret function_4730715f424770ec(0.2);
}

function function_dc98da18f653671c(data) {
  self notify(#"kill_turret", 1, 1);
}

function remoteturret_watchtimeout(turret) {
  turret endon(#"kill_turret");
  turret endon(#"carried");
  turret endon(#"hash_e78a81b571901528");
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(turret.maxtimeout < 0) {
    return;
  }

  var_e60e6569eb5acab4 = gettime();
  var_190f6556612bf653 = turret.timeout;
  var_be1de1df89e19e60 = gettime() - var_e60e6569eb5acab4;

  while(var_be1de1df89e19e60 < var_190f6556612bf653 * 1000) {
    turret.timeout = turret.maxtimeout - var_be1de1df89e19e60 * 0.001;
    var_21622e853a32f8a4 = turret.timeout / var_190f6556612bf653;
    self setclientomnvar("ui_killstreak_lifetime", var_21622e853a32f8a4);
    timeoutpercentage = int(100 * var_21622e853a32f8a4);
    self setclientomnvar("ui_killstreak_countdown", timeoutpercentage);
    var_be1de1df89e19e60 = gettime() - var_e60e6569eb5acab4;
    waitframe();
  }

  killstreak_utility::playkillstreakteamleaderdialog(turret.streakinfo, turret.streakinfo.streakname + "_teamleader_timeout", #"leave");
  turret notify(#"kill_turret", 0, 0);
}

function remoteturret_watchdisown(turret) {
  turret endon(#"kill_turret");
  turret endon(#"carried");
  turret endon(#"hash_e78a81b571901528");
  utility::waittill_any("disconnect", "joined_team", "joined_spectators");
  turret notify(#"kill_turret", 0, 0);
}

function function_3d376cf5db39f39c(turret) {
  turret endon(#"kill_turret");
  turret endon(#"carried");
  turret endon(#"hash_e78a81b571901528");
  self waittill(#"killstreak_cancel");
  turret notify(#"kill_turret", 1, 0, 1);
}

function remoteturret_watchgameend(turret) {
  turret endon(#"kill_turret", #"carried");
  level waittill(#"game_ended");

  if(self && turret.streakinfo) {
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"hash_bf17c172d25e8b3d"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      self[[var_32dbca3143d9c4a5]](turret.streakinfo);
    }
  }

  turret notify(#"kill_turret", 0, 0);
}

function function_67269135cff268b4() {
  self endon(#"kill_turret");
  self endon(#"carried");
  self endon(#"hash_177d78298fe6737b");
  self.owner endon(#"remote_turret_empd");
  level endon(#"game_ended");
  momentum = 0;
  var_96cbbf3eaeaca85e = 0;
  updateinterval = 0.1;
  self setturretscriptcontrolled(1, 0);
  turret::function_9a0fa09f3acbc0cd();
  turret::function_9b1f535339c80a4();

  while(true) {
    var_af21fdaa241f1b3f = turret::is_turret_firing();

    if(!var_96cbbf3eaeaca85e && var_af21fdaa241f1b3f) {
      momentum = 0;
    } else if(var_af21fdaa241f1b3f) {
      if(momentum < 1) {
        momentum += updateinterval;

        if(momentum >= 1) {
          self setscriptablepartstate("turret_target_found", "target_found");
        }
      }
    } else if(var_96cbbf3eaeaca85e && !var_af21fdaa241f1b3f) {
      self setscriptablepartstate("turret_target_found", "off");
    }

    var_96cbbf3eaeaca85e = var_af21fdaa241f1b3f;
    wait updateinterval;
  }
}

function private function_d327ab4c0ad1af1(target, turretindex) {
  if(isPlayer(target)) {
    if(isDefined(target.perks["specialty_coldblooded"])) {
      return false;
    }

    if(level.sentrysettings[self.turrettype].var_1b1f819418cbf818 && target.isjuggernaut) {
      return false;
    }
  }

  if(level.sentrysettings[self.turrettype].var_3e7f7a6cf19e9c05 && isagent(target)) {
    return false;
  }

  if(utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
    if(self.owner && isagent(target) && !level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](self.owner, target)) {
      return false;
    }
  }

  return true;
}

function private function_8bcf8f582a411674() {
  vehicle_compass::vehicle_show(self);
}

function private function_43f074733c63d2d3() {
  vehicle_compass::vehicle_hide(self);
}

function remoteturret_applyoverlay(player) {
  player killstreak_utility::function_d546aaa588f088c3(self.streakinfo.streakname, "on");
  player setclientomnvar("ui_killstreak_health", 0);
}

function remoteturret_removeoverlay(player) {
  player killstreak_utility::function_d546aaa588f088c3(self.streakinfo.streakname, "off");
}

function function_6ec84baefbec79a2(hackeffect, attacker) {
  if(hackeffect.var_30e7de3d76d5a085) {
    function_990c858b539fe53a(hackeffect, attacker);
    return;
  }

  thread function_df380b5c739d75c0(hackeffect, attacker);
}

function function_df380b5c739d75c0(hackeffect, attacker) {
  turret = self;
  turret endon(#"death_or_disconnect");
  turret endon(#"game_ended");
  turret endon(#"hash_e78a81b571901528");
  config = level.sentrysettings[turret.turrettype];
  bundle = level.streakglobals.streakbundles["remote_turret"];
  turret.empcount = turret.empcount ? turret.empcount + 1 : 1;
  turret remoteturret_empupdate();
  turret function_8fcb60e7e36b3536(undefined);
  turret.useownerobj disableplayeruse(turret.owner);

  if(level.teambased) {
    turret filteroutplayermarks(level.teamnamelist);
  } else {
    turret filteroutplayermarks(level.players);
  }

  wait hackeffect.hackduration * 0.001;

  if(turret.empcount > 0) {
    turret.empcount--;
    turret remoteturret_empupdate();
    turret function_950ddee650b31dbb(undefined);
    turret.useownerobj enableplayeruse(attacker);

    if(level.teambased) {
      turret filterinplayermarks(level.teamnamelist);
      turret filteroutplayermarks(self.owner.team);
      return;
    }

    turret filterinplayermarks(level.players);
    turret filteroutplayermarks(self.owner);
  }
}

function function_990c858b539fe53a(hackeffect, attacker) {
  turret = self;
  config = level.sentrysettings[turret.turrettype];
  bundle = level.streakglobals.streakbundles["remote_turret"];
  turret notify(#"hash_e78a81b571901528");
  turret.owner function_e0a3b6d393526e24(turret);
  turret.useownerobj disableplayeruse(turret.owner);
  turret.empcount = turret.empcount ? turret.empcount - 1 : undefined;
  turret remoteturret_empupdate();
  killstreak_utility::function_79acee879fb17c4a(turret.owner, turret.streakinfo.streakname);
  turret.team = attacker.team;
  turret.owner = attacker;
  turret setotherent(turret.owner);
  turret setvehicleteam(turret.team);
  turret.spawndata.owner = turret.owner;
  turret.streakinfo.owner = turret.owner;
  turret.var_aadc7fa8ab5c6601 = 0;
  turret.useownerobj enableplayeruse(attacker);

  if(turret.streakinfo.bundle.var_f0d26d16d3b38e1) {
    turret killstreak_utility::function_92b58f17af03198f(turret.streakinfo.streakname, turret.owner, &"killstreaks_hints/remote_turret_use", #"remote_control", 1);
    turret thread function_8004d1ccff3f3aec();
  }

  turret function_950ddee650b31dbb(undefined);
  attacker thread remoteturret_disableplayeruseonconnect(turret, turret.useownerobj);
  turret thread function_13d16b2053c35584(attacker, bundle);
  attacker thread remoteturret_watchpickup(turret);
  attacker thread function_5f7480996bdbf4b4(turret);
  attacker thread remoteturret_watchtimeout(turret);
  attacker thread remoteturret_watchdisown(turret);
  namespace_9d8e359c3b1041e5::killstreak_dangernotifyplayersinrangesharedfunc(attacker, attacker.team, 2000, turret.streakinfo.streakname);

  if(level.teambased) {
    turret filteroutplayermarks(attacker.team);
  } else {
    turret filteroutplayermarks(attacker);
  }

  turretcount = attacker.placedsentries[turret.turrettype].size ?? 0;

  if(turretcount + 1 > 1) {
    attacker.placedsentries[turret.turrettype][0] notify(#"kill_turret", 0, 0);
  }

  attacker.placedsentries[turret.turrettype][turretcount] = turret;
}

function function_fb3b9c035597125d() {
  self notify(#"kill_turret", 1, 0);
}