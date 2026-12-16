/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\uav_mp.gsc
*********************************************/

#using scripts\mp\killstreaks\uav.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\killstreaks\remoteuav;

#namespace uav_mp;

function init_uav_mp() {
  killstreaks::registerkillstreak("uav", &uav::tryuseuavfromstruct);
  killstreaks::registerkillstreak("counter_uav", &uav::tryuseuavfromstruct);
  killstreaks::registerkillstreak("directional_uav", &uav::tryuseuavfromstruct);
  uav_bundle = level.streakglobals.streakbundles["uav"];
  level.radarviewtime = uav_bundle.var_8ba0de493efe1af9 ?? 25;
  level.uavsettings = [];
  level.uavsettings["uav"] = spawnStruct();
  level.uavsettings["uav"].timeout = level.radarviewtime;
  level.uavsettings["uav"].health = 999999;
  level.uavsettings["uav"].maxhealth = uav_bundle.maxhealth ?? 450;
  level.uavsettings["uav"].streakname = "uav";
  level.uavsettings["uav"].modelbase = uav_bundle.uavxcompositemodel ?? uav_bundle.uavmodel ?? "veh9_mil_air_uav_small_mp";
  level.uavsettings["uav"].sound_explode = "mp_uav_explo_dist";
  level.uavsettings["uav"].teamsplash = uav_bundle.usedsplashref ?? #"used_uav";
  level.uavsettings["uav"].votimeout = "timeout_uav";
  level.uavsettings["uav"].calloutdestroyed = "callout_destroyed_uav";
  level.uavsettings["uav"].addfunc = &uav::uav_addactiveuav;
  level.uavsettings["uav"].removefunc = &uav::uav_removeactiveuav;
  function_9a6048e396341ca8();
  auav_bundle = level.streakglobals.streakbundles["directional_uav"] ?? spawnStruct();
  level.uavsettings["directional_uav"] = spawnStruct();
  level.uavsettings["directional_uav"].timeout = auav_bundle.var_8ba0de493efe1af9 ?? getdvarint(@ "hash_9f9e7d3a7b0b123d", 50);
  level.uavsettings["directional_uav"].health = 999999;
  level.uavsettings["directional_uav"].maxhealth = auav_bundle.maxhealth ?? 2000;
  level.uavsettings["directional_uav"].streakname = "directional_uav";
  level.uavsettings["directional_uav"].modelbase = auav_bundle.auavmodel ?? "veh9_mil_air_uav_small_mp";
  level.uavsettings["directional_uav"].votimeout = "timeout_directional_uav";
  level.uavsettings["directional_uav"].teamsplash = auav_bundle.usedsplashref ?? #"used_directional_uav";
  level.uavsettings["directional_uav"].addfunc = &uav::uav_addactiveuav;
  level.uavsettings["directional_uav"].removefunc = &uav::uav_removeactiveuav;
  callback::add(#"player_spawned", &uav::onplayerspawned);
  utility::registersharedfunc(#"uav", #"hash_9506ae4b51f5cbf0", &remoteuav::remoteuav_processtaggedassist);
  utility::registersharedfunc(#"uav", #"attachxrays", &uav_attachxrays);
}

function function_9a6048e396341ca8() {
  cuav_bundle = level.streakglobals.streakbundles["counter_uav"];

  if(!isDefined(cuav_bundle)) {
    cuav_bundle = spawnStruct();
  }

  level.uavsettings["counter_uav"] = spawnStruct();
  level.uavsettings["counter_uav"].timeout = cuav_bundle.var_8ba0de493efe1af9 ?? 23;
  level.uavsettings["counter_uav"].health = 999999;
  level.uavsettings["counter_uav"].maxhealth = cuav_bundle.maxhealth ?? 800;
  level.uavsettings["counter_uav"].streakname = "counter_uav";
  level.uavsettings["counter_uav"].modelbase = cuav_bundle.cuavxcompositemodel ?? cuav_bundle.cuavmodel ?? "veh8_mil_air_cuniform";
  level.uavsettings["counter_uav"].modelbasealt = cuav_bundle.var_961feb0fe7272197 ?? cuav_bundle.cuavmodel_alt ?? "veh8_mil_air_cuniform_east";
  level.uavsettings["counter_uav"].fx_leave_tag = "tag_origin";
  level.uavsettings["counter_uav"].sound_explode = "scrambler_drone_explode";
  level.uavsettings["counter_uav"].votimeout = "counter_uav_timeout";
  level.uavsettings["counter_uav"].vodestroyed = "destroyed_scrambler_drone_guard";
  level.uavsettings["counter_uav"].votimedout = "timeout_scrambler_drone_guard";
  level.uavsettings["counter_uav"].teamsplash = cuav_bundle.usedsplashref ?? #"used_scrambler_drone_guard";
  level.uavsettings["counter_uav"].destroyedsplash = "callout_destroyed_scrambler_drone_guard";
  level.uavsettings["counter_uav"].scorepopup = "destroyed_scrambler_drone_guard";
  level.uavsettings["counter_uav"].calloutdestroyed = "callout_destroyed_counter_uav";
  level.uavsettings["counter_uav"].addfunc = &uav::uav_addactivecounteruav;
  level.uavsettings["counter_uav"].removefunc = &uav::uav_removeactivecounteruav;
}

function uav_attachxrays(uavmodel) {
  uavmodel setentityhudoutlinedata(3, uavmodel.team);
  return uavmodel;
}