/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_41b63e0cbdea62ea.gsc
**********************************************/

#using script_3c8ea7f78632414c;
#using script_734dce84c468439b;
#using scripts\common\callbacks;
#using scripts\mp\supers;

#namespace captain;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_936c1102f7fcfd5);
}

function function_936c1102f7fcfd5(params) {
  bundle = level.perkbundles["specialty_captain"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_captain", &setcaptain, &unsetcaptain);
  }

  if(isDefined(params.var_5109b530c69d18a1)) {
    level[[params.var_5109b530c69d18a1]]("specialty_captain", &function_9c9fcdbdd0d96cf);
  }
}

function function_9c9fcdbdd0d96cf(params) {
  if(!function_3a35a82e9be58d3d(params)) {
    return;
  }

  self notify(#"captainonkillbuff");
  self.var_b85b83ea0a347ac3 = gettime();
  bundle = level.perkbundles["specialty_captain"];
  superpoints = bundle.var_9defa51b3300632 ?? 100;
  thread supers_mp::givesuperpoints(superpoints);
  thread points::doscoreevent(#"captain_stealth_kill");
  self.var_de0e5e468776d901 = 1;
  var_2c124e2ccc1e8842 = level.sharedfuncs[#"perk"][#"notifyperkbuffactive"];

  if(isDefined(var_2c124e2ccc1e8842)) {
    foreach(perkbuff in bundle.var_ee1c92198ad66b2f) {
      self[[var_2c124e2ccc1e8842]](bundle, perkbuff.var_fbd59bd982c1fe7c);
    }
  }
}

function setcaptain() {
  bundle = level.perkbundles["specialty_captain"];

  if(bundle.var_41187badcca3cdca) {
    thread captainwatchvisibility();
  }
}

function unsetcaptain() {
  self notify(#"captainwatchvisibility");
}

function captainwatchvisibility() {
  self notify(#"captainwatchvisibility");
  self endon(#"captainwatchvisibility");
  self endon(#"death_or_disconnect");
  bundle = level.perkbundles["specialty_captain"];
  var_8fab0534ce60df9a = int((bundle.var_ac0b9c697ca31976 ?? 3) * 1000);
  self.var_deda91cf8fa2fb2a = 0;

  while(true) {
    var_6846bc37669eecd1 = self getplayerssightingme();
    currenttime = gettime();

    if(var_6846bc37669eecd1.size > 0) {
      self.var_60d39f40a7383b40 = 1;
      self.var_deda91cf8fa2fb2a = currenttime;
    } else if(self.var_60d39f40a7383b40 && currenttime - self.var_deda91cf8fa2fb2a >= var_8fab0534ce60df9a) {
      self.var_60d39f40a7383b40 = 0;
    }

    wait 0.25;
  }
}

function function_3a35a82e9be58d3d(deathdata) {
  smeansofdeath = deathdata.smeansofdeath ?? "";
  currenttime = gettime();
  bundle = level.perkbundles["specialty_captain"];
  cooldownms = (bundle.var_a6f76cfe906dbe9b ?? 10) * 1000;

  if(self.var_b85b83ea0a347ac3 > currenttime - cooldownms) {
    return false;
  }

  if(bundle.var_6690867bb6204e91 && deathdata.objweapon issilenced()) {
    return true;
  }

  if(bundle.var_41187badcca3cdca && !self.var_60d39f40a7383b40) {
    return true;
  }

  if(bundle.var_bcea45c9701b0ec) {
    if(smeansofdeath == "MOD_MELEE") {
      return true;
    }

    if(smeansofdeath == "MOD_MELEE_TAKEDOWN") {
      return true;
    }

    if(smeansofdeath == "MOD_EXECUTION") {
      return true;
    }
  }

  if(bundle.var_5331692498cabc0 && weapon::function_e1a6c47f66c6de20(deathdata.objweapon)) {
    return true;
  }

  var_835c51befc9941d1 = (bundle.var_8abb2882ed9990d1 ?? 0.75) * 1000;

  if(bundle.var_5064b8ba56c4edaa && self.activecamoendtime >= currenttime - var_835c51befc9941d1) {
    return true;
  }

  return false;
}