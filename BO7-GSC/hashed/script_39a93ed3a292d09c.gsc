/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_39a93ed3a292d09c.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_31ee2a173f3499b7;
#using script_678806a161fee2b3;
#using scripts\common\system;

#namespace namespace_33e886a9a5b55137;

function private autoexec __init__system__() {
  system::register(#"hash_ebc38a2707aa7210", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"vehicle_fuel", #"use", &function_3eb1816981e3e53);
  namespace_c6844df2197438db::function_4ac735395b173fe("vehicle_fuel", "evt_ztron_veh_refuel_bell");
}

function private function_3eb1816981e3e53(params) {
  owner = params.player;
  owner namespace_c6844df2197438db::function_877f67a87f79e14d("vehicle_fuel");
  vehicle = owner.ztron.vehicle;

  if(isDefined(vehicle.fuel)) {
    vehicle.fuel += 100;
    vehicle.fuel = clamp(vehicle.fuel, 0, vehicle.maxfuel);
    owner namespace_a9612201fa22447e::function_76bcd958c9d09b8c();
  }
}