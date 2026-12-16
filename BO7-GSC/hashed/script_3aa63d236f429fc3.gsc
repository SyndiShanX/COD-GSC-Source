/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3aa63d236f429fc3.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_31ee2a173f3499b7;
#using script_5441a11286579ddc;
#using script_54a05cbb2455bc6f;
#using scripts\common\system;

#namespace ztron_fate_shield;

function private autoexec __init__system__() {
  system::register(#"ztron_fate_shield", #"hash_ccbd2c2000dc3015", undefined, &init);
}

function init() {
  namespace_8ab6993a2b4bab2::function_4b268a9ddf9d18b4(5, #"shield", &activate, &deactivate, "ztron_fate_rock_shield", "ztron_fate_shield", "dx_zm_ztr4_anno_anz4_d4fatedvsh", 0);
}

function activate(var_1708c64d31d3fe94) {
  if(var_1708c64d31d3fe94) {
    return;
  }

  namespace_a6a7fe92789f4ad9::function_8cab6adef8e1bef2(int(max(self.ztron.score.bombs, 2)));
  roll = randomint(100);

  if(roll < 5) {
    itemref = "ztron_boxing_glove";
  } else if(roll < 50) {
    itemref = "ztron_barrel";
  } else {
    itemref = "ztron_sawblade";
  }

  namespace_bf36a39c10a995db::function_d2dd7af394ebdbdd(itemref, 0);

  if(self.ztron.ArmorVest > 0 && self.ztron.var_2588c7465d7536b2 & 134217728) {
    self.ztron.var_6fe8ea86c8758aec = self.ztron.ArmorVest;
    namespace_a9612201fa22447e::function_38a72e402dc87ace();
  }
}

function deactivate() {}