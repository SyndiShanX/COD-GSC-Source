/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6e291ca70b7166a3.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_6137b1347e4f3445;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_4b253b469ac655ee;

function private autoexec __init__system__() {
  system::register(#"hash_a4a6f6844bbd12b5", undefined, undefined, &init);
}

function init() {
  level thread function_ac078535c7a1e24a();
}

function function_ac078535c7a1e24a() {
  level utility::flag_wait("ztron_bonus_room_initialized");
  var_a8d8980c65b4b0de = namespace_296243f309bcb5e7::function_98dedbfc79dc3572("duck_farm");

  if(var_a8d8980c65b4b0de.size > 0) {
    foreach(room in var_a8d8980c65b4b0de) {
      room.var_663f1e39277bee54 = &function_94097d2ad5e6074;
      room.var_6a5f366ee6f9f320 = 1;
    }
  }
}

function function_94097d2ad5e6074(room) {
  level endon(#"ztron_game_is_over");
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  level waittill(#"hash_9d2492f7742c7564");
  utility::registersharedfunc(#"egg", #"hash_2f2bdeb16c282fae", &function_ea8b4f2070cb0d3a);
  spawnpoints = function_93b6901e1e28d4e(room.var_8260f0f996dc9927);
  room namespace_bf36a39c10a995db::function_6607be6e510e8f54(spawnpoints);
  room thread function_5011fb6f2df386a5();
}

function private function_5011fb6f2df386a5() {
  result = level utility::waittill_any_return("bonus_room_expired", "ztron_game_is_over", "bonus_room_exit_taken");
  utility::registersharedfunc(#"egg", #"hash_2f2bdeb16c282fae", undefined);
}

function private function_ea8b4f2070cb0d3a() {
  return % "hash_786f02f084aeb838";
}

function private sortfunc(a, b) {
  return a.origin[2] > b.origin[2];
}

function private function_93b6901e1e28d4e(points) {
  return arraysort(points, undefined, &sortfunc);
}