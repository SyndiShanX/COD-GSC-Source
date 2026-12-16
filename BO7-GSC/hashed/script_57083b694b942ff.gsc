/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_57083b694b942ff.gsc
*********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_aa3bac81ad4fc8e;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_82c45197f72c0592;

function private autoexec __init__system__() {
  system::register("rainburps", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("rainburps", "time", 180, &enable, &disable, undefined);
  callback::add("killed_body_cloned", &function_7054cbfc2446423c);
  level._effect["fx_bgb_rainburps"] = loadfxasset("vfx_t10_zm_gobblegums_rainburps");
}

function enable() {
  level callback::add("pre_killed_body_cloned", &on_ai_killed);
}

function disable() {
  level callback::remove("pre_killed_body_cloned", &on_ai_killed);
}

function function_7054cbfc2446423c(params) {
  if(!utility::hastag(self.model, "j_head")) {
    return;
  }

  var_520e2d04de1e4074 = 0;

  foreach(player in level.players) {
    if(player bgb::is_enabled("rainburps")) {
      var_520e2d04de1e4074 = 1;
    }
  }

  if(var_520e2d04de1e4074) {
    corpse = zombie_utils::function_4e99fb1239980783(params);

    if(isDefined(corpse)) {
      self.var_f3c613e31209ec2c = 1;
      playFXOnTag(utility::getfx("fx_bgb_rainburps"), corpse, "j_head");
    }
  }
}

function on_ai_killed(params) {
  var_520e2d04de1e4074 = 0;

  foreach(player in level.players) {
    if(player bgb::is_enabled("rainburps")) {
      var_520e2d04de1e4074 = 1;
    }
  }

  if(var_520e2d04de1e4074) {
    self.var_b387b5c15ccd406 = 1;
  }
}