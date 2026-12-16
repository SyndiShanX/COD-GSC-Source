/**************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_publicevent_areadenial.gsc
**************************************************************/

#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\mp\gametypes\br_circle;
#using scripts\mp\gametypes\br_killstreaks;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\gametypes\br_publicevents;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\parachute;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\player;

#namespace br_publicevent_areadenial;

function autoexec main() {
  br_publicevents::function_54d95495df246a2b(%"areadenial", &init);
}

function init(eventinfo) {
  eventinfo.activatefunc = &activatefunc;
  eventinfo.waitfunc = &waitfunc;
  eventinfo.postinitfunc = &postinitfunc;
  eventinfo.deactivatefunc = &function_c7a6338c6f315a82;
}

function postinitfunc() {
  game["dialog"]["pe_areadenial_name"] = "bads_wzan_adnm";
  game["dialog"]["pe_areadenial_event_begin"] = "bads_wzan_adbs";
  game["dialog"]["pe_areadenial_enter_detection_radius"] = "bads_wzan_ader";
  game["dialog"]["pe_areadenial_enter_drone_path"] = "bads_wzan_adep";
  game["dialog"]["pe_areadenial_new_sweep"] = "bads_wzan_adsw";
  level.var_11a4edb43fa8ba1c = spawnStruct();
  level.var_11a4edb43fa8ba1c.minstarttime = getdvarfloat(@ "scr_br_pe_areadenial_starttime_min", 60);
  level.var_11a4edb43fa8ba1c.maxstarttime = getdvarfloat(@ "scr_br_pe_areadenial_starttime_max", 565);
  level.var_11a4edb43fa8ba1c.var_444064bd00a3306 = getdvarfloat(@ "hash_a38f2ce7676edb19", 1800);
  level.var_11a4edb43fa8ba1c.var_3d3cc93f0e540c9 = getdvarfloat(@ "hash_eeeb1f6afe3519ee", 0.05);
  level.var_11a4edb43fa8ba1c.var_ef60b858a3301237 = getdvarfloat(@ "hash_c80aab9d623eec4f", 525);
  level.var_11a4edb43fa8ba1c.var_71708baadc72719c = getdvarfloat(@ "hash_d6eab54faa5aafc7", 38);
  level.var_11a4edb43fa8ba1c.var_a6d3e8d24058dc17 = getdvarfloat(@ "scr_br_pe_areadenial_area_recon_fleet_size", 3);
  level.var_11a4edb43fa8ba1c.var_5cc32dc41fccc789 = getdvarfloat(@ "hash_43fe04b82f4f4", 4650);
  level.var_11a4edb43fa8ba1c.var_4bd9e0c5cb4212f = getdvarint(@ "hash_2ea7541ddf02bd32", 2);
  level.var_11a4edb43fa8ba1c.var_8d3f48cbb7b82e5e = getdvarfloat(@ "hash_158f4b7e0b27abcf", 2);
  level.var_11a4edb43fa8ba1c.var_efba9875a885e2c1 = getdvarfloat(@ "hash_78ddb2523cba6d0b", 1000);
  level.var_11a4edb43fa8ba1c.var_be6be2bcecf45113 = getdvarfloat(@ "hash_592c14fd41fee008", 10);
  level.var_11a4edb43fa8ba1c.var_e5929ecb3fac8d55 = getdvarfloat(@ "hash_88d54cc694aa46ab", 20);
  level.var_11a4edb43fa8ba1c.var_ae740116bc7c25b2 = getdvarfloat(@ "hash_8fb32f1d22b03c69", level.var_11a4edb43fa8ba1c.var_e5929ecb3fac8d55);
  level.var_11a4edb43fa8ba1c.var_2e1ed8612ee39a2c = getscriptbundle(hashcat(%"hash_684724f6313c6a6", "jup_publicevent_areadenial_data"));
  level.var_11a4edb43fa8ba1c.var_2e1ed8612ee39a2c.var_38c62289e1dbfe02 = function_7088bb1c7ffa7904(level.var_11a4edb43fa8ba1c.var_2e1ed8612ee39a2c.var_38c62289e1dbfe02, level.var_11a4edb43fa8ba1c.var_a6d3e8d24058dc17);
  level.var_11a4edb43fa8ba1c.var_3ce3c58d1579fb4 = [];
  var_5c520b1b92efd6cb = getDvar(@ "hash_417dbdcaaac6190e", "");

  if(var_5c520b1b92efd6cb != "") {
    var_6c4abf3ca287443c = strtok(var_5c520b1b92efd6cb, " ");

    if(var_6c4abf3ca287443c.size > 0) {
      foreach(delayoverride in var_6c4abf3ca287443c) {
        level.var_11a4edb43fa8ba1c.var_3ce3c58d1579fb4[level.var_11a4edb43fa8ba1c.var_3ce3c58d1579fb4.size] = float(delayoverride);
      }
    }
  }

  cylinderheight = parachute::getc130height();
  level.var_11a4edb43fa8ba1c.var_a315b3194aee145b = getdvarint(@ "hash_1c6acd7a92de6c21", cylinderheight);
  level.var_11a4edb43fa8ba1c.var_882425affad0c872 = [];
  level.var_11a4edb43fa8ba1c.var_faf6d07a43ff6f7d = [];

  level thread debug_init();
}

function activatefunc() {
  br_publicevents::showsplashtoall("br_pe_areadenial_start", "splash_list_br_pe_areadenial");
  level thread br_public::brleaderdialog("pe_areadenial_name", 1, undefined, 0, 0, undefined, "dx_br_brad_");
  function_48bec679ab02498f();
  thread function_4830f4ec0fb188d3();
}

function function_4830f4ec0fb188d3() {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  level endon(#"hash_57e3556f0eb5a22d");
  thread function_d88a81c66534637d();
  thread function_1ab9b9719e42d9b4();
  radius = level.var_11a4edb43fa8ba1c.var_444064bd00a3306;
  height = level.var_11a4edb43fa8ba1c.var_a315b3194aee145b;
  var_19516aa35144c8f3 = [];
  var_6da238b0346d41ce = [];
  var_142b7745111ea0f8 = 0;
  var_ed85936c77c57975 = level.var_11a4edb43fa8ba1c.var_4bd9e0c5cb4212f;

  for(i = 0; i < var_ed85936c77c57975; i++) {
    var_3ef4acbfe84ee35a = function_3cf1f9577d55f8be();
    var_3b625351adb0f5db = function_d5390f3a7088e5e7(var_3ef4acbfe84ee35a);
    var_6da238b0346d41ce[i] = var_3b625351adb0f5db;
    var_19516aa35144c8f3[i] = var_3ef4acbfe84ee35a;
    var_142b7745111ea0f8 += var_3b625351adb0f5db;
  }

  var_ffe791c64738fa41 = var_ed85936c77c57975 * level.var_11a4edb43fa8ba1c.var_be6be2bcecf45113 + var_ed85936c77c57975 * level.var_11a4edb43fa8ba1c.var_71708baadc72719c + var_142b7745111ea0f8;
  thread starttimer(var_ffe791c64738fa41);
  sweepdirection = undefined;

  for(i = 0; i < level.var_11a4edb43fa8ba1c.var_4bd9e0c5cb4212f; i++) {
    function_1ee321deeb8f07cf(i);
    var_cdca98f4c012dcff = function_58f473c4a51e1b5b();
    var_cdca98f4c012dcff -= (0, 0, var_cdca98f4c012dcff[2]);
    sweepdirection = function_c3db83a12437cd0b(var_cdca98f4c012dcff, sweepdirection);
    var_cdca98f4c012dcff = function_19b2b22feb3a2a5d(var_cdca98f4c012dcff, sweepdirection);
    var_9decc2cd3f50b8fa = var_19516aa35144c8f3[i];
    maxdelay = var_6da238b0346d41ce[i];
    var_92d14ac9a1c12e65 = level.var_11a4edb43fa8ba1c.var_71708baadc72719c + maxdelay + level.var_11a4edb43fa8ba1c.var_be6be2bcecf45113;
    thread function_89cd17cc3ced203f(i, var_cdca98f4c012dcff, radius, sweepdirection, height, var_9decc2cd3f50b8fa);
    wait var_92d14ac9a1c12e65;
    function_9d130d48eddc7153();
  }

  level notify(#"hash_4e460b849cc4934e");
  level.var_11a4edb43fa8ba1c.var_faf6d07a43ff6f7d = [];
  function_3d466d97dc222b14();

  foreach(player in level.players) {
    player.var_7f205305b7b812c5 = undefined;
    player.var_3e6effbe2ce42c6e = undefined;
  }
}

function function_89cd17cc3ced203f(var_458585ff9b39a792, var_cdca98f4c012dcff, radius, sweepdirection, height, var_9decc2cd3f50b8fa) {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  level endon(#"hash_57e3556f0eb5a22d");

  if(!(isDefined(var_cdca98f4c012dcff) && isDefined(radius) && isDefined(sweepdirection) && isDefined(height))) {
    return;
  }

  if(!isDefined(var_9decc2cd3f50b8fa)) {
    var_9decc2cd3f50b8fa = [];
  }

  var_975f82a8a2bb25c6 = (sweepdirection[1], sweepdirection[0] * -1, 0);

  for(i = 0; i < level.var_11a4edb43fa8ba1c.var_a6d3e8d24058dc17; i++) {
    offsetmult = (i & 1) == 0 ? i / 2 : (i + 1) * -1 / 2;
    offsetmult *= level.var_11a4edb43fa8ba1c.var_5cc32dc41fccc789;
    offsetvector = var_975f82a8a2bb25c6 * offsetmult;
    thread function_80b5815b2843f9d5(var_458585ff9b39a792, var_cdca98f4c012dcff, radius, sweepdirection, height, var_9decc2cd3f50b8fa[i], offsetvector);
  }
}

function function_80b5815b2843f9d5(var_458585ff9b39a792, var_cdca98f4c012dcff, radius, direction, height, startdelay, originoffset) {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  level endon(#"hash_57e3556f0eb5a22d");

  if(!(isDefined(var_cdca98f4c012dcff) && isDefined(radius) && isDefined(direction))) {
    return;
  }

  var_a535a772cda5f7fc = spawnStruct();
  speed = level.var_11a4edb43fa8ba1c.var_ef60b858a3301237;
  sweepduration = level.var_11a4edb43fa8ba1c.var_71708baadc72719c;
  var_beaf2ab3cc354eab = (level.var_11a4edb43fa8ba1c.var_be6be2bcecf45113 + sweepduration * 0.5) * speed;
  var_9011829462296fa = function_3195285ff7fd9f80(var_cdca98f4c012dcff, direction, var_beaf2ab3cc354eab);
  pathcenter = var_cdca98f4c012dcff;

  if(isDefined(originoffset)) {
    var_9011829462296fa += originoffset;
    pathcenter += originoffset;
  }

  var_a2565a920744ac70 = level.var_11a4edb43fa8ba1c.var_a315b3194aee145b + level.var_11a4edb43fa8ba1c.var_efba9875a885e2c1;
  var_1eb7555d2eec66de = var_9011829462296fa + (0, 0, var_a2565a920744ac70);
  directionangles = vectortoangles(direction);
  var_a535a772cda5f7fc.origin = var_9011829462296fa;
  var_a535a772cda5f7fc.radius = radius;
  var_a535a772cda5f7fc.direction = direction;
  var_a535a772cda5f7fc.height = height;
  var_a535a772cda5f7fc.var_cdca98f4c012dcff = pathcenter;
  var_a535a772cda5f7fc.sweepduration = sweepduration;
  var_a535a772cda5f7fc.sweepspeed = speed;
  var_a535a772cda5f7fc.var_458585ff9b39a792 = var_458585ff9b39a792;
  var_a535a772cda5f7fc.warningradius = radius * 5.5;
  var_a535a772cda5f7fc.var_81a1fefe32902abb = var_9011829462296fa + level.var_11a4edb43fa8ba1c.var_be6be2bcecf45113 * speed * direction;
  var_a535a772cda5f7fc.var_a80f44dcda15d794 = var_9011829462296fa + (level.var_11a4edb43fa8ba1c.var_be6be2bcecf45113 + level.var_11a4edb43fa8ba1c.var_71708baadc72719c) * speed * direction;
  var_a535a772cda5f7fc.var_882425affad0c872 = [];

  if(!isDefined(level.var_11a4edb43fa8ba1c.var_faf6d07a43ff6f7d)) {
    level.var_11a4edb43fa8ba1c.var_faf6d07a43ff6f7d = [];
  }

  level.var_11a4edb43fa8ba1c.var_faf6d07a43ff6f7d[level.var_11a4edb43fa8ba1c.var_faf6d07a43ff6f7d.size] = var_a535a772cda5f7fc;

  if(startdelay > 0) {
    wait startdelay;
  }

  var_48fab7f500f96e3d = spawn("script_model", var_1eb7555d2eec66de);
  var_48fab7f500f96e3d setModel("veh9_mil_air_advanced_uav_mp");
  var_48fab7f500f96e3d.angles = directionangles;
  var_48fab7f500f96e3d setscriptablepartstate("lights", "on", 0);
  var_48fab7f500f96e3d setscriptablepartstate("SFX", "on", 0);
  var_a535a772cda5f7fc.scriptable = var_48fab7f500f96e3d;
  var_a535a772cda5f7fc.scriptable function_66df55ac471440ed("ui_map_texture_areadenial_uav");
  var_a535a772cda5f7fc.scriptable function_e883f4dd4c50d389(1, 1);
  var_a535a772cda5f7fc.var_8a1754ca520b2a99 = spawnStruct();
  var_a535a772cda5f7fc.var_8a1754ca520b2a99 game_utility::questcircle_create("AreaDenial_Path", var_a535a772cda5f7fc.origin, var_a535a772cda5f7fc.radius);
  sizemultiplier = 11;
  var_a535a772cda5f7fc.var_8a1754ca520b2a99.mapcircle addyaw(vectortoyaw(var_a535a772cda5f7fc.direction) * -1);
  var_a535a772cda5f7fc.var_8a1754ca520b2a99.mapcircle addpitch(sizemultiplier);
  var_a535a772cda5f7fc.var_90c1b08ecc1bafc9 = spawnStruct();
  var_a535a772cda5f7fc.var_90c1b08ecc1bafc9 game_utility::questcircle_create("AreaDenial", var_a535a772cda5f7fc.origin, var_a535a772cda5f7fc.radius);
  var_873b8b0b14db018b = direction * speed * sweepduration * 0.5;
  var_a7b1a8806a1a743f = var_a535a772cda5f7fc.var_cdca98f4c012dcff - var_873b8b0b14db018b;
  var_a535a772cda5f7fc.var_37930efe3a5a1c1b = spawnStruct();
  var_a535a772cda5f7fc.var_37930efe3a5a1c1b game_utility::questcircle_create("AreaDenial_Path_Start", var_a7b1a8806a1a743f, var_a535a772cda5f7fc.radius);
  sizemultiplier = 8;
  var_a535a772cda5f7fc.var_37930efe3a5a1c1b.mapcircle addyaw(vectortoyaw(var_a535a772cda5f7fc.direction) * -1);
  var_a535a772cda5f7fc.var_37930efe3a5a1c1b.mapcircle addpitch(sizemultiplier);
  var_a535a772cda5f7fc.var_37930efe3a5a1c1b game_utility::questcircle_showtoall();
  pathendpos = var_a535a772cda5f7fc.var_cdca98f4c012dcff + var_873b8b0b14db018b;
  var_a535a772cda5f7fc.var_b2e4957dd25f367e = spawnStruct();
  var_a535a772cda5f7fc.var_b2e4957dd25f367e game_utility::questcircle_create("AreaDenial_Path_End", pathendpos, var_a535a772cda5f7fc.radius);
  sizemultiplier = 8;
  var_a535a772cda5f7fc.var_b2e4957dd25f367e.mapcircle addyaw(vectortoyaw(var_a535a772cda5f7fc.direction) * -1);
  var_a535a772cda5f7fc.var_b2e4957dd25f367e.mapcircle addpitch(sizemultiplier);
  var_a535a772cda5f7fc thread function_a639bbbf2bc4a660();
  return var_a535a772cda5f7fc;
}

function function_1855706091bc18b(var_a535a772cda5f7fc) {
  if(!isDefined(var_a535a772cda5f7fc) || !isPlayer(self)) {
    return 0;
  }

  if(!(isDefined(var_a535a772cda5f7fc.origin) && isDefined(var_a535a772cda5f7fc.direction) && isDefined(var_a535a772cda5f7fc.radius))) {
    return 0;
  }

  playerorigin = self.origin;
  var_9011829462296fa = var_a535a772cda5f7fc.origin;
  var_e3f9374b8144a71c = playerorigin - var_9011829462296fa;
  var_e3f9374b8144a71c -= (0, 0, var_e3f9374b8144a71c[2]);
  var_4c7096939c346967 = vectordot2(var_a535a772cda5f7fc.direction, var_e3f9374b8144a71c, 0);
  var_f5916ef8aae322e6 = var_a535a772cda5f7fc.direction * var_4c7096939c346967;
  var_200e6945e89714e1 = var_f5916ef8aae322e6 - var_e3f9374b8144a71c;
  var_230f68b3e7d826d1 = var_200e6945e89714e1[0] * var_200e6945e89714e1[0] + var_200e6945e89714e1[1] * var_200e6945e89714e1[1];
  var_d4fbc26b2131cc9 = var_a535a772cda5f7fc.radius;
  heightlimit = var_d4fbc26b2131cc9 * 5.5;
  var_5a40559d8f6250a5 = var_230f68b3e7d826d1 <= var_d4fbc26b2131cc9 * var_d4fbc26b2131cc9;
  var_f4f2399663e213dc = var_4c7096939c346967 <= heightlimit;
  var_8dd663f8af1eea46 = var_5a40559d8f6250a5 && var_f4f2399663e213dc && var_4c7096939c346967 > 0;
  return var_8dd663f8af1eea46;
}

function function_d1e90a208aa31aba(var_a535a772cda5f7fc) {
  if(!isDefined(var_a535a772cda5f7fc) || !isPlayer(self)) {
    return 0;
  }

  if(!(isDefined(var_a535a772cda5f7fc.var_81a1fefe32902abb) && isDefined(var_a535a772cda5f7fc.var_a80f44dcda15d794) && isDefined(var_a535a772cda5f7fc.direction) && isDefined(var_a535a772cda5f7fc.radius))) {
    return 0;
  }

  playerorigin = self.origin;
  var_b8e40dd0db3d9e91 = var_a535a772cda5f7fc.var_81a1fefe32902abb;
  var_4bb51a1cd4ef3eb0 = var_a535a772cda5f7fc.var_a80f44dcda15d794;
  var_b42400279185e89a = var_a535a772cda5f7fc.radius * var_a535a772cda5f7fc.radius;
  var_c18fe1589027640f = distance2dsquared(playerorigin, var_b8e40dd0db3d9e91);
  var_dbe959ae8709d2d0 = distance2dsquared(playerorigin, var_4bb51a1cd4ef3eb0);
  var_d01c41e507e954f7 = var_c18fe1589027640f <= var_b42400279185e89a;
  var_272440f68f3dc8f2 = var_dbe959ae8709d2d0 <= var_b42400279185e89a;

  if(var_d01c41e507e954f7 || var_272440f68f3dc8f2) {
    return 1;
  }

  var_456552aaa662c5c7 = playerorigin - var_b8e40dd0db3d9e91;
  var_456552aaa662c5c7 -= (0, 0, var_456552aaa662c5c7[2]);
  var_4c7096939c346967 = vectordot2(var_a535a772cda5f7fc.direction, var_456552aaa662c5c7, 0);
  var_f5916ef8aae322e6 = var_a535a772cda5f7fc.direction * var_4c7096939c346967;
  var_200e6945e89714e1 = var_f5916ef8aae322e6 - var_456552aaa662c5c7;
  var_230f68b3e7d826d1 = var_200e6945e89714e1[0] * var_200e6945e89714e1[0] + var_200e6945e89714e1[1] * var_200e6945e89714e1[1];
  var_5a40559d8f6250a5 = var_230f68b3e7d826d1 <= var_b42400279185e89a;
  var_1c77b2c9baff8019 = var_4c7096939c346967 >= 0;
  var_cab1220e0b5301c0 = playerorigin + var_200e6945e89714e1;
  var_9f2bc0a9a755b62f = var_cab1220e0b5301c0 - var_4bb51a1cd4ef3eb0;
  var_9f2bc0a9a755b62f -= (0, 0, var_9f2bc0a9a755b62f[2]);
  var_d1a1b2f57ee36931 = vectordot2(var_a535a772cda5f7fc.direction, var_9f2bc0a9a755b62f, 0);
  var_31e52111a4de9177 = var_d1a1b2f57ee36931 <= 0;
  var_c5e95ed23f986ce5 = var_5a40559d8f6250a5 && var_1c77b2c9baff8019 && var_31e52111a4de9177;
  return var_c5e95ed23f986ce5;
}

function function_2d6ba5df1d02a654(var_a535a772cda5f7fc) {
  if(!isPlayer(self)) {
    return false;
  }

  if(!isalive(self)) {
    return false;
  }

  if(br_public::isplayeringulag()) {
    return false;
  }

  if(self.var_3e6effbe2ce42c6e >= var_a535a772cda5f7fc.var_458585ff9b39a792) {
    return false;
  }

  if(!function_1855706091bc18b(var_a535a772cda5f7fc)) {
    return false;
  }

  if(!function_d1e90a208aa31aba(var_a535a772cda5f7fc)) {
    return false;
  }

  return true;
}

function function_d88a81c66534637d() {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  level endon(#"hash_57e3556f0eb5a22d");
  level endon(#"hash_4e460b849cc4934e");

  while(true) {
    foreach(drone in level.var_11a4edb43fa8ba1c.var_faf6d07a43ff6f7d) {
      if(drone.var_18489e7fbff820f7) {
        continue;
      }

      nearbyplayers = utility::playersincylinder(drone.origin, drone.warningradius, undefined, drone.height);

      foreach(player in nearbyplayers) {
        if(!player function_2d6ba5df1d02a654(drone)) {
          continue;
        }

        br_killstreaks::dangernotifyplayer(player, "areadenial", 3);
        level thread br_public::brleaderdialogplayer("pe_areadenial_enter_drone_path", player, 1, 0, 0, undefined, "dx_br_brad_");
        player.var_3e6effbe2ce42c6e = drone.var_458585ff9b39a792;
      }
    }

    waitframe();
  }
}

function function_1ab9b9719e42d9b4() {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  level endon(#"hash_57e3556f0eb5a22d");
  level endon(#"hash_4e460b849cc4934e");
  var_64fa6d78ecba4404 = [];

  foreach(player in level.players) {
    if(!player br_public::isplayerinorgoingtogulag() && player::isreallyalive(player)) {
      level.var_11a4edb43fa8ba1c.var_c1890f722804aca6 = arraycombineunique(level.var_11a4edb43fa8ba1c.var_c1890f722804aca6, [player]);
      continue;
    }

    var_64fa6d78ecba4404[var_64fa6d78ecba4404.size] = player;
  }

  while(var_64fa6d78ecba4404.size > 0) {
    var_726d33884138285d = [];

    foreach(player in var_64fa6d78ecba4404) {
      if(!player br_public::isplayerinorgoingtogulag() && player::isreallyalive(player)) {
        level.var_11a4edb43fa8ba1c.var_c1890f722804aca6 = arraycombineunique(level.var_11a4edb43fa8ba1c.var_c1890f722804aca6, [player]);
        var_726d33884138285d[var_726d33884138285d.size] = player;
      }
    }

    var_64fa6d78ecba4404 = arrayremove(var_64fa6d78ecba4404, var_726d33884138285d);
    waitframe();
  }
}

function function_e3965afe5cbf22a6() {
  self endon(#"hash_1939ab86ee3731f6");
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  level endon(#"hash_57e3556f0eb5a22d");

  while(true) {
    nearbyplayers = utility::playersincylinder(self.origin, self.radius, undefined, self.height);

    foreach(nearbyplayer in nearbyplayers) {
      if(arraycontains(self.var_882425affad0c872, nearbyplayer)) {
        continue;
      }

      thread function_70748d42bab7b4cd(nearbyplayer);
    }

    foreach(var_e61f2b5dfb7197b5 in self.var_882425affad0c872) {
      if(arraycontains(nearbyplayers, var_e61f2b5dfb7197b5)) {
        continue;
      }

      thread function_e58a30b918de3580(var_e61f2b5dfb7197b5);
    }

    if(getdvarint(@ "hash_e3e9f13280e0fa2f", 0)) {
      var_f67a110de9ebec9 = self.origin - (0, 0, self.height);
      utility::draw_capsule(var_f67a110de9ebec9, self.radius, 2 * self.height);
    }

    wait level.var_11a4edb43fa8ba1c.var_3d3cc93f0e540c9;
  }
}

function function_a491297c3a8dd5d6(var_a2f0f18e55ba4d25, targetalpha, durationseconds) {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  level endon(#"hash_57e3556f0eb5a22d");
  assert(var_a2f0f18e55ba4d25 >= 0 && var_a2f0f18e55ba4d25 <= 1, "<dev string:x24>");
  assert(targetalpha >= 0 && targetalpha <= 1, "<dev string:x4b>");
  objectiveid = self.scriptable.iconinfo.all;

  if(durationseconds == 0) {
    function_6d950100aec1d712(objectiveid, targetalpha);
    return;
  }

  step = (targetalpha - var_a2f0f18e55ba4d25) / durationseconds * level.framedurationseconds;
  var_4db5c07ea38a39 = var_a2f0f18e55ba4d25;

  while(var_4db5c07ea38a39 != targetalpha) {
    var_4db5c07ea38a39 = clamp(var_4db5c07ea38a39 + step, 0, 1);
    function_6d950100aec1d712(objectiveid, var_4db5c07ea38a39);
    waitframe();
  }
}

function function_7333a7c66353da70(durationseconds) {
  step = level.var_11a4edb43fa8ba1c.var_ef60b858a3301237 * level.framedurationseconds;
  time = 0;

  while(time < durationseconds) {
    stepvector = self.direction * step;
    self.origin += stepvector;
    self.scriptable.origin += stepvector;
    time += level.framedurationseconds;
    waitframe();
  }
}

function function_4efe439dc28c747a(durationseconds) {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  level endon(#"hash_57e3556f0eb5a22d");
  self endon(#"hash_1939ab86ee3731f6");
  var_d4fbc26b2131cc9 = self.radius;
  heightlimit = var_d4fbc26b2131cc9 * 5.5;
  var_e807fe2204c150d6 = heightlimit * 0.55 / self.sweepspeed;
  time = 0;
  var_9825210619961e2a = self.var_8a1754ca520b2a99;
  var_3ccd3ac5709f03b2 = 0;

  while(time < durationseconds) {
    if(!var_3ccd3ac5709f03b2 && durationseconds - time < var_e807fe2204c150d6) {
      var_9825210619961e2a game_utility::questcircle_delete();
      var_9825210619961e2a = self.var_90c1b08ecc1bafc9;
      var_9825210619961e2a game_utility::questcircle_move(self.origin);
      var_9825210619961e2a game_utility::questcircle_showtoall();
      var_3ccd3ac5709f03b2 = 1;
    } else {
      var_9825210619961e2a game_utility::questcircle_move(self.origin);
    }

    time += level.framedurationseconds;
    waitframe();
  }
}

function function_9e99f8b276454169() {
  function_7333a7c66353da70(level.var_11a4edb43fa8ba1c.var_be6be2bcecf45113);
}

function function_8c6971bce7ce5e95() {
  thread function_4efe439dc28c747a(self.sweepduration);
  function_7333a7c66353da70(self.sweepduration);
}

function function_175d0d59d1d55214() {
  objective_settint(self.scriptable.iconinfo.all, 255, 255, 255);
  thread function_a491297c3a8dd5d6(1, 0, level.var_11a4edb43fa8ba1c.var_ae740116bc7c25b2);
  function_7333a7c66353da70(level.var_11a4edb43fa8ba1c.var_e5929ecb3fac8d55);
  self.scriptable function_3070bbc34298d890();
}

function function_a639bbbf2bc4a660() {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  level endon(#"hash_57e3556f0eb5a22d");

  if(!(isDefined(self.sweepduration) && isDefined(self.radius) && isDefined(self.origin) && isDefined(self.scriptable) && isDefined(self.direction))) {
    return;
  }

  if(!(isDefined(self.var_8a1754ca520b2a99) && isDefined(self.var_37930efe3a5a1c1b) && isDefined(self.var_b2e4957dd25f367e) && isDefined(self.var_90c1b08ecc1bafc9))) {
    return;
  }

  function_9e99f8b276454169();
  self.var_37930efe3a5a1c1b game_utility::questcircle_delete();
  self.var_8a1754ca520b2a99 game_utility::questcircle_showtoall();
  self.var_b2e4957dd25f367e game_utility::questcircle_showtoall();
  thread function_e3965afe5cbf22a6();
  objidpoolmanager::function_373aaf492aabde6f(self.scriptable.scriptedobjid, 141, 42, 42);
  function_8c6971bce7ce5e95();
  self notify(#"hash_1939ab86ee3731f6");
  self.var_18489e7fbff820f7 = 1;
  self.var_90c1b08ecc1bafc9 game_utility::questcircle_delete();
  self.var_b2e4957dd25f367e game_utility::questcircle_delete();

  foreach(player in self.var_882425affad0c872) {
    thread function_e58a30b918de3580(player);
  }

  level.var_11a4edb43fa8ba1c.var_faf6d07a43ff6f7d = arrayremove(level.var_11a4edb43fa8ba1c.var_faf6d07a43ff6f7d, self);
  function_175d0d59d1d55214();
  self.scriptable delete();
}

function function_70748d42bab7b4cd(player) {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  level endon(#"hash_57e3556f0eb5a22d");

  if(!isPlayer(player)) {
    return;
  }

  player notify(#"hash_72600f1c98cfd44d");

  if(!isDefined(self.var_882425affad0c872)) {
    self.var_882425affad0c872 = [];
  }

  self.var_882425affad0c872 = arraycombineunique(self.var_882425affad0c872, [player]);
  level.var_11a4edb43fa8ba1c.var_dcacbc9defe69d8 = arraycombineunique(level.var_11a4edb43fa8ba1c.var_dcacbc9defe69d8, [player]);
  level.var_11a4edb43fa8ba1c.var_882425affad0c872 = arraycombineunique(level.var_11a4edb43fa8ba1c.var_882425affad0c872, [player]);
  player function_a795389146361a90(1);
  player function_c96735b095fc54b4(4);
  player.var_aaa4bf8b1e3f1cce = 1;
  player function_b64e34e878f56c6e(1);
  level thread br_public::brleaderdialogplayer("pe_areadenial_enter_detection_radius", player, 1, 0, 0, undefined, "dx_br_brad_");
}

function function_e58a30b918de3580(player) {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  level endon(#"hash_57e3556f0eb5a22d");

  if(!isPlayer(player)) {
    return;
  }

  player endon(#"hash_72600f1c98cfd44d");
  player endon(#"disconnect");

  if(!isDefined(self.var_882425affad0c872) || self.var_882425affad0c872.size <= 0) {
    return;
  }

  self.var_882425affad0c872 = arrayremove(self.var_882425affad0c872, player);
  player.var_aaa4bf8b1e3f1cce = undefined;
  player.var_e3a0eb63a8b650c4 = gettime();
  level.var_11a4edb43fa8ba1c.var_882425affad0c872 = arrayremove(level.var_11a4edb43fa8ba1c.var_882425affad0c872, player);
  player utility::waittill_any_timeout(level.var_11a4edb43fa8ba1c.var_8d3f48cbb7b82e5e, "death");
  player function_a795389146361a90(0);
  player function_2c796b5cbe343df3(4);
  player function_b64e34e878f56c6e(0);
}

function function_c3db83a12437cd0b(var_cdca98f4c012dcff, var_7950b0200c93c692) {
  if(!isDefined(var_cdca98f4c012dcff)) {
    return;
  }

  sweepdirection = undefined;

  if(isvector(var_7950b0200c93c692)) {
    sweepdirection = rotatevector(var_7950b0200c93c692, (0, 90, 0));
  } else {
    var_e5e0a799863ba1e = function_196c9a8f11e5f3d6(var_cdca98f4c012dcff, level.var_11a4edb43fa8ba1c.var_5cc32dc41fccc789);

    if(isDefined(var_e5e0a799863ba1e)) {
      var_d20473ac00e8d6f3 = var_cdca98f4c012dcff - var_e5e0a799863ba1e;
      var_44914230f9c8ca9b = length(var_d20473ac00e8d6f3);
      rotationangle = acos(level.var_11a4edb43fa8ba1c.var_5cc32dc41fccc789 / var_44914230f9c8ca9b);
      rotationangle = 90 - rotationangle;
      sweepdirection = rotatevectorinverted(var_d20473ac00e8d6f3, (0, rotationangle, 0));
      sweepdirection = vectornormalize2(sweepdirection);
    } else {
      circlecenter = br_circle::getdangercircleorigin();
      sweepdirection = var_cdca98f4c012dcff - circlecenter;
      sweepdirection = vectornormalize2(sweepdirection);
    }
  }

  return sweepdirection;
}

function function_19b2b22feb3a2a5d(var_cdca98f4c012dcff, sweepdirection) {
  if(!(isDefined(var_cdca98f4c012dcff) && isDefined(sweepdirection))) {
    return var_cdca98f4c012dcff;
  }

  dangercircleorigin = br_circle::getdangercircleorigin();
  dangercircleradius = br_circle::getdangercircleradius();
  var_5436c5cc66e633c5 = level.var_11a4edb43fa8ba1c.var_ef60b858a3301237 * level.var_11a4edb43fa8ba1c.var_71708baadc72719c * 0.5;
  var_c2323cc7ff35279c = var_5436c5cc66e633c5 * sweepdirection;
  var_1c6893b46a20b535 = var_cdca98f4c012dcff - var_c2323cc7ff35279c;
  var_c09f50f703246be = var_cdca98f4c012dcff + var_c2323cc7ff35279c;
  var_416842ce071e6bd4 = dangercircleradius * dangercircleradius;
  var_efdc8846ba5a317 = distance2dsquared(dangercircleorigin, var_1c6893b46a20b535) > var_416842ce071e6bd4;
  var_e600cf83b6a6592e = distance2dsquared(dangercircleorigin, var_c09f50f703246be) > var_416842ce071e6bd4;

  if(!var_efdc8846ba5a317 && !var_e600cf83b6a6592e) {
    return var_cdca98f4c012dcff;
  }

  var_8144050080e38bf5 = dangercircleorigin - var_cdca98f4c012dcff;
  var_4c7096939c346967 = vectordot2(sweepdirection, var_8144050080e38bf5, 0);
  var_f5916ef8aae322e6 = sweepdirection * var_4c7096939c346967;

  if(var_4c7096939c346967 * var_4c7096939c346967 <= var_5436c5cc66e633c5 * var_5436c5cc66e633c5) {
    var_c545603161f3e28d = var_cdca98f4c012dcff + var_f5916ef8aae322e6;
  } else {
    multiplier = var_4c7096939c346967 < 0 ? -1 : 1;
    var_c545603161f3e28d = var_cdca98f4c012dcff + sweepdirection * multiplier * var_5436c5cc66e633c5;
  }

  return var_c545603161f3e28d;
}

function function_196c9a8f11e5f3d6(var_cdca98f4c012dcff, mindistance) {
  closestpos = undefined;

  if(!(isDefined(var_cdca98f4c012dcff) && isDefined(mindistance)) || !isvector(var_cdca98f4c012dcff)) {
    return closestpos;
  }

  bestdistsqr = 2147483647;
  var_68e48d95a0187354 = mindistance * mindistance;

  foreach(player in level.players) {
    distsqr = distance2dsquared(player.origin, var_cdca98f4c012dcff);

    if(distsqr > var_68e48d95a0187354 && distsqr < bestdistsqr) {
      closestpos = player.origin;
      bestdistsqr = distsqr;
    }
  }

  return closestpos;
}

function function_3cf1f9577d55f8be() {
  if(isDefined(level.var_11a4edb43fa8ba1c.var_3ce3c58d1579fb4) && level.var_11a4edb43fa8ba1c.var_3ce3c58d1579fb4.size > 0) {
    return level.var_11a4edb43fa8ba1c.var_3ce3c58d1579fb4;
  }

  delays = [];

  if(!(isDefined(level.var_11a4edb43fa8ba1c.var_2e1ed8612ee39a2c) && isDefined(level.var_11a4edb43fa8ba1c.var_2e1ed8612ee39a2c.var_38c62289e1dbfe02)) || !isarray(level.var_11a4edb43fa8ba1c.var_2e1ed8612ee39a2c.var_38c62289e1dbfe02) || level.var_11a4edb43fa8ba1c.var_2e1ed8612ee39a2c.var_38c62289e1dbfe02.size <= 0) {
    return delays;
  }

  var_f94645ab85868b06 = utility::random_weighted_struct(level.var_11a4edb43fa8ba1c.var_2e1ed8612ee39a2c.var_38c62289e1dbfe02);

  if(!isarray(var_f94645ab85868b06.dronedelays)) {
    return delays;
  }

  foreach(var_5139f8d57f23d57 in var_f94645ab85868b06.dronedelays) {
    delays[delays.size] = var_5139f8d57f23d57.delay;
  }

  return delays;
}

function function_7088bb1c7ffa7904(var_6509c97b1b10dd27, var_2a73878677edbe0f) {
  var_d891ecdd2ddda385 = [];

  if(!isarray(var_6509c97b1b10dd27) || var_6509c97b1b10dd27.size <= 0) {
    return var_d891ecdd2ddda385;
  }

  if(!isDefined(var_2a73878677edbe0f)) {
    return var_d891ecdd2ddda385;
  }

  foreach(var_d94f6bedfccf1fa1 in var_6509c97b1b10dd27) {
    if(!isarray(var_d94f6bedfccf1fa1.dronedelays)) {
      continue;
    }

    if(var_d94f6bedfccf1fa1.dronedelays.size == var_2a73878677edbe0f) {
      var_d891ecdd2ddda385[var_d891ecdd2ddda385.size] = var_d94f6bedfccf1fa1;
    }
  }

  return var_d891ecdd2ddda385;
}

function function_d5390f3a7088e5e7(var_9decc2cd3f50b8fa) {
  if(!isarray(var_9decc2cd3f50b8fa) || var_9decc2cd3f50b8fa.size == 0) {
    return 0;
  }

  maxdelay = var_9decc2cd3f50b8fa[0];

  foreach(var_5139f8d57f23d57 in var_9decc2cd3f50b8fa) {
    if(var_5139f8d57f23d57 >= maxdelay) {
      maxdelay = var_5139f8d57f23d57;
    }
  }

  return maxdelay;
}

function function_f4cded4a570ec778() {
  var_37cbd4a3f906df82 = (0, 0, 0);
  numplayers = 0;

  foreach(player in level.players) {
    if(!player br_public::isplayerinorgoingtogulag() && player::isreallyalive(player)) {
      var_37cbd4a3f906df82 += player.origin;
      numplayers++;
    }
  }

  var_37cbd4a3f906df82 /= numplayers;
  return var_37cbd4a3f906df82;
}

function function_58f473c4a51e1b5b() {
  return function_f4cded4a570ec778();
}

function function_3195285ff7fd9f80(var_cdca98f4c012dcff, sweepdirection, var_e806e995a40ba0f5) {
  if(!(isDefined(var_cdca98f4c012dcff) && isDefined(sweepdirection) && isDefined(var_e806e995a40ba0f5))) {
    return;
  }

  offsetvector = sweepdirection * var_e806e995a40ba0f5;
  var_d4d7a5eaaad3780c = var_cdca98f4c012dcff - offsetvector;
  return var_d4d7a5eaaad3780c;
}

function waitfunc() {
  eventstarttime = calculateeventstarttime();
  wait eventstarttime;
}

function function_c7a6338c6f315a82() {
  function_64c578ab4536db2e();
}

function function_64c578ab4536db2e() {
  level notify(#"hash_57e3556f0eb5a22d");
  setomnvar("ui_minimap_pulse", 0);
  setomnvar("ui_publicevent_timer_type", 0);

  foreach(drone in level.var_11a4edb43fa8ba1c.var_faf6d07a43ff6f7d) {
    if(isarray(drone.var_882425affad0c872) && drone.var_882425affad0c872.size > 0) {
      foreach(player in drone.var_882425affad0c872) {
        drone thread function_e58a30b918de3580(player);
      }
    }

    drone.var_37930efe3a5a1c1b game_utility::questcircle_delete();
    drone.var_b2e4957dd25f367e game_utility::questcircle_delete();
    drone.var_8a1754ca520b2a99 game_utility::questcircle_delete();
    drone.var_90c1b08ecc1bafc9 game_utility::questcircle_delete();
    drone.scriptable function_3070bbc34298d890();
    drone.scriptable delete();
  }

  level.var_11a4edb43fa8ba1c.var_faf6d07a43ff6f7d = [];
}

function starttimer(var_6178022a28917e8) {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  level endon(#"hash_57e3556f0eb5a22d");
  eventduration = var_6178022a28917e8;
  eventendtime = gettime() + eventduration * 1000;
  setomnvar("ui_publicevent_timer_type", 16);
  setomnvar("ui_publicevent_timer", eventendtime);
  setomnvar("ui_minimap_pulse", 1);
  wait var_6178022a28917e8;
  setomnvar("ui_minimap_pulse", 0);
  setomnvar("ui_publicevent_timer_type", 0);
}

function calculateeventstarttime() {
  if(level.var_11a4edb43fa8ba1c.maxstarttime > level.var_11a4edb43fa8ba1c.minstarttime) {
    return randomfloatrange(level.var_11a4edb43fa8ba1c.minstarttime, level.var_11a4edb43fa8ba1c.maxstarttime);
  }

  return level.var_11a4edb43fa8ba1c.minstarttime;
}

function function_1ee321deeb8f07cf(var_7c3e309d8ea68851) {
  if(!isDefined(var_7c3e309d8ea68851) || var_7c3e309d8ea68851 < 0) {
    return;
  }

  if(var_7c3e309d8ea68851 == 0) {
    level thread br_public::brleaderdialog("pe_areadenial_event_begin", 1, undefined, 0, 0, undefined, "dx_br_brad_");
    return;
  }

  level thread br_public::brleaderdialog("pe_areadenial_new_sweep", 1, undefined, 0, 0, undefined, "dx_br_brad_");
}

function function_b64e34e878f56c6e(value) {
  self setclientomnvar("ui_br_area_denial", value);
}

function function_48bec679ab02498f() {
  level.var_11a4edb43fa8ba1c.dlogdata = [];
  level.var_11a4edb43fa8ba1c.dlogdata["circle_index"] = isDefined(level.br_circle) ? level.br_circle.circleindex + 1 : -1;
  level.var_11a4edb43fa8ba1c.dlogdata["affected_player_count_per_sweep"] = [];
  level.var_11a4edb43fa8ba1c.var_c1890f722804aca6 = [];
  level.var_11a4edb43fa8ba1c.dlogdata["detected_player_count_per_sweep"] = [];
  level.var_11a4edb43fa8ba1c.var_dcacbc9defe69d8 = [];
  level.var_11a4edb43fa8ba1c.dlogdata["killed_detected_player_count_per_sweep"] = [];
  level.var_11a4edb43fa8ba1c.var_df94043029ca63f3 = [];
  callback::add("br_player_killed", &function_19cf511c86313288, undefined);
}

function function_9d130d48eddc7153() {
  level.var_11a4edb43fa8ba1c.dlogdata["affected_player_count_per_sweep"][level.var_11a4edb43fa8ba1c.dlogdata["affected_player_count_per_sweep"].size] = level.var_11a4edb43fa8ba1c.var_c1890f722804aca6.size;
  level.var_11a4edb43fa8ba1c.var_c1890f722804aca6 = [];
  level.var_11a4edb43fa8ba1c.dlogdata["detected_player_count_per_sweep"][level.var_11a4edb43fa8ba1c.dlogdata["detected_player_count_per_sweep"].size] = level.var_11a4edb43fa8ba1c.var_dcacbc9defe69d8.size;
  level.var_11a4edb43fa8ba1c.var_dcacbc9defe69d8 = [];
  level.var_11a4edb43fa8ba1c.dlogdata["killed_detected_player_count_per_sweep"][level.var_11a4edb43fa8ba1c.dlogdata["killed_detected_player_count_per_sweep"].size] = level.var_11a4edb43fa8ba1c.var_df94043029ca63f3.size;
  level.var_11a4edb43fa8ba1c.var_df94043029ca63f3 = [];
}

function function_3d466d97dc222b14() {
  dlog_recordevent("dlog_event_areadenial_match_event", ["circle_index", level.var_11a4edb43fa8ba1c.dlogdata["circle_index"], "affected_player_count_per_sweep", level.var_11a4edb43fa8ba1c.dlogdata["affected_player_count_per_sweep"].size, "detected_player_count_per_sweep", level.var_11a4edb43fa8ba1c.dlogdata["detected_player_count_per_sweep"].size, "killed_detected_player_count_per_sweep", level.var_11a4edb43fa8ba1c.dlogdata["killed_detected_player_count_per_sweep"]]);
  callback::remove("br_player_killed", &function_19cf511c86313288);
}

function function_19cf511c86313288(player) {
  if(!arraycontains(level.var_11a4edb43fa8ba1c.var_dcacbc9defe69d8, player)) {
    level.var_11a4edb43fa8ba1c.var_c1890f722804aca6 = arraycombineunique(level.var_11a4edb43fa8ba1c.var_c1890f722804aca6, [player]);
  }
}

function function_66df55ac471440ed(allicon) {
  gameent = self;
  gameent.iconinfo = spawnStruct();
  gameent.iconinfo.owner = gameent;
  gameent.iconinfo.allicon = allicon;
}

function function_b12a093dd5c138c() {
  gameent = self;

  if(!isDefined(gameent.iconinfo)) {
    return;
  }

  gameent function_3070bbc34298d890();
  gameent.iconinfo = undefined;
}

function function_e883f4dd4c50d389(playintro, showdistance) {
  gameent = self;

  if(!isDefined(gameent.iconinfo)) {
    return;
  }

  iconorigin = gameent function_6ad72cf932037eb6();

  if(!isDefined(iconorigin)) {
    return;
  }

  if(isDefined(gameent.iconinfo.allicon)) {
    gameent.iconinfo.all = function_d6d1935545e1ca34(gameent.iconinfo.allicon, iconorigin, playintro, showdistance);
    objidpoolmanager::update_objective_onentitywithrotation(gameent.iconinfo.all, gameent);
  }
}

function function_3070bbc34298d890(var_7dc69ac945958166) {
  gameent = self;
  gameent notify(#"hash_58a69b3536773ec5");

  if(!isDefined(gameent.iconinfo)) {
    return;
  }

  if(isDefined(gameent.iconinfo.all)) {
    objidpoolmanager::returnobjectiveid(gameent.iconinfo.all);
    gameent.iconinfo.all = undefined;
  }
}

function function_d6d1935545e1ca34(uiicon, iconorigin, playintro, showdistance) {
  gameent = self;
  objid = objidpoolmanager::requestobjectiveid(1);

  if(objid != -1) {
    objidpoolmanager::objective_add_objective(objid, "active", iconorigin, uiicon);
    objidpoolmanager::update_objective_setbackground(objid, 1);
    objidpoolmanager::objective_set_play_intro(objid, playintro);
    objidpoolmanager::function_9d4895ed38151e46(objid, 1);
    function_771fb62e0d43ad8(objid, &"mp/br_area_denial_label");
    objective_setlabel(objid, &"mp/br_area_denial_label");
    function_3c050d13e1a21c81(objid, 1);
    objidpoolmanager::function_261f4cc9892df3d3(objid);
    gameent.scriptedobjid = objid;
  } else {
    println("<dev string:x72>");
  }

  return objid;
}

function function_6ad72cf932037eb6() {
  gameent = self;
  return gameent.origin ?? undefined;
}

function __debug() {}

function debug_init() {
  devgui::function_9082edeb5db93280("<dev string:x9e>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb0>", "<dev string:xbc>", &function_8bbf4588d01d582d);
  devgui::function_77df7fe7dd273e10();
}

function function_8bbf4588d01d582d() {
  level thread br_publicevents::function_3cacd19bcd0bc75b(%"areadenial");
}

# /