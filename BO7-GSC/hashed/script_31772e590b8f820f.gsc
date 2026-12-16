/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_31772e590b8f820f.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\callbacks;
#using scripts\common\system;

#namespace namespace_fabe123c3b91b372;

function private autoexec __init__system__() {
  system::register("indiegestion", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("indiegestion", "time", 180, &enable, &disable, undefined);
  level callback::add("pre_killed_body_cloned", &on_ai_killed);
}

function enable() {}

function disable() {}

function private on_ai_killed(params) {
  foreach(player in level.players) {
    if(player bgb::is_enabled("indiegestion")) {
      self playSound("evt_bgb_indiegestion_death");
      return;
    }
  }
}