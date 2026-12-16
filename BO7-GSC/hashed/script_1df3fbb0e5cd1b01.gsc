/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1df3fbb0e5cd1b01.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_35ea2ad71d73089b;
#using script_3c8ea7f78632414c;
#using script_56e2519a4d33f9a2;
#using script_596b87215f1ff115;
#using script_6995a3eb7d571a9f;
#using script_86dd12fbdc320b2;
#using scripts\common\callbacks;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\mp\damagefeedback;

#namespace drone_formation_swarm;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(getxhash("drone_formation_swarm"), &function_54712ee6534254be);
  utility::registersharedfunc(#"drone_formation_swarm", #"hash_cbb23b2459946638", &function_1a6d6bacdf54a2b9);
}

function function_54712ee6534254be() {
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"registerkillstreak"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]]("drone_formation_swarm", &function_1a6d6bacdf54a2b9);
  }

  setdevdvarifuninitialized(@ "hash_e556d9dc6cc585f8", 0);
  setdevdvarifuninitialized(@ "hash_69a4f1340fcd6361", 0);
  setdevdvarifuninitialized(@ "hash_81f6443909ae1049", 0);
  setdevdvarifuninitialized(@ "hash_103c4a39d909274a", 0);
  setdevdvarifuninitialized(@ "hash_634d48410ffe9ff4", 0);
  setdevdvarifuninitialized(@ "hash_151bfe36ac5e512e", 0);
  setdevdvarifuninitialized(@ "hash_1a02650ce2ba5c22", 0);
  setdevdvarifuninitialized(@ "hash_a6b4a65601b24a2b", 0);
  setdevdvarifuninitialized(@ "hash_501936329df6d62d", 0);
  setdevdvarifuninitialized(@ "hash_cafa8d073abad8d", 0);
  setdevdvarifuninitialized(@ "hash_9dbfc09df178de12", 0);

  level function_58b64d5387ba6115();
  assert(utility::issharedfuncdefined(#"killstreak", #"getmodifieddamageusingdamagetuning"));
  level function_4b34a3c3e3c38647();
  bundle = level.streakglobals.streakbundles["drone_formation_swarm"];
  killstreaks::registerkillstreakdamagedealingweapon("drone_formation_swarm", bundle.var_8903cd068487af84, #"large");
  callback::add(#"player_spawned", &on_player_spawned);
}

function on_player_spawned(params) {
  self.var_f37384dc201982c3 = gettime() + level.var_8b8da69164d7e6b9.var_4b5eaa8c78d3a731;
}

function function_58b64d5387ba6115() {
  bundle = level.streakglobals.streakbundles["drone_formation_swarm"];
  var_83c0b52191840d65 = bundle.var_604dd1561bd04338 ?? "vfx_sat_core_strk_drone_swarm_target_start";
  level._effect["drone_wink"] = loadfxasset(var_83c0b52191840d65);
}

function function_4b34a3c3e3c38647() {
  bundle = level.streakglobals.streakbundles["drone_formation_swarm"];
  var_2e9ffacb97b1ff6e = bundle.var_6117436b88116931.size;
  dronehealth = bundle.var_f61b5bb47434b87e ?? 20;
  level.var_8b8da69164d7e6b9 = {
    #maxhealth: 999999, #var_92b773b38090784f: dronehealth, #collisioncontents: trace::create_contents(1, 1, 0, 1, 1), #var_4b5eaa8c78d3a731: (bundle.var_5503c3c87c31705f ?? 0) * 1000 + level.spawnprotectiontimer * 1000, #var_88735ec78eb56276: (bundle.var_5a9a9effce2004fa ?? 0) * 1000, #var_2e9ffacb97b1ff6e: var_2e9ffacb97b1ff6e, #var_2c0c766a536b66f0: 0, #var_94a14fe6b7c036da: bundle.var_6b70fc2f8a3ebd3d ?? 0, #var_3e13a1f2ade7b4e1: bundle.var_962faf31004489a4 ?? 0, #var_5d1a0cefd56111c5: bundle.var_5bfbe151e7c0a00c ?? 7, #var_e6c758f94c29a858: bundle.var_35eb59fa61167e9b ?? 7, #var_b7cb8179c9e6c729: bundle.var_8903cd068487af84, #var_ca68f807340ec162: (bundle.var_16ea4502c8f4429f ?? 3) * 1000, #var_fb404cacec3dd6dd: bundle.var_5ef6317299304e3a ?? 500, #bundle: bundle, #var_8f3e382f707ca36b: level.mapcenter - (0, 0, 1000)
  };
}

function function_1a6d6bacdf54a2b9(streakinfo = killstreak_utility::createstreakinfo("drone_formation_swarm", self)) {
  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return 0;
    }
  }

  bundle = level.streakglobals.streakbundles["drone_formation_swarm"];
  var_cfd46233f3af1b01 = bundle.deployweaponname ?? "ks_gesture_phone_mp";
  deployresult = killstreakdeploy::streakdeploy_dogesturedeploy(streakinfo, makeweapon(var_cfd46233f3af1b01));

  if(!deployresult) {
    return;
  }

  streakinfo.streakduration = (bundle.var_5255569767b951d8 ?? 30) + level.var_8b8da69164d7e6b9.var_e6c758f94c29a858;

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      return 0;
    }
  }

  self notify(#"munitions_used", "drone_formation_swarm");

  if(isPlayer(self)) {
    if(utility::issharedfuncdefined(#"sound", #"playkillstreakdeploydialog")) {
      self[[utility::getsharedfunc(#"sound", #"playkillstreakdeploydialog")]](streakinfo.streakname);
      var_68dd22d5a51ac3c0 = 2.5;
    }

    thread killstreak_utility::playkillstreaktacomdialog(streakinfo, undefined, #"arrive", undefined, var_68dd22d5a51ac3c0);
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hud"][#"teamplayercardsplash"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self thread[[var_32dbca3143d9c4a5]]("used_" + "drone_formation_swarm", self);
  }

  self.var_e73f627a785541a2[streakinfo.streakname] = 0;
  thread function_4825e787f1e66716(streakinfo);
  return 1;
}

function private function_6d04e9764fbf8f23(bundle) {
  mapoverrides = bundle.var_d9ccc9ad3aa607da;
  var_2fdeeb266e218e37 = getxhashasset(level.mapname);

  foreach(override in mapoverrides) {
    if(override.var_82d5cb54d2450735 == var_2fdeeb266e218e37) {
      return override;
    }
  }
}

function private function_4825e787f1e66716(streakinfo) {
  bundle = level.streakglobals.streakbundles[streakinfo.streakname];
  mapoverrides = function_6d04e9764fbf8f23(bundle);
  var_2e9ffacb97b1ff6e = level.var_8b8da69164d7e6b9.var_2e9ffacb97b1ff6e;
  assert(var_2e9ffacb97b1ff6e >= 1);
  var_2edfeb64c9bbd9e2 = 360 / var_2e9ffacb97b1ff6e;
  var_206402db038a2f37 = level.mapcenter + (mapoverrides.var_5049fb9fc7c3a2a1 ?? 0, mapoverrides.var_da925d21d6272be6 ?? 0, mapoverrides.var_7a4c1e58682daf43 ?? 0);
  self.var_8b8da69164d7e6b9 = {
    #vehicles: []
  };
  var_bf37bc6a3979c7c1 = undefined;
  var_8e4d19f707263067 = undefined;
  thread function_1520d9eb7a9b990b(streakinfo);

  for(i = 0; i < var_2e9ffacb97b1ff6e; i++) {
    var_36b14a79ebc82cb9 = bundle.var_6117436b88116931[i];
    var_547f4fbfb0c5a27 = var_36b14a79ebc82cb9.var_5a835099f0aec21e ?? 0;
    var_77d329f76244e310 = var_36b14a79ebc82cb9.var_9ea8741caaa949f3 ?? 0;
    movementtype = var_36b14a79ebc82cb9.var_25e5f04ae58a6ca ?? #"wander";
    var_e61060af7078bfa5 = var_36b14a79ebc82cb9.var_f7963b8e2f719658 ?? 50;
    var_f05c77bf02ca97c2 = var_36b14a79ebc82cb9.var_a209763ef40b3d05 ?? 30;
    var_d92de1c7b8492b71 = (var_36b14a79ebc82cb9.var_f3050f142ad084c9 ?? 300) * (mapoverrides.var_2f0d61f6f3863fae ?? 1);
    clockwise = var_36b14a79ebc82cb9.var_d86a64007cb7be6f;
    var_71d37611b370eaa9 = var_206402db038a2f37 + (0, 0, var_f05c77bf02ca97c2);
    var_26e827143b537811 = angleclamp(self.angles[1] + 180 + var_2edfeb64c9bbd9e2 * i);
    dir = clockwise ? 90 : -90;
    var_1f9365a7040d3de6 = (anglesToForward((0, var_26e827143b537811, 0)) + anglesToForward((0, var_26e827143b537811 + dir, 0))) * var_d92de1c7b8492b71;
    approachangles = (0, var_26e827143b537811, 0);
    pathgoal = var_71d37611b370eaa9 - anglesToForward(approachangles) * var_d92de1c7b8492b71 + var_1f9365a7040d3de6;

    if(!var_bf37bc6a3979c7c1 || var_bf37bc6a3979c7c1 > var_71d37611b370eaa9[2]) {
      var_bf37bc6a3979c7c1 = var_71d37611b370eaa9[2];
    }

    if(!var_8e4d19f707263067 || var_8e4d19f707263067 < var_71d37611b370eaa9[2]) {
      var_8e4d19f707263067 = var_71d37611b370eaa9[2];
    }

    if(movementtype == #"circle") {
      pathgoal = var_71d37611b370eaa9 - anglesToForward(approachangles) * var_d92de1c7b8492b71;
      pathstart = pathgoal - anglesToForward(approachangles) * level.var_8b8da69164d7e6b9.var_3e13a1f2ade7b4e1;
      veh = function_4632e080ac75646f(i, streakinfo, pathstart, pathgoal);
      veh.clockwise = clockwise;
      veh.var_e61060af7078bfa5 = var_e61060af7078bfa5 * (clockwise ? 1 : -1);
      veh.var_d92de1c7b8492b71 = var_d92de1c7b8492b71;
      veh.var_c9d31d5a11421ed3 = var_36b14a79ebc82cb9.var_97377ec36e837ba7;
      veh.var_895934dcc1414cfa = var_36b14a79ebc82cb9.var_75eb5b27f90b1252;

      if(getdvarint(@ "hash_e556d9dc6cc585f8", 0) > 0) {
        veh thread function_e5a28653440198c0(var_d92de1c7b8492b71, var_71d37611b370eaa9);
      }
    } else if(movementtype == #"wander") {
      pathgoal = var_71d37611b370eaa9 - anglesToForward(approachangles) * var_d92de1c7b8492b71 + var_1f9365a7040d3de6;
      clockwise = 1;
      pathstart = pathgoal - anglesToForward(approachangles) * level.var_8b8da69164d7e6b9.var_3e13a1f2ade7b4e1;
      veh = function_4632e080ac75646f(i, streakinfo, pathstart, pathgoal);
      veh.var_e61060af7078bfa5 = var_e61060af7078bfa5;
      veh.var_6aaf51a2d372073a = var_36b14a79ebc82cb9.var_82f295b7a38615f5 ?? 20;
    } else {
      assert("<dev string:x24>");
    }

    if(!isDefined(self.var_8b8da69164d7e6b9.vehicles)) {
      self.var_8b8da69164d7e6b9.vehicles = [];
    }

    self.var_8b8da69164d7e6b9.vehicles[self.var_8b8da69164d7e6b9.vehicles.size] = veh;
    veh rotateTo(approachangles, 1);
    veh.var_36b14a79ebc82cb9 = var_36b14a79ebc82cb9;
    veh.var_547f4fbfb0c5a27 = var_547f4fbfb0c5a27;
    veh.var_77d329f76244e310 = var_77d329f76244e310;
    veh.movementtype = movementtype;
    veh.var_71d37611b370eaa9 = var_71d37611b370eaa9;
    veh.empd = undefined;

    if(getdvarint(@ "hash_69a4f1340fcd6361", 0) > 0) {
      veh thread function_b011b14655f43ecf();
    }

    if(getdvarint(@ "hash_81f6443909ae1049", 0) > 0) {
      veh thread function_5f818377b32d2287();
    }

    if(getdvarint(@ "hash_634d48410ffe9ff4", 0) > 0) {
      veh thread function_bd964012b2ff1ebe();
    }

    if(getdvarint(@ "hash_a6b4a65601b24a2b", 0) > 0) {
      veh thread function_28123691afbf70cc();
    }

    if(getdvarint(@ "hash_1a02650ce2ba5c22", 0) > 0) {
      veh thread function_3829a24a685a6675();
    }

    veh.var_2f90c64ece38d4e3 = undefined;
    veh function_2aa5d372d2378080();

    foreach(tagname, tagnum in veh.var_403c938b88bc99d7) {
      veh setscriptablepartstate(tagname, #"on");
    }

    veh thread function_6909d1b14fefbb81();
    level.var_8b8da69164d7e6b9.var_2c0c766a536b66f0++;
    waitframe();
  }

  foreach(veh in self.var_8b8da69164d7e6b9.vehicles) {
    if(var_bf37bc6a3979c7c1 && var_8e4d19f707263067 && var_bf37bc6a3979c7c1 > 0 && var_8e4d19f707263067 > 0 && var_bf37bc6a3979c7c1 != var_8e4d19f707263067) {
      veh.var_461a5ffa48ca520b = 1 - (veh.var_71d37611b370eaa9[2] - var_bf37bc6a3979c7c1) / (var_8e4d19f707263067 - var_bf37bc6a3979c7c1);
      continue;
    }

    veh.var_461a5ffa48ca520b = 0;
  }

  thread function_23cda5bbe1a1d42d(var_71d37611b370eaa9, self.var_8b8da69164d7e6b9.vehicles);
  thread function_e5dbe06dd6359aab();

  if(isDefined(self.owner)) {
    self.owner val::set("drone_swarm", "killstreaks", 0);
  }
}

function private function_6909d1b14fefbb81() {
  veh = self;
  randint = randomint(4);
  veh setscriptablepartstate(#"formation_animations", "intro_" + randint);
  veh thread function_b1ddbc8ae14a13b2();
  veh function_a0c6a2ee16f3a376();
  veh setscriptablepartstate(#"formation_animations", "idle_" + randint);
  veh function_25e4bf4c8ab43f0f();
  veh.var_aba92588804fb442 = 1;
  bundle = veh.owner killstreak::function_85b2d8e857ab4898("drone_formation_swarm");
  var_566eb558271351e1 = bundle.var_5255569767b951d8 ?? 30;
  result = veh utility::waittill_any_timeout(var_566eb558271351e1, "emp_fx_complete", "vSXmPNBRsboHejvxmSYB");
  veh.var_aba92588804fb442 = 0;
  veh notify(#"hash_bfb625e57075eb3c");

  if(result == "timeout") {
    veh.owner notify(#"hash_cbdc56fabddc7cf1");
  }

  veh.var_2f90c64ece38d4e3 = 1;

  if(veh.health <= 0 || result == "vSXmPNBRsboHejvxmSYB") {
    veh function_3bbdb1f5710507c1();
  } else {
    veh function_6a360f9c632a2b37();
  }

  veh setscriptablepartstate(#"formation_animations", #"none");
  veh function_dc02021c891d9e3();
  veh notify(#"hash_ca4f09dca12d8729");

  if(veh.var_72b1e09e96a28cbb) {
    veh.var_72b1e09e96a28cbb delete();
  }

  veh delete();
}

function private function_4632e080ac75646f(idx, streakinfo, pathstart, pathgoal) {
  spawndata = spawnStruct();
  spawndata.angles = (0, 0, 0);
  spawndata.origin = pathstart;
  spawndata.vehicletype = "veh_sat_drone_formation_swarm";
  spawndata.targetname = "swarm";
  spawndata.damageableparts = [];
  bundle = level.streakglobals.streakbundles[streakinfo.streakname];
  veh = spawn("script_model", level.var_8b8da69164d7e6b9.var_8f3e382f707ca36b);
  veh.var_72b1e09e96a28cbb = spawn("script_model", level.var_8b8da69164d7e6b9.var_8f3e382f707ca36b);
  veh setModel(bundle.var_7710cd918c8d9886);
  scriptmodelsetweapon(veh, bundle.var_8903cd068487af84);
  veh.vehiclename = "drone_formation_swarm";
  veh setCanDamage(1);
  veh.origin = pathstart;
  veh.streakinfo = streakinfo;
  veh.team = self.team;
  veh setotherent(self);
  veh.owner = self;
  veh.maxhealth = level.var_8b8da69164d7e6b9.maxhealth;
  veh.health = level.var_8b8da69164d7e6b9.maxhealth;
  veh.pathstart = pathstart;
  veh.pathgoal = pathgoal;
  var_92b773b38090784f = level.var_8b8da69164d7e6b9.var_92b773b38090784f;

  for(i = 1; i <= 16; i++) {
    tagname = function_adfd5d56653d5bf(i);
    spawndata.damageableparts[tagname] = {
      #blockbulletdamage: 1, #blockexplosivedamage: 1, #explosivedamagehealthvalue: var_92b773b38090784f, #healthvalue: var_92b773b38090784f
    };
  }

  if(utility::issharedfuncdefined(#"killstreak", #"addtoactivekillstreaklist")) {
    veh[[utility::getsharedfunc(#"killstreak", #"addtoactivekillstreaklist")]](streakinfo.streakname, "Killstreak_Air", self, 0, level.var_8b8da69164d7e6b9.headicon_enable, 100);
  }

  vehicle_damage::get_data(veh.vehiclename, 1);
  vehicle_damage::activate_parts(veh, spawndata);
  vehicledata = vehicle_damage::get_data(veh.vehiclename);
  vehicledata.damageableparts = veh.damageableparts;
  veh thread function_582bca02b3ab9c1b();
  veh thread function_1d4b2ddcea3fc10();

  if(level.var_36218e71baa7e689) {
    level.var_89fe7f9fa2bc945d[level.var_89fe7f9fa2bc945d.size] = veh;
  }

  if(level.var_36218e71baa7e689) {
    veh.var_c5ccf9dff3b5e393 = &function_9ce825dfe1c2fa21;
  }

  if(getdvarint(@ "hash_151bfe36ac5e512e", 0) > 0) {
    if(!isDefined(level.var_8b8da69164d7e6b9.vehicles)) {
      level.var_8b8da69164d7e6b9.vehicles = [];
    }

    if(!isDefined(level.var_8b8da69164d7e6b9.vehicles)) {
      level.var_8b8da69164d7e6b9.vehicles = [];
    }

    level.var_8b8da69164d7e6b9.vehicles[level.var_8b8da69164d7e6b9.vehicles.size] = veh;
  }

  return veh;
}

function function_e5dbe06dd6359aab() {
  level endon(#"game_ended");
  self endon(#"death", #"explode");

  while(true) {
    level waittill(#"hash_7d716025a495d275", player, missile);
    missile thread function_19173f64ee5ea20e(self, player);
  }
}

function function_19173f64ee5ea20e(var_9fb2e0bb25c22d88, var_9ceac3f425d0e5a6) {
  level endon(#"game_ended");
  self endon(#"death", #"exploded");

  while(var_9fb2e0bb25c22d88.var_8b8da69164d7e6b9.vehicles) {
    foreach(veh in var_9fb2e0bb25c22d88.var_8b8da69164d7e6b9.vehicles) {
      if(self && veh.health && veh.health > 0) {
        var_2bffe4cd095fe7a8 = distancesquared(self.origin, veh.origin);

        if(var_2bffe4cd095fe7a8 < 40000) {
          missiledamage = level.var_8b8da69164d7e6b9.maxhealth;
          self radiusdamage(self.origin, 1536, missiledamage, missiledamage, var_9ceac3f425d0e5a6, "MOD_EXPLOSIVE", self.weapon_name);
          waitframe();

          if(self.owner) {
            damageisfatal = veh.health <= 0;

            if(damageisfatal) {
              var_cf8e9b1ae515338 = veh.owner && self.owner == veh.owner;

              if(!var_cf8e9b1ae515338) {
                self.owner thread points::doscoreevent(#"hash_19f6493288ae95e");
              }

              if(veh) {
                veh notify(#"death");
              }
            }
          }
        }
      }
    }

    waitframe();
  }
}

function function_1d4b2ddcea3fc10() {
  level endon(#"game_ended");
  self endon(#"death", #"explode");

  while(true) {
    level waittill(#"hash_ce76d1b9712b5276", player, missile, locktarget);

    if(locktarget != self) {
      continue;
    }

    missile thread function_dccc13d5e93cba49(locktarget, player);
  }
}

function function_dccc13d5e93cba49(target, player) {
  level endon(#"game_ended");
  self endon(#"death");
  var_cbcc012ebe52048d = target getpointinbounds(0, 0, 0);
  var_65f403bd0dfc82ed = distancesquared(self.origin, var_cbcc012ebe52048d);

  while(true) {
    if(target) {
      var_272b807f84cb36e6 = target getpointinbounds(0, 0, 0);
    } else {
      var_272b807f84cb36e6 = var_cbcc012ebe52048d;
    }

    var_cbcc012ebe52048d = var_272b807f84cb36e6;
    var_2bffe4cd095fe7a8 = distancesquared(self.origin, var_272b807f84cb36e6);

    if(var_2bffe4cd095fe7a8 < var_65f403bd0dfc82ed) {
      var_65f403bd0dfc82ed = var_2bffe4cd095fe7a8;
    }

    if(var_2bffe4cd095fe7a8 > var_65f403bd0dfc82ed) {
      if(var_2bffe4cd095fe7a8 > 2359296) {
        return;
      }

      waitframe();
      missiledamage = level.var_8b8da69164d7e6b9.maxhealth;
      self radiusdamage(self.origin, 1536, missiledamage, missiledamage, player, "MOD_EXPLOSIVE", self.weapon_name);
      self hide();
      self notify(#"deleted");
      waitframe();

      if(self.owner) {
        damageisfatal = target.health <= 0;

        if(damageisfatal) {
          var_cf8e9b1ae515338 = target.owner && self.owner == target.owner;

          if(!var_cf8e9b1ae515338) {
            self.owner thread points::doscoreevent(#"hash_19f6493288ae95e");
          }
        }
      }

      waitframe();

      if(self.killcament) {
        self.killcament delete();
      }

      self delete();
    }

    waitframe();
  }
}

function function_9ce825dfe1c2fa21(data) {
  level endon(#"game_ended");
  veh = self;
  veh.owner notify(#"hash_cbdc56fabddc7cf1");
  maxdelay = 3;
  delay = veh.var_461a5ffa48ca520b * maxdelay + randomfloatrange(0, maxdelay / 10);
  veh.empd = 1;
  wait delay;

  if(!self.streakinfo.var_b9e621acb40af602 && self.owner) {
    self.owner thread killstreak_utility::playkillstreaktacomdialog(self.streakinfo, undefined, #"destroyed");
    self.streakinfo.var_b9e621acb40af602 = 1;
  }

  if(veh) {
    veh setscriptablepartstate(#"sounds", #"empd");
  }

  var_b8a4e90aebff6ff5 = 0;

  foreach(var_b608e101c59bdee0 in veh.var_8bb5d8c3cd3b161a) {
    if(!veh) {
      break;
    }

    if(var_b608e101c59bdee0.tagname) {
      veh setscriptablepartstate(var_b608e101c59bdee0.tagname, #"empd");
      veh setscriptablepartstate(var_b608e101c59bdee0.var_169a159b05da2a81, #"off");
    }

    veh function_2984e1cc1b3de267(var_b608e101c59bdee0);
    var_b8a4e90aebff6ff5++;
    waitframe();
  }

  if(!self.streakinfo.var_529e5994d90299db && data.attacker) {
    if(isDefined(level.sharedfuncs[#"player"][#"doscoreevent"])) {
      data.attacker thread[[level.sharedfuncs[#"player"][#"doscoreevent"]]](#"hash_19f6493288ae95e", data.objweapon, undefined, undefined, data.victim);
    }

    self.streakinfo.var_529e5994d90299db = 1;
  }

  if(veh) {
    veh notify(#"death");
  }

  waitframe();
  wait 4;

  if(veh) {
    foreach(tagname, tagnum in veh.var_403c938b88bc99d7) {
      veh setscriptablepartstate(tagname, #"hide_vfx_and_collision");
    }

    veh notify(#"emp_fx_complete");
    veh setscriptablepartstate(#"sounds", #"off");
    veh stopsounds();
  }
}

function private function_582bca02b3ab9c1b() {
  veh = self;
  level endon(#"game_ended");
  veh endon(#"death");
  targetent = veh getentitynumber();

  while(true) {
    veh waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor, time);
    var_cf8e9b1ae515338 = veh.owner && attacker == veh.owner;

    if(!isPlayer(attacker) || self.team && attacker.team && self.team == attacker.team && !var_cf8e9b1ae515338) {
      continue;
    }

    data = {
      #damage: damage, #point: point, #meansofdeath: meansofdeath, #partname: partname, #objweapon: objweapon, #attacker: attacker
    };
    function_6523aee1b89ebf4b(data);
    var_81430703f4f6c83d = vehicle_damage::function_eefd0f962152cc9f(veh, data, damage);
    damageisfatal = veh.damageableparts[partname].healthvalue <= 0;

    if(isDefined(attacker)) {
      var_7731d58f6f82f082 = {
        #mod: meansofdeath, #direction_vec: direction_vec, #point: point, #objweapon: objweapon, #victim: veh
      };
      attacker damagefeedback::updatedamagefeedback("hitequip", damageisfatal, 0, "hitequip", undefined, 1, targetent, undefined, undefined, var_7731d58f6f82f082);

      if(damageisfatal) {
        if(!var_cf8e9b1ae515338) {
          attacker thread points::doscoreevent(#"destroyed_drone_formation_swarm", objweapon);
        }

        continue;
      }
    }

    if(veh.health <= 0) {
      return;
    }
  }
}

function private function_6523aee1b89ebf4b(data) {
  if(level.var_deb9d2b3de25799b) {
    bundle = level.streakglobals.streakbundles["drone_formation_swarm"];
    data.damage = self[[utility::getsharedfunc(#"killstreak", #"getmodifieddamageusingdamagetuning")]](data.attacker, data.objweapon, data.meansofdeath, data.damage, self.maxhealth, bundle.var_20cb8f4e47f3353e, data);
  }
}

function private function_2aa5d372d2378080() {
  vehicleref = vehicle::get_ref();
  self.var_403c938b88bc99d7 = [];
  self.var_8bb5d8c3cd3b161a = [];

  for(i = 1; i <= 16; i++) {
    data = {
      #target: undefined, #var_169a159b05da2a81: function_bb31a2c49f76f55e(i), #tagname: function_adfd5d56653d5bf(i), #var_91b267d58c7d2bfb: i
    };
    self.var_8bb5d8c3cd3b161a[i] = data;
    self.var_403c938b88bc99d7[data.tagname] = i;
    vehicle_damage::function_ec222609915dafe4(vehicleref, data.tagname, &function_221b48afca63ac62);
  }
}

function private function_221b48afca63ac62(veh, damagedata) {
  var_91b267d58c7d2bfb = veh.var_403c938b88bc99d7[damagedata.partname];
  var_b608e101c59bdee0 = veh.var_8bb5d8c3cd3b161a[var_91b267d58c7d2bfb];
  veh function_2984e1cc1b3de267(var_b608e101c59bdee0);
  veh setscriptablepartstate(#"sounds", #"drone_destroyed");
  wait 4;
  veh setscriptablepartstate(damagedata.partname, #"hide_vfx_and_collision");
  veh setscriptablepartstate(var_b608e101c59bdee0.var_169a159b05da2a81, #"off");
  veh setscriptablepartstate(#"sounds", #"off");
}

function private function_a0c6a2ee16f3a376() {
  veh = self;
  wait veh.var_547f4fbfb0c5a27;
  var_a80e07e8753821cd = veh.origin - veh.pathgoal;
  veh.var_72b1e09e96a28cbb.origin = veh.var_71d37611b370eaa9 + var_a80e07e8753821cd;
  veh linkTo(veh.var_72b1e09e96a28cbb);
  veh.var_72b1e09e96a28cbb moveTo(veh.var_71d37611b370eaa9, level.var_8b8da69164d7e6b9.var_e6c758f94c29a858, 0, level.var_8b8da69164d7e6b9.var_e6c758f94c29a858 / 2);
  wait level.var_8b8da69164d7e6b9.var_e6c758f94c29a858;
}

function private function_25e4bf4c8ab43f0f() {
  veh = self;

  if(veh.movementtype == #"circle") {
    veh thread function_262354828d281d00();
    return;
  }

  if(veh.movementtype == #"wander") {
    veh thread function_e7c35a5edbebf91d();
    return;
  }

  assertmsg("<dev string:x50>");
}

function private function_22b3a6054e153561(var_56cde73f3adfa1cf) {
  veh = self;
  veh endon(#"hash_bfb625e57075eb3c");
  veh endon(#"death");
  level endon(#"game_ended");
  bundle = veh.owner killstreak::function_85b2d8e857ab4898("drone_formation_swarm");
  var_566eb558271351e1 = bundle.var_5255569767b951d8 ?? 30;
  var_56cde73f3adfa1cf = gettime() + var_566eb558271351e1 * 1000;

  while(gettime() < var_56cde73f3adfa1cf) {
    if(veh.movedir) {
      veh.origin += veh.movedir * veh.currspeed * level.framedurationseconds;
    }

    waitframe();
  }
}

function private function_7bf5352afa7f14e0() {
  veh = self;
  x = veh.origin[0] - veh.var_71d37611b370eaa9[0];
  y = veh.origin[1] - veh.var_71d37611b370eaa9[1];
  var_1342e6959d4b5e03 = x == 0 ? y >= 0 ? 90 : -90 : atan(y / x);

  if(var_1342e6959d4b5e03 < 0) {
    var_1342e6959d4b5e03 += 360;
  }

  if(x < 0) {
    var_1342e6959d4b5e03 += 180;
  }

  angleclamp(var_1342e6959d4b5e03);
  return var_1342e6959d4b5e03;
}

function private function_696ddf25eb0c7293(origin, target) {
  forward = vectorNormalize(target - origin);
  right = vectorNormalize(vectorcross(forward, (0, 0, 1)));
  up = vectorNormalize(vectorcross(right, forward));
  return axistoangles(forward, right, up);
}

function private function_262354828d281d00() {
  veh = self;
  veh endon(#"hash_bfb625e57075eb3c");
  veh endon(#"death");
  level endon(#"game_ended");
  bundle = veh.owner killstreak::function_85b2d8e857ab4898("drone_formation_swarm");
  var_566eb558271351e1 = bundle.var_5255569767b951d8 ?? 30;
  var_f44c2960b4ec7f4 = min(var_566eb558271351e1 / 4, 3);
  veh.var_72b1e09e96a28cbb rotatevelocity((0, veh.var_e61060af7078bfa5 * -1, 0), var_566eb558271351e1 + 3, var_f44c2960b4ec7f4, var_f44c2960b4ec7f4);
  var_901ca6178755a09d = veh.angles;
  var_cdadcc0e17b1579 = bundle.var_4ad0506b88606d82 ?? 0;
  var_fc20d9ab55d09928 = bundle.var_94d4b7fff9d9e0e1 ?? 2;
  var_a38e77283cec7cfa = bundle.var_3ae2bea0eb38ddd7 ?? 5;
  veh thread function_29a8b9d642938af9(var_566eb558271351e1, var_cdadcc0e17b1579, var_fc20d9ab55d09928, var_a38e77283cec7cfa);

  if(veh.var_c9d31d5a11421ed3) {
    if(veh.var_895934dcc1414cfa) {
      veh function_df5739f0bfd07279(function_696ddf25eb0c7293(veh.var_71d37611b370eaa9, veh.origin), 2, 1, 1);
    }

    return;
  }

  while(true) {
    veh.angles = var_901ca6178755a09d;
    waitframe();
  }
}

function private function_29a8b9d642938af9(var_566eb558271351e1, var_cdadcc0e17b1579, var_fc20d9ab55d09928, var_a38e77283cec7cfa) {
  veh = self;
  veh endon(#"hash_bfb625e57075eb3c");
  veh endon(#"death");
  level endon(#"game_ended");

  if(var_cdadcc0e17b1579 <= 0) {
    return;
  }

  var_56cde73f3adfa1cf = gettime() + var_566eb558271351e1 * 1000;
  var_636f59368d7642 = gettime() + var_566eb558271351e1 * 1000 - var_a38e77283cec7cfa * 1000;
  basepos = veh.var_72b1e09e96a28cbb.origin;

  while(gettime() < var_636f59368d7642) {
    var_17fcc095490940e0 = randomfloatrange(0, var_cdadcc0e17b1579 * 2) - var_cdadcc0e17b1579;
    var_35a3e1163c2b88d0 = randomfloatrange(var_fc20d9ab55d09928, var_a38e77283cec7cfa);
    desiredpos = (basepos[0], basepos[1], basepos[2] + var_17fcc095490940e0);
    veh.var_72b1e09e96a28cbb moveTo(desiredpos, var_35a3e1163c2b88d0, var_35a3e1163c2b88d0 / 4, var_35a3e1163c2b88d0 / 4);
    wait var_35a3e1163c2b88d0;
  }

  var_933fa5a4b2c5d19 = (var_56cde73f3adfa1cf - gettime()) * 0.001;
  veh.var_72b1e09e96a28cbb moveTo(basepos, var_933fa5a4b2c5d19, var_933fa5a4b2c5d19 / 4, var_933fa5a4b2c5d19 / 4);
}

function private function_e7c35a5edbebf91d() {
  veh = self;
  veh endon(#"hash_bfb625e57075eb3c");
  veh endon(#"death");
  level endon(#"game_ended");
  mapradius = level.mapsize * 0.5;
  veh thread function_22b3a6054e153561();

  while(veh) {
    nextpos = veh function_ff9a943d53d50d59(mapradius);
    var_9d800cdf765e0a1b = randomfloatrange(5, 10);

    if(getdvarint(@ "hash_501936329df6d62d", 0) > 0) {
      veh thread function_fe6e1850bf8b86a6(nextpos, var_9d800cdf765e0a1b);
    }

    veh function_542b87b67ac984b0(nextpos);
    wait var_9d800cdf765e0a1b;
    nextpos = veh function_4f6afb3f4ed96bc4();
    var_9d800cdf765e0a1b = randomfloatrange(5, 10);

    if(getdvarint(@ "hash_501936329df6d62d", 0) > 0) {
      veh thread function_fe6e1850bf8b86a6(nextpos, var_9d800cdf765e0a1b);
    }

    veh function_542b87b67ac984b0(nextpos);
    wait var_9d800cdf765e0a1b;
    waitframe();
  }
}

function private function_542b87b67ac984b0(destination) {
  veh = self;
  veh endon(#"hash_bfb625e57075eb3c");
  veh endon(#"death");
  level endon(#"game_ended");
  veh.currspeed = 0;
  veh.movedir = vectorNormalize(destination - veh.origin);
  topspeed = self.var_e61060af7078bfa5 * 17.6;
  acceleration = self.var_6aaf51a2d372073a * 17.6;
  totaldistance = distance(destination, veh.origin);
  var_7843d99347e64c30 = topspeed / acceleration;
  var_10ec39e37db8c602 = 0.5 * acceleration * squared(var_7843d99347e64c30);
  totaldistance = distance(veh.origin, destination);

  if(var_10ec39e37db8c602 * 2 <= totaldistance) {
    remainingdistance = totaldistance - 2 * var_10ec39e37db8c602;
    var_14c797a6f8092d10 = remainingdistance / topspeed;
    totaltime = 2 * var_7843d99347e64c30 + var_14c797a6f8092d10;
    var_46f7a961c4126bb2 = gettime() + var_7843d99347e64c30 * 1000;

    while(gettime() < var_46f7a961c4126bb2) {
      veh.currspeed += acceleration * level.framedurationseconds;
      waitframe();
    }

    veh.currspeed = topspeed;
    var_a0f4df7dfa476ec1 = gettime() + var_14c797a6f8092d10 * 1000;
    wait var_14c797a6f8092d10;
    var_dd3ac321f4bfa778 = gettime() + var_7843d99347e64c30 * 1000;

    while(gettime() < var_dd3ac321f4bfa778) {
      veh.currspeed -= acceleration * level.framedurationseconds;
      waitframe();
    }
  } else {
    maxdistance = totaldistance / 2;
    var_523c43c797cd81f = sqrt(2 * maxdistance / acceleration);
    var_46f7a961c4126bb2 = gettime() + var_523c43c797cd81f * 1000;

    while(gettime() < var_46f7a961c4126bb2) {
      veh.currspeed += acceleration * level.framedurationseconds;
      waitframe();
    }

    var_dd3ac321f4bfa778 = gettime() + var_523c43c797cd81f * 1000;

    while(gettime() < var_dd3ac321f4bfa778) {
      veh.currspeed -= acceleration * level.framedurationseconds;
      waitframe();
    }
  }

  veh.currspeed = 0;
  veh moveTo(destination, 1);
}

function private function_4f6afb3f4ed96bc4() {
  veh = self;
  var_62093dd3fdacd009 = veh.var_71d37611b370eaa9[0] - veh.origin[0];
  var_468fe26da7803bd6 = veh.var_71d37611b370eaa9[1] - veh.origin[1];
  navpos = getclosestpointonnavmesh(veh.var_71d37611b370eaa9 + (var_62093dd3fdacd009, var_468fe26da7803bd6, 0));
  nextpos = (navpos[0], navpos[1], veh.origin[2]);
  return nextpos;
}

function private function_ff9a943d53d50d59(mapradius) {
  veh = self;
  var_639794d3fec083a5 = utility::getrandompointincircle(veh.var_71d37611b370eaa9, mapradius);
  navpos = getclosestpointonnavmesh(var_639794d3fec083a5);
  nextpos = (navpos[0], navpos[1], veh.origin[2]);
  return nextpos;
}

function private function_3bbdb1f5710507c1() {
  veh = self;
  level endon(#"game_ended");

  if(!veh) {
    return;
  }

  veh setscriptablepartstate(#"formation_destruction", #"explode");

  foreach(var_b608e101c59bdee0 in veh.var_8bb5d8c3cd3b161a) {
    if(var_b608e101c59bdee0.tagname) {
      veh setscriptablepartstate(var_b608e101c59bdee0.tagname, #"death");
      veh setscriptablepartstate(var_b608e101c59bdee0.var_169a159b05da2a81, #"off");
    }

    veh function_2984e1cc1b3de267(var_b608e101c59bdee0);
    waitframe();
  }

  wait 4;

  if(veh) {
    foreach(tagname, tagnum in veh.var_403c938b88bc99d7) {
      veh setscriptablepartstate(tagname, #"hide_vfx_and_collision");
    }

    veh setscriptablepartstate(#"sounds", #"off");
    veh stopsounds();
  }
}

function private function_6a360f9c632a2b37() {
  veh = self;
  level endon(#"game_ended");
  wait veh.var_77d329f76244e310;
  var_1342e6959d4b5e03 = veh function_7bf5352afa7f14e0();
  var_1342e6959d4b5e03 += veh.clockwise ? -90 : 90;
  var_47a9effa30b6a380 = (cos(var_1342e6959d4b5e03), sin(var_1342e6959d4b5e03), 0) * level.var_8b8da69164d7e6b9.var_94a14fe6b7c036da;
  veh.var_72b1e09e96a28cbb moveTo(var_47a9effa30b6a380, level.var_8b8da69164d7e6b9.var_5d1a0cefd56111c5, level.var_8b8da69164d7e6b9.var_5d1a0cefd56111c5);

  if(!veh.empd) {
    veh setscriptablepartstate(#"sounds", #"outro");
  }

  wait level.var_8b8da69164d7e6b9.var_5d1a0cefd56111c5;
  veh setscriptablepartstate(#"sounds", #"off");
  veh stopsounds();
}

function private function_449240cfc5f671f9(var_169a159b05da2a81, var_633880f2fdef00f7) {
  veh = self;
  veh endon(#"death");
  veh endon(#"hash_ca4f09dca12d8729");
  level endon(#"game_ended");

  if(var_169a159b05da2a81) {
    wait var_633880f2fdef00f7;
    self setscriptablepartstate(var_169a159b05da2a81, #"on");
    wait 2;
    self setscriptablepartstate(var_169a159b05da2a81, #"off");
  }
}

function private function_b1ddbc8ae14a13b2() {
  veh = self;
  veh endon(#"death");
  veh endon(#"hash_ca4f09dca12d8729");
  level endon(#"game_ended");

  if(!isDefined(level.var_8b8da69164d7e6b9.var_d430c290f1ff70d6)) {
    level.var_8b8da69164d7e6b9.var_d430c290f1ff70d6 = [0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 1, 1, 0, 0, 0, 1, 1, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 1, 0, 1, 1, 0, 0, 1, 0, 1, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 0, 0, 0, 1, 1, 0, 1, 1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1, 1, 1, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 1, 0, 1, 0, 1, 1, 0, 1, 1, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 1, 0, 1, 0, 0, 0, 0];
  }

  if(!isDefined(level.var_8b8da69164d7e6b9.var_eb7512472636c0e3)) {
    level.var_8b8da69164d7e6b9.var_eb7512472636c0e3 = [0.7347, 1, 0.7143, 0.9796, 0.5306, 0.4082, 0.8571, 0.9388, 0.1837, 0.7755, 0.1429, 0.0612, 0.9592, 0.1224, 0.3265, 0.5714, 0.3061, 0.6939, 0.7959, 0.2449, 0.8163, 0.5102, 0.4286, 0.3469, 0.4694, 0.898, 0.2653, 0.6735, 0.3673, 0.7551, 0.4898, 0.2245, 0.8776, 0.2857, 0.8367, 0.3878, 0.1633, 0.0408, 0.6327, 0.551, 0.0204, 0.5918, 0, 0.6531, 0.6122, 0.2041, 0.102, 0.9184, 0.0816, 0.449];
  }

  var_a752e4d1b52d795a = randomintrange(0, level.var_8b8da69164d7e6b9.var_d430c290f1ff70d6.size);
  var_fce9ee7192b6947d = randomintrange(0, 11);
  var_85dd8e34f4c784dc = randomintrange(0, level.var_8b8da69164d7e6b9.var_eb7512472636c0e3.size);
  var_f3b74306a457ef0b = randomintrange(0, 7);

  while(true) {
    foreach(var_b608e101c59bdee0 in veh.var_8bb5d8c3cd3b161a) {
      if(level.var_8b8da69164d7e6b9.var_d430c290f1ff70d6[var_a752e4d1b52d795a]) {
        var_633880f2fdef00f7 = level.var_8b8da69164d7e6b9.var_eb7512472636c0e3[var_85dd8e34f4c784dc];
        veh thread function_449240cfc5f671f9(var_b608e101c59bdee0.var_169a159b05da2a81, var_633880f2fdef00f7);
        var_85dd8e34f4c784dc += var_f3b74306a457ef0b;
        var_85dd8e34f4c784dc %= level.var_8b8da69164d7e6b9.var_eb7512472636c0e3.size;
      }

      var_a752e4d1b52d795a += var_fce9ee7192b6947d;
      var_a752e4d1b52d795a %= level.var_8b8da69164d7e6b9.var_d430c290f1ff70d6.size;
    }

    wait 3;
  }
}

function private function_dc02021c891d9e3() {
  veh = self;
  level.var_8b8da69164d7e6b9.var_2c0c766a536b66f0--;

  if(level.var_8b8da69164d7e6b9.var_2c0c766a536b66f0 == 0) {
    if(self.owner) {
      self.owner val::set("drone_swarm", "killstreaks", 1);
    }

    level callback::callback(#"killstreak_finish_use", {
      #streakinfo: veh.streakinfo
    });

    if(self.owner) {
      self.owner killstreak_utility::recordkillstreakendstats(veh.streakinfo);
    }
  }

  if(getdvarint(@ "hash_151bfe36ac5e512e", 0) > 0) {
    level thread function_6f27bdfa85d0c11d();
  }
}

function private function_23cda5bbe1a1d42d(var_71d37611b370eaa9, vehicles) {
  level endon(#"game_ended");
  self endon(#"hash_cbdc56fabddc7cf1");

  if(level.teambased && isDefined(self.team)) {
    enemyteam = team_utility::getenemyteams(self.team);
  }

  var_fb404cacec3dd6dd = level.var_8b8da69164d7e6b9.var_fb404cacec3dd6dd ?? 500;
  bundle = killstreak::function_85b2d8e857ab4898("drone_formation_swarm");
  var_566eb558271351e1 = bundle.var_5255569767b951d8 ?? 30;
  var_e041b85a7c4f2997 = bundle.var_ad671173c0213e56 ?? 2;
  endtimems = gettime() + var_566eb558271351e1 * 1000;

  while(gettime() < endtimems) {
    targets = isDefined(enemyteam) ? getplayersandaiarrayinradius(var_71d37611b370eaa9, var_fb404cacec3dd6dd, enemyteam) : getplayersandaiarrayinradius(var_71d37611b370eaa9, var_fb404cacec3dd6dd);

    foreach(target in targets) {
      if(!target) {
        continue;
      }

      if(target == self) {
        continue;
      }

      if(target.var_374b12304be35ea8) {
        continue;
      }

      currenttime = gettime();

      if(target.var_a736fceede2f3c48 > currenttime) {
        continue;
      }

      if(target.var_8e3d213ca89049db >= var_e041b85a7c4f2997) {
        target.var_8e3d213ca89049db = 0;
      }

      if(isPlayer(target)) {
        if(target.var_f37384dc201982c3 > currenttime) {
          continue;
        }

        if(isDefined(target.perks["specialty_blindeye"])) {
          continue;
        }
      }

      entnum = target getentitynumber();

      if(level.activekillstreaks[entnum]) {
        target.var_374b12304be35ea8 = 1;
        continue;
      }

      var_e45f62a4ff38dc9f = undefined;
      var_4cce10a297137aa8 = undefined;
      var_3870c30ec9fba455 = undefined;

      foreach(veh in vehicles) {
        if(veh.var_aba92588804fb442 && !veh.empd) {
          var_3f40407edd3d9eee = target.origin - veh.origin;
          var_d6a2d43f0f41fd57 = anglesToForward(veh.angles);
          dotproduct = vectordot2(var_3f40407edd3d9eee, var_d6a2d43f0f41fd57);

          if(!var_e45f62a4ff38dc9f) {
            var_e45f62a4ff38dc9f = veh;
            var_4cce10a297137aa8 = dotproduct;
            rayorigin = veh.var_8bb5d8c3cd3b161a[0] ? veh gettagorigin(veh.var_8bb5d8c3cd3b161a[0].tagname) : veh.origin;
            trace = trace::ray_trace(rayorigin, target.origin, veh, level.var_8b8da69164d7e6b9.collisioncontents);
            var_3870c30ec9fba455 = trace["entity"] == target ? 1 : 0;
            continue;
          }

          if(var_4cce10a297137aa8 < dotproduct || !var_3870c30ec9fba455) {
            rayorigin = veh.var_8bb5d8c3cd3b161a[0] ? veh gettagorigin(veh.var_8bb5d8c3cd3b161a[0].tagname) : veh.origin;
            trace = trace::ray_trace(rayorigin, target.origin, veh, level.var_8b8da69164d7e6b9.collisioncontents);
            var_a0b7c97bde8a8f3 = trace["entity"] == target ? 1 : 0;

            if(var_a0b7c97bde8a8f3) {
              var_e45f62a4ff38dc9f = veh;
              var_4cce10a297137aa8 = dotproduct;
              var_3870c30ec9fba455 = var_a0b7c97bde8a8f3;

              if(var_4cce10a297137aa8 > 0.707) {
                break;
              }
            }
          }
        }
      }

      if(var_e45f62a4ff38dc9f) {
        var_b608e101c59bdee0 = var_e45f62a4ff38dc9f function_8fbd471fbcf5580a(target);

        if(var_b608e101c59bdee0) {
          var_e45f62a4ff38dc9f setscriptablepartstate(var_b608e101c59bdee0.tagname, #"hide_vfx_and_collision");
          var_e45f62a4ff38dc9f setscriptablepartstate(var_b608e101c59bdee0.var_169a159b05da2a81, #"off");
          missile = var_e45f62a4ff38dc9f function_befb2b13d76f964c(var_b608e101c59bdee0);
          missile thread function_f7e8ccf6645f5281(var_e45f62a4ff38dc9f);
          var_e45f62a4ff38dc9f thread function_72843ffb162ed61e(missile);
          var_e45f62a4ff38dc9f.var_8090d752ba8d7531 = 0;

          if(isPlayer(target)) {
            playfxontagforclients(utility::getfx("drone_wink"), var_e45f62a4ff38dc9f, var_b608e101c59bdee0.tagname, target);
            target playsoundtoplayer("kls_sat_drone_swarm_target_acquired", target);
          }
        }
      }

      waitframe();
    }

    waitframe();
  }

  function_c4f9344634db0538(var_71d37611b370eaa9, var_fb404cacec3dd6dd);
}

function private function_72843ffb162ed61e(missile) {
  veh = self;
  target = missile.var_b608e101c59bdee0.target;
  missile function_5e956ca1f251e3ee(veh, target);

  if(missile.var_b608e101c59bdee0.var_ab64297446d37799) {
    missile unlink();
    missile.killcament = spawn("script_model", missile.origin + anglesToForward(missile.angles) * -75 - anglestoright(missile.angles) * 0 - anglestoup(missile.angles) * 25);
    missile.killcament.origin = missile.origin + anglesToForward(missile.angles) * -75 - anglestoright(missile.angles) * 0 - anglestoup(missile.angles) * 25;
    missile.killcament.starttime = gettime();
    missile.killcament setModel("tag_origin");
    missile.killcament linkTo(missile, "tag_origin");
    missile.killcament namespace_9d8e359c3b1041e5::setscriptmoverkillcamsharedfunc("missile", 25, 75);
    missile thread function_1d7ec672c9b2bc06(target);
    missile thread function_661511a36bd1f1d9(target);
    return;
  }

  if(missile) {
    missile thread function_648b479ca87c6922(veh);
  }
}

function function_661511a36bd1f1d9(target) {
  level endon(#"game_ended");
  var_cbcc012ebe52048d = target getpointinbounds(0, 0, 0);
  var_65f403bd0dfc82ed = distancesquared(self.origin, var_cbcc012ebe52048d);
  killcament = self.killcament;

  while(true) {
    if(!self) {
      if(killcament) {
        killcament delete();
      }

      return;
    }

    if(target) {
      var_272b807f84cb36e6 = target getpointinbounds(0, 0, 0);
    } else {
      var_272b807f84cb36e6 = var_cbcc012ebe52048d;
    }

    var_cbcc012ebe52048d = var_272b807f84cb36e6;
    var_2bffe4cd095fe7a8 = distancesquared(self.origin, var_272b807f84cb36e6);

    if(var_2bffe4cd095fe7a8 < var_65f403bd0dfc82ed) {
      var_65f403bd0dfc82ed = var_2bffe4cd095fe7a8;
    }

    if(var_2bffe4cd095fe7a8 > var_65f403bd0dfc82ed) {
      wait 1.8;

      if(self) {
        if(self.killcament) {
          self.killcament delete();
        }

        self detonate();
        waitframe();
      }
    }

    waitframe();
  }
}

function private function_1d7ec672c9b2bc06(target) {
  missile = self;
  missile endon(#"death");
  level endon(#"game_ended");
  var_2027e64abb16bc7e = undefined;

  while(true) {
    if(!target.origin) {
      break;
    }

    var_2027e64abb16bc7e = target.origin;
    trace = trace::ray_trace(missile.origin, target.origin, undefined, level.var_8b8da69164d7e6b9.collisioncontents);

    if(trace["entity"] != target && !isDefined(trace["entity"].var_b608e101c59bdee0)) {
      break;
    }

    if(getdvarint(@ "hash_9dbfc09df178de12", 0) > 0) {
      utility::draw_capsule(missile.origin, 10, 10, (0, 0, 0), (1, 0, 0), 1, 1);
      line(missile.origin, target.origin, (1, 0, 0), 1);
    }

    waitframe();
  }

  if(var_2027e64abb16bc7e) {
    missile missile_cleartarget();
    missile missile_settargetpos(var_2027e64abb16bc7e);
  }

  if(getdvarint(@ "hash_9dbfc09df178de12", 0) > 0) {
    while(true) {
      utility::draw_capsule(missile.origin, 10, 10, (0, 0, 0), (0, 1, 0), 1, 1);
      line(missile.origin, var_2027e64abb16bc7e, (0, 1, 0), 1);
      waitframe();
    }
  }

}

function private function_f7e8ccf6645f5281(veh) {
  missile = self;
  veh endon(#"death");
  missile waittill(#"death");

  if(!missile.var_90f42bcfeee48b3) {
    veh function_2984e1cc1b3de267(missile.var_b608e101c59bdee0);
  }

  if(missile.var_b608e101c59bdee0.target) {
    missile.var_b608e101c59bdee0.target function_e8e39ea26baf692e();
    missile.var_b608e101c59bdee0.target = undefined;
  }
}

function private function_8fbd471fbcf5580a(target) {
  level endon(#"game_ended");
  self endon(#"death");
  veh = self;
  var_2f4f6b62da96ecf3 = gettime();
  var_d3f18ab219fb8127 = [self.owner, veh];
  var_67793c29e824e6d5 = 0;
  var_8d71df1a8ff6d2f3 = function_8fc063681724727f() % 8;

  foreach(var_b608e101c59bdee0 in veh.var_8bb5d8c3cd3b161a) {
    var_67793c29e824e6d5++;

    if(var_67793c29e824e6d5 % 8 != var_8d71df1a8ff6d2f3) {
      continue;
    }

    if(var_b608e101c59bdee0.target) {
      continue;
    }

    if(var_b608e101c59bdee0.target == target) {
      continue;
    }

    if(var_b608e101c59bdee0.var_c2b2275272b4b158 >= var_2f4f6b62da96ecf3) {
      continue;
    }

    var_9011829462296fa = veh gettagorigin(var_b608e101c59bdee0.tagname);
    trace = trace::ray_trace(var_9011829462296fa, target.origin, var_d3f18ab219fb8127, level.var_8b8da69164d7e6b9.collisioncontents);

    if(trace["entity"] != target) {
      continue;
    }

    var_b608e101c59bdee0.target = target;
    veh function_eff03e2fbbc986aa(target);
    return var_b608e101c59bdee0;
  }
}

function private function_945de5086dd5053(var_b608e101c59bdee0) {
  veh = self;

  if(var_b608e101c59bdee0.target) {
    var_b608e101c59bdee0.target function_e8e39ea26baf692e();
  }

  var_b608e101c59bdee0.target = undefined;
  var_b608e101c59bdee0.var_c2b2275272b4b158 = gettime() + level.var_8b8da69164d7e6b9.var_ca68f807340ec162;
}

function private function_5e956ca1f251e3ee(veh, target) {
  missile = self;
  var_b608e101c59bdee0 = missile.var_b608e101c59bdee0;
  bundle = veh.owner killstreak::function_85b2d8e857ab4898("drone_formation_swarm");
  var_f4c86ef938188cd4 = gettime() + (bundle.var_7f73b3aa28339eed ?? 3) * 1000;
  var_b26234a841a92d13 = (bundle.var_9c906ba263873ebc ?? 0.25) * 1000;
  var_abea9afe7d32eb0e = level.var_8b8da69164d7e6b9.var_fb404cacec3dd6dd * level.var_8b8da69164d7e6b9.var_fb404cacec3dd6dd;

  while(true) {
    if(!missile) {
      return;
    }

    if(!target) {
      return;
    }

    if(veh.var_2f90c64ece38d4e3) {
      return;
    }

    if(distancesquared(missile.origin, target.origin) > var_abea9afe7d32eb0e) {
      missile.var_26bfd778883feef4 = undefined;
      return;
    }

    currtime = gettime();

    if(currtime >= var_f4c86ef938188cd4 - 100 && !missile.var_26bfd778883feef4) {
      missile missile_settargetEnt(target);
      missile missile_setflightmodedirect();
      missile.var_26bfd778883feef4 = 1;
    }

    if(currtime >= var_f4c86ef938188cd4) {
      if(!isDefined(target.var_5a3df7cc1cbabf2e) || currtime > target.var_5a3df7cc1cbabf2e + var_b26234a841a92d13) {
        target.var_5a3df7cc1cbabf2e = currtime;
        var_b608e101c59bdee0.var_ab64297446d37799 = 1;
        return;
      }
    }

    if(getdvarint(@ "hash_9dbfc09df178de12", 0) > 0) {
      utility::draw_capsule(missile.origin, 10, 10, (0, 0, 0), (1, 0.65, 0), 1, 1);
      line(missile.origin, target.origin, (1, 0.65, 0), 1);
    }

    waitframe();
  }
}

function private function_648b479ca87c6922(veh) {
  missile = self;
  missile endon(#"death");
  missile missile_cleartarget();

  while(veh) {
    tagangles = veh gettagangles(missile.var_b608e101c59bdee0.tagname);

    if(vectorNormalize(missile.angles) == vectorNormalize(tagangles)) {
      break;
    }

    waitframe();
  }

  if(veh) {
    veh setscriptablepartstate(getxhash(missile.var_b608e101c59bdee0.tagname), #"on", 1);
    veh function_945de5086dd5053(missile.var_b608e101c59bdee0);
  }

  missile.var_90f42bcfeee48b3 = 1;

  if(missile.killcament) {
    missile.killcament delete();
  }

  missile delete();
}

function private function_2984e1cc1b3de267(var_b608e101c59bdee0) {
  veh = self;

  if(var_b608e101c59bdee0) {
    veh.var_8bb5d8c3cd3b161a[var_b608e101c59bdee0.var_91b267d58c7d2bfb] = undefined;
  }
}

function private function_eff03e2fbbc986aa(target) {
  veh = self;

  if(target) {
    bundle = self.owner killstreak::function_85b2d8e857ab4898("drone_formation_swarm");
    var_e041b85a7c4f2997 = bundle.var_ad671173c0213e56 ?? 2;
    assert(!isDefined(target.var_8e3d213ca89049db) || target.var_8e3d213ca89049db < var_e041b85a7c4f2997);

    if(!isDefined(target.var_8e3d213ca89049db)) {
      target.var_8e3d213ca89049db = 0;
    }

    target.var_8e3d213ca89049db += 1;

    if(target.var_8e3d213ca89049db == var_e041b85a7c4f2997) {
      target.var_a736fceede2f3c48 = gettime() + level.var_8b8da69164d7e6b9.var_88735ec78eb56276;
    }
  }
}

function private function_e8e39ea26baf692e() {
  target = self;

  if(target.var_8e3d213ca89049db) {
    target.var_8e3d213ca89049db -= 1;

    if(target.var_8e3d213ca89049db == 0) {
      target.var_8e3d213ca89049db = undefined;
    }
  }
}

function private function_c4f9344634db0538(var_71d37611b370eaa9, var_fb404cacec3dd6dd) {
  targets = getplayersandaiarrayinradius(var_71d37611b370eaa9, var_fb404cacec3dd6dd);

  foreach(target in targets) {
    target.var_8e3d213ca89049db = undefined;
    target.var_374b12304be35ea8 = undefined;
  }
}

function private function_adfd5d56653d5bf(var_91b267d58c7d2bfb) {
  return getxhash("tag_drone_attach_" + (var_91b267d58c7d2bfb < 10 ? "00" : "0") + var_91b267d58c7d2bfb + "_d0");
}

function private function_bb31a2c49f76f55e(var_91b267d58c7d2bfb) {
  return getxhash("tag_drone_attach_" + (var_91b267d58c7d2bfb < 10 ? "00" : "0") + var_91b267d58c7d2bfb + "_d0_light");
}

function private function_befb2b13d76f964c(var_b608e101c59bdee0) {
  veh = self;
  target = var_b608e101c59bdee0.target;
  tagpos = veh gettagorigin(var_b608e101c59bdee0.tagname);
  obj = makeweapon(level.var_8b8da69164d7e6b9.var_b7cb8179c9e6c729);
  missile = namespace_9d8e359c3b1041e5::magicbulletsharedfunc(obj, tagpos, target.origin, veh.owner ?? undefined);

  if(getdvarint(@ "hash_151bfe36ac5e512e", 0) > 0) {
    if(!isDefined(level.var_8b8da69164d7e6b9.missiles)) {
      level.var_8b8da69164d7e6b9.missiles = [];
    }

    if(!isDefined(level.var_8b8da69164d7e6b9.missiles)) {
      level.var_8b8da69164d7e6b9.missiles = [];
    }

    level.var_8b8da69164d7e6b9.missiles[level.var_8b8da69164d7e6b9.missiles.size] = missile;
  }

  missile.streakinfo = veh.streakinfo;
  missile.angles = veh gettagangles(var_b608e101c59bdee0.tagname);
  missile function_978b547c26b0c99(veh);
  missile setCanDamage(1);
  missile.var_b608e101c59bdee0 = var_b608e101c59bdee0;
  missile.health = int(veh vehicle_damage::function_2673f58d98e0d40b(var_b608e101c59bdee0.tagname));
  missile thread function_924e55b60eedbdb(veh);
  missile linkTo(veh, var_b608e101c59bdee0.tagname);
  missile enableplayermarks(#"air_killstreak");

  if(getdvarint(@ "hash_103c4a39d909274a", 0) > 0) {
    missile thread function_f073063002c9ede3();
  }

  return missile;
}

function private function_924e55b60eedbdb(veh) {
  missile = self;
  level endon(#"game_ended");
  veh endon(#"death");
  hitmarkertype = "hitequip";
  iscriticaldamage = 0;
  targetent = missile getentitynumber();

  while(true) {
    missile waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor, time);
    var_cf8e9b1ae515338 = missile.owner && attacker == missile.owner;

    if(!isPlayer(attacker) || self.team && attacker.team && self.team == attacker.team && !var_cf8e9b1ae515338) {
      continue;
    }

    damageisfatal = missile.health <= 0;

    if(isDefined(attacker)) {
      var_7731d58f6f82f082 = {
        #mod: meansofdeath, #direction_vec: direction_vec, #point: point, #objweapon: objweapon, #victim: missile
      };
      attacker damagefeedback::updatedamagefeedback(hitmarkertype, damageisfatal, iscriticaldamage, "hitequip", undefined, 1, targetent, undefined, undefined, var_7731d58f6f82f082);

      if(damageisfatal) {
        if(!var_cf8e9b1ae515338) {
          attacker thread points::doscoreevent(#"destroyed_drone_formation_swarm", objweapon);
        }

        return;
      }
    }

    if(damageisfatal) {
      return;
    }
  }
}

function private function_1520d9eb7a9b990b(streakinfo) {
  self endon(#"disconnect");
  level waittill(#"game_ended");

  if(isPlayer(self) && streakinfo) {
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"hash_bf17c172d25e8b3d"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      self[[var_32dbca3143d9c4a5]](streakinfo);
    }
  }

  wait 0.1;

  foreach(veh in self.var_8b8da69164d7e6b9.vehicles) {
    veh notify(#"vSXmPNBRsboHejvxmSYB");
    waitframe();
  }
}

function function_6f27bdfa85d0c11d() {
  level endon(#"game_ended");
  targetents = [];

  foreach(veh in level.var_8b8da69164d7e6b9.vehicles) {
    foreach(var_b608e101c59bdee0 in veh.var_8bb5d8c3cd3b161a) {
      if(var_b608e101c59bdee0.target) {
        entnum = var_b608e101c59bdee0.target getentitynumber();

        if(!isDefined(targetents[entnum])) {
          targetents[entnum] = 0;
        }

        targetents[entnum] += 1;
      }
    }
  }

  foreach(player in level.players) {
    if(player) {
      entnum = player getentitynumber();
      assert(!isDefined(player.var_8e3d213ca89049db) || player.var_8e3d213ca89049db == targetents[entnum]);
    }
  }
}

function function_4b81f17014fb1517(target) {
  missile = self;
  missile endon(#"death");
  target endon(#"death");
  level endon(#"game_ended");

  while(true) {
    color = (1, 0, 0);
    line(missile.origin, target.origin, color, 1);
    utility::draw_capsule(missile.origin, 10, 10, (0, 0, 0), color, 1, 1);
    waitframe();
  }
}

function function_e296b4859ffce185() {
  utility::draw_circle(self.origin, 50, (0, 1, 0), 1, 0, 1);
}

function function_5f818377b32d2287() {
  self notify(#"hash_8e7f110c90fbb307");
  self endon(#"hash_8e7f110c90fbb307");
  veh = self;
  veh endon(#"death");

  while(veh) {
    prevorigin = veh.origin;
    waitframe();
    distinches = distance(veh.origin, prevorigin);
    timesec = level.framedurationseconds;
    speedips = distinches / timesec;
    speedmph = int(speedips * 0.056818);
    print3d(veh.origin + (0, 0, 100), speedmph, (1, 0, 0), 1, 5, 1, 1);
  }
}

function function_f073063002c9ede3() {
  self notify(#"hash_635ba42bda8baa83");
  self endon(#"hash_635ba42bda8baa83");
  missile = self;
  missile endon(#"death");

  while(missile) {
    prevorigin = missile.origin;
    t = gettime();
    waitframe();
    distinches = distance(missile.origin, prevorigin);
    timesec = level.framedurationseconds;
    speedips = distinches / timesec;
    speedmph = int(speedips * 0.056818);
    dt = gettime() - t;
    print3d(missile.origin + (0, 0, 100), speedmph, (1, 0, 0), 1, 5, 1, 1);
  }
}

function function_b011b14655f43ecf() {
  veh = self;

  while(veh) {
    utility::draw_capsule(veh.origin, 50, 50, (0, 0, 0), (0, 0, 1), 1, 1);
    waitframe();
  }
}

function function_e5a28653440198c0(var_d92de1c7b8492b71, var_71d37611b370eaa9) {
  veh = self;
  veh endon(#"hash_bfb625e57075eb3c");
  veh endon(#"death");
  level endon(#"game_ended");

  while(veh) {
    utility::draw_circle(var_71d37611b370eaa9, var_d92de1c7b8492b71, (1, 0, 0), 1, 0, 1);
    waitframe();
  }
}

function function_bd964012b2ff1ebe() {
  veh = self;
  veh endon(#"hash_bfb625e57075eb3c");
  veh endon(#"death");
  level endon(#"game_ended");

  while(veh) {
    prevorigin = veh.origin;
    waitframe();

    if(veh) {
      line(veh.origin, prevorigin, (0, 0, 1), 1, 0, 500);
      prevorigin = veh.origin;
    }
  }
}

function function_28123691afbf70cc() {
  veh = self;
  veh endon(#"hash_bfb625e57075eb3c");
  veh endon(#"death");
  level endon(#"game_ended");
  var_4234ca4760eaa181 = 500;
  mapradius = level.mapsize * 0.5;
  utility::draw_capsule(level.mapcenter, 50, 500, (0, 0, 0), (1, 0, 0), 1, var_4234ca4760eaa181);

  while(var_4234ca4760eaa181 > 0) {
    var_4234ca4760eaa181--;
    groundpos = function_ff9a943d53d50d59(mapradius);
    utility::draw_capsule(groundpos, 50, 50, (0, 0, 0), (0, 0, 1), 1, var_4234ca4760eaa181);
    waitframe();
  }
}

function function_3829a24a685a6675() {
  veh = self;
  veh endon(#"hash_bfb625e57075eb3c");
  veh endon(#"death");
  level endon(#"game_ended");
  mapradius = level.mapsize * 0.5;

  while(veh) {
    utility::draw_capsule(veh.var_71d37611b370eaa9, 50, 2000, (0, 0, 0), (0, 0, 1), 1, 1);
    utility::draw_circle(veh.var_71d37611b370eaa9, mapradius, (1, 0, 0), 1, 0, 1);
    waitframe();
  }
}

function function_fe6e1850bf8b86a6(nextpos, var_9d800cdf765e0a1b) {
  veh = self;
  veh endon(#"hash_bfb625e57075eb3c");
  veh endon(#"death");
  level endon(#"game_ended");
  bundle = self.owner killstreak::function_85b2d8e857ab4898("<dev string:x65>");
  var_566eb558271351e1 = bundle.var_5255569767b951d8 ?? 30;
  var_8218a4369de1620f = gettime() * 0.001 + var_566eb558271351e1;
  startpos = veh.origin;
  var_d96ebe54b98495ed = gettime() * 0.001 + var_9d800cdf765e0a1b;
  var_66bd2050446e3951 = int((var_8218a4369de1620f - gettime() * 0.001) * 1000);

  while(gettime() * 0.001 < min(var_8218a4369de1620f, var_d96ebe54b98495ed)) {
    utility::draw_capsule(nextpos, 50, 50, (0, 0, 0), (1, 0, 0), 0, 1);
    line(startpos, veh.origin, (1, 0, 0), 1, 0, 1);
    line(veh.origin, nextpos, (1, 1, 1), 1, 0, 1);
    waitframe();
  }

  while(gettime() * 0.001 < var_8218a4369de1620f) {
    line(startpos, nextpos, (1, 0, 0), 1, 0, 1);
    waitframe();
  }
}

# /