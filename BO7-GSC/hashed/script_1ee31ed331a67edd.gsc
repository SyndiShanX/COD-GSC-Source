/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1ee31ed331a67edd.gsc
**********************************************/

#using scripts\common\objective_marker_bundle_helper;
#using scripts\common\rewards\reward_cache;
#using scripts\common\rewards\reward_cache_settings;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\objidpoolmanager;

#namespace reward_cache_mp;

function private autoexec __init__system__() {
  system::register(#"reward_cache_mp", undefined, &function_d2058cc7ae449354, undefined);
}

function private function_d2058cc7ae449354() {
  utility::registersharedfunc(#"reward_cache", #"showrewardcachemarkertoplayer", &function_8cc3a97b12ce034f);
  utility::registersharedfunc(#"reward_cache", #"hiderewardcachemarkerfromplayer", &function_50c68d6d250378c1);
  utility::registersharedfunc(#"reward_cache", #"updaterewardcachemarkerposition", &function_5c89f34d221e695c);
  utility::registersharedfunc(#"reward_cache", #"createrewardcacheobjectivemarker", &function_ee43f848d045a583);
  utility::registersharedfunc(#"reward_cache", #"destroyrewardcacheobjectivemarker", &function_de8083401ed1800b);
}

function private function_ee43f848d045a583(rewardcachesettings, origin) {
  markerbundlename = reward_cache_settings::getobjectivemarkerbundlename(rewardcachesettings);

  if(!isDefined(markerbundlename)) {
    return -1;
  }

  objectiveid = objective_marker_bundle_helper::function_d98e9d627f2d8c28(markerbundlename);

  if(objectiveid == -1) {
    return;
  }

  zoffset = reward_cache_settings::function_951d16c76d05ac34(rewardcachesettings);

  if(!isDefined(zoffset)) {} else {
    objidpoolmanager::update_objective_setzoffset(objectiveid, zoffset);
  }

  objidpoolmanager::update_objective_position(objectiveid, origin);
  return objectiveid;
}

function private function_8cc3a97b12ce034f(rewardcache, player) {
  objidpoolmanager::objective_playermask_addshowplayer(rewardcache.objectivemarkerid, player);
}

function private function_50c68d6d250378c1(rewardcache, player) {
  objidpoolmanager::objective_playermask_hidefrom(rewardcache.objectivemarkerid, player);
}

function private function_5c89f34d221e695c(rewardcache) {
  objectiveid = rewardcache.objectivemarkerid;
  objidpoolmanager::update_objective_position(objectiveid, reward_cache::function_f4cf6bc9ebcdf5ea(rewardcache));
}

function private function_de8083401ed1800b(rewardcache) {
  objectivemarkerid = rewardcache.objectivemarkerid;
  objidpoolmanager::update_objective_state(objectivemarkerid, "done");
  objidpoolmanager::returnobjectiveid(objectivemarkerid);
}