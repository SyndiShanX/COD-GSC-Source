/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_c2a9fcd844967ea.gsc
*********************************************/

#using scripts\mp\loot\common_cache.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_5857a86e36a51e7c;

function private autoexec __init__system__() {
  system::register(#"hash_ef90514c04dab625", #"activity_common", &function_813f83dccb72a48, undefined);
}

function private function_813f83dccb72a48() {
  thread function_e5f8a4482d43638f();
}

function private function_e5f8a4482d43638f() {
  utility::flag_wait("activity_nexus_init_complete");

  if(!activity_common::function_e9bc8a898f05077d(9)) {
    activity_common::function_9fd46b47e0d8481d(9, &function_2b11637b0400a17c);
  }
}

function private function_2b11637b0400a17c(relevantparameters) {
  grouprewardcache = relevantparameters.cache;
  player = relevantparameters.player;

  if(!isDefined(grouprewardcache)) {
    assertmsg("<dev string:x24>");
    return;
  }

  if(!isDefined(player)) {
    assertmsg("<dev string:x66>");
    return;
  }

  common_cache::openlootablecontainer(grouprewardcache, player);
}