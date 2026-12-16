/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_13bd34a72f34b335.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\system;

#namespace namespace_2a20560bc3d28330;

function private autoexec __init__system__() {
  system::register("mr_peeks", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("mr_peeks", "activated", 1, undefined, undefined, &validation, &function_817d950dda3d14a);
}

function validation() {
  return true;
}

function function_817d950dda3d14a() {}