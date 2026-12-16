/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\test_vehicle_huds.gsc
***************************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_player;
#using scripts\autotests\test_vehicles_seats;
#using scripts\common\utility;

#namespace test_vehicle_huds;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/test_vehicle_huds.gsc", #"hash_b8cdae606e5432fa", &function_749fab9fb8e11de7, &setup, &cleanup);
}

function private setup() {
  autotests::function_5c8c87763724c132();
  utility::flag_wait("vehicle_init_done");
  return true;
}

function private function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  test_vehicles_seats::test_vehicles(test_vehicles_seats::function_ecf7d6c5240effb2(1), player);
  return false;
}

function private cleanup() {
  test_vehicles_seats::function_15e328716acd61a3();
}