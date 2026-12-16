/***************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\killstreaks\emp.gsc
***************************************/

#using scripts\mp\utility\dialog_utility.gsc;
#using scripts\mp\utility\audio_utility.gsc;
#using scripts\mp\killstreaks\killstreakdeploy.gsc;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\weapon;
#using scripts\killstreaks\killstreak_shared;
#using scripts\mp\emp_debuff;
#using scripts\mp\hostmigration;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\damage_utility;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\team_utility;
#using scripts\mp\utility\weapon_utility;

#namespace emp;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(getxhash("emp"), &init);
}

function private init() {
  if(utility::issharedfuncdefined(#"killstreak", #"registerkillstreak")) {
    [[utility::getsharedfunc(#"killstreak", #"registerkillstreak")]]("emp", &tryuseemp);
  }

  if(utility::issharedfuncdefined(#"emp", #"init")) {
    [[utility::getsharedfunc(#"emp", #"init")]]();
  }

  utility::registersharedfunc(#"emp", #"setemp_applied_callback", &setemp_applied_callback);
  utility::registersharedfunc(#"emp", #"hash_91a5a11299f3adb1", &setemp_started_callback);
  utility::registersharedfunc(#"emp", #"hash_a284c0292c07482a", &setemp_cleared_callback);
  utility::registersharedfunc(#"emp", #"hash_a284c0292c07482a", &watch_checkforlauncherweapons);
  utility::registersharedfunc(#"emp", #"hash_6781b1898af33d91", &function_19afcd6498b38f3a);
  function_bb169ca9e58b85bd();
  level.teamactiveemps = [];
  level.var_23141adfd483bfa9 = [];
  level._effect["predator_pod_break"] = loadfxasset("vfx_iw8_mp_strk_cruise_predator_explo");
  utility::registersharedfunc(#"killstreak_emp", #"watch_checkforlauncherweapons", &watch_checkforlauncherweapons);
  level.killstreak_emp_initialized = 1;
}

function function_bb169ca9e58b85bd() {
  game["dialog"]["emp_use"] = "killstreak_remote_operator" + "_request_response";
}

function tryuseemp(streakinfo = killstreak_utility::createstreakinfo("emp", self)) {
  return tryuseempfromstruct(streakinfo);
}

function tryuseempfromstruct(streakinfo) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(isDefined(level.teamactiveemps[self.team])) {
    if(level.teamactiveemps[self.team] > 0) {
      if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
        [[utility::getsharedfunc(#"hud", #"showerrormessage")]]("KILLSTREAKS/FRIENDLY_EMP_ACTIVE");
      }

      return false;
    }
  }

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  bundle = level.streakglobals.streakbundles["emp"];
  var_cfd46233f3af1b01 = bundle.deployweaponname ?? "ks_gesture_phone_mp";
  deployresult = killstreakdeploy::streakdeploy_dogesturedeploy(streakinfo, makeweapon(var_cfd46233f3af1b01));

  if(!deployresult) {
    return false;
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      return false;
    }
  }

  if(isPlayer(self)) {
    if(utility::issharedfuncdefined(#"sound", #"playkillstreakdeploydialog")) {
      self[[utility::getsharedfunc(#"sound", #"playkillstreakdeploydialog")]](streakinfo.streakname);
      var_65934120c2efeb81 = 2.5;
    }

    thread killstreak_utility::playkillstreakoperatordialog(streakinfo.streakname, streakinfo.streakname + "_use", #"hash_95dd4905f61de637");
  }

  if(utility::issharedfuncdefined(#"hud", #"teamplayercardsplash")) {
    self thread[[utility::getsharedfunc(#"hud", #"teamplayercardsplash")]]("used_" + streakinfo.streakname, self);

    if(isDefined(level.teamactiveemps[self.team])) {
      level.teamactiveemps[self.team]++;
    } else if(!isDefined(level.teamactiveemps[self.team])) {
      level.teamactiveemps[self.team] = 1;
    }
  }

  result = function_ad647430194a20f5(streakinfo);
  audio_utility::snd_transient_load("kls_jup_emp");
  return true;
}

function function_ad647430194a20f5(streakinfo) {
  heightent = killstreak_utility::getkillstreakairstrikeheightent();
  heightoffset = 6000;
  horizontaloffset = 8000;
  targetoffset = 5000;
  spawncenterpos = level.mapcenter;
  bundle = level.streakglobals.streakbundles["emp"];

  if(bundle.var_5d953ed813c06a63) {
    spawncenterpos = self.origin;
    horizontaloffset = 400;
  }

  forwardvector = anglesToForward((0, randomint(360), 0));
  additionaltargetoffset = (0, horizontaloffset, heightoffset);

  switch (randomint(8)) {
    case 1:
      additionaltargetoffset = (horizontaloffset, 0, heightoffset);
      break;
    case 2:
      additionaltargetoffset = (0, horizontaloffset, heightoffset);
      break;
    case 3:
      additionaltargetoffset = (horizontaloffset / 2, horizontaloffset / 2, heightoffset);
      break;
    case 4:
      additionaltargetoffset = (-1 * horizontaloffset, 0, heightoffset);
      break;
    case 5:
      additionaltargetoffset = (0, -1 * horizontaloffset, heightoffset);
      break;
    case 6:
      additionaltargetoffset = (-1 * horizontaloffset / 2, -1 * horizontaloffset / 2, heightoffset);
      break;
    case 7:
      additionaltargetoffset = (-1 * horizontaloffset / 2, horizontaloffset / 2, heightoffset);
      break;
    case 8:
      additionaltargetoffset = (horizontaloffset / 2, -1 * horizontaloffset / 2, heightoffset);
      break;
    default:
      additionaltargetoffset = (0, horizontaloffset, heightoffset);
      break;
  }

  targetpos = spawncenterpos + (0, 0, targetoffset);
  missileoffset = targetpos + additionaltargetoffset;
  startpos = missileoffset - forwardvector * 3000;
  missilepod = spawn("script_model", startpos);
  missilepod setModel("wmd_vm_missile_cruise_mp");
  missilepod.owner = self;
  missilepod.origin = startpos;
  missilepod.angles = vectortoangles(targetpos - startpos);
  missilepod.type = "remote";
  missilepod.team = self.team;
  missilepod.entitynumber = missilepod getentitynumber();
  missilepod.streakinfo = streakinfo;
  missilepod.duration = 30;
  missilepod.animstate = "pod_flying";
  self.restoreangles = self.angles;
  level.rockets[missilepod.entitynumber] = missilepod;
  level.remotemissileinprogress = 1;
  result = function_21d2d05377fadc79(missilepod, targetpos, streakinfo);
  return result;
}

#using_animtree("script_model");

function function_21d2d05377fadc79(pod, breakpos, streakinfo) {
  var_63706ff132987a31 = utility::get_notetrack_time(%mp_cruise_missile_move_intro, "wingtrails");
  var_4b6bef68f2ea736e = utility::get_notetrack_time(%mp_cruise_missile_move_intro, "shell_break");
  var_e72939f607d577be = utility::get_notetrack_time(%mp_cruise_missile_move_intro, "second_missile_thruster");
  var_e848491bb74fbafc = utility::get_notetrack_time(%mp_cruise_missile_move_intro, "anim_end");
  stage1delay = var_63706ff132987a31;
  stage2delay = var_4b6bef68f2ea736e - var_63706ff132987a31;
  stage3delay = var_e72939f607d577be - var_4b6bef68f2ea736e;
  stage4delay = var_e848491bb74fbafc - var_e72939f607d577be;
  podmoveanim = "mp_cruise_missile_move_intro";
  pod scriptmodelplayanimdeltamotion(podmoveanim);
  pod setscriptablepartstate("main_emp_thruster", "on", 0);
  hostmigration::function_e4966571d4968fe9(stage1delay);
  pod setscriptablepartstate("wing_trails", "on");
  hostmigration::function_e4966571d4968fe9(stage2delay);
  pod.animstate = "pod_break";
  pod setscriptablepartstate("wing_trails", "off");
  pod setscriptablepartstate("main_emp_thruster", "off", 0);
  playFXOnTag(utility::getfx("predator_pod_break"), pod, "tag_missile");
  hostmigration::function_e4966571d4968fe9(stage3delay);
  pod.animstate = "missile_thrusters";
  pod setscriptablepartstate("sub_thruster", "on", 0);
  hostmigration::function_e4966571d4968fe9(stage4delay - 0.05);
  thread function_9896203212309501(pod, streakinfo, breakpos);
  return true;
}

function function_9896203212309501(pod, streakinfo, targetpos) {
  pod endon(#"death");
  self endon(#"disconnect");
  level endon(#"game_ended");
  pod setscriptablepartstate("sub_thruster", "off", 0);
  missile = spawn("script_model", pod gettagorigin("tag_missile"));
  missile.angles = pod.angles;
  missile setModel("wmd_vm_missile_cruise_warhead_mp");
  missile.team = self.team;
  missile.streakinfo = streakinfo;
  missile.owner = self;
  missile.lifetime = 10;
  missile.weapon_name = "cruise_proj_mp";
  streakinfo.shots_fired++;
  missile setscriptablepartstate("warhead_emp_thruster", "on", 0);
  missile thread function_34773c4f4c67a20b();
  missile thread function_4a6006efcf48d282();
  missile endon(#"death");
  bundle = level.streakglobals.streakbundles[streakinfo.streakname];
  assert(isDefined(bundle));
  var_4000b8029e36dd72 = bundle.var_41ad63e9f06ff6fe ?? "ks_cruise_predator_mp";
  fxent = spawn("script_model", missile gettagorigin("tag_fx"));
  fxent setModel(var_4000b8029e36dd72);
  fxent.angles = missile gettagangles("tag_fx");
  fxent.team = missile.team;
  fxent.owner = missile.owner;
  fxent.streakinfo = missile.streakinfo;
  fxent linkTo(missile, "tag_fx");
  fxent setscriptablepartstate("fake_trail_emp", "on", 0);
  fxent setotherent(self);
  fxent thread function_637bcca2e5493e75(missile, streakinfo);
  fxent thread function_7d17b7b506aed9de(missile);
  fxent thread function_cfcae7d22f4a6cd1(missile);
  missile thread function_29de2fb06d1a2b03("disconnect");
  missile thread function_29de2fb06d1a2b03("joined_team");
  missile thread function_29de2fb06d1a2b03("joined_spectators");
  hostmigration::function_e4966571d4968fe9(0.05);
  missile thread function_841394e870d75ac3(self);
  missile thread function_835eac11d29696f0(self, targetpos);
  waitframe();

  if(isDefined(pod)) {
    pod delete();
  }
}

function function_34773c4f4c67a20b() {
  if(utility::issharedfuncdefined(#"game", #"requestobjectiveid")) {
    objid = [[utility::getsharedfunc(#"game", #"requestobjectiveid")]](99);
    self.var_c7045413fdea88bc = objid;
    bundle = level.streakglobals.streakbundles["emp"];
    icon = bundle.var_dc0066707d3fadcb ?? "hud_icon_minimap_killstreak_cruise_missile";
    objidpoolmanager::objective_add_objective(objid, "active", self.origin, icon, "icon_medium");
    objidpoolmanager::objective_set_play_intro(objid, 0);
    objidpoolmanager::objective_set_play_outro(objid, 0);

    foreach(player in level.players) {
      if(!isDefined(player) || isbot(player) || player == self) {
        continue;
      }

      objidpoolmanager::objective_playermask_addshowplayer(objid, player);
    }

    objidpoolmanager::update_objective_onentitywithrotation(objid, self);
    objidpoolmanager::update_objective_setbackground(objid, 1);

    if(level.teambased) {
      objidpoolmanager::update_objective_ownerteam(objid, self.team);
      return;
    }

    objidpoolmanager::update_objective_ownerclient(objid, self.owner);
  }
}

function function_4a6006efcf48d282() {
  destpoint = self.origin + anglesToForward(self.angles) * 50000;
  missilemovetime = 16.6667;
  self moveTo(destpoint, missilemovetime);
}

function function_835eac11d29696f0(rider, targetpos) {
  self endon(#"death");
  rider endon(#"disconnect");
  level endon(#"game_ended");

  while(true) {
    var_5ea4a0cef2c11607 = self gettagorigin("tag_missile");
    var_2f34fb95c2c957a8 = distancesquared(targetpos, var_5ea4a0cef2c11607);

    if(var_2f34fb95c2c957a8 <= 10000) {
      self notify(#"explode");
      break;
    }

    waitframe();
  }
}

function function_637bcca2e5493e75(missile, streakinfo) {
  missile endon(#"death");
  missile endon(#"cruise_missile_explode");
  self endon(#"death");
  self.owner endon(#"disconnect");
  level utility::waittill_any("start_game_ended", "game_ended");

  if(self.owner && streakinfo) {
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"hash_bf17c172d25e8b3d"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      self.owner[[var_32dbca3143d9c4a5]](streakinfo);
    }
  }

  missile notify(#"hash_d492b41c9971638f");

  if(isDefined(missile)) {
    missile delete();
  }
}

function function_7d17b7b506aed9de(missile) {
  self endon(#"death");

  while(true) {
    self.missilelastpos = missile.origin;
    self.missilelastangle = missile.angles;
    waitframe();
  }
}

function function_cfcae7d22f4a6cd1(missile) {
  missile endon(#"hash_d492b41c9971638f");
  explodepos = undefined;
  missileangles = undefined;
  streakinfo = missile.streakinfo;
  explodeinfo = undefined;

  while(true) {
    explodeinfo = missile function_57fbe1aa2e11f5aa("collision", "explode", "death", "disowned", "emp_defused", "trophy_blocked");

    if(explodeinfo.msg == "collision") {
      surface = physics_getsurfacetypefromflags(explodeinfo.param4);
      surfacetype = getsubstr(surface["name"], 9);
      collisiondebug = getdvarint(@ "hash_b1fa07a51b801b6b", 0);

      if(collisiondebug) {
        iprintln("<dev string:x24>" + surfacetype);
        continue;
      }

      if(surfacetype == "glass_pane") {
        continue;
      }
    }

    break;
  }

  if(isDefined(missile)) {
    missile setscriptablepartstate("warhead_emp_thruster", "off", 0);
    missile notify(#"cruise_missile_explode");
    utility::callsharedfunc(#"game", #"returnobjectiveid", missile.var_c7045413fdea88bc);
  }

  if(isDefined(self)) {
    self setscriptablepartstate("fake_trail_emp", "off", 0);
    explodepos = self.missilelastpos;
    missileangles = self.missilelastangle;

    if(isDefined(missile)) {
      missile delete();
    }

    if(!isDefined(explodeinfo) || explodeinfo.msg != "emp_defused" && explodeinfo.msg != "trophy_blocked") {
      explosionradius = 600;
      var_c0180fae9381b5ba = "MOD_EXPLOSIVE";
      var_d74c2c09b82e0591 = "cruise_proj_mp";
    }

    if(utility::issharedfuncdefined(#"shellshock", #"artillery_earthquake")) {
      [[utility::getsharedfunc(#"shellshock", #"artillery_earthquake")]](explodepos);
    }

    thread function_b1509824b8362b59(explodeinfo, missile.owner, streakinfo);
  }
}

function function_57fbe1aa2e11f5aa(var_19eee95063be9ec9, var_19eee65063be9830, var_19eee75063be9a63, var_19eeec5063bea562, var_19eeed5063bea795, var_19eeea5063bea0fc) {
  ent = spawnStruct();

  if(isDefined(var_19eee95063be9ec9)) {
    thread waittill_explodestring(var_19eee95063be9ec9, ent);
  }

  if(isDefined(var_19eee65063be9830)) {
    thread waittill_explodestring(var_19eee65063be9830, ent);
  }

  if(isDefined(var_19eee75063be9a63)) {
    thread waittill_explodestring(var_19eee75063be9a63, ent);
  }

  if(isDefined(var_19eeec5063bea562)) {
    thread waittill_explodestring(var_19eeec5063bea562, ent);
  }

  if(isDefined(var_19eeed5063bea795)) {
    thread waittill_explodestring(var_19eeed5063bea795, ent);
  }

  if(isDefined(var_19eeea5063bea0fc)) {
    thread waittill_explodestring(var_19eeea5063bea0fc, ent);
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

function waittill_explodestring(msg, ent) {
  self endon(#"death");
  ent endon(#"die");
  self waittill(msg, param1, param2, param3, param4, param5, param6);
  ent notify(#"returned", msg, param1, param2, param3, param4, param5, param6);
}

function function_5bf5f2966445a87d() {
  utility::exploder(777);
}

function function_b1509824b8362b59(explodeinfo, owner, streakinfo) {
  self endon(#"death");
  self unlink();

  if(!isDefined(explodeinfo) || explodeinfo.msg == "explode" || explodeinfo.msg == "disowned" || explodeinfo.msg == "emp_defused" || explodeinfo.msg == "trophy_blocked") {
    self setscriptablepartstate("emp_air_explosion", "on", 0);
    hostmigration::function_e4966571d4968fe9(0.2);
    owner thread function_210edb20b032ca15();
    owner applyemp(self.origin, streakinfo);
    self delete();
  }

  worldup = (0, 0, 1);
  surfacenormal = explodeinfo.param6;
  self.angles = vectortoangles(surfacenormal);
  angledirection = vectordot(surfacenormal, worldup);

  if(angledirection >= 0.7) {
    self setscriptablepartstate("emp_ground_explosion", "on", 0);
  } else {
    self setscriptablepartstate("emp_air_explosion", "on", 0);
  }

  hostmigration::function_e4966571d4968fe9(1);
  owner thread function_210edb20b032ca15();
  owner applyemp(self.origin, streakinfo);
  self delete();
}

function function_210edb20b032ca15() {
  teamtocheck = self.pers["team"];
  characterref = dialog_utility::function_8f16d04b74c7bcd1(teamtocheck);
  character = dialog_utility::function_b857dac241739eeb("Character", characterref);

  if(!isDefined(character)) {
    character = "mili";
  }

  dialogalias = "dx_mp_core_anno_" + character + "_cege";
  thread killstreak_utility::playkillstreakoperatordialog("emp", dialogalias, #"hash_90b6e819f23baa5e");
}

function function_29de2fb06d1a2b03(action) {
  self endon(#"death");
  self endon(#"disowned");
  level endon(#"game_ended");
  missileowner = self.owner;
  missileowner waittill(action);
  self notify(#"disowned");
}

function function_1751db32af74b36e() {
  self endon(#"death");
  self endon(#"cruise_missile_explode");
  hostmigration::function_e4966571d4968fe9(0.75);
  self vehphys_enablecollisioncallback(1);
  hostmigration::function_e4966571d4968fe9(1.25);
}

function function_841394e870d75ac3(rider) {
  self endon(#"death");
  hostmigration::function_e4966571d4968fe9(500.1);
  self notify(#"explode", self.origin);
}

function function_ddd803a218a9926c(scriptable, empcallback, reactivatefunc) {
  if(!isDefined(level.var_23141adfd483bfa9)) {
    return;
  }

  scriptable emp_debuff::set_apply_emp_callback(empcallback);
  scriptable.var_5b3dbacfeda0fd01 = empcallback;
  scriptable.reactivatefunc = reactivatefunc;
  level.var_23141adfd483bfa9[level.var_23141adfd483bfa9.size] = scriptable;
}

function applyemp(explodelocation, streakinfo) {
  level endon(#"game_ended");
  myteam = self.team;
  enemyplayers = team_utility::getenemyplayers(myteam, 1);
  empduration = 45;

  empduration = getdvarfloat(@ "hash_35492017c44a48a5", 45);

  bundle = level.streakglobals.streakbundles["emp"];

  if(bundle.var_5d953ed813c06a63) {
    thread function_2ec56286e722668b(explodelocation, empduration);
  }

  if(isDefined(enemyplayers)) {
    if(bundle.var_5d953ed813c06a63) {
      emprange = bundle.var_e54fea8c82ebdfc2 ?? 3000;
      var_5109cd376f2df1c1 = emprange * emprange;
      closeenemies = [];

      foreach(enemy in enemyplayers) {
        if(!isDefined(enemy)) {
          continue;
        }

        if(distance2dsquared(explodelocation, enemy.origin) < var_5109cd376f2df1c1) {
          closeenemies[closeenemies.size] = enemy;
        }
      }

      enemyplayers = closeenemies;
    }

    foreach(enemy in enemyplayers) {
      enemy thread applyempplayer(enemy.team, self, explodelocation);

      if(!bundle.var_5d953ed813c06a63) {
        thread function_eff8714ec7a49a5e(enemy.team, self, explodelocation, empduration);
      }
    }

    wait empduration;

    foreach(enemy in enemyplayers) {
      enemy thread function_19afcd6498b38f3a();

      if(!bundle.var_5d953ed813c06a63) {
        thread function_12c0178c46c3bb2b(enemy.team, self, explodelocation, empduration);
      }
    }
  }

  killstreak_utility::recordkillstreakendstats(streakinfo);
  level.teamactiveemps[self.team]--;

  if(level.teamactiveemps[self.team] <= 0) {
    level.teamactiveemps[self.team] = undefined;
  }
}

function function_2ec56286e722668b(explodelocation, empduration) {
  bundle = level.streakglobals.streakbundles["emp"];
  assert(bundle.var_5d953ed813c06a63);
  emprange = bundle.var_e54fea8c82ebdfc2 ?? 3000;
  activeobjects = function_eff8714ec7a49a5e(undefined, self, explodelocation, empduration, emprange);
  wait empduration;
  function_d99e9e54493c897a(activeobjects, self, explodelocation, empduration);
}

function function_eff8714ec7a49a5e(victimteam, attacker, explodelocation, empduration, emprange) {
  killstreakarray = level.activekillstreaks;
  equipmentarray = [[level.getactiveequipmentarray]]();
  var_d8663c2ce63580e2 = undefined;

  if(isDefined(victimteam)) {
    var_d8663c2ce63580e2 = level.deployable_cameras["tacticalCameraList"][victimteam];
  }

  recondronearray = level.recondronesupers;
  minearray = weapon::function_3aafcaf7ff6dea9e();
  var_51bb7e17af2f737b = level.allsupportboxes;
  vehiclearray = level.vehicle.interact.vehicles;
  trackerarray = level.trackers;
  objweapon = makeweapon("emp");
  activeobjects = [];
  activeobjects = arraycombineunique(activeobjects, killstreakarray, equipmentarray, var_d8663c2ce63580e2, recondronearray, minearray, var_51bb7e17af2f737b, vehiclearray, trackerarray);

  if(!isDefined(victimteam)) {
    foreach(team in level.teamnamelist) {
      if(team != attacker.team) {
        activeobjects = arraycombineunique(activeobjects, level.deployable_cameras["tacticalCameraList"][team]);
      }
    }
  }

  if(isDefined(level.holdprop) && level.holdprop.canemp) {
    foreach(stronghold in level.var_df22daa69acc2d5.chosenfortresses) {
      if(isDefined(stronghold.task.holdpoint)) {
        activeobjects[activeobjects.size] = stronghold.task.holdpoint.trigger;
      }
    }
  }

  if(level.var_5ee9a89b9f9b984b) {
    foreach(towerstruct in level.uavtowers) {
      if(isDefined(towerstruct) && isDefined(towerstruct.uav_station)) {
        activeobjects[activeobjects.size] = towerstruct.uav_station;
      }
    }
  }

  if(level.var_c7c34c7053a29846) {
    if(isDefined(level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd)) {
      foreach(drone in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
        if(!drone.b_occupied) {
          continue;
        }

        activeobjects[activeobjects.size] = drone;
      }
    }

    if(isDefined(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b)) {
      foreach(movingdrone in level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b) {
        activeobjects[activeobjects.size] = movingdrone;
      }
    }
  }

  foreach(drone in level.package_airdrop.var_a98dfcb2ca5e95bf) {
    if(drone.var_92c7f6e9874d8adc) {
      activeobjects[activeobjects.size] = drone;
    }
  }

  if(isDefined(level.deployablekiosks) && level.deployablekiosks.var_e253c9f921155d75) {
    if(isDefined(level.deployablekiosks.buystations)) {
      foreach(buystation in level.deployablekiosks.buystations) {
        activeobjects[activeobjects.size] = buystation;
      }
    }
  }

  if(isDefined(level.var_c50ef961e291ffb7) && isDefined(level.var_c50ef961e291ffb7 vehicle::get_ref()) && level.var_c50ef961e291ffb7 vehicle::get_ref() != "" && level.var_c50ef961e291ffb7.var_92c7f6e9874d8adc) {
    if(isDefined(level.vehicle) && isDefined(level.vehicle.instances[level.var_c50ef961e291ffb7 vehicle::get_ref()])) {
      foreach(spy_drone in level.vehicle.instances[level.var_c50ef961e291ffb7 vehicle::get_ref()]) {
        if(isDefined(spy_drone)) {
          activeobjects[activeobjects.size] = spy_drone;
        }
      }
    }
  }

  if(isDefined(level.var_23141adfd483bfa9)) {
    activeobjects = arraycombineunique(activeobjects, level.var_23141adfd483bfa9);
  }

  if(isDefined(activeobjects)) {
    if(isDefined(emprange)) {
      var_5109cd376f2df1c1 = emprange * emprange;
      tempobjects = [];

      foreach(object in activeobjects) {
        if(!isDefined(object)) {
          continue;
        }

        if(distance2dsquared(explodelocation, object.origin) < var_5109cd376f2df1c1) {
          tempobjects[tempobjects.size] = object;
        }
      }

      activeobjects = tempobjects;
    }

    foreach(object in activeobjects) {
      if(isDefined(object)) {
        if(isDefined(object.team)) {
          if(object.team == attacker.team) {
            continue;
          }
        }

        if(isDefined(object.ownerteam)) {
          if(object.ownerteam == attacker.team) {
            continue;
          }
        }

        if(isDefined(object.towerstruct) && isDefined(object.towerstruct.uav_station)) {
          if(object.towerstruct.uav_station.activeteam == attacker.team) {
            continue;
          }
        }

        if(isDefined(object.stronghold) && isDefined(object.stronghold.capturedteam)) {
          if(object.stronghold.capturedteam == attacker.team) {
            continue;
          }
        }

        if(isDefined(object.var_5b3dbacfeda0fd01)) {
          data = damage_utility::packdamagedata(attacker, object, 1, objweapon, "MOD_EXPLOSIVE", attacker, explodelocation);
          data.time = empduration;
          data.reason = "EMP_KS";
          object thread[[object.var_5b3dbacfeda0fd01]](data);
          object notify(#"emp_started");

          if(!isDefined(object.ksempapplycallback)) {
            if(isDefined(object.empcount)) {
              object.empcount++;
            } else {
              object.empcount = 1;
            }

            object.ksempd = 1;
          }
        }

        if(isDefined(object.ksempapplycallback)) {
          data = damage_utility::packdamagedata(attacker, object, 1, objweapon, "MOD_EXPLOSIVE", attacker, explodelocation);
          data.ksemp = 1;
          object thread[[object.ksempapplycallback]](data);
          object notify(#"emp_applied");

          if(isDefined(object.empcount)) {
            object.empcount++;
          } else {
            object.empcount = 1;
          }

          object.ksempd = 1;
        }
      }
    }
  }

  return activeobjects;
}

function function_12c0178c46c3bb2b(victimteam, attacker, explodelocation, empduration) {
  killstreakarray = level.activekillstreaks;
  equipmentarray = [[level.getactiveequipmentarray]]();

  if(isDefined(victimteam)) {
    var_d8663c2ce63580e2 = level.deployable_cameras["tacticalCameraList"][victimteam];
  }

  recondronearray = level.recondronesupers;
  minearray = weapon::function_3aafcaf7ff6dea9e();
  var_51bb7e17af2f737b = level.allsupportboxes;
  vehiclearray = level.vehicle.interact.vehicles;
  activeobjects = [];
  activeobjects = arraycombineunique(activeobjects, killstreakarray, equipmentarray, var_d8663c2ce63580e2, recondronearray, minearray, var_51bb7e17af2f737b, vehiclearray);
  function_d99e9e54493c897a(activeobjects, attacker, explodelocation, empduration);
}

function function_d99e9e54493c897a(activeobjects, attacker, explodelocation, empduration) {
  if(isDefined(activeobjects)) {
    objweapon = makeweapon("emp");

    foreach(object in activeobjects) {
      if(object emp_debuff::is_empd() || object.ksempd) {
        if(isDefined(object.ksempclearcallback)) {
          data = damage_utility::packdamagedata(attacker, object, 1, objweapon, "MOD_EXPLOSIVE", attacker, explodelocation);
          object thread[[object.ksempclearcallback]](data);
        }

        object.empcount = undefined;
        object.ksempd = undefined;
        object notify(#"hash_77732cc4ceeeb2fe");
      }
    }
  }
}

function applyempplayer(victimteam, attacker, explodelocation) {
  if(isDefined(self.perks["specialty_emp_immunity"]) || isDefined(self.perks["specialty_empimmune"])) {
    return;
  }

  objweapon = makeweapon("emp");
  empdata = damage_utility::packdamagedata(attacker, self, 1, objweapon, "MOD_EXPLOSIVE", attacker, explodelocation);
  self.var_c7dc16398800176e = empdata;

  if(isDefined(self.empcount)) {
    self.empcount++;
    self.ksempd = 1;
  } else {
    self.ksempd = 1;
    self.empcount = 1;
  }

  self notify(#"emp_started");
  self notify(#"emp_applied");
  thread function_ad817d6dd86e5ebf();
  thread watch_checkforlauncherweapons();
  thread function_2d42a205f0e8721(attacker);

  if(isDefined(self.ksempapplycallback)) {
    self thread[[self.ksempapplycallback]](empdata);
  }
}

function function_2d42a205f0e8721(owner) {
  self endon(#"hash_77732cc4ceeeb2fe");
  level endon(#"game_ended");
  self waittill(#"death", attacker);

  if(level.var_7e83f394e7d303f3 && attacker != owner) {
    owner utility::callsharedfunc(#"killstreak", #"rewardassistpoints");
  }
}

function function_ad817d6dd86e5ebf() {
  self endon(#"hash_4439ed850724c2d1");
  val::set("ksEMP", "killstreaks", 0);
  emp_debuff::play_emp_scramble(3);
  self playsoundtoplayer(#"kls_emp_hud_deactivate", self);
  wait 2;
  self setempjammed(1);
  utility::hidehudenable();
  emp_debuff::stop_emp_scramble(3);
}

function function_3ce56134e3c212cc(immediate) {
  self notify(#"hash_4439ed850724c2d1");

  if(self.var_4821844bd57049fd) {
    self.var_4821844bd57049fd = undefined;
    thread emp_debuff::stop_emp_scramble(4);
  }

  self setempjammed(0);

  if(self.hidehudenabled > 0) {
    utility::hidehuddisable();
  }

  val::reset("ksEMP", "killstreaks");

  if(!immediate) {
    self playsoundtoplayer(#"kls_emp_hud_activate", self);
    emp_debuff::play_emp_scramble(3);
    wait 2;

    if(self) {
      emp_debuff::stop_emp_scramble(3);
    }
  }
}

function watch_checkforlauncherweapons() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_f226fff401336173");
  level endon(#"game_ended");

  while(true) {
    currentweapon = self getcurrentweapon();
    currentweaponname = currentweapon.basename;

    if(currentweaponname == "iw9_la_gromeo_mp" || currentweaponname == "iw9_la_juliet_mp" || currentweaponname == "iw9_la_kgolf_mp" || currentweaponname == "jup_jp22_la_dromeo_mp") {
      weapon_utility::function_46f7fffc626f2e7b(0);
    } else {
      weapon_utility::function_46f7fffc626f2e7b(1);
    }

    wait 1;
  }
}

function function_19afcd6498b38f3a(immediate) {
  if(!self.ksempd) {
    return;
  }

  self notify(#"hash_77732cc4ceeeb2fe");
  self notify(#"hash_f226fff401336173");
  emp_debuff::clear_emp();
  self.ksempd = undefined;
  self.var_c7dc16398800176e = undefined;

  if(isDefined(self)) {
    thread function_3ce56134e3c212cc(immediate);
  }

  thread function_b93b3b95d11cddaf();
  self allowfire(1);
  weapon_utility::function_46f7fffc626f2e7b(1);

  if(isDefined(self.ksempclearcallback)) {
    self[[self.ksempclearcallback]]();
  }
}

function setemp_applied_callback(applycallback) {
  self.ksempapplycallback = applycallback;
}

function setemp_cleared_callback(clearcallback) {
  self.ksempclearcallback = clearcallback;
}

function setemp_started_callback(startcallback) {
  self.var_5b3dbacfeda0fd01 = startcallback;
}

function function_b93b3b95d11cddaf() {
  wait 5;
  audio_utility::snd_transient_unload("kls_jup_emp");
}