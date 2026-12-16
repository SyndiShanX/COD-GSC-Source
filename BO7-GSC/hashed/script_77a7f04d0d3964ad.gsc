/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_77a7f04d0d3964ad.gsc
**********************************************/

#using script_1847cd33f2e06647;
#using script_21a04df18edbd7c9;
#using scripts\mp\zm\globallogic.gsc;
#using script_31ee2a173f3499b7;
#using script_353e34c229ca1589;
#using script_380ce71bf263d28b;
#using script_456cc4da5869140b;
#using script_76a9469bdb2c8bb1;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\common;
#using scripts\mp\spawnlogic;

#namespace zm_ztron;

function main() {
  level.callbackstartgametype = &void;
  level.callbackplayeractive = &void;
  level.callbackplayerconnect = &void;
  level.callbackplayerdisconnect = &void;
  level.callbackplayerkilled = &void;
  level.callbackplayerlaststand = &void;
  level.callbackplayermigrated = &void;
  level.var_16eab40d8f2ae445 = &void;
  level lui_game_event_aggregator::registeronluieventcallback(&luinotifylistener);
  setDvar(@ "hash_607f3a4f730abeab", 1);
  globallogic::init();
  globallogic::setupcallbacks();
  level.var_309f8f867be84cac = level.callbackplayerdamage;
  level.var_55bbdddfcf3fe14c = 1;
  level.onstartgametype = &onstartgametype;
  level.getspawnpoint = &function_808cee2765a12558;
  level.initializematchrules = &initializematchrules;
  level.var_7a6587ea21b92883 = &function_27459deefbb3631d;
  [[level.initializematchrules]]();
  level thread game_utility_mp::reinitializematchrulesonmigration();
  common::updatecommongametypedvars();
  namespace_609fd939f61b7ae1::init();
  level namespace_a9612201fa22447e::function_9a6c8369d58aa951();
  level.noweaponsonstart = 1;
  level.var_5297cc84d8e87d08 = 1;
}

function function_5008410667c78fbc() {
  system::ignore(#"zm_save");
}

function void() {}

function luinotifylistener(notification, value) {
  if(notification === "versus_done") {
    utility::flag_set("loading_screen_over");
  }
}

function onstartgametype() {
  namespace_609fd939f61b7ae1::function_f77e8a6dda72709c();
  level thread namespace_4b0a1786c7f90781::function_b331dedd82991913();
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
}

function function_27459deefbb3631d() {
  setnojipscore(0);
  setnojiptime(0);
  setDvar(@ "hash_925f7dceb8e6205e", 1);
  rejoin_utility::function_bf028e9e4a180ae7(1);
}

function private function_808cee2765a12558() {
  var_5fab9e8651b8e54a = function_ed4923c727c6864b();
  spawnpointindex = int(clamp(self.sessionuimemberindex, 0, var_5fab9e8651b8e54a.size));
  var_84d5476b183e9ffd = var_5fab9e8651b8e54a[spawnpointindex];
  spawnpoint = spawnStruct();
  spawnpoint.origin = var_84d5476b183e9ffd.origin;
  spawnpoint.angles = var_84d5476b183e9ffd.angles;
  spawnpoint.index = spawnpointindex;
  spawnpoint.isdynamicspawn = 1;
  spawnpoint spawnlogic::spawnpointinit();
  return spawnpoint;
}

function function_ed4923c727c6864b() {
  var_26f130d59db084d7 = namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c();
  var_5fab9e8651b8e54a = undefined;

  if(var_26f130d59db084d7 == 1) {
    var_5fab9e8651b8e54a = namespace_e8cf454f51a4286b::function_f689226c25e1df4e();
  } else if(var_26f130d59db084d7 == 3) {
    room = level.ztron.var_8a9067aa4cd65369;
    var_5fab9e8651b8e54a = room.var_b67846cbb36ed549;
  } else if(var_26f130d59db084d7 == 5) {
    slayer = level.ztron.slayer.var_9b6f9b0f3846ad94;
    var_5fab9e8651b8e54a = slayer.var_cc4607a36cf89673;
  }

  return var_5fab9e8651b8e54a ?? level.ztron.var_2b1f629006f6468b;
}