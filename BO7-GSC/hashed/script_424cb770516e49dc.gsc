/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_424cb770516e49dc.gsc
**********************************************/

#using script_2ca476d6cde2b048;
#using script_35ea2ad71d73089b;
#using script_3c8ea7f78632414c;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_56e2519a4d33f9a2;
#using script_6995a3eb7d571a9f;
#using script_785265c2027066bf;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\emp_debuff;
#using scripts\mp\hud_message;

#namespace scrambler_drone_guard;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(getxhash("scrambler_drone_guard"), &init);
}

function init() {
  killstreaks::registerkillstreak("scrambler_drone_guard", &function_44b4704c6e0460d3);

  setdevdvarifuninitialized(@ "hash_643d7bc6577dad8d", 0);
  setdevdvarifuninitialized(@ "hash_7fcadff9d357faf3", 0);

  level thread function_a3bfe7fa70233b45();
  function_e14ebed483852957();
  function_cd5cfc1e6c689725();
  function_72ea5b2f6296be3d();
}

function function_a3bfe7fa70233b45() {
  level endon(#"game_ended");
  utility::flag_wait("helper_drone_settings_loaded");
  bundle = killstreak_utility::function_f943c0602acdc2af("scrambler_drone_guard");
  level.helperdronesettings["scrambler_drone_guard"] = spawnStruct();
  level.helperdronesettings["scrambler_drone_guard"].timeout = bundle.var_1260b0fca5775982 ?? 45;
  level.helperdronesettings["scrambler_drone_guard"].maxhealth = bundle.scramblerdronemaxhealth ?? 150;
  level.helperdronesettings["scrambler_drone_guard"].startheight = bundle.var_1075cf133216f8a4 ?? 3000;
  level.helperdronesettings["scrambler_drone_guard"].speed = 140;
  level.helperdronesettings["scrambler_drone_guard"].accel = 20;
  level.helperdronesettings["scrambler_drone_guard"].halfsize = 50;
  level.helperdronesettings["scrambler_drone_guard"].spawndist = 100;
  level.helperdronesettings["scrambler_drone_guard"].streakname = "scrambler_drone_guard";
  level.helperdronesettings["scrambler_drone_guard"].modelbase = bundle.scramblerdronemodel ?? "tag_origin";
  level.helperdronesettings["scrambler_drone_guard"].teamsplash = "used_scrambler_drone_guard";
  level.helperdronesettings["scrambler_drone_guard"].destroyedsplash = "callout_destroyed_scrambler_drone_guard";
  level.helperdronesettings["scrambler_drone_guard"].sound_explode = "scrambler_drone_explode";
  level.helperdronesettings["scrambler_drone_guard"].vodestroyed = undefined;
  level.helperdronesettings["scrambler_drone_guard"].votimedout = undefined;
  level.helperdronesettings["scrambler_drone_guard"].scorepopup = "destroyed_scrambler_drone_guard";
  level.helperdronesettings["scrambler_drone_guard"].playfxcallback = &helper_drone::helperdrone_playfx;
  level.helperdronesettings["scrambler_drone_guard"].primarymodefunc = &function_3afd0e350567148d;
  level.helperdronesettings["scrambler_drone_guard"].premoddamagefunc = undefined;
  level.helperdronesettings["scrambler_drone_guard"].postmoddamagefunc = undefined;
  level.helperdronesettings["scrambler_drone_guard"].deathfunc = undefined;
  level.helperdronesettings["scrambler_drone_guard"].explodefunc = &function_38e6811e16b03688;
  level.helperdronesettings["scrambler_drone_guard"].damagemonitorfunc = &helper_drone::helperdrone_watchdamage;
  level.helperdronesettings["scrambler_drone_guard"].deployweaponname = bundle.deployweaponname ?? "ks_gesture_phone_mp";
  level.helperdronesettings["scrambler_drone_guard"].voontimeout = 1;
  level.helperdronesettings["scrambler_drone_guard"].dropfunc = &function_45eb8e7629e9e58e;
  level.helperdronesettings["scrambler_drone_guard"].empfunc = &function_627aedc48c584f0c;
  level.helperdronesettings["scrambler_drone_guard"].deletedelay = bundle.var_814e1170d90bb0f6;
  level.helperdronesettings["scrambler_drone_guard"].movetostring = bundle.var_2264e5d1c9ca10c7;
  level.helperdronesettings["scrambler_drone_guard"].bundle = bundle;
  level.helperdronesettings["scrambler_drone_guard"].autonomous = 1;
  level.helperdronesettings["scrambler_drone_guard"].var_d0764e7ef0ea26ae = utility::function_edc4cc03e9e60b3e(@ "hash_b4b4a769159b8672", 1000, level.gametypebundle.var_c1b0bfc8debbaa97);

  if(isbrgamemode()) {
    level.helperdronesettings["scrambler_drone_guard"].diewithowner = 1;
  }
}

function function_e14ebed483852957() {
  game["dialog"]["scrambler_drone_guard_use"] = "killstreak_remote_operator" + "_request_response";
  game["dialog"]["scrambler_drone_guard_timeout"] = "killstreak_remote_operator" + "_timeout";
  game["dialog"]["scrambler_drone_guard_destroyed"] = "killstreak_remote_operator" + "_crash";
}

#using_animtree("script_model");

function function_cd5cfc1e6c689725() {
  level.scr_animtree["scrambler_drone_guard"] = #animtree;
  level.scr_anim["scrambler_drone_guard"]["rotor_spin"] = % mp_cuniform_rotor_spin;
  level.animrefs["scrambler_drone_guard"]["rotor_spin"] = "mp_cuniform_rotor_spin";
}

function function_72ea5b2f6296be3d() {
  utility::registersharedfunc(#"scrambler_drone_guard", #"setjammed", &function_6589dde963b7634b);
  utility::registersharedfunc(#"scrambler_drone_guard", #"endjammedeffect", &function_9649bf784ff6e767);
  utility::registersharedfunc(#"scrambler_drone_guard", #"counteruavmodeon", &function_3a5bb1071cd8e6bd);
  utility::registersharedfunc(#"scrambler_drone_guard", #"hash_87bcff4c7b2718a7", &function_3069fda470dd0259);
  utility::registersharedfunc(#"scrambler_drone_guard", #"watchjammedeffectdist", &function_e3d68eafb638baf5);
}

function function_616741c3f8d2b682() {
  streakinfo = killstreak_utility::createstreakinfo("scrambler_drone_guard", self);
  return function_44b4704c6e0460d3(streakinfo);
}

function function_44b4704c6e0460d3(streakinfo) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  helperdronetype = streakinfo.streakname;
  config = level.helperdronesettings[helperdronetype];
  deployresult = undefined;
  var_65934120c2efeb81 = undefined;
  var_d3bad8b7042c10da = 0;
  deployweaponname = level.helperdronesettings[streakinfo.streakname].deployweaponname;
  var_1075cf133216f8a4 = level.helperdronesettings[helperdronetype].startheight;

  if(isPlayer(self)) {
    deployresult = killstreakdeploy::streakdeploy_dogesturedeploy(streakinfo, makeweapon(deployweaponname));
  } else {
    deployresult = 1;
  }

  if(!deployresult) {
    hud_message::showerrormessage(%"killstreaks/unavailable");
    return false;
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      return false;
    }
  }

  location = self.origin;

  if(isDefined(level.traceselectedmaplocation)) {
    tracedata = [[level.traceselectedmaplocation]](self.origin);
    location = tracedata["position"];
  } else {
    startspawnorigin = location + (0, 0, var_1075cf133216f8a4);
    spawntrace = trace::sphere_trace(startspawnorigin, self.origin, 15, undefined, trace::create_contents(0, 1, 1));

    if(spawntrace["hittype"] != "hittype_none") {
      location = spawntrace["position"];
    }
  }

  killstreak_utility::killstreak_dangernotifyplayersinrange(self, self.team, 15000, helperdronetype, location, isbrgamemode() ? 6000 : 1000);
  streakinfo.abilityrange = config.var_d0764e7ef0ea26ae ?? 1000;
  helperdrone = helper_drone::createhelperdrone(location + (0, 0, var_1075cf133216f8a4), self.angles, helperdronetype, streakinfo, 1);

  if(!isDefined(helperdrone)) {
    hud_message::showerrormessage(%"killstreaks/unavailable");
    return false;
  }

  helperdrone thread helper_drone::perkengineer_manageminimap();
  thread helper_drone::starthelperdrone(helperdrone);

  if(!deployresult) {
    return false;
  }

  if(utility::issharedfuncdefined(#"uav_bigmap", #"hash_acaf7bc0b1152d15")) {
    self[[utility::getsharedfunc(#"uav_bigmap", #"hash_acaf7bc0b1152d15")]](1000);
  }

  if(isPlayer(self) && !var_d3bad8b7042c10da) {
    if(utility::issharedfuncdefined(#"sound", #"playkillstreakdeploydialog")) {
      self[[utility::getsharedfunc(#"sound", #"playkillstreakdeploydialog")]](streakinfo.streakname);
      var_65934120c2efeb81 = 2.5;
    }

    thread killstreak_utility::playkillstreaktacomdialog(streakinfo, undefined, #"arrive", 1, var_65934120c2efeb81);
  }

  teamsplash = config.teamsplash;
  helperdrone emp_debuff::function_6e0986f750cd4259(&function_627aedc48c584f0c);
  utility::callsharedfunc(#"killstreak", #"logkillstreakevent", "scrambler_drone_guard", self.origin);
  thread utility::callsharedfunc(#"hud", #"teamplayercardsplash", "used_" + "scrambler_drone_guard", self);

  if(isbrgamemode()) {
    var_1f39d5da859f3177 = level.teamdata[self.team]["players"];
    enemyplayersinrange = utility::function_f754506ecfae9afb(location, streakinfo.abilityrange, var_1f39d5da859f3177);

    if(enemyplayersinrange.size > 0) {
      thread points::doscoreevent(#"hash_69ba80fa5f6605cc");
    }
  }

  return true;
}

function function_38e6811e16b03688(...) {
  function_4a23342741ec8957();
}

function function_45eb8e7629e9e58e(config, wasdestroyed, wasexited, timedout) {
  function_4a23342741ec8957();
}

function function_627aedc48c584f0c(data) {
  helper_drone::helperdrone_explode(1);
}

function function_4a23342741ec8957() {
  function_3069fda470dd0259();
  function_9649bf784ff6e767();
  helper_drone::function_eccf8adbfdb03edc();
}

function function_3afd0e350567148d(config) {
  bundle = killstreak_utility::function_f943c0602acdc2af("scrambler_drone_guard");
  self.bundle = bundle;

  if(isent(self)) {
    newzoffset = int(self.origin[2] * 0.25);
    var_f47e521b59f496ea = self.origin - (0, 0, newzoffset);
    function_39f1bb46a9c33ac3(var_f47e521b59f496ea);
    helper_drone::helperdrone_handleteamvisibility();
    self setscriptablepartstate("looping_wave", "on", 0);
    self setscriptablepartstate("scramble_sfx", "on", 0);
    self setscriptablepartstate("lights", "on", 0);
    self setscriptablepartstate("rotors", "on", 0);

    if(isDefined(bundle.var_d2793d01f2e76fbc)) {
      self rotatepitch(bundle.var_d2793d01f2e76fbc, 0.1);
    }

    if(bundle.var_c6ef0be068faff56) {
      thread function_92e9ba467d542c3d();
    }
  }

  function_3a5bb1071cd8e6bd();
  return true;
}

function function_92e9ba467d542c3d() {
  self endon(#"death");
  level endon(#"game_ended");
  killstreak_utility::function_92b58f17af03198f(self.streakinfo.streakname, self.owner, level.helperdronesettings["scrambler_drone_guard"].movetostring, #"move_to", undefined, undefined, 250);

  while(true) {
    self.useobj waittill(#"trigger", player);
    function_8f23299fdbb02ce2(self, player);
  }
}

function function_8f23299fdbb02ce2(drone, player) {
  drone endon(#"death");
  drone.ismoving = 1;
  movementduration = 3;
  drone moveTo((player.origin[0], player.origin[1], drone.origin[2]), movementduration);
  drone function_3069fda470dd0259();
  wait movementduration;
  drone.ismoving = undefined;
  drone function_3a5bb1071cd8e6bd();
}

function function_39f1bb46a9c33ac3(var_f47e521b59f496ea) {
  self.stoppedatlocation = 1;
  dronetrace = trace::sphere_trace(self.origin, var_f47e521b59f496ea, 200, self);

  if(isDefined(dronetrace)) {
    if(isDefined(dronetrace["entity"])) {
      var_f47e521b59f496ea = dronetrace["entity"].origin + (0, 0, randomintrange(100, 200));

      if(isDefined(dronetrace["entity"].guardlocation)) {
        var_f47e521b59f496ea = dronetrace["entity"].guardlocation + (0, 0, randomintrange(100, 200));
      }
    } else if(isDefined(dronetrace["hittype"]) && isDefined(dronetrace["position"]) && dronetrace["hittype"] != "hittype_none") {
      var_f47e521b59f496ea = dronetrace["position"] + (0, 0, randomintrange(300, 500));
    }
  }

  var_e0aaffcb479c995c = (0, 0, getdvarint(@ "hash_7fcadff9d357faf3", 0));
  var_f47e521b59f496ea += var_e0aaffcb479c995c;

  thread function_8dd01afb21143603(var_f47e521b59f496ea);
  self.guardlocation = var_f47e521b59f496ea;
}

function function_8dd01afb21143603(var_f47e521b59f496ea) {
  self endon(#"death");
  level endon(#"game_ended");
  self setscriptablepartstate("rotors", "on", 0);
  self moveTo(var_f47e521b59f496ea - (0, 0, 20), 3, 2, 1);
  wait 3.2;
  self moveTo(var_f47e521b59f496ea, 1, 0.5, 0.5);
  wait 1.2;

  while(true) {
    if(self.ismoving) {
      var_f47e521b59f496ea = self.origin;
      waitframe();
      continue;
    }

    var_6c2472797631d37a = randomintrange(-60, 60);
    var_9299b28af45ad4d = randomintrange(-30, 30);
    randomx = var_f47e521b59f496ea[0] + var_6c2472797631d37a;
    randomy = var_f47e521b59f496ea[1] + var_6c2472797631d37a;
    randomz = var_f47e521b59f496ea[2] + var_9299b28af45ad4d;
    var_1b5c3eb2a0ef2733 = (randomx, randomy, randomz);
    self moveTo(var_1b5c3eb2a0ef2733, 3, 2, 1);
    wait 3.5;
  }
}

function function_3a5bb1071cd8e6bd() {
  radarstate = "on";

  var_c0448fc5132d4ecb = getdvarint(@ "hash_643d7bc6577dad8d", 0);

  if(var_c0448fc5132d4ecb == 1) {
    radarstate += "<dev string:x24>";
  } else if(var_c0448fc5132d4ecb == 2) {
    radarstate += "<dev string:x2e>";
  }

  radarresult = game_utility::function_5af8fb9297d3a787(self, radarstate);

  if(!radarresult) {
    uav::uav_addactivecounteruav();
    level notify(#"uav_update");
  }
}

function function_3069fda470dd0259() {
  radarresult = game_utility::function_5af8fb9297d3a787(self, "off");

  self.owner.var_640ea62fa70ae194 = undefined;

  if(!radarresult) {
    uav::uav_removeactivecounteruav();
    level notify(#"uav_update");
  }
}

function function_e3d68eafb638baf5(owner) {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"explode");
  self endon(#"drop");
  self endon(#"hash_ee1f68bd0482b52d");

  if(!isDefined(owner)) {
    owner = self.owner;
  }

  var_2065bd56148d8bc6 = 0;

  if(self.var_2065bd56148d8bc6) {
    var_2065bd56148d8bc6 = 1;
  }

  self.var_1cc33a06670dae36 = [];
  skipteamcheck = 0;

  skipteamcheck = getdvarint(@ "hash_7786353439eb384c", 0);

  scramblerradius = getdvarfloat(@ "compassscramblerradius", 1000);

  if(isDefined(self.var_54b9b80a3d6bdb93)) {
    scramblerradius = self.var_54b9b80a3d6bdb93;
  }

  var_bb2d4f1c40bafd12 = scramblerradius * scramblerradius;
  playercontents = physics_createcontents(["physicscontents_characterproxy"]);
  pointtocheck = self.origin - (0, 0, 3000);
  radiusvector = (scramblerradius, scramblerradius, 3000);
  aabbmin = pointtocheck - radiusvector;
  aabbmax = pointtocheck + radiusvector;

  while(true) {
    if(self.var_60faaf18afc7ae3f) {
      if(isDefined(self.var_54b9b80a3d6bdb93)) {
        scramblerradius = self.var_54b9b80a3d6bdb93;
      }

      var_bb2d4f1c40bafd12 = scramblerradius * scramblerradius;
      pointtocheck = self.origin - (0, 0, 3000);
      radiusvector = (scramblerradius, scramblerradius, 3000);
      aabbmin = pointtocheck - radiusvector;
      aabbmax = pointtocheck + radiusvector;
    }

    var_58b7071085483160 = physics_aabbbroadphasequery(aabbmin, aabbmax, playercontents, []);

    foreach(scrambledent in var_58b7071085483160) {
      isimmune = isDefined(scrambledent.perks["specialty_scrambler_resist"]);
      isimmune |= isagent(scrambledent);

      if(isDefined(scrambledent) && scrambledent player::isreallyalive() && !isimmune) {
        if(distance2dsquared(self.origin, scrambledent.origin) > var_bb2d4f1c40bafd12) {
          continue;
        }

        if(skipteamcheck || level.teambased && scrambledent.team != self.team && scrambledent.team != "spectator" || !level.teambased && scrambledent != self.owner) {
          if(scrambledent utility::isusingremote()) {
            continue;
          }

          if(scrambledent function_650496b85fe7062e(self, skipteamcheck)) {
            continue;
          }

          scrambledent function_6589dde963b7634b(1, self, skipteamcheck, var_2065bd56148d8bc6);
        }

        continue;
      }

      if(isDefined(scrambledent.scrambledby) && arraycontains(scrambledent.scrambledby, self)) {
        scrambledent notify("scramble_off" + self getentitynumber());
      }
    }

    waitframe();
  }
}

function function_44470d7a5f44b34(buff, buffent) {
  if(function_650496b85fe7062e(buffent) && buff) {
    return;
  }

  if(buff) {
    buffent.friendliesaffectedbyscrambler[buffent.friendliesaffectedbyscrambler.size] = self;
    thread function_db94aaef8bf8dc2a(buffent);

    if(utility::issharedfuncdefined(#"perk", #"giveperk")) {
      self[[utility::getsharedfunc(#"perk", #"giveperk")]]("specialty_blindeye");
    }

    if(utility::issharedfuncdefined(#"perk", #"giveperk")) {
      self[[utility::getsharedfunc(#"perk", #"giveperk")]]("specialty_noscopeoutline");
    }

    return;
  }

  if(isDefined(self)) {
    if(utility::issharedfuncdefined(#"perk", #"removeperk")) {
      self[[utility::getsharedfunc(#"perk", #"removeperk")]]("specialty_blindeye");
    }

    if(utility::issharedfuncdefined(#"perk", #"removeperk")) {
      self[[utility::getsharedfunc(#"perk", #"removeperk")]]("specialty_noscopeoutline");
    }
  }
}

function function_db94aaef8bf8dc2a(buffent) {
  utility::waittill_any("death_or_disconnect", "scramble_off" + buffent getentitynumber());
  function_44470d7a5f44b34(0, buffent);
}

function function_6589dde963b7634b(jam, jammerent, skipteamcheck, var_fddfd3341b09e1e9) {
  var_7dddba2edbb2be51 = self;

  if(jam) {
    if(!isDefined(var_7dddba2edbb2be51.scrambledby)) {
      var_7dddba2edbb2be51.scrambledby = [];
    }

    var_7dddba2edbb2be51.scrambledby = arraycombineunique(var_7dddba2edbb2be51.scrambledby, [jammerent]);

    if(!arraycontains(jammerent.var_1cc33a06670dae36, var_7dddba2edbb2be51)) {
      jammerent.var_1cc33a06670dae36[jammerent.var_1cc33a06670dae36.size] = var_7dddba2edbb2be51;
    }

    var_7dddba2edbb2be51 thread function_cf6af933697579b3(jammerent, skipteamcheck, var_fddfd3341b09e1e9);
    var_7dddba2edbb2be51 thread function_383c3b481070b91(jammerent, var_fddfd3341b09e1e9);
    return;
  }

  if(isDefined(jammerent) && isDefined(var_7dddba2edbb2be51) && isDefined(var_7dddba2edbb2be51.scrambledby)) {
    if(arraycontains(var_7dddba2edbb2be51.scrambledby, jammerent)) {
      var_7dddba2edbb2be51.scrambledby = arrayremove(var_7dddba2edbb2be51.scrambledby, jammerent);

      if(isDefined(jammerent.var_7205a3b476fcdc36)) {
        scramblerstrength = jammerent.var_7205a3b476fcdc36[self getentitynumber()];

        if(isDefined(scramblerstrength)) {
          jammerent.var_7205a3b476fcdc36[self getentitynumber()] = undefined;
          var_7dddba2edbb2be51 emp_debuff::stop_scramble(scramblerstrength, var_fddfd3341b09e1e9);
          jammerent.var_7205a3b476fcdc36[var_7dddba2edbb2be51 getentitynumber()] = undefined;
        }
      }
    }
  }
}

function function_cf6af933697579b3(jammerent, skipteamcheck, var_fddfd3341b09e1e9) {
  level endon(#"game_ended");
  utility::waittill_any("death", "scramble_off" + jammerent getentitynumber());

  if(isDefined(self)) {
    function_6589dde963b7634b(0, jammerent, skipteamcheck, var_fddfd3341b09e1e9);

    if(isDefined(jammerent) && isDefined(jammerent.var_1cc33a06670dae36)) {
      jammerent.var_1cc33a06670dae36 = arrayremove(jammerent.var_1cc33a06670dae36, self);
    }

    return;
  }

  if(isDefined(jammerent) && isDefined(jammerent.var_1cc33a06670dae36)) {
    jammerent.var_1cc33a06670dae36 = function_5713d46873b29625(jammerent.var_1cc33a06670dae36);
  }
}

function function_3b9fd378b2c4e6df(jammerent, skipteamcheck) {
  jammerent endon(#"death");
  level endon(#"game_ended");
  self waittill(#"death");

  if(isDefined(self.owner)) {
    if(self.owner function_650496b85fe7062e(jammerent, skipteamcheck)) {
      self.owner function_6589dde963b7634b(0, jammerent, skipteamcheck);
    }
  }
}

function function_383c3b481070b91(jammerent, var_fddfd3341b09e1e9) {
  self endon(#"death");
  self endon("scramble_off" + self getentitynumber());
  self endon(#"disconnect");
  jammerent endon(#"death");

  if(!isDefined(jammerent.var_7205a3b476fcdc36)) {
    jammerent.var_7205a3b476fcdc36 = [];
  }

  previousstrength = 0;
  scramblerstrength = 0;
  scramblerradius = getdvarfloat(@ "compassscramblerradius", 1000);

  if(isDefined(jammerent.var_54b9b80a3d6bdb93)) {
    scramblerradius = jammerent.var_54b9b80a3d6bdb93;
  }

  var_bb2d4f1c40bafd12 = scramblerradius * scramblerradius;

  while(true) {
    if(jammerent.var_60faaf18afc7ae3f) {
      if(isDefined(jammerent.var_54b9b80a3d6bdb93)) {
        scramblerradius = jammerent.var_54b9b80a3d6bdb93;
      }

      var_bb2d4f1c40bafd12 = scramblerradius * scramblerradius;
    }

    distancechecksq = 0;

    if(jammerent.var_1b26f4a5de9c8b48) {
      distancechecksq = distancesquared(jammerent.origin, self.origin);
    } else {
      distancechecksq = distance2dsquared(jammerent.origin, self.origin);
    }

    if(distancechecksq > var_bb2d4f1c40bafd12) {
      scramblerstrength = 0;
    } else if(distancechecksq >= var_bb2d4f1c40bafd12 * 0.8) {
      scramblerstrength = 1;
    } else if(distancechecksq >= var_bb2d4f1c40bafd12 * 0.6) {
      scramblerstrength = 2;
    } else if(distancechecksq >= var_bb2d4f1c40bafd12 * 0.4) {
      scramblerstrength = 3;
    } else if(distancechecksq >= var_bb2d4f1c40bafd12 * 0.2) {
      scramblerstrength = 4;
    } else {
      scramblerstrength = 5;
    }

    var_7c07fabfd38bcdf3 = scramblerstrength != previousstrength;

    if(previousstrength == 0 || var_7c07fabfd38bcdf3) {
      jammerent.var_7205a3b476fcdc36[self getentitynumber()] = scramblerstrength;
      emp_debuff::stop_scramble(previousstrength, var_fddfd3341b09e1e9);
      emp_debuff::play_scramble(scramblerstrength, var_fddfd3341b09e1e9);
      previousstrength = scramblerstrength;
    }

    waitframe();
  }
}

function function_650496b85fe7062e(scramblerent, skipteamcheck) {
  scrambled = 0;
  var_352692bf89ec3b43 = undefined;

  if(level.supportdrones.size > 0) {
    foreach(drone in level.supportdrones) {
      if(drone.var_7147e0c8ab2f0702 != "scrambler_drone_guard") {
        continue;
      }

      if(level.teambased) {
        if(!isDefined(skipteamcheck) && drone.team == self.team) {
          var_352692bf89ec3b43 = drone.friendliesaffectedbyscrambler;
        } else {
          var_352692bf89ec3b43 = drone.var_1cc33a06670dae36;
        }
      } else if(!isDefined(skipteamcheck) && drone.owner == self) {
        var_352692bf89ec3b43 = drone.friendliesaffectedbyscrambler;
      } else {
        var_352692bf89ec3b43 = drone.var_1cc33a06670dae36;
      }

      if(!isDefined(var_352692bf89ec3b43)) {
        continue;
      }

      if(var_352692bf89ec3b43.size > 0) {
        foreach(ent in var_352692bf89ec3b43) {
          if(self == ent || self == ent.owner) {
            scrambled = 1;
            break;
          }
        }

        if(scrambled) {
          break;
        }
      }
    }
  }

  if(!scrambled) {
    if(isDefined(scramblerent) && isDefined(scramblerent.var_1cc33a06670dae36)) {
      if(arraycontains(scramblerent.var_1cc33a06670dae36, self)) {
        scrambled = 1;
      }
    }
  }

  return scrambled;
}

function function_9d0c7426477871a0(enemyent) {
  if(isDefined(enemyent)) {
    if(isDefined(enemyent.owner)) {
      enemyent = enemyent.owner;
    }

    enemyent notify("scramble_off" + self getentitynumber());
  }
}

function function_9649bf784ff6e767() {
  self notify(#"hash_ee1f68bd0482b52d");

  if(self.var_1cc33a06670dae36.size > 0) {
    foreach(enemy in self.var_1cc33a06670dae36) {
      function_9d0c7426477871a0(enemy);
    }
  }

  if(self.friendliesaffectedbyscrambler.size > 0) {
    foreach(friendly in self.friendliesaffectedbyscrambler) {
      if(isDefined(friendly)) {
        friendly notify("scramble_off" + self getentitynumber());
      }
    }
  }
}