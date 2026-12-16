/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3aea532e8da6b592.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_6137b1347e4f3445;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_203db82c159500a7;

function private autoexec __init__system__() {
  system::register(#"hash_2fb7de801b209af4", undefined, undefined, &init);
}

function init() {
  level thread function_9288225f201b79f9();
}

function function_9288225f201b79f9() {
  level utility::flag_wait("ztron_bonus_room_initialized");
  var_a8d8980c65b4b0de = namespace_296243f309bcb5e7::function_98dedbfc79dc3572("boom_room");

  if(var_a8d8980c65b4b0de.size > 0) {
    foreach(room in var_a8d8980c65b4b0de) {
      room.var_6a5f366ee6f9f320 = 1;
      room.var_663f1e39277bee54 = &function_4af481739ac3ab43;
    }
  }
}

function function_4af481739ac3ab43(room) {
  level endon(#"ztron_game_is_over", #"bonus_room_expired", #"hash_26543e77189e41db");
  level waittill(#"hash_9d2492f7742c7564");
  var_e708bc8565839b90 = (level.players.size - 1) * 3 + 4;
  var_1d7772be903c1baa = arrayrandomize(room.var_8260f0f996dc9927);
  var_1d7772be903c1baa = utility::array_slice(var_1d7772be903c1baa, 0, var_e708bc8565839b90 + 1);
  room namespace_bf36a39c10a995db::function_6607be6e510e8f54(var_1d7772be903c1baa);
}