/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2f2628d802eb2807.gsc
**********************************************/

#using scripts\mp\killstreaks\chopper_gunner.gsc;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle_aianim;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_tracking;
#using scripts\mp\ai_mp_controller;
#using scripts\mp\gametypes\dmz_samsites;
#using scripts\mp\utility\player;
#using scripts\mp\utility\teams;
#using scripts\mp\utility\weapon_utility;
#using scripts\mp\vehicles\damage;
#using scripts\mp\weapons;
#using scripts\vehicle\vehicle_common;

#namespace namespace_abdf64fc596be565;

function function_7d86b1d8eb835027() {
  data = spawnStruct();
  data.spawnheli = &function_e7dd6d957aa2dff2;
  data.var_b1b3897987cfbae3 = &function_4d763cfe5c7cb1ae;
  data.flyaway = &function_a5f1508c99a6ae40;
  return data;
}

function function_e7dd6d957aa2dff2(guardvehicle) {
  heli = function_972372eb03a5fbd8();
  heli.guardvehicle = guardvehicle;
  heli.task = self;
  heli thread function_30aa5843e39c3893(guardvehicle);
  heli thread dmztask_shootturret();
  weapons::function_ef0cb557b1a93af9(heli);
  heli.flaresreservecount = 1;
  heli.flareslive = [];

  if(utility::issharedfuncdefined(#"flares", #"hash_c8c23ade5da7f4bb")) {
    heli thread[[utility::getsharedfunc(#"flares", #"hash_c8c23ade5da7f4bb")]](&function_1e7a2f9bf41a3894);
  }

  return heli;
}

function private function_972372eb03a5fbd8() {
  node = function_47c86977a18df38b(level.var_209035fc1e63a988, (self.vehicle.origin + self.end.origin) * 0.5);
  spawnnode = spawnStruct();
  spawnnode.origin = node.origin;
  spawnnode.angles = node.angles;
  spawnnode.vehicletype = "veh_apache_mp_phys";
  spawnnode.modelname = "veh9_mil_air_heli_ahotel64_mp";
  spawnnode.targetname = "boatdrive_apache";
  faildata = spawnStruct();
  heli = vehicle_tracking::spawn_vehicle(spawnnode, faildata);
  heli.vehiclename = "veh_apache_mp_phys";
  heli.maxhealth = getdvarint(@ "hash_3e5661644a24771e", 10000);
  heli.health = heli.maxhealth;
  heli.team = "team_hundred_ninety_four";
  heli setvehicleteam("team_hundred_ninety_four");
  vehicle_tracking::register_instance(heli, undefined, heli.team);
  heli vehicle_damage::set_can_damage(1);
  heli.var_300686ebe3a78e39 = 1;
  heli damage::set_pre_mod_damage_callback("veh_apache_mp_phys", &function_cf98706112b8b65f);
  heli damage::set_post_mod_damage_callback("veh_apache_mp_phys", &function_9cf96da3151d7eb8);
  heli damage::set_death_callback("veh_apache_mp_phys", &function_69522a4aa6ce70ce);
  heli function_d2b8ee2e1275daaf(1);
  heli.exitnode = node;
  heli vehicle_damage::set_vehicle_hit_damage_data("veh_apache_mp_phys", 20);

  if(getdvarint(@ "hash_3061dc07aba9108", 1)) {
    heli thread dmz_samsites::function_ba338a496a75408e();
  }

  return heli;
}

function private function_32be208fa62a1a01(heli, startingpos) {
  origin = level.var_cbe4d28d28ae892a ?? heli.origin;
  aitype = ai_mp_controller::function_f7aef6871cda828("ar");
  agent = ai_mp_controller::ai_mp_requestspawnagent(aitype, origin, heli.angles, "absolute", "mission", "vehicleDriveHeliDriver", undefined, undefined, undefined, self.node.script_poi, 1, undefined, 0);

  if(!isDefined(agent)) {
    println("<dev string:x24>");
    return;
  }

  availablepositionsstruct = heli vehicle_aianim::get_availablepositions();
  agent.script_startingposition = startingpos;
  pos = heli vehicle_aianim::choose_vehicle_position(agent, availablepositionsstruct, 0);
  agent vehicle_common::entervehicle(heli, 1, pos, vehicle_aianim::anim_pos(heli, pos.vehicle_position));
  agent.vehicle_position = pos.vehicle_position;
  agent.goalradius = 10000;
  agent.maxsightdistsqrd = squared(10000);
  agent function_2ef9eb3349906d00(10000);
  agent.ignoreall = 1;
  return agent;
}

function function_b4861eac027b2ea7(heli) {
  heli waittill(#"death");

  if(isDefined(self)) {
    self delete();
  }
}

function dmztask_spawnturret() {
  turret = spawnturret("misc_turret", self gettagorigin("tag_turret"), "chopper_gunner_turret_ballistics_dmz");
  turret setModel("veh9_mil_air_heli_ahotel64_turret");
  turret show();
  turret.angles = self.angles;
  turret.disabled = 0;
  turret.targetstate = undefined;
  turret linkTo(self, "tag_turret");
  turret setturretmodechangewait(0);
  turret setmode("manual");
  turret setdefaultdroppitch(45);
  turret.team = self.team;
  turret.owner = self;
  turret setturretteam(self.team);
  turret setentityowner(self);
  turret.targetent = spawn("script_origin", turret.origin);
  turret settargetentity(turret.targetent);
  self.turret = turret;
  turret.heli = self;
  turret thread function_b4861eac027b2ea7(self);
  turret.targetent thread function_b4861eac027b2ea7(self);
  return turret;
}

function function_67bf9a82b9f0fe70(tag) {
  missilepod = spawn("script_model", self gettagorigin(tag));
  missilepod setModel("ks_chopper_gunner_turret_mp");
  missilepod show();
  missilepod.angles = self.angles;
  missilepod linkTo(self, tag);
  missilepod setotherent(self);
  missilepod.heli = self;
  missilepod thread function_b4861eac027b2ea7(self);
  return missilepod;
}

function function_4aa8b8bb38d55a84(origin) {
  forwarddot = vectordot(vectorNormalize(origin - self.origin), anglesToForward(self.angles));
  downdot = vectordot(vectorNormalize(origin - self.origin), -1 * anglestoup(self.angles));
  return forwarddot > 0.258819 && downdot > 0 || downdot > 0.95;
}

function function_eb6792abd521992a(origin) {
  forwarddot = vectordot(vectorNormalize(origin - self.origin), anglesToForward(self.angles));
  downdot = vectordot(vectorNormalize(origin - self.origin), -1 * anglestoup(self.angles));
  return forwarddot > 0.4;
}

function function_609cb1d62c1a7201() {
  dist = distance(self.guardvehicle.origin, self.origin);
  return dist < 10000;
}

function dmztask_shootturret() {
  self endon(#"death");
  self endon(#"flyaway");
  dmztask_spawnturret();
  self.var_795c9a23417e649c = function_67bf9a82b9f0fe70("tag_gun_l");
  self.var_bf973a4d1cadadc9 = function_67bf9a82b9f0fe70("tag_gun_r");
  firerate = 0.125;
  accumulatedtime = 0;
  totaltime = 0;
  var_8d8a136092f7362d = 40;
  currentmissile = self.var_795c9a23417e649c;
  trackingspeed = getdvarfloat(@ "hash_7301b4fb9b20523d", 375);
  predictiontime = getdvarfloat(@ "hash_1e5806e5fc11f967", 1.33);

  while(self.health > 0) {
    if(!isDefined(self.guardvehicle)) {
      return;
    }

    results = trace::ray_trace(self.origin, self.guardvehicle.origin, [self, self.turret, self.var_795c9a23417e649c, self.var_bf973a4d1cadadc9, self.guardvehicle]);

    if(distance(results["position"], self.guardvehicle.origin) < 500) {
      self setlookatent(self.guardvehicle);
      var_e770ebd1b1330297 = function_4aa8b8bb38d55a84(self.guardvehicle.origin);
      var_beba067035d30e03 = function_eb6792abd521992a(self.guardvehicle.origin);

      if(!var_e770ebd1b1330297 && !var_beba067035d30e03) {
        waitframe();
        continue;
      }

      shootturret = undefined;

      if(var_e770ebd1b1330297 && !var_beba067035d30e03) {
        shootturret = 1;
      } else if(!var_e770ebd1b1330297 && var_beba067035d30e03) {
        shootturret = 0;
      } else {
        shootturret = randomfloat(1) > 0.25;
      }

      if(shootturret) {
        shots = 0;
        accumulatedtime = 0;
        totaltime = 0;
        self.turret.targetent.origin = self.guardvehicle.origin;
        velocity = self.guardvehicle vehicle_getvelocity();
        predictedorigin = self.guardvehicle.origin + velocity * 1.75;

        while(shots < var_8d8a136092f7362d) {
          if(!isDefined(self.guardvehicle)) {
            return;
          }

          if(totaltime > 5) {
            break;
          }

          if(function_4aa8b8bb38d55a84(self.guardvehicle.origin)) {
            results = trace::ray_trace(self.origin, self.guardvehicle.origin, [self, self.turret, self.var_795c9a23417e649c, self.var_bf973a4d1cadadc9, self.guardvehicle]);

            if(distance(results["position"], self.guardvehicle.origin) < 800) {
              if(totaltime < predictiontime) {
                self.turret.targetent.origin = predictedorigin;
              } else {
                len = min(distance(self.turret.targetent.origin, self.guardvehicle.origin), trackingspeed * level.framedurationseconds);
                diff = vectorNormalize(self.guardvehicle.origin - self.turret.targetent.origin) * len;
                self.turret.targetent.origin += diff;
              }

              if(self.turret turretcantarget(self.turret.targetent.origin)) {
                self.turret snaptotargetentity(self.turret.targetent);
              }

              accumulatedtime += level.framedurationseconds;

              while(accumulatedtime > 0) {
                accumulatedtime -= firerate;
                self.turret shootturret();
                shots++;
              }
            }
          }

          totaltime += level.framedurationseconds;
          waitframe();
        }

        wait 3;
      } else {
        missilepod = self.var_795c9a23417e649c;

        if(currentmissile == self.var_795c9a23417e649c) {
          self.missilefireside = "left";
          self.var_795c9a23417e649c thread chopper_gunner::choppergunner_firemissilefx(1);
          missilepod = self.var_795c9a23417e649c;
          currentmissile = self.var_bf973a4d1cadadc9;
        } else {
          self.missilefireside = "right";
          self.var_bf973a4d1cadadc9 thread chopper_gunner::choppergunner_firemissilefx(2);
          missilepod = self.var_bf973a4d1cadadc9;
          currentmissile = self.var_795c9a23417e649c;
        }

        turretviewpos = self.turret gettagorigin("tag_pivot");
        targetpos = self.guardvehicle.origin - self.guardvehicle vehicle_getvelocity() * 0.45;
        var_4cad6d273c18f7d6 = vectorNormalize(targetpos - turretviewpos);
        missileorigin = missilepod.origin * (1, 1, 0) + (0, 0, turretviewpos[2]);
        missilestart = missileorigin + var_4cad6d273c18f7d6 * 100;
        missileend = missileorigin + var_4cad6d273c18f7d6 * 1000;
        missile_ref = "chopper_gunner_proj_dmz";
        missile = weapon_utility::_magicbullet(makeweapon(missile_ref), missilestart, missileend);
        missile.owner = self;
        wait 0.25;

        if(isDefined(missile)) {
          missile missile_settargetpos(targetpos);
        }

        wait 3;
      }

      continue;
    }

    teammates = teams::getteamdata(self.task.teams[0], "players");

    foreach(player in teammates) {
      if(player::isaliveandnotinlaststand(player)) {
        results = trace::ray_trace(self.origin, player.origin, [self, self.turret, self.var_795c9a23417e649c, self.var_bf973a4d1cadadc9, self.guardvehicle]);

        if(distance(results["position"], player.origin) < 100) {
          if(function_4aa8b8bb38d55a84(player.origin)) {
            shots = 0;
            accumulatedtime = 0;
            totaltime = 0;
            self.turret.targetent.origin = player.origin;

            while(shots < var_8d8a136092f7362d && player::isaliveandnotinlaststand(player)) {
              if(totaltime > 5) {
                break;
              }

              if(self.health <= 0) {
                return;
              }

              self setlookatent(player);

              if(function_4aa8b8bb38d55a84(player.origin)) {
                results = trace::ray_trace(self.origin, player.origin, [self, self.turret, self.var_795c9a23417e649c, self.var_bf973a4d1cadadc9, self.guardvehicle]);

                if(distance(results["position"], player.origin) < 100) {
                  self.turret.targetent.origin = player.origin;

                  if(self.turret turretcantarget(self.turret.targetent.origin)) {
                    self.turret snaptotargetentity(self.turret.targetent);
                  }

                  accumulatedtime += level.framedurationseconds;

                  while(accumulatedtime > 0) {
                    accumulatedtime -= firerate;
                    self.turret shootturret();
                    shots++;
                  }
                }
              }

              totaltime += level.framedurationseconds;
              waitframe();
            }

            wait 3;
          }
        }

        break;
      }
    }

    waitframe();
  }
}

function function_30aa5843e39c3893(vehicle) {
  self endon(#"death");
  self endon(#"flyaway");
  self setmaxpitchroll(20, 20);
  self setneargoalnotifydist(150);
  updaterate = 0.5;

  while(true) {
    wait updaterate;

    if(!isDefined(vehicle)) {
      thread function_a5f1508c99a6ae40();
      return;
    }

    veh_speed = vehicle vehicle_getspeed();
    currdist = distance2dsquared(self.origin, vehicle.var_66abea5e2c913ea4);
    self vehicle_setspeed(120, 30, 60);
    thread function_dd9fe9f8ca1400b4(vehicle.previousposition + (0, 0, 1000), 1, vehicle);

    if(function_2935ab622159fd55()) {
      thread function_a5f1508c99a6ae40();
      return;
    }
  }
}

function function_4d763cfe5c7cb1ae() {
  self.vehicle endon(#"death");
  self endon(#"task_ended");
  self.vehicle.oldpositions = [self.vehicle.origin, self.vehicle.origin, self.vehicle.origin, self.vehicle.origin];
  maxindex = 3;
  var_610e761bc99e7e93 = 17.6;
  self.vehicle.currindex = 0;

  while(true) {
    speed = self.vehicle vehicle_getspeed();
    forward = vectorNormalize(self.vehicle.origin - self.vehicle.oldpositions[self.vehicle.currindex]);
    self.vehicle.previousposition = self.vehicle.oldpositions[self.vehicle.currindex];
    self.vehicle.var_66abea5e2c913ea4 = self.vehicle.origin + forward * speed * var_610e761bc99e7e93 * 6;
    self.vehicle.oldpositions[self.vehicle.currindex] = self.vehicle.origin;
    self.vehicle.currindex = self.vehicle.currindex < maxindex ? self.vehicle.currindex + 1 : 0;
    wait 1;
  }
}

function function_cf98706112b8b65f(data) {
  attacker = data.attacker;

  if(isDefined(attacker) && isDefined(self.turret)) {
    if(isDefined(attacker.owner)) {
      if(attacker.owner == self) {
        return false;
      }
    }

    return (attacker != self.turret);
  }

  return true;
}

function function_9cf96da3151d7eb8(data) {
  function_8ad53abf84929357(self.health - data.damage);
  return true;
}

function function_69522a4aa6ce70ce(data) {
  thread function_caae542150b139fa(data);
  return true;
}

function function_caae542150b139fa(data) {
  function_76554059de2ad00(150, data.objweapon);
  thread function_a23908d94789afee();
}

function function_8ad53abf84929357(health) {
  if(health < self.maxhealth) {
    if(health < 300) {
      function_b1a68b0dbdf5c192();
      return;
    }

    if(health > 600) {
      function_c31361a2df689694();
      return;
    }

    function_6458a588dfb87d13();
  }
}

function function_6458a588dfb87d13() {
  self setscriptablepartstate("body_damage_light", "on");
}

function function_c31361a2df689694() {
  self setscriptablepartstate("body_damage_medium", "on");
}

function function_b1a68b0dbdf5c192() {
  self setscriptablepartstate("body_damage_heavy", "on");
}

function function_76554059de2ad00(speed, weaponkilledby) {
  self endon(#"explode");
  self clearlookatent();
  self notify(#"crashing");
  self setscriptablepartstate("engine_explosion", "on", 0);
  self setmaxpitchroll(10, 50);
  self vehicle_setspeed(speed, 20, 20);
  self setneargoalnotifydist(100);
  glassdamagestate = "missile_damage";

  if(isDefined(weaponkilledby) && weapon_utility::isbulletweapon(weaponkilledby)) {
    glassdamagestate = "bullet_damage";
  }

  self setscriptablepartstate("glass", glassdamagestate, 0);
  var_61f902b2dd6fc262 = chopper_gunner::choppergunner_findcrashposition(1250);

  if(!isDefined(var_61f902b2dd6fc262)) {
    return;
  }

  self setvehgoalpos(var_61f902b2dd6fc262, 0);
  thread chopper_gunner::choppergunner_spinout(speed);
}

function function_a23908d94789afee() {
  self notify(#"explode");

  if(isDefined(self.owner)) {
    self radiusdamage(self.origin, 1000, 200, 200, self.owner, "MOD_EXPLOSIVE", "chopper_gunner_turret_mp");
  }

  self setscriptablepartstate("explode", "on", 0);
  self setscriptablepartstate("explode_smoke", "on", 0);
  wait 0.35;
  function_45429e738ae4b802();
}

function function_1e7a2f9bf41a3894(player, missileteam, missiletarget, fxtagoverride) {
  self endon(#"death");

  while(true) {
    if(!isDefined(missiletarget)) {
      break;
    }

    center = missiletarget getpointinbounds(0, 0, 0);
    curdist = distance(self.origin, center);

    if(curdist < 4000 && missiletarget.flaresreservecount > 0) {
      missiletarget.flaresreservecount--;
      missiletarget thread function_694cc677dd17f97f(fxtagoverride);
      newtarget = undefined;

      if(utility::issharedfuncdefined(#"flares", #"deploy")) {
        newtarget = missiletarget[[utility::getsharedfunc(#"flares", #"deploy")]]();
      }

      self.var_458d8d6ca334fa52 = 1;
      self missile_settargetEnt(newtarget);
      self notify(#"missile_pairedwithflare");
      level notify(#"flares", player);
      return;
    }

    waitframe();
  }
}

function function_694cc677dd17f97f(fxtagoverride) {
  flarestag = "tag_origin";

  if(isDefined(fxtagoverride)) {
    flarestag = fxtagoverride;
  }

  playsoundatpos(self gettagorigin(flarestag), "ks_ac130_flares");
  playFXOnTag(utility::getfx("gunship_flares"), self, flarestag);
}

function function_a5f1508c99a6ae40() {
  self endon(#"death");

  if(self.flyingaway) {
    return;
  }

  self notify(#"flyaway");
  self.flyingaway = 1;
  self vehicle_setspeed(80, 25, 25);
  self setvehgoalpos(self.exitnode.origin, 1);
  self waittill(#"near_goal");
  function_45429e738ae4b802();
}

function function_45429e738ae4b802() {
  if(isDefined(self.turret)) {
    self.turret setentityowner(undefined);
    self.turret delete();

    if(isDefined(self.turret.firetarget)) {
      self.turret.firetarget delete();
    }
  }

  if(isDefined(self.var_795c9a23417e649c)) {
    self.var_795c9a23417e649c setentityowner(undefined);
    self.var_795c9a23417e649c delete();
  }

  if(isDefined(self.var_bf973a4d1cadadc9)) {
    self.var_bf973a4d1cadadc9 setentityowner(undefined);
    self.var_bf973a4d1cadadc9 delete();
  }

  vehicle_tracking::deregister_instance(self);
  vehicle_tracking::delete_vehicle(self);
}

function private function_2935ab622159fd55() {
  return false;
}

function private function_e1b22914d59fb6d0(point, numpositions, pathradius) {
  var_f2c7f3bde90b912c = 360 / numpositions;
  positions = [];
  fwd = (1, 0, 0);
  i = 0;

  while(i < 360) {
    altforward = fwd * pathradius;
    rotatedfwd = (cos(i) * altforward[0] - sin(i) * altforward[1], sin(i) * altforward[0] + cos(i) * altforward[1], altforward[2]);
    pos = point + rotatedfwd;
    position = spawnStruct();
    position.origin = pos;
    z = position function_c506d29e15f48af8();
    position.origin = (position.origin[0], position.origin[1], z);
    positions[positions.size] = position;
    i += var_f2c7f3bde90b912c;
  }

  return positions;
}

function private function_c506d29e15f48af8() {
  heliheight = getgroundposition(self.origin, 128, 10000, 2000) + (0, 0, 1000);
  return heliheight[2];
}

function private function_dd9fe9f8ca1400b4(goal_pos, stopatgoal, vehicle) {
  self endon(#"death");
  self endon(#"flyaway");
  self endon(#"circle");
  self notify(#"gotopos");
  self endon(#"gotopos");
  path = function_f40b7aa48209d200(goal_pos, vehicle);

  foreach(index, node in path) {
    if(!(isDefined(node) && isDefined(vehicle))) {
      return;
    }

    if(index == path.size - 1) {
      self setvehgoalpos(node, stopatgoal);
    } else {
      self setvehgoalpos(node);
    }

    angle = (self.angles[0], vectortoangles(vehicle.origin - node)[1], self.angles[2]);
    self function_90dd560e86fb2f45(angle, 0, 2, 0.5, 0.2, 2, 1);
    self waittill(#"near_goal");
  }
}

function private function_f40b7aa48209d200(goal_pos, vehicle) {
  path = [];
  dir = vectortoangles(goal_pos - self.origin);
  fwd = anglesToForward(dir);
  dist = length(self.origin - goal_pos);
  currpos = self.origin;
  steps = max(dist / 250, 1);

  for(i = 0; i < steps; i++) {
    if(i > 3) {
      break;
    }

    fwddist = 250;
    newpos = currpos + fwd * fwddist;
    ignore = [self, self.turret, self.var_795c9a23417e649c, self.var_bf973a4d1cadadc9];

    for(heightstep = 0; heightstep < 5; heightstep++) {
      trace = trace::sphere_get_closest_point(newpos, 400, 0, ignore);

      if(isDefined(trace["hittype"]) && trace["hittype"] != "hittype_none") {
        newpos += (0, 0, 125);
        continue;
      }

      break;
    }

    heliorigin = currpos;

    for(heightstep = 0; heightstep < 5; heightstep++) {
      trace = trace::sphere_get_closest_point(heliorigin, 400, 0, ignore);

      if(isDefined(trace["hittype"]) && trace["hittype"] != "hittype_none") {
        heliorigin += (0, 0, 125) + fwd * -50;
        continue;
      }

      break;
    }

    trace = trace::ray_trace(heliorigin, newpos, ignore, undefined, undefined, 1, 1);

    if(isDefined(trace["hittype"]) && trace["hittype"] != "hittype_none") {
      path[path.size] = heliorigin;
    } else {
      path[path.size] = heliorigin;
      path[path.size] = newpos;
    }

    currpos = path[path.size - 1];
  }

  path = function_1d15306bcf7166c2(path);
  return path;
}

function function_1d15306bcf7166c2(path) {
  thresh = 100;

  foreach(index, node in path) {
    if(index == path.size - 1) {
      break;
    }

    diff = path[index + 1][2] - node[2];

    if(diff > thresh) {
      node += (0, 0, node[2] + diff / 2);
    }
  }

  return path;
}

function function_f10eacb2599dbcb(pos) {
  if(!isDefined(level.var_ac7279cacc94501)) {
    return;
  }

  closest = function_47c86977a18df38b(level.var_ac7279cacc94501, pos);

  if(isDefined(closest) && distancesquared(closest.origin, pos) <= squared(closest.radius)) {
    return closest;
  }
}