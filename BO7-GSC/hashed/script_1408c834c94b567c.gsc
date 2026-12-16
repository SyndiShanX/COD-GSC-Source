/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1408c834c94b567c.gsc
**********************************************/

#using script_13865ca76df87ea;
#using script_16ea1b94f0f381b3;
#using script_35ea2ad71d73089b;
#using script_3c8ea7f78632414c;
#using script_4f9ce8d249a99f4a;
#using script_56e2519a4d33f9a2;
#using script_641f981cc2b70c1a;
#using script_6995a3eb7d571a9f;
#using script_69b805511ed79cb8;
#using script_785265c2027066bf;
#using script_7b1e082b2533e255;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_omnvar_utility;
#using scripts\common\vehicle_tracking;
#using scripts\mp\emp_debuff;
#using scripts\mp\outofbounds;

#namespace sniper_drone;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(getxhash("sniper_drone"), &init);
}

function init() {
  if(utility::issharedfuncdefined(#"killstreak", #"registerkillstreak")) {
    [[utility::getsharedfunc(#"killstreak", #"registerkillstreak")]]("sniper_drone", &function_13b01595ba33e8d1);
  }

  level callback::add(#"hash_244314ef9125e636", &function_734f27337948fa14);
  function_ae9a75bc2e37d0f5();
  function_d0cc685116f2c7b();
}

function function_ae9a75bc2e37d0f5() {
  bundle = level.streakglobals.streakbundles["sniper_drone"];

  if(bundle.deployedvehiclebundle) {
    vehbundle = getscriptbundle(getxhashasset("vehiclebundle:" + bundle.deployedvehiclebundle));
  }

  if(!isDefined(level.helperdronesettings)) {
    level.helperdronesettings = [];
  }

  level.helperdronesettings["sniper_drone"] = spawnStruct();
  level.helperdronesettings["sniper_drone"].repeatuse = getdvarint(@ "hash_f1996252ba1e8d19", 0);
  level.helperdronesettings["sniper_drone"].timeout = 45;
  level.helperdronesettings["sniper_drone"].maxhealth = vehbundle.damage.health ?? 135;
  level.helperdronesettings["sniper_drone"].hitstokill = 1;
  level.helperdronesettings["sniper_drone"].speed = 140;
  level.helperdronesettings["sniper_drone"].accel = 20;
  level.helperdronesettings["sniper_drone"].halfsize = 27;
  level.helperdronesettings["sniper_drone"].spawndist = 30;
  level.helperdronesettings["sniper_drone"].streakname = "sniper_drone";
  level.helperdronesettings["sniper_drone"].vehicleinfo = undefined;
  level.helperdronesettings["sniper_drone"].modelbase = bundle.var_c81560e63c42b216;
  level.helperdronesettings["sniper_drone"].teamsplash = "used_" + "sniper_drone";
  level.helperdronesettings["sniper_drone"].destroyedsplash = "callout_destroyed_" + "sniper_drone";
  level.helperdronesettings["sniper_drone"].scorepopup = "destroyed_" + "sniper_drone";
  level.helperdronesettings["sniper_drone"].primarymode = "MANUAL";
  level.helperdronesettings["sniper_drone"].primarymodestring = &"killstreaks_hints/rcd_manual";
  level.helperdronesettings["sniper_drone"].primarymodefunc = &function_c4564cddfa8d301;
  level.helperdronesettings["sniper_drone"].premoddamagefunc = &helper_drone::function_14e3a61e63b27e11;
  level.helperdronesettings["sniper_drone"].postmoddamagefunc = &postmodifydamage;
  level.helperdronesettings["sniper_drone"].exitfunc = &function_773c08d1d68998d2;
  level.helperdronesettings["sniper_drone"].leavefunc = &function_d01f2c81bf3a5731;
  level.helperdronesettings["sniper_drone"].explodefunc = &function_c2252697a731aeef;
  level.helperdronesettings["sniper_drone"].var_cfcf43d3af2ceb93 = &function_d8e74f46192a0bc9;
  level.helperdronesettings["sniper_drone"].deathfunc = &function_717637cc4036123;
  level.helperdronesettings["sniper_drone"].playfxcallback = &helper_drone::helperdrone_playfx;
  level.helperdronesettings["sniper_drone"].var_beb5cf9815327759 = 1;
  level.helperdronesettings["sniper_drone"].var_8882e489606fbd21 = 1;
  level.helperdronesettings["sniper_drone"].var_56f14c50d828adbe = 3062500;
  level.helperdronesettings["sniper_drone"].var_c069a84757495b12 = 6250000;
  level.helperdronesettings["sniper_drone"].colorvision = "";
  level.helperdronesettings["sniper_drone"].var_9fa8a04fa6a7af05 = "";
  level.helperdronesettings["sniper_drone"].var_eaf7aed3b097c78d = 1;
  level.helperdronesettings["sniper_drone"].voontimeout = 1;
  level.helperdronesettings["sniper_drone"].var_17e473e12ced7138 = 1;
  level.helperdronesettings["sniper_drone"].targetname = "script_vehicle";
  level.helperdronesettings["sniper_drone"].projectileweapon = getxhashasset(bundle.projectileweapon);
  level.helperdronesettings["sniper_drone"].helperdronetype = "sniper_drone";
  namespace_9d8e359c3b1041e5::registervisibilityomnvarforkillstreaksharedfunc("sniper_drone", "on", 26);
  killstreaks::registerkillstreakdamagedealingweapon("sniper_drone", bundle.var_8e8819d71a19d8c3, #"low");
  function_13034abc372edc80();
  killstreaks::registerkillstreakdamagedealingweapon("sniper_drone", bundle.projectileweapon, #"low");
}

function function_13034abc372edc80() {
  bundle = level.streakglobals.streakbundles["sniper_drone"];

  if(!level.var_ac98e7cc4b10cb11) {
    return;
  }

  foreach(entry in bundle.var_8f21800662496353) {
    if(!entry.proasset) {
      continue;
    }

    var_13e505b64069670a = getscriptbundle(entry.proasset);

    if(!var_13e505b64069670a) {
      continue;
    }

    if(var_13e505b64069670a.var_f088013d20169bf3 == #"none") {
      assertmsg("<dev string:x24>");
      continue;
    }

    turretweapon = var_13e505b64069670a.var_8e8819d71a19d8c3;

    if(turretweapon) {
      killstreaks::registerkillstreakdamagedealingweapon("sniper_drone", turretweapon, #"low");
    }
  }
}

function function_d0cc685116f2c7b() {
  val::group_register("sniperDrone_deploy", ["allow_jump", "killstreaks"]);

  if(utility::issharedfuncdefined(#"equipment", #"hash_abbcd9152e41d77f") && ![[utility::getsharedfunc(#"equipment", #"hash_abbcd9152e41d77f")]]()) {
    val::group_register("sniperDrone_use", ["usability", "shellshock", "melee", "vehicle_use"]);
    return;
  }

  val::group_register("sniperDrone_use", ["usability", "shellshock", "melee", "vehicle_use", "nvg"]);
}

function function_fcdb9bb6dd56c61f(var_fb5c24d7d7c6415c) {
  radiuscheck = 20;
  var_87206c2adee9ca78 = 30;
  startheight = 25;
  var_de0b7df424b29b83 = 9;
  var_ff5b1616c825e8a9 = 107;

  if(var_fb5c24d7d7c6415c) {
    duration = 1;
  }

  eyepos = self getEye();
  var_c76584854752d352 = eyepos + anglesToForward(self getplayerangles(1)) * var_87206c2adee9ca78;
  var_e8669987d1f97c05 = var_c76584854752d352 + (0, 0, startheight);
  contents = trace::function_95e6759db38fe94e();
  hits = physics_spherecast(var_e8669987d1f97c05, var_c76584854752d352 + (0, 0, var_ff5b1616c825e8a9), radiuscheck, contents, undefined, "physicsquery_closest");

  if(!hits.size) {
    startpos = var_c76584854752d352 + (0, 0, var_ff5b1616c825e8a9 - radiuscheck);

    if(var_fb5c24d7d7c6415c) {
      sphere(startpos, radiuscheck, (0, 1, 0), 0, duration);
    }

    return startpos;
  } else {
    var_f471f4400094daff = hits[0]["position"][2] - radiuscheck;
    rise = var_f471f4400094daff - var_e8669987d1f97c05[2];
    startpos = var_e8669987d1f97c05 + (0, 0, rise);

    if(rise >= var_de0b7df424b29b83) {
      if(var_fb5c24d7d7c6415c) {
        sphere(startpos, radiuscheck, (0, 0, 1), 0, duration);
      }

      return startpos;
    }
  }

  if(var_fb5c24d7d7c6415c) {
    sphere(startpos, radiuscheck, (1, 0, 0), 0, duration);
  }
}

function private function_bf4e481f09a2c704() {
  self notify(#"hash_95f7cad44688a5de");
  self endon(#"hash_95f7cad44688a5de");

  while(self) {
    function_fcdb9bb6dd56c61f(1);
    waitframe();
  }
}

function function_13b01595ba33e8d1(streakinfo) {
  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  if(!vehicle_tracking::reserve_vehicle()) {
    return false;
  }

  helperdronetype = streakinfo.streakname;
  startpos = function_fcdb9bb6dd56c61f();

  if(!isDefined(startpos)) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]]("KILLSTREAKS/NOT_ENOUGH_SPACE");
    }

    return false;
  }

  bundle = streakinfo.bundle;
  blueprintname = namespace_de7b719e85d98dcc::function_9800c005d17e1d42(bundle, streakinfo.mpstreaksysteminfo.blueprintindex);

  if(utility::issharedfuncdefined(#"killstreak", #"hash_22fce0b7d0d69175")) {
    var_9af4377dd7b1d62e = utility::callsharedfunc(#"killstreak", #"hash_22fce0b7d0d69175");
  }

  if(streakinfo.mpstreaksysteminfo.blueprintindex == 0 && var_9af4377dd7b1d62e) {
    var_ec7a8f4f92a59bc3 = namespace_de7b719e85d98dcc::genericblueprint_makeweapon(var_9af4377dd7b1d62e, bundle.var_9ae3b9f6528d76c0 ?? #"deployweapon");
  } else if(blueprintname) {
    var_ec7a8f4f92a59bc3 = namespace_de7b719e85d98dcc::genericblueprint_makeweapon(blueprintname, bundle.var_9ae3b9f6528d76c0 ?? #"deployweapon");
  }

  killstreak_utility::function_7ab4bfe11ada17a(bundle);
  deployweaponobj = var_ec7a8f4f92a59bc3 ?? makeweapon(bundle.deployweaponname ?? "ks_remote_device_mp");
  val::group_set("sniperDrone_deploy", 0);
  killstreak_shared::starttabletscreen(streakinfo.streakname, 0.05, 1);
  deployresult = killstreakdeploy::streakdeploy_doweaponswitchdeploy(streakinfo, deployweaponobj, 1, &helper_drone::weapongivenhelperdrone, &weaponswitchendedcallback);

  if(!deployresult || level.gameended) {
    vehicle_tracking::function_4f76f5b4541acef1();
    self setclientomnvar(o "ui_using_killstreak_remote", 0);
    val::group_reset("sniperDrone_deploy");
    return false;
  }

  streakinfo.streakduration = level.helperdronesettings["sniper_drone"].timeout;

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      vehicle_tracking::function_4f76f5b4541acef1();
      self setclientomnvar(o "ui_using_killstreak_remote", 0);
      val::group_reset("sniperDrone_deploy");
      return false;
    }
  }

  thread function_cd1785b12bd2c5f(streakinfo);
  var_fd467b160103911b = 0.5;
  fullanimtime = 2.8;
  player::_freezecontrols(1);
  result = utility::waittill_any_timeout(var_fd467b160103911b, "death", "weapon_switch_started");

  if(result != "timeout" || self isswimming() || level.gameended) {
    vehicle_tracking::function_4f76f5b4541acef1();
    streakinfo notify(#"killstreak_finished_with_deploy_weapon");
    player::_freezecontrols(0);
    self setclientomnvar(o "ui_using_killstreak_remote", 0);
    self notify(#"hash_e5587a9a76e2b2be");
    val::group_reset("sniperDrone_deploy");
    return false;
  }

  result = utility::waittill_any_timeout(fullanimtime - var_fd467b160103911b, "death");

  if(result != "timeout" || self isswimming() || level.gameended) {
    vehicle_tracking::function_4f76f5b4541acef1();
    streakinfo notify(#"killstreak_finished_with_deploy_weapon");
    player::_freezecontrols(0);
    self setclientomnvar(o "ui_using_killstreak_remote", 0);
    self notify(#"hash_e5587a9a76e2b2be");
    val::group_reset("sniperDrone_deploy");
    return false;
  }

  startpos = function_fcdb9bb6dd56c61f();

  if(!isDefined(startpos)) {
    if(isDefined(level.sharedfuncs[#"hud"][#"showerrormessage"])) {
      self[[level.sharedfuncs[#"hud"][#"showerrormessage"]]]("KILLSTREAKS/NOT_ENOUGH_SPACE");
    }

    vehicle_tracking::function_4f76f5b4541acef1();
    streakinfo notify(#"killstreak_finished_with_deploy_weapon");
    player::_freezecontrols(0);
    self setclientomnvar(o "ui_using_killstreak_remote", 0);
    self notify(#"hash_e5587a9a76e2b2be");
    val::group_reset("sniperDrone_deploy");
    return false;
  }

  sniperDrone = function_b933acbb59030a8e(startpos, self.angles, helperdronetype, streakinfo);
  player::_freezecontrols(0);

  if(!isDefined(sniperDrone)) {
    self setclientomnvar(o "ui_using_killstreak_remote", 0);
    self notify(#"hash_e5587a9a76e2b2be");
    val::group_reset("sniperDrone_deploy");
    return false;
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hud"][#"teamplayercardsplash"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](bundle.usedsplashref, self);
  }

  sniperDrone setotherent(self);
  sniperDrone setvehicleteam(self.team);
  sniperDrone.bundlename = sniperDrone.vehiclename;
  vehicle_tracking::register_instance(sniperDrone, self, self.team);
  vehicle_occupancy::register_instance(sniperDrone);
  thread helper_drone::helperdrone_giveplayerfauxremote(streakinfo);

  if(isDefined(level.sharedfuncs[#"killstreak"][#"hash_de16ac2d879bf9ae"])) {
    self[[level.sharedfuncs[#"killstreak"][#"hash_de16ac2d879bf9ae"]]]("recon_drone");
  }

  if(isDefined(level.gametypebundle) && level.gametypebundle.var_e360b168744d9b7) {
    sniperDrone vehicleshowonminimap(0);
    var_65934120c2efeb81 = undefined;

    if(isDefined(level.sharedfuncs[#"sound"][#"playkillstreakdeploydialog"])) {
      self[[level.sharedfuncs[#"sound"][#"playkillstreakdeploydialog"]]](streakinfo.streakname);
      var_65934120c2efeb81 = 2;
    }

    thread killstreak_utility::playkillstreaktacomdialog(streakinfo, "sniper_drone" + "_use", #"use", 1, var_65934120c2efeb81);
    sniperDrone helper_drone::helperdrone_notifyenemyplayersinrange(helperdronetype);
  }

  helper_drone::function_bc4c01fe510bb495(streakinfo);
  thread helper_drone::starthelperdrone(sniperDrone, undefined, 1);
  sniperDrone thread function_ec56e40f74244fe8(self, level.helperdronesettings["sniper_drone"].timeout);
  sniperDrone thread function_cba8775b70fe149b(self);
  sniperDrone function_d121d395c8e80c4c();
  sniperDrone setscriptablepartstate("deploy", "on", 0);
  sniperDrone.var_485899a46494a80f = &function_2a9e753a6a25fec1;

  if(sniperDrone) {
    alertfulllength = level.helperdronesettings["sniper_drone"].timeout / 4;
    var_c3193942aa25f78 = 0.25;
    var_28e5801bce7f4815 = 0.65;
    var_b84c3eae995cb030 = 0.001;
    var_ed6c729701a7f3ed = 0.05;
    endtime = gettime() + utility::function_4b74c15943231980(level.helperdronesettings["sniper_drone"].timeout);
    sniperDrone.lifetimeendtime = int(endtime);
    sniperDrone thread killstreak_shared::function_585fb909f40d8659(endtime, alertfulllength, var_c3193942aa25f78, var_28e5801bce7f4815, var_b84c3eae995cb030, var_ed6c729701a7f3ed);
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"flare_system"][#"defender_init"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    sniperDrone[[var_32dbca3143d9c4a5]](0, 0, 0, 1, 1, &function_f464894e8df688cb);
  }

  self notify(#"hash_e5587a9a76e2b2be");
  return true;
}

function private function_f464894e8df688cb(params) {
  if(params.attacker.streakinfo && self.owner) {
    self.owner thread killstreak_utility::playkillstreaktacomdialog(params.attacker.streakinfo, undefined, #"hash_8d58bbe685c4f1a1");
  }
}

function private function_d121d395c8e80c4c() {
  emp_debuff::add_emp_ent(self);
  emp_debuff::set_start_emp_callback(&empstarted);
  emp_debuff::set_apply_emp_callback(&empapplied);
  emp_debuff::set_clear_emp_callback(&empcleared);
}

function private empstarted(data) {
  bundle = level.streakglobals.streakbundles["sniper_drone"];

  if(bundle.empgrenadeeffect == #"destroyed") {
    return;
  }

  if(isDefined(bundle.var_5c8929409acb483f) && isDefined(bundle.var_7a7e0d61f7cdc61b)) {
    self setscriptablepartstate(bundle.var_5c8929409acb483f, bundle.var_7a7e0d61f7cdc61b, 0);
  }

  if(bundle.var_3d9223c5cc20c546) {
    var_2d409e387afde4b2 = bundle.var_f267719d7f291a97 ?? 5;
    thread emp_debuff::play_scramble_for_player_until_cleared(self.owner, var_2d409e387afde4b2);
  }

  if(bundle.var_5e542ab8ac169942) {
    self.owner player::_freezecontrols(1);
  }

  if(bundle.var_fe9dc2384a7eadf0) {
    self.owner player::_freezelookcontrols(1);
  }

  if(bundle.var_4741c21927224e6d) {
    vehicle_omnvar::show_warning("DDoSed", self.owner, vehicle::get_ref());
  }
}

function private empapplied(data) {
  bundle = level.streakglobals.streakbundles["sniper_drone"];

  if(bundle.empgrenadeeffect == #"destroyed") {
    function_717637cc4036123(data);
  }
}

function private empcleared(fromdeath) {
  bundle = level.streakglobals.streakbundles["sniper_drone"];

  if(bundle.empgrenadeeffect == #"destroyed") {
    return;
  }

  if(isDefined(bundle.var_5c8929409acb483f) && isDefined(bundle.var_a17f2b798564cbec)) {
    self setscriptablepartstate(bundle.var_5c8929409acb483f, bundle.var_a17f2b798564cbec, 0);
  }

  if(bundle.var_5e542ab8ac169942) {
    self.owner player::_freezecontrols(0);
  }

  if(bundle.var_fe9dc2384a7eadf0) {
    self.owner player::_freezelookcontrols(0);
  }

  if(bundle.var_4741c21927224e6d) {
    vehicle_omnvar::hide_warning("DDoSed", self.owner, vehicle::get_ref());
  }
}

function private function_f2fdd019aa1d97a6(var_54777c59544597b) {
  bundle = level.streakglobals.streakbundles["sniper_drone"];
  maxspeed = var_54777c59544597b function_7fcf4bbd01d894de(1);
  var_880301bf15891cb1 = var_54777c59544597b function_5fe67fbdb598e58c(1);
  var_7933d08aada2e4ec = bundle.var_7933d08aada2e4ec ?? 0.5;
  var_54777c59544597b function_5a9a3101070af0ea(maxspeed * var_7933d08aada2e4ec);
  var_54777c59544597b function_bb24f8f5818062a8(var_880301bf15891cb1 * var_7933d08aada2e4ec);
  pbgpostfxbundlestart(var_54777c59544597b.owner, bundle.var_812c899cf33a8dae);
  var_54777c59544597b setscriptablepartstate(#"emp", #"on", 0);
}

function private function_655bd8caffa5d850(var_54777c59544597b) {
  bundle = level.streakglobals.streakbundles["sniper_drone"];
  maxspeed = var_54777c59544597b function_7fcf4bbd01d894de(1);
  var_880301bf15891cb1 = var_54777c59544597b function_5fe67fbdb598e58c(1);
  var_54777c59544597b function_5a9a3101070af0ea(maxspeed);
  var_54777c59544597b function_bb24f8f5818062a8(var_880301bf15891cb1);
  pbgpostfxbundleend(var_54777c59544597b.owner, bundle.var_812c899cf33a8dae);
  var_54777c59544597b setscriptablepartstate(#"emp", #"off", 0);
}

function private weaponswitchendedcallback(streakinfo, switchresult) {
  if(switchresult) {
    self setclientomnvar(o "ui_using_killstreak_remote", 1);
    thread function_1594f952a6588e66(2.8);
  }
}

function private function_1594f952a6588e66(delay) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  bundle = level.streakglobals.streakbundles["sniper_drone"];
  assert(isDefined(bundle.var_a2a4d5615a05cfcf), "<dev string:x61>");

  if(bundle.var_a2a4d5615a05cfcf == 0) {
    return;
  }

  if(delay) {
    wait delay;
  }

  if(bundle.var_8b43cd747014ec7e) {
    thread killstreak_utility::function_d0d9fe7a213e3bd3(bundle);
    return;
  }

  self playlocalsound(bundle.var_d09f98defa2e28d1);
  fullscreenfxparams = {
    #postfxbundlename: bundle.var_60e3191e4f02b998
  };
  self[[level.sharedfuncs[#"fullscreenfx"][#"hash_d6d2b1e7868b8f30"]]](fullscreenfxparams);
}

function function_b933acbb59030a8e(startpos, startang, helperdronetype, streakinfo) {
  streakinfo.var_27b09523e68cae9e = streakinfo.bundle.var_5caadb8116aa9d43;
  sniperDrone = helper_drone::createhelperdrone(startpos, startang, helperdronetype, streakinfo, 0, 1);

  if(!isDefined(sniperDrone)) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/not_enough_space");
    }

    helper_drone::helperdronecreationfailedfx(helperdronetype, startpos);
    streakinfo notify(#"killstreak_finished_with_deploy_weapon");

    if(utility::issharedfuncdefined(#"vehicle", #"decrementfauxvehiclecount")) {
      [[utility::getsharedfunc(#"vehicle", #"decrementfauxvehiclecount")]]();
    }

    helper_drone::function_bc4c01fe510bb495(streakinfo);
    return;
  }

  return sniperDrone;
}

function function_c4564cddfa8d301(config) {
  self.repeatuse = config.repeatuse;

  if(!isDefined(self.enemiesmarked)) {
    self.enemiesmarked = [];
  }

  if(!isDefined(self.usedcount)) {
    self.usedcount = 0;
  }

  thread function_8c8036bbf0e8fd11(config);
}

function function_8c8036bbf0e8fd11(config) {
  bundle = self.streakinfo.bundle;

  if(isDefined(level.var_d8f10f1cfdbaac7e)) {
    thread[[level.var_d8f10f1cfdbaac7e]](self.streakinfo);
  }

  self.owner notify(#"hash_7b75a8f3a36c4883");
  self.owner setclientomnvar("ui_killstreak_grenades_button_enabled", bundle.var_dbde1407c5fafcfb ?? 0);
  targetmarkersettings = bundle.targetmarkersettings ? getscriptbundle(bundle.targetmarkersettings) : undefined;
  var_1e1ecace3b3c2a63 = targetmarkersettings.var_1e1ecace3b3c2a63 ?? 0;
  var_ee7bc8b53cebd37e = targetmarkersettings.var_ee7bc8b53cebd37e ?? 0;
  params = {
    #var_ee7bc8b53cebd37e: var_ee7bc8b53cebd37e, #var_1e1ecace3b3c2a63: var_1e1ecace3b3c2a63, #hideoverlaytargetmarkerfriendly: 1, #var_d33b439c3dce3f3d: bundle.var_598d79add3230927
  };
  self.owner killstreak_shared::killstreak_assigntargetmarkers(params);
  self.playersfx = spawn("script_origin", self.origin);
  self.playersfx showonlytoplayer(self.owner);
  self.playersfx linkTo(self);
  self.playersfx playLoopSound("recon_drone_overlay");
  self.owner setsoundsubmix("mp_recon_drone", 1);
  maxaltitude = 1250;

  if(!isbrgamemode()) {
    var_3857ba7edfe08390 = utility::getStruct("drone_max_altitude", "script_noteworthy");

    if(var_3857ba7edfe08390) {
      maxaltitude = var_3857ba7edfe08390.origin[2];
    }
  } else {
    maxaltitude = 6000;
  }

  self function_6a4bed1cbdcc8027(maxaltitude);
  self.ispiloted = 1;
  self.driver = 1;

  if(bundle.var_da83886af12f3ecc) {
    self.owner ai::set_ignoreme(1);
  }

  if(self.super && utility::issharedfuncdefined(#"supers", #"setsuperisactive")) {
    self.owner thread[[utility::getsharedfunc(#"supers", #"setsuperisactive")]](1);
  }

  self.owner val::group_set("sniperDrone_use", 0);
  self.owner val::group_reset("sniperDrone_deploy");
  self.owner player::_freezecontrols(0, 1, "sniperDrone");
  self.owner player::_freezelookcontrols(0, 1);
  self.owner.restoreangles = self.owner.angles;
  self.owner setplayerangles(self.angles);
  self.owner usevehicle(self, 0);
  thread function_79b7097933170d6d();
  self.owner render_utility::function_2636a65c7f96feff(1, 0, 0.015, 0.15);
  self.owner setclientomnvar("ui_killstreak_health", self.currenthealth / self.maxhealth);
  self.owner painvisionoff();
  self.owner killstreak_shared::killstreak_savenvgstate();
  killstreak_utility::movingplatform_playerlink(self.owner);
  thread function_4a70ed136e059759(0.6);
  outofbounds::function_4cb3ccaabd7eedf9();
  namespace_9d8e359c3b1041e5::registerentforoobsharedfunc(self, "killstreak");
  utility::registersharedfunc(bundle.var_5caadb8116aa9d43, #"interactswithoobtrigger", &function_975459c3bb2ec9fb);
  self.owner notifyonplayercommand("sniper_drone_fire", "+attack");

  if(bundle.var_dbde1407c5fafcfb) {
    if(self.owner usinggamepad()) {
      self.owner notifyonplayercommand("sniper_drone_grenade", "+stance");
    } else {
      self.owner notifyonplayercommand("sniper_drone_grenade", "+reload");
    }
  }

  thread function_c5996caa433fbad5();
  thread function_263273d43f65c5f9();
  self.owner allowads(1);
  return true;
}

function function_4a70ed136e059759(delay) {
  wait delay;

  if(self.owner && self.ispiloted) {
    self.owner namespace_9d8e359c3b1041e5::function_f6af4ffa6dbb4645("sniper_drone", "on");
  }
}

function function_79b7097933170d6d() {
  level endon(#"game_ended");
  self.owner endon(#"disconnect");
  self endon(#"death");

  while(self) {
    if(self.owner playerads()) {
      self setscriptablepartstate("glint", "on");
    } else {
      self setscriptablepartstate("glint", "off");
    }

    waitframe();
  }
}

function function_975459c3bb2ec9fb(trigger, vehicle) {
  if(trigger.targetname == "Drone_OutOfBounds") {
    return true;
  }

  return false;
}

function function_773c08d1d68998d2() {
  thread function_d01f2c81bf3a5731();
}

function function_d01f2c81bf3a5731(timeout) {
  thread helper_drone::helperdrone_explode(0, 1, timeout);
}

function function_c2252697a731aeef(config, wasdestroyed, wasexited, wastimedout, wasdetonated, thirdperson, damagedata) {
  if(self.owner) {
    self.owner killstreak_shared::function_b3302c4317df36c6();
  }

  namespace_9d8e359c3b1041e5::clearoobsharedfunc(self, 1);

  if(self.ispiloted) {
    function_d8e74f46192a0bc9(self.owner);
  }

  helper_drone::function_e44894e06827a3a9();
}

function function_d8e74f46192a0bc9(player, delayreturn) {
  if(!isDefined(player)) {
    return;
  }

  self setotherent(undefined);

  if(player isvehicleactive()) {
    player leavevehicle(0);
  }

  player thread function_6a2d6a59711636b3(self.streakinfo);

  if(isDefined(level.var_fa0d180f4b71bc0e)) {
    thread[[level.var_fa0d180f4b71bc0e]](self.streakinfo);
  }

  self.ispiloted = 0;
  self.owner ai::set_ignoreme(0);

  if(self.super && utility::issharedfuncdefined(#"supers", #"setsuperisactive")) {
    self.owner thread[[utility::getsharedfunc(#"supers", #"setsuperisactive")]](0);
  }

  if(isDefined(self.playersfx)) {
    self.playersfx delete();
  }

  tabletweapon = "ks_remote_drone_mp";

  if(self.var_99e2d83f9d0b250a) {
    tabletweapon = "ks_remote_device_mp";
  }

  player thread recon_drone::recondrone_takedeployweapon(1, tabletweapon);
  player helper_drone::helperdrone_takeplayerfauxremote(self.streakinfo);
  player painvisionon();
  player killstreak_utility::killstreak_setmainvision("");
  player namespace_9d8e359c3b1041e5::function_f6af4ffa6dbb4645("sniper_drone", "off");
  player setclientomnvar("ui_killstreak_grenades_button_enabled", 0);

  if(emp_debuff::is_empd()) {
    empcleared(0);
  }

  player thread helper_drone::function_ab65cb511ffc8807();
  player player::_freezecontrols(0, 1, "sniperDrone");
  player player::_freezelookcontrols(0, 1);
  player val::group_reset("sniperDrone_use");
  player render_utility::function_7d5ac95f0cd3294a();
  killstreak_utility::movingplatform_playerunlink(player);

  if(player::isreallyalive(player) && isDefined(player.restoreangles)) {
    player setplayerangles((player.restoreangles[0], player.restoreangles[1], 0));
  }

  player.restoreangles = undefined;
  player killstreak_shared::killstreak_restorenvgstate();
}

function function_6a2d6a59711636b3(streakinfo) {
  bundle = streakinfo.bundle;
  thread killstreak_utility::function_7018f59706013760(bundle);
}

function function_c5996caa433fbad5() {
  self endon(#"death");
  self.owner endon(#"disconnect");
  bundle = self.streakinfo.bundle;
  var_ab07139b0e7b2609 = bundle.var_fc0c9acee67e217e;
  var_22778fcce37099d5 = bundle.var_3b30619dbd786e6c;

  while(true) {
    self.owner setclientomnvar("ui_veh_ammo_0", self function_4a982264b67c1076());
    self waittill(#"vehicle_turret_fire");
    self.owner earthquakeforplayer(var_ab07139b0e7b2609, var_22778fcce37099d5, self.origin, 500);
  }
}

function function_263273d43f65c5f9() {
  self endon(#"death");
  self.owner endon(#"disconnect");
  bundle = self.streakinfo.bundle;

  if(bundle.var_dbde1407c5fafcfb) {
    grenades = bundle.var_bd766330d54903fe;
  }

  if(!isDefined(grenades)) {
    grenades = 0;
  }

  grenadename = bundle.projectileweapon;
  self.owner setclientomnvar("ui_veh_ammo_1", grenades);

  while(true) {
    result = self.owner utility::waittill_any_return("sniper_drone_grenade");

    if(emp_debuff::is_empd() && bundle.var_e85cc0351c70d74c) {
      continue;
    }

    if(result == "sniper_drone_grenade") {
      if(grenades > 0) {
        var_50dc21b34ea7a147 = anglesToForward(self.owner getplayerangles());
        var_93012ba28e57c53b = self vehicle_getvelocity() + var_50dc21b34ea7a147 * 1055 + (0, 0, 140);
        grenade = self.owner namespace_9d8e359c3b1041e5::launchgrenadesharedfunc(grenadename, self.origin, var_93012ba28e57c53b, undefined, 0);
        grenade setmagicgrenadecollision(0);
        grenade utility::delaycall(0.1, &setmagicgrenadecollision, 1);
        self setscriptablepartstate(#"launch_grenade", #"on", 0);
        grenade.streakinfo = self.streakinfo;
        grenades--;
      } else {
        self.owner playlocalsound("kls_sat_sniper_drone_dryfire_plr");
      }
    }

    self.owner setclientomnvar("ui_veh_ammo_1", grenades);
  }
}

function postmodifydamage(data) {
  if(self.var_e4375318293ea745) {
    return 0;
  }

  if(self.health - data.damage <= 0) {
    self.var_e4375318293ea745 = 1;
  }

  return helper_drone::function_b6dec9528eb0126c(data);
}

function function_717637cc4036123(params) {
  if(!isDefined(self) || self.isdestroyed) {
    return;
  }

  if(params.objweapon.var_25b0062cbe4d9c99 == #"black_hat_sat_mp" && self.owner) {
    self.owner thread killstreak_utility::playkillstreaktacomdialog(self.streakinfo, undefined, #"destroyed_hacked");
  }

  if(params.attacker && self.owner && player_utility::playersareenemies(self.owner, params.attacker)) {
    params.attacker thread points::doscoreevent(#"hash_cf25a81671c3019d");
  }

  self.attackerdata = undefined;
  self.owner leavevehicle(0);
  helper_drone::helperdrone_handledeathdamage(params);
}

function function_cba8775b70fe149b(owner) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"leaving");
  owner endon(#"disconnect");
  level endon(#"game_ended");
  currentfov = owner playerads();
  var_20e7a11b199821fe = self.origin[2];
  owner setclientomnvar("ui_killstreak_zoom_percentage", currentfov);
  owner setclientomnvar("ui_altimeter_vertical_movement_state", 0);

  while(true) {
    if(owner playerads() != currentfov) {
      currentfov = owner playerads();
      owner setclientomnvar("ui_killstreak_zoom_percentage", currentfov);
    }

    if(owner function_fadc0f718a6cfc84()) {
      owner setclientomnvar("ui_altimeter_vertical_movement_state", 1);
    } else if(owner function_503eb5c7a65c252f()) {
      owner setclientomnvar("ui_altimeter_vertical_movement_state", 2);
    } else {
      owner setclientomnvar("ui_altimeter_vertical_movement_state", 0);
    }

    if(self.origin[2] != var_20e7a11b199821fe) {
      var_20e7a11b199821fe = self.origin[2];
      owner setclientomnvar("ui_altimeter_altitude_hiprecise_m", 0.0254 * var_20e7a11b199821fe);
    }

    waitframe();
  }
}

function function_ec56e40f74244fe8(owner, lifetime, infinite) {
  owner endon(#"disconnect");
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  level endon(#"game_ended");

  if(infinite || !isDefined(lifetime) || lifetime <= 0) {
    owner setclientomnvar("ui_killstreak_lifetime", 1);
    return;
  }

  lifetimems = lifetime * 1000;
  endtimems = gettime() + lifetimems;

  while(true) {
    timeleftms = endtimems - gettime();

    if(timeleftms <= 0) {
      owner setclientomnvar("ui_killstreak_lifetime", 0);
      break;
    }

    owner setclientomnvar("ui_killstreak_lifetime", timeleftms / lifetimems);
    waitframe();
  }
}

function private function_734f27337948fa14(deathdata) {
  objweapon = deathdata.objweapon;
  streakinfo = deathdata.inflictor.streakinfo;

  if(streakinfo && objweapon.basenamehash == level.helperdronesettings["sniper_drone"].projectileweapon) {
    streakinfo.grenadeKills++;
  }
}

function private function_2a9e753a6a25fec1(trigger) {
  sniperDrone = self;
  sniperDrone setscriptablepartstate(#"deploy", #"on_snapped");

  if(sniperDrone.owner) {
    bundle = level.streakglobals.streakbundles["sniper_drone"];
    fullscreenfxparams = {
      #postfxbundlename: bundle.var_60e3191e4f02b998
    };
    sniperDrone.owner[[level.sharedfuncs[#"fullscreenfx"][#"hash_d6d2b1e7868b8f30"]]](fullscreenfxparams);
  }
}

function private function_cd1785b12bd2c5f(streakinfo) {
  self endon(#"disconnect", #"hash_e5587a9a76e2b2be");
  level waittill(#"game_ended");

  if(self && streakinfo) {
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"hash_bf17c172d25e8b3d"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      self[[var_32dbca3143d9c4a5]](streakinfo);
    }
  }
}