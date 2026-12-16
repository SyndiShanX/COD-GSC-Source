/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\white_phosphorus.gsc
*******************************************************/

#using scripts\mp\killstreaks\killstreakdeploy.gsc;
#using scripts\mp\killstreaks\airstrike.gsc;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\hostmigration;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\operator;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\perk;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;

#namespace white_phosphorus;

function init() {
  if(utility::issharedfuncdefined(#"white_phosphorus", #"init")) {
    [[utility::getsharedfunc(#"white_phosphorus", #"init")]]();
  }

  level.activewpzones = [];
  level.activewpinnerzones = [];
  level.white_phosphorus_damage_area = getEnt("white_phosphorus_damage", #targetname);

  setdevdvarifuninitialized(@ "hash_b72a0bb47130fb8e", 0);
  setdevdvarifuninitialized(@ "hash_e33914719b665fca", 30);
  setdevdvarifuninitialized(@ "hash_51c63714caa01867", 0);
  setdevdvarifuninitialized(@ "hash_1aff95d5bc69c60f", 0);
}

function weapongivenwp(streakinfo) {
  if(level.wpinprogress) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]]("KILLSTREAKS/WP_ACTIVE");
    }

    return false;
  }

  if(utility::issharedfuncdefined(#"white_phosphorus", #"hash_bc456c37cf700436")) {
    self[[utility::getsharedfunc(#"white_phosphorus", #"hash_bc456c37cf700436")]](0, 1, "long_arrow");
  }

  return true;
}

function tryusewp() {
  streakinfo = killstreak_utility::createstreakinfo("white_phosphorus", self);
  return tryusewpfromstruct(streakinfo);
}

function tryusewpfromstruct(streakinfo) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  deployweaponobj = makeweapon("ks_remote_map_mp");
  deployresult = killstreakdeploy::streakdeploy_doweaponswitchdeploy(streakinfo, deployweaponobj, 1, &weapongivenwp);

  if(!deployresult) {
    return false;
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      return false;
    }
  }

  mappointinfo = wp_getmapselectioninfo(streakinfo, 1, 1);

  if(!isDefined(mappointinfo)) {
    return false;
  }

  thread wp_startdeploy(mappointinfo, streakinfo);
  var_65934120c2efeb81 = undefined;

  if(utility::issharedfuncdefined(#"sound", #"playkillstreakdeploydialog")) {
    self[[utility::getsharedfunc(#"sound", #"playkillstreakdeploydialog")]](streakinfo.streakname);
    var_65934120c2efeb81 = 2;
  }

  thread killstreak_utility::playkillstreaktacomdialog(streakinfo, "use_" + streakinfo.streakname, #"use", 1, var_65934120c2efeb81);

  if(utility::issharedfuncdefined(#"killstreak", #"logkillstreakevent")) {
    self[[utility::getsharedfunc(#"killstreak", #"logkillstreakevent")]]("white_phosphorus", self.origin);
  }

  if(utility::issharedfuncdefined(#"hud", #"teamplayercardsplash")) {
    self thread[[utility::getsharedfunc(#"hud", #"teamplayercardsplash")]]("used_white_phosphorus", self);
  }

  return true;
}

function wp_getmapselectioninfo(streakinfo, numselection, directionalselection) {
  val::set("map_selection", "weapon_switch", 0);
  self setsoundsubmix("mp_killstreak_overlay");
  mappointinfo = undefined;

  if(utility::issharedfuncdefined(#"white_phosphorus", #"getselectmappoint")) {
    mappointinfo = self[[utility::getsharedfunc(#"white_phosphorus", #"getselectmappoint")]](streakinfo, numselection, directionalselection);
  }

  if(!isDefined(mappointinfo)) {
    val::reset_all("map_selection");
    self clearsoundsubmix("mp_killstreak_overlay");
    return;
  }

  val::reset_all("map_selection");
  self clearsoundsubmix("mp_killstreak_overlay");
  return mappointinfo;
}

function wp_startdeploy(mappointinfo, streakinfo) {
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(level.wpinprogress) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]]("KILLSTREAKS/WP_ACTIVE");
    }

    return 0;
  }

  level.wpinprogress = 1;

  foreach(deployindex, pointinfo in mappointinfo) {
    mappoint = pointinfo.location;
    directionyaw = pointinfo.angles;
    wp_finishdeployment(mappoint, directionyaw, streakinfo);

    if(mappointinfo.size > 1 && deployindex < mappointinfo.size - 1) {
      wait randomfloatrange(1, 3);
    }
  }
}

function wp_finishdeployment(droplocation, dropdirection, streakinfo) {
  level endon(#"hash_f29045182d31399a");
  level endon(#"game_ended");
  thread wp_watchdisownaction("disconnect");
  thread wp_watchdisownaction("joined_team");
  thread wp_watchdisownaction("joined_spectator");
  hostmigration::function_e4966571d4968fe9(3);
  deployplane = wp_createplane(droplocation, dropdirection, streakinfo);

  if(!isDefined(deployplane)) {
    assertmsg("<dev string:x24>");
    return 0;
  }

  deployplane thread wp_watchplanedisowned();
  deployplane thread wp_deliverpayloads(streakinfo);
}

function wp_createplane(droppointorigin, planedirectionyaw, streakinfo) {
  heightent = killstreak_utility::getkillstreakairstrikeheightent();
  planehalfdistance = 28000;
  planeflyspeed = 5000;
  planeflyheight = 2500;
  var_52a7c56f48361b92 = 1500;
  planedirection = (0, planedirectionyaw, 0);

  if(!isDefined(heightent)) {
    assertmsg("<dev string:x7f>");
    planeflyheight += 3000;
  } else {
    planeflyheight = heightent.origin[2] + 3000;
    var_52a7c56f48361b92 = airstrike::getexplodedistance(planeflyheight);
  }

  flightpath = airstrike::getflightpath(droppointorigin, planedirection, planehalfdistance, heightent, planeflyheight, planeflyspeed, var_52a7c56f48361b92);
  plane = spawn("script_model", flightpath["startPoint"]);
  plane.angles = planedirection;
  plane.flightpath = flightpath;
  plane.owner = self;
  plane.team = self.team;
  plane.streakinfo = streakinfo;
  plane.speed = planeflyspeed;
  planemodel = "veh9_mil_air_suniform25_mp";

  if(player_utility::getplayersuperfaction(self)) {
    planemodel = "veh9_mil_air_suniform25_mp";
  }

  plane setModel(planemodel);
  plane.minimapid = plane objidpoolmanager::createobjective("icon_minimap_wp", plane.team, 1, 1, 1);

  if(utility::issharedfuncdefined(#"killstreak", #"addtoactivekillstreaklist")) {
    plane[[utility::getsharedfunc(#"killstreak", #"addtoactivekillstreaklist")]](plane.streakinfo.streakname, "Killstreak_Air", self);
  }

  return plane;
}

function wp_watchdisownaction(action, deployplane) {
  level endon(#"hash_f29045182d31399a");
  level endon(#"game_ended");
  self waittill(action);
  level.wpinprogress = undefined;
  level notify(#"hash_f29045182d31399a");
}

function wp_watchplanedisowned() {
  self endon(#"death");
  level waittill(#"hash_f29045182d31399a");
  wp_removeplane(self);
}

function wp_watchforsmokedisowned() {
  self endon(#"death");
  level waittill(#"hash_f29045182d31399a");

  if(wp_isactivewpzone("smoke", self)) {
    level wp_removefromactivewplist("smoke", self);
    return;
  }

  var_9aff48f9929935f4 = 0;

  var_9aff48f9929935f4 = getdvarint(@ "hash_1aff95d5bc69c60f", 0);

  if(var_9aff48f9929935f4) {
    self freescriptable();
    return;
  }

  self delete();
}

function wp_watchforflaredisowned(effecttype) {
  self endon(#"death");
  level waittill(#"hash_f29045182d31399a");

  if(isDefined(self.killcament)) {
    self.killcament delete();
  }

  if(wp_isactivewpzone("inner", self)) {
    level wp_removefromactivewplist("inner", self, effecttype, 1);
  }

  self notify(#"hash_cde2d0d0f082e3a8");
  var_9aff48f9929935f4 = 0;

  var_9aff48f9929935f4 = getdvarint(@ "hash_1aff95d5bc69c60f", 0);

  if(var_9aff48f9929935f4) {
    self freescriptable();
    return;
  }

  self delete();
}

function wp_deliverpayloads(streakinfo) {
  level endon(#"hash_f29045182d31399a");
  level endon(#"game_ended");
  flightstart = self.flightpath["startPoint"];
  flightgoal = self.flightpath["endPoint"];
  flighttime = self.flightpath["flyTime"];
  var_385981389039ef9a = flightstart + anglesToForward(self.angles) * 12500;
  var_c36307a16a361e8f = flightgoal - anglesToForward(self.angles) * 12500;
  var_214444813dc5e2a9 = length(var_385981389039ef9a - var_c36307a16a361e8f);
  payloadlifetime = 30;

  payloadlifetime = getdvarint(@ "hash_e33914719b665fca", 30);
  debugpayload = getdvarint(@ "hash_b72a0bb47130fb8e", 0);

  if(debugpayload) {
    line(flightstart, flightgoal, (1, 1, 1), 1, 0, payloadlifetime * 30);
  }

  self.owner thread wp_watchend(streakinfo, payloadlifetime);
  self.owner thread wp_watchgameend(streakinfo);
  self moveTo(flightgoal, flighttime);
  self setscriptablepartstate("bodyFX", "on", 0);
  self scriptmodelplayanim("mp_suniform25_flyin");
  thread wp_enterpayloadaudio();
  thread wp_exitpayloadaudio(flightgoal, flighttime);
  var_f8265fbfbffd144d = 3;

  var_58eb84d60500161b = getdvarint(@ "hash_51c63714caa01867", 0);

  if(var_58eb84d60500161b) {
    var_f8265fbfbffd144d = 1;
  }

  wp_handlepayloadtyperelease(&wp_fireairburst, flightstart, var_385981389039ef9a, var_214444813dc5e2a9, payloadlifetime, 4000, var_f8265fbfbffd144d, 1);
  wp_handlepayloadtyperelease(&wp_firesmoke, flightstart, var_385981389039ef9a, var_214444813dc5e2a9, payloadlifetime, 4000, 3, 1);
  wp_handlepayloadtyperelease(&wp_fireflaregroup, flightstart, var_385981389039ef9a, var_214444813dc5e2a9, payloadlifetime, 2000, 6, 2);
  hostmigration::function_e4966571d4968fe9(flighttime);
  self stopsounds();
  self scriptmodelplayanimdeltamotion("mp_suniform25_exit");
  hostmigration::function_e4966571d4968fe9(5.33);
  wp_removeplane(self);
}

function wp_watchend(streakinfo, payloadlifetime) {
  self endon(#"disconnect");
  level endon(#"hash_f29045182d31399a");
  level endon(#"game_ended");
  hostmigration::function_e4966571d4968fe9(payloadlifetime);
  self notify(#"white_phosphorus_finished");
  killstreak_utility::recordkillstreakendstats(streakinfo);
}

function wp_watchgameend(streakinfo) {
  self endon(#"disconnect", #"white_phosphorus_finished");
  level endon(#"hash_f29045182d31399a");
  level waittill(#"game_ended");

  if(self && streakinfo) {
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"hash_bf17c172d25e8b3d"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      self[[var_32dbca3143d9c4a5]](streakinfo);
    }
  }
}

function wp_enterpayloadaudio() {
  self endon(#"death");
  level endon(#"hash_f29045182d31399a");
  waitframe();
  self playsoundonmovingent("iw8_mp_white_phos_su25_flyby");
}

function wp_exitpayloadaudio(flightgoal, flighttime) {
  self endon(#"death");
  level endon(#"hash_f29045182d31399a");
  hostmigration::function_e4966571d4968fe9(flighttime);
  playsoundatpos(flightgoal, "iw8_mp_white_phos_su25_exit");
}

function wp_watchunsuccessfulzones(var_4bb3406dee025359) {
  level endon(#"hash_80082d72e3e620d3");
  level endon(#"game_ended");

  for(var_c42eac94d0a2d4da = 0; var_c42eac94d0a2d4da < var_4bb3406dee025359; var_c42eac94d0a2d4da++) {
    level waittill(#"hash_f93ba4f4d15243df");
  }

  level.wpinprogress = undefined;
}

function wp_handlepayloadtyperelease(var_75aea045941cd323, var_fdd30951256be3f8, var_25986a782a609694, var_2373cbdeb968eac3, payloadlifetime, var_d5023dd5bd54cf17, var_37722f9abd8dc9a5, var_d45710722ce26d1c) {
  var_453db8d55ecf01d9 = int(var_2373cbdeb968eac3 / var_d5023dd5bd54cf17);
  var_4244fd0573a27feb = 0;

  if(!isDefined(var_37722f9abd8dc9a5)) {
    var_37722f9abd8dc9a5 = var_453db8d55ecf01d9;
  } else {
    payloaddiff = var_453db8d55ecf01d9 - var_37722f9abd8dc9a5;
    var_4244fd0573a27feb = int(payloaddiff / 2);
  }

  if(isDefined(var_d45710722ce26d1c)) {
    var_4244fd0573a27feb += var_d45710722ce26d1c;
  }

  payloadforward = anglesToForward(self.angles);
  var_61d7c7a1ddf341d8 = var_25986a782a609694;
  var_883e00b351d44c62 = 0;

  for(i = 0; i < var_453db8d55ecf01d9; i++) {
    var_25ecf9b44b2c66db = length(var_fdd30951256be3f8 - var_61d7c7a1ddf341d8) / self.speed;

    if(i < var_4244fd0573a27feb) {
      var_61d7c7a1ddf341d8 += payloadforward * var_d5023dd5bd54cf17;
      continue;
    }

    var_1b15bb2811efd6eb = var_61d7c7a1ddf341d8 - (0, 0, 2000);

    if(var_75aea045941cd323 == &wp_fireflaregroup) {
      killcament = spawn("script_model", var_fdd30951256be3f8 + (0, 0, 1500));
      killcament thread wp_movekillcam(var_25ecf9b44b2c66db, var_1b15bb2811efd6eb, payloadforward, payloadlifetime);
      self thread[[var_75aea045941cd323]](var_1b15bb2811efd6eb, payloadforward, var_25ecf9b44b2c66db, killcament);
    } else if(var_75aea045941cd323 == &wp_firesmoke) {
      self thread[[var_75aea045941cd323]](var_1b15bb2811efd6eb, payloadforward, var_25ecf9b44b2c66db, i);
    } else {
      self thread[[var_75aea045941cd323]](var_1b15bb2811efd6eb, payloadforward, var_25ecf9b44b2c66db);
    }

    var_61d7c7a1ddf341d8 += payloadforward * var_d5023dd5bd54cf17;
    var_883e00b351d44c62++;

    if(var_883e00b351d44c62 == var_37722f9abd8dc9a5) {
      break;
    }
  }
}

function wp_movekillcam(movetime, endpos, killcamforward, payloadlifetime) {
  self endon(#"death");
  endpos -= killcamforward * 3500;
  var_627e69dd497438a2 = endpos - killcamforward * 1000;
  self moveTo(endpos, movetime + 3);
  hostmigration::function_e4966571d4968fe9(movetime + 2);
  self moveTo(var_627e69dd497438a2, 3);
  hostmigration::function_e4966571d4968fe9(payloadlifetime);
  self delete();
}

function wp_testpayloads(testpos, testangles, testdelaytime) {
  self endon(#"death");

  payloadlifetime = getdvarint(@ "hash_e33914719b665fca", 30);
  debugpayload = getdvarint(@ "hash_b72a0bb47130fb8e", 0);

  if(debugpayload) {
    sphere(testpos, 50, (1, 1, 1), 0, payloadlifetime * 30);
    line(testpos, testpos - (0, 0, 5000), (1, 1, 1), 1, 0, payloadlifetime * 30);
  }
}

function wp_fireairburst(var_e212947a83b06726, var_10033d84e63e5a3c, var_93ae7ee1c0128dd2) {
  level endon(#"hash_f29045182d31399a");
  level endon(#"game_ended");
  var_e7219b2ae8b945a0 = var_e212947a83b06726 - var_10033d84e63e5a3c * 3000;
  soundorigin = var_e212947a83b06726 - var_10033d84e63e5a3c * 2000;
  payloadlifetime = 30;

  payloadlifetime = getdvarint(@ "hash_e33914719b665fca", 30);
  debugpayload = getdvarint(@ "hash_b72a0bb47130fb8e", 0);

  if(debugpayload) {
    sphere(var_e7219b2ae8b945a0, 100, (0, 1, 1), 0, payloadlifetime * 30);
  }

  hostmigration::function_e4966571d4968fe9(var_93ae7ee1c0128dd2);
  playFX(utility::getfx("white_phosphorus_inair_explosion"), var_e7219b2ae8b945a0, var_10033d84e63e5a3c);
  playsoundatpos(soundorigin, "iw8_mp_white_phos_midair_explo");
}

function wp_firesmoke(smokelaunchpos, var_822c2861261c63b8, smokedelaytime, smokezoneindex) {
  level endon(#"hash_f29045182d31399a");
  level endon(#"game_ended");

  if(!isDefined(self.playersininitialsmokerange)) {
    self.playersininitialsmokerange = [];
  }

  if(!isDefined(self.playersoutsideinitialsmokerange)) {
    self.playersoutsideinitialsmokerange = [];
  }

  var_e2d8e8c08afe565d = 1;

  if(game_utility::islargemap() && level.gametype != "arm" && level.gametype != "conflict") {
    var_e2d8e8c08afe565d = 0;
  }

  if(utility::issharedfuncdefined(#"white_phosphorus", #"hash_2ed60ba038310c20")) {
    var_e2d8e8c08afe565d = [[utility::getsharedfunc(#"white_phosphorus", #"hash_2ed60ba038310c20")]]();
  }

  shottrace = trace::ray_trace(smokelaunchpos, smokelaunchpos - (0, 0, 10000));
  var_9d55914a61599574 = shottrace["position"];
  payloadlifetime = 30;

  payloadlifetime = getdvarint(@ "hash_e33914719b665fca", 30);
  debugpayload = getdvarint(@ "hash_b72a0bb47130fb8e", 0);

  if(debugpayload) {
    sphere(smokelaunchpos, 200, (1, 1, 0), 0, payloadlifetime * 30);
  }

  if(utility::issharedfuncdefined(#"white_phosphorus", #"hash_193fb21151a6cb04")) {
    payloadlifetime = [[utility::getsharedfunc(#"white_phosphorus", #"hash_193fb21151a6cb04")]]();
  }

  hostmigration::function_e4966571d4968fe9(smokedelaytime);
  var_9aff48f9929935f4 = 0;

  var_9aff48f9929935f4 = getdvarint(@ "hash_1aff95d5bc69c60f", 0);

  if(utility::issharedfuncdefined(#"white_phosphorus", #"hash_ab8065c8a5c0bd07")) {
    var_9aff48f9929935f4 = [[utility::getsharedfunc(#"white_phosphorus", #"hash_21e5040a4dcedc17")]]();
  }

  if(var_9aff48f9929935f4) {
    var_ca692e4b190bae74 = spawnscriptable("ks_white_phosphorus_mp_p", var_9d55914a61599574, self.angles);
  } else {
    var_ca692e4b190bae74 = spawn("script_model", var_9d55914a61599574);
    var_ca692e4b190bae74 setModel("ks_white_phosphorus_mp");
    var_ca692e4b190bae74 setentityowner(self.owner);
  }

  var_ca692e4b190bae74.team = self.team;
  var_ca692e4b190bae74.owner = self.owner;
  var_ca692e4b190bae74.streakinfo = self.streakinfo;
  var_ca692e4b190bae74 thread wp_watchforsmokedisowned();
  hostmigration::function_e4966571d4968fe9(1);
  level thread wp_playimpactsound(var_ca692e4b190bae74);

  if(var_e2d8e8c08afe565d) {
    var_ec7107b96ab6e4aa = smokezoneindex == 3;

    if(var_ec7107b96ab6e4aa) {
      hostmigration::function_e4966571d4968fe9(3.5);
      self.playersininitialsmokerange = utility::playersincylinder(var_9d55914a61599574, 2000);
      self.playersoutsideinitialsmokerange = arrayremove(level.players, self.playersininitialsmokerange);
      var_ca692e4b190bae74 thread wp_watchdisorienteffect(2000, self.playersininitialsmokerange, self.playersoutsideinitialsmokerange);
    }
  } else {
    if(utility::isnightmap()) {
      var_ca692e4b190bae74 setscriptablepartstate("smoke_night", "on", 0);
    } else {
      var_ca692e4b190bae74 setscriptablepartstate("smoke", "on", 0);
    }

    hostmigration::function_e4966571d4968fe9(3.5);
    var_ca692e4b190bae74 thread wp_watchdisorienteffect(2000, var_e2d8e8c08afe565d);

    debugpayload = getdvarint(@ "hash_b72a0bb47130fb8e", 0);

    if(debugpayload) {
      sphere(var_ca692e4b190bae74.origin, 2000, (1, 1, 0), 0, payloadlifetime * 24);
    }
  }

  level wp_addtoactivewplist("smoke", var_ca692e4b190bae74);
  hostmigration::function_e4966571d4968fe9(payloadlifetime);
  level wp_removefromactivewplist("smoke", var_ca692e4b190bae74);
}

function wp_fireflaregroup(flarelaunchpos, var_efe949cacd37f4e1, flaredelaytime, killcament) {
  level endon(#"hash_f29045182d31399a");
  level endon(#"game_ended");
  flareowner = self.owner;
  flareteam = self.team;
  flareangle = self.angles;
  shottrace = trace::ray_trace(flarelaunchpos, flarelaunchpos - (0, 0, 10000), self, undefined, 1, 1);
  var_9d55914a61599574 = shottrace["position"];
  shotsurface = shottrace["surfacetype"];
  damageareaexists = isDefined(level.white_phosphorus_damage_area);

  if(damageareaexists) {
    level.white_phosphorus_damage_area dontinterpolate();
    level.white_phosphorus_damage_area.owner = flareowner;
    level.white_phosphorus_damage_area.team = flareteam;
    level.white_phosphorus_damage_area.streakinfo = self.streakinfo;
  }

  payloadlifetime = 30;

  payloadlifetime = getdvarint(@ "hash_e33914719b665fca", 30);

  hostmigration::function_e4966571d4968fe9(flaredelaytime);
  flarepositions = wp_getflarepositions(flarelaunchpos, var_9d55914a61599574, 4, int(250));

  foreach(struct in flarepositions) {
    var_9aff48f9929935f4 = 0;

    var_9aff48f9929935f4 = getdvarint(@ "hash_1aff95d5bc69c60f", 0);

    if(var_9aff48f9929935f4) {
      flare = spawnscriptable("ks_white_phosphorus_mp_p", struct.flareorigin, flareangle);
    } else {
      flare = spawn("script_model", struct.flareorigin);
      flare setModel("ks_white_phosphorus_mp");
      flare setentityowner(flareowner);
      flare.angles = flareangle;
    }

    flare.owner = flareowner;
    flare.team = flareteam;
    flare.streakinfo = self.streakinfo;
    flare.struct = struct;
    flare.weapon_name = "white_phosphorus_proj_mp";
    flare.killcament = killcament;
    flare thread wp_watchforflaredisowned("burn");
    flare thread wp_projwatchimpact(payloadlifetime, "burn", shotsurface);
    wait randomfloatrange(0.1, 0.4);
  }

  if(damageareaexists) {
    level.white_phosphorus_damage_area.origin = (0, 0, 50000);
  }
}

function wp_getflarepositions(launchpos, impactcenterpos, numpoints, var_256406bebf555607) {
  flarepoints = [];
  planeangles = self.angles * (0, 1, 0);
  planeforward = anglesToForward(planeangles);
  planeright = anglestoright(planeangles);
  contents = ["physicscontents_clipshot", "physicscontents_missileclip", "physicscontents_vehicle"];
  contentoverride = physics_createcontents(contents);
  var_f60242b77eb9b026 = -2000;
  var_ae13bdae79ff6941 = 0;

  for(i = 0; i < numpoints; i++) {
    shotoffset = planeforward * var_f60242b77eb9b026 + planeright * var_ae13bdae79ff6941;
    var_fee83f4c3f3c4a18 = impactcenterpos + planeforward * var_f60242b77eb9b026;
    var_50dd93729b597e80 = impactcenterpos + shotoffset;
    flaretrace = trace::ray_trace(var_50dd93729b597e80 + (0, 0, launchpos[2]), var_50dd93729b597e80 - (0, 0, 10000), level.characters, contentoverride);
    flareorigin = flaretrace["position"];
    damageorigin = impactcenterpos * (1, 1, 0) + (0, 0, flareorigin[2]) + planeforward * var_f60242b77eb9b026;
    flareinfo = spawnStruct();
    flareinfo.damageorigin = damageorigin;
    flareinfo.flareorigin = flareorigin;
    flarepoints[flarepoints.size] = flareinfo;
    var_f60242b77eb9b026 += 500;
    var_ae13bdae79ff6941 = randomintrange(-750, 750);
  }

  return flarepoints;
}

function wp_projwatchimpact(payloadlifetime, effecttype, shotsurface) {
  self endon(#"death");
  level endon(#"hash_f29045182d31399a");
  level endon(#"game_ended");
  hostmigration::function_e4966571d4968fe9(2.5);
  self.projimpacted = 1;
  level wp_addtoactivewplist("inner", self);
  self setscriptablepartstate("impact", "on", 0);

  if(shotsurface == "surftype_water") {
    self setscriptablepartstate("flare_death_water", "on", 0);
  } else {
    self setscriptablepartstate("flare", "on", 0);
  }

  var_18a4cb3dd991766d = self.struct.damageorigin + (0, 0, 10);

  if(isDefined(self.owner)) {
    self radiusdamage(var_18a4cb3dd991766d, 512, 500, 500, self.owner, "MOD_EXPLOSIVE", "white_phosphorus_proj_mp");

    debugpayload = getdvarint(@ "hash_b72a0bb47130fb8e", 0);

    if(debugpayload) {
      sphere(var_18a4cb3dd991766d, 512, (1, 1, 0), 0, payloadlifetime * 30);
    }
  }

  if(isDefined(shotsurface) && shotsurface != "surftype_water") {
    if(isDefined(effecttype)) {
      self.killcament = spawn("script_model", self.origin + (0, 0, 100));

      if(effecttype == "burn") {
        thread wp_watchburneffect(300);
      } else {
        thread wp_watchblindeffect(300);
      }

      killstreak_utility::function_e6fc48237c0a5166(#"killstreak_white_phosphorus", self.origin, self.team, self.owner);
    }

    hostmigration::function_e4966571d4968fe9(payloadlifetime);
    level wp_removefromactivewplist("inner", self, effecttype, 1);
    self notify(#"hash_cde2d0d0f082e3a8");
    self setscriptablepartstate("flare", "off", 0);
    self setscriptablepartstate("flare_death", "on", 0);
  }

  if(isDefined(self.killcament)) {
    self.killcament delete();
  }

  thread wp_delayzonedelete(15);
}

function wp_delayzonedelete(timedelay) {
  self endon(#"death");
  level endon(#"hash_f29045182d31399a");
  level endon(#"game_ended");
  var_9aff48f9929935f4 = 0;

  var_9aff48f9929935f4 = getdvarint(@ "hash_1aff95d5bc69c60f", 0);

  hostmigration::function_e4966571d4968fe9(timedelay);

  if(var_9aff48f9929935f4) {
    self freescriptable();
    return;
  }

  self delete();
}

function wp_watchdisorienteffect(disorientradius, var_7aa96b357e8b6c05, var_8562f039bfeea63d) {
  self endon(#"death");
  self.playersindisorientradius = [];

  if(isDefined(var_7aa96b357e8b6c05) && isDefined(var_8562f039bfeea63d)) {
    thread wp_delaydisorientplayersinrange(0.15, 2000, var_7aa96b357e8b6c05);
    thread wp_delaydisorientplayersinrange(0.25, undefined, var_8562f039bfeea63d);
    return;
  }

  while(true) {
    var_d19187bb3daecab5 = utility::playersincylinder(self.origin, disorientradius);
    var_c93777cb294c828b = arrayremove(level.players, var_d19187bb3daecab5);

    foreach(player in var_d19187bb3daecab5) {
      if(!player player::isreallyalive()) {
        continue;
      }

      if(!wp_isinwpzone("smoke", player, self)) {
        wp_addplayertostatusradiuslist("smoke", player);
      }

      if(!player.wpdisorient) {
        player thread wp_startdisorientplayer(self);
      }
    }

    foreach(player in var_c93777cb294c828b) {
      if(!player player::isreallyalive()) {
        continue;
      }

      if(player.wpdisorient && wp_isinwpzone("smoke", player, self)) {
        player thread wp_stopdisorientplayer(self);
      }
    }

    waitframe();
  }
}

function wp_getplayerswithinrange(playerstocheck, range) {
  playersinrange = [];

  foreach(player in playerstocheck) {
    if(distance2dsquared(self.origin, player.origin) <= range * range) {
      playersinrange[playersinrange.size] = player;
    }
  }

  return playersinrange;
}

function wp_delaydisorientplayersinrange(delaytime, range, initialtargetarray) {
  self endon(#"death");

  if(delaytime > 0) {
    hostmigration::function_e4966571d4968fe9(delaytime);
  }

  targetsinrange = initialtargetarray;

  if(range > 0) {
    targetsinrange = wp_getplayerswithinrange(initialtargetarray, range);
  }

  foreach(player in targetsinrange) {
    if(player player::isreallyalive()) {
      wp_addplayertostatusradiuslist("smoke", player);

      if(!player.wpdisorient) {
        player thread wp_startdisorientplayer(self);
      }
    }

    player thread wp_startdisorientplayeronspawn(self);
  }
}

function wp_watchburneffect(burnradius) {
  self endon(#"hash_cde2d0d0f082e3a8");
  self endon(#"death");
  self.playersininnerradius = [];

  while(true) {
    foreach(player in level.players) {
      if(!player player::isreallyalive()) {
        continue;
      }

      if(distance2d(self.origin, player.origin) <= burnradius && trace::ray_trace_passed(player getEye(), self.origin + (0, 0, 30), player)) {
        if(!player.wpburning) {
          player thread wp_startburnplayer(self, self.owner);
        }

        continue;
      }

      if(player.wpburning && wp_isinwpzone("inner", player, self)) {
        player wp_stopburnplayer(self);
      }
    }

    waitframe();
  }
}

function wp_watchblindeffect(blindradius) {
  self endon(#"hash_cde2d0d0f082e3a8");
  self endon(#"death");
  self.playersininnerradius = [];

  while(true) {
    foreach(player in level.players) {
      if(!player player::isreallyalive()) {
        continue;
      }

      if(distance2d(self.origin, player.origin) <= blindradius && trace::ray_trace_passed(player getEye(), self.origin + (0, 0, 30), player)) {
        if(!player.wpblinding) {
          player wp_startblindplayer(self);
        }

        continue;
      }

      if(player.wpblinding && wp_isinwpzone("inner", player, self)) {
        player wp_stopblindplayer(self);
      }
    }

    waitframe();
  }
}

function wp_addtoactivewplist(type, var_b0c62706bc87dc55) {
  if(type == "smoke") {
    level.activewpzones[level.activewpzones.size] = var_b0c62706bc87dc55;
    return;
  }

  level.activewpinnerzones[level.activewpinnerzones.size] = var_b0c62706bc87dc55;
}

function wp_isactivewpzone(type, var_aba0e88e24d68526) {
  isactivezone = 0;

  if(type == "smoke") {
    foreach(zone in level.activewpzones) {
      if(zone == var_aba0e88e24d68526) {
        isactivezone = 1;
        break;
      }
    }
  } else {
    foreach(zone in level.activewpinnerzones) {
      if(zone == var_aba0e88e24d68526) {
        isactivezone = 1;
        break;
      }
    }
  }

  return isactivezone;
}

function wp_removefromactivewplist(type, var_9ffa124700b46742, subeffecttype, dontdelete) {
  if(!isDefined(var_9ffa124700b46742)) {
    return;
  }

  newlist = [];

  if(type == "smoke") {
    foreach(wpzone in level.activewpzones) {
      if(wpzone == var_9ffa124700b46742) {
        continue;
      }

      newlist[newlist.size] = wpzone;
    }

    level.activewpzones = newlist;

    if(isDefined(var_9ffa124700b46742.playersindisorientradius)) {
      foreach(player in var_9ffa124700b46742.playersindisorientradius) {
        if(isDefined(player) && !wp_isinanywpzone("smoke", player)) {
          player thread wp_stopdisorientplayer(var_9ffa124700b46742);
        }
      }
    }

    if(level.activewpzones.size <= 0) {
      level.wpinprogress = undefined;
    }
  } else {
    foreach(wpzone in level.activewpinnerzones) {
      if(wpzone == var_9ffa124700b46742) {
        continue;
      }

      newlist[newlist.size] = wpzone;
    }

    level.activewpinnerzones = newlist;

    if(isDefined(var_9ffa124700b46742.playersininnerradius)) {
      foreach(player in var_9ffa124700b46742.playersininnerradius) {
        if(isDefined(player) && !wp_isinanywpzone("inner", player)) {
          if(subeffecttype == "burn") {
            player thread wp_stopburnplayer(var_9ffa124700b46742);
            continue;
          }

          player thread wp_stopblindplayer(var_9ffa124700b46742);
        }
      }
    }
  }

  if(dontdelete) {
    return;
  }

  var_9aff48f9929935f4 = 0;

  var_9aff48f9929935f4 = getdvarint(@ "hash_1aff95d5bc69c60f", 0);

  if(var_9aff48f9929935f4) {
    var_9ffa124700b46742 freescriptable();
    return;
  }

  var_9ffa124700b46742 delete();
}

function wp_isinanywpzone(type, var_5b415c263e1d902) {
  var_5321f37c2266baa3 = 0;

  if(type == "smoke") {
    foreach(wpzone in level.activewpzones) {
      if(wp_isinwpzone(type, var_5b415c263e1d902, wpzone)) {
        var_5321f37c2266baa3 = 1;
        break;
      }
    }
  } else {
    foreach(wpzone in level.activewpinnerzones) {
      if(wp_isinwpzone(type, var_5b415c263e1d902, wpzone)) {
        var_5321f37c2266baa3 = 1;
        break;
      }
    }
  }

  return var_5321f37c2266baa3;
}

function wp_isinwpzone(type, var_5b415c263e1d902, wpzone) {
  isinzone = 0;
  var_4ac072e904324493 = undefined;

  if(type == "smoke") {
    var_4ac072e904324493 = wpzone.playersindisorientradius;
  } else {
    var_4ac072e904324493 = wpzone.playersininnerradius;
  }

  if(isDefined(var_4ac072e904324493)) {
    foreach(player in var_4ac072e904324493) {
      if(player == var_5b415c263e1d902) {
        isinzone = 1;
        break;
      }
    }
  }

  return isinzone;
}

function wp_addplayertostatusradiuslist(type, playertoadd) {
  if(type == "smoke") {
    self.playersindisorientradius[self.playersindisorientradius.size] = playertoadd;
    return;
  }

  self.playersininnerradius[self.playersininnerradius.size] = playertoadd;
}

function wp_removeplayerfromstatusradiuslist(type, var_b1c4a8fbb5b20426) {
  if(type == "smoke") {
    newlist = [];

    foreach(player in self.playersindisorientradius) {
      if(player == var_b1c4a8fbb5b20426) {
        continue;
      }

      newlist[newlist.size] = player;
    }

    self.playersindisorientradius = newlist;
    return;
  }

  newlist = [];

  foreach(player in self.playersininnerradius) {
    if(player == var_b1c4a8fbb5b20426) {
      continue;
    }

    newlist[newlist.size] = player;
  }

  self.playersininnerradius = newlist;
}

function wp_removeplayerfromallstatusradiuslists(type, var_b1c4a8fbb5b20426) {
  if(type == "smoke") {
    foreach(wpzone in level.activewpzones) {
      if(wp_isinwpzone(type, var_b1c4a8fbb5b20426, wpzone)) {
        wpzone wp_removeplayerfromstatusradiuslist(type, var_b1c4a8fbb5b20426);
      }
    }

    return;
  }

  foreach(wpzone in level.activewpinnerzones) {
    if(wp_isinwpzone(type, var_b1c4a8fbb5b20426, wpzone)) {
      wpzone wp_removeplayerfromstatusradiuslist(type, var_b1c4a8fbb5b20426);
    }
  }
}

function wp_startdisorientplayeronspawn(wpzone) {
  wpzone endon(#"death");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"spawned_player");
    hostmigration::function_e4966571d4968fe9(0.1);
    wpzone wp_addplayertostatusradiuslist("smoke", self);
    thread wp_startdisorientplayer(wpzone);
  }
}

function wp_startdisorientplayer(wpzone) {
  wpzone endon(#"death");
  self endon(#"death_or_disconnect");
  self endon(#"stop_disorient");
  level endon(#"game_ended");
  self.wpdisorient = 1;

  while(isDefined(self.sessionstate) && self.sessionstate != "playing") {
    waitframe();
  }

  thread wp_stopdisorientonplayerdeath(wpzone);
  thread wp_monitorsmokevisionset(wpzone);
  playfxontagforclients(utility::getfx("white_phosphorus_screen"), self, "tag_eye", self);

  if(level.teambased && self.team == wpzone.team || self == wpzone.owner) {
    skipplayer = 1;

    debugpayload = getdvarint(@ "hash_b72a0bb47130fb8e", 0);

    if(debugpayload) {
      skipplayer = 0;
    }

    if(skipplayer) {
      return;
    }
  }

  self.wphealthblock = 1;
  perk::giveperk("specialty_block_health_regen");

  if(self.health > 10) {
    healthdebuffamount = wp_gethealthdebuffamount();
    wp_degenhealth(healthdebuffamount, wpzone);
  }

  if(!wp_hasresistperk()) {
    enableloopingcoughaudio(wpzone);
  }
}

function wp_degenhealth(var_ea7d1088c1925603, wpzone) {
  if(self.gasmaskequipped) {
    return;
  }

  if(!isDefined(self.wphealthblock)) {
    self.wphealthblock = 1;
    perk::giveperk("specialty_block_health_regen");
  }

  self dodamage(var_ea7d1088c1925603, self.origin, wpzone.owner, wpzone, "MOD_EXPLOSIVE", "white_phosphorus_proj_mp");
}

function wp_startdofshiftforplayer(wpzone) {
  wpzone endon(#"death");
  self endon(#"death");
  level endon(#"game_ended");

  while(self.wpdisorient) {
    wait randomfloatrange(1, 3);
  }
}

function wp_stopdisorientonplayerdeath(wpzone) {
  wpzone endon(#"death");
  self endon(#"stop_disorient");
  level endon(#"game_ended");
  self waittill(#"death");
  wp_stopdisorientplayer(wpzone, 1);
}

function wp_stopdisorientplayer(wpzone, var_a7f2af35663d7c1c) {
  level endon(#"game_ended");

  if(var_a7f2af35663d7c1c) {
    level wp_removeplayerfromallstatusradiuslists("smoke", self);
  } else {
    wpzone wp_removeplayerfromstatusradiuslist("smoke", self);
  }

  if(!wp_isinanywpzone("smoke", self) || var_a7f2af35663d7c1c) {
    if(self.wpdisorient) {
      self.wpdisorient = undefined;

      if(player::isreallyalive()) {
        self visionsetnakedforplayer("", 2);
      }

      stopfxontagforclients(utility::getfx("white_phosphorus_screen"), self, "tag_eye", self);

      if(self.wphealthblock) {
        if(utility::issharedfuncdefined(#"perk", #"removeperk")) {
          self[[utility::getsharedfunc(#"perk", #"removeperk")]]("specialty_block_health_regen");
        }

        self.wphealthblock = undefined;
      }

      disableloopingcoughaudio();
      self notify(#"stop_disorient");
    }
  }
}

function wp_startburnplayer(wpzone, attacker) {
  wpzone endon(#"death");
  self endon(#"stop_wp_burn");
  self endon(#"death");
  level endon(#"game_ended");

  if(level.teambased && self.team == wpzone.team && self != wpzone.owner) {
    skipplayer = 1;

    debugpayload = getdvarint(@ "hash_b72a0bb47130fb8e", 0);

    if(debugpayload) {
      skipplayer = 0;
    }

    if(skipplayer) {
      return;
    }
  }

  wpzone wp_addplayertostatusradiuslist("inner", self);
  self.wpburning = 1;

  if(utility::issharedfuncdefined(#"weapons", #"hash_ab76b187280ae421")) {
    self[[utility::getsharedfunc(#"weapons", #"hash_ab76b187280ae421")]](undefined, "wp_active");
  }

  if(utility::issharedfuncdefined(#"damage", #"enqueuecorpsetablefunc")) {
    [[utility::getsharedfunc(#"damage", #"enqueuecorpsetablefunc")]]("white_phosphorus_burning", &wp_playcorpsetableburningfx);
  }

  thread wp_stopstatuseffectondeath(wpzone);
  damage = 10;

  while(true) {
    if(self.health <= damage) {
      self notify(#"hash_fc3d611a26ecd601");
    }

    self dodamage(damage, self.origin, attacker, wpzone, "MOD_FIRE", wpzone.weapon_name);
    wait 0.5;
    damage++;

    if(damage >= 20) {
      damage = 20;
    }

    self.lastburntime = gettime();
  }
}

function wp_stopburnplayer(wpzone) {
  wpzone wp_removeplayerfromstatusradiuslist("inner", self);

  if(!wp_isinanywpzone("inner", self)) {
    wp_resetstatuseffect();
    self notify(#"stop_wp_burn");
  }
}

function wp_startblindplayer(wpzone) {
  if(level.teambased && self.team == wpzone.team || self == wpzone.owner) {
    skipplayer = 1;

    debugpayload = getdvarint(@ "hash_b72a0bb47130fb8e", 0);

    if(debugpayload) {
      skipplayer = 0;
    }

    if(skipplayer) {
      return;
    }
  }

  wpzone wp_addplayertostatusradiuslist("inner", self);
  self.wpblinding = 1;
  thread wp_stopstatuseffectondeath(wpzone);
  self visionsetnakedforplayer("wp_flare", 1);
}

function wp_stopblindplayer(wpzone) {
  wpzone wp_removeplayerfromstatusradiuslist("inner", self);

  if(!wp_isinanywpzone("inner", self)) {
    wp_resetstatuseffect();
  }
}

function wp_stopstatuseffectondeath(wpzone) {
  wpzone endon(#"death");
  self endon(#"disconnect");
  level endon(#"game_ended");
  self waittill(#"death");
  wp_resetstatuseffect(1);
}

function wp_resetstatuseffect(var_da3992464725f7c8) {
  if(self.wpburning) {
    if(utility::issharedfuncdefined(#"weapons", #"disableburnfx")) {
      self[[utility::getsharedfunc(#"weapons", #"disableburnfx")]](undefined, "wp_active");
    }

    if(player::isreallyalive()) {
      if(utility::issharedfuncdefined(#"damage", #"dequeuecorpsetablefunc")) {
        self[[utility::getsharedfunc(#"damage", #"dequeuecorpsetablefunc")]]("white_phosphorus_burning");
      }
    }

    self.wpburning = undefined;
  }

  if(self.wpblinding) {
    self.wpblinding = undefined;

    if(wp_isinanywpzone("smoke", self)) {
      self visionsetnakedforplayer(wp_getsmokevisionset(), 1);
    } else {
      self visionsetnakedforplayer("", 1);
    }
  }

  if(var_da3992464725f7c8) {
    level wp_removeplayerfromallstatusradiuslists("inner", self);
  }
}

function wp_removeplane(plane) {
  assert(isDefined(plane), "<dev string:xb2>");

  if(isDefined(plane.minimapid)) {
    if(utility::issharedfuncdefined(#"game", #"returnobjectiveid")) {
      [[utility::getsharedfunc(#"game", #"returnobjectiveid")]](plane.minimapid);
    }

    plane.minimapid = undefined;
  }

  plane delete();
}

function wp_getsmokevisionset() {
  dayvisionset = "wp_smoke";
  nightvisionset = "wp_smoke_night";
  smokevisionset = dayvisionset;

  if(utility::isnightmap()) {
    smokevisionset = nightvisionset;
  }

  return smokevisionset;
}

function wp_monitorsmokevisionset(wpzone) {
  wpzone endon(#"death");
  self endon(#"disconnect");
  self endon(#"stop_disorient");
  self endon(#"death");
  level endon(#"game_ended");
  prevvision = undefined;

  while(true) {
    if(self.wpdisorient) {
      currentvision = wp_getsmokevisionset();

      if(currentvision != prevvision) {
        prevvision = currentvision;
        self visionsetnakedforplayer(currentvision, 2);
      }
    }

    waitframe();
  }
}

function wp_gethealthdebuffamount() {
  healthdebuffamount = 50;

  if(wp_hasresistperk()) {
    healthdebuffamount *= 0.5;
  }

  targethealth = self.health;
  var_1a67fb62d9099608 = targethealth - healthdebuffamount;

  if(var_1a67fb62d9099608 < 10) {
    healthdebuffamount -= 10 - var_1a67fb62d9099608;
  }

  return healthdebuffamount;
}

function wp_playcorpsetableburningfx(corpsetable) {
  corpsetable setscriptablepartstate("wp_burning", "flareUp", 0);
}

function wp_hasresistperk() {
  return isDefined(self.perks["specialty_tac_resist"]);
}

function enableloopingcoughaudio(wpzone) {
  if(!isDefined(self.loopingcoughaudio)) {
    self.loopingcoughaudio = 0;
  }

  self.loopingcoughaudio++;

  if(self.loopingcoughaudio == 1) {
    thread startloopingcoughaudio(wpzone);
  }
}

function disableloopingcoughaudio() {
  if(!isDefined(self.loopingcoughaudio)) {
    return;
  }

  self.loopingcoughaudio--;
  assert(self.loopingcoughaudio >= 0, "<dev string:xfd>");

  if(self.loopingcoughaudio == 0) {
    thread stoploopingcoughaudio();
    self.loopingcoughaudio = undefined;
  }
}

function startloopingcoughaudio(wpzone) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_9d76019069d13f3c");
  level endon(#"game_ended");

  while(true) {
    waittime = randomfloatrange(5, 7);

    if(!loopingcoughaudioissupressed()) {
      soundalias = "generic_cough_3_enemy_1";

      if(isDefined(self.operatorcustomization)) {
        if(isDefined(wpzone)) {
          zoneteam = wpzone.team;
        } else {
          zoneteam = "allies";
        }

        if(self.team == zoneteam) {
          if(operator::isfemale()) {
            cough_amount = game["dialogue"]["allies_female_cough"].size;
            current_cough = randomint(cough_amount);
            soundalias = game["dialogue"]["allies_female_cough"][current_cough];
          } else {
            cough_amount = game["dialogue"]["allies_male_cough"].size;
            current_cough = randomint(cough_amount);
            soundalias = game["dialogue"]["allies_male_cough"][current_cough];
          }
        } else if(operator::isfemale()) {
          cough_amount = game["dialogue"]["axis_female_cough"].size;
          current_cough = randomint(cough_amount);
          soundalias = game["dialogue"]["axis_female_cough"][current_cough];
        } else {
          cough_amount = game["dialogue"]["axis_male_cough"].size;
          current_cough = randomint(cough_amount);
          soundalias = game["dialogue"]["axis_male_cough"][current_cough];
        }
      } else {
        cough_amount = game["dialogue"]["axis_male_cough"].size;
        current_cough = randomint(cough_amount);
        soundalias = game["dialogue"]["axis_male_cough"][current_cough];
      }

      if(!isai(self)) {
        self playlocalsound("gas_player_cough");
      }

      if(utility::ismp() && game_utility::getgametype() != "ob") {
        enemyteams = arrayremove(level.teamnamelist, self.team);
        self playsoundtoteam(soundalias, self.team, self, self);
        self playsoundtoteam(soundalias, enemyteams[0], self, self);

        if(isDefined(enemyteams[1])) {
          self playsoundtoteam(soundalias, enemyteams[1], self, self);
        }
      } else if(game_utility::getgametype() == "ob") {
        if(isPlayer(self)) {
          enemyteams = arrayremove(level.teamnamelist, self.team);
          self playsoundtoteam(soundalias, self.team, self, self);

          if(isDefined(enemyteams[0])) {
            self playsoundtoteam(soundalias, enemyteams[0], self, self);
          }
        } else {
          self playsoundonmovingent(soundalias);
        }
      }

      wait waittime;
      continue;
    }

    wait 1;
  }
}

function stoploopingcoughaudio() {
  self notify(#"hash_9d76019069d13f3c");
}

function enableloopingcoughaudiosupression() {
  if(!isDefined(self.loopingcoughaudiosupression)) {
    self.loopingcoughaudiosupression = 0;
  }

  self.loopingcoughaudiosupression++;
}

function disableloopingcoughaudiosupression() {
  if(!isDefined(self.loopingcoughaudiosupression)) {
    return;
  }

  self.loopingcoughaudiosupression--;
  assert(self.loopingcoughaudiosupression >= 0, "<dev string:x146>");
}

function loopingcoughaudioissupressed() {
  return self.loopingcoughaudiosupression > 0;
}

function clearloopingcoughaudio() {
  self notify(#"hash_9d76019069d13f3c");
  self.loopingcoughaudio = undefined;
  self.loopingcoughaudiosupression = undefined;
}

function wp_playimpactsound(var_ca692e4b190bae74) {
  var_ca692e4b190bae74 setscriptablepartstate("impact_center", "on", 0);
  waitframe();
  var_ca692e4b190bae74 setscriptablepartstate("impact_center", "off", 0);
}