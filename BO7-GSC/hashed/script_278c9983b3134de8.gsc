/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_278c9983b3134de8.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_4ce55cfc81c444ad;
#using script_778531fe28c80026;
#using scripts\common\system;

#namespace namespace_29f89a58d5e0c2c5;

function private autoexec __init__system__() {
  system::register(#"hash_d8a3bba34e85ae6c", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"extra_life", #"use", &function_9da06168ef7bffeb);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"extra_life", #"hash_7e229a719d57bfe1", &function_c2243f35e77648b2);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"extra_life", #"hash_87300e1dbd3aa856", &function_ba65311de1bc3d5b);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"extra_life", #"hash_bf9815990d609ba5", &function_2fe762114e5874a6);
}

function private function_c2243f35e77648b2(params) {
  return !isDefined(params.scriptable.owner) || params.scriptable.owner == self;
}

function private function_ba65311de1bc3d5b(params) {
  var_fa824244bf4477f = namespace_bb872699c4855b6e::function_4f2852a8848fa4ce();
  maxlives = namespace_bb872699c4855b6e::function_405ab62430552c9f();
  return var_fa824244bf4477f < maxlives;
}

function private function_9da06168ef7bffeb(params) {
  item = params.scriptable;

  if(item.owner == self) {
    namespace_bb872699c4855b6e::function_1d7ca8001b3b1282();
    namespace_2dd658552b1714b4::function_927bb94feca983e8(getxhash("ztron_item_extra_life_group"));
  } else {
    foreach(player in level.players) {
      player namespace_bb872699c4855b6e::function_1d7ca8001b3b1282();
      player namespace_2dd658552b1714b4::function_927bb94feca983e8(getxhash("ztron_item_extra_life_group"));
    }
  }

  item thread namespace_bf36a39c10a995db::function_f580915d21ddba69(self);
}

function private function_2fe762114e5874a6(player) {
  return isDefined(self.owner) ? player.var_6f2c4e98502eac9b : player;
}