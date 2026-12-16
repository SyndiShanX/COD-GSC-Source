/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_20215532083c451.gsc
*********************************************/

#using script_27f04264fa1bb0cd;
#using script_31ee2a173f3499b7;
#using script_678806a161fee2b3;
#using scripts\common\system;

#namespace namespace_1ce62f5a9ae191bc;

function private autoexec __init__system__() {
  system::register(#"hash_7f42ac11bbe7719b", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"hash_6515518948a64acf", #"use", &Use);
  namespace_c6844df2197438db::function_4ac735395b173fe("armor_vestL2_OS", "evt_ztron_armorvest_get");
}

function function_2929e770a5529f55() {
  profilestart();
  self.ztron.ArmorVest = 2;
  self.ztron.var_6fe8ea86c8758aec = self.ztron.ArmorVest;
  namespace_a9612201fa22447e::function_38a72e402dc87ace();
  namespace_c6844df2197438db::function_877f67a87f79e14d("armor_vestL2_OS", self.origin);
  profilestop();
}

function Use(params) {
  if(level.ztron.var_95d8c7a469393957) {
    return;
  }

  player = params.player;
  player function_2929e770a5529f55();
}