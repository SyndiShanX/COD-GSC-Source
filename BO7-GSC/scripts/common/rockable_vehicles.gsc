/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\rockable_vehicles.gsc
************************************************/

#using scripts\common\utility;
#using scripts\common\vehicle_damage;

#namespace rockable_vehicles;

function init() {
  setdvarifuninitialized(@ "hash_89dce574801028ad", 0);
  level utility::delaythread(0.05, &rockable_cars_init);
}

function rockable_cars_init() {
  level.rockablecars = {
    #cars: []
  };
  utility::flag_wait("scriptables_ready");
  scriptables = getscriptablearray("scriptable", #code_classname);

  if(!scriptables.size) {
    return;
  }

  count = 0;

  foreach(car in scriptables) {
    if(count > 99) {
      count = 0;
      waitframe();
    }

    count++;

    if(utility::issp()) {
      if(!car valid_rockable_vehicle()) {
        continue;
      }
    }

    if(!car getscriptablehaspart(level.projectbundle.var_b75f0dcfe364fb82 ?? "rootmodelmanager")) {
      continue;
    }

    level.rockablecars.cars[level.rockablecars.cars.size] = car;
    car.forward = anglesToForward(car.angles);
    car.right = anglestoright(car.angles);

    if(!utility::issp()) {
      car.up = anglestoup(car.angles);
      car.frontpoint = car getpointinbounds(1, 0, 0);
      car.backpoint = car getpointinbounds(-1, 0, 0);
      car.leftpoint = car getpointinbounds(0, 1, 0);
      car.rightpoint = car getpointinbounds(0, -1, 0);
      car.toppoint = car getpointinbounds(0, 0, level.projectbundle.var_2a607dbfcdbbded3 ?? -0.15);
      car.halflength = vectordot(car.forward, car.frontpoint - car.backpoint) / 2;
      car.halfwidth = vectordot(car.right, car.rightpoint - car.leftpoint) / 2;
      car.players = [];
      car.touchtimes = [];
      car.rocktimes = [];
      car.var_74b4660926b3c4f3 = car getscriptablehaspart(level.projectbundle.var_123b00100ba4c517 ?? "Anim_PlayerStandRock");
    }

    car thread rockable_car_debug();

    if(getdvarint(@ "hash_2448528570ef56f7", 1) == 1) {
      car thread rockable_car_watch_damage();
      car thread rockable_car_watch_death();
      continue;
    }

    car setscriptablepartstate(level.projectbundle.var_61447c51ce60606e ?? "body", "no_process", 0);
  }

  utility::flag_set("rockable_cars_init");
  level thread alarm_cars_init();
}

function valid_rockable_vehicle() {
  if(self.script_noteworthy == "not_rockable") {
    return false;
  }

  if(self.destructible_type == "vehicle") {
    return true;
  }

  return false;
}

function rockable_car_watch_damage() {
  self endon(#"death");
  self endon(#"hash_34e0298a1e897a45");
  self setCanDamage(1);
  self.rockable_last_point = 0;
  self.rockable_last_meansofdeath = "";

  while(true) {
    self.health = 999999;
    self waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(level.projectbundle.var_bb8657a9b961b815 && isexplosivedamagemod(meansofdeath) && objweapon) {
      vehicle = {
        #vehicletype: getxhashasset(level.projectbundle.var_bb8657a9b961b815)
      };
      damage = vehicle_damage::get_hit_damage(damage, vehicle, objweapon);
      maxhealth = vehicle_damage::get_data(level.projectbundle.var_bb8657a9b961b815).health;
      ratio = damage / maxhealth;
      burndowntime = vehicle_damage::function_b78d1e92d6ea2ac1(level.projectbundle.var_bb8657a9b961b815, objweapon.basename);
      state = self getscriptablepartstate(level.projectbundle.var_61447c51ce60606e ?? "body", 1);

      if(ratio >= 1 && state != "onfire" && state != "dead" && state != "swap") {
        self setscriptablepartstate("splash_listener", "dead", 0);
        state = self getscriptablepartstate(level.projectbundle.var_61447c51ce60606e ?? "body", 1);
      }

      if(state == "onfire" && burndowntime < 8) {
        thread function_4a8536be3a743b7f(burndowntime);
      }
    }

    self.rockable_last_point = point;
    self.rockable_last_meansofdeath = meansofdeath;
    print3d_debug(self.origin + (0, 0, 0), "Damage by: " + meansofdeath + " " + damage, (1, 1, 1), 1, 0.25, 100);
  }
}

function private function_4a8536be3a743b7f(burndowntime) {
  if(self.var_d26fb7e043cde41d) {
    return;
  }

  self.var_d26fb7e043cde41d = 1;
  wait burndowntime;

  if(self getscriptablepartstate(level.projectbundle.var_61447c51ce60606e ?? "body", 1) == "onfire") {
    self setscriptablepartstate(level.projectbundle.var_61447c51ce60606e ?? "body", "dead", 0);
  }
}

function rockable_car_watch_death() {
  self endon(#"death");
  self waittillmatch(#"hash_ee2a9b703f64faa5", #"anim_explosion");
  self notify(#"hash_34e0298a1e897a45");

  if(isexplosivedamagemod(self.rockable_last_meansofdeath)) {
    btwn = self.rockable_last_point - self.origin;
    forwardstr = vectordot(self.forward, btwn) > 0 ? "front" : "back";
    rightstr = vectordot(self.right, btwn) > 0 ? "right" : "left";
    self setscriptablepartstate(level.projectbundle.var_fc2f27a9af47060d ?? "anim_explosion", forwardstr + "_" + rightstr, 0);
    print3d_debug(self.origin + (0, 0, -5), "Death by: " + self.rockable_last_meansofdeath, (1, 0, 0), 1, 0.25, 1000);
    print3d_debug(self.origin + (0, 0, 12), "Animation: " + forwardstr + "_" + rightstr, (1, 1, 1), 1, 0.25, 1000);
  } else {
    death_anims = ["front_left", "front_right", "back_left", "back_right"];
    death_anim = death_anims[randomint(death_anims.size - 1)];
    self setscriptablepartstate(level.projectbundle.var_fc2f27a9af47060d ?? "anim_explosion", death_anim, 0);
    print3d_debug(self.origin + (0, 0, -5), "Death by: " + self.rockable_last_meansofdeath, (1, 0, 0), 1, 0.25, 1000);
    print3d_debug(self.origin + (0, 0, 5), "scripted explosion", (1, 0, 0), 1, 0.5, 500);
    print3d_debug(self.origin + (0, 0, 10), "Animation: " + death_anim, (1, 1, 1), 1, 0.25, 1000);
  }

  if(getdvarint(@ "hash_e9421533f01288a", 0) == 1) {
    wait randomfloatrange(15, 30);
    self setscriptablepartstate(level.projectbundle.var_61447c51ce60606e ?? "body", "onfire", 0);
    thread rockable_car_watch_death();
    return;
  }

  self waittillmatch(#"hash_ee2a9b703f64faa5", #"anim_explosion_complete");
  thread rockable_car_watch_dead();
}

function rockable_car_watch_dead() {
  self endon(#"death");

  while(true) {
    self.health = 999999;
    self waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(isexplosivedamagemod(meansofdeath) && damage > 10) {
      self setscriptablepartstate(level.projectbundle.var_fc2f27a9af47060d ?? "anim_explosion", "rock", 1);
    }

    print3d_debug(self.origin + (0, 0, 7), "Death animation: " + "rock", (1, 1, 1), 1, 0.25, 1000);
    print3d_debug(self.origin + (0, 0, 0), "Death damage by: " + meansofdeath + " " + damage, (1, 1, 1), 1, 0.25, 150);
  }
}

function rockable_car_debug() {
  self endon(#"death");

  if(getdvarint(@ "hash_89dce574801028ad")) {
    while(true) {
      print3d_debug(self.origin + (0, 0, 60), "rockable", (1, 1, 1), 1, 0.5, 2);
      wait 0.1;
    }
  }
}

function alarm_cars_init() {
  level.alarmcars = {
    #cars: []
  };
  count = 0;

  foreach(car in level.alarmcars.cars) {
    if(count > 99) {
      count = 0;
      waitframe();
    }

    count++;

    if(car.script_noteworthy != "veh9_generic_alarm_on" || !isDefined(car getscriptablehaspart(level.projectbundle.var_2bd8ed79a5fc5859 ?? "car_alarm"))) {
      continue;
    }

    level.alarmcars.cars[level.alarmcars.cars.size] = car;
    car thread alarm_car_watch_damage();
  }
}

function alarm_car_watch_damage() {
  self notify(#"hash_90cc4d1193206800");
  self endon(#"hash_90cc4d1193206800");
  self endon(#"death");
  self endon(#"hash_34e0298a1e897a45");
  self endon(#"hash_69b027a375b15823");
  self setCanDamage(1);
  self.alarmdamage = 0;
  thread alarm_car_debug();

  while(true) {
    self.health = 999999;
    self waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);
    print3d_debug(self.origin + (0, 0, -7), "Alarm damage by: " + meansofdeath + " " + damage, (1, 1, 1), 1, 0.25, 150);
    self.alarmdamage += damage;
    waitframe();

    if(self.alarmdamage > 200) {
      self setscriptablepartstate(level.projectbundle.var_2bd8ed79a5fc5859 ?? "car_alarm", "on", 0);
      level notify(#"veh9_generic_alarm_on", self);
      break;
    }
  }
}

function alarm_car_debug() {
  self notify(#"hash_f5f7259d27a46608");
  self endon(#"hash_f5f7259d27a46608");
  self endon(#"death");

  if(getdvarint(@ "hash_89dce574801028ad")) {
    while(true) {
      print3d_debug(self.origin + (0, 0, 70), "alarm.dmg: " + self.alarmdamage, (1, 1, 1), 1, 0.5, 2);
      wait 0.1;
    }
  }
}

function print3d_debug(origin, text, color, alpha, scale, duration) {
  if(getdvarint(@ "hash_89dce574801028ad")) {
    print3d(origin, text, color, alpha, scale, duration);
  }
}