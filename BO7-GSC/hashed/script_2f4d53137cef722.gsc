/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2f4d53137cef722.gsc
*********************************************/

#using script_27f04264fa1bb0cd;
#using script_318bf1750f5608d0;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_88f2add1d48c436f;

function private autoexec __init__system__() {
  system::register(#"hash_545448d41287bf68", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"present", #"use", &function_4885253a24d54f6c);
  utility::add_fx("ztron_present_fireworks", "vfx_sat_zm_racing_shooting_fireworks_ztron");
  namespace_c6844df2197438db::function_4ac735395b173fe("present_explo_spider_OS", "evt_ztron_pickup_giftbox_explode");
  namespace_c6844df2197438db::function_4ac735395b173fe("present_explo_good_OS", "evt_ztron_pickup_giftbox_fireworks");
  namespace_c6844df2197438db::function_4ac735395b173fe("present_open_OS", "evt_ztron_pickup_giftbox_activated");
}

#using_animtree("script_model");

function private function_4885253a24d54f6c(params) {
  item = params.scriptable;
  player = params.player;
  model = "sat_zm_ztron_props_christmas_gift_01";
  animlength = getanimlength(%sat_fxanim_zm_ztron_props_treasure_chest_mid);
  currentangles = item.angles ?? (0, 0, 0);
  present = utility::spawn_model(model, item.origin, currentangles);

  if(isDefined(present)) {
    present notsolid();
    namespace_c6844df2197438db::function_877f67a87f79e14d("present_open_OS", undefined, present);
    present scriptmodelplayanim("sat_fxanim_zm_ztron_props_treasure_chest_mid");
    wait animlength;
    present thread namespace_52aba2f352ef9408::function_2dcb2513692d8ffa();
    present thread function_e68a5f9fa1215174(present.origin, player);
  }
}

function private function_e68a5f9fa1215174(origin, player) {
  spawnorigin = namespace_52aba2f352ef9408::function_3fe38741460a4a49(origin) + (0, 0, 10);
  roll = randomint(100);

  if(isDefined(player) && player.ztron.var_2588c7465d7536b2 & 67108864) {
    roll = 100;
  }

  if(roll < 60) {
    var_d91670033bbce75 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("vermin");
    namespace_652a29c8f9370278::function_77e1bf43b991b4a(var_d91670033bbce75, 1, spawnorigin, 32, undefined, player, undefined, level.ztron.var_9b6f9b0f3846ad94, undefined, -1, 1, 1);
    namespace_c6844df2197438db::function_877f67a87f79e14d("present_explo_spider_OS", origin);
    return;
  }

  playFX(utility::getfx("ztron_present_fireworks"), spawnorigin);
  namespace_c6844df2197438db::function_877f67a87f79e14d("present_explo_good_OS", origin);
  spawnoptions = namespace_bf36a39c10a995db::function_41854e96b8bf4a06(spawnorigin);
  var_88547c4c73c3ec02 = common_item::function_e36125b8d87d8baf(%"hash_36ec19d99e4268df", 1)[0];
  namespace_bf36a39c10a995db::function_af944a15bb37bdc9(var_88547c4c73c3ec02, spawnorigin, 32, spawnoptions);
}