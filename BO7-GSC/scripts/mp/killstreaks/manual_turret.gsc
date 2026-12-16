/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\manual_turret.gsc
****************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\killstreaks\killstreakdeploy.gsc;
#using scripts\mp\utility\train_utility.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\emp_debuff;
#using scripts\mp\hostmigration;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\teams;
#using scripts\mp\utility\weapon_utility;

#namespace manual_turret;

function init() {
  if(utility::issharedfuncdefined(#"manual_turret", #"init")) {
    [[utility::getsharedfunc(#"manual_turret", #"init")]]();
  }

  killstreak_utility::registervisibilityomnvarforkillstreak("manual_turret", "on", 10);
  utility::registersharedfunc(#"killstreak", #"manualturret_disablefire", &manualturret_disablefire);
  utility::registersharedfunc(#"killstreak", #"manualturret_clearplacementinstructions", &manualturret_clearplacementinstructions);
  utility::registersharedfunc(#"killstreak", #"manualturret_delayplacementinstructions", &manualturret_delayplacementinstructions);
  utility::registersharedfunc(#"killstreak", #"hash_29252bc7877f4fbe", &function_31ec7957c5cad997);
}

function weaponcleanupmanualturret(streakinfo, switchresult, weaponobj) {
  if(!switchresult) {
    killstreakdeploy::getridofkillstreakdeployweapon(weaponobj);
  }
}

function tryusemanualturret(streakname) {
  streakinfo = killstreak_utility::createstreakinfo(streakname, self);
  return tryusemanualturretfromstruct(streakinfo);
}

function tryusemanualturretfromstruct(streakinfo) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  weapon_utility::saveweaponstates();
  deployresult = killstreakdeploy::streakdeploy_doweaponswitchdeploy(streakinfo, makeweapon("deploy_manual_turret_mp"), 1, undefined, undefined, &weaponcleanupmanualturret);

  if(!deployresult) {
    return false;
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      return false;
    }
  }

  manualturret_toggleallowplacementactions(0);
  turret = manualturret_create("manual_turret", streakinfo);

  if(!isDefined(turret)) {
    manualturret_toggleallowplacementactions(1);
    return false;
  }

  marker = manualturret_watchplacement(turret, streakinfo, 0, 1.25);

  if(!isDefined(marker)) {
    manualturret_toggleallowplacementactions(1);
    turret delete();
    return false;
  }

  manualturret_toggleallowplacementactions(1);
  manualturret_setplaced(turret, marker);

  if(utility::issharedfuncdefined(#"manual_turret", #"munitionused")) {
    self[[utility::getsharedfunc(#"manual_turret", #"munitionused")]]();
  }

  return true;
}

function manualturret_watchplacement(turret, streakinfo, ignorecancel, var_c6c7c3535d7e7bda) {
  thread utility::callsharedfunc(#"killstreak", #"manualturret_delayplacementinstructions", var_c6c7c3535d7e7bda);
  thread utility::callsharedfunc(#"killstreak", #"hash_29252bc7877f4fbe");
  marker = undefined;

  if(utility::issharedfuncdefined(#"manual_turret", #"gettargetmarker")) {
    marker = self[[utility::getsharedfunc(#"manual_turret", #"gettargetmarker")]](streakinfo, ignorecancel);
  }

  if(!(isDefined(marker) && isDefined(marker.location))) {
    if(self.inlaststand) {
      inventory_utility::_takeweapon("deploy_manual_turret_mp");
    } else if(player::isreallyalive()) {
      killstreak_utility::killstreak_switchbacklastweapon("deploy_manual_turret_mp");
    }

    self notify(#"turret_placement_finished");
    return;
  }

  turret thread manualturret_disablefire(self, 1, 1);

  if(self hasweapon("deploy_manual_turret_mp")) {
    thread killstreak_utility::killstreak_switchbacklastweapon("deploy_manual_turret_mp", 1, 1);
  }

  var_1f804af8a4435c33 = 1;
  delayspawntime = 0.85;
  timeout = hostmigration::function_3fb60bed1477170f("equip_deploy_cancel", delayspawntime);

  if(!isDefined(timeout) || timeout == "timeout") {
    var_1f804af8a4435c33 = 0;
    waitframe();
  }

  self notify(#"turret_placement_finished");
  return var_1f804af8a4435c33 ? marker : undefined;
}

function private function_31ec7957c5cad997() {
  self endon(#"turret_placement_finished");
  self endon(#"death_or_disconnect");
  utility::waittill_any("last_stand_enter", "meatshield_victim_grabbed");
  self notify(#"equip_deploy_cancel");
}

function private manualturret_delayplacementinstructions(delaytime) {
  self endon(#"death_or_disconnect");
  self endon(#"turret_placement_finished");
  self endon(#"equip_deploy_cancel");
  level endon(#"game_ended");
  namespace_9d8e359c3b1041e5::function_4e560ec0be671ce3(delaytime);
  self setclientomnvar("ui_turret_placement", 2);
  thread namespace_9d8e359c3b1041e5::manualturret_clearplacementinstructionssharedfunc("death");
  thread namespace_9d8e359c3b1041e5::manualturret_clearplacementinstructionssharedfunc("turret_placement_finished");
  thread namespace_9d8e359c3b1041e5::manualturret_clearplacementinstructionssharedfunc("equip_deploy_cancel");
}

function manualturret_clearplacementinstructions(clearaction) {
  self endon(#"hash_9e3da9f93e7618a3");
  self endon(#"disconnect");
  level endon(#"game_ended");
  self waittill(clearaction);
  self setclientomnvar("ui_turret_placement", 0);
  self notify(#"hash_9e3da9f93e7618a3");
}

function manualturret_create(turrettype, streakinfo) {
  config = level.sentrysettings[turrettype];
  turret = spawnturret("misc_turret", self.origin, level.sentrysettings[turrettype].weaponinfo);
  turret.owner = self;
  turret.team = self.team;
  turret.angles = self.angles;
  turret.health = 9999;
  turret.maxhealth = config.maxhealth;
  turret.streakinfo = streakinfo;
  turret.turrettype = turrettype;
  turret.shouldsplash = 1;
  turret.ammocount = config.ammo;
  turret.reticlestate = "reticle_on";
  turret.timeout = config.timeout;

  var_ae24eaad32921ae2 = getdvarint(@ "hash_2c01d701bac5d9d3", 0);

  if(var_ae24eaad32921ae2) {
    turret.timeout = 9999;
  }

  turret.carriedby = self;
  turret manualturret_setturretmodel("placed");
  turret makeunusable();
  turret setnodeploy(1);
  turret setdefaultdroppitch(0);
  turret hide();
  turret emp_debuff::allow_emp(0);
  killcamforward = anglesToForward(turret.angles);
  killcampos = turret gettagorigin("tag_laser") + (0, 0, 10);
  killcampos -= killcamforward * 20;
  killcament = spawn("script_model", killcampos);
  killcament linkTo(turret);
  turret.killcament = killcament;
  turret.colmodel = spawn("script_model", turret.origin);
  turret.colmodel.team = turret.team;
  turret.colmodel.owner = turret.owner;
  turret.colmodel setModel("weapon_vm_mg_sentry_turret_invis_base");
  turret.colmodel dontinterpolate();
  turret.colmodel hide();
  turret.colmodel.moverdoesnotkill = 1;
  turret.colmodel.turretparent = turret;
  return turret;
}

function manualturret_setplaced(turret, marker) {
  config = level.sentrysettings[turret.turrettype];
  turret manualturret_setturretmodel("placed");

  if(!isDefined(self.placedsentries)) {
    self.placedsentries = [];
  }

  if(!isDefined(self.placedsentries[turret.turrettype])) {
    self.placedsentries[turret.turrettype] = [];
  }

  if(turret.shouldsplash) {
    if(utility::issharedfuncdefined(#"sound", #"playkillstreakdeploydialog")) {
      self[[utility::getsharedfunc(#"sound", #"playkillstreakdeploydialog")]](turret.streakinfo.streakname);
    }

    splashname = config.teamsplash;

    if(utility::issharedfuncdefined(#"hud", #"teamplayercardsplash")) {
      level thread[[utility::getsharedfunc(#"hud", #"teamplayercardsplash")]](splashname, self);
    }

    turret.shouldsplash = 0;
  }

  turret show();
  turret dontinterpolate();
  turret.angles = marker.angles;
  turret.carriedby = undefined;

  if(isDefined(marker.moving_platform)) {
    turret.moving_platform = marker.moving_platform;
    turret.moving_platform_offset = marker.moving_platform_offset;
    turret.moving_platform_angles_offset = marker.moving_platform_angles_offset;
  }

  if(isDefined(self.hideammoindex)) {
    for(var_873f2b0002e611c3 = self.hideammoindex; var_873f2b0002e611c3 >= 1; var_873f2b0002e611c3--) {
      turret setscriptablepartstate("hide_ammo_" + var_873f2b0002e611c3, "on", 0);
    }
  }

  var_6b68b382ed17bd43 = "off";

  if(turret.reticlestate == "reticle_off") {
    var_6b68b382ed17bd43 = "on";
  }

  turret setscriptablepartstate("hide_reticle", var_6b68b382ed17bd43, 0);
  turret.origin = marker.location;
  turret playSound("sentry_gun_plant");
  turret.colmodel show();
  turret.colmodel.angles = turret.angles;
  turret.colmodel.origin = turret.origin;
  turret.colmodel linkTo(turret, "tag_aim_pivot");

  if(!isbrgamemode()) {
    turreticon = "icon_minimap_mobileturret";
    turret.minimapid = turret objidpoolmanager::createobjective(turreticon, turret.team, undefined, 1, 0);
  }

  turretcount = self.placedsentries[turret.turrettype].size;
  self.placedsentries[turret.turrettype][turretcount] = turret;

  if(turretcount + 1 > 1) {
    self.placedsentries[turret.turrettype][0] notify(#"kill_turret", 0, 0);
  }

  headiconoffset = 70;

  if(turret.model == level.sentrysettings[turret.turrettype].modelbasecover) {
    headiconoffset = 35;
  }

  if(utility::issharedfuncdefined(#"killstreak", #"addtoactivekillstreaklist")) {
    turret[[utility::getsharedfunc(#"killstreak", #"addtoactivekillstreaklist")]](turret.turrettype, "Killstreak_Ground", self, 0, 1, headiconoffset, "carried_turret");
  }

  turret setmode(level.sentrysettings[turret.turrettype].sentrymodeon);
  usedistance = getdvarint(@ "hash_475bdcf02a7c5c6e", 17);
  hintfov = getdvarint(@ "hash_1faf82c0894746bc", 160);
  usefov = getdvarint(@ "hash_955590189adc87c8", 120);
  hinttag = "j_trigger";

  if(!isDefined(turret.useownerobj)) {
    hintpos = turret gettagorigin(hinttag);
    hinticon = undefined;

    if(self usingtouch()) {
      hinticon = "hud_icon_killstreak_turret";
    }

    if(utility::issharedfuncdefined(#"manual_turret", #"createhintobject")) {
      turret.useownerobj = [[utility::getsharedfunc(#"manual_turret", #"createhintobject")]](hintpos, "HINT_BUTTON", hinticon, config.ownerusehintstring, -1, "duration_none", undefined, usedistance, hintfov, usedistance, usefov);
    }
  } else {
    hintpos = turret gettagorigin(hinttag);
    turret.useownerobj setusableenabled(1);
    turret.useownerobj dontinterpolate();
    turret.useownerobj.origin = hintpos;
  }

  turret.useownerobj linkTo(turret, hinttag);

  if(!isDefined(turret.useotherobj)) {
    hintpos = turret gettagorigin(hinttag);

    if(utility::issharedfuncdefined(#"manual_turret", #"createhintobject")) {
      turret.useotherobj = [[utility::getsharedfunc(#"manual_turret", #"createhintobject")]](hintpos, "HINT_BUTTON", undefined, config.otherusehintstring, -1, "duration_none", undefined, usedistance, hintfov, usedistance, usefov);
    }
  } else {
    hintpos = turret gettagorigin(hinttag);
    turret.useotherobj setusableenabled(1);
    turret.useotherobj dontinterpolate();
    turret.useotherobj.origin = hintpos;
  }

  turret.useotherobj linkTo(turret, hinttag);

  if(utility::issharedfuncdefined(#"manual_turret", #"handlemovingplatform")) {
    [[utility::getsharedfunc(#"manual_turret", #"handlemovingplatform")]](turret);
  }

  turret emp_debuff::allow_emp(1);
  turret sentientpoolmanager::registersentient("Killstreak_Static", self);
  turret thread manualturret_delaydeletemarker(self, marker);
  turret thread manualturret_watchuse(self, turret.useownerobj);
  turret thread manualturret_watchuse(self, turret.useotherobj);
  turret thread manualturret_watchpickup(self);
  turret thread manualturret_watchdamage(self);
  turret thread manualturret_watchdeath(self);
  turret thread manualturret_watchdeathongameend();
  turret thread manualturret_watchtimeout(self);
  turret thread manualturret_watchdisown(self);

  if(isDefined(level.wztrain_info) && utility::issharedfuncdefined(#"game", #"handlemovingplatforms")) {
    data = spawnStruct();
    data.deathoverridecallback = &function_29a50478295e6bb1;
    turret thread[[utility::getsharedfunc(#"game", #"handlemovingplatforms")]](data);
  }
}

function function_29a50478295e6bb1(data) {
  engine = train_utility::function_6ec4735c19bb89da();
  assert(isDefined(engine));

  if(!isDefined(engine)) {
    return;
  }

  if(data.lasttouchedplatform == engine) {
    self notify(#"kill_turret", 1);
    return;
  }

  data = spawnStruct();
  data.deathoverridecallback = &function_29a50478295e6bb1;
  self thread[[utility::getsharedfunc(#"game", #"handlemovingplatforms")]](data);
}

function manualturret_setcarried(owner) {
  self endon(#"kill_turret");
  owner endon(#"death_or_disconnect");
  owner endon(#"start_turret_use");
  level endon(#"game_ended");

  if(self.inuse) {
    self.inuse = undefined;
    owner manualturret_toggleallowuseactions(1);
  }

  if(isDefined(self.moving_platform)) {
    self.moving_platform = undefined;
    self.moving_platform_offset = undefined;
    self.moving_platform_angles_offset = undefined;
    self unlink();
  }

  emp_debuff::allow_emp(0);
  sentientpoolmanager::unregistersentient(self.sentientpool, self.sentientpoolindex);
  linkedchildren = self getlinkedchildren();

  foreach(child in linkedchildren) {
    if(isDefined(child)) {
      child unlink();
    }
  }

  if(isDefined(self.minimapid)) {
    if(utility::issharedfuncdefined(#"game", #"returnobjectiveid")) {
      [[utility::getsharedfunc(#"game", #"returnobjectiveid")]](self.minimapid);
    }

    self.minimapid = undefined;
  }

  self.colmodel hide();
  owner manualturret_setinactive(self);
  self hide();
  self.carriedby = owner;
  self notify(#"carried_turret");
  self playSound("sentry_pickup");
  owner weapon_utility::saveweaponstates();
  owner inventory_utility::_giveweapon("deploy_manual_turret_mp");
  owner inventory_utility::_switchtoweapon("deploy_manual_turret_mp");
  owner manualturret_toggleallowplacementactions(0);
  marker = owner manualturret_watchplacement(self, self.streakinfo, 1, 2);

  if(!isDefined(marker)) {
    owner manualturret_toggleallowplacementactions(1);
    return 0;
  }

  owner manualturret_toggleallowplacementactions(1);
  owner manualturret_setplaced(self, marker);
}

function manualturret_setinactive(turret) {
  turret setmode(level.sentrysettings[turret.turrettype].sentrymodeoff);
  turret setturretminimapvisible(0);
  turret manualturret_makealltriggersusable(0);
  turret.useownerobj unlink();
  turret.useotherobj unlink();
}

function manualturret_delaydeletemarker(owner, marker) {
  self endon(#"kill_turret");
  level endon(#"game_ended");
  wait 0.25;

  if(isDefined(marker.visual)) {
    marker.visual delete();
  }
}

function manualturret_watchuse(owner, triggerobj) {
  self endon(#"kill_turret");
  self endon(#"carried_turret");
  owner endon(#"disconnect");
  level endon(#"game_ended");

  foreach(player in level.players) {
    triggerobj enableplayeruse(player);

    if(triggerobj == self.useownerobj) {
      if(player == owner) {
        continue;
      }
    } else if(level.teambased && player.team == owner.team && player != owner) {
      continue;
    }

    triggerobj disableplayeruse(player);
  }

  thread manualturret_disableplayeruseonconnect(owner, triggerobj);

  while(true) {
    triggerobj waittill(#"trigger", player);

    if(self.inuse) {
      continue;
    }

    if(self.stopinteract) {
      if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
        player[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/turret_dying");
      }

      continue;
    }

    if(player isonladder() || !player isonground() || player ismantling()) {
      if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
        player[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/cannot_be_used");
      }

      continue;
    }

    if(player.isjuggernaut) {
      if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
        player[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/jugg_cannot_be_used");
      }

      continue;
    }

    if(utility::issharedfuncdefined(#"manual_turret", #"allowpickupofturret")) {
      if(!player[[utility::getsharedfunc(#"manual_turret", #"allowpickupofturret")]]()) {
        continue;
      }
    }

    self.inuse = 1;
    player manualturret_toggleallowuseactions(0);
    player disableturretdismount();

    if(player == owner) {
      buttontime = 0;

      while(player useButtonPressed() && buttontime < 0.25) {
        waitframe();
        buttontime += level.framedurationseconds;
      }

      if(buttontime >= 0.25) {
        player enableturretdismount();
        continue;
      }
    }

    player notify(#"start_turret_use");
    self.playerusingturret = player;
    manualturret_makealltriggersusable(0);
    player weapon_utility::saveweaponstates();
    player.useweapon = level.sentrysettings[self.turrettype].playerweaponinfo;
    player inventory_utility::_giveweapon(player.useweapon, undefined, undefined, 1);
    turretusetime = gettime();
    result = undefined;

    while(gettime() - turretusetime < 1000) {
      result = manualturret_domonitoredweaponswitch(player, player.useweapon);

      if(!isDefined(result) || result) {
        break;
      }

      waitframe();
    }

    if(!result) {
      self.inuse = undefined;
      self.playerusingturret = undefined;
      manualturret_makealltriggersusable(1);

      if(isDefined(player)) {
        if(player player::isreallyalive()) {
          player manualturret_toggleallowuseactions(1);
          var_834e1ea1f94aef8a = getdvarint(@ "hash_dba4a054e67dd255", 0) == 1;
          lastweaponobj = player weapon_utility::restoreweaponstates(player.lastdroppableweaponobj, var_834e1ea1f94aef8a);
          player switchtoweaponimmediate(lastweaponobj);
        }

        player clearhighpriorityweapon(player.useweapon);
        player inventory_utility::_takeweapon(player.useweapon);
      }

      continue;
    }

    player.currentturret = self;
    player controlturreton(self);

    if(utility::function_2a082dafe6f4bd5b()) {
      player val::set("nightmap_check", "nvg", 0);
    }

    manualturret_applyoverlay(player);

    thread function_c7d9fa33a8460b2d(player);

    thread manualturret_disablefire(player, 0.5, 1);
    thread manualturret_watchammotracker(player);
    thread manualturret_endturretuseonexecution(player);
    thread manualturret_endturretuseonpush(player);
    thread manualturret_endturretusewatch(player);
    thread manualturret_endturretonplayer(player);
    thread manualturret_watchplayerangles(player);
  }
}

function manualturret_domonitoredweaponswitch(var_9aae1059fa4e8fb5, turretuseweapon) {
  self endon(#"kill_turret");
  self endon(#"turret_switch_weapon_timeout");
  var_9aae1059fa4e8fb5 endon(#"death_or_disconnect");
  level endon(#"game_ended");
  thread manualturret_watchturretusetimeout(1);
  result = var_9aae1059fa4e8fb5 inventory_utility::domonitoredweaponswitch(turretuseweapon, 1);
  self notify(#"turret_switch_weapon_ended");
  return result;
}

function manualturret_watchturretusetimeout(timeout) {
  self endon(#"kill_turret");
  self endon(#"turret_switch_weapon_ended");
  level endon(#"game_ended");
  hostmigration::function_e4966571d4968fe9(timeout);
  self notify(#"turret_switch_weapon_timeout");
}

function manualturret_watchdismantle(owner, dismantleobj) {
  self endon(#"kill_turret");
  self endon(#"carried_turret");
  owner endon(#"disconnect");
  level endon(#"game_ended");

  foreach(player in level.players) {
    dismantleobj enableplayeruse(player);

    if(level.teambased && player.team != owner.team) {
      continue;
    } else if(!level.teambased) {
      if(player != owner) {
        continue;
      }
    }

    dismantleobj disableplayeruse(player);
  }

  thread manualturret_disableplayerdismantleonconnect(owner);

  while(true) {
    dismantleobj waittill(#"trigger", player);
    self notify(#"kill_turret", 0, 1);
    break;
  }
}

function manualturret_applyoverlay(user) {
  user killstreak_utility::function_d546aaa588f088c3(self.streakinfo.streakname, "on");
  user setclientomnvar("ui_mobile_turret_controls", 1);
  user setclientomnvar("ui_killstreak_weapon_1_ammo", self.ammocount);
}

function manualturret_removeoverlay(user) {
  user killstreak_utility::function_d546aaa588f088c3(self.streakinfo.streakname, "off");
  user setclientomnvar("ui_mobile_turret_controls", 0);
}

function function_c7d9fa33a8460b2d(user) {
  self endon(#"kill_turret");
  self endon(#"carried_turret");
  user endon(#"end_turret_use");
  user endon(#"disconnect");
  level endon(#"game_ended");
  user notifyonplayercommand("<dev string:x24>", "<dev string:x33>");

  while(true) {
    user waittill(#"hash_a31c9284345aa5ba");

    if(self.reticlestate == "<dev string:x3d>") {
      user iprintlnbold("<dev string:x48>");
      self setscriptablepartstate("<dev string:x5e>", "<dev string:x6b>", 0);
      self.reticlestate = "<dev string:x6e>";
      continue;
    }

    user iprintlnbold("<dev string:x7a>");
    self setscriptablepartstate("<dev string:x5e>", "<dev string:x8f>", 0);
    self.reticlestate = "<dev string:x3d>";
  }
}

function manualturret_disablefire(user, disabletime, enableendons) {
  if(enableendons) {
    user endon(#"death_or_disconnect");
    level endon(#"game_ended");
  }

  if(isDefined(user) && player::isreallyalive()) {
    user freezecontrols(1);
  } else {
    return;
  }

  user hostmigration::function_3fb60bed1477170f("equip_deploy_cancel", disabletime);

  if(!isDefined(self)) {
    return;
  }

  if(isDefined(user) && player::isreallyalive()) {
    user freezecontrols(0);
    return;
  }

  return;
}

function manualturret_enableenemyoutlines(user) {
  if(!isDefined(self.enemyoutlineinfos)) {
    self.enemyoutlineinfos = [];
  }

  thread manualturret_enableenemyoutlinesonconnect(user);

  foreach(enemy in teams::getenemyplayers(user.team)) {
    if(isDefined(enemy.perks["specialty_noscopeoutline"])) {
      if(!enemy player::isreallyalive()) {
        thread manualturret_enableenemyoutlineafterprotection(user, enemy, 1);
      } else if(enemy.avoidkillstreakonspawntimer > 0) {
        thread manualturret_enableenemyoutlineafterprotection(user, enemy);
      }

      continue;
    }

    manualturret_addtooutlinelist(user, enemy);
  }
}

function manualturret_enableenemyoutlinesonconnect(user) {
  self endon(#"kill_turret");
  user endon(#"end_turret_use");

  while(true) {
    level waittill(#"connected", player);
    thread manualturret_enableenemyoutlineafterprotection(user, player, 1);
  }
}

function manualturret_removeoutlineondeath(user, var_42a12700ec944917, outlineid) {
  self endon(#"kill_turret");
  user endon(#"end_turret_use");
  var_42a12700ec944917 waittill(#"death_or_disconnect");
  manualturret_removefromoutlinelist(var_42a12700ec944917, outlineid);

  if(isDefined(var_42a12700ec944917)) {
    thread manualturret_restoreoutlineonspawn(user, var_42a12700ec944917);
  }
}

function manualturret_restoreoutlineonspawn(user, var_42a12700ec944917) {
  self endon(#"kill_turret");
  user endon(#"end_turret_use");
  var_42a12700ec944917 endon(#"disconnect");

  while(true) {
    level waittill(#"player_spawned", player);

    if(player != var_42a12700ec944917) {
      continue;
    }

    thread manualturret_enableenemyoutlineafterprotection(user, player);
  }
}

function manualturret_enableenemyoutlineafterprotection(user, var_42a12700ec944917, waitforspawn) {
  self endon(#"kill_turret");
  user endon(#"end_turret_use");

  if(waitforspawn) {
    var_42a12700ec944917 waittill(#"spawned_player");
  }

  if(var_42a12700ec944917.avoidkillstreakonspawntimer > 0) {
    var_42a12700ec944917 waittill(#"hash_8546449be1f6bef9");
  }

  if(level.teambased && var_42a12700ec944917.team == user.team) {
    return;
  }

  if(isDefined(var_42a12700ec944917.perks["specialty_noscopeoutline"])) {
    return;
  }

  manualturret_addtooutlinelist(user, var_42a12700ec944917);
}

function manualturret_addtooutlinelist(var_83734cdaf1735d3a, playertoadd) {
  outlineinfo = spawnStruct();
  outlineinfo.ent = playertoadd;

  if(utility::issharedfuncdefined(#"outline", #"outlineenableforplayer")) {
    outlineinfo.entoutlineid = [[utility::getsharedfunc(#"outline", #"outlineenableforplayer")]](playertoadd, var_83734cdaf1735d3a, "outline_nodepth_orange", "level_script");
  }

  self.enemyoutlineinfos[self.enemyoutlineinfos.size] = outlineinfo;
  thread manualturret_removeoutlineondeath(var_83734cdaf1735d3a, playertoadd, outlineinfo.entoutlineid);
  return outlineinfo;
}

function manualturret_removefromoutlinelist(var_b1c4a8fbb5b20426, outlineid) {
  if(!isDefined(self.enemyoutlineinfos)) {
    return;
  }

  if(utility::issharedfuncdefined(#"outline", #"outlinedisable")) {
    [[utility::getsharedfunc(#"outline", #"outlinedisable")]](outlineid, var_b1c4a8fbb5b20426);
  }

  var_b9a7db48e3c41673 = [];

  foreach(outlineinfo in self.enemyoutlineinfos) {
    if(outlineinfo.ent == var_b1c4a8fbb5b20426) {
      continue;
    }

    var_b9a7db48e3c41673[var_b9a7db48e3c41673.size] = outlineinfo;
  }

  self.enemyoutlineinfos = var_b9a7db48e3c41673;
}

function manualturret_disableenemyoutlines(user) {
  if(!isDefined(self.enemyoutlineinfos)) {
    return;
  }

  foreach(outlineinfo in self.enemyoutlineinfos) {
    if(utility::issharedfuncdefined(#"outline", #"outlinedisable")) {
      [[utility::getsharedfunc(#"outline", #"outlinedisable")]](outlineinfo.entoutlineid, outlineinfo.ent);
    }
  }

  self.enemyoutlineinfos = undefined;
}

function manualturret_endplayeruse(turret) {
  if(isDefined(turret)) {
    turret.inuse = undefined;
    turret.playerusingturret = undefined;
    turret manualturret_makealltriggersusable(1);
  }

  if(isDefined(self)) {
    if(!self usinggamepad()) {
      self enableturretdismount();
    }

    if(isDefined(turret)) {
      if(isDefined(self.currentturret) && self.currentturret != turret) {
        return;
      }

      self controlturretoff(turret);
      turret manualturret_removeoverlay(self);

      if(!turret.isshuttingdown) {
        turret thread manualturret_watchpickup(turret.owner);
      }
    }

    self.currentturret = undefined;
    manualturret_toggleallowuseactions(1);

    if(utility::function_2a082dafe6f4bd5b()) {
      val::reset_all("nightmap_check");
    }

    if(!isbrgamemode() || !self.inlaststand) {
      var_834e1ea1f94aef8a = getdvarint(@ "hash_dba4a054e67dd255", 0) == 1;
      lastweaponobj = weapon_utility::restoreweaponstates(self.lastdroppableweaponobj, var_834e1ea1f94aef8a);
      self switchtoweaponimmediate(lastweaponobj);
    }

    inventory_utility::_takeweapon(self.useweapon);
    thread manualturret_disablecrouchpronemantle();

    if(player::isreallyalive()) {
      self setOrigin(turret.lastuserpos, 1);
      self setplayerangles(turret.lastuserangles);
    }

    self notify(#"end_turret_use");
  }
}

function manualturret_disablecrouchpronemantle() {
  self endon(#"death_or_disconnect");
  val::set("manual_turret", "crouch", 0);
  val::set("manual_turret", "prone", 0);
  val::set("manual_turret", "mantle", 0);
  hostmigration::function_e4966571d4968fe9(1);
  val::reset_all("manual_turret");
}

function manualturret_disableplayeruseonconnect(owner, useobj) {
  if(isDefined(self)) {
    self endon(#"kill_turret");
    self endon(#"carried_turret");
  }

  owner endon(#"disconnect");
  level endon(#"game_ended");

  while(true) {
    level waittill(#"connected", player);
    useobj disableplayeruse(player);
  }
}

function manualturret_endturretuseonexecution(user) {
  self endon(#"kill_turret");
  self endon(#"carried_turret");
  user endon(#"end_turret_use");
  user endon(#"disconnect");
  level endon(#"game_ended");

  while(true) {
    if(user isinexecutionvictim()) {
      user manualturret_endplayeruse(self);
      break;
    }

    waitframe();
  }
}

function manualturret_endturretuseonpush(user) {
  self endon(#"kill_turret");
  self endon(#"carried_turret");
  user endon(#"end_turret_use");
  user endon(#"disconnect");
  level endon(#"game_ended");
  detachdistancesq = 2500;

  if(isDefined(self.moving_platform)) {
    detachdistancesq = 10000;
  }

  while(true) {
    if(distancesquared(self.origin, user.origin) >= detachdistancesq) {
      user manualturret_endplayeruse(self);
      break;
    }

    waitframe();
  }
}

function manualturret_endturretusewatch(user) {
  self endon(#"kill_turret");
  self endon(#"carried_turret");
  user endon(#"end_turret_use");
  user endon(#"disconnect");
  level endon(#"game_ended");

  while(user useButtonPressed()) {
    waitframe();
  }

  while(true) {
    if(user useButtonPressed()) {
      user manualturret_endplayeruse(self);
      break;
    }

    waitframe();
  }
}

function manualturret_endturretonplayer(user) {
  user endon(#"end_turret_use");
  level endon(#"game_ended");
  user utility::waittill_any("death_or_disconnect", "last_stand_enter");
  user manualturret_endplayeruse(self);
}

function manualturret_watchplayerangles(user) {
  self endon(#"kill_turret");
  user endon(#"end_turret_use");
  user endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(true) {
    self.lastuserpos = user.origin;
    self.lastuserangles = user getplayerangles();
    waitframe();
  }
}

function manualturret_watchpickup(owner) {
  if(!isDefined(owner)) {
    return;
  }

  self endon(#"kill_turret");
  self endon(#"carried_turret");
  owner endon(#"disconnect");
  owner endon(#"start_turret_use");
  level endon(#"game_ended");

  while(isDefined(self) && isDefined(self.useownerobj)) {
    self.useownerobj waittill(#"trigger_progress", player);
    buttontime = 0;

    while(owner useButtonPressed() && buttontime < 0.25) {
      waitframe();
      buttontime += level.framedurationseconds;
    }

    if(!isDefined(player)) {
      continue;
    }

    if(buttontime < 0.25) {
      continue;
    }

    if(self.stopinteract) {
      if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
        player[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/turret_dying");
      }

      continue;
    }

    if(player.isjuggernaut) {
      if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
        player[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/jugg_cannot_be_used");
      }

      continue;
    }

    if(utility::issharedfuncdefined(#"manual_turret", #"allowpickupofturret")) {
      if(!player[[utility::getsharedfunc(#"manual_turret", #"allowpickupofturret")]]()) {
        continue;
      }
    }

    manualturret_makealltriggersusable(0);
    self setmode(level.sentrysettings[self.turrettype].sentrymodeoff);
    owner.placedsentries[self.turrettype] = arrayremove(owner.placedsentries[self.turrettype], self);
    thread manualturret_setcarried(owner);
  }
}

function manualturret_watchdelayedpickup(owner) {
  self endon(#"kill_turret");
  owner endon(#"disconnect");
  level endon(#"game_ended");
  hostmigration::function_e4966571d4968fe9(0.5);
  thread manualturret_watchpickup(owner);
}

function manualturret_disableplayerpickuponconnect(turret) {
  turret endon(#"kill_turret");
  turret endon(#"carried_turret");
  self endon(#"disconnect");
  level endon(#"game_ended");

  while(true) {
    level waittill(#"connected", player);
    turret.useownerobj disableplayeruse(player);
  }
}

function manualturret_watchdamage(owner) {
  if(utility::issharedfuncdefined(#"manual_turret", #"monitordamage")) {
    self[[utility::getsharedfunc(#"manual_turret", #"monitordamage")]](self.maxhealth, "hitequip", &manualturret_handledeathdamage, &manualturret_modifydamage, 1);
  }
}

function manualturret_handledeathdamage(data) {
  attacker = data.attacker;
  objweapon = data.objweapon;
  type = data.meansofdeath;
  damage = data.damage;
  idflags = data.idflags;
  config = level.sentrysettings[self.turrettype];

  if(utility::issharedfuncdefined(#"damage", #"onkillstreakkilled")) {
    notifyattacker = [[utility::getsharedfunc(#"damage", #"onkillstreakkilled")]](config.streakname, attacker, objweapon, type, damage, config.scorepopup, config.vodestroyed, config.destroyedsplash);
  }

  explosivedamage = 0;

  if(type == "MOD_EXPLOSIVE" || type == "MOD_PROJECTILE" || type == "MOD_PROJECTILE_SPLASH" || type == "MOD_GRENADE_SPLASH") {
    explosivedamage = 1;
  }

  self notify(#"kill_turret", explosivedamage, 1);
}

function manualturret_modifydamage(data) {
  attacker = data.attacker;
  objweapon = data.objweapon;
  type = data.meansofdeath;
  damage = data.damage;
  idflags = data.idflags;
  modifieddamage = damage;

  if(utility::issharedfuncdefined(#"killstreak", #"getmodifiedantikillstreakdamage")) {
    modifieddamage = self[[utility::getsharedfunc(#"killstreak", #"getmodifiedantikillstreakdamage")]](attacker, objweapon, type, modifieddamage, self.maxhealth, 1, 1, 2, 7, 5);
  }

  return modifieddamage;
}

function manualturret_disableplayerdismantleonconnect(owner) {
  self endon(#"kill_turret");
  self endon(#"carried_turret");
  owner endon(#"disconnect");
  level endon(#"game_ended");

  while(true) {
    level waittill(#"connected", player);
    player waittill(#"spawned_player");

    if(level.teambased) {
      if(player.team != owner.team) {
        continue;
      }
    }

    self.dismantleobj disableplayeruse(player);
  }
}

function manualturret_watchdeath(owner) {
  self endon(#"carried_turret");
  self waittill(#"kill_turret", skipshutdown, wasdestroyed);
  self.isshuttingdown = 1;

  if(isDefined(owner)) {
    owner.placedsentries[self.turrettype] = arrayremove(owner.placedsentries[self.turrettype], self);
    owner manualturret_setinactive(self);
    manualturret_disableenemyoutlines(owner);

    if(utility::issharedfuncdefined(#"player", #"printgameaction")) {
      owner[[utility::getsharedfunc(#"player", #"printgameaction")]]("<dev string:x93>", owner);
    }

    self.streakinfo.expiredbydeath = istrue(wasdestroyed);
    owner killstreak_utility::recordkillstreakendstats(self.streakinfo);
  }

  if(isDefined(self.playerusingturret)) {
    self.playerusingturret manualturret_endplayeruse(self);
  }

  if(isDefined(self.useownerobj)) {
    self.useownerobj delete();
  }

  if(isDefined(self.useotherobj)) {
    self.useotherobj delete();
  }

  if(!skipshutdown) {
    self playSound("sentry_explode_smoke");
    self setscriptablepartstate("shutdown", "on");
    hostmigration::function_e4966571d4968fe9(2);
    self setscriptablepartstate("explode", "regular");
  } else {
    self setscriptablepartstate("explode", "violent");
  }

  self playSound("mp_equip_destroyed");
  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: self.streakinfo
  });

  if(isDefined(self.killcament)) {
    self.killcament delete();
  }

  if(isDefined(self.colmodel)) {
    self.colmodel delete();
  }

  if(isDefined(self.minimapid)) {
    if(utility::issharedfuncdefined(#"game", #"returnobjectiveid")) {
      [[utility::getsharedfunc(#"game", #"returnobjectiveid")]](self.minimapid);
    }

    self.minimapid = undefined;
  }

  wait 0.2;
  self delete();
}

function manualturret_watchdeathongameend() {
  self endon(#"kill_turret");
  self endon(#"carried_turret");
  level waittill(#"game_ended");
  self notify(#"kill_turret", 0, 0);
}

function manualturret_delayscriptabledelete() {
  level endon(#"game_ended");
  hostmigration::function_e4966571d4968fe9(5);
  self delete();
}

function manualturret_watchtimeout(owner) {
  self endon(#"kill_turret");
  self endon(#"carried_turret");
  owner endon(#"disconnect");
  level endon(#"game_ended");
  var_e33dbb456f5836a7 = self.timeout;

  if(!isDefined(self.timeelapsed)) {
    self.timeelapsed = 0;
  }

  while(self.timeelapsed < var_e33dbb456f5836a7) {
    timepercent = (var_e33dbb456f5836a7 - self.timeelapsed) / var_e33dbb456f5836a7;
    timepercent = int(ceil(clamp(timepercent, 0, 1) * 100));

    if(isDefined(self.playerusingturret)) {
      self.playerusingturret setclientomnvar("ui_killstreak_countdown", int(timepercent));
    }

    self.timeelapsed += level.framedurationseconds;

    if(self.timeelapsed >= var_e33dbb456f5836a7 - 1.5 && !self.stopinteract) {
      self.stopinteract = 1;
    }

    waitframe();
  }

  owner killstreak_utility::playkillstreaktacomdialog(self.streakinfo, "timeout_" + self.streakinfo.streakname, #"leave", 1);
  self notify(#"kill_turret", 0, 0);
}

function manualturret_watchammotracker(user) {
  self endon(#"kill_turret");
  self endon(#"carried_turret");
  user endon(#"end_turret_use");
  user endon(#"disconnect");
  level endon(#"game_ended");
  config = level.sentrysettings[self.turrettype];
  var_13463d1a4d35279b = weaponfiretime(config.weaponinfo);

  if(!isDefined(self.hideammoindex)) {
    self.hideammoindex = 1;
  }

  assert(var_13463d1a4d35279b > 0, "<dev string:xb4>");

  while(user isusingturret()) {
    while(user attackButtonPressed()) {
      self.streakinfo.shots_fired++;
      self.ammocount--;
      user setclientomnvar("ui_killstreak_weapon_1_ammo", self.ammocount);

      if(self.ammocount <= 12) {
        self setscriptablepartstate("hide_ammo_" + self.hideammoindex, "on", 0);
        self.hideammoindex++;
      }

      if(self.ammocount == 100) {
        user killstreak_utility::playkillstreaktacomdialog(self.streakinfo, self.streakinfo.streakname + "_low_ammo", #"ammo_low");
      } else if(self.ammocount <= 0) {
        user killstreak_utility::playkillstreaktacomdialog(self.streakinfo, self.streakinfo.streakname + "_no_ammo", #"ammo_out");
        self notify(#"kill_turret", 0, 0);
        break;
      }

      wait var_13463d1a4d35279b;
    }

    waitframe();
  }
}

function manualturret_watchdisown(owner) {
  self endon(#"kill_turret");
  self endon(#"carried_turret");
  owner thread manualturret_disownonaction(self, "disconnect");
  owner thread manualturret_disownonaction(self, "joined_team");
  owner thread manualturret_disownonaction(self, "joined_spectators");
}

function manualturret_disownonaction(turret, action) {
  turret endon(#"kill_turret");
  self endon(#"carried_turret");
  self endon(#"hash_bf7403362d3fa11f");
  level endon(#"game_ended");
  self waittill(action);
  turret notify(#"kill_turret", 0, 0);
  self notify(#"hash_bf7403362d3fa11f");
}

function manualturret_setturretmodel(type) {
  turretmodel = undefined;

  if(type == "placed") {
    turretmodel = level.sentrysettings[self.turrettype].modelbaseground;
  } else {
    turretmodel = level.sentrysettings[self.turrettype].modeldestroyedground;
  }

  assert(isDefined(turretmodel), "<dev string:x11d>");
  self setModel(turretmodel);
}

function manualturret_makealltriggersusable(bool) {
  if(!bool) {
    self.useownerobj setusableenabled(0);
    self.useotherobj setusableenabled(0);
    return;
  }

  self.useownerobj setusableenabled(1);
  self.useotherobj setusableenabled(1);
}

function manualturret_toggleallowplacementactions(allow) {
  if(allow) {
    val::reset_all("manual_turret_placement");
    return;
  }

  if(player::isreallyalive()) {
    val::set("manual_turret_placement", "sprint", 0);
    val::set("manual_turret_placement", "weapon_switch", 0);
    val::set("manual_turret_placement", "offhand_weapons", 0);
    val::set("manual_turret_placement", "melee", 0);
    val::set("manual_turret_placement", "execution_attack", 0);
    val::set("manual_turret_placement", "ladder_placement", 0);
  }
}

function manualturret_toggleallowuseactions(allow) {
  if(allow) {
    val::reset_all("manual_turret_use");
    return;
  }

  if(player::isreallyalive()) {
    val::set("manual_turret_use", "offhand_weapons", 0);
    val::set("manual_turret_use", "melee", 0);
    val::set("manual_turret_use", "supers", 0);
    val::set("manual_turret_use", "allow_movement", 0);
  }
}