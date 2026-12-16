/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5d980a4e22af86d.gsc
*********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using script_4f9ce8d249a99f4a;
#using script_53d999e26576a580;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_killstreaks.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\parachute;

#namespace namespace_41f6b71d9bf353d1;

function private autoexec __init__system__() {
  system::register(#"hash_d61f85b223ba7bd2", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_PUBLIC_EVENT_AREADENIAL", &activity_type_init);
  br_publicevents::function_54d95495df246a2b(getxhashasset("BR_PUBLIC_EVENT_AREADENIAL"), &function_323fab1b62a2d5d4);
}

function function_323fab1b62a2d5d4(eventinfo) {
  eventinfo.waitfunc = &waitfunc;
  eventbundle = getscriptbundle(hashcat(%"activitydefinition:", eventinfo.event));
  customproperties = namespace_9085ae059032a84f::function_9129cd8075c85c09(eventbundle);
  assert(isDefined(game["<dev string:x24>"]));

  if(!isDefined(game["dialog"]["pe_areadenial_name" + "_" + eventinfo.event])) {
    game["dialog"]["pe_areadenial_name" + "_" + eventinfo.event] = customproperties.namevo;
    game["dialog"]["pe_areadenial_event_begin" + "_" + eventinfo.event] = customproperties.eventvo;
    game["dialog"]["pe_areadenial_enter_detection_radius" + "_" + eventinfo.event] = customproperties.radiusvo;
    game["dialog"]["pe_areadenial_enter_drone_path" + "_" + eventinfo.event] = customproperties.pathvo;
    game["dialog"]["pe_areadenial_new_sweep" + "_" + eventinfo.event] = customproperties.var_5507340296b4983b;
  }

  if(!isDefined(level.var_11a4edb43fa8ba1c)) {
    level.var_11a4edb43fa8ba1c = spawnStruct();
  }
}

function activity_type_init() {
  if(getdvarint(@ "hash_d2210a829f0a2d4f", 0)) {
    return;
  }

  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_AREADENIAL", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_AREADENIAL", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_AREADENIAL", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_AREADENIAL", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("BRPlayerKilledMoment", &function_19cf511c86313288, "BR_PUBLIC_EVENT_AREADENIAL");
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activity_instance);
  initvariables();
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function initvariables() {
  self.var_2e1ed8612ee39a2c = getscriptbundle(hashcat(%"hash_684724f6313c6a6", self.var_332f929de1894b2b.var_552adb2421b3a658));
  self.var_2e1ed8612ee39a2c.var_38c62289e1dbfe02 = function_7088bb1c7ffa7904(self.var_2e1ed8612ee39a2c.var_38c62289e1dbfe02, self.var_332f929de1894b2b.var_a6d3e8d24058dc17);

  if(self.var_332f929de1894b2b.var_d6cee19e307e1863 != 0) {
    self.var_a315b3194aee145b = self.var_332f929de1894b2b.var_d6cee19e307e1863;
  } else {
    self.var_a315b3194aee145b = parachute::getc130height();
  }

  self.var_882425affad0c872 = [];
  self.var_faf6d07a43ff6f7d = [];
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  function_48bec679ab02498f();
  thread function_4830f4ec0fb188d3();
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  self notify(#"hash_57e3556f0eb5a22d");
}

function function_4830f4ec0fb188d3() {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  self endon(#"hash_57e3556f0eb5a22d");
  thread function_d88a81c66534637d();
  thread function_1ab9b9719e42d9b4();
  radius = self.var_332f929de1894b2b.var_444064bd00a3306;
  height = self.var_a315b3194aee145b;
  var_19516aa35144c8f3 = [];
  var_6da238b0346d41ce = [];
  var_142b7745111ea0f8 = 0;
  var_ed85936c77c57975 = self.var_332f929de1894b2b.var_4bd9e0c5cb4212f;

  for(i = 0; i < var_ed85936c77c57975; i++) {
    var_3ef4acbfe84ee35a = function_3cf1f9577d55f8be();
    var_3b625351adb0f5db = function_d5390f3a7088e5e7(var_3ef4acbfe84ee35a);
    var_6da238b0346d41ce[i] = var_3b625351adb0f5db;
    var_19516aa35144c8f3[i] = var_3ef4acbfe84ee35a;
    var_142b7745111ea0f8 += var_3b625351adb0f5db;
  }

  var_ffe791c64738fa41 = var_ed85936c77c57975 * self.var_332f929de1894b2b.var_be6be2bcecf45113 + var_ed85936c77c57975 * self.var_332f929de1894b2b.var_71708baadc72719c + var_142b7745111ea0f8;
  thread starttimer(var_ffe791c64738fa41);
  sweepdirection = undefined;

  for(i = 0; i < self.var_332f929de1894b2b.var_4bd9e0c5cb4212f; i++) {
    function_1ee321deeb8f07cf(i);
    var_cdca98f4c012dcff = function_58f473c4a51e1b5b();
    var_cdca98f4c012dcff -= (0, 0, var_cdca98f4c012dcff[2]);
    sweepdirection = function_c3db83a12437cd0b(var_cdca98f4c012dcff, sweepdirection);
    var_cdca98f4c012dcff = function_19b2b22feb3a2a5d(var_cdca98f4c012dcff, sweepdirection);
    var_9decc2cd3f50b8fa = var_19516aa35144c8f3[i];
    maxdelay = var_6da238b0346d41ce[i];
    var_92d14ac9a1c12e65 = self.var_332f929de1894b2b.var_71708baadc72719c + maxdelay + self.var_332f929de1894b2b.var_be6be2bcecf45113;
    thread function_89cd17cc3ced203f(i, var_cdca98f4c012dcff, radius, sweepdirection, height, var_9decc2cd3f50b8fa);
    wait var_92d14ac9a1c12e65;
    function_9d130d48eddc7153();
  }

  level notify(#"hash_4e460b849cc4934e");
  self.var_faf6d07a43ff6f7d = [];
  function_3d466d97dc222b14();

  foreach(player in level.players) {
    player.var_7f205305b7b812c5 = undefined;
    player.var_3e6effbe2ce42c6e = undefined;
  }
}

function function_1ab9b9719e42d9b4() {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  self endon(#"hash_57e3556f0eb5a22d");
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

function function_7088bb1c7ffa7904(var_6509c97b1b10dd27, var_2a73878677edbe0f) {
  var_d891ecdd2ddda385 = [];

  if(!isarray(var_6509c97b1b10dd27) || var_6509c97b1b10dd27.size <= 0) {
    return var_d891ecdd2ddda385;
  }

  if(!isDefined(var_2a73878677edbe0f)) {
    return var_d891ecdd2ddda385;
  }

  foreach(Formation in var_6509c97b1b10dd27) {
    if(!isarray(Formation.dronedelays)) {
      continue;
    }

    if(Formation.dronedelays.size == var_2a73878677edbe0f) {
      var_d891ecdd2ddda385[var_d891ecdd2ddda385.size] = Formation;
    }
  }

  return var_d891ecdd2ddda385;
}

function function_1ee321deeb8f07cf(var_7c3e309d8ea68851) {
  if(!isDefined(var_7c3e309d8ea68851) || var_7c3e309d8ea68851 < 0) {
    return;
  }

  if(var_7c3e309d8ea68851 == 0) {
    level thread br_public::brleaderdialog("pe_areadenial_event_begin" + "_" + self.varianttag, 1, undefined, 0, 0, undefined, self.var_332f929de1894b2b.voprefix);
    return;
  }

  level thread br_public::brleaderdialog("pe_areadenial_new_sweep" + "_" + self.varianttag, 1, undefined, 0, 0, undefined, self.var_332f929de1894b2b.voprefix);
}

function waitfunc() {
  eventstarttime = calculateeventstarttime();
  wait eventstarttime;
}

function function_2d6ba5df1d02a654(var_a535a772cda5f7fc, activity_instance) {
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

  if(!function_1855706091bc18b(var_a535a772cda5f7fc, activity_instance)) {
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
  self endon(#"hash_57e3556f0eb5a22d");
  level endon(#"hash_4e460b849cc4934e");

  while(true) {
    foreach(drone in self.var_faf6d07a43ff6f7d) {
      if(drone.var_18489e7fbff820f7) {
        continue;
      }

      nearbyplayers = utility::playersincylinder(drone.origin, drone.warningradius, undefined, drone.height);

      foreach(player in nearbyplayers) {
        if(!player function_2d6ba5df1d02a654(drone, self)) {
          continue;
        }

        br_killstreaks::dangernotifyplayer(player, "areadenial", 3);
        level thread br_public::brleaderdialogplayer("pe_areadenial_enter_drone_path" + "_" + self.varianttag, player, 1, 0, 0, undefined, self.var_332f929de1894b2b.voprefix);
        player.var_3e6effbe2ce42c6e = drone.var_458585ff9b39a792;
      }
    }

    waitframe();
  }
}

function function_1855706091bc18b(var_a535a772cda5f7fc, activity_instance) {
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
  heightlimit = var_d4fbc26b2131cc9 * activity_instance.var_332f929de1894b2b.var_ed8eb2637a1d57b4;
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

function function_89cd17cc3ced203f(var_458585ff9b39a792, var_cdca98f4c012dcff, radius, sweepdirection, height, var_9decc2cd3f50b8fa) {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  self endon(#"hash_57e3556f0eb5a22d");

  if(!(isDefined(var_cdca98f4c012dcff) && isDefined(radius) && isDefined(sweepdirection) && isDefined(height))) {
    return;
  }

  if(!isDefined(var_9decc2cd3f50b8fa)) {
    var_9decc2cd3f50b8fa = [];
  }

  var_975f82a8a2bb25c6 = (sweepdirection[1], sweepdirection[0] * -1, 0);

  for(i = 0; i < self.var_332f929de1894b2b.var_a6d3e8d24058dc17; i++) {
    offsetmult = (i & 1) == 0 ? i / 2 : (i + 1) * -1 / 2;
    offsetmult *= self.var_332f929de1894b2b.var_5cc32dc41fccc789;
    offsetvector = var_975f82a8a2bb25c6 * offsetmult;
    thread function_80b5815b2843f9d5(var_458585ff9b39a792, var_cdca98f4c012dcff, radius, sweepdirection, height, var_9decc2cd3f50b8fa[i], offsetvector);
  }
}

function function_80b5815b2843f9d5(var_458585ff9b39a792, var_cdca98f4c012dcff, radius, direction, height, startdelay, originoffset) {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  self endon(#"hash_57e3556f0eb5a22d");

  if(!(isDefined(var_cdca98f4c012dcff) && isDefined(radius) && isDefined(direction))) {
    return;
  }

  var_a535a772cda5f7fc = spawnStruct();
  speed = self.var_332f929de1894b2b.var_ef60b858a3301237;
  sweepduration = self.var_332f929de1894b2b.var_71708baadc72719c;
  var_beaf2ab3cc354eab = (self.var_332f929de1894b2b.var_be6be2bcecf45113 + sweepduration * 0.5) * speed;
  var_9011829462296fa = function_3195285ff7fd9f80(var_cdca98f4c012dcff, direction, var_beaf2ab3cc354eab);
  pathcenter = var_cdca98f4c012dcff;

  if(isDefined(originoffset)) {
    var_9011829462296fa += originoffset;
    pathcenter += originoffset;
  }

  var_a2565a920744ac70 = self.var_a315b3194aee145b + self.var_332f929de1894b2b.var_efba9875a885e2c1;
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
  var_a535a772cda5f7fc.warningradius = radius * self.var_332f929de1894b2b.var_ed8eb2637a1d57b4;
  var_a535a772cda5f7fc.var_81a1fefe32902abb = var_9011829462296fa + self.var_332f929de1894b2b.var_be6be2bcecf45113 * speed * direction;
  var_a535a772cda5f7fc.var_a80f44dcda15d794 = var_9011829462296fa + (self.var_332f929de1894b2b.var_be6be2bcecf45113 + self.var_332f929de1894b2b.var_71708baadc72719c) * speed * direction;
  var_a535a772cda5f7fc.var_882425affad0c872 = [];

  if(!isDefined(self.var_faf6d07a43ff6f7d)) {
    self.var_faf6d07a43ff6f7d = [];
  }

  self.var_faf6d07a43ff6f7d[self.var_faf6d07a43ff6f7d.size] = var_a535a772cda5f7fc;

  if(startdelay > 0) {
    wait startdelay;
  }

  var_48fab7f500f96e3d = spawn("script_model", var_1eb7555d2eec66de);
  var_48fab7f500f96e3d setModel(self.var_332f929de1894b2b.recondronemodel);
  var_48fab7f500f96e3d.angles = directionangles;
  var_48fab7f500f96e3d setscriptablepartstate("lights", "on", 0);
  var_48fab7f500f96e3d setscriptablepartstate("SFX", "on", 0);
  var_a535a772cda5f7fc.scriptable = var_48fab7f500f96e3d;
  var_a535a772cda5f7fc.scriptable function_66df55ac471440ed(self.var_332f929de1894b2b.recondroneicon);
  var_a535a772cda5f7fc.scriptable function_e883f4dd4c50d389(1, 1);
  var_a535a772cda5f7fc.var_8a1754ca520b2a99 = spawnStruct();
  var_a535a772cda5f7fc.var_8a1754ca520b2a99 game_utility::questcircle_create("AreaDenial_Path", var_a535a772cda5f7fc.origin, var_a535a772cda5f7fc.radius);
  sizemultiplier = 2 * self.var_332f929de1894b2b.var_ed8eb2637a1d57b4;
  var_a535a772cda5f7fc.var_8a1754ca520b2a99.mapcircle addyaw(vectortoyaw(var_a535a772cda5f7fc.direction) * -1);
  var_a535a772cda5f7fc.var_8a1754ca520b2a99.mapcircle addpitch(sizemultiplier);
  var_a535a772cda5f7fc.var_90c1b08ecc1bafc9 = spawnStruct();
  var_a535a772cda5f7fc.var_90c1b08ecc1bafc9 game_utility::questcircle_create("AreaDenial", var_a535a772cda5f7fc.origin, var_a535a772cda5f7fc.radius);
  var_873b8b0b14db018b = direction * speed * sweepduration * 0.5;
  var_a7b1a8806a1a743f = var_a535a772cda5f7fc.var_cdca98f4c012dcff - var_873b8b0b14db018b;
  var_a535a772cda5f7fc.var_37930efe3a5a1c1b = spawnStruct();
  var_a535a772cda5f7fc.var_37930efe3a5a1c1b game_utility::questcircle_create("AreaDenial_Path_Start", var_a7b1a8806a1a743f, var_a535a772cda5f7fc.radius);
  sizemultiplier = 2 * self.var_332f929de1894b2b.var_2390b66687a32356;
  var_a535a772cda5f7fc.var_37930efe3a5a1c1b.mapcircle addyaw(vectortoyaw(var_a535a772cda5f7fc.direction) * -1);
  var_a535a772cda5f7fc.var_37930efe3a5a1c1b.mapcircle addpitch(sizemultiplier);
  var_a535a772cda5f7fc.var_37930efe3a5a1c1b game_utility::questcircle_showtoall();
  pathendpos = var_a535a772cda5f7fc.var_cdca98f4c012dcff + var_873b8b0b14db018b;
  var_a535a772cda5f7fc.var_b2e4957dd25f367e = spawnStruct();
  var_a535a772cda5f7fc.var_b2e4957dd25f367e game_utility::questcircle_create("AreaDenial_Path_End", pathendpos, var_a535a772cda5f7fc.radius);
  sizemultiplier = 2 * self.var_332f929de1894b2b.var_e254cf9548dc6921;
  var_a535a772cda5f7fc.var_b2e4957dd25f367e.mapcircle addyaw(vectortoyaw(var_a535a772cda5f7fc.direction) * -1);
  var_a535a772cda5f7fc.var_b2e4957dd25f367e.mapcircle addpitch(sizemultiplier);
  var_a535a772cda5f7fc thread function_a639bbbf2bc4a660(self);
  return var_a535a772cda5f7fc;
}

function function_7333a7c66353da70(durationseconds, activity_instance) {
  step = activity_instance.var_332f929de1894b2b.var_ef60b858a3301237 * level.framedurationseconds;
  time = 0;

  while(time < durationseconds) {
    stepvector = self.direction * step;
    self.origin += stepvector;
    self.scriptable.origin += stepvector;
    time += level.framedurationseconds;
    waitframe();
  }
}

function function_4efe439dc28c747a(durationseconds, activity_instance) {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  activity_instance endon(#"hash_57e3556f0eb5a22d");
  self endon(#"hash_1939ab86ee3731f6");
  var_d4fbc26b2131cc9 = self.radius;
  heightlimit = var_d4fbc26b2131cc9 * activity_instance.var_332f929de1894b2b.var_ed8eb2637a1d57b4;
  var_e807fe2204c150d6 = heightlimit * activity_instance.var_332f929de1894b2b.var_d3ddca77ecf6666b / self.sweepspeed;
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

function function_9e99f8b276454169(activity_instance) {
  function_7333a7c66353da70(activity_instance.var_332f929de1894b2b.var_be6be2bcecf45113, activity_instance);
}

function function_8c6971bce7ce5e95(activity_instance) {
  thread function_4efe439dc28c747a(self.sweepduration, activity_instance);
  function_7333a7c66353da70(self.sweepduration, activity_instance);
}

function function_175d0d59d1d55214(activity_instance) {
  objective_settint(self.scriptable.iconinfo.all, 255, 255, 255);
  thread function_a491297c3a8dd5d6(1, 0, activity_instance.var_332f929de1894b2b.var_ae740116bc7c25b2, activity_instance);
  function_7333a7c66353da70(activity_instance.var_332f929de1894b2b.var_e5929ecb3fac8d55, activity_instance);
  self.scriptable function_3070bbc34298d890();
}

function function_a639bbbf2bc4a660(activity_instance) {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");

  if(!(isDefined(self.sweepduration) && isDefined(self.radius) && isDefined(self.origin) && isDefined(self.scriptable) && isDefined(self.direction))) {
    return;
  }

  if(!(isDefined(self.var_8a1754ca520b2a99) && isDefined(self.var_37930efe3a5a1c1b) && isDefined(self.var_b2e4957dd25f367e) && isDefined(self.var_90c1b08ecc1bafc9))) {
    return;
  }

  function_9e99f8b276454169(activity_instance);
  self.var_37930efe3a5a1c1b game_utility::questcircle_delete();
  self.var_8a1754ca520b2a99 game_utility::questcircle_showtoall();
  self.var_b2e4957dd25f367e game_utility::questcircle_showtoall();
  thread function_e3965afe5cbf22a6(activity_instance);
  objidpoolmanager::function_373aaf492aabde6f(self.scriptable.scriptedobjid, 141, 42, 42);
  function_8c6971bce7ce5e95(activity_instance);
  self notify(#"hash_1939ab86ee3731f6");
  self.var_18489e7fbff820f7 = 1;
  self.var_90c1b08ecc1bafc9 game_utility::questcircle_delete();
  self.var_b2e4957dd25f367e game_utility::questcircle_delete();

  foreach(player in self.var_882425affad0c872) {
    thread function_e58a30b918de3580(player, activity_instance);
  }

  activity_instance.var_faf6d07a43ff6f7d = arrayremove(activity_instance.var_faf6d07a43ff6f7d, self);
  function_175d0d59d1d55214(activity_instance);
  self.scriptable delete();
}

function function_e3965afe5cbf22a6(activity_instance) {
  self endon(#"hash_1939ab86ee3731f6");
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  activity_instance endon(#"hash_57e3556f0eb5a22d");

  while(true) {
    nearbyplayers = utility::playersincylinder(self.origin, self.radius, undefined, self.height);

    foreach(nearbyplayer in nearbyplayers) {
      if(arraycontains(self.var_882425affad0c872, nearbyplayer)) {
        continue;
      }

      thread function_70748d42bab7b4cd(nearbyplayer, activity_instance);
    }

    foreach(var_e61f2b5dfb7197b5 in self.var_882425affad0c872) {
      if(arraycontains(nearbyplayers, var_e61f2b5dfb7197b5)) {
        continue;
      }

      thread function_e58a30b918de3580(var_e61f2b5dfb7197b5, activity_instance);
    }

    if(getdvarint(@ "hash_e3e9f13280e0fa2f", 0)) {
      var_f67a110de9ebec9 = self.origin - (0, 0, self.height);
      utility::draw_capsule(var_f67a110de9ebec9, self.radius, 2 * self.height);
    }

    wait activity_instance.var_332f929de1894b2b.var_3d3cc93f0e540c9;
  }
}

function function_70748d42bab7b4cd(player, activity_instance) {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  activity_instance endon(#"hash_57e3556f0eb5a22d");

  if(!isPlayer(player)) {
    return;
  }

  player notify(#"hash_72600f1c98cfd44d");

  if(!isDefined(self.var_882425affad0c872)) {
    self.var_882425affad0c872 = [];
  }

  self.var_882425affad0c872 = arraycombineunique(self.var_882425affad0c872, [player]);
  level.var_11a4edb43fa8ba1c.var_dcacbc9defe69d8 = arraycombineunique(level.var_11a4edb43fa8ba1c.var_dcacbc9defe69d8, [player]);
  activity_instance.var_882425affad0c872 = arraycombineunique(activity_instance.var_882425affad0c872, [player]);
  player function_a795389146361a90(1);
  player function_c96735b095fc54b4(4);
  player.var_aaa4bf8b1e3f1cce = 1;
  player function_b64e34e878f56c6e(1);
  level thread br_public::brleaderdialogplayer("pe_areadenial_enter_detection_radius" + "_" + activity_instance.varianttag, player, 1, 0, 0, undefined, activity_instance.var_332f929de1894b2b.voprefix);
}

function function_e58a30b918de3580(player, activity_instance) {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  activity_instance endon(#"hash_57e3556f0eb5a22d");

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
  activity_instance.var_882425affad0c872 = arrayremove(activity_instance.var_882425affad0c872, player);
  player utility::waittill_any_timeout(activity_instance.var_332f929de1894b2b.var_8d3f48cbb7b82e5e, "death");
  player function_a795389146361a90(0);
  player function_2c796b5cbe343df3(4);
  player function_b64e34e878f56c6e(0);
}

function function_b64e34e878f56c6e(value) {
  self setclientomnvar("ui_br_area_denial", value);
}

function function_c3db83a12437cd0b(var_cdca98f4c012dcff, var_7950b0200c93c692) {
  if(!isDefined(var_cdca98f4c012dcff)) {
    return;
  }

  sweepdirection = undefined;

  if(isvector(var_7950b0200c93c692)) {
    sweepdirection = rotatevector(var_7950b0200c93c692, (0, 90, 0));
  } else {
    var_e5e0a799863ba1e = function_196c9a8f11e5f3d6(var_cdca98f4c012dcff, self.var_332f929de1894b2b.var_5cc32dc41fccc789);

    if(isDefined(var_e5e0a799863ba1e)) {
      var_d20473ac00e8d6f3 = var_cdca98f4c012dcff - var_e5e0a799863ba1e;
      var_44914230f9c8ca9b = length(var_d20473ac00e8d6f3);
      rotationangle = acos(self.var_332f929de1894b2b.var_5cc32dc41fccc789 / var_44914230f9c8ca9b);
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
  var_5436c5cc66e633c5 = self.var_332f929de1894b2b.var_ef60b858a3301237 * self.var_332f929de1894b2b.var_71708baadc72719c * 0.5;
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
  delays = [];

  if(!(isDefined(self.var_2e1ed8612ee39a2c) && isDefined(self.var_2e1ed8612ee39a2c.var_38c62289e1dbfe02)) || !isarray(self.var_2e1ed8612ee39a2c.var_38c62289e1dbfe02) || self.var_2e1ed8612ee39a2c.var_38c62289e1dbfe02.size <= 0) {
    return delays;
  }

  var_f94645ab85868b06 = utility::random_weighted_struct(self.var_2e1ed8612ee39a2c.var_38c62289e1dbfe02);

  if(!isarray(var_f94645ab85868b06.dronedelays)) {
    return delays;
  }

  foreach(var_5139f8d57f23d57 in var_f94645ab85868b06.dronedelays) {
    delays[delays.size] = var_5139f8d57f23d57.delay;
  }

  return delays;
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

function starttimer(var_6178022a28917e8) {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  self endon(#"hash_57e3556f0eb5a22d");
  namespace_5c4d20478f7c27fb::function_f255dbc3d969ce02(var_6178022a28917e8, 16);
  activity_instance_common::endactivity(self, 1);
}

function calculateeventstarttime() {
  if(self.var_332f929de1894b2b.maxstarttime > self.var_332f929de1894b2b.minstarttime) {
    return randomfloatrange(self.var_332f929de1894b2b.minstarttime, self.var_332f929de1894b2b.maxstarttime);
  }

  return self.var_332f929de1894b2b.minstarttime;
}

function function_19cf511c86313288(player) {
  if(!arraycontains(level.var_11a4edb43fa8ba1c.var_dcacbc9defe69d8, player)) {
    level.var_11a4edb43fa8ba1c.var_c1890f722804aca6 = arraycombineunique(level.var_11a4edb43fa8ba1c.var_c1890f722804aca6, [player]);
  }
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
    objective_removeallfrommask(objid);

    foreach(player in level.players) {
      if(player br_public::isplayerinorgoingtogulag()) {
        continue;
      }

      objective_addclienttomask(objid, player);
    }

    objective_showtoplayersinmask(objid);
    gameent.scriptedobjid = objid;
  } else {
    println("<dev string:x2b>");
  }

  return objid;
}

function function_6ad72cf932037eb6() {
  gameent = self;
  return gameent.origin ?? undefined;
}

function function_a491297c3a8dd5d6(var_a2f0f18e55ba4d25, targetalpha, durationseconds, activity_instance) {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  self endon(#"hash_57e3556f0eb5a22d");
  assert(var_a2f0f18e55ba4d25 >= 0 && var_a2f0f18e55ba4d25 <= 1, "<dev string:x57>");
  assert(targetalpha >= 0 && targetalpha <= 1, "<dev string:x7e>");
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