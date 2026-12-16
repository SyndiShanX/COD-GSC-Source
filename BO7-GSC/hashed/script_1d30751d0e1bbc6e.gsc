/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1d30751d0e1bbc6e.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\powerups;
#using scripts\common\system;

#namespace namespace_7acf9c7beb66157b;

function private autoexec __init__system__() {
  system::register("power_keg", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("power_keg", "activated", 1, undefined, undefined, &validation, &function_817d950dda3d14a);
}

function function_817d950dda3d14a() {
  thread powerups::powerup_activate("full_power");
}

function validation() {
  return true;
}