/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_15ec44f356bcee5f.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_3d91366b290e8832;
#using script_678806a161fee2b3;
#using scripts\common\system;

#namespace namespace_7835fd90b644cd42;

function private autoexec __init__system__() {
  system::register(#"hash_b9d26a5a7599f21b", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"ammo", #"use", &function_c5396f393cea694f);
  namespace_c6844df2197438db::function_4ac735395b173fe("ammo_box_OS", "fly_npc_raygun_reload_close");
}

function function_c5396f393cea694f(params) {
  player = params.player;
  itemdata = namespace_bf36a39c10a995db::function_998f2b10462afbf4(params.bundle);
  player namespace_388683a08a841bc8::function_951f0c703dffc47(1, itemdata.duration);
  player namespace_388683a08a841bc8::function_601fc4d0362f327b();
  namespace_c6844df2197438db::function_877f67a87f79e14d("ammo_box_OS", player.origin);
}