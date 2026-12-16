/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_62dfc42b7c1b75ed.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_31ee2a173f3499b7;
#using script_678806a161fee2b3;
#using scripts\common\system;

#namespace namespace_cd9161dece516ac8;

function private autoexec __init__system__() {
  system::register(#"hash_ca1e03860f7d49fb", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"armor_plate", #"use", &Use);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"armor_plate", #"hash_7e229a719d57bfe1", &function_c2243f35e77648b2);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"armor_plate", #"canspawn", &function_2e2835fa3b5c2a9e);
  namespace_c6844df2197438db::function_4ac735395b173fe("armopr_plate_pickup_OS", "evt_ztron_armorplate_get");
}

function function_2e2835fa3b5c2a9e(params) {
  foreach(player in level.players) {
    if(player.ztron.ArmorVest == 0) {
      continue;
    }

    if(player.ztron.var_6fe8ea86c8758aec < player.ztron.ArmorVest) {
      return true;
    }
  }

  return false;
}

function function_c2243f35e77648b2(params) {
  if(level.ztron.var_95d8c7a469393957) {
    return false;
  }

  player = params.player;

  if(player.ztron.ArmorVest == 0) {
    return false;
  }

  if(player.ztron.var_6fe8ea86c8758aec == player.ztron.ArmorVest) {
    return false;
  }

  return true;
}

function Use(params) {
  if(level.ztron.var_95d8c7a469393957) {
    return;
  }

  player = params.player;
  assert(player.ztron.ArmorVest > 0, "<dev string:x24>");

  if(player.ztron.var_6fe8ea86c8758aec < player.ztron.ArmorVest) {
    player.ztron.var_6fe8ea86c8758aec++;
    namespace_c6844df2197438db::function_877f67a87f79e14d("armopr_plate_pickup_OS", player.origin);
    player namespace_a9612201fa22447e::function_38a72e402dc87ace();
  }
}