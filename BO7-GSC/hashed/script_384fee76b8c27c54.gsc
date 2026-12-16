/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_384fee76b8c27c54.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\powerups;
#using scripts\common\system;

#namespace namespace_5097da01430f1fd1;

function private autoexec __init__system__() {
  system::register("kill_joy", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("kill_joy", "activated", 1, undefined, undefined, &validation, &function_817d950dda3d14a);
}

function function_817d950dda3d14a() {
  thread powerups::powerup_activate("insta_kill");
}

function validation() {
  return true;
}