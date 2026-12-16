/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_44e86fd2e4e4b46b.gsc
**********************************************/

#using scripts\mp\utility\dialog_utility.gsc;
#using scripts\mp\utility\audio_utility.gsc;
#using scripts\mp\killstreaks\killstreakdeploy.gsc;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\killstreaks\killstreak_shared;
#using scripts\mp\challenges;
#using scripts\mp\emp_debuff;
#using scripts\mp\events;
#using scripts\mp\hostmigration;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\perks\perks;
#using scripts\mp\supers;
#using scripts\mp\telemetry_mp;
#using scripts\mp\utility\damage_utility;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\points;
#using scripts\mp\utility\shellshock_utility;
#using scripts\mp\utility\team_utility;

#namespace namespace_b53b23944e8b81d7;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(getxhash("emp_blast"), &init);
}

function private init() {
  if(utility::issharedfuncdefined(#"killstreak", #"registerkillstreak")) {
    [[utility::getsharedfunc(#"killstreak", #"registerkillstreak")]]("emp_blast", &function_93cfbb16b651d0be);
  }

  weapon::registerkillstreakweaponmap("emp_blast", "sat_emp_blast_dmg_weapon_mp");
  utility::registersharedfunc(#"emp", #"hash_6781b1898af33d91", &function_50f531c87248204c);
  function_776efe0bf39f266();
  level._effect["predator_pod_break"] = loadfxasset("vfx_iw8_mp_strk_cruise_predator_explo");
  level.var_f9ef1424ef6c657a = [];
  level.var_89fe7f9fa2bc945d = [];
  level.var_36218e71baa7e689 = 1;
  level thread function_1a2be41d09afd64b();

  setdvarifuninitialized(@ "hash_db49b1eeb256536a", 0, 0, 1);
}

function private function_1a2be41d09afd64b() {
  self notify("8703bc91cc2b652e");
  self endon("8703bc91cc2b652e");
  level endon(#"game_ended");
  level endon(#"hash_826bb6027178b356");

  while(true) {
    level.var_89fe7f9fa2bc945d = function_5713d46873b29625(level.var_89fe7f9fa2bc945d);
    wait 10;
  }
}

function private function_776efe0bf39f266() {
  game["dialog"]["emp_blast_use"] = "killstreak_remote_operator" + "_request_response";
}

function function_93cfbb16b651d0be(streakinfo) {
  if(!streakinfo) {
    streakinfo = killstreak_utility::createstreakinfo("emp_blast", self);
  }

  self.var_ec0bb630fbaa253a["sat_emp_blast_dmg_weapon_mp"] = streakinfo;
  return function_3712f99f4d17169f(streakinfo);
}

function function_3712f99f4d17169f(streakinfo) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return 0;
    }
  }

  bundle = streakinfo.bundle;
  deployweaponname = bundle.deployweaponname ?? "ks_gesture_walkie_sat_mp";
  deployresult = killstreakdeploy::streakdeploy_dogesturedeploy(streakinfo, makeweapon(deployweaponname));

  if(!deployresult) {
    return 0;
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      return 0;
    }
  }

  if(isPlayer(self)) {
    if(utility::issharedfuncdefined(#"sound", #"playkillstreakdeploydialog")) {
      self[[utility::getsharedfunc(#"sound", #"playkillstreakdeploydialog")]](streakinfo.streakname);
    }

    thread killstreak_utility::playkillstreakoperatordialog(streakinfo.streakname, streakinfo.streakname + "_use", #"hash_6d427acdb352ba44");
  }

  if(utility::issharedfuncdefined(#"hud", #"teamplayercardsplash")) {
    self thread[[utility::getsharedfunc(#"hud", #"teamplayercardsplash")]]("used_" + streakinfo.streakname, self);
  }

  if(!isDefined(level.var_f9ef1424ef6c657a[self.team])) {
    level.var_f9ef1424ef6c657a[self.team] = 0;
  }

  level.var_f9ef1424ef6c657a[self.team]++;

  if(getdvarint(@ "hash_db49b1eeb256536a", 0)) {
    function_68e86ff96611ef5(level.mapcenter + (0, 0, 5000), streakinfo);
    return 1;
  }

  result = function_22796ba52e1d0fd0(streakinfo);
  thread killstreak_utility::playkillstreaktacomdialog(streakinfo, undefined, #"arrive");
  return result;
}

function function_22796ba52e1d0fd0(streakinfo) {
  heightoffset = 6000;
  horizontaloffset = 8000;
  targetoffset = 5000;
  spawncenterpos = level.mapcenter;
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
  missilepod setModel("sat_wmd_vm_missile_cruise_mp");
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
  result = function_88be63dc21260d91(missilepod, targetpos, streakinfo);
  return result;
}

#using_animtree("script_model");

function function_88be63dc21260d91(pod, breakpos, streakinfo) {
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
  missile setModel("sat_wmd_vm_missile_cruise_warhead_mp");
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
  fxent = spawn("script_model", missile gettagorigin("tag_fx"));
  fxent setModel("sat_killstreak_emp_blast_mp");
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
    bundle = self.streakinfo.bundle;
    icon = bundle.var_994ed5722da55a8c ?? "hud_icon_minimap_killstreak_cruise_missile";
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
  missile endon(#"death", #"cruise_missile_explode");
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
  streakinfo = missile.streakinfo;
  explodeinfo = undefined;

  while(true) {
    explodeinfo = missile function_57fbe1aa2e11f5aa("collision", "explode", "death", "disowned", "emp_blast_defused", "trophy_blocked");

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

    if(isDefined(missile)) {
      missile delete();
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

function function_29de2fb06d1a2b03(action) {
  self endon(#"death");
  self endon(#"disowned");
  level endon(#"game_ended");
  missileowner = self.owner;
  missileowner waittill(action);
  self notify(#"disowned");
}

function function_841394e870d75ac3(rider) {
  self endon(#"death");
  hostmigration::function_e4966571d4968fe9(10.1);
  self notify(#"explode", self.origin);
}

function function_b1509824b8362b59(explodeinfo, owner, streakinfo) {
  self endon(#"death");
  self unlink();

  if(!isDefined(explodeinfo) || explodeinfo.msg == "explode" || explodeinfo.msg == "disowned" || explodeinfo.msg == "emp_blast_defused" || explodeinfo.msg == "trophy_blocked") {
    self setscriptablepartstate("emp_air_explosion", "on", 0);
    hostmigration::function_e4966571d4968fe9(0.2);
    owner thread function_2f4090fbaaeb0c47();
    owner thread function_68e86ff96611ef5(self.origin, streakinfo);
    wait 2;
    self delete();
    return;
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
  owner thread function_2f4090fbaaeb0c47();
  owner function_68e86ff96611ef5(self.origin, streakinfo);
  self delete();
}

function function_2f4090fbaaeb0c47() {
  teamtocheck = self.pers["team"];
  characterref = dialog_utility::function_8f16d04b74c7bcd1(teamtocheck);
  character = dialog_utility::function_b857dac241739eeb("Character", characterref);

  if(!isDefined(character)) {
    character = "mili";
  }

  dialogalias = "dx_mp_core_anno_" + character + "_cege";
  thread killstreak_utility::playkillstreakoperatordialog("emp_blast", dialogalias, #"hash_90b6e819f23baa5e");
}

function function_68e86ff96611ef5(explodelocation, streakinfo) {
  level endon(#"game_ended");
  level notify(#"hash_826bb6027178b356");
  bundle = streakinfo.bundle;
  var_f634448ec700952e = bundle.var_30db3099bbbead30 ?? 6;
  var_a807e6ced449532f = bundle.var_3974c6c769e7a3e0;
  var_fbe6ef4bfb7c9ae5 = bundle.var_1a91e7b4d472bbe7;
  var_bad703b72b883810 = bundle.var_93984c2eb049d09e;
  myteam = self.team;
  enemyplayers = team_utility::getenemyplayers(myteam, 1) ?? [];
  objweapon = makeweapon("sat_emp_blast_dmg_weapon_mp");
  var_1ccdfb12d88b35e0 = [];

  foreach(enemy in enemyplayers) {
    if(enemy thread function_788cb5548c96a17d(self, objweapon, explodelocation, var_f634448ec700952e, var_a807e6ced449532f, var_fbe6ef4bfb7c9ae5, var_bad703b72b883810)) {
      var_1ccdfb12d88b35e0[var_1ccdfb12d88b35e0.size] = enemy;
    }
  }

  if(var_1ccdfb12d88b35e0.size > 0) {
    basescore = 10;
    overridescore = basescore * var_1ccdfb12d88b35e0.size;
    points::doscoreevent(#"emped_player", objweapon, overridescore);
  }

  level.var_89fe7f9fa2bc945d = function_5713d46873b29625(level.var_89fe7f9fa2bc945d);
  var_b786ee27025030c9 = level.var_89fe7f9fa2bc945d;
  killstreakarray = level.activekillstreaks;
  minearray = weapon::function_3aafcaf7ff6dea9e();
  var_51bb7e17af2f737b = level.allsupportboxes;
  ents = [];
  ents = arraycombineunique(ents, var_b786ee27025030c9, killstreakarray, minearray, var_51bb7e17af2f737b);
  var_4bfeeed023e6e138 = [];

  foreach(ent in ents) {
    if(ent.isdestroyed) {
      continue;
    }

    if(isPlayer(ent) || isagent(ent)) {
      continue;
    }

    if(!ent.owner || player_utility::playersareenemies(self, ent.owner)) {
      if(ent.var_835075bb2467fb1b) {
        continue;
      }

      if(ent thread function_7594e211517adfba(self, objweapon, streakinfo, var_f634448ec700952e)) {
        var_4bfeeed023e6e138[var_4bfeeed023e6e138.size] = ent;
      }
    }
  }

  if(var_4bfeeed023e6e138.size >= 5) {
    thread points::doscoreevent(#"emp_white_noise", objweapon);
  }

  challenges::function_3d7a169dbae062fb("emp_blast", self, undefined, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"), var_4bfeeed023e6e138.size ?? 0);
  challenges::function_3d7a169dbae062fb("emp_blast", self, undefined, undefined, var_1ccdfb12d88b35e0.size ?? 0, undefined, undefined, var_1ccdfb12d88b35e0[0]);
  wait var_f634448ec700952e;

  foreach(enemy in var_1ccdfb12d88b35e0) {
    enemy thread function_50f531c87248204c();
  }

  foreach(ent in var_4bfeeed023e6e138) {
    ent thread function_29befc909c33075d();
  }

  level thread function_1a2be41d09afd64b();

  if(self) {
    killstreak_utility::recordkillstreakendstats(streakinfo);
  }

  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: streakinfo
  });
}

function function_788cb5548c96a17d(attacker, objweapon, explodelocation, var_f634448ec700952e, var_a807e6ced449532f, var_fbe6ef4bfb7c9ae5, var_bad703b72b883810) {
  if(isDefined(self.perks["specialty_tac_mask"]) && isDefined(self.perks["specialty_emp_immunity"])) {
    if(level.gamemodebundle.var_7aa3d55e72a5c0d1 == #"right") {
      perks::function_142df1226093bce0("specialty_tac_mask");
    } else {
      perks::activateperk("specialty_tac_mask");
    }

    return false;
  }

  if(!self || isDefined(self.perks["specialty_emp_immunity"]) || isDefined(self.perks["specialty_empimmune"])) {
    return false;
  }

  empdata = damage_utility::packdamagedata(attacker, self, 1, objweapon, "MOD_EXPLOSIVE", attacker, explodelocation);
  self.var_c7dc16398800176e = empdata;
  self.ksempd = 1;
  self.empcount = self.empcount ? self.empcount + 1 : 1;
  telemetry_mp::function_594cbdc6a4d8098a(self, attacker, objweapon);
  self notify(#"emp_started");

  if(self.var_9169e6e8e1b6fc53) {
    self thread[[self.var_9169e6e8e1b6fc53]](empdata);
  }

  self notify(#"emp_applied");

  if(self.var_c5ccf9dff3b5e393) {
    self thread[[self.var_c5ccf9dff3b5e393]](empdata);
  }

  if(var_a807e6ced449532f) {
    shellshock_utility_cpmp::_shellshock(%"emp", #"stun", var_f634448ec700952e, 1);
  }

  if(var_fbe6ef4bfb7c9ae5) {
    val::set("ksEMPBlast", "supers", 0);
    thread function_42abcf5abdefbe8c();
  }

  if(var_bad703b72b883810) {
    val::set("ksEMPBlast", "killstreaks", 0);
  }

  function_b0053a96fc4c5b55();
  self setempjammed(1);
  return true;
}

function private function_42abcf5abdefbe8c() {
  self notify("a5a2283eb6eddb9b");
  self endon("a5a2283eb6eddb9b");
  level endon(#"game_ended");
  self endon(#"disconnect", #"emp_cleared");

  while(true) {
    if(self superbuttonPressed() && supers_mp::issuperready() && player::isreallyalive(self) && self.ksempd) {
      utility::callsharedfunc(#"hud", #"showerrormessage", %"mp/supers_unavailable");
      wait 2;
    }

    waitframe();
  }
}

function function_50f531c87248204c() {
  if(!self.ksempd) {
    return;
  }

  emp_debuff::clear_emp();
  val::reset("ksEMPBlast", "killstreaks");
  val::reset("ksEMPBlast", "supers");
  function_5bb48ea0916dc188();
  self notify(#"emp_cleared");

  if(isDefined(self.var_3ad9cec860d7aaa)) {
    self[[self.var_3ad9cec860d7aaa]](self.var_c7dc16398800176e);
  }

  self.ksempd = undefined;
  self.var_c7dc16398800176e = undefined;
  self setempjammed(0);
}

function function_b0053a96fc4c5b55() {
  self playsoundtoplayer(#"hash_e537c3a826c5a0ba", self);
  emp_debuff::play_emp_scramble(3, 1);
}

function function_5bb48ea0916dc188() {
  if(self.var_4821844bd57049fd) {
    self.var_4821844bd57049fd = undefined;
    thread emp_debuff::stop_emp_scramble(4);
  }

  if(player::isreallyalive(self)) {
    self playsoundtoplayer(#"kls_emp_hud_activate", self);
  }

  emp_debuff::stop_emp_scramble(3, 1);
}

function function_7594e211517adfba(attacker, objweapon, streakinfo, duration) {
  if(!self) {
    return false;
  }

  dmg = 33033;
  empdata = damage_utility::packdamagedata(attacker, self, dmg, objweapon, "MOD_EXPLOSIVE", attacker, self.origin);
  empdata.time = duration;
  self.ksempd = 1;
  self.var_c7dc16398800176e = empdata;
  self.empcount = self.empcount ? self.empcount + 1 : 1;
  self notify(#"emp_started");

  if(self.var_9169e6e8e1b6fc53) {
    self[[self.var_9169e6e8e1b6fc53]](empdata);
  }

  self notify(#"emp_applied");

  if(self.var_c5ccf9dff3b5e393) {
    self[[self.var_c5ccf9dff3b5e393]](empdata);

    if(streakinfo) {
      events::function_1d9f79096df1fbbd(empdata.victim, attacker, objweapon, streakinfo);
    }
  } else if(self.empapplycallback) {
    self[[self.empapplycallback]](empdata);
  } else {
    self dodamage(dmg, self.origin, attacker, attacker, "MOD_EXPLOSIVE", objweapon);
  }

  return true;
}

function function_29befc909c33075d() {
  self.empcount = self.empcount ? self.empcount - 1 : 0;
  self notify(#"emp_cleared");

  if(self.var_3ad9cec860d7aaa) {
    self[[self.var_3ad9cec860d7aaa]](self.var_c7dc16398800176e);
  } else if(self.empclearcallback) {
    self[[self.empclearcallback]](self.var_c7dc16398800176e);
  }

  self.ksempd = undefined;
  self.var_c7dc16398800176e = undefined;
}

function function_b93b3b95d11cddaf() {
  wait 5;
  audio_utility::snd_transient_unload("kls_jup_emp");
}