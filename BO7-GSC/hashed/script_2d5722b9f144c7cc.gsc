/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2d5722b9f144c7cc.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_380ce71bf263d28b;
#using script_5151aa1c43d055dc;
#using script_547ba35b29c2bc7f;
#using script_6d87e612fb874e64;
#using scripts\common\system;

#namespace namespace_63b88cc190f156d9;

function private autoexec __init__system__() {
  system::register(#"hash_d0579b6c2d584ae0", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"coin", #"use", &function_bcddc06b987743cc);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"coin", #"hash_3836c356bfe5bc30", &function_2c983537c15e53e7);
}

function private function_bcddc06b987743cc(params) {
  item = params.scriptable;
  player = params.player;

  if(item.inuse) {
    return;
  }

  if(!level.ztron.var_95d8c7a469393957) {
    if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 5) {
      item namespace_ddd5a5669abed3a6::function_d629d284ccb10f0d(player);
    }

    value = level.ztron.itemdef.var_b11ecf08d3e95264 ?? 100;
    player namespace_5dacfe5e65973b06::function_8e1155bcebb3b7b3(value, 1);
    value >>= 2;

    foreach(teammate in level.players) {
      if(teammate == player) {
        continue;
      }

      teammate namespace_5dacfe5e65973b06::function_8e1155bcebb3b7b3(value, undefined, undefined, 1);
    }
  }

  if(isDefined(player)) {
    player namespace_e6385ecb35c7ab63::function_b27a7475c6ee0c53();
  }

  if(isDefined(level.ztron.var_51d579634a79a25d)) {
    self[[level.ztron.var_51d579634a79a25d]]();
  }

  if(level.ztron.itemdef.var_be17ae156fe0470) {
    endpos = player.origin + (0, 0, 2000);
  }

  if(level.ztron.itemdef.var_363004e0d6f9130b) {
    return;
  }

  item namespace_bf36a39c10a995db::function_f580915d21ddba69(player, endpos);
}

function private function_2c983537c15e53e7(params) {
  if(level.ztron.var_95d8c7a469393957) {
    params.var_6ad11e1ce5f9ee38 = % "itemspawnentry:ztron_item_gold_bar";
  }

  return params;
}