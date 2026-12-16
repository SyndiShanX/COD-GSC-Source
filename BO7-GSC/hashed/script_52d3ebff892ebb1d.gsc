/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_52d3ebff892ebb1d.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using scripts\common\system;

#namespace namespace_72e35e02912230d8;

function private autoexec __init__system__() {
  system::register(#"hash_c083561ab61b029b", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"money", #"use", &usemoney);
}

function private usemoney(params) {
  item = params.scriptable;
  player = params.player;

  if(item.inuse) {
    return;
  }

  if(level.ztron.itemdef.var_be17ae156fe0470) {
    endpos = player.origin + (0, 0, 2000);
  }

  item namespace_bf36a39c10a995db::function_f580915d21ddba69(player, endpos);
}