/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_dfecf18a43ad5ed.gsc
*********************************************/

#using script_13865ca76df87ea;
#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using script_30a611dc97bb45c;
#using script_35ea2ad71d73089b;
#using script_3c8ea7f78632414c;
#using script_56e2519a4d33f9a2;
#using script_596b87215f1ff115;
#using script_7b1e082b2533e255;
#using script_86dd12fbdc320b2;
#using scripts\common\anim;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_roads;
#using scripts\common\vehicle_tracking;
#using scripts\mp\damage;
#using scripts\mp\emp_debuff;
#using scripts\mp\entityheadicons;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\spawnlogic;
#using scripts\mp\weapons;

#namespace ground_drone_unit_mp;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(getxhash("ground_drone_unit"), &function_8ac9ae6920510943);
}

function private function_8ac9ae6920510943() {
  level thread function_e287d8a698337a41();

  if(utility::issharedfuncdefined(#"killstreak", #"registerkillstreak")) {
    [[utility::getsharedfunc(#"killstreak", #"registerkillstreak")]]("ground_drone_unit", &function_1892c216d432c57c);
    bundle = level.streakglobals.streakbundles["ground_drone_unit"];
    vehbundlename = "vehiclebundle:" + bundle.deployedvehiclebundle;
    vehbundle = getscriptbundle(getxhashasset(vehbundlename));

    if(isstruct(vehbundle) && isDefined(vehbundle.weapon)) {
      namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("ground_drone_unit", vehbundle.weapon, #"large");
    }
  }

  utility::registersharedfunc(#"ground_drone_unit", #"hack", &function_72395a7aeb57c4b8);
  utility::registersharedfunc(#"ground_drone_unit", #"freeze", &function_4c91593b97a609d2);
  utility::registersharedfunc(#"ground_drone_unit", #"Unfreeze", &function_4c91593b97a609d2);
  utility::registersharedfunc(#"ground_drone_unit", #"teardown", &function_c6f87f7fd88f0601);
  level.var_1200396612528afe = [];

  if(!isDefined(level.var_cf1a19e5b5e12970)) {
    level.var_cf1a19e5b5e12970 = throttle::throttle_initialize("ground_drone_look_for_targets", 1);
  }

  utility::flag_set("ground_drone_unit_initialized");
  function_a77d3005042d57f3();

  function_aa6d777ea5766148();
}

function private function_254c4ad11edac24a(grounddrone) {
  grounddrone vehphys_enablecollisioncallback(1);

  while(grounddrone) {
    grounddrone waittill(#"collision", body0, body1, flag0, flag1, position, normal, normalspeed, ent);

    if(function_45fdeb14df65661b(body1) && ent === level.wonder_veh) {
      explosionradius = explosionradius ?? grounddrone.bundle.gduexplosionradius ?? 225;
      explosiondamage = explosiondamage ?? grounddrone.bundle.var_395b93d2fa9ee5de ?? 500;
      grounddrone thread function_5ce5073b55866116(explosionradius, explosiondamage, 1);
      break;
    }
  }
}

function private function_e287d8a698337a41() {
  self notify(#"hash_79998ef253f62dc2");
  self endon(#"hash_79998ef253f62dc2");
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_8793bde3437aca7c", 0)) {
      foreach(Barrier in level.var_3d1af6b4fa55bd37) {
        circle(Barrier.origin, sqrt(Barrier.radiussquared), (0, 0, 1), (1, 0, 0), 0, 1);
      }
    }

    waitframe();
  }
}

function private function_1892c216d432c57c(streakinfo) {
  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  bundle = streakinfo.bundle ?? level.streakglobals.streakbundles["ground_drone_unit"];
  gestureweaponobj = makeweapon(bundle.deployweaponname);
  animationresult = killstreakdeploy::streakdeploy_dogesturedeploy(streakinfo, gestureweaponobj);

  if(!animationresult) {
    return false;
  }

  streakinfo.streakduration = (bundle.gdutimeout ?? 60) + 15;

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      streakinfo notify(#"killstreak_finished_with_deploy_weapon");
      return false;
    }
  }

  if(level.gameended) {
    streakinfo notify(#"killstreak_finished_with_deploy_weapon");
    return false;
  }

  level thread function_f9b4c7aa28280fa6(self, streakinfo);
  var_65934120c2efeb81 = undefined;

  if(utility::issharedfuncdefined(#"sound", #"playkillstreakdeploydialog")) {
    self[[utility::getsharedfunc(#"sound", #"playkillstreakdeploydialog")]](streakinfo.streakname);
    var_65934120c2efeb81 = 2;
  }

  thread killstreak_utility::playkillstreaktacomdialog(streakinfo, "ground_drone_unit" + "_use", #"use", 1, var_65934120c2efeb81);

  if(utility::issharedfuncdefined(#"hud", #"teamplayercardsplash")) {
    self thread[[utility::getsharedfunc(#"hud", #"teamplayercardsplash")]]("used_" + "ground_drone_unit", self);
  }

  return true;
}

function private function_f9b4c7aa28280fa6(player, streakinfo) {
  self notify(#"hash_291c108a5077f617");
  self endon(#"hash_291c108a5077f617");
  level endon(#"game_ended");
  player notify(#"hash_8958e328e0f60235");
  level thread function_2776f3e18cff78ab(player, streakinfo);
  player thread function_ee8338ca538ce1b7(streakinfo);
}

function private function_8fb172a7cb712f43(spawndata, minradius, maxradius, var_9c3f560d72710f61, var_3ce2f3eec5959d29, useparachute, contentoverride) {
  droneowner = self;
  var_2f5d91204b7cd5d5 = 512;

  for(tacpoints = function_a034a927128ada11(droneowner.origin, maxradius, minradius, var_2f5d91204b7cd5d5); tacpoints.size == 0 && var_2f5d91204b7cd5d5 < 9000; tacpoints = function_a034a927128ada11(droneowner.origin, maxradius, minradius, var_2f5d91204b7cd5d5)) {
    var_2f5d91204b7cd5d5 *= 2;
  }

  foreach(point in tacpoints) {
    if(point.groundpos) {
      targetlocation = point.groundpos;

      if(useparachute) {
        spawnlocation = targetlocation + (0, 0, 5000);
      }

      skip = 0;

      foreach(Barrier in level.var_3d1af6b4fa55bd37) {
        if(distance2dsquared(targetlocation, Barrier.origin) < Barrier.radiussquared) {
          skip = 1;
          break;
        }
      }

      if(skip) {
        continue;
      }

      if(spawndata.spawns.size > 0) {
        foreach(spawn in spawndata.spawns) {
          if(distancesquared(targetlocation, spawn[0]) < var_3ce2f3eec5959d29) {
            skip = 1;
            break;
          }
        }

        if(skip) {
          continue;
        }
      }

      if(!tacpointexposedtosky(point, 1)) {
        continue;
      }

      if(utility::issharedfuncdefined(#"hash_d4df5618faa82e09", #"hash_639342328e0ad856") && !utility::callsharedfunc(#"hash_d4df5618faa82e09", #"hash_639342328e0ad856", targetlocation)) {
        continue;
      }

      traceresult = trace::sphere_trace(targetlocation + (0, 0, 100), targetlocation + (0, 0, 2000), 50, [], contentoverride);
      waitframe();

      if(traceresult["hittype"] != "hittype_none") {
        continue;
      }

      spawndata.spawns[spawndata.spawns.size] = [targetlocation, spawnlocation];
    }

    if(spawndata.spawns.size == var_9c3f560d72710f61) {
      return;
    }
  }
}

function private function_46fa71a4a4a466e3(targetlocation) {
  circle((targetlocation[0], targetlocation[1], 1000), 20, (0, 0, 1), (0, 0, 1), 0, 1000);
}

function private function_5ed755a95eee7c63(spawndata, streakinfo) {
  droneowner = self;
  bundle = streakinfo.bundle ?? level.streakglobals.streakbundles["ground_drone_unit"];
  var_9c3f560d72710f61 = bundle.var_98b7d82e1abdb13f;
  useparachute = bundle.var_17fdb7e0949d129e ?? 1;
  var_1015b2967c75bab8 = droneowner.origin;
  var_3ce2f3eec5959d29 = bundle.var_f8d5ded860459592 ?? 250;
  var_3ce2f3eec5959d29 *= var_3ce2f3eec5959d29;
  contentoverride = trace::create_contents(0, 1, 0);
  InvalidOpCode(0x8f, []);
}

function private function_283f920f0473cfc5(streakinfo) {
  droneowner = self;
  spawndata = {
    #spawns: []
  };
  goodspawns = [];
  var_92d31e3864f725d9 = [];
  lastposition = droneowner.origin;
  contents = trace::create_contents(0, 1, 0);

  while(true) {
    if(distance2dsquared(droneowner.origin, lastposition) > 10000) {
      lastposition = droneowner.origin;
      droneowner function_5ed755a95eee7c63(spawndata, streakinfo);

      foreach(spawn in spawndata.spawns) {
        traceresult = trace::sphere_trace(spawn[0] + (0, 0, 100), spawn[0] + (0, 0, 10000), 10, [], contents);

        if(traceresult["<dev string:x40>"] == "<dev string:x48>") {
          goodspawns[goodspawns.size] = spawn[0];
          continue;
        }

        var_92d31e3864f725d9[var_92d31e3864f725d9.size] = spawn[0];
      }

      spawndata = {
        #spawns: []
      };
    }

    foreach(spawn in goodspawns) {
      sphere(spawn, 10, (0, 1, 0), 0, 1);
    }

    foreach(spawn in var_92d31e3864f725d9) {
      sphere(spawn, 20, (1, 0, 0), 0, 1);
    }

    waitframe();
  }
}

function private function_2776f3e18cff78ab(droneowner, streakinfo) {
  level endon(#"hash_10fa63cc8152d54f");
  bundle = streakinfo.bundle ?? level.streakglobals.streakbundles["ground_drone_unit"];
  droneowner.var_a26ef65e475429e = 0;
  droneowner.var_c6f1d72f26715ecf = 0;
  var_9c3f560d72710f61 = bundle.var_98b7d82e1abdb13f;
  spawnattempts = 0;

  if(!isDefined(level.var_1200396612528afe[droneowner.team])) {
    level.var_1200396612528afe[droneowner.team] = (0, 2000, 0);
  }

  collisioncontents = physics_createcontents(["physicscontents_missileclip"]);

  if(getdvarint(@ "hash_d0966e0938e098a0", getdvarint(@ "hash_22473e6f3d6e4627", 0))) {
    var_9c3f560d72710f61 = getdvarint(@ "hash_d0966e0938e098a0", getdvarint(@ "hash_22473e6f3d6e4627", 0));
    spawnpoint = droneowner.origin + anglesToForward(droneowner.angles) * 100 + anglestoleft(droneowner.angles) * 50 * (var_9c3f560d72710f61 - 1) / 2 + anglestoup(droneowner.angles) * 10;
    streakinfo.var_c6ee3e42cdb9da0f = 0;

    while(streakinfo.var_c6ee3e42cdb9da0f < var_9c3f560d72710f61) {
      thread function_bf849300daf6e7da(droneowner, droneowner.team, spawnpoint, streakinfo);
      spawnpoint += anglestoright(droneowner.angles) * 50;
      waitframe();
      streakinfo.var_c6ee3e42cdb9da0f++;
    }

    return;
  }

  spawndata = {
    #spawns: []
  };
  droneowner function_5ed755a95eee7c63(spawndata, streakinfo);
  var_db272eef02d9918e = droneowner.team;
  streakinfo.var_c6ee3e42cdb9da0f = (streakinfo.var_c6ee3e42cdb9da0f ?? 0) + spawndata.spawns.size;

  foreach(spawn in spawndata.spawns) {
    thread function_896618c1034b4318(droneowner, var_db272eef02d9918e, spawn[0], spawn[1], bundle, streakinfo);
    wait 1;
  }
}

function private function_896618c1034b4318(droneowner, var_db272eef02d9918e, targetlocation, spawnlocation, bundle, streakinfo) {
  level endon(#"hash_10fa63cc8152d54f");

  if(utility::issharedfuncdefined(#"hash_d4df5618faa82e09", #"hash_51aef2ecf067a7ba")) {
    spawnlocation = utility::callsharedfunc(#"hash_d4df5618faa82e09", #"hash_51aef2ecf067a7ba", droneowner, targetlocation, spawnlocation, bundle, streakinfo);
    thread function_bf849300daf6e7da(droneowner, var_db272eef02d9918e, spawnlocation, streakinfo);
    return;
  }

  useparachute = bundle.var_17fdb7e0949d129e ?? 1;
  var_d4391e69e13d7fa4 = bundle.var_b5b869e9022b7853;

  if(useparachute) {
    chuteanim = bundle.var_43e24e183eff94a0 ?? 0;
    animid = "brc130_drop_low";
    var_b241f7919078ec6a = 6.5;
    animzoffset = 950;

    if(chuteanim == 1) {
      animid = "brc130_drop_med";
      var_b241f7919078ec6a = 8;
      animzoffset = 800;
    } else if(chuteanim == 2) {
      animid = "brc130_drop_high";
      var_b241f7919078ec6a = 8;
      animzoffset = 800;
    }

    var_b37da485433e814 = bundle.var_1ee190337ef24242 ?? 1100;
    var_4942634d391718a9 = spawn("script_model", targetlocation + (0, 0, animzoffset + var_b37da485433e814));

    if(var_d4391e69e13d7fa4 && getdvarint(@ "hash_ebe5848ab1d80847", 0) != 1) {
      var_4942634d391718a9.var_5f8ae329b421d7d1 = var_4942634d391718a9 objidpoolmanager::createobjective("ui_map_icon_jugg_drop", var_db272eef02d9918e, 0, 1, 0);
    }

    if(isPlayer(self.owner)) {
      var_4942634d391718a9 setentityowner(self.owner);
    }

    var_4942634d391718a9 setModel("xcomp_veh_sat_mil_drone_gdu_chute");
    var_4942634d391718a9.animname = "care_package_chute";
    var_4942634d391718a9 animation::setanimtree();
    var_4942634d391718a9.dropanim = level.scr_anim[var_4942634d391718a9.animname][animid];
    var_4942634d391718a9.animlength = getanimlength(var_4942634d391718a9.dropanim);
    var_4942634d391718a9 thread animation::anim_single_solo(var_4942634d391718a9, animid);
    var_4942634d391718a9.team = droneowner.team;
    var_4942634d391718a9 playLoopSound("veh_sat_kls_gdu_plane_para_drop_lp");
    var_4942634d391718a9.owner = droneowner;
    var_4942634d391718a9.streakinfo = streakinfo;

    if(bundle.var_e5cbe40a8c95763a) {
      var_6011bc867333d4f = bundle.var_a0c1e0c5c112bbc1 ?? 50;
      var_4942634d391718a9 thread damage::monitordamage(var_6011bc867333d4f, "hitequip", &function_26f155791aba81a8, undefined);

      if(level.var_36218e71baa7e689) {
        var_4942634d391718a9.var_c5ccf9dff3b5e393 = &function_5518ee0639d4515b;
      }

      if(level.var_36218e71baa7e689) {
        level.var_89fe7f9fa2bc945d[level.var_89fe7f9fa2bc945d.size] = var_4942634d391718a9;
      }
    }

    wait var_4942634d391718a9.animlength - var_b241f7919078ec6a;

    if(isDefined(var_4942634d391718a9) && !var_4942634d391718a9.isexploding) {
      var_4942634d391718a9 unlink();
      var_4942634d391718a9 stoploopsound();
      var_41b85f1da7cc0140 = var_4942634d391718a9.origin - (0, 0, 30);
      var_4942634d391718a9 setscriptablepartstate("deploy", "on");
      waitframe();

      if(var_4942634d391718a9.var_5f8ae329b421d7d1) {
        utility::callsharedfunc(#"game", #"returnobjectiveid", var_4942634d391718a9.var_5f8ae329b421d7d1);
        var_4942634d391718a9.var_5f8ae329b421d7d1 = undefined;
      }

      thread function_bf849300daf6e7da(droneowner, var_db272eef02d9918e, var_41b85f1da7cc0140, streakinfo);
      wait 3;

      if(var_4942634d391718a9) {
        var_4942634d391718a9 delete();
      }
    } else {
      streakinfo.var_c6ee3e42cdb9da0f--;
      var_1731f5a72d7af7d = bundle.var_1731f5a72d7af7d ?? 2;

      if(streakinfo.var_c6ee3e42cdb9da0f == var_1731f5a72d7af7d) {
        level callback::callback(#"killstreak_finish_use", {
          #streakinfo: streakinfo
        });
      }
    }

    return;
  }

  wait 1;
  pod = namespace_9d8e359c3b1041e5::magicbulletsharedfunc(makeweapon(bundle.projectileweapon), spawnlocation, targetlocation, droneowner);
  pod setentityowner(droneowner);
  pod setotherent(droneowner);
  impactinfo = pod killstreak_shared::killstreak_waittillexplode("collision", "explode", "death", "disowned", "emp_defused", "trophy_blocked");
  var_4942634d391718a9 = spawn("script_model", targetlocation);
  var_4942634d391718a9 setModel(bundle.var_4b9fcae2c5599494);
  var_4942634d391718a9.angles = pod.angles;
  playFX(utility::getfx("skewer_impact_ground"), pod.origin);
  wait 3;
  playsoundatpos(var_4942634d391718a9.origin, "iw9_frag_grenade_expl_trans");
  var_4942634d391718a9 setscriptablepartstate("deploy", "on");
  waitframe();
  spawndirection = (targetlocation - spawnlocation) * (1, 1, 0);
  thread function_bf849300daf6e7da(droneowner, targetlocation, streakinfo, spawndirection);
  var_4942634d391718a9 endon(#"death");
  wait 3;

  if(var_4942634d391718a9) {
    var_4942634d391718a9 delete();
  }
}

function private function_26f155791aba81a8(data) {
  self.isexploding = 1;
  self setscriptablepartstate("explode", "on");
  var_163cf14c572c6da0 = spawn("script_model", self.origin);
  var_163cf14c572c6da0 setModel("veh_sat_mil_drone_gdu");
  var_163cf14c572c6da0 setscriptablepartstate(#"explode", #"on");

  if(isPlayer(data.attacker) && data.attacker.team != self.team) {
    data.attacker thread points::doscoreevent(#"hash_c43f2101aca97973");
  }

  if(self.var_5f8ae329b421d7d1) {
    utility::callsharedfunc(#"game", #"returnobjectiveid", self.var_5f8ae329b421d7d1);
    self.var_5f8ae329b421d7d1 = undefined;
  }

  wait 3;

  if(self) {
    self delete();
  }

  if(var_163cf14c572c6da0) {
    var_163cf14c572c6da0 delete();
  }
}

function private function_6fdde82e2cb182fe(collisioncontents, var_a4acb1826b72e655) {
  self endon(#"death");

  while(true) {
    var_87b5222b397a5a98 = abs(var_a4acb1826b72e655 - self.origin[2]);
    assert(var_87b5222b397a5a98 < 500, "<dev string:x55>");
    var_a4acb1826b72e655 = self.origin[2];
    castresults = physics_raycast(self.origin, self.origin - (0, 0, max(50, var_87b5222b397a5a98) * 2), collisioncontents, undefined, 0, "physicsquery_all");

    foreach(result in castresults) {
      if(result["entity"].script_noteworthy != "heli_height_mesh") {
        self function_d2b8ee2e1275daaf(0);
        return;
      }
    }

    waitframe();
  }
}

function private function_50e5c7d94ea0a4bf() {
  self endon(#"death");
  collisioncontents = physics_createcontents(["physicscontents_vehicleclip"]);
  var_a4acb1826b72e655 = self.origin[2];

  while(true) {
    var_87b5222b397a5a98 = abs(var_a4acb1826b72e655 - self.origin[2]);
    assert(var_87b5222b397a5a98 < 500, "<dev string:x55>");
    var_a4acb1826b72e655 = self.origin[2];
    castresults = physics_raycast(self.origin, self.origin - (0, 0, max(50, var_87b5222b397a5a98) * 2), collisioncontents, undefined, 0, "physicsquery_all");

    foreach(result in castresults) {
      if(result["entity"].script_noteworthy == "heli_height_mesh") {
        self function_d2b8ee2e1275daaf(1);
        waitframe();
        function_6fdde82e2cb182fe(collisioncontents, var_a4acb1826b72e655);
        return;
      }
    }

    if(self vehicle_isonground()) {
      return;
    }

    waitframe();
  }
}

function private function_9a6651cd855bbc82() {
  self notify(#"hash_ce0dc728c565a066");
  self endon(#"hash_ce0dc728c565a066");
  self endon(#"death");
  level endon(#"game_ended");
  var_39b5782a22b0ec09 = level.var_caa27c0a57e26d5c ?? 10;

  while(true) {
    if(self function_43f4bc8ff857e68e() > var_39b5782a22b0ec09) {
      break;
    }

    waitframe();
  }

  self dodamage(self.health, self.origin);
}

function private function_186a91cea9c507e5() {
  self notify(#"hash_4b0fde4fc3add213");
  self endon(#"hash_4b0fde4fc3add213");
  self endon(#"death");
  function_50e5c7d94ea0a4bf();
  waitframe();
  self vehphys_impulse((0, 0, 1), 8, 1);
  thread weapons::function_6f087ec2ebe4f6a4(&function_e23da9a862b248a1, undefined, 0.25);
  self setscriptablepartstate(#"initial_ground_impact", #"on", 0);
  waitframe();
}

function function_bf849300daf6e7da(droneowner, var_db272eef02d9918e, spawnpoint, streakinfo, spawndirection = undefined, spawncallback = undefined) {
  level endon(#"hash_10fa63cc8152d54f");
  bundle = streakinfo.bundle ?? level.streakglobals.streakbundles["ground_drone_unit"];
  vehicletype = var_db272eef02d9918e == "axis" ? bundle.var_35d4cc3eacf39373 : bundle.var_44c0f5b92d188a90;
  spawndata = {
    #vehicletype: vehicletype, #targetname: streakinfo.streakname, #angles: droneowner.angles ?? (0, 0, 0), #origin: spawnpoint
  };
  faildata = spawnStruct();
  grounddrone = vehicle_tracking::spawn_vehicle(spawndata, faildata);

  if(!grounddrone) {
    logstring("ground drone failed to spawn: " + faildata.fail + ", max vehicles: " + level.maxvehiclecount + ", current vehicles: " + level.vehiclecount);
    return;
  }

  blueprintindex = streakinfo.mpstreaksysteminfo.blueprintindex;

  if(blueprintindex > 0) {
    modelname = namespace_de7b719e85d98dcc::function_4854a08f7de8f427(namespace_de7b719e85d98dcc::function_9800c005d17e1d42(bundle, blueprintindex), #"xmodel", "projModel");
    grounddrone setModel(modelname);
  }

  grounddrone.owner = droneowner;
  grounddrone.team = var_db272eef02d9918e;

  if(!isDefined(grounddrone.owner.var_425766479c15a2a0)) {
    grounddrone.owner.var_425766479c15a2a0 = [];
  }

  grounddrone.owner.var_425766479c15a2a0[grounddrone.owner.var_425766479c15a2a0.size] = grounddrone;

  if(!isDefined(level.var_1200396612528afe[var_db272eef02d9918e])) {
    level.var_1200396612528afe[var_db272eef02d9918e] = (0, 2000, 0);
  }

  if(!grounddrone hascomponent("p2p")) {
    grounddrone addcomponent("p2p");
  }

  if(!grounddrone hascomponent("path")) {
    grounddrone addcomponent("path");
  }

  grounddrone setconfigvalue("p2p", "checkStuck", 0);
  speedips = utility::mph_to_ips(bundle.var_2fefba772e66567f ?? 20);
  var_87296c66fae9cc51 = getdvarfloat(@ "hash_6b693b0b0753edf8", 0);
  var_73e33013ec05cfd1 = (var_87296c66fae9cc51 > 0 ? var_87296c66fae9cc51 : bundle.var_51b5307561dd2dc7) ?? 50;
  grounddrone setconfigvalue("p2p", "brakeAtGoal", 0);
  grounddrone setconfigvalue("p2p", "automaticFast", 1);
  grounddrone setconfigvalue("p2p", "brakeOnGoalGasbrake", 0);
  grounddrone setconfigvalue("p2p", "brakeOnGoalGasthrottle", 0);
  grounddrone setconfigvalue("p2p", "goalPoint", grounddrone.origin);
  grounddrone setconfigvalue("p2p", "goalThreshold", 30);
  grounddrone setconfigvalue("p2p", "throttleSpeedClose", speedips);
  grounddrone setconfigvalue("p2p", "throttleSpeedThreshold", 2);
  grounddrone setconfigvalue("p2p", "automaticFastTopspeedFraction", 1);
  grounddrone setconfigvalue("p2p", "throttleSpeedFarBelow", speedips);
  grounddrone setconfigvalue("p2p", "throttleSpeedFarAbove", speedips);
  grounddrone setconfigvalue("p2p", "gasToStopMovement", 0.5);
  grounddrone setconfigvalue("p2p", "steeringMultiplier", 1);
  grounddrone setconfigvalue("p2p", "checkStuck", 1);
  grounddrone setconfigvalue("p2p", "stuckTime", 1);
  grounddrone setconfigvalue("p2p", "reverseForBehindGoal", 0);
  grounddrone setconfigvalue("p2p", "stuckForcedReverseTime", 1);
  grounddrone setconfigvalue("p2p", "reverseGasWhileStuck", 0.3);
  grounddrone setconfigvalue("p2p", "stuckDistanceThreshold", 5);
  grounddrone setconfigvalue("p2p", "manualSpeed", speedips);
  grounddrone setconfigvalue("path", "radiusToStep", var_73e33013ec05cfd1);
  grounddrone setconfigvalue("path", "warpOnStart", 0);
  grounddrone setconfigvalue("path", "useManualSpeed", 1);
  grounddrone setconfigvalue("path", "instantaneousSpeed", speedips);
  grounddrone.streakname = "ground_drone_unit";
  grounddrone.streakinfo = streakinfo;
  grounddrone.bundle = bundle;
  grounddrone.bundlename = getxhashasset("vehiclebundle:" + bundle.deployedvehiclebundle);
  grounddrone.maxhealth = grounddrone.health;
  grounddrone.currenthealth = grounddrone.health;
  grounddrone.var_bdc51be80cbeef82 = bundle.var_bdc51be80cbeef82;

  if(isPlayer(droneowner)) {
    grounddrone setotherent(droneowner);
  }

  grounddrone setvehicleteam(grounddrone.team);
  grounddrone.headiconid = entityheadicons::setheadicon_killstreak(grounddrone);
  grounddrone.var_7bf25ed3885b0b08 = 1;

  if(utility::issharedfuncdefined(#"killstreak", #"addtoactivekillstreaklist")) {
    grounddrone[[utility::getsharedfunc(#"killstreak", #"addtoactivekillstreaklist")]](streakinfo.streakname, "Killstreak_Ground", droneowner);
  }

  grounddrone setscriptablepartstate(#"lights", #"on");
  grounddrone setscriptablepartstate(#"alert", #"off");
  grounddrone sentientpoolmanager::registersentient("Killstreak_Ground", droneowner, 1);
  grounddrone endon(#"death");
  grounddrone vehicle_damage::set_can_damage(1);
  grounddrone function_a107af01c17fcc5e("ground_drone_unit");

  if(grounddrone function_d8b2dc2e45832e08()) {
    grounddrone emp_debuff::set_apply_emp_callback(&function_826442bbaa8f5014);
    emp_debuff::add_emp_ent(grounddrone);
    grounddrone emp_debuff::set_clear_emp_callback(&function_7f549080b33876c5);
  }

  utility::callsharedfunc(#"jamming_system", #"hash_b99e77a93a09b9d5", grounddrone, &function_a538def00b0ed0f5, &function_7b021058875d4499);
  grounddrone thread function_9a6651cd855bbc82();
  grounddrone thread function_186a91cea9c507e5();
  grounddrone thread weapons::function_6f087ec2ebe4f6a4(&function_e23da9a862b248a1);
  grounddrone thread function_254c4ad11edac24a(grounddrone);

  if(isDefined(spawndirection)) {
    grounddrone vehphys_impulse(spawndirection, 15, 1);
  } else {
    wait 2;
  }

  grounddrone.followplayer = istrue(bundle.var_f55aba1939e6a200);

  if(grounddrone.followplayer) {
    grounddrone.followdistance = bundle.var_fe7cee64db121902 ?? 1500;
  }

  if(spawnlogic::function_1f5152a92aada360(#"start")) {
    grounddrone.destination = grounddrone function_ca82d35e08de257d();
  } else {
    grounddrone.destination = grounddrone function_4ba1b4809ac8b9ed();
  }

  if(isfunction(spawncallback)) {
    self[[spawncallback]](grounddrone);
  }

  if(droneowner && droneowner.var_364c87df61679b25) {
    droneowner usevehicle(grounddrone, 0);
    grounddrone thread function_2f96a9b1ab4a18df(droneowner);
  }

  wait bundle.gduactivationdelay ?? 1;

  if(getdvarint(@ "hash_22473e6f3d6e4627", 0)) {
    level.var_9bd6fe4bdb78968d[level.var_9bd6fe4bdb78968d.size] = grounddrone;
    grounddrone thread function_7cca71da389c78a4();
    return grounddrone;
  }

  gdutimeout = bundle.gdutimeout ?? 60;
  grounddrone.lifetimeendtime = int(gdutimeout * 1000 + gettime());

  var_ae24eaad32921ae2 = getdvarint(@ "hash_2c01d701bac5d9d3", 0);

  if(var_ae24eaad32921ae2) {
    gdutimeout = 9999;
  }

  grounddrone thread function_7d57c966c9a886e4(gdutimeout);
  grounddrone function_76e96222a80ccc76();

  if(level.var_36218e71baa7e689) {
    grounddrone.var_c5ccf9dff3b5e393 = &function_f6453b7afec7b864;
  }

  if(level.var_36218e71baa7e689) {
    level.var_89fe7f9fa2bc945d[level.var_89fe7f9fa2bc945d.size] = grounddrone;
  }

  return grounddrone;
}

function private function_2f96a9b1ab4a18df(droneowner) {
  droneowner waittill(#"hash_8d19c065f6e3ae6a");
  droneowner leavevehicle(0);
  thread function_e23da9a862b248a1();
}

function private function_76e96222a80ccc76() {
  self notify(#"hash_77bc7025b0fff1f8");
  self endon(#"hash_77bc7025b0fff1f8");
  grounddrone = self;

  if(grounddrone.var_7568cab78e4268cc) {
    grounddrone childthread function_87261db8e25f5017();
    grounddrone childthread function_7d4d398bc51aeb03();
    grounddrone childthread function_83f8cf1b706c6934();
    return;
  }

  if(!grounddrone.streakinfo.var_4f800172deb23070) {
    grounddrone childthread function_e170b7e897daad61();
  }

  if(grounddrone.streakinfo.bundle.var_2af264dd2ac22ff0) {
    grounddrone childthread function_ab24b20cc19e04ca();
  }

  grounddrone.var_e97c123d6685d87d = 1;
  grounddrone childthread function_c0e287c20ce0db36();
  grounddrone childthread function_e320e54c0e95e1b0();
  grounddrone childthread vehicle_roads::watch_stuck();
  grounddrone childthread vehicle_roads::watch_interrupt();
  grounddrone childthread function_1fe906c78aa93cd2();
  wait 2;

  if(grounddrone) {
    grounddrone childthread function_7d4d398bc51aeb03();
    grounddrone childthread function_83f8cf1b706c6934();
    grounddrone childthread function_87261db8e25f5017();
  }
}

function private function_d8b2dc2e45832e08() {
  return self.bundle.var_c75ccc6a310cd2e3 ?? 1;
}

function private function_2319fda353595bc0(var_2128a394e2c1e2be) {
  var_2128a394e2c1e2be endon(#"death");

  if(var_2128a394e2c1e2be.var_7568cab78e4268cc) {
    var_2128a394e2c1e2be notify(#"hash_8f7c05e81e94d718");
    var_2128a394e2c1e2be setscriptablepartstate("emp", "on", 0);
    var_2128a394e2c1e2be function_eb88c4e66edbc855("p2p", "manualSpeed", 0);
    return;
  }

  var_2128a394e2c1e2be function_76e96222a80ccc76();
  var_2128a394e2c1e2be setscriptablepartstate("emp", "off", 0);
}

function private function_a538def00b0ed0f5(var_2128a394e2c1e2be) {
  if(!isDefined(var_2128a394e2c1e2be.var_7568cab78e4268cc)) {
    var_2128a394e2c1e2be.var_7568cab78e4268cc = 0;
  }

  var_2128a394e2c1e2be.var_7568cab78e4268cc++;
  var_2128a394e2c1e2be thread function_2319fda353595bc0(var_2128a394e2c1e2be);
}

function private function_7b021058875d4499(var_2128a394e2c1e2be) {
  var_2128a394e2c1e2be.var_7568cab78e4268cc--;
  var_2128a394e2c1e2be thread function_2319fda353595bc0(var_2128a394e2c1e2be);
}

function private function_826442bbaa8f5014(data) {
  grounddrone = self;

  if(!grounddrone) {
    return;
  }

  grounddrone notify(#"hash_8f7c05e81e94d718");
  grounddrone setscriptablepartstate("emp", "on", 0);
  grounddrone function_eb88c4e66edbc855("p2p", "manualSpeed", 0);
}

function private function_7f549080b33876c5(data) {
  grounddrone = self;

  if(!grounddrone) {
    return;
  }

  grounddrone function_76e96222a80ccc76();

  if(!grounddrone) {
    return;
  }

  grounddrone setscriptablepartstate("emp", "off", 0);
  grounddrone thread function_2319fda353595bc0(grounddrone);
}

function private function_77b5789eb99c0300() {
  grounddrone = self;
  collisioncontents = physics_createcontents(["physicscontents_missileclip"]);

  for(i = 0; i < 30; i++) {
    hitents = physics_raycast(grounddrone.origin, grounddrone.origin - (0, 0, 10), collisioncontents, undefined, 0, "physicsquery_all");

    if(hitents.size > 0) {
      if(getdvarint(@ "hash_adb2ec5271784cf6")) {
        iprintln("<dev string:x76>");
      }

      return;
    }

    wait 0.1;
  }
}

function private function_8e9d635ea70fb7a3() {
  self notify(#"hash_a3ba000f460ca081");
  self endon(#"hash_a3ba000f460ca081");
  self endon(#"death", #"hash_8f7c05e81e94d718", #"hash_b15a39d4ac9b1720");
  grounddrone = self;
  var_d7725c32c8d0a617 = 500;

  if(grounddrone.followplayer) {
    var_d7725c32c8d0a617 = grounddrone.followdistance / 2;
  }

  if(self.var_c27afbd9fa0dce21) {
    var_d7725c32c8d0a617 = 75;
  }

  var_d74d70f7538e160c = var_d7725c32c8d0a617 * var_d7725c32c8d0a617;

  while(grounddrone) {
    if(!isDefined(grounddrone.destination) || distancesquared(grounddrone.origin, grounddrone.destination) < var_d74d70f7538e160c) {
      if(self.var_12bdcf7905c63778 && self.var_c27afbd9fa0dce21) {
        grounddrone thread function_e23da9a862b248a1();
        return;
      }

      grounddrone notify(#"find_new_path");
    }

    waitframe();
  }
}

function private function_c0e287c20ce0db36() {
  self notify(#"hash_7082e53be47c112c");
  self endon(#"hash_7082e53be47c112c");
  self endon(#"death", #"hash_8f7c05e81e94d718", #"hash_b15a39d4ac9b1720");
  grounddrone = self;
  grounddrone function_6a6d9e5ce7a3921c();

  if(getdvarint(@ "hash_22473e6f3d6e4627", 0)) {
    while(distance(grounddrone.origin, grounddrone.var_12bdcf7905c63778) > 100) {
      waitframe();
    }

    grounddrone.var_12bdcf7905c63778 = undefined;
  }

  grounddrone thread function_8e9d635ea70fb7a3();

  grounddrone thread function_39f8b6f3f23fbd0c();

  while(true) {
    result = grounddrone utility::waittill_any_timeout(60, "found_target", "find_new_path", "reload_path");

    if(result == "find_new_path") {
      grounddrone.destination = grounddrone function_ca82d35e08de257d();
      grounddrone setscriptablepartstate(#"Scanner", #"on");

      if(getdvarint(@ "hash_adb2ec5271784cf6")) {
        iprintln("<dev string:x8b>");
      }
    } else if(result == "reload_path") {
      if(getdvarint(@ "hash_adb2ec5271784cf6")) {
        iprintln("<dev string:xb7>");
      }
    }

    grounddrone function_6a6d9e5ce7a3921c();
  }
}

function private function_39f8b6f3f23fbd0c() {
  self notify(#"hash_e0b424e9633c14a1");
  self endon(#"hash_e0b424e9633c14a1");
  grounddrone = self;
  grounddrone endon(#"death");
  period = level.framedurationseconds;

  while(true) {
    if(getdvarint(@ "hash_4ef35e7fc05acb67") && grounddrone.destination) {
      level thread debug::drawline(grounddrone.origin, grounddrone.destination, period, (1, 0, 0));
      level thread debug::drawline(grounddrone.destination, grounddrone.destination + (0, 0, 1000), period, (1, 0, 0));
    }

    wait period;
  }
}

function private function_f59fb735f7f950ec() {
  var_e5ca8555823fdc68 = self;

  if(var_e5ca8555823fdc68.owner.var_7197c4b3db0665fe) {
    var_e5ca8555823fdc68 function_b8205e7f8ba89b56();
    return;
  }

  if(isalive(var_e5ca8555823fdc68.currenttarget)) {
    return var_e5ca8555823fdc68.currenttarget;
  }

  if(isstruct(var_e5ca8555823fdc68.owner)) {
    besttarget = {
      #origin: var_e5ca8555823fdc68.owner.origin
    };
  } else {
    var_90dba5da64aa1c79 = utility::callsharedfunc(#"hash_d4df5618faa82e09", #"hash_bd7316aff22a0e6d");

    if(var_90dba5da64aa1c79 && isvector(var_90dba5da64aa1c79.origin)) {
      besttarget = var_90dba5da64aa1c79;
    } else if(self.owner) {
      if(spawnlogic::function_1f5152a92aada360(#"start")) {
        if(!isDefined(level.var_476a7307401a4646)) {
          level.var_476a7307401a4646 = [self.team, team_utility::getotherteam(self.team)];
        }

        targetteam = utility::array_random(level.var_476a7307401a4646);
        spawn_points = self.owner spawnlogic::function_f89ebff0bfb8555(#"start", targetteam);
        besttarget = spawn_points[randomintrange(0, spawn_points.size)];
      } else {
        besttarget = self.owner getspawnpointforplayer();
      }
    }
  }

  if(besttarget) {
    besttarget.var_e58d13afa1b782fc = 0;
  }

  currenttime = gettime();

  foreach(player in teams::getenemyplayers(var_e5ca8555823fdc68.team, 1)) {
    if(!isDefined(player.var_e58d13afa1b782fc)) {
      player.var_e58d13afa1b782fc = 0;
    }

    if(level.var_86587f097a6ea895 && isDefined(player.var_e5002d881897ae07[var_e5ca8555823fdc68.entnum ?? utility::get_entity_number(var_e5ca8555823fdc68)]) && currenttime < player.var_e5002d881897ae07[var_e5ca8555823fdc68.entnum ?? utility::get_entity_number(var_e5ca8555823fdc68)]) {
      continue;
    }

    if(!isDefined(player.perks["specialty_blindeye"]) && (isstruct(besttarget) || player.var_e58d13afa1b782fc < besttarget.var_e58d13afa1b782fc)) {
      besttarget = player;
    }
  }

  if(!besttarget) {
    return;
  }

  besttarget.var_e58d13afa1b782fc++;
  return besttarget;
}

function private function_4ba1b4809ac8b9ed() {
  if(self.var_12bdcf7905c63778) {
    self.destination = getclosestpointonnavmesh(self.var_12bdcf7905c63778);
    return;
  }

  level.var_1200396612528afe[self.team] = rotatevector(level.var_1200396612528afe[self.team], vectortoangles((0, randomintrange(45, 270), 0)));
  var_c752d3f388f9b70a = squared(2000);

  if(self.owner && self.followplayer) {
    return getclosestpointonnavmesh(self.owner.origin + vectorNormalize(level.var_1200396612528afe[self.team]) * self.followdistance);
  }

  if(isDefined(level.mapcenter) && distancesquared(self.origin, level.mapcenter + level.var_1200396612528afe[self.team]) < var_c752d3f388f9b70a) {
    return getclosestpointonnavmesh(level.mapcenter + level.var_1200396612528afe[self.team]);
  }

  center = self.origin;
  return getclosestpointonnavmesh(center + level.var_1200396612528afe[self.team]);
}

function private function_ca82d35e08de257d() {
  besttarget = function_f59fb735f7f950ec();
  return besttarget.origin;
}

function private function_b4c9a325bde27872(destination, var_86e6773dafc61be1) {
  self.var_12bdcf7905c63778 = destination;
  self.var_c27afbd9fa0dce21 = var_86e6773dafc61be1;
}

function private function_6a6d9e5ce7a3921c() {
  self notify(#"hash_c2edb921a0dce729");
  self endon(#"hash_c2edb921a0dce729");

  if(self.var_12bdcf7905c63778) {
    self.destination = self.var_12bdcf7905c63778;
  }

  if(!self.destination) {
    return;
  }

  pointspacing = 50;
  disttodest = distance(self.origin, self.destination);

  if(disttodest < 500) {
    pointspacing = disttodest / 10;
  } else if(disttodest > 14000) {
    self.destination = self.origin + vectorNormalize(self.destination - self.origin) * 14000 * 0.5;
    var_d8903fc138875668 = 1;
  }

  var_6ba7397cdf0f5a11 = self.streakinfo.var_2cf65238266c20bc ?? 200;
  var_18ed0377b06bf7cf = self.streakinfo.var_b60175dee49da226 ?? 200;
  forwardvector = anglesToForward(self.angles);
  startpos = getclosestpointonnavmesh(self.origin);
  endpos = getclosestpointonnavmesh(self.destination);
  var_ad73dc98288cbce5 = distance(startpos, endpos);
  function_1d44f32bbd313a67(#"hash_ac18453e4d3816d5", var_ad73dc98288cbce5);
  var_e97c123d6685d87d = self.var_e97c123d6685d87d ? 2 : 1;
  var_306d0b39dc282209 = 100;
  var_c1c33da0718576c1 = 0.25;
  splinepoints = self findsplinepath(startpos, endpos, var_6ba7397cdf0f5a11, var_18ed0377b06bf7cf, pointspacing, forwardvector, (0, 0, 0), var_306d0b39dc282209, var_c1c33da0718576c1, 0, "small_veh_jump", undefined, 0, var_e97c123d6685d87d);

  if(level.var_86587f097a6ea895 && !var_d8903fc138875668 && splinepoints.size > 0 && self.var_f16b9b9de1c8214c) {
    finalnode = splinepoints[splinepoints.size - 1];

    if(distancesquared(finalnode, endpos) > 3600) {
      if(isDefined(self.currenttarget)) {
        if(!isDefined(self.currenttarget.var_e5002d881897ae07)) {
          self.currenttarget.var_e5002d881897ae07 = [];
        }

        self.currenttarget.var_e5002d881897ae07[self.entnum ?? utility::get_entity_number(self)] = gettime() + 5000;
      }

      function_b8205e7f8ba89b56();

      if(getdvarint(@ "hash_adb2ec5271784cf6")) {
        iprintln("<dev string:xd7>");
      }

      self notify(#"find_new_path");
      return;
    }
  }

  speedmph = isDefined(self.var_f16b9b9de1c8214c) || level.var_12b5cf5a854ce614 ? self.bundle.var_e6c9119eb92a8a4b ?? 40 : self.bundle.var_2fefba772e66567f ?? 20;
  speedips = utility::mph_to_ips(speedmph);

  if(var_e97c123d6685d87d == 2 && isDefined(splinepoints) && splinepoints.size > 4) {
    if(splinepoints.size >= 48) {
      splinepoints = utility::array_slice(splinepoints, 0, 47);
    }

    var_f2031896fbadeb97 = function_4c272d7ad789a554(splinepoints, speedips);

    if(isDefined(splinepoints) && isDefined(var_f2031896fbadeb97)) {
      splineid = function_53253e8ea222ed60(splinepoints, var_f2031896fbadeb97);
      self setconfigvalue("path", "catmullRomId", splineid);
      self.destination = splinepoints[splinepoints.size - 1];
    }
  }

  self setconfigvalue("p2p", "manualSpeed", speedips);
  self setconfigvalue("p2p", "throttleSpeedFarBelow", speedips);
  self setconfigvalue("p2p", "throttleSpeedFarAbove", speedips);
  self setconfigvalue("p2p", "throttleSpeedClose", speedips);
  self setconfigvalue("path", "instantaneousSpeed", speedips);

  if(isDefined(splinepoints)) {
    if(getdvarint(@ "hash_6df02de63de0987b")) {
      thread vehicle_roads::function_2b723e6a5a86a006(splinepoints, (1, 0, 0));
    }
  }

}

function private function_b8205e7f8ba89b56() {
  if(isDefined(self.currenttarget)) {
    self.currenttarget.var_e134aa630a5e9991 = undefined;
  }

  self.currenttarget = undefined;
  self.var_f16b9b9de1c8214c = undefined;
  self.lastupdate = undefined;
  self.var_43cba94fa35c4a4c = undefined;
  self.var_fd50365c07ed7af2 = undefined;
  self.destination = undefined;
  self setscriptablepartstate(#"lights", #"on");
  self setscriptablepartstate(#"alert", #"off");
  self setscriptablepartstate(#"locked_on", #"off");
  self setscriptablepartstate(#"speed_up", #"off");
  self setscriptablepartstate(#"Scanner", #"on");
}

function private function_298b7fc17047443e(startpos, endpos, speed) {
  segmentlength = distance(startpos, endpos);
  moverate = segmentlength / speed;

  if(moverate < 0.05) {
    moverate = 0.05;
  }

  return moverate;
}

function private function_4c272d7ad789a554(splinepoints, speedips) {
  durations = [];
  assert(splinepoints.size < 48);

  if(splinepoints.size >= 2) {
    for(index = 0; index < splinepoints.size - 1; index++) {
      currentpoint = splinepoints[index];
      nextpoint = splinepoints[index + 1];
      durations[durations.size] = function_298b7fc17047443e(currentpoint, nextpoint, speedips);
    }

    durations[durations.size] = durations[durations.size - 1];
  }

  return durations;
}

function private function_cda8373b1f520a14(potentialtarget) {
  grounddrone = self;
  var_4d6d8db137625ef4 = grounddrone.bundle.var_98cfa0c586dbacda ?? 200;
  var_978831c6cc85ec35 = squared(var_4d6d8db137625ef4);

  if(isDefined(potentialtarget)) {
    if(distancesquared(potentialtarget.origin, grounddrone.origin) < var_978831c6cc85ec35) {
      grounddrone thread function_e23da9a862b248a1();
      return;
    }

    if(isDefined(potentialtarget.var_e134aa630a5e9991) && potentialtarget.var_e134aa630a5e9991 != grounddrone) {
      if(distancesquared(grounddrone.origin, potentialtarget.origin) >= distancesquared(potentialtarget.var_e134aa630a5e9991.origin, potentialtarget.origin)) {
        potentialtarget.var_e134aa630a5e9991.currenttarget = undefined;
        potentialtarget.var_e134aa630a5e9991 = grounddrone;
      } else {
        return;
      }
    }

    if(isDefined(grounddrone.currenttarget) && potentialtarget != grounddrone.currenttarget) {
      grounddrone.lastupdate = undefined;
      grounddrone.currenttarget.var_e134aa630a5e9991 = undefined;
      grounddrone.var_43cba94fa35c4a4c = undefined;
      grounddrone.var_fd50365c07ed7af2 = undefined;
      grounddrone setscriptablepartstate(#"Scanner", #"on");
      grounddrone setscriptablepartstate(#"speed_up", #"off");
    }

    grounddrone.currenttarget = potentialtarget;
    grounddrone.currenttarget.var_e134aa630a5e9991 = grounddrone;
    bundle = grounddrone.bundle;
    var_2b53f65a1e09bc71 = bundle.var_608510bebd3304c7 ?? 500;
    var_27357b66438184f2 = squared(var_2b53f65a1e09bc71);

    if(!grounddrone.var_fd50365c07ed7af2 && distancesquared(grounddrone.origin, potentialtarget.origin) < var_27357b66438184f2) {
      grounddrone.var_fd50365c07ed7af2 = 1;

      if(!grounddrone.var_43cba94fa35c4a4c) {
        grounddrone.var_43cba94fa35c4a4c = 1;

        if(isDefined(bundle.var_fc29393dd6a75899) && isPlayer(grounddrone.currenttarget)) {
          grounddrone playsoundtoplayer(bundle.var_fc29393dd6a75899, grounddrone.currenttarget);
          grounddrone setscriptablepartstate(#"locked_on", #"on");
          grounddrone setscriptablepartstate(#"speed_up", #"on");
          grounddrone setscriptablepartstate(#"Scanner", #"off");
        }
      }

      if(isDefined(bundle.var_80ac010543fb1314)) {
        if(isPlayer(grounddrone.currenttarget)) {
          grounddrone playsoundtoplayer(bundle.var_80ac010543fb1314, grounddrone.currenttarget);
        } else if(grounddrone.currenttarget vehicle::is_vehicle()) {
          occupants = vehicle_occupancy::get_all_occupants(grounddrone.currenttarget);

          foreach(occupant in occupants) {
            grounddrone playsoundtoplayer(bundle.var_80ac010543fb1314, occupant);
          }
        }
      }
    }

    grounddrone.var_f16b9b9de1c8214c = grounddrone.currenttarget.origin;

    if(getdvarint(@ "hash_adb2ec5271784cf6")) {
      iprintln("<dev string:x118>");
    }

    grounddrone setscriptablepartstate(#"lights", #"off");
    grounddrone setscriptablepartstate(#"alert", #"on");

    if(!grounddrone.isjumping && distance(grounddrone.origin, grounddrone.currenttarget.origin) < var_4d6d8db137625ef4 * 1.5) {
      var_ed900f3828515217 = vectorNormalize(grounddrone.currenttarget.origin - grounddrone.origin) + (0, 0, 0.66);
      grounddrone thread function_d8ce55acdc91ec1d(var_ed900f3828515217, 15, 1);
    }

    currenttime = gettime();

    if(!isDefined(grounddrone.lastupdate)) {
      grounddrone.lastupdate = currenttime;
      grounddrone notify(#"found_target");
    }

    if(isDefined(grounddrone.lastupdate) && currenttime - grounddrone.lastupdate > 500) {
      grounddrone.lastupdate = undefined;
      grounddrone setscriptablepartstate(#"speed_up", #"off");
    }

    return;
  }

  if(isDefined(grounddrone.var_f16b9b9de1c8214c) && (distance(grounddrone.origin, grounddrone.var_f16b9b9de1c8214c) < var_4d6d8db137625ef4 || !isalive(grounddrone.currenttarget))) {
    grounddrone function_b8205e7f8ba89b56();

    if(getdvarint(@ "hash_adb2ec5271784cf6")) {
      iprintln("<dev string:x138>");
    }
  }
}

function private function_d8ce55acdc91ec1d(direction, force, var_d2b069981f690df) {
  self notify(#"hash_3968d1c68d157e08");
  self endon(#"hash_3968d1c68d157e08");
  self endon(#"death");
  self vehphys_impulse(direction, force, 1);
  self.isjumping = 1;

  if(var_d2b069981f690df) {
    self setscriptablepartstate(#"jump", #"on");
  }

  wait 1;

  if(isDefined(self)) {
    self.isjumping = 0;
    self setscriptablepartstate(#"jump", #"off");
  }

  self notify(#"reload_path");
}

function private function_3a4e55ab4178f7d8(ent) {
  grounddrone = self;

  if(grounddrone.owner.var_7197c4b3db0665fe) {
    return false;
  }

  if(!isDefined(ent)) {
    if(getdvarint(@ "hash_adb2ec5271784cf6")) {
      iprintln("<dev string:x155>" + ent getentitynumber() + "<dev string:x15e>");
    }

    return false;
  }

  if(ent == self) {
    if(getdvarint(@ "hash_adb2ec5271784cf6")) {
      iprintln("<dev string:x155>" + ent getentitynumber() + "<dev string:x16c>");
    }

    return false;
  }

  if(!isDefined(ent.team) || ent.team == grounddrone.team) {
    return false;
  }

  if(isDefined(grounddrone.var_5800352c39c9d945) && grounddrone.var_5800352c39c9d945 != ent.team) {
    return false;
  }

  if(isDefined(ent.perks["specialty_blindeye"])) {
    return false;
  }

  if(ent isscriptable() && ent getscriptablepartstate("active_camo_fx", 1) == #"super_fx_on") {
    return false;
  }

  if(isDefined(ent.var_e134aa630a5e9991) && ent.var_e134aa630a5e9991 != grounddrone && distancesquared(grounddrone.origin, ent.origin) >= distancesquared(ent.var_e134aa630a5e9991.origin, ent.origin)) {
    return false;
  }

  if(ent.bundle.var_abe63dfc8bf52329) {
    return false;
  }

  if(level.var_86587f097a6ea895 && isDefined(ent.var_e5002d881897ae07[grounddrone.entnum ?? utility::get_entity_number(grounddrone)]) && gettime() < ent.var_e5002d881897ae07[grounddrone.entnum ?? utility::get_entity_number(grounddrone)]) {
    return false;
  }

  return true;
}

function private function_e170b7e897daad61() {
  self notify(#"hash_3f91aba1fbcd0ea");
  self endon(#"hash_3f91aba1fbcd0ea");
  grounddrone = self;
  grounddrone endon(#"death", #"hash_8f7c05e81e94d718", #"hash_b15a39d4ac9b1720");
  playersearchradius = grounddrone.bundle.var_78690c4249aff10f ?? 2500;
  detonationradius = grounddrone.bundle.var_98cfa0c586dbacda ?? 200;
  var_cca72e710d69f47d = detonationradius * detonationradius;
  assert(playersearchradius > detonationradius);

  while(true) {
    if(!isDefined(grounddrone)) {
      return;
    }

    throttle::throttle_wait_in_queue(level.var_cf1a19e5b5e12970, grounddrone);
    var_4e82d0cafb625933 = 0;
    besttarget = undefined;
    players = getplayersinradius(grounddrone.origin, playersearchradius);

    foreach(player in players) {
      if(!isalive(player) || !function_3a4e55ab4178f7d8(player)) {
        continue;
      }

      distancesq = distancesquared(player.origin, grounddrone.origin);

      if(distancesq < var_cca72e710d69f47d) {
        grounddrone thread function_e23da9a862b248a1();
        return;
      }

      if(!besttarget || distancesq < var_4e82d0cafb625933) {
        var_4e82d0cafb625933 = distancesq;
        besttarget = player;
      }
    }

    if(isDefined(besttarget) || isDefined(grounddrone.var_f16b9b9de1c8214c)) {
      grounddrone function_cda8373b1f520a14(besttarget);
    }

    waitframe();
  }
}

function private function_ab24b20cc19e04ca() {
  self notify(#"hash_480c24c84e758166");
  self endon(#"hash_480c24c84e758166");
  self endon(#"death", #"hash_8f7c05e81e94d718", #"hash_b15a39d4ac9b1720");
  grounddrone = self;
  playersearchradius = grounddrone.bundle.var_78690c4249aff10f ?? 2500;
  var_850852de1c360389 = squared(playersearchradius);
  detonationradius = grounddrone.bundle.var_98cfa0c586dbacda ?? 200;
  var_cca72e710d69f47d = squared(detonationradius);
  assert(var_850852de1c360389 > var_cca72e710d69f47d);

  while(true) {
    throttle::throttle_wait_in_queue(level.var_cf1a19e5b5e12970, self);
    potentialtarget = undefined;
    var_9ab73cbee4b32d1a = getaiarrayinradius(self.origin, playersearchradius);

    if(utility::issharedfuncdefined(#"zm", #"hash_275603844e04e7ac")) {
      if(self.owner) {
        var_9ab73cbee4b32d1a = level[[utility::getsharedfunc(#"zm", #"hash_275603844e04e7ac")]](var_9ab73cbee4b32d1a, self.owner);
      }
    }

    foreach(ai in var_9ab73cbee4b32d1a) {
      var_6807b2ee4d1ea246 = distancesquared(ai.origin, grounddrone.origin);

      if(var_6807b2ee4d1ea246 > var_850852de1c360389) {
        continue;
      }

      if(!function_3a4e55ab4178f7d8(ai)) {
        continue;
      }

      if(var_6807b2ee4d1ea246 < var_cca72e710d69f47d) {
        grounddrone thread function_e23da9a862b248a1(grounddrone.bundle.gduexplosionradius ?? 225, grounddrone.bundle.var_f30f65c68e7d34ec ?? 500);
        return;
      }

      if(!isDefined(potentialtarget) || var_6807b2ee4d1ea246 < distancesquared(potentialtarget.origin, grounddrone.origin)) {
        potentialtarget = ai;
      }
    }

    if(isDefined(potentialtarget) || isDefined(grounddrone.var_f16b9b9de1c8214c)) {
      grounddrone function_cda8373b1f520a14(potentialtarget);
    }

    waitframe();
  }
}

function private function_f6453b7afec7b864(data) {
  data.attacker thread points::doscoreevent(#"hash_731419bf767945ec", data.objweapon, undefined, undefined, data.victim);
  function_e23da9a862b248a1();
}

function private function_5518ee0639d4515b(data) {
  data.attacker thread points::doscoreevent(#"hash_731419bf767945ec", data.objweapon, undefined, undefined, data.victim);

  if(self.var_5f8ae329b421d7d1) {
    utility::callsharedfunc(#"game", #"returnobjectiveid", self.var_5f8ae329b421d7d1);
    self.var_5f8ae329b421d7d1 = undefined;
  }

  function_49878dcffc3897d3();
}

function private function_49878dcffc3897d3() {
  self setscriptablepartstate(#"explode", #"on");
  wait 0.1;

  if(isDefined(self)) {
    self delete();
  }
}

function private function_e23da9a862b248a1(explosionradius, explosiondamage) {
  self notify(#"hash_f436c8839eda5ac4");
  self endon(#"hash_f436c8839eda5ac4");
  self notify(#"death");
  self endon(#"death");
  grounddrone = self;

  if(grounddrone.isdetonating || !grounddrone getcandamage()) {
    if(getdvarint(@ "hash_adb2ec5271784cf6")) {
      iprintln("<dev string:x181>" + istrue(grounddrone.isdetonating) + "<dev string:x1bc>" + !grounddrone getcandamage());
    }

    return;
  }

  if(isDefined(grounddrone.bundle.var_1a32a2efdd7fb91b)) {
    if(getdvarint(@ "hash_adb2ec5271784cf6")) {
      iprintln("<dev string:x1c8>");
      debugstar(grounddrone.origin + (0, 0, 25), (1, 0, 0), int(grounddrone.bundle.var_1a32a2efdd7fb91b / level.framedurationseconds), "<dev string:x1ef>", 0.4);
    }

    grounddrone.isdetonating = 1;
    wait grounddrone.bundle.var_1a32a2efdd7fb91b;
  }

  explosionradius = explosionradius ?? grounddrone.bundle.gduexplosionradius ?? 225;
  explosiondamage = explosiondamage ?? grounddrone.bundle.var_395b93d2fa9ee5de ?? 500;
  grounddrone thread function_5ce5073b55866116(explosionradius, explosiondamage);
}

function function_c6f87f7fd88f0601() {
  if(!self) {
    return;
  }

  self notify(#"death");
  grounddrone = self;
  streakinfo = grounddrone.streakinfo;
  owner = grounddrone.originalowner ?? grounddrone.owner;

  if(owner.var_425766479c15a2a0) {
    owner.var_425766479c15a2a0 = arrayremove(owner.var_425766479c15a2a0, grounddrone);
  }

  if(streakinfo && !streakinfo.var_fc297c214692ba76 && streakinfo.var_c6ee3e42cdb9da0f > 0) {
    streakinfo.var_c6ee3e42cdb9da0f--;
  }

  grounddrone vehicle_damage::set_can_damage(0);

  if(grounddrone.currenttarget) {
    grounddrone.currenttarget.var_e134aa630a5e9991 = undefined;
  }

  entityheadicons::setheadicon_deleteicon(grounddrone.headiconid);
  grounddrone delete();

  if(owner && streakinfo && !streakinfo.var_fc297c214692ba76 && !streakinfo.var_c6ee3e42cdb9da0f && !streakinfo.var_c0a2080fc59d32d4) {
    owner killstreak_utility::recordkillstreakendstats(streakinfo);
    owner notify(#"hash_7e98ed31da590793");
  }
}

function private function_5ce5073b55866116(explosionradius, explosiondamage, var_42a73acd85d56be5) {
  self notify(#"hash_25c9fa9d309f3b92");
  self endon(#"hash_25c9fa9d309f3b92");
  self notify(#"death");
  grounddrone = self;
  streakinfo = grounddrone.streakinfo;
  owner = grounddrone.originalowner ?? grounddrone.owner;

  if(owner.var_425766479c15a2a0) {
    owner.var_425766479c15a2a0 = arrayremove(owner.var_425766479c15a2a0, grounddrone);
  }

  if(!streakinfo.var_fc297c214692ba76) {
    if(streakinfo.var_c6ee3e42cdb9da0f > 0) {
      streakinfo.var_c6ee3e42cdb9da0f--;
    } else if(!isDefined(streakinfo.var_c6ee3e42cdb9da0f)) {
      assertmsg("<dev string:x1fa>");
    } else if(streakinfo.var_c6ee3e42cdb9da0f <= 0) {
      assertmsg("<dev string:x210>");
    }
  }

  bundle = grounddrone.bundle;
  var_1731f5a72d7af7d = bundle.var_1731f5a72d7af7d ?? 2;

  if(getdvarint(@ "hash_d0966e0938e098a0", getdvarint(@ "hash_22473e6f3d6e4627", 0))) {
    level callback::callback(#"killstreak_finish_use", {
      #streakinfo: streakinfo
    });
  }

  if(!streakinfo.var_fc297c214692ba76 && streakinfo.var_c6ee3e42cdb9da0f == var_1731f5a72d7af7d) {
    level callback::callback(#"killstreak_finish_use", {
      #streakinfo: streakinfo
    });
  }

  grounddrone vehicle_damage::set_can_damage(0);

  if(isDefined(grounddrone.currenttarget) && isDefined(grounddrone.currenttarget.var_e134aa630a5e9991)) {
    grounddrone.currenttarget.var_e134aa630a5e9991 = undefined;
  }

  var_42a73acd85d56be5 = var_42a73acd85d56be5 ?? 0;

  if(var_42a73acd85d56be5) {
    grounddrone.damageblockedteam = grounddrone.owner.team ?? grounddrone.team;
  }

  if(isPlayer(grounddrone.owner) && !var_42a73acd85d56be5) {
    grounddrone radiusdamage(grounddrone.origin, explosionradius, explosiondamage, explosiondamage, grounddrone.owner, "MOD_EXPLOSIVE", "ground_drone_unit");
  } else {
    grounddrone radiusdamage(grounddrone.origin, explosionradius, explosiondamage, explosiondamage, grounddrone, "MOD_EXPLOSIVE", "ground_drone_unit");
  }

  grounddrone setscriptablepartstate(#"explode", #"on");

  if(owner && streakinfo.var_c6ee3e42cdb9da0f == 0 && !streakinfo.var_c0a2080fc59d32d4) {
    owner killstreak_utility::recordkillstreakendstats(streakinfo);
    owner notify(#"hash_7e98ed31da590793");
  }

  wait 0.1;

  if(isDefined(grounddrone)) {
    entityheadicons::setheadicon_deleteicon(grounddrone.headiconid);
    grounddrone delete();
  }

  return false;
}

function private function_b9141bc33db0d651(streakinfo) {
  if(utility::issharedfuncdefined(#"killstreak", #"hash_bc456c37cf700436")) {
    self[[utility::getsharedfunc(#"killstreak", #"hash_bc456c37cf700436")]](undefined, undefined, undefined, undefined, streakinfo, 1000);
  }

  return true;
}

function private function_7d57c966c9a886e4(timeout) {
  self notify(#"hash_42004f54f6e93a73");
  self endon(#"hash_42004f54f6e93a73");
  self endon(#"death");
  wait timeout;
  thread function_e23da9a862b248a1(undefined, self.bundle.var_6a04c067c94e2f5d ?? 500);
}

function private function_a107af01c17fcc5e(streakname) {
  killstreakvehicle = self;
  scorepopup = "destroyed_" + streakname;
  vodestroyed = "destroyed_" + streakname;
  destroyedsplash = "callout_destroyed_" + streakname;
  var_c96bcef6709d6df1 = &function_71ea7dc7b8875dc1;
  var_d188942a41771ea1 = &function_309ba3aff609372b;
  premoddamagecallback = &function_ba95199b3c98e99d;
  postmoddamagecallback = &function_ffcac2655b91af68;
  deathcallback = &function_b38082e6f80c64f6;
  namespace_9d8e359c3b1041e5::killstreak_setupvehicledamagefunctionalitysharedfunc(streakname, killstreakvehicle, scorepopup, vodestroyed, destroyedsplash, var_c96bcef6709d6df1, var_d188942a41771ea1, premoddamagecallback, postmoddamagecallback, deathcallback);
  vehicle_tracking::register_instance(self, self.owner, self.owner.team);
}

function private function_71ea7dc7b8875dc1(streakname) {}

function private function_309ba3aff609372b(streakname) {}

function private function_ba95199b3c98e99d(data) {
  if(utility::issharedfuncdefined(#"hash_d4df5618faa82e09", #"hash_17a34b6647f8d0c")) {
    var_e3ff5c07bc778d54 = utility::callsharedfunc(#"hash_d4df5618faa82e09", #"hash_17a34b6647f8d0c", data);

    if(var_e3ff5c07bc778d54) {
      return var_e3ff5c07bc778d54;
    }
  }

  if(data.inflictor.streakname == "ground_drone_unit") {
    if(level.teambased && self.team == data.inflictor.team) {
      data.damage = 0;
      return 1;
    }
  }

  if(level.var_deb9d2b3de25799b) {
    var_2e92350940c6845e = level.sharedfuncs[#"killstreak"][#"getmodifieddamageusingdamagetuning"];

    if(var_2e92350940c6845e) {
      data.iskillstreak = 1;
      data.damage = self[[var_2e92350940c6845e]](data.attacker, data.objweapon, data.meansofdeath, data.damage, self.maxhealth, self.bundle.var_20cb8f4e47f3353e, data);
    }
  }

  return 1;
}

function private function_ffcac2655b91af68(data) {
  self.currenthealth -= data.damage;
  namespace_9d8e359c3b1041e5::killstreak_updatedamagestatesharedfunc(self.currenthealth);
  return true;
}

function private function_b38082e6f80c64f6(data) {
  self notify(#"death");
  self notify(#"hash_59d20f63d8740ef8", data.attacker);
  grounddrone = self;

  if(self.owner && data.attacker && data.attacker != self.owner) {
    self.owner.var_a26ef65e475429e++;

    if(self.owner.var_a26ef65e475429e >= 2) {
      currenttime = gettime();

      if(self.owner.var_c6f1d72f26715ecf + 7000 < currenttime) {
        self.owner.var_c6f1d72f26715ecf = currenttime;
      }
    }

    data.attacker thread points::doscoreevent(#"hash_731419bf767945ec", data.objweapon, undefined, undefined, self);

    if(utility::issharedfuncdefined(#"challenges", #"onvehiclekilled")) {
      data.attacker thread[[utility::getsharedfunc(#"challenges", #"onvehiclekilled")]](self, data.attacker, data.damage, data.objweapon);
    }
  }

  self.killedbyweapon = data.objweapon;
  thread function_5ce5073b55866116(grounddrone.bundle.var_c3af4691cbded308 ?? 128, grounddrone.bundle.var_395b93d2fa9ee5de ?? 500);
  return false;
}

function private function_7d4d398bc51aeb03() {
  self notify(#"hash_8e723c0e218fbff9");
  self endon(#"hash_8e723c0e218fbff9");
  self endon(#"death", #"hash_8f7c05e81e94d718", #"hash_b15a39d4ac9b1720");
  grounddrone = self;

  while(true) {
    self waittill(#"vehiclenavsplineinterrupted");

    if(getdvarint(@ "hash_adb2ec5271784cf6")) {
      iprintln("<dev string:x229>");
    }

    grounddrone notify(#"reload_path");
    waitframe();
  }
}

function private function_1fe906c78aa93cd2() {
  self notify(#"hash_93d70ab58937ef81");
  self endon(#"hash_93d70ab58937ef81");
  self endon(#"death", #"hash_8f7c05e81e94d718", #"hash_b15a39d4ac9b1720");

  if(!isDefined(level.var_7ae4c645bb57bac0)) {
    level.var_7ae4c645bb57bac0 = throttle::throttle_initialize("ground_drone_monitor_doors", 3);
  }

  radius = 96;

  if(isbrgamemode()) {
    function_9bd00c78b7087327(radius);
    return;
  }

  while(true) {
    throttle::throttle_wait_in_queue(level.var_7ae4c645bb57bac0, self);
    var_4049537beff91e38 = getentitylessscriptablearray(undefined, undefined, self.origin, radius, "door");

    foreach(door in var_4049537beff91e38) {
      if(door.sliding_door) {
        door.sliding_door notify(#"trigger", self);
        continue;
      }

      if(door.var_e958f5af05f687d1) {
        door.var_e958f5af05f687d1 notify(#"trigger", self);
        continue;
      }

      if(door isscriptableinstance() && door scriptableisdoor() && door scriptabledoorisclosed()) {
        door scriptabledooropen("away", self.origin);
      }
    }

    waitframe();
  }
}

function private function_9bd00c78b7087327(radius) {
  while(true) {
    var_4049537beff91e38 = function_15a5bbafd4a4bb67(self.origin, radius);

    foreach(door in var_4049537beff91e38) {
      if(door.sliding_door) {
        door.sliding_door notify(#"trigger", self);
        continue;
      }

      if(door.var_e958f5af05f687d1) {
        door.var_e958f5af05f687d1 notify(#"trigger", self);
        continue;
      }

      if(door isscriptableinstance() && door scriptableisdoor() && door scriptabledoorisclosed()) {
        door scriptabledooropen("away", self.origin);
      }
    }

    wait 0.5;
  }
}

function private function_83f8cf1b706c6934() {
  self notify(#"hash_f3096f733d948591");
  self endon(#"hash_f3096f733d948591");
  self endon(#"death", #"hash_8f7c05e81e94d718", #"hash_b15a39d4ac9b1720");
  grounddrone = self;

  while(true) {
    if(grounddrone.veh_speed < 4) {
      currenttime = gettime();

      if(!isDefined(grounddrone.stucktime)) {
        grounddrone.stucktime = currenttime;
      } else if(currenttime - grounddrone.stucktime > 5000) {
        if(getdvarint(@ "hash_2b6772e960f7573e")) {
          iprintln("<dev string:x243>");
        }

        if(!grounddrone.var_a1188a66ab743649) {
          grounddrone function_52e8e29a5d358518();
        } else {
          while(grounddrone.var_a1188a66ab743649) {
            waitframe();
          }
        }

        grounddrone.stucktime = undefined;
      }
    } else {
      grounddrone.stucktime = undefined;

      if(isDefined(grounddrone.hops)) {
        grounddrone.hops = undefined;
      }
    }

    waitframe();
  }
}

function private function_87261db8e25f5017() {
  self notify(#"hash_379d9b0c036dd92c");
  self endon(#"hash_379d9b0c036dd92c");
  self endon(#"death", #"hash_8f7c05e81e94d718", #"hash_b15a39d4ac9b1720");
  grounddrone = self;
  stuckdistance = getdvarint(@ "hash_7b247d30b0ae904e", 100);
  var_e1b53a0e2422581 = getdvarint(@ "hash_ceb5b49e96f9da48", 1000);
  lastpoint = grounddrone.origin;
  stucktime = gettime();
  distancetraveled = 0;

  while(true) {
    distancetraveled += distance(lastpoint, self.origin);
    lastpoint = self.origin;

    if(gettime() > stucktime + var_e1b53a0e2422581) {
      if(!grounddrone.var_a1188a66ab743649) {
        grounddrone function_52e8e29a5d358518();
        grounddrone notify(#"find_new_path");
      } else {
        while(grounddrone.var_a1188a66ab743649) {
          waitframe();
        }

        stucktime = gettime();
        distancetraveled = 0;
        grounddrone notify(#"reload_path");
      }
    }

    if(distancetraveled > stuckdistance) {
      stucktime = gettime();
      distancetraveled = 0;
      grounddrone.hops = undefined;
    }

    waitframe();
  }
}

function private function_e320e54c0e95e1b0() {
  self notify(#"hash_940f50c74a5a25ef");
  self endon(#"hash_940f50c74a5a25ef");
  self endon(#"death", #"hash_8f7c05e81e94d718", #"hash_b15a39d4ac9b1720");
  var_9cfc54fb7f27a969 = (0, 0, 0);

  while(true) {
    self waittill(#"hash_a15d527b47550672", traversal);
    var_9cfc54fb7f27a969 = self function_9f2ca3b67c0f1fe5();

    if(var_9cfc54fb7f27a969 && vectordot(var_9cfc54fb7f27a969, (0, 0, 1)) <= 0) {
      self vehphys_impulse(var_9cfc54fb7f27a969, 15, 1);
      wait 0.5;
      function_77b5789eb99c0300();
      self notify(#"reload_path");
      continue;
    }

    self notify(#"find_new_path");
  }
}

function private function_72395a7aeb57c4b8(hackeffect, attacker) {
  self notify(#"hash_b15a39d4ac9b1720");

  if(!hackeffect.var_30e7de3d76d5a085) {
    return;
  }

  if(self.owner) {
    self.owner thread killstreak_utility::playkillstreaktacomdialog(self.streakinfo, undefined, #"stolen_hacked");
  }

  self.originalowner = self.owner;
  self.owner = attacker;
  self.team = attacker.team;
  self.vehicleowner = attacker;
  self setotherent(attacker);
  self setscriptablepartstate(#"hacked", #"stolen", 0);
  gdutimeout = self.bundle.gdutimeout ?? 60;
  self.lifetimeendtime = int(gdutimeout * 1000 + gettime());
  thread function_7d57c966c9a886e4(gdutimeout);
  thread function_76e96222a80ccc76();
}

function private function_52e8e29a5d358518() {
  if(!isDefined(self.hops)) {
    self.hops = 1;
  } else if(self.hops == 2) {
    thread function_e23da9a862b248a1();
  } else {
    self.hops++;
  }

  self.var_a1188a66ab743649 = 1;
  self vehphys_impulse(anglesToForward(self.angles) + (0, 0, 1), 4, 1);
  waitframe();
  self rotateTo(vectortoangles((0, 0, 0)), 0.1);
  wait 3;
  self.var_a1188a66ab743649 = undefined;
}

function function_212cf2d1cbe3a717(spawnlocation) {
  fakeowner = spawnStruct();
  fakeowner.origin = spawnlocation;
  fakeowner.angles = vectortoangles((0, 1, 0));
  fakeowner.team = "none";
  streakinfo = spawnStruct();
  streakinfo.owner = fakeowner;
  streakinfo.streakname = "ground_drone_unit";
  streakinfo.team = "none";
  streakinfo.var_fc297c214692ba76 = 1;
  bundle = killstreak::function_85b2d8e857ab4898("ground_drone_unit");
  streakinfo.bundle = bundle ?? level.streakglobals.streakbundles["ground_drone_unit"];

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return 0;
    }
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      streakinfo notify(#"killstreak_finished_with_deploy_weapon");
      return 0;
    }
  }

  if(level.gameended) {
    streakinfo notify(#"killstreak_finished_with_deploy_weapon");
    return 0;
  }

  level thread function_f9b4c7aa28280fa6(fakeowner, streakinfo);
}

function private function_4c91593b97a609d2(attacker, var_fe3e79af20f4739a) {
  speedmph = isDefined(self.var_f16b9b9de1c8214c) ? self.bundle.var_e6c9119eb92a8a4b ?? 40 : self.bundle.var_2fefba772e66567f ?? 20;
  speedips = utility::mph_to_ips(speedmph);
  self function_eb88c4e66edbc855("p2p", "manualSpeed", speedips * var_fe3e79af20f4739a);
}

function private function_4beb7d9fc1f8a791() {
  function_76e96222a80ccc76();
}

function private function_ee8338ca538ce1b7(streakinfo) {
  self endon(#"disconnected", #"hash_7e98ed31da590793");
  level waittill(#"game_ended");

  if(self && streakinfo) {
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"hash_bf17c172d25e8b3d"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      self[[var_32dbca3143d9c4a5]](streakinfo);
    }
  }
}

function private function_bc57d3b29f4fa2ed() {
  while(true) {
    if(getdvarint(@ "hash_f4ddd875b84ad5b4", 0)) {
      var_b140c3294c65f897 = undefined;
      destination = undefined;

      foreach(var_e5ca8555823fdc68 in level.var_9bd6fe4bdb78968d) {
        destination = var_e5ca8555823fdc68.owner.origin;

        if(var_b140c3294c65f897) {
          destination = var_b140c3294c65f897.origin;
        }

        if(distance(var_e5ca8555823fdc68.origin, destination) > 250) {
          var_e5ca8555823fdc68.destination = destination;
          var_e5ca8555823fdc68 thread function_6a6d9e5ce7a3921c();
        }

        waitframe();
      }
    }

    wait 0.5;
  }
}

function private function_e6c1d26b59c3e35c() {
  while(true) {
    if(getdvarint(@ "hash_5ec10a598166f3de", 0)) {
      foreach(var_e5ca8555823fdc68 in level.var_9bd6fe4bdb78968d) {
        var_e5ca8555823fdc68 thread function_d8ce55acdc91ec1d((0, 0, 1), 7, 1);
      }

      wait 2;
      continue;
    }

    waitframe();
  }
}

function private function_4b930d4187a8cddf() {
  while(true) {
    foreach(var_e5ca8555823fdc68 in level.var_9bd6fe4bdb78968d) {
      if(getdvarint(@ "hash_dea7238ed6be8dd3", 0)) {
        if(!var_e5ca8555823fdc68.var_890255784493fa61) {
          var_e5ca8555823fdc68 setscriptablepartstate(#"locked_on", #"on");
          var_e5ca8555823fdc68 setscriptablepartstate(#"speed_up", #"on");
          var_e5ca8555823fdc68 setscriptablepartstate(#"Scanner", #"off");
          var_e5ca8555823fdc68 setscriptablepartstate(#"lights", #"off");
          var_e5ca8555823fdc68 setscriptablepartstate(#"alert", #"on");
          var_e5ca8555823fdc68.var_890255784493fa61 = 1;
        }

        continue;
      }

      if(var_e5ca8555823fdc68.var_890255784493fa61) {
        var_e5ca8555823fdc68 setscriptablepartstate(#"locked_on", #"off");
        var_e5ca8555823fdc68 setscriptablepartstate(#"speed_up", #"off");
        var_e5ca8555823fdc68 setscriptablepartstate(#"Scanner", #"on");
        var_e5ca8555823fdc68 setscriptablepartstate(#"lights", #"on");
        var_e5ca8555823fdc68 setscriptablepartstate(#"alert", #"off");
        var_e5ca8555823fdc68.var_890255784493fa61 = 0;
      }
    }

    waitframe();
  }
}

function private function_575cbe99f429074d() {
  while(true) {
    if(getdvarint(@ "hash_6b1c4d90b19b3d63", 0)) {
      foreach(var_e5ca8555823fdc68 in level.var_9bd6fe4bdb78968d) {
        var_b7e295786fca3ba7 = anglestoright(var_e5ca8555823fdc68.angles);
        var_e5ca8555823fdc68.destination = var_e5ca8555823fdc68.origin + anglestoright(var_e5ca8555823fdc68.angles) * 10;
        var_e5ca8555823fdc68 thread function_6a6d9e5ce7a3921c();
      }
    }

    waitframe();
  }
}

function private function_9cb52b320d46c405() {
  foreach(var_e5ca8555823fdc68 in level.var_9bd6fe4bdb78968d) {
    var_e5ca8555823fdc68 thread function_e23da9a862b248a1();
  }
}

function private function_a0e069a24e822fe8(var_6e4cf32910d62e5b) {
  foreach(player in level.players) {
    if(var_6e4cf32910d62e5b == player.name) {
      player.var_364c87df61679b25 = player.var_364c87df61679b25 ?? 0;
      player.var_364c87df61679b25 = !player.var_364c87df61679b25;

      if(player) {
        player notifyonplayercommand("<dev string:x257>", "<dev string:x264>");
        continue;
      }

      player notifyonplayercommandremove("<dev string:x257>", "<dev string:x264>");
    }
  }
}

function private function_4f5711dd00220a10() {
  level endon(#"game_ended");

  foreach(player in level.players) {
    if(isPlayer(player)) {
      player function_212cf2d1cbe3a717(player.origin);
      return;
    }
  }
}

function private function_aa6d777ea5766148() {
  devgui::function_9082edeb5db93280("<dev string:x26c>");
  devgui::function_eaac4ba4b3caf621("<dev string:x282>", @ "hash_22473e6f3d6e4627");
  devgui::function_eaac4ba4b3caf621("<dev string:x29c>", @ "hash_bb3ac8791efdd0c4");
  devgui::function_eaac4ba4b3caf621("<dev string:x2a9>", @ "hash_3472a23cc9ee7f98");
  devgui::function_eaac4ba4b3caf621("<dev string:x2bb>", @ "hash_f4ddd875b84ad5b4");
  devgui::function_eaac4ba4b3caf621("<dev string:x2c9>", @ "hash_5ec10a598166f3de");
  devgui::function_eaac4ba4b3caf621("<dev string:x2d5>", @ "hash_dea7238ed6be8dd3");
  devgui::function_eaac4ba4b3caf621("<dev string:x2e2>", @ "hash_6b1c4d90b19b3d63");
  devgui::function_eaac4ba4b3caf621("<dev string:x2f0>", @ "hash_d963ad33fe173a");
  devgui::function_eaac4ba4b3caf621("<dev string:x2ff>", @ "hash_9cc7f8709549573b");
  devgui::function_77df7fe7dd273e10();
  thread function_c8c51b8e489e21ef();
}

function private function_c8c51b8e489e21ef() {
  level.var_9bd6fe4bdb78968d = [];
  thread function_bc57d3b29f4fa2ed();
  thread function_e6c1d26b59c3e35c();
  thread function_4b930d4187a8cddf();
  thread function_575cbe99f429074d();

  while(true) {
    var_6e4cf32910d62e5b = getDvar(@ "hash_6680968c4b8d69c3");

    if(getdvarint(@ "hash_bb3ac8791efdd0c4", 0)) {
      setDvar(@ "hash_bb3ac8791efdd0c4", 0);
      thread function_64e07b12869cf07f(var_6e4cf32910d62e5b);
    }

    if(getdvarint(@ "hash_3472a23cc9ee7f98", 0)) {
      setDvar(@ "hash_3472a23cc9ee7f98", 0);

      foreach(player in level.players) {
        if(player.name == var_6e4cf32910d62e5b) {
          function_212cf2d1cbe3a717(player.origin);
        }
      }
    }

    if(getdvarint(@ "hash_d963ad33fe173a", 0)) {
      setDvar(@ "hash_d963ad33fe173a", 0);
      thread function_9cb52b320d46c405();
    }

    if(getdvarint(@ "hash_9cc7f8709549573b", 0)) {
      setDvar(@ "hash_9cc7f8709549573b", 0);
      thread function_a0e069a24e822fe8(var_6e4cf32910d62e5b);
    }

    waitframe();
  }
}

function private function_7cca71da389c78a4() {
  self notify(#"hash_dbaaebaf16950a9");
  self endon(#"hash_dbaaebaf16950a9");
  self.owner waittill(#"weapon_fired");
  lookatpos = player_utility::getplayerlookatpos(self.owner);
  self.var_12bdcf7905c63778 = getclosestpointonnavmesh(lookatpos);
  function_76e96222a80ccc76();
}

function private function_64e07b12869cf07f(var_6e4cf32910d62e5b) {
  foreach(player in level.players) {
    if(player.name == var_6e4cf32910d62e5b) {
      streakinfo = spawnStruct();
      streakinfo.owner = player;
      streakinfo.streakname = "<dev string:x30c>";
      streakinfo.team = player.team;
      spawnpoint = player.origin + anglesToForward(player.angles) * 100 + anglestoup(player.angles) * 10;

      if(!isDefined(streakinfo.var_c6ee3e42cdb9da0f)) {
        streakinfo.var_c6ee3e42cdb9da0f = 0;
      }

      streakinfo.var_c6ee3e42cdb9da0f++;
      var_e5ca8555823fdc68 = function_bf849300daf6e7da(player, player.team, spawnpoint, streakinfo);
    }
  }
}

function private function_1e77d301783825eb(streakinfo) {
  self notify(#"hash_9f865f9b3adbb975");
  self endon(#"hash_9f865f9b3adbb975");
  level endon(#"game_ended");
  droneowner = self;
  var_4006ded933c58a6b = [];
  var_9c24cda4231d198d = [];
  var_3ce2f3eec5959d29 = squared(250);
  var_54822c0a1202aa8b = 8;
  lastorigin = self.origin;
  mindistancesq = 14400;

  while(true) {
    if(getdvarint(@ "hash_49605e50f4560b65", 0) == 0 && distancesquared(lastorigin, self.origin) >= mindistancesq) {
      lastorigin = self.origin;
      spawndata = {
        #spawns: []
      };
      i = droneowner function_5ed755a95eee7c63(spawndata, streakinfo);

      if(spawndata.spawns.size >= var_54822c0a1202aa8b) {
        data = {
          #spawns: spawndata.spawns, #origin: self.origin
        };
        var_4006ded933c58a6b[var_4006ded933c58a6b.size] = data;
      } else {
        var_9c24cda4231d198d[var_9c24cda4231d198d.size] = self.origin;
      }
    }

    foreach(data in var_4006ded933c58a6b) {
      print3d(data.origin, i, (0, 1, 0), 1, 10, 1);
    }

    foreach(point in var_9c24cda4231d198d) {
      level thread debug::drawsphere(point, 10, 1, (1, 0, 0));
    }

    waitframe();
  }
}

# /