/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4d465a4bb2af2c93.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_31ee2a173f3499b7;
#using script_678806a161fee2b3;
#using scripts\common\system;

#namespace namespace_59a2646cd5fcc366;

function private autoexec __init__system__() {
  system::register(#"hash_e5a6d1a01d44cc4b", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"armor_vest", #"use", &Use);
  namespace_c6844df2197438db::function_4ac735395b173fe("armor_vestL1_OS", "evt_ztron_armorvest_get");
}

function Use(params) {
  if(level.ztron.var_95d8c7a469393957) {
    return;
  }

  player = params.player;
  player.ztron.ArmorVest = 1;
  player.ztron.var_6fe8ea86c8758aec = player.ztron.ArmorVest;
  player namespace_a9612201fa22447e::function_38a72e402dc87ace();
  namespace_c6844df2197438db::function_877f67a87f79e14d("armor_vestL1_OS", player.origin);
}