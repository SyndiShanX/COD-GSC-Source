/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_31c9376e30df21f9.gsc
**********************************************/

#using script_4ce55cfc81c444ad;
#using script_6137b1347e4f3445;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_26d6f64818f55f1c;

function private autoexec __init__system__() {
  system::register(#"hash_e1acea5fc1a3b107", undefined, undefined, &init);
}

function init() {
  level thread function_ac078535c7a1e24a();
}

function function_ac078535c7a1e24a() {
  level utility::flag_wait("ztron_bonus_room_initialized");
  room = namespace_296243f309bcb5e7::function_3397393d2126b3fb("plunder");
  room.var_663f1e39277bee54 = &function_aff37fc8f6208eb7;
}

function private onplayerspawned(params) {
  player = params.player;
  player namespace_296243f309bcb5e7::function_85a66f6a1d0a37ba(level.ztron.var_8a9067aa4cd65369);
}

function function_aff37fc8f6208eb7(room) {
  level endon(#"ztron_game_is_over", #"bonus_room_expired", #"bonus_room_exit_taken");
  level waittill(#"hash_9d2492f7742c7564");
  struct = utility::getStruct("poppy_portrait_bubble", "targetname");

  if(isDefined(struct)) {
    var_6ffd8057da79a4da = utility::function_1808878d1c511ce8(struct.origin, struct.angles);
  }

  level callback::add(#"player_spawned", &onplayerspawned);
  room thread function_2f81183342e5598f(var_6ffd8057da79a4da);
  room thread function_7e37ba0caa64dc6d(var_6ffd8057da79a4da);
}

function private function_2f81183342e5598f(var_6ffd8057da79a4da) {
  result = level utility::waittill_any_return("bonus_room_expired", "ztron_game_is_over", "bonus_room_exit_taken");
  level callback::remove(#"player_spawned", &onplayerspawned);

  if(isDefined(var_6ffd8057da79a4da)) {
    var_6ffd8057da79a4da delete();
  }
}

function private function_7e37ba0caa64dc6d(var_6ffd8057da79a4da) {
  level endon(#"ztron_game_is_over", #"bonus_room_expired", #"bonus_room_exit_taken");

  while(isDefined(var_6ffd8057da79a4da)) {
    level waittill(#"item_picked_up");
    var_6ffd8057da79a4da namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1("poppy_woof", 1);
  }
}