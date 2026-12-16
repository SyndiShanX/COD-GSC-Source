/************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\killstreaks\killstreak_shared.gsc
************************************************************/

#using script_16ea1b94f0f381b3;
#using script_86dd12fbdc320b2;
#using scripts\common\damage_tuning;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\targetmarkergroups;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace killstreak_shared;

function private function_1a13ecbd66532395() {
  if(getdvarint(@ "t10", 0) > 0) {
    utility::scriptbundlewarning("<dev string:x24>", "<dev string:x33>");

    return % "killstreaklist:killstreak_list_t10_mp";
  }

  utility::scriptbundlewarning("<dev string:x24>", "<dev string:x59>");

  return % "killstreaklist:killstreak_list_iw9_mp";
}

function function_7b7d717a49b7ecc7() {
  bundlename = undefined;

  if(isDefined(level.gametypebundle.killstreak_list)) {
    bundlename = level.gametypebundle.killstreak_list;
  } else if(isDefined(level.gamemodebundle.killstreak_list)) {
    bundlename = level.gamemodebundle.killstreak_list;
  }

  if(!isDefined(bundlename)) {
    bundlename = function_1a13ecbd66532395();
  }

  assert(isxhashasset(bundlename));
  return bundlename;
}

function registerkillstreakinitfunction(bundlenamexhash, initfunc) {
  if(!isDefined(level.var_1e50876feee745ad)) {
    level.var_1e50876feee745ad = [];
  }

  assert(!isDefined(level.var_1e50876feee745ad[bundlenamexhash]), "<dev string:x7f>");
  level.var_1e50876feee745ad[bundlenamexhash] = initfunc;
}

function initializekillstreak(streakrefxhash) {
  if(!isDefined(level.var_1e50876feee745ad)) {
    return;
  }

  initfunc = level.var_1e50876feee745ad[streakrefxhash];

  if(!isDefined(initfunc)) {
    return;
  }

  level[[initfunc]]();
}

function private function_1e0d70f6bcabbf4d(bundle) {
  assert(isstruct(bundle));

  if(isarray(bundle.airpatrolvehicleentries) && bundle.airpatrolvehicleentries.size == 0) {
    bundle.airpatrolvehicleentries = undefined;
  }

  if(isarray(bundle.crateentries) && bundle.crateentries.size == 0) {
    bundle.crateentries = undefined;
  }

  if(isarray(bundle.vehicleentries) && bundle.vehicleentries.size == 0) {
    bundle.vehicleentries = undefined;
  }

  if(isarray(bundle.var_8f21800662496353) && bundle.var_8f21800662496353.size == 0) {
    bundle.var_8f21800662496353 = undefined;
  }

  damage_tuning::function_c851d31a9ad2e67(bundle);
  bundle.unlockableprojects = undefined;

  if(getdvarint(@ "hash_2976792bac9ddd36", 1)) {
    bundle.availableprojects = undefined;
    bundle.description = undefined;
    bundle.displayname = undefined;
    bundle.unlocktype = undefined;
    bundle.visibilitylevel = undefined;
    bundle.availableoffline = undefined;
    bundle.var_15642e668475ba1a = undefined;
    bundle.availablegamemodes = undefined;
    bundle.var_7352c2073d1e6cec = undefined;
    bundle.var_5cfb1af2fd2e5eac = undefined;
    bundle.var_bcb5afbc3fb1dd39 = undefined;
    bundle.tabletimage = undefined;
    bundle.tutorialvideo = undefined;
    bundle.fullimage = undefined;
    bundle.var_f5afe1a75546822c = undefined;
    bundle.var_6f8870069a3470b8 = undefined;
  }
}

function parsestreakbundles(killstreaklistname) {
  if(!isDefined(killstreaklistname)) {
    return false;
  }

  globals = level.streakglobals;

  if(isDefined(globals.streakbundles)) {
    return false;
  }

  globals.streakbundles = [];
  globals.var_9e0ca257f60b78aa = [];
  killstreaklistbundle = getscriptbundle(killstreaklistname);

  if(!isDefined(killstreaklistbundle)) {
    return false;
  }

  var_8f34e01a145e99e2 = level.sharedfuncs[#"splash"][#"registersplashbundle"];
  level.var_80c8fcefb5ff5fe7 = killstreaklistbundle.var_80c8fcefb5ff5fe7;

  foreach(index, killstreaklistentry in killstreaklistbundle.killstreak_list) {
    if(!isnumber(index)) {
      continue;
    }

    if(!isDefined(killstreaklistentry)) {
      continue;
    }

    killstreakbundlename = killstreaklistentry.bundle;

    if(!isDefined(killstreakbundlename)) {
      continue;
    }

    assert(isxhashasset(killstreakbundlename));

    if(killstreakbundlename == % "killstreak:killstreak_none") {
      continue;
    }

    if(killstreakbundlename == % "hash_40daaf59ab8992e5") {
      continue;
    }

    bundle = getscriptbundle(killstreakbundlename);

    if(!isDefined(bundle)) {
      continue;
    }

    streakref = bundle.killstreakref;

    if(!isDefined(streakref) || streakref == "none") {
      assert(isDefined(streakref));
      continue;
    }

    bundle.var_d80db24c90d421fb = killstreakbundlename;
    function_716a814f97ead08e(killstreaklistentry, streakref);
    function_1e0d70f6bcabbf4d(bundle);
    globals.streakbundles[streakref] = bundle;
    globals.var_9e0ca257f60b78aa[streakref] = index;
    assert(isstring(streakref));
    streakrefxhash = getxhash(streakref);

    if(bundle.lootid) {
      level.var_efc6cfed3c343e5b[streakrefxhash] = bundle.lootid;
    }

    game["dialog"][streakrefxhash] = "killstreak_team_leader" + "_earned";
    game["dialog"][streakref + "_teamleader_friendly_inbound"] = "killstreak_team_leader" + "_ally_callout";
    game["dialog"][streakref + "_teamleader_enemy_inbound"] = "killstreak_team_leader" + "_enemy_callout";
    game["dialog"][streakref + "_teamleader_destroyed"] = "killstreak_team_leader" + "_crash";
    game["dialog"][streakref + "_teamleader_timeout"] = "killstreak_team_leader" + "_timeout";
    streakpoints = bundle.score;

    if(streakpoints > 0) {
      namespace_9d8e359c3b1041e5::registerscoreinfosharedfunc(hashcat(#"killstreak_", streakref), #"value", streakpoints);
    }

    var_7e129d737561c8de = namespace_9d8e359c3b1041e5::function_19145ff013934a47(streakref);

    if(isDefined(var_7e129d737561c8de)) {
      foreach(entry in var_7e129d737561c8de) {
        if(isDefined(entry.weaponname)) {
          namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc(streakref, entry.weaponname, entry.var_e2bc8b2314f1db1a, entry.var_c58f9c252482645d);
        }
      }
    }

    thread initializekillstreak(getxhash(streakref));

    if(level.var_3ae65906471f25f5) {
      [[level.var_dd109c82134a26dd.var_e46d8978833c534c]](bundle);
    }

    if(isDefined(var_8f34e01a145e99e2)) {
      [[var_8f34e01a145e99e2]](streakrefxhash, bundle.earnedsplash);
      [[var_8f34e01a145e99e2]](bundle.usedsplashref, bundle.usedsplash);
    }

    name = isDefined(bundle.name) ? debugtranslatestring(bundle.name) : streakref;
    devgui::add_devgui_command("<dev string:xa6>" + name + "<dev string:xc5>" + streakref + "<dev string:xc8>", "<dev string:xca>" + streakref + "<dev string:xe4>", index);
    devgui::add_devgui_command("<dev string:x10a>" + name + "<dev string:xc5>" + streakref + "<dev string:xc8>", "<dev string:x126>" + streakref + "<dev string:x148>", index);
  }

  return true;
}

function function_71ff9c4f9fbef98f() {
  if(!level.var_ac98e7cc4b10cb11) {
    return;
  }

  globals = level.streakglobals;

  if(!isarray(globals.streakbundles) || globals.var_91bdb7de5b47da10) {
    return;
  }

  globals.var_91bdb7de5b47da10 = [];
  globals.var_c42c4e57b5d38c79 = [];

  devgui::function_9082edeb5db93280("<dev string:x14a>");

  foreach(var_7ce08877f8d926d9 in globals.streakbundles) {
    if(!isarray(var_7ce08877f8d926d9.var_8f21800662496353)) {
      continue;
    }

    var_501d323a381fb0a6 = var_7ce08877f8d926d9.killstreakref;

    modindex = 0;

    foreach(entry in var_7ce08877f8d926d9.var_8f21800662496353) {
      if(entry.proasset) {
        var_87ca8b277fef4dc3 = getscriptbundle(entry.proasset);

        if(!var_87ca8b277fef4dc3) {
          continue;
        }
      }

      if(var_87ca8b277fef4dc3.var_f088013d20169bf3 == #"none") {
        assertmsg("<dev string:x173>");
        continue;
      }

      var_87ca8b277fef4dc3.var_d80db24c90d421fb = entry.proasset;
      function_1e0d70f6bcabbf4d(var_87ca8b277fef4dc3);
      globals.var_91bdb7de5b47da10[entry.proasset] = var_87ca8b277fef4dc3;
      globals.var_99bf84bbdcdf0052[var_87ca8b277fef4dc3.lootid] = entry.proasset;
      globals.var_4384a813e6a0950[var_87ca8b277fef4dc3.lootid] = var_501d323a381fb0a6;
      globals.var_32104ba222114444[var_87ca8b277fef4dc3.lootid] = var_7ce08877f8d926d9.lootid;

      var_4358efe67733cf48 = getxhashsourcename(entry.proasset);
      var_fc1e6a529c2ce9fb = getxhashsourcename(var_87ca8b277fef4dc3.var_f088013d20169bf3);
      devgui::add_devgui_command("<dev string:x1b0>" + var_501d323a381fb0a6 + "<dev string:xc5>" + var_fc1e6a529c2ce9fb + "<dev string:x1b2>" + modindex + "<dev string:x1b4>" + var_87ca8b277fef4dc3.var_f306b2ded8a0a34c + "<dev string:xc8>", "<dev string:x1b6>" + var_4358efe67733cf48 + "<dev string:x1d4>" + var_501d323a381fb0a6);
      modindex++;
    }
  }

  level utility::flag_set("ProContentStreakBundlesParsed");

  devgui::function_77df7fe7dd273e10();
}

function function_716a814f97ead08e(killstreaklistentry, var_85d31a61fe1ece4b) {
  if(!isDefined(killstreaklistentry.ref)) {
    assert(isDefined(killstreaklistentry.ref));
    return;
  }

  if(var_85d31a61fe1ece4b == "replace_me") {
    return;
  }

  assert(var_85d31a61fe1ece4b == killstreaklistentry.ref);
}

function killstreak_savenvgstate() {
  if(!isDefined(self.pers["useNVG"])) {
    return;
  }

  if(self isnightvisionon()) {
    self.pers["useNVG"] = 1;
    self.pers["killstreak_forcedNVGOff"] = 1;
    self nightvisionviewoff(1);
    return;
  }

  self.pers["useNVG"] = 0;
  self.pers["killstreak_forcedNVGOff"] = 0;
}

function killstreak_restorenvgstate() {
  if(!isDefined(self.pers["useNVG"])) {
    return;
  }

  if(self.pers["useNVG"]) {
    self nightvisionviewon(1);
    self.pers["killstreak_forcedNVGOff"] = 0;
  }
}

function function_38dc8b5c461532cb() {
  if(isDefined(level.killstreakthermalvisionset)) {
    function_28d986de72ce85f8(level.killstreakthermalvisionset);
  }

  function_28d986de72ce85f8("killstreak_thermal");
  function_28d986de72ce85f8("killstreak_thermal_fog");
  function_28d986de72ce85f8("killstreak_flash", 0.1);
  function_28d986de72ce85f8("killstreak_static", 0.1);
  function_28d986de72ce85f8("killstreak_slamzoom", 0.1);
  function_28d986de72ce85f8("killstreak_color_light_damage", 0.1, 0.1, 0.3);
  function_28d986de72ce85f8("killstreak_color_heavy_damage", 0.1, 0.2, 0.5);
  function_28d986de72ce85f8("killstreak_thermal_light_damage", 0.1, 0.1, 0.3);
  function_28d986de72ce85f8("killstreak_thermal_heavy_damage", 0.1, 0.2, 0.5);
  function_28d986de72ce85f8("killstreak_ads_shutter", 0.25, 0.1, 0.25);
  function_28d986de72ce85f8("killstreak_weapon_change_shutter", 0.025, 0.08, 0.15);
}

function function_28d986de72ce85f8(visionsetname, fadeintime, fadewait, fadeouttime) {
  if(!isDefined(level.killstreakvisionsets)) {
    level.killstreakvisionsets = [];
  } else if(isDefined(level.killstreakvisionsets[visionsetname])) {
    return;
  }

  visionsetinfo = spawnStruct();
  visionsetinfo.name = visionsetname;
  visionsetinfo.type = function_8d4076adc7c5f2d9(visionsetname);

  if(!isDefined(fadeintime)) {
    fadeintime = 0;
  }

  visionsetinfo.fadeintime = fadeintime;

  if(!isDefined(fadewait)) {
    fadewait = 0;
  }

  visionsetinfo.fadewait = fadewait;

  if(!isDefined(fadeouttime)) {
    fadeouttime = 0;
  }

  visionsetinfo.fadeouttime = fadeouttime;
  level.killstreakvisionsets[visionsetname] = visionsetinfo;
}

function function_8d4076adc7c5f2d9(visionsetname) {
  if(isxhashasset(visionsetname)) {
    return;
  }

  visionsetformat = undefined;

  if(issubstr(visionsetname, "thermal")) {
    visionsetformat = "thermal";
  } else if(issubstr(visionsetname, "color")) {
    visionsetformat = "color";
  }

  return visionsetformat;
}

function function_8bd91ec764c0390b(visionsetname) {
  visionsetinfo = function_dfddef6ddb119ee9(visionsetname);

  if(!isDefined(visionsetinfo)) {
    return;
  }

  thread namespace_9d8e359c3b1041e5::killstreak_setsubvisionsharedfunc(visionsetinfo);
}

function function_9fd22f7d1a941d8a(visionsetname, visionsetstrength) {
  visionsettype = function_8d4076adc7c5f2d9(visionsetname);

  if(!isDefined(visionsetstrength)) {
    visionsetstrength = "light";
  }

  damagevisionset = "killstreak_" + visionsettype + "_" + visionsetstrength + "_damage";
  function_8bd91ec764c0390b(damagevisionset);
}

function function_dfddef6ddb119ee9(visionsetname) {
  if(!(isDefined(visionsetname) && isDefined(level.killstreakvisionsets[visionsetname]))) {
    assertmsg("<dev string:x1f0>");
    return;
  }

  return level.killstreakvisionsets[visionsetname];
}

function function_1a327e2380d538a0(killstreakname, bundle = killstreak::function_85b2d8e857ab4898(killstreakname)) {
  assert(isDefined(bundle.var_d873bcb05e77fbdc), "<dev string:x27b>");

  if(!isDefined(level.var_b0c513b2a2a0cc2d)) {
    level.var_b0c513b2a2a0cc2d = [];
  } else if(isDefined(level.var_b0c513b2a2a0cc2d[killstreakname])) {
    return;
  }

  var_b5a8cace8cecc00b = spawnStruct();
  var_b5a8cace8cecc00b.var_b0bede2bb644da11 = "NONE";
  var_b5a8cace8cecc00b.var_7d33994ce7987fc6 = undefined;
  var_b5a8cace8cecc00b.ref_name = killstreakname;
  var_b5a8cace8cecc00b.killstreak = bundle;
  var_b5a8cace8cecc00b.var_5316e5adb9da5416 = [];
  var_7d33994ce7987fc6 = getscriptbundle(bundle.var_d873bcb05e77fbdc);

  if(bundle.var_f45963b9b9b16d30) {
    foreach(entry in bundle.var_e99c26c95799bb96) {
      if(level.mapname == entry.level_name) {
        var_7d33994ce7987fc6 = getscriptbundle(entry.var_de6402f0cd2f5671);
        break;
      }
    }
  }

  assert(isDefined(var_7d33994ce7987fc6), "<dev string:x2b5>");
  var_b5a8cace8cecc00b.var_7d33994ce7987fc6 = var_7d33994ce7987fc6;
  level.var_b0c513b2a2a0cc2d[killstreakname] = var_b5a8cace8cecc00b;
}

function function_5dc3335c1b599ca2(killstreakname) {
  assert(isDefined(level.var_b0c513b2a2a0cc2d[killstreakname]), "<dev string:x2e0>" + string(killstreakname));
  pbgpostfxbundlestart(self, level.var_b0c513b2a2a0cc2d[killstreakname].var_7d33994ce7987fc6.var_638b38ab1efd6bc1);
  level.var_b0c513b2a2a0cc2d[killstreakname].var_b0bede2bb644da11 = "COLOR";
}

function function_bea0fa24fb02d1f9(killstreakname) {
  assert(isDefined(level.var_b0c513b2a2a0cc2d[killstreakname]), "<dev string:x2e0>" + string(killstreakname));
  pbgpostfxbundleend(self, level.var_b0c513b2a2a0cc2d[killstreakname].var_7d33994ce7987fc6.var_638b38ab1efd6bc1);
  level.var_b0c513b2a2a0cc2d[killstreakname].var_b0bede2bb644da11 = "NONE";
}

function function_818b852f9e5b9(killstreakname) {
  assert(isDefined(level.var_b0c513b2a2a0cc2d[killstreakname]), "<dev string:x2e0>" + string(killstreakname));
  function_55af6d015c4cb895(self, level.var_b0c513b2a2a0cc2d[killstreakname].var_7d33994ce7987fc6.var_d9fdbe549693a0b2);
  pbgpostfxbundlestart(self, level.var_b0c513b2a2a0cc2d[killstreakname].var_7d33994ce7987fc6.var_fa6e3bae2440607d);
  level.var_b0c513b2a2a0cc2d[killstreakname].var_b0bede2bb644da11 = "NVT";
}

function function_ce6ab05f481f1d2e(killstreakname) {
  assert(isDefined(level.var_b0c513b2a2a0cc2d[killstreakname]), "<dev string:x2e0>" + string(killstreakname));
  function_fe2123dba85371ec(self);
  pbgpostfxbundleend(self, level.var_b0c513b2a2a0cc2d[killstreakname].var_7d33994ce7987fc6.var_fa6e3bae2440607d);
  level.var_b0c513b2a2a0cc2d[killstreakname].var_b0bede2bb644da11 = "NONE";
}

function function_84c9ccafa62f748f(killstreakname, var_45e2f2c9fe0120e6) {
  assert(isDefined(level.var_b0c513b2a2a0cc2d[killstreakname]), "<dev string:x2e0>" + string(killstreakname));
  postfx = undefined;

  switch (var_45e2f2c9fe0120e6) {
    case #"hash_aeb945e26332684b":
      postfx = level.var_b0c513b2a2a0cc2d[killstreakname].var_7d33994ce7987fc6.var_11005c05e92a4e9a;
      break;
    case #"hash_53ac04d47fad647c":
      postfx = level.var_b0c513b2a2a0cc2d[killstreakname].var_7d33994ce7987fc6.var_754beb4adc37c52d;
      break;
    case #"hash_49c8711fceccda37":
      postfx = level.var_b0c513b2a2a0cc2d[killstreakname].var_7d33994ce7987fc6.var_b9c1638795e2b499;
      break;
    case #"hash_8cf3416df26a7b58":
      postfx = level.var_b0c513b2a2a0cc2d[killstreakname].var_7d33994ce7987fc6.var_a64520ff92b6d2e4;
      break;
    default:
      break;
  }

  if(isDefined(postfx)) {
    pbgpostfxbundlestart(self, postfx);
  }
}

function function_e00269fccf073417(killstreakname, var_ffef04fa6bbf9292) {
  assert(isDefined(level.var_b0c513b2a2a0cc2d[killstreakname]), "<dev string:x2e0>" + string(killstreakname));
  postfx = undefined;

  switch (var_ffef04fa6bbf9292) {
    case #"hash_b8875768bff1e8e9":
      postfx = level.var_b0c513b2a2a0cc2d[killstreakname].var_7d33994ce7987fc6.var_343e43023ea1690c;
      break;
    case #"hash_18acfaee950aed1b":
      postfx = level.var_b0c513b2a2a0cc2d[killstreakname].var_7d33994ce7987fc6.var_67d317792dcc016c;
      break;
    case #"hash_e17687d1aa4fa707":
      postfx = level.var_b0c513b2a2a0cc2d[killstreakname].var_7d33994ce7987fc6.var_820dd3d670f2ae78;
      break;
    default:
      break;
  }

  pbgpostfxbundlestart(self, postfx);
}

function function_b9ce99a83ff28b5c(killstreakname, var_ffef04fa6bbf9292) {
  assert(isDefined(level.var_b0c513b2a2a0cc2d[killstreakname]), "<dev string:x2e0>" + string(killstreakname));
  postfx = undefined;

  switch (var_ffef04fa6bbf9292) {
    case #"hash_b8875768bff1e8e9":
      postfx = level.var_b0c513b2a2a0cc2d[killstreakname].var_7d33994ce7987fc6.var_343e43023ea1690c;
      break;
    case #"hash_18acfaee950aed1b":
      postfx = level.var_b0c513b2a2a0cc2d[killstreakname].var_7d33994ce7987fc6.var_67d317792dcc016c;
      break;
    case #"hash_e17687d1aa4fa707":
      postfx = level.var_b0c513b2a2a0cc2d[killstreakname].var_7d33994ce7987fc6.var_820dd3d670f2ae78;
      break;
    default:
      break;
  }

  pbgpostfxbundleend(self, postfx);
}

function function_c428d29a2932ffb2(killstreakname) {
  return level.var_b0c513b2a2a0cc2d[killstreakname];
}

function killstreak_waittillexplode(var_19eee95063be9ec9, var_19eee65063be9830, var_19eee75063be9a63, var_19eeec5063bea562, var_19eeed5063bea795, var_19eeea5063bea0fc) {
  ent = spawnStruct();

  if(isDefined(var_19eee95063be9ec9)) {
    thread function_a82da8f73f264d68(var_19eee95063be9ec9, ent);
  }

  if(isDefined(var_19eee65063be9830)) {
    thread function_a82da8f73f264d68(var_19eee65063be9830, ent);
  }

  if(isDefined(var_19eee75063be9a63)) {
    thread function_a82da8f73f264d68(var_19eee75063be9a63, ent);
  }

  if(isDefined(var_19eeec5063bea562)) {
    thread function_a82da8f73f264d68(var_19eeec5063bea562, ent);
  }

  if(isDefined(var_19eeed5063bea795)) {
    thread function_a82da8f73f264d68(var_19eeed5063bea795, ent);
  }

  if(isDefined(var_19eeea5063bea0fc)) {
    thread function_a82da8f73f264d68(var_19eeea5063bea0fc, ent);
  }

  ent waittill(#"returned", msg, param1, param2, param3, param4, param5, param6, param7, param8);
  ent notify(#"die");
  explodeinfo = spawnStruct();
  explodeinfo.msg = msg;
  explodeinfo.param1 = param1;
  explodeinfo.param2 = param2;
  explodeinfo.param3 = param3;
  explodeinfo.param4 = param4;
  explodeinfo.param5 = param5;
  explodeinfo.param6 = param6;
  explodeinfo.param7 = param7;
  explodeinfo.param8 = param8;
  return explodeinfo;
}

function function_a82da8f73f264d68(msg, ent) {
  if(msg != "death") {
    self endon(#"death");
  }

  ent endon(#"die");
  self waittill(msg, param1, param2, param3, param4, param5, param6);
  ent notify(#"returned", msg, param1, param2, param3, param4, param5, param6);
}

function is_indoors(ent, contents) {
  targetpos = ent.origin;
  return !trace::ray_trace_passed(targetpos, targetpos + (0, 0, 10000), ent, contents);
}

function function_6296243da142211b(ent, contents, killstreakowner) {
  ignoreents = [self, ent];

  if(isarray(killstreakowner.var_7c32ee3e9ab8715e)) {
    ignoreents = arraycombine(ignoreents, killstreakowner.var_7c32ee3e9ab8715e);
  }

  return trace::ray_trace_passed(ent getcentroid(), self.origin, ignoreents, contents);
}

function private function_e3a8672cd7c37a64(killstreakowner) {
  self endon(#"death");
  self endon(#"disconnect");
  suffix = killstreakowner.name;

  if(!isDefined(suffix)) {
    suffix = "";
  }

  self endon("kill_streak_target_marker_end_" + suffix);
  contents = trace::create_contents(0, 1, 0, 1, 1, 0);

  while(isDefined(self) && isDefined(killstreakowner.enemytargetmarkergroup) && targetmarkergroups::targetmarkergroupexists(killstreakowner.enemytargetmarkergroup)) {
    if(is_indoors(self, contents)) {
      targetmarkergroupsetentitystate(killstreakowner.enemytargetmarkergroup, self, 1);
    } else {
      targetmarkergroupsetentitystate(killstreakowner.enemytargetmarkergroup, self, 0);
    }

    wait 0.5;
  }
}

function private function_e2d919a48c6ec5b6(killstreakowner, var_ddbec9bb30b4a871) {
  enemyplayer = self;
  enemyplayer endon(#"death", #"disconnect", "kill_streak_target_marker_end_" + (killstreakowner.name ?? ""));
  contents = trace::create_contents(0, 1, 0, 1, 1, 0);

  while(isDefined(var_ddbec9bb30b4a871) && isDefined(enemyplayer) && isDefined(killstreakowner.enemytargetmarkergroup) && targetmarkergroups::targetmarkergroupexists(killstreakowner.enemytargetmarkergroup)) {
    if(var_ddbec9bb30b4a871 function_6296243da142211b(enemyplayer, contents, killstreakowner)) {
      function_38187ef7c844fb3a(killstreakowner.enemytargetmarkergroup, enemyplayer, 1);
      targetmarkergroupsetentitystate(killstreakowner.enemytargetmarkergroup, enemyplayer, 0);
    } else {
      function_3fc498b880daf5fd(killstreakowner.enemytargetmarkergroup, enemyplayer, 1);
      targetmarkergroupsetentitystate(killstreakowner.enemytargetmarkergroup, enemyplayer, 1);
    }

    wait 0.5;
  }
}

function function_dab42d4ffc561af3(ent, var_3dd9e326a956312b) {
  if(!self || !ent) {
    return;
  }

  if(!isDefined(self.var_7c32ee3e9ab8715e)) {
    self.var_7c32ee3e9ab8715e = [];
  }

  self.var_7c32ee3e9ab8715e[self.var_7c32ee3e9ab8715e.size] = ent;
  thread function_733139edf4e697d5(ent, var_3dd9e326a956312b);
}

function private function_733139edf4e697d5(ent, var_3dd9e326a956312b) {
  self endon(#"disconnect");

  if(!isDefined(var_3dd9e326a956312b)) {
    var_3dd9e326a956312b = [];
  }

  var_3dd9e326a956312b[var_3dd9e326a956312b.size] = "death";
  ent utility::waittill_any_in_array(var_3dd9e326a956312b);

  if(isarray(self.var_7c32ee3e9ab8715e)) {
    if(ent && arraycontains(self.var_7c32ee3e9ab8715e, ent)) {
      self.var_7c32ee3e9ab8715e = arrayremove(self.var_7c32ee3e9ab8715e, ent);
      return;
    }

    self.var_7c32ee3e9ab8715e = function_5713d46873b29625(self.var_7c32ee3e9ab8715e);
  }
}

function function_5a4e3aca08ef7a29(killstreakowner) {
  if(!isDefined(killstreakowner.enemytargetmarkergroup) || !targetmarkergroups::targetmarkergroupexists(killstreakowner.enemytargetmarkergroup)) {
    return 0;
  }

  return targetmarkergroupgetentitystate(killstreakowner.enemytargetmarkergroup, self);
}

function function_f87d3123e9b737d6(killstreakowner) {
  if(!isDefined(killstreakowner.enemytargetmarkergroup) || !targetmarkergroups::targetmarkergroupexists(killstreakowner.enemytargetmarkergroup)) {
    return 0;
  }

  return function_57f8e816e780d266(killstreakowner.enemytargetmarkergroup, self, 1);
}

function function_4b478d49af66b9e5(var_1112474ebb264f99) {
  players = level.players;
  ais = getaiarray();
  vehicles = vehicle_getarray();
  assignments = function_c1ca7e2880e58443(var_1112474ebb264f99, players, ais, vehicles);
  return assignments;
}

function function_cd44f136c8bbe504(var_1112474ebb264f99) {
  var_e6d74ef8b978a0b0 = getdvarint(@ "hash_dd84f6cd69e771b8", 7800);
  var_f99b9bd429687e90 = getaiarrayinradius(self.origin, var_e6d74ef8b978a0b0);
  nearbyplayers = getplayersinradius(self.origin, var_e6d74ef8b978a0b0);
  nearbyvehicles = vehicle_getarrayinradius(self.origin, var_e6d74ef8b978a0b0);
  assignments = function_c1ca7e2880e58443(var_1112474ebb264f99, nearbyplayers, var_f99b9bd429687e90, nearbyvehicles);
  return assignments;
}

function private function_c1ca7e2880e58443(var_1112474ebb264f99, playerarray, aiarray, var_3bb7799023459887) {
  var_d164bd71a2690aba = [];
  var_361a7ab2055af3a = [];
  var_d79ad8c4fb866425 = [];

  if(isDefined(playerarray)) {
    foreach(player in playerarray) {
      if(self == player || !isenemyteam(self.team, player.team)) {
        var_d79ad8c4fb866425[var_d79ad8c4fb866425.size] = player;
        continue;
      }

      if(isDefined(player.perks["specialty_covert_ops"]) || isDefined(player.perks["specialty_blindeye"])) {
        continue;
      }

      var_361a7ab2055af3a[var_361a7ab2055af3a.size] = player;
      var_d164bd71a2690aba[var_d164bd71a2690aba.size] = player;
    }
  }

  if(isDefined(aiarray)) {
    foreach(ai in aiarray) {
      if(ai.var_5b2c75a18725dcd9) {
        continue;
      }

      if(!isenemyteam(self.team, ai.team)) {
        var_d79ad8c4fb866425[var_d79ad8c4fb866425.size] = ai;
        continue;
      }

      var_361a7ab2055af3a[var_361a7ab2055af3a.size] = ai;
      var_d164bd71a2690aba[var_d164bd71a2690aba.size] = ai;
    }
  }

  if(!var_1112474ebb264f99 && !level.var_5d54f1947348e054 && isDefined(var_3bb7799023459887)) {
    foreach(vehicle in var_3bb7799023459887) {
      if(vehicle.var_5b2c75a18725dcd9) {
        continue;
      }

      isenemy = 0;

      if(level.teambased) {
        team = vehicle.team;

        if(!isDefined(team) || team == "neutral") {
          if(isDefined(vehicle.owner)) {
            vehicle.team = vehicle.owner.team;
          }
        }

        if(!isDefined(team)) {
          isenemy = 0;
        } else {
          isenemy = vehicle.team != self.team;
        }
      } else {
        isenemy = isDefined(vehicle.owner) && vehicle.owner != self;
      }

      if(isenemy) {
        var_361a7ab2055af3a[var_361a7ab2055af3a.size] = vehicle;
      }
    }
  }

  assignments = spawnStruct();
  assignments.var_d164bd71a2690aba = var_d164bd71a2690aba;
  assignments.enemytargetmarkergroup = var_361a7ab2055af3a;
  assignments.friendlytargetmarkergroup = var_d79ad8c4fb866425;
  return assignments;
}

function function_2f6864f010a9890d(params) {
  if(isbot(self)) {
    return;
  }

  if(isDefined(params.bundle) && params.bundle.targetmarkersettings) {
    var_7b36cc26fecf0947 = getscriptbundle(params.bundle.targetmarkersettings);

    if(!isDefined(params.enemymarkerwidget)) {
      params.enemymarkerwidget = var_7b36cc26fecf0947.var_598d79add3230927;
    }

    if(!isDefined(params.friendlymarkerwidget)) {
      params.friendlymarkerwidget = var_7b36cc26fecf0947.var_f057b69340b14a5c;
    }

    if(!isDefined(params.var_4ab3b60142bb6ee)) {
      params.var_4ab3b60142bb6ee = !var_7b36cc26fecf0947.var_225c495bde49787b;
    }

    if(!isDefined(params.hideoverlaytargetmarkerfriendly)) {
      params.hideoverlaytargetmarkerfriendly = var_7b36cc26fecf0947.hideoverlaytargetmarkerfriendly ?? var_7b36cc26fecf0947.var_3f3a323868e1d507;
    }

    if(!isDefined(params.var_1e1ecace3b3c2a63)) {
      params.var_1e1ecace3b3c2a63 = var_7b36cc26fecf0947.var_1e1ecace3b3c2a63;
    }

    if(!isDefined(params.var_ee7bc8b53cebd37e)) {
      params.var_ee7bc8b53cebd37e = var_7b36cc26fecf0947.var_ee7bc8b53cebd37e;
    }

    if(!isDefined(params.var_20fb10612153223)) {
      params.var_20fb10612153223 = var_7b36cc26fecf0947.var_20fb10612153223;
    }

    if(!isDefined(params.var_4c96a742e6e746c9)) {
      params.var_4c96a742e6e746c9 = var_7b36cc26fecf0947.var_4c96a742e6e746c9;
    }
  }

  var_c7b32611b1635bc4 = utility::issharedfuncdefined(#"game", #"targetmarkergroup_on");
  var_b68899ade11685af = utility::issp() || utility::iszm() || isDefined(params.var_c8595a1483701acb);

  if(!var_b68899ade11685af) {
    var_d4e1dc0ed539a8da = [];
    var_63106d9fec5f8a63 = [];

    foreach(player in level.players) {
      if(level.teambased && player.team == self.team || player == self) {
        var_63106d9fec5f8a63[var_63106d9fec5f8a63.size] = player;
        continue;
      }

      if(isDefined(player.perks["specialty_noscopeoutline"])) {
        continue;
      }

      var_d4e1dc0ed539a8da[var_d4e1dc0ed539a8da.size] = player;
    }

    var_d164bd71a2690aba = var_d4e1dc0ed539a8da;
  } else {
    assignmentfunction = &function_4b478d49af66b9e5;

    if(isbrgamemode() && getdvarint(@ "hash_dd84f6cd69e771b8", 7800) > 0) {
      assignmentfunction = &function_cd44f136c8bbe504;
    }

    if(utility::issharedfuncdefined(params.var_c8595a1483701acb, #"assigntargetmarkers")) {
      assignmentfunction = utility::getsharedfunc(params.var_c8595a1483701acb, #"assigntargetmarkers");
    }

    profilestart();
    assignments = self[[assignmentfunction]]();
    profilestop();
    var_d4e1dc0ed539a8da = assignments.enemytargetmarkergroup ?? [];
    var_63106d9fec5f8a63 = assignments.friendlytargetmarkergroup ?? [];
    var_d164bd71a2690aba = assignments.var_d164bd71a2690aba ?? [];
  }

  enemymarkerwidget = params.enemymarkerwidget ?? % "overlaytargetmarkerenemy";
  friendlymarkerwidget = params.friendlymarkerwidget ?? % "overlaytargetmarkerfriendly";

  if(!var_c7b32611b1635bc4) {
    self.enemytargetmarkergroup = targetmarkergroups::targetmarkergroup_on(enemymarkerwidget, self, var_d4e1dc0ed539a8da, self, 0, 1, 1, params.var_1e1ecace3b3c2a63, params.var_ee7bc8b53cebd37e);
  } else {
    self.enemytargetmarkergroup = namespace_9d8e359c3b1041e5::targetmarkergroup_onsharedfunc(enemymarkerwidget, self, var_d4e1dc0ed539a8da, self, 0, 1, 1, params.var_1e1ecace3b3c2a63, params.var_ee7bc8b53cebd37e);
  }

  var_12c8dfc508baef39 = var_63106d9fec5f8a63;
  var_cf5cdab1be14467c = !params.hideoverlaytargetmarkerfriendly;
  var_def1ff63d8a13201 = 0;

  if(params.hideoverlaytargetmarkerfriendly && params.var_4c96a742e6e746c9) {
    var_12c8dfc508baef39 = [self];
    var_cf5cdab1be14467c = 1;
    var_def1ff63d8a13201 = 1;
  }

  if(var_cf5cdab1be14467c) {
    if(!var_c7b32611b1635bc4) {
      self.friendlytargetmarkergroup = targetmarkergroups::targetmarkergroup_on(friendlymarkerwidget, self, var_12c8dfc508baef39, self, 1, 1, 1, params.var_1e1ecace3b3c2a63, params.var_ee7bc8b53cebd37e, var_def1ff63d8a13201);
    } else {
      self.friendlytargetmarkergroup = namespace_9d8e359c3b1041e5::targetmarkergroup_onsharedfunc(friendlymarkerwidget, self, var_12c8dfc508baef39, self, 1, 1, 1, params.var_1e1ecace3b3c2a63, params.var_ee7bc8b53cebd37e, var_def1ff63d8a13201);
    }
  }

  if(params.var_4ab3b60142bb6ee) {
    foreach(enemy in var_d164bd71a2690aba) {
      enemy thread function_e3a8672cd7c37a64(self);
    }

    thread function_a1aacce800541871();
  }

  if(params.var_20fb10612153223) {
    var_ddbec9bb30b4a871 = params.var_b7a68f2e2c6a8ba1 ?? self;

    foreach(enemy in var_d164bd71a2690aba) {
      enemy thread function_e2d919a48c6ec5b6(self, var_ddbec9bb30b4a871);
    }

    thread function_a3593a3e56607ba2(var_ddbec9bb30b4a871);
  }

  self.var_875dab35c0a0a5b = var_d164bd71a2690aba;
  markedgroups = spawnStruct();
  markedgroups.enemies = var_d4e1dc0ed539a8da;
  markedgroups.friendlies = var_63106d9fec5f8a63;
  markedgroups.var_d164bd71a2690aba = var_d164bd71a2690aba;
  return markedgroups;
}

function function_a402a9f43d6f7512(var_9b094ae36f612d1c, enemymarkerwidget, friendlymarkerwidget, var_feaf3a15592bdcb2, var_20fb10612153223, var_b7a68f2e2c6a8ba1) {
  params = {
    #var_b7a68f2e2c6a8ba1: var_b7a68f2e2c6a8ba1, #var_20fb10612153223: var_20fb10612153223, #var_4ab3b60142bb6ee: !var_feaf3a15592bdcb2, #friendlymarkerwidget: friendlymarkerwidget ?? % "killstreakfriendlytarget", #enemymarkerwidget: enemymarkerwidget ?? % "killstreakenemytarget", #var_c8595a1483701acb: var_9b094ae36f612d1c ?? ""};
  return function_2f6864f010a9890d(params);
}

function function_a1aacce800541871() {
  level endon(#"hash_7ab028711a912edc");
  level endon("removed_targetMarkerGroup_" + self.targetmarkergroupid);

  while(true) {
    level waittill(#"player_spawned", player);

    if(!self.team) {
      return;
    }

    if(!player.team) {
      continue;
    }

    if(!isenemyteam(self.team, player.team)) {
      continue;
    }

    if(isDefined(player.perks["specialty_covert_ops"]) || isDefined(player.perks["specialty_coldblooded_and_hidden"])) {
      continue;
    }

    player thread function_e3a8672cd7c37a64(self);
  }
}

function function_a3593a3e56607ba2(var_ddbec9bb30b4a871) {
  level endon(#"hash_7ab028711a912edc");
  level endon("removed_targetMarkerGroup_" + self.targetmarkergroupid);

  while(true) {
    level waittill(#"player_spawned", enemyplayer);

    if(!self.team) {
      return;
    }

    if(!enemyplayer.team) {
      continue;
    }

    if(!isenemyteam(self.team, enemyplayer.team)) {
      continue;
    }

    if(isDefined(enemyplayer.perks["specialty_covert_ops"]) || isDefined(enemyplayer.perks["specialty_coldblooded_and_hidden"])) {
      continue;
    }

    enemyplayer thread function_e2d919a48c6ec5b6(self, var_ddbec9bb30b4a871);
  }
}

function function_21284b2e0a08d8df(target, player, var_feaf3a15592bdcb2) {
  if(isDefined(player.enemytargetmarkergroup) && targetmarkergroups::targetmarkergroupexists(player.enemytargetmarkergroup)) {
    targetmarkergroups::targetmarkergroup_markentity(target, player.enemytargetmarkergroup);

    if(!var_feaf3a15592bdcb2) {
      target thread function_e3a8672cd7c37a64(player);
    }
  }
}

function function_70e34750441c92eb(killstreakowner) {
  if(isDefined(killstreakowner.enemytargetmarkergroup) && targetmarkergroups::targetmarkergroupexists(killstreakowner.enemytargetmarkergroup)) {
    targetmarkergroupsetextrastate(killstreakowner.enemytargetmarkergroup, self, 1);
  }
}

function function_2b135a54666d89ce(killstreakowner) {
  if(isDefined(killstreakowner.enemytargetmarkergroup) && targetmarkergroups::targetmarkergroupexists(killstreakowner.enemytargetmarkergroup)) {
    targetmarkergroupsetextrastate(killstreakowner.enemytargetmarkergroup, self, 0);
  }
}

function killstreak_assigntargetmarkers(params = {}) {
  if(!isDefined(params.enemymarkerwidget)) {
    params.enemymarkerwidget = params.var_d33b439c3dce3f3d;
  }

  if(!isDefined(params.friendlymarkerwidget)) {
    params.friendlymarkerwidget = params.var_4ef38b0aefb507c6;
  }

  return function_2f6864f010a9890d(params);
}

function function_505d16f50dee75d2(var_4565558cb4444c1e, var_a713170297a2e4b) {
  team = self.team;

  if(level.teambased && !isDefined(team)) {
    return;
  }

  if(var_4565558cb4444c1e.size == 0) {
    return;
  }

  self endon(#"death_or_disconnect");

  while(true) {
    if(isDefined(level.activekillstreaks) && isDefined(self.enemytargetmarkergroup)) {
      foreach(ent in level.activekillstreaks) {
        if(level.teambased) {
          if(ent.team === team) {
            continue;
          }
        } else if(ent.owner == self) {
          continue;
        }

        if(ent.streakname && arraycontains(var_4565558cb4444c1e, ent.streakname) || ent.vehiclename && arraycontains(var_4565558cb4444c1e, ent.vehiclename)) {
          targetmarkergroups::targetmarkergroup_markentity(ent, self.enemytargetmarkergroup);

          if(isarray(var_a713170297a2e4b) && !arraycontains(var_a713170297a2e4b, ent)) {
            var_a713170297a2e4b[var_a713170297a2e4b.size] = ent;
          }

          if(!isDefined(self.enemytargetmarkergroup)) {
            return;
          }
        }
      }
    }

    waitframe();
  }
}

function function_b3302c4317df36c6() {
  if(isbot(self)) {
    return;
  }

  suffix = self.name;

  if(!isDefined(suffix)) {
    suffix = "";
  }

  if(isDefined(self.var_875dab35c0a0a5b)) {
    foreach(player in self.var_875dab35c0a0a5b) {
      player notify("kill_streak_target_marker_end_" + suffix);
    }
  }

  self.var_875dab35c0a0a5b = undefined;
  self.var_7c32ee3e9ab8715e = undefined;
  waitframe();

  if(isDefined(self.enemytargetmarkergroup)) {
    namespace_9d8e359c3b1041e5::targetmarkergroup_offsharedfunc(self.enemytargetmarkergroup);
    self.enemytargetmarkergroup = undefined;
  }

  if(isDefined(self.friendlytargetmarkergroup)) {
    namespace_9d8e359c3b1041e5::targetmarkergroup_offsharedfunc(self.friendlytargetmarkergroup);
    self.friendlytargetmarkergroup = undefined;
  }
}

function function_9fc2f7ee10890d99(streakname) {
  bundle = killstreak::function_85b2d8e857ab4898(streakname);
  assetindex = function_43b5ed5a14a56573(#"scriptbundle_killstreak", bundle.var_d80db24c90d421fb);

  if(isDefined(self)) {
    self setclientomnvar("ui_killstreak_index", assetindex);
  }
}

function function_76bbbe12ce816ed2() {
  assetindex = function_43b5ed5a14a56573(#"scriptbundle_killstreak", %"killstreak:killstreak_none");

  if(isPlayer(self)) {
    self setclientomnvar("ui_killstreak_index", assetindex);
  }
}

function starttabletscreen(streakname, dofstartdelay, var_d254691d42ccc242) {
  screeninfo = function_30ef463cef7f8d2d(streakname);

  if(!isDefined(screeninfo)) {
    return;
  }

  thread tabletomnvarset(screeninfo.omnvar, screeninfo.index);
  bundle = level.streakglobals.streakbundles[streakname];

  if(!isDefined(bundle)) {
    bundle = level.superglobals.staticsuperdata[streakname].bundle;
  }

  if(!var_d254691d42ccc242 && (!isDefined(bundle) || !bundle.var_9f3a5648f6f44ca2)) {
    thread tabletdofset(dofstartdelay, 0);
  }
}

function stoptabletscreen(streakname, var_c12847357f18c6d6, var_d86a55c18547aeb9) {
  screeninfo = function_30ef463cef7f8d2d(streakname);

  if(!isDefined(screeninfo)) {
    return;
  }

  bundle = level.streakglobals.streakbundles[streakname];

  if(var_d86a55c18547aeb9 && (!isDefined(bundle) || !bundle.var_9f3a5648f6f44ca2)) {
    function_da69ab0b14abcbce();
  }

  thread tabletomnvarset(screeninfo.omnvar, -1, var_c12847357f18c6d6);

  if(!isDefined(bundle) || !bundle.var_9f3a5648f6f44ca2) {
    thread tabletdofset(var_c12847357f18c6d6, 1);
  }
}

function tabletomnvarset(omnvar, omnvarval, omnvardelay) {
  self endon(#"disconnect");
  self notify(#"hash_9094e4798873163e");
  self endon(#"hash_9094e4798873163e");

  if(omnvardelay > 0) {
    namespace_9d8e359c3b1041e5::function_4e560ec0be671ce3(omnvardelay);
  }

  self setclientomnvar(omnvar, omnvarval);
}

function private function_30ef463cef7f8d2d(streakname) {
  if(!isDefined(streakname)) {
    iprintlnbold("<dev string:x31a>");

    return;
  }

  if(isDefined(streakname) && isDefined(level.streakglobals)) {
    screenindex = level.streakglobals.var_9e0ca257f60b78aa[streakname];
  } else {
    screenindex = 0;
  }

  screenomnvar = "ui_remote_control_sequence";

  if(!isDefined(screenindex)) {
    screenindex = level.superglobals.staticsuperdata[streakname].id;
    screenomnvar = "ui_super_tablet_sequence";

    if(!isDefined(screenindex)) {
      iprintlnbold("<dev string:x368>" + streakname);

      return;
    }
  }

  tabletinfo = spawnStruct();
  tabletinfo.index = screenindex;
  tabletinfo.omnvar = screenomnvar;
  return tabletinfo;
}

function private tabletdofset(dofdelay, stopdof) {
  self endon(#"disconnect");
  self notify(#"hash_cf5a85b43a7d3c56");
  self endon(#"hash_cf5a85b43a7d3c56");

  if(isDefined(level.var_3bcca8adc0170ed4)) {
    val::group_set(level.var_3bcca8adc0170ed4, 0);
  }

  if(dofdelay > 0) {
    namespace_9d8e359c3b1041e5::function_4e560ec0be671ce3(dofdelay);
  }

  if(stopdof) {
    function_7ef9535e2b5c605b();
  } else {
    function_da69ab0b14abcbce();
  }

  if(isDefined(level.var_3bcca8adc0170ed4)) {
    val::group_reset(level.var_3bcca8adc0170ed4);
  }
}

function function_da69ab0b14abcbce() {
  self enablephysicaldepthoffieldscripting();

  if(namespace_9d8e359c3b1041e5::function_cfb5f8c2e930a89b()) {
    self enablephysicaldepthoffieldscripting(1, 1);
  }

  self setphysicaldepthoffield(1, 0);
  focusdist = namespace_9d8e359c3b1041e5::function_cfb5f8c2e930a89b() ? 10 : 256;
  self setphysicalviewmodeldepthoffield(30, focusdist);
}

function function_7ef9535e2b5c605b() {
  self disablephysicaldepthoffieldscripting();

  if(namespace_9d8e359c3b1041e5::function_cfb5f8c2e930a89b()) {
    self enablephysicaldepthoffieldscripting(1, 0);
  }
}

function private function_5fe2177368586e2f(currenttime, starttime, duration) {
  if(duration > 0) {
    timefraction = (currenttime - starttime) / duration;
    return clamp(timefraction, 0, 1);
  }

  return 1;
}

function function_852e7d8d403629e3(vehicleendtimems) {
  if(!isDefined(self.var_28cd81d46fd0a204)) {
    return;
  }

  var_de3b6d44a01e5998 = self.var_28cd81d46fd0a204 - self.var_134d670aa6c214cd;
  self.var_28cd81d46fd0a204 = vehicleendtimems;
  self.var_134d670aa6c214cd = vehicleendtimems - var_de3b6d44a01e5998;
  self notify(#"remoteCountdown_endTimeUpdated");
}

function function_585fb909f40d8659(vehicleendtimems, var_d61c36eb638dde39, var_e8e1545192745f6d, var_6f6f6a50c6ae29e2, var_333357d527ec8015, var_165c49caef499b8a) {
  self endon(#"death");
  level endon(#"game_ended");
  var_de3b6d44a01e5998 = utility::function_4b74c15943231980(var_d61c36eb638dde39);
  self.var_134d670aa6c214cd = vehicleendtimems - var_de3b6d44a01e5998;
  self.var_28cd81d46fd0a204 = vehicleendtimems;
  var_da416466614061ce = utility::function_4b74c15943231980(var_d61c36eb638dde39 - var_165c49caef499b8a);
  assert(var_da416466614061ce >= 0, "<dev string:x3ae>");
  assert(var_6f6f6a50c6ae29e2 > 0, "<dev string:x3f3>");
  assert(var_e8e1545192745f6d > 0, "<dev string:x419>");

  if(var_333357d527ec8015 > 0.05) {
    var_333357d527ec8015 = 0.05;
  }

  currenttime = gettime();

  while(currenttime < self.var_28cd81d46fd0a204) {
    while(currenttime < self.var_134d670aa6c214cd) {
      waittimesec = utility::function_6f5d2e1f1ff70482(self.var_134d670aa6c214cd - currenttime);
      utility::waittill_any_timeout(waittimesec, "remoteCountdown_endTimeUpdated");
      currenttime = gettime();
    }

    while(currenttime < self.var_28cd81d46fd0a204) {
      self setscriptablepartstate(#"alert", #"on");
      wait var_e8e1545192745f6d;
      self setscriptablepartstate(#"alert", #"off");
      currenttime = gettime();

      if(currenttime < self.var_134d670aa6c214cd) {
        break;
      }

      timefraction = function_5fe2177368586e2f(currenttime, self.var_134d670aa6c214cd, var_da416466614061ce);
      var_c760be110b328576 = utility::function_4b74c15943231980(math::lerp(var_6f6f6a50c6ae29e2, var_333357d527ec8015, timefraction));
      var_f7671337e135d613 = currenttime + var_c760be110b328576;
      var_bc17ff58ac9ed455 = currenttime;

      while(currenttime < var_f7671337e135d613) {
        waittimesec = utility::function_6f5d2e1f1ff70482(var_f7671337e135d613 - currenttime);
        var_3ce300f0043f9a3 = utility::waittill_any_timeout(waittimesec, "remoteCountdown_endTimeUpdated");
        currenttime = gettime();

        if(var_3ce300f0043f9a3 == "remoteCountdown_endTimeUpdated" && currenttime < var_f7671337e135d613) {
          if(currenttime < self.var_134d670aa6c214cd) {
            break;
          }

          var_f41adc2a595e83d = 1 - function_5fe2177368586e2f(currenttime, var_bc17ff58ac9ed455, var_c760be110b328576);
          timefraction = function_5fe2177368586e2f(currenttime, self.var_134d670aa6c214cd, var_da416466614061ce);
          var_c760be110b328576 = var_f41adc2a595e83d * utility::function_4b74c15943231980(math::lerp(var_6f6f6a50c6ae29e2, var_333357d527ec8015, timefraction));
          var_f7671337e135d613 = currenttime + var_c760be110b328576;
        }
      }

      if(currenttime < self.var_134d670aa6c214cd) {
        break;
      }

      currenttime = gettime();
    }
  }
}

function function_51a64dfe550d76fa(player, vehicle, backoffset, upoffset, camerasphereradius, orbitdistanceoverride, var_efb1c56250121594, var_fcd28111ec91a02) {
  focuspos = vehicle.origin + vehicle function_90701fac2fe199e1();
  camangles = undefined;

  if(isDefined(player)) {
    camangles = player getplayerangles();
  } else {
    camangles = vehicle.angles;
  }

  camforward = anglesToForward(camangles);
  camanglesflat = utility::flat_angle(camangles);
  camforwardflat = anglesToForward(camanglesflat);
  orbitrange = orbitdistanceoverride ?? vehicle function_4313f2a677d66f0b();
  desiredcampos = focuspos - orbitrange * camforward - camforwardflat * backoffset + (0, 0, upoffset);
  zoffset = (0, 0, camerasphereradius);

  if(isnumber(var_fcd28111ec91a02)) {
    zoffset = anglestoup(vehicle.angles) * var_fcd28111ec91a02;
  }

  collisioncontents = var_efb1c56250121594 ?? trace::create_contents(1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 0, 1);
  spheretrace = trace::sphere_trace(focuspos + zoffset, desiredcampos, camerasphereradius, vehicle, collisioncontents);
  result = spawnStruct();
  result.success = 0;

  if(spheretrace["fraction"] > 0) {
    result.success = 1;
    result.focuspos = focuspos;
    result.camerapos = spheretrace["shape_position"];
  }

  return result;
}

function isremotekillstreakweapon(weapon) {
  return weapon.var_cf7a85eacc24f37f != #"none";
}

function iskillstreaklockonable(streakname) {
  bundle = level.streakglobals.streakbundles[streakname];

  if(bundle.var_1378fa6b2a0cff51) {
    return false;
  }

  return true;
}

function iskillstreakauto(streakname) {
  bundle = level.streakglobals.streakbundles[streakname];
  return istrue(bundle.isauto);
}

function iskillstreakgrounded(streakname) {
  bundle = level.streakglobals.streakbundles[streakname];
  return istrue(bundle.isground);
}

function function_2e80bd8941888e8e(streakname) {
  bundle = level.streakglobals.streakbundles[streakname];
  return istrue(bundle.isaerial);
}

function iskillstreaksupport(streakname) {
  bundle = level.streakglobals.streakbundles[streakname];
  return istrue(bundle.issupport);
}

function iskillstreakvehicle(streakname) {
  bundle = level.streakglobals.streakbundles[streakname];
  return istrue(bundle.isvehicle);
}