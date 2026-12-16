/****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\killstreaks\lrad.gsc
****************************************/

#using script_13865ca76df87ea;
#using script_16ea1b94f0f381b3;
#using scripts\mp\equipment\haywire.gsc;
#using scripts\mp\killstreaks\manual_turret.gsc;
#using scripts\mp\killstreaks\killstreakdeploy.gsc;
#using scripts\common\functionals_utility.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\killstreaks\killstreak_shared;
#using scripts\mp\damagefeedback;
#using scripts\mp\emp_debuff;
#using scripts\mp\hostmigration;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\shellshock_utility;
#using scripts\mp\utility\weapon_utility;

#namespace lrad;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(getxhash("lrad"), &init);
}

function private init() {
  if(utility::issharedfuncdefined(#"killstreak", #"registerkillstreak")) {
    [[utility::getsharedfunc(#"killstreak", #"registerkillstreak")]]("lrad", &function_5d4d356607449189);
  }

  utility::registersharedfunc(#"lrad", #"tryusekillstreak", &function_5d4d356607449189);
  utility::registersharedfunc(#"lrad", #"hash_94f5154f2f173a96", &lrad_hack);
  bundle = level.streakglobals.streakbundles["lrad"];
  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("lrad", bundle.deployweapon, #"donotregister");
  lrad_initdvars();
  function_7d7c0ca4e6d19aa1();
  level.var_df7c1bc57349f4a7 = 0;
  level.var_1e48c6c1077f3921 = [];
  level.var_515c83332d212ee = [];

  if(isbrgamemode()) {
    devgui::function_9082edeb5db93280("<dev string:x24>");
    devgui::add_devgui_command("<dev string:x3c>", "<dev string:x45>");
    devgui::function_77df7fe7dd273e10();
  }
}

function lrad_initdvars() {
  bundle = level.streakglobals.streakbundles["lrad"];

  setdvarifuninitialized(@ "hash_80d0084f17797030", 0);
  setdvarifuninitialized(@ "hash_5f9bf6b2e15e5727", 0);
  setdvarifuninitialized(@ "hash_356ad37ca5f6f115", 1000);

  setdvarifuninitialized(@ "hash_98efcf229168a436", bundle.var_26c29d6c7939b0c2);
  setdvarifuninitialized(@ "hash_1df62822bd2adee0", bundle.maxhealth);
  setdvarifuninitialized(@ "hash_d7fd0b0d5f62285c", 0.85);
  setdvarifuninitialized(@ "hash_6aa2e155bf9747", 16);
  setdvarifuninitialized(@ "hash_b4d9a80ce75c617", bundle.var_e06cc2a7fba018bf);
  setdvarifuninitialized(@ "hash_b27192e0593d2245", bundle.var_ebe8b2b95c2c718d);
  setdvarifuninitialized(@ "hash_791416d97b1899ba", 35);
  setdvarifuninitialized(@ "hash_1676fc44b285c55a", bundle.var_d9dfd0eb9d4d80ef);
  setdvarifuninitialized(@ "hash_2ef1444b14cdcc27", bundle.var_5a287474adbd9e5c);
  setdvarifuninitialized(@ "hash_4469252783a3ea7d", bundle.var_45f9a1113d6aabdf);
  setdvarifuninitialized(@ "hash_dd550cefcbd1712", bundle.maxhealth);
  setdvarifuninitialized(@ "hash_abec145fdf5e6352", 1);
}

function function_7d7c0ca4e6d19aa1() {
  game["dialog"]["lrad_ause"] = "ause";
  game["dialog"]["lrad_euse"] = "euse";
  game["dialog"]["lrad_lcra"] = "lcra";
  game["dialog"]["lrad_ltim"] = "ltim";
  game["dialog"]["lrad_earn"] = "earn";
  game["dialog"]["lrad_friendly_online"] = "grdn_grav_kllc";
  game["dialog"]["lrad_friendly_timeout"] = "grdn_grav_ktlt";
}

function function_5d4d356607449189(streakinfo = killstreak_utility::createstreakinfo("lrad", self)) {
  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  streakinfo.bundle = level.streakglobals.streakbundles["lrad"];
  streakinfo.weaponname = streakinfo.bundle.deployweapon;

  if(!function_f535df4a64b45890()) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      [[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/lrad_count_over_limit");
    }

    return false;
  }

  thread function_b288d60b65552366();
  var_4da06028d3530f41 = lrad_deploy(streakinfo);

  if(!isDefined(var_4da06028d3530f41)) {
    return false;
  }

  var_4da06028d3530f41.streakinfo = streakinfo;
  genericblueprintname = namespace_de7b719e85d98dcc::function_9800c005d17e1d42(streakinfo.bundle, var_4da06028d3530f41.streakinfo.mpstreaksysteminfo.blueprintindex);
  var_4da06028d3530f41 setgenericblueprint(genericblueprintname);

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      return false;
    }
  }

  maxhealth = getdvarfloat(@ "hash_1df62822bd2adee0");
  functionals_utility::function_581632a552d7d7d6("lrad", "destroyed_lrad", "destroyed_lrad", "callout_destroyed_lrad");

  if(utility::issharedfuncdefined(#"damage", #"monitordamage")) {
    var_4da06028d3530f41 thread[[utility::getsharedfunc(#"damage", #"monitordamage")]](maxhealth, "hitequip", &functionals_utility::function_ad25ac41d09f37d6, &function_53e43fb31eb9d9dd, 0);
  }

  var_4da06028d3530f41 function_2c5edeffbbef8d0e();
  var_4da06028d3530f41 function_d2f9e7b2e1f3c1d();
  var_4da06028d3530f41 haywire::function_7f69a1eb3d590f76(&function_ffc523718103c606);

  if(level.killstreak_emp_initialized) {
    var_4da06028d3530f41.ksempapplycallback = &lrad_empapplied;
  }

  var_4da06028d3530f41 emp_debuff::set_start_emp_callback(&lrad_empapplied);
  var_4da06028d3530f41 haywire::function_d7496c23fe4085d4(&function_c517b58462058bc7);

  if(level.killstreak_emp_initialized) {
    var_4da06028d3530f41.ksempclearcallback = &lrad_empcleared;
  }

  var_4da06028d3530f41 emp_debuff::set_clear_emp_callback(&lrad_empcleared);
  thread lrad_watchpickup(var_4da06028d3530f41, streakinfo);
  thread function_4642ec84f9c9854f(var_4da06028d3530f41, var_4da06028d3530f41.useownerobj);
  maxlifetime = getdvarfloat(@ "hash_98efcf229168a436");
  var_4da06028d3530f41 thread functionals_utility::functionals_timeout(maxlifetime, @ "hash_80d0084f17797030", &lrad_timeout);
  var_4da06028d3530f41 thread function_ac053a0f2eb20310();

  var_4da06028d3530f41 thread function_333dd57938d79414(@ "hash_80d0084f17797030");

  var_4da06028d3530f41 functionals_utility::function_f9c3bc385df6f245(streakinfo, &function_7a90f422ff4ca9b7, &lrad_destroy);
  self notify(#"munitions_used", "lrad");
  self notify(#"lrad_placed");
  level.var_515c83332d212ee[level.var_515c83332d212ee.size] = var_4da06028d3530f41;

  if(isDefined(level.var_58b2390d08c7fe29)) {
    level thread[[level.var_58b2390d08c7fe29]](self);
  }

  return true;
}

function function_ac053a0f2eb20310() {
  level endon(#"game_ended");
  self endon(#"death");
  self.owner endon(#"disconnect");
  self endon(#"iscarried");
  self.owner waittill(#"joined_team");
  callback::callback(#"on_functional_death");
}

function function_b288d60b65552366(var_4da06028d3530f41) {
  self endon(#"lrad_placed");
  self endon(#"lrad_put_away");
  ownerteam = self.team;

  while(true) {
    if(!player::isreallyalive(self)) {
      level.var_df7c1bc57349f4a7--;

      if(isDefined(level.var_1e48c6c1077f3921[ownerteam])) {
        level.var_1e48c6c1077f3921[ownerteam]--;
      }

      if(isDefined(var_4da06028d3530f41)) {
        var_4da06028d3530f41 lrad_destroy();
      }

      break;
    }

    waitframe();
  }
}

function function_f535df4a64b45890() {
  bundle = level.streakglobals.streakbundles["lrad"];

  if(level.var_515c83332d212ee.size >= bundle.var_ed2c8584a324c128 || level.var_515c83332d212ee.size + level.var_df7c1bc57349f4a7 > bundle.var_ed2c8584a324c128) {
    return false;
  }

  var_8279493d168f2355 = 0;
  var_30379d17eadd2aa4 = 0;
  var_f348463fcf9064e1 = 0;

  foreach(lrad in level.var_515c83332d212ee) {
    if(distance2d(lrad.origin, self.origin) <= bundle.var_728205a8cffe3d02) {
      var_f348463fcf9064e1++;
    }

    if(lrad.owner == self) {
      var_30379d17eadd2aa4++;
      var_8279493d168f2355++;
      continue;
    }

    if(lrad.team == self.team) {
      var_8279493d168f2355++;
    }
  }

  if(var_f348463fcf9064e1 >= bundle.var_c4197a3819d400b4) {
    return false;
  }

  if(isDefined(level.var_1e48c6c1077f3921[self.team])) {
    if(var_8279493d168f2355 >= bundle.var_2e7e4b1535b5b94b || var_8279493d168f2355 + level.var_1e48c6c1077f3921[self.team] > bundle.var_2e7e4b1535b5b94b) {
      return false;
    }
  }

  if(var_30379d17eadd2aa4 >= bundle.var_140e55f221202c83) {
    return false;
  }

  return true;
}

function lrad_deploy(streakinfo) {
  self endon(#"death");
  self endon(#"disconnect");
  endonnotify = "sentry_placement_failed";
  weaponobj = makeweapon(streakinfo.bundle.deployweapon);

  if(utility::issharedfuncdefined(#"weapons", #"watchforplacementfirestate")) {
    self thread[[utility::getsharedfunc(#"weapons", #"watchforplacementfirestate")]](streakinfo, endonnotify, weaponobj);
  }

  deployresult = killstreakdeploy::streakdeploy_doweaponswitchdeploy(streakinfo, weaponobj, 1, undefined, undefined, &function_62fe5db98028dc3a);

  if(!deployresult) {
    self notify(endonnotify);
    return;
  }

  function_9f2e1bd80d8b933(1);
  level.var_df7c1bc57349f4a7++;

  if(!isDefined(level.var_1e48c6c1077f3921[self.team])) {
    level.var_1e48c6c1077f3921[self.team] = 1;
  } else {
    level.var_1e48c6c1077f3921[self.team]++;
  }

  var_4da06028d3530f41 = lrad_place(streakinfo);
  function_9f2e1bd80d8b933(0);
  return var_4da06028d3530f41;
}

function lrad_place(streakinfo) {
  marker = function_8935dd540a14246c(streakinfo, 0, 0.25);
  var_4da06028d3530f41 = undefined;

  if(isDefined(marker)) {
    var_4da06028d3530f41 = function_46d9be0d689d101(marker);

    if(isDefined(marker.moving_platform)) {
      var_4da06028d3530f41.moving_platform = marker.moving_platform;
      var_4da06028d3530f41.moving_platform_offset = marker.moving_platform_offset;
      var_4da06028d3530f41.moving_platform_angles_offset = marker.moving_platform_angles_offset;
      var_4da06028d3530f41 linkTo(marker.moving_platform, "", marker.moving_platform_offset, marker.moving_platform_angles_offset);
    }

    var_4da06028d3530f41.colmodel show();
    var_4da06028d3530f41.colmodel.angles = var_4da06028d3530f41.angles;
    var_4da06028d3530f41.colmodel.origin = var_4da06028d3530f41.origin;
    var_4da06028d3530f41.colmodel linkTo(var_4da06028d3530f41);
    var_4da06028d3530f41 setscriptablepartstate("beam", "active", 0);
    var_4da06028d3530f41 thread function_ad2d27df604541cf();
    var_4da06028d3530f41.vodestroyed = "lrad_teamleader_destroyed";
    var_4da06028d3530f41.streakinfo = streakinfo;

    if(isbrgamemode()) {
      if(utility::issharedfuncdefined(#"audio", #"brleaderdialogteam")) {
        level thread[[utility::getsharedfunc(#"audio", #"brleaderdialogteam")]]("lrad_friendly_online", var_4da06028d3530f41.owner.team, 1, undefined, undefined, "dx_br_jpbm_");
      }
    } else if(utility::issharedfuncdefined(#"sound", #"playkillstreakdeploydialog")) {
      [[utility::getsharedfunc(#"sound", #"playkillstreakdeploydialog")]](var_4da06028d3530f41.owner, "lrad");
    }

    if(utility::issharedfuncdefined(#"game", #"handlemovingplatforms")) {
      data = spawnStruct();
      data.deathoverridecallback = &function_494d4d9f42d70e8b;

      if(isDefined(var_4da06028d3530f41.moving_platform) && utility::function_c88d082fda96f51b(var_4da06028d3530f41.moving_platform)) {
        data.var_f07590e06f628942 = 1;
      }

      var_4da06028d3530f41 thread[[utility::getsharedfunc(#"game", #"handlemovingplatforms")]](data);
    }
  }

  return var_4da06028d3530f41;
}

function function_d2f9e7b2e1f3c1d() {
  self setscriptablepartstate("beam", "active", 0);
  thread function_ad2d27df604541cf();
  thread function_8abf6378cbc8668f();
  thread function_d79a3546673123ab();
}

function function_d1bef508358df27d() {
  self setscriptablepartstate("beam", "idle", 0);
  self stoploopsound("jup_kls_lrad_beam_outside");
  self notify(#"hash_f8fe6024f3164fa2");
}

function function_ad2d27df604541cf() {
  level endon(#"game_ended");
  self endon(#"death");
  self.owner endon(#"disconnect");
  self endon(#"iscarried");

  if(!self.ishaywire) {
    wait 0.6;
  }
}

function function_46d9be0d689d101(marker, var_4da06028d3530f41) {
  bundle = level.streakglobals.streakbundles["lrad"];
  verticalspawnoffset = getdvarint(@ "hash_6aa2e155bf9747");

  if(!isDefined(var_4da06028d3530f41)) {
    var_4da06028d3530f41 = self launchgrenade(bundle.spawnweapon, marker.location + (0, 0, verticalspawnoffset), (0, 0, 0));

    if(utility::issharedfuncdefined(#"hud", #"teamplayercardsplash")) {
      self thread[[utility::getsharedfunc(#"hud", #"teamplayercardsplash")]]("used_" + "lrad", self);
    }
  } else {
    var_4da06028d3530f41.origin = marker.location + (0, 0, verticalspawnoffset);
  }

  var_4da06028d3530f41.angles = self.angles;
  var_4da06028d3530f41.team = self.team;
  var_4da06028d3530f41.owner = self;
  var_4da06028d3530f41 setentityhudoutlinedata(3, var_4da06028d3530f41.team);
  var_4da06028d3530f41 show();
  var_4da06028d3530f41.colmodel = spawn("script_model", var_4da06028d3530f41.origin);
  var_4da06028d3530f41.colmodel.team = var_4da06028d3530f41.team;
  var_4da06028d3530f41.colmodel.owner = var_4da06028d3530f41.owner;
  var_4da06028d3530f41.colmodel setModel("vm_jup_2h_lrad_00_invis_base");
  var_4da06028d3530f41.colmodel dontinterpolate();
  var_4da06028d3530f41.colmodel hide();

  if(utility::issharedfuncdefined(#"killstreak", #"addtoactivekillstreaklist")) {
    var_4da06028d3530f41[[utility::getsharedfunc(#"killstreak", #"addtoactivekillstreaklist")]]("lrad", "Killstreak_Ground", self, 0, 1, 55, "isCarried");
  }

  function_f2fdb0f9326a7094(var_4da06028d3530f41);

  if(utility::issharedfuncdefined(#"game", #"createobjective")) {
    var_4da06028d3530f41.minimapid = var_4da06028d3530f41[[utility::getsharedfunc(#"game", #"createobjective")]](bundle.minimapicon, var_4da06028d3530f41.team, 1, 1, 1);
    objidpoolmanager::function_b525bee82d7796da(var_4da06028d3530f41.minimapid, &"killstreaks/lrad");
  }

  var_4da06028d3530f41 setscriptablepartstate("spawned", "deploy", 0);
  return var_4da06028d3530f41;
}

function function_f2fdb0f9326a7094(var_4da06028d3530f41) {
  hinttag = "j_mount";
  hintpos = var_4da06028d3530f41 gettagorigin(hinttag);

  if(!isDefined(var_4da06028d3530f41.useownerobj)) {
    if(utility::issharedfuncdefined(#"game", #"createhintobject")) {
      var_4da06028d3530f41.useownerobj = [[utility::getsharedfunc(#"game", #"createhintobject")]](hintpos, "HINT_BUTTON", undefined, &"killstreaks_hints/lrad_use", undefined, undefined, "show");
    }
  } else {
    hintpos = var_4da06028d3530f41 gettagorigin(hinttag);
    var_4da06028d3530f41.useownerobj setusableenabled(1);
    var_4da06028d3530f41.useownerobj dontinterpolate();
    var_4da06028d3530f41.useownerobj.origin = hintpos;
  }

  foreach(player in level.players) {
    if(player != self) {
      var_4da06028d3530f41.useownerobj disableplayeruse(player);
      continue;
    }

    var_4da06028d3530f41.useownerobj enableplayeruse(player);
  }

  var_4da06028d3530f41.useownerobj linkTo(var_4da06028d3530f41, hinttag);
}

function function_8935dd540a14246c(streakinfo, ignorecancel, delaytime) {
  thread function_e68c47332223f5d9(delaytime);
  marker = undefined;

  if(utility::issharedfuncdefined(#"killstreak", #"gettargetmarker")) {
    marker = [[utility::getsharedfunc(#"killstreak", #"gettargetmarker")]](streakinfo, ignorecancel);
  }

  if(!(isDefined(marker) && isDefined(marker.location))) {
    if(player::isreallyalive()) {
      lrad_switchbacklastweapon(streakinfo.bundle.deployweapon, undefined, undefined, 1);
    }

    return;
  }

  if(isDefined(self) && player::isreallyalive()) {
    self freezecontrols(1);
  } else {
    return;
  }

  if(self hasweapon(streakinfo.bundle.deployweapon)) {
    thread lrad_switchbacklastweapon(streakinfo.bundle.deployweapon, 1, 1);
  }

  delayspawntime = getdvarfloat(@ "hash_d7fd0b0d5f62285c");
  wait delayspawntime;
  self freezecontrols(0);
  return marker;
}

function function_e68c47332223f5d9(delaytime) {
  self endon(#"death_or_disconnect");
  self endon(#"lrad_placed");
  self endon(#"lrad_put_away");
  level endon(#"game_ended");
  hostmigration::function_e4966571d4968fe9(delaytime);
  self setclientomnvar("ui_turret_placement", 1);
  thread manual_turret::manualturret_clearplacementinstructions("death");
  thread manual_turret::manualturret_clearplacementinstructions("lrad_placed");
  thread manual_turret::manualturret_clearplacementinstructions("lrad_put_away");
}

function function_7a90f422ff4ca9b7(callbackparams) {
  meansofdeath = callbackparams.meansofdeath;

  if(isDefined(self.useownerobj)) {
    self.useownerobj setusableenabled(0);
  }

  if(isDefined(meansofdeath) && (meansofdeath == "MOD_EXPLOSIVE" || meansofdeath == "MOD_PROJECTILE" || meansofdeath == "MOD_PROJECTILE_SPLASH" || meansofdeath == "MOD_GRENADE_SPLASH")) {
    self setscriptablepartstate("explode", "violent");
  } else {
    self playSound("sentry_explode_smoke");
    self setscriptablepartstate("explode", "regular");
  }

  wait 0.2;
  self setscriptablepartstate("visibility", "hide");
  self setscriptablepartstate("beam", "idle");
  self hide();
}

function lrad_destroy(delaytime) {
  if(isDefined(delaytime)) {
    wait delaytime;
  }

  self.owner killstreak_utility::recordkillstreakendstats(self.streakinfo);

  if(isDefined(self.useownerobj)) {
    self.useownerobj delete();
  }

  if(isDefined(self.colmodel)) {
    self.colmodel delete();
  }

  if(isDefined(self.stuntrigger)) {
    foreach(player in self.stuntrigger.playersintrigger) {
      if(!isDefined(player)) {
        continue;
      }

      self.stuntrigger.playersintrigger[player getentitynumber()] = undefined;

      if(isalive(player)) {
        player function_18e1dc10a25cb472();
      }
    }

    self.stuntrigger delete();
  }

  level.var_515c83332d212ee = arrayremove(level.var_515c83332d212ee, self);

  if(isDefined(self)) {
    self delete();
  }
}

function function_494d4d9f42d70e8b(data) {
  data.meansofdeath = "MOD_CRUSH";
  function_7a90f422ff4ca9b7(data);
  lrad_destroy();
  functionals_utility::clearminimapid();
}

function lrad_timeout(params) {
  if(isbrgamemode()) {
    if(utility::issharedfuncdefined(#"audio", #"brleaderdialogteam")) {
      level thread[[utility::getsharedfunc(#"audio", #"brleaderdialogteam")]]("lrad_friendly_timeout", self.owner.team, 1, undefined, undefined, "dx_br_jpbm_");
    }

    return;
  }

  self.owner killstreak_utility::playkillstreakteamleaderdialog(self.streakinfo, "lrad_teamleader_timeout", #"leave");
}

function lrad_switchbacklastweapon(deployweapon, immediateswitch, optionaltimedelay, var_77ff9108c0211191) {
  if(optionaltimedelay > 0) {
    self endon(#"death_or_disconnect");
    level endon(#"game_ended");
    wait optionaltimedelay;
  }

  var_834e1ea1f94aef8a = getdvarint(@ "hash_dba4a054e67dd255", 0) == 1;
  lastweaponobj = weapon_utility::restoreweaponstates(self.lastdroppableweaponobj, var_834e1ea1f94aef8a);
  level.var_df7c1bc57349f4a7--;
  level.var_1e48c6c1077f3921[self.team]--;

  if(immediateswitch) {
    inventory_utility::_switchtoweaponimmediate(lastweaponobj);
  } else {
    inventory_utility::_switchtoweapon(lastweaponobj);
  }

  inventory_utility::_takeweapon(deployweapon);

  if(var_77ff9108c0211191) {
    self notify(#"lrad_put_away");
  }
}

function function_62fe5db98028dc3a(streakinfo, switchresult, weaponobj) {
  if(!switchresult) {
    killstreakdeploy::getridofkillstreakdeployweapon(weaponobj);
  }
}

function function_9f2e1bd80d8b933(disableactions) {
  if(player::isreallyalive()) {
    if(disableactions) {
      val::set("lrad_placement", "sprint", 0);
      val::set("lrad_placement", "weapon_switch", 0);
      val::set("lrad_placement", "offhand_weapons", 0);
      val::set("lrad_placement", "melee", 0);
      val::set("lrad_placement", "execution_attack", 0);
      val::set("lrad_placement", "ladder_placement", 0);
      val::set("lrad_placement", "mantle", 0);
      val::set("lrad_placement", "armor", 0);
      return;
    }

    val::reset_all("lrad_placement");
  }
}

function function_4642ec84f9c9854f(var_4da06028d3530f41, useobj) {
  if(isDefined(var_4da06028d3530f41)) {
    var_4da06028d3530f41 endon(#"death");
    var_4da06028d3530f41 endon(#"hash_3688f58aeda72d94");
  }

  self endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"hash_4a19749e99e34d97");

  while(true) {
    level waittill(#"connected", player);
    useobj disableplayeruse(player);
  }
}

function lrad_watchpickup(var_4da06028d3530f41, streakinfo) {
  self endon(#"disconnect");
  self endon(#"hash_4a19749e99e34d97");
  var_4da06028d3530f41 endon(#"hash_3688f58aeda72d94");
  level endon(#"game_ended");

  while(true) {
    var_4da06028d3530f41.useownerobj waittill(#"trigger", player);

    if(isDefined(player) && !function_6a33ad23b206e4a4(player)) {
      continue;
    }

    var_4da06028d3530f41.useownerobj setusableenabled(0);
    level.var_df7c1bc57349f4a7++;
    level.var_1e48c6c1077f3921[self.team]++;
    thread function_5b8246deb7a2f0(var_4da06028d3530f41, streakinfo);
    thread function_674f453de9b2e865();
  }
}

function function_674f453de9b2e865() {
  var_ef2b455e9254c686 = self.var_9faea70b0ee9cf4a;

  if(!isDefined(var_ef2b455e9254c686)) {
    return;
  }

  foreach(ent in var_ef2b455e9254c686) {
    if(isalive(ent)) {
      ent thread function_18e1dc10a25cb472();
    }
  }
}

function function_6a33ad23b206e4a4(player) {
  if(player != self) {
    return false;
  }

  if(player.insertingarmorplate) {
    return false;
  }

  if(player.isjuggernaut) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      player[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/jugg_cannot_be_picked_up");
    }

    return false;
  }

  return true;
}

function function_5b8246deb7a2f0(var_4da06028d3530f41, streakinfo) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  function_553a4d1c5a61b338(var_4da06028d3530f41);
  function_dad46a0322997aa7(var_4da06028d3530f41);
  var_4da06028d3530f41 functionals_utility::clearminimapid();
  function_7786954b718a9b09(var_4da06028d3530f41);
  var_4da06028d3530f41 function_91f325beb5f864d7();
  self playSound("jup_kls_lrad_pickup");
  weapon_utility::saveweaponstates();
  endonnotify = "sentry_placement_failed";

  if(utility::issharedfuncdefined(#"weapons", #"watchforplacementfirestate")) {
    self thread[[utility::getsharedfunc(#"weapons", #"watchforplacementfirestate")]](streakinfo, endonnotify);
  }

  inventory_utility::_giveweapon(streakinfo.bundle.deployweapon);
  switchsuccess = inventory_utility::domonitoredweaponswitch(streakinfo.bundle.deployweapon, 1);

  if(!switchsuccess) {
    return 0;
  }

  function_9f2e1bd80d8b933(1);
  thread function_b288d60b65552366(var_4da06028d3530f41);
  marker = function_8935dd540a14246c(streakinfo, 1, 0.25);
  function_9f2e1bd80d8b933(0);

  if(!isDefined(marker)) {
    return 0;
  }

  function_7853c0863f602b55(marker, var_4da06028d3530f41);
  maxlifetime = getdvarfloat(@ "hash_98efcf229168a436");
  var_4da06028d3530f41 thread functionals_utility::functionals_timeout(maxlifetime, @ "hash_80d0084f17797030");

  var_4da06028d3530f41 thread function_333dd57938d79414(@ "hash_80d0084f17797030");
}

function function_dad46a0322997aa7(var_4da06028d3530f41) {
  linkedchildren = var_4da06028d3530f41 getlinkedchildren();

  foreach(child in linkedchildren) {
    if(isDefined(child) && child != var_4da06028d3530f41.stuntrigger) {
      child unlink();
    }
  }
}

function function_7786954b718a9b09(var_4da06028d3530f41) {
  var_4da06028d3530f41 hide();
  var_4da06028d3530f41.colmodel unlink();
  var_4da06028d3530f41.colmodel hide();
  var_4da06028d3530f41.stuntrigger hide();
  var_4da06028d3530f41.iscarried = 1;
  var_4da06028d3530f41 notify(#"iscarried");
  var_4da06028d3530f41 emp_debuff::allow_emp(0);
}

function function_7853c0863f602b55(marker, var_4da06028d3530f41) {
  function_46d9be0d689d101(marker, var_4da06028d3530f41);
  var_4da06028d3530f41.colmodel show();
  var_4da06028d3530f41.colmodel.angles = var_4da06028d3530f41.angles;
  var_4da06028d3530f41.colmodel.origin = var_4da06028d3530f41.origin;
  var_4da06028d3530f41.colmodel linkTo(var_4da06028d3530f41);
  var_4da06028d3530f41.stuntrigger show();
  var_4da06028d3530f41.iscarried = 0;
  var_4da06028d3530f41 emp_debuff::allow_emp(1);
  var_4da06028d3530f41 function_aed862dfa64239c7();
  self notify(#"lrad_placed");
}

function function_553a4d1c5a61b338(var_4da06028d3530f41) {
  if(isDefined(var_4da06028d3530f41)) {
    if(isDefined(var_4da06028d3530f41.moving_platform)) {
      var_4da06028d3530f41.moving_platform = undefined;
      var_4da06028d3530f41.moving_platform_offset = undefined;
      var_4da06028d3530f41.moving_platform_angles_offset = undefined;
    }

    var_4da06028d3530f41 unlink();
  }
}

function function_ab0a0cdbe0eb8dd(weaponref) {
  bundle = level.streakglobals.streakbundles["lrad"];
  return weaponref == bundle.spawnweapon || weaponref == bundle.deployweapon;
}

function function_ffc523718103c606(data) {
  attacker = data.attacker;

  if(!self.ishaywire) {
    if(player_utility::playersareenemies(self.owner, attacker)) {
      self.ishaywire = 1;
      thread function_f307e378ec188404();
    }
  }

  self setscriptablepartstate("haywire", "active", 0);
}

function lrad_empapplied(data) {
  attacker = data.attacker;

  if(!self.ishaywire) {
    if(player_utility::playersareenemies(self.owner, attacker)) {
      self.ishaywire = 1;
      function_d1bef508358df27d();
    }
  }

  self setscriptablepartstate("haywire", "active", 0);
}

function function_c517b58462058bc7(data) {
  self.ishaywire = 0;
  self setscriptablepartstate("haywire", "neutral", 0);
}

function lrad_empcleared(data) {
  self.ishaywire = 0;
  function_d2f9e7b2e1f3c1d();
  self setscriptablepartstate("haywire", "neutral", 0);
}

function function_f307e378ec188404() {
  self endon(#"death");
  self.var_be4259ca586337ce = 1;

  while(self.ishaywire) {
    if(self.var_be4259ca586337ce) {
      self.var_be4259ca586337ce = 0;
      function_d1bef508358df27d();
      waittime = randomfloatrange(0.75, 1.75);
      wait waittime;
    } else {
      self.var_be4259ca586337ce = 1;
      function_d2f9e7b2e1f3c1d();
      waittime = randomfloatrange(0.15, 0.35);
      wait waittime;
    }

    waitframe();
  }

  if(!self.var_be4259ca586337ce) {
    function_d2f9e7b2e1f3c1d();
  }
}

function function_2c5edeffbbef8d0e() {
  trigger_length = getdvarint(@ "hash_b4d9a80ce75c617");
  trigger_radius = getdvarint(@ "hash_b27192e0593d2245");
  height_offset = getdvarint(@ "hash_791416d97b1899ba");
  self.stuntrigger = spawn("trigger_rotatable_radius", self.origin, 0, trigger_radius, trigger_length);
  function_aed862dfa64239c7();
  self.stuntrigger.angles = self.angles + (90, 0, 0);
  self.stuntrigger.origin = self.origin + (0, 0, height_offset);
  self.stuntrigger.playersintrigger = [];
  self.stuntrigger enablelinkTo();
  self.stuntrigger linkTo(self);
}

function function_aed862dfa64239c7() {
  if(utility::issharedfuncdefined(#"spawn", #"hash_88754f310dcca99e")) {
    forward = anglesToForward(self.angles);
    trigger_length = getdvarint(@ "hash_b4d9a80ce75c617");
    var_5b6c01f676fe396e = self.origin + forward * trigger_length;
    contents = physics_createcontents(["physicscontents_ainoshoot", "physicscontents_ainosight", "physicscontents_explosionclip", "physicscontents_vehicle"]);
    castresult = physics_raycast(self.origin, var_5b6c01f676fe396e, contents, undefined, 0, "physicsquery_closest");

    if(isDefined(castresult) && castresult.size > 0) {
      castend = castresult[0]["position"];
      var_b495046c6b906146 = distance(self.origin, castend);
    } else {
      var_b495046c6b906146 = trigger_length;
    }

    bundle = level.streakglobals.streakbundles["lrad"];
    var_e977ed937427c224 = getdvarint(@ "hash_c6ad55369ab9a6c8", bundle.var_34f33864824bb07f);
    var_1b4cd2f79f5c3766 = ceil(var_b495046c6b906146 / var_e977ed937427c224);
    self.dangerzones = [];
    currentorigin = self.origin + var_e977ed937427c224 / 2 * forward;
    lifetime = getdvarfloat(@ "hash_98efcf229168a436");

    for(i = 0; i < var_1b4cd2f79f5c3766; i++) {
      self.dangerzones[i] = killstreak_utility::function_e6fc48237c0a5166(#"hash_eafb9a6b88def4ca", currentorigin, self.team, self.owner);
      currentorigin += var_e977ed937427c224 * forward;
    }
  }
}

function function_91f325beb5f864d7() {
  if(!isDefined(self.dangerzones)) {
    return;
  }

  foreach(dangerzone in self.dangerzones) {
    killstreak_utility::function_43ef8750f44fafce(dangerzone);
  }
}

function function_8abf6378cbc8668f() {
  self endon(#"death");
  self endon(#"disconnect");
  self endon(#"hash_f8fe6024f3164fa2");

  while(true) {
    self.stuntrigger waittill(#"trigger");
    entities_players = level.players;
    entities_ai = getaiarray();
    allentities = arraycombineunique(entities_players, entities_ai);
    var_8ad0f64e430211ee = self.stuntrigger getistouchingentities(allentities);
    self.owner.var_9faea70b0ee9cf4a = var_8ad0f64e430211ee;

    foreach(ent in var_8ad0f64e430211ee) {
      var_314203ae49cb3ab3 = 0;

      debugactive = getdvarint(@ "hash_80d0084f17797030");

      if(debugactive > 0) {
        iprintlnbold(ent.name + "<dev string:x7f>");
        var_314203ae49cb3ab3 = getdvarint(@ "hash_5f9bf6b2e15e5727");
      }

      if(function_2bbd9db06de0e20c(ent, var_314203ae49cb3ab3)) {
        var_79086acd34b2041d = function_898c36ca19d19e1c(ent);

        if(var_79086acd34b2041d.size == 0) {
          stuntime = getdvarfloat(@ "hash_2ef1444b14cdcc27");
          ent function_13cbc814c6e791a2(stuntime, self);
          self.stuntrigger.playersintrigger[ent getentitynumber()] = ent;
        } else if(function_1a4e15cb9ac000e1(var_79086acd34b2041d)) {
          stuntime = getdvarfloat(@ "hash_4469252783a3ea7d");
          ent function_13cbc814c6e791a2(stuntime, self);
          self.stuntrigger.playersintrigger[ent getentitynumber()] = ent;
        }
      }

      waitframe();
    }

    var_bc3a26d801f367b2 = getdvarfloat(@ "hash_1676fc44b285c55a");
    wait var_bc3a26d801f367b2;
  }
}

function function_d79a3546673123ab() {
  self endon(#"death");
  self endon(#"hash_f8fe6024f3164fa2");

  while(true) {
    foreach(id, player in self.stuntrigger.playersintrigger) {
      if(!isDefined(player)) {
        self.stuntrigger.playersintrigger[id] = undefined;
        continue;
      }

      if(!player player::isreallyalive()) {
        self.stuntrigger.playersintrigger[id] = undefined;
        continue;
      }

      if(player istouching(self.stuntrigger)) {
        continue;
      }

      self.stuntrigger.playersintrigger[player getentitynumber()] = undefined;
      player function_18e1dc10a25cb472();
    }

    waitframe();
  }
}

function function_2bbd9db06de0e20c(ent, var_314203ae49cb3ab3) {
  playercheck = 0;

  if(isPlayer(ent) || isai(ent)) {
    playercheck = 1;
  }

  return playercheck && isalive(ent) && (var_314203ae49cb3ab3 || ent.team != self.owner.team) && !self.iscarried && !self.issmoking;
}

function function_898c36ca19d19e1c(target) {
  raycastcontents = physics_createcontents(["physicscontents_ainoshoot", "physicscontents_ainosight", "physicscontents_explosionclip", "physicscontents_vehicle"]);
  raycaststart = self.origin + (0, 0, 50);
  raycastend = target getEye();
  var_79086acd34b2041d = physics_raycast(raycaststart, raycastend, raycastcontents, undefined, 0, "physicsquery_all");

  debugactive = getdvarint(@ "hash_80d0084f17797030");

  if(debugactive > 0) {
    duration = getdvarint(@ "hash_356ad37ca5f6f115");
    line(raycaststart, raycastend, (0, 0, 100), 1, 0, duration);
    drawcolor = (0, 255, 0);

    foreach(result in var_79086acd34b2041d) {
      sphere(result["<dev string:x90>"], 5, drawcolor, 0, duration);
    }
  }

  return var_79086acd34b2041d;
}

function function_1a4e15cb9ac000e1(var_79086acd34b2041d) {
  var_f0277225ac03fcf2 = 1;

  foreach(result in var_79086acd34b2041d) {
    if(!(isDefined(result["entity"]) && isDefined(result["entity"].vehiclemodel))) {
      var_f0277225ac03fcf2 = 0;
      break;
    }
  }

  return var_f0277225ac03fcf2;
}

function function_13cbc814c6e791a2(stuntime, var_5b6bf1f676fe163e) {
  if(!isDefined(self.perks["specialty_stun_resistance"])) {
    self.var_38dcca806571f420 = 1;

    if(isai(self)) {
      if(!isDefined(self.subclass)) {
        utility::setplayerstunned();
      } else if(self.subclass == "zombie_base") {
        if(utility::issharedfuncdefined(#"zombie", #"stunzombie")) {
          self[[utility::getsharedfunc(#"zombie", #"stunzombie")]](10000);
        }
      } else {
        self notify(#"flashbang", self.origin, 1, undefined, var_5b6bf1f676fe163e.owner, var_5b6bf1f676fe163e.owner.team, undefined);
      }
    } else {
      utility::setplayerstunned();
    }

    if(utility::issharedfuncdefined(#"damage", #"fx_stun_damage")) {
      self thread[[utility::getsharedfunc(#"damage", #"fx_stun_damage")]](self, var_5b6bf1f676fe163e.owner);
    }

    shellshock_utility_cpmp::_shellshock(%"lrad_mp", #"gas", stuntime, 1);

    if(utility::issharedfuncdefined(#"sound", #"hash_ebec9891877bda7d")) {
      self[[utility::getsharedfunc(#"sound", #"hash_ebec9891877bda7d")]]("stun", stuntime);
    }

    if(utility::issharedfuncdefined(#"damage", #"updatedamagefeedback")) {
      var_5b6bf1f676fe163e.owner[[utility::getsharedfunc(#"damage", #"updatedamagefeedback")]]("hitsoundveil");
    }

    if(getdvarint(@ "hash_abec145fdf5e6352") == 1) {
      if(!isai(self)) {
        if(isPlayer(self)) {
          utility::hidehudenable();
        }
      }
    }
  } else if(isDefined(self.perks["specialty_stun_resistance"])) {
    attackerowner = var_5b6bf1f676fe163e.owner ?? var_5b6bf1f676fe163e;
    victimowner = self.owner ?? self;
    currenttime = gettime();

    if(!isDefined(var_5b6bf1f676fe163e.var_66dc935a08aa97d1) || currenttime > var_5b6bf1f676fe163e.var_66dc935a08aa97d1 + 2000) {
      if(isPlayer(attackerowner) && attackerowner != self) {
        attackerowner damagefeedback::updatedamagefeedback("hittacresist", undefined, undefined, undefined, 1);
      }

      var_5b6bf1f676fe163e.var_66dc935a08aa97d1 = currenttime;
    }

    if(player_utility::playersareenemies(attackerowner, victimowner)) {
      namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_tac_resist");
    }
  }

  debugactive = getdvarint(@ "hash_80d0084f17797030");

  if(debugactive > 0) {
    fullstuntime = getdvarfloat(@ "hash_2ef1444b14cdcc27");

    if(stuntime == fullstuntime) {
      iprintlnbold(self.name + "<dev string:x99>");
      return;
    }

    iprintlnbold(self.name + "<dev string:xb0>");
  }
}

function function_18e1dc10a25cb472() {
  if(self.var_38dcca806571f420) {
    self.var_38dcca806571f420 = undefined;

    if(getdvarint(@ "hash_abec145fdf5e6352") == 1) {
      if(!isai(self)) {
        if(isPlayer(self)) {
          if(self.hidehudenabled > 0) {
            utility::hidehuddisable();
          }
        }
      }
    }

    if(isai(self)) {
      if(!isDefined(self.subclass)) {
        utility::setplayerstunned();
      } else if(self.subclass == "zombie_base") {
        if(utility::issharedfuncdefined(#"zombie", #"clearstunzombie")) {
          self[[utility::getsharedfunc(#"zombie", #"clearstunzombie")]]();
        }
      }

      return;
    }

    utility::setplayerstunned();
  }
}

function lrad_hack(newowner) {
  self notify(#"hash_4a19749e99e34d97");
  self.owner = newowner;
  self.team = newowner.team;
  self.ownerid = newowner getxuid();
  self setentityowner(newowner);
  self setotherent(newowner);

  if(level.teambased) {
    self filteroutplayermarks(newowner.team);
  } else {
    self filteroutplayermarks(newowner);
  }

  if(utility::issharedfuncdefined(#"killstreak", #"givescoreforhack")) {
    newowner[[utility::getsharedfunc(#"killstreak", #"givescoreforhack")]]();
  }

  self.owner function_f2fdb0f9326a7094(self);
  self.owner thread lrad_watchpickup(self, self.streakinfo);
  functionals_utility::clearminimapid();

  if(utility::issharedfuncdefined(#"game", #"createobjective")) {
    self.minimapid = self[[utility::getsharedfunc(#"game", #"createobjective")]](self.streakinfo.bundle.minimapicon, self.team, 1, 1, 1);
  }
}

function function_53e43fb31eb9d9dd(data) {
  if(!isDefined(self.totaldamagetaken)) {
    self.totaldamagetaken = 0;
  }

  attacker = data.attacker;
  objweapon = data.objweapon;
  type = data.meansofdeath;
  damage = data.damage;
  idflags = data.idflags;
  modifieddamage = damage;

  if(level.var_deb9d2b3de25799b && utility::issharedfuncdefined(#"killstreak", #"getmodifieddamageusingdamagetuning")) {
    bundle = level.streakglobals.streakbundles["lrad"];
    modifieddamage = self[[utility::getsharedfunc(#"killstreak", #"getmodifieddamageusingdamagetuning")]](attacker, objweapon, type, modifieddamage, self.maxhealth, bundle.var_20cb8f4e47f3353e, data);
  } else if(utility::issharedfuncdefined(#"killstreak", #"getmodifiedantikillstreakdamage")) {
    modifieddamage = self[[utility::getsharedfunc(#"killstreak", #"getmodifiedantikillstreakdamage")]](attacker, objweapon, type, modifieddamage, self.maxhealth, 2, 3, 3, 4, 400);
  }

  self.totaldamagetaken += modifieddamage;

  if(self.totaldamagetaken >= self.maxhealth * 0.5) {
    self setscriptablepartstate("damage", "on");
    self notify(#"hash_3688f58aeda72d94");
    self.useownerobj setusableenabled(0);
  }

  return modifieddamage;
}

function function_333dd57938d79414(debugactivedvar) {
  level endon(#"game_ended");
  self endon(#"death");
  self.owner endon(#"disconnect");
  self endon(#"iscarried");
  debugactive = getdvarint(debugactivedvar);

  while(true) {
    if(debugactive > 0) {
      healthremaining = self.maxhealth - self.damagetaken;
      print3d(self.origin + (0, 0, 20), "<dev string:xca>" + healthremaining, (0, 1, 0), 1, 0.5, 1);
      trigger_length = getdvarint(@ "hash_b4d9a80ce75c617");
      trigger_radius = getdvarint(@ "hash_b27192e0593d2245");
      lifetime = getdvarint(@ "hash_98efcf229168a436");
      duration = 100;
      startpoint = self.stuntrigger.origin;
      endpoint = self.stuntrigger.origin + anglestoup(self.stuntrigger.angles) * trigger_length;
      cylinder(startpoint, endpoint, trigger_radius, (0, 1, 0), 0, duration);
    }

    waitframe();
  }
}

# /