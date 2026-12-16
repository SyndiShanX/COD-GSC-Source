/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\combat.gsc
**************************************/

#using scripts\anim\utility_common;
#using scripts\asm\asm;
#using scripts\asm\asm_bb;
#using scripts\common\cap;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle_aianim;
#using scripts\common\vehicle_occupancy;
#using scripts\smartobjects\utility;

#namespace combat;

function soldier_init_common() {
  cap::init_cap();
  self.disablecoveringfire = 0;
  self.var_e04c40a1043ed9d = 1.5;
  self function_5c50b48c0c81d566("all", 1, "bt");
}

function function_1586434511dd01c5(guy) {
  points = [];
  forward = anglesToForward(self.angles);
  left = anglestoleft(self.angles);
  up = anglestoup(self.angles);
  guyvehicle = guy getlinkedparent();
  guyspeed = length(guyvehicle vehicle_getvelocity());
  var_26f8151bc07767c7 = anglesToForward(guyvehicle.angles);
  selfvelocity = self vehicle_getvelocity();
  selfspeed = length(selfvelocity);
  isreverse = vectordot(forward, selfvelocity) < 0;

  if(isreverse) {
    selfspeed *= -1;
  }

  vehiclejumpoffsets = [];
  vehiclejumpoffsets[0] = (-50, 0, -10);

  foreach(offsetdata in vehiclejumpoffsets) {
    forwardvector = forward * offsetdata[0];
    leftvector = left * offsetdata[1];
    upvector = up * offsetdata[2];
    point = self.origin + forwardvector + leftvector + upvector;
    points[points.size] = point;
  }

  return points;
}

function vehiclejump(taskid) {
  if(!getdvarint(@ "hash_18f07c17515921ea")) {
    return anim.failure;
  }

  if(!self.var_54255f3ab05444f1) {
    return anim.failure;
  }

  vehicle = self._blackboard.currentvehicle;

  if(gettime() < 5000) {
    return anim.failure;
  }

  if(!isDefined(level.player.veh)) {
    return anim.failure;
  }

  player_vehicle = level.player.veh;

  if(isDefined(player_vehicle.jumperrider)) {
    return anim.failure;
  }

  if(!isDefined(level.var_48069d79f75860a8)) {
    level.var_48069d79f75860a8 = 0;
  }

  if(gettime() < level.var_48069d79f75860a8) {
    return anim.failure;
  }

  if(self.var_38c348375f5455ef) {
    return anim.failure;
  }

  var_c4f1097876935509 = self._blackboard.currentvehicleanimalias;
  var_c4b257b1c21359c2 = self._blackboard.chosenvehicleanimpos_seatalias;
  animresult = archetypegetrandomalias(var_c4f1097876935509, "vehicle_jumper_jump", var_c4b257b1c21359c2, asm::asm_isfrantic());

  if(!isDefined(animresult)) {
    return anim.failure;
  }

  jumptoarcname = player_vehicle.vehicleanimalias;
  jumptoalias = string(2);
  animresult = archetypegetrandomalias(jumptoarcname, "vehicle_jumper_get_up", jumptoalias, asm::asm_isfrantic());

  if(!isDefined(animresult)) {
    return anim.failure;
  }

  if(!isalive(player_vehicle)) {
    return anim.failure;
  }

  if(distancesquared(player_vehicle.origin, vehicle.origin) > 40000) {
    return anim.failure;
  }

  if(self.vehicle_position == 0) {
    var_47e8bb84ac6b9e2b = vehicle.riders.size == 1 || vehicle.health < 25;

    if(!var_47e8bb84ac6b9e2b) {
      return anim.failure;
    }
  }

  var_8b6714ee2b009ebe = self._blackboard.var_fef1650fd4ff6f6 && self.canshootinvehicle;
  var_de6f47e9ce60c2d5 = vectortoangles(player_vehicle.origin - self.origin);
  var_33b08ccb19e1177c = angleclamp(var_de6f47e9ce60c2d5[1]);
  facing_yaw = angleclamp(self.angles[1]);
  angle_diff = angleclamp180(var_33b08ccb19e1177c - facing_yaw);

  if(var_8b6714ee2b009ebe && abs(angle_diff) > 45) {
    return anim.failure;
  }

  if(!self islinked()) {
    return anim.failure;
  }

  jumpdata = spawnStruct();
  jumpdata.vehicle = player_vehicle;
  jumpdata.prevvehicle = vehicle;
  points = player_vehicle function_1586434511dd01c5(self);
  var_c2bda762e264b1cb = 99999999;

  foreach(index, point in points) {
    var_513f906a77bfa122 = distancesquared(point, self.origin);

    if(var_513f906a77bfa122 <= 57600) {
      jumpdata.index = index;
      jumpdata.point = point;
      var_c2bda762e264b1cb = var_513f906a77bfa122;
      break;
    }
  }

  if(!isDefined(jumpdata.point)) {
    return anim.failure;
  }

  foreach(rider in vehicle.riders) {
    if(self != rider) {
      drivercanjump = vehicle.health < 25;

      if(rider.vehicle_position != 0 || drivercanjump) {
        if(distancesquared(jumpdata.point, rider.origin) < var_c2bda762e264b1cb) {
          return anim.failure;
        }
      }
    }
  }

  vehicle_yaw = angleclamp180(player_vehicle.angles[1]);
  angles = vectortoangles(self.origin - jumpdata.point);
  yaw = angleclamp180(angles[1]);
  yaw_diff = angleclamp180(yaw - vehicle_yaw);

  if(yaw_diff < 82 && yaw_diff > -82 || yaw_diff > 98 || yaw_diff < -98) {
    return anim.failure;
  }

  self.jumpdata = jumpdata;
  player_vehicle.jumperrider = self;
  level.var_48069d79f75860a8 = gettime() + 20000;
  cap::cap_start("vehicle_jumper", player_vehicle.vehicleanimalias);
  vehicle.riders = arrayremove(vehicle.riders, self);
  vehicle_occupancy::update_occupancy(self);
  return anim.success;
}

function VehicleMayMelee(taskid) {
  vehicle = self._blackboard.currentvehicle;

  if(!isDefined(vehicle)) {
    return anim.failure;
  }

  pos = self._blackboard.var_25799974c1f2939b;
  aianims = vehicle_aianim::anim_pos(vehicle, pos);

  if(!aianims.canmeleeinvehicle) {
    return anim.failure;
  }

  return anim.success;
}

function updateeveryframe_noncombat(taskid) {
  asm_bb::bb_requestweapon(weaponclass(self.primaryweapon));
  whizbyevent = asm::asm_getephemeraleventdata("ai_notify", "bulletwhizby");

  if(isDefined(whizbyevent)) {
    if(!self.disablebulletwhizbyreaction) {
      whizbyenemy = whizbyevent[0];
      enemynear = isDefined(whizbyenemy) && distancesquared(self.origin, whizbyenemy.origin) < 160000;

      if(enemynear || utility::cointoss()) {
        self._blackboard.whizbyeventtime = gettime() - 50;
      }
    }
  } else {
    var_aa1811af1a698594 = 100;

    if(isDefined(self._blackboard.whizbyeventtime) && gettime() > self._blackboard.whizbyeventtime + var_aa1811af1a698594) {
      self._blackboard.whizbyeventtime = undefined;
    }
  }

  self.looktarget = undefined;
  return anim.success;
}

function shouldbefrantic() {
  if(isDefined(self.frantic)) {
    return self.frantic;
  }

  return 0;
}

function hasammoinclip() {
  turret = getusedturret();

  if(isDefined(turret)) {
    return true;
  }

  if(!isDefined(self.weapon)) {
    return false;
  }

  if(self.bulletsinclip > 0 || self.disablereload) {
    return true;
  }

  return false;
}

function islowonammo(task, params) {
  if(utility_common::needtoreload(params)) {
    return anim.success;
  }

  return anim.failure;
}

function withindistancetoenemy(task, params) {
  if(!isDefined(self.enemy)) {
    return anim.failure;
  }

  if(distancesquared(self.origin, self.enemy.origin) <= params * params) {
    return anim.success;
  }

  return anim.failure;
}

function mayshoot(task) {
  if(!isDefined(self.weapon)) {
    return anim.failure;
  }

  bshouldshoot = shouldshoot();

  if(bshouldshoot) {
    bshouldshoot = calcgoodshootpos();
  } else {
    self.goodshootpos = undefined;
  }

  if(!bshouldshoot) {
    return anim.failure;
  }

  return anim.success;
}

function updatelooktarget(taskid) {
  if(self.looktarget != self.enemy) {
    self.looktarget = self.enemy;
  }

  return anim.success;
}

function shoot_clearconvergence() {
  self._blackboard.shootparams_bconvergeontarget = 0;
}

function shoot_enableconvergence() {
  self._blackboard.shootparams_bconvergeontarget = 1;
}

function isaimedataimtarget() {
  return isDefined(self.asmtrackasm) && self aimedataimtarget();
}

function hasatleastammo(threshold) {
  if(isnullweapon(self.weapon)) {
    return false;
  }

  return self.bulletsinclip >= weaponclipsize(self.weapon) * threshold;
}

function reload_cheatammo() {
  clipsize = weaponclipsize(self.weapon);
  self.bulletsinclip = int(clipsize * 0.5);
  self.bulletsinclip = int(clamp(self.bulletsinclip, 0, clipsize));
}

function shouldbeajerk() {
  if(!isDefined(level.gameskill)) {
    return false;
  }

  return level.gameskill == 3 && isPlayer(self.enemy);
}

function shoulddosemiforvariety(distancesq) {
  choice = randomfloat(1);
  var_cfe1fa85e264c775 = shoulddosemiprobabilityline(distancesq);
  return choice <= var_cfe1fa85e264c775;
}

function shoulddosemiprobabilityline(distancetotarget) {
  if(distancetotarget < 2.56e+06) {
    return -1;
  }

  return -4.65839e-08 * distancetotarget - -0.119255 + 0.5;
}

function getusedturret() {
  if(isDefined(self.fngetusedturret)) {
    return [[self.fngetusedturret]]();
  }
}

function shouldshoot() {
  if(!self aimayshoot()) {
    return false;
  }

  if(self._blackboard.partialgestureplaying) {
    if(getdvarint(@ "hash_3493aa8adc34457e", 0)) {
      print3d(self.origin - (0, 0, 12), "<dev string:x24>", (1, 0, 0), 1, 0.75);
    }

    return false;
  }

  if(self function_a62d6fc00d9d45ff()) {
    if(getdvarint(@ "hash_3493aa8adc34457e", 0)) {
      print3d(self.origin - (0, 0, 12), "<dev string:x2e>", (1, 0, 0), 1, 0.75);
    }

    return false;
  }

  return true;
}

function calcgoodshootpos() {
  if(self cansee(self.enemy)) {
    if(self canshootenemy()) {
      self.goodshootpos = self.enemy getshootatpos();
      return 1;
    }
  }

  bshouldshoot = utility_common::cansuppressenemy();

  if(!bshouldshoot && getdvarint(@ "hash_3493aa8adc34457e", 0)) {
    print3d(self.origin - (0, 0, 12), "<dev string:x44>", (1, 0, 0), 1, 0.75);
  }

  return bshouldshoot;
}

function valid_reaction_sound(npcid) {
  switch (npcid) {
    case #"hash_31100bbc01bd3230":
    case #"hash_31100cbc01bd33c3":
    case #"hash_31100fbc01bd387c":
    case #"hash_311010bc01bd3a0f":
    case #"hash_311011bc01bd3ba2":
    case #"hash_311012bc01bd3d35":
    case #"hash_3689ba6c261f7001":
    case #"hash_9009aa6c552a085a":
    case #"hash_fa4482f6bd79a6ac":
    case #"hash_fa4484f6bd79a9d2":
    case #"hash_fa4485f6bd79ab65":
      return true;
  }

  return false;
}

function turretrequested(task) {
  if(isDefined(asm_bb::bb_getrequestedturret()) || isDefined(asm_bb::function_988e0cf7bedac7eb())) {
    return anim.success;
  }

  return anim.failure;
}

function ifshoulddosmartobject(taskid) {
  smartobj = asm_bb::bb_getrequestedsmartobject();

  if(!isDefined(smartobj)) {
    return anim.failure;
  }

  if(isDefined(self.disablesmartobjects)) {
    return anim.failure;
  }

  zdiff = self.origin[2] - smartobj.origin[2];

  if(zdiff * zdiff > 5184) {
    return anim.failure;
  }

  if(distance2dsquared(self.origin, smartobj.origin) > 225) {
    return anim.failure;
  }

  return anim.success;
}

function dosmartobject_init(taskid) {
  asm_bb::bb_requestplaysmartobject();

  if(isDefined(self.customarrivalangles)) {
    self.customarrivalangles = undefined;
  }

  self.bt.instancedata[taskid] = self.disableautolookat;
  self.disableautolookat = 1;
  return anim.success;
}

function dosmartobject(taskid) {
  if(self asmephemeraleventfired("smartobject", "finished")) {
    smartobj = asm_bb::bb_getrequestedsmartobject();
    smartobj utility::smartobject_setnextuse();
    return anim.success;
  }

  return anim.running;
}

function dosmartobjectterminate(taskid) {
  utility::clearsmartobject(asm_bb::bb_getrequestedsmartobject());
  self.disableautolookat = self.bt.instancedata[taskid];
  self.bt.instancedata[taskid] = undefined;
}

function low_cover_combat_areas() {
  if(level.low_cover_combat_setup) {
    return;
  }

  level.low_cover_combat_setup = 1;

  setdvarifuninitialized(@ "hash_e9e10e8b10abb8b", 0);

  while(true) {
    lowareas = getEntArray("low_cover_area", #targetname);

    foreach(player in level.players) {
      covervol = undefined;

      foreach(vol in lowareas) {
        if(vol.disabled) {
          continue;
        }

        if(ispointinvolume(player.origin, vol)) {
          covervol = vol;
          break;
        }
      }

      if(isDefined(player.lowcovervolume) && player.lowcovervolume != covervol) {
        player notify(#"hash_96bdb41be3310f11");
        player.underlowcover = 0;
      }

      if(isDefined(covervol) && covervol != player.lowcovervolume) {
        player thread transfer_damage_to_player(covervol);
        player thread player_under_low_cover_monitor(covervol);
      }

      player.lowcovervolume = covervol;
    }

    waitframe();
  }
}

function player_under_low_cover_monitor(vol) {
  self endon(#"hash_96bdb41be3310f11");
  self endon(#"death");
  dotrace = 1;

  if(vol.script_trace == 0) {
    dotrace = 0;
  }

  while(true) {
    if(dotrace && !trace::ray_trace_passed(self.origin, self.origin + (0, 0, 60), self)) {
      self.underlowcover = 1;
    } else if(!dotrace && ispointinvolume(self.origin, vol)) {
      self.underlowcover = 1;
    } else {
      self.underlowcover = 0;
    }

    if(getdvarint(@ "hash_e9e10e8b10abb8b") && self.underlowcover) {
      line(self.origin, vol.origin, (1, 1, 1), 1, 0, 3);
    }

    wait 0.15;
  }
}

function transfer_damage_to_player(vol) {
  self endon(#"hash_96bdb41be3310f11");
  self endon(#"death");
  dmg_trig = vol utility::get_linked_ents()[0];

  if(!isDefined(dmg_trig)) {
    return;
  }

  first_shot = 1;

  while(isDefined(dmg_trig)) {
    dmg_trig waittill(#"damage", amt, attacker, dir, point, type, modelname, tagname, partname, dflags, objweapon);

    if(!isalive(attacker)) {
      continue;
    }

    if(attacker == self) {
      continue;
    }

    if(!self istouching(dmg_trig)) {
      continue;
    }

    if(type == "MOD_MELEE") {
      continue;
    }

    if(issubstr(type, "BULLET")) {
      forward = anglesToForward(attacker gettagangles("tag_flash"));
      normal = vectorNormalize(self getEye() - attacker gettagorigin("tag_flash"));

      if(vectordot(forward, normal) < 0.9) {
        continue;
      }

      if(first_shot) {
        first_shot = 0;
        wait 2;
        continue;
      }
    }

    self dodamage(amt, attacker.origin, attacker, attacker, type, attacker.weapon);
  }
}