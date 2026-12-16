/***********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\tactical_camera.gsc
***********************************************************/

#using scripts\mp\chaff_debuff.gsc;
#using scripts\mp\superdeploy.gsc;
#using script_2bf5529af94c9a0;
#using script_3c8ea7f78632414c;
#using script_44d041e3f6378fc4;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_56e2519a4d33f9a2;
#using scripts\mp\common\equipment\haywire.gsc;
#using scripts\common\functionals_utility.gsc;
#using script_63a08d721a3267bc;
#using script_6995a3eb7d571a9f;
#using script_734dce84c468439b;
#using script_7b1e082b2533e255;
#using scripts\common\ae_utility;
#using scripts\common\elevators;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\weapon;
#using scripts\mp\challenges;
#using scripts\mp\deployable_camera_common;
#using scripts\mp\emp_debuff;
#using scripts\mp\supers;
#using scripts\mp\weapons;

#namespace tactical_camera;

function autoexec main() {
  deployable_camera_common::function_fef754ab20558ef2();
  tacticalcamera_init();
}

function tacticalcamera_init() {
  utility::flag_wait("supers_initialized");
  supers_mp::function_48aaa60b2ce7b8a1("super_tac_camera", &tacticalcamera_set, &tacticalcamera_unset, undefined, undefined, undefined, &function_2ad0381d0c7d22ad, &function_824fba7ea597e396, undefined, undefined);

  if(!isDefined(level.superglobals.staticsuperdata["super_tac_camera"])) {
    return;
  }

  level._effect["vfx_iw9_fieldupgrades_ammobox_timeout"] = loadfxasset("vfx_iw9_fieldupgrades_ammobox_timeout");
  deployable_camera_common::function_44cb63d579bee7c8("tacticalCameraList");
  level.var_cb28f5431edb1e50["tacCam"] = spawnStruct();
  function_a9bb151995194127();
  level.superglobals.staticsuperdata["super_tac_camera"].var_1836be75d110dd2f = &function_4a324135cfcd7671;
  weapons::registerusedcallback("tac_camera", &tacticalcamera_used);
}

function function_a9bb151995194127() {
  leveldata = deployable_camera_common::function_ddb6749d6d40be33("tacCam");
  leveldata.supername = "super_tac_camera";
  leveldata.lifetime = getdvarint(@ "hash_13717e6e87cb530f", 120);
  leveldata.startfunc = &tacticalCamera_startCamera;
  leveldata.exitfunc = &function_2d732db8068b274a;
  leveldata.destroyfunc = &tacticalcamera_destroy;
  leveldata.var_57bb115d2ac5b412 = &function_983692460b27270e;
  leveldata.var_1d66ed73336b96f5 = &function_54371d0c91ab5bd8;
  leveldata.var_e0a8f87cf8290970 = &function_65392eff5edfc472;
  leveldata.var_2f24daeab8deae63 = &function_983692460b27270e;
  leveldata.var_2eb55a80f88c3746 = &function_9f68eb6e83cc936d;
  leveldata.var_26875662281a0bd1 = 2480625;
  leveldata.var_9b15b961a6e22c68 = 619369;
  leveldata.var_5cc58c3b33ca5e7d = 2480625;
  leveldata.var_40d0fc5983ba5d1c = 619369;
  leveldata.var_4114b4b691808ac7 = 9000000;
  leveldata.sensorduration = 3;
  leveldata.groupnameteams = "tacticalCameraList";
  leveldata.groupnameplayer = "tacticalCameras";
  leveldata.var_d7dbb2b6c97aa3cf = 2;
  leveldata.var_8985558107853acf = 10;
  leveldata.additionnotification = "tacticalCamera_camera_added";
  leveldata.removalnotification = "tacticalCamera_camera_removed";
  leveldata.var_c7d5c770eec5db7e = "tacticalCamera_location_changed";
  leveldata.var_a0c3c9d5e192ce52 = "tacticalCamera_pilot_removed";
  leveldata.headiconname = "hud_icon_fieldupgrade_tac_cam";
  leveldata.markingsfx = "equip_tactical_cam_marking";
  leveldata.maxhealth = 150;
  leveldata.var_472a74ff4f3384db = &function_587067763f43ace2;
  leveldata.damagehandler = &functionals_utility::function_cdfa6ea614436cc;
  leveldata.orientationcontents = trace::create_contents(1, 0, 0, 1, 0, 1, 0, 1, 1);
  leveldata.var_c3053b6cc88402ae = getEntArray("tacCameraInvalid", #targetname);
}

function tacticalcamera_set() {
  self notify(#"tacticalcamera_set");
  thread deployable_camera_common::function_41b35e7097ad264c("personal_camera_status_updated", "ui_tactical_camera_cam_", "tacticalCamera_unset");
  deployable_camera_common::function_61d1333446b0881f("tacCam");
  deployable_camera_common::function_68e3f1c250bdd51f(self, undefined, &function_6196f40afc192847, "super_tac_camera");
  thread deployable_camera_common::function_20c343566c160c96("tacCamCluster", "tacticalCamera_unset", "tacticalCamera_camera_removed", 9000000, &function_6196f40afc192847);
  self setclientomnvar("ui_block_fu_not_ready_error", 1);
  self.isusingcamera = 0;

  if(!isbot(self) && !isagent(self)) {
    thread function_cc73760fa24d816a();
  }
}

function tacticalcamera_unset() {
  self notify(#"tacticalCamera_unset");
  deployable_camera_common::function_e594b7877f267d89("tacCam");
  function_be604578638d20b2();
  self.isusingcamera = undefined;
  deployable_camera_common::function_4081af1e53d674d1(self);
  deployable_camera_common::function_68e3f1c250bdd51f(self, 1, &function_6196f40afc192847, "super_tac_camera");
  self setclientomnvar("ui_block_fu_not_ready_error", 0);
  function_1470f03e18a3174a(undefined);
}

function function_2ad0381d0c7d22ad() {}

function function_aa915ad881e928d5() {
  inventory_utility::_takeweapon(function_e6583d8de1535a5b());
  waitframe();
  inventory_utility::_giveweapon(function_e6583d8de1535a5b());
}

function function_be604578638d20b2() {
  self setclientomnvar("ui_tactical_camera_cam_0_status", 0);
  self setclientomnvar("ui_tactical_camera_cam_1_status", 0);
}

function tacticalcamera_used(grenade) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  thread function_32a69c007ce8292(grenade);
  camera = function_1f34460203a3d6ab(grenade, "super_tac_camera");

  if(isDefined(camera)) {
    camera.usedcount = 0;
    camera endon(#"death");
    camera thread tacticalcamera_makeusable();
    waitframe();
    camera thread deployable_camera_common::function_fd179e6b66b289cc();
    challenges::function_a0936b0e5b4550f3("super_tac_camera", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
  }
}

function tacticalcamera_makeusable() {
  level endon(#"game_ended");
  self.owner endon(#"disconnect");
  assert(self.owner deployable_camera_common::function_b04038c7f3abf1bc("<dev string:x24>"), "<dev string:x2b>");

  self.owner thread function_b5d38912fad0bd5c();

  self.owner deployable_camera_common::function_76cdde25d88f4bc5(1);
}

function function_3ba1e2e96f55fed8(grenade) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  grenade endon(#"death");
  relaunchvelocity = getdvarint(@ "hash_143ebf37dc99e63", 150);
  stuckdata = undefined;

  while(true) {
    stuckdata = deployable_camera_common::function_d5f198a6476235e1(grenade);
    var_4ca36b89aa230d40 = stuckdata.var_4ca36b89aa230d40;
    var_48c9acfd176d5868 = stuckdata.var_48c9acfd176d5868;
    var_7d0ca89c4a583506 = 0;

    if(isDefined(var_48c9acfd176d5868)) {
      if(var_48c9acfd176d5868 vehicle::is_vehicle() && var_48c9acfd176d5868 vehicle::is_killstreak()) {
        if(var_48c9acfd176d5868.vehiclename == "pac_sentry" || var_48c9acfd176d5868.vehiclename == "radar_drone_recon" || var_48c9acfd176d5868.vehiclename == "assault_drone") {
          var_7d0ca89c4a583506 = 1;
        }
      }

      if(var_48c9acfd176d5868.var_cc26002d1644fa5e) {
        var_7d0ca89c4a583506 = 1;
      }
    }

    if(isDefined(var_4ca36b89aa230d40)) {
      var_7d0ca89c4a583506 = 1;
    }

    if(var_7d0ca89c4a583506) {
      var_3e243468f148939a = vectordot(anglestoup(grenade.angles), (0, 0, 1)) >= 0.99;
      velocityvector = anglestoup(grenade.angles) * relaunchvelocity;

      if(var_3e243468f148939a) {
        velocityvector += anglesToForward(grenade.angles) * relaunchvelocity;
      }

      grenade unlink();
      grenade = weapon::_launchgrenade(function_e6583d8de1535a5b(), grenade.origin, velocityvector, undefined, 1, grenade);
      continue;
    }

    break;
  }

  return stuckdata;
}

function function_32a69c007ce8292(grenade) {
  self endon(#"death");
  grenade endon(#"death");
  grenade endon(#"hash_4d8755ce18e91d98");
  self waittill(#"tacticalCamera_unset");
  grenade delete();
}

function private function_1f34460203a3d6ab(grenade, superid) {
  self endon(#"tacticalCamera_unset");
  stuckdata = function_3ba1e2e96f55fed8(grenade);

  if(!isDefined(stuckdata)) {
    iprintlnbold("<dev string:x6c>");

    return;
  }

  var_59f28bc546c68ddc = stuckdata.var_48c9acfd176d5868;
  position = grenade gettagorigin("tag_player");
  camera = deployable_camera_common::function_d9939fdafd600147(grenade, var_59f28bc546c68ddc, position, utility::function_d0cb6b33aff40a94(#"tactical_camera_turret"), "turret_tactical_camera_v0", "tacCam");
  grenade delete();

  if(!supers_mp::issuperready()) {
    self notify(#"hash_6f15d175f720560a");
  }

  if(level.teambased) {
    if(deployable_camera_common::function_f83cf4f089c9ffdf("tacCam")) {
      if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
        self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"super_mp/tactical_camera_max_team_num");
      }

      camera thread tacticalcamera_explode();
      supers_mp::refundsuper();
      return;
    }
  }

  camera endon(#"death");
  camera.hasexploded = 0;

  if(isDefined(stuckdata.isunderwater)) {
    camera.isunderwater = 1;
  }

  camera thread deployable_camera_common::function_d1e999863ff0886a();
  camera.isingraceperiod = 1;
  camera thread function_e8b6e2530607848f();
  camera.issuper = 1;
  camera.superid = level.superglobals.staticsuperdata[superid].id;
  camera.equipmentref = "equip_tac_camera";
  camera.creationtime = gettime();
  camera.ownerteam = grenade.owner.team;
  camera.bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_tac_camera");

  if(utility::issharedfuncdefined(#"hash_9e0dd4f6d884b4b8", #"attachxrays")) {
    camera = [[utility::getsharedfunc(#"hash_9e0dd4f6d884b4b8", #"attachxrays")]](camera);
  }

  camera.damagecallback = &tacticalcamera_damagecallback;
  camera deployable_camera_common::function_1eeb9de1633236bf();
  thread deployable_camera_common::function_eff29e4a52221c73(camera);
  deployable_camera_common::function_3a830c0230268df4(camera, undefined, 1);
  deployable_camera_common::function_fbedeab58253b60a(camera);
  waitframe();
  thread deployable_camera_common::function_76f2b33b425d6bc2(camera);
  deployable_camera_common::function_78ea6b444014807e(camera);
  camera thread deployable_camera_common::function_928c5287b85618e2();

  if(utility::issharedfuncdefined(#"game", #"clearoob")) {
    [[utility::getsharedfunc(#"game", #"clearoob")]](camera, 1);
  }

  thread deployable_camera_common::function_93eaead9553740e8(camera);

  if(isDefined(camera.var_421f9e21fee55e8[0])) {
    camera setleftarc(camera.var_421f9e21fee55e8[0]);
  }

  if(isDefined(camera.var_421f9e21fee55e8[1])) {
    camera setrightarc(camera.var_421f9e21fee55e8[1]);
  }

  if(isDefined(camera.var_475ebac9b2f19d33[1])) {
    camera setbottomarc(camera.var_475ebac9b2f19d33[1]);
  }

  if(isDefined(camera.var_475ebac9b2f19d33[0])) {
    camera settoparc(camera.var_475ebac9b2f19d33[0]);
  }

  if(true) {
    thread weapons::outlineequipmentforowner(camera);
  }

  if(!game_utility::function_d3f8957534dc62af()) {
    camera deployable_camera_common::function_7cd737002cc225f4();
  }

  disconnect_event_aggregator::registerondisconnecteventcallback(&tacticalcamera_onplayerdisconnect);
  camera setscriptablepartstate("plant", "on", 0);
  camera setscriptablepartstate("ddos", "neutral", 0);
  camera emp_debuff::set_start_emp_callback(&tacticalcamera_empstarted);

  if(level.killstreak_emp_initialized) {
    camera.ksempapplycallback = &tacticalcamera_empstarted;
  }

  if(utility::issharedfuncdefined(#"emp", #"setemp_applied_callback")) {
    camera[[utility::getsharedfunc(#"emp", #"setemp_applied_callback")]](&tacticalcamera_empstarted);
  }

  camera haywire::function_7f69a1eb3d590f76(&function_4a4207e7ff5257f5);
  camera haywire::function_d7496c23fe4085d4(&function_e72df1782fa7b58c);
  camera chaff_debuff::function_4118b0299dc40ea(&function_4c6e00259bab6f4a);
  camera chaff_debuff::function_324dd42a2703bc25(&function_9c3a496b2cc12f5f);
  camera enableplayermarks(#"equipment");

  if(level.teambased) {
    camera filteroutplayermarks(self.team);
  } else {
    camera filteroutplayermarks(self);
  }

  var_ba052ffaffe7a817 = camera deployable_camera_common::function_70e93e9c74630a4();

  if(var_ba052ffaffe7a817) {
    thread deployable_camera_common::function_4e2173f801c91b9(camera, camera.ownerindex, 1);
  } else if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
    [[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"super_mp/tactical_camera_invalid_deployment");
  }

  camera function_a4ebfb83ec0621b9(&tacticalcamera_destroy);

  if(isDefined(level.elevators)) {
    foreach(elevators in level.elevators) {
      elevators thread elevators::isentitytouchingdoortrigger(camera);
    }
  }

  if(utility::issharedfuncdefined(#"chaff", #"add_ent_to_overlapping_chaff_triggers")) {
    camera[[utility::getsharedfunc(#"chaff", #"add_ent_to_overlapping_chaff_triggers")]](camera);
  }

  camera thread deployable_camera_common::function_d770be120fa6fe91();
  return camera;
}

function tacticalcamera_explode(attacker, wasdestroyed) {
  self notify(#"explode");
  self.hasexploded = 1;
  self setscriptablepartstate("damaged", "off", 0);
  tacticalcamera_destroy();
}

function tacticalcamera_destroy(immediate = !self.planted, var_4bb221101ea9f3dd, var_e5f299ca6a202c0e) {
  deletiondelay = 0;

  if(isDefined(self) && !self.isdestroyed) {
    if(!isDefined(var_e5f299ca6a202c0e)) {
      var_e5f299ca6a202c0e = deployable_camera_common::function_b373db29b219ef53();
    }

    if(!var_4bb221101ea9f3dd && !var_e5f299ca6a202c0e) {
      self.owner thread deployable_camera_common::function_4e2173f801c91b9(self, self.ownerindex, 3, undefined, 3.25);
      self.owner notify(#"hash_70ad802d77d7083a");
    }

    self setscriptablepartstate("destroyed", "on", 0);
    deployable_camera_common::function_903c3eda53391682("tacCam");
    deployable_camera_common::function_fb429377bbbe4b1d(self.owner, &function_6dc97e9f86ea0707);
    thread tacticalcamera_delete(var_e5f299ca6a202c0e);
  }
}

function private function_9b0ccf35a846231f() {
  deployable_camera_common::function_76cdde25d88f4bc5(0);
  deployable_camera_common::function_4d9ff7e202d60950("tacCam");
  self notify(#"tacticalCamera_allCamerasRemoved");
}

function tacticalcamera_delete(var_e5f299ca6a202c0e) {
  self notify(#"death");
  self.isdestroyed = 1;
  self setCanDamage(0);

  if(isDefined(self.owner)) {
    self.owner weapons::removeequip(self);
  }

  deployable_camera_common::function_feaeb4d1ac58eae8();
  deployable_camera_common::deployablecamera_makeunusable();

  if(isDefined(self.owner) && !var_e5f299ca6a202c0e) {
    deployable_camera_common::function_c2c84235baaa07bc(self);

    if(!self.owner deployable_camera_common::function_b04038c7f3abf1bc("tacCam")) {
      self.owner function_9b0ccf35a846231f();
    }

    self.owner deployable_camera_common::function_ebd0636619e0a916(self);
  }

  if(isDefined(self.watcher_tag)) {
    self.watcher_tag delete();
  }

  self.var_421f9e21fee55e8 = undefined;
  self.tag = undefined;
  self.watcher_tag = undefined;
  self.isdamaged = undefined;
  self setturretowner(undefined);

  if(!var_e5f299ca6a202c0e) {
    self.owner challenges::function_a0936b0e5b4550f3("super_tac_camera", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"end"), self.usedcount);
  }

  self.usedcount = undefined;
  wait 0.1;
  self delete();
}

function function_983692460b27270e() {
  return self.var_6a9b943529a63d39["tacCamCluster"];
}

function private function_1470f03e18a3174a(val) {
  self.var_6a9b943529a63d39["tacCamCluster"] = val;
}

function private function_c2591ce48e19e7b() {
  self setclientomnvar("ui_block_fu_not_ready_error", 1);
}

function function_e8b6e2530607848f() {
  level endon(#"game_ended");
  self endon(#"death");
  utility::waittill_notify_or_timeout("tactical_camera_has_been_piloted", 3);
  self.isingraceperiod = 0;
}

function function_6dc97e9f86ea0707(markdata, player) {
  if(markdata.markingent == self) {
    deployable_camera_common::function_5f1d60e42bc86b5(markdata, player, 0);
  }
}

function function_6196f40afc192847() {
  return deployable_camera_common::function_2fee422e017f6d21("tacCam");
}

function function_7de78f0482b183bb(owner) {
  if(!isDefined(level.gametypebundle) || !level.gametypebundle.var_a817308d8d92ff8c) {
    return;
  }

  level endon(#"game_ended");
  owner endon(#"hash_70ad802d77d7083a");
  owner waittill(#"death_or_disconnect");
  tacticalcamera_destroy(1, 0);
}

function private function_794b8b9bb7c43769(var_f0fa593dcaf8ac61) {
  cameragroup = [[var_f0fa593dcaf8ac61]]();
  var_7d36cbd5e96e2e53 = "ui_tactical_camera_" + "pilot";
  self setclientomnvar(var_7d36cbd5e96e2e53, undefined);
  self setclientomnvar("ui_tactical_camera_" + "can_detonate_c4", 0);
  self setclientomnvar("ui_tactical_camera_" + "index", 0);

  for(i = 0; i < 10; i++) {
    var_d1f9d513f082d16f = "ui_tactical_camera_" + string(i) + "_location";
    var_3050be2951160327 = "ui_tactical_camera_" + string(i) + "_status";
    self setclientomnvar(var_d1f9d513f082d16f, -1);
    self setclientomnvar(var_3050be2951160327, 0);
  }
}

function private function_c6b5eacc73433040(camera) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"usingcamera");
  camera endon(#"death");

  while(true) {
    if(self.isusingcamera) {
      self setclientomnvar("ui_killstreak_countdown", camera.batterytime);
    }

    waitframe();
  }
}

function private function_970a323a82a779d9(camera, currenttime) {
  waitframe();
  health = camera function_9e58a4a7164188da();
  self setclientomnvar("ui_killstreak_health", health);
}

function private function_c201eb2fa3e9f093(camera, cameragroup) {
  idx = camera.cameraindex;

  if(isDefined(idx)) {
    self setclientomnvar("ui_tactical_camera_index", idx + 1);
  }
}

function private function_591cfddeb33ad40c() {
  level endon(#"game_ended");
  self endon(#"hash_c22f384ac118b628");
  self endon(#"death_or_disconnect");

  while(true) {
    level waittill(#"tacticalCamera_location_changed", camera);
    cameragroup = function_6196f40afc192847();
    idx = function_f02c63b99c9614c9(cameragroup, camera);

    if(isDefined(idx)) {
      omnvarname = "ui_tactical_camera_" + string(idx) + "_location";

      if(camera.areaid >= 0) {
        self setclientomnvar(omnvarname, camera.areaid);
      } else {
        self setclientomnvar(omnvarname, -1);
      }
    }

    waitframe();
  }
}

function private function_ae4dedf25a77a7bd(player, index) {
  level endon(#"game_ended");
  player endon(#"disconnect");
  self endon(#"death");
  player endon(#"hash_c22f384ac118b628");

  while(true) {
    newstatus = deployable_camera_common::function_3baa03e64f7d4778(player);

    if(!isDefined(self.status) || isDefined(self.status) && newstatus != self.status) {
      self.status = newstatus;
      omnvarname = "ui_tactical_camera_" + string(index) + "_status";
      player setclientomnvar(omnvarname, self.status);
    }

    waitframe();
  }
}

function private function_b9e166f5f09701bb(_camera, cameragroup) {
  var_e094f5688c770fb3 = "_is_piloted";
  var_3eea2b7225fb977b = "_location";
  function_c201eb2fa3e9f093(_camera, cameragroup);

  foreach(camera in cameragroup) {
    cameraindex = camera.cameraindex;
    assert(isDefined(camera.cameraindex), "<dev string:xaa>");

    if(!isDefined(camera.cameraindex)) {
      continue;
    }

    function_4169d51596812897(camera, cameraindex);

    if(isDefined(camera.pilot)) {
      self setclientomnvar("ui_tactical_camera_" + cameraindex + var_e094f5688c770fb3, 1);
    } else {
      self setclientomnvar("ui_tactical_camera_" + cameraindex + var_e094f5688c770fb3, 0);
    }

    if(camera.areaid >= 0) {
      self setclientomnvar("ui_tactical_camera_" + string(cameraindex) + var_3eea2b7225fb977b, camera.areaid);
      continue;
    }

    self setclientomnvar("ui_tactical_camera_" + string(cameraindex) + var_3eea2b7225fb977b, -1);
  }
}

function private function_4169d51596812897(camera, index) {
  status = camera deployable_camera_common::function_3baa03e64f7d4778(self);
  camera.status = status;
  omnvarname = "ui_tactical_camera_" + string(index) + "_status";
  self setclientomnvar(omnvarname, status);
  camera thread function_ae4dedf25a77a7bd(self, index);
}

function private function_1489f69190413a7d(camera) {
  if(isDefined(camera.pilot)) {
    self setclientomnvar("ui_tactical_camera_pilot", camera.pilot);
    return;
  }

  self setclientomnvar("ui_tactical_camera_pilot", undefined);
}

function private function_4af4da9545cbd326(camera) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_c22f384ac118b628");
  camera endon(#"death");

  while(true) {
    level waittill(#"hash_371ed708c39f7b7e", pilotedcam);

    if(pilotedcam == camera) {
      function_1489f69190413a7d(camera);
    }

    cameragroup = function_6196f40afc192847();
    idx = function_f02c63b99c9614c9(cameragroup, pilotedcam);

    if(isDefined(idx)) {
      self setclientomnvar("ui_tactical_camera_" + idx + "_is_piloted", 1);
    }

    waitframe();
  }
}

function private function_a595b03fe0700038(camera) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_c22f384ac118b628");
  camera endon(#"death");

  while(true) {
    level waittill(#"tacticalCamera_pilot_removed", var_b3607ac8a8fe7270);

    if(var_b3607ac8a8fe7270 == camera) {
      function_1489f69190413a7d(camera);
    }

    cameragroup = function_6196f40afc192847();
    idx = function_f02c63b99c9614c9(cameragroup, var_b3607ac8a8fe7270);

    if(isDefined(idx)) {
      self setclientomnvar("ui_tactical_camera_" + idx + "_is_piloted", 0);
    }

    waitframe();
  }
}

function function_54371d0c91ab5bd8(markdata, camuser, target, targettype, useheadicon, useoutline) {
  level endon(#"game_ended");
  camuser endon(#"disconnect");
  self.owner endon(#"disconnect");
  self endon(#"explode");
  markdata.reconmarked = 1;
  self.markingtarget = undefined;
  camuser stoplocalsound("equip_tactical_cam_marking");
  camuser playlocalsound("equip_tactical_cam_marked");
  self setscriptablepartstate("marking_target", "off", 0);
  success = deployable_camera_common::function_458a4d14b62d1b8b(markdata, camuser, 1, 0);

  if(!success) {
    return 0;
  }

  if(isPlayer(camuser)) {
    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(camuser))) {
      if(isDefined(camuser.leaderboarddata["tacCamMarks"])) {
        camuser.leaderboarddata["tacCamMarks"] = camuser.leaderboarddata["tacCamMarks"] + 1;
      }

      if(isDefined(level.leaderboardfunc["tacCamMarks"])) {
        [[level.leaderboardfunc["tacCamMarks"]]](camuser, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:x125>");

      if(isDefined(camuser.pers["tacCamMarks"])) {
        camuser.pers["tacCamMarks"] = camuser.pers["tacCamMarks"] + 1;
      }
    }
  }

  self.usedcount++;
  deployable_camera_common::function_f7bcf5a27c1854dc(0);
  deployable_camera_common::function_f7bcf5a27c1854dc(1);
  markergroup = camuser deployable_camera_common::function_1066089a542b3224();
  deployable_camera_common::function_177bcf71b0bf91fe(markergroup, target, 2);
  self.owner challenges::function_a0936b0e5b4550f3("super_tac_camera", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"hit"));
  timeout = 5;

  if(isDefined(self.owner.perks["specialty_improved_target_mark"])) {
    timeout += 2;
  }

  thread deployable_camera_common::function_c9ccf471e81ef3dd(markdata, camuser, timeout, 0);
}

function function_9f68eb6e83cc936d(target) {
  markdelay = getdvarfloat(@ "hash_4ed00d07f5187137", 0.3);
  return markdelay;
}

function function_65392eff5edfc472(target, targettype) {
  if(!isDefined(self.markedentitieslifeindicices)) {
    self.markedentitieslifeindicices = [];
  }

  entitynum = target getentitynumber();
  lifeindex = self.matchdatalifeindex ?? 0;
  thread function_c3198a106dd0cc34(target);

  if(!isDefined(self.markedentitieslifeindicices[entitynum]) || self.markedentitieslifeindicices[entitynum] > lifeindex) {
    self.markedentitieslifeindicices[entitynum] = lifeindex;

    if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
      deployable_camera_common::function_5b1f7b697350a2a6() thread[[utility::getsharedfunc(#"player", #"doscoreevent")]](hashcat(#"hash_c692976b76d1b3c6", targettype, "_marked"));
    }
  }
}

function function_c3198a106dd0cc34(target) {
  level endon(#"game_ended");
  self endon(#"death");
  target endon(#"disconnect");
  result = target utility::waittill_notify_or_timeout_return("death", 5);
  targetdead = result == "death" || !isalive(target);

  if(targetdead && isDefined(target.lastkilledby) && target.lastkilledby != self.owner) {
    if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
      camcontroller = deployable_camera_common::function_5b1f7b697350a2a6();
      camcontroller thread[[utility::getsharedfunc(#"player", #"doscoreevent")]]("tactical_camera_enemy_killed_assist");
    }
  }
}

function private function_cc73760fa24d816a() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self notify(#"hash_2f39de5e90ce4646");
  self endon(#"hash_2f39de5e90ce4646");
  self endon(#"tacticalCamera_unset");

  while(true) {
    success = deployable_camera_common::function_916284ca01bf7992();

    if(!success) {
      continue;
    }

    if(!deployable_camera_common::function_30d523bacbe035c8(function_e6583d8de1535a5b())) {
      continue;
    }

    if(supers_mp::issuperready() && !self.var_b590d8a08fa6c901) {
      continue;
    }

    grenade = undefined;
    cameracluster = function_983692460b27270e();

    if(!isDefined(cameracluster)) {
      continue;
    } else if(cameracluster.size == 0) {
      if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
        [[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"super_mp/tactical_camera_out_of_range");
      }

      continue;
    } else {
      [cam] = sortbydistance(function_983692460b27270e(), self.origin);
    }

    if(isDefined(cam)) {
      thread function_6364e7b71bb71f68(cam);
    }

    waitframe();
  }
}

function function_824fba7ea597e396(objweapon) {
  deployable_camera_common::function_3b986a3ad8439874(objweapon, &function_983692460b27270e, function_e6583d8de1535a5b());
}

function function_6364e7b71bb71f68(camera) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  deployable_camera_common::function_3a830c0230268df4(camera);
  self.deployingcamera = 1;
  var_b60820e1a017ed9d = getdvarfloat(@ "hash_83f60684c63746be", 0);
  deployresult = superdeploy::superdeploy_doweapontabletdeploy(supers_mp::getcurrentsuper(), undefined, undefined, undefined, undefined, undefined, 0, var_b60820e1a017ed9d, undefined, 1);
  self.var_b590d8a08fa6c901 = undefined;

  if(!deployresult) {
    self.deployingcamera = 0;
    return 0;
  }

  if(!isDefined(camera) || camera.isdestroyed || camera.chaffstunned) {
    self.deployingcamera = 0;
    self notify(#"hash_9d962d5d615b5103");
    return 0;
  }

  killstreak_utility::movingplatform_playerlink(self);

  if(isDefined(camera.var_421f9e21fee55e8[0])) {
    camera setleftarc(camera.var_421f9e21fee55e8[0]);
  }

  if(isDefined(camera.var_421f9e21fee55e8[1])) {
    camera setrightarc(camera.var_421f9e21fee55e8[1]);
  }

  if(isDefined(camera.var_475ebac9b2f19d33[1])) {
    camera setbottomarc(camera.var_475ebac9b2f19d33[1]);
  }

  if(isDefined(camera.var_475ebac9b2f19d33[0])) {
    camera settoparc(camera.var_475ebac9b2f19d33[0]);
  }

  thread tacticalCamera_startCamera(camera);
}

function tacticalCamera_startCamera(camera, forcewatcher) {
  self.deployingcamera = 0;

  if(!deployable_camera_common::function_f07a5abff6b8cc9c(camera)) {
    self notify(#"hash_8977979789b05518");
    return 0;
  }

  deployable_camera_common::function_beefde1d1ac68ff8(camera);
  self painvisionoff();
  camera notify(#"Entering");
  self notify(#"usingcamera");

  if(!camera.hasbeenused) {
    camera.hasbeenused = 1;
    camera notify(#"tactical_camera_has_been_piloted");
  }

  self.isusingcamera = 1;
  self.currentcamera = camera;
  deployable_camera_common::function_6223506d2fc50a2f(self.isusingcamera);
  cameragroup = function_6196f40afc192847();
  thread function_b9e166f5f09701bb(camera, cameragroup);
  thread function_f36a0b71d9988d21();
  thread function_591cfddeb33ad40c();
  thread function_5dea665c2ebab0ad();
  deployable_camera_common::function_76cdde25d88f4bc5(0, 1);
  thread deployable_camera_common::function_76bae8f797234de8(camera, "tacticalCamera_unset", "tacCam");
  self setclientomnvar("ui_rcd_outer_ring", 0);
  thread function_970a323a82a779d9(camera);
  thread function_c6b5eacc73433040(camera);
  thread deployable_camera_common::function_2fd8782ec11cfc2d(camera, "tacCam");
  thread deployable_camera_common::function_14f7fdebaa3171b7(5);
  thread deployable_camera_common::function_822d202b00169d94(camera);
  thread deployable_camera_common::function_3ac8c3a713620589(camera);
  thread deployable_camera_common::function_fb22f7c7f74485a8(camera, undefined, "tacCam");
  thread deployable_camera_common::function_b080eefed2eddd5b(camera, "tacCam");
  thread deployable_camera_common::function_894a6efeebf366ae(camera, "tacCamCluster", "tacCam");
  camera thread function_7de78f0482b183bb(self);

  if(namespace_b89e5a196c93a093::isbackpackinventoryenabled()) {
    self setclientomnvar("ui_br_inventory_disabled", 1);
  }

  thread function_caf8b97e8f95c31d(camera, forcewatcher);
  thread deployable_camera_common::function_8591223b9107cc48("tacticalCamera_allCamerasRemoved", camera);
  killstreak_shared::killstreak_savenvgstate();

  if(!isDefined(camera.sfx) && self.isusingcamera) {
    self function_3af65ff34ed36712(1);
    camera.sfx = spawn("script_origin", camera.origin);
    camera.sfx.targetname = "tacticalCamera_startCamera";
    camera.sfx showonlytoplayer(self);
    camera.sfx playLoopSound("equip_tactical_cam_amb_lp");
  }
}

function private function_f36a0b71d9988d21() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_c22f384ac118b628");

  while(true) {
    level waittill(#"tacticalCamera_camera_added", camera, addedindex);

    if(camera.ownerteam == self.team) {
      function_4169d51596812897(camera, addedindex);
    }

    waitframe();
  }
}

function private function_5dea665c2ebab0ad() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_c22f384ac118b628");

  while(true) {
    level waittill(#"tacticalCamera_camera_removed", camera, cameraindex);

    if(deployable_camera_common::function_faf001f4f21b77e0(camera)) {
      self setclientomnvar("ui_tactical_camera_" + cameraindex + "_status", 0);
    }
  }
}

function function_2d732db8068b274a(camera, isswitching, nosensor) {
  if(self.isusingcamera) {
    player_utility::stopwatchingthermalinputchange();

    if(player::isreallyalive(self)) {
      killstreak_shared::starttabletscreen("super_tac_camera", 0, 1);
      self setclientomnvar("ui_total_fade", 0);
    }

    if(!isswitching) {
      deployable_camera_common::function_ca8402beb6dcf8cc(camera);
      self painvisionon();
      self notify(#"hash_9d962d5d615b5103");
      self.isusingcamera = 0;
      self.currentcamera = undefined;
      var_cb39b81537e43be4 = deployable_camera_common::function_ddb6749d6d40be33(camera.cameratype).var_cb39b81537e43be4;

      if(deployable_camera_common::function_b04038c7f3abf1bc("tacCam") && !var_cb39b81537e43be4) {
        deployable_camera_common::function_76cdde25d88f4bc5(1);
      }

      self notify(#"hash_d9bd6a6aef2c9eb0");
      thread deployable_camera_common::function_8c3012bc6c42ee15();
    }

    if(deployable_camera_common::function_15ee4c2022ab516b(camera)) {
      thread deployable_camera_common::function_ea0e8ea15d3c3bf3(camera, isswitching, "tacCam");
    } else {
      thread deployable_camera_common::function_2e0bea0dd3866639(camera, isswitching);
    }

    if(isDefined(camera) && !isDefined(camera.pilot) && (!isDefined(camera.watchers) || camera.watchers.size == 0)) {
      if(!nosensor) {
        camera setscriptablepartstate("autopiloted", "on", 0);
        camera thread deployable_camera_common::function_fd179e6b66b289cc();
        camera setmode("sentry_offline");
        camera restoredefaultdroppitch();
      }
    }

    self.var_9bbc2541cea0614c = 0;
    function_794b8b9bb7c43769(&function_6196f40afc192847);

    if(player::isreallyalive(self)) {
      deployable_camera_common::function_6223506d2fc50a2f(0);
    }

    deployable_camera_common::function_a0caf4e9aeb4ac89();
    deployable_camera_common::function_1891792c3fc572f5();

    if(isDefined(camera)) {
      camera deployable_camera_common::function_feffc4d0cdb7dad3(self, undefined, "super_tac_camera");
      camera showtoplayer(self);
    }
  }

  thread deployable_camera_common::function_1e2276123cdaad0f();
  killstreak_shared::killstreak_restorenvgstate();
  self notify(#"hash_c22f384ac118b628");

  if(namespace_b89e5a196c93a093::isbackpackinventoryenabled()) {
    self setclientomnvar("ui_br_inventory_disabled", 0);
  }

  killstreak_utility::movingplatform_playerunlink(self);

  if(isDefined(camera)) {
    self notify(#"hash_f9bf56f61dc1cf9e");
  }

  self notify(#"hash_bd592b5701229f06");
  self function_3af65ff34ed36712(0);

  if(isDefined(camera.sfx)) {
    camera.sfx stoploopsound("equip_tactical_cam_amb_lp");
    camera.sfx delete();
  }
}

function private function_caf8b97e8f95c31d(camera, forcewatcher) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  camera endon(#"death");

  if(!self.isusingcamera) {
    return;
  }

  if(isDefined(camera.pilot) && camera.pilot != self && camera.owner == self) {
    oldpilot = camera.pilot;
    oldpilot function_2d732db8068b274a(camera, 1, 1);
    oldpilot thread tacticalCamera_startCamera(camera, 1);
  }

  if(isDefined(camera.pilot) || forcewatcher) {
    if(!isDefined(camera.watchers)) {
      camera.watchers = [];
    }

    camera.watchers[self getentitynumber()] = self;
    camera.var_903b12971e52e2d0[self getentitynumber()] = gettime();
    deployable_camera_common::function_5d9b2813d1d3da15();
    self lerpfov(80, 0);
    self cameralinkTo(camera.watcher_tag, "tag_origin", 1, 1);
  } else {
    level notify(#"hash_371ed708c39f7b7e", camera);
    camera.pilot = self;
    thread deployable_camera_common::function_d7fe0cec25430cf();
    thread deployable_camera_common::function_b5349d5f73682aa1(camera);
    camera setscriptablepartstate("piloted", "on", 0);
    camera setscriptablepartstate("autopiloted", "off", 0);
    camera setmode("manual");
    self remotecontrolturret(camera);
    self.var_9bbc2541cea0614c = 1;
    deployable_camera_common::function_5d9b2813d1d3da15();
    deployable_camera_common::function_fb429377bbbe4b1d(self, &deployable_camera_common::function_c16c4c3d7ac0cb4);
    thread deployable_camera_common::function_1c744cbefa3cb8f(camera);
    camera thread deployable_camera_common::function_10c3a94e9c94aa68();
    thread deployable_camera_common::function_d71e7b3e8ab21636(camera);
    camera thread deployable_camera_common::function_a2a694740a9527a8("tacCam");
  }

  function_1489f69190413a7d(camera);
  thread function_4af4da9545cbd326(camera);
  thread function_a595b03fe0700038(camera);
  thread deployable_camera_common::function_7dedef407f7f7051();
  camera deployable_camera_common::function_feffc4d0cdb7dad3(self, undefined, "super_tac_camera");

  if(camera emp_debuff::is_empd() || camera.ksempd) {
    deployable_camera_common::function_63ebd594ea24d2f(camera);
  }
}

function tacticalcamera_onplayerdisconnect(player) {
  deployable_camera_common::function_4081af1e53d674d1(player);
  deployable_camera_common::function_e594b7877f267d89("tacCam");
}

function function_4c6e00259bab6f4a(data) {
  var_9ce10f3a1575f377 = getdvarfloat(@ "hash_1818fb198fa739fb", 1);
  deployable_camera_common::deployablecamera_empstarted(data, var_9ce10f3a1575f377);
  self.chaffstunned = 1;
}

function function_9c3a496b2cc12f5f(data) {
  self.chaffstunned = 0;
}

function tacticalcamera_empstarted(data) {
  function_c9f3725028202348(data.attacker);
  thread tacticalcamera_explode(data.attacker, 1);
}

function function_4a4207e7ff5257f5(data) {
  if(!self.ishaywire) {
    self.ishaywire = 1;
  }

  deployable_camera_common::function_25b4959d3a4136a7(data);
}

function function_e72df1782fa7b58c(data) {
  deployable_camera_common::function_8cb54d9cde7d4776(data);
}

function function_587067763f43ace2(data) {
  function_c9f3725028202348(data.attacker);
  thread tacticalcamera_explode(data.attacker, 1);
}

function tacticalcamera_damagecallback(damageamnt) {
  self.owner setclientomnvar("ui_killstreak_health", (function_9e58a4a7164188da() - damageamnt) / self.maxhealth);

  if(self.damagetaken + damageamnt / self.maxhealth > 0.5) {
    if(!self.isdamaged) {
      self.isdamaged = 1;
      self setscriptablepartstate("damaged", "on", 0);
    }
  }
}

function function_9e58a4a7164188da() {
  return int(max(0, self.maxhealth - self.damagetaken));
}

function function_c9f3725028202348(attacker) {
  if(!isDefined(self.owner) || player_utility::playersareenemies(self.owner, attacker)) {
    attacker thread points::doscoreevent(#"destroyed_equipment");
  }
}

function function_4a324135cfcd7671() {
  return deployable_camera_common::function_b04038c7f3abf1bc("tacCam");
}

function function_d6409172ea3769c6() {
  pullbackweapon = weapon::getgrenadeinpullback();

  if(isDefined(pullbackweapon) && pullbackweapon.basename == "tac_camera_mp") {
    inventory_utility::_takeweapon(pullbackweapon);
    wait 0.05;
    supers_mp::refundsuper();
  }
}

function function_e6583d8de1535a5b() {
  return "tac_camera_mp";
}

function function_a4ebfb83ec0621b9(callbackfunction) {
  self.elevatordoorsclosecallback = callbackfunction;
}

function tacticalcamera_hack(hacker) {
  if(self.exploding) {
    return;
  }

  hacker killstreaks::givescoreforhack();
  tacticalcamera_destroy(1, 0);
}

function function_b5d38912fad0bd5c() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self notify(#"hash_4278b582b548396d");
  self endon(#"hash_4278b582b548396d");
}

# /