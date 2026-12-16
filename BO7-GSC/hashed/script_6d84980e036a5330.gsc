/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6d84980e036a5330.gsc
**********************************************/

#using script_aa3bac81ad4fc8e;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_b08712ccc11317ed;

function private autoexec __init__system__() {
  system::register("phoenix_up", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("phoenix_up", "activated", 1, undefined, undefined, &validation, &activation);
  bgb::function_c9046bccce2a4ac8("phoenix_up", &function_e4c9e826f4da942, 1);
  bgb::function_ecc4426f6a3d4e88("phoenix_up");
}

function validation() {
  players = level.players;

  foreach(player in players) {
    if(player.team != self.team) {
      continue;
    }

    if(player.var_a0b1f41aaeb1ce10) {
      return false;
    }

    if(isDefined(level.var_6965477c3d0b042a) && self[[level.var_6965477c3d0b042a]](player, 1, 1)) {
      return true;
    }

    if(player.inlaststand) {
      return true;
    }
  }

  return false;
}

function activation() {
  utility::callsharedfunc("phoenix_up", #"activation");
}

function function_e4c9e826f4da942(params) {
  if(params.reason === "last_stand_bgb") {
    return true;
  }

  return false;
}