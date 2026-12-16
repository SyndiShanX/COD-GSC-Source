/*****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\killstreaks\zm_robot_controller_primary.gsc
*****************************************************************************/

#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_glocke_drop.gsc;
#using scripts\mp\zm\systems\killstreaks\zm_robot_controller.gsc;
#using script_56e2519a4d33f9a2;
#using script_6995a3eb7d571a9f;
#using scripts\common\callbacks;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\mp\hud_message;

#namespace namespace_66b62bb6aa6f22b4;

function private autoexec __init__system__() {
  system::register(#"hash_ec906a0c78305311", #"hash_e4ced76518fe2970", &pre_main, undefined);
}

function private pre_main() {
  killstreak_shared::registerkillstreakinitfunction(getxhash("zm_bernard_primary"), &init);
}

function private init() {
  killstreaks::registerkillstreak("zm_bernard_primary", &function_95593d8d1cb71405, undefined, undefined, &namespace_80492c4ac06f8c69::function_8f305741152309b9);
  function_b6ba891b04b5683d();
}

function private function_b6ba891b04b5683d() {
  bundle = level.streakglobals.streakbundles["zm_bernard_primary"];
  contents = trace::create_contents(1, 1, 1, 1, 1, 0, 0, 0, 1, 0, 1, 1);
  searchradius = 172;
  radius = 115;
  height = 230;
  bundle.var_4c13d9f1308e4274 = {
    #height: height, #radius: radius, #searchradius: searchradius, #contents: contents
  };
  bundle.version = "primary";
  bundle.callbacks = ["verify": &function_42ad13306c22d13c, "execute": &function_7fdbf35c700e57f0];
}

function function_95593d8d1cb71405(streakinfo = killstreak_utility::createstreakinfo("zm_bernard_primary", self)) {
  return namespace_80492c4ac06f8c69::function_1dc60b956c7a6bf2(streakinfo);
}

function private function_7fdbf35c700e57f0(params) {
  params.type = "delivery_loot";
  level callback::callback(#"hash_2767e511882e6794", params);
  params.drop = namespace_1496f0baddd45fb7::function_986dcb146487204b(params.position, params.var_d2f9a1ebb64bacf8, params.type);
  level callback::callback(#"hash_2eec00c5f9affd9b", params);
}

function private function_42ad13306c22d13c(streakinfo) {
  if(!namespace_1496f0baddd45fb7::function_f1556efc42a99b53()) {
    hud_message::showerrormessage(%"killstreaks/invalid_point", undefined, 1);
    return false;
  }

  return true;
}