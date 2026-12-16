/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_fa30a09db07d777.gsc
*********************************************/

#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_d86b653e5f1d153b;

function private autoexec __init__system__() {
  system::register(#"hash_e34df51807c82ab2", undefined, &function_67a2bd52148f6ef2, undefined);
}

function function_67a2bd52148f6ef2() {
  level thread function_d0ba81ddbeb50d67();
}

function function_d0ba81ddbeb50d67() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"remove_all_essence", &function_8cf0eef5eff5047b, &function_21beff4c8f623c16);
}

function function_8cf0eef5eff5047b() {
  foreach(player in level.players) {
    if(isPlayer(player)) {
      player_id = player getentitynumber();
      level.var_87ea9f7fa24ff1b8[player_id] = player utility::callsharedfunc(#"points", #"get_points");
      player utility::callsharedfunc(#"points", #"set_points", 0);
    }
  }

  level.var_f54e14d0ca3af7ed = 1;
  callback::add("on_essence_gained", &on_essence_gained);
  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_21beff4c8f623c16() {
  level.var_f54e14d0ca3af7ed = 0;

  foreach(player in level.players) {
    if(isPlayer(player)) {
      player_id = player getentitynumber();
      player utility::callsharedfunc(#"points", #"set_points", level.var_87ea9f7fa24ff1b8[player_id]);
    }
  }

  callback::remove("on_essence_gained", &on_essence_gained);
  wait 1;

  iprintlnbold("<dev string:x56>");
}

function private on_essence_gained(params) {
  utility::callsharedfunc(#"points", #"set_points", 0);
}