/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_621025918b385ec2.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_31ee2a173f3499b7;
#using script_407972ed40797fe5;
#using script_678806a161fee2b3;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_e341d4882ea9de4f;

function private autoexec __init__system__() {
  system::register(#"hash_3388251b9ff2f128", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"firstperson", #"use", &usefirstperson, "item_firstperson");
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"firstperson", #"hash_7e229a719d57bfe1", &function_c2243f35e77648b2);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"firstperson", #"canspawn", &function_2e2835fa3b5c2a9e);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"firstperson", #"hash_3836c356bfe5bc30", &function_2c983537c15e53e7);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_1p_intro_OS", "evt_ztron_pickup_firstperson_enter_2d");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_1p_outro_OS", "evt_ztron_pickup_firstperson_exit_2d");
}

function private function_c2243f35e77648b2(params) {
  incutscene = level.ztron.var_9cb1ea9ce77759 || level.ztron.var_ca317d5d63de006c || level utility::flag("ztron_cutscene");
  var_ca9cb6982d80ca20 = self.ztron.var_3adf48c8e0d5c38 || self.ztron.var_826c4ba9ffdf5dda;
  return !self.ztron.var_a4c2f70bbc713f98 && !incutscene && !var_ca9cb6982d80ca20;
}

function private function_2e2835fa3b5c2a9e(params) {
  if(level.ztron.var_74a3707334cfe144) {
    return false;
  }

  foreach(item in level.ztron.itemdef.spawneditems) {
    var_866ed6539c9bd606 = namespace_bf36a39c10a995db::function_8a02cd53a42c0649(item);

    if(var_866ed6539c9bd606 === #"firstperson") {
      distsq = distancesquared(params.origin, item.origin);

      if(distsq < squared(80)) {
        return false;
      }
    }
  }

  return true;
}

function function_2c983537c15e53e7(params) {
  if(level.ztron.var_74a3707334cfe144) {
    params.var_ff5a71e9218aad85 = 1;
  }

  return params;
}

function private usefirstperson(params) {
  level endon(#"ztron_game_is_over");
  player = params.player;
  bundlename = common_item::function_e044c3e813daec3a(params.bundle);
  duration = level.ztron.itemdef.itemdata[bundlename].duration ?? 10;
  player thread namespace_50e888b3bf11cfc3::function_4cb0fb44c3e8f6ed(duration);
  player utility::function_7c10ea82c1e305b8("ztron_player_heads_up", "firstperson");
  player namespace_a9612201fa22447e::function_787d89891b886acf("EXIT_FP_HINT");
}