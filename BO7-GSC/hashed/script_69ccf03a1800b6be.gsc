/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_69ccf03a1800b6be.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using script_27f04264fa1bb0cd;
#using script_404639602411b94b;
#using script_5151aa1c43d055dc;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_tracking;
#using scripts\mp\loot\common_item;

#namespace namespace_f9b89a38ef3363db;

function private autoexec __init__system__() {
  system::register(#"hash_55b971eee9a22f57", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"sat_firefly_pluto", #"use", &function_bf476366135f4d1e);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"sat_firefly_pluto", #"hash_7e229a719d57bfe1", &function_c2243f35e77648b2);
  utility::registersharedfunc(%"hash_27037d40e620d881", #"exitstart", &function_bd8abdf4a4bd22c9);
}

function private function_c2243f35e77648b2(params) {
  return !isDefined(self.ztron.vehicle) && !isDefined(self.ztron.var_3a0e59b5edb3607a) && !self.inlaststand;
}

function private function_bd8abdf4a4bd22c9(vehicle, seatid, newseatid, player, data, specialexit) {
  navpoint = player namespace_52aba2f352ef9408::function_4693a81423b56106(vehicle.origin);

  if(isDefined(navpoint)) {
    data.exitposition = navpoint;
  }
}

function private function_bf476366135f4d1e(params) {
  owner = params.player;

  if(!isDefined(owner) || isDefined(owner.ztron.vehicle) || owner.ztron.var_3a0e59b5edb3607a) {
    return;
  }

  level endon(#"ztron_game_is_over");

  if(!isDefined(owner.ztron)) {
    owner.ztron = spawnStruct();
  }

  owner.ztron.var_3a0e59b5edb3607a = 1;
  owner namespace_5dacfe5e65973b06::function_cfec1a67cabe8e3e(1);
  car = owner function_4f907c2f2eaa98ad();
  car thread namespace_52aba2f352ef9408::function_1544885c712921f8(owner);
  owner.ztron.var_3a0e59b5edb3607a = undefined;
  owner.ztron.vehicle = car;
  bundlename = common_item::function_e044c3e813daec3a(params.bundle);
  duration = level.ztron.itemdef.itemdata[bundlename].duration ?? 30;

  if(isDefined(level.ztron.var_e312a502194b5c65)) {
    duration += 10;
  }

  owner thread function_492218a6a07a794d(duration);
  owner thread function_3234a76c40d8bfb0();
}

function private function_4f907c2f2eaa98ad() {
  vehiclespawndata = spawnStruct();
  vehiclespawndata.origin = self.origin + (0, 0, 100);
  vehiclespawndata.angles = self.angles;
  vehiclespawndata.script_modelname = "xcomp_veh_ztron_sat_firefly_pluto_" + self.ztron.color;
  faildata = spawnStruct();
  car = vehicle::spawn("veh_ztron_sat_firefly_pluto", vehiclespawndata);

  if(!isDefined(car)) {
    namespace_9b1aa3bb57fcf203::debugmsg(" ztron spawnZtronHelicopter failed for player:" + self.name + " reason:" + faildata.fail, 1);
    return;
  }

  entnum = car getentitynumber();
  car.team = self.team;
  car.owner = self;
  car.var_9ba75406da00630d = 1;
  car.var_849fcb3eb42036fa = 1;
  car.var_f4cb64a84a917d5b = 1;
  car.var_835720ad72ea8a37 = 0;
  car.var_826c7bc2c0346845 = 1;
  car.godmode = 1;
  waitframe();
  level thread vehicle_occupancy::enter(car, "driver", self, undefined, 1);
  val::set("ztron_vehicle", "damage", 0);
  car makeunusable();
  car.maxhealth = 9999999;
  car.health = 9999999;
  return car;
}

function private function_492218a6a07a794d(time) {
  self endon(#"disconnect");
  self endon(#"hash_ef8228c75b12b23");
  level endon(#"ztron_game_is_over");

  while(!namespace_bf36a39c10a995db::function_4b0636e7b2fc461f()) {
    waitframe();
  }

  wait time;
  function_361679df62f2b0e9();
}

function private function_3234a76c40d8bfb0() {
  self endon(#"disconnect");
  self endon(#"hash_ef8228c75b12b23");
  level endon(#"ztron_game_is_over");
  utility::waittill_any("ztron_player_dump_vehicle", "ztron_exit_taken", "ztron_teleporter_taken");
  function_361679df62f2b0e9();
}

function private function_361679df62f2b0e9(var_dabccb62ac932d6d = 1) {
  car = self.ztron.vehicle;

  if(isDefined(car)) {
    car makeusable();
  }

  self endon(#"disconnect");
  namespace_5dacfe5e65973b06::function_cfec1a67cabe8e3e(0, 1);

  if(var_dabccb62ac932d6d && isDefined(car)) {
    vehicle_occupancy::exit(car, "driver", self, undefined, 1);
  }

  self.ignoreme = 0;
  self.ztron.vehicle = undefined;
  self.ztron.var_fe6f1fc8ee223cf0 = undefined;
  self.ztron.var_538334d0040b7d5f = gettime();
  self.ztron.var_b228cef2930a663a = self.ztron.var_538334d0040b7d5f + 1000;
  val::reset_all("ztron_vehicle");
  thread namespace_5dacfe5e65973b06::function_985a085be4ea0ba4(1);

  if(isDefined(car)) {
    vehicle_tracking::delete_vehicle(car);
  }

  thread namespace_c67400d02dd6cfd9::function_9886753b3100ebd0();
  self notify(#"hash_ef8228c75b12b23");
}