/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7a67fe3bb6a73487.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\callbacks;
#using scripts\common\system;

#namespace namespace_7ceb9c9cd79d0f1a;

function private autoexec __init__system__() {
  system::register("quacknarok", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("quacknarok", "time", 180, &enable, &disable, undefined);
  callback::add("on_zombie_ai_spawned", &function_77688a5e67bd527f);
  callback::add("on_zombie_ai_killed", &on_ai_killed);
}

function enable() {}

function disable() {}

function private function_77688a5e67bd527f(params) {
  if(self.subclass === "zombie_base") {
    var_f74ed6e091c46e62 = 0;

    foreach(player in level.players) {
      if(player bgb::is_enabled("quacknarok")) {
        var_f74ed6e091c46e62 = 1;
      }
    }

    if(var_f74ed6e091c46e62) {
      self attach("t10_zm_red_floatie_duck_front", "J_MainRoot");
      self.var_590ed57a5a3e1f54 = 1;
    }
  }
}

function on_ai_killed(params) {
  if(isDefined(self) && self.var_590ed57a5a3e1f54) {
    self playsoundevent(%"snd_quacknarok_death");
  }
}