/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\cruise_predator.gsc
******************************************************/

#using scripts\mp\killstreaks\killstreakdeploy.gsc;
#using scripts\common\callbacks;
#using scripts\common\targetmarkergroups;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle_tracking;
#using scripts\killstreaks\killstreak_shared;
#using scripts\mp\emp_debuff;
#using scripts\mp\hostmigration;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\shellshock_utility;

#namespace cruise_predator;

function init() {
  if(utility::issharedfuncdefined(#"cruise_predator", #"init")) {
    [[utility::getsharedfunc(#"cruise_predator", #"init")]]();
  }

  level function_f68dafac0128d99f();
  level function_cfa206e3a66d542d();
  level function_83a3dc0128e4a02c();
  level function_a538f02bbbb63905();
  level function_a4f1f92bbb678a60();
  level function_68ca5134d10dad17();
}

function function_f68dafac0128d99f() {
  killstreak_utility::registervisibilityomnvarforkillstreak("cruise_predator", "invisible", 7);
  killstreak_utility::registervisibilityomnvarforkillstreak("cruise_predator", "on", 8);
}

function function_cfa206e3a66d542d() {
  val::group_register("cruisePredator", ["allow_movement", "allow_jump", "fire", "weapon_switch", "melee", "usability", "shellshock", "offhand_weapons", "killstreaks"]);
}

function function_83a3dc0128e4a02c() {}

function function_a538f02bbbb63905() {
  if(utility::issharedfuncdefined(#"cruise_predator", #"registervo")) {
    [[utility::getsharedfunc(#"cruise_predator", #"registervo")]]();
  }
}

function function_a4f1f92bbb678a60() {
  level._effect["predator_pod_break"] = loadfxasset("vfx_iw8_mp_strk_cruise_predator_explo");
}

function function_68ca5134d10dad17() {
  if(isDefined(level.var_5ca5334fe564ac62)) {
    killstreak_shared::function_28d986de72ce85f8(level.var_5ca5334fe564ac62);
  }

  killstreak_shared::function_28d986de72ce85f8("cruise_color_mp");
  killstreak_shared::function_28d986de72ce85f8("cruise_color_fog_mp");
  killstreak_shared::function_28d986de72ce85f8("cruise_intro_shipment");
  killstreak_shared::function_28d986de72ce85f8(level.mapname + "_cruise_intro");
}

function weapongivencruisepredator(streakinfo) {
  return true;
}

function tryusecruisepredator() {
  streakinfo = killstreak_utility::createstreakinfo("cruise_predator", self);
  return tryusecruisepredatorfromstruct(streakinfo);
}

function tryusecruisepredatorfromstruct(streakinfo) {
  self notify(#"using_remote");

  if(!vehicle_tracking::reserve_vehicle()) {
    return false;
  }

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      vehicle_tracking::function_4f76f5b4541acef1();
      return false;
    }
  }

  deployresult = killstreakdeploy::streakdeploy_doweapontabletdeploy(streakinfo, &weapongivencruisepredator);

  if(!deployresult) {
    vehicle_tracking::function_4f76f5b4541acef1();
    return false;
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      streakinfo notify(#"killstreak_finished_with_deploy_weapon");
      vehicle_tracking::function_4f76f5b4541acef1();
      return false;
    }
  }

  if(level.gameended) {
    streakinfo notify(#"killstreak_finished_with_deploy_weapon");
    return false;
  }

  thirdperson = getdvarint(@ "hash_b3b0df534800e4d5", 0);

  if(thirdperson) {
    streakinfo notify(#"killstreak_finished_with_deploy_weapon");
  }

  result = runcruisepredator(streakinfo.streakname, streakinfo, thirdperson);

  if(!result) {
    return false;
  }

  return true;
}

function private function_ce7d398a450168c(bundle) {
  if(!isDefined(bundle.var_b3bb5393b9933fa4)) {
    bundle.var_b3bb5393b9933fa4 = 0;
  }

  if(!isDefined(bundle.var_c74c64950c846ec1)) {
    bundle.var_c74c64950c846ec1 = 10;
  }

  if(!isDefined(bundle.var_534827da12f0f063)) {
    bundle.var_534827da12f0f063 = 10000;
  }

  if(!isDefined(bundle.var_e6c52591cd2d2661)) {
    bundle.var_e6c52591cd2d2661 = 4500;
  }

  if(!isDefined(bundle.var_9c4b304ef8727b9d)) {
    bundle.var_9c4b304ef8727b9d = 600;
  }

  if(!isDefined(bundle.var_4fab50522e477d39)) {
    bundle.var_4fab50522e477d39 = 700;
  }

  if(!isDefined(bundle.var_4f8762522e1f2a17)) {
    bundle.var_4f8762522e1f2a17 = 1100;
  }

  bundle.initialized = 1;
}

function runcruisepredator(streakname, streakinfo, thirdperson) {
  if(isDefined(level.var_d8f10f1cfdbaac7e)) {
    thread[[level.var_d8f10f1cfdbaac7e]](streakinfo);
  }

  bundle = level.streakglobals.streakbundles["cruise_predator"];

  if(!bundle.initialized) {
    function_ce7d398a450168c(bundle);
  }

  self disablephysicaldepthoffieldscripting();
  heightent = killstreak_utility::getkillstreakairstrikeheightent();
  heightoffset = bundle.var_534827da12f0f063;

  if(isDefined(heightent)) {
    heightoffset = heightent.origin[2] + bundle.var_e6c52591cd2d2661;
  }

  spawncenterpos = level.mapcenter;
  var_edb1211e4cb558ba = getdvarint(@ "hash_a2e7d8fdf5d91dd9", bundle.var_b3bb5393b9933fa4);

  if(game_utility::islargemap() || var_edb1211e4cb558ba) {
    spawncenterpos = self.origin;
  }

  allenemies = [];
  sumvectors = (0, 0, 0);
  forwardvector = undefined;
  character_array = level.players;

  foreach(player in character_array) {
    if(player == self) {
      continue;
    }

    if(level.teambased && player.team == self.team) {
      continue;
    }

    sumvectors += player.origin - spawncenterpos;
    allenemies[allenemies.size] = player;
  }

  if(isDefined(sumvectors) && allenemies.size > 0) {
    forwardvector = vectorNormalize(sumvectors / allenemies.size);
    forwardvector *= (1, 1, 0);
  } else {
    randy = randomint(360);
    forwardvector = anglesToForward((0, randy, 0));
  }

  if(utility::issharedfuncdefined(#"cruise_predator", #"directionoverride")) {
    forwardvector = self[[utility::getsharedfunc(#"cruise_predator", #"directionoverride")]](forwardvector);
  }

  missileoffset = spawncenterpos + (0, 0, heightoffset);
  startpos = missileoffset - forwardvector * 3000;
  targetpos = spawncenterpos + (0, 0, int(heightoffset * 0.5));
  missilepod = spawn("script_model", startpos);
  missilepod setModel(bundle.var_ca9d795da15988f2);
  missilepod.owner = self;
  missilepod.origin = startpos;
  missilepod.angles = vectortoangles(targetpos - startpos);
  missilepod.type = "remote";
  missilepod.team = self.team;
  missilepod.entitynumber = missilepod getentitynumber();
  missilepod.streakinfo = streakinfo;
  missilepod.duration = 30;
  missilepod.animstate = "pod_flying";
  self.restoreangles = self.angles;

  if(utility::issharedfuncdefined(#"killstreak", #"logkillstreakevent")) {
    self[[utility::getsharedfunc(#"killstreak", #"logkillstreakevent")]](streakname, missilepod.origin);
  }

  level.rockets[missilepod.entitynumber] = missilepod;
  level.remotemissileinprogress = 1;
  thread killstreak_utility::playkillstreaktacomdialog(streakinfo, streakname + "_use", #"use", 1, 1.5);

  if(utility::issharedfuncdefined(#"hud", #"teamplayercardsplash")) {
    [[utility::getsharedfunc(#"hud", #"teamplayercardsplash")]]("used_cruise_predator", self);
  }

  result = cruisepredator_followmissilepod(missilepod, targetpos, thirdperson, streakinfo, bundle);
  return result;
}

function cruisepredator_watchintropoddisown(streakinfo, enemytargetmarkergroup, friendlytargetmarkergroup) {
  self endon(#"death");
  level endon(#"game_ended");
  self waittill(#"disowned");

  if(isDefined(self)) {
    cruisepredator_detachplayerfromintro(streakinfo, enemytargetmarkergroup, friendlytargetmarkergroup);
    self delete();
  }
}

function cruisepredator_detachplayerfromintro(streakinfo, enemytargetmarkergroup, friendlytargetmarkergroup) {
  missileowner = self.owner;

  if(isDefined(missileowner)) {
    missileowner disablephysicaldepthoffieldscripting();
    missileowner visionsetnakedforplayer("", 0);
    missileowner cameraunlink();
    missileowner val::reset_all("cruisePredator");
    missileowner killstreak_utility::function_d546aaa588f088c3(streakinfo.streakname, "off");
    missileowner setclientomnvar("ui_predator_missile", 0);
    missileowner painvisionon();
    missileowner killstreak_shared::killstreak_restorenvgstate();
    missileowner killstreak_utility::killstreak_setmainvision("");
    missileowner killstreak_utility::function_f1c03b279632ba1e();
    level thread game_utility::fadetoblackforplayer(missileowner, 0, 0);
  }

  streakinfo notify(#"killstreak_finished_with_deploy_weapon");

  if(isDefined(enemytargetmarkergroup)) {
    targetmarkergroups::targetmarkergroup_off(enemytargetmarkergroup);
  }

  if(isDefined(friendlytargetmarkergroup)) {
    targetmarkergroups::targetmarkergroup_off(friendlytargetmarkergroup);
  }
}

#using_animtree("script_model");

function cruisepredator_followmissilepod(pod, breakpos, thirdperson, streakinfo, bundle) {
  var_63706ff132987a31 = utility::get_notetrack_time(%mp_cruise_missile_move_intro, "wingtrails");
  var_4b6bef68f2ea736e = utility::get_notetrack_time(%mp_cruise_missile_move_intro, "shell_break");
  var_e72939f607d577be = utility::get_notetrack_time(%mp_cruise_missile_move_intro, "second_missile_thruster");
  var_e848491bb74fbafc = utility::get_notetrack_time(%mp_cruise_missile_move_intro, "anim_end");
  stage1delay = var_63706ff132987a31;
  stage2delay = var_4b6bef68f2ea736e - var_63706ff132987a31;
  stage3delay = var_e72939f607d577be - var_4b6bef68f2ea736e;
  stage4delay = var_e848491bb74fbafc - var_e72939f607d577be;
  enemytargetmarkergroup = undefined;
  friendlytargetmarkergroup = undefined;

  if(!thirdperson) {
    shellshock_utility_cpmp::_stopshellshock();
    val::group_set("cruisePredator", 0);
    killstreak_utility::function_d546aaa588f088c3(streakinfo.streakname, "invisible");
    self setclientomnvar("ui_predator_missile", 1);
    var_361a7ab2055af3a = [];
    var_d79ad8c4fb866425 = [];
    var_c627fd58d5000995 = undefined;

    if(utility::issharedfuncdefined(#"cruise_predator", #"assigntargetmarkers")) {
      profilestart();
      var_c627fd58d5000995 = self[[utility::getsharedfunc(#"cruise_predator", #"assigntargetmarkers")]](self);
      profilestop();
    }

    if(isDefined(var_c627fd58d5000995.enemytargetmarkergroup)) {
      var_361a7ab2055af3a = var_c627fd58d5000995.enemytargetmarkergroup;
    }

    if(isDefined(var_c627fd58d5000995.friendlytargetmarkergroup)) {
      var_d79ad8c4fb866425 = var_c627fd58d5000995.friendlytargetmarkergroup;
    }

    enemytargetmarkergroup = targetmarkergroups::targetmarkergroup_on(%"overlaytargetmarkerenemy", self, var_361a7ab2055af3a, self, 0, 1, 1);
    friendlytargetmarkergroup = targetmarkergroups::targetmarkergroup_on(%"overlaytargetmarkerfriendly", self, var_d79ad8c4fb866425, self, 1, 1);
    thread killstreak_utility::function_785239235d790099("80_instant_noscale", 1);

    if(isDefined(level.mapname) && issubstr(level.mapname, "_shipment")) {
      self visionsetnakedforplayer("cruise_intro_shipment", 0);
    }

    if(isvisionsetloaded(level.mapname + "_cruise_intro")) {
      self visionsetnakedforplayer(level.mapname + "_cruise_intro", 0);
    }

    self cameralinkTo(pod, "tag_player", 1, 1);
    pod thread cruisepredator_playdofsequence(var_e72939f607d577be);
    self painvisionoff();
    killstreak_shared::killstreak_savenvgstate();
    self.var_25159f2a5da5ab0e = 1;
    pod thread cruisepredator_watchintropoddisown(streakinfo, enemytargetmarkergroup, friendlytargetmarkergroup);
    pod thread cruisepredator_watchownerdisownaction("disconnect");
    pod thread cruisepredator_watchownerdisownaction("joined_team");
    pod thread cruisepredator_watchownerdisownaction("joined_spectators");
    pod thread cruisepredator_watchownerdisownaction("player_fatal_death");
  }

  podmoveanim = "mp_cruise_missile_move_intro";
  pod scriptmodelplayanimdeltamotion(podmoveanim);
  pod setscriptablepartstate("main_thruster", "on", 0);

  if(!thirdperson) {
    pod playsoundtoplayer("iw9_cruise_missile_plr_intro", self);
  }

  hostmigration::function_e4966571d4968fe9(stage1delay);

  if(!isDefined(pod)) {
    return false;
  }

  pod setscriptablepartstate("wing_trails", "on");
  hostmigration::function_e4966571d4968fe9(stage2delay);

  if(!isDefined(pod)) {
    return false;
  }

  pod.animstate = "pod_break";
  pod setscriptablepartstate("wing_trails", "off");
  pod setscriptablepartstate("main_thruster", "off", 0);
  playFXOnTag(utility::getfx("predator_pod_break"), pod, "tag_missile");
  hostmigration::function_e4966571d4968fe9(stage3delay);

  if(!isDefined(pod)) {
    return false;
  }

  pod.animstate = "missile_thrusters";
  pod setscriptablepartstate("sub_thruster", "on", 0);

  if(!(isDefined(pod) && isDefined(self))) {
    return false;
  }

  thread cruisepredator_delayplayslamzoom(pod, stage4delay - 0.15, thirdperson);
  hostmigration::function_e4966571d4968fe9(stage4delay - 0.05);

  if(!(isDefined(pod) && isDefined(self))) {
    return false;
  }

  thread cruisepredator_takecontrol(pod, streakinfo, thirdperson, enemytargetmarkergroup, friendlytargetmarkergroup, bundle);
  return true;
}

function cruisepredator_playdofsequence(var_f4b4635aa0da03b3) {
  self endon(#"death");
  self.owner endon(#"disconnect");
  level endon(#"game_ended");
  wait 0.05;
  self.owner enablephysicaldepthoffieldscripting();
  self.owner setphysicaldepthoffield(1.4, 85, 1000, 1000);
  hostmigration::function_e4966571d4968fe9(var_f4b4635aa0da03b3);
  self.owner setphysicaldepthoffield(0.5, 1024, 50, 50);
}

function cruisepredator_takecontrol(pod, streakinfo, thirdperson, enemytargetmarkergroup, friendlytargetmarkergroup, bundle) {
  pod endon(#"death");
  self endon(#"disconnect");
  level endon(#"game_ended");
  pod setscriptablepartstate("sub_thruster", "off", 0);
  val::set("cruisePredatorUse", "allow_movement", 1);
  val::set("cruisePredatorUse", "fire", 1);
  vehicle_tracking::function_4f76f5b4541acef1();
  spawndata = spawnStruct();
  spawndata.origin = pod gettagorigin("tag_missile");
  spawndata.angles = pod.angles;
  spawndata.modelname = bundle.var_35e0d82ed597981b;
  spawndata.vehicletype = bundle.deployedvehicle;
  spawndata.targetname = "rcplane";
  faildata = spawnStruct();
  missile = vehicle_tracking::spawn_vehicle(spawndata, faildata);

  if(!isDefined(missile)) {
    thread utility::error("<dev string:x24>");

    return;
  }

  if(utility::issharedfuncdefined(#"killstreak", #"killstreakmakevehicle")) {
    missile[[utility::getsharedfunc(#"killstreak", #"killstreakmakevehicle")]](streakinfo.streakname);
  }

  vehicle_tracking::register_instance(missile);
  streakinfo.shots_fired++;
  missile setCanDamage(0);
  missile setotherent(self);
  missile setentityowner(self);
  missile.angles = spawndata.angles;
  missile.team = self.team;
  missile.owner = self;
  missile.streakinfo = streakinfo;
  missile.lifetime = bundle.var_c74c64950c846ec1;
  missile.weapon_name = bundle.projectileweapon;
  missile.enemytargetmarkergroup = enemytargetmarkergroup;
  missile.friendlytargetmarkergroup = friendlytargetmarkergroup;
  missile setscriptablepartstate("warhead_thruster", "on", 0);
  level thread killstreak_utility::function_6348c97b79ee8a08(missile, self, undefined, undefined, 1);
  missile setvehicleteam(missile.team);

  if(utility::issharedfuncdefined(#"killstreak", #"addtoactivekillstreaklist")) {
    missile[[utility::getsharedfunc(#"killstreak", #"addtoactivekillstreaklist")]](streakinfo.streakname, "Killstreak_Air", self, 0, 1, 50);
  }

  missile.killcament = spawn("script_model", missile gettagorigin("tag_player"));
  missile.killcament setModel("tag_origin");
  missile.killcament linkTo(missile, "tag_player");
  missile endon(#"death");
  missile emp_debuff::set_apply_emp_callback(&cruisepredator_empapplied);

  if(level.killstreak_emp_initialized) {
    missile.ksempapplycallback = &cruisepredator_empapplied;
  }

  fxent = spawn("script_model", missile gettagorigin("tag_fx"));
  fxent setModel(bundle.var_b8290d66cd375f79);
  fxent.angles = missile gettagangles("tag_fx");
  fxent.team = missile.team;
  fxent.owner = missile.owner;
  fxent.streakinfo = missile.streakinfo;
  fxent linkTo(missile, "tag_fx");
  fxent setscriptablepartstate("fake_trail", "on", 0);
  fxent setotherent(self);
  fxent thread cruisepredator_watchgameend(missile, thirdperson, streakinfo);
  fxent thread function_520de591ee811209(missile, thirdperson, streakinfo);
  fxent thread cruisepredator_watchmissileinfo(missile);
  fxent thread cruisepredator_watchmissileexplosion(missile, self, missile.killcament, thirdperson, enemytargetmarkergroup, friendlytargetmarkergroup, bundle);
  missile thread cruisepredator_watchownerdisownaction("disconnect");
  missile thread cruisepredator_watchownerdisownaction("joined_team");
  missile thread cruisepredator_watchownerdisownaction("joined_spectators");

  if(!thirdperson) {
    self visionsetnakedforplayer("", 0);
    killstreak_utility::killstreak_setmainvision("");
  }

  hostmigration::function_e4966571d4968fe9(0.05);

  if(!thirdperson) {
    self disablephysicaldepthoffieldscripting();
    self cameraunlink();
    thread killstreak_utility::function_785239235d790099("default");
    self cameralinkTo(missile, "tag_player", 1);
    self usevehicle(missile, 0);
    missilevisionset = "cruise_color_mp";

    if(isDefined(level.mapname) && (issubstr(level.mapname, "_shipment") || issubstr(level.mapname, "mp_skerries"))) {
      missilevisionset = "cruise_color_fog_mp";
    }

    killstreak_utility::killstreak_setmainvision(missilevisionset);

    if(isDefined(level.var_5ca5334fe564ac62)) {
      self.currentvisionset = level.var_5ca5334fe564ac62;
    } else {
      self.currentvisionset = "cruise_color_mp";
    }

    killstreak_utility::killstreak_setmainvision(self.currentvisionset);
    self.soundent = spawn("script_origin", missile.origin);
    self.soundent showonlytoplayer(self);
    self.soundent playLoopSound("iw9_cruise_missile_plr");
    shellshock_utility_cpmp::_shellshock(%"killstreak_veh_camera_mp", #"top", missile.lifetime, 0);
    killstreak_utility::function_d546aaa588f088c3(streakinfo.streakname, "on");
    self setclientomnvar("ui_predator_missile", 2);
    self setclientomnvar("ui_killstreak_health", 1);
    self setclientomnvar("ui_killstreak_countdown", gettime() + int(10000));
    self setclientomnvar("ui_predator_missiles_left", -1);

    if(cruisepredator_isnightmap()) {
      var_fb9e82ab20fedecf = killstreak_utility::function_2c6a2b2cb28d923a();
      killstreak_utility::killstreak_setmainvision(var_fb9e82ab20fedecf);
      player_utility::setthermalvision(1, 12, 1500);
      shellshock_utility_cpmp::_shellshock(%"killstreak_veh_camera_flir_mp", #"top", missile.lifetime, 0);
    }
  }

  missile thread cruisepredator_delaymissilecollision();
  missile thread cruisepredator_watchtimer(self, bundle.var_c74c64950c846ec1);

  if(utility::issharedfuncdefined(#"killstreak", #"hash_db930e86be398a1f")) {
    self thread[[utility::getsharedfunc(#"killstreak", #"hash_db930e86be398a1f")]](missile);
  }

  waitframe();

  if(isDefined(pod)) {
    pod delete();
  }
}

function cruisepredator_watchkillborder() {
  if(!isDefined(level.kill_border_triggers)) {
    self.owner iprintln("<dev string:x76>");

    return;
  }

  self endon(#"death");
  self endon(#"cruise_missile_explode");

  while(true) {
    if(cruisepredator_istouchingkillborder(level.kill_border_triggers)) {
      self notify(#"explode");
      break;
    }

    waitframe();
  }
}

function cruisepredator_istouchingkillborder(triggerlist) {
  touchingtrigger = 0;

  foreach(trigger in triggerlist) {
    if(self istouching(trigger)) {
      touchingtrigger = 1;
      break;
    }
  }

  return touchingtrigger;
}

function cruisepredator_delaymissilecollision() {
  self endon(#"death");
  self endon(#"cruise_missile_explode");
  hostmigration::function_e4966571d4968fe9(0.75);
  self vehphys_enablecollisioncallback(1);
  hostmigration::function_e4966571d4968fe9(1.25);
  thread cruisepredator_watchkillborder();
}

function function_520de591ee811209(missile, thirdperson, streakinfo) {
  level endon(#"game_ended");
  missile endon(#"death");
  missile endon(#"disowned");
  missile endon(#"cruise_missile_explode");
  self endon(#"death");
  self.owner waittill(#"death_or_disconnect");
  rider = self.owner;

  if(isDefined(missile.enemytargetmarkergroup)) {
    targetmarkergroups::targetmarkergroup_off(missile.enemytargetmarkergroup);
  }

  if(isDefined(missile.friendlytargetmarkergroup)) {
    targetmarkergroups::targetmarkergroup_off(missile.friendlytargetmarkergroup);
  }

  if(utility::issharedfuncdefined(#"cruise_predator", #"cpunmarkenemies")) {
    [[utility::getsharedfunc(#"cruise_predator", #"cpunmarkenemies")]](rider);
  }

  if(isDefined(rider)) {
    if(!thirdperson) {
      rider cameraunlink();
      rider leavevehicle();

      if(isDefined(rider.soundent)) {
        rider.soundent stoploopsound("iw9_cruise_missile_plr");
        rider.soundent delete();
      }
    }

    rider killstreak_utility::function_d546aaa588f088c3(streakinfo.streakname, "off");
    rider setclientomnvar("ui_predator_missile", 0);
    rider thread cruisepredator_returnplayer(streakinfo);

    if(utility::issharedfuncdefined(#"cruise_predator", #"removeitemfromslot")) {
      [[utility::getsharedfunc(#"cruise_predator", #"removeitemfromslot")]](rider);
    }
  }
}

function cruisepredator_watchgameend(missile, thirdperson, streakinfo) {
  missile endon(#"death");
  missile endon(#"cruise_missile_explode");
  self endon(#"death");
  self.owner endon(#"disconnect");
  level utility::waittill_any("start_game_ended", "game_ended");
  missile notify(#"hash_d492b41c9971638f");
  rider = self.owner;

  if(isDefined(missile.enemytargetmarkergroup)) {
    targetmarkergroups::targetmarkergroup_off(missile.enemytargetmarkergroup);
  }

  if(isDefined(missile.friendlytargetmarkergroup)) {
    targetmarkergroups::targetmarkergroup_off(missile.friendlytargetmarkergroup);
  }

  if(utility::issharedfuncdefined(#"cruise_predator", #"cpunmarkenemies")) {
    [[utility::getsharedfunc(#"cruise_predator", #"cpunmarkenemies")]](rider);
  }

  if(isDefined(rider)) {
    if(!thirdperson) {
      rider cameraunlink();
      rider leavevehicle();

      if(isDefined(rider.soundent)) {
        rider.soundent stoploopsound("iw9_cruise_missile_plr");
        rider.soundent delete();
      }
    }

    rider killstreak_utility::function_d546aaa588f088c3(streakinfo.streakname, "off");
    rider setclientomnvar("ui_predator_missile", 0);
    rider thread cruisepredator_returnplayer(streakinfo);

    if(utility::issharedfuncdefined(#"cruise_predator", #"removeitemfromslot")) {
      [[utility::getsharedfunc(#"cruise_predator", #"removeitemfromslot")]](rider);
    }
  }

  vehicle_tracking::deregister_instance(missile);
  vehicle_tracking::delete_vehicle(missile);
}

function cruisepredator_watchmissileinfo(missile) {
  self endon(#"death");

  while(true) {
    self.missilelastpos = missile.origin;
    self.missilelastangle = missile.angles;
    waitframe();
  }
}

function cruisepredator_watchmissileexplosion(missile, rider, killcament, thirdperson, enemytargetmarkergroup, friendlytargetmarkergroup, bundle) {
  missile endon(#"hash_d492b41c9971638f");
  explodepos = undefined;
  missileangles = undefined;
  streakinfo = missile.streakinfo;
  explodeinfo = undefined;

  while(true) {
    explodeinfo = missile killstreak_shared::killstreak_waittillexplode("collision", "explode", "death", "disowned", "emp_defused", "trophy_blocked");

    if(explodeinfo.msg == "collision") {
      surface = physics_getsurfacetypefromflags(explodeinfo.param4);
      surfacetype = getsubstr(surface["name"], 9);
      collisiondebug = getdvarint(@ "hash_c2491ce0fa8bc62", 0);

      if(collisiondebug) {
        iprintln("<dev string:x99>" + surfacetype);
        continue;
      }

      if(surfacetype == "glass_pane") {
        continue;
      }
    }

    break;
  }

  if(isDefined(missile)) {
    missile setscriptablepartstate("warhead_thruster", "off", 0);
    missile notify(#"cruise_missile_explode");
  }

  if(isDefined(rider) && rider.var_25159f2a5da5ab0e) {
    if(isDefined(enemytargetmarkergroup)) {
      targetmarkergroups::targetmarkergroup_off(enemytargetmarkergroup);
    }

    if(isDefined(friendlytargetmarkergroup)) {
      targetmarkergroups::targetmarkergroup_off(friendlytargetmarkergroup);
    }
  }

  if(utility::issharedfuncdefined(#"cruise_predator", #"cpunmarkenemies")) {
    [[utility::getsharedfunc(#"cruise_predator", #"cpunmarkenemies")]](rider);
  }

  if(isDefined(self)) {
    self setscriptablepartstate("fake_trail", "off", 0);
    thread function_30816fcb07d9a7c7();
    explodepos = self.missilelastpos;
    missileangles = self.missilelastangle;

    if(isDefined(rider) && !thirdperson) {
      rider cameraunlink();

      if(rider.var_25159f2a5da5ab0e) {
        rider leavevehicle();
      }
    }

    if(isDefined(missile)) {
      vehicle_tracking::deregister_instance(missile);
      vehicle_tracking::delete_vehicle(missile);
    }

    if(!isDefined(explodeinfo) || explodeinfo.msg != "emp_defused" && explodeinfo.msg != "trophy_blocked") {
      explosionradius = bundle.var_9c4b304ef8727b9d;
      var_c0180fae9381b5ba = "MOD_EXPLOSIVE";
      var_d74c2c09b82e0591 = bundle.projectileweapon;

      if(isDefined(rider)) {
        skipdamage = isDefined(explodeinfo) && explodeinfo.msg == "disowned";

        if(!skipdamage) {
          self radiusdamage(explodepos, explosionradius, bundle.var_4f8762522e1f2a17, bundle.var_4fab50522e477d39, rider, var_c0180fae9381b5ba, var_d74c2c09b82e0591);
        }

        players = utility::playersinsphere(explodepos, explosionradius);

        foreach(player in players) {
          if(player player::isreallyalive() && player_utility::playersareenemies(player, rider)) {
            if(utility::issharedfuncdefined(#"sound", #"trysaylocalsound")) {
              level thread[[utility::getsharedfunc(#"sound", #"trysaylocalsound")]](player, #"bc_flavor_player_closecall", 1);
            }
          }
        }
      }

      if(isDefined(level.var_845fe19bc9ff4b8e)) {
        thread[[level.var_845fe19bc9ff4b8e]](self.streakinfo, self.origin, 0);
      }
    }

    if(utility::issharedfuncdefined(#"shellshock", #"artillery_earthquake")) {
      [[utility::getsharedfunc(#"shellshock", #"artillery_earthquake")]](explodepos);
    }

    thread cruisepredator_handlevfxstates(explodeinfo);
  }

  if(utility::issharedfuncdefined(#"cruise_predator", #"eventrecord")) {
    [[utility::getsharedfunc(#"cruise_predator", #"eventrecord")]](explodepos);
  }

  if(isDefined(rider)) {
    rider thread cruisepredator_watchkills(explodeinfo);

    if(!thirdperson) {
      assert(isDefined(explodepos) && isDefined(missileangles), "<dev string:xc4>");

      if(isDefined(rider.soundent)) {
        rider.soundent stoploopsound("iw9_cruise_missile_plr");
        rider.soundent delete();
      }

      rider killstreak_utility::function_d546aaa588f088c3(streakinfo.streakname, "off");
      rider setclientomnvar("ui_predator_missile", 0);

      if(cruisepredator_isnightmap()) {
        rider player_utility::setthermalvision(0);
      }

      if(isDefined(level.var_fa0d180f4b71bc0e)) {
        thread[[level.var_fa0d180f4b71bc0e]](streakinfo);
      }

      visionset = "killstreak_static";

      if(rider.var_25159f2a5da5ab0e) {
        fadeintime = 0.4;
        fadedelay = 0.6;
        fadeouttime = 0.05;
        rider thread cruisepredator_startfadecamtransition(fadeintime, fadedelay, fadeouttime, visionset);
        rider playlocalsound("iw9_cruise_missile_exp_static");
        rider earthquakeforplayer(0.3, 3.5, rider.origin, 100);
        rider playrumbleonpositionforclient("artillery_rumble", rider.origin);
        rider thread cruisepredator_returnplayer(streakinfo, 1);
      }
    }
  }

  if(utility::issharedfuncdefined(#"cruise_predator", #"removeitemfromslot")) {
    [[utility::getsharedfunc(#"cruise_predator", #"removeitemfromslot")]](rider);
  }

  wait 1.5;
}

function function_30816fcb07d9a7c7() {
  level endon(#"game_ended");
  minimapid = objidpoolmanager::createobjective("icon_minimap_cruisemissile", self.team, undefined, 1, undefined, "icon_large");
  wait 2;

  if(utility::issharedfuncdefined(#"game", #"returnobjectiveid")) {
    [[utility::getsharedfunc(#"game", #"returnobjectiveid")]](minimapid);
  }
}

function cruisepredator_cameramove(targetpos, startpos) {
  self moveTo(targetpos, 0.2, 0, 0.05);
  wait 0.15;
  self moveTo(targetpos + vectorNormalize(startpos - targetpos) * 24, 2);
}

function cruisepredator_returnplayer(streakinfo, exploded) {
  self endon(#"disconnect");
  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: streakinfo
  });

  if(utility::issharedfuncdefined(#"player", #"disable_backpack_inventory")) {
    self[[utility::getsharedfunc(#"player", #"disable_backpack_inventory")]](0);
  }

  if(isDefined(level.killstreakfinishusefunc)) {
    level thread[[level.killstreakfinishusefunc]](streakinfo);
  }

  level thread killstreak_utility::restorekillstreakplayerangles(self);

  if(exploded) {
    wait 0.5;
  }

  killstreak_utility::function_f1c03b279632ba1e();
  killstreak_utility::killstreak_setmainvision("");
  self painvisionon();
  killstreak_shared::killstreak_restorenvgstate();
  val::group_reset("cruisePredator");
  val::reset_all("cruisePredatorUse");
  self.var_25159f2a5da5ab0e = undefined;
  streakinfo notify(#"killstreak_finished_with_deploy_weapon");
  killstreak_utility::recordkillstreakendstats(streakinfo);
}

function cruisepredator_watchtimer(rider, lifetime) {
  self endon(#"death");
  hostmigration::function_e4966571d4968fe9(lifetime);
  self notify(#"explode", self.origin);
}

function cruisepredator_watchownerdisownaction(action) {
  self endon(#"death");
  self endon(#"disowned");
  level endon(#"game_ended");
  missileowner = self.owner;
  missileowner waittill(action);
  self notify(#"disowned");
}

function cruisepredator_startexplodecamtransition() {
  killstreak_utility::killstreak_setmainvision("killstreak_slamzoom");
  wait 0.1;
  killstreak_utility::killstreak_setmainvision("");
}

function cruisepredator_startfadecamtransition(fadeintime, fadedelay, fadeouttime, var_5992112f2391b634) {
  self endon(#"disconnect");

  if(!isDefined(fadeintime)) {
    fadeintime = 0.5;
  }

  if(!isDefined(fadedelay)) {
    fadedelay = 0.5;
  }

  if(!isDefined(fadeouttime)) {
    fadeouttime = 0.05;
  }

  if(isDefined(var_5992112f2391b634)) {
    killstreak_utility::killstreak_setmainvision(var_5992112f2391b634);
    wait fadedelay;
    killstreak_utility::killstreak_setmainvision("");
    return;
  }

  level thread game_utility::fadetoblackforplayer(self, 1, fadeintime);
  wait fadedelay;
  level thread game_utility::fadetoblackforplayer(self, 0, fadeouttime);
}

function cruisepredator_shakerider(shaketime) {
  self endon(#"disconnect");
  counter = 0;

  while(counter < shaketime) {
    self playrumbleonpositionforclient("damage_light", self.origin);
    counter += 0.05;
    wait 0.05;
  }
}

function cruisepredator_handlevfxstates(explodeinfo) {
  self endon(#"death");
  self unlink();

  if(!isDefined(explodeinfo) || explodeinfo.msg == "explode" || explodeinfo.msg == "disowned" || explodeinfo.msg == "emp_defused" || explodeinfo.msg == "trophy_blocked") {
    self setscriptablepartstate("air_explosion", "on", 0);
    hostmigration::function_e4966571d4968fe9(0.2);
    self delete();
  }

  worldup = (0, 0, 1);
  surfacenormal = explodeinfo.param6;
  self.angles = vectortoangles(surfacenormal);
  angledirection = vectordot(surfacenormal, worldup);

  if(angledirection >= 0.7) {
    self setscriptablepartstate("ground_explosion", "on", 0);
  } else {
    self setscriptablepartstate("air_explosion", "on", 0);
  }

  hostmigration::function_e4966571d4968fe9(1);
  self delete();
}

function cruisepredator_watchkills(explodeinfo) {
  self endon(#"disconnect");
  hostmigration::function_e4966571d4968fe9(1);

  if(isDefined(self) && isDefined(self.recentkillcount)) {
    if(self.recentkillcount >= 1) {
      killstreak_utility::playkillstreaktacomdialog(self.streakinfo, "cruise_predator" + "_hit_target", #"hit", 1);
      return;
    }

    killstreak_utility::playkillstreaktacomdialog(self.streakinfo, "cruise_predator" + "_miss_target", #"miss", 1);
  }
}

function cruisepredator_delayplayslamzoom(pod, delaytime, thirdperson) {
  self endon(#"disconnect");
  pod endon(#"disowned");
  hostmigration::function_e4966571d4968fe9(delaytime);

  if(!thirdperson) {
    killstreak_utility::killstreak_setmainvision("killstreak_slamzoom");
    level thread game_utility::fadetoblackforplayer(self, 1, 0.2);
    wait 0.2;
    level thread game_utility::fadetoblackforplayer(self, 0, 0);
  }
}

function cruisepredator_empapplied(data) {
  if(isDefined(self)) {
    self notify(#"emp_defused");
  }
}

function cruisepredator_isnightmap() {
  return utility::isnightmap() || level.mapname == "mp_jup_grandprix_pm_2";
}