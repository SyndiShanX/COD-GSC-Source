/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3872c3ea415659ec.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using script_27f04264fa1bb0cd;
#using script_31ee2a173f3499b7;
#using script_380ce71bf263d28b;
#using script_404639602411b94b;
#using script_5151aa1c43d055dc;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_tracking;

#namespace namespace_bf4ac6e5e2190959;

function private autoexec __init__system__() {
  system::register(#"hash_54b15e048e61f730", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"motorcycle", #"use", &function_fd16d9185a02c90c);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"motorcycle", #"hash_7e229a719d57bfe1", &function_c2243f35e77648b2);
  namespace_c6844df2197438db::function_4ac735395b173fe("motorcycle_item_pickup_activated_OS", "evt_ztron_pickup_hind_consumed");
  utility::registersharedfunc(%"hash_665b43758bdf7d56", #"exitstart", &function_c2e6fb469d748e69);
}

function function_c2243f35e77648b2(params) {
  return !isDefined(self.ztron.vehicle) && !isDefined(self.ztron.var_3a0e59b5edb3607a) && !self.inlaststand;
}

function function_c2e6fb469d748e69(vehicle, seatid, newseatid, player, data, specialexit) {
  navpoint = player namespace_52aba2f352ef9408::function_4693a81423b56106(vehicle.origin);

  if(isDefined(navpoint)) {
    data.exitposition = navpoint;
  }
}

function private function_fd16d9185a02c90c(params) {
  level endon(#"ztron_game_is_over");
  owner = params.player;
  owner endon(#"disconnect");

  if(!isDefined(owner) || isDefined(owner.ztron.vehicle) || owner.ztron.var_3a0e59b5edb3607a) {
    return;
  }

  var_8c4886ff9e8d8082 = spawnStruct();
  var_8c4886ff9e8d8082.player = owner;
  var_8c4886ff9e8d8082.origin = params.scriptable.origin;
  var_8c4886ff9e8d8082.angles = params.scriptable.angles;

  if(!level.ztron.var_74a3707334cfe144) {
    if(owner.ztron.var_a4c2f70bbc713f98) {
      owner notify(#"ztron_playerDumpFPS");
      waitframe();
    }
  }

  if(!isDefined(owner.ztron)) {
    owner.ztron = spawnStruct();
  }

  motorcycle = owner function_62a414239707200f();

  if(!isDefined(motorcycle)) {
    return;
  }

  namespace_c6844df2197438db::function_877f67a87f79e14d("motorcycle_item_pickup_activated_OS", motorcycle.origin);
  owner.ztron.vehicle = motorcycle;
  motorcycle thread namespace_52aba2f352ef9408::function_1544885c712921f8(owner);
  owner.ztron.var_3a0e59b5edb3607a = 1;
  owner namespace_5dacfe5e65973b06::function_cfec1a67cabe8e3e(1);
  itemdata = namespace_bf36a39c10a995db::function_998f2b10462afbf4(params.bundle);
  duration = itemdata.duration ?? 30;

  if(isDefined(level.ztron.var_e312a502194b5c65)) {
    duration += 10;
  }

  owner thread function_4d546d576d815fd5(duration);
  owner thread function_c83d87c2111dced9();
  thread utility::callsharedfunc(#"motorcycle", #"used", var_8c4886ff9e8d8082);

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() != 3) {
    owner namespace_a9612201fa22447e::function_787d89891b886acf("VEH_EXIT_HINT");
  }
}

function private function_62a414239707200f() {
  vehiclespawndata = spawnStruct();
  vehiclespawndata.origin = self.origin + (0, 0, 85);
  vehiclespawndata.angles = self.angles;
  vehiclespawndata.script_modelname = "veh_ztron_sat_mil_us_motorcycle_" + self.ztron.color;
  faildata = spawnStruct();
  motorcycle = vehicle::spawn("veh_cer_port_civ_lnd_dirt_bike_ztron", vehiclespawndata);

  if(!isDefined(motorcycle)) {
    namespace_9b1aa3bb57fcf203::debugmsg(" ztron spawnZtronHelicopter failed for player:" + self.name + " reason:" + faildata.fail, 1);
    return;
  }

  motorcycle.team = self.team;
  motorcycle.owner = self;
  motorcycle.var_9ba75406da00630d = 1;
  motorcycle.var_849fcb3eb42036fa = 1;
  motorcycle.var_f4cb64a84a917d5b = 1;
  motorcycle.var_835720ad72ea8a37 = 0;
  motorcycle.var_826c7bc2c0346845 = 1;
  motorcycle.godmode = 1;
  level thread vehicle_occupancy::enter(motorcycle, "driver", self, undefined, 1);
  motorcycle makeunusable();
  motorcycle.health = 9999999;
  return motorcycle;
}

function function_4d546d576d815fd5(time) {
  self endon(#"disconnect");
  self endon(#"hash_b81e1f5521788278");
  level endon(#"ztron_game_is_over");

  while(!namespace_bf36a39c10a995db::function_4b0636e7b2fc461f()) {
    waitframe();
  }

  wait time;
  function_2c68fd546360b653();
}

function function_c83d87c2111dced9() {
  self endon(#"disconnect");
  self endon(#"hash_b81e1f5521788278");
  level endon(#"ztron_game_is_over");
  utility::waittill_any("ztron_player_dump_vehicle", "ztron_exit_taken", "ztron_teleporter_taken");
  function_2c68fd546360b653();
}

function private function_2c68fd546360b653(var_dabccb62ac932d6d = 1) {
  motorcycle = self.ztron.vehicle;
  self endon(#"disconnect");
  namespace_5dacfe5e65973b06::function_cfec1a67cabe8e3e(0, 1);

  if(var_dabccb62ac932d6d && isDefined(motorcycle)) {
    vehicle_occupancy::exit(motorcycle, "driver", self, undefined, 1);
  }

  self.ignoreme = 0;
  self.ztron.vehicle = undefined;
  self.ztron.var_fe6f1fc8ee223cf0 = undefined;
  self.ztron.var_538334d0040b7d5f = gettime();
  self.ztron.var_b228cef2930a663a = self.ztron.var_538334d0040b7d5f + 1000;
  thread namespace_5dacfe5e65973b06::function_985a085be4ea0ba4(1);

  if(isDefined(motorcycle)) {
    vehicle_tracking::delete_vehicle(motorcycle);
  }

  thread namespace_c67400d02dd6cfd9::function_9886753b3100ebd0();
  self notify(#"hash_b81e1f5521788278");
}