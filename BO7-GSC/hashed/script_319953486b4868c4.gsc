/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_319953486b4868c4.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_678806a161fee2b3;
#using script_6d87e612fb874e64;
#using scripts\common\system;

#namespace namespace_3cb183e19990aa91;

function private autoexec __init__system__() {
  system::register(#"hash_202c6c8edaa2f4b2", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"slayer_portal", #"use", &function_8b29c197503f255);
  namespace_c6844df2197438db::function_4ac735395b173fe("slayer_portal_activated_OS", "evt_ztron_magichat_portal_portal_spawn");
  namespace_c6844df2197438db::function_4ac735395b173fe("slayer_portal_item_activated_OS", "evt_ztron_magichat_portal_portal_despawn");
}

function private function_8b29c197503f255(params) {
  if(level.ztron.var_1fc68392a754fc03 == self) {
    level.ztron.var_1fc68392a754fc03 = undefined;
  }

  if(!level thread namespace_ddd5a5669abed3a6::function_4c1646f3b0364ef4()) {
    return;
  }

  namespace_c6844df2197438db::function_877f67a87f79e14d("slayer_portal_item_activated_OS", self.origin);
  tplocation = getgroundposition(self.origin, 10);
  level thread namespace_ddd5a5669abed3a6::function_222b52a013d796ae(tplocation);
}