/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_722479658b144725.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_728c42c3a24edb82;
#using scripts\common\callbacks;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\script;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\objidpoolmanager;

#namespace namespace_21a22690a13e3a19;

function autoexec init() {
  utility::flag_init("bombardment_common_initialized");
  utility::registersharedfunc(#"hash_991025bf19406b8a", #"register", &function_5d6bc7d58edfdc2c);
  utility::registersharedfunc(#"hash_991025bf19406b8a", #"use", &function_dd6e85e3613147c3);
  utility::flag_set("bombardment_common_initialized");
}

function function_5d6bc7d58edfdc2c(streakname, var_a96f2d2c5fc4b469, var_d7fac21b47c8ba60, var_5b728ff3b49b6e91) {
  if(!isDefined(level.var_b225cccaa9deeda2)) {
    level.var_b225cccaa9deeda2 = [];
  }

  level.var_b225cccaa9deeda2[streakname] = {
    #var_d7fac21b47c8ba60: var_d7fac21b47c8ba60, #var_5b728ff3b49b6e91: var_5b728ff3b49b6e91, #typedata: function_9b5f9e4a73f973ba(var_a96f2d2c5fc4b469)
  };
}

function function_9b5f9e4a73f973ba(var_a96f2d2c5fc4b469) {
  return ["MISSILE_TRAVEL_TIME": var_a96f2d2c5fc4b469.var_1e7421e3198f8d4b.var_436e68cffa6a92b9 ?? 4, "MAX_TIME_PER_PAYLOAD": var_a96f2d2c5fc4b469.var_e626fe8e38e6a9b9 ?? 0.75, "MIN_TIME_PER_PAYLOAD": var_a96f2d2c5fc4b469.var_c8a01a617d664223 ?? 0.5, "PAYLOAD_PER_WAVE": var_a96f2d2c5fc4b469.var_194854519aefd830 ?? 4, "MAX_TIME_PER_WAVE": var_a96f2d2c5fc4b469.var_200ee73a71bd05b0 ?? 4, "MIN_TIME_PER_WAVE": var_a96f2d2c5fc4b469.var_b99dd6d9434ef8a2 ?? 3.25, "WAVE_COUNT": var_a96f2d2c5fc4b469.bc_waves ?? 4, "LAUNCH_DELAY": var_a96f2d2c5fc4b469.var_698d02da646f639 ?? 5, "SELECTION_RADIUS": var_a96f2d2c5fc4b469.var_fecb8b0993d79e97 ?? 900];
}

function function_f732ef7505fe9927(streakinfo) {
  if(!isDefined(level.var_b225cccaa9deeda2[streakinfo.streakname].var_10ca33f189648678)) {
    level.var_b225cccaa9deeda2[streakinfo.streakname].var_10ca33f189648678 = 0;
  }

  level.var_b225cccaa9deeda2[streakinfo.streakname].var_10ca33f189648678++;
  return (isPlayer(self) ? self getxuid() : self getentitynumber()) + "_" + streakinfo.streakname + "_" + level.var_b225cccaa9deeda2[streakinfo.streakname].var_10ca33f189648678;
}

function function_d519d283a3562852(id, streakinfo) {
  data = spawnStruct();
  typedata = level.var_b225cccaa9deeda2[streakinfo.streakname].typedata;
  data.starttimems = gettime();
  data.totaltimesec = typedata["LAUNCH_DELAY"];
  data.strikedelay = [];
  numwaves = typedata["WAVE_COUNT"];
  var_c11b16cce6cf81ee = typedata["PAYLOAD_PER_WAVE"];
  var_c3dc6dc0fbcf4017 = typedata["MIN_TIME_PER_WAVE"];
  var_afeaad0d882fca6d = typedata["MAX_TIME_PER_WAVE"];
  var_a4db596a495f0704 = typedata["MIN_TIME_PER_PAYLOAD"];
  var_c9bade25e3dc4c62 = typedata["MAX_TIME_PER_PAYLOAD"];
  data.wavedelay = [];

  for(i = 0; i < numwaves; i++) {
    data.strikedelay[i] = [];

    for(j = 0; j < var_c11b16cce6cf81ee; j++) {
      timetowait = var_a4db596a495f0704 == var_c9bade25e3dc4c62 ? var_a4db596a495f0704 : randomfloatrange(var_a4db596a495f0704, var_c9bade25e3dc4c62);
      data.totaltimesec += timetowait;
      data.strikedelay[i][j] = timetowait;
    }

    timetowait = var_c3dc6dc0fbcf4017 == var_afeaad0d882fca6d ? var_c3dc6dc0fbcf4017 : randomfloatrange(var_c3dc6dc0fbcf4017, var_afeaad0d882fca6d);
    data.totaltimesec += timetowait;
    data.wavedelay[i] = timetowait;
  }

  if(!isDefined(level.var_b225cccaa9deeda2[streakinfo.streakname].var_e84c5a3186b6a20)) {
    level.var_b225cccaa9deeda2[streakinfo.streakname].var_e84c5a3186b6a20 = [];
  }

  level.var_b225cccaa9deeda2[streakinfo.streakname].var_e84c5a3186b6a20[id] = data;
}

function function_dd6e85e3613147c3(streakinfo) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(level.killstreaktriggeredfunc) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  if(self.kstargetlocation) {
    streakinfo.targetlocation = self.kstargetlocation;
    self.kstargetlocation = undefined;
    firedresult = function_6283600eb90c97a2(streakinfo, undefined, undefined);

    if(firedresult != "success") {
      return false;
    }
  } else {
    deployweaponname = streakinfo.bundle.deployweaponname ?? "iw9_laser_large_ir_mp";
    deployresult = namespace_9d8e359c3b1041e5::streakdeploy_doweaponfireddeploysharedfunc(streakinfo, makeweapon(deployweaponname), "weapon_fired", undefined, undefined, &function_6283600eb90c97a2);
    function_24e8eb9d606a07fc("ui_using_" + streakinfo.streakname, deployresult);

    if(!deployresult) {
      streakinfo notify(#"hash_a4dbd5131c103980");
      return false;
    }
  }

  if(level.killstreakbeginusefunc) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      return false;
    }
  }

  streakinfo.var_37a67976b515ddf = self getplayerangles();
  bundle = streakinfo.bundle;
  var_7478b2ef0fec03b1 = bundle.usedsplashref;
  var_8f34e01a145e99e2 = utility::getsharedfunc(#"splash", #"registersplashbundle");

  if(var_8f34e01a145e99e2) {
    self thread[[utility::getsharedfunc(#"hud", #"teamplayercardsplash")]](var_7478b2ef0fec03b1, self);
  }

  utility::callsharedfunc(#"killstreak", #"logkillstreakevent", streakinfo.streakname, self.origin);
  function_4b1d3cad6a13ed94(streakinfo);
  return true;
}

function function_6283600eb90c97a2(streakinfo, firedweaponobj, firedprojectile) {
  if(!streakinfo.targetoverride) {
    mappoint = airstrike::airstrike_getownerlookatpos(self, 1);

    if(!mappoint) {
      utility::callsharedfunc(#"hud", #"showerrormessage", %"killstreaks/invalid_point");
      return "continue";
    }

    bundle = streakinfo.bundle;

    if(bundle.var_8771a3dbfc3b5dbe && !namespace_9d8e359c3b1041e5::function_99585ce0ed7d5df7(streakinfo, mappoint)) {
      return "continue";
    }
  }

  if(namespace_9d8e359c3b1041e5::is_empdsharedfunc()) {
    utility::callsharedfunc(#"hud", #"showerrormessage", %"killstreaks/cannot_be_used");
    return "continue";
  }

  utility::callsharedfunc(#"sound", #"playkillstreakdeploydialog", streakinfo.streakname);
  thread namespace_9d8e359c3b1041e5::playkillstreaktacomdialogsharedfunc(streakinfo, streakinfo.streakname + "_use", #"use", 1);
  function_24e8eb9d606a07fc("ui_using_" + streakinfo.streakname, 0);
  marker = function_1771588f8181f7a0(streakinfo, mappoint);

  if(!isDefined(streakinfo.markers)) {
    streakinfo.markers = [];
  }

  streakinfo.markers[streakinfo.markers.size] = marker;
  thread function_2bb2540764ac76b6(streakinfo);

  if(streakinfo.markers.size < streakinfo.var_6d32ae6f8cb439d4) {
    return "continue";
  }

  self notify(#"hash_b29435a3a44b69f0");
  return "success";
}

function function_4b1d3cad6a13ed94(streakinfo) {
  id = function_f732ef7505fe9927(streakinfo);
  streakinfo.id = id;
  function_d519d283a3562852(id, streakinfo);
  thread watchgameend(id, streakinfo);
  thread function_c52ffc3fb256232a(id, streakinfo);

  foreach(marker in streakinfo.markers) {
    thread function_bb4d54f9254e2f0b(streakinfo, marker, id);
  }

  streakinfo notify(#"killstreak_finished_with_deploy_weapon");

  if(utility::issharedfuncdefined(#"player", #"doonactionscoreevent")) {
    var_bf8ad9b71b33c393 = function_5d044133536d0766("", strtok(streakinfo.streakname, "_"));
    self[[utility::getsharedfunc(#"player", #"doonactionscoreevent")]](2, var_bf8ad9b71b33c393);
  }
}

function function_bb4d54f9254e2f0b(streakinfo, marker, id) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  marker notify(#"hash_6aa806a3a267001f", "attackStarted");
  self notify(#"drone_target_placed");
  function_b14261a7353da0a5(streakinfo, isvector(marker) ? marker : marker.origin, id);
}

function function_b14261a7353da0a5(streakinfo, pos, id) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  streakinfo.shots_fired++;
  bundle = streakinfo.bundle;
  typedata = level.var_b225cccaa9deeda2[streakinfo.streakname].typedata;
  radius = streakinfo.var_b9f13b776244947c ? streakinfo.var_b9f13b776244947c : typedata["SELECTION_RADIUS"];
  delaytime = streakinfo.launchdelayoverride ? streakinfo.launchdelayoverride : typedata["LAUNCH_DELAY"];
  namespace_9d8e359c3b1041e5::killstreak_dangernotifyplayersinrangesharedfunc(self, self.team, radius + 300, streakinfo.streakname, pos, isbrgamemode() ? 6000 : bundle.bcdata.var_6d661a165aa38a86);
  thread function_bcc5df59a81df112(streakinfo, pos);
  namespace_9d8e359c3b1041e5::function_4e560ec0be671ce3(delaytime);

  if(!isDefined(self.attackrange)) {
    self.attackrange = 4000;
  }

  if(!isDefined(self.var_57a843751bdea6d8)) {
    self.var_57a843751bdea6d8 = 0;
  }

  ownerforward = anglesToForward(self.angles);
  ownerright = anglestoright(self.angles);
  var_147ece74855f6277 = isPlayer(self) ? anglesToForward(self getplayerangles()) : ownerforward;
  var_5a15f8a13e75600f = typedata["WAVE_COUNT"];

  for(i = 0; i < var_5a15f8a13e75600f; i++) {
    var_c11b16cce6cf81ee = streakinfo.var_6f50b012a8dd6332 ? streakinfo.var_6f50b012a8dd6332 : typedata["PAYLOAD_PER_WAVE"];

    for(j = 0; j < var_c11b16cce6cf81ee; j++) {
      var_4d99e8552caf305a = findunobstructedfiringinfo(streakinfo, pos, radius, var_147ece74855f6277, ownerforward, ownerright, i, j);
      thread function_58f8c5038e24b8c7(streakinfo, var_4d99e8552caf305a);
      timetowait = streakinfo.var_89ba4f440f386ce ? streakinfo.var_89ba4f440f386ce : level.var_b225cccaa9deeda2[streakinfo.streakname].var_e84c5a3186b6a20[id].strikedelay[i][j];
      wait timetowait;
    }

    wait level.var_b225cccaa9deeda2[streakinfo.streakname].var_e84c5a3186b6a20[id].wavedelay[i];
  }

  utility::callsharedfunc(#"killstreak", #"killstreak_explosionnearai", pos, 1000, "allies", streakinfo.streakname);
  level notify("bombardment_common_finished_" + id);
}

function function_58f8c5038e24b8c7(streakinfo, var_4d99e8552caf305a) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  bundle = streakinfo.bundle;
  bcdata = bundle.bcdata;
  typedata = level.var_b225cccaa9deeda2[streakinfo.streakname].typedata;
  missile = magicgrenademanual(bcdata.var_f29fdf95705b3a5b, var_4d99e8552caf305a.sourcepos, var_4d99e8552caf305a.initvelocity, typedata["MISSILE_TRAVEL_TIME"] + 2, self);
  missile.streakinfo = streakinfo;

  if(level.streakglobals.var_3feb5f5305e6fe83) {
    missile function_681f2a0d5c7420db(streakinfo.bundle.var_77216bac95c39355);
    missile function_d0fcbff5a25cc481(streakinfo.bundle.var_4d7d4b6afc661107);
    missile function_d93054349b7f4e82(var_4d99e8552caf305a.goalpos);
  }

  missile function_a2b0b5b0211fcbed(1, var_4d99e8552caf305a.goalpos);
  missile setentityowner(self);
  missile setotherent(self);
  missile.owner = self;
  missile.streakinfo = streakinfo;
  killcament = spawn("script_model", var_4d99e8552caf305a.sourcepos);
  killcament linkTo(missile, "tag_origin", (10, 0, 10), (0, 0, 0));
  missile.killcament = killcament;
  missile.explodeent = spawn("script_model", missile.origin);
  missile.explodeent setModel(bcdata.var_69e2772648bb5b76 ?? "ks_toma_strike_missile_mp");
  missile.explodeent linkTo(missile);
  missile.explodeent dontinterpolate();
  missile.explodeent setentityowner(self);
  missile.explodeent.killcament = killcament;
  missile setscriptablepartstate("launch", "active", 0);
  missile setscriptablepartstate("trail", "active", 0);
  missile thread function_9fd3888397277bbc();
  missile thread function_dd53caa4a975fb5b();

  if(bcdata.var_f451397320f3e104) {
    missile.angles = generateaxisanglesfromforwardvector(var_4d99e8552caf305a.initvelocity, missile.angles);
    missile thread function_7222fd6eb813715a();
  }

  if(var_4d99e8552caf305a.var_471d07fbd87e726b) {
    missile thread function_936c5f5a61904d79(var_4d99e8552caf305a.var_471d07fbd87e726b);
  }

  missile thread function_176bdd47ddb8f721(vectortoangles(var_4d99e8552caf305a.initvelocity), gettime(), var_4d99e8552caf305a.initvelocity);
}

function function_c1c0787d4a23aa9a(stuckto, launchangles, impactvelocity) {
  angles = undefined;
  forward = vectorNormalize(impactvelocity);
  up = !self.waterimpact ? anglestoup(self.angles) : (0, 0, 1);
  right = anglestoright(launchangles);
  angles = abs(vectordot(forward, up)) >= 0.9848 ? function_c40891c366effea6(up, right) : function_6ab742be89681d41(up, forward);
  self.angles = angles;
  function_cb413cc7d1b83efb();
}

function function_30eb3ddd34618732(groundexplodepos, var_1e4591e5c045a586, stuckto, owner, starttime, streakinfo) {
  self endon(#"death");
  level endon(#"game_ended");

  if(self.exploding) {
    return;
  }

  self.exploding = 1;
  var_1ab7db68120283ff = function_657c2f1e80911e3d(groundexplodepos, var_1e4591e5c045a586, stuckto, owner, starttime, streakinfo);
  var_1ab7db68120283ff.killcament = self.killcament;
  explodepart = "explode_large";

  if(self.waterimpact) {
    explodepart += "_water";
  } else if(streakinfo.var_df3d94091dbd9fc3) {
    playrumbleonposition("artillery_rumble", self.origin);
  }

  haspart = var_1ab7db68120283ff getscriptablehaspart(explodepart);

  if(haspart) {
    var_1ab7db68120283ff setscriptablepartstate(explodepart, "active", 1);
  }

  if(self.explodeent) {
    self.explodeent delete();
  }

  namespace_9d8e359c3b1041e5::function_4e560ec0be671ce3(3);

  if(var_1ab7db68120283ff) {
    if(var_1ab7db68120283ff.killcament) {
      var_1ab7db68120283ff.killcament delete();
    }

    var_1ab7db68120283ff delete();
  }

  self delete();
}

function function_63b50cece9e5a19f(var_310c207acff4725) {
  self endon(#"death");
  level endon(#"game_ended");

  if(self.exploding) {
    return;
  }

  self.exploding = 1;
  self.explodeent unlink();
  self.explodeent.origin = var_310c207acff4725;
  self.explodeent setscriptablepartstate("explode", "active", 0);
  namespace_9d8e359c3b1041e5::function_4e560ec0be671ce3(3);

  if(self.explodeent) {
    self.explodeent delete();
  }

  function_a2b0b5b0211fcbed(0);

  if(self.killcament) {
    self.killcament delete();
  }

  self delete();
}

function function_c7f6916e71ed3c6e() {
  self endon(#"death");
  self endon(#"hash_f0d4a2ca833ee95c");
  impactinfo = killstreak_shared::killstreak_waittillexplode("missile_stuck", "missile_water_impact");
  stuckto = undefined;

  if(impactinfo) {
    if(impactinfo.msg == "missile_stuck") {
      stuckto = impactinfo.param1;
    } else if(impactinfo.msg == "missile_water_impact") {
      self.waterimpact = 1;
    }
  }

  return stuckto;
}

function function_cb413cc7d1b83efb() {
  streakinfo = self.streakinfo;
  bundle = streakinfo.bundle;
  bcdata = bundle.bcdata;
  var_8789af1e225f3bfb = level.var_b225cccaa9deeda2[streakinfo.streakname];

  if(var_8789af1e225f3bfb.var_5b728ff3b49b6e91) {
    self.owner thread[[var_8789af1e225f3bfb.var_5b728ff3b49b6e91]](self.origin, streakinfo, self);
  }

  if(bcdata.var_70dd12d08330bf3e) {
    radius = bcdata.var_613bbb633281cc13;
    mindamage = bcdata.var_99bef6a305a98959;
    maxdamage = bcdata.var_23f61d2511b4ea9f;
    weapon = makeweapon(bcdata.var_23f61d2511b4ea9f);
    self radiusdamage(self.origin, radius, maxdamage, mindamage, streakinfo.owner, "MOD_EXPLOSIVE", weapon, undefined, undefined, undefined, 0);
  }

  function_30eb3ddd34618732(self.origin, self.angles, undefined, self.owner, gettime(), streakinfo);
}

function function_7222fd6eb813715a() {
  self endon(#"death");
  self endon(#"hash_67f9d59cdcb60bfe");
  self endon(#"missile_stuck");
  self endon(#"missile_water_impact");
  self endon(#"hash_7419a6ae62fb730b");
  self endon(#"hash_f0d4a2ca833ee95c");
  prevloc = self getorigin();

  while(true) {
    if(!prevloc) {
      prevloc = self getorigin();
      waitframe();
      continue;
    }

    currloc = self getorigin();

    if(!currloc) {
      waitframe();
      continue;
    }

    self.angles = anglelerpquat(self.angles, vectortoangles(currloc - prevloc), self.streakinfo.var_a3fe3d63cfa0baa3 ?? 1);
    prevloc = currloc;
    waitframe();
  }
}

function function_936c5f5a61904d79(delaytime) {
  self endon(#"death");

  if(delaytime > 0.02) {
    wait delaytime - 0.02;
    self setscriptablepartstate("visibility", "hide", 1);
  }
}

function findunobstructedfiringinfo(streakinfo, var_ff2c40cf5f0d3cc8, var_d0b84b2215b34610, var_147ece74855f6277, ownerforward, ownerright, var_e563c7b55d6eb727, var_56aff40dfda39956) {
  gravity = !getdvarint(@ "bg_bristotallynormal", 0) ? getdvarfloat(@ "bg_gravity", 800) : getdvarfloat(@ "hash_2f4cf62df1af9a6", 125);
  typedata = level.var_b225cccaa9deeda2[streakinfo.streakname].typedata;
  var_4d99e8552caf305a = spawnStruct();
  var_ae8856ebc968addf = function_468008a118d00a0(streakinfo, var_ff2c40cf5f0d3cc8, var_147ece74855f6277, ownerforward, ownerright);
  var_2bfd178bc84d73d7 = vectorNormalize(var_ff2c40cf5f0d3cc8 - (var_ae8856ebc968addf[0], var_ae8856ebc968addf[1], 0));
  var_50e6a9e25a9fba6d = function_4e2ab4caf08c8824(streakinfo, var_ff2c40cf5f0d3cc8, var_d0b84b2215b34610, var_2bfd178bc84d73d7, var_e563c7b55d6eb727, var_56aff40dfda39956);
  var_7dae7f8ea43ba5c8 = (0, 0, -1 * gravity);
  traveltime = typedata["MISSILE_TRAVEL_TIME"];
  var_9dce17a116cdf149 = (var_50e6a9e25a9fba6d.point - 0.5 * var_7dae7f8ea43ba5c8 * squared(traveltime) - var_ae8856ebc968addf) / traveltime;
  var_4d99e8552caf305a.sourcepos = var_ae8856ebc968addf;
  var_4d99e8552caf305a.entityhit = var_50e6a9e25a9fba6d.entityhit;
  var_4d99e8552caf305a.entityhittype = var_50e6a9e25a9fba6d.entityhittype;
  var_4d99e8552caf305a.goalpos = var_50e6a9e25a9fba6d.point;
  var_4d99e8552caf305a.initvelocity = var_9dce17a116cdf149;
  var_4d99e8552caf305a.var_471d07fbd87e726b = traveltime;
  return var_4d99e8552caf305a;
}

function function_4e2ab4caf08c8824(streakinfo, var_ff2c40cf5f0d3cc8, var_d0b84b2215b34610, var_2bfd178bc84d73d7, var_e563c7b55d6eb727, var_56aff40dfda39956) {
  var_8789af1e225f3bfb = level.var_b225cccaa9deeda2[streakinfo.streakname];

  if(var_8789af1e225f3bfb.var_d7fac21b47c8ba60) {
    targetpoint = self[[var_8789af1e225f3bfb.var_d7fac21b47c8ba60]](streakinfo, var_ff2c40cf5f0d3cc8, var_d0b84b2215b34610, var_2bfd178bc84d73d7, var_e563c7b55d6eb727, var_56aff40dfda39956);
    return {
      #point: targetpoint
    };
  }

  return function_a5290a83a8945bc7(var_ff2c40cf5f0d3cc8, var_d0b84b2215b34610, var_2bfd178bc84d73d7, var_e563c7b55d6eb727, var_56aff40dfda39956);
}

function function_468008a118d00a0(streakinfo, targetpoint, var_147ece74855f6277, ownerforward, ownerright) {
  contents = trace::create_default_contents(1);
  trace = trace::ray_trace(targetpoint - var_147ece74855f6277 * 30, targetpoint + var_147ece74855f6277 * 1000, undefined, contents);
  coord = trace["position"] + trace["normal"] * 20;
  targetpos = coord;
  bundle = streakinfo.bundle;
  bcdata = bundle.bcdata;
  launchheight = bcdata.var_6d661a165aa38a86 ?? 5000;
  var_f3401a2195395d24 = bcdata.var_d3b395c218a23b64 ?? 0;
  var_c09eeec12b11a47 = bcdata.var_f4158cd86cd343a3 ?? 0;
  var_5b3eac5d3b856cef = 0;

  if(var_c09eeec12b11a47 > 0) {
    var_5b3eac5d3b856cef = randomfloat(var_c09eeec12b11a47 * 2) - var_c09eeec12b11a47;
  }

  trajectoryangle = (bcdata.var_21f6132b17047686 ?? 45) + var_5b3eac5d3b856cef;
  targetforward = launchheight * tan(trajectoryangle);
  var_4159891f0b5bc03 = [targetpos + ownerforward * 100, targetpos - ownerforward * 100, targetpos + ownerright * 100, targetpos - ownerright * 100, targetpos + (ownerforward + ownerright) * 100, targetpos + (ownerforward - ownerright) * 100, targetpos + (ownerright - ownerforward) * 100, targetpos + (-1 * ownerforward - ownerright) * 100];
  var_54454e7b516826d3 = vectorNormalize(var_4159891f0b5bc03[0] - targetpos);
  bestlaunchpos = targetpos + (0, 0, launchheight) - var_54454e7b516826d3 * targetforward;

  foreach(dirpos in var_4159891f0b5bc03) {
    direction = vectorNormalize(dirpos - targetpos);
    starttracepos = bestlaunchpos;

    if(var_f3401a2195395d24 > 0) {
      starttracepos = targetpos + (randomfloatrange(var_f3401a2195395d24 * -1, var_f3401a2195395d24), randomfloatrange(var_f3401a2195395d24 * -1, var_f3401a2195395d24), launchheight + randomfloatrange(var_f3401a2195395d24 * -1, var_f3401a2195395d24)) - direction * targetforward;
    } else {
      starttracepos = targetpos + (0, 0, launchheight) - direction * targetforward;
    }

    endtracepos = targetpos;
    traceresult = trace::ray_trace_passed(starttracepos, endtracepos, undefined, contents);

    if(!traceresult) {
      continue;
    }

    bestlaunchpos = starttracepos;
    break;
  }

  return bestlaunchpos;
}

function function_a5290a83a8945bc7(var_ff2c40cf5f0d3cc8, var_d0b84b2215b34610, var_2bfd178bc84d73d7, var_e563c7b55d6eb727, var_56aff40dfda39956) {
  randdist = randomint(var_d0b84b2215b34610);
  randangle = randomint(360);
  x = var_ff2c40cf5f0d3cc8[0] + randdist * cos(randangle);
  y = var_ff2c40cf5f0d3cc8[1] + randdist * sin(randangle);
  z = var_ff2c40cf5f0d3cc8[2];
  point = (x, y, z);

  if(var_2bfd178bc84d73d7) {
    point -= var_2bfd178bc84d73d7 * 100;
  }

  traceheightoffset = 10000;
  pointinfo = spawnStruct();
  contents = trace::create_default_contents(1);
  trace = trace::ray_trace(point + (0, 0, traceheightoffset), point - (0, 0, traceheightoffset), undefined, contents);

  if(trace["entity"]) {
    entity = trace["entity"];
    pointinfo.entityhit = entity;

    if(isflyingvehicle(entity) || isflyingkillstreak(entity)) {
      pointinfo.entityhittype = "flying";
    }
  }

  if(trace["position"]) {
    point = trace["position"];
  }

  pointinfo.point = point;
  return pointinfo;
}

function function_bcc5df59a81df112(streakinfo, markerorigin) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  bundle = streakinfo.bundle;
  typedata = level.var_b225cccaa9deeda2[streakinfo.streakname].typedata;
  bcdata = bundle.bcdata;
  soundalias = bcdata.var_f31147f9c92252fa;

  if(!bcdata.var_8978b3da2f859226 || !soundalias) {
    return;
  }

  if((typedata["LAUNCH_DELAY"] ?? 0) > 0) {
    wait typedata["LAUNCH_DELAY"];
  }

  if(isbrgamemode()) {
    var_aeeed24237ee293a = (markerorigin[0], markerorigin[1], 7000);
  } else {
    ownerforward = anglesToForward(self.angles);
    ownerright = anglestoright(self.angles);
    var_147ece74855f6277 = isPlayer(self) ? anglesToForward(self getplayerangles()) : ownerforward;
    launchpos = function_468008a118d00a0(markerorigin, var_147ece74855f6277, ownerforward, ownerright);
    soundpos = length2d(launchpos - self.origin) * vectornormalize2(launchpos - self.origin) * 2 + self.origin;
    var_aeeed24237ee293a = (soundpos[0], soundpos[1], 0);
  }

  playsoundatpos(var_aeeed24237ee293a, soundalias);
}

function private function_a2b0b5b0211fcbed(var_5207c09168cffe2d, var_6724e78afd1bec95) {
  bundle = self.streakinfo.bundle;

  switch (var_5207c09168cffe2d) {
    case 0:
      if(isDefined(self.minimapid)) {
        if(utility::issharedfuncdefined(#"game", #"returnobjectiveid")) {
          [[utility::getsharedfunc(#"game", #"returnobjectiveid")]](self.minimapid);
        }

        self.minimapid = undefined;
      }

      break;
    case 1:
      var_f920b37e2fe18c87 = istrue(bundle.bcdata.var_2873eb443747f37);
      namespace_9d8e359c3b1041e5::setmissileminimapvisiblesharedfunc(1);

      if(level.streakglobals.var_3feb5f5305e6fe83) {
        namespace_9d8e359c3b1041e5::function_bc3d11edade5004(bundle.var_77216bac95c39355);
        namespace_9d8e359c3b1041e5::function_2774ff2792a00056(bundle.var_4d7d4b6afc661107);
        namespace_9d8e359c3b1041e5::function_fe287412c2a2bb55(var_6724e78afd1bec95);
      }

      if(!var_f920b37e2fe18c87 && bundle.minimapicon) {
        namespace_9d8e359c3b1041e5::setmissileimpactminimapiconsharedfunc(bundle.minimapicon);
      }

      break;
    case 2:
      if(bundle.impacticon) {
        namespace_9d8e359c3b1041e5::setmissileminimapvisiblesharedfunc(1);
        namespace_9d8e359c3b1041e5::setmissileimpactminimapiconsharedfunc(bundle.impacticon);
      } else {
        namespace_9d8e359c3b1041e5::setmissileminimapvisiblesharedfunc(0);
      }

      if(isDefined(self.minimapid)) {
        if(utility::issharedfuncdefined(#"game", #"returnobjectiveid")) {
          [[utility::getsharedfunc(#"game", #"returnobjectiveid")]](self.minimapid);
        }

        self.minimapid = undefined;
      }

      break;
    default:
      assertmsg("<dev string:x24>" + var_5207c09168cffe2d + "<dev string:x38>");
      break;
  }
}

function function_1771588f8181f7a0(streakinfo, point) {
  markerorigin = streakinfo.targetoverride ? streakinfo.targetoverride : point;
  owner = self;
  bundle = streakinfo.bundle;
  marker = spawn("script_model", markerorigin);
  bcdata = bundle.bcdata;

  if(!marker) {
    script::demoforcesre("Unable to spawn bombardment marker [bombardment_common_createMarker] " + (point ?? "unknown origin "));
    return;
  }

  marker setModel(bcdata.var_b95c8452c15c87c8 ?? "ks_toma_strike_marker_mp");
  marker.objidnum = 0;

  if(utility::issharedfuncdefined(#"game", #"requestobjectiveid")) {
    marker.objidnum = [[utility::getsharedfunc(#"game", #"requestobjectiveid")]](99);
  }

  objidpoolmanager::function_e4d6a71507372662(marker.objidnum, 0);
  marker.icon = bcdata.var_c99efb61c6586628 ?? "hud_icon_killstreak_tomastrike";
  marker setotherent(owner);
  marker function_3341b600812a140f(marker.objidnum, marker.icon, owner, 50);
  marker thread function_a5427af0d3950699(streakinfo);
  return marker;
}

function function_3341b600812a140f(objid, icon, owner, offset) {
  objective_icon(objid, icon);
  objective_showtoplayersinmask(objid);
  objective_addclienttomask(objid, owner);
  objective_onentity(objid, self);
  objective_setzoffset(objid, offset);
  objective_setplayintro(objid, 0);
  objective_setplayoutro(objid, 0);
  objective_setbackground(objid, 1);

  if(level.teambased) {
    objective_setownerteam(objid, owner.team);
  } else {
    objective_setownerclient(objid, owner);
  }

  objective_state(objid, "current");
}

function function_a5427af0d3950699(streakinfo) {
  self endon(#"death");
  self setscriptablepartstate("target", "on", 0);
  self waittill(#"hash_6aa806a3a267001f", update);

  if(update == "attackStarted") {
    level waittill("bombardment_common_cleanup_" + streakinfo.id);
  } else {
    assert(update == "<dev string:x5b>");
  }

  if(self) {
    if(utility::issharedfuncdefined(#"game", #"returnobjectiveid")) {
      [[utility::getsharedfunc(#"game", #"returnobjectiveid")]](self.objidnum);
    }

    self delete();
  }
}

function function_176bdd47ddb8f721(launchangles, launchtimems, launchvelocity) {
  self endon(#"death");
  self endon(#"hash_f0d4a2ca833ee95c");
  stuckto = function_c7f6916e71ed3c6e();
  function_a2b0b5b0211fcbed(2);
  wait 0.05;
  gravityaccel = -1 * getdvarfloat(@ "bg_gravity", 800);
  traveltime = (gettime() - launchtimems) / 1000;
  impactvelocity = launchvelocity + (0, 0, gravityaccel * traveltime);
  function_c1c0787d4a23aa9a(stuckto, launchangles, impactvelocity);
  self notify(#"hash_7419a6ae62fb730b");
}

function function_9fd3888397277bbc() {
  self endon(#"hash_67f9d59cdcb60bfe");
  self endon(#"death");
  self endon(#"hash_7419a6ae62fb730b");
  owner = self.owner;
  owner waittill(#"disconnect");

  if(self.killcament) {
    self.killcament delete();
  }

  namespace_9d8e359c3b1041e5::setmissileminimapvisiblesharedfunc(0);
  thread function_63b50cece9e5a19f(self.origin);
  self notify(#"hash_f0d4a2ca833ee95c");
}

function function_dd53caa4a975fb5b() {
  self endon(#"death");
  owner = self.owner;
  owner endon(#"disconnect");

  while(true) {
    if(owner.ksempd) {
      self notify(#"hash_67f9d59cdcb60bfe");

      if(self.killcament) {
        self.killcament delete();
      }

      namespace_9d8e359c3b1041e5::setmissileminimapvisiblesharedfunc(0);
      thread function_63b50cece9e5a19f(self.origin);
      self notify(#"hash_f0d4a2ca833ee95c");
      break;
    }

    waitframe();
  }
}

function watchgameend(id, streakinfo) {
  level endon("bombardment_common_cleanup_" + id);
  level waittill(#"game_ended");

  if(self && streakinfo) {
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"hash_bf17c172d25e8b3d"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      self[[var_32dbca3143d9c4a5]](streakinfo);
    }
  }
}

function function_c52ffc3fb256232a(id, streakinfo) {
  level endon(#"game_ended");
  level thread function_4ca9be75bed0f788("disconnect", id, self);
  level thread function_4ca9be75bed0f788("bombardment_common_finished_" + id, id);
  level waittill("bombardment_common_cleanup_" + id);
  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: streakinfo
  });

  if(self) {
    namespace_9d8e359c3b1041e5::recordkillstreakendstatssharedfunc(streakinfo);
  }

  level.var_b225cccaa9deeda2[streakinfo.streakname].var_e84c5a3186b6a20[id] = undefined;
}

function function_4ca9be75bed0f788(actionnotify, id, player) {
  level endon("bombardment_common_cleanup_" + id);
  notifyobject = level;

  if(player) {
    notifyobject = player;
  }

  notifyobject waittill(actionnotify);
  level notify("bombardment_common_cleanup_" + id);
}

function function_2bb2540764ac76b6(streakinfo) {
  self notify(#"hash_8c081f5bfce7c32b");
  self endon(#"hash_8c081f5bfce7c32b");
  self endon(#"hash_b29435a3a44b69f0");
  utility::waittill_any_ents(self, "death", self, "disconnect", self, "weapon_change", level, "game_ended");

  foreach(marker in streakinfo.markers) {
    marker notify(#"hash_6aa806a3a267001f", "killstreak_cancelled");
  }
}

function private function_a7e326714b4bb072(streakinfo) {
  return streakinfo.bundle.bcdata.var_586e222343351f53 ?? "ks_toma_strike_cluster_mp";
}

function function_657c2f1e80911e3d(origin, angles, stuckto, owner, starttime, streakinfo) {
  ent = spawn("script_model", origin);
  ent.angles = angles;
  ent.stuckto = stuckto;
  ent.owner = owner;
  ent.starttime = starttime;
  ent.streakinfo = streakinfo;
  var_87b039c5e0eb294b = function_a7e326714b4bb072(streakinfo);
  ent setModel(var_87b039c5e0eb294b);

  if(owner) {
    ent setotherent(owner);
    ent setentityowner(owner);
  }

  if(stuckto && (!isagent(stuckto) || isalive(stuckto))) {
    ent linkTo(stuckto);
  }

  return ent;
}

function function_d99b1d41d92d1611() {
  self endon(#"death");
  self.owner endon(#"disconnect");
  self.owner endon(#"joined_team");

  if(self.stuckto) {
    self.stuckto endon(#"death");
  }

  while(gettime() < self.starttime) {
    waitframe();
  }

  thread function_45503d9d28fd613a();
}

function function_45503d9d28fd613a() {
  self setscriptablepartstate("explode", "active", 0);
  wait 1;
  self delete();
}

function function_c40891c366effea6(up, right) {
  forward = vectorNormalize(vectorcross(up, right));
  right = vectorcross(forward, up);
  return axistoangles(forward, right, up);
}

function function_6ab742be89681d41(up, forward) {
  right = vectorNormalize(vectorcross(forward, up));
  forward = vectorcross(up, right);
  return axistoangles(forward, right, up);
}

function isflyingvehicle(entity) {
  return entity vehicle::get_ref() && entity vehicle::can_fly();
}

function isflyingkillstreak(entity) {
  return entity.streakinfo && entity.sentientpool == "Killstreak_Air";
}

function function_24e8eb9d606a07fc(omnvar, value) {
  if(self function_5c766d1d0140b86(omnvar)) {
    self setclientomnvar(omnvar, value);
  }
}