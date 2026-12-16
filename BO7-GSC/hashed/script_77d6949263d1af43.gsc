/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_77d6949263d1af43.gsc
**********************************************/

#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_wunderbarrage.gsc;
#using scripts\mp\zm\systems\killstreaks\zm_robot_controller.gsc;
#using script_56e2519a4d33f9a2;
#using script_6995a3eb7d571a9f;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\hud_message;

#namespace namespace_82d5e1850d3b3eac;

function private autoexec __init__system__() {
  system::register(#"hash_cf6a677063950a09", #"hash_e4ced76518fe2970", &pre_main, undefined);
}

function private pre_main() {
  killstreak_shared::registerkillstreakinitfunction(getxhash("zm_bernard_secondary"), &init);
}

function private init() {
  killstreaks::registerkillstreak("zm_bernard_secondary", &function_95593d8d1cb71405, undefined, undefined, &namespace_80492c4ac06f8c69::function_8f305741152309b9);
  function_b6ba891b04b5683d();
}

function private function_b6ba891b04b5683d() {
  bundle = level.streakglobals.streakbundles["zm_bernard_secondary"];
  contents = trace::create_contents(1, 1, 1, 1, 1, 0, 0, 0, 1, 0, 1, 1);
  searchradius = 172;
  radius = 115;
  height = 230;
  bundle.var_4c13d9f1308e4274 = {
    #height: height, #radius: radius, #searchradius: searchradius, #contents: contents
  };
  bundle.version = "secondary";
  bundle.callbacks = ["verify": &function_42ad13306c22d13c, "execute": &function_7fdbf35c700e57f0];
}

function function_95593d8d1cb71405(streakinfo = killstreak_utility::createstreakinfo("zm_bernard_secondary", self)) {
  return namespace_80492c4ac06f8c69::function_1dc60b956c7a6bf2(streakinfo);
}

function private function_7fdbf35c700e57f0(params) {
  var_7a479174b4ae0616 = level.var_10efc9d9dc11859a.defaults;

  if(isDefined(params.var_c7cc8d9838136fcd.var_9e9fc8a91c11d524)) {
    var_7a479174b4ae0616 = params.var_c7cc8d9838136fcd.var_9e9fc8a91c11d524;
  } else if(utility::issharedfuncdefined(#"hash_e4ced76518fe2970", #"hash_81b4031a7e745d19", 0)) {
    var_7a479174b4ae0616 = utility::callsharedfunc(#"hash_e4ced76518fe2970", #"hash_81b4031a7e745d19");
  }

  level thread namespace_fd6e7881c1ce461f::function_eeab64c5ad43e1ed(var_7a479174b4ae0616, params.player, undefined, params.position);
}

function private function_42ad13306c22d13c(streakinfo) {
  if(!namespace_fd6e7881c1ce461f::function_f1556efc42a99b53()) {
    hud_message::showerrormessage(%"killstreaks/airspace_full", undefined, 1);
    return false;
  }

  return true;
}