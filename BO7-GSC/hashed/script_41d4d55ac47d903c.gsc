/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_41d4d55ac47d903c.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_d5a3ac8427209bc9;

function private autoexec __init__system__() {
  system::register("newtonian_negation", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("newtonian_negation", "time", 180, &enable, &disable, undefined);
}

function enable() {
  function_9119f502ed79875f(1);
  thread function_fbaf828eb3663411();
}

function function_fbaf828eb3663411() {
  self endon(#"newtonian_negation_disable");
  self waittill(#"disconnect");
  thread disable();
}

function disable() {
  if(isDefined(self)) {
    self notify(#"newtonian_negation_disable");
  }

  foreach(player in level.players) {
    if(player != self && player bgb::is_enabled("newtonian_negation")) {
      return;
    }
  }

  function_9119f502ed79875f(0);
  removeallcorpses();
}

function function_9119f502ed79875f(var_fda515d387b091c5) {
  if(var_fda515d387b091c5) {
    physics_setgravityragdollscalar(-1);
    level callback::add("pre_killed_body_cloned", &on_ai_killed);
    return;
  }

  physics_setgravityragdollscalar(1);
  level callback::remove("pre_killed_body_cloned", &on_ai_killed);
}

function private on_ai_killed(params) {
  self.var_f7d02d1022565946 = "death_upwards";
  utility::ent_flag_set("dissolve_purple");
  utility::ent_flag_set("dark_aether_bubble");
}