/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_22f61a68d5c6190b.gsc
**********************************************/

#using script_2bf5529af94c9a0;
#using script_33e3590e7eb028f3;
#using script_35ea2ad71d73089b;
#using script_3c8ea7f78632414c;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_56e2519a4d33f9a2;
#using script_596b87215f1ff115;
#using script_728c42c3a24edb82;
#using script_734dce84c468439b;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\gasmask;
#using scripts\common\scene;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\events;
#using scripts\mp\hostmigration;
#using scripts\mp\outofbounds;
#using scripts\mp\parachute;

#namespace nuke;

function init() {
  if(utility::issharedfuncdefined(#"nuke", #"init")) {
    [[utility::getsharedfunc(#"nuke", #"init")]]();
  }

  level function_dd2e08a55a02e7e4();

  setdevdvarifuninitialized(@ "hash_9d7c4e6216d74263", 0);
  setdevdvarifuninitialized(@ "hash_aff3efc76e4dfeb2", 1);
  setdevdvarifuninitialized(@ "hash_256c32636f3dcef2", 0);
  setdevdvarifuninitialized(@ "hash_35e0e06e57d92306", 0);
  setdevdvarifuninitialized(@ "hash_7943c6ec7e44f87c", 0);
  setdevdvarifuninitialized(@ "hash_5bcb2a6d6b46a6a", 0);
  setdevdvarifuninitialized(@ "hash_44ef9f4ed4e26790", -2);
  setdevdvarifuninitialized(@ "hash_be0a984424433eac", 0);
  setdevdvarifuninitialized(@ "hash_35459e73bd0470ca", 0);
  setdevdvarifuninitialized(@ "hash_d5347d0acf0f74b8", -1);
  level thread function_3a5ef0666d1ee788();

  level callback::add(#"hash_47bd32b09a74f83f", &function_fb83dddb894fcc19);
}

function function_dd2e08a55a02e7e4() {
  level.nukeinfo = spawnStruct();
  level.nukecost = killstreak_utility::function_e88d91359aa0273();
  level.nuke_expl_struct = game_utility::getlocalestruct("nuke_expl_pos");
  level.var_972b5465f4c9256e = game_utility::getlocalestruct("nuke_origin");
}

function tryusenuke(var_c29aea62f3c08aa1, var_675fa2b77488d3f7) {
  nukestreak = "nuke";

  if(isDefined(var_c29aea62f3c08aa1)) {
    nukestreak = var_c29aea62f3c08aa1;
  }

  streakinfo = killstreak_utility::createstreakinfo(nukestreak, self);
  return tryusenukefromstruct(streakinfo, var_675fa2b77488d3f7);
}

function tryusenukefromstruct(streakinfo, var_675fa2b77488d3f7) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      streakinfo notify(#"killstreak_finished_with_deploy_weapon");
      return false;
    }
  }

  var_770e7ff156fb2e40 = streakinfo.var_770e7ff156fb2e40 ?? undefined;
  var_9b19d2b58e2d5c9 = undefined;
  var_5fefba97e6418b1c = streakinfo.var_5fefba97e6418b1c ?? undefined;
  bundle = killstreak_utility::function_f943c0602acdc2af(streakinfo.streakname ?? "nuke");

  if(!isDefined(level.nukeinfo.incoming)) {
    level.nukeinfo.incoming = 1;
    level.nukeinfo.player = self;
  } else {
    var_7d0297119f71b637 = bundle.var_fc72e0fe9f062060 ?? % "killstreaks/nuke_already_inbound";

    if(!isxhashasset(var_7d0297119f71b637)) {
      var_7d0297119f71b637 = getxhashasset(var_7d0297119f71b637);
    }

    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](var_7d0297119f71b637);
    }

    return false;
  }

  var_b66d311ce603ce94 = isDefined(bundle) && isDefined(bundle.deployweaponname);

  if(streakinfo.streakname == "nuke_select_location") {
    if(var_b66d311ce603ce94) {
      var_cfd46233f3af1b01 = bundle.deployweaponname;
    } else {
      var_cfd46233f3af1b01 = "iw9_spotter_scope_mp";
    }

    deployresult = killstreakdeploy::streakdeploy_doweaponfireddeploy(streakinfo, weapon_utility::function_d2c8356dc369d9ce(var_cfd46233f3af1b01), "weapon_fired", &weapongivennuke, &weaponswitchendednuke, &weaponfirednuke);
    var_9b19d2b58e2d5c9 = airstrike::airstrike_getownerlookatpos(self);
    var_5fefba97e6418b1c = 25;
    otherteam = team_utility::getotherteam(streakinfo.owner.team);

    if(isDefined(otherteam)) {
      level thread nuke_warnenemiesnukeincoming(otherteam);
    }
  } else if(!level.mercywintriggered) {
    if(var_b66d311ce603ce94) {
      var_cfd46233f3af1b01 = bundle.deployweaponname;
    } else {
      var_cfd46233f3af1b01 = "ks_remote_nuke_mp";
    }

    var_c798ac99eca111f5 = makeweapon(var_cfd46233f3af1b01);

    if(killstreak_utility::function_8bec29aceea719c3(var_c798ac99eca111f5)) {
      deployresult = killstreakdeploy::streakdeploy_doweapontabletdeploy(streakinfo, undefined, undefined, undefined, undefined, var_cfd46233f3af1b01, 0);
    } else {
      if(utility::issharedfuncdefined(#"nuke", #"hash_537b97bb9d2acfc2", 0)) {
        utility::callsharedfunc(#"nuke", #"hash_537b97bb9d2acfc2");
      } else if(bundle.var_aa88a7c836c913d4) {
        var_661430f763665e2d = self getgestureanimlength(bundle.var_3e96ee2e3dc74467) ?? 5;
        thread function_e0cdb607fd8469b4(0, var_661430f763665e2d);
      } else {
        thread function_853cd7724edb2119();
      }

      deployresult = killstreakdeploy::streakdeploy_dogesturedeploy(streakinfo, var_c798ac99eca111f5, "nj[DEbvKlSnlyx^UQyg_", 0);

      if(!deployresult) {
        self notify(#"hash_8d5929299a430b00");
      }
    }
  } else {
    deployresult = 1;
  }

  if(!deployresult || level.gameended) {
    level.nukeinfo.incoming = undefined;
    level.nukeinfo.player = undefined;
    streakinfo notify(#"killstreak_finished_with_deploy_weapon");
    return false;
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      level.nukeinfo.incoming = undefined;
      level.nukeinfo.player = undefined;
      streakinfo notify(#"killstreak_finished_with_deploy_weapon");
      return false;
    }
  }

  thread nuke_start(streakinfo, 0, undefined, var_9b19d2b58e2d5c9, var_770e7ff156fb2e40, var_5fefba97e6418b1c, var_675fa2b77488d3f7, bundle);

  if(streakinfo.streakname != "nuke_select_location" && !level.mercywintriggered) {
    utility::trycall(level.matchdata_logkillstreakevent, "nuke", self.origin);
  }

  points::doscoreevent(#"ss_nuke_deployed");

  if(utility::issharedfuncdefined(#"sound", #"playkillstreakdeploydialog")) {
    self[[utility::getsharedfunc(#"sound", #"playkillstreakdeploydialog")]](streakinfo.streakname);
  }

  return true;
}

function private function_853cd7724edb2119() {
  self endon(#"death_or_disconnect", #"hash_8d5929299a430b00");
  var_26ffef530dd46d79 = #"nuke_walkie_screen";

  if(!self getscriptablehaspart(var_26ffef530dd46d79)) {
    return;
  }

  self waittill(#"nj[DEbvKlSnlyx^UQyg_");
  self setscriptablepartstate(var_26ffef530dd46d79, #"start");
  self waittill(#"offhand_pullback");
  wait 0.71;
  self setscriptablepartstate(var_26ffef530dd46d79, #"press_1");
  wait 0.65;
  self setscriptablepartstate(var_26ffef530dd46d79, #"press_2");
  wait 0.18;
  self setscriptablepartstate(var_26ffef530dd46d79, #"press_3");
  wait 0.4;
  self setscriptablepartstate(var_26ffef530dd46d79, #"press_4");
  wait 0.25;
  self setscriptablepartstate(var_26ffef530dd46d79, #"press_5");
  wait 0.75;
  self setscriptablepartstate(var_26ffef530dd46d79, #"press_6");
  wait 0.2;
  self setscriptablepartstate(var_26ffef530dd46d79, #"press_7");
  wait 0.1;
  self setscriptablepartstate(var_26ffef530dd46d79, #"nuke_incoming");
  wait 0.1;
}

function weapongivennuke(streakinfo) {
  return true;
}

function weaponswitchendednuke(streakinfo, switchresult) {
  if(switchresult) {
    thread airstrike::airstrike_watchforads(streakinfo, "splash_icon_nuke");
  }
}

function weaponfirednuke(streakinfo, firedweaponobj, firedprojectile) {
  mappoint = airstrike::airstrike_getownerlookatpos(self);

  if(!isDefined(mappoint)) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/invalid_point");
    }

    return "continue";
  }

  return "success";
}

function nuke_delaythread(delay, func, owner, streakinfo) {
  level endon(#"nuke_cancelled");

  if(isDefined(delay)) {
    if(utility::issharedfuncdefined(#"nuke", #"hash_f4ef4debbc3f9f35")) {
      [[utility::getsharedfunc(#"nuke", #"hash_f4ef4debbc3f9f35")]](delay);
    }
  }

  level thread[[func]](owner, streakinfo);
}

function nuke_start(streakinfo, allowcancel, launchposoverride, explodeposoverride, var_770e7ff156fb2e40, var_5fefba97e6418b1c, weaponoverride, bundle) {
  level endon(#"nuke_cancelled");
  level notify(#"used_nuke");
  self notify(#"used_nuke");
  streakinfo notify(#"killstreak_finished_with_deploy_weapon", 1);
  nukeinfo = spawnStruct();
  nukeinfo.team = self.pers["team"];
  nukeinfo.allowcancel = istrue(allowcancel);
  nukeinfo.cancelled = undefined;
  nukeinfo.detonated = undefined;
  nukeinfo.gameover = undefined;
  nukeinfo.visioninprogress = 0;
  nukeinfo.timescalefactor = 0;
  nukeinfo.nuketype = streakinfo.streakname;
  nukeinfo.streakinfo = streakinfo;
  nukeinfo.incoming = 1;
  nukeinfo.bundle = bundle ?? killstreak_utility::function_f943c0602acdc2af(streakinfo.streakname ?? "nuke");

  if(isPlayer(self)) {
    nukeinfo.player = self;
  }

  var_69b3c8926729f1be = bundle.nukestarttimer ?? 6;
  var_9fde233a0de1b36b = bundle.var_c8e3eb7874635b39 ?? 10;
  var_81368f2be0e4e68a = bundle.var_e3034fae8b863b70 ?? 0;
  var_15d4fcebdac0935 = bundle.var_8f77f69b329c343e ?? 1;

  if(!var_15d4fcebdac0935) {
    var_5fefba97e6418b1c = bundle.var_12130cca92d2fea7 ?? 10;
  }

  nukegoalpoint = function_e987813b53243a97(nukeinfo.nuketype, explodeposoverride, bundle);
  var_5cc3bfbb33b6b34e = function_e245eabc34354517(nukeinfo.nuketype, nukegoalpoint, launchposoverride, bundle);

  if(getdvarint(@ "hash_5bcb2a6d6b46a6a", 0)) {
    level thread debug_utility::drawsphere(nukegoalpoint, 50, 30, (1, 1, 0));
    level thread debug_utility::drawsphere(var_5cc3bfbb33b6b34e, 50, 30, (1, 1, 0));
    level thread debug_utility::drawline(var_5cc3bfbb33b6b34e, nukegoalpoint, 30, (1, 1, 0));
  }

  nukestarttimer = function_96b3c1c1db4aba59(nukeinfo.nuketype, var_69b3c8926729f1be, var_770e7ff156fb2e40);
  var_80190f60538acc9f = function_b95b8d0e48825b80(nukeinfo.nuketype, var_9fde233a0de1b36b, var_5fefba97e6418b1c);
  nukeweapon = nuke_getweapon(streakinfo, nukeinfo.nuketype, weaponoverride, bundle);
  var_93276ef91758dc84 = function_911b4916fa84c2e5(nukeinfo.nuketype, var_5cc3bfbb33b6b34e, nukegoalpoint);

  if(!isDefined(nukeinfo.clockobject)) {
    nukeinfo.clockobject = spawn("script_origin", var_93276ef91758dc84 + (0, 0, 100));
    nukeinfo.clockobject dontinterpolate();
    nukeinfo.clockobject hide();
  } else {
    nukeinfo.clockobject.origin = var_93276ef91758dc84 + (0, 0, 100);
  }

  nukeinfo.launchpoint = var_5cc3bfbb33b6b34e;
  nukeinfo.goalpoint = nukegoalpoint;
  nukeinfo.starttimer = nukestarttimer;
  nukeinfo.var_ee7d35f769f5e251 = bundle.var_6475b09c71022fc6 ?? 1;
  nukeinfo.explosiontimer = var_80190f60538acc9f;
  nukeinfo.var_88f920889184c39c = nukestarttimer + var_80190f60538acc9f;
  nukeinfo.var_53b9cf5fb0ec77a3 = var_81368f2be0e4e68a;
  nukeinfo.weapon = nukeweapon;
  nukeinfo.inflictor = spawn("script_model", nukegoalpoint + (0, 0, 5000));
  nukeinfo.inflictor setModel("tag_origin");
  nukeinfo.inflictor.team = nukeinfo.team;
  nukeinfo.inflictor.owner = self;
  nukeinfo.inflictor.streakinfo = streakinfo;
  level.nukeinfo = nukeinfo;
  level thread nuke_startlaunchsequence(self, streakinfo, explodeposoverride);

  if(nukeinfo.nuketype == "nuke_multi") {
    level thread utility::delaythread(nukeinfo.starttimer, &function_b0bc682ca7bc17ec, self, streakinfo);
    level thread utility::delaythread(nukeinfo.starttimer, &function_28d6684a96cab3e0, self, streakinfo);
    level thread utility::delaythread(nukeinfo.starttimer, &function_feec581b7f380db9, self, streakinfo);
    level thread utility::delaythread(nukeinfo.starttimer, &function_984972b0639d3d61, self, streakinfo);
    level thread utility::delaythread(nukeinfo.starttimer, &function_e8442f18b85ce76f, self, streakinfo);
  } else {
    if(streakinfo.nuketype == "nuke_select_location") {
      level thread nuke_delaythread(nukeinfo.var_88f920889184c39c, &nuke_createradiationzone, self, streakinfo);
    }

    level thread nuke_delaythread(nukeinfo.var_88f920889184c39c, &nuke_slowmo, self, streakinfo);
    level thread nuke_delaythread(nukeinfo.var_88f920889184c39c, &nuke_explosion, self, streakinfo);
    level thread nuke_delaythread(nukeinfo.var_88f920889184c39c, &nuke_earthquake, self, streakinfo);
    level thread nuke_delaythread(nukeinfo.var_88f920889184c39c + 0.075, &nuke_vision, self, streakinfo);
    level thread nuke_delaythread(nukeinfo.var_88f920889184c39c + 5, &nuke_death, self, streakinfo);
  }

  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: streakinfo
  });

  if(utility::issharedfuncdefined(#"nuke", #"hash_f15ae3904539c3ac")) {
    [[utility::getsharedfunc(#"nuke", #"hash_f15ae3904539c3ac")]](2, level.nukeinfo.team, "nuke");
  }

  if(level.nukeinfo.allowcancel) {
    level thread nuke_watchownerdisconnect(nukeinfo.player);
  }
}

function nuke_watchownerdisconnect(owner) {
  if(!level.nukeinfo.timescalefactor) {
    soundsettimescalefactorfromtable("nuke");
    level.nukeinfo.timescalefactor = 1;
  }

  level endon(#"game_ended");
  owner waittill(#"disconnect");
  nuke_cancel();
}

function nuke_cancel() {
  level.nukeinfo.cancelled = 1;
  level.nukeinfo.incoming = undefined;
  level.nukeinfo.player = undefined;
  nuke_cleartimer();
  setslowmotion(1, 1, 0);
  level notify(#"nuke_cancelled");
}

function nuke_starttimer(streakinfo, traveltime, splashdelay) {
  level endon(#"nuke_cancelled");

  if(traveltime <= 1) {
    return;
  }

  if(!isDefined(splashdelay)) {
    splashdelay = 0;
  }

  if(splashdelay > 0) {
    wait splashdelay;
  }

  bundle = level.nukeinfo.bundle;
  level.nukeinfo.clockobject playSound(bundle.var_5d8866ec9782787f ?? "iw9_mgb_splash");

  if(level.mercywintriggered) {
    setomnvar("ui_nuke_timer_type", 2);
  } else {
    setomnvar("ui_nuke_timer_type", 0);
  }

  setomnvar("ui_nuke_countdown_active", 1);

  if(isDefined(level.nukeinfo.player)) {
    setomnvar("ui_nuke_player_id", level.nukeinfo.player getentitynumber());
  }

  var_54a3cc7eee03047e = traveltime - splashdelay;
  level thread nuke_updateuitimers(var_54a3cc7eee03047e);
  level thread function_851f88a83329ee87(var_54a3cc7eee03047e + (bundle.var_755cde6f48ff591d ?? 0));
}

function private function_851f88a83329ee87(delay) {
  level endon(#"nuke_cancelled");

  if(delay > 0) {
    wait delay;
  }

  nuke_cleartimer();
}

function nuke_cleartimer() {
  setomnvar("ui_nuke_countdown_active", -1);
}

function nuke_startlaunchsequence(owner, streakinfo, explodeposoverride, var_7f9fa5efaee9bddf, var_d9ea6da83ae723a1) {
  nuketype = level.nukeinfo.nuketype;
  nukestarttimer = level.nukeinfo.starttimer;
  var_104cba40ca6f6726 = level.nukeinfo.var_ee7d35f769f5e251;
  var_80190f60538acc9f = level.nukeinfo.explosiontimer;
  var_d5dc54fdd93283f4 = level.nukeinfo.var_88f920889184c39c;
  var_f8d6198e61c1a19c = level.nukeinfo.var_53b9cf5fb0ec77a3;
  launchpos = level.nukeinfo.launchpoint;
  explodepos = level.nukeinfo.goalpoint;
  nukeweapon = level.nukeinfo.weapon;
  var_e2f4e710e1dc15dc = nuketype == "nuke_multi";
  var_41dde4d7f3d7373b = nuketype == "nuke_select_location";
  bundle = level.nukeinfo.bundle;
  level thread nuke_startprelaunchalarm(nukestarttimer, streakinfo, owner);
  level thread function_3c9d3b258ed49487(owner, bundle, var_d9ea6da83ae723a1);
  level thread function_7f79e8ff6442d6(owner, bundle, launchpos, explodepos);
  level thread function_8eddd743ee520031(owner, streakinfo, var_d9ea6da83ae723a1);

  if(var_e2f4e710e1dc15dc && !bundle.var_186d818de7519ac3) {
    level thread function_6a276019731c5517(launchpos, explodepos, var_d5dc54fdd93283f4, streakinfo, owner);
  }

  if(!var_41dde4d7f3d7373b) {
    gametype = game_utility::getgametype();

    if(utility::issharedfuncdefined(#"nuke", #"hash_5248704927e775a")) {
      [[utility::getsharedfunc(#"nuke", #"hash_5248704927e775a")]](gametype);
    }

    if(isDefined(level.timelimit)) {
      if(utility::issharedfuncdefined(#"game", #"setovertimelimitdvar")) {
        [[utility::getsharedfunc(#"game", #"setovertimelimitdvar")]](level.timelimit);
      }
    }

    level.dontendonscore = 1;

    foreach(player in level.players) {
      if(isDefined(player)) {
        player notify(#"abort_killcam");
        player.cancelkillcam = 1;
      }
    }

    level thread nuke_abortkillcamonspawn();
    level.disablespawncamera = 1;
    function_4e5beac0a580e766();

    if(!var_7f9fa5efaee9bddf) {
      level thread utility::delaythread(nukestarttimer, &nuke_starttimer, streakinfo, var_80190f60538acc9f, bundle.var_4dca107e134bc3a9);
    }

    level thread utility::delaythread(var_104cba40ca6f6726, &function_cc12880d629ea681, owner, streakinfo, launchpos, explodepos, explodeposoverride, var_80190f60538acc9f, nukeweapon, var_f8d6198e61c1a19c, var_e2f4e710e1dc15dc);
  }
}

function function_cc12880d629ea681(owner, streakinfo, launchpos, explodepos, explodeposoverride, var_80190f60538acc9f, nukeweapon, var_f8d6198e61c1a19c, var_e2f4e710e1dc15dc) {
  bundle = level.nukeinfo.bundle;

  if(var_e2f4e710e1dc15dc) {
    if(bundle.var_186d818de7519ac3) {
      level thread function_dc6da7889c4ea16d(owner, streakinfo, launchpos, explodepos, explodeposoverride, var_80190f60538acc9f, nukeweapon, var_f8d6198e61c1a19c);
    } else {
      level thread function_6a231b60817b09a2(owner, streakinfo, explodepos, var_80190f60538acc9f, nukeweapon);
    }

    return;
  }

  level thread nuke_launchmissile(owner, streakinfo, launchpos, explodepos, var_80190f60538acc9f, nukeweapon);
}

function nuke_startprelaunchalarm(var_3cc33f7a67e15593, streakinfo, owner) {
  level endon(#"game_ended");

  if(streakinfo.var_4ff6efd39cacbb51) {
    return;
  }

  var_c3c21e7a1a905089 = 0;

  if(isDefined(streakinfo) && isDefined(owner)) {
    owner thread killstreak_utility::playkillstreaktacomdialog(streakinfo, streakinfo.streakname + "_use", #"use", 1, 1);
    owner thread killstreak_utility::playkillstreaktacomdialog(streakinfo, undefined, #"arrive", 1, 2);
  }

  while(var_3cc33f7a67e15593 > 0) {
    if(isDefined(level.nukeinfo.clockobject) && !var_c3c21e7a1a905089) {
      bundle = level.nukeinfo.bundle;
      level.nukeinfo.clockobject playSound(bundle.var_86724668ee3d2b37 ?? #"iw9_mgb_siren");
      var_c3c21e7a1a905089 = 1;
    }

    if(utility::issharedfuncdefined(#"nuke", #"hash_f4ef4debbc3f9f35")) {
      [[utility::getsharedfunc(#"nuke", #"hash_f4ef4debbc3f9f35")]](2);
    }

    var_3cc33f7a67e15593 -= 2;
  }
}

function function_6a276019731c5517(var_2801f7da37580e7e, baseexplosionpoint, var_d5dc54fdd93283f4, streakinfo, owner) {
  level endon(#"game_ended");
  dronemodel = "veh9_mil_air_large_drone_mp";
  bundle = level.nukeinfo.bundle;

  if(isDefined(bundle) && isDefined(bundle.var_a2640887d9e9ecb8)) {
    dronemodel = bundle.var_a2640887d9e9ecb8;
  }

  drone = spawn("script_model", var_2801f7da37580e7e);
  drone setModel(dronemodel);
  drone setCanDamage(0);
  drone.angles = vectortoangles((baseexplosionpoint[0], baseexplosionpoint[1], 0) - (var_2801f7da37580e7e[0], var_2801f7da37580e7e[1], 0));
  drone setscriptablepartstate(#"engine", #"on", 0);
  drone moveTo(var_2801f7da37580e7e + anglesToForward(drone.angles) * 5000, var_d5dc54fdd93283f4);
  level.nukeinfo.drone = drone;
}

function private function_6a231b60817b09a2(owner, streakinfo, explodepos, traveltime, nukeweapon) {
  level endon(#"game_ended");
  assert(isDefined(level.nukeinfo.drone), "<dev string:x24>");
  function_1a2c1f6c63819d4b(owner);
  level.nukeinfo.bombs = [];
  drone = level.nukeinfo.drone;
  nukegravity = (0, 0, -1 * getdvarfloat(@ "bg_gravity", 800));
  explodeposlist = [explodepos - anglesToForward(drone.angles) * 2500, explodepos - anglesToForward(drone.angles) * 1000, explodepos + anglesToForward(drone.angles) * 1000, explodepos + anglesToForward(drone.angles) * 2500, explodepos];
  tracecontents = trace::create_contents(0, 1, 1, 1);
  rightoffset = 500;
  bundle = level.streakglobals.streakbundles[streakinfo.streakname ?? "nuke"];
  var_a73b04cc78c5ee0 = bundle.var_68eb6cbfbe4fa719 ?? 5;
  streakinfo.var_3f92b9fa482c7bdb = 1;

  for(i = 0; i < var_a73b04cc78c5ee0; i++) {
    lastbomb = 0;
    nextindex = i + 1;

    if(nextindex == var_a73b04cc78c5ee0) {
      lastbomb = 1;
    }

    launchoffset = drone.origin - (0, 0, 100) + anglesToForward(drone.angles) * 500;
    launchpos = launchoffset + anglestoright(drone.angles) * rightoffset;
    potentialpos = explodeposlist[i];

    if(!lastbomb) {
      randdist = randomintrange(1000, 2500);
      randangle = randomint(360);
      x = explodeposlist[i][0] + randdist * cos(randangle);
      y = explodeposlist[i][1] + randdist * sin(randangle);
      z = explodeposlist[i][2];
      potentialpos = (x, y, z);
    }

    bombtrace = trace::ray_trace(launchpos, potentialpos, drone, tracecontents);
    newexplodepos = potentialpos;

    if(isDefined(bombtrace) && isDefined(bombtrace["hittype"] != "hittype_none")) {
      newexplodepos = bombtrace["position"];
    }

    nukevelocity = (newexplodepos - 0.5 * nukegravity * squared(traveltime) - launchpos) / traveltime;
    bomb = magicgrenademanual(nukeweapon, launchpos, nukevelocity, traveltime);
    bomb setscriptablepartstate(#"launch_bomb_source", #"on", 0);
    bomb setscriptablepartstate(#"launch", #"on", 0);

    if(lastbomb) {
      level notify(#"hash_55462fd1ecb1f35c");
    }

    level thread function_148cb0e61f6cc046(bomb, streakinfo, traveltime, lastbomb);
    level.nukeinfo.bombs[level.nukeinfo.bombs.size] = bomb;
    wait randomfloatrange(0.5, 1);
    rightoffset -= 250;
  }
}

function private function_1a2c1f6c63819d4b(owner) {
  if(isPlayer(owner)) {
    if(utility::issharedfuncdefined(#"hud", #"teamplayercardsplash")) {
      level thread[[utility::getsharedfunc(#"hud", #"teamplayercardsplash")]]("used_nuke_multi", owner);
    }
  }
}

function private function_b85866b8ce2e497() {
  level.disableannouncer = 1;
  level.battlechatterenabled = 0;

  foreach(player in level.players) {
    player function_971e406eb1e08f74();
  }
}

function private function_dc6da7889c4ea16d(owner, streakinfo, launchpos, explodepos, var_cea9f6441a566558, traveltime, nukeweapon, var_53b9cf5fb0ec77a3) {
  level endon(#"game_ended");
  bundle = level.nukeinfo.bundle;
  var_a73b04cc78c5ee0 = bundle.var_68eb6cbfbe4fa719 ?? 5;
  var_4f42dff7f973721e = bundle.var_23cc712698359974;
  streakinfo.var_3f92b9fa482c7bdb = var_a73b04cc78c5ee0;
  function_1a2c1f6c63819d4b(owner);
  function_b85866b8ce2e497();
  level.nukeinfo.bombs = [];
  spawnangles = undefined;

  if(var_4f42dff7f973721e) {
    if(isDefined(var_cea9f6441a566558)) {
      spawnangles = vectortoangles(var_cea9f6441a566558 - launchpos);
    } else {
      spawnangles = angleclamp180(owner getplayerangles(1) + (0, 225, 0));
    }
  }

  var_7da0be60a30319cf = 5000;
  var_41bc361ed7fd090 = 10000;
  startingangles = vectortoangles((explodepos[0], explodepos[1], 0) - (launchpos[0], launchpos[1], 0));

  if(!isDefined(var_53b9cf5fb0ec77a3)) {
    var_53b9cf5fb0ec77a3 = 0;
  }

  var_80d25b7ccc5b95b3 = traveltime;

  if(!bundle.var_8f77f69b329c343e) {
    var_80d25b7ccc5b95b3 = bundle.var_c8e3eb7874635b39 ?? 10;
  }

  for(i = 0; i < var_a73b04cc78c5ee0; i++) {
    lastbomb = 0;
    nextindex = i + 1;

    if(nextindex == var_a73b04cc78c5ee0) {
      lastbomb = 1;
    }

    if(var_4f42dff7f973721e) {
      bomb = spawn("script_model", launchpos);
      bomb hide(1);
      bomb.angles = spawnangles;
      bomb setModel(bundle.nukebombmodel);

      bomb thread function_5b7c4bbf4869cc16(i);

      bomb.animname = "Prop " + i + 1;
      bomb thread function_bdc28c39487f4a14(0.25);
    } else {
      if(lastbomb) {
        var_7da0be60a30319cf = 0;
        var_41bc361ed7fd090 = 0;
      }

      newexplodepos = explodepos + anglesToForward(startingangles) * var_7da0be60a30319cf;
      newexplodepos += anglestoright(startingangles) * var_41bc361ed7fd090;

      if(getdvarint(@ "hash_5bcb2a6d6b46a6a", 0)) {
        level thread debug_utility::drawline(launchpos, newexplodepos, 30, (1, 0, 0));
        level thread debug_utility::drawsphere(newexplodepos, 50, 30, (1, 0, 0));
      }

      var_3817089140682249 = var_80d25b7ccc5b95b3;

      if(i == 0) {
        var_3817089140682249 = 6;
      } else if(i == 1) {
        var_3817089140682249 = 8.5;
      }

      var_7dae7f8ea43ba5c8 = (0, 0, -1 * getdvarfloat(@ "bg_gravity", 800));
      var_9dce17a116cdf149 = (newexplodepos - 0.5 * var_7dae7f8ea43ba5c8 * squared(var_3817089140682249) - launchpos) / var_3817089140682249;
      bomb = owner weapon::_launchgrenade(bundle.var_72930cc4438eb700, launchpos, var_9dce17a116cdf149, 60);
      bomb.index = i;
      var_7da0be60a30319cf -= 2500;
      var_41bc361ed7fd090 -= 20000;
    }

    if(bomb getscriptablehaspart(#"launch_bomb_source")) {
      bomb setscriptablepartstate(#"launch_bomb_source", #"on", 0);
    }

    if(bomb getscriptablehaspart(#"launch")) {
      bomb setscriptablepartstate(#"launch", #"on", 0);
    }

    level thread function_148cb0e61f6cc046(bomb, streakinfo, var_3817089140682249, lastbomb);
    level.nukeinfo.bombs[level.nukeinfo.bombs.size] = bomb;

    if(lastbomb) {
      if(var_4f42dff7f973721e) {
        var_b59a72bf8a2b7b5c = {
          #angles: spawnangles, #origin: launchpos
        };
        var_b59a72bf8a2b7b5c thread scene::play(level.nukeinfo.bombs, "shot_010", bundle.var_8771d1a9def69831);
        sceneduration = var_b59a72bf8a2b7b5c scene::function_b3c7b792a7a154fa("shot_010");
      }

      level notify(#"hash_55462fd1ecb1f35c");
    }

    if(var_53b9cf5fb0ec77a3 > 0) {
      wait var_53b9cf5fb0ec77a3;
      continue;
    }

    waitframe();
  }
}

function private function_3c9d3b258ed49487(owner, bundle, var_d9ea6da83ae723a1) {
  owner endon(#"disconnect");
  level endon(#"game_ended");

  if(!bundle.var_abe317952859e066) {
    return;
  }

  if(var_d9ea6da83ae723a1) {
    return;
  }

  owner player_utility::_freezecontrols(1);
  owner setclientomnvar("ui_bink_overlay_state", 1);
  owner playcinematicforplayer(bundle.var_f8a2cffc958db961, 1);
  wait bundle.var_fe87fffb6585cd02 ?? 4;
  owner setclientomnvar("ui_bink_overlay_state", 0);
  owner stopcinematicforplayer(1, 1);
}

function private function_7f79e8ff6442d6(owner, bundle, launchpos, explodepos) {
  if(!bundle.var_7356d1b3c8fe4af9) {
    return;
  }

  var_8ef7643bbaa22ee8 = spawn("script_model", launchpos);
  var_8ef7643bbaa22ee8 setModel(bundle.var_629c2841e954d55);
  var_8ef7643bbaa22ee8.angles = vectortoangles((explodepos[0], explodepos[1], 0) - (launchpos[0], launchpos[1], 0));
  level thread function_6a0094e9e2eb7e67(var_8ef7643bbaa22ee8);
  var_8ef7643bbaa22ee8 setscriptablepartstate("launch_missile_source", "on", 0);
}

function private function_6a0094e9e2eb7e67(scriptable) {
  level endon(#"game_ended");
  level waittill(#"nuke_detonated");

  if(isDefined(scriptable)) {
    scriptable delete();
  }
}

function private function_bdc28c39487f4a14(delay) {
  self endon(#"death");
  wait delay;

  if(isDefined(self)) {
    self show();
  }

  wait 0.5;

  if(isDefined(self)) {
    self setscriptablepartstate(#"exhaust", #"on", 0);
  }
}

function private function_5b7c4bbf4869cc16(bombindex) {
  self endon(#"death");
  self endon(#"hash_c5819b72670cae2a");
  level notify("<dev string:x5d>" + bombindex);
  var_63708a99e4f3aa46 = getdvarint(@ "hash_35e0e06e57d92306", 0);

  if(var_63708a99e4f3aa46 == 0) {
    return;
  }

  if(!isDefined(level.var_202b702f60120143)) {
    level.var_202b702f60120143 = [];
  }

  level.var_202b702f60120143[bombindex] = [];
  thread function_f50a982f9aecd95b(bombindex);

  while(true) {
    pos = self gettagorigin(#"tag_origin");

    if(!arraycontains(level.var_202b702f60120143[bombindex], pos)) {
      level.var_202b702f60120143[bombindex][level.var_202b702f60120143[bombindex].size] = pos;
    }

    wait 0.1;
  }
}

function private function_f50a982f9aecd95b(bombindex) {
  level endon("<dev string:x5d>" + bombindex);

  while(true) {
    foreach(pos in level.var_202b702f60120143[bombindex]) {
      sphere(pos, 200, (1, bombindex * 50 / 255, bombindex), 0, 1);
    }

    waitframe();
  }
}

function function_148cb0e61f6cc046(bomb, streakinfo, traveltime, lastbomb) {
  bundle = level.nukeinfo.bundle;

  if(bundle.var_5fade1b3b01895ff) {
    bomb waittill(#"detonate");
  } else if(lastbomb && !bundle.var_d33617f114b4b820) {
    wait traveltime - 2.8;

    if(bomb getscriptablehaspart(#"last_bomb_sfx")) {
      bomb setscriptablepartstate(#"last_bomb_sfx", #"on", 0);
    }

    wait 2.8;
  } else {
    wait traveltime;
  }

  if(bomb getscriptablehaspart(#"exhaust")) {
    bomb setscriptablepartstate(#"exhaust", #"off", 0);
  }

  position = bomb.origin;
  bombowner = level.nukeinfo.player;

  if(bundle.var_857248f35c95c66) {
    var_5e09edc3691c3b1 = bundle.var_857248f35c95c66;

    if(!lastbomb) {
      var_5e09edc3691c3b1 += "_no_shake";
    }

    utility::function_ce86ddbb7d60e9bd(position, var_5e09edc3691c3b1, bombowner);
  } else {
    shakeduration = 3;
    var_39bbe706cd34d2ec = 0.3;
    var_39deeb06cd5b2370 = 0.15;
    var_39def506cd5b396e = 0.1;
    radiusscalemax = 1500;
    radiusscalemid = 5000;
    radiusscalemin = 10000;

    if(utility::issharedfuncdefined(#"shellshock", #"artillery_earthquake")) {
      [[utility::getsharedfunc(#"shellshock", #"artillery_earthquake")]](position, shakeduration, var_39bbe706cd34d2ec, var_39deeb06cd5b2370, var_39def506cd5b396e, radiusscalemax, radiusscalemid, radiusscalemin, undefined, 1, 1);
    }
  }

  killradius = 3000;
  var_1cf23c74ee1714f6 = nuke_cankilleverything();

  if(var_1cf23c74ee1714f6) {
    function_aa8b1b4adf8f6b80(bombowner, position, killradius);
  }

  if(isDefined(streakinfo.var_3f92b9fa482c7bdb)) {
    if(!isDefined(streakinfo.var_95add84cbd26b06a)) {
      streakinfo.var_95add84cbd26b06a = 0;
    }

    streakinfo.var_95add84cbd26b06a++;

    if(streakinfo.var_95add84cbd26b06a == streakinfo.var_3f92b9fa482c7bdb) {
      function_851f88a83329ee87(bundle.var_755cde6f48ff591d);
    }
  }

  if(lastbomb) {
    level notify(#"hash_b097322db210669", position);

    if(!isDefined(streakinfo.var_3f92b9fa482c7bdb)) {
      function_851f88a83329ee87(bundle.var_755cde6f48ff591d);
    }

    level.nukeinfo.detonated = 1;
    level notify(#"nuke_detonated");
    var_9b2213362002c049 = "iw9_mgb_post_fire";
    bundle = level.nukeinfo.bundle;

    if(isDefined(bundle) && isDefined(bundle.var_66e66fa35d7d805c)) {
      var_9b2213362002c049 = bundle.var_66e66fa35d7d805c;
    }

    utility::play_loopsound_in_space(var_9b2213362002c049, bomb.origin);

    if(!level.mercywintriggered && isDefined(level.nukeinfo.player) && isDefined(streakinfo)) {
      var_5d0e3b73cd0df012 = 0;
      nukeattacker = level.nukeinfo.player;
      nukeweapon = makeweapon(level.nukeinfo.weapon);

      foreach(victim in level.players) {
        if(!isDefined(victim)) {
          continue;
        }

        var_5d0e3b73cd0df012++;
        events::function_7fae313f10bc9d47(nukeattacker, victim, nukeattacker, nukeweapon, streakinfo);
      }

      streakinfo.kills = var_5d0e3b73cd0df012;
      nukeattacker killstreak_utility::recordkillstreakendstats(streakinfo);
    }
  }

  if(bundle.var_23cc712698359974) {
    bomb notify(#"hash_c5819b72670cae2a");
    bomb setscriptablepartstate(#"payload", level.var_261de636e755e4f4 ?? #"detonate", 0);

    if(lastbomb) {
      bomb setscriptablepartstate(#"blast", #"blast", 0);
    }

    return;
  }

  if(bundle.var_843eecfac716f967) {
    bomb show();

    if(lastbomb) {
      bomb setscriptablepartstate(#"hash_10b484773ae90427", #"on", 0);
    } else if(bomb.index == 0) {
      bomb setscriptablepartstate(#"first_explode", #"on", 0);
    } else {
      bomb setscriptablepartstate(#"second_explode", #"on", 0);
    }

    wait 0.05;
    bomb delete();
    return;
  }

  bomb detonate();
}

function function_978dcf15de4c2c31(bomb, traveltime) {
  bomb endon(#"death");
  bomb endon(#"explode");
  timecounter = 0;
  var_4389ac0c404fdb4 = 0;

  while(true) {
    if(timecounter >= 8) {
      break;
    }

    timecounter += 0.05;
    wait 0.05;
  }
}

function function_aa8b1b4adf8f6b80(owner, position, killradius) {
  killradiussq = killradius * killradius;
  nukeattacker = owner;
  nukeweapon = makeweapon(level.nukeinfo.weapon);
  characterlist = utility::function_1b1340a94b43b874(position, killradius);

  foreach(character in characterlist) {
    if(!isDefined(character)) {
      continue;
    }

    if(player::isreallyalive(character)) {
      character.nuked = 1;

      if(level.teambased) {
        if(isDefined(owner) && character.team == owner.team || !isDefined(owner)) {
          nukeattacker = character;
        }
      } else if(!isDefined(owner)) {
        nukeattacker = character;
      }

      character dodamage(999999, level.nukeinfo.inflictor.origin, nukeattacker, level.nukeinfo.inflictor, "MOD_EXPLOSIVE", nukeweapon, "none");
    }
  }

  killstreaklist = level.activekillstreaks;
  vehiclelist = undefined;

  if(isDefined(level.vehicle) && isDefined(level.vehicle.interact) && isDefined(level.vehicle.interact.vehicles)) {
    vehiclelist = level.vehicle.interact.vehicles;
  }

  equipmentlist = [[level.getactiveequipmentarray]]();
  activeobjects = [];
  activeobjects = arraycombineunique(activeobjects, killstreaklist, vehiclelist, equipmentlist);

  foreach(object in activeobjects) {
    if(!isDefined(object)) {
      continue;
    }

    if(distancesquared(object.origin, position) > killradiussq) {
      continue;
    }

    if(object vehicle::is_vehicle() && !isDefined(object.streakinfo)) {
      object.dontspawnhusk = 1;
      object vehicle::explode();
      continue;
    }

    object dodamage(99999, level.nukeinfo.inflictor.origin, nukeattacker, level.nukeinfo.inflictor, "MOD_EXPLOSIVE", nukeweapon, "none");
  }
}

function nuke_launchmissile(owner, streakinfo, launchpos, explodepos, traveltime, nukeweapon) {
  level endon(#"game_ended");

  if(isPlayer(owner)) {
    if(utility::issharedfuncdefined(#"hud", #"teamplayercardsplash")) {
      level thread[[utility::getsharedfunc(#"hud", #"teamplayercardsplash")]]("used_nuke", owner);
    }
  }

  nukegravity = (0, 0, -1 * getdvarfloat(@ "bg_gravity", 800));
  nukevelocity = (explodepos - 0.5 * nukegravity * squared(traveltime) - launchpos) / traveltime;
  level.nukeinfo.missile = magicgrenademanual(nukeweapon, launchpos, nukevelocity, traveltime);
  level.nukeinfo.missile setscriptablepartstate(#"launch", #"on", 0);

  var_63708a99e4f3aa46 = getdvarint(@ "hash_35e0e06e57d92306", 0);

  if(var_63708a99e4f3aa46) {
    sphere(launchpos, 500, (0, 1, 0), 0, 1000);
    sphere(explodepos, 500, (1, 0, 0), 0, 1000);

    while(isDefined(level.nukeinfo.missile)) {
      sphere(level.nukeinfo.missile.origin, 100, (1, 1, 1), 0, 1);
      wait 0.05;
    }
  }

}

function nuke_findunobstructedfiringinfo(nukestart, nukeend, var_78e59aa159b9a7e2) {
  nukeinfo = spawnStruct();
  collisioncontents = physics_createcontents(["physicscontents_vehicleclip", "physicscontents_missileclip", "physicscontents_clipshot"]);
  currentmin = -2000;
  currentmax = 2000;
  nukegravity = (0, 0, -1 * getdvarfloat(@ "bg_gravity", 800));

  while(true) {
    var_59c193ecf13ab5b1 = nukestart;
    var_54de6522fa6c5f28 = var_59c193ecf13ab5b1 + (0, 0, 5000);

    if(trace::ray_trace_passed(var_59c193ecf13ab5b1, var_54de6522fa6c5f28, undefined, collisioncontents)) {
      nukevelocity = (nukeend - 0.5 * nukegravity * squared(var_78e59aa159b9a7e2) - var_59c193ecf13ab5b1) / var_78e59aa159b9a7e2;
      nukeinfo.sourcepos = var_59c193ecf13ab5b1;
      nukeinfo.goalpos = nukeend;
      nukeinfo.initvelocity = nukevelocity;
      break;
    }

    var_59c193ecf13ab5b1 += anglestoright(self.angles) * randomintrange(currentmin, currentmax);
    currentmin = int(currentmin * 1.3);
    currentmax = int(currentmax * 1.3);
    waitframe();
  }

  return nukeinfo;
}

function nuke_explosion(owner, streakinfo) {
  level endon(#"nuke_cancelled");
  nuke_cleartimer();
  level.nukeinfo.detonated = 1;
  level notify(#"nuke_detonated");

  if(streakinfo.skipexplosion) {
    return;
  }

  if(isDefined(level.nukeinfo.missile)) {
    level.nukeinfo.missile setscriptablepartstate(#"launch", #"off", 0);
    level.nukeinfo.missile delete();
  }

  var_6731f527e8cddba3 = spawn("script_model", level.nukeinfo.goalpoint);
  var_6731f527e8cddba3 setModel("ks_nuke_mp");
  var_6731f527e8cddba3 setscriptablepartstate(#"explode", #"on", 0);

  if(utility::issharedfuncdefined(#"entity", #"hash_cb0d9e569e0f2002")) {
    var_6731f527e8cddba3 thread[[utility::getsharedfunc(#"entity", #"hash_cb0d9e569e0f2002")]](50);
  }

  thread nuke_startexplosionaudio(level.nukeinfo.goalpoint, streakinfo);

  if(level.nukeinfo.nuketype != "nuke_select_location") {
    foreach(character in level.characters) {
      if([[utility::getsharedfunc(#"nuke", #"hash_d4b1369f0cfd7339")]](character, nuke_cankilleverything())) {
        if(isPlayer(character)) {
          if(player::isreallyalive(character)) {
            character thread nuke_startnukedeathfx();
          }
        }
      }
    }

    return;
  }

  foreach(character in level.characters) {
    if(isPlayer(character) && player::isreallyalive(character)) {
      character thread nuke_startnukedeathfx_chooselocationversion();
    }
  }
}

function nuke_startexplosionaudio(explosionpos, streakinfo) {
  if(!isDefined(bundle)) {
    bundle = level.streakglobals.streakbundles[streakinfo.streakname ?? "nuke"];
  }

  if(isDefined(bundle.var_78651b78e6419e7e)) {
    foreach(player in level.players) {
      player setsoundsubmix(bundle.var_78651b78e6419e7e, 6);
    }
  }
}

function nuke_slowmo(owner, streakinfo) {
  if(level.nukeinfo.nuketype == "nuke_select_location") {
    return;
  }

  level endon(#"nuke_cancelled");

  if(streakinfo.var_4a5ea75d2e8352e0) {
    return;
  }

  setnuketimescalefactor();
  level waittill(#"nuke_death");
  setslowmotion(1, 0.25, 0.1);

  endgameoff = getdvarint(@ "hash_aff3efc76e4dfeb2", 1);

  if(!endgameoff) {
    wait 3;
    setslowmotion(0.25, 1, 0);
  }
}

function setnuketimescalefactor() {
  if(!level.nukeinfo.timescalefactor) {
    soundsettimescalefactorfromtable("nuke");
    level.nukeinfo.timescalefactor = 1;
  }
}

function nuke_dof(owner, streakinfo) {
  level endon(#"nuke_cancelled");

  foreach(player in level.players) {
    player thread nuke_adjustexplosiondof();
  }
}

function nuke_adjustexplosiondof() {
  self endon(#"disconnect");
  self setphysicaldepthoffield(2, 1500);
}

function nuke_vision(owner, streakinfo) {
  level endon(#"nuke_cancelled");
  level.nukeinfo.visioninprogress = 1;

  if(streakinfo.skipvision) {
    return;
  }

  visionsetnaked("nuke_global_flash", 0.05);
  setDvar(@ "hash_d18838f3e4b65d16", 0);

  if(utility::issharedfuncdefined(#"nuke", #"hash_f4ef4debbc3f9f35")) {
    [[utility::getsharedfunc(#"nuke", #"hash_f4ef4debbc3f9f35")]](0.5);
  }

  level notify(#"hash_e682344e5c5e14f0");
  level thread nuke_fadeflashvision(1, 2);
  level waittill(#"nuke_death");
  level thread nuke_updatevisiononhostmigration();
  level nuke_setaftermathvision(5);
  wait 1;

  if(!level.var_4389235061115e3a) {
    foreach(player in level.players) {
      if(!isDefined(player)) {
        continue;
      }

      player setclientomnvar("ui_world_fade", 1);
      level thread game_utility::fadetoblackforplayer(player, 0, 0.25);
    }
  }

  level.nukeinfo.visioninprogress = 0;
}

function nuke_fadeflashvision(var_d174c51744023a2f, var_f1056821009d3dce) {
  if(utility::issharedfuncdefined(#"nuke", #"hash_f4ef4debbc3f9f35")) {
    [[utility::getsharedfunc(#"nuke", #"hash_f4ef4debbc3f9f35")]](var_d174c51744023a2f);
  }

  visionsetnaked("", var_f1056821009d3dce);
}

function nuke_death(owner, streakinfo) {
  level endon(#"nuke_cancelled");
  level endon(#"game_ended");
  level notify(#"nuke_death");
  winner = level.nukeinfo.player;

  if(level.teambased) {
    winner = level.nukeinfo.inflictor.team;
  }

  if(utility::issharedfuncdefined(#"nuke", #"hash_606343dbc5c2ee8a")) {
    [[utility::getsharedfunc(#"nuke", #"hash_606343dbc5c2ee8a")]]();
  }

  var_a75c483bd9b64c5d = nuke_cankilleverything();

  if(isDefined(level.nukeinfo.player)) {
    if(level.nukeinfo.nuketype != "nuke_select_location") {
      foreach(character in level.characters) {
        if([[utility::getsharedfunc(#"nuke", #"hash_d4b1369f0cfd7339")]](character, var_a75c483bd9b64c5d)) {
          if(isPlayer(character)) {
            character.nuked = 1;

            if(player::isreallyalive(character)) {
              if(!character.safefromnuke) {
                if(utility::issharedfuncdefined(#"nuke", #"hash_cabc3695414a4caf")) {
                  [[utility::getsharedfunc(#"nuke", #"hash_cabc3695414a4caf")]](character);
                }
              }
            }
          }
        }
      }

      if(var_a75c483bd9b64c5d) {
        if(utility::issharedfuncdefined(#"nuke", #"destroyactiveobjects")) {
          [[utility::getsharedfunc(#"nuke", #"destroyactiveobjects")]]();
        }
      } else if(!level.blocknukekills) {
        enemyteams = team_utility::getenemyteams(level.nukeinfo.inflictor.team);

        foreach(entry in enemyteams) {
          if(utility::issharedfuncdefined(#"nuke", #"destroyactiveobjects")) {
            [[utility::getsharedfunc(#"nuke", #"destroyactiveobjects")]](entry);
          }
        }
      }

      if(utility::issharedfuncdefined(#"player", #"printgameaction")) {
        [[utility::getsharedfunc(#"player", #"printgameaction")]]("<dev string:x71>", level.nukeinfo.player);
      }
    } else {
      foreach(character in level.characters) {
        isplayerinradzone = 0;

        if(utility::issharedfuncdefined(#"nuke", #"hash_baaa0175ab0975dc")) {
          isplayerinradzone = [[utility::getsharedfunc(#"nuke", #"hash_baaa0175ab0975dc")]](character, level.nukeinfo.goalpoint, 25000000);
        }

        if(isplayerinradzone) {
          character.nuked = 1;

          if(player::isreallyalive(character)) {
            if(utility::issharedfuncdefined(#"nuke", #"killplayer")) {
              [[utility::getsharedfunc(#"nuke", #"killplayer")]](character);
            }
          }
        }
      }
    }

    if(!level.mercywintriggered) {
      if(isDefined(level.nukeinfo.player) && isDefined(streakinfo)) {
        level.nukeinfo.player killstreak_utility::recordkillstreakendstats(streakinfo);
      }
    }
  }

  if(var_a75c483bd9b64c5d) {
    var_491df81ff35fe9bb = getdvarint(@ "hash_aff3efc76e4dfeb2", 1);

    if(!var_491df81ff35fe9bb) {
      level.nukeinfo.incoming = undefined;
      level.nukeinfo.player = undefined;
      return;
    }

    while(level.nukeinfo.visioninprogress) {
      waitframe();
    }

    level.nukeinfo.gameover = 1;
    level thread nuke_delayendgame(0, winner, 1, undefined, streakinfo);
  }
}

function function_28d6684a96cab3e0(owner, streakinfo) {
  level endon(#"nuke_cancelled");
  level endon(#"game_ended");
  level waittill(#"hash_55462fd1ecb1f35c");

  if(!streakinfo.var_9065341eff512952) {
    explodetime = level.nukeinfo.explosiontimer;
    flashvisionset = "nuke_global_flash";
    bundle = level.nukeinfo.bundle;

    if(isDefined(bundle) && isDefined(bundle.var_b4268101081288b1)) {
      flashvisionset = bundle.var_b4268101081288b1;
    }

    visionsetfadetoblack(flashvisionset, explodetime * 1.75);
  }

  if(!isDefined(bundle)) {
    bundle = level.streakglobals.streakbundles[streakinfo.streakname ?? "nuke"];
  }

  if(isDefined(bundle.var_78651b78e6419e7e)) {
    foreach(player in level.players) {
      player setsoundsubmix(bundle.var_78651b78e6419e7e, 6);
    }
  }
}

function function_984972b0639d3d61(owner, streakinfo, var_d9ea6da83ae723a1) {
  level endon(#"nuke_cancelled");
  level endon(#"game_ended");
  level waittill(#"hash_b097322db210669", position);
  bundle = level.nukeinfo.bundle;

  if(isDefined(bundle.var_300e136be2f389b7)) {
    if(bundle.var_674f73a081d449bc == #"gesture") {
      level thread function_94c2edd1631896d(streakinfo);
    } else if(bundle.var_674f73a081d449bc == #"animation") {
      level thread function_48a0946d482b9b52(streakinfo, position, var_d9ea6da83ae723a1);
    }

    wait bundle.var_300e136be2f389b7;
  }

  shouldfreeze = 1;

  if(getdvarint(@ "hash_256c32636f3dcef2", 0) > 0) {
    shouldfreeze = 0;
  }

  if(shouldfreeze) {
    foreach(player in level.players) {
      player player::_freezecontrols(1);
    }
  }

  function_9d0bbd078749eaa9();
  wait bundle.var_ad011ecd8000b5a1 ?? 0.25;
  function_b0a970aaed5e354f(streakinfo);

  if(!level.var_4389235061115e3a) {
    foreach(player in level.players) {
      if(!isDefined(player)) {
        continue;
      }

      level thread game_utility::fadetoblackforplayer(player, 0, 3);
    }
  }

  level notify(#"hash_1c088db2222668c4");
}

function private function_8eddd743ee520031(owner, streakinfo, var_d9ea6da83ae723a1) {
  level endon(#"nuke_cancelled");
  level endon(#"game_ended");
  bundle = level.nukeinfo.bundle;

  if(streakinfo.var_30a453e5257cf0c8) {
    return;
  }

  var_39608ff9f170fda3 = [owner];

  if(var_d9ea6da83ae723a1) {
    var_39608ff9f170fda3 = undefined;
  }

  if(bundle.var_67b1129c17594f92) {
    var_661430f763665e2d = owner getgestureanimlength(bundle.var_38970da1c7eca0a5) ?? 5;
    function_71a571e2c726559b(bundle.var_67b1129c17594f92, var_39608ff9f170fda3, bundle.var_aa88a7c836c913d4, var_661430f763665e2d, undefined, var_d9ea6da83ae723a1);
    wait var_661430f763665e2d;
    function_9abc2816eb2c62b(bundle.var_67b1129c17594f92, var_39608ff9f170fda3);
  }
}

function private function_b0bc682ca7bc17ec(owner, streakinfo, var_d9ea6da83ae723a1) {
  level endon(#"nuke_cancelled");
  level endon(#"game_ended");
  bundle = level.nukeinfo.bundle;

  if(!bundle.var_a7e2fa48cae4a661) {
    return;
  }

  if(var_d9ea6da83ae723a1) {
    return;
  }

  var_c53eeb0669417ca7 = level.var_972b5465f4c9256e.origin ?? owner.origin;
  var_d55b70613afb2d69 = level.var_972b5465f4c9256e.angles ?? owner.angles;
  var_1d491b0d753ed72e = var_c53eeb0669417ca7 - anglesToForward(var_d55b70613afb2d69) * 200;
  var_e5c97a18524de84 = vectortoangles(var_1d491b0d753ed72e - var_c53eeb0669417ca7);
  var_f93f6e63c4071a1b = spawnStruct();
  var_f93f6e63c4071a1b.origin = var_1d491b0d753ed72e;
  var_f93f6e63c4071a1b.angles = var_e5c97a18524de84;
  owner inventory_utility::_takeweapon(owner getcurrentweapon());
  var_f93f6e63c4071a1b scene::function_b95eab90f9ebc981(owner);
  var_f93f6e63c4071a1b thread scene::play(owner, "fulton_extract", bundle.var_2e234c979f476521);
  outofbounds::enableoobimmunity(owner);
}

function private function_48a0946d482b9b52(streakinfo, position, var_d9ea6da83ae723a1) {
  bundle = level.nukeinfo.bundle;
  var_1546c6fefab1d139 = !bundle.var_a7e2fa48cae4a661;

  if(var_d9ea6da83ae723a1) {
    var_1546c6fefab1d139 = 1;
  }

  foreach(player in level.players) {
    if(!isDefined(player) || player == level.nukeinfo.player && !var_1546c6fefab1d139) {
      continue;
    }

    level thread function_e2f1c5fe22d7e290(player, position);
  }
}

function private function_e2f1c5fe22d7e290(victim, explodepos, var_5be7429006ed5782) {
  victim endon(#"disconnect");
  bundle = level.nukeinfo.bundle ?? killstreak_utility::function_f943c0602acdc2af("nuke_multi");
  level thread function_9ec8847240644ab1(victim, explodepos);

  if(isDefined(bundle.var_f3b9f1d22e9c4542)) {
    wait bundle.var_f3b9f1d22e9c4542;
  }

  victim notify(#"hash_74cfdff39bbe866d");

  if(!isDefined(var_5be7429006ed5782) && (!bundle.var_240a5d0687e666a7 || !isPlayer(victim) || !player::isreallyalive(victim))) {
    return;
  }

  outofbounds::enableoobimmunity(victim);
  var_b021735cd0bc82d9 = bundle.var_240a5d0687e666a7;
  var_71f0d8be54819537 = spawnStruct();
  var_71f0d8be54819537.origin = victim.origin;
  var_71f0d8be54819537.angles = victim.angles;
  var_71f0d8be54819537 scene::function_b95eab90f9ebc981(victim);
  var_30e92c60219ca356 = 100;
  var_d380ed92bd90c63f = anglesToForward(victim.angles);
  var_d7a28b8244936860 = anglestoright(victim.angles);
  var_946c651d903b761 = [];
  var_946c651d903b761["victim_impact_right"] = 0.707 * (var_d7a28b8244936860 - var_d380ed92bd90c63f) * var_30e92c60219ca356;
  var_946c651d903b761["victim_impact_left"] = 0.707 * (-1 * var_d380ed92bd90c63f - var_d7a28b8244936860) * var_30e92c60219ca356;
  var_3eae1435bb5c41ea = undefined;
  var_a9d323625408b0db = undefined;

  foreach(offsetindex, var_3afef406f74a9468 in var_946c651d903b761) {
    victimpos = victim gettagorigin("j_mainroot");
    viewpos = victimpos + var_3afef406f74a9468;
    collisioncontents = trace::create_default_contents(1);
    raytrace = trace::ray_trace(victimpos, viewpos, victim, collisioncontents);

    if(raytrace["hittype"] != "hittype_none") {
      continue;
    }

    var_a9d323625408b0db = offsetindex;
    var_3eae1435bb5c41ea = offsetindex + "_0" + randomint(3) + 1;
    break;
  }

  if(isDefined(level.var_25807bc61fd6685b)) {
    var_3eae1435bb5c41ea = level.var_25807bc61fd6685b;
  }

  if(var_5be7429006ed5782) {
    switch (var_5be7429006ed5782) {
      case -1:
        var_3eae1435bb5c41ea = undefined;
        break;
      default:
        if(var_5be7429006ed5782 >= 1) {
          var_a9d323625408b0db = "<dev string:x89>";
          var_5357422b28af44e3 = getdvarint(@ "hash_be0a984424433eac", 0);

          if(var_5357422b28af44e3 == 1) {
            var_a9d323625408b0db = "<dev string:x97>";
          } else if(var_5357422b28af44e3 == 2) {
            var_a9d323625408b0db = "<dev string:xab>";
          }

          var_3eae1435bb5c41ea = var_a9d323625408b0db + "<dev string:xbe>" + var_5be7429006ed5782;
        }

        break;
    }

    if(isDefined(var_3eae1435bb5c41ea)) {
      level.var_25807bc61fd6685b = var_3eae1435bb5c41ea;
    }
  }

  if(var_3eae1435bb5c41ea) {
    var_71f0d8be54819537 thread scene::play(victim, var_3eae1435bb5c41ea, var_b021735cd0bc82d9);
  } else if(victim getscriptablehaspart("burning")) {
    victim setscriptablepartstate("burning", "nuke_active");
  }

  victim thread function_b76d744a800db80(var_71f0d8be54819537, var_3eae1435bb5c41ea, 1);
}

function private function_9ec8847240644ab1(victim, explodepos) {
  victim endon(#"death_or_disconnect");
  victim endon(#"hash_74cfdff39bbe866d");
  bundle = level.nukeinfo.bundle ?? killstreak_utility::function_f943c0602acdc2af("nuke_multi");
  targetangles = vectortoangles(explodepos - victim.origin);
  var_2cb7fd4a8b799381 = bundle.var_f3b9f1d22e9c4542 / (2 ?? 0.5);
  wait var_2cb7fd4a8b799381;
  victim setplayerangles(targetangles);
}

function private function_94c2edd1631896d(streakinfo) {
  if(streakinfo.var_30a453e5257cf0c8) {
    return;
  }

  bundle = level.nukeinfo.bundle;
  wait bundle.var_4f374c5e8b23b008 ?? 0.5;
  function_71a571e2c726559b(bundle.var_b528cd3a29e0a075 ?? "t10_test_nuke_death_start");
  thread function_f5fd107ec5da40d2(streakinfo, 0.5);
  wait bundle.var_dde46135cdc6562b ?? 1.5;
  function_9abc2816eb2c62b();
  function_71a571e2c726559b(bundle.var_8059c43b20dbe4cc ?? "t10_test_nuke_death_end");
  setomnvarforallclients("nuke_detonated", 1);
}

function private function_f5fd107ec5da40d2(streakinfo, delay) {
  if(isDefined(delay)) {
    wait delay;
  }

  bundle = level.nukeinfo.bundle;
  var_14d3c11303c2f664 = bundle.var_14d3c11303c2f664;

  if(!isDefined(var_14d3c11303c2f664)) {
    return;
  }

  pbgpostfxbundlestart(#"all", var_14d3c11303c2f664);
}

function private function_b0a970aaed5e354f(streakinfo, delay) {
  if(isDefined(delay)) {
    wait delay;
  }

  bundle = level.nukeinfo.bundle;
  var_14d3c11303c2f664 = bundle.var_14d3c11303c2f664;

  if(!isDefined(var_14d3c11303c2f664)) {
    return;
  }

  pbgpostfxbundleend(#"all", var_14d3c11303c2f664);
}

function private function_88ccc42d0a7f120c(partstate) {
  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(!isalive(player)) {
      continue;
    }

    player setscriptablepartstate(#"hash_50a0c3109f597271", partstate);
  }
}

function private function_71a571e2c726559b(gestureweaponname, var_39608ff9f170fda3, var_b49fd32716635b41, var_b7c677cd8b24372d, var_d0625d561cfa1395, var_7d6f1f2ea07396ca) {
  gestureweaponobj = makeweapon(gestureweaponname);

  if(isDefined(gestureweaponobj) && !isnullweapon(gestureweaponobj)) {
    foreach(player in level.players) {
      if(!isDefined(player) || var_39608ff9f170fda3.size > 0 && arraycontains(var_39608ff9f170fda3, player)) {
        continue;
      }

      if(var_b49fd32716635b41) {
        var_7af0b6704a4242f2 = var_7d6f1f2ea07396ca ?? (player == level.nukeinfo.player ? 0 : 1);
        player thread function_e0cdb607fd8469b4(var_7af0b6704a4242f2, var_b7c677cd8b24372d, var_d0625d561cfa1395);
      }

      player giveandfireoffhand(gestureweaponobj);
    }
  }
}

function private function_9abc2816eb2c62b(weaponoverride, var_39608ff9f170fda3) {
  if(isDefined(weaponoverride)) {
    var_6ca7f82e4130a28b = makeweapon(weaponoverride);
  }

  foreach(player in level.players) {
    if(!isDefined(player) || var_39608ff9f170fda3.size > 0 && arraycontains(var_39608ff9f170fda3, player)) {
      continue;
    }

    currentweapon = var_6ca7f82e4130a28b ?? player getcurrentweapon();
    player.var_e056a1714810bc81 = currentweapon;
    player takeweapon(currentweapon);
  }
}

function private function_4e5beac0a580e766() {
  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(player ismeatshieldattacker()) {
      player stopmeatshield(14);
    }

    player function_3181733c19782bcc(0);
  }
}

function private function_38be74a52a4953b9() {
  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    var_e056a1714810bc81 = player.var_e056a1714810bc81;

    if(isDefined(var_e056a1714810bc81) && !isnullweapon(var_e056a1714810bc81)) {
      player giveweapon(var_e056a1714810bc81);
      player switchtoweaponimmediate(var_e056a1714810bc81);
    }
  }
}

function function_feec581b7f380db9(owner, streakinfo) {
  level endon(#"nuke_cancelled");
  level endon(#"game_ended");
  explodetime = level.nukeinfo.explosiontimer;
  var_7b302fea6c41269c = explodetime / 3;
  var_fd5a139b97ad3270 = ["far", "mid", "near"];

  for(motionindex = 0; motionindex < var_fd5a139b97ad3270.size; motionindex++) {
    var_dd080ebd18ba0667 = "player_mgb_shake_" + var_fd5a139b97ad3270[motionindex] + "_mp";

    foreach(player in level.players) {
      if(!isDefined(player)) {
        continue;
      }

      player notify(#"hash_ffe4628f6df846ee");

      if(!player player::isreallyalive()) {
        level thread function_b9e8378d81bcc11d(player, var_dd080ebd18ba0667, "spawned_player");
        continue;
      }

      if(player utility::isusingremote()) {
        level thread function_b9e8378d81bcc11d(player, var_dd080ebd18ba0667, "stopped_using_remote");
        continue;
      }

      player_utility::function_99d180c3f0ca93b8(player, var_dd080ebd18ba0667, 0, 1);
    }

    wait var_7b302fea6c41269c;
  }
}

function function_b9e8378d81bcc11d(player, var_dd080ebd18ba0667, triggernotify) {
  player endon(#"death_or_disconnect");
  player endon(#"hash_ffe4628f6df846ee");
  player endon(#"hash_158ab826f827bb4");
  level endon(#"game_ended");
  player waittill(triggernotify);
  player_utility::function_99d180c3f0ca93b8(player, var_dd080ebd18ba0667, 0, 1);
  player notify(#"hash_158ab826f827bb4");
}

function private function_b99c13d2129b3f37() {
  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    player clearcinematicmotionoverride();
  }
}

function function_e8442f18b85ce76f(owner, streakinfo) {
  level endon(#"nuke_cancelled");
  level endon(#"game_ended");

  if(streakinfo.var_9d7850c81d7e0d81) {
    return;
  }

  level waittill(#"hash_1c088db2222668c4");
  level notify(#"hash_4eaeccd93f6b2e1d");
  winner = level.nukeinfo.player;
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"winners_circle"][#"hash_4f3082ac2c8b6511"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]();
  }

  if(level.teambased) {
    winner = level.nukeinfo.inflictor.team;
  }

  var_491df81ff35fe9bb = getdvarint(@ "hash_aff3efc76e4dfeb2", 1);

  if(!var_491df81ff35fe9bb) {
    level.nukeinfo.incoming = undefined;
    level.nukeinfo.player = undefined;
    setomnvarforallclients("<dev string:xc1>", 0);
    function_38be74a52a4953b9();
    function_b99c13d2129b3f37();
    return;
  }

  level.nukeinfo.gameover = 1;
  level thread nuke_delayendgame(10, winner, 1, undefined, streakinfo);
}

function nuke_delayendgame(delaytime, winner, playbnk, var_b04e5d98684d277b, streakinfo) {
  level endon(#"game_ended");
  bundle = level.nukeinfo.bundle;
  delaytime = bundle.var_37058a84b4c45911 ?? delaytime;
  playbnk = bundle.var_5c65549e08d71062 ?? playbnk;
  var_736d3d6bcba15860 = bundle.var_a6905ad9893a2c29 ?? 0;

  if(var_736d3d6bcba15860) {
    level function_3be1a7d5f41be3f(level.nukeinfo.player);
  } else if(playbnk) {
    level thread function_426373314ff64956(var_b04e5d98684d277b, streakinfo);
  }

  if(utility::issharedfuncdefined(#"nuke", #"hash_b36915d5ce7f082f")) {
    [[utility::getsharedfunc(#"nuke", #"hash_b36915d5ce7f082f")]](delaytime, winner);
  }
}

function function_426373314ff64956(delaytime, streakinfo) {
  level endon(#"game_ended");

  if(isDefined(delaytime)) {
    hostmigration::function_e4966571d4968fe9(delaytime);
  }

  level notify(#"play_nuke_bnk");
  bundle = level.nukeinfo.bundle;
  var_fc127f5de08c590 = function_43b5ed5a14a56573(#"scriptbundle_killstreak", bundle.var_d80db24c90d421fb) ?? -1;
  setomnvarforallclients("ui_movie_parent_bundle", var_fc127f5de08c590);
  setomnvarforallclients("post_game_state", 12);
  level utility::flag_set("nuke_bink_done");

  if(!level.var_4389235061115e3a) {
    foreach(player in level.players) {
      if(!isDefined(player)) {
        continue;
      }

      level thread game_utility::fadetoblackforplayerkeepui(player, 0, 1);
    }
  }
}

function function_3be1a7d5f41be3f(owner, var_24ae539432d652a6) {
  bundle = level.nukeinfo.bundle ?? killstreak_utility::function_f943c0602acdc2af("nuke_multi");
  var_a291348383831c01 = level.mapcenter + (0, 0, 25000);
  var_dcbeee83d06f880f = owner.angles;
  var_3a62806b46789c6f = var_24ae539432d652a6 ?? "exfil_0" + randomint(3) + 1;
  owner unlink();
  var_8ec0c1c2c6b8ef5 = {
    #angles: var_dcbeee83d06f880f, #origin: var_a291348383831c01
  };
  scene::add_scene_func(bundle.var_9ba79d927fe36ddf, &function_35bc74aa24f5f20a, "callback_play");
  scene::add_scene_func(bundle.var_9ba79d927fe36ddf, &function_9f9db04a52a1700d, "callback_done");
  var_8ec0c1c2c6b8ef5 thread scene::play(owner, var_3a62806b46789c6f, bundle.var_9ba79d927fe36ddf);

  owner thread function_b76d744a800db80(var_8ec0c1c2c6b8ef5, var_3a62806b46789c6f);
}

function function_35bc74aa24f5f20a() {
  var_913374f05f154207 = scene::get_entity("Prop 2");

  if(isDefined(var_913374f05f154207)) {
    var_913374f05f154207 function_4ad5dfcbcd39af6e();
  }
}

function function_9f9db04a52a1700d() {
  var_913374f05f154207 = scene::get_entity("Prop 2");

  if(isDefined(var_913374f05f154207)) {
    var_913374f05f154207 function_bcd01c99c2f119e7();
  }
}

function private function_51faa607f3802680() {
  var_e2239d6edc71fd30 = spawnStruct();
  var_a6fc00533ca6f648 = getEnt("ks_gunship_lighting_origin", "targetname");

  if(!isDefined(var_a6fc00533ca6f648)) {
    return;
  }

  linked_ents = var_a6fc00533ca6f648 utility::get_linked_ents();

  if(isDefined(linked_ents) && linked_ents.size != 0) {
    foreach(ent in linked_ents) {
      ent linkTo(var_a6fc00533ca6f648);

      if(ent.classname == "refelction_probe") {
        var_e2239d6edc71fd30.var_1410987b2cd8a78 = ent;
      }
    }
  }

  var_e2239d6edc71fd30.og_origin = var_a6fc00533ca6f648.origin;
  var_e2239d6edc71fd30.og_angles = var_a6fc00533ca6f648.angles;
  var_e2239d6edc71fd30.var_a6fc00533ca6f648 = var_a6fc00533ca6f648;
  return var_e2239d6edc71fd30;
}

function private function_4ad5dfcbcd39af6e() {
  if(!isDefined(level.var_f815cdd10e7efc34)) {
    level.var_f815cdd10e7efc34 = function_51faa607f3802680();
  }

  if(!isDefined(level.var_f815cdd10e7efc34)) {
    return;
  }

  level.var_f815cdd10e7efc34.var_a6fc00533ca6f648.origin = self.origin;
  level.var_f815cdd10e7efc34.var_a6fc00533ca6f648.angles = self.angles;
  level.var_f815cdd10e7efc34.var_a6fc00533ca6f648 linkTo(self, "tag_origin");
}

function private function_bcd01c99c2f119e7() {
  if(!isDefined(level.var_f815cdd10e7efc34)) {
    return;
  }

  level.var_f815cdd10e7efc34.var_a6fc00533ca6f648 unlink();
  level.var_f815cdd10e7efc34.var_a6fc00533ca6f648.origin = level.var_f815cdd10e7efc34.og_origin;
  level.var_f815cdd10e7efc34.var_a6fc00533ca6f648.angles = level.var_f815cdd10e7efc34.og_angles;
}

function nuke_earthquake(owner, streakinfo) {
  level endon(#"nuke_cancelled");
  earthquakeorigin = level.nukeinfo.goalpoint;
  earthquake(0.4, 1.5, earthquakeorigin, 100000);
  level thread nuke_playshockwaveearthquake(streakinfo);
  level waittill(#"nuke_death");

  if(level.nukeinfo.nuketype == "nuke_select_location") {
    earthquake(0.3, 1, earthquakeorigin, 100000);
  } else {
    earthquake(0.7, 3, earthquakeorigin, 100000);
  }

  foreach(player in level.players) {
    player playRumbleOnEntity("damage_heavy");
  }
}

function nuke_playshockwaveearthquake(streakinfo) {
  level endon(#"nuke_cancelled");
  level endon(#"nuke_death");
  earthquakeintensity = 0.01;
  earthquakeorigin = level.nukeinfo.goalpoint;

  while(true) {
    earthquake(earthquakeintensity, 0.05, earthquakeorigin, 100000);
    wait 0.05;
    earthquakeintensity += 0.0015;

    if(earthquakeintensity >= 0.3) {
      earthquakeintensity = 0.3;
    }
  }
}

function onplayerspawned() {
  if(isDefined(level.nukeinfo.detonated)) {
    thread nuke_setvisionforplayer(0, 0);
  }
}

function nuke_setvisionforplayer(delaytime, transitiontime) {
  if(delaytime > 0) {
    wait delaytime;
  }

  var_491df81ff35fe9bb = getdvarint(@ "hash_aff3efc76e4dfeb2", 1);

  if(!var_491df81ff35fe9bb) {
    return;
  }

  self visionsetnakedforplayer("nuke_global_aftermath", transitiontime);
}

function nuke_updateuitimers(traveltime) {
  level endon(#"game_ended");
  level endon(#"disconnect");
  level endon(#"nuke_cancelled");
  level endon(#"nuke_death");
  var_d83f0fd6ab64c192 = int(traveltime * 1000 + gettime());
  setomnvar("ui_nuke_end_milliseconds", var_d83f0fd6ab64c192);
  level waittill(#"host_migration_begin");
  timepassed = 0;

  if(utility::issharedfuncdefined(#"nuke", #"hash_606343dbc5c2ee8a")) {
    timepassed = [[utility::getsharedfunc(#"nuke", #"hash_f4ef4debbc3f9f35")]]();
  }

  if(timepassed > 0) {
    setomnvar("ui_nuke_end_milliseconds", var_d83f0fd6ab64c192 + timepassed);
  }
}

function nuke_updatevisiononhostmigration() {
  level endon(#"game_ended");

  while(true) {
    level waittill(#"host_migration_end");
    level nuke_setaftermathvision(0);
  }
}

function nuke_setaftermathvision(transitiontime) {
  var_491df81ff35fe9bb = getdvarint(@ "hash_aff3efc76e4dfeb2", 1);

  if(!var_491df81ff35fe9bb) {
    return;
  }

  shouldnukeendgame = 1;

  if(utility::issharedfuncdefined(#"nuke", #"hash_b034828285c9e2f6")) {
    shouldnukeendgame = [[utility::getsharedfunc(#"nuke", #"hash_b034828285c9e2f6")]]();
  }

  if(!shouldnukeendgame) {
    return;
  }

  function_9d0bbd078749eaa9();
}

function function_9d0bbd078749eaa9() {
  setomnvarforallclients("post_game_state", 11);

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(!level.var_4389235061115e3a) {
      level thread game_utility::fadetoblackforplayer(player, 1);
    }

    player setclienttriggeraudiozonepartialwithfade("nuke_killstreak", 2, "ambient", "ambient_events");
  }
}

function nuke_startnukedeathfx() {
  self endon(#"disconnect");

  if(!self.safefromnuke) {
    if(utility::issharedfuncdefined(#"weapons", #"hash_ab76b187280ae421")) {
      self[[utility::getsharedfunc(#"weapons", #"hash_ab76b187280ae421")]](1, "nuke_active");
    }
  }

  thread nuke_playrollingdeathfx(3.25);
  level waittill(#"nuke_death");

  if(self.burnfxenabled > 0) {
    if(utility::issharedfuncdefined(#"weapons", #"disableburnfx")) {
      self[[utility::getsharedfunc(#"weapons", #"disableburnfx")]](1, "nuke_active");
    }
  }

  var_ee88ba48f846f93 = 0;

  var_ee88ba48f846f93 = getdvarint(@ "hash_7943c6ec7e44f87c", 0);

  if(var_ee88ba48f846f93) {}
}

function nuke_startnukedeathfx_chooselocationversion() {
  self endon(#"disconnect");

  if(utility::issharedfuncdefined(#"weapons", #"hash_ab76b187280ae421")) {
    self[[utility::getsharedfunc(#"weapons", #"hash_ab76b187280ae421")]](1, "nuke_active");
  }

  thread nuke_playrollingdeathfx(3.25);
  level waittill(#"nuke_death");

  if(utility::issharedfuncdefined(#"weapons", #"disableburnfx")) {
    self[[utility::getsharedfunc(#"weapons", #"disableburnfx")]](1, "nuke_active");
  }
}

function nuke_playrollingdeathfx(delaytime) {
  self endon(#"disconnect");

  if(utility::issharedfuncdefined(#"nuke", #"hash_f4ef4debbc3f9f35")) {
    [[utility::getsharedfunc(#"nuke", #"hash_f4ef4debbc3f9f35")]](delaytime);
  }

  if(!utility::isusingremote()) {
    self visionsetnakedforplayer("nuke_deathblur", 4);
  }

  fxlocation = self.origin;
  explosionloc = level.nukeinfo.goalpoint;
  bodyloc = fxlocation;
  bodyfx = "nuke_rolling_death";
  playFX(utility::getfx(bodyfx), fxlocation, explosionloc - bodyloc, undefined, self);
}

function nuke_atomizebody() {
  self endon(#"disconnect");
  loc[0][0]["org"] = self gettagorigin("j_spineupper");
  loc[0][0]["angles"] = self gettagangles("j_spineupper");
  loc[0][1]["org"] = self gettagorigin("j_spinelower");
  loc[0][1]["angles"] = self gettagangles("j_spinelower");
  loc[0][2]["org"] = self gettagorigin("j_head");
  loc[0][2]["angles"] = self gettagangles("j_head");
  loc[1][0]["org"] = self gettagorigin("j_knee_ri");
  loc[1][0]["angles"] = self gettagangles("j_knee_ri");
  loc[1][1]["org"] = self gettagorigin("j_knee_le");
  loc[1][1]["angles"] = self gettagangles("j_knee_le");
  loc[1][2]["org"] = self gettagorigin("j_elbow_ri");
  loc[1][2]["angles"] = self gettagangles("j_elbow_ri");
  loc[1][3]["org"] = self gettagorigin("j_elbow_le");
  loc[1][3]["angles"] = self gettagangles("j_elbow_le");
  loc[2][0]["org"] = self gettagorigin("j_ankle_le");
  loc[2][0]["angles"] = self gettagangles("j_ankle_le");
  loc[2][1]["org"] = self gettagorigin("j_ankle_ri");
  loc[2][1]["angles"] = self gettagangles("j_ankle_ri");
  loc[2][2]["org"] = self gettagorigin("j_wrist_le");
  loc[2][2]["angles"] = self gettagangles("j_wrist_le");
  loc[2][3]["org"] = self gettagorigin("j_wrist_ri");
  loc[2][3]["angles"] = self gettagangles("j_wrist_ri");
  self.body hide();
  fxlocation = self.body.origin;
  inflictorloc = level.nukeinfo.inflictor.origin * (1, 1, 0);
  bodyloc = fxlocation * (1, 1, 0);
  bodyfx = "nuke_atomize_body";
  playFX(utility::getfx(bodyfx), fxlocation, inflictorloc - bodyloc);
}

function nuke_cankilleverything() {
  bundle = level.nukeinfo.bundle;

  if(!bundle.var_f7e235ab6f42069e) {
    return false;
  }

  if(game_utility::getgametype() == "benchmark") {
    return false;
  }

  return true;
}

function nuke_createradiationzone(owner, streakinfo) {
  if(false) {
    wait 10;
    playFX(utility::getfx("vfx_nuke_zone_5000_static_s"), (0, 0, 0));
    nuke_registerradzone((0, 0, 0));
  } else {
    streakinfo.sealevelorigin = (level.nukeinfo.goalpoint[0], level.nukeinfo.goalpoint[1], parachute::getc130sealevel());
    playFX(utility::getfx("vfx_nuke_zone_5000_static_s"), streakinfo.sealevelorigin);
    nuke_registerradzone(streakinfo.sealevelorigin);
  }

  if(!isDefined(level.nukedangerzones)) {
    level.nukedangerzones = [];
  }

  level.nukedangerzones[level.nukedangerzones.size] = utility::callsharedfunc(#"spawn", #"addspawninfluencer", #"killstreak_nuke", level.nukeinfo.goalpoint);
  thread nuke_finalizelocationnuke(owner);
}

function nuke_registerradzone(origin) {
  if(!isDefined(level.radzones)) {
    level.radzones = [];
    level thread nuke_radzones_think();
  }

  level.radzones[level.radzones.size] = origin;
}

function nuke_removeradzone(zoneent) {
  level.radzones = arrayremove(level.radzones, zoneent);
}

function nuke_radzones_think() {
  level endon(#"game_ended");
  damagetick = 10;

  while(true) {
    foreach(player in level.players) {
      player.inradzone = 0;

      foreach(zoneorigin in level.radzones) {
        isplayerinradzone = 0;

        if(utility::issharedfuncdefined(#"nuke", #"hash_baaa0175ab0975dc")) {
          isplayerinradzone = [[utility::getsharedfunc(#"nuke", #"hash_baaa0175ab0975dc")]](player, zoneorigin, 25000000);
        }

        if(isplayerinradzone) {
          if(player.gasmaskequipped) {
            player gasmask::processdamage(damagetick);
          } else {
            if(utility::issharedfuncdefined(#"game", #"hash_ba0793a371e873b6")) {
              player thread[[utility::getsharedfunc(#"game", #"hash_ba0793a371e873b6")]]("MP/NUKE_RADIATION_HURT", 2);
            }

            player dodamage(damagetick, player.origin, player, undefined, "MOD_TRIGGER_HURT");
          }

          player.inradzone = 1;
          break;
        }
      }

      if(player.inradzone) {
        continue;
      }

      foreach(zoneorigin in level.radzones) {
        isplayerinradzone = 0;

        if(utility::issharedfuncdefined(#"nuke", #"hash_baaa0175ab0975dc")) {
          isplayerinradzone = [[utility::getsharedfunc(#"nuke", #"hash_baaa0175ab0975dc")]](player, zoneorigin, 36000000);
        }

        if(isplayerinradzone) {
          if(utility::issharedfuncdefined(#"game", #"hash_ba0793a371e873b6")) {
            player thread[[utility::getsharedfunc(#"game", #"hash_ba0793a371e873b6")]]("MP/NUKE_RADIATION_WARNING", 2);
          }

          break;
        }
      }
    }

    wait 1;
  }
}

function nuke_warnenemiesnukeincoming(var_2d27861c4d19faa2) {
  level endon(#"nuke_death");

  while(true) {
    foreach(player in level.players) {
      if(player.team == var_2d27861c4d19faa2) {
        if(utility::issharedfuncdefined(#"game", #"hash_ba0793a371e873b6")) {
          player thread[[utility::getsharedfunc(#"game", #"hash_ba0793a371e873b6")]]("MP/NUKE_SELECT_LAUNCH_DETECTED", 2);
        }
      }
    }

    wait 1;
  }
}

function nuke_finalizelocationnuke(owner) {
  wait 20;

  if(owner.hasnukeselectks) {
    owner.hasnukeselectks = 0;
  }

  if(isDefined(owner.killcountthislife)) {
    owner.killcountthislife = 0;
  }

  visionsetnaked("", 1);
}

function nuke_abortkillcamonspawn() {
  level endon(#"game_ended");

  while(true) {
    level waittill(#"player_spawned", player);

    if(isDefined(player)) {
      player notify(#"abort_killcam");
      player.cancelkillcam = 1;
    }
  }
}

function function_e987813b53243a97(nuketype, goalposoverride, bundle) {
  goalpoint = self.origin + anglesToForward(self.angles) * 15000;

  if(isDefined(level.nuke_expl_struct)) {
    goalpoint = level.nuke_expl_struct.origin;
  }

  if(nuketype == "nuke_multi") {
    goalpoint = killstreak_utility::function_1445fdb5facb4aea();

    if(bundle.var_37c4ccffac0530ba) {
      goalpoint = level.var_972b5465f4c9256e.origin ?? self.origin;
      goalpoint += anglesToForward(level.var_972b5465f4c9256e.angles ?? self.angles) * bundle.var_37c4ccffac0530ba;
    }
  }

  if(isDefined(goalposoverride)) {
    goalpoint = goalposoverride;
  }

  return goalpoint;
}

function function_e245eabc34354517(nuketype, goalpoint, launchposoverride, bundle) {
  launchpoint = goalpoint + (0, 0, 30000) + anglesToForward(self.angles) * 30000;

  if(nuketype == "nuke_multi") {
    launchpoint = goalpoint + (0, 0, 15000) + anglesToForward(self.angles) * 15000;

    if(bundle.var_23cc712698359974) {
      launchpoint = killstreak_utility::function_1445fdb5facb4aea();
      launchpoint += level.var_7f0aa6db090b81f ?? (0, 0, 0);
    } else if(bundle.var_91a5b00a5f0924a) {
      launchpoint = level.var_972b5465f4c9256e.origin ?? self.origin;
      launchpoint -= anglesToForward(level.var_972b5465f4c9256e.angles ?? self.angles) * bundle.var_91a5b00a5f0924a;

      if(bundle.var_e7dafa3e35465e4e) {
        launchpoint += (0, 0, bundle.var_e7dafa3e35465e4e);
      }
    }
  } else if(isDefined(level.nuke_expl_struct)) {
    var_8d68033c2e85fc8f = vectorNormalize((goalpoint[0], goalpoint[1], 0) - (self.origin[0], self.origin[1], 0));
    launchpoint = goalpoint + var_8d68033c2e85fc8f * 15000;
    launchpoint = launchpoint + (0, 0, 30000) + var_8d68033c2e85fc8f * 5000;
  } else if(nuketype != "nuke_select_location") {
    self iprintlnbold("<dev string:xd1>");
  }

  if(isDefined(launchposoverride)) {
    launchpoint = launchposoverride;
  }

  return launchpoint;
}

function function_911b4916fa84c2e5(nuketype, var_5cc3bfbb33b6b34e, nukegoalpoint) {
  bundle = level.nukeinfo.bundle;

  if(bundle.var_23cc712698359974) {
    var_5cc3bfbb33b6b34e = nukegoalpoint + (0, 0, 30000) + anglesToForward(self.angles) * 30000;
  }

  return var_5cc3bfbb33b6b34e;
}

function function_96b3c1c1db4aba59(nuketype, starttime, starttimeoverride) {
  starttimer = starttime;

  if(level.mercywintriggered) {
    starttimer = 0.7;
  }

  if(isDefined(starttimeoverride)) {
    starttimer = starttimeoverride;
  }

  return starttimer;
}

function function_b95b8d0e48825b80(nuketype, explodetime, var_5fefba97e6418b1c) {
  return var_5fefba97e6418b1c ?? explodetime;
}

function nuke_getweapon(streakinfo, nuketype, weaponoverride, bundle) {
  baseweapon = "nuke_mp";

  if(!isDefined(bundle)) {
    bundle = killstreak_utility::function_f943c0602acdc2af(streakinfo.streakname ?? "nuke");
  }

  if(isDefined(bundle.var_72930cc4438eb700)) {
    baseweapon = bundle.var_72930cc4438eb700;
  } else if(nuketype == "nuke_multi") {
    baseweapon = "nuke_multi_mp";
  }

  if(isDefined(weaponoverride)) {
    baseweapon = weaponoverride;
  }

  return baseweapon;
}

function private function_fb83dddb894fcc19(params) {
  if(params.var_3c7ef276ad41c284) {
    return;
  }

  if(level.nukeinfo.incoming && params.endreasontext != game["end_reason"]["nuke_end"]) {
    params.var_3c7ef276ad41c284 = 1;
  }
}

function private function_e0cdb607fd8469b4(var_7af0b6704a4242f2, deployanimtime, var_d0625d561cfa1395) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(var_7af0b6704a4242f2 == 0) {
    wait 0.525;
  }

  self setclientomnvar(var_d0625d561cfa1395 ?? "ui_remote_nuke_sequence", var_7af0b6704a4242f2);
  thread function_3b663f7bfb376a90(deployanimtime, var_d0625d561cfa1395);
}

function private function_3b663f7bfb376a90(animlength, var_d0625d561cfa1395) {
  self notify(#"hash_eec3c62d1b2f1b58");
  self endon(#"hash_eec3c62d1b2f1b58");
  self endon(#"disconnect");
  level endon(#"game_ended");
  utility::waittill_any_timeout(animlength, "death");
  self setclientomnvar(var_d0625d561cfa1395 ?? "ui_remote_nuke_sequence", -1);
}

function private function_3a5ef0666d1ee788() {
  level thread function_ea7a89a8225a9d31();
  level thread function_5866c69f08c0a155();
  level thread function_b028c19d4ca740e3();
}

function private function_ea7a89a8225a9d31() {
  level endon(#"game_ended");
  level waittill(#"player_spawned", var_515042b70c3c3bee);

  while(true) {
    var_6ed699685926e841 = getdvarint(@ "hash_44ef9f4ed4e26790", -2);

    if(var_6ed699685926e841 > -2) {
      function_e2f1c5fe22d7e290(var_515042b70c3c3bee, var_515042b70c3c3bee.origin + anglesToForward(var_515042b70c3c3bee.angles) * 10, var_6ed699685926e841);
      setDvar(@ "hash_44ef9f4ed4e26790", -2);
    }

    waitframe();
  }
}

function private function_5866c69f08c0a155() {
  level endon(#"game_ended");
  level waittill(#"player_spawned", var_69cadb1ef50f85c9);

  while(true) {
    var_82303a2d875af9b0 = getdvarint(@ "hash_35459e73bd0470ca", 0);

    if(var_82303a2d875af9b0 > 0) {
      function_3be1a7d5f41be3f(var_69cadb1ef50f85c9, "<dev string:x14f>" + var_82303a2d875af9b0);
      setDvar(@ "hash_35459e73bd0470ca", 0);
    }

    waitframe();
  }
}

function private function_b028c19d4ca740e3() {
  level endon(#"game_ended");
  level waittill(#"player_spawned", var_69cadb1ef50f85c9);

  while(true) {
    debuglaunch = getdvarint(@ "hash_d5347d0acf0f74b8", -1);

    if(debuglaunch > -1) {
      streakinfo = killstreak_utility::createstreakinfo("<dev string:x157>", var_69cadb1ef50f85c9);
      var_69cadb1ef50f85c9 thread function_c336091a7b0b9f03(streakinfo, debuglaunch);
      setDvar(@ "hash_d5347d0acf0f74b8", -1);
    }

    waitframe();
  }
}

function private function_c336091a7b0b9f03(streakinfo, var_d9ea6da83ae723a1) {
  self endon(#"disconnect");
  bundle = killstreak_utility::function_f943c0602acdc2af(streakinfo.streakname ?? "<dev string:x162>");
  var_c798ac99eca111f5 = makeweapon(bundle.deployweaponname);

  if(!var_d9ea6da83ae723a1) {
    if(killstreak_utility::function_8bec29aceea719c3(var_c798ac99eca111f5)) {
      deployresult = killstreakdeploy::streakdeploy_doweapontabletdeploy(streakinfo, undefined, undefined, undefined, undefined, var_c798ac99eca111f5, 0);
    } else {
      if(utility::issharedfuncdefined(#"nuke", #"hash_537b97bb9d2acfc2", 0)) {
        utility::callsharedfunc(#"nuke", #"hash_537b97bb9d2acfc2");
      } else if(bundle.var_aa88a7c836c913d4) {
        var_661430f763665e2d = self getgestureanimlength(bundle.var_3e96ee2e3dc74467) ?? 5;
        thread function_e0cdb607fd8469b4(0, var_661430f763665e2d);
      } else {
        thread function_853cd7724edb2119();
      }

      deployresult = killstreakdeploy::streakdeploy_dogesturedeploy(streakinfo, var_c798ac99eca111f5, "<dev string:x167>", 0);
    }

    if(!deployresult) {
      return;
    }
  }

  nukeinfo = spawnStruct();
  nukeinfo.team = self.pers["<dev string:x17c>"];
  nukeinfo.visioninprogress = 0;
  nukeinfo.timescalefactor = 0;
  nukeinfo.nuketype = streakinfo.streakname;
  nukeinfo.streakinfo = streakinfo;
  nukeinfo.incoming = 1;

  if(isPlayer(self)) {
    nukeinfo.player = self;
  }

  var_69b3c8926729f1be = bundle.nukestarttimer ?? 6;
  var_9fde233a0de1b36b = bundle.var_c8e3eb7874635b39 ?? 10;
  var_81368f2be0e4e68a = bundle.var_e3034fae8b863b70 ?? 0;
  var_15d4fcebdac0935 = bundle.var_8f77f69b329c343e ?? 1;

  if(!var_15d4fcebdac0935) {
    var_5fefba97e6418b1c = bundle.var_12130cca92d2fea7 ?? 10;
  }

  nukegoalpoint = function_e987813b53243a97(nukeinfo.nuketype, undefined, bundle);
  var_5cc3bfbb33b6b34e = function_e245eabc34354517(nukeinfo.nuketype, nukegoalpoint, undefined, bundle);

  if(getdvarint(@ "hash_5bcb2a6d6b46a6a", 0)) {
    level thread debug_utility::drawsphere(nukegoalpoint, 50, 30, (1, 1, 0));
    level thread debug_utility::drawsphere(var_5cc3bfbb33b6b34e, 50, 30, (1, 1, 0));
    level thread debug_utility::drawline(var_5cc3bfbb33b6b34e, nukegoalpoint, 30, (1, 1, 0));
  }

  nukestarttimer = function_96b3c1c1db4aba59(nukeinfo.nuketype, var_69b3c8926729f1be, undefined);
  var_80190f60538acc9f = function_b95b8d0e48825b80(nukeinfo.nuketype, var_9fde233a0de1b36b, var_5fefba97e6418b1c);
  nukeweapon = nuke_getweapon(streakinfo, nukeinfo.nuketype, undefined, bundle);
  var_93276ef91758dc84 = function_911b4916fa84c2e5(nukeinfo.nuketype, var_5cc3bfbb33b6b34e, nukegoalpoint);

  if(!isDefined(nukeinfo.clockobject)) {
    nukeinfo.clockobject = spawn("<dev string:x181>", var_93276ef91758dc84 + (0, 0, 100));
    nukeinfo.clockobject dontinterpolate();
    nukeinfo.clockobject hide();
  } else {
    nukeinfo.clockobject.origin = var_93276ef91758dc84 + (0, 0, 100);
  }

  nukeinfo.launchpoint = var_5cc3bfbb33b6b34e;
  nukeinfo.goalpoint = nukegoalpoint;
  nukeinfo.starttimer = nukestarttimer;
  nukeinfo.var_ee7d35f769f5e251 = bundle.var_6475b09c71022fc6 ?? 1;
  nukeinfo.explosiontimer = var_80190f60538acc9f;
  nukeinfo.var_88f920889184c39c = nukestarttimer + var_80190f60538acc9f;
  nukeinfo.var_53b9cf5fb0ec77a3 = var_81368f2be0e4e68a;
  nukeinfo.weapon = nukeweapon;
  nukeinfo.bundle = bundle;
  nukeinfo.player = self;
  level.nukeinfo = nukeinfo;
  level thread nuke_startlaunchsequence(self, streakinfo, undefined, 0, var_d9ea6da83ae723a1);
  level thread utility::delaythread(nukeinfo.starttimer, &function_b0bc682ca7bc17ec, self, streakinfo, var_d9ea6da83ae723a1);
  level thread utility::delaythread(nukeinfo.starttimer, &function_28d6684a96cab3e0, self, streakinfo);
  level thread utility::delaythread(nukeinfo.starttimer, &function_feec581b7f380db9, self, streakinfo);
  level thread utility::delaythread(nukeinfo.starttimer, &function_984972b0639d3d61, self, streakinfo, var_d9ea6da83ae723a1);

  if(!var_d9ea6da83ae723a1) {
    level waittill(#"hash_1c088db2222668c4");
    level function_3be1a7d5f41be3f(self);
  }
}

function private function_b76d744a800db80(var_7c36cb338a197cdf, var_9f49cc16c82c5ea3, var_14b2713197b44dfd) {
  level endon(#"game_ended");
  var_1ed7d0449a60cfe8 = var_7c36cb338a197cdf scene::function_b3c7b792a7a154fa(var_9f49cc16c82c5ea3);

  if(!var_1ed7d0449a60cfe8) {
    var_1ed7d0449a60cfe8 = 5;
  }

  wait var_1ed7d0449a60cfe8;
  self setclientomnvar("<dev string:xc1>", 0);
  player_utility::_freezecontrols(0);
  function_b99c13d2129b3f37();
  level.nukeinfo.incoming = undefined;

  if(var_9f49cc16c82c5ea3 && var_14b2713197b44dfd) {
    var_7c36cb338a197cdf scene::cleanup(1);
  }
}

# /