/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2f93113e468a4db7.gsc
**********************************************/

#using script_ac28d65e8605696;
#using script_e92a9717969a5cd;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_af8a5d1dfabe9ad9;

function private autoexec __init__system__() {
  system::register(#"hash_247127db58dd0332", undefined, undefined, &post_main);
}

function post_main() {
  callback::add(#"hash_7e3a7d30f11f29e6", &function_448230096c284381);
  callback::add(#"europa_activated", &function_49dc3d65841f0eee);
  callback::add(europa::function_a4859357bdc15f92("revive_teammate"), &function_9cf064397d106f67);
  callback::add(europa::function_8d0b7818fc98dbab("revive_teammate"), &function_d34e9097a2667862);
}

function private function_448230096c284381(params) {
  revivecooldown = self.aisettings.var_b76e214e68c0b349.revivecooldown;
  europa::function_f3455f197a2babfe("revive_teammate", revivecooldown);
}

function private function_49dc3d65841f0eee(params) {
  self.europa.var_1940e4d449787e71 = 0;
  self.europa.var_ad376d3e41b6cd0 = 0;
}

function private function_9cf064397d106f67(params) {
  val::set("revive_teammate", "ignoreall", 1);
}

function private function_d34e9097a2667862(params) {
  val::set("revive_teammate", "ignoreall", 0);
}

function function_61a20782ca547e8d() {
  if(!europa::is_activated()) {
    return false;
  }

  if(europa::function_77fe61b379db2fef("revive_teammate")) {
    return false;
  }

  revivecount = self.aisettings.var_b76e214e68c0b349.revivetimes;

  if(revivecount > 0 && self.europa.var_ad376d3e41b6cd0 >= revivecount) {
    return false;
  }

  return true;
}

function function_b4770470c58d200d(taskid) {
  if(!isDefined(self.europa.var_1940e4d449787e71)) {
    self.europa.var_1940e4d449787e71 = 0;
  }

  if(self.europa.var_1940e4d449787e71) {
    return 50;
  }

  if(!function_61a20782ca547e8d()) {
    return 0;
  }

  besttarget = undefined;
  var_c3d5d88c0201f678 = self.aisettings.var_b76e214e68c0b349.var_c3d5d88c0201f678;
  assert(var_c3d5d88c0201f678 > 0);
  var_ea8d2af17a0b7a93 = squared(var_c3d5d88c0201f678);

  foreach(player in level.players) {
    if(europa::function_c397446cff09b606(player) && !player.beingrevived && !player.isselfreviving) {
      distancesq = distancesquared(self.origin, player.origin);

      if(player == europa::function_b8c0ff578e3412("owner")) {
        distancesq -= 10000;
      }

      if(distancesq < var_ea8d2af17a0b7a93) {
        var_ea8d2af17a0b7a93 = distancesq;
        besttarget = player;
      }
    }
  }

  if(isDefined(besttarget)) {
    europa::set_target("revive_teammate", besttarget);
    return 50;
  }

  return 0;
}

function function_add4a730c7d356c4(taskid) {
  target = europa::function_b8c0ff578e3412("revive_teammate");

  if(!isPlayer(target) || !europa::function_c397446cff09b606(target)) {
    return anim.failure;
  }

  europa::function_3f8e1b20262dddee();
  self setlookatpos(target.origin);
  return anim.success;
}

function function_93d4b378bb3ea019(taskid) {
  target = europa::function_b8c0ff578e3412("revive_teammate");

  if(!isPlayer(target)) {
    return anim.failure;
  }

  europa::function_3f8e1b20262dddee();

  if(!europa::function_c397446cff09b606(target)) {
    return anim.failure;
  }

  if(!europa::function_598d98a9145213a8(target.origin, 15)) {
    self orientmode("face point", target.origin);
    return anim.running;
  }

  if(europa::function_530565df45250d79()) {
    return anim.running;
  }

  if(!self.europa.var_1940e4d449787e71 && target.laststandreviveent) {
    if(target.beingrevived) {
      return anim.failure;
    }

    thread europa::play_vo("revive_teammate");
    self.europa.var_1940e4d449787e71 = 1;
    val::set("europa_revive", "script_pushable", 0);
    val::set("europa_revive", "script_pushable_by_ai", 0);
    val::set("europa_revive", "toggle_remote_revive", 1);
    target.laststandreviveent notify(#"trigger", self);
    thread namespace_a68527531b15d998::play_scripted_anim("revive_other");
    utility::function_32b24db3127bff40("revive", "on");
  }

  return anim.running;
}

function function_b9c2cd1988970e3d(taskid, param) {
  europa::function_3f8e1b20262dddee();

  if(self.europa.var_1940e4d449787e71) {
    utility::function_32b24db3127bff40("revive", "off");
    namespace_a68527531b15d998::function_4d732b0c87bec23e();
    val::reset("europa_revive");
    self.europa.var_1940e4d449787e71 = 0;
    europa::function_e746cae7b301ec8f("revive_teammate");
    self.europa.var_ad376d3e41b6cd0++;
  }

  return anim.success;
}