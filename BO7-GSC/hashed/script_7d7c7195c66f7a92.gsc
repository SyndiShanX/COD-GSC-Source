/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7d7c7195c66f7a92.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\scene;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_tracking;
#using scripts\mp\playerlogic;

#namespace chopper_door_gunner;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(getxhash("chopper_door_gunner"), &chopper_door_gunner_init);
  utility::registersharedfunc("chopper_door_gunner", #"hash_f4b061f9d47c36d6", &function_a6f404d59c4e1996);
  utility::registersharedfunc("chopper_door_gunner", #"flyaway", &function_de7dbdb498cc48e0);
  level callback::add(#"hash_55cb5a4d1562cd4d", &function_8f52d024c85d9bf7);
}

function chopper_door_gunner_init() {
  namespace_9d8e359c3b1041e5::registerkillstreaksharedfunc("chopper_door_gunner", &function_878c11e618fb1252);
  bundle = level.streakglobals.streakbundles["chopper_door_gunner"];
  assert(isDefined(bundle));
  assert(isDefined(bundle.deployweaponname));
  level.var_766b5edcff5e6857 = spawnStruct();
  level.var_766b5edcff5e6857.deployweaponname = bundle.deployweaponname;
  level.var_766b5edcff5e6857.vehicleinfo = bundle.deployedvehicle;
  level.var_766b5edcff5e6857.totalduration = bundle.var_4cc69b3ae75791b4;
  level.var_766b5edcff5e6857.lightdamagepercent = bundle.var_3076079216285900;
  level.var_766b5edcff5e6857.mediumdamagepercent = bundle.var_8abc814fcbee8055;
  level.var_766b5edcff5e6857.heavydamagepercent = bundle.var_13799a7160f58ca5;
  level.var_766b5edcff5e6857.playermodel = bundle.var_f6ad09861c217c48;
  level.var_766b5edcff5e6857.var_766f4b5c1ae14600 = bundle.var_766f4b5c1ae14600;
  level.var_766b5edcff5e6857.var_ea75c47159152b52 = bundle.var_ea75c47159152b52;
  level.var_766b5edcff5e6857.choppers = [];
  assert(level.var_766b5edcff5e6857.lightdamagepercent > level.var_766b5edcff5e6857.mediumdamagepercent);
  assert(level.var_766b5edcff5e6857.mediumdamagepercent > level.var_766b5edcff5e6857.heavydamagepercent);
  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("chopper_door_gunner", bundle.var_766f4b5c1ae14600, #"oneshot");
  namespace_9d8e359c3b1041e5::registervisibilityomnvarforkillstreaksharedfunc("chopper_door_gunner", "on", 19);

  setdevdvar(@ "hash_1cdf27df86cea89e", 0);
  setdevdvar(@ "hash_e4ca3c6a2f7549a8", 0);
  setdevdvar(@ "hash_1799d091a02d33be", 0);
  setdevdvar(@ "hash_82fadd8d0868f19b", 0);
  setdevdvar(@ "hash_7a86934e1a533000", 0);
  setdevdvar(@ "hash_7147dc0fd1627607", 0);

  utility::flag_set("chopper_shared_initialized");
  utility::callsharedfunc(#"chopper_door_gunner", #"init");
}

function function_878c11e618fb1252(streakinfo, var_d0a9a35fe849ba5a) {
  owner = self;
  level endon(#"game_ended");
  owner endon(#"disconnect");
  owner.var_358f8c0520f39fc2 = undefined;

  if(!isDefined(streakinfo)) {
    streakinfo = namespace_9d8e359c3b1041e5::createstreakinfosharedfunc("chopper_door_gunner", owner);
  }

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  val::set("chopper_door_gunner", "killstreaks", 0);

  if(utility::issharedfuncdefined(#"killstreak", #"hash_1d6c9ff7a5dbeb7d")) {
    thread utility::callsharedfunc(#"killstreak", #"hash_1d6c9ff7a5dbeb7d", streakinfo);
  }

  deployresult = namespace_9d8e359c3b1041e5::streakdeploy_doweapontabletdeploysharedfunc(streakinfo, &function_a4846f87cc76b3ee, streakinfo.weaponswitchendedcallback, undefined, &function_4b6b05c8d67db060, level.var_766b5edcff5e6857.deployweaponname);

  if(!deployresult) {
    val::reset_all("chopper_door_gunner");
    val::reset_all("chopper_door_gunner_delay");
    return false;
  }

  owner function_21e5fddf66a91fad(1);

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      val::reset_all("chopper_door_gunner");
      streakinfo notify(#"killstreak_finished_with_deploy_weapon");
      return false;
    }
  }

  owner disablephysicaldepthoffieldscripting();
  owner namespace_9d8e359c3b1041e5::freezecontrolssharedfunc(1);
  veh = owner function_61c1ef5cc77ab171(streakinfo, owner, var_d0a9a35fe849ba5a);

  if(!isDefined(veh)) {
    owner namespace_9d8e359c3b1041e5::freezecontrolssharedfunc(0);
    val::reset_all("chopper_door_gunner");
    streakinfo notify(#"killstreak_finished_with_deploy_weapon");
    level callback::callback(#"killstreak_finish_use", {
      #streakinfo: streakinfo
    });
    return false;
  }

  if(isDefined(level.var_f937837a8308d7a3)) {
    level thread[[level.var_f937837a8308d7a3]](veh);
  }

  owner.streakinfo = streakinfo;
  owner thread utility::callsharedfunc(#"killstreak", #"hash_bf0d4876dd42e072", veh);
  bundle = level.streakglobals.streakbundles["chopper_door_gunner"];
  veh thread namespace_9d8e359c3b1041e5::killstreak_registerminimapinfosharedfunc(bundle, #"chopper_door_gunner");
  owner thread function_18504314e1422e2d(veh, owner, isDefined(var_d0a9a35fe849ba5a) && istrue(var_d0a9a35fe849ba5a.var_e2eb1e387b402705));
  veh thread function_8a0e5e0f78420de4(veh, owner, streakinfo);

  if(!streakinfo.issp) {
    veh thread function_6d0425a2752f1d6c(veh, owner);
  }

  veh thread function_de8d5bc8cc011ca1(veh, owner);
  veh thread function_5fbda29e0a3e5cab(veh);
  veh thread function_76924cf9e3f462f7(owner);
  owner setclientomnvar("ui_killstreak_health", 1);
  namespace_9d8e359c3b1041e5::function_f6af4ffa6dbb4645("chopper_door_gunner", "on");
  killstreak_shared::function_9fc2f7ee10890d99("chopper_door_gunner");

  if(!streakinfo.disablemarker) {
    params = {
      #hideoverlaytargetmarkerfriendly: bundle.hideoverlaytargetmarkerfriendly
    };
    owner killstreak_shared::killstreak_assigntargetmarkers(params);
    owner thread function_41fef1c994f93902(veh);
  }

  owner thread utility::callsharedfunc(#"killstreak", #"hash_ebf03489dd02b19b");

  veh thread function_50fcc4a4d52940f3(veh, owner);

  if(utility::issharedfuncdefined(#"hud", #"teamplayercardsplash")) {
    self thread[[utility::getsharedfunc(#"hud", #"teamplayercardsplash")]]("used_" + "chopper_door_gunner", self);
  }

  owner namespace_9d8e359c3b1041e5::freezecontrolssharedfunc(0);
  veh vehicle_damage::set_can_damage(1);

  if(isDefined(self)) {
    var_c2ecf940026626e0 = level.sharedfuncs[#"killstreak"][#"hash_1fa18935c88e6b0c"];

    if(isDefined(var_c2ecf940026626e0)) {
      self[[var_c2ecf940026626e0]](level.var_766b5edcff5e6857.var_766f4b5c1ae14600);
    }
  }

  return true;
}

function function_41fef1c994f93902(veh) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  veh endon(#"death");
  veh endon(#"player_exit_vehicle");
  veh endon(#"hash_ccef004f184066ff");
  var_4565558cb4444c1e = ["chopper_door_gunner", "airdrop_escort", "missile_turret", "hellstorm_missile", "airdrop"];
  killstreak_shared::function_505d16f50dee75d2(var_4565558cb4444c1e);
}

function function_95f7ae6fbe33631a(veh) {
  veh function_1caa9fac9d599b41(veh);
}

function private function_76924cf9e3f462f7(owner) {
  self endon(#"death");
  self endon(#"player_exit_vehicle");
  level endon(#"game_ended");
  self.lifetimeendtime = int(level.var_766b5edcff5e6857.totalduration * 1000 + gettime());
  timepassed = 0;

  while(timepassed < level.var_766b5edcff5e6857.totalduration && isDefined(owner)) {
    timepassed += level.framedurationseconds;
    owner setclientomnvar("ui_killstreak_lifetime", 1 - timepassed / level.var_766b5edcff5e6857.totalduration);
    waitframe();
  }
}

function private function_5fbda29e0a3e5cab(veh) {
  veh endon(#"death");
  level waittill(#"hash_fa0cfbee663b705f");
  veh function_1caa9fac9d599b41(veh);
  waitframe();
  veh thread function_6f122b09847f6f77();
}

function private function_8f52d024c85d9bf7(params) {
  params.streakinfo endon(#"hash_634d3e8a99567f9d");
  self endon(#"disconnect");

  if(!isDefined(self.veh)) {
    return;
  }

  if(isDefined(level.var_766b5edcff5e6857.choppers[self.veh getentitynumber()].sceneplaying)) {
    return;
  }

  namespace_9d8e359c3b1041e5::function_f6af4ffa6dbb4645("chopper_door_gunner", "off");
  thread utility::callsharedfunc(#"killstreak", #"hash_63f802e00dc24246");
}

function private function_2ecd97c1e30ea9a9(data) {
  setDvar(@ "hash_1799d091a02d33be", 0);

  veh = data.victim;

  if(!isDefined(veh)) {
    return;
  }

  veh vehicle_damage::set_can_damage(0);
  veh notify(#"hash_ccef004f184066ff");

  if(isDefined(level.var_766b5edcff5e6857.choppers[veh getentitynumber()].sceneplaying)) {
    return;
  }

  if(utility::issharedfuncdefined(#"flare_system", #"hash_58a53f4881a5cfa7")) {
    veh[[utility::getsharedfunc(#"flare_system", #"hash_58a53f4881a5cfa7")]](0);
  }

  if(isDefined(veh.gunnerent)) {
    veh.gunnerent unlink();
    veh.gunnerent thread function_b6cd77ff2272f18a(0);
    veh.gunnerent = undefined;
  }

  owner = veh.owner;
  var_3efd06669258de5b = undefined;

  if(isDefined(veh.driver)) {
    if(isDefined(level.var_766b5edcff5e6857.choppers[veh getentitynumber()])) {
      var_3efd06669258de5b = function_a39623f12a2b8462(veh.var_1a841c7961778400);
    }
  }

  if(isDefined(var_3efd06669258de5b)) {
    sceneroot = utility::spawn_model("tag_origin", veh.origin, veh.angles);
    sceneroot scene::set_scriptbundle(var_3efd06669258de5b);
    sceneroot linkTo(veh, "tag_origin");
    scene::add_scene_func(sceneroot.script_scenescriptbundle, &function_608134c640bb7378, "callback_play");
    scene::add_scene_func(sceneroot.script_scenescriptbundle, &function_e351fc3416ae83c9, "callback_done");
    sceneroot.veh = veh;
    vehanim = sceneroot scene::function_d0df7c35d793d179("flying_chopper_door_gunner", 0);
    var_97b555a9332e878c = 0;
    veh animScripted("", veh.origin, veh.angles, vehanim[0], undefined, undefined, 0, 1, undefined, undefined, undefined, undefined, undefined, undefined, var_97b555a9332e878c);
    sceneroot thread scene::play([owner, veh.pilotent, veh.var_fd454312254c8a23]);
    veh.scene_root = sceneroot;
    shouldsnap = 0;
    veh setturrettargetlocalangles((0, 0, 0), veh.turretindex, shouldsnap);
    function_b85bceafb1ae15d(veh);
  } else {
    function_6ca9e4294ad9d437(veh);
  }

  return 0;
}

function function_70aa70c82982cb7e(veh, streakinfo) {
  veh function_1caa9fac9d599b41(veh);
  veh function_472d568e5ab61ba0(veh, streakinfo);
}

function private function_6ca9e4294ad9d437(veh) {
  veh function_1caa9fac9d599b41(veh);
  waitframe();
  veh.owner utility::callsharedfunc(#"killstreak", #"playkillstreaktacomdialog", veh.streakinfo, undefined, #"destroyed", 1);
  veh.deathexplosion function_384cff529040c2db(veh);
  veh function_6f122b09847f6f77();
}

function private function_608134c640bb7378() {
  veh = self.veh;
  veh endon(#"death");
  veh endon(#"player_exit_vehicle");
  function_c471e90741ee7005();
  wait 1.75;
  var_c30c982f32a6d46b = veh.var_1a841c7961778400 ? #"right_destroyed" : #"left_destroyed";
  veh.owner thread namespace_9d8e359c3b1041e5::playkillstreaktacomdialogsharedfunc(veh.streakinfo, undefined, var_c30c982f32a6d46b, 1);
  level waittill(#"hash_7869a61cb6ebd9a8");

  if(isDefined(veh) && isalive(veh.owner)) {
    veh.owner stopsoundchannel("voice_radio_2d");
  }
}

function private function_e351fc3416ae83c9() {
  sceneroot = self;
  veh = sceneroot.veh;
  level.var_766b5edcff5e6857.choppers[veh getentitynumber()].sceneplaying = undefined;

  if(veh.health > 0) {
    veh setturretscriptcontrolled(0, veh.turretindex);
  }

  function_6ca9e4294ad9d437(veh);
  veh.owner namespace_9d8e359c3b1041e5::freezecontrolssharedfunc(0);
}

function private function_725d82a818c26fee(veh) {
  owner = veh.owner;
  var_fd09c6727402315b = level.var_766b5edcff5e6857.choppers[veh getentitynumber()].var_fd09c6727402315b;
  var_e18b395d8335f600 = getEnt(var_fd09c6727402315b, #targetname);

  if(isDefined(veh.var_d0a9a35fe849ba5a)) {
    var_e18b395d8335f600 = veh.var_d0a9a35fe849ba5a;
  }

  utility::callsharedfunc("chopper_door_gunner", #"hash_f4b061f9d47c36d6", veh, var_e18b395d8335f600);
  veh.driver = owner;
  veh.ispiloted = 1;
  playerangles = owner getplayerangles();
  yaw = playerangles[1];
  roll = playerangles[2];

  if(var_e18b395d8335f600.var_e2eb1e387b402705) {
    yaw = veh.angles[1];
  }

  owner usevehicle(veh, veh.gunnerseat);
  newangles = (15, yaw, roll);
  owner setplayerangles(newangles);
  veh.controlslinked = 1;
  veh namespace_9d8e359c3b1041e5::registersentientsharedfunc("Killstreak_Air", owner);
  vehicle_tracking::register_instance(veh, owner, owner.team);
  veh thread function_279f39ca9e8da21b(veh);
  veh setscriptablepartstate(#"ambientlightleft", #"on");
  veh setscriptablepartstate(#"ambientlightright", #"on");
  veh setscriptablepartstate(#"ambientvfxleft", #"on");
  veh setscriptablepartstate(#"ambientvfxright", #"on");
  veh setscriptablepartstate(#"vehiclelights", #"on");
}

function private function_8580ad0be9f9d2b4(veh) {
  veh function_6c77c725fc188ca6();
}

function private function_55b9ede36c1be075() {
  sceneroot = self;
  veh = sceneroot.veh;
  level.var_766b5edcff5e6857.choppers[veh getentitynumber()].sceneplaying = undefined;
  var_38f66933e2959bfc = veh getturretworldangles(veh.turretindex);
  veh.owner setplayerangles(var_38f66933e2959bfc);
  veh setturretscriptcontrolled(0, veh.turretindex);
  bundle = level.streakglobals.streakbundles["chopper_door_gunner"];
  gamescene = bundle.var_de1e1464ef0ab4e8;

  if(isDefined(gamescene)) {
    if(utility::issharedfuncdefined("chopper_door_gunner", #"hash_c44e13c75d2a5c1c")) {
      sceneroot[[utility::getsharedfunc("chopper_door_gunner", #"hash_c44e13c75d2a5c1c")]](gamescene);
    }
  }

  veh function_eb88c4e66edbc855("path", "advanceOnStart", 0);
  veh function_eb88c4e66edbc855("path", "canUpdateAngles", 1);
  veh function_eb88c4e66edbc855("path", "canUpdatePathTangent", 1);
  function_8580ad0be9f9d2b4(veh);

  if(utility::issharedfuncdefined(#"flare_system", #"hash_58a53f4881a5cfa7")) {
    veh[[utility::getsharedfunc(#"flare_system", #"hash_58a53f4881a5cfa7")]](1);
  }

  veh.owner function_4936e2e9ac3c9825(1);
  veh.owner namespace_9d8e359c3b1041e5::freezecontrolssharedfunc(0);
}

function private function_a39623f12a2b8462(var_c1cacb66f9b8849) {
  bundle = level.streakglobals.streakbundles["chopper_door_gunner"];
  return var_c1cacb66f9b8849 ? bundle.var_c426121cec644be9 : bundle.var_a1d377e9f90b1503;
}

function private function_58bfdda610955bd6(var_c1cacb66f9b8849) {
  bundle = level.streakglobals.streakbundles["chopper_door_gunner"];
  return var_c1cacb66f9b8849 ? bundle.var_615c7bc972cf17ad : bundle.var_9d14a068cb31a34f;
}

function private function_62ced82bcdfbe732(data) {
  attacker = data.attacker;
  objweapon = data.objweapon;
  meansofdeath = data.meansofdeath;
  type = data.meansofdeath;
  modifieddamage = data.damage;

  if(level.var_deb9d2b3de25799b && utility::issharedfuncdefined(#"killstreak", #"getmodifieddamageusingdamagetuning")) {
    bundle = level.streakglobals.streakbundles["chopper_door_gunner"];
    modifieddamage = self[[utility::getsharedfunc(#"killstreak", #"getmodifieddamageusingdamagetuning")]](attacker, objweapon, type, modifieddamage, self.maxhealth, bundle.var_20cb8f4e47f3353e, data);
  } else if(utility::issharedfuncdefined(#"killstreak", #"getmodifiedantikillstreakdamage")) {
    modifieddamage = self[[utility::getsharedfunc(#"killstreak", #"getmodifiedantikillstreakdamage")]](attacker, objweapon, meansofdeath, modifieddamage, self.maxhealth, 1, 1, 1);
  }

  data.damage = modifieddamage;
  currenthealth = data.victim.health - modifieddamage;
  healthpercent = 100 * currenthealth / data.victim.maxhealth;
  veh = data.victim;

  if(healthpercent < level.var_766b5edcff5e6857.heavydamagepercent) {
    veh setscriptablepartstate(#"damageheavy", #"on");
  } else if(healthpercent < level.var_766b5edcff5e6857.mediumdamagepercent) {
    veh setscriptablepartstate(#"damagemedium", #"on");
  } else if(healthpercent < level.var_766b5edcff5e6857.lightdamagepercent) {
    veh setscriptablepartstate(#"damagelight", #"on");
  }

  self.owner setclientomnvar("ui_killstreak_health", healthpercent / 100);
  return true;
}

function private function_a4846f87cc76b3ee(streakinfo) {
  return true;
}

function private function_4b6b05c8d67db060(streakinfo) {
  self notify(#"finished_deploy_weapon");
}

function private function_57df7491512e4034() {
  sceneroot = self;
  ownerplayer = undefined;
  gunner1p = undefined;
  gunner3p = undefined;

  foreach(s_object in sceneroot.scenedata.sceneobjectdata) {
    if(isPlayer(s_object.entity)) {
      ownerplayer = s_object.entity;
      continue;
    }

    if(isDefined(s_object.entity) && s_object.entity.animname == "Gunner1p") {
      gunner1p = s_object.entity;
      continue;
    }

    if(isDefined(s_object.entity) && s_object.entity.animname == "Gunner3p") {
      gunner3p = s_object.entity;
    }
  }

  assert(isDefined(ownerplayer));
  assert(isDefined(gunner1p));
  assert(isDefined(gunner3p));

  foreach(player in level.players) {
    if(player == ownerplayer) {
      gunner3p hidefromplayer(player);
      continue;
    }

    gunner1p hidefromplayer(player);
  }

  if(!sceneroot.veh.streakinfo.disablemarker) {
    ownerplayer function_4192c41b0e4096b2(gunner3p);
  }
}

function private function_4487e1ce078c5040(veh) {
  return veh.var_1a841c7961778400 ? 1 : 2;
}

function private function_fe442d6de43bf56d(veh) {
  sceneroot = self;

  foreach(sceneobjectdata in sceneroot.scenedata.sceneobjectdata) {
    alignmentinfo = sceneobjectdata.alignmentinfo;

    if(!isDefined(alignmentinfo)) {
      continue;
    }

    if(alignmentinfo.aligntarget === "flying_chopper_door_gunner") {
      alignmentinfo.alignent = veh;
    }
  }
}

function private function_c471e90741ee7005() {
  sceneroot = self;
  sceneroot function_57df7491512e4034();
  veh = sceneroot.veh;
  assert(!isDefined(level.var_766b5edcff5e6857.choppers[veh getentitynumber()].sceneplaying));
  level.var_766b5edcff5e6857.choppers[veh getentitynumber()].sceneplaying = sceneroot;
  veh setturretscriptcontrolled(1, veh.turretindex);
  sceneroot function_fe442d6de43bf56d(veh);
  veh.owner namespace_9d8e359c3b1041e5::freezecontrolssharedfunc(1);
}

function private function_61c1ef5cc77ab171(streakinfo, owner, var_d0a9a35fe849ba5a) {
  if(!vehicle_tracking::reserve_vehicle()) {
    owner namespace_9d8e359c3b1041e5::showerrormessagesharedfunc(%"killstreaks/too_many_vehicles");
    return;
  }

  vehicle_tracking::function_4f76f5b4541acef1();
  var_435a53c33576e96d = ["chopper_door_gunner_path_start_1", "chopper_door_gunner_path_start_2"];
  var_fd09c6727402315b = undefined;

  if(utility::issharedfuncdefined(#"killstreak", #"hash_1dbff477d74da9bf")) {
    [var_e18b395d8335f600, var_fd09c6727402315b] = utility::callsharedfunc(#"killstreak", #"hash_1dbff477d74da9bf", var_435a53c33576e96d);
  }

  if(!isDefined(var_e18b395d8335f600)) {
    foreach(chopperdata in level.var_766b5edcff5e6857.choppers) {
      if(isDefined(chopperdata.veh.driver)) {
        var_435a53c33576e96d = arrayremove(var_435a53c33576e96d, chopperdata.var_fd09c6727402315b);
      }
    }

    assert(var_435a53c33576e96d.size != 0);

    if(var_435a53c33576e96d.size == 0) {
      return;
    }

    while(var_435a53c33576e96d.size > 0) {
      var_fd09c6727402315b = utility::array_random(var_435a53c33576e96d);
      var_e18b395d8335f600 = getEnt(var_fd09c6727402315b, #targetname);

      if(isDefined(var_e18b395d8335f600)) {
        break;
      }

      var_435a53c33576e96d = arrayremove(var_435a53c33576e96d, var_fd09c6727402315b);
    }
  }

  if(!isDefined(var_e18b395d8335f600)) {
    var_fd09c6727402315b = "chopper_door_gunner_path_start_1";
  }

  path = getdvarint(@ "hash_82fadd8d0868f19b", 0);

  if(path != 0) {
    if(path == 1) {
      var_fd09c6727402315b = "<dev string:x24>";
    } else if(path == 2) {
      var_fd09c6727402315b = "<dev string:x45>";
    }

    var_e18b395d8335f600 = getEnt(var_fd09c6727402315b, #targetname);
    setdevdvar(@ "hash_82fadd8d0868f19b", 0);
  }

  if(isDefined(var_d0a9a35fe849ba5a)) {
    var_e18b395d8335f600 = var_d0a9a35fe849ba5a;
  }

  if(!isDefined(var_e18b395d8335f600)) {
    var_e18b395d8335f600 = spawnStruct();
    var_33052bb6811001c0 = 1;
    var_e18b395d8335f600.targetname = var_fd09c6727402315b;
  }

  if(getdvarint(@ "hash_1cdf27df86cea89e", 0) != 0) {
    var_33052bb6811001c0 = 1;
  }

  spawndata = spawnStruct();

  if(isDefined(var_e18b395d8335f600)) {
    if(isDefined(var_e18b395d8335f600.angles)) {
      spawndata.angles = var_e18b395d8335f600.angles;
    }

    if(isDefined(var_e18b395d8335f600.origin)) {
      spawndata.origin = var_e18b395d8335f600.origin;
    }

    if(isDefined(var_e18b395d8335f600.targetname)) {
      spawndata.targetname = var_e18b395d8335f600.targetname;

      if(var_33052bb6811001c0) {
        spawndata.targetname = var_fd09c6727402315b;
      }
    }

    if(isDefined(var_e18b395d8335f600.vehicletype)) {
      spawndata.vehicletype = var_e18b395d8335f600.vehicletype;
    }
  }

  if(!isDefined(spawndata.angles) || var_33052bb6811001c0) {
    if(var_e18b395d8335f600.targetname == "chopper_door_gunner_path_start_2") {
      spawndata.angles = owner.angles + (0, -90, 0);
    } else {
      spawndata.angles = owner.angles + (0, 90, 0);
    }
  }

  if(!isDefined(spawndata.origin) || var_33052bb6811001c0) {
    offsetposition = anglesToForward(owner.angles) * 150;
    offsetposition += anglestoright(owner.angles) * 50;
    offsetposition += (0, 0, 150);
    spawndata.origin = owner.origin + offsetposition;
  }

  if(!isDefined(spawndata.targetname)) {
    spawndata.targetname = "chopper_door_gunner_path_start";
  }

  if(!isDefined(spawndata.vehicletype)) {
    spawndata.vehicletype = "veh_chopper_door_gunner";
  }

  veh = vehicle_tracking::spawn_vehicle(spawndata);

  if(!isDefined(veh)) {
    return;
  }

  veh.targetname = "flying_chopper_door_gunner";
  veh.streakinfo = streakinfo;
  veh.streakinfo.var_bbd40c52f0758e34 = 1;
  veh.superfaction = namespace_9d8e359c3b1041e5::getplayersuperfactionsharedfunc(owner);
  veh.team = owner.team;
  veh.vehiclename = "chopper";
  veh.owner = owner;
  veh.var_528c6a57b88db732 = var_33052bb6811001c0;
  veh.maxhealth = veh.health;
  veh.skipdeathnotify = 1;
  veh setvehicleteam(veh.team);

  if(var_33052bb6811001c0) {
    veh vehphys_forcekeyframedmotion();
  }

  if(isDefined(var_d0a9a35fe849ba5a)) {
    veh.var_d0a9a35fe849ba5a = var_d0a9a35fe849ba5a;
  }

  veh _setupdamagefunctionality(streakinfo.streakname);
  veh vehicle_damage::set_can_damage(0);
  bundle = level.streakglobals.streakbundles[streakinfo.streakname];

  if(utility::issharedfuncdefined(#"killstreak", #"addtoactivekillstreaklist")) {
    veh[[utility::getsharedfunc(#"killstreak", #"addtoactivekillstreaklist")]](streakinfo.streakname, "Killstreak_Air", owner, 0, bundle.headicon_enable, 100);
  }

  if(!owner.var_23003f8cb6b4e1ae && utility::issharedfuncdefined(#"flare_system", #"defender_init")) {
    veh[[utility::getsharedfunc(#"flare_system", #"defender_init")]](4, 15, 10, 0);
  }

  if(isDefined(var_d0a9a35fe849ba5a)) {
    veh.var_1a841c7961778400 = istrue(var_d0a9a35fe849ba5a.isclockwise);
  } else if(isDefined(var_e18b395d8335f600.script_label)) {
    veh.var_1a841c7961778400 = var_e18b395d8335f600.script_label == "clockwise";
  } else {
    veh.var_1a841c7961778400 = var_fd09c6727402315b == "chopper_door_gunner_path_start_1";
  }

  veh.gunnerseat = function_5d51a92d4f88e608(veh, 10, 11);
  veh.turretindex = function_4487e1ce078c5040(veh);
  veh setotherent(owner);
  level.var_766b5edcff5e6857.choppers[veh getentitynumber()] = {
    #veh: veh, #var_fd09c6727402315b: var_fd09c6727402315b
  };
  var_90cd804f04b29c03 = function_58bfdda610955bd6(veh.var_1a841c7961778400);
  function_725d82a818c26fee(veh);

  if(isDefined(var_90cd804f04b29c03) && isDefined(level.ismp)) {
    sceneroot = utility::spawn_model("tag_origin", veh.origin, veh.angles);
    sceneroot scene::set_scriptbundle(var_90cd804f04b29c03);
    sceneroot linkTo(veh, "tag_origin");
    scene::add_scene_func(sceneroot.script_scenescriptbundle, &function_c471e90741ee7005, "callback_play");
    scene::add_scene_func(sceneroot.script_scenescriptbundle, &function_55b9ede36c1be075, "callback_done");
    sceneroot.veh = veh;
    vehanim = sceneroot scene::function_d0df7c35d793d179("flying_chopper_door_gunner", 0);
    var_97b555a9332e878c = 0;
    veh animScripted("", veh.origin, veh.angles, vehanim[0], undefined, undefined, 0, 1, undefined, undefined, undefined, undefined, undefined, undefined, var_97b555a9332e878c);
    veh.owner function_4936e2e9ac3c9825(0);
    sceneroot thread scene::play([owner]);
    veh.scene_root = sceneroot;
    shouldsnap = 1;
    veh setturrettargetlocalangles((15, 0, 0), veh.turretindex, shouldsnap);
  } else {
    function_8580ad0be9f9d2b4(veh);

    if(utility::issharedfuncdefined("chopper_door_gunner", #"setuppilots")) {
      [[utility::getsharedfunc("chopper_door_gunner", #"setuppilots")]](veh);
    }
  }

  veh function_69cd52d64c05f19d();
  return veh;
}

function private _setupdamagefunctionality(streakname) {
  scorepopup = "destroyed_" + streakname;
  vodestroyed = "destroyed_" + streakname;
  destroyedsplash = "callout_destroyed_" + streakname;
  premoddamagecallback = &function_62ced82bcdfbe732;
  deathcallback = &function_2ecd97c1e30ea9a9;
  namespace_9d8e359c3b1041e5::killstreak_setupvehicledamagefunctionalitysharedfunc(streakname, self, scorepopup, vodestroyed, destroyedsplash, undefined, undefined, premoddamagecallback, undefined, deathcallback);
  vehicle_tracking::register_instance(self, self.owner, self.owner.team);
}

function private function_6c77c725fc188ca6() {
  veh = self;

  if(isDefined(veh)) {
    veh.gunnerent = spawn("script_model", (0, 0, 0));

    if(isDefined(veh.gunnerent)) {
      veh.gunnerent setModel(level.var_766b5edcff5e6857.playermodel);

      if(getdvarint(@ "hash_8675efc6943f087f", 0) != 0) {
        veh.gunnerent.var_9e31de8d177e5d6 = 1;
        entnum = veh.gunnerent getentitynumber();
        cmd = "<dev string:x66>" + entnum + "<dev string:x80>" + entnum;
        adddebugcommand(cmd + "<dev string:x9a>");
      }

      veh.gunnertag = function_5d51a92d4f88e608(veh, "tag_gunner1", "tag_gunner2");
      veh.gunnerent linkTo(veh, veh.gunnertag, (0, 0, 0), (0, 0, 0));
      veh.gunnerent setscriptablepartstate(#"mainpart", #"aim");
      veh.gunnerent function_94058260469a28ee(veh, veh.gunnerseat);
      var_167eef1770960f67 = 0;

      var_167eef1770960f67 = getdvarint(@ "hash_7f018be707599194", 0);

      if(!var_167eef1770960f67) {
        veh.gunnerent hidefromplayer(veh.owner);
      }

      if(!veh.streakinfo.disablemarker) {
        veh.owner function_4192c41b0e4096b2(veh.gunnerent);
      }
    }
  }
}

function private function_5d51a92d4f88e608(veh, first, second) {
  if(veh.var_1a841c7961778400) {
    return first;
  }

  return second;
}

function private function_279f39ca9e8da21b(veh) {
  while(isDefined(veh)) {
    veh waittill(#"reached_node", index);
    speed = veh.var_e21ba97ae07aeb59[index];

    if(isDefined(speed)) {
      veh function_eb88c4e66edbc855("path", "targetSpeed", speed);
    }
  }
}

function private function_a6f404d59c4e1996(veh, var_e18b395d8335f600, sceneplayed) {
  sceneplayed = undefined;

  if(veh.var_528c6a57b88db732) {
    return;
  }

  currnode = var_e18b395d8335f600;
  nodepoints = [];
  nodetimes = [];
  var_e21ba97ae07aeb59 = [];
  i = 0;

  while(isDefined(currnode.target)) {
    nextnode = getvehiclenode(currnode.target, #targetname);
    nodepoints[i] = nextnode.origin;

    if(utility::issharedfuncdefined(#"killstreak", #"hash_bc2f1151d0ac8c8e")) {
      nodepoints[i] = utility::callsharedfunc(#"killstreak", #"hash_bc2f1151d0ac8c8e", currnode.target, nextnode.origin);
    }

    nodetimes[i] = 10;
    var_e21ba97ae07aeb59[i] = nextnode.speed;
    i += 1;
    currnode = nextnode;
  }

  var_1f3f0477df65bc90 = 0;
  veh function_afa72b87a1e99531(nodepoints, nodetimes, var_e21ba97ae07aeb59, var_1f3f0477df65bc90);
}

function private function_afa72b87a1e99531(nodepoints, nodetimes, var_e21ba97ae07aeb59, var_1f3f0477df65bc90) {
  veh = self;
  veh.var_e21ba97ae07aeb59 = var_e21ba97ae07aeb59;
  looping = 0;

  if(utility::issharedfuncdefined(#"killstreak", #"hash_2da272eb40285cf")) {
    looping = utility::callsharedfunc(#"killstreak", #"hash_2da272eb40285cf", undefined);
  }

  var_edc33deb7dbc3af = function_53253e8ea222ed60(nodepoints, nodetimes, looping);

  if(!veh hascomponent("c2p")) {
    veh addcomponent("c2p");
  }

  if(!veh hascomponent("path")) {
    veh addcomponent("path");
  }

  if(!var_1f3f0477df65bc90) {
    veh function_eb88c4e66edbc855("path", "advanceOnStart", 1);
    veh function_eb88c4e66edbc855("path", "canUpdateAngles", 0);
    veh function_eb88c4e66edbc855("path", "canUpdatePathTangent", 0);
  }

  veh function_eb88c4e66edbc855("path", "yawHelper", 0);
  veh function_eb88c4e66edbc855("path", "useManualSpeed", 1);
  veh function_eb88c4e66edbc855("path", "instantaneousSpeed", veh.var_e21ba97ae07aeb59[0]);
  veh function_eb88c4e66edbc855("path", "catmullRomId", var_edc33deb7dbc3af);
}

function private function_b5a5fd10ed4cd7ea() {
  if(getdvarint(@ "hash_7a86934e1a533000", 0) != 0) {
    return false;
  }

  return true;
}

function private function_b85bceafb1ae15d(veh) {
  if(veh.var_528c6a57b88db732) {
    return;
  }

  var_8e89fd4a70031c43 = veh.var_1a841c7961778400 ? "chopper_door_gunner_node_death_1_start" : "chopper_door_gunner_node_death_2_start";
  var_aaadfa6fac73ff5d = getvehiclenode(var_8e89fd4a70031c43, #targetname);

  if(!isDefined(var_aaadfa6fac73ff5d)) {
    return;
  }

  if(!isDefined(var_aaadfa6fac73ff5d.target)) {
    return;
  }

  var_f795a9bb5fa53411 = getvehiclenode(var_aaadfa6fac73ff5d.target, #targetname);

  if(!isDefined(var_f795a9bb5fa53411)) {
    return;
  }

  var_e928a605ff7679f1 = utility::mph_to_ips(veh vehicle_getspeed());
  splinedir = var_f795a9bb5fa53411.origin - var_aaadfa6fac73ff5d.origin;
  splineangles = vectortoangles(splinedir);
  yawdiff = veh.angles[1] - splineangles[1];
  var_bdc16de26d3dbc5a = (0, 1, 0);
  var_4e18e7dee7dec5f8 = vectortoangles(var_bdc16de26d3dbc5a);
  var_451ea37b0ee89b9f = var_4e18e7dee7dec5f8[1] - splineangles[1];
  var_87ec534b55b055f8 = [veh.origin];
  transformratio = var_e928a605ff7679f1 / utility::mph_to_ips(30);
  transformratio = transformratio >= 1 ? transformratio * 1 : transformratio / 1;
  nodepoints = [];
  nodetimes = [];
  var_e21ba97ae07aeb59 = [];
  i = 0;
  nodepoints[0] = veh.origin;
  nodetimes[0] = 10;
  var_e21ba97ae07aeb59[0] = var_e928a605ff7679f1;
  i = 1;

  for(currnode = var_aaadfa6fac73ff5d; isDefined(currnode.target); currnode = nextnode) {
    nextnode = getvehiclenode(currnode.target, #targetname);
    var_b71d8e50b7bf7417 = nextnode.origin - var_aaadfa6fac73ff5d.origin;

    if(function_b5a5fd10ed4cd7ea()) {
      var_87ec534b55b055f8[i] = veh.origin + rotatevector(var_b71d8e50b7bf7417, (0, yawdiff, 0));
      var_b71d8e50b7bf7417 = rotatevector(var_b71d8e50b7bf7417, (0, var_451ea37b0ee89b9f, 0));
      var_b71d8e50b7bf7417 = (var_b71d8e50b7bf7417[0], var_b71d8e50b7bf7417[1] * transformratio, var_b71d8e50b7bf7417[2]);
      var_b71d8e50b7bf7417 = rotatevector(var_b71d8e50b7bf7417, (0, var_451ea37b0ee89b9f * -1, 0));
    }

    nodepoints[i] = veh.origin + rotatevector(var_b71d8e50b7bf7417, (0, yawdiff, 0));
    nodetimes[i] = 10;
    var_e21ba97ae07aeb59[i] = nextnode.speed;
    i += 1;
  }

  if(getdvarint(@ "hash_7147dc0fd1627607", 0) != 0) {
    finalspline = function_53253e8ea222ed60(nodepoints, nodetimes);
    function_6aa2cd16d90970dc(finalspline, debug::get_color("<dev string:x9c>"), veh.scene_root scene::function_b3c7b792a7a154fa(0));
    spline_destroy(finalspline);

    if(function_b5a5fd10ed4cd7ea()) {
      originalspline = function_53253e8ea222ed60(var_87ec534b55b055f8, nodetimes);
      function_6aa2cd16d90970dc(originalspline, debug::get_color("<dev string:xa2>"), veh.scene_root scene::function_b3c7b792a7a154fa(0));
      spline_destroy(originalspline);
    }
  }

  var_1f3f0477df65bc90 = 1;
  veh function_afa72b87a1e99531(nodepoints, nodetimes, var_e21ba97ae07aeb59, var_1f3f0477df65bc90);
}

function private function_6f14128ca582d40c(veh) {
  lastposition = veh.origin;
  var_f1d0df94595a00fa = 0;

  while(isDefined(veh)) {
    inchestraveled = distance(veh.origin, lastposition);
    var_3f62669c2f2dee9d = inchestraveled / (gettime() - var_f1d0df94595a00fa) / 1000;
    speedmph = int(var_3f62669c2f2dee9d * 0.056818);
    lastposition = veh.origin;
    var_f1d0df94595a00fa = gettime();
    print3d(veh.origin + (0, 0, 100), speedmph, (0, 1, 0), 1, 25, 1, 1);
    waitframe();
  }
}

function private function_50fcc4a4d52940f3(veh, owner) {
  setDvar(@ "hash_1799d091a02d33be", 0);
  setDvar(@ "hash_e4ca3c6a2f7549a8", 0);
  setDvar(@ "hash_a19237957782f31b", 0);
  setDvar(@ "hash_a278c533d4fb083", 0);
  currdamagestate = 0;

  while(true) {
    if(!isDefined(veh)) {
      break;
    }

    var_1c47831ce1a0872d = getdvarint(@ "hash_a278c533d4fb083", 0);

    if(var_1c47831ce1a0872d) {
      setDvar(@ "hash_a278c533d4fb083", 0);
      function_568e3a0ff1d1697f(veh, owner);
    }

    var_caa5b5cc10091374 = getdvarint(@ "hash_1799d091a02d33be", 0);

    if(var_caa5b5cc10091374) {
      setDvar(@ "hash_1799d091a02d33be", 0);

      if(isDefined(veh)) {
        data = spawnStruct();
        data.victim = veh;
        function_2ecd97c1e30ea9a9(data);
      }
    }

    var_d043e32a73b02a4b = getdvarint(@ "hash_e4ca3c6a2f7549a8", 0);

    if(var_d043e32a73b02a4b) {
      setDvar(@ "hash_e4ca3c6a2f7549a8", 0);
      veh function_1caa9fac9d599b41(veh);
    }

    newdamagestate = getdvarint(@ "hash_a19237957782f31b", 0);

    if(newdamagestate != currdamagestate) {
      if(newdamagestate == 0) {
        veh setscriptablepartstate(#"damagelight", #"off");
        veh setscriptablepartstate(#"damagemedium", #"off");
        veh setscriptablepartstate(#"damageheavy", #"off");
      } else if(newdamagestate == 1) {
        veh setscriptablepartstate(#"damagelight", #"on");
      } else if(newdamagestate == 2) {
        veh setscriptablepartstate(#"damagemedium", #"on");
      } else if(newdamagestate == 3) {
        veh setscriptablepartstate(#"damageheavy", #"on");
      }

      currdamagestate = newdamagestate;
    }

    wait 1;
  }
}

function private function_568e3a0ff1d1697f(veh, owner) {
  if(utility::issharedfuncdefined(#"flare_system", #"hash_1101719e6ff74ce")) {
    if(veh[[utility::getsharedfunc(#"flare_system", #"hash_1101719e6ff74ce")]]()) {
      veh setscriptablepartstate(#"flares", #"off");
      waitframe();
      veh setscriptablepartstate(#"flares", #"deploy");
    }
  }

  function_8461b1e1af66babe(veh, owner);
  veh thread function_a95294d26847ad1b(veh, owner);
}

function private function_18504314e1422e2d(veh, owner, var_e2eb1e387b402705) {
  level endon(#"game_ended");
  owner endon(#"disconnect");
  owner.restoreangles = owner getplayerangles();
  veh setotherent(owner);
  owner painvisionoff();
  owner killstreak_shared::killstreak_savenvgstate();
  namespace_9d8e359c3b1041e5::addspawnviewersharedfunc(veh);
  veh setrotorsactive(1);

  if(utility::issharedfuncdefined(#"spawn", #"addspawninfluencer")) {
    influencer = [[utility::getsharedfunc(#"spawn", #"addspawninfluencer")]](#"killstreak_chopper_door_gunner_exposure", veh.origin, veh.team, owner, veh);
    influencer = [[utility::getsharedfunc(#"spawn", #"addspawninfluencer")]](#"killstreak_chopper_door_gunner_aim", veh.origin, veh.team, owner, owner);
  }
}

function private function_a95294d26847ad1b(veh, owner) {
  if(owner.var_23003f8cb6b4e1ae) {
    return;
  }

  wait int(15);
  function_8461b1e1af66babe(veh, owner);
}

function private function_8461b1e1af66babe(veh, owner) {
  if(owner.var_23003f8cb6b4e1ae) {
    return;
  }

  if(utility::issharedfuncdefined(#"flare_system", #"hash_aa84d9f6a2574574")) {
    if(veh[[utility::getsharedfunc(#"flare_system", #"hash_aa84d9f6a2574574")]]()) {
      owner setclientomnvar("ui_killstreak_flares_available", 1);
      return;
    }

    owner setclientomnvar("ui_killstreak_flares_available", 0);
  }
}

function private function_6d0425a2752f1d6c(veh, owner) {
  level endon(#"game_ended");
  owner endon(#"disconnect");
  veh endon(#"hash_ccef004f184066ff");
  var_6b491fb6a13d8690 = 0;
  owner.usepressed = 0;
  owner.toggleuse = 0;

  while(isDefined(veh)) {
    var_d7b49e968d9da977 = owner useButtonPressed();

    if(var_d7b49e968d9da977 || owner.toggleuse) {
      owner playerlogic::function_3765e79e200dd60f();
      timepassed = gettime() - var_6b491fb6a13d8690;
      owner setclientomnvar("ui_exit_progress", min(1, timepassed / 1000));

      if(timepassed >= 1000) {
        veh notify(#"hash_fb44cd088f1f78d7");
        break;
      }
    } else {
      owner.usepressed = 0;
      var_6b491fb6a13d8690 = gettime();
      owner setclientomnvar("ui_exit_progress", 0);
    }

    waitframe();
  }
}

function private function_de8d5bc8cc011ca1(veh, owner) {
  level endon(#"game_ended");
  owner endon(#"disconnect");
  veh endon(#"player_exit_vehicle");
  veh endon(#"hash_ccef004f184066ff");

  if(owner.var_23003f8cb6b4e1ae) {
    return;
  }

  owner notifyonplayercommand("inputReceivedFlares", "+smoke");

  while(true) {
    owner waittill(#"inputReceivedFlares");

    if(!isDefined(veh)) {
      break;
    }

    function_568e3a0ff1d1697f(veh, owner);
  }
}

function private function_c215c802a68e1c17() {
  self endon(#"hash_8b2bd9da0e884a07");
  self endon(#"reached_end_node");
  self endon(#"hash_fb44cd088f1f78d7");
  self endon(#"reached_dynamic_path_end");
  self.owner endon(#"disconnect");
  self.owner endon(#"joined_team");
  self.owner endon(#"joined_spectators");
  self.owner endon(#"last_stand_enter");
  self.owner endon(#"team_kill_punish");
  namespace_9d8e359c3b1041e5::function_4e560ec0be671ce3(level.var_766b5edcff5e6857.totalduration);
}

function private function_8a0e5e0f78420de4(veh, owner, streakinfo) {
  veh function_c215c802a68e1c17();
  veh function_1caa9fac9d599b41(veh);
  veh function_472d568e5ab61ba0(veh, streakinfo);
}

function private function_1caa9fac9d599b41(veh) {
  level endon(#"game_ended");

  if(!isDefined(veh.driver)) {
    return;
  }

  while(isDefined(veh.scene_root) && veh.scene_root scene::get_state() == "Playing") {
    waitframe();
  }

  veh.scene_root = undefined;
  owner = veh.driver;

  if(isDefined(veh) && isDefined(level.var_766b5edcff5e6857.choppers[veh getentitynumber()].sceneplaying)) {
    return;
  }

  if(!isDefined(owner)) {
    return;
  }

  owner.streakinfo = undefined;
  owner namespace_9d8e359c3b1041e5::freezecontrolssharedfunc(1);
  veh setotherent(undefined);
  veh.driver = undefined;
  veh.ispiloted = undefined;
  owner painvisionon();
  owner killstreak_shared::killstreak_restorenvgstate();
  namespace_9d8e359c3b1041e5::removespawnviewersharedfunc(veh);

  if(owner isvehicleactive()) {
    owner leavevehicle(0);
  }

  owner namespace_9d8e359c3b1041e5::freezecontrolssharedfunc(0);

  if(owner namespace_9d8e359c3b1041e5::isalivesharedfunc()) {
    level thread namespace_9d8e359c3b1041e5::restorekillstreakplayeranglessharedfunc(owner);
  }

  veh notify(#"player_exit_vehicle");
  veh.streakinfo notify(#"killstreak_finished_with_deploy_weapon");
  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: veh.streakinfo
  });
  owner val::set("chopper_door_gunner", "killstreaks", 1);
  owner namespace_9d8e359c3b1041e5::function_f6af4ffa6dbb4645("chopper_door_gunner", "off");
  owner killstreak_shared::function_76bbbe12ce816ed2();

  if(!veh.streakinfo.disablemarker) {
    owner killstreak_shared::function_b3302c4317df36c6();
  }

  owner thread utility::callsharedfunc(#"killstreak", #"hash_63f802e00dc24246", veh);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"flare_system"][#"hash_93285145eafb4db4"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    veh[[var_32dbca3143d9c4a5]](0);
  }
}

function private function_472d568e5ab61ba0(veh, streakinfo) {
  if(!isDefined(veh)) {
    return;
  }

  if(veh.var_528c6a57b88db732) {
    veh.var_528c6a57b88db732 = undefined;
    veh function_6f122b09847f6f77();
    return;
  }

  veh.var_b8aae568e66b4bc7 = 1;
  velocitynormal = vectorNormalize(veh vehicle_getvelocity());
  var_7fa68182f77c06a1 = (velocitynormal[0], velocitynormal[1], tan(5));
  targetposition = veh.origin + var_7fa68182f77c06a1 * 100000;
  utility::callsharedfunc("chopper_door_gunner", #"flyaway", veh, targetposition);
  endtimeflyaway = gettime() + utility::function_4b74c15943231980(streakinfo.flyawaytime ?? 60);
  startingposition = veh.origin;
  var_70132e7bd057c919 = gettime() + utility::function_4b74c15943231980(5);
  assert(var_70132e7bd057c919 <= endtimeflyaway);

  while(isDefined(veh)) {
    if(distance2dsquared(startingposition, veh.origin) > 1024000000) {
      break;
    }

    if(gettime() > var_70132e7bd057c919) {
      break;
    }

    waitframe();
  }

  if(isDefined(veh)) {
    utility::callsharedfunc(#"vehicle", #"vehicleshowonminimap", 0);

    if(utility::issharedfuncdefined(#"flare_system", #"hash_58a53f4881a5cfa7")) {
      veh[[utility::getsharedfunc(#"flare_system", #"hash_58a53f4881a5cfa7")]](0);
    }
  }

  while(isDefined(veh)) {
    if(distance2dsquared(startingposition, veh.origin) > 1024000000) {
      break;
    }

    if(gettime() > endtimeflyaway) {
      break;
    }

    waitframe();
  }

  veh function_6f122b09847f6f77();
}

function private function_de7dbdb498cc48e0(veh, targetpos) {
  veh removecomponent("path");
  veh removecomponent("c2p");
  waitframe();
  veh addcomponent("p2p");
  veh setconfigvalue("p2p", "goalPoint", targetpos);
  veh setconfigvalue("p2p", "goalThreshold", 1000);
  veh setconfigvalue("p2p", "manualSpeed", veh vehicle_gettopspeedforward() * 17.6);
}

function private function_b6cd77ff2272f18a(time) {
  wait time;

  if(isDefined(self)) {
    if(self.var_9e31de8d177e5d6) {
      self.var_9e31de8d177e5d6 = undefined;
      adddebugcommand("<dev string:xa6>");
    }

    self delete();
  }
}

function private function_6f122b09847f6f77() {
  self notify(#"death");
  veh = self;

  if(!isDefined(veh)) {
    return;
  }

  level.var_766b5edcff5e6857.choppers[veh getentitynumber()] = undefined;

  if(veh.owner && veh.streakinfo) {
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"hash_bf17c172d25e8b3d"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      veh.owner[[var_32dbca3143d9c4a5]](veh.streakinfo);
    }
  }

  var_1190ac1fca9a2f7 = [veh.gunnerent, veh.pilotent, veh.var_fd454312254c8a23];

  foreach(entity in var_1190ac1fca9a2f7) {
    if(isDefined(entity)) {
      entity unlink();
      entity thread function_b6cd77ff2272f18a(0);
    }
  }

  veh.gunnerent = undefined;
  veh.pilotent = undefined;
  veh.var_fd454312254c8a23 = undefined;
  vehicle_tracking::deregister_instance(veh);
  vehicle_tracking::delete_vehicle(veh);
}

function private function_69cd52d64c05f19d() {
  explosion = spawn("script_model", self.origin);
  explosion.owner = self.owner;
  explosion.team = self.team;
  explosion setotherent(explosion.owner);
  explosion setentityowner(explosion.owner);
  explosion setModel(level.var_766b5edcff5e6857.var_ea75c47159152b52);
  self.deathexplosion = explosion;
}

function private function_384cff529040c2db(veh) {
  self dontinterpolate();
  self.origin = veh.origin;
  self.angles = veh.angles;
  self setscriptablepartstate("deathExplosion", "explode");
  thread delete_after_time(20);
}

function private delete_after_time(deletiondelay) {
  wait deletiondelay;

  if(isDefined(self)) {
    self delete();
  }
}

function private function_4192c41b0e4096b2(ent) {
  ent enableplayermarks(#"air_killstreak");

  if(level.teambased) {
    ent filteroutplayermarks(self.team);
    return;
  }

  ent filteroutplayermarks(self);
}

function private function_6aa2cd16d90970dc(splineid, color, duration) {
  totalpoints = 20;
  sphereradius = 20;
  internalduration = function_c4dcf1cf93ee158a(splineid);
  internaltimestep = internalduration / (totalpoints - 1);
  currpos = (0, 0, 0);
  prevpos = (0, 0, 0);
  pointid = 0;

  while(pointid < totalpoints) {
    prevpos = currpos;
    currpos = function_2bf2352736fc6ac8(splineid, pointid * internaltimestep);
    debug::sphere(currpos, sphereradius, color, duration);

    if(pointid > 0) {
      debug::line(prevpos, currpos, color, duration);
    }

    pointid += 1;
  }
}

# /