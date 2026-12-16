/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\killstreaks\loitering_munition.gsc
******************************************************/

#using scripts\mp\killstreaks\killstreakdeploy.gsc;
#using scripts\common\functionals_utility.gsc;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\vehicle_tracking;
#using scripts\killstreaks\killstreak_shared;
#using scripts\mp\hostmigration;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\weapon_utility;

#namespace loitering_munition;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(getxhash("loitering_munition"), &init);
}

function private init() {
  if(utility::issharedfuncdefined(#"killstreak", #"registerkillstreak")) {
    [[utility::getsharedfunc(#"killstreak", #"registerkillstreak")]]("loitering_munition", &function_957ab293ec8179d6);
  }

  if(utility::issharedfuncdefined(#"loitering_munition", #"init")) {
    [[utility::getsharedfunc(#"loitering_munition", #"init")]]();
  }

  function_d56a7d551f56fe12();
  function_605f3d269f61f41c();
  loitering_munition_initdvars();
}

function function_d56a7d551f56fe12() {
  level.var_e67e3fc26b20037f = [];
  level.var_68754642d6058ca8 = 0;

  foreach(teamname in level.teamnamelist) {
    level.var_58210bac08f9ff6b[teamname] = 0;
  }
}

function function_605f3d269f61f41c() {
  game["dialog"]["loitering_munition" + "_use"] = "killstreak_remote_operator" + "_request_response";
  game["dialog"]["loitering_munition" + "_leave"] = "killstreak_remote_operator" + "_leave";
  game["dialog"]["loitering_munition" + "_crash"] = "killstreak_remote_operator" + "_crash";
  game["dialog"]["loitering_munition" + "_confirm"] = "killstreak_remote_operator" + "_confirm_general";
}

function loitering_munition_initdvars() {
  setdvarifuninitialized(@ "hash_63717c2d49096cc0", 0);
  setdvarifuninitialized(@ "hash_ebfeaea6f20a1405", 30);
  setdvarifuninitialized(@ "hash_172e95433cf0b88e", 350);
  setdvarifuninitialized(@ "hash_cf8d560a06e3c99a", 12);
  setdvarifuninitialized(@ "hash_c7de055e8594d50d", 5);
  setdvarifuninitialized(@ "hash_78f9a29ffb7613a4", 6);
  setdvarifuninitialized(@ "hash_58038edaa16cb940", 10000);
  setdvarifuninitialized(@ "hash_9b0622c0db71da50", 5500);
  setdvarifuninitialized(@ "hash_d24a6beafc09520d", 3000);
  setdvarifuninitialized(@ "hash_d19ff3129783aaaa", 500);
  setdvarifuninitialized(@ "hash_eb1b674b807cfef7", 65);
  setdvarifuninitialized(@ "hash_8a2477633227e955", 12);
  setdvarifuninitialized(@ "hash_370e4d3dc0144183", 20);
  setdvarifuninitialized(@ "hash_42b452745ffc05e8", 10);
  setdvarifuninitialized(@ "hash_ef3d77b4896f28bd", 20);
  setdvarifuninitialized(@ "hash_c636877e41fa349a", 5000);
  setdvarifuninitialized(@ "hash_27c3395ed27ae0da", 1);
}

function function_43de8d70a773bb9d(streakinfo) {
  if(utility::issharedfuncdefined(#"killstreak", #"hash_bc456c37cf700436")) {
    self[[utility::getsharedfunc(#"killstreak", #"hash_bc456c37cf700436")]](undefined, undefined, undefined, undefined, streakinfo);
  }

  return true;
}

function function_957ab293ec8179d6(streakinfo = killstreak_utility::createstreakinfo("loitering_munition", self)) {
  return function_d4e4bbff9f8f22f7(streakinfo);
}

function function_d4e4bbff9f8f22f7(streakinfo) {
  team = self.team;

  if(!vehicle_tracking::reserve_vehicle()) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      [[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/air_space_too_crowded");
    }

    return false;
  }

  result = function_c5da0ac09e276335(streakinfo);

  if(!result) {
    vehicle_tracking::function_4f76f5b4541acef1();
    return false;
  }

  self notify(#"munitions_used", "loitering_munition");
  return true;
}

function function_c5da0ac09e276335(streakinfo) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  if(isPlayer(self)) {
    deployresult = killstreakdeploy::streakdeploy_doweaponswitchdeploy(streakinfo, makeweapon("ks_remote_map_mp"), 1, &function_43de8d70a773bb9d);
  } else {
    deployresult = 1;
  }

  if(!deployresult) {
    return false;
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      return false;
    }
  }

  mappointinfo = undefined;

  if(isPlayer(self)) {
    if(utility::issharedfuncdefined(#"killstreak", #"getselectmappoint")) {
      mappointinfo = self[[utility::getsharedfunc(#"killstreak", #"getselectmappoint")]](streakinfo, 1);
    }
  } else if(isDefined(self.enemy)) {
    mappointinfo = self.enemy.origin;
  } else {
    var_5d89fa96b0b17c11 = self.origin;
  }

  streakinfo.owner notify(#"hash_b8b190e04baa9b1a", streakinfo.streakname);

  if(!isDefined(mappointinfo)) {
    return false;
  }

  streakinfo notify(#"killstreak_finished_with_deploy_weapon");
  loitering_munition = function_8a695b1440d88fcd(streakinfo, mappointinfo);

  if(!isDefined(loitering_munition)) {
    return false;
  }

  maxrolldegrees = getdvarint(@ "hash_eb1b674b807cfef7");
  maxyawdiff = getdvarint(@ "hash_8a2477633227e955");
  var_145553ccdeeee4fe = getdvarint(@ "hash_370e4d3dc0144183");
  var_b2408d5d438efa81 = getdvarint(@ "hash_42b452745ffc05e8");
  var_22c1b97edc05d826 = getdvarint(@ "hash_ef3d77b4896f28bd");
  loitering_munition thread functionals_utility::function_d858d002df0a2feb(maxrolldegrees, maxyawdiff);
  loitering_munition thread functionals_utility::function_3d1c0cb00ce4d44e(var_145553ccdeeee4fe, var_b2408d5d438efa81, var_22c1b97edc05d826);
  loitering_munition thread function_500240d89154b058(streakinfo);

  if(isPlayer(self)) {
    var_65934120c2efeb81 = undefined;

    if(utility::issharedfuncdefined(#"sound", #"playkillstreakdeploydialog")) {
      self[[utility::getsharedfunc(#"sound", #"playkillstreakdeploydialog")]](streakinfo.streakname);
      var_65934120c2efeb81 = 2;
    }

    thread killstreak_utility::playkillstreaktacomdialog(streakinfo, "loitering_munition" + "_use", #"use", 1, var_65934120c2efeb81);
    utility::trycall(level.matchdata_logkillstreakevent, "loitering_munition", self.origin);

    if(utility::issharedfuncdefined(#"hud", #"teamplayercardsplash")) {
      self thread[[utility::getsharedfunc(#"hud", #"teamplayercardsplash")]]("used_" + "loitering_munition", self);
    }
  }

  return true;
}

function function_8a695b1440d88fcd(streakinfo, mappointinfo) {
  bundle = level.streakglobals.streakbundles["loitering_munition"];

  if(isarray(mappointinfo)) {
    maplocation = mappointinfo[0].location;
  } else {
    maplocation = mappointinfo;
  }

  droneflyheight = getdvarint(@ "hash_9b0622c0db71da50");
  var_829ce96d976e6260 = getdvarint(@ "hash_58038edaa16cb940");
  var_64b3e2d65406e6d4 = getdvarint(@ "hash_d24a6beafc09520d");
  spawnpathstart = (maplocation[0], maplocation[1], droneflyheight) + (var_64b3e2d65406e6d4, 0, 0) + (0, var_829ce96d976e6260, 0);
  var_31d8b3bf9617534c = bundle.loitering_model;
  loitering_munition = spawn("script_model", spawnpathstart + (0, 0, droneflyheight));

  if(!isDefined(loitering_munition)) {
    return;
  }

  vehicle_tracking::function_4f76f5b4541acef1();
  loitering_munition setModel(var_31d8b3bf9617534c);
  loitering_munition.owner = self;
  loitering_munition.team = self.team;
  loitering_munition.health = 999999;
  loitering_munition.maxhealth = bundle.maxhealth;
  loitering_munition.currenthealth = loitering_munition.maxhealth;
  loitering_munition.streakinfo = streakinfo;
  loitering_munition.streakname = streakinfo.streakname;
  loitering_munition.entrylocation = loitering_munition.origin;
  loitering_munition.maplocation = maplocation;
  loitering_munition setscriptablepartstate("blinking_lights", "on", 0);
  loitering_munition setscriptablepartstate("thrusters", "active", 0);
  loitering_munition setscriptablepartstate("contrails", "on", 0);
  loitering_munition.killcament = spawn("script_model", loitering_munition gettagorigin("tag_turret"));
  loitering_munition.killcament linkTo(loitering_munition, "tag_origin", (-500, 0, 500), (0, 0, 0));
  level.var_e67e3fc26b20037f[level.var_e67e3fc26b20037f.size] = loitering_munition;

  if(utility::issharedfuncdefined(#"killstreak", #"addtoactivekillstreaklist")) {
    loitering_munition[[utility::getsharedfunc(#"killstreak", #"addtoactivekillstreaklist")]](streakinfo.streakname, "Killstreak_Air", self, 0, 1, 100);
  }

  if(utility::issharedfuncdefined(#"game", #"createobjective")) {
    loitering_munition.minimapid = loitering_munition[[utility::getsharedfunc(#"game", #"createobjective")]](bundle.minimapicon, loitering_munition.team, 1, 1, 1);
  }

  loitering_munition.centerpos = (maplocation[0], maplocation[1], droneflyheight);
  loitering_munition.startpos = loitering_munition.centerpos + (var_64b3e2d65406e6d4, 0, 0);
  heightent = killstreak_utility::getkillstreakairstrikeheightent();
  var_7ffb14c30031ead7 = 0;

  if(isDefined(heightent)) {
    var_7ffb14c30031ead7 = heightent.origin[2] + 750;
  }

  loitering_munition.flyheight = droneflyheight;
  loitering_munition.attackheight = var_7ffb14c30031ead7;

  if(utility::issharedfuncdefined(#"damage", #"monitordamage")) {
    loitering_munition thread[[utility::getsharedfunc(#"damage", #"monitordamage")]](loitering_munition.maxhealth, "hitequip", &functionals_utility::function_ad25ac41d09f37d6, &function_532a6710d12c41e8, 0);
  }

  loitering_munition functionals_utility::function_f9c3bc385df6f245(streakinfo, undefined, &function_c91113d7acbd63fc);
  return loitering_munition;
}

function function_500240d89154b058(streakinfo) {
  var_e298dcb55f5403ca = getdvarint(@ "hash_c7de055e8594d50d");
  self moveTo(self.startpos, var_e298dcb55f5403ca, var_e298dcb55f5403ca * 0.1, 2);
  self setscriptablepartstate("movement_sfx", "enter", 0);
  wait var_e298dcb55f5403ca;
  thread function_7e645099be2d53f7(streakinfo);
}

function function_7e645099be2d53f7(streakinfo) {
  level endon(#"game_ended");
  bundle = level.streakglobals.streakbundles["loitering_munition"];
  flyvelocity = getdvarint(@ "hash_d19ff3129783aaaa");
  thread function_6bb84ae03a6f618c(self.centerpos, self.startpos, flyvelocity);

  if(isPlayer(self.owner)) {
    thread function_dc3f619b537b6835();
  } else {
    if(issubstr(self.owner.agent_type, "maestro")) {
      if(isDefined(level.exgm.bossparameters["Maestro"].warlordparameters)) {
        params = level.exgm.bossparameters["Maestro"].warlordparameters;
      }

      thread utility::callsharedfunc(#"hash_6b0e700732f1c210", #"hash_8831cca9f0d4f49a", self);
    }

    thread function_743666cbb005a42f(params);
  }

  thread function_b0148face03c2127();
  thread function_3877444a813573cd();

  if(isPlayer(self.owner)) {
    var_2e55317d0b223a64 = bundle.loitering_lifetime;
    thread function_a2fbcfda42ddabb9(var_2e55317d0b223a64, streakinfo);
  }

  thread function_9d7bb7df3dc53b69();

  if(utility::issharedfuncdefined(#"flares", #"hash_c8c23ade5da7f4bb")) {
    self thread[[utility::getsharedfunc(#"flares", #"hash_c8c23ade5da7f4bb")]](&function_3b702946b971f66a);
  }
}

function function_6bb84ae03a6f618c(centerpos, startpos, flyvelocity) {
  self notify(#"hash_ca59c633a924494c");
  self endon(#"death");
  self endon(#"hash_ca59c633a924494c");
  self endon(#"hash_e1984df46a17d425");
  self endon(#"hash_ed0e5ef4a9f9911d");
  self endon(#"hash_4444b319be1f4ae");
  level endon(#"game_ended");
  anglevector = centerpos - startpos;
  flyradius = distance(startpos, centerpos);
  totaltime = float(6.28 * flyradius / flyvelocity) * 1000;
  starttime = gettime();
  startangle = 0;
  endangle = -180;

  while(true) {
    timepassed = gettime() - starttime;
    assert(totaltime > 0);
    fraction = min(timepassed / totaltime, 1);
    var_a5339e30ffa145c1 = math::angle_lerp(startangle, endangle, fraction);
    newvector = rotatevector(anglevector, (0, var_a5339e30ffa145c1, 0));
    newpos = centerpos - newvector;
    self.origin = newpos;

    if(fraction == 1) {
      starttime = gettime();
      anglevector = newvector;
    }

    waitframe();
  }
}

function function_b0148face03c2127() {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  level endon(#"game_ended");
  var_f6c0cacea329205a = self.owner;
  bundle = level.streakglobals.streakbundles["loitering_munition"];

  if(isPlayer(var_f6c0cacea329205a)) {
    var_f6c0cacea329205a thread function_148281622d28f946();
    var_f6c0cacea329205a notifyonplayercommand("loitering_munition_trigger", "+loitering_munition_trigger");
  }

  self.missilefireside = undefined;
  armdelay = getdvarint(@ "hash_27c3395ed27ae0da");
  wait armdelay;

  if(isPlayer(var_f6c0cacea329205a)) {
    isusinggamepad = self.owner utility::is_player_gamepad_enabled();
    hintref = &"killstreaks_hints/loitering_munition_kbm_hint";

    if(isusinggamepad) {
      hintref = &"killstreaks_hints/loitering_munition_controller_hint";
    }

    killstreak_utility::function_92b58f17af03198f(self.streakinfo.streakname, self.owner, hintref, #"fire_rockets", 1);
    self.useobj setuseholdduration(250);
    self.useobj setCursorHint("HINT_NOICON");
    thread function_1c50bbac63b0449f();
  }

  while(true) {
    var_f6c0cacea329205a waittill(#"loitering_munition_trigger");

    if(!self.ismoving) {
      if(isPlayer(var_f6c0cacea329205a)) {
        killstreak_utility::function_bea4bda17e40ffb0(self.owner, self.useobj);
      }

      thread function_70585159b44b7822();
      break;
    }
  }

  var_f6c0cacea329205a notifyonplayercommandremove("loitering_munition_trigger", "+loitering_munition_trigger");
}

function function_148281622d28f946() {
  self endon(#"hash_728e829c24e4b2e6");
  self notifyonplayercommand("LStickPress", "+breath_sprint");
  self notifyonplayercommand("LStickPress", "+actionslot 1");
  self notifyonplayercommand("RStickPress", "+melee_zoom");
  self notifyonplayercommand("RStickPress", "+stance");
  self.var_1906a23cf32fd44 = 0;
  self.var_a624e16b103c8a0e = 0;
  thread function_8b5dcc3603d09dce();
  thread function_a61ad0b8a266ed44();

  while(true) {
    if(self.var_1906a23cf32fd44 && self.var_a624e16b103c8a0e) {
      self notify(#"loitering_munition_trigger");
    }

    waitframe();
  }
}

function function_8b5dcc3603d09dce() {
  while(true) {
    self waittill(#"LStickPress");
    self.var_1906a23cf32fd44 = 1;
    wait 0.1;
    self.var_1906a23cf32fd44 = 0;
    waitframe();
  }
}

function function_a61ad0b8a266ed44() {
  while(true) {
    self waittill(#"RStickPress");
    self.var_a624e16b103c8a0e = 1;
    wait 0.1;
    self.var_a624e16b103c8a0e = 0;
    waitframe();
  }
}

function function_743666cbb005a42f(ai_params) {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  level endon(#"game_ended");

  while(true) {
    while(!isDefined(self.owner.enemy)) {
      wait 2;
    }

    thread function_2589679550bf4422(1, self.owner.enemy, ai_params);
    delay = ai_params.var_a01ad51c6e1300cc;
    wait delay;
  }
}

function function_70585159b44b7822() {
  self notify(#"hash_728e829c24e4b2e6");
  bundle = level.streakglobals.streakbundles["loitering_munition"];
  totalswoops = bundle.var_ecb4e125a485c98e;
  var_846c26da3fd829e = bundle.loitering_wavedelay;

  for(var_2f326a3aa6de9f56 = 0; var_2f326a3aa6de9f56 < totalswoops; var_2f326a3aa6de9f56++) {
    self playsoundonmovingent("kls_loitering_munition_dive");
    thread function_2589679550bf4422(1);
    function_65d972fe6405a8a6();
    flyvelocity = getdvarint(@ "hash_d19ff3129783aaaa");
    self.startpos = self.origin;
    thread function_6bb84ae03a6f618c(self.centerpos, self.startpos, flyvelocity);
    wait var_846c26da3fd829e;
  }

  function_c6510cae9300ffce(1);
}

function function_65d972fe6405a8a6() {
  self notify(#"hash_e1984df46a17d425");
  divestartposition = self.origin;
  diveheight = 3250;
  heightent = killstreak_utility::getkillstreakairstrikeheightent();

  if(isDefined(heightent)) {
    diveheight = heightent.origin[2];
  }

  var_ef3316123f0ae9b2 = (self.centerpos[0], self.centerpos[1], diveheight);
  circlemidpoint = divestartposition - (divestartposition - var_ef3316123f0ae9b2) / 2;
  divetime = getdvarint(@ "hash_c636877e41fa349a");
  var_bc823ebf842c9958 = divetime / 2;
  elapsedtime = 0;
  var_c6326e28dd478523 = 1.6;
  var_3e8e8cb2ba9f9225 = 1.6;
  divestarttime = gettime();

  while(elapsedtime < divetime) {
    elapsedtime = gettime() - divestarttime;
    var_851ad60162111176 = 0;

    if(elapsedtime < var_bc823ebf842c9958) {
      var_851ad60162111176 = elapsedtime / var_bc823ebf842c9958;
      verticalcomponent = vectorlerp(divestartposition, var_ef3316123f0ae9b2, easepower(var_851ad60162111176, var_c6326e28dd478523, 1, 0));
    } else {
      var_851ad60162111176 = (elapsedtime - var_bc823ebf842c9958) / var_bc823ebf842c9958;
      verticalcomponent = vectorlerp(var_ef3316123f0ae9b2, divestartposition, easepower(var_851ad60162111176, var_c6326e28dd478523, 1, 1));
    }

    var_f5d5979768e60b44 = easepower(elapsedtime / divetime, var_3e8e8cb2ba9f9225, 1, 1);
    circleangles = (0, math::lerp(360, 0, var_f5d5979768e60b44), 0);
    anglevector = divestartposition - circlemidpoint;
    circlecomponent = circlemidpoint + rotatevector(anglevector, circleangles);
    self.origin = (circlecomponent[0], circlecomponent[1], verticalcomponent[2]);
    waitframe();
  }
}

function function_2589679550bf4422(delaytime, targetoverride, ai_params) {
  bundle = level.streakglobals.streakbundles["loitering_munition"];
  var_8185723ccaf73fcf = bundle.var_67826a300520b881;
  var_16c10b17e4f1d47e = bundle.var_ed12d2351e771de7;
  missileradius = bundle.var_c612b6b48a6b5e9e;
  var_23ccba0f6f1d048d = 3;

  if(isDefined(delaytime)) {
    wait delaytime;
  }

  if(isDefined(self.owner) && !isPlayer(self.owner)) {
    if(isDefined(ai_params)) {
      var_8185723ccaf73fcf = ai_params.var_2be99f60b29a6504;
      var_16c10b17e4f1d47e = ai_params.var_44ec90a21f025837;
      missileradius = ai_params.var_cf057f294d9cf683;
      var_23ccba0f6f1d048d = ai_params.var_ba2d734e8ba59472;
    }
  }

  var_b7f9287b2724c282 = ceil(float(var_8185723ccaf73fcf - 1) / float(var_23ccba0f6f1d048d));
  var_5e544bc74ea52480 = missileradius / var_b7f9287b2724c282;
  radiusbuffer = var_5e544bc74ea52480 * 0.2;
  var_8cbfd47876fa06b0 = 360 / var_23ccba0f6f1d048d;
  anglebuffer = var_8cbfd47876fa06b0 * 0.2;
  thread function_c365cbb41b36a210(radiusbuffer, var_5e544bc74ea52480 - radiusbuffer, 0, 360, targetoverride);
  hostmigration::function_e4966571d4968fe9(var_16c10b17e4f1d47e);

  for(var_cbe448d097443768 = 1; var_cbe448d097443768 < var_b7f9287b2724c282; var_cbe448d097443768++) {
    var_45819821a5d6d5e1 = var_cbe448d097443768 * var_5e544bc74ea52480 + radiusbuffer;
    var_880ed7483b440364 = var_45819821a5d6d5e1 + var_5e544bc74ea52480 - radiusbuffer;
    var_19ae16b8055009af = min(var_23ccba0f6f1d048d, var_8185723ccaf73fcf - 1 - (var_cbe448d097443768 - 1) * var_23ccba0f6f1d048d);

    for(var_c7d4161e0dd4f81 = 0; var_c7d4161e0dd4f81 < var_19ae16b8055009af; var_c7d4161e0dd4f81++) {
      startangle = var_c7d4161e0dd4f81 * var_8cbfd47876fa06b0 + anglebuffer;
      endangle = (var_c7d4161e0dd4f81 + 1) * var_8cbfd47876fa06b0 - anglebuffer;
      thread function_c365cbb41b36a210(var_45819821a5d6d5e1, var_880ed7483b440364, startangle, endangle, targetoverride, var_c7d4161e0dd4f81);
      hostmigration::function_e4966571d4968fe9(var_16c10b17e4f1d47e);
    }
  }
}

function function_c365cbb41b36a210(startradius, endradius, startangle, endangle, targetoverride, missilenum) {
  randomradius = randomintrange(int(startradius), int(endradius));
  randomangle = (0, randomintrange(int(startangle), int(endangle)), 0);

  if(isDefined(targetoverride)) {
    if(isvector(targetoverride)) {
      radiuscenter = targetoverride;
    } else if(isDefined(targetoverride.origin)) {
      radiuscenter = targetoverride.origin;
    } else {
      var_d8d7fe4c5acbd0a5 = self.centerpos;
    }
  } else {
    radiuscenter = self.centerpos;
  }

  anglevector = (randomradius, 0, 0);
  anglevector = rotatevector(anglevector, randomangle);
  targetvector = radiuscenter + anglevector;
  targetvector = (targetvector[0], targetvector[1], 0);

  if(!isDefined(missilenum)) {
    missilenum = 1;
  }

  index = missilenum % 4 + 1;
  self setscriptablepartstate("fire_missile_" + index, "off", 0);
  self setscriptablepartstate("fire_missile_" + index, "on", 0);
  thread function_fded4e8b67732d83(targetvector);
}

function function_fded4e8b67732d83(targetlocation) {
  bundle = level.streakglobals.streakbundles["loitering_munition"];
  firedirection = vectorNormalize(targetlocation - self.origin);
  missilestart = self.origin + firedirection * 250;
  missile_ref = bundle.loitering_missileweapon;
  missile = weapon_utility::_magicbullet(makeweapon(missile_ref), missilestart, targetlocation, self.owner);
  missile.streakinfo = self.streakinfo;
  missile playsoundonmovingent("kls_loitering_munition_proj_travel");
  missile.killcament = spawn("script_model", missile.origin);
  missile.killcament linkTo(missile, "tag_origin", (-100, 0, 500), (0, 0, 0));
  missile.killcament thread function_91e4ff043c3f0395(targetlocation, missile.angles);
  missile thread function_5e3e79e179eef44b(targetlocation);
  missile thread function_190fb42927eecb16(self.owner);
  self notify(#"hash_a6a7db93ab9e51b0", missile);
  debugactive = getdvarint(@ "hash_63717c2d49096cc0");

  debugduration = getdvarint(@ "hash_ebfeaea6f20a1405");

  if(debugactive) {
    line(missilestart, targetlocation, (255, 0, 0), 1, 0, debugduration);
  }
}

function function_5e3e79e179eef44b(missiletargetpos) {
  level endon(#"game_ended");
  hostmigration::function_e4966571d4968fe9(0.05);

  if(isDefined(self)) {
    self missile_settargetpos(missiletargetpos);
  }
}

function function_190fb42927eecb16(owner) {
  owner endon(#"disconnect");
  level endon(#"game_ended");
  self waittill(#"explode", position);
  owner notify(#"hash_1d549d1ced46afba", position);

  if(utility::issharedfuncdefined(#"spawn", #"addspawninfluencer")) {
    [[utility::getsharedfunc(#"spawn", #"addspawninfluencer")]](#"hash_eafb9a6b88def4ca", position, owner.team, owner);
  }
}

function function_91e4ff043c3f0395(impactlocation, missileangles) {
  self endon(#"death");
  hostmigration::function_e4966571d4968fe9(2);
  self unlink();
  self moveTo(impactlocation - anglesToForward(missileangles) * 750, 6);
  hostmigration::function_e4966571d4968fe9(7);
  self delete();
}

function function_20b25faff3a87c1a(missileindex) {
  self endon(#"death");
  level endon(#"game_ended");
  self setscriptablepartstate("fire_missile_" + missileindex, "on", 0);
  hostmigration::function_e4966571d4968fe9(1);
  self setscriptablepartstate("fire_missile_" + missileindex, "off", 0);
}

function function_3b702946b971f66a(player, missileteam, missiletarget, fxtagoverride) {
  self endon(#"death");
  missiletarget endon(#"death");
  missiletarget endon(#"crashing");
  level endon(#"game_ended");

  while(true) {
    if(!isDefined(missiletarget)) {
      break;
    }

    center = missiletarget getpointinbounds(0, 0, 0);
    curdist = distance(self.origin, center);

    if(curdist < 4000 && missiletarget.flaresreservecount > 0) {
      if(utility::issharedfuncdefined(#"flares", #"reducereserves")) {
        [[utility::getsharedfunc(#"flares", #"reducereserves")]](missiletarget);
      }

      if(utility::issharedfuncdefined(#"flares", #"playfx")) {
        missiletarget thread[[utility::getsharedfunc(#"flares", #"playfx")]]("jet_flares", fxtagoverride);
      }

      newtarget = undefined;

      if(utility::issharedfuncdefined(#"flares", #"deploy")) {
        newtarget = missiletarget[[utility::getsharedfunc(#"flares", #"deploy")]]();
      }

      self missile_settargetEnt(newtarget);
      self notify(#"missile_pairedwithflare");
      return;
    }

    waitframe();
  }
}

function function_1c50bbac63b0449f() {
  self endon(#"death");
  self endon(#"leaving");
  level endon(#"game_ended");

  while(isDefined(self.useobj)) {
    timeused = 0;
    self.useobj waittill(#"trigger", player);

    if(player utility::isusingremote()) {
      continue;
    }

    self setscriptablepartstate("thrusters", "active", 0);

    debugon = getdvarint(@ "hash_63717c2d49096cc0");

    if(debugon) {
      player iprintlnbold("<dev string:x24>");
    }

    if(isDefined(player)) {
      goalposition = (player.origin[0], player.origin[1], self.origin[2]);
      thread function_24baea74a7948130(goalposition);
    }
  }
}

function function_24baea74a7948130(targetpos) {
  self notify(#"hash_4444b319be1f4ae");
  self.ismoving = 1;
  killstreak_utility::function_bea4bda17e40ffb0(self.owner, self.useobj);
  flyradius = getdvarfloat(@ "hash_d24a6beafc09520d");
  flyvelocity = getdvarfloat(@ "hash_d19ff3129783aaaa");
  movestartpos = self.origin;
  self.centerpos = targetpos;
  self.startpos = self.centerpos + vectorNormalize(movestartpos - self.centerpos) * flyradius;
  movedistance = distance(targetpos, movestartpos);
  movetime = movedistance / flyvelocity;
  self moveTo(self.startpos, movetime);
  wait movetime;
  self.ismoving = 0;
  killstreak_utility::function_c463ddccb4054cc2(self.owner);
  thread function_6bb84ae03a6f618c(self.centerpos, self.startpos, flyvelocity);
}

function function_a2fbcfda42ddabb9(lifetime, streakinfo) {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  level endon(#"game_ended");
  hostmigration::function_e4966571d4968fe9(lifetime);
  killstreak_utility::playkillstreaktacomdialog(streakinfo, "loitering_munition" + "_leave", #"leave", 1);
  thread function_c6510cae9300ffce(0);
}

function function_3877444a813573cd() {
  self endon(#"death");
  level waittill(#"game_ended");

  if(self.owner && self.streakinfo) {
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"hash_bf17c172d25e8b3d"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      self.owner[[var_32dbca3143d9c4a5]](self.streakinfo);
    }
  }
}

function function_dc3f619b537b6835() {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  level endon(#"game_ended");
  thread function_49c511c9058145cf("disconnect");
  thread function_49c511c9058145cf("joined_team");
}

function function_49c511c9058145cf(notifymsg) {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  level endon(#"game_ended");
  self.owner waittill(notifymsg);
  thread function_c6510cae9300ffce(0);
}

function function_c6510cae9300ffce(hastriggered) {
  bundle = level.streakglobals.streakbundles["loitering_munition"];

  if(!hastriggered && bundle.var_625b89d9d3f280b8) {
    function_65d972fe6405a8a6();
  }

  self notify(#"hash_ed0e5ef4a9f9911d");
  var_4491de27d1c08ea9 = getdvarint(@ "hash_78f9a29ffb7613a4");
  exitlocation = self.origin + anglesToForward(self.angles) * 10000;
  self moveTo(exitlocation, var_4491de27d1c08ea9, 1);
  self setscriptablepartstate("movement_sfx", "exit", 0);
  wait var_4491de27d1c08ea9;
  function_71a107ee343705ad(0);
}

function function_9d7bb7df3dc53b69() {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  level endon(#"game_ended");
  thread function_d6ef9393da59924e();
  self setscriptablepartstate("thrusters", "idle", 0);
}

function function_532a6710d12c41e8(data) {
  if(!isDefined(self.currenthealth)) {
    self.currenthealth = self.maxhealth;
  }

  modifieddamage = functionals_utility::function_898d3f72878ce082(data);
  self.currenthealth -= modifieddamage;
  killstreak_utility::killstreak_updatedamagestate(self.currenthealth);
  return modifieddamage;
}

function function_401cb5584cbb2605() {
  self setscriptablepartstate("body_damage_light", "on");
}

function function_462a5622d64fe4b6() {
  self setscriptablepartstate("body_damage_medium", "on");
}

function function_11629912ef9c63f4() {
  self setscriptablepartstate("body_damage_heavy", "on");
}

function function_d6ef9393da59924e() {
  self endon(#"death");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"missile_fire", projectile);
    projectile.streakinfo = self.streakinfo;
    projectile.killcament = self.killcament;
  }
}

function function_c91113d7acbd63fc() {
  self notify(#"explode");
  self setscriptablepartstate("explode", "on", 0);
  wait 0.35;
  thread function_71a107ee343705ad(1);
}

function function_71a107ee343705ad(wasdestroyed) {
  if(isDefined(self.killcament)) {
    self.killcament delete();
  }

  self setscriptablepartstate("blinking_lights", "off", 0);
  self setscriptablepartstate("thrusters", "off", 0);
  var_f6c0cacea329205a = self.owner;
  var_f6c0cacea329205a notifyonplayercommandremove("LStickPress", "+breath_sprint");
  var_f6c0cacea329205a notifyonplayercommandremove("LStickPress", "+actionslot 1");
  var_f6c0cacea329205a notifyonplayercommandremove("RStickPress", "+melee_zoom");
  var_f6c0cacea329205a notifyonplayercommandremove("RStickPress", "+stance");
  self.streakinfo.expiredbydeath = istrue(wasdestroyed);
  self.owner killstreak_utility::recordkillstreakendstats(self.streakinfo);
  level.var_e67e3fc26b20037f = arrayremove(level.var_e67e3fc26b20037f, self);

  if(isDefined(self.minimapid)) {
    if(utility::issharedfuncdefined(#"game", #"returnobjectiveid")) {
      [[utility::getsharedfunc(#"game", #"returnobjectiveid")]](self.minimapid);
    }

    self.minimapid = undefined;
  }

  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: self.streakinfo
  });
  self delete();
}

function function_5056a735d80c69f(aabbmin, aabbmax, duration) {
  self notify(#"hash_9e5b01133d526474");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_9e5b01133d526474");
  drawcolor = (0, 255, 0);
  var_a5ccc18b2dcf3501 = (aabbmax[0] - aabbmin[0], 0, 0);
  var_dfbdac49197a14fa = (0, aabbmax[1] - aabbmin[1], 0);
  var_1a919c03f8b2c732 = (0, 0, aabbmax[2] - aabbmin[2]);
  line(aabbmin, aabbmin + (aabbmax - aabbmin) / 2, drawcolor, 1, 0, duration);
  line(aabbmin, aabbmin + var_a5ccc18b2dcf3501, drawcolor, 1, 0, duration);
  line(aabbmin, aabbmin + var_dfbdac49197a14fa, drawcolor, 1, 0, duration);
  line(aabbmin, aabbmin + var_1a919c03f8b2c732, drawcolor, 1, 0, duration);
  sphere(aabbmin, 5, drawcolor, 0, duration);
  drawcolor = (255, 0, 0);
  line(aabbmax, aabbmax + (aabbmin - aabbmax) / 2, drawcolor, 1, 0, duration);
  line(aabbmax, aabbmax - var_a5ccc18b2dcf3501, drawcolor, 1, 0, duration);
  line(aabbmax, aabbmax - var_dfbdac49197a14fa, drawcolor, 1, 0, duration);
  line(aabbmax, aabbmax - var_1a919c03f8b2c732, drawcolor, 1, 0, duration);
  sphere(aabbmax, 5, drawcolor, 0, duration);
}

# /