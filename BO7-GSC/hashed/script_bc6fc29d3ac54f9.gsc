/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_bc6fc29d3ac54f9.gsc
*********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\powerups;
#using scripts\common\system;

#namespace namespace_835d32782368eb84;

function private autoexec __init__system__() {
  system::register("whos_keeping_score", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("whos_keeping_score", "activated", 1, undefined, undefined, &validation, &function_817d950dda3d14a);
}

function function_817d950dda3d14a() {
  thread powerups::powerup_activate("double_points");
}

function validation() {
  return true;
}