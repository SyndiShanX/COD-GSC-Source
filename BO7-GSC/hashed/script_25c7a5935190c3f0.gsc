/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_25c7a5935190c3f0.gsc
**********************************************/

#using scripts\mp\killstreaks\chopper_support.gsc;
#using scripts\common\utility;
#using scripts\common\vehicle_tracking;
#using scripts\mp\gametypes\br_lootchopper;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\utility\teams;

#namespace namespace_1999aeb00a58bdf6;

function init() {
  if(!isDefined(level.loot_choppers)) {
    br_lootchopper::init();
  }
}

function function_85608fb9f5b8fa01(var_530a642361ea8773, initialtarget, initialorigin, spawn_properties) {
  level.averagealliesz = 0;
  startingposition = initialorigin;
  startingangles = (0, 0, 0);
  spawnvehicletype = "veh_chopper_support_dmz_mp";
  chopper = vehicle_tracking::spawn_helicopter(undefined, startingposition, startingangles, spawnvehicletype, "veh8_mil_air_palfa_east");

  if(!isDefined(chopper)) {
    return;
  }

  chopper.speed = spawn_properties.speed;
  chopper.accel = spawn_properties.accel;
  chopper.lifetime = getdvarint(@ "hash_c9bf362f07c0b844", 9999);
  chopper.team = spawn_properties.team;
  chopper.angles = startingangles;
  chopper.flaresreservecount = getdvarint(@ "hash_8bb2d173674d701a", 0);
  chopper.pathstart = startingposition;
  chopper.pathgoal = var_530a642361ea8773.origin;
  chopper.currentaction = undefined;
  chopper.currenttarget = var_530a642361ea8773;
  chopper.heightoffset = (0, 0, getdvarint(@ "hash_5e4f7a1dffad4bd0", 750));
  chopper.patrolzone = undefined;
  chopper.patrollocation = undefined;
  chopper.patrolradius = undefined;
  chopper.stage3accradius = 35;
  chopper.crashoffset = chopper.heightoffset[2] - 250;
  chopper.var_1251b1a2222c8f66 = chopper function_dd1b9b9db137236a(initialtarget);
  chopper setmaxpitchroll(15, 15);
  chopper vehicle_setspeed(spawn_properties.speed, spawn_properties.accel);
  chopper sethoverparams(50, 5, 2.5);
  chopper setturningability(0.5);
  chopper setyawspeed(100, 25, 25, 0.1);
  chopper setCanDamage(1);
  chopper setneargoalnotifydist(768);
  chopper setvehicleteam(chopper.team);
  chopper.currenthealth = getdvarint(@ "hash_bb80e65b55c98289", spawn_properties.health);
  chopper.health = spawn_properties.health;
  chopper.maxhealth = getdvarint(@ "hash_bb80e65b55c98289", spawn_properties.health);
  chopper sentientpoolmanager::registersentient("Level_Vehicle", chopper.team);
  chopper br_lootchopper::lootchopper_setupdamagefunctionality();
  chopper setscriptablepartstate("blinking_lights", "on", 0);
  chopper setscriptablepartstate("engine", "on", 0);
  chopper.turretproperties = spawnStruct();
  chopper.turretproperties.ammo = 16;
  chopper.turretproperties.cooldown = 3;
  chopper.turretproperties.var_e3b4cbb02d09d139 = 0.1;
  chopper.turretproperties.accuracy = 40;
  chopper.turretproperties.range_squared = 4000000;
  chopper.frontturret = spawnturret("misc_turret", chopper gettagorigin("tag_turret_front"), "chopper_support_turret_mp");
  chopper.frontturret setModel("veh9_mil_air_heli_ahotel64_turret");
  chopper.frontturret.team = chopper.team;
  chopper.frontturret.angles = chopper.angles;
  chopper.frontturret.turreton = 1;
  chopper.frontturret.name = "front_turret";
  chopper.frontturret.attackingtarget = var_530a642361ea8773;
  chopper.frontturret.vehicleparent = "loot_chopper";
  chopper.frontturret linkTo(chopper);
  chopper.frontturret setturretteam(chopper.team);
  chopper.frontturret setturretmodechangewait(0);
  chopper.frontturret setmode("manual");
  chopper.frontturret setdefaultdroppitch(45);
  chopper.frontturret.owner = chopper;
  chopper.frontturret.groundtargetent = spawn("script_model", chopper.origin);
  chopper.frontturret.groundtargetent setModel("tag_origin");
  chopper.frontturret.groundtargetent dontinterpolate();
  chopper.rearturret = spawnturret("misc_turret", chopper gettagorigin("tag_turret_rear"), "chopper_support_turret_mp");
  chopper.rearturret setModel("veh9_mil_air_heli_ahotel64_turret");
  chopper.rearturret.team = chopper.team;
  chopper.rearturret.angles = chopper.angles;
  chopper.rearturret.turreton = 1;
  chopper.rearturret.name = "rear_turret";
  chopper.rearturret.attackingtarget = var_530a642361ea8773;
  chopper.rearturret.vehicleparent = "loot_chopper";
  chopper.rearturret linkTo(chopper);
  chopper.rearturret setturretteam(chopper.team);
  chopper.rearturret setturretmodechangewait(0);
  chopper.rearturret setmode("manual");
  chopper.rearturret setdefaultdroppitch(45);
  chopper.rearturret.owner = chopper;
  chopper.rearturret.groundtargetent = spawn("script_model", chopper.origin);
  chopper.rearturret.groundtargetent setModel("tag_origin");
  chopper.rearturret.groundtargetent dontinterpolate();
  chopper.frontturret thread function_2dfc1f0ec56cd65f();
  chopper.frontturret thread function_f160599fd6ec77a5();
  chopper.rearturret thread function_2dfc1f0ec56cd65f();
  chopper.rearturret thread function_f160599fd6ec77a5();
  chopper thread function_1c9fcbc2201fd854();
  chopper notify(#"hash_7a1da62474bd7350", &function_b178b367906b8a92);
  chopper thread function_392aab933e809426();
  level.loot_choppers[level.loot_choppers.size] = chopper;
  chopper.patrolfunc = &function_1c9fcbc2201fd854;
  chopper.cleanupfunc = &function_1bf4e70db26d7b62;
  chopper thread chopper_support::choppersupport_neargoalsettings();

  if(utility::issharedfuncdefined(#"flares", #"hash_c8c23ade5da7f4bb")) {
    chopper thread[[utility::getsharedfunc(#"flares", #"hash_c8c23ade5da7f4bb")]](&chopper_support::choppersupport_handlemissiledetection);
  }

  chopper thread chopper_support::choppersupport_movetolocation(chopper.pathgoal, 1);
  return chopper;
}

function function_dd1b9b9db137236a(player) {
  squadmates = teams::getsquadmates(player.team);

  if(!isDefined(squadmates)) {
    if(isPlayer(player)) {
      return player;
    }

    assertmsg("<dev string:x24>");
    return;
  }

  return squadmates;
}

function function_b7ee5d2c9c1e274c() {
  new_target = undefined;

  if(!isDefined(self.var_1251b1a2222c8f66) || self.var_1251b1a2222c8f66.size <= 0) {
    return;
  }

  foreach(target in self.var_1251b1a2222c8f66) {
    if(isDefined(target) && target != self.currenttarget) {
      new_target = target;
    }
  }

  return new_target;
}

function function_799229df97d8f636() {
  potential_targets = self.var_1251b1a2222c8f66;

  foreach(target in self.var_1251b1a2222c8f66) {
    if(isDefined(target)) {
      if(distance2dsquared(self.origin, target.origin) > self.turretproperties.range_squared) {
        potential_targets = arrayremove(potential_targets, target);
      }
    }
  }

  return utility::array_random(potential_targets);
}

function function_1c9fcbc2201fd854(initialpatrol) {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    self waittill(#"hash_7a1da62474bd7350", movement_thread);
    self thread[[movement_thread]]();
  }
}

function function_b178b367906b8a92() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_7a1da62474bd7350");
  self endon(#"leaving");

  while(true) {
    wait 4;

    if(!isDefined(self.currenttarget)) {
      self notify(#"change_target", function_b7ee5d2c9c1e274c());
    }

    if(!isDefined(self.var_1251b1a2222c8f66) || self.var_1251b1a2222c8f66.size <= 0) {
      return;
    }

    chopper_support::choppersupport_movetolocation(self.currenttarget, 1);
  }
}

function function_f80115a30e1e8149() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_7a1da62474bd7350");

  while(true) {
    wait randomfloat(1);
  }
}

function function_f160599fd6ec77a5() {
  level endon(#"game_ended");
  self.owner endon(#"death");
  self.owner endon(#"leaving");
  waitframe();
  self.oncooldown = 0;
  self.ammo = self.owner.turretproperties.ammo;

  if(!isDefined(self.owner.var_1251b1a2222c8f66) || self.owner.var_1251b1a2222c8f66.size <= 0) {
    return;
  }

  self.owner chopper_support::choppersupport_setcurrenttarget(self, self.owner.var_1251b1a2222c8f66[0]);

  while(true) {
    if(!isDefined(self.owner.currenttarget)) {
      self.attackingtarget = self.owner function_799229df97d8f636();

      if(!isDefined(self.attackingtarget)) {
        break;
      }
    }

    if(!self.oncooldown && distance2dsquared(self.owner.currenttarget.origin, self.origin) < self.owner.turretproperties.range_squared) {
      self.oncooldown = 1;
      thread function_3ee9796bc2fc4942(self.ammo, self.owner.turretproperties.var_e3b4cbb02d09d139);
    }

    waitframe();
  }
}

function function_3ee9796bc2fc4942(var_c5f2ea434b79460e, var_54ffb81288a4d6ad) {
  level endon(#"game_ended");
  self.owner endon(#"death");
  self.owner endon(#"leaving");
  shotsfired = 0;

  while(shotsfired < var_c5f2ea434b79460e) {
    self.attackingtarget = self.owner function_799229df97d8f636();

    if(!isDefined(self.attackingtarget)) {
      return;
    }

    self.groundtargetent.origin = self.attackingtarget.origin;
    x = self.groundtargetent.origin[0];
    y = self.groundtargetent.origin[1];
    z = self.groundtargetent.origin[2];
    var_9308af3e182222e4 = randomint(10) > 5 ? -1 : 1;
    var_9308b03e18222517 = randomint(10) > 5 ? -1 : 1;
    x_offset = randomfloat(1) * self.owner.turretproperties.accuracy * var_9308af3e182222e4 + x;
    y_offset = randomfloat(1) * self.owner.turretproperties.accuracy * var_9308b03e18222517 + y;
    self.groundtargetent.origin += (x_offset, y_offset, z);
    self shootturret("tag_flash");
    shotsfired += 1;
    wait var_54ffb81288a4d6ad;
  }

  wait self.owner.turretproperties.cooldown;
  self.oncooldown = 0;
}

function function_2dfc1f0ec56cd65f(giventarget) {
  level endon(#"game_ended");
  self.owner endon(#"death");
  self.owner endon(#"leaving");
  self.attackingtarget = self.owner.var_1251b1a2222c8f66[0];
  self.owner setlookatent(self.attackingtarget);

  while(true) {
    if(!isDefined(self.owner.var_1251b1a2222c8f66) || self.owner.var_1251b1a2222c8f66.size <= 0) {
      return;
    }

    self.groundtargetent.origin = self.owner.currenttarget.origin + (0, 0, 32);
    waitframe();
  }
}

function function_392aab933e809426() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    self waittill(#"change_target", new_target);

    if(!isDefined(new_target)) {
      self notify(#"hash_1b391899c7a1c5d2", &function_f80115a30e1e8149);
      continue;
    }

    self.currenttarget = new_target;
  }
}

function function_1bf4e70db26d7b62() {
  br_lootchopper::lootchopper_cleanup();
}