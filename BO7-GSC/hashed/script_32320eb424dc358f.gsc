/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_32320eb424dc358f.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\callbacks;
#using scripts\common\system;

#namespace namespace_416d67707d01b552;

function private autoexec __init__system__() {
  system::register("holiday_cheer", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("holiday_cheer", "time", 180, &enable, &disable, undefined);
  callback::add("on_zombie_ai_spawned", &function_77688a5e67bd527f);
  callback::add("on_zombie_ai_killed", &on_ai_killed);
}

function enable() {}

function disable() {}

function private function_77688a5e67bd527f(params) {
  if(self.subclass === "zombie_base") {
    var_6320609c80e36cb4 = 0;

    foreach(player in level.players) {
      if(player bgb::is_enabled("holiday_cheer")) {
        var_6320609c80e36cb4 = 1;
      }
    }

    if(var_6320609c80e36cb4) {
      self attach("c_t10_zmb_zombie_christmas_wreath_b_fxanim", "J_Spine4");
      self.var_e907b8b741982c20 = 1;
    }
  }
}

function on_ai_killed(params) {
  if(isDefined(self) && self.var_e907b8b741982c20) {
    if(gettime() >= level.var_7891483386bbdac2 && randomint(100) < 40) {}
  }
}

function function_b7868e749b8f45a3() {
  wait randomintrange(15, 25);

  if(isDefined(self)) {
    self delete();
  }
}